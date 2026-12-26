import { mkdir, writeFile, readFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, '..');
const OPENAPI_DIR = path.join(ROOT, 'openapi');
const SPEC_URL = process.env.OPENAPI_SPEC_URL || 'https://api.7silikon.com/openapi.json';

const HTTP_METHODS = new Set(['get', 'post', 'put', 'patch', 'delete', 'head', 'options']);

function toOpenApi30(node) {
  if (Array.isArray(node)) return node.map(toOpenApi30);
  if (!node || typeof node !== 'object') return node;

  const out = {};
  for (const [key, val] of Object.entries(node)) {
    if (key === 'openapi' && typeof val === 'string' && val.startsWith('3.1')) {
      out[key] = '3.0.3';
      continue;
    }
    if (key === 'type' && Array.isArray(val)) {
      const hasNull = val.includes('null');
      const nonNull = val.filter((t) => t !== 'null');
      if (nonNull.length === 1) {
        out.type = nonNull[0];
        if (hasNull) out.nullable = true;
        continue;
      }
    }
    if (key === 'examples' && Array.isArray(val) && val.length > 0 && node.example === undefined) {
      out.example = toOpenApi30(val[0]);
      continue;
    }
    out[key] = toOpenApi30(val);
  }
  return out;
}

function summarizeSpec(spec) {
  const opIds = new Map();
  const missingOpIds = [];
  const badPaths = [];
  let opCount = 0;

  for (const [p, def] of Object.entries(spec.paths || {})) {
    if (!p.startsWith('/v1/')) badPaths.push(p);
    if (!def || typeof def !== 'object') continue;
    for (const [method, op] of Object.entries(def)) {
      if (!HTTP_METHODS.has(method.toLowerCase()) || !op || typeof op !== 'object') continue;
      opCount++;
      if (!op.operationId || typeof op.operationId !== 'string') {
        missingOpIds.push(`${method.toUpperCase()} ${p}`);
      } else {
        if (opIds.has(op.operationId)) {
          throw new Error(`Duplicate operationId "${op.operationId}" on ${method.toUpperCase()} ${p} and ${opIds.get(op.operationId)}`);
        }
        opIds.set(op.operationId, `${method.toUpperCase()} ${p}`);
      }
    }
  }

  return {
    opCount,
    schemaCount: Object.keys(spec.components?.schemas || {}).length,
    tagCount: (spec.tags || []).length,
    opIds: [...opIds.keys()].sort(),
    missingOpIds,
    badPaths,
  };
}

async function main() {
  console.log(`[sync-spec] Fetching ${SPEC_URL} ...`);
  const res = await fetch(SPEC_URL, { headers: { Accept: 'application/json' } });
  if (!res.ok) {
    throw new Error(`Failed to fetch OpenAPI spec: HTTP ${res.status} ${res.statusText}`);
  }
  const spec = await res.json();

  const summary = summarizeSpec(spec);
  if (summary.missingOpIds.length > 0) {
    throw new Error(`Missing operationId on ${summary.missingOpIds.length} operation(s):\n  - ${summary.missingOpIds.join('\n  - ')}`);
  }
  if (summary.badPaths.length > 0) {
    throw new Error(`Expected all paths to start with /v1/, found: ${summary.badPaths.join(', ')}`);
  }
  if (spec.servers?.[0]?.url !== 'https://api.7silikon.com') {
    throw new Error(`Expected servers[0].url to be https://api.7silikon.com, got ${spec.servers?.[0]?.url}`);
  }

  await mkdir(OPENAPI_DIR, { recursive: true });
  const target31 = path.join(OPENAPI_DIR, 'openapi.json');
  const target30 = path.join(OPENAPI_DIR, 'openapi-3.0.json');

  let prevOpIds = [];
  try {
    const prev = JSON.parse(await readFile(target31, 'utf8'));
    prevOpIds = summarizeSpec(prev).opIds;
  } catch {
    // first sync
  }

  await writeFile(target31, JSON.stringify(spec, null, 2) + '\n', 'utf8');
  await writeFile(target30, JSON.stringify(toOpenApi30(spec), null, 2) + '\n', 'utf8');

  const added = summary.opIds.filter((id) => !prevOpIds.includes(id));
  const removed = prevOpIds.filter((id) => !summary.opIds.includes(id));

  console.log(
    `[sync-spec] OK — openapi ${spec.openapi} (projected 3.0.3 saved), ${summary.tagCount} tags, ${summary.opCount} operations, ${summary.schemaCount} named schemas.`,
  );
  if (prevOpIds.length > 0) {
    console.log(`[sync-spec] Diff: +${added.length} added, -${removed.length} removed.`);
  }
}

main().catch((err) => {
  console.error('[sync-spec] ERROR:', err.message);
  process.exit(1);
});

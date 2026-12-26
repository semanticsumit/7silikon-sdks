import { spawnSync } from 'node:child_process';
import { existsSync, mkdirSync, rmSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, '..');
const OPENAPI_IMAGE = process.env.OPENAPI_GENERATOR_IMAGE || 'openapitools/openapi-generator-cli:v7.12.0';
const SPEC_FILE = '/local/openapi/openapi-3.0.json';

const TARGETS = {
  typescript: {
    generator: 'typescript-fetch',
    config: '/local/configs/typescript.json',
    outDir: 'typescript',
    gitRepoId: '7silikon-ts',
  },
  python: {
    generator: 'python',
    config: '/local/configs/python.json',
    outDir: 'python',
    gitRepoId: '7silikon-python',
  },
  dart: {
    generator: 'dart',
    config: '/local/configs/dart.json',
    outDir: 'dart',
    gitRepoId: '7silikon-dart',
  },
  java: {
    generator: 'java',
    config: '/local/configs/java.json',
    outDir: 'java',
    gitRepoId: '7silikon-java',
  },
  kotlin: {
    generator: 'kotlin',
    config: '/local/configs/kotlin.json',
    outDir: 'kotlin',
    gitRepoId: '7silikon-kotlin',
  },
  go: {
    generator: 'go',
    config: '/local/configs/go.json',
    outDir: 'go',
    gitRepoId: '7silikon-sdks/packages/go',
  },
  swift: {
    generator: 'swift5',
    config: '/local/configs/swift.json',
    outDir: 'swift',
    gitRepoId: '7silikon-swift',
  },
  php: {
    generator: 'php',
    config: '/local/configs/php.json',
    outDir: 'php',
    gitRepoId: '7silikon-php',
  },
};

function runDocker(args, label) {
  const result = spawnSync('docker', args, { stdio: 'inherit', cwd: ROOT });
  if (result.status !== 0) {
    throw new Error(`${label} failed with exit code ${result.status}`);
  }
}

function main() {
  const requested = (process.argv[2] || 'all').toLowerCase();
  const hostSpecPath = path.join(ROOT, 'openapi', 'openapi-3.0.json');
  if (!existsSync(hostSpecPath)) {
    throw new Error('Missing openapi/openapi-3.0.json — run "npm run sync" first.');
  }

  const names = requested === 'all' ? Object.keys(TARGETS) : [requested];
  for (const name of names) {
    if (!TARGETS[name]) {
      throw new Error(`Unknown target "${name}". Valid targets: all, ${Object.keys(TARGETS).join(', ')}`);
    }
  }

  console.log(`[generate] Validating OpenAPI spec with ${OPENAPI_IMAGE} ...`);
  runDocker(
    ['run', '--rm', '-v', `${ROOT}:/local`, OPENAPI_IMAGE, 'validate', '-i', SPEC_FILE],
    'OpenAPI spec validation',
  );

  for (const name of names) {
    const t = TARGETS[name];
    const absOut = path.join(ROOT, 'packages', t.outDir);
    if (existsSync(absOut)) {
      rmSync(absOut, { recursive: true, force: true });
    }
    mkdirSync(absOut, { recursive: true });

    console.log(`\n[generate] Building ${name} (${t.generator}) -> packages/${t.outDir} ...`);
    runDocker(
      [
        'run',
        '--rm',
        '-v',
        `${ROOT}:/local`,
        OPENAPI_IMAGE,
        'generate',
        '-i',
        SPEC_FILE,
        '-g',
        t.generator,
        '-c',
        t.config,
        '-o',
        `/local/packages/${t.outDir}`,
        '--git-user-id',
        'semanticsumit',
        '--git-repo-id',
        t.gitRepoId,
        '--global-property',
        'apiTests=false,modelTests=false',
      ],
      `Generate ${name}`,
    );
  }

  console.log(`\n[generate] DONE — Generated ${names.length} SDK package(s): ${names.join(', ')}`);
}

try {
  main();
} catch (err) {
  console.error('[generate] ERROR:', err.message);
  process.exit(1);
}

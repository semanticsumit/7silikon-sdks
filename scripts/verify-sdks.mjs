import { spawnSync } from 'node:child_process';
import { existsSync, readdirSync, readFileSync, statSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, '..');
const PACKAGES_DIR = path.join(ROOT, 'packages');

const EXPECTED = [
  { name: 'typescript', manifest: 'package.json', modelDir: 'src/models', apiDir: 'src/apis', needle: 'createOutboundCall' },
  { name: 'python', manifest: 'pyproject.toml', modelDir: 'sevensilikon/models', apiDir: 'sevensilikon/api', needle: 'create_outbound_call' },
  { name: 'dart', manifest: 'pubspec.yaml', modelDir: 'lib/model', apiDir: 'lib/api', needle: 'createOutboundCall' },
  { name: 'java', manifest: 'pom.xml', modelDir: 'src/main/java/com/sevensilikon/model', apiDir: 'src/main/java/com/sevensilikon/api', needle: 'createOutboundCall' },
  { name: 'kotlin', manifest: 'build.gradle', modelDir: 'src/main/kotlin/com/sevensilikon/models', apiDir: 'src/main/kotlin/com/sevensilikon/apis', needle: 'createOutboundCall' },
  { name: 'go', manifest: 'go.mod', modelDir: '.', apiDir: '.', needle: 'CreateOutboundCall' },
  { name: 'swift', manifest: 'Package.swift', modelDir: 'SevenSilikonSDK/Classes/OpenAPIs/Models', apiDir: 'SevenSilikonSDK/Classes/OpenAPIs/APIs', needle: 'createOutboundCall' },
  { name: 'php', manifest: 'composer.json', modelDir: 'lib/Model', apiDir: 'lib/Api', needle: 'createOutboundCall' },
];

function countFiles(dir) {
  if (!existsSync(dir)) return 0;
  let total = 0;
  for (const entry of readdirSync(dir)) {
    const full = path.join(dir, entry);
    if (entry === 'node_modules' || entry === 'dist' || entry === '__pycache__') continue;
    const st = statSync(full);
    if (st.isDirectory()) total += countFiles(full);
    else total++;
  }
  return total;
}

function dirContainsText(dir, needle) {
  if (!existsSync(dir)) return false;
  for (const entry of readdirSync(dir)) {
    if (entry === 'node_modules' || entry === 'dist' || entry === '__pycache__') continue;
    const full = path.join(dir, entry);
    const st = statSync(full);
    if (st.isDirectory()) {
      if (dirContainsText(full, needle)) return true;
    } else if (/\.(ts|py|dart|java|kt|go|swift|php)$/.test(entry)) {
      if (readFileSync(full, 'utf8').includes(needle)) return true;
    }
  }
  return false;
}

function runCheck(cmd, args, cwd, label) {
  const res = spawnSync(cmd, args, { cwd, stdio: 'pipe', encoding: 'utf8' });
  if (res.status !== 0) {
    console.error(`[verify] FAIL (${label}):\n${res.stdout}\n${res.stderr}`);
    return false;
  }
  return true;
}

function main() {
  const rows = [];
  let failed = false;

  for (const pkg of EXPECTED) {
    const base = path.join(PACKAGES_DIR, pkg.name);
    const manifestPath = path.join(base, pkg.manifest);
    const hasManifest = existsSync(manifestPath);
    const totalFiles = countFiles(base);
    const modelFiles = pkg.modelDir === '.' ? countFiles(base) : countFiles(path.join(base, pkg.modelDir));
    const hasCleanOp = dirContainsText(path.join(base, pkg.apiDir), pkg.needle);

    const status = hasManifest && totalFiles > 0 && hasCleanOp ? 'PASS' : 'FAIL';
    if (status === 'FAIL') failed = true;
    rows.push({ sdk: pkg.name, manifest: pkg.manifest, files: totalFiles, models: modelFiles, opCheck: hasCleanOp ? pkg.needle : 'MISSING', status });
  }

  console.log('\n=== Generated SDK Package Audit ===');
  console.table(rows);

  // Compile-check TypeScript SDK
  const tsDir = path.join(PACKAGES_DIR, 'typescript');
  console.log('[verify] Compiling TypeScript SDK (npm install && npm run build) ...');
  const tsInstallOk = runCheck('npm', ['install', '--no-audit', '--no-fund'], tsDir, 'ts npm install');
  const tsBuildOk = tsInstallOk && runCheck('npm', ['run', 'build'], tsDir, 'ts build');
  console.log(`[verify] TypeScript compile: ${tsBuildOk ? 'PASS' : 'FAIL'}`);
  if (!tsBuildOk) failed = true;

  // Bytecode syntax check Python SDK
  const pyDir = path.join(PACKAGES_DIR, 'python', 'sevensilikon');
  console.log('[verify] Syntax-checking Python SDK (python3 -m compileall) ...');
  const pyOk = runCheck('python3', ['-m', 'compileall', '-q', pyDir], ROOT, 'python compileall');
  console.log(`[verify] Python syntax check: ${pyOk ? 'PASS' : 'FAIL'}`);
  if (!pyOk) failed = true;

  if (failed) {
    process.exit(1);
  }
  console.log('\n[verify] ALL_SDKS_VERIFIED_OK');
}

main();

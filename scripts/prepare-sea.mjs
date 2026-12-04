import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { join, resolve } from 'node:path';

const packageRoot = resolve(process.argv[2] ?? '.');
const outputRoot = resolve(process.argv[3] ?? 'build');
const outputName = process.argv[4] ?? 'apikit-win-x64.exe';
const manifest = JSON.parse(readFileSync(join(packageRoot, 'package.json'), 'utf8'));
const bundle = readFileSync(join(packageRoot, 'dist', 'index.js'), 'utf8');

// The npm build reads ../package.json at startup. SEA has no adjacent package.json,
// so embed the published package version before creating the executable.
const versionRead = /JSON\.parse\([\w$]+\.readFileSync\([\w$]+\.join\(__dirname,\s*["']\.\.\/package\.json["']\),\s*["']utf8["']\)\)/g;
const matches = [...bundle.matchAll(versionRead)];
if (matches.length !== 1) {
  throw new Error(`Expected one package.json version read, found ${matches.length}. Update prepare-sea.mjs for this CLI build.`);
}

mkdirSync(outputRoot, { recursive: true });
const main = join(outputRoot, 'apikit-sea.cjs');
const output = join(outputRoot, outputName);
writeFileSync(main, bundle.replace(versionRead, `({version:${JSON.stringify(manifest.version)}})`));
writeFileSync(
  join(outputRoot, 'sea-config.json'),
  JSON.stringify({ main, output, disableExperimentalSEAWarning: true }, null, 2),
);
console.log(`Prepared Apikit ${manifest.version} for Node SEA: ${main}`);

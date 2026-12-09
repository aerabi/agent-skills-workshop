#!/usr/bin/env node
import { createHash } from 'node:crypto';
import { readdirSync, readFileSync, statSync } from 'node:fs';
import { join, relative, sep } from 'node:path';

const root = process.argv[2];
if (!root) {
  console.error('usage: node scripts/skill-hash.mjs <skill-directory>');
  process.exit(2);
}

const TEXT = /\.(md|txt|json|ya?ml|toml|js|mjs|cjs|ts|py|sh|bash|zsh|rb|html|css|xml|ini|cfg)$/i;

function walk(dir) {
  return readdirSync(dir).flatMap((name) => {
    if (name === '.git') return [];
    const full = join(dir, name);
    return statSync(full).isDirectory() ? walk(full) : [full];
  });
}

const files = walk(root)
  .map((full) => relative(root, full).split(sep).join('/'))
  .sort();

const hash = createHash('sha256');
for (const path of files) {
  let content = readFileSync(join(root, path));
  if (TEXT.test(path)) content = Buffer.from(content.toString('utf8').replace(/\r\n/g, '\n'));
  hash.update(path);
  hash.update('\0');
  hash.update(String(content.length));
  hash.update('\0');
  hash.update(content);
}
console.log(hash.digest('hex'));

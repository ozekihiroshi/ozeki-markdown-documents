import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import mermaid from 'mermaid';

const source = readFileSync(new URL('../../src/Content/ExampleDocument.php', import.meta.url), 'utf8');
const diagrams = [...source.matchAll(/^\x60{3}mermaid\r?\n([\s\S]*?)^\x60{3}/gm)];
assert.ok(diagrams.length >= 9, 'Expected Markdown and Mermaid guide examples');
mermaid.initialize({ startOnLoad: false, securityLevel: 'strict' });
for (const [i, [, diagram]] of diagrams.entries()) {
    const { svg } = await mermaid.render('guide-' + i, diagram);
    assert.match(svg, /<svg\b/, diagram.split('\n')[0]);
}
console.log('Rendered ' + diagrams.length + ' guide diagrams.');

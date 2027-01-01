import {execFileSync} from 'node:child_process';
import {mkdirSync, readFileSync, readdirSync, writeFileSync} from 'node:fs';
import {marked} from 'marked';
import {groups, lessons} from './lessons.js';

const text = path => readFileSync(path, 'utf8').replaceAll('\r\n', '\n');
const folder = name => readdirSync(name).sort().map(file => `${name}/${file}`);
const chapters = folder('materi');
const examples = folder('contoh');
const sections = text('web/demo.dart').split('// Akhir demo')[0].split(/^\/\/ \d\d\n/m).slice(1);
const starts = chapters.map(path => Number(text(path).match(/^## (\d+)/m)[1]));
for (const [group, path] of chapters.entries()) {
  const parts = text(path).split(/^## (\d+) · .+\n/m);
  for (let i = 1; i < parts.length; i += 2) {
    const n = Number(parts[i]) - 1;
    const body = parts[i + 1].replace(/\]\(\.\.\/contoh\/(\d+).*?\.dart\)/g, '](#contoh-$1)')
      .replace(/\]\((\d+)_\w+\.md\)/g, (_, chapter) => `](#${starts[Number(chapter) - 1]})`);
    const source = sections[n].trim();
    const entry = source.match(/^(?:Future<void>|void) (\w+)\(/)[1];
    Object.assign(lessons[n], {
      group, source, entry, reading: marked.parse(body),
      file: examples[n].split('/')[1], terminal: text(examples[n]).trim(),
    });
  }
}
if (lessons.some(l => !l.reading) || sections.length !== lessons.length) {
  throw Error('Periksa nomor bab, contoh, dan demo.');
}

// Satu berkas mandiri agar siswa dapat belajar lewat file lokal tanpa server.
mkdirSync('.dart_tool', {recursive: true});
execFileSync('dart', ['compile', 'js', '-O2', '--no-source-maps', 'web/main.dart', '-o', '.dart_tool/demo.js'], {stdio: 'inherit'});
const fonts = ['plus-jakarta-sans', 'jetbrains-mono'].map((name, i) => {
  const dir = `node_modules/@fontsource-variable/${name}`;
  const data = readFileSync(`${dir}/files/${name}-latin-wght-normal.woff2`, 'base64');
  return `/* ${text(dir + '/LICENSE')} */\n@font-face{font-family:${i ? 'Mono' : 'Jakarta'};font-weight:100 800;src:url(data:font/woff2;base64,${data}) format('woff2')}`;
}).join('\n');
const bundle = {
  styles: fonts + text('web/style.css'),
  data: JSON.stringify({groups, lessons}).replaceAll('<', '\\u003c'),
  dart: text('.dart_tool/demo.js').replaceAll('</script', '<\\/script'),
  app: text('web/app.js'),
};
mkdirSync('docs', {recursive: true});
writeFileSync('docs/index.html', text('web/template.html').replace(/@@(\w+)@@/g, (_, key) => bundle[key]));

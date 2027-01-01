import {mkdirSync, readFileSync, readdirSync, writeFileSync} from 'node:fs';
import {marked} from 'marked';
import {groups, lessons} from './lessons.js';

const text = path => readFileSync(path, 'utf8').replaceAll('\r\n', '\n');
const folder = name => readdirSync(name).sort().map(file => `${name}/${file}`);
const chapters = folder('materi').filter(path => path.endsWith('.md'));
const examples = folder('contoh').filter(path => path.endsWith('.dart'));
const sections = text('web/demo.dart').split('// Akhir demo')[0].split(/^\/\/ \d\d\n/m).slice(1);
const starts = chapters.map(path => Number(text(path).match(/^## (\d+)/m)[1]));
for (const [group, path] of chapters.entries()) {
  const parts = text(path).split(/^## (\d+) · .+\n/m);
  for (let i = 1; i < parts.length; i += 2) {
    const n = Number(parts[i]) - 1;
    const body = parts[i + 1].replace(/\]\(\.\.\/contoh\/(\d+).*?\.dart\)/g, '](#contoh-$1)')
      .replace(/\]\((\d+)_\w+\.md\)/g, (_, chapter) => `](#${starts[Number(chapter) - 1]})`);
    const lesson = lessons[n];
    const file = examples[n]?.split('/')[1];
    if (!lesson || lesson.reading || !file?.startsWith(`${parts[i]}_`) || !body.trim()) {
      throw Error(`Nomor materi atau contoh tidak sesuai: ${path} bab ${parts[i]}`);
    }
    // Contoh dengan argumen memiliki versi ringkas khusus editor.
    if (lesson.args.length) {
      lesson.source = sections[n].trim();
      lesson.entry = lesson.source.match(/^(?:Future<void>|void) (\w+)\(/)[1];
    }
    Object.assign(lesson, {group, reading: marked.parse(body), file, terminal: text(examples[n]).trim()});
  }
}
if (chapters.length !== groups.length || examples.length !== lessons.length ||
    lessons.some(l => !l.reading || !l.question || l.options.length !== 3 ||
      !l.options[l.answer] || !l.explanation)) {
  throw Error('Periksa kelengkapan bab, contoh, dan kuis.');
}

// Satu berkas mandiri agar siswa dapat belajar lewat file lokal tanpa server.
const fonts = ['plus-jakarta-sans', 'jetbrains-mono'].map((name, i) => {
  const dir = `node_modules/@fontsource-variable/${name}`;
  const data = readFileSync(`${dir}/files/${name}-latin-wght-normal.woff2`, 'base64');
  return `/* ${text(dir + '/LICENSE')} */\n@font-face{font-family:${i ? 'Mono' : 'Jakarta'};font-weight:100 800;src:url(data:font/woff2;base64,${data}) format('woff2')}`;
}).join('\n');
const bundle = {
  styles: fonts + text('web/style.css'),
  data: JSON.stringify({groups, lessons}).replaceAll('<', '\\u003c'),
  app: text('web/app.js'),
};
mkdirSync('docs', {recursive: true});
writeFileSync('docs/index.html', text('web/template.html').replace(/@@(\w+)@@/g, (_, key) => bundle[key]));

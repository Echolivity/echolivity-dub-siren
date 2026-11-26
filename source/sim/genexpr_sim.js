// Minimal GenExpr -> JavaScript transpiler for the Echolivity Dub Siren core.
// It handles only the constructs used in dub_siren.genexpr. Its purpose is
// offline verification of the DSP algorithm. It is NOT gen~ itself.
'use strict';
const fs = require('fs');
const vm = require('vm');

function transpile(src) {
  src = src.replace(/\/\/[^\n]*/g, '');
  const lines = src.split('\n');
  const params = {};
  const decl = [];
  const funcs = [];
  const main = [];
  let inFunc = 0;
  let depth = 0;
  for (let raw of lines) {
    const line = raw.trim();
    if (!line) continue;
    if (!inFunc) {
      let m;
      if ((m = line.match(/^Param\s+(\w+)\(([^,)]+)(?:,\s*min=([^,)]+))?(?:,\s*max=([^,)]+))?\);/))) {
        params[m[1]] = { def: +m[2], min: m[3] !== undefined ? +m[3] : -Infinity, max: m[4] !== undefined ? +m[4] : Infinity };
        continue;
      }
      if ((m = line.match(/^History\s+(\w+)\(([^)]*)\);/))) { decl.push(`var ${m[1]} = ${m[2] || 0};`); continue; }
      if ((m = line.match(/^Delay\s+(\w+)\(([^)]*)\);/))) { decl.push(`var ${m[1]} = new DelayLine(${m[2]});`); continue; }
      if ((m = line.match(/^(\w+)\(([^)]*)\)\s*\{$/)) && !/^(if|else|while|for)$/.test(m[1])) {
        inFunc = 1; depth = 1; funcs.push(`function ${m[1]}(${m[2]}) {`); continue;
      }
      main.push(raw);
    } else {
      depth += (line.match(/\{/g) || []).length - (line.match(/\}/g) || []).length;
      funcs.push(raw);
      if (depth === 0) inFunc = 0;
    }
  }
  let body = main.join('\n');
  let k = 0;
  const dcs = [];
  body = body.replace(/\bdcblock\(/g, () => { dcs.push(k); return `dcblock_${k++}(`; });
  const assigned = (txt) => [...new Set([...txt.matchAll(/(?:^|[;{}]\s*|\n\s*)([A-Za-z_]\w*)\s*=(?!=)/g)].map((m) => m[1]))];
  // function locals -> var
  const fsrc = funcs.join('\n').replace(/function (\w+)\(([^)]*)\) \{/g, (m, n, a) => m);
  const fparts = fsrc.split(/(?=function \w+\()/);
  const fout = fparts.map((f) => {
    const m = f.match(/^function (\w+)\(([^)]*)\) \{/);
    if (!m) return f;
    const args = m[2].split(',').map((x) => x.trim());
    const loc = assigned(f.slice(m[0].length)).filter((x) => !args.includes(x));
    return m[0] + (loc.length ? ` var ${loc.join(', ')};` : '') + f.slice(m[0].length);
  }).join('\n');
  const hist = decl.map((d) => d.match(/var (\w+)/)[1]);
  const mainLocals = assigned(body).filter((x) => !hist.includes(x) && !(x in params) && !['out1', 'out2', 'in1', 'in2'].includes(x));
  const all = [...hist, ...Object.keys(params), ...mainLocals, 'out1', 'out2'];
  let code = '(function(samplerate){\n';
  code += fout + '\n';
  for (const n of dcs) code += `var __dc${n}x=0,__dc${n}y=0; function dcblock_${n}(x){var y=x-__dc${n}x+0.9997*__dc${n}y; __dc${n}x=x; __dc${n}y=y; return y;}\n`;
  code += decl.join('\n') + '\n';
  for (const [n, p] of Object.entries(params)) code += `var ${n} = ${p.def};\n`;
  code += `var out1 = 0, out2 = 0, in1 = 0, in2 = 0;\n`;
  if (mainLocals.length) code += `var ${mainLocals.join(', ')};\n`;
  code += `function __tick() {\n${body}\n return out1; }\n`;
  code += `return { setIn: function(a, b){ in1 = a; in2 = b; }, tick: __tick, set: function(n, v){ switch(n){ ${Object.keys(params).map((n) => `case '${n}': ${n} = v; break;`).join(' ')} } }, get: function(n){ switch(n){ ${all.map((n) => `case '${n}': return ${n};`).join(' ')} } } };\n})`;
  return { code, params, dcs };
}

const prelude = `
var pi = Math.PI, twopi = 2*Math.PI;
function sin(x){return Math.sin(x)} function cos(x){return Math.cos(x)} function tan(x){return Math.tan(x)}
function exp(x){return Math.exp(x)} function log(x){return Math.log(x)} function pow(a,b){return Math.pow(a,b)} function abs(x){return Math.abs(x)}
function floor(x){return Math.floor(x)} function sqrt(x){return Math.sqrt(x)} function tanh(x){return Math.tanh(x)}
function min(a,b){return Math.min(a,b)} function max(a,b){return Math.max(a,b)} function sign(x){return x>0?1:(x<0?-1:0)}
function clamp(x,a,b){return Math.min(Math.max(x,a),b)} function mix(a,b,t){return a+(b-a)*t}
function wrap(x,a,b){var r=b-a; return a+((x-a)%r+r)%r}
function fixnan(x){return Number.isNaN(x)?0:x} function fixdenorm(x){return Math.abs(x)<1e-30?0:x}
function mtof(m){return 440*Math.pow(2,(m-69)/12)} function ftom(f){return 69+12*Math.log2(f/440)}
function dbtoa(d){return Math.pow(10,d/20)}
function noise(){return Math.random()*2-1}
function selector(){var i=Math.floor(arguments[0]); if(i<=0) return 0; if(i>=arguments.length) i=arguments.length-1; return arguments[i]}
function DelayLine(n){this.n=n+1; this.b=new Float64Array(this.n); this.w=0}
DelayLine.prototype.read=function(d){d=Math.min(Math.max(d,0),this.n-1); var p=this.w-d; var i=Math.floor(p), f=p-i; var a=this.b[((i%this.n)+this.n)%this.n], b=this.b[(((i+1)%this.n)+this.n)%this.n]; return a+(b-a)*f}
DelayLine.prototype.write=function(x){this.b[this.w]=x; this.w=(this.w+1)%this.n}
`;

const cache = {};
function makeVoice(genPath, sr) {
  if (!cache[genPath]) {
    const { code, params } = transpile(fs.readFileSync(genPath, 'utf8'));
    const factory = new Function(prelude + '\nreturn ' + code + ';')();
    cache[genPath] = { factory, params, code };
  }
  const { factory, params } = cache[genPath];
  const inst = factory(sr);
  return {
    params,
    set(name, v) {
      const p = params[name];
      if (!p) throw new Error('unknown param ' + name);
      inst.set(name, Math.min(Math.max(+v, p.min), p.max));
    },
    get(name) { return inst.get(name); },
    setIn(a, b) { inst.setIn(a, b); },
    tick() { return inst.tick(); },
  };
}

module.exports = { transpile, makeVoice, cache };

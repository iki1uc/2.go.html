<!doctype html>
<html lang="de"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>NC · SC · COMMAND.ER · D:\9</title>
<style>
:root{--bg:#050805;--s:#0c120d;--line:#243425;--t:#e6efe0;--m:#8fa28f;--g:#54e28a;--y:#ffd11a;--r:#ff5470;--c:#35e6ff}
*{box-sizing:border-box}html,body{margin:0;background:var(--bg);color:var(--t);font-family:ui-monospace,Consolas,monospace}
.w{max-width:1100px;margin:0 auto;padding:14px}h1{font-size:20px;margin:2px 0}h2{font-size:11px;letter-spacing:.12em;color:var(--y);margin:0 0 8px}
.p{background:var(--s);border:1px solid var(--line);border-radius:6px;padding:12px}.g{display:grid;grid-template-columns:1fr 1.2fr;gap:12px;margin-top:12px}@media(max-width:820px){.g{grid-template-columns:1fr}}
.r{display:flex;flex-wrap:wrap;gap:6px;align-items:center}.m{color:var(--m)}.s{font-size:11px}.y{color:var(--y)}
.b{border:1px solid var(--line);background:#141c15;color:var(--t);padding:7px 10px;border-radius:4px;font:inherit;font-size:12px;font-weight:700;cursor:pointer}.b:hover{border-color:var(--y)}.b:disabled{opacity:.4}
.ch{border:1px solid var(--line);border-radius:99px;padding:3px 9px;font-size:11px}
canvas{width:100%;aspect-ratio:1;background:#000;border:1px solid var(--line);border-radius:6px;display:block}
.cm{display:grid;grid-template-columns:.8fr 1.6fr;gap:8px}.pane{border:1px solid var(--line);border-radius:4px;min-height:200px;padding:4px;font-size:12px}
.row{padding:5px 6px;cursor:pointer;border-radius:3px;overflow-wrap:anywhere}.row:hover{background:#141c15}.row.a{background:#22300f;color:var(--y)}
.big{font-size:30px;font-weight:800;line-height:1}pre{margin:0;font-size:11px;white-space:pre-wrap;max-height:150px;overflow:auto}
select{background:#141c15;color:var(--t);border:1px solid var(--line);border-radius:4px;padding:6px;font:inherit}
</style></head><body><div class="w">
<div class="r" style="justify-content:space-between"><div><h1>NC · SC · <span class="y">COMMAND.ER</span> · D:\9</h1>
<div class="m s">19 Wurzeln · verwurzeln · Pumpe · Pipeline · Katapult · in in in · ni ni ni</div></div>
<div class="r"><span class="ch" id="cF">EG</span><span class="ch" id="cS">SC –</span><span class="ch" id="cG">GPU …</span></div></div>
<div class="g">
 <div class="p"><h2>GLASKUGEL · PYRAMIDE · WÜRFEL · ZYLINDER</h2><canvas id="cv" width="560" height="560"></canvas><div class="m s" id="gi" style="margin-top:6px"></div></div>
 <div style="display:flex;flex-direction:column;gap:12px">
  <div class="p"><h2>COMMANDER · ETAGEN | WURZELN</h2><div class="cm"><div class="pane" id="pl"></div><div class="pane" id="pr"></div></div>
   <div class="r" style="margin-top:8px"><button class="b" id="bP">F2 PUMPE ×3</button><button class="b" id="bW">F3 VERWURZELN ÷3</button><button class="b" id="bK">F4 KATAPULT →</button><select id="kt"><option value="0">EG</option><option value="1">K1</option><option value="2">K2</option><option value="3">K3</option></select><button class="b" id="bL">F5 PIPELINE in in in · ni ni ni</button></div></div>
  <div class="p"><h2>WURZEL · ARBEIT</h2><div class="r" style="gap:18px"><div><div class="m s">ARBEIT</div><div class="big y" id="ar">0</div></div><div><div class="m s">STUFEN ZUR WURZEL</div><div class="big" id="st">–</div></div><div><div class="m s">FPS</div><div class="big" id="fp">–</div></div></div>
   <div class="r s" id="ch" style="margin-top:8px"></div><div class="m s" style="margin-top:6px">Pumpe kostet Arbeit, Verwurzeln gibt sie frei. Werte sind immer 3^k (1 bis 729).</div></div>
  <div class="p"><h2>ORDNER D:\9 · PRÜFEN (nur Name + Größe)</h2><input type="file" id="hf" multiple webkitdirectory><div class="m s" id="ht" style="margin-top:6px">Wähle den Ordner D:\9.</div><pre id="lg" style="margin-top:8px"></pre></div>
 </div></div></div>
<script>
"use strict";
const $=id=>document.getElementById(id), R=Math.random;
const FL=[["EG","EG · Glaskugel (real)"],["K1","K1 · Pyramide"],["K2","K2 · Würfel"],["K3","K3 · Zylinder"]];
const ITEMS=[["Nc Root Control Center",1,3],["Nc Os Toolator",1,9],["Nc Os Ctrl Toolator",1,81],["Nc Os Ctrl.ler Toolator",1,3],["Nc Os Destillat Physik",1,9],["Nc Src Setup Alle",1,81],
 ["Bio Bios Biosen Aufersteh",2,3],["Pyton Beos Editor",2,9],["El Burro Entschlackter",2,81],["Attack Run Angriff Beste",2,3],["9k Fuhrung Eigene Statt",2,9],["All Er Alle Regeln",2,81],
 ["Pq Max Power Stage",3,3],["Maus Gefuhrt Gpu Ns",3,9],["Mc Fly 81 729",3,81],["Zoog Hdf Sortieromat",3,3],["Net Vol Wurzel",3,9],["Real Pc Hub Continuum",3,81],["Our Puzzle Dreieck Eck",3,3]].map(([n,f,v])=>({n,key:n.toLowerCase().replace(/[^a-z0-9]/g,""),at:f,val:v,size:null,found:false,stack:[]}));
let floor=0,sel=0,arbeit=162,busy=false,flash=0;
const say=m=>{ const l=$("lg"); l.textContent+=(l.textContent?"\n":"")+new Date().toTimeString().slice(0,8)+" "+m; l.scrollTop=l.scrollHeight; };
const vis=()=>ITEMS.map((it,i)=>[it,i]).filter(([it])=>floor===0||it.at===floor);
function render(){
  const v=vis(); if(!v.some(([,i])=>i===sel)) sel=v.length?v[0][1]:-1;
  $("pl").innerHTML=FL.map((f,k)=>"<div class='row"+(k===floor?" a":"")+"' data-f='"+k+"'>"+(k?"▤ ":"⌂ ")+f[1]+" <span class=m>("+(k?ITEMS.filter(i=>i.at===k).length:ITEMS.length)+")</span></div>").join("");
  $("pr").innerHTML=v.map(([it,i])=>"<div class='row"+(i===sel?" a":"")+"' data-i='"+i+"'>"+(it.found?"✓":"·")+" "+it.n+" <span class=y>"+it.val+"</span> <span class=m>"+FL[it.at][0]+(it.size!=null?" · "+(it.size/1024).toFixed(0)+" KB":"")+"</span></div>").join("")||"<div class=m>leer</div>";
  const it=ITEMS[sel]; $("ch").innerHTML=[729,243,81,27,9,3,1].map(x=>"<span class=ch style='"+(it&&x===it.val?"border-color:var(--y);color:var(--y)":"")+"'>"+x+"</span>").join(" → ");
  $("ar").textContent=arbeit; $("st").textContent=it?Math.round(Math.log(it.val)/Math.log(3)):"–"; $("cF").textContent=FL[floor][1];
  [...$("pl").children].forEach(()=>{}); ["bP","bW","bK","bL"].forEach(b=>$(b).disabled=busy||sel<0);
}
$("pl").onclick=e=>{ const r=e.target.closest(".row"); if(!r||busy) return; floor=+r.dataset.f; render(); };
$("pr").onclick=e=>{ const r=e.target.closest(".row"); if(!r) return; sel=+r.dataset.i; render(); };
/* Operationen: alles bleibt Wurzel (3^k) */
function pump(){ if(busy||sel<0) return; const it=ITEMS[sel], n=Math.min(729,it.val*3), d=n-it.val;
  if(!d) return say("Pumpe: Grenze 729"); if(arbeit<d) return say("Pumpe: zu wenig Arbeit ("+arbeit+" < "+d+")"); arbeit-=d; it.val=n; say("PUMPE "+it.n+" → "+n); render(); }
function verwurzeln(){ if(busy||sel<0) return; const it=ITEMS[sel], n=Math.max(1,Math.floor(it.val/3)), d=it.val-n;
  if(!d) return say("schon Wurzel 1"); arbeit+=d; it.val=n; say("VERWURZELT "+it.n+" → "+n+" · +"+d+" Arbeit"); render(); }
function katapult(){ if(busy||sel<0) return; const it=ITEMS[sel], to=+$("kt").value; if(to===it.at) return say("Katapult: schon dort");
  if(arbeit<it.val) return say("Katapult: zu wenig Arbeit ("+arbeit+" < "+it.val+")"); arbeit-=it.val; say("KATAPULT "+it.n+" "+FL[it.at][0]+" → "+FL[to][0]); it.at=to; floor=to; flash=1; render(); }
function pipeline(){ if(busy||sel<0) return; const it=ITEMS[sel], route=[0,1,2,3,2,1,0]; let k=0; busy=true; it.at=0; floor=0; it.stack=[];
  say("PIPELINE "+it.n+" · in in in · ni ni ni · Start "+it.val);
  const tick=()=>{ if(k>=6){ busy=false; say("PIPELINE ENDE · Wert "+it.val+" · Arbeit "+arbeit); render(); return; }
    const from=route[k], to=route[k+1];
    if(to>from){ it.stack.push(it.val); const n=Math.max(1,Math.floor(it.val/3)); arbeit+=it.val-n; it.val=n; say("in  "+FL[from][0]+" → "+FL[to][0]+" · Wurzel "+n); }
    else { const p=it.stack.pop(), d=p-it.val; if(arbeit<d){ say("ni  gestoppt: Arbeit "+arbeit+" < "+d); busy=false; render(); return; } arbeit-=d; it.val=p; say("ni  "+FL[from][0]+" → "+FL[to][0]+" · Wert "+p); }
    it.at=to; floor=to; flash=.6; k++; render(); setTimeout(tick,650); };
  tick(); }
$("bP").onclick=pump; $("bW").onclick=verwurzeln; $("bK").onclick=katapult; $("bL").onclick=pipeline;
addEventListener("keydown",e=>{ if(/INPUT|SELECT/.test(e.target.tagName)) return; const f={F2:pump,F3:verwurzeln,F4:katapult,F5:pipeline}[e.key];
  if(f){ e.preventDefault(); f(); } else if(e.key==="ArrowDown"||e.key==="ArrowUp"){ e.preventDefault(); const v=vis(), p=v.findIndex(([,i])=>i===sel), q=v[Math.max(0,Math.min(v.length-1,p+(e.key==="ArrowDown"?1:-1)))]; if(q){ sel=q[1]; render(); } } });
$("hf").onchange=e=>{ const fs=[...e.target.files]; ITEMS.forEach(i=>{ i.found=false; i.size=null; });
  fs.forEach(f=>{ const b=f.name.toLowerCase().replace(/\.[^.]*$/,"").replace(/[^a-z0-9]/g,""); const it=ITEMS.find(i=>!i.found&&b.includes(i.key)); if(it){ it.found=true; it.size=f.size; } });
  const n=ITEMS.filter(i=>i.found).length; $("ht").textContent=n+"/"+ITEMS.length+" Wurzeln gefunden · "+fs.length+" Dateien im Ordner"+(n<ITEMS.length?" · fehlt: "+ITEMS.filter(i=>!i.found).map(i=>i.n).join(", "):""); say("D:\\9 geprüft · "+n+"/"+ITEMS.length); render(); };
/* ===== GPU: Glaskugel, von NC geführt ===== */
const cv=$("cv"), gl=cv.getContext("webgl"), PTS=[14000,7000,3000,1000], QV=[100,55,28,16]; let lvl=1,hist=[],since=0,frame=0,cnt=0,gpu="kein WebGL",uT,uSz,uOn,uFl,buf;
if(gl){
  const d=gl.getExtension("WEBGL_debug_renderer_info"); gpu=d?gl.getParameter(d.UNMASKED_RENDERER_WEBGL):"GPU";
  const sh=(t,s)=>{ const o=gl.createShader(t); gl.shaderSource(o,s); gl.compileShader(o); return o; }, pr=gl.createProgram();
  gl.attachShader(pr,sh(gl.VERTEX_SHADER,`attribute vec4 p;uniform float t,sz,fl;uniform vec4 on;varying vec4 c;
  void main(){vec3 q=p.xyz;float a=t*.4,cs=cos(a),sn=sin(a);q=vec3(cs*q.x+sn*q.z,q.y,-sn*q.x+cs*q.z);float cb=cos(.45),sb=sin(.45);q=vec3(q.x,cb*q.y-sb*q.z,sb*q.y+cb*q.z);
  gl_Position=vec4(q.xy*.9,0.,1.);gl_PointSize=sz;float id=p.w;float b=id<.5?on.x:id<1.5?on.y:id<2.5?on.z:on.w;
  vec3 col=id<.5?vec3(.6,.85,1.):id<1.5?vec3(1.,.82,.1):id<2.5?vec3(.33,.9,.54):vec3(1.,.33,.44);c=vec4(col*(.3+.7*b)+vec3(fl*.4),.3+.7*b);}`));
  gl.attachShader(pr,sh(gl.FRAGMENT_SHADER,`precision mediump float;varying vec4 c;void main(){vec2 d=gl_PointCoord-.5;if(dot(d,d)>.25)discard;gl_FragColor=c;}`));
  gl.linkProgram(pr); gl.useProgram(pr); buf=gl.createBuffer(); gl.bindBuffer(gl.ARRAY_BUFFER,buf);
  const loc=gl.getAttribLocation(pr,"p"); gl.enableVertexAttribArray(loc); gl.vertexAttribPointer(loc,4,gl.FLOAT,false,0,0);
  uT=gl.getUniformLocation(pr,"t"); uSz=gl.getUniformLocation(pr,"sz"); uOn=gl.getUniformLocation(pr,"on"); uFl=gl.getUniformLocation(pr,"fl");
  gl.enable(gl.BLEND); gl.blendFunc(gl.SRC_ALPHA,gl.ONE);
}
function build(){ if(!gl) return; const n=PTS[lvl], a=[];
  for(let i=0;i<n*1.4;i++){ let x=R()*2-1,y=R()*2-1,z=R()*2-1; const l=Math.hypot(x,y,z)||1; a.push(x/l*.95,y/l*.95,z/l*.95,0); }       // Glas
  for(let i=0;i<n;i++){ const x=R()-.5,z=R()-.5,m=Math.max(Math.abs(x),Math.abs(z)); a.push(x*.5-.5,(-.25+.55*(1-2*m))*1,z*.5,1); }       // Pyramide
  for(let i=0;i<n;i++){ const ax=Math.floor(R()*3),s=R()<.5?-.2:.2,u=(R()-.5)*.4,v=(R()-.5)*.4; const p=[u,v,v]; p[ax]=s; if(ax===0)p[1]=u,p[2]=v; else if(ax===1)p[0]=u,p[2]=v; else p[0]=u,p[1]=v; a.push(p[0],p[1],p[2],2); } // Würfel
  for(let i=0;i<n;i++){ const th=R()*6.2832,cap=R()<.15,rr=cap?Math.sqrt(R())*.2:.2; a.push(.55+rr*Math.cos(th),cap?(R()<.5?-.25:.25):(R()-.5)*.5,rr*Math.sin(th),3); }  // Zylinder
  gl.bufferData(gl.ARRAY_BUFFER,new Float32Array(a),gl.DYNAMIC_DRAW); cnt=a.length/4; }
build();
let t=0,last=0;
function loop(now){ const dt=last?now-last:16.7; last=now; t+=dt/1000; frame++; since++; hist.push(dt); if(hist.length>120) hist.shift();
  if(gl){ const o=floor===0?[1,1,1]:[floor===1?1:.12,floor===2?1:.12,floor===3?1:.12]; flash*=.94;
    gl.viewport(0,0,cv.width,cv.height); gl.clearColor(0,0,0,1); gl.clear(gl.COLOR_BUFFER_BIT);
    gl.uniform1f(uT,t); gl.uniform1f(uSz,Math.max(1.6,6-lvl*1.2)); gl.uniform4f(uOn,.55,o[0],o[1],o[2]); gl.uniform1f(uFl,flash); gl.drawArrays(gl.POINTS,0,cnt); }
  if(frame%60===0){ const a=hist.slice(-60).reduce((s,x)=>s+x,0)/Math.min(60,hist.length);
    if(a>20&&lvl<PTS.length-1){ lvl++; since=0; build(); say("GPU ↓ Stufe "+lvl+" · Ø "+a.toFixed(1)+" ms"); }
    else if(a<17.6&&lvl>0&&since>300){ lvl--; since=0; build(); say("GPU ↑ Stufe "+lvl+" · Ø "+a.toFixed(1)+" ms"); } }
  requestAnimationFrame(loop); }
setInterval(()=>{ const a=hist.length?hist.slice(-60).reduce((s,x)=>s+x,0)/Math.min(60,hist.length):0, fps=a?1000/a:0, sc=Math.round(Math.min(fps,60)/60*QV[lvl]);
  $("fp").textContent=fps?fps.toFixed(0):"–"; $("cS").textContent="SC "+sc; $("cS").style.color=sc>=70?"var(--g)":sc>=30?"var(--y)":"var(--r)"; $("cG").textContent=gl?"GPU: "+gpu.slice(0,30):"kein WebGL";
  $("gi").textContent="NC führt die GPU: Stufe "+lvl+" · "+(cnt||0).toLocaleString("de")+" Punkte · "+(floor===0?"EG zeigt alle drei Körper":FL[floor][1]+" leuchtet"); },300);
render(); say("COMMAND.ER bereit · EG + K1 K2 K3 · Wurzeln 3^k"); requestAnimationFrame(loop);
</script></body></html>

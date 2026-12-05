index.html
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<title>Our Flower World</title>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Caveat:wght@500;700&display=swap">
<style>
:root{--bg:#1c0f1e;--glow:#4a2040;--ink:#fff1f4;--soft:#e7b9c8;--card:#fff6f4;--cardink:#5a1f38;color-scheme:dark}
html,body{height:100%;margin:0;overflow:hidden;background:var(--bg);color:var(--ink);font-family:"Caveat",cursive}
#wrap{position:relative;height:100%;background:radial-gradient(circle at 50% 50%,var(--glow),var(--bg) 70%)}
[hidden]{display:none!important}
canvas{position:absolute;inset:0;width:100%;height:100%;touch-action:none;cursor:grab}
canvas:focus-visible{outline:2px solid var(--soft);outline-offset:-4px}
footer{position:absolute;left:0;right:0;bottom:18px;text-align:center;pointer-events:none;padding:0 16px}
h2{margin:0 0 6px;font:400 clamp(32px,9vw,48px)/1.2 "Caveat",cursive;color:var(--ink);transform:rotate(-1.5deg)}
#note{position:absolute;bottom:100%;left:50%;transform:translateX(-50%);box-sizing:border-box;width:max-content;max-width:min(22em,calc(100% - 32px));margin:0 0 6px;padding:12px 20px;border-radius:24px;background:var(--card);color:var(--cardink);font-size:24px;line-height:1.3}
button{pointer-events:auto;font:700 23px "Caveat",cursive;color:var(--cardink);background:var(--card);border:0;border-radius:30px;padding:6px 22px;cursor:pointer}
button:focus-visible{outline:3px solid var(--soft);outline-offset:2px}
#letter{position:absolute;inset:0;z-index:2;display:flex;padding:24px 16px;background:rgba(28,15,30,.75);overflow-y:auto}
#letter div{margin:auto;max-width:24em;background:var(--card);color:var(--cardink);border-radius:18px;padding:22px 22px 20px;text-align:center;font-size:24px;line-height:1.3}
#letter p{margin:0 0 14px}
#letter button{background:var(--cardink);color:var(--card)}
</style>
</head>
<body>
<div id="wrap">
<canvas id="c" tabindex="0" aria-label="A spinning globe of pink roses and lilies. Drag or use arrow keys to turn it."></canvas>
<footer><div id="note" aria-live="polite" hidden></div><h2>happy 6 months ♥</h2><button id="open">read this ♥</button></footer>
<div id="letter" role="dialog" aria-modal="true" aria-label="A letter for you" hidden><div>
<p>I love your eyes, and that smile that gets me every time. I love your beautiful hair, the way you smell, and how beautiful you are from head to toe, body and all. But what I love most is the heart that comes with it.</p>
<p>You're my favourite person to laugh with, talk to and do absolutely nothing with. I love that we started as friends, and I don't want to lose that part of us. I just want all the rest too, officially.</p>
<p>love, me ♥</p>
<button id="close">close ♥</button>
</div></div>
</div>
<script>
const NOTES=["i love you ♥","i love your smile","i love your laugh","i love how you make me feel","i love talking to you about nothing","i love that you're mine","i love you more than yesterday","ok i really like you. like a lot.","6 months and you still give me butterflies","these ones won't wilt :)","you're my favourite person","thank you for putting up with me haha","i'd pick you again. every time.","can we do 6 more? and then lots more after that"];

const cv=document.getElementById('c'),ctx=cv.getContext('2d'),note=document.getElementById('note');
const TAU=Math.PI*2;
let seed=7;const rnd=()=>(seed=(seed*16807)%2147483647)/2147483647;
function sprite(draw){const s=document.createElement('canvas');s.width=s.height=320;const g=s.getContext('2d');g.translate(160,160);g.scale(1.6,1.6);draw(g);return s}
function shadow(g,b){g.shadowColor='rgba(60,5,35,.38)';g.shadowBlur=b;g.shadowOffsetY=2}
function rose(h,s,l){return sprite(g=>{
  const rings=[[6,66,48],[6,53,41],[5,42,34],[5,31,27],[4,22,21],[3,14,15]];
  rings.forEach(([n,d,w],i)=>{
    for(let k=0;k<n;k++){
      g.save();g.rotate(k/n*TAU+i*.7+rnd()*.25);
      const L=l-8+i*0.5,gr=g.createLinearGradient(0,0,0,-d-12);
      gr.addColorStop(0,`hsl(${h-6},${s}%,${L-18+i}%)`);gr.addColorStop(.65,`hsl(${h},${s}%,${L}%)`);gr.addColorStop(1,`hsl(${h+4},${s}%,${Math.min(94,L+16)}%)`);
      g.fillStyle=gr;shadow(g,9);
      g.beginPath();g.moveTo(0,4);
      g.bezierCurveTo(-w*1.2,-d*.2,-w,-d*1.12,-w*.2,-d);
      g.quadraticCurveTo(0,-d*.93,w*.2,-d);
      g.bezierCurveTo(w,-d*1.12,w*1.2,-d*.2,0,4);g.fill();g.restore();
    }
  });
  g.lineCap='round';
  for(let i=0;i<7;i++){const r=2+i*1.7,a=i*2.2;
    g.strokeStyle=i%2?`hsl(${h-8},${s}%,${l-26}%)`:`hsl(${h+4},${s}%,${l+8}%)`;g.lineWidth=2.4;
    g.beginPath();g.arc(Math.cos(a)*1.5,Math.sin(a)*1.5,r,a,a+3.9);g.stroke();}
})}
function lily(edge,mid,heart){return sprite(g=>{
  for(let ring=0;ring<2;ring++)for(let k=0;k<3;k++){
    g.save();g.rotate(k/3*TAU+ring*TAU/6);
    const d=ring?88:96,w=ring?35:27,gr=g.createLinearGradient(0,0,0,-d);
    gr.addColorStop(0,'#c9d977');gr.addColorStop(.2,heart);gr.addColorStop(.55,mid);gr.addColorStop(1,edge);
    g.fillStyle=gr;shadow(g,10);
    g.beginPath();g.moveTo(0,0);g.bezierCurveTo(-w*.5,-8,-w,-d*.55,0,-d);g.bezierCurveTo(w,-d*.55,w*.5,-8,0,0);g.fill();
    g.shadowColor='transparent';
    g.strokeStyle='rgba(190,60,110,.45)';g.lineWidth=1.4;g.beginPath();g.moveTo(0,-8);g.quadraticCurveTo(3,-d*.5,0,-d*.88);g.stroke();
    g.fillStyle='rgba(150,30,80,.65)';
    for(let i=0;i<16;i++){g.beginPath();g.arc((rnd()-.5)*w*.7,-14-rnd()*d*.38,.7+rnd()*1.1,0,TAU);g.fill();}
    g.restore();
  }
  for(let k=0;k<6;k++){g.save();g.rotate(k/6*TAU+.5);
    g.strokeStyle='#d6e08a';g.lineWidth=2;g.beginPath();g.moveTo(0,0);g.quadraticCurveTo(10,-22,4,-42);g.stroke();
    g.fillStyle='#a8481c';g.translate(4,-43);g.rotate(1.2);g.beginPath();g.ellipse(0,0,7,3,0,0,TAU);g.fill();g.restore();}
  g.fillStyle='#b9cf5c';g.beginPath();g.arc(0,0,5,0,TAU);g.fill();
})}
const leaf=sprite(g=>{
  for(let k=0;k<3;k++){g.save();g.rotate(k/3*TAU);
    const gr=g.createLinearGradient(-30,0,30,-90);gr.addColorStop(0,'#1f4231');gr.addColorStop(1,'#5d8a5a');
    g.fillStyle=gr;shadow(g,6);g.beginPath();g.moveTo(0,0);g.bezierCurveTo(-42,-24,-32,-72,0,-96);g.bezierCurveTo(32,-72,42,-24,0,0);g.fill();
    g.strokeStyle='rgba(200,230,180,.35)';g.lineWidth=1.5;g.beginPath();g.moveTo(0,-4);g.lineTo(0,-84);g.stroke();g.restore();}
});
const roses=[rose(342,78,72),rose(336,72,64),rose(348,85,80),rose(332,68,69)];
const lilies=[lily('#fffafc','#ffe3ee','#f490b8'),lily('#fff','#fff6f0','#ffc6d8'),lily('#ffd9e8','#f79bc0','#e05a91')];

const norm=v=>{const m=Math.hypot(...v);return v.map(a=>a/m)};
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
const items=[];
function scatter(count,offset,make){
  const golden=Math.PI*(3-Math.sqrt(5));
  for(let i=0;i<count;i++){
    const y=1-(i+.5)/count*2,r=Math.sqrt(1-y*y),a=i*golden+offset,n=[Math.cos(a)*r,y,Math.sin(a)*r];
    let u=norm(cross(Math.abs(n[1])>.9?[1,0,0]:[0,1,0],n)),v=cross(n,u);
    const t=rnd()*TAU,c=Math.cos(t),s=Math.sin(t);
    items.push({n,u:u.map((q,j)=>q*c+v[j]*s),v:v.map((q,j)=>v[j]*c-u[j]*s),...make(i)});
  }
}
scatter(150,1.3,()=>({img:leaf,size:.24,lift:.98,flower:false}));
scatter(130,0,i=>i%3===1
  ?{img:lilies[(i/3|0)%3],size:.25+rnd()*.04,lift:1.07,flower:true}
  :{img:roses[i%4],size:.22+rnd()*.035,lift:1.02+rnd()*.02,flower:true});

let M=[[1,0,0],[0,1,0],[0,0,1]];
function turn(ax,ay){
  let c=Math.cos(ay),s=Math.sin(ay),[a,b,d]=M;
  M=[a.map((q,i)=>c*q+s*d[i]),b,d.map((q,i)=>c*q-s*a[i])];
  c=Math.cos(ax);s=Math.sin(ax);[a,b,d]=M;
  M=[a,b.map((q,i)=>c*q+s*d[i]),d.map((q,i)=>c*q-s*b[i])];
  M[0]=norm(M[0]);M[2]=norm(cross(M[0],M[1]));M[1]=cross(M[2],M[0]);
}
const rot=p=>M.map(r=>r[0]*p[0]+r[1]*p[1]+r[2]*p[2]);
turn(.3,0);

let W,H,dpr,zoom=1,vx=0,vy=0,last=0,idleAt=0,hits=[];
const calm=matchMedia('(prefers-reduced-motion: reduce)').matches;
function size(){dpr=Math.min(devicePixelRatio||1,2);W=cv.clientWidth;H=cv.clientHeight;cv.width=W*dpr;cv.height=H*dpr}
addEventListener('resize',size);size();
const petals=Array.from({length:calm?0:22},()=>({x:rnd(),y:rnd(),s:4+rnd()*6,v:.025+rnd()*.035,p:rnd()*TAU}));

const ptr=new Map();let moved=0,pinch=0;
cv.addEventListener('pointerdown',e=>{cv.setPointerCapture(e.pointerId);if(!ptr.size)moved=0;ptr.set(e.pointerId,[e.clientX,e.clientY]);vx=vy=0;pinch=0;if(ptr.size>1)moved=99});
cv.addEventListener('pointermove',e=>{
  const p=ptr.get(e.pointerId);if(!p)return;
  const dx=e.clientX-p[0],dy=e.clientY-p[1];ptr.set(e.pointerId,[e.clientX,e.clientY]);moved+=Math.abs(dx)+Math.abs(dy);
  if(ptr.size>1){const [a,b]=[...ptr.values()],d=Math.hypot(a[0]-b[0],a[1]-b[1]);if(pinch)setZoom(zoom*d/pinch);pinch=d;return}
  const k=1/(radius()||1);vy=dx*k;vx=dy*k;turn(vx,vy);idleAt=performance.now();
});
function up(e){
  if(!ptr.delete(e.pointerId))return;pinch=0;idleAt=performance.now();
  if(e.type==='pointerup'&&moved<10&&!ptr.size){vx=vy=0;tap(e)}
}
cv.addEventListener('pointerup',up);cv.addEventListener('pointercancel',up);
cv.addEventListener('wheel',e=>{e.preventDefault();setZoom(zoom*Math.exp(-e.deltaY*.0015))},{passive:false});
cv.addEventListener('keydown',e=>{
  const k={ArrowLeft:[0,-.15],ArrowRight:[0,.15],ArrowUp:[-.15,0],ArrowDown:[.15,0]}[e.key];
  if(k){e.preventDefault();turn(...k);idleAt=performance.now()}
  if(e.key==='Enter'||e.key===' '){e.preventDefault();say()}
});
const setZoom=z=>zoom=Math.max(.7,Math.min(2.6,z));
const radius=()=>Math.min(W*.4,H*.26)*zoom;

let ni=0,timer,hearts=[];
const letter=document.getElementById('letter'),opener=document.getElementById('open'),closer=document.getElementById('close');
opener.onclick=()=>{note.hidden=true;letter.hidden=false;letter.scrollTop=0;closer.focus({preventScroll:true})};
closer.onclick=()=>{letter.hidden=true;opener.focus()};
letter.onkeydown=e=>{if(e.key==='Escape')closer.onclick()};
function say(){note.textContent=NOTES[ni++%NOTES.length];note.hidden=false;clearTimeout(timer);timer=setTimeout(()=>note.hidden=true,5000)}
function tap(e){
  const b=cv.getBoundingClientRect(),x=e.clientX-b.left,y=e.clientY-b.top;
  for(let i=hits.length-1;i>=0;i--){const h=hits[i];
    if(Math.hypot(x-h[0],y-h[1])<h[2]){say();for(let k=0;k<7;k++)hearts.push({x:x+(Math.random()-.5)*50,y:y+(Math.random()-.5)*20,t:0,s:14+Math.random()*14});return}}
}

function frame(now){
  const dt=Math.min(.05,(now-last)/1000||0);last=now;
  if(!ptr.size){
    turn(vx,vy);const f=Math.pow(.04,dt);vx*=f;vy*=f;
    if(!calm&&now-idleAt>1500)turn(0,dt*.18);
  }
  ctx.setTransform(dpr,0,0,dpr,0,0);ctx.clearRect(0,0,W,H);
  const R=radius(),cx=W/2,cy=H/2;
  const halo=ctx.createRadialGradient(cx,cy,R*.9,cx,cy,R*1.5);halo.addColorStop(0,'rgba(255,150,190,.28)');halo.addColorStop(1,'rgba(255,150,190,0)');
  ctx.fillStyle=halo;ctx.fillRect(0,0,W,H);
  const list=items.map(it=>({it,n:rot(it.n)})).filter(o=>o.n[2]>-.28).sort((a,b)=>a.n[2]*a.it.lift-b.n[2]*b.it.lift);
  let core=false;hits=[];
  const drawCore=()=>{const g=ctx.createRadialGradient(cx-R*.3,cy-R*.4,R*.1,cx,cy,R);g.addColorStop(0,'#4f7a52');g.addColorStop(1,'#173326');ctx.setTransform(dpr,0,0,dpr,0,0);ctx.fillStyle=g;ctx.beginPath();ctx.arc(cx,cy,R*.97,0,TAU);ctx.fill();core=true};
  for(const {it,n} of list){
    if(!core&&n[2]>.1)drawCore();
    const u=rot(it.u),v=rot(it.v),x=cx+n[0]*R*it.lift,y=cy+n[1]*R*it.lift,k=R*it.size*2/320*(it.flower?1.03:1.15);
    ctx.setTransform(dpr*u[0]*k,dpr*u[1]*k,dpr*v[0]*k,dpr*v[1]*k,dpr*x,dpr*y);
    ctx.drawImage(it.img,-160,-160);
    if(it.flower&&n[2]>.25)hits.push([x,y,R*it.size*.7]);
  }
  ctx.setTransform(dpr,0,0,dpr,0,0);
  const shade=ctx.createRadialGradient(cx-R*.35,cy-R*.45,R*.2,cx,cy,R*1.12);
  shade.addColorStop(0,'rgba(255,230,240,.12)');shade.addColorStop(.6,'rgba(40,0,30,0)');shade.addColorStop(1,'rgba(40,0,30,.5)');
  ctx.globalCompositeOperation='source-atop';ctx.fillStyle=shade;ctx.fillRect(cx-R*1.4,cy-R*1.4,R*2.8,R*2.8);
  ctx.globalCompositeOperation='source-over';
  for(const p of petals){p.y+=p.v*dt;p.p+=dt;if(p.y>1.05){p.y=-.05;p.x=Math.random()}
    ctx.save();ctx.translate(p.x*W+Math.sin(p.p)*18,p.y*H);ctx.rotate(p.p);ctx.fillStyle='rgba(255,170,200,.6)';
    ctx.beginPath();ctx.ellipse(0,0,p.s,p.s*.55*(.4+Math.abs(Math.sin(p.p*1.7))),0,0,TAU);ctx.fill();ctx.restore();}
  hearts=hearts.filter(h=>(h.t+=dt)<1.6);
  for(const h of hearts){ctx.globalAlpha=1-h.t/1.6;ctx.fillStyle='#ff8fb5';ctx.font=h.s+'px serif';ctx.fillText('♥',h.x,h.y-h.t*70)}
  ctx.globalAlpha=1;
  requestAnimationFrame(frame);
}
requestAnimationFrame(frame);
</script>
</body>
</html>

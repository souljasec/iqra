const $=(q,r=document)=>r.querySelector(q),app=$('#app');
const esc=s=>String(s).replace(/[&<>"']/g,c=>`&#${c.charCodeAt(0)};`);
const IC={book:'<path d="M4 5.5A2.5 2.5 0 0 1 6.5 3H20v15H6.5A2.5 2.5 0 0 0 4 20.5z"/><path d="M4 20.5A2 2 0 0 0 6.5 22H20v-4"/>',mark:'<path d="M6 3h12v18l-6-4.5L6 21z"/>',set:'<path d="M4 7h10M18 7h2M4 17h4M12 17h8"/><circle cx="16" cy="7" r="2"/><circle cx="10" cy="17" r="2"/>',spk:'<path d="M4 9.5h3.5L12 5.5v13l-4.5-4H4z"/><path d="M15.5 9a4 4 0 0 1 0 6M18 6.5a7.5 7.5 0 0 1 0 11"/>',plus:'<path d="M12 5v14M5 12h14"/>',x:'<path d="M6 6l12 12M18 6 6 18"/>',back:'<path d="M15 5l-7 7 7 7"/>',next:'<path d="M9 5l7 7-7 7"/>',down:'<path d="M6 9l6 6 6-6"/>',ck:'<path d="M5 12.5l4.5 4.5L19 7.5"/>',find:'<circle cx="11" cy="11" r="6.5"/><path d="m16 16 4.5 4.5"/>',play:'<path d="M8 5.5v13l10.5-6.5z" fill="currentColor"/>',pause:'<path d="M8.5 6v12M15.5 6v12" stroke-width="3.4"/>',all:'<path d="M4 6h16M4 10.7h16M4 15.4h16M4 20h10"/>',one:'<path d="M4 12h16"/><path d="M4 5.5h16M4 18.5h16" opacity=".3"/>',eye:'<path d="M4 4l16 16M10 6.3A9.6 9.6 0 0 1 21 12a13 13 0 0 1-2.4 3M6.3 8A13 13 0 0 0 3 12a9.7 9.7 0 0 0 12.4 5.2"/>',fire:'<path d="M12 3c.5 3.5 4.5 5.5 4.5 10a4.5 4.5 0 0 1-9 0c0-2.2 1.2-3.6 2.3-4.6.2 1.5 1 2.6 2 3 0-3.2-.7-5.6.2-8.4z"/>'};
const ic=(n,s=24)=>`<svg width="${s}" height="${s}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${IC[n]}</svg>`;
const LN={en:'English',vi:'Tiếng Việt',id:'Bahasa Indonesia'},EN={en:'English',vi:'Vietnamese',id:'Indonesian'},BCP={en:'en-US',vi:'vi-VN',id:'id-ID'};
const LV=['','Beginner','Elementary','Intermediate'],ORDER=['Kids','Daily Life','Food','Travel','Legends','World','Sport','Art','Science','Tech','People','Jobs','Politics'];
const S={brand:'lute',theme:'light',view:'phone',learn:'en',mean:'vi',ui:'en',fs:20,hl:'yellow',font:'sans',w:'std',rate:.9,auto:false,goal:20,xp:15,route:'lib',cat:'',lvl:0,q:'',voice:{},lev:structuredClone(LEVELS),last:{en:54,vi:1001,id:2001},done:new Set([9,12,55]),pos:{54:8}};
// reader state
let T=null,SE=[],mode='text',idx=0,on=false,playing=false,run=0,follow=true,sel=null,tr=false,ov='';
const texts=()=>S.learn==='en'?TEXTS:SAMPLES[S.learn];
const other=()=>'vi';
function fixMean(){if(S.mean===S.learn)S.mean=S.learn==='en'?other():'en'}
const mins=x=>Math.max(1,Math.round((x.b.length||300)/600));
const lvl=x=>x.l?`<span class="lvl l${x.l}"><span class="bars"><i></i><i></i><i></i></span>${LV[x.l]}</span>`:'';
const meta=x=>`<span class="meta">${lvl(x)}<span>${mins(x)} min</span></span>`;
const tick=x=>S.done.has(x.id)?`<span class="tick" title="Finished">${ic('ck',17)}</span>`:'';
/* words and sentences */
function words(line,L){
  const A='a-zA-ZÀ-ÖØ-öø-ȳẠ-ỹ',abbr=L==='en'?`(?<![${A}])(?:Mrs?\\.|Dr\\.|Ms\\.|U\\.S\\.|St\\.|[ap]\\.m\\.)|`:'';
  const comp=COMPOUNDS[L].slice().sort((a,b)=>b.length-a.length).map(c=>`(?<![${A}])${c}(?![${A}])`).join('|');
  const re=new RegExp(`${abbr}${comp?comp+'|':''}[${A}]+(?:[${L==='id'?"'-":"'"}][${A}]+)*`,'giu');
  const out=[];let cur=[],p=0;const gap=s=>{if(!s)return;cur.push({g:s});if(/[.!?]/.test(s)){out.push(cur);cur=[]}};
  for(const m of line.matchAll(re)){gap(line.slice(p,m.index));cur.push({w:m[0]});p=m.index+m[0].length}
  gap(line.slice(p));if(cur.length)out.push(cur);return out}
const key=w=>w.toLowerCase(),st=w=>S.lev[S.learn][key(w)];
const kc=w=>{const n=st(w);return n===undefined?'k0':n<6?'k'+n:''};
const half=s=>(plain(s).match(/"/g)||[]).length%2?s.map(t=>t.g?{g:t.g.replace(/"/g,'')}:t):s; // one sentence out of a longer quote
const plain=s=>s.map(t=>t.w||t.g).join('').trim();
const toks=(s,i)=>s.map((t,j)=>t.w?`<span class="wd ${kc(t.w)}" data-w="${i},${j}">${esc(t.w)}</span>`:esc(t.g)).join('');
const gloss=w=>GLOSS[S.learn][key(w)]?.[S.mean];
/* screens */
const langChip=()=>`<button class="chip" data-a="lang" aria-label="I'm learning ${EN[S.learn]}. Change">${S.learn.toUpperCase()}${ic('down',18)}</button>`;
const head=()=>`<header class="hd"><span class="logo" role="img" aria-label="LuteLingo">${LOGOS[S.brand]}</span><button class="chip" data-a="goal" aria-label="${S.xp} of ${S.goal} XP today"><span class="ring" style="--v:${Math.min(100,S.xp/S.goal*100)}"></span>${S.xp}</button>${langChip()}</header>`;
const card=x=>`<button class="card" data-open="${x.id}"><span class="pic">${cover(x)}${tick(x)}</span><b>${esc(x.t)}</b>${meta(x)}</button>`;
const li=x=>`<button class="li" data-open="${x.id}"><span class="pic">${cover(x)}</span><span><b>${esc(x.t)}</b>${meta(x)}</span></button>`;
const find=()=>`<div class="find"><label>${ic('find',21)}<input id="q" type="search" placeholder="Search texts" aria-label="Search texts" value="${esc(S.q)}" autocomplete="off"></label><button class="add" data-a="add" aria-label="Add your own text">${ic('plus')}</button></div>`;
const fold=s=>s.normalize('NFD').replace(/\p{M}/gu,'').replace(/đ/gi,'d').toLowerCase();
const listHtml=xs=>xs.length?`<div class="lst">${xs.map(li).join('')}</div>`:`<p class="mute" style="padding:24px 0">No texts found. Try another word or level.</p>`;
function results(){const q=fold(S.q.trim());return texts().filter(x=>(!S.cat||x.c===S.cat)&&(!S.lvl||x.l===S.lvl)&&fold(x.t+' '+x.c).includes(q))}
function home(){const xs=texts(),r=xs.find(x=>x.id===S.last[S.learn]),due=dueL().length;
  const n=tokenize(r).length,p=Math.round((S.pos[r.id]||0)/n*100);
  return `<div class="top2"><button class="cont" data-open="${r.id}"><span class="pic">${cover(r)}<span class="go">${ic('play',28)}</span></span><span class="tx"><span class="mute sm">${p?'Continue studying':'Start reading'}</span><b>${esc(r.t)}</b>${meta(r)}<span class="track"><i style="width:${p}%"></i></span></span></button>
  <button class="rev" data-a="review"><span class="n">${due}</span><span class="g"><b>words to review</b><span class="mute sm">Flashcards, about ${Math.max(1,Math.round(due/4))} min</span></span>${ic('next',22)}</button></div>`+
  ORDER.filter(c=>xs.some(x=>x.c===c)).map(c=>`<div class="sec"><h2>${c}</h2><button data-cat="${c}" aria-label="See all ${c}">See all ${ic('next',18)}</button></div><div class="row">${xs.filter(x=>x.c===c).slice(0,10).map(card).join('')}</div>`).join('')}
const tabs=()=>`<nav class="tabs">${[['lib','book','Library'],['words','mark','My words'],['set','set','Settings']].map(([r,i,n])=>`<button data-go="${r}"${S.route===r||(r==='lib'&&S.route==='list')?' aria-current="page"':''}>${ic(i)}${n}</button>`).join('')}</nav>`;
function libPage(){return head()+`<div class="in">${find()}<div id="body">${S.q?listHtml(results()):home()}</div></div>`}
function listPage(){return `<header class="hd"><button class="ib" data-go="lib" aria-label="Back">${ic('back')}</button><h1 style="flex:1;font-size:21px">${S.cat||'All texts'}</h1>${langChip()}</header><div class="in">${find()}<div class="flt">${LV.map((n,i)=>`<button data-lvl="${i}" aria-pressed="${S.lvl===i}">${n||'All levels'}</button>`).join('')}</div><div id="body">${listHtml(results())}</div></div>`}
function wordsPage(){const L=S.lev[S.learn],e=Object.entries(L),ln=e.filter(x=>x[1]<6).sort((a,b)=>a[1]-b[1]);
  return head()+`<div class="in"><h1 style="font-size:28px;margin:2px 0 14px">My words</h1><div class="stat"><div><b>${e.filter(x=>x[1]===99).length}</b><span class="mute sm">known</span></div><div><b>${ln.length}</b><span class="mute sm">learning</span></div><div><b>${dueL().length}</b><span class="mute sm">to review</span></div></div><button class="btn block" data-a="review" style="max-width:420px">Review now</button><div class="sec"><h2>Learning in ${EN[S.learn]}</h2></div><p class="mute sm" style="margin:-6px 0 8px">Swipe a word right when you know it.</p><div class="wgrid">${ln.map(([w,n])=>`<div class="wr"><span class="wbg">${ic('ck')} Known</span><div class="wl" data-word="${esc(w)}"><span class="b k${n}">${n}</span><span class="g"><b style="font-weight:500">${esc(w)}</b><span class="mute sm" style="display:block">${esc(gloss(w)||'No sample meaning')}</span></span><button class="ib" data-say="${esc(w)}" aria-label="Listen to ${esc(w)}">${ic('spk',21)}</button><button class="ib" data-known="${esc(w)}" aria-label="Mark ${esc(w)} as known">${ic('ck',21)}</button></div></div>`).join('')}</div></div>`}
const seg=(k,opts,v,dis)=>`<span class="seg">${opts.map(([o,n])=>`<button data-set="${k}" data-v="${o}" aria-pressed="${String(v)===String(o)}"${o===dis?' disabled style="opacity:.4"':''}>${n}</button>`).join('')}</span>`;
const L3=[['en','English'],['vi','Tiếng Việt'],['id','Indonesia']];
function setPage(){const v=voices();
 return head()+`<h1 class="pt">Settings</h1><div class="in"><div class="sgrid"><div><section class="grp"><h2>Learning</h2>
 <div class="fld"><span>I'm learning</span><div class="mute sm">Changes the texts, words, flashcards and voice.</div>${seg('learn',L3,S.learn)}</div>
 <div class="fld"><span>Meanings in</span><div class="mute sm">The language you see when you tap a word.</div>${seg('mean',L3,S.mean,S.learn)}</div>
 <div class="fld"><span>Daily goal</span>${seg('goal',[10,20,30,50].map(n=>[n,n+' XP']),S.goal)}</div></section>
 <section class="grp"><h2>Reading</h2><div class="fld"><span>Text size</span>${step()}</div><div class="fld"><span>Theme</span>${seg('theme',[['light','Light'],['dim','Dim']],S.theme)}</div></section></div><div>
 <section class="grp"><h2>Sound</h2><div class="fld"><span>${EN[S.learn]} voice</span>${v.length?`<select id="voice" aria-label="Voice"><option value="">Automatic</option>${v.map(x=>`<option${S.voice[S.learn]===x.name?' selected':''}>${esc(x.name)}</option>`).join('')}</select>`:`<div class="mute sm">This device has no ${EN[S.learn]} voice yet. You can still read.</div><button class="btn q" data-a="novoice">How to add one</button>`}</div><div class="fld"><span>Speed</span>${seg('rate',[[.7,'Slow'],[.9,'Normal']],S.rate)}</div><div class="fld"><span>Play the next sentence by itself</span><div class="mute sm">Only in sentence mode.</div>${seg('auto',[[false,'Off'],[true,'On']],S.auto)}</div></section>
 <section class="grp"><h2>Account</h2><div class="fld"><span>App language</span><div class="mute sm">Menus and buttons. In this draft they stay in English.</div>${seg('ui',L3,S.ui)}</div><div class="fld"><span>Class</span><div class="mute sm">You are in: Evening class A</div><button class="btn q" data-a="na">Join with a code</button></div><div class="fld"><button class="btn q block" data-a="na">Log out</button></div></section></div></div></div>`}
const step=()=>`<span class="step"><button class="ib" data-fs="-2" aria-label="Smaller text" style="font-size:15px">A</button><span class="cnt">${S.fs} px</span><button class="ib" data-fs="2" aria-label="Larger text" style="font-size:22px">A</button></span>`;
/* reader */
function tokenize(x){return x.b.split('\n').flatMap((l,p)=>words(l,S.learn).map(s=>({s,p})))}
function openText(id,m){const x=texts().find(x=>x.id==id);if(!x.b)return toast('This is only a sample title. The text is not written yet.');
  stop();T=x;SE=tokenize(x);mode=m||mode;idx=Math.min(S.pos[x.id]||0,SE.length-1);on=false;sel=null;tr=false;follow=true;S.route='read';S.last[S.learn]=x.id;R();if(idx&&mode==='text')show(idx)}
function bodyHtml(){const fin=`<div class="fin"><button class="btn block" data-a="finish">${S.done.has(T.id)?'Finished. Back to library':'Finish text'}</button></div>`;
  if(mode==='sent')return `<div class="art"><div class="mute sm">${esc(T.t)}</div><div class="one"><div class="txt" lang="${S.learn}"><span class="snt" data-s="${idx}">${toks(half(SE[idx].s),idx)}</span></div>${tr?`<p class="tr" lang="${S.mean}">${esc(trans(idx))}</p>`:`<button class="btn q" data-a="tr" style="margin-top:16px">Translate sentence</button>`}</div>${idx===SE.length-1?fin:''}</div>`;
  let h='',p=-1;SE.forEach((x,i)=>{if(x.p!==p){h+=(p<0?'':'</p>')+'<p>';p=x.p}h+=`<span class="snt${on&&i===idx?' now':''}" data-s="${i}">${toks(x.s,i).trimEnd()}</span> `});
  return `<div class="art${S.w==='wide'?' w':''}"><div class="ttl"><span class="th">${cover(T)}</span><div><h1>${esc(T.t)}</h1>${meta(T)}</div></div><div class="txt" lang="${S.learn}">${h}</p></div>${fin}</div>`}
const trans=i=>SENT[T.id]?.[S.mean]?.[i]||'No sample translation for this sentence in the draft.';
function barHtml(){if(vreadyNo())return `<span class="novo">This device has no ${EN[S.learn]} voice. <button data-a="novoice">How to add one</button></span>${mode==='sent'?`<span class="ctl">${arrows()}</span>`:''}${modeSeg()}`;
  return `<span class="ctl">${arrows(`<button class="pl" data-a="play" aria-label="${playing?'Pause':'Play'}">${ic(playing?'pause':'play',27)}</button>`)}</span><span class="cnt">${idx+1}/${SE.length}</span><button class="chip" style="padding:0 10px" data-a="rate" aria-label="Speed">${S.rate}×</button>${modeSeg()}`}
const arrows=(m='')=>`<button class="ib" data-a="prev" aria-label="Previous sentence"${idx?'':' disabled'}>${ic('back',26)}</button>${m}<button class="ib" data-a="next" aria-label="Next sentence"${idx<SE.length-1?'':' disabled'}>${ic('next',26)}</button>`;
const modeSeg=()=>`<span class="seg"><button data-mode="text" aria-pressed="${mode==='text'}" aria-label="Whole text" title="Whole text">${ic('all',21)}</button><button data-mode="sent" aria-pressed="${mode==='sent'}" aria-label="One sentence" title="One sentence">${ic('one',21)}</button></span>`;
function sheetHtml(){const w=SE[sel[0]].s[sel[1]].w,n=st(w),m=gloss(w);
 return `<section class="sheet" aria-label="Word"><div class="sh1"><button class="ib sp" data-say="${esc(w)}" aria-label="Listen">${ic('spk')}</button><h2 lang="${S.learn}">${esc(key(w))}</h2><button class="ib" data-a="close" aria-label="Close">${ic('x')}</button></div>
 <div class="sh2"><p class="mean${m?'':' none'}" lang="${S.mean}">${esc(m||'No sample meaning for this word in the draft. The app looks it up.')}</p><h3>In this sentence</h3><p class="q" lang="${S.learn}">${half(SE[sel[0]].s).map((t,j)=>j===sel[1]?`<mark>${esc(t.w)}</mark>`:esc(t.w||t.g)).join('')}</p>${tr?`<p class="mute" lang="${S.mean}">${esc(trans(sel[0]))}</p>`:`<button class="btn q" data-a="tr" style="margin-top:10px">Translate sentence</button>`}</div>
 <div class="lev" role="group" aria-label="How well do you know it?"><button class="ig" data-lev="98" aria-pressed="${n===98}" aria-label="Ignore" title="Ignore">${ic('eye',21)}</button>${[1,2,3,4,5].map(i=>`<button class="k${i}" data-lev="${i}" aria-pressed="${n===i}" aria-label="Level ${i}">${i}</button>`).join('')}<button class="kn" data-lev="99" aria-pressed="${n===99}">${ic('ck',19)}Known</button></div></section>`}
function readPage(){return `<div class="rd"><header class="rt"><button class="ib" data-go="lib" aria-label="Close text">${ic('x')}</button><span class="track"><i style="width:${(idx+1)/SE.length*100}%"></i></span><button class="ib aa" data-a="aa" aria-label="Text settings">Aa</button></header><main class="rb${mode==='sent'?' sent':''}${S.font==='serif'?' ser':''}" style="--fs:${S.fs}">${bodyHtml()}</main><footer class="bar">${barHtml()}</footer>${sel?sheetHtml():''}<aside class="side">${ic('book',34)}<p>Tap a word to see its meaning here.</p></aside>${on&&!follow&&mode==='text'&&!sel?`<button class="back2" data-a="sync">Back to the sentence</button>`:''}</div>`}
/* overlays */
function ovHtml(){if(!ov)return'';let h='';
 if(ov==='lang')h=`<h2>I'm learning</h2>${['en','vi','id'].map(l=>`<button class="opt" data-set="learn" data-v="${l}" aria-pressed="${S.learn===l}"><span class="g"><b lang="${l}">${LN[l]}</b><span class="mute sm">${(l==='en'?TEXTS:SAMPLES[l]).length} texts · ${Object.values(S.lev[l]).filter(n=>n<6).length} words learning</span></span>${S.learn===l?`<span class="ck">${ic('ck')}</span>`:''}</button>`).join('')}<p class="mute sm" style="margin-top:12px">Your words are kept for each language. XP and streak are shared.</p>`;
 if(ov==='aa')h=`<h2>Text settings</h2><div class="ln1"><span>Text size</span>${step()}</div><div class="ln1"><span>Theme</span>${seg('theme',[['light','Light'],['dim','Dim']],S.theme)}</div><div class="ln1"><span>Word colour</span>${seg('hl',[['yellow',sw(['#ffdc73','#ffecb0','#fff8e0'])+'Yellow'],['green',sw(['#b5dcbc','#d6eeda','#f0f9f1'])+'Green']],S.hl)}</div><div class="ln1"><span>Font</span>${seg('font',[['sans','Standard'],['serif','<span style="font-family:Georgia,serif">Serif</span>']],S.font)}</div>${wide()?`<div class="ln1"><span>Page width</span>${seg('w',[['std','Standard'],['wide','Wide']],S.w)}</div>`:''}`;
 if(ov==='done')h=`<div class="dn"><svg width="84" height="84" viewBox="0 0 60 60" aria-hidden="true"><circle cx="30" cy="30" r="28"/><path d="m18 31 8 8 16-17"/></svg><h2>${esc(DN[0])}</h2><p class="mute" style="margin:-6px 0 20px">${esc(DN[1])}</p></div><button class="btn block" data-go="lib">Back to library</button>`;
 if(ov==='goal')h=`<h2>Today</h2><p style="font:700 34px/1.1 var(--disp)">${S.xp} / ${S.goal} XP</p><span class="track" style="height:10px;border-radius:5px"><i style="width:${Math.min(100,S.xp/S.goal*100)}%"></i></span><p class="mute" style="margin:16px 0 18px;display:flex;gap:6px;align-items:center">${ic('fire',22)} 1 day streak</p><button class="btn q block" data-a="shut">Close</button>`;
 if(ov==='novoice')h=`<h2>Add a ${EN[S.learn]} voice</h2><p><b>iPhone, iPad:</b> Settings, Accessibility, Spoken Content, Voices.</p><p style="margin:10px 0 18px"><b>Android:</b> Settings, Text-to-speech, install voice data.</p><button class="btn block" data-a="shut">OK</button>`;
 return `<div class="ov"><section class="pop" role="dialog" aria-modal="true"><span class="grab" aria-hidden="true"></span>${h}</section></div>`}
/* render */
function R(keep){const y=keep?$('.page,.rb',app)?.scrollTop:0,hadS=$('.sheet:not(.bye)',app),hadO=$('.ov:not(.bye)',app);
 $('#frame').className='frame'+(S.view==='wide'?' wide':'');app.dataset.h=S.hl;app.dataset.b=S.brand;app.dataset.t=S.theme;
 app.innerHTML=(S.route==='read'?readPage():S.route==='rev'?revPage():`<div class="shell"><main class="page">${{lib:libPage,list:listPage,words:wordsPage,set:setPage}[S.route]()}</main>${tabs()}</div>`)+ovHtml();
 if(hadS)$('.sheet',app)?.classList.add('still');if(hadO)$('.ov',app)?.classList.add('still');
 const sc=$('.page,.rb',app);if(y)sc.scrollTop=y;
 if(sel){const el=$(`[data-w="${sel}"]`,app);el?.classList.add('sel');reveal(el)}
 if(S.route==='read')for(const e of['wheel','touchmove'])sc.addEventListener(e,()=>{if(playing&&follow&&mode==='text'){follow=false;upd(0)}},{passive:true})}
function reveal(el){const sh=$('.sheet',app),rb=$('.rb',app);if(!el||wide())return;rb.style.paddingBottom=sh.offsetHeight+30+'px';const over=el.getBoundingClientRect().bottom+16-(app.getBoundingClientRect().bottom-sh.getBoundingClientRect().height);if(over>0)rb.scrollTop+=over}
function show(i){const el=$(`[data-s="${i}"]`,app);if(!el)return;const rb=$('.rb',app),a=el.getBoundingClientRect(),b=rb.getBoundingClientRect();if(a.top<b.top+20||a.bottom>b.bottom-60)rb.scrollTop+=a.top-b.top-b.height*.28}
let tt,undo=null;function toast(m,u){$('.toast',app)?.remove();undo=u;app.insertAdjacentHTML('beforeend',`<div class="toast" role="status">${esc(m)}${u?'<button data-a="undo">Undo</button>':''}</div>`);clearTimeout(tt);tt=setTimeout(()=>$('.toast',app)?.remove(),u?5000:2600)}
/* speech: the device's own voices, one sentence at a time */
const syn=window.speechSynthesis;
const voices=(l=S.learn)=>(syn?.getVoices()||[]).filter(v=>v.lang.toLowerCase().replace('_','-').startsWith(l)||l==='id'&&/^in/i.test(v.lang)).filter(v=>!/^(Albert|Bad News|Bahh|Bells|Boing|Bubbles|Cellos|Good News|Jester|Organ|Superstar|Trinoids|Whisper|Wobble|Zarvox)/.test(v.name));
const vreadyNo=()=>!syn||syn.getVoices().length>0&&!voices().length;
const pick=()=>{const v=voices();return v.find(x=>x.name===S.voice[S.learn])||v.find(x=>/^Samantha/.test(x.name))||v.find(x=>x.lang.replace('_','-')===BCP[S.learn]&&x.localService)||v[0]};
function utter(t){const u=new SpeechSynthesisUtterance(t);u.lang=BCP[S.learn];u.rate=S.rate;const v=pick();if(v)u.voice=v;return u}
function stop(){run++;playing=false;syn?.cancel()}
function say(w){stop();syn?.speak(utter(w))}
function playAt(i,dir){run++;const me=run,ch=i!==idx;syn.cancel();idx=i;S.pos[T.id]=i;on=true;playing=true;sel=null;if(ch)tr=false;upd(ch?dir||1:0);if(follow)show(i);
 const s=SE[i].s,u=utter(plain(s));let at=0;const map=s.map(t=>{const a=at;at+=(t.w||t.g).length;return a});
 u.onboundary=e=>{if(me!==run||e.name&&e.name!=='word')return;const j=map.findLastIndex((a,k)=>a<=e.charIndex&&s[k].w);$('.say',app)?.classList.remove('say');$(`[data-w="${i},${j}"]`,app)?.classList.add('say')};
 u.onend=()=>{if(me!==run)return;if(i<SE.length-1&&(mode==='text'||S.auto))playAt(i+1);else{playing=false;upd(0)}};
 u.onerror=()=>{if(me===run){playing=false;upd(0)}};syn.speak(u)}
function move(d){const i=Math.max(0,Math.min(SE.length-1,idx+d));if(i===idx)return;tr=false;follow=true;if(playing)playAt(i,d);else{stop();idx=i;S.pos[T.id]=i;on=true;sel=null;upd(d);show(i)}}
function go(r){stop();sel=null;ov='';S.q='';if(r==='lib'){S.cat='';S.lvl=0}S.route=r;R()}
const ACT={lang:()=>{ov='lang';R(1)},goal:()=>{ov='goal';R(1)},aa:()=>{ov='aa';R(1)},novoice:()=>{ov='novoice';R(1)},shut:()=>closeOv(),undo:()=>{const u=undo;$('.toast',app)?.remove();u?.()},flip:()=>flip(),yes:()=>answer(1),no:()=>answer(0),add:()=>toast('Adding a text keeps today\'s form, in the new style. Not in this draft.'),review:()=>nav(startRev,'fwd'),na:()=>toast('Not in this draft.'),
 close:()=>closeSheet(),tr:()=>{tr=true;R(1)},play:()=>{if(playing){stop();upd(0)}else{follow=true;playAt(idx)}},prev:()=>move(-1),next:()=>move(1),rate:()=>{S.rate={.7:.9,.9:1.1,1.1:.7}[S.rate];playing?playAt(idx):R(1)},sync:()=>{follow=true;upd(0);show(idx)},
 finish:()=>{const n=!S.done.has(T.id);S.done.add(T.id);delete S.pos[T.id];if(!n)return nav(()=>go('lib'),'back');S.xp+=10;stop();sel=null;DN=['Text finished','+10 XP. '+(S.xp>=S.goal?'Daily goal reached.':`${S.goal-S.xp} XP to your daily goal.`)];ov='done';navigator.vibrate?.(20);R(1)}};
function setv(k,v){if(k==='learn'){const r=S.route;stop();S.learn=v;fixMean();S.cat='';S.q='';ov='';if(r==='list')S.route='lib';R();toast(`Now learning ${EN[v]}. Meanings in ${EN[S.mean]}.`);return}
 S[k]=k==='rate'||k==='goal'?+v:k==='auto'?v==='true':v;if(k==='theme')$('#d-theme').value=v;R(1)}
const sw=c=>`<span class="sw">${c.map(x=>`<i style="background:${x}"></i>`).join('')}</span>`,wide=()=>app.clientWidth>=760;
app.addEventListener('click',e=>{if(e.target.classList.contains('ov'))return ov==='done'?0:closeOv();
 const b=e.target.closest('[data-a],[data-go],[data-open],[data-cat],[data-lvl],[data-set],[data-mode],[data-lev],[data-say],[data-fs],[data-w],[data-known],[data-fc]');if(!b)return;const d=b.dataset;
 if(d.a)ACT[d.a]();else if(d.known)known(d.known);else if(d.go)nav(()=>go(d.go),d.go==='lib'&&S.route!=='words'&&S.route!=='set'?'back':'fade');else if(d.open)openAnim(b,d.open);else if(d.cat)nav(()=>{S.cat=d.cat;S.q='';S.route='list';R()},'fwd');else if(d.lvl){S.lvl=+d.lvl;R(1)}else if(d.set)d.set==='learn'||d.set==='theme'?nav(()=>setv(d.set,d.v),'fade'):setv(d.set,d.v);
 else if(d.mode){if(d.mode!==mode)nav(()=>{stop();mode=d.mode;sel=null;tr=false;on=on||idx>0;R();if(mode==='text')show(idx)},'fade')}
 else if(d.lev)setLev(+d.lev)
 else if(d.say)say(d.say);else if(d.fs){S.fs=Math.max(16,Math.min(30,S.fs+ +d.fs));R(1)}
 else if(d.w){sel=d.w.split(',').map(Number);tr=false;say(SE[sel[0]].s[sel[1]].w);R(1)}
 else if('fc' in d)flip()});
app.addEventListener('input',e=>{if(e.target.id==='q'){S.q=e.target.value;$('#body',app).innerHTML=S.q||S.route==='list'?listHtml(results()):home()}});
app.addEventListener('change',e=>{if(e.target.id==='voice'){S.voice[S.learn]=e.target.value;say({en:'Hello! Let us read together.',vi:'Xin chào!',id:'Halo!'}[S.learn])}});
addEventListener('keydown',e=>{if(e.key!=='Escape')return;if(ov&&ov!=='done')closeOv();else if(sel)closeSheet()});
const jump={lib:()=>go('lib'),list:()=>{go('lib');S.route='list';R()},words:()=>go('words'),rev:()=>startRev(),set:()=>go('set'),lang:()=>{go('lib');ACT.lang()},read:()=>openText(S.last[S.learn],'text'),sent:()=>openText(S.last[S.learn],'sent'),aa:()=>{openText(S.last[S.learn],'text');ACT.aa()},word:()=>{openText(S.last[S.learn],'text');const i=Math.min(1,SE.length-1);sel=[i,SE[i].s.findLastIndex(t=>t.w)];R()}};
$('#d-go').onchange=e=>{ov='';jump[e.target.value]?.();e.target.value=''};
$('#d-view').onchange=e=>{S.view=e.target.value;R(1)};$('#d-theme').onchange=e=>setv('theme',e.target.value);
if(syn)syn.onvoiceschanged=()=>{if(S.route==='read'||S.route==='set')R(1)};
/* motion: screens slide, the cover travels from card to text */
const calm=matchMedia('(prefers-reduced-motion:reduce)');
function nav(fn,kind){if(!document.startViewTransition||calm.matches)return fn();document.documentElement.dataset.nav=kind;const t=document.startViewTransition(fn);t.ready.catch(()=>{});return t}
const tag=(el,on)=>{if(el)el.style.viewTransitionName=on?'cover':''};
function openAnim(b,id){const x=texts().find(x=>x.id==id);if(!x.b)return openText(id);const c=$('.pic',b);tag(c,1);const t=nav(()=>{tag(c,0);openText(id,'text');const th=$('.th',app);if($('.rb',app).scrollTop<40)tag(th,1)},'fwd');t?.finished?.finally(()=>tag($('.th',app),0))}
/* update the reader without rebuilding it, so colours and the progress line can glide */
function upd(dir){const rb=$('.rb',app);if(!rb)return R(1);
 if(!sel){$('.sheet:not(.bye)',app)?.remove();$('.wd.sel',app)?.classList.remove('sel');rb.style.paddingBottom=''}
 $('.rt .track i',app).style.width=(idx+1)/SE.length*100+'%';$('.bar',app).innerHTML=barHtml();$('.back2',app)?.remove();
 if(mode==='sent'){if(dir){rb.innerHTML=bodyHtml();rb.scrollTop=0;$('.art',rb).classList.add(dir>0?'inr':'inl')}return}
 for(const el of app.querySelectorAll('.snt'))el.classList.toggle('now',on&&+el.dataset.s===idx);
 if(playing&&!follow)$('.rd',app).insertAdjacentHTML('beforeend','<button class="back2" data-a="sync">Back to the sentence</button>')}
function closeSheet(){const s=$('.sheet',app);sel=null;if(s&&!wide()&&!calm.matches){s.classList.remove('still');s.style.transition=s.style.transform='';s.classList.add('bye');setTimeout(()=>s.remove(),210)}upd(0)}
function closeOv(){const o=$('.ov',app);ov='';if(!o)return;o.classList.remove('still');const p=$('.pop',o);p.style.transition=p.style.transform='';o.classList.add('bye');setTimeout(()=>o.remove(),calm.matches?0:210)}
function setLev(n){const w=key(SE[sel[0]].s[sel[1]].w);S.lev[S.learn][w]=n;navigator.vibrate?.(8);
 for(const el of app.querySelectorAll('.txt .wd'))if(key(el.textContent)===w){const s=el.classList.contains('sel');el.className='wd '+kc(w)+(s?' sel pop1':'')}
 for(const b of app.querySelectorAll('[data-lev]')){const me=+b.dataset.lev===n;b.setAttribute('aria-pressed',me);b.classList.toggle('pop1',me)}}
/* my words: known, with undo */
function known(w){const L=S.lev[S.learn],old=L[w],r=$(`[data-word="${CSS.escape(w)}"]`,app)?.parentNode;L[w]=99;navigator.vibrate?.(8);
 if(r){r.style.height=r.offsetHeight+'px';r.offsetHeight;r.style.height='0';r.style.opacity='0'}
 setTimeout(()=>{if(S.route==='words')R(1);toast(`"${w}" is known.`,()=>{L[w]=old;R(1)})},200)}
/* flashcards */
const dueL=()=>Object.entries(S.lev[S.learn]).filter(x=>x[1]>0&&x[1]<4&&gloss(x[0])).map(x=>x[0]);
let F=null,DN=['',''];
function startRev(){stop();sel=null;ov='';const q=dueL();F={q,all:q.length,done:0,flip:false};S.route='rev';R();if(!q.length)endRev()}
function endRev(){DN=['All done for now',F.all?`${F.all} words reviewed.`:'Nothing to review right now.'];ov='done';R(1)}
const face=(w,back)=>`<div class="ff${back?' bk':''}"><span class="lv k${S.lev[S.learn][w]}">${S.lev[S.learn][w]}</span><h2 lang="${S.learn}"${back?' class="mute" style="font-size:22px;font-weight:500"':''}>${esc(w)}</h2>${back?`<p class="mean" lang="${S.mean}">${esc(gloss(w))}</p>`:''}<button class="ib" data-say="${esc(w)}" aria-label="Listen">${ic('spk',26)}</button></div>`;
const revBtns=()=>F.flip?`<button class="btn q" data-a="no">Again</button><button class="btn" data-a="yes">I knew it</button>`:`<button class="btn f" data-a="flip">Show meaning</button>`;
function revPage(){const[w,n]=F.q;return `<div class="rvw"><header class="rt" style="grid-column:auto"><button class="ib" data-go="lib" aria-label="Close">${ic('x')}</button><span class="track"><i style="width:${F.all?F.done/F.all*100:100}%"></i></span><span class="cnt">${F.done}/${F.all}</span></header><main class="fcs">${n?`<div class="fc nx" aria-hidden="true"><div class="ff"></div></div>`:''}${w?`<div class="fc" data-fc><span class="mk y">I knew it</span><span class="mk n">Again</span><div class="fi">${face(w)}${face(w,1)}</div></div>`:''}</main><footer class="rvb">${revBtns()}</footer></div>`}
function flip(){F.flip=!F.flip;$('.fi',app).classList.toggle('on',F.flip);$('.rvb',app).innerHTML=revBtns()}
function answer(ok){const w=F.q[0],c=$('.fc[data-fc]',app),L=S.lev[S.learn];if(!c||c.dataset.out)return;c.dataset.out=1;stop();navigator.vibrate?.(8);
 $('.mk.'+(ok?'y':'n'),c).style.opacity=1;c.style.transition='transform .26s ease-in,opacity .26s';c.style.transform=`translateX(${ok?120:-120}%) rotate(${ok?14:-14}deg)`;c.style.opacity=0;
 const nx=$('.fc.nx',app);if(nx){nx.style.transition='transform .26s,opacity .26s';nx.style.transform='none';nx.style.opacity=1}
 setTimeout(()=>{F.q.shift();if(ok){L[w]=Math.min(5,L[w]+1);F.done++}else{L[w]=1;F.q.push(w)}F.flip=false;if(S.route!=='rev')return;const old=$('.track i',app).style.width;R();const t=$('.track i',app),to=t.style.width;t.style.width=old;t.offsetHeight;t.style.width=to;if(!F.q.length)endRev()},calm.matches?0:250)}
/* gestures. Each one also has a button. */
let dragged=false;
app.addEventListener('click',e=>{if(dragged){e.stopPropagation();e.preventDefault();dragged=false}},true);
function drag(e,el,axis,move,end){const x0=e.clientX,y0=e.clientY,t0=e.timeStamp;let on=false,d=0;
 const mv=v=>{if(v.pointerId!==e.pointerId)return;const dx=v.clientX-x0,dy=v.clientY-y0;if(!on){if(Math.hypot(dx,dy)<8)return;if(Math.abs(dx)>Math.abs(dy)!==(axis==='x'))return off();on=true;el.style.transition='none';el.style.animation='none'}d=axis==='x'?dx:dy;move(d)};
 const up=v=>{if(v.pointerId!==e.pointerId)return;off();if(!on)return;dragged=true;setTimeout(()=>dragged=false,60);const c=v.type==='pointercancel';end(c?0:d,c?0:d/Math.max(1,v.timeStamp-t0))};
 const off=()=>{removeEventListener('pointermove',mv);removeEventListener('pointerup',up);removeEventListener('pointercancel',up)};
 addEventListener('pointermove',mv);addEventListener('pointerup',up);addEventListener('pointercancel',up)}
const back=el=>{el.style.transition='transform .3s cubic-bezier(.2,.9,.3,1.25),opacity .2s';el.style.transform='';el.style.opacity=''};
app.addEventListener('pointerdown',e=>{if(e.button)return;const q=s=>e.target.closest(s);let el;
 if(!wide()&&(q('.sh1')||q('.grab'))){el=q('.sheet,.pop');drag(e,el,'y',d=>el.style.transform=`translateY(${d>0?d:d/6}px)`,(d,v)=>{if((d>90||v>.5)&&ov!=='done'){el.style.transition='transform .2s ease-in';el.classList.contains('pop')?closeOv():closeSheet()}else back(el)})}
 else if((el=q('.fc[data-fc]'))&&F.flip)drag(e,el,'x',d=>{el.style.transform=`translateX(${d}px) rotate(${d/22}deg)`;$('.mk.y',el).style.opacity=Math.max(0,Math.min(1,d/90));$('.mk.n',el).style.opacity=Math.max(0,Math.min(1,-d/90))},(d,v)=>{if(Math.abs(d)>90||Math.abs(v)>.5&&Math.abs(d)>30)answer(d>0?1:0);else{back(el);for(const m of el.querySelectorAll('.mk'))m.style.opacity=0}})
 else if(el=q('.wl')){const bg=el.previousElementSibling;drag(e,el,'x',d=>{el.style.transform=`translateX(${d>0?d:d/6}px)`;bg.style.opacity=Math.max(0,Math.min(1,d/60))},(d,v)=>{if(d>110||v>.6&&d>40){el.style.transition='transform .18s';el.style.transform='translateX(100%)';known(el.dataset.word)}else{back(el);bg.style.opacity=0}})}
 else if(q('.rb.sent')&&e.clientX-app.getBoundingClientRect().left>24){el=$('.art',app);const can=d=>d<0?idx<SE.length-1:idx>0;
  drag(e,el,'x',d=>{const k=can(d)?d:d/5;el.style.transform=`translateX(${k}px)`;el.style.opacity=1-Math.min(.6,Math.abs(k)/500)},(d,v)=>{if(can(d)&&(Math.abs(d)>70||Math.abs(v)>.4&&Math.abs(d)>25)){el.style.transition='transform .14s ease-in,opacity .14s';el.style.transform=`translateX(${d<0?-60:60}%)`;el.style.opacity=0;setTimeout(()=>move(d<0?1:-1),130)}else back(el)})}});
R();

/* ===================== SIMPLE MODE ===================== */
// Tools › Options › Simple mode. Play keeps the pad, Sound becomes a few fat sliders, Global keeps three controls.
// It edits the same program as the full screens: one slider moves a setting on every layer that is on.
// Everything here counts as an edit, so Save, Undo and Start over work on all of it.
const ezLayers=()=>{ const L=range(0,4,i=>i).filter(i=>get(ZONE(i),'zOn')); return L.length? L : [0]; };
const ezAvg=a=>a.reduce((s,x)=>s+x,0)/a.length;

// One position (0-1) for the same kind of setting in several places. The differences between the layers, as the
// program was saved, stay: at the saved position every layer has its saved value, and all reach the ends together.
function ezMacro(list){
  const one=([b,k])=>{ const p=P[k], n=v=>(v-p.min)/(p.max-p.min); return {b,k,p,home:n(orig.get(b+p.o)??get(b,k)),now:()=>n(get(b,k))}; }, T=list.map(one), home=ezAvg(T.map(t=>t.home));
  return {home, get:()=>ezAvg(T.map(t=>t.now())), put(x){ for(const t of T){ const v= x<=home? (home? t.home*x/home : t.home) : t.home+(1-t.home)*(x-home)/(1-home), raw=Math.round(t.p.min+v*(t.p.max-t.p.min)); if(raw!==get(t.b,t.k)) set(t.b,t.k,raw); } }};
}
const ezTone=key=>ezMacro(ezLayers().map(i=>[PTONE(i),key]));

/* ---- Reverb, delay and chorus: every place one can come from ---- */
// A delay can sit in the program's chorus/delay unit, in a layer's own effect, in the effect built into a layer's tone, in the
// insert effect, and in a few odder places (a delay type of reverb, a pitch shifter, notes that a tone plays late). Each slider
// moves all of its kind together. At zero they are switched off, not just turned down: a tone also feeds the shared units
// through sends of its own, which a program can't reach.
const EZ_ROOM=.6;  // where a reverb or chorus that is already all the way up sits, so there is always room to go further
const EZ_PURE={delay:/^(Delay|Modulation Delay|[234]Tap Pan Delay|Multi Tap Delay|Reverse Delay|Time Ctrl Delay|Tape Echo|M\/S Delay)$/, chorus:/^(Chorus|Flanger|Step Flanger|Hexa-Chorus|Tremolo Chorus|Space-D|CE-1.*|SBF-325.*|SDD-320.*|JUNO-106 Chorus)$/};
// What an effect type holds of one kind. wet: the settings that say how much. off: settings to change as well when it goes to zero. pure: the effect does nothing else.
function ezType(kind,type){
  const [name,ps]=MFX_TYPES[Math.min(90,type)], at=re=>ps.flatMap(([n],i)=>re.test(n)?[i+1]:[]), to=(re,v)=>at(re).map(n=>[n,v]);
  if(EZ_PURE[kind]?.test(name)) return {pure:true, wet:at(/^(Balance|Echo Level|Intensity|Mid Level|Side Level)$/), off:[]};
  if(kind==='chorus'){ const wet=at(/^(Chorus|Flanger) Balance$/); return wet.length? {wet, sw:at(/^(Chorus|Flanger) Switch$/)[0], off:[...to(/^(Chorus|Flanger) (Depth|Feedback|Switch)$/,0)]} : null; }
  if(kind!=='delay') return null;
  const wet=at(/^Delay Balance$/); if(wet.length) return {wet, sw:at(/^Delay Switch$/)[0], off:[...to(/^Delay (Feedback|Switch|Sync)$/,0),...to(/^Delay( Time)?$/,1)]};
  if(/Pitch Shifter$/.test(name)) return {cut:[...at(/Feedback$/),...at(/Delay$/)], wet:[], off:[...to(/(Feedback|Delay Sync)$/,0),...to(/Delay$/,1)]};  // it keeps shifting the pitch, without the repeats
  if(/Looper$/.test(name)) return {loop:at(/^Loop (Switch|Mode)$/)[0], wet:[], off:to(/^Loop (Switch|Mode)$/,0)};
  return null;
}
// What the layers' tones hold is read once per program, because the program itself doesn't say.
let ezGen=0, ezKey='', ezDone='', ezLate=[], ezLateOff=false, ezRef=null; const ezToneFx=i=>TTONE_NAME(i)+tOff('mfx');
const ezToneKey=()=>[ezGen,...ezLayers().flatMap(i=>[i,...range(0,2,k=>mem.get(PTONE(i)+k))])].join();
const ezReady=()=>ezDone===ezKey && ezKey!=='';
let ezLoading=null;
function ezLoad(){
  const key=ezToneKey(); if(key===ezKey) return ezLoading; ezKey=key; const L=ezLayers(), list=[[SYS_CHO,0x54],[SYS_REV,0x53]], stale=()=>ezKey!==key;
  for(const i of L){ const t=TTONE_NAME(i), own=[[ezToneFx(i),MFX_SIZE],[t+0x20,8],[t+tOff('pmt'),TBLK.pmt[2]],...range(0,3,p=>[t+tOff('part',p)+13,9])]; for(const [a,n] of own) for(let k=0;k<n;k++) mem.delete(a+k); list.push(...own); }
  return ezLoading=(async()=>{
    flushWrites(); while(outQ.length && !stale()) await sleep(10); await readMany(list,stale); if(stale()) return;
    // sounding parts of a tone that start clearly late: heard as an echo. The two key-off modes are meant for release noises.
    ezLateOff=false; ezLate=L.flatMap(i=>range(0,3,p=>TTONE_NAME(i)+tOff('part',p)+13).filter((a,p)=>mem.get(TTONE_NAME(i)+tOff('pmt')+2+9*p) && mem.get(a)<2 && (mem.get(a+1)? mem.get(a+2)>2 : ezNib(x=>mem.get(x),a+3)>=128)).map(a=>({a,d:range(0,6,k=>mem.get(a+k))})));
    ezDone=key; if(opts.simple && !loading) renderSimple();
  })();
}
const ezNib=(R,a)=>range(0,3,k=>k).reduce((v,k)=>v*16+(R(a+k)??0),0);
// The late notes are part of the tone, which a program can't store: they are silenced for as long as the program is loaded.
function ezLateSync(off){ if(off===ezLateOff || !ezLate.length) return; ezLateOff=off; for(const {a,d} of ezLate){ const b=off?[d[0],0,d[2],0,0,0,0]:d; b.forEach((v,k)=>mem.set(a+k,v)); sendRaw(dt1Msg(a,b)); }
  if(off) toast('One of this program\'s tones also plays notes late. That is off until you change program.'); }

// All sources of one kind, as R(address) shows the program. h: how strong it is now, 0-1. put(w,m): move it, m(h) gives the new strength. off(w): silence it.
function ezSources(kind,R){
  const out=[], g=(b,k)=>R(b+P[k].o)??0, L=ezLayers(), fx=a=>ezNib(R,a)-32768, add=o=>out.push(o);
  const block=(from,to,follow)=>{ const T=ezType(kind,g(from,'mfxType')); if(!T || !g(from,'mfxSw') || T.sw && !fx(mfxParamAddr(from,T.sw)) || T.loop && !fx(mfxParamAddr(from,T.loop))) return;
    const own=w=>{ if(follow==null) return; for(let k=0;k<MFX_SIZE;k++) w.set(to+k,R(from+k)??0); w.set(PTONE(follow)+P.followMfx.o,0); }, bal=n=>/Balance$/.test(MFX_TYPES[g(from,'mfxType')][1][n-1][0]);
    const S=T.wet.map(n=>{ const raw=Math.max(0,fx(mfxParamAddr(from,n))), top=bal(n)?Math.max(50,raw):127; return {n,top,h:Math.min(1,raw/top)}; });
    const deep=kind==='chorus'? MFX_TYPES[g(from,'mfxType')][1].flatMap(([n],j)=>/^((Chorus|Flanger) )?Depth$/.test(n)?[j+1]:[]) : [], room=kind==='chorus'?EZ_ROOM:1;
    const C=(T.cut||[]).map(n=>({n,raw:fx(mfxParamAddr(from,n)),top:/Feedback$/.test(MFX_TYPES[g(from,'mfxType')][1][n-1][0])?49:1300})), h=S.length? room*Math.max(...S.map(s=>s.h)) : C.length? Math.min(1,Math.max(...C.map(c=>Math.abs(c.raw)/c.top))) : .5;
    add({h:C.length&&h<.04?0:h, fixed:!S.length&&!C.length,
      put(w,m){ if(S.length){ own(w); const y=m(h), t=y>h?(y-h)/(1-h):0; for(const s of S) w.fx(mfxParamAddr(to,s.n),(t? s.h+(1-s.h)*t : room<1? s.h*y/h : m(s.h))*s.top);
        if(t) for(const n of deep){ const d=fx(mfxParamAddr(from,n)); w.fx(mfxParamAddr(to,n),d+(Math.max(d,110)-d)*t); } } else if(C.length && m(h)<h){ own(w); for(const c of C) w.fx(mfxParamAddr(to,c.n),c.raw*m(h)/h); } },
      off(w){ own(w); for(const s of S) w.fx(mfxParamAddr(to,s.n),0); for(const [n,v] of T.off) w.fx(mfxParamAddr(to,n),v); if(T.pure) w.set(to+P.mfxSw.o,0); }}); };
  for(const i of L) if(g(PTONE(i),'followMfx')){ const a=ezToneFx(i); if(R(a)!=null) block(a,PMFX(i),i);
      else if(i<4 && kind==='delay') add({h:.5,fixed:true,put(){},off(w){ w.set(PTONE(i)+P.followMfx.o,0); w.set(PMFX(i)+P.mfxSw.o,0); }}); }  // the tone didn't answer: rather no effect than a stray echo
    else if(R(PMFX(i))!=null) block(PMFX(i),PMFX(i));
  if(L.some(i=>g(PTONE(i),'outAssign'))) block(PIFX,PIFX);
  // the shared units
  const unit=cho=>{ const src=COMMON+P[cho?'pChoSrc':'pRevSrc'].o, sys=R(src)===1, own=cho?PRG_CHO:PRG_REV, b=sys?(cho?SYS_CHO:SYS_REV):own, n=cho?0x54:0x53;
    return {src,own,b,on:!!R(b) && R(b+2)>0 && ezLive(cho,R,b), type:R(b+1)??0, level:R(b+2)??0, mine(w){ if(sys){ if(R(b+n-1)!=null) for(let k=0;k<n;k++) w.set(own+k,R(b+k)??0); w.set(src,0); } }}; };
  const rev=unit(false), cho=unit(true);
  if(kind==='reverb'? rev.on : cho.on && choKind(cho.type)===kind){
    const u=kind==='reverb'?rev:cho, key=kind==='reverb'?'reverb':'chorus', fk=kind==='reverb'?'mfxRev':'mfxCho', s=L.map(i=>g(PTONE(i),key)/127), more=[];
    for(const i of L){ const f=g(PTONE(i),'followMfx')? ezToneFx(i) : PMFX(i); more.push(g(f,fk)/127); for(let p=0;p<4;p++) if(R(TTONE_NAME(i)+tOff('pmt')+2+9*p)) more.push((R(TTONE_NAME(i)+tOff('part',p)+(kind==='reverb'?21:20))??0)/127); }
    if(L.some(i=>g(PTONE(i),'outAssign'))) more.push(g(PIFX,fk)/127);
    // the sends inside a tone can't be seen from the program: when only they are open, show a modest amount
    const h=(kind==='delay'?1:EZ_ROOM)*(ezAvg(s) || Math.min(.3,Math.max(...more)));
    add({h, put(w,m){ const y=m(h); if(h>0 && y<h){ u.mine(w); w.set(u.own+2,Math.max(1,Math.round(u.level*y/h))); }  // below the saved spot the unit's level moves, so the tones' own sends follow
        else if(y>h){ const t=(y-h)/(1-h); u.mine(w); w.set(u.own+2,Math.round(u.level+(127-u.level)*t)); ezSend(kind!=='reverb',t,w,R); ezMore(kind,u.type,u.b,t,w,R); } },
      off(w){ u.mine(w); w.set(u.own,0); w.set(u.own+2,0); }});  // level too, for a keytar button set to switch it back on
  }
  if(kind==='delay'){
    const ch=rev.b+3; if(rev.on && rev.type===4 && R(ch)!=null && fx(ch)>=6) add({h:.5,fixed:true,put(){},off(w){ rev.mine(w); w.fx(rev.own+3,3); }});  // GS reverb set to Delay or Pan-delay becomes a hall
    if(ezReady() && ezLate.length) add({h:.5,fixed:true,put(){},off(){}});
  }
  return out;
}
// The saved strength of a kind: the average of its sources. Ones that are only on or off count when there is nothing else.
function ezMix(S){ const live=S.filter(s=>s.h>0), a=live.filter(s=>!s.fixed); return live.length? ezAvg((a.length?a:live).map(s=>s.h)) : 0; }
// A unit can be on and still make no sound: its type can be Off, and so can the Integra reverb's own type.
const ezLive=(cho,R,b)=>{ const t=R(b+1)??0; return t>0 && !(!cho && t===1 && R(b+3)!=null && ezNib(R,b+3)===32768); };
// Roland's block diagram: a layer's own send only takes what comes out of the layer's effect. Parts of a tone that skip that
// effect never reach the reverb or chorus that way. Everything does pass the insert effect, which has sends of its own, so the
// layers are led through it. Left on Thru it changes nothing. When it holds another effect only the layers already on it are used.
const ezIfxOther=R=>R(PIFX)>0 && ezLayers().some(i=>R(PTONE(i)+P.outAssign.o));
function ezThru(w,R){ if(ezIfxOther(R)) return false; w.set(PIFX,0); w.set(PIFX+1,1); for(const i of ezLayers()) w.set(PTONE(i)+P.outAssign.o,1); return true; }
// Raise every send to a shared unit. t: 0 as saved, 1 full.
function ezSend(cho,t,w,R){
  const up=a=>{ const v=R(a)??0; w.set(a,Math.round(v+(127-v)*t)); }, k=cho?'mfxCho':'mfxRev'; ezThru(w,R); up(PIFX+P[k].o); const all=!ezIfxOther(R);
  for(const i of ezLayers()){ up(PTONE(i)+P[cho?'chorus':'reverb'].o); if(!all && !R(PTONE(i)+P.outAssign.o) && i<4 && !R(PTONE(i)+P.followMfx.o) && R(PMFX(i))!=null) up(PMFX(i)+P[k].o); }
}
// Above the saved position the effect itself grows too: a longer reverb tail, a deeper chorus. b: where the unit's settings are now.
const EZ_TAIL={1:[3,85],3:[2,127],4:[3,127],7:[2,127]};  // reverb type: number of its time setting, longest
function ezFill(cho,type,v,w){ const own=cho?PRG_CHO:PRG_REV; w.set(own+1,type); for(let k=0;k<20;k++) w.fx(own+(cho?4:3)+4*k,v[k]??0); }
function ezMore(kind,type,b,t,w,R){
  const cho=kind!=='reverb', own=cho?PRG_CHO:PRG_REV, head=cho?4:3, at=n=>R(b+head)==null? 0 : ezNib(R,b+head+4*(n-1))-32768, up=(n,top)=>w.fx(own+head+4*(n-1),at(n)+(Math.max(at(n),top)-at(n))*t);
  if(kind==='reverb'){ const T=EZ_TAIL[type]; if(!T) ezFill(false,1,[4,20,26+59*t,127,127,50,50,127,127],w); else if(type!==4 || at(1)<6) up(...T); }  // Warm Hall and the two SRV2000 types: a hall that is known to get this long takes over
  if(kind==='chorus'){ if(type===1){ up(1,45); up(2,120); up(3,45); } if(type===2) up(1,127); if(type===3 && t>.5 && at(1)<3) w.fx(own+head,3); if(type===9 && t>.5 && at(1)===0) w.fx(own+head,1); }
}
const ezChoBusy=R=>{ const b=R(COMMON+P.pChoSrc.o)===1? SYS_CHO : PRG_CHO; return !!R(b) && R(b+2)>0 && ezLive(true,R,b); };
// Bring in a new source, or a further one next to those there are. Reverb: its unit. Delay and chorus: the insert effect if it's free, which
// all sound passes, or else the shared unit. must: when neither is free, take the insert effect's place.
function ezAdd(kind,x,w,R,must){
  const rev=kind==='reverb', own=rev?PRG_REV:PRG_CHO, src=COMMON+P[rev?'pRevSrc':'pChoSrc'].o, sys=rev?SYS_REV:SYS_CHO, n=rev?0x53:0x54, d=kind==='delay';
  const t=R(own+1)??0, other=ezIfxOther(R);
  if(rev || other && !ezChoBusy(R) && (!d || choKind(t)==='delay')){
    let type=t, b=own; if(!ezLive(!rev,R,own) || !rev && choKind(t)!==kind){ if(rev && ezLive(false,R,sys) && R(sys+n-1)!=null){ b=sys; type=R(sys+1); for(let k=1;k<n;k++) w.set(own+k,R(sys+k)??0); } else { rev? ezFill(false,1,[4,20,20+65*x,127,127,50,50,127,127],w) : ezFill(true,1,[45,50+70*x,45*x],w); type=0; } }
    w.set(src,0); w.set(own,1); w.set(own+2,Math.max(R(own+2)||0,Math.round(64+63*x))); ezSend(!rev,x,w,R); if(type) ezMore(kind,type,b,x,w,R); return; }
  if(other && !must) return;
  const type=MFX_TYPES.findIndex(t=>t[0]===(d?'Delay':'Chorus')); w.set(PIFX,type); w.set(PIFX+1,1); for(let k=12;k<16;k++) w.set(PIFX+k,0);  // no leftover control targets
  MFX_TYPES[type][1].forEach(([n,spec],j)=>{ const inf=specInfo(spec); w.fx(mfxParamAddr(PIFX,j+1), n==='Balance'? x*50 : n==='Depth'? 50+70*x : EZ_FX[n]??(inf.opts?0:inf.def)); }); for(const i of ezLayers()) w.set(PTONE(i)+P.outAssign.o,1);
}
const EZ_FX={'Delay L Sync':1,'Delay L Note':11,'Delay R Sync':1,'Delay R Note':12,'Feedback Mode':1,'Feedback':16,'HF Damp':13,'Pre Delay':20,'Rate Hz':16,'Phase':180,'Level':127};
// One slider. All three are worked out together, from the program as it was before the first of them moved (was), so they share the
// insert effect and the units without getting in each other's way, and going down and up again brings everything back.
const EZ_KINDS=['delay','chorus','reverb'];
// The settings so far, if nothing else has changed them since. Undo and redo find the positions that belong to what they bring back.
function ezNow(){
  const r=ezRef; if(!r || r.gen!==ezGen) return null; const same=out=>[...r.was].every(([a,v])=>(mem.get(a)??0)===(out.get(a)??v));
  if(!same(r.out)){ const p=[...r.past].reverse().find(p=>same(p.out)); if(!p) return null; r.out=p.out; r.x=p.x; } return r;
}
function ezFx(kind){
  const now=a=>mem.get(a), saved=a=>isProgAddr(a)&&orig.has(a)? orig.get(a) : mem.get(a), full=(R,k)=>!ezSources(k,R).length && k!=='reverb' && ezIfxOther(R) && (ezChoBusy(R) || k==='delay' && choKind(R(PRG_CHO+1)??0)!=='delay');
  return {home:ezMix(ezSources(kind,saved)), get:()=>ezNow()?.x[kind] ?? ezMix(ezSources(kind,now)),
    adds:()=>full(now,kind),
    put(x){
      const r=ezNow() || (ezRef={gen:ezGen,was:new Map(),out:new Map(),x:{},past:[{out:new Map(),x:{}}]}), T=new Map(), was=a=>r.was.has(a)? r.was.get(a) : mem.get(a), R=a=>T.has(a)? T.get(a) : was(a);
      const w={set:(a,v)=>T.set(a,v), fx:(a,v)=>{ const n=Math.round(v)+32768; for(let k=0;k<4;k++) T.set(a+k,(n>>(12-4*k))&15); }}, first=r.x[kind]==null; r.x={...r.x,[kind]:x};
      for(const k of EZ_KINDS){ const x=r.x[k]; if(x==null) continue; const S=ezSources(k,R), H=ezMix(S);
        if(x<=0){ for(const s of S) s.off(w); continue; } if(Math.abs(x-H)<=.004) continue;
        if(!S.length && k===kind && first && full(R,k)) toast('This takes the place of another effect in the program. Undo brings it back.');
        const live=S.filter(s=>s.h>0), use=live.length?live:S, t=(x-H)/(1-H); for(const s of use) s.put(w,h=>x<=H? h*x/H : h+(1-h)*t);
        if(x>H && (k!=='delay' || use.every(s=>s.fixed)) && (k!=='reverb' || !S.length)) ezAdd(k,t,w,R,!S.length); }
      ezWrite(r,T); r.past.push({out:r.out,x:r.x}); if(r.past.length>80) r.past.splice(1,1); if(r.x.delay!=null) ezLateSync(r.x.delay<=0);
    }};
}
// Send only what changed. Four-byte settings always go out whole, and a layer's switch between its tone's effect and its own goes last.
function ezWrite(r,T){
  const todo=new Set(), types=[], whole=a=>{ for(const [b,n] of [...range(0,4,i=>[PMFX(i)+16,128]),[PIFX+16,128],[PRG_CHO+4,80],[PRG_REV+3,80]]) if(a>=b && a<b+n) return range(0,3,k=>b+((a-b)&~3)+k); return [a]; };
  const want=a=>T.has(a)? T.get(a) : r.was.has(a)? r.was.get(a) : mem.get(a);
  for(const a of new Set([...r.was.keys(),...T.keys()])) if(want(a)!==(mem.get(a)??0)) for(const b of whole(a)) todo.add(b);
  // a new effect type goes out together with all its settings, in case the keytar fills in its own for a new type
  for(const [t,b,n] of [...range(0,4,i=>[PMFX(i),PMFX(i),MFX_SIZE]),[PIFX,PIFX,MFX_SIZE],[PRG_CHO+1,PRG_CHO,0x54],[PRG_REV+1,PRG_REV,0x53]]) if(todo.has(t)){ if(want(t)!==(mem.get(t)??0)) types.push([t+1,n-1-(t-b)]); for(let k=0;k<n;k++) todo.add(b+k); }
  const val=new Map([...todo].map(a=>[a,want(a)??0])), runs=ezRuns([...todo]); for(const a of T.keys()) if(!r.was.has(a)) r.was.set(a,mem.get(a)??0);
  for(const [a,n] of runs){ write(a,range(0,n-1,k=>val.get(a+k))); markDirty(a,n); } r.out=new Map([...r.was.keys()].map(a=>[a,mem.get(a)??0]));
  // and once more a moment later, for the same reason
  const gen=ezGen; for(const t of types) setTimeout(()=>{ if(gen!==ezGen || loading) return; flushWrites(); const [b,n]=t; sendRaw(dt1Msg(b,range(0,n-1,k=>mem.get(b+k)??0))); },300);
}
function ezRuns(list){ const last=a=>range(0,4,PTONE).some(b=>a===b+P.followMfx.o), out=[]; for(const a of list.sort((x,y)=>last(x)-last(y)||x-y)){ const q=out[out.length-1]; if(q && a===q[0]+q[1] && !last(a)) q[1]++; else out.push([a,1]); } return out; }

const EZ_SLIDERS=[
  ['Volume','--accent',()=>{ const p=P.pLevel, home=(orig.get(COMMON+p.o)??get(COMMON,'pLevel'))/127; return {home, get:()=>get(COMMON,'pLevel')/127, put:x=>set(COMMON,'pLevel',Math.round(x*127))}; }],
  ['Brightness','--accent2',()=>ezTone('cutoff')], ['Release','--accent2',()=>ezTone('release')], ['Vibrato','--accent2',()=>ezTone('vibDepth')], ezGlideSlider,
  ['Reverb','--l4',()=>ezFx('reverb'),1], ['Delay','--l4',()=>ezFx('delay'),1], ['Chorus','--l4',()=>ezFx('chorus'),1]];

// All moves of one drag are one undo step.
function ezEdit(what, tok, now, fn){
  const prev=hist[hist.length-1]; histGroup(fn,{what,...now}); const e=hist[hist.length-1]; if(!e || e===prev) return; e.tok=tok;
  if(!prev || prev.tok!==tok) return;
  // byte by byte, because the moves of one drag don't all touch the same settings
  const m=new Map(); for(const r of [...prev,...e]) r.old.forEach((o,k)=>{ const q=m.get(r.a+k); if(q) q[1]=r.now[k]; else m.set(r.a+k,[o,r.now[k]]); });
  prev.splice(0,prev.length,...ezRuns([...m.keys()]).map(([a,n])=>({a,old:range(0,n-1,k=>m.get(a+k)[0]),now:range(0,n-1,k=>m.get(a+k)[1])})));
  prev.meta.now=e.meta.now; hist.pop(); updateUndo();
}
// Let the page run on after a flick that began on a slider.
let ezHeld=false, ezRun=0;
function ezGlide(page,v){ cancelAnimationFrame(ezRun); let t=performance.now(), y=page.scrollTop; const step=now=>{ const dt=Math.min(40,now-t); t=now; y+=v*dt; v*=Math.pow(.997,dt); page.scrollTop=y; if(Math.abs(v)>.02 && Math.abs(page.scrollTop-y)<2) ezRun=requestAnimationFrame(step); }; ezRun=requestAnimationFrame(step); }
document.addEventListener('pointerdown',()=>cancelAnimationFrame(ezRun),true);
// A wide slider: drag anywhere on it, or tap a spot. o: name, color, min, max, get, put, fmt, home (the saved position), mid (fill from there).
function fatSlider(o){
  const span=o.max-o.min, fmt=o.fmt||String, val=el('b',{class:'noTr'}), bar=el('i'), r=el('input',{type:'range',min:o.min,max:o.max,step:o.step||1,'aria-label':o.name});
  const box=el('div',{class:'fat'+(o.wait?' wait':''),style:{'--fc':`var(${o.color})`}}, bar, o.home>0&&o.home<1? el('u',{style:{left:o.home*100+'%'}}) : null, el('span',{},o.name), val, r);
  const show=v=>{ const f=clampN((v-o.min)/span,0,1), m=o.mid??0; r.value=v; bar.style.left=Math.min(f,m)*100+'%'; bar.style.right=(1-Math.max(f,m))*100+'%'; bar.classList.toggle('neg',f<m); val.textContent=fmt(v); r.setAttribute('aria-valuetext',fmt(v)); };
  let tok=null, start=0, keyT=0;
  const put=v=>{ if(v===cur) return; cur=v; ezEdit(o.name,tok,{old:fmt(start),now:fmt(v)},()=>o.put(v)); show(v); }; let cur=o.get(); show(cur);
  const at=e=>{ const b=box.getBoundingClientRect(); let f=clampN((e.clientX-b.left)/b.width,0,1); if(o.home!=null && Math.abs(f-o.home)<.018) f=o.home; const st=o.step||1; return Math.round((o.min+f*span)/st)*st; };
  if(o.wait){ r.disabled=true; val.textContent='…'; return box; }  // still reading what the tones hold
  // The page never scrolls by itself from here (touch-action), so a drag can't be taken over halfway. The first few
  // pixels decide: clearly up or down moves the page, anything else holds the slider until the finger lifts.
  let id=null, x0=0, y0=0, mode='', page=null, top=0, seen=[];
  box.onpointerdown=e=>{ if(id!=null||e.button) return; id=e.pointerId; x0=e.clientX; y0=e.clientY; mode=''; ezHeld=true; try{ box.setPointerCapture(id); }catch(err){} };
  box.onpointermove=e=>{ if(e.pointerId!==id) return; const dx=Math.abs(e.clientX-x0), dy=Math.abs(e.clientY-y0);
    if(!mode){ if(Math.hypot(dx,dy)<7) return;
      if(e.pointerType!=='mouse' && dy>dx*1.5){ mode='page'; page=box.parentElement; while(page && !(page.scrollHeight>page.clientHeight && /auto|scroll/.test(getComputedStyle(page).overflowY))) page=page.parentElement; y0=e.clientY; top=page?page.scrollTop:0; seen=[]; }
      else { mode='slide'; box.classList.add('drag'); tok={}; start=cur=o.get(); } }
    if(mode==='slide') put(at(e)); else if(page){ page.scrollTop=top+y0-e.clientY; seen.push([e.timeStamp,e.clientY]); if(seen.length>5) seen.shift(); } };
  const end=(e,ok)=>{ if(e.pointerId!==id) return; id=null; ezHeld=false; box.classList.remove('drag'); if(ok && !mode){ tok={}; start=cur=o.get(); put(at(e)); } else if(ok && mode==='page' && page && seen.length>1){ const [t0,p0]=seen[0], [t1,p1]=seen[seen.length-1]; if(t1>t0 && e.timeStamp-t1<60) ezGlide(page,(p0-p1)/(t1-t0)); } };
  box.onpointerup=e=>end(e,true); box.onpointercancel=e=>end(e,false);
  r.oninput=()=>{ if(Date.now()-keyT>900){ tok={}; start=cur=o.get(); } keyT=Date.now(); put(+r.value); };
  return box;
}
// One glide time for every layer, 0 is off. As saved, layers can differ, and one set to TONE uses the tone's own (0-1023).
const ezGlideOf=(i,R)=>{ const g=k=>R(PTONE(i)+P[k].o)??0, c=TTONE_NAME(i), on=g('porta'), t=g('portaTime')*16+(R(PTONE(i)+P.portaTime.o+1)??0); return (on===2? R(c+0x20) : on)? Math.max(1,Math.min(127,t===128? Math.round(ezNib(R,c+0x24)/8.06) : t)) : 0; };
function ezGlideSlider(){
  const avg=R=>Math.round(ezAvg(ezLayers().map(i=>ezGlideOf(i,R))));
  return fatSlider({name:'Glide time',color:'--accent2',wait:!ezReady(),min:0,max:127,home:avg(a=>isProgAddr(a)&&orig.has(a)? orig.get(a) : mem.get(a))/127,fmt:v=>v?String(v):'Off',get:()=>avg(a=>mem.get(a)),
    put:v=>{ for(let i=0;i<5;i++){ set(PTONE(i),'porta',v?1:0); if(v) set(PTONE(i),'portaTime',v); } }});
}
const ezPct=([name,color,make,fx])=>{ const m=make(); return fatSlider({name,color,wait:fx && !ezReady(),min:0,max:100,home:m.home,get:()=>Math.round(m.get()*100),put:v=>m.put(Math.abs(v/100-m.home)<.005? m.home : v/100)}); };
const ezExit=()=>el('div',{class:'simexit'}, el('button',{class:'linkbtn',onclick:()=>{ setOpt('simple',false); toast('Simple mode is off. It\'s in Tools › Options.'); }},'Show all controls'));
const ezReset=()=>el('button',{class:'simreset',disabled:dirty.size?null:'',onclick:()=>$('btnRevert').onclick()},'Start over');
const ezToggle=(name,on,flip,after)=>el('button',{class:'bigtog'+(on?' on':''),'aria-pressed':String(on),onclick:()=>{ histGroup(()=>flip(!on),{what:name,old:on?'On':'Off',now:on?'Off':'On'}); render(); after&&after(!on); }}, el('span',{},name), el('b',{},on?'On':'Off'));

// The tempo that is playing: the program's own or the keytar's, whichever Global settings point to. Moving it sets both, so it is also saved with the program.
function ezTempo(){
  const at=SYS_COMMON+P.tempoSrc.o, sys=mem.get(at)===1, home=orig.has(COMMON+P.pTempo.o) && !sys? ((orig.get(COMMON+P.pTempo.o)<<4|orig.get(COMMON+P.pTempo.o+1))-40)/200 : null;
  if(!mem.has(at)) request(SYS_COMMON+P.sTempo.o,3).then(ok=>{ if(ok) renderSimple(); });
  return fatSlider({name:'Tempo',color:'--l3',min:40,max:240,home,get:()=>sys? get(SYS_COMMON,'sTempo') : get(COMMON,'pTempo')||120,put:v=>{ set(COMMON,'pTempo',v); if(sys) set(SYS_COMMON,'sTempo',v); }});
}
// More for the arpeggio, shown while it's on.
function ezArp(){
  const pick=(key,name,list)=>el('div',{class:'arprow'}, el('span',{},name), el('div',{class:'chips',role:'group','aria-label':name}, ...list.map(([v,n])=>{ const on=get(PARP,key)===v; return el('button',{class:'chip'+(on?' on':''),'aria-pressed':String(on),onclick:()=>{ set(PARP,key,v); render(); }},n); })));
  const grid=get(PARP,'arpGrid'), hold=!!get(PARP,'arpHold');
  return el('div',{class:'arpbox',id:'arpBox'}, pick('arpMotif','Pattern',P.arpMotif.opts.map((n,i)=>[i,n])),
    pick('arpGrid','Speed',P.arpGrid.opts.map((n,i)=>[i,n]).filter(([i])=>[0,1,3,5].includes(i)||i===grid)), pick('arpOct','Octaves',[1,2,3,4].map(n=>[63+n,String(n)])), ezTempo(),
    el('div',{class:'arphold'}, el('div',{},el('b',{},'Hold'),el('div',{class:'hint'},'Keeps playing after you let go.')), el('button',{class:'toggle'+(hold?' on':''),'aria-label':'Hold','aria-pressed':String(hold),onclick:()=>{ set(PARP,'arpHold',hold?0:1); render(); }})));
}
function renderSimple(){
  const v=$('simpleView'); if(!opts.simple){ v.replaceChildren(); return; } if(ezHeld && v.childElementCount) return;
  if(connected && !loading && curProg!=null){ ezLoad(); if(ezReady()) ezLateSync(ezLate.length>0 && ezFx('delay').get()<=0); }
  const L=ezLayers(), arp=!!get(PARP,'arpSw'), oct=L.map(i=>get(PTONE(i),'octave')), o0=oct[0]-64, voice=voiceState();
  const step=d=>el('button',{'aria-label':d<0?'Octave down':'Octave up',disabled:oct.some(x=>x+d<61||x+d>67)?'':null,onclick:()=>{ histGroup(()=>L.forEach((i,n)=>set(PTONE(i),'octave',oct[n]+d)),{what:'Octave',old:sgn(o0,0),now:sgn(o0+d,0)}); render(); }},d<0?'−':'+');
  v.replaceChildren(
    el('div',{class:'simtop'}, el('button',{class:'primary simdice',onclick:surprise},'Surprise me'), ezReset()),
    el('div',{class:'fats'}, ...EZ_SLIDERS.map(s=>typeof s==='function'? s() : ezPct(s))),
    el('div',{class:'bigtogs'},
      el('div',{class:'bigtog oct'}, el('span',{},'Octave'), el('div',{},step(-1),el('b',{class:'noTr'},sgn(o0,0)),step(1))),
      el('div',{class:'bigtog duo'}, el('span',{},'Voice'), el('div',{role:'group','aria-label':'Voice'}, ...[['poly','Poly',1],['mono','Mono',0]].map(([k,n,x])=>el('button',{class:voice===k?'on':'','aria-pressed':String(voice===k),onclick:()=>{ histGroup(()=>{ for(let i=0;i<5;i++) set(PTONE(i),'mono',x); },{what:'Voice on every layer',old:{poly:'Poly',mono:'Mono',mixed:'Mixed'}[voice],now:n}); render(); }},n)))),
      ezToggle('Arpeggio',arp,on=>{ set(PARP,'arpSw',on?1:0); if(on && !L.some(i=>get(ZONE(i),'zArp'))) L.forEach(i=>set(ZONE(i),'zArp',1)); }, on=>{ if(on) $('arpBox').scrollIntoView({block:'nearest',behavior:opts.calm?'auto':'smooth'}); })),
    arp? ezArp() : '',
    ezExit());
}
// Another program, picked at random, with new random settings: always playable, volume and notes left alone.
// Nothing is lost: one Undo returns to the program you came from, with the edits it had.
let surprising=false;
async function surprise(){
  if(!connected || surprising || loading) return; surprising=true;
  try{
    if(comparing) stopCompare(); const back=curProg==null? null : {n:curProg, runs:dirtyRuns(a=>mem.get(a)), hist:[...hist]};
    // the last bank is left out: vocoder programs are silent without a microphone
    const list=range(0,287,n=>n).filter(n=>n!==curProg && !/^init\b/i.test(progNames[n]||'')), n=list[Math.floor(Math.random()*list.length)];
    dirty.clear(); await selectProgram(n); if(curProg!==n) return;  // another program was picked meanwhile
    if(loadOk) await ezLoad(); if(curProg!==n || loading) return; const had=hist.length; if(loadOk) surpriseMix(); if(hist.length===had) hist.push([]);
    if(back) hist[hist.length-1].back=back; redoHist.length=0; updateUndo(); rerenderAll();
  } finally{ surprising=false; }
}
function surpriseMix(){
  const rnd=(a,b)=>a+Math.random()*(b-a), some=(p,a,b)=>Math.random()<p? rnd(a,b) : 0;
  histGroup(()=>{ ezTone('cutoff').put(rnd(.3,.85)); ezTone('release').put(rnd(.35,.8)); const w=ezTone('vibDepth'); w.put(Math.random()<.65? w.home : rnd(.5,.72));
    ezFx('reverb').put(some(.85,.1,.55)); for(const k of ['delay','chorus']){ const m=ezFx(k); if(!m.adds()) m.put(some(.55,.15,.65)); } },{what:'Surprise me'});
}
async function surpriseBack(b){
  const from=curProg; dirty.clear(); await selectProgram(b.n); if(curProg!==b.n) return;
  histMute++; try{ for(const r of b.runs){ write(r.a,r.d); r.d.forEach((_,i)=>dirty.add(r.a+i)); } } finally{ histMute--; }
  hist.splice(0,hist.length,...b.hist); redoHist.length=0; updateDirty(); rerenderAll();
  undoBubble('Undid',[{what:'Surprise me',change:`${progLabel(from)} → ${progLabel(b.n)}`}],$('btnUndo'));
}
function renderSimpleSystem(v){
  const C=SYS_COMMON, K=SYS_CTRL, cur=get(K,'velCurve');
  const feel=el('div',{class:'seg bigseg'}, ...['Light','Medium','Heavy'].map((n,i)=>el('button',{class:i===cur?'on':'','aria-pressed':String(i===cur),onclick:()=>{ set(K,'velCurve',i); renderSystem(); }},n)));
  v.append(el('div',{class:'hint',style:{margin:'0 0 12px'}},'These apply to every program. ', el('button',{class:'linkbtn',onclick:()=>openTip('What gets saved, and where')},'How to keep them after a restart')),
    el('div',{class:'fats'},
      fatSlider({name:'Transpose',color:'--accent',min:-12,max:12,mid:.5,home:.5,fmt:x=>sgn(x,0),get:()=>get(C,'mKey')-64,put:x=>set(C,'mKey',x+64)}),
      fatSlider({name:'Tuning',color:'--accent2',min:524,max:1524,step:10,mid:.5,home:.5,fmt:P.mTune.fmt,get:()=>get(C,'mTune'),put:x=>set(C,'mTune',Math.round((x-1024)/10)*10+1024)})),
    el('div',{class:'simfeel'}, el('div',{class:'sec'},'KEY FEEL'), feel, el('div',{class:'hint'},'Light plays loud with a soft touch. Heavy needs a firmer one.')),
    el('div',{class:'simtop'}, el('button',{onclick:stopNotes,title:'Silences any note that keeps ringing.'},'Stop all notes')), ezExit());
}

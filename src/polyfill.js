(function(){
  if (!(window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.midi)) return;
  var post = function(m){ window.webkit.messageHandlers.midi.postMessage(m); };
  var access = { inputs:new Map(), outputs:new Map(), onstatechange:null, sysexEnabled:true };
  var waiters = [], ready = false;
  function mkIn(p){ return { id:p.id, name:p.name, type:'input', state:'connected', onmidimessage:null }; }
  function mkOut(p){ return { id:p.id, name:p.name, type:'output', state:'connected', send:function(d){ post({cmd:'send', id:p.id, data:Array.from(d)}); } }; }
  function keep(map, arr, mk){
    var next = new Map();
    arr.forEach(function(p){ var old = map.get(p.id); if(old){ old.state='connected'; next.set(p.id, old); } else next.set(p.id, mk(p)); });
    map.forEach(function(v,k){ if(!next.has(k)) v.state='disconnected'; });
    map.clear(); next.forEach(function(v,k){ map.set(k,v); });
  }
  window.__midiPorts = function(list){
    keep(access.inputs, list.inputs, mkIn); keep(access.outputs, list.outputs, mkOut);
    if(!ready){ ready=true; waiters.forEach(function(r){ r(access); }); waiters=[]; }
    else if(access.onstatechange) access.onstatechange({});
  };
  window.__midiIn = function(id, msgs){
    var p = access.inputs.get(id); if(!p || !p.onmidimessage) return;
    msgs.forEach(function(m){ p.onmidimessage({data:new Uint8Array(m), target:p}); });
  };
  var req = function(){ return new Promise(function(res){ if(ready) return res(access); waiters.push(res); post({cmd:'open'}); }); };
  try { Object.defineProperty(Navigator.prototype, 'requestMIDIAccess', {value:req, configurable:true, writable:true}); } catch(e) { navigator.requestMIDIAccess = req; }
  window.__edgeIOS = true;
})();

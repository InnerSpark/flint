const cols=await figma.variables.getLocalVariableCollectionsAsync();
const B=cols.find(c=>c.name==='Brand'),S=cols.find(c=>c.name==='Semantic');
const all=await figma.variables.getLocalVariablesAsync();const byId=Object.fromEntries(all.map(v=>[v.id,v]));
const h=x=>Math.round(x*255).toString(16).padStart(2,'0');
const res=(val,bm)=>{let v=val,g=0;while(v&&v.type==='VARIABLE_ALIAS'&&g++<8){const t=byId[v.id];const m=t.variableCollectionId===B.id?bm:Object.keys(t.valuesByMode)[0];v=t.valuesByMode[m];}if(!v||!('r' in v))return '?';return '#'+h(v.r)+h(v.g)+h(v.b)+(v.a!==undefined&&v.a<1?'@'+(+v.a.toFixed(2)):'');};
const out={brands:B.modes.map(m=>m.name),modes:S.modes.map(m=>m.name),rows:{}};
for(const id of S.variableIds){const v=byId[id];if(v.resolvedType!=='COLOR')continue;out.rows[v.name]=B.modes.map(bm=>S.modes.map(sm=>res(v.valuesByMode[sm.modeId],bm.modeId)).join(','));}
return out;

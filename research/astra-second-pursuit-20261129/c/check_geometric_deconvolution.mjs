// Exact finite controls for GEOMETRIC_DECONVOLUTION.md.
// Run in a JavaScript engine as an ES module. All bounds fit exactly in Number.
const gcdMod = (x, m) => ((x % m) + m) % m;
const powMod = (a, b, m) => { let v=1; for(let i=0;i<b;i++)v=v*a%m; return v; };
function compositions(k,d,word,visit) {
  if(k===0){if(d===0)visit(word);return;}
  for(let e=1;e<=d-k+1;e++)compositions(k-1,d-e,[...word,e],visit);
}
function offset(word){let A=1,C=0,d=0;for(const e of word){C=3*C+2**d;A*=3;d+=e;}return {A,C,d};}
function run(){
  let differences=0, windows=0, endpoints=0;
  for(let N=2;N<=5;N++){
    const m=3**N,inv2=(m+1)/2,D=13;
    const rows=Array.from({length:6},()=>Array.from({length:D+2},()=>Array(m).fill(0)));
    for(let j=0;j<=5;j++)for(let s=0;s<=D+1;s++){
      compositions(j,s,[],w=>{const {C}=offset([...w].reverse());rows[j][s][C*powMod(inv2,s,m)%m]++;});
    }
    for(let j=0;j<5;j++)for(let s=0;s<=D;s++)for(let z=0;z<m;z++){
      const shift=t=>powMod(3,j,m)*powMod(inv2,t,m)%m;
      const diff=rows[j+1][s+1][(z+shift(s+1))%m]-rows[j+1][s][(z+shift(s))%m];
      if(diff!==rows[j][s][z])throw Error("geometric difference");
      differences++;
    }
  }
  for(const X of [21,64,111])for(let j=1;j<=3;j++)for(let h=0;h<=2;h++)for(let a=0;a<3**h;a++){
    const expected=new Set(),actual=new Set(),D=14,m=3**(j+h);
    for(let x=X;x<2*X;x++){if(x%2!==1||x%3**h!==a)continue;let y=x,s=0;for(let k=0;k<j;k++){y=3*y+1;while(y%2===0){y/=2;s++;}}if(s<=D)expected.add([x,y,s].join(","));}
    for(let s=j;s<=D;s++)compositions(j,s,[],w=>{
      const {A,C}=offset(w);
      const z=gcdMod((C+A*a)*powMod((m+1)/2,s,m),m);
      for(let y=Math.ceil((A*X+C)/2**s);y<(2*A*X+C)/2**s;y++){
        if(y%2!==1||y%m!==z)continue;
        const x=(2**s*y-C)/A,key=[x,y,s].join(",");
        if(actual.has(key))throw Error("duplicate lift");actual.add(key);
      }
    });
    if(actual.size!==expected.size||[...expected].some(k=>!actual.has(k)))throw Error("ordinary lift");
    windows++;endpoints+=actual.size;
  }
  return {differences,windows,endpoints};
}
console.log(JSON.stringify(run()));

"use strict";

function checkRotationDenominators() {
  const abs = x => x < 0n ? -x : x;
  function gcd(a, b) {
    a = abs(a);
    b = abs(b);
    while (b) [a, b] = [b, a % b];
    return a;
  }
  function bezout(a, b) {
    if (!b) return [1n, 0n];
    const [x, y] = bezout(b, a % b);
    return [y, x - a / b * y];
  }
  function residue(a, m) { return (a % m + m) % m; }
  function power(base, exponent, m) {
    if (exponent < 0n) {
      base = residue(bezout(base, m)[0], m);
      exponent = -exponent;
    }
    let value = 1n;
    while (exponent) {
      if (exponent % 2n) value = value * base % m;
      base = base * base % m;
      exponent /= 2n;
    }
    return value;
  }
  function requireThat(ok, what) {
    if (!ok) throw Error(what);
  }
  function rotated(values, i) {
    return values.slice(i).concat(values.slice(0, i));
  }
  function numerator(values) {
    let sum = 0n, scale = 1n;
    for (const a of values) {
      sum = 3n * sum + scale;
      scale *= 2n ** BigInt(a);
    }
    return sum;
  }
  function evaluate(poly, at, modulus) {
    return poly.reduceRight((s, x) => (s * at + x) % modulus, 0n);
  }
  const counts = { cycles: 0, repeatedReducedPhases: 0, normCoefficients: 0, resultantDivisibilities: 0 };
  function word(original) {
    const Q = original.length, S = original.reduce((s, x) => s + x, 0);
    const fullD = 2n ** BigInt(S) - 3n ** BigInt(Q);
    if (fullD <= 0n) return;
    const g = Number(gcd(BigInt(Q), BigInt(S)));
    const q = Q/g, e = S/g, D = 2n ** BigInt(e) - 3n ** BigInt(q);
    let prefix = 0, min = 0, root = 0;
    for (let i = 0; i < Q; ++i) {
      const discrepancy = q * prefix - e * i;
      if (discrepancy < min) { min = discrepancy; root = i; }
      prefix += original[i];
    }
    const a = rotated(original, root);
    const c = fullD / gcd(fullD, numerator(a));
    const B = Array(q).fill(0n), F = Array(q).fill(0n);
    prefix = 0;
    for (let i = 0; i < Q; ++i) {
      const k = prefix - Math.floor(i*e/q);
      const j = q-1-(i*e % q);
      const atom = 2n ** BigInt(k);
      B[j] += atom;
      F[j] += atom * numerator(rotated(a, i));
      prefix += a[i];
    }
    const lhs = F.map(x => -3n*x);
    for (let i = 0; i < q; ++i) {
      lhs[(i+e) % q] += F[i] * 2n ** BigInt(Math.floor((i+e)/q));
    }
    for (let i = 0; i < q; ++i) {
      requireThat(lhs[i] === fullD * B[i], "coefficient in the number field");
      ++counts.normCoefficients;
    }
    if (D > 1n) {
      const [v, w] = bezout(BigInt(q), BigInt(e));
      const u = power(2n,v,D) * power(3n,w,D) % D;
      requireThat(power(u,BigInt(q),D) === 2n%D && power(u,BigInt(e),D) === 3n%D, "companion root");
      const factor = D/gcd(D,evaluate(B,u,D));
      requireThat(c%factor === 0n && (g!==1 || c===factor), "denominator factor");
    }
    ++counts.cycles;
    if (g>1) ++counts.repeatedReducedPhases;
  }
  for (let n=1; n<=7; ++n) {
    for (let j=0; j<3**n; ++j) {
      let code=j;
      const a=Array.from({length:n}, () => { const a=1+code%3; code=Math.floor(code/3); return a; });
      word(a);
    }
  }

  // A product of test linear polynomials permits exact resultants by evaluation.
  for (let q=2; q<=18; ++q) {
    for (let e=Math.ceil(q*Math.log2(3)); e<=2*q+1; ++e) {
      if (gcd(BigInt(q),BigInt(e))!==1n) continue;
      const D=2n**BigInt(e)-3n**BigInt(q);
      if (D<=1n) continue;
      const [v,w]=bezout(BigInt(q),BigInt(e));
      const u=power(2n,v,D)*power(3n,w,D)%D;
      const pool=[];
      for(let a=-q; a<=q;++a) for(let b=-q;b<=q;++b) {
        if(a || b) pool.push([a,b,a*q+b*e]);
      }
      pool.sort((v,w) => v.reduce((s,x)=>s+x*x,0)-w.reduce((s,x)=>s+x*x,0));
      const v1=pool[0];
      const v2=pool.find(v=> Math.abs(v1[0]*v[1]-v1[1]*v[0])===1);
      const evaluateBinomial=([a,b,k],x)=>2n**BigInt(Math.max(-a,0))*3n**BigInt(Math.max(-b,0))*x**BigInt(Math.max(k,0))-2n**BigInt(Math.max(a,0))*3n**BigInt(Math.max(b,0))*x**BigInt(Math.max(-k,0));
      for (const vec of [v1,v2]) requireThat(evaluateBinomial(vec,u)%D===0n,"short binomial");
      for(let offset=-4;offset<=4;++offset) {
        const h=7n;
        let p=h, R=h;
        for(let k=0;k<3;++k) {
          const z=BigInt(k+offset);
          p*=u-z;
          const value=evaluateBinomial(v1,z) || evaluateBinomial(v2,z);
          requireThat(value!==0n,"coprime pair");
          R*=value;
        }
        requireThat(R%gcd(D,p)===0n,"product resultant divisibility");
        ++counts.resultantDivisibilities;
      }
    }
  }
  return counts;
}

console.log(JSON.stringify(checkRotationDenominators()));

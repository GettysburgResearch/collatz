// Run with Node.js. No network, dependencies, or random choices.
const maxPairs = 18;
const directOddLimit = 600;
const cycleRawLimit = 3000;

function gcd(a, b) {
  while (b !== 0) [a, b] = [b, a % b];
  return a;
}

function floorMod(n, modulus) {
  return ((n % modulus) + modulus) % modulus;
}

function rawStep(n, denominator) {
  return (n & 1n) === 0n ? n / 2n : (3n * n + denominator) / 2n;
}

function isFirstPrimitiveRotation(word) {
  for (let j = 1; j < word.length; ++j) {
    if (word.slice(j) + word.slice(0, j) <= word) return false;
  }
  return true;
}

function phases(a, d) {
  const list = [];
  let r = a;
  do {
    list.push(r);
    r = (2 * r) % d;
  } while (r !== a);
  return list;
}

// The undivided odd step costs zero ticks here. Stripping v factors of
// two from 3u+d then pays its exact v shortcut ticks, including the odd one.
function insertStripped(states, numerator, phase, raw, order) {
  if (numerator === 0n) return;
  while ((numerator & 1n) === 0n) {
    numerator /= 2n;
    raw++;
  }
  const key = numerator.toString() + "/" + floorMod(phase - raw, order);
  if (!states.has(key)) states.set(key, {numerator, phase, raw});
}

function nextOdd(states, d, order) {
  const next = new Map();
  for (const {numerator, phase, raw} of states.values()) {
    insertStripped(next, 3n * numerator + d, phase, raw, order);
  }
  return next;
}

function verifyIntegerLift(a, d, residues, oddCount, lower, upper) {
  const order = residues.length;
  const highPower = order + 4 + floorMod(lower.phase - lower.raw - 4, order);
  function replay(state, upperSide) {
    const exponent = highPower + state.raw;
    if (exponent % order !== state.phase) throw Error("phase mismatch");
    const numerator = (a << BigInt(exponent)) - BigInt(residues[state.phase]);
    if (numerator % d !== 0n) throw Error("nonintegral bracket");
    let n = numerator / d + BigInt(upperSide);
    if (n <= 0n) throw Error("nonpositive integer source");
    let q = 0;
    for (let t = 0; t < state.raw; ++t) {
      q += Number(n & 1n);
      n = rawStep(n, 1n);
    }
    if (q !== oddCount) throw Error("ordinary odd count");
    return n;
  }
  const left = replay(lower, false);
  const right = replay(upper, true);
  const expected = (3n ** BigInt(oddCount)) * (a << BigInt(highPower)) + lower.numerator;
  if (left !== right || d * left !== expected) throw Error("ordinary merger");
}

function directWitness(a, d, residues) {
  const order = residues.length;
  let lower = new Map();
  let upper = new Map();
  for (const [j, r] of residues.entries()) {
    insertStripped(lower, -BigInt(r), j, 0, order);
    insertStripped(upper, d - BigInt(r), j, 0, order);
  }
  for (let q = 0; q <= directOddLimit; ++q) {
    for (const [key, left] of lower) {
      if (upper.has(key)) {
        verifyIntegerLift(a, d, residues, q, left, upper.get(key));
        return q;
      }
    }
    if (!lower.size || !upper.size) break;
    lower = nextOdd(lower, d, order);
    upper = nextOdd(upper, d, order);
  }
  return null;
}

function positiveCycle(n, d) {
  const seen = new Set();
  for (let t = 0; t <= cycleRawLimit; ++t) {
    if (n === 0n) return false;
    if (seen.has(n)) return n > 0n;
    seen.add(n);
    n = rawStep(n, d);
  }
  return false;
}

function audit() {
  const rows = [];
  const unresolved = [];
  for (let p = 1; p <= maxPairs; ++p) {
    const row = {pairs: p, necklaces: 0, direct: 0, cycles: 0, maxOdd: 0};
    // All integer-valued Number calculations below are < 2^38.
    const denominator = 4 ** p - 1;
    for (let mask = 0; mask < 2 ** p; ++mask) {
      const word = mask.toString(2).padStart(p, "0");
      if (!isFirstPrimitiveRotation(word)) continue;
      const digits = word.replaceAll("0", "2").replaceAll("1", "3");
      const numerator = parseInt(digits, 4);
      if (numerator === denominator) continue; // the all-ones dyadic case
      const g = gcd(numerator, denominator);
      const a = numerator / g;
      const d = denominator / g;
      const residues = phases(a, d);
      const db = BigInt(d);
      row.necklaces++;
      const direct = directWitness(BigInt(a), db, residues);
      if (direct !== null) {
        row.direct++;
        row.maxOdd = Math.max(row.maxOdd, direct);
        continue;
      }
      const lower = residues.some(r => positiveCycle(-BigInt(r), db));
      const upper = residues.some(r => positiveCycle(db - BigInt(r), db));
      if (lower && upper) row.cycles++;
      else unresolved.push([digits, a, d]);
    }
    rows.push(row);
  }
  if (JSON.stringify(unresolved) !== '[["2",2,3]]') throw Error("unexpected survivor");
  return {rows, unresolved};
}

console.log(JSON.stringify(audit()));

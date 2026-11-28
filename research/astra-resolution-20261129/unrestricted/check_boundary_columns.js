"use strict";

// Every trajectory and every class comparison below uses integer arithmetic.
function requireCondition(value, message) {
  if (!value) throw new Error(message);
}

function greatestCommonDivisor(a, b) {
  while (b !== 0n) [a, b] = [b, a % b];
  return a;
}

function advance(numerator, denominator) {
  const odd = numerator % 2n !== 0n;
  return [odd ? (3n * numerator + denominator) / 2n : numerator / 2n, odd ? 1 : 0];
}

function trajectory(numerator, denominator, time) {
  let odds = 0;
  for (let i = 0; i < time; i++) {
    const [next, extra] = advance(numerator, denominator);
    numerator = next;
    odds += extra;
  }
  return [numerator, odds];
}

function firstCycle(numerator, denominator, limit) {
  const visited = new Map();
  let odds = 0;
  for (let time = 0; time <= limit; time++) {
    const previous = visited.get(numerator);
    if (previous !== undefined) {
      return [previous[0], time - previous[0], odds - previous[1]];
    }
    visited.set(numerator, [time, odds]);
    const [next, extra] = advance(numerator, denominator);
    numerator = next;
    odds += extra;
  }
  throw new Error("Cycle census exceeded its declared search horizon");
}

function checkPairedCycles() {
  const counts = { allOnes: 0, zeroCycle: 0, bothNonzero: 0, surviveEveryCountedFactor: 0 };
  for (let length = 1; length <= 8; length++) {
    for (let mask = 0; mask < 2 ** length; mask++) {
      let block = 0n;
      for (let position = length - 1; position >= 0; position--) {
        block = 4n * block + 2n + BigInt((mask >> position) & 1);
      }
      const fullDenominator = 4n ** BigInt(length) - 1n;
      if (block === fullDenominator) {
        counts.allOnes++;
        continue;
      }
      const common = greatestCommonDivisor(block, fullDenominator);
      const denominator = fullDenominator / common;
      const numerator = block / common;
      const lower = firstCycle(-numerator, denominator, 3000);
      const upper = firstCycle(denominator - numerator, denominator, 3000);
      if (lower[2] > 0 && upper[2] > 0) {
        counts.bothNonzero++;
        let rotated = numerator;
        let countedMeeting = false;
        for (let phase = 0; phase < 2 * length; phase++) {
          const left = firstCycle(-rotated, denominator, 3000);
          const right = firstCycle(denominator - rotated, denominator, 3000);
          const time = Math.max(left[0], right[0]);
          const [x, qx] = trajectory(-rotated, denominator, time);
          const [y, qy] = trajectory(denominator - rotated, denominator, time);
          if (x === y && qx === qy) {
            countedMeeting = true;
            break;
          }
          rotated = (2n * rotated) % denominator;
        }
        if (!countedMeeting) counts.surviveEveryCountedFactor++;
      }
      else {
        requireCondition(mask === 0, "Unexpected zero-shadow block");
        counts.zeroCycle++;
      }
    }
  }
  requireCondition(counts.allOnes === 8 && counts.zeroCycle === 8 && counts.bothNonzero === 494 &&
                   counts.surviveEveryCountedFactor === 92,
                   "Paired-cycle count");
  return counts;
}

function checkDifferentClocks() {
  requireCondition(firstCycle(-11n, 15n, 100).join(",") === "4,3,1", "Lower rational cycle");
  requireCondition(firstCycle(4n, 15n, 100).join(",") === "8,5,3", "Upper rational cycle");
  for (let prefix = 1n; prefix <= 40n; prefix++) {
    const common = 15n * prefix + 11n;
    for (let index = 0; index <= 7; index++) {
      const leftTime = 4 + 36 * index;
      const rightTime = 8 + 20 * index;
      const left = ((1n << BigInt(leftTime)) * common - 11n) / 15n;
      const right = ((1n << BigInt(rightTime)) * common + 4n) / 15n;
      const [x, leftOdds] = trajectory(left, 1n, leftTime);
      const [y, rightOdds] = trajectory(right, 1n, rightTime);
      requireCondition(leftOdds === 3 + 12 * index && rightOdds === leftOdds + 2,
                       "Native counts");
      requireCondition(15n * x === common * 3n ** BigInt(leftOdds) + 3n && y === 9n * x + 2n,
                       "Different-clock merger columns");
    }
  }
}

function adjustedMeet(x, horizon) {
  let y = 9n * x + 2n;
  let difference = -2;
  for (let time = 1; time <= horizon; time++) {
    const [nextX, oddX] = advance(x, 1n);
    const [nextY, oddY] = advance(y, 1n);
    x = nextX;
    y = nextY;
    difference += oddX - oddY;
    if (x === y && difference === 0) return true;
  }
  return false;
}

function checkRunCover() {
  const witnesses = [[2528,66,420,118,1896,3514,7596,46],[4163,1799,363,7759,499,439,59,735],[5697,10057,31569,537,35105,105,15921,2233],[83845,860821,12965,342453,470853,113365,44005,15349]];
  const horizons = [16, 13, 18, 25];
  let verified = 0;
  for (let h = 0; h < 4; h++) {
    const modulus = 2 ** (4 + h);
    const classes = new Set();
    for (const seed of witnesses[h]) {
      const x = BigInt(seed);
      requireCondition((5n * x - 1n) % (1n << BigInt(h + 1)) === 1n << BigInt(h),
                       "Witness valuation");
      requireCondition(adjustedMeet(x, horizons[h]), "Missing adjusted meeting");
      classes.add(seed % modulus);
    }
    requireCondition(classes.size === 8, "One witness for each of the eight odd unit classes");
    verified += classes.size;
  }
  return verified;
}

function run() {
  const cycles = checkPairedCycles();
  checkDifferentClocks();
  const cosets = checkRunCover();
  return { cycles, testedClockPairs: 320, testedCosets: cosets, forbiddenRunCopies: 1 + 9 * (2 ** 18 - 1) };
}

console.log(JSON.stringify(run()));

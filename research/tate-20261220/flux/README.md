# Cycle periods, parity changes and the probability of zero trits

**PROPOSED research for independent review, 20 December 2026.**
For the shortcut $T(2a)=a,\ T(2a+1)=3a+2$, a positive orbit
either reaches a cycle or escapes (has no repeated state).
The results below leave both a nontrivial cycle and escape open.

## Main result to check

Let $P$ be the least period of a positive cycle and $m$ the number
of local minima in one lap. The claimed asymptotic restriction is
$$
             P\le\exp\big(O(m/\log(2+m))\big).
$$
Along any sequence with $P\to\infty$, the proposed lower limit of
$m/(\log_2 P\log_2\log_2 P)$ is at least $1/88$. There is also
an enumeration bound of the same subexponential order in $m$.
These are written arguments. The constants make direct computation
at modest values of $m$ impractical. We claim no priority or new
finite verification threshold.

The key step is to **count scales across all launches**. At a
given dyadic length, look for any distinct path with a launch
of at most three quarters as many binary digits in log size
and a parity word made from $k$ or fewer very short repeated
patterns. Short periods are allowed to change from piece to piece.
The quantitative Subspace Theorem bounds the number of possible
exceptional lengths by $\exp(O(k))$. Take $k$ of order
$\log\log P$ and count disjoint windows on one lap starting
at its smallest member. The same argument works on an escaping
trajectory, even one of zero exponential speed.

| Reading order | Proof or application |
|---|---|
| [Patches](PATCHES.md) | Qualitative version. Rational periodic points give a short sum of integer terms with separated valuations. |
| [Scales](SCALES.md) | Quantitative version. The key estimates to audit are the exponent arrays in §2 and the subspace count in §3. This proof uses Evertse–Ferretti (3.10). |
| [Cycles](CYCLES.md) | Applies the scale bound to a minimum vertex using a lower bound on a logarithmic form. |
| [Explicit constants](EXPLICIT.md) | Tracks the exponents and the $1/88$ coefficient. |
| [Enumeration](SEARCH.md) | Converts the inequalities to a finite search bound. [Calculator](bounds.py) returns exponent sizes only. |

## Escape and the random gap experiment

Draw independent positive gaps with probabilities $3/4^g$.
Lift the resulting ternary sum as in [Trit](TRIT.md). This
section has a separate obstruction. A first moment of the
probability of consecutive zero trits, after weighting and
normalization, tends to the total squared weight of escaping
odd starts. Both ends of its range can be discarded. The
intermediate contribution is open.

| Note | Result |
|---|---|
| [Trit](TRIT.md) | One binary digit detects the entire atomic phase measure. The centered statistic has bounded sums, while its mean square detects escape. A proposed sign shortcut fails by exact computation. |
| [Zeros](ZEROS.md) | All positive moments below order one vanish uniformly. Identifies the fixed-lag limits. |
| [Uniform](UNIFORM.md) | Keeping the first moment capped at $R^b$, for any $b<2.06898$, gives vanishing averages over any $R$ distinct extra lengths, uniformly in the initial depth. No external Diophantine approximation theorem is used here. |
| [Upper](UPPER.md) | The scale argument discards the upper end, within a factor $r^{c\log\log r}$ of $(9/4)^r$. §3 specifies the remaining range. |
| [Records](RECORDS.md) | Independent elementary result. One fixed failing start forces oscillation on every set of Fourier frequencies of positive measure. Includes other cycles. |

## Reproduction and proof boundary

Use Lean 4.24.0 with [mathlib at this revision](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7)
compiled. From the parent directory of this note with the matching
Lean executable on PATH and MATHLIB the absolute checkout path, run

```bash
export LEAN_PATH="$(cd "$MATHLIB" && lake env printenv LEAN_PATH)"
bash flux/check.sh
```

The script uses fresh build outputs. It checks the earlier alignment,
packing and gain dependencies and the following three files with
warnings as errors. The printed axiom lists are for the named results.

* [Scales.lean](Scales.lean) proves the minimum valuation tie and
  the exceptional-length count inside one hyperplane, given the
  integer coordinates and gaps.
* [Cut.lean](Cut.lean) proves the finite dyadic count and its conversion
  to cyclic minima given a bound on exceptional windows.
* [Records.lean](Records.lean) proves linear record density and
  separation of exponents under the assumption of avoiding 1.

The reduction to those hypotheses, the imported number theory, the
asymptotic conclusions and the analytic arguments have **not** been
formalized. [Affine checks](check_patches.py) test the identities
on 7,424 partitions of eight-bit words and compare cuts on 9,600
launch/shift pairs. [Trit checks](check_trit.py) compare exact
rational rows with certified intervals from ordinary starts and
verify sign reversals. Both use standard Python with assertions.
These finite checks do not establish the infinite claims.

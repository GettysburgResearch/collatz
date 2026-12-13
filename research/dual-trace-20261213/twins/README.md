# Transferring the future of a Collatz orbit to prime polynomial pairs

**PROPOSED, with source-qualified inputs.** Here is a use of the
numerical main term in [Lichtman's Theorem 1](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
It gives a new sampling law for **ordinary** Collatz trajectories.
This does not determine the late parity bias of the sample.

Fix an odd prime power $q=p^a>(600ep)^2$, for instance $3^{16}$,
and a digit bijection $b:\mathbb F_q\to\{0,\ldots,q-1\}$ fixing zero.
Write
$$
  X(F)=1+\sum_{j<n} b(f_j)q^j,\qquad F=U^n+\sum_{j<n} f_jU^j .
$$
Thus the reference sample x is uniform on $[1,q^n]\cap\mathbb Z$.
Polynomial addition has no carries. We do not identify it with
ordinary addition. Use the shortcut map $T(2v)=v,\ T(2v+1)=3v+2$,
and let $Q_K(x)$ count the odd inputs in the first K steps. Put
$$
 Y(x)=(Q_K(x),T^Kx),\quad K=\lfloor c_q n/\log(2n)\rfloor,
 \quad 100\log_q(2n)\le m=o(K),\quad V=\{h:\deg h<m\}.
$$
Take $c_q$ as in [the digital sieve](SIEVE.md) for exponent 10.
Let $e_n=\sqrt{(m+1)/K}$. We state all results as $n\to\infty$.

1. If F is uniform monic irreducible of degree n, the law of
   $Y(X(F))$ differs in total variation from the law of $Y(x)$
   by $O_q(e_n)$. In particular $m=\lceil100\log_q(2n)\rceil$
   gives $O_q(\log(2n)/\sqrt n)$.
2. **Every** $0\ne h\in V$ has the following property. For F
   uniform among monics with F and $F+h$ irreducible,
   $Y(X(F))=Y(X(F+h))$ with probability $1-O_q(e_n)$.
3. Choose **any** subset $A\subset V\setminus\{0\}$ of size
   at least $q^{(1-1/60)m}$. Choose h uniformly in A and then
   sample a twin pair as in 2. The joint law of the two Y values
   differs in total variation from $(Y(x),Y(x))$ by
   $O_q(e_n+q^{-m/40})$. One may take all monic irreducible h of
   degree $m-1$ by the irreducible count. The same conclusion
   holds for uniform ordered pairs $(F,h)$ satisfying these
   constraints, even though that changes the weighting on h.
4. For each test of Y bounded by one fixed before drawing h, the
   discrepancy of its conditional expectation on the first twin
   from the reference expectation is $O_q(e_n+q^{-m/80})$ outside
   a fraction $O_q(q^{-m/24})$ of nonzero h in V. Tests can depend
   on n and can inspect the entire future. No estimate uniform
   over *all* tests for a prescribed h is claimed.

In 1 and 3 the test may be an arbitrary set of future trajectories,
since Y determines the entire future from date K onward. This also
includes the component of the initial integer and the total odd
count to any later date. The test may not read back the initial
word of parities from that count.

## Proof

Write $F=H+g$ with $g\in V$ and H having its m low coefficients
zero. We first replace $Y(X(F))$ by $Y(X(H))$. For every fixed g
the ordinary difference $X(H)-X(F)$ is an integer of absolute
value less than $q^m$, determined by g. The same is true when
replacing $Y(X(F+h))$ by $Y(X(H))$ for fixed g and h.

We use the finite counted meeting estimate of PR 146,
[growing additive gaps, upper bound with initial level zero](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md),
with [the return-time proof](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/THREE_RAY_UPPER.md),
as a **source-qualified** input. For a shift d the proportion
of residues modulo $2^K$ on which the two Y values differ is
$O(\sqrt{(1+\log(2+|d|))/K})$. Indeed the proof bounds failure
of the absorbing state $(0,0)$, whose level is the absolute
difference of the two odd counts and whose offset at level zero
is the signed endpoint difference. This stronger test is a residue
test by $T^K(z+2^K v)=T^K(z)+3^{Q_K(z)}v$ for positive lifts.

Given g, only $O_q(2^K e_n)$ residues of $X(F)$ can therefore be
bad for either replacement. In the second case translate the
residue set by $X(F)-X(F+h)$, also fixed by g and h. Under the
unweighted law the bound follows from (2) of [SIEVE](SIEVE.md)
with modulus 1. For a single prime or a pair sum (1) of that
note over these residues and **then** average over g. Normalize
by the overall irreducible proportion or the twin proportion
from (1) of [ROWS](ROWS.md), respectively. The latter has
$S_q(h)$ bounded below uniformly and the same factor occurs in
the upper estimate. We never divide by a conditional twin
probability at fixed g. The replacement costs $O_q(e_n)$ in
all three laws. This already proves 2.

For 1 the difference on row tests is bounded by the square root
of (3) in [ROWS](ROWS.md), plus the negligible normalization
error. For 3 write $f(H)$ for a test on the diagonal pair of
row values. By (2) there and Cauchy–Schwarz,
$$
 \mathbb E_{h\in A}|R_f(h)-(\mathbb E f)R(h)|
        \ll_q (q^m/|A|)^{1/2}q^{-m/30}\le q^{-m/40}.
$$
We may divide inside this average by $R(h)$ or outside it by
$\mathbb E_A R(h)$ since both are bounded below. The bound is
uniform over the test chosen on Y pairs, so taking the supremum
proves 3. For 4 apply the second moment bound directly with
threshold $q^{-m/80}$, then undo the replacements.

## One bit that would decide the conjecture

This consequence adds the **source-qualified** unweighted criterion
of [PR 237, equation (1)](https://github.com/GettysburgResearch/collatz/blob/67ea7d84f41eeea40fd652d50f03ec693ee17144/research/delayed-parity-20261212/local/UNWEIGHTED.md)
and hence its dependencies. Take $m=\lceil100\log_q(2n)\rceil$,
A all monic irreducibles of degree $m-1$, and sample uniformly
from ordered $(F,h)$ with $h\in A$ and both F and $F+h$ monic
irreducible of degree n. Put
$$
 t_n=\max\{t\ge0:4^t\le 3^t q^{2n}\},\qquad
 B_n=\Pr(T^{t_n}X(F),T^{t_n}X(F+h)\text{ both odd}).
$$
Since $t_n\ge K$, part 3 shows that $B_n$ differs by $o(1)$
from the ordinary single-input odd proportion at $X=q^n$.
Consequently the cited criterion gives
$$
 \begin{array}{ll}
 B_n\to 1/2 &\text{if every positive integer reaches one},\\
 \liminf B_n>1/2 &\text{if even one positive integer fails}.
 \end{array}
$$

**Open step.** Prove $\liminf B_n\le 1/2$. The two terminal
bits are nearly identical. Treating them as independent fair
bits would give an erroneous $1/4$. The twin theorem evaluates
the unmarked count and forces the row estimates. It does not
supply a bound for this deep marked count. None of these results
asserts a density or twin-prime theorem about rational primes.

## Exact finite checks

Run `python -OB check_rows.py` here. The script checked 65,504
dyadic carry words, then enumerated monic irreducibles at
$(q,n,m)=(3,7,3),(3,8,3),(5,5,2)$. It compared the marked
shift transform with row autocorrelation using exact histograms,
checked the unit support identity for $U(U-1)$, and verified the
ordinary displacement and lift tests on all 5,988 ordered distinct
pairs. There were 5,460 unequal keys at the three small deadlines
12, 16 and 10. These examples deliberately use small fields outside
the range of the paper and small dates. They check identities only,
and do not provide numerical evidence of asymptotic coalescence.

[Growing fields and prescribed patterns](LARGE_FIELD.md) proves a
separate joint transfer for every specified list of affine forms,
including a twin and Goldbach pair tested on the same input.
The field grows with the degree there. The fixed-field argument
above uses Lichtman's two-prime asymptotic.

[Prime triangles](TRIANGLE.md) removes the shift average for three
monic irreducibles with a prescribed sum, over the same fixed large
fields of characteristic three. [Digital uniformity](DIGITAL.md)
then gives independent limiting component labels even on the
three-term progressions. The common component distribution is
still unknown.

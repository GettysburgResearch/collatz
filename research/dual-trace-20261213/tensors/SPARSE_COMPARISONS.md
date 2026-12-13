# Long congruences between ordinary trajectories are rare at all lags

**PROPOSED written theorem.** Use positive odd integers
\(2^{a_{i,t}}x_{i,t+1}=3x_{i,t}+1\) with \(a_{i,t}\ge1\).
Fix \(d\ge1,\ C\ge1,\ a>0\). Let \(S\to\infty,\ N\ge S^a\),
and suppose only
\[
           \frac1N\sum_{0\le t<N}\frac1{x_{i,t}}\le\frac1S
                                    \qquad (1\le i\le d).           \tag{1}
\]
For real coefficients \(|c_i|\le C\) put \(U_t=\sum_i c_i x_{i,t}\).
Let \(M\ge2\) be real and define, with natural logarithms,
\[
  R=2+\log^+\!\left(\frac{\log(2S)}{\log M}\right),\qquad
  W=\frac{\log M}{R},\qquad \log^+z=\max(0,\log z).
\]
Distance to integers is denoted by \(\|\cdot\|\).
For some \(\kappa>0\) depending only on the fixed parameters,
uniformly in the paths, coefficients, M and \(\theta\in\mathbb R\),
\[
 \boxed{\quad
 \frac1N\#\{0\le t<N:\ \max_i x_{i,t}\le CS,\quad |U_t|\ge M/2,
                \quad \|U_t/M-\theta\|\le e^{-\kappa W}\}
                           \ \ll\ e^{-\kappa W/2}.\quad}           \tag{2}
\]
In particular for integer coefficients and integer M this bounds
the frequency of **nonzero** multiples of M under the indicated
height cap. The states at the other dates have no such cap.
The size condition on the linear form is essential to this proof.

### Consequences for ordinary orbits

For two trajectories take \(U_t=x_{1,t}-x_{2,t}\) and \(M=2^k\).
If the next k valuations agree and both starting states are
distinct, their nonzero difference is divisible by \(2^k\).
Indeed the common affine numerator cancels and one can divide
out \(3^k\). Thus the fraction of such dates at which both states
are at most \(CS\) satisfies
\[
              \ll\exp\left(-\frac{c k}
                    {1+\log^+(\log(2S)/k)}\right).                \tag{3}
\]
We require the valuations to be available at the tested dates.
On a cycle they may be read cyclically. The same bound applies
to equality of the low k binary digits directly.

* On any two tracks staying in \([S,CS]\) with different states
  at equal dates, the mean length of the common forward valuation
  word is \(O(\log\log(3S))\). On finite records truncate the
  length at the available end. For the proof sum (3) over k.
  Consequently the Hamming distance over N departures is
  \(\gg N/\log\log(3S)\). Indeed each run of r equal positions
  contributes \(r(r+1)/2\) to the sum of common lengths. Apply
  Cauchy–Schwarz to the runs, treating at least \(N/2\) mismatches
  as immediate.
* In particular this holds at **every** nontrivial cyclic shift
  of a primitive odd cycle in the band, including a shift of
  order two. The period condition \(N\ge S^a\) for some fixed
  \(a>0\) follows here from the finite type used below. Indeed
  \(\|N\log_2 3\|\ll N/S\) by multiplying the equations, and
  \(\|N\log_2 3\|\ge N^{-53}\) for large N. Bounded N is
  impossible as \(S\to\infty\) by irrationality.
* There is a sparse measurement consequence in Section 4.
  A family of P mutually nonmerging trajectories in a bounded
  band can be distinguished with at most
  \((1+\epsilon)\log_2 P+O_\epsilon(1)\) answer bits. Every
  measurement is at a delayed date and uses only
  \(O_\epsilon(\log\log S)\) low digits of one state. The
  measurements may also be made on short valuation words.

Compare the earlier
[many-track argument](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/ManyTracks.md),
which gives **positive density** of disagreements at sufficiently
high shift orders for a fixed band, and
[PR 242, MATCH](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/escape/MATCH.md)
for a bounded number of matching pieces under different hypotheses.
Here the local congruence estimate (2) allows arbitrary shifts
and many short runs, and applies to more general linear forms.
We use the rotation and Fourier method of
[INDIVIDUAL](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/visits/INDIVIDUAL.md)
and [MIDDLE_BITS](MIDDLE_BITS.md). The key is to localize at
the height of the **form**, possibly much smaller than the
individual heights, while permitting changing dyadic exponents.

## 1. A local estimate with averaged errors

Write \(\gamma=\log_2 3\), \(D_0=53\). For large Q we use
\(\|q\gamma\|\ge Q^{-D_0}\) for every \(1\le q\le Q\),
as in [LOG](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md).
Choose fixed parameters
\[
       0<\pi<\min(a,1)/3,\qquad 0<\tau<\pi/3 .
\]
Put \(A=\exp(\lambda W)\) for a sufficiently small fixed
\(\lambda>0\), chosen below. We may assume W sufficiently large
depending on fixed constants. Otherwise the trivial bound suffices.
We also assume \(M\le 2dC^2 S\), since the set in (2) is empty
otherwise.

Let \(F_0,\ldots,F_{H-1}\) be real with
\[
 X=|F_0|,\quad M/2\le X\le d C^2 S,\quad
 H=\lfloor X^\tau\rfloor,\qquad \phi_j=\{\phi_0+j\gamma\},
                 \quad 0\le\phi_0<1 .
\]
Suppose
\[
 \begin{split}
  |F_j-2^{\phi_j-\phi_0}F_0|&\ll A^2 H,\\
  \sum_{0\le j<H-h}|F_{j+h}-2^{\phi_{j+h}-\phi_j}F_j|
                  &\ll A^2 H h\qquad(1\le h<H),                   \tag{4}
 \end{split}
\]
with fixed implicit constants. We claim
\[
       \frac1H\#\{j<H:\|F_j/M-\theta\|\le1/A\}\ll 1/A.             \tag{5}
\]

Choose \(\eta>0\) sufficiently small that
\(4\eta<\tau/(4D_0)\). We use the following direct rotation
bounds. The discrepancy of \(\phi_j\) on the H dates against
intervals is \(O(X^{-\tau/(2D_0)})\). Indeed take a reduced
Dirichlet approximation p/q with
\(Q^{1/D_0}\le q\le Q=\lfloor X^{\tau/2}\rfloor\) and
\(|q\gamma-p|\le 1/Q\). On blocks of q terms compare with
a translated uniform grid within \(1/Q\), as in MIDDLE_BITS
Section 2. The error is \(O(1/q+q/H)\).

If \(M\ge X^{1-2\eta}\), the model
\(2^{\phi_j-\phi_0}F_0/M\) has the form \(V2^{\phi_j}\) with
\(1/4\le |V|\le X^{2\eta}\).
By (4) our target in (5) is contained in the corresponding
model target with width enlarged by \(O(A^2H/M)\).
Under Lebesgue measure this enlarged set of phases has measure
\(O(A^{-1}+A^2 H/M)\), since its inverse images are
\(O(1+|V|)\) intervals and the derivative has magnitude
\(\gg|V|\). Applying the discrepancy bound on each interval proves
(5) in this case, for small enough \(\lambda\), using \(A\le(2X)^\lambda\).

### The smaller moduli

We detail how the proof of MIDDLE_BITS Section 2 changes.
Let \(e(x)=\exp(2\pi\mathrm i x)\),
\(C(P)=|H^{-1}\sum_{j<H}e(F_j/P)|\).
In the last range \(X^{1-2\eta}\le P\le X^{1-\eta}\)
we have \(C(P)\ll X^{-\eta/2}\). In fact the model has
\(X^\eta/2\le |V|\le X^{2\eta}\) at this modulus.
Its integral over the uniform phase is \(O(1/|V|)\) by
integration by parts. Its variation is \(O(|V|)\), so the
discrepancy error is \(O(|V| X^{-\tau/(2D_0)})\), and (4)
costs \(O(A^2 H/P)\).

For \(J=\lceil32/z^2\rceil,\ z=C(P)>0\), a return
\(q\gamma\equiv\zeta\bmod1,\ |\zeta|=\delta\), with
\(J\delta<1/10,\ Jq\le H\), permits the transfer
\[
       \frac{P}{2J\delta}\le P'\le\frac{2P}{\delta},
                 \qquad C(P')\ge z^2/8                            \tag{6}
\]
provided
\[
             C_1(J\delta+Jq/H+A^2 Jq/P)\le z/2 .
\]
Here \(C_1\) is fixed. Indeed averaging shifted tests and applying
Cauchy–Schwarz as in MIDDLE_BITS (6)–(7) only uses the mean
phase errors in (4) at \(h=iq,\ 0\le i<J\). A translated
initial phase does not change the boundary count on each
progression of step q.

Take \(\beta<\tau/4\) positive with
\((D_0+2)\beta<1-2\eta\). There is \(\sigma>0\), independent
of sufficiently small \(\lambda\), such that
\[
               C(P)<X^{-\sigma}\qquad
                    (X^\beta\le P\le X^{1-2\eta}) .               \tag{7}
\]
To check this take \(0<\nu<\min(\eta/(4D_0),\beta/4)\)
and \(Q=\lfloor X^\nu\rfloor\), then
\(1\le q\le Q,\ Q^{-D_0}\le\delta\le1/Q\).
As long as \(z\ge X^{-\nu/10}\), (6) applies with
\(\lambda\le\nu/100\) and gives
\(PX^{\nu/2}\le P'\le PX^\eta\).
This reaches the last range within \(1+\lceil 4/\nu\rceil\)
steps. Choose \(\sigma\) so small that a starting
\(z\ge X^{-\sigma}\) would stay above \(X^{-\nu/10}\)
under that many applications of \(z'\ge z^2/8\).
This proves (7).

For \(M<X^{1-2\eta}\) we need
\[
       C(M/j)\le 1/A\qquad(1\le j\le\lceil A\rceil).              \tag{8}
\]
When \(P=M/j\) is already in (7) this is immediate by
decreasing \(\lambda\). Below \(X^\beta\) use
\(Q=\lfloor Pz^4/(C_2 A^2)\rfloor\) for a sufficiently large
fixed \(C_2\). At all steps \(P\ge M/\lceil A\rceil\),
so \(A\le P^{1/40}\) for large W and sufficiently small
\(\lambda\). When \(z\ge P^{-1/40}\), Dirichlet gives q as
above at this Q and (6) yields
\[
         P^2 z^6/(C_3 A^2)\le P'\le P^{D_0+2},\qquad z'\ge z^2/8   \tag{9}
\]
for a fixed \(C_3\ge1\). Indeed \(J\delta\ll A^2/(Pz^6)=o(z)\),
\(Jq/H=o(z)\), and \(A^2 Jq/P\le 33z^2/C_2\).

Starting at \(P_0=M/j\), write
\(l_i=\log P_i,\ d_i=1+\log(8C_3 A^2/z_i)\).
As long as (9) is used,
\[
               d_i\le2^i d_0,\qquad l_i\ge2^i(l_0-3i d_0).
\]
If (8) fails then \(d_0\le 3\lambda W+O(1)\).
The number \(2+\lceil\log_2(\log X/l_0)\rceil\) is \(O(R)\)
because \(l_0\ge(\log M)/2\) and \(X\le dC^2 S\).
For \(\lambda\) sufficiently small and W sufficiently large,
through this many steps \(3i d_0\le l_0/2\), and
\(d_i/l_i\le 2d_0/l_0<\min(1/40,\sigma/2)\).
Thus we reach the range of (7) with a contradicting bias.
There is no overshoot by the choice of \(\beta\). This proves (8).

Now majorize the event in (5) by
\[
            \frac3{n^2}\left|\sum_{j=0}^{n-1}
                         e(j(F_t/M-\theta))\right|^2,
                      \qquad n=\lfloor A/4\rfloor ,
\]
using the sine formula. Its average is \(O(1/A)\) by (8),
which proves the local estimate.

## 2. From a harmonic bound to local blocks

Call a date t good if every available prefix beginning there
has
\[
               \sum_{r=t}^{t+h-1}\sum_i 1/x_{i,r}\le A h/S.
\]
There are at most \(dN/A\) other dates. Greedily select the
first bad date, discard a violating prefix and repeat after it.
Each discarded length is charged against (1) on disjoint pieces.

Split the whole time interval into consecutive blocks of
\(P=\lfloor S^\pi\rfloor\) dates, discarding the final partial
one. In one such block consider the good hits of the event
in (2) with \(\kappa=\lambda\). If there are none, move on.
Restart time at the first one. For each path define
\[
 R_{i,j}=2^{G_{i,j}-\lfloor j\gamma\rfloor}x_{i,j}
        =2^{\{j\gamma\}}x_{i,0}
                       \prod_{r<j}(1+1/(3x_{i,r})),
 \qquad G_{i,j}=\sum_{r<j}a_{i,r}
\]
in restarted notation. Then
\(S/A\le R_{i,j}\le 3CS\) for all remaining dates in the block,
since \(AP/S=o(1)\) by making \(\lambda\) small.
At any good hit \(S/A\le x_{i,j}\le CS\), so the vector
of integers \(k_i=G_{i,j}-\lfloor j\gamma\rfloor\) has
\(O_{C,d}((1+\log A)^d)\) possibilities throughout the block.

Fix one vector k and use the single real sequence
\[
                    F_j=\sum_i c_i2^{-k_i} R_{i,j}.
\]
At hits of this type \(F_j=U_j\). Start at the first good hit
of this type and use the length \(H=\lfloor |F_j|^\tau\rfloor\)
from Section 1. If the block fits, apply (5) throughout it,
then start again at the first such hit still to its right.
If the block would not fit, simply count the remaining
\(O(S^\tau)\) dates for this vector k.

Here is why (4) holds in each local block. Restart the local
index at zero, keeping the shifted initial phase. The coefficient
magnitudes in F are \(O_C(A)\). For a shift from local index r
to \(r+h\), after applying the stated phase multiplier the error
is bounded by
\[
         O_{C,d}\left(A S\sum_{j=r}^{r+h-1}\sum_i 1/x_{i,j}\right)
\]
by the product formula and \(AP/S=o(1)\).
The total reciprocal sum in the local block is at most \(AH/S\)
by goodness of its first date. This gives the first bound of (4),
and summing over r uses each summand at most h times, giving
the second. This use of a fixed k is important. A different
combination at every date would not have these shift bounds.

Together these estimates bound the fraction in (2) by
\[
   O\left(A^{-1}+P/N+
      (1+\log A)^d(A^{-1}+S^\tau/P)\right)\ll A^{-1/2},
\]
by decreasing \(\lambda\) if necessary. This proves (2).

## 3. Uniform low-digit separation

For fixed \(a>0,C\ge1\) and any \(\delta>0\), on two paths
in \([S,CS]\) with no equal-date merger, take
\[
                  n=\lceil K\log_2\log(3S)\rceil
\]
with fixed K sufficiently large depending on \(a,C,\delta\).
Their low n digits can agree on at most \(\delta N\) of N
dates, for \(N\ge S^a\), by (3). This also holds on **every**
such subinterval, with its own length in place of N.
It is uniform over shifts, so a single schedule can be selected
for a whole family, as follows.

## 4. Near-optimal delayed answers with no launch bits

Consider any given family of P paths of length \(2H\) staying
in \([S,CS]\), \(H=\lceil S^a\rceil\), with pairwise distinct
states at each date. Fix \(0<\epsilon<1/10\). In a probe at
date t we report a fixed function of the low n bits of \(x_t\),
with b output bits. Both b and K in Section 3 are fixed constants
depending only on \(a,C,\epsilon\). There is a schedule of
probes, all in \([H,2H)\), separated by at least \(\sqrt H\),
such that the path is recovered with at most
\[
                       (1+\epsilon)\log_2 P+O_{a,C,\epsilon}(1)
\]
answer bits. The main schedule is fixed and tolerates a positive
fraction of corrupted answers. Boundedly many extra answers
are adaptive and read without errors. The tables of the functions
are part of the design and may be different for different probes.

Indeed put \(\rho=\epsilon/10,\ k,b\ge100/\rho\) fixed integers.
Choose \(\delta>0\) so small that
\(\binom k2\delta\le 2^{-b(k-1)}\) and take n accordingly.
Choose a uniform date in the probe interval and a fresh independent
uniform random table from n bits to b bits. On any fixed k-tuple
of distinct paths, except for probability \(\binom k2\delta\)
all input words are distinct. Thus the probability of a common
answer is at most \(2^{1-b(k-1)}\).

Suppose \(P\ge k\). Take
\(m=\lceil(1+4\rho)\log_2 P/b\rceil+2\) independent probes.
The union bound on k-tuples and agreeing coordinates gives
\[
        P^k\,2^m\, 2^{(1-b(k-1))(1-\rho)m}<1/2
\]
by the choices above. The separation of dates costs failure
probability \(O(m^2 H^{-1/2})=o(1)\) since \(P\le CS\).
Fix a schedule with both properties. Any set of paths matching
the received answers except for at most \(\rho m/(2k)\)
corruptions per path has size less than k, by taking the common
correct positions. For \(P<k\) simply start with this bounded list.
Finish by choosing one fresh date for each remaining pair where
their low words differ, and a table separating those words.
The many available dates allow the separation constraint as in
[MIDDLE_BITS](MIDDLE_BITS.md). This proves the assertion.

If the next n valuations are supplied at each probe instead,
they determine the low n bits by the common affine congruence
and the odd multiplier \(3^n\). For this version assume enough
future dates, or shorten the probe interval by n. For (3) on
the shortened interval use, for example, exponent \(a/2\)
from the start when choosing K. Only the b-bit functions of
these words count toward the displayed answer length.

**First gap.** The nonzero restriction in the arithmetic application
allows actual mergers. Even on nonmerging paths the proof does
not force a fixed positive fraction of valuation differences
for every pair, nor does the decoding cost by itself preclude
a long orbit in a band.

## Finite controls

Run `python3 -B check_sparse_comparisons.py` and
`lean -DwarningAsError=true SparseComparisons.lean` with Lean
4.36.0 and Std. The estimates and asymptotic assertions are
written arguments.

The finite script imports the example family from
[MIDDLE_BITS](MIDDLE_BITS.md). Its 87 paths have distinct final
states. On these paths six four-bit replies computed by specified
tables from ten low bits give minimum Hamming distance three,
enough to correct one error without any launch bits. The tables
were selected for this finite test. It is separate from the
asymptotic parameter choices.

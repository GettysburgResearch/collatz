# Entropy after introducing another shift

**Proposed written theorem.** Consider either the shortcut or the
odd-only evolution on positive integers,
\[
   2x_{i+1}=3^{e_i}x_i+e_i,\quad e_i=x_i\bmod2,\qquad\text{or}\qquad
   2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\quad x_i\text{ odd}.
\]
Write W for the parity tape e or the native valuation tape a,
respectively. For odd-only evolution on \([s,4s)\), W may also
be the two tags c, where \(c_i=2\) if \(x_i<2s\), 1 otherwise.
Entropies and logs are binary unless specified.

Fix \(B\ge1,\ 0<\zeta\le1,\ m\ge1\), all independent of M, and set
\[
 \tau=\frac{\zeta}{8(m+1)},\qquad \theta=\tau/8,\qquad
 \omega=\tau/16,\qquad
 T=\lfloor M^\theta\rfloor,\qquad n=\lceil\tau\log M\rceil .
\]
Take a segment of M **distinct** states, with
\[
       \max x_i\le M^B,\qquad R=\max x_i/\min x_i\le M^\omega .
\]
Cyclic indexing is also allowed for primitive cycles of period M.
Write I for a uniform starting index from **any** subset of at least
\(M^\zeta\) dates. Put \(U_l=(W_{I+l+j})_{0\le j<n}\).
Use lags l such that the whole observed segment from departure
\(I+l\) through state \(x_{I+l+n}\) is available for every I.

There are constants \(\eta,c>0\) depending only on \(B,\zeta,m\).
For any discrete side information S jointly distributed with I
with \(H(S)\le mn\), in **any interval of L consecutive valid lags**
with \(L\ge T\),
\[
          \#\{l:H(U_l\mid S)<\eta n\}=O(LM^{-c}).                \tag{1}
\]
This is uniform in S and the subset of starts. In particular,
one may take as S the observed words at any fixed list of earlier
choices of lag, increasing m to cover their entropy.

Here are two consequences.

* Given **any fixed positive target A** in bits per date, one can take
  \(m=\max(1,A)\) and a fixed number D of lags so that, for all
  but an \(O(M^{-c})\) fraction of D-tuples from the interval,
  \[
                    H(U_{l_1},\ldots,U_{l_D})>A n .             \tag{2}
  \]
  Indeed expose the lags in order. While the target has not
  been exceeded, use the preceding words as S in (1). Apart
  from the indicated exception, each new word adds at least
  \(\eta n\) bits, so \(D=\lfloor A/\eta\rfloor+1\) suffices.
  Under successive uniform sampling, the interval for each
  choice may depend on the earlier lags, provided it has the
  indicated length. For a fixed required
  lower bound \(L\ge M^\lambda\) with arbitrarily small \(\lambda>0\),
  one can decrease \(\tau\) in all definitions so that
  \(\theta\le\lambda\), retaining the claims with new constants.
* In the cyclic case with I uniform modulo M and fixed spread,
  both lower bounds pass to every fixed positive word length u
  in place of n, with a vanishing error. For (1) this statement
  applies when S is the aligned words of length n at a fixed
  number of other lags, with m at least twice their number.
  One may include **any fixed extra margins** on these conditioning
  words at length u, on either side. The same good lags or tuples
  work simultaneously for all fixed lengths and margins as M grows.
  In particular (2) gives limiting stationary joint entropy rates
  at least A, for any prescribed A, including \(A>\log_2 3\).
  This concerns the joint entropy of D tapes. Each individual
  tape still has its own alphabet bound.

For a primitive odd cycle of minimum s and fixed spread the
polynomial height hypothesis holds with \(B=4\) eventually, by
\(s\le M^{3+o(1)}\) as in [ManyTracks](ManyTracks.md). The
Diophantine input both for this application and in §1 below is
the bound on the irrationality exponents of the log ratios in
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
It is used ineffectively and the claimed formalization of the
external bound has not been replayed here. The proof of (1)
needs only finite irrationality exponents, with adjusted constants.

## 1. How often can a rotated exponential be near an integer?

Let
\[
        (D_0,\alpha)=(3,-\log_3 2)\quad\text{or}\quad(2,\log_2 3).
\]
Write \(\|\cdot\|\) for distance to the nearest integer and
\(\{\cdot\}\) for fractional part. For fixed \(F\ge1\), let
\[
                    K=\lceil11(F+1)\rceil,\qquad
                    \sigma=1/(100 K^2).
\]
Uniformly for \(1\le q\le T^F\), even real q,
\[
 \#\{0\le t<T:\ \|qD_0^{\{t\alpha\}}\|\le T^{-1}\}
                              \ll_F T^{1-\sigma}.                \tag{3}
\]

Indeed Dirichlet approximation with parameter
\(\lfloor T^{1/10}\rfloor\) gives an integer \(1\le h\le T^{1/10}\)
and \(\delta=h\alpha-z\), z integral, with
\[
                     T^{-1/3}\le|\delta|\le T^{-1/11}
\]
for large T. The lower bound follows from
\(\|h\alpha\|\gg h^{-3}\) by the stated external exponent bound
\(\mu\le3\). Take k minimal with \(q|\delta|^k\le T^{-1/20}\).
Then \(1\le k\le K\) and
\[
                  T^{-2/5}\le q|\delta|^k\le T^{-1/20}.          \tag{4}
\]

Split the dates by residue modulo h and then into blocks of at
most \(P=\lfloor T^\sigma\rfloor\) successive dates in the
progression, full blocks except possibly the last. Each splits
into at most two pieces at a fractional-part wrap since
\(P|\delta|<1\). On each piece use the progression index x
reset to start at zero. The tested value is then
\(f(x)=qD_0^{v+x\delta}\) with \(0\le v+x\delta<1\)
also between integer indices.

Suppose \(k+1\) hits occur on that piece at
\(0\le x_0<\cdots<x_k<P\). Put
\[
         a_j=\prod_{i\ne j}(x_j-x_i),\qquad
         V=\prod_{i<j}(x_j-x_i),\qquad
         L(f)=\sum_{j=0}^k f(x_j)/a_j .
\]
By Lagrange interpolation and k applications of Rolle's theorem
to the interpolation error, \(L(f)=f^{(k)}(\xi)/k!\) somewhere
in the interval of the nodes. Thus
\[
                     |L(f)|\asymp_F q|\delta|^k .
\]
Round each hit to the nearest integer, giving node values y.
Since every \(|a_j|\ge1\), this changes L by at most
\((k+1)T^{-1}\). Consequently (4) gives
\(0<|L(y)|\ll_F T^{-1/20}\). But each \(a_j\) divides V and
\(V\le P^{K(K+1)/2}\le T^{1/100}\), so
\(V L(y)\) would be a nonzero integer of magnitude below one.
This contradiction bounds hits per block by \(2K\).
There are at most \(T/P+h\) blocks, proving (3).

## 2. What colliding words imply

Work on any T consecutive valid lags beginning at l. In this
section reset time zero to \(I+l\). Put
\[
 g_t=\begin{cases}
     \lfloor t\alpha\rfloor+\sum_{j<t}e_j & \text{shortcut},\\
     \lfloor t\alpha\rfloor-\sum_{j<t}a_j & \text{odd-only},
 \end{cases}
 \qquad C=\lceil\log_{D_0}R\rceil+2 .
\]
Here the sums start at zero. The product of the linear multipliers
up to t is exactly \(D_0^{g_t}D_0^{\{t\alpha\}}\).
Every suffix product within this interval is at most R since
the inhomogeneous increments are nonnegative. Thus
\[
       0\le x_t-D_0^{g_t}D_0^{\{t\alpha\}}x_0\le R T,
       \qquad |g_t|\le C\qquad(0\le t<T).                        \tag{5}
\]
For the last bound, the multiplier is at most R and at least
\(1/(2R)\), as \(\min x_i\ge M/R\) and \(RT=o(M/R)\).
Hence the following are integers with a common analytic model,
\[
 Z_t=D_0^{C-g_t}x_t
     =D_0^C D_0^{\{t\alpha\}}x_0+O(R^3 T).                        \tag{6}
\]
The coarse \(R^3\) suffices.

At any observed t, record the word \(U_{l+t}\) and also \(g_t\).
For equal parities or native words of length n, the initial
states at that date agree modulo \(2^n\). Indeed subtract the
two affine iterates with identical words. The multiplier on the
initial difference after clearing denominators is odd, and
the terminal difference is multiplied by \(2^n\) or by
\(2^{\sum a_i}\), respectively. Thus equal records imply
\(2^n\mid Z_t-Z'_t\), where a prime denotes a second start.

When W is the two tags c, record one additional final tag and
the winding word on the n departures. To check the short cost,
set \(Y_i=c_i x_i\), \(u_i=\log(Y_i/(2s))\in[0,1)\), and write
\[
  2^{b_i}Y_{i+1}=3Y_i+c_i,\qquad
  a_i=b_i+c_{i+1}-c_i,\qquad
  u_{i+1}=u_i+\gamma+\log(1+1/(3x_i))-b_i,\quad\gamma=\log_2 3 .
\]
The partial sums of b in any length-n window starting at j are
\(\lfloor u_j+t\gamma+O(n/\min x_i)\rfloor\), \(0\le t\le n\).
For the unperturbed floors there are at most \(n+1\) lists by
the phase cuts. At most one entry can change, by at most one,
since distinct cuts have circular separation \(\gg n^{-3}\)
by the same irrationality-exponent bound. This gives only
\(O(n^2)\) lists. The tag record recovers all n native valuations.
In all cases the extra record beyond the word has cost
\(O(\log\log M)\) per observed date t.

Record at \(t=0\) and at \(t_1,\ldots,t_d\in[0,T)\), with d fixed.
If all records agree for different I, the two initial states
are different by distinctness on the segment or primitive cycle.
Hence, ordering the starts so that \(x_0>x'_0\), we have an integer
\[
 q=\frac{D_0^C(x_0-x'_0)}{2^n},\qquad
        1\le q\le M^{B+1}\le T^F,\qquad F=2(B+1)/\theta .
\]
Subtracting (6) at each selected date and using divisibility gives
\[
             \|q D_0^{\{t_j\alpha\}}\|\ll R^3 T/2^n\le O(T^{-2})
                            \qquad(1\le j\le d).                 \tag{7}
\]
Indeed \(3\omega+3\theta<\tau\). All implied constants are uniform.

## 3. Information recovered and the lower bounds

Take \(\sigma\) from §1 for this F, choose an integer
\(d>4F/\sigma\) and put \(\eta=1/d\). In any set E of at least
\(T^{1-\sigma/2}\) dates in \([0,T)\), all but a vanishing
proportion of the tuples in \(E^d\) give records identifying I
uniquely. By (7) and (3) the bad proportion is at most
\[
               T^F\big(O_F(T^{-\sigma/2})\big)^d=o(1)
\]
by a union bound over the positive integers q. In particular,
this identification is uniform in all the possible starts.

The entropy of the reference word \(U_l\) is at most \(2n\).
For native valuations,
\[
        \sum a_i\le \gamma n+\log R+O(n/\min x_i)<2n
\]
on every n-word. The number of positive compositions of sum
at most \(2n\) is at most \(2^{2n}\), for example by marking
partial sums. For a binary word the bound is immediate.

If E consists of dates with \(H(U_{l+t}\mid S)<\eta n\)
and has this size, choose an identifying tuple inside E.
By the chain rule and conditioning,
\[
 \begin{split}
       \zeta\log M&\le H(I)\\
          &\le H(S)+H(U_l)+\sum_{j=1}^d H(U_{l+t_j}\mid S)
                                           +O_d(\log\log M)\\
          &\le (m+3)n+O_d(\log\log M).
 \end{split}
\]
This contradicts \((m+3)\tau<\zeta\) for large M. Thus there
are fewer than \(T^{1-\sigma/2}\) bad lags in the interval.
Cover an interval of length \(L\ge T\) by at most \(2L/T\)
subintervals of length T, allowing a final overlap, and take
\(c=\theta\sigma/2\). This proves (1).

For the stationary consequence at fixed spread, tile the length-n
word by u-words, using an extra incomplete piece if necessary.
For (1), discard \(O(1)\) edge blocks to accommodate the fixed
conditioning margins. The conditional entropy of the length-n
word is at most the sum of the conditional entropies of the
retained blocks given their own side blocks with margins, plus
\(O(1)\) for the discarded sites. The alphabet is bounded, since
\(a_i\le\log(4R)\) for the odd map. Stationarity makes all retained
terms equal. Divide by n and take the lower limit. For (2) use
the same tiling without conditioning. The fixed-size bounds
pass to subsequential limiting laws by continuity on the finite
alphabets. The conclusion is about growing cycles or segments.
It does not exclude them or imply the Collatz conjecture.

## 4. Pairwise consequence at every nonzero shift

For the shortcut parity and odd-only valuation tapes, any two
different starting dates z and w (distinct modulo M when cyclic)
satisfy
\[
 \#\{0\le t<T: W_{z+t+j}=W_{w+t+j}\ \text{for every}\ 0\le j<n\}
                        \ll_F T^{1-\sigma}\log M .                \tag{8}
\]
The two windows with all their endpoints must be available. This
is a uniform bound, even if only those two starts are considered.
For the two tags the same bound holds with equality also required
of the corresponding winding words and the final tag.

Indeed group the matching dates by the integer
\(g_t(z)-g_t(w)\), with g defined separately at the two starts.
There are \(O(\log M)\) possibilities by (5). In a nonempty class
let u be the first matching date. Start the two segments afresh
at \(z+u,w+u\). At each matching date t of the same class their
new exponents \(g_{t-u}\) agree. This follows by subtracting
the two cumulative grade differences at t and u, as the floor
terms cancel. Thus equality of full records holds at zero and
on this translated class. Use (7) for its one anchor integer q,
then (3) to bound the size of that class. Summing proves (8).
A covering as above gives a proportion \(O(M^{-c})\) on every
longer interval too.

The finite-scale argument for (1), (2), (8) also works with each observed
word replaced by the single residue \(x_{I+l}\bmod 2^n\). More
generally one can use any common modulus in \([2^n,2^{2n}]\),
replacing \(2^n\) by the modulus throughout the congruences and
the definition of q.

[ConditionalMoves.lean](ConditionalMoves.lean) checks the rounding
obstruction at distinct integer nodes given the gap products and
derivative bounds, the common-word divisibility, the
near-integer implication and the tuple selection inequality.
Lean 4.36.0 with Mathlib and warnings as errors prints only the
standard logical axioms for those theorems. The approximation,
asymptotic and entropy steps are written. The accompanying
[test_conditional_moves.py](test_conditional_moves.py) exercises
the finite computations with exact arithmetic.

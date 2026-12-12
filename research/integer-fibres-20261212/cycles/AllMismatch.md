# Mismatch entropy at every cyclic lag

**Proposed written proof.** In a primitive positive odd cycle write
\[
  2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad
  s=\min x_i,\quad x_i<4s .
\]
Use p for the odd period, and write \(c_i=2\) if \(x_i<2s\),
\(c_i=1\) otherwise. A lag l may be **any nonzero residue modulo p**.
For a uniform date I modulo p define
\[
   B_i=\mathbf1_{c_{i+l}\ne c_i},\qquad
   D_i=(a_{i+l}-a_i)\bmod2 .
\]
These use ordinary cyclic shifts with **no wrap multiplier**.
For each fixed positive u, uniformly in the lag,
\[
  \boxed{\begin{split}
   \liminf_{s\to\infty} \frac1u H(B_I,\ldots,B_{I+u-1})&\ge 2^{-25},\\
   \liminf_{s\to\infty} \frac1u H(D_I,\ldots,D_{I+u-1})&\ge 2^{-25}.
  \end{split}}                                                     \tag{1}
\]
Entropies and logs are binary. In particular neither binary tape
can become a low-entropy process, even if one keeps only the
parity of the native valuation differences. The second conclusion
holds equally for residues modulo any integer \(m\ge2\).

We use the winding properties from
[ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md)
and \(s\le p^{3+o(1)}\) from the exponent bound stated in
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079),
as in [FourForms](FourForms.md). The external input has not been
replayed here and is used ineffectively. The proof combines the
averaging step of FourForms with the short integer polynomial
of [WINDING](WINDING.md). An unsigned bit determines the missing
tag at the decisive column. The exact half turn needs an
additional word count.

## 1. Setup and the ends of the lag range

Let \(r_i\) be the zero-based rank of \(Y_{r_i}=c_i x_i\)
in \([2s,4s)\). Write \(C_{r_i}=c_i\) and extend both rank
arrays by doubling at p. Use \(\gamma=\log_2 3\), \(A=\sum_i a_i\)
and \(e=A-p\). The inputs give
\[
\begin{gathered}
  r_{i+1}=(r_i+e)\bmod p,\qquad \gcd(e,p)=1,\qquad
  b_i=1+\lfloor(r_i+e)/p\rfloor,\\
  a_i=b_i+c_{i+1}-c_i,\qquad
  2^{b_i} Y_{r_{i+1}+z}=3Y_{r_i+z}+C_{r_i+z},\\
  Y_r=2s\,2^{r/p}+O(p)\quad(0\le r<p),\qquad A/p=\gamma+O(1/s).
\end{gathered}                                                     \tag{2}
\]
The middle recurrence holds at every nonnegative displacement z.
The labels satisfy \(Y_r\equiv C_r\bmod 2\) on fundamental ranks.

Let j be \(le\bmod p\). We can replace l by \(-l\) without changing
the word entropies in (1), since this just translates the index.
Thus \(0<j\le p/2\). For any tape V put
\(h_n(V)=H((V_{I+t})_{0\le t<n})/n\).

If \(j\le p/32768\), the small-shift argument of FourForms §2
gives
\[
                        h_n(B)\ge 2^{-16}-o(1),
                        \qquad n=\lceil\log_3(512s)\rceil.         \tag{3}
\]
For clarity, one may use the ordinary cyclic indicator directly
in that proof. The indicator at lag \(kl\) is the XOR of k shifted
copies at lag l. For \(1\le k\le64\) these shifts have \(kj\le p/512\).
Their signed **unwrapped** differences each have word entropy per
site at least \(\gamma/3-o(1)\) by FourForms (4). At one of these
lags the ordinary mismatch probability is at most \(65/128\) by
averaging over the 65 copies. Thus the sign and wrap cost at
that lag is at most \(65/128+1/256+o(1)\) per date, giving (3).

When \(0<p/2-j\le p/65536\), apply (3) to lag \(-2l\), whose
displacement is \(p-2j\). Its indicator is obtained from two
translated copies of B. This gives \(h_n(B)\ge 2^{-17}-o(1)\).

It remains to handle the following two cases, where \(d,\rho\)
are parameters for a short measurement.

| Range for \(\beta=j/p\) | d | \(\rho\) |
|---|---:|---:|
| \(1/32768<\beta<1/2-1/65536\) | 3 | \(9/5\) |
| \(\beta=1/2\) | 2 | \(51/25\) |

In either case \(\|k\beta\|\ge 1/32768\) for \(1\le k<d\),
with distance to the nearest integer.

## 2. Reading one missing tag

Set \(\lambda=2^\beta,\ L=\lceil(s/p)^{1/d}\rceil\).
There are integers \(P_0,\ldots,P_{d-1}\), not all zero, with
\[
              |P_k|\le L,\qquad
              \left|\sum_k P_k\lambda^k\right|\ll L^{1-d}.
\]
Indeed take the difference of neighboring values in the sorted
list for all coefficient choices in \([0,L]\), whose range has
length \(O(L)\). With \(\theta_i=r_i/p\), put
\[
      g_m=\lfloor\theta_i+m\beta\rfloor,\qquad
      Z_{i,m}=Y_{r_i+mj}=2^{g_m}Y_{r_{i+ml}},
\]
where g is written for a single date i at a time. Use all
measurement starts \(0\le t<J=196621\), and put
\[
           R_{i,t}=2^{-\lfloor t\beta\rfloor}
                         \sum_{k<d}P_k Z_{i,t+k}.                 \tag{4}
\]
These are integers. Substituting (2) gives
\[
   |R_{i,t}|\ll sL^{1-d}+pL\ll p^{1+2/d+o(1)}                    \tag{5}
\]
since \(2^{g_{t+k}-\lfloor t\beta\rfloor}=O(1)\).
In particular the size bound is uniform in the chosen start t.
From (2) the update is
\[
 2^{b_i} R_{i+1,t}=3R_{i,t}+
         \sum_{k<d} P_k2^{g_{t+k}-\lfloor t\beta\rfloor}
                                      c_{i+(t+k)l}.                \tag{6}
\]

Suppose we know the floors and all the measurements at date i,
and the adjacent comparison bits \(B_{i+ml}\) for
\(0\le m<J+d-2\). Then we know **all** the tags \(c_{i+ml}\)
for \(0\le m\le J+d-2\).

To prove this, for nonzero coefficients only, let \(k_*\)
minimize \(v_2(P_k)+k\beta\). This is a unique minimizer and
the gap to each other value is at least \(1/32768\).
As in WINDING §3 there exists \(0\le t<J\) at which \(k_*\)
uniquely minimizes
\[
                         v_2(P_k)+g_{t+k}.                        \tag{7}
\]
Indeed start t at the midpoint of the allowed range. If another k
has value at most the one at \(k_*\), move t by \(k-k_*\).
At \(m=t+k_*\), the residual \(g_m-m\beta\) decreases by at
least \(1/32768\) with each such move. It stays in
\((\theta_i-1,\theta_i]\). There is room for 32768 moves of
size at most two, and that many are impossible.

Divide \(R_{i,t}\) by 2 to the power of the minimum in (7) minus
\(\lfloor t\beta\rfloor\). Its parity is the parity of the
fundamental label at \(i+(t+k_*)l\), hence determines its tag
from \(\{1,2\}\). This uses the floors alone in (7), so that
**either** parity outcome is informative. All the other tags
now follow in both directions by the adjacent comparison bits.

## 3. Counting the initial tag word

Put \(n_0=\lceil\rho\log_3 p\rceil\) and
\(n=\max(n_0,\lceil\log_3(512s)\rceil)\).
Record the winding words, and the floors g for all used columns
over n dates. This costs \(O(\log(n+1))\) bits, since each entry
is known from the starting phase with a bounded number of cuts,
and J is an absolute constant. Record also the adjacent comparison
tapes over these dates, and the base tags for the first \(n_0\)
dates. Their combined information determines I. In fact the first
\(n_0\) base tags recover all corresponding column tags, fixing
the forcings in (6). Differences between candidate values of
each initial measurement are multiples of
\(2^{\sum_{v<n_0} b_{I+v}}\ge 3^{n_0}/2\).
By (5) this exceeds twice the bound on a measurement for all
large p. Thus the measurements are determined and can be advanced
to date \(I+n_0\). The readout of §2 and (6) then recover the
tags on the remaining dates one by one. Finally the base tags
and winding word over n dates identify the initial label by the
same divisibility argument in (2), hence identify the start.

For \(d=3\) one can count the first \(n_0\) base tags without using
the comparison bits. A winding of one forces \(c_i\le c_{i+1}\);
such edges are isolated. Pair their endpoints and leave all
others as single dates. There are \((2-\gamma)n_0+O(1)\) pairs
and \((2\gamma-3)n_0+O(1)\) singles, giving a log count of
\[
     ((2-\gamma)\gamma+2\gamma-3)n_0+O(1)<0.83n_0+O(1).           \tag{8}
\]

For \(d=2\), \(j=p/2\). Each date with \(b_i=1\) forbids a
transition of the base tags, and each date with \(b_{i+l}=1\)
also forbids a transition, since the bits B at both endpoints
specify how the other column reads from the base. These two
sets of dates are disjoint, as the phase interval for winding
one has length \(1-e/p<1/2\). Thus
\(2(2-\gamma)n_0+O(1)\) of the \(n_0-1\) internal edges are
constrained. The transition matrix on the two tags has operator
norm at most \(\varphi=(1+\sqrt5)/2\) at such an edge. Indeed
it is bounded entrywise by a zero-one matrix with exactly one
zero, equivalent by row and column permutations to
\(\left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right)\).
Use absolute values of the input vector for entrywise comparison.
At all other edges the bound is 2. Multiplying the norms and
accounting for the two endpoint vectors of ones gives a log
count at most
\[
     \big(2(2-\gamma)\log\varphi+2\gamma-3\big)n_0+O(1)
                  <0.752n_0+O(1),                               \tag{9}
\]
using \(\log\varphi<0.7\).

In both cases the indicated bound on the log count is less
than \(0.98\log p\) for all large p. The record therefore satisfies
\[
       \log p \le 0.98\log p+(J+d-2)n h_n(B)+O(\log(n+1)).
\]
The comparison cost here is subadditivity over translated copies,
using uniformity of I. As \(n\le 2\log p\) eventually and
\(J+d-2<2^{18}\), this proves \(h_n(B)\ge2^{-25}-o(1)\).

## 4. Passing to fixed windows

In every case n tends to infinity. Tiling the n-word by fixed
u-words gives the first assertion of (1) by subadditivity. From
(2),
\[
              D_i\equiv b_{i+l}-b_i+B_{i+1}-B_i\pmod2 .
\]
Hence one bit and the two winding words, at cost
\(O(\log(n+1))\), recover the length-n comparison tape from
the corresponding D-word. More generally, subtract the known
winding differences from the native differences modulo
\(m\ge2\). Summing these increments with one initial tag
difference recovers \(c_{i+l}-c_i\) modulo m throughout the
window. Its residue is nonzero exactly at the mismatches.
Tiling gives the second assertion, with alphabet size bounded
by five since \(1\le a_i\le3\).

The result concerns variation over uniform starting dates at each
given cyclic lag. It allows complex mismatch tapes and does not
rule out the hypothesized cycles.

## Finite replay

[AllMismatch.lean](AllMismatch.lean) verifies the two parity
outcomes of the selected measurement, propagation of a single
known tag by adjacent comparison bits, the modular recovery,
the transition matrix estimates with \(\varphi\) replaced by
\(81/50\), and the numerical margins. Use the
[Winding.lean](Winding.lean) bounded search with the residual
and tilted weights in §2. The reported axioms for the new file
are among `propext`, `Classical.choice` and `Quot.sound`.
The cycle and entropy arguments are written.

[test_all_mismatch.py](test_all_mismatch.py) checks 98,448
shifted minimum readouts including even selected labels, and
15,625 lists of binary transition masks for the half-turn count.
It searches through one small period for the readout in each
example. Run with Python 3.9 or later.

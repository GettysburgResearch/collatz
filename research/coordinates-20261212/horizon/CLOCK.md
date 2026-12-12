# Recovering a clock total with bounded entropy loss

**PROPOSED theorem and written proof.** In the notation of
[BRIDGE](BRIDGE.md), for every \(\epsilon>0\),
\[
                H(T\mid k)\le \epsilon(B+W)+C_\epsilon.         \tag{1}
\]
There is no dependence on the number n of clock pairs. This
removes the \(n^{o(1)}\) losses in the upper bounds of BRIDGE.
For either law and every fixed \(0<p<1\), for sufficiently
large fixed powers r,
\[
 \boxed{\displaystyle
   \max_{\ell(\xi)=n}|\widehat\mu(\xi)|\ll n^{-1/2},\qquad
   \sum_{\ell(\xi)=n}|\widehat\mu(\xi)|^r\ll_r n^{-(r-1)/2}.}   \tag{2}
\]
Here \(\ell(\xi)\) is the exponent of the character order.
A stronger localization statement will use the bounded error
in (1).

The proof uses the paired clocks of [ALL](ALL.md), the bridge
estimates in [BRIDGE](BRIDGE.md), and a quantitative variant
of [SEPARATION](SEPARATION.md) based on [SPANS](../section/SPANS.md).
All constants are allowed to depend on the clock law.

## 1. Counting the scales for two ordered lists

Let \(b,d\) be the two primes 2 and 3 in either order.
Take samples as in SEPARATION §1 with \(\delta=1/2\), allowing
a larger b-exponent bound. Thus there are at most K terms
\(z_i d^{a_i}b^{-c_i}\) with nonzero integer coefficients and
integer exponents, sorted by
\(0=a_1\le\cdots\le a_k\le N\). Require d-order of the sum
at least N, nonzero sum at every complete prefix (ending after
an entire tie in a), and \(\sum\log_d|z_i|\le N/2\).
Fix \(A\ge1\). Assume the \(c_i\) are interleaved from two
nondecreasing lists, each of range at most \(A N\), with
\(|c_i|\le U N\), \(U\ge A\). Then
\[
 \#\{j:\text{some }2^j\le N<2^{j+1}\text{ admits a sample}\}
                      \le \exp(C_A(K+\log(2U))).                \tag{3}
\]
The independence of the coefficient of K from U is important.

Here are the changes to SPANS §§2–4. Complete prefixes suffice
in the covering proof since every cut made away from exponents
includes whole ties. In the surviving set of m terms take the
span L with \(L-\sum\log_d|z_i|\ge mN/(2K)\). One term cannot
suffice by integrality. Put \(M=100K\), work in base d and
use the rounding in SPANS with \(n=N\), \(e_i\) the shifted
a exponents and \(B_i=\lceil M c_i\log_d b/N\rceil\).
Negative entries are permitted. The weights
\[
 M w_{i,\infty}=E_i+2-B_i+Z_i,\quad
 M w_{i,b}=B_i,\qquad
 M w_{i,d}=\begin{cases}-D&i=1,\\-E_i&i>1\end{cases}
\]
use \(E_i=\lfloor M e_i/N\rfloor\),
\(Z_i=\lceil M\log_d|z_i|/N\rceil\),
\(D=\lfloor M L/N\rfloor\). They bound the log form values
divided by N, with coordinate forms except for the first
form at d, replaced there by the sum. They have sum at most
\(-m/(4K)\) and magnitude \(O(U)\). Subtract the mean in
each column and divide by \(C U\) for an absolute sufficiently
large C. As in SPANS, the resulting twists have zero column
sums and the sum of their maxima is at most one. The height
parameter \(d^{C U N}\) permits saving exponent
\(1/(4C U K)\). The form parameters and exceptional subspace
test are unchanged. By
[Evertse–Ferretti, Theorem 2.3 and Lemma 15.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf),
the surviving set has no point in the exceptional subspace
and, for fixed array, all allowed points lie on at most
\(\exp(O(K+\log(2U)))\) dyadic N scales. Indeed the interval
count of SPANS §4 is \(4^m\) times a polynomial bound in m
and the inverse saving exponent, and the number of scales
per interval and in the initial cutoff satisfies the same
bound.

The choices of \(E,Z,D,m\) are \(\exp(O(K))\) by the same
stars and bars counts. To encode B specify the list assignment
for each index, the first value in each nonempty list with
\(O(UK+1)\) choices, then the ordered offsets from that first
value. These offsets lie in \([0,O_A(K)]\), so they admit
\(\exp(O_A(K))\) possibilities. This gives (3).

## 2. A fixed number of windows per scale

Temporarily let n be the number of pairs as in ALL (2).
Write \(Q=d^2\), and b for its prime \(b_*\).
Choose \(C_0\) large enough that every typical total in
BRIDGE §3 lies in \([0,C_0 n]\). Choose A above all means in
the compact parameter neighborhood of BRIDGE §2, then
\(\gamma>0\) sufficiently small that
\[
 \gamma A<1/4,\qquad \gamma\log Q<(\log b)/2,\qquad
                                      \gamma C_0<1/2 .
\]
Fix an integer \(q\ge1\), to be chosen large. Let
\(R=16^q,\ H_j=R^j\). For \(u=0,\dots,q-1\) set
\[
 m=m_{j,u}=\lfloor\gamma H_j16^{-u}\rfloor,\qquad
                         l=\lfloor m/10\rfloor.
\]
Use indices \(j\ge j_0\) with \(j_0\) large enough that
the smallest m is at least 100. All the windows \([l,m)\)
over all \(j,u\) are disjoint. For \(H_j\le C_0n\) the
corresponding prefix lengths m are at most \(n/2\).

For any path with proposed total T, base numerator k with
\(Q\nmid k\), and clocks long enough to make the lifts
\(Y_i=\operatorname{center}_{Q^i}(k b^{T_i-T})\), define
the cost on this window by
\[
   J_{[l,m)}+ m^{1/4}1_{\{T_m>A m\text{ or }\max_{i<m}t_i>\sqrt m\}}.
\]
The count J uses the jumps in ALL (2). Write \(C_j\) for
the sum of the q costs at scale j. Define \(K_j\) to be the
infimum of \(C_j+C'_j\) for two paths at common k with
\[
                         H_j\le T-T'<R H_j.
\]
The data here need only be defined through the longest prefix
under consideration. In particular \(K_j\) is independent
of n.

We claim, with constants independent of q and \(M\ge0\),
\[
                    \#\{j:K_j\le M\}
                           \le \exp(C(1+q+M/q)).               \tag{4}
\]
Choose witnesses with summed cost at most \(M+1\). Some
window has summed cost at most \(D=(M+1)/q\). The j with
\(m\le C'(1+D)^4\) on such a window satisfy the required
count directly from the sizes of m. Otherwise both paths
are regular there and have at most D jumps in total.

Apply SEPARATION §2 at this m and l, with \(h=T-T'\).
In detail, for every \(l\le s\le m\) the discrepancy
\[
                   b^{h-T_s}Y_s-b^{-T'_s}Y'_s
\]
has d-order at least \(2s\) and is nonzero. The first term
has magnitude at least \(b^{3H_j/4}\), and the second has
magnitude at most \(Q^m\). Its expansion from l to m uses
the two initial terms and at most D jump terms from the
two lists \(Q^i b^{h-T_{i+1}}a_i\) and
\(-Q^i b^{-T'_{i+1}}a'_i\). All complete prefixes are
nonzero. The log coefficient cost is at most
\(4l+O(D(1+\sqrt m))\le m\) for large enough \(C'\), using
\(|a_i|\le(Q+b^{t_i})/2\). Take \(N=2m\), with initial
d exponents zero and jump exponents \(2i\). The two
b-exponent lists are ordered, with ranges at most \(A m\),
and absolute values at most \(O_\gamma(16^{2q})N\).
Use (3) with \(K=\lceil D\rceil+2\) and
\(U=O_{A,\gamma}(16^{2q})\). For each u the N scales used
by distinct j are distinct. Summing the q bounds proves (4).

## 3. Encoding a total

We return to the actual joint law with entropy quantities
defined in BRIDGE §1. On the typical totals
\(|T/n-\mu_t|\le\epsilon_0/2\) we have
\[
       \mathbb E\left[1_{\mathrm{typ}}\sum_{j:H_j\le C_0 n}
                                   C_j\right]\ll B+W,           \tag{5}
\]
where the sum starts at \(j_0\). The implied constant is
independent of q. Indeed the jump counts are disjoint. Under
the reference bridge, given such a total, the probability
of irregularity at prefix length m is \(O(\exp(-c\sqrt m))\),
by the comparison in BRIDGE §2 and the exponential moment
bound on clocks. The weighted sum of irregularity indicators
is at most a fixed multiple of the largest \(m^{1/4}\) among
the failures, by geometric growth of m. It has a uniformly
bounded exponential moment by the union bound over lengths.
Apply the entropy inequality once relative to the bridge.
This proves (5).

Reveal whether T is typical. The entropy cost on atypical
totals, weighted by their probability, is at most
\(\eta\mathbb E d_n(T)+O_\eta(1)\) for any \(\eta>0\).
Indeed \(d_n(T)\gg n+T\) there, so compare to a normalized
geometric distribution of parameter chosen to charge at most
\(\eta d_n(T)\) in addition to a constant. The flag itself
costs at most \(\log 2\).

For typical paths with k fixed, at each used j reveal a flag
if \(C_j\ge K_j/2\). In descending j, the remaining possible
totals begin each stage with diameter less than \(R H_j\),
since this holds at the first stage by the range bound. At
an unflagged stage the total candidates have diameter less
than \(H_j\), by the definition of \(K_j\). No additional
field is needed. At a flagged stage give one of R indices
of consecutive intervals of width \(H_j\) beginning at the
smallest remaining candidate. This also gives the required
diameter for the next stage. After the last stage the total
is specified at bounded additional cost, depending only on q
and \(j_0\). This includes the case of no stages. This
description is an entropy bound and requires no algorithm
for finding the candidate sets.

At fixed q the entropy of the flag sequence is at most
the sum of the binary entropies. For flag probability s use
\[
    -s\log s-(1-s)\log(1-s)
               \le \eta K_j s+\log(1+\exp(-\eta K_j)).
\]
By (4) the sum of the second terms is finite for q large
depending on \(\eta\). The additional \(\log R\) per flag
is at most \(\eta K_j\) except at finitely many j, also
by (4). The sum of the costs \(K_j\) on flagged stages is
at most \(2\sum_j C_j\) pointwise. Combining with (5) gives
(1) by taking \(\eta\) small, then q large.

## 4. Consequences for Fourier moments

By BRIDGE (2)–(3), (1) gives for some \(c>0\)
\[
 \begin{split}
              D_*+L &\ge \tfrac12\log n+c(W+L)-C,\\
               H(k)&\le D_*+C'(W+L).
 \end{split}                                                     \tag{6}
\]
Here use \(B\ll W+L\) before choosing \(\epsilon\).
The first bound with k fixed in the variational formula
of ALL §2 proves the maximum bound in (2). For r large
enough we have
\[
 H(k)-r(D_*+L)\le -\tfrac{r-1}{2}\log n
                               -c_r(W+L)+C_r,\qquad c_r>0.      \tag{7}
\]
This proves the sum bound. The change from pairs to a
single exponent of order only changes constants. Both
estimates also hold for the larger expectations of mask
products in ALL (3), with the same variational bounds for
any restriction on the paths.

Together with [RESONANCE](RESONANCE.md) this gives matching
upper and lower bounds up to constants for every bias listed
there. A critical-drift lower bound is still open here.

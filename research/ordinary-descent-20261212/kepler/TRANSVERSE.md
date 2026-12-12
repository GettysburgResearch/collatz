# Distinct outer branches have an integrability gain

**Status.** Proposed written results using the [late merging
theorem](../path/LATE.md), [HARMONIC](HARMONIC.md), and
[COLLISION](COLLISION.md). We retain their notation. The stopping
argument below uses the capped estimates of [Weaver, paper 146,
(3)](https://rstation.ai/problems/collatz/papers/146). The critical rate
statement uses Tao's fine-scale estimate in the form
\(\|W_n-W\|_1\ll_A(n+1)^{-A}\), as recorded in
[paper 9, §6](https://rstation.ai/problems/collatz/papers/9).

We prove that the critical cross interaction has a moment strictly
above one. In particular for some \(\delta>0\),
\[
          \int C^{1+\delta}\,dm+\sup_n\int C_n^{1+\delta}\,dm
                     <\infty.                                  \tag{1}
\]
This gives a rapidly convergent second term for the finite energy.
At every fixed power p above two, we also obtain exponential convergence
for the normalized p-th moments. The positive drift in LATE is
available because we work under tilted address laws, including the
critical tilt \(\pi_2\), not the original fair bits.

## 1. Matching two good word cylinders costs exponentially

Recall for an n-letter word \(w=(g_1,\ldots,g_n)\) that
\[
  d_w=\sum_i g_i,\quad L_w=3^n2^{-d_w},\quad
  F_w(x)=L_w(x+V_w),\quad A_w=F_w\mathbb Z_3 .
\]
The letter \(g_1\) is the **last** gap in the forward odd trajectory.
Write \(\pi_p(w)=L_w^p/(3R_p)^n\) and
\(u_p=1-2^{-p}\). Under this law the gaps are independent geometric
variables of success probability \(u_p\).

Fix \(p\ge2\) and a large constant K. There exist \(\epsilon,c>0\)
such that the following holds. Call w admissible here if
\[
              d_w\le Kn,\qquad V_w\le e^{\epsilon n},
              \qquad g_1\le n/4 .
\]
Let \(\mathcal B\) be the set of admissible w for which there exists
another admissible n-letter v with
\[
 A_w=A_v,\quad v_1\ne g_1,\quad 0\le d_v-d_w\le\epsilon n .
\]
Then
\[
                         \pi_p(\mathcal B)\ll e^{-cn}.           \tag{2}
\]

In fact put \(d=d_w,\ \Delta=d_v-d\) and take an ordinary odd
positive representative y in the common cylinder. Its inverse starts
x and x' are positive odd integers and satisfy
\[
               x'=2^\Delta x+B,\qquad B=2^\Delta V_w-V_v.
\]
In particular B is integral and \(|B|\le 2 e^{2\epsilon n}\).
The first \(\Delta\) shortcut steps on x' are specified by
\(B\bmod 2^\Delta\), after which that arm is
\(3^r x+B'\) for \(0\le r\le\Delta\) and integral B'. To check
integrality, use the same parity word on the ordinary integer B.
The remaining d synchronized steps have final grade difference zero
and equal endpoint. They cannot coincide as charts prior to \(d/2\),
since their last odd departures are at different times, both after
\(d/2\).

Under the w law the forward bits after the initial one
are sampled as independent Bernoulli bits of parameter \(u_p\), stopped upon the
next one after n gaps. More precisely the gaps read in forward order
are independent geometric under that law. For fixed d the event under
consideration is contained in the LATE event on the first d bits
conditional on initial oddness. The requirement of a one at index d
can just be dropped. Thus for fixed \(d,\Delta,B\), LATE (1) with
\(\eta=1/2\) bounds the probability by \(O_p(e^{-c_0d})\).
We used \(u_p\ge3/4>\log_3 2\). Since \(d\ge n\), choose
\(\epsilon\) small enough for the initial grade condition and the
union over \(O_K(n^2 e^{2\epsilon n})\) triples. This proves (2).

We can take all constants uniformly as p varies on a small compact
interval about any fixed \(p\ge2\) within \([2,\infty)\). For (2)
alone this follows by first fixing p and comparing the word weights
for \(d_w\le Kn\), whose ratios are bounded by
\(\exp(O_K(n|p'-p|))\). For other uses below, geometric exponential
moments and the strict inequalities for fixed p persist locally.

## 2. The intersection of two high-gain stopping families

For \(B>1\), consider the prefix words at first strict crossing
\(L_{[n]}>B\). Let \(S_B(g)\) be the union of their cylinders for
words beginning with letter g. We show, for some \(c>0\),
\[
       m\left(\bigcup_{g\ne h} S_B(g)\cap S_B(h)\right)
                             \ll B^{-2-c}.                     \tag{3}
\]

Under \(\pi_2\) the log increments have mean
\(\mu=\log3-\tfrac43\log2>0\), and finite exponential moments
near zero. Write \(N=(\log B)/\mu\). Except for a set of
\(\pi_2\)-probability \(O(e^{-c_1N})\), the crossing word w has
length \(|n-N|\le aN\), and for every prefix of length
\(j\in[(1-a)N,n]\) satisfies
\[
    |d_{[j]}-4j/3|\le aN,\qquad V_{[j]}\le e^{aN},
                  \qquad g_1\le (1-a)N/4 .                    \tag{4}
\]
Here a is any sufficiently small fixed positive constant.
For the crossing bound, a union over early dates and a single test
at the latest allowed date suffice by Chernoff, using a fixed small
exponential parameter on each side. The clock estimates follow the
same way. For V, use the reverse sum in HARMONIC (4). Under
\(\pi_2\), the reciprocal multiplier has moment
\(\mathbb E L_g^{-q}=R_{2-q}<1\) at any fixed \(0<q<1\).
Subadditivity in this power bounds \(\mathbb E V_{[j]}^q\)
uniformly. A union bound and the geometric tail of the first letter
give (4).

The cylinders of all exceptional crossing words together have Haar
measure \(O(B^{-2}e^{-c_1N})\), since
\(m(A_w)=3^{-n}=\pi_2(w)/L_w^2\).
For two remaining words with intersecting cylinders, truncate both
to the **shorter** length j. The cylinders at depth j coincide.
Their clocks differ by at most \(2aN\), with the V and first-letter
bounds in (4). Choose a sufficiently small in terms of (2) with
\(K=3\). At least one of the two prefixes belongs to the corresponding
\(\mathcal B\) of length j, by ordering the two clocks. The probability
of any crossing word containing such a prefix at one of the candidate
lengths is \(O(e^{-c_2N})\) by (2) and a union bound. Summing cylinder
masses at the **full** crossing lengths proves (3).

## 3. Critical interaction

Let \(b_g=b_g(W)\), so \(W=\sum b_g\). Let \(\sigma_B\) in this
paragraph denote the subdensity of the original address law restricted
to paths with no crossing of B, using the notation of paper 146.
That paper proves
\[
       m\{W>T\}\ll T^{-2},\qquad \int\sigma_B^3\,dm\ll B.       \tag{5}
\]
Outside \(S_B(g)\) the contribution \(b_g\) is at most
\(\sigma_B\) almost everywhere. Indeed every address beginning with g
which crosses B lies in that union of cylinders. Hence for \(U\ge1\),
\[
 m\{\text{at least two different }b_g\text{ exceed }U\}
                    \ll B U^{-3}+B^{-2-c} .
\]
Take \(B=U^{1-\xi}\), with \(\xi>0\) small enough that
\((2+c)(1-\xi)>2\). Adjusting constants at small U, this gives
\(O(U^{-2-c_3})\) for some \(c_3>0\).

On a shell \(T<W\le 2T\) with T large, put \(U=T^{1-\zeta}\)
for a small \(\zeta>0\), and \(M=\lceil 5\log_2 T\rceil\).
Outside an exceptional set of mass \(O(T^{-2-c_4})\) there is
at most one branch above U and the mass of all letters greater
than M is at most U. Indeed the latter sum has integral \(2^{-M}\),
and choose \((1-\zeta)(2+c_3)>2\). On the rest, removing the largest
term leaves at most \((M+1)U\). Thus
\[
          C=W^2-\sum b_g^2\le 2 W(M+1)U
\]
there. On the exceptional part use \(C\le4T^2\). By (5) and summing
the dyadic shells this proves \(C\in L^{1+\delta}\) for sufficiently
small \(\delta>0\). COLLISION (2) and conditional Jensen give (1).

In fact for some \(a>0\) and every \(A>0\),
\[
       \|C_n-C\|_{1+a}\ll_A(n+1)^{-A},\qquad
       E_n=Dn+D_0+O_A((n+1)^{-A}),                              \tag{6}
\]
where \(D_0=1+\sum_{k\ge0}(\int C_k\,dm-D)\).
For the first estimate discard \(W+W_{n+1}>T\), at measure
\(O(T^{-1})\) by their unit masses. Its contribution in \(L^1\)
is a negative power of T by (1). Else the difference is bounded by
\(2T\sum_g |b_g(W_n)-b_g(W)|\), whose integral is at most
\(2T\|W_n-W\|_1\). Take T a sufficiently large power of \(n+1\)
and apply the fine-scale estimate with a still larger power.
Interpolation with (1) gives the first assertion for any
\(0<a<\delta\). The second follows by summation.

## 4. Exponential convergence at every fixed supercritical power

For real \(p>2\), write
\[
              M_n(p)=\int W_n^p\,dm,\qquad
 C_{n,p}=W_{n+1}^p-\sum_g b_g(W_n)^p .
\]
We prove, locally uniformly in p,
\[
              \int C_{n,p}\,dm\ll_p R_p^{n+1}e^{-c_p n}.      \tag{7}
\]
At length \(l=n+1\), discard all words with
\[
  |d_w-l/u_p|>\epsilon l/3,\quad\text{or}\quad
  V_w>e^{\epsilon l},\quad\text{or}\quad g_1>l/4,
\]
using \(\epsilon\) from (2) and \(K=3\).
Also discard the words in (2). The whole discarded family has
\(\pi_p\)-probability \(O(e^{-cl})\) by (2), Chernoff and the V
moment from HARMONIC. Among the remaining words, all those legal
at a fixed y have the **same** first letter. Otherwise order two
such words by clock and the first belongs to (2).

Let F be the sum of the discarded contributions \(L_w 1_{A_w}\).
The proof of HARMONIC (4), applied only to that family, gives
\[
  \int F^p\,dm\ll_p R_p^l
     \mathbb E_p[(1+V_w)^{p-1+b}1_{\mathrm{discarded}}]
        \ll_p R_p^l e^{-c'l}.
\]
Here take \(b>0\) so small that the moment of order \(p-1+2b\)
is still bounded, by \(R_{1-2b}<R_p\), and apply Hölder.
Pointwise \(0\le C_{n,p}\le pW_l^{p-1} F\), since what remains
after removal comes from a single first letter. Hölder and
HARMONIC (1) give (7). Uniformity follows on shrinking the
neighborhood of the fixed p if necessary, as in §1.

The power \(W_n^z\) for complex z of positive real part is
defined by the real logarithm on the positive set and zero elsewhere.
Near every fixed real \(p>2\), there is a complex neighborhood and
a holomorphic nonvanishing function A such that, locally uniformly,
\[
                   M_n(z)=R_z^n(A(z)+O(e^{-cn})).              \tag{8}
\]
Indeed \(R_z=3^{z-1}/(2^z-1)\) and
\(M_{n+1}(z)=R_z M_n(z)+\int C_{n,z}\,dm\).
For z in a small disk around p, the complex interaction is bounded by
a constant times \(C_{n,\Re z}\). To check this use normalized branch
weights \(a_i\) summing to one and let \(a=\max a_i\). We have
\[
 |1-\sum a_i^z|\le |z|(1-a)+(1-a),\qquad
 1-\sum a_i^{\Re z}\ge 1-a^{\Re z-1}\ge1-a.
\]
This covers the positive total case, and both interactions vanish
at zero. Taking the disk sufficiently small, the ratio
\(R_{\Re z}/|R_z|\) is absorbed by the exponential in (7). The
series
\[
             A(z)=1+\sum_{n\ge0}R_z^{-n-1}\int C_{n,z}\,dm
\]
therefore converges locally geometrically. Its summands are holomorphic
there by absolute domination on compact subsets, and \(A(p)\ge1\).
A smaller disk ensures nonvanishing and proves (8).

In particular, under the tilted probability \(W_n^p m/M_n(p)\),
\[
     \frac{\log W_n-n(\log R_p)'}{\sqrt n}
       \Longrightarrow N\bigl(0,(\log R_p)''\bigr),             \tag{9}
\]
by evaluating (8) at \(p+t/\sqrt n\) and expanding, where primes
mean real derivatives in p. The variance is strictly positive by
strict convexity. The hypotheses of the quasi-powers theorem also
hold, although no such theorem is needed for (9).

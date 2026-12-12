# Strict multiplier records, their pressure and the ordinary atomic question

**Status.** Proposed written results. We use [HARMONIC](HARMONIC.md)
for word notation, spacing and the dyadic sum inequality. The
overlap estimate adapts the delayed-support method of
[Weaver, paper 146, §§5–6](https://rstation.ai/problems/collatz/papers/146).
Here the stopping rule counts successive record **epochs**, with
random heights. We work at the exact multiplier threshold. This
differs from the rational score in
[RECORD_CONES](../riemann/RECORD_CONES.md), which also sees
nonstandard positive cycles.

On the positive odd integers take
\[
 U(x)=(3x+1)/2^{g(x)},\quad
 g(x)=v_2(3x+1),\quad
 L_n(x)=3^n2^{-\sum_{i<n}g(U^i x)} .
\]
On the trits take the contractions \(F_g(z)=(3z+1)/2^g\).
For a gap word w read from the target back towards the source,
\(F_w=F_{w_1}\cdots F_{w_n}\), \(A_w=F_w\mathbb Z_3\),
\(L_w=3^n2^{-\sum w_i}\), \(F_w(z)=L_w(z+V_w)\).
Write \(\mathcal P\) for the words at their first strict gain,
meaning \(L_w>1\) and every nonempty proper prefix has multiplier
below one. Thus \(1<L_w\le3/2\).
For real p define the following positive kernel:
\[
    R_p f(y)=\sum_{w\in\mathcal P} L_w^p 1_{A_w}(y)f(F_w^{-1}y).
                                                               \tag{1}
\]
In this note \(R_p\) denotes the **record operator**, not the scalar
moment base of HARMONIC. Write
\[
             a_t=\sum_{w\in\mathcal P}3^{-|w|} L_w^t .
\]
All \(a_t\) are finite and strictly increasing with \(a_2=1\).

The following statements combine an ordinary pointwise reformulation
with quantitative information on the corresponding Haar operator.

* At every odd positive integer the row of (1) is finite. Every
  inverse move there goes to a **strictly smaller** positive integer.
  For every fixed \(p>H_2(\log_3 2)=0.94995\ldots\), a finite
  positive nonzero measure supported on the ordinary odd positive
  integers satisfying \(R_p^*\nu=\nu\) exists exactly when there
  is an escaping positive orbit. Here \(H_2\) denotes binary entropy.
  The statement includes exponents below one. At every p we describe
  the allowed masses on that countable support.
* For all \(1\le q<\infty\), (1) is bounded on \(L^q(m)\) for
  probability Haar m. Its spectral radius there is
  \(a_{pq}^{1/q}\). Moreover when \(p>0\),
  \[
               \|R_p^k1\|_q^q\asymp_{p,q}a_{pq}^k               \tag{2}
  \]
  with **no polynomial loss**. The normalized powers in (2) increase
  to a finite positive limit.
* Consequently at \(0<p<1\) the ordinary fixed measure, if present,
  would be singular to Haar, while the transfer decays exponentially even
  on some Haar spaces strictly above \(L^2\). At \(pq=2\) the
  normalized q-th power distributions converge to a constant times
  the original \(3/4^g\)-tilted trit address law. We give the
  other limiting measures below.

The spectral bounds on Haar functions give no immediate upper bound
on evaluation by a moving family of ordinary atoms. The existence of
an ordinary fixed measure, and exclusion of other positive cycles,
remain unresolved.

## 1. What survives on the ordinary support

For a fixed positive odd y, every legal inverse word gives a
positive odd x with \(U^{|w|}x=y\). This follows by the successive
integral inversions, whose valuations are forced by oddness. For
\(w\in\mathcal P\), \(y=L_w(x+V_w)>x\).
There are finitely many such x. Each x gives finitely many words:
if the forward orbit revisits y, then on any complete lap the
multiplier is strictly below one, by composing the affine updates
around the positive cycle. Thus it takes only finitely many returns
until the multiplier from x is below one forever at those returns.
This proves the row assertion and in particular
\(R_p^k1(y)=0\) for \(k\ge y\).

Let
\[
                 E=\{x:L_n(x)>1\text{ for every }n\ge1\}.
\]
Every point of E escapes, since an eventually periodic trajectory
has \(L_n\to0\). Conversely every escaping odd orbit eventually
reaches E. To see this, on such an orbit write
\[
   H(x)=x\prod_{i\ge0}\left(1+\frac1{3U^i x}\right).
\]
This is finite and comparable with x, with absolute constants, by
the simple-segment reciprocal sum in
[RECORD_CONES, §1](../riemann/RECORD_CONES.md). Indeed the orbit
has no repetitions, so the sum applies by taking a limit of finite
segments. We have \(H(U^n x)=L_n(x)H(x)\).
These heights are distinct, by unique factorization, and tend to
infinity. Their minimum on every tail is attained uniquely. It occurs
at a point of E. In particular there are infinitely many such points.

For \(x\in E\), let Sx be the next visit to E. Its height is the
minimum on the strict future. If the date of that visit is n then
\[
 L_n(x)>1,\qquad L_i(x)>L_n(x)\quad(0<i<n).
\]
These are precisely the first-gain conditions for the reversed
word. Conversely each inverse move in (1) from a point y of E
gives a point x of E with \(Sx=y\): the intermediate heights are
above that of y, and all later heights are also above it.

Let \(\nu=R_p^*\nu\) be a nonzero finite positive measure concentrated
on the ordinary odd positive integers. At any atom x there must
be a word contributing from another atom y. Iterating constructs
a strictly increasing sequence of atoms on the forward trajectory.
Moreover all multipliers along this trajectory from x are greater
than one: each complete block gains and every proper nonempty
forward partial block gains still more than that block's total.
Thus x belongs to E. The singleton equations are now exactly
\[
      \nu(\{x\})=\left(\frac{H(Sx)}{H(x)}\right)^p
                          \nu(\{Sx\})\quad (x\in E).
\]
The S-orbits of any two points of E in one forward U-component
eventually meet, since their U-orbits eventually agree and visit E
infinitely often. Hence the full classification is
\[
   \nu=\sum_C c_C\sum_{x\in E\cap C} H(x)^{-p}\delta_x,\qquad
               c_C\ge0,\qquad \nu(\mathbb Z_3)<\infty,          \tag{3}
\]
on escaping components C. Every finite measure of this form satisfies
the equations, including the zero masses outside E.

For the asserted sufficient summability let
\(\alpha=\log_3 2\), \(\theta=H_2(\alpha)\). At any shortcut date t
from x in E the multiplier \(3^{Q_t}2^{-t}\) exceeds one, since it
is minimized within each completed odd block at the end of that block.
Thus \(Q_t>\alpha t\). On \([1,X]\) use
\(t=\lfloor\log_2 X\rfloor\) and the exact parity dictionary.
Every binary word occupies at most two representatives. The binomial
upper tail gives \(\#(E\cap[1,X])\ll X^\theta\). Since \(H(x)\ge x\),
(3) is finite for each single component whenever \(p>\theta\).
This proves the ordinary assertion. No estimate on the lengths of the
gaps between consecutive records is required.

## 2. Pressure and a first power bound

Under independent letters of probabilities \(\pi_2(g)=3/4^g\), the
mean log gain is \(\mu=\log3-(4/3)\log2>0\). The first-gain date
has an exponential tail, by the lower Chernoff bound at each date
with no earlier crossing. The probability of a first-gain word w
is \(3^{-|w|} L_w^2\). Thus \(a_2=1\), proving all the scalar
claims above. Let
\[
              \omega_t(w)=3^{-|w|} L_w^t/a_t
                              \quad (w\in\mathcal P).
\]
The word length has exponential tail for every t, since the gain
on one block is bounded above and below. Write \(\mathcal P_k\)
for concatenations of k successive blocks. Each decomposition is
unique. Under \(\omega_t^{\otimes k}\) the probability of
\(w\in\mathcal P_k\) is \(3^{-|w|} L_w^t/a_t^k\). The final
gain is a strict global maximum, and
\[
          V_w=\frac1{3L_w}\sum_{i=1}^{|w|}L_{[i]}
                        \le |w|/3.                              \tag{4}
\]
At fixed length n and total division clock, words legal at a
given y have V-values spaced by at least one by HARMONIC §2.
The clock is between n and \(n\log_2 3\), so the count at length
n is \(O(n^2)\).

Let \(R_{p,k,n}\) be the terms in \(R_p^k\) of length n and N the
total length of the k blocks. For nonnegative f, the diagonal
terms and the Haar image formula give
\[
          \|R_p^k f\|_q^q\ge a_{pq}^k\|f\|_q^q .
\]
By the count, pointwise Hölder and the same change of variables,
\[
 \|R_{p,k,n} f\|_q^q
       \ll_q n^{2(q-1)}a_{pq}^k
                    \Pr_{\omega_{pq}^{\otimes k}}(N=n)\|f\|_q^q .
\]
Summing the norms gives an upper bound
\(O_{p,q}((1+k)^{3(1-1/q)}a_{pq}^{k/q})\) for the full operator norm.
Indeed up to a large constant times k use Hölder, and beyond that
use an exponential moment of the block length. In particular the
operator is bounded and the spectral radius formula gives the
claimed radius.

## 3. A uniform bound for overlaps of equal-size words

Keep k fixed and take \(t>0\). Put \(\mathcal W_{j,n}\) equal to
the members of \(\mathcal P_k\) of length n with
\(2^j\le L_w<2^{j+1}\). Let
\[
 N_{j,n}=\sum_{w\in\mathcal W_{j,n}}1_{A_w},\qquad
 S_{j,n}=\{N_{j,n}>0\}.
\]
At fixed j and n the total clock is unique. We prove that for
every fixed \(r>1\),
\[
        \sum_{j\ge0}2^{jt}\int (\sum_n N_{j,n})^r\,dm
                             \ll_{r,t}a_t^k.                    \tag{5}
\]
First the V moments of every fixed order are bounded uniformly
in k under \(\omega_t^{\otimes k}\). For a single block this follows
from (4). For a concatenation \(uv\) we have
\(V_{uv}=V_v+V_u/L_v\). Thus, for each order \(b\ge1\), use
Minkowski in reverse block order and the geometric sum of the
b-norms of the independent reciprocal products, since
\(\mathbb E_{\omega_t}L_w^{-b}<1\).

For integers \(h\ge1\) and \(K\ge1\), we claim
\[
 \Pr_{\omega_t^{\otimes k}}\{w\in\mathcal W_{j,n+h},
                V_w\le K,\ A_w\subset S_{j,n}\}
 \ll_t K e^{-ch}\Pr_{\omega_t^{\otimes k}}(\mathcal W_{j,n})    \tag{6}
\]
for a fixed \(c>0\). To see this, first count under the original
independent letters \(\pi_2\). For both word sets the conversion
factor to \(\omega_t^{\otimes k}\) is comparable to
\(2^{j(t-2)}/a_t^k\), since the completed words have the same
gain bin. Fix an earlier word v and write u for a length-n prefix
of a later w in the event on the left with \(A_u=A_v\).
Put \(\Delta=d_u-d_v\) for the difference of clocks.
Then \(L_u< L_w<2 L_v\), so \(\Delta\ge0\), and
\[
           V_u\le (L_w/L_u)V_w\le 2^{\Delta+1} K .
\]
At that clock the spacing allows \(O(2^\Delta K)\) possible u.
Each has independent-letter probability \(4^{-\Delta}\) times
that of v. The remaining h letters have total gain less than
\(2^{\Delta+1}\). For \(\Delta\le c_0 h\) with a small fixed
\(c_0>0\), the probability of this is \(O(e^{-c_1h})\) by the
positive drift and Chernoff. Larger \(\Delta\) are paid for by the
remaining geometric factor \(2^{-\Delta}\). Summing in \(\Delta\)
and then over v proves (6). Dropping the stopping restriction on
these remaining letters only increased the bound.

By spacing inside each bin,
\[
    N_{j,n}^r\le r\sum_{w\in\mathcal W_{j,n}}
                         (1+V_w)^{r-1}1_{A_w}.
\]
For each h the word events on the left of (6) are disjoint as j,n
vary. Summing (6) with \(K=e^{ch/2}\), and using the uniform V
moments and Markov for the complementary tail, bounds their union
without the restriction on V by \(O_t(e^{-c'h})\). Cauchy–Schwarz
with a higher V moment then gives
\[
          \sum_{j,n}2^{jt}\int_{S_{j,n}} N_{j,n+h}^r\,dm
                              \ll_{r,t}a_t^k e^{-c''h}            \tag{7}
\]
after using \(m(A_w)=3^{-|w|}\). It holds also at \(h=0\) by the
moment bound directly.

Partition the support for each j by its earliest n. There, the r-th power
of the sum over later lengths is at most
\(C_{r,b}\sum_{h\ge0}e^{bh} N_{j,n+h}^r\) for any \(b>0\), by
weighted Hölder. Integrate, enlarge each part to \(S_{j,n}\), take
\(0<b<c''\) and use (7). This proves (5).

## 4. Sharp moments and their weak limits

Take \(p>0\) and \(1<q<\infty\). The dyadic summation argument of
HARMONIC (3) applied to the integer counts
\(N_j=\sum_n N_{j,n}\) and the geometric weights \(2^{jp}\)
gives
\[
   (R_p^k1)^q\le C_{p,q}\sum_{j\ge0}2^{jpq}N_j^{q+1}.
\]
Indeed the proof only needs a geometric series over weights up to
the q-th root of the right-hand sum before its constant, so it also
applies to increasing weights. One may use finite truncations first.
Apply (5) with \(t=pq,\ r=q+1\). This proves (2) for \(q>1\),
and integration gives exact equality at \(q=1\). The lower bound
of §2 applied to \(R_p^k1\) proves the monotonicity.

Finally let \(\sigma_t^{\rm rec}\) be the address law formed by
concatenating independent \(\omega_t\)-blocks. For each
\(p>0,\ 1\le q<\infty\),
\[
    a_{pq}^{-k}(R_p^k1)^q m
       \ \Rightarrow\ c_{p,q}\sigma_{pq}^{\rm rec},\qquad
    c_{p,q}=\lim_k a_{pq}^{-k}\|R_p^k1\|_q^q .                  \tag{8}
\]
In passing from k to \(k+1\), the diagonal part acts on the
normalized measure by \(\sum_{w\in\mathcal P}\omega_{pq}(w)(F_w)_*\).
The remaining measure is positive and its mass is summable over k,
by the just-proved convergence of the total masses. Against tests
of depth l, any measure propagated at least l times already gives
its total mass times the limiting address average. This proves (8)
first on cylinders and then by uniform approximation. At \(pq=2\),
the blocks merely stop and restart the independent letters of
probabilities \(3/4^g\). The concatenated law is therefore exactly
the tilted law of [COLLISION](COLLISION.md).

The existence of the positive atomic measures in (3) would be
compatible with a zero eventual row at every fixed integer, since
the height at which a nonzero row can occur grows with k. Neither
the Haar spectral radius nor (8) alone compares that moving height
with the masses of the actual positive trit cylinders.

## 5. Positive trit atoms away from the integer diagonal

For **each** \(p>0\) there is a nonzero finite positive purely
atomic measure on the trits fixed by \(R_p^*\), supported on
irrational trits of finite stationary trace. One may take a common
support for all p. In particular even existence at small p, with
finite traces imposed, cannot on its own show that (3) is empty.

Use the all-one spine \(v_t=(r_t,z_t)\) of
[POSITIVE_LIFT](../riemann/POSITIVE_LIFT.md), §§1–4, with its
generic trit chosen so \(G(2z_t)\ll(1+t)^2\) there. Call a point
of that graph a record when all nonempty forward shortcut multipliers
exceed one. This includes the whole spine, and every record has
chosen next bit 1. Every point eventually reaches the spine. At
the successive 1 sites the proof of §1 therefore applies verbatim
with corrected height \(h(v)=r(v)/U(v)\), using U in the notation
of the lift. This height is exactly multiplicative along the
chosen edges and has the form \(h(v_t)=c(3/2)^t\) on the spine.
The trit projection is injective and the graph is closed under
every legal inverse. Thus on the trits it suffices to sum
\(h(v)^{-p}\delta_{z(v)}\) over the records, provided the total
is finite.

Among preimages of \(v_0\), only finitely many records are
possible by (2) of the lift, since their multipliers to \(v_0\)
are at least one. Apart from the spine, all others first arrive
at \(v_t\), \(t\ge1\), through its even sibling with trit
\(2z_t\). Their multipliers to that sibling must exceed two.
There are \(O((1+t)^2)\) such points by the same count, and
those multipliers are \(O((1+t)^2)\) by (1) of the lift. Their
total cost, including the spine point, is
\(O_p((1+t)^{2+2p}(2/3)^{tp})\). This proves the result.

## 6. Lean scope

[Ladder.lean](Ladder.lean), after [Marked](Marked.lean) and
[Uniform](Uniform.lean), proves the shortcut versions of the
ordinary record facts. The file deduces a uniform reciprocal sum
on positive injective trajectories from the translated counting
estimate, bounds the affine distortion by a constant and proves
that the homogeneous multiplier tends to infinity on such paths.
It also proves finiteness of every ordinary bridge row, its gain
bound and strict increase, the unique next record on a record
path, the equivalence between injectivity and unboundedly many
record dates, and the equivalence between absence of escape and
pointwise bounded lengths of chains of bridges.

In that file a bridge is a nonempty forward shortcut block of
total gain greater than one and smaller than each of its proper
nonempty forward partial gains. For odd source and target this
is just the condition \(w\in\mathcal P\) in reverse word order.
Indeed within an odd gap the positive-date gains decrease down to
the next odd date. Records necessarily start at an odd site.
The finite-row result even allows an arbitrary positive shortcut
endpoint. This correspondence, the measure classification,
summability by binary entropy, operator estimates and the trit
example are written arguments only. No assertion of the
pointwise chain bound or of cycle exclusion is made.

# Sampling the maximal inverse gain at moving dyadic heights

**PROPOSED written theorem G6.** This is a pointwise criterion for
boundedness of ordinary positive shortcut orbits. It does not decide
the criterion. The sampled object is the unrestricted maximal gain
of [PR 232, DYNAMICS_TRACE §1](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_TRACE.md).
The distinction here is between following inverse words through
the denominator depth and continuing without any length cap.

Throughout use natural logs, chronological words on \(0,1\), and
\[
 F_i z=(3^i z+i)/2,\qquad
 F_w z=C_w z+\beta_w,\qquad
 C_w=3^{\#1(w)}2^{-|w|},\qquad B_w=F_w\mathbb Z_3 .
\]
Write \(m\) for ternary Haar probability. For \(z\in\mathbb Z_3\)
define
\[
 D_k(z)=\max_{w:\ z\in B_w,\ |w|\le k} C_w,\qquad
 D(z)=\sup_k D_k(z).
\]
Include the empty word. All dyadics embed in \(\mathbb Z_3\).
On signed integers use \(Tv=F_{v\bmod 2}v\). Define
\(M_\pm=\limsup_{v\to\infty,\ v\in\mathbb N}D(\pm v)/v\).
For a sign \(\epsilon\), \(Y\ge1\), \(b>0\), use the counts
\[
 \begin{aligned}
 L_k^\epsilon(Y,b)&=\#\{m'\text{ odd}:Y\le y=m'2^{-k}<8Y,\
                                     D_k(\epsilon y)>bY\},\\
 L_\infty^\epsilon(k,Y,b)&=\#\{m'\text{ odd}:Y\le y=m'2^{-k}<8Y,\
                                     D(\epsilon y)>bY\}.
 \end{aligned}
\]
In particular both samples are taken at denominator exactly \(2^k\).

## Results

1. For some \(c_*>0\), \(m\{D>A\}\sim c_*A^{-2}\).
   Set \(\rho=\tfrac34\log 3-\log 2>0\),
   \(\sigma^2=\tfrac3{16}(\log 3)^2\). For either sign and each
   fixed \(b>0\), as \(k,Y\to\infty\) with no restriction on
   their relative sizes,
   \[
   \frac{Y}{2^k} L_k^\epsilon(Y,b)=\frac{7c_*}{2b^2}
             \Phi\left(\frac{\rho k-\log Y}{\sigma\sqrt{k}}\right)
             +o(1),                                                 \tag{1}
   \]
   where \(\Phi\) is the standard normal distribution function.

2. For **positive** labels, the bound
   \[
                 L_\infty^+(k,Y,b)\ll_b 2^k/Y                       \tag{2}
   \]
   for every \(b>0\), uniformly in \(k\ge1,Y\ge1\), is equivalent
   to boundedness of every positive orbit. It suffices to ask
   this only on \(Y=k\). No negative-orbit hypothesis enters (2).

3. For **both** signs, (1) with \(L_\infty^\epsilon\) in place of
   \(L_k^\epsilon\), for every \(b>0\), is equivalent to
   boundedness of every signed orbit and finiteness of the set of
   negative periodic points. Here too it suffices for the converse
   to test \(Y=k\).

A more precise threshold uses \(D(\epsilon y)>b y\) in the count
instead of \(bY\). In this version (2) holds for \(b>M_\epsilon\).
For \(0<b<M_\epsilon\) the count is at least
\(c_b2^k/\sqrt k\) on \(Y=k\) along an unbounded sequence of k.
In the positive case this lower bound holds for **every** sufficiently
large k. Replacing \(Y=k\) by \(Y=k^a\) for a sufficiently large
absolute a gives the stronger lower bound \(c_b 2^k\).
The same lower bounds hold at \(bY\) since \(y\ge Y\).
These are violations of the upper bound on whole sets of dyadic
samples. None requires identifying a distinguished point by its
true parity word.

## 1. Ordinary labels and both signs

For \(v\ne0\) an integer, a legal inversion always stays integral.
Indeed \(z\mapsto2z\) or \(z\mapsto(2z-1)/3\) stays integral if
it stays ternary integral. Each inverse step preserves sign and
reverses an actual T-step. Consequently
\[
 \frac{D(v)}{|v|}=\sup_{x,n:\ T^nx=v}\frac1{|x|}
   \prod_{\substack{i<n\\ T^ix\ {\rm odd}}}
               \frac{3T^i x}{3T^i x+1}.                            \tag{3}
\]
The positive identity and limsup interpretation are due to
[PR 231, INTEGER_EIGEN §7](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/INTEGER_EIGEN.md).
We give details covering both signs.

On any finite or infinite simple orbit segment the sum of
\(1/|v|\) is absolutely bounded. For \(V\) large, use
\(j=\lfloor\frac12\log_2 V\rfloor\). There are
\(O(V^{1-\delta})\) signed integers with \(V\le |v|<2V\) and
more than \(0.6j\) odd departures in j steps, for an absolute
\(\delta>0\). Parity words correspond bijectively to residues
modulo \(2^j\) by successive bit lifting, so a binomial large
deviation suffices. For the others,
\[
 |T^j v|\le 2V(3^{0.6}/2)^j+(3/2)^j=O(V^{1-\delta})
\]
after decreasing \(\delta\). These images along a simple segment
are distinct apart from at most j terminal dates omitted. Summing
over dyadic V proves the bound. This argument follows the simple
path estimate of [PR 232, FINITE_LABELS](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/boundary/FINITE_LABELS.md).

Thus the product in (3) stays between two absolute positive
constants on simple paths. At positive labels it is always at most
one. Each negative periodic orbit has lap gain greater than one by
(3), hence \(D=\infty\) at every point of it. For a nonperiodic
negative endpoint all preceding paths are simple. It follows that,
unless the sign is negative with infinitely many periodic points,
\[
 M_\epsilon=\sup_{x:\ \operatorname{sgn}x=\epsilon,\ |T^n x|\to\infty}
 \frac1{|x|}\prod_{i\ge0:\ T^i x\ {\rm odd}}\frac{3T^i x}{3T^i x+1}
\]
with empty supremum zero. Indeed each such x gives a lower bound
by following its orbit. Conversely a positive lower bound along
unbounded endpoints requires sources of bounded absolute value
in (3). Extract a constant source with times tending to infinity.
Its path must escape, since any repeat forces a bounded orbit.
In the exceptional case \(M_-=\infty\).

## 2. The ternary tail has a positive limit constant

Put \(f(t)=e^{2t}m\{D>e^t\}\), and similarly \(f_n\) for \(D_n\).
For \(t\ge0\) stop inverse words at the first gain \(>e^t\).
The probability of the word under independent bits of bias \(3/4\)
is \(C_w^2 m(B_w)\). This law sees a log gain random walk of
drift \(\rho\). The sum of the stopping probabilities is one,
so \(0\le f\le1\) by the union bound. For \(t<0\) we have
\(f(t)=e^{2t}\).

We give a lower bound uniform in \(t>1\).
This uses the gap comparison in
[PR 232, DYNAMICS_BOUNDARY (3)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_BOUNDARY.md).
Here is a short proof of the part needed. In this paragraph a
letter g is the bit word \(10^{g-1}\), with \(g\ge1\), and lengths
count gap letters. Draw gaps independently with law \(\pi(g)=3/4^g\).
Thus \(\pi(w)=C_w^2 3^{-|w|}\) and \(m(B_w)=3^{-|w|}\).
For \(1<r<2\) write
\[
 W_{r,j}=\sum_{|v|=j} C_v^r1_{B_v},\qquad
 \int W_{r,j}^{2/r}\,dm\ll_r1 .                                    \tag{4}
\]
To prove the estimate, at a common endpoint group legal words
by total bit length d. The quantities
\(V_v=\beta_v/C_v=\tfrac13\sum_{i<j}C_{v|i}^{-1}\) at given d
are spaced by at least one. Indeed their inverse sources from a
sufficiently large ordinary representative of the common endpoint
modulo \(3^j\) are distinct integers, by determinism of the
ordinary shortcut. Those sources are \(y/C_v-V_v\), with \(C_v\)
common in the group. If \(N_d\) counts the group,
\(a_d=(3^j2^{-d})^r,\ p=2/r\), and
\(R^p=\sum_d a_d^p N_d^{p+\eta}\), then
\(a_dN_d\le R^{p/(p+\eta)}a_d^{\eta/(p+\eta)}\) in occupied
groups, where \(a_d\le R\). Geometric summation gives
\(W_{r,j}^p\ll R^p\). Spacing bounds the last sum by a constant
times
\(\sum_{v\ {\rm legal}} C_v^2(1+V_v)^{p-1+\eta}\).
Integrating gives a uniform bound, since
\(0<u=p-1+\eta<1\) for sufficiently small \(\eta>0\) and
\(\mathbb E_\pi C_g^{-u}=3^{1-u}/(2^{2-u}-1)<1\).
One may truncate the d-sum first.

Fix \(1<s<2\). For an infinite gap sequence w put
\[
 J(w)=\sup_j C_{w|j}^{-s}\sum_{|v|=j,\ B_v=B_{w|j}} C_v^s,\qquad
 R(w)=\sum_{i\ge0} C_{w|i}^{-s}J(\operatorname{shift}^i w).
\]
The terms in the supremum increase by appending the next letter
to all comparison words. For \(0<\alpha<1/s\), the expectation
of the j-th term to the power \(\alpha\) equals
\(\int W_{2-s\alpha,j} W_{s,j}^\alpha\,dm\), uniformly bounded
by (4) and Hölder. Independence of the suffix and prefix and
\(\mathbb E_\pi C_g^{-s\alpha}<1\) show \(R(w)<\infty\) almost
surely.

The log gain has positive drift per gap. Restrict to
\(R(w)\le B\) for a fixed sufficiently large B, retaining a
fixed positive probability. Stop such forward paths when the
prefix gain first exceeds \(A=e^t\). Each resulting finite word
u has \(A<C_u\le3A/2\), and the sum of their \(\pi(u)\) is
bounded below. At any ternary point the number of these cylinders
containing it is \(O(B)\). In fact take any finite subcollection
containing the point and a longest member u in gap length. For
each other member v of length \(|u|-i\), \(B_v\) equals the
cylinder of the suffix of u of that length. Thus the sum of
\((C_v/C_u)^s\) over the subcollection is bounded by \(R(w)\)
for a selected continuation of u. Each summand is at least
\((2/3)^s\). Since \(m(B_u)=\pi(u) C_u^{-2}\), the union has
measure \(\gg A^{-2}\), as required.

Return to bit lengths. Let \(P g(t)=\mathbb E g(t-X)\), where
\(X=\log(3/2)\) with probability \(3/4\) and \(X=-\log2\)
otherwise. Put \(f_{-1}=0,\ h_n=f_n-Pf_{n-1},\ h=f-Pf\).
For \(t\ge0\), \(h_n\) is minus \(e^{2t}\) times the Haar mass
of the intersection of the two last-bit events. Indeed
\[
 \{D_n>e^t\}= F_0\{D_{n-1}>2e^t\}
                 \cup F_1\{D_{n-1}>2e^t/3\}
\]
for \(n\ge1\), with Haar factors \(1,1/3\).
The same recursion holds without the length bound.
Thus \(h_n\downarrow h\) everywhere, including \(t<0\)
where \(f_n=e^{2t}\) for \(n\ge0\).

The function h is directly Riemann integrable. On \(t<0\)
it is \(O(e^{2t})\). On \(t\ge0\) it is nonpositive, with
\(\int_0^R |h|\le2\mathbb E|X|\) by shifting the bounded
function f in the integral. Its upper sums on unit intervals
on the positive half-line are summable since \(e^{-2t}|h(t)|\)
there is decreasing. On compact intervals it is piecewise a
product of a smooth function and a difference of monotone
functions. The same conclusions hold for \(h_n\) and
\(h_n-h\). The random walk is nonarithmetic since
\(\log3/\log2\) is irrational, with positive drift and bounded
increments. As \(P^j f(t)\to0\) at each fixed t, the usual
key renewal theorem for a positive-drift random walk yields
\[
 f(t)=\sum_{j\ge0} P^j h(t)\longrightarrow
          c_*=\rho^{-1}\int_{\mathbb R}h>0\qquad (t\to\infty).
\]
Positivity comes from the cylinder lower bound.

Uniformly as \(k,t\to\infty\),
\[
 f_k(t)=\sum_{j=0}^k P^j h_{k-j}(t)
       =f(t)-P^{k+1}f(t)+o(1)
       =c_* \Phi\left(\frac{\rho k-t}{\sigma\sqrt k}\right)+o(1).
                                                                    \tag{5}
\]
For the middle equality subtract \(\sum_{j=0}^k P^j h(t)\).
For \(k-j\ge L\) the excess is at most the renewal sum of
\(h_L-h\). Its limit as \(t\to\infty\) tends to zero with L
by dominated convergence. The last L terms contribute
\(O(L/\sqrt k)\) for fixed L, by the binomial maximum point
mass and summable unit-interval suprema of \(h_0-h\).
The final equality follows by the central limit theorem with
uniform distribution function error, using \(f(-\infty)=0\)
and \(f(+\infty)=c_*\).

## 3. Sampling up to the denominator

Fix \(A=bY>1\). Stop inverse bit words when their gain first
exceeds A. The union of cylinders of stopped words of length
at most k gives exactly \(\{D_k>A\}\). These cylinders are
nested or disjoint. Each maximal cylinder \(B_w\) is one residue
class modulo \(3^{\#1(w)}\). The count of odd numerators in
our sample is \(\frac72 Y2^k m(B_w)+O(1)\) for either sign.
To bound the total error let \(\tau\) be the hitting time under
the biased law of §2. The number of stopped words of length
j is at most
\[
              \frac{2^j}{A}\Pr(\tau=j)
                  \ll \frac{2^j}{A\sqrt j} ,
\]
since each has probability \(C_w/2^j>A/2^j\), and the terminal
log gain lies in a fixed-width interval. The sum up to k is
\(O(2^k/(A\sqrt k))\). Applying (5) proves (1).

## 4. A bound for legal words with large real intercepts

We need a second stopping rule. Let \(H\ge4\) be a real number
and follow **all** inverse words starting at H, stopping the
first time the current real argument is at most 4. Use
\(G_0 z=2z,\ G_1z=(2z-1)/3\). For \(z>4\) the functions
\(g_r(z)=(z+2)^{-r}\) satisfy
\[
 \begin{aligned}
 g_1(z)&\ge\tfrac12g_1(G_0z)+\tfrac12g_1(G_1z),\\
 g_2(z)&\ge g_2(G_0z)+\tfrac13 g_2(G_1z).
 \end{aligned}
\]
Indeed the respective differences have numerators \(z-2\) and
\(4z^3-z^2-44z-48\) over positive denominators after clearing
constant factors. Every stopping point lies in \([0,4]\).
Iterating the two inequalities gives
\[
 \sum_{\rm stopped} 2^{-|w|}\ll H^{-1},\qquad
 \sum_{\rm stopped} m(B_w)\ll H^{-2}.                              \tag{6}
\]
The notation w records inverse steps in reverse order as a
chronological forward word.

If \(\beta_w\ge H\), then \(F_w^{-1}H\le0\), so a stopping
suffix occurs. If w was legal at \(\epsilon y\), this suffix
is also legal there. We stress that H is used only for the real
stopping test. The trit congruence is counted at \(\epsilon y\).
Counting cylinders as in §3 and using (6), the number of labels
admitting **any** legal w of length at most k with
\(\beta_w\ge H\) is
\[
                 O\bigl(2^k(Y/H^2+1/H)\bigr).                      \tag{7}
\]
Also for a fair random bit word of any length,
\(\Pr(\beta_w\ge H)\ll1/H\), by the first inequality in (6).

## 5. Full words above the ordinary envelope

Suppose \(b>M_\epsilon\) and count \(D(\epsilon y)>b y\).
Discard the labels of (7) for \(H=\delta Y\) with
\(0<\delta<1\) chosen so that \(b/(1+\delta)>M_\epsilon\).
Small Y can be handled trivially. Short witnesses of length
at most k cost \(O_b(2^k/Y)\) by §3 and the tail upper bound.

For a longer witness, remove its final k bits w. The inverse
source \(v=F_w^{-1}(\epsilon y)\) is an integer, since the
numerator in \(2^k(\epsilon y-\beta_w)\) is integral and
divisible by \(3^{\#1(w)}\) by legality. It has sign
\(\epsilon\) since \(\beta_w<\delta Y\). Moreover
\[
 D(v) C_w>b y,\quad C_w |v|\le(1+\delta)y,\quad
                  D(v)/|v|>b/(1+\delta).
\]
Thus \(|v|\) is bounded in terms of b. Consequently
\(C_w\ge(1-\delta)Y/|v|\gg_b Y\). This is again a short gain
event at a constant multiple of Y, costing \(O_b(2^k/Y)\).
This proves the claimed threshold upper bound and (2) when
\(M_+=0\) by replacing b by \(b/8\).

## 6. The exact joint profile under vanishing envelopes

Assume \(M_+=M_-=0\). Let \(H=RY\) for a fixed large R and
discard the \(O(2^k/(RY))\) labels from (7). For longer
witnesses at threshold \(bY\), the same argument now gives
\[
            C_w |v|\le(8+R)Y,\qquad D(v) C_w>bY .
\]
Here v may have either sign. Either \(v=0\) or
\(D(v)/|v|>b/(8+R)\). In any case v belongs to a finite set
depending on b and R alone.

For completeness we show that for each fixed signed integer v,
\[
 \#\{F_w(v): |w|=k,\ |F_w(v)|\ge Y\}
                    \ll_v 2^k/(Y k^{1/4}).                         \tag{8}
\]
This step counts distinct values. It uses as a proposed input
the estimate that the whole set \(S_j(v)\) of j-bit outputs
has size \(O_v(2^j/\sqrt{1+j})\), proved for positive v in
[PR 232, DYNAMICS_REACH §1](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_REACH.md)
with the cited PR 230 intercept and scalar absorption inputs.
For \(v=0\) this is just the intercept estimate. For \(v<0\)
the identical reduction applies since scalar absorption under
a fixed shift is invariant under changing its sign by translation
and swapping the pair.

Put \(A_j=2^{-j}\sum_{z\in S_j(v)}|z|\).
Splitting each z and counting distinct values only gives
\(A_{j+1}\le A_j+2^{-j}|S_j(v)|/4\), whence
\(A_j\ll_v\sqrt{1+j}\). For a fair word of length n,
\[
             \Pr(C_w\ge u)\ll \frac1{u\sqrt n}\qquad (u>0).
\]
Indeed weighting by \(C_w\) changes fair bits to bias \(3/4\).
Under that law sum \(1/C_w\) on successive gain intervals
\([3^i u,3^{i+1}u)\), using the binomial maximum mass.
Take \(j=\lfloor\sqrt k\rfloor,\ n=k-j\) for \(k\ge4\).
For each \(z\in S_j(v)\), a continuation counted in (8) needs
\(\beta_w\ge Y/2\) or \(C_w|z|\ge Y/2\).
By (6) and the tilted estimate the total, divided by \(2^k\),
is
\[
          \ll \frac{2^{-j}|S_j(v)|}{Y}
                    +\frac{A_j}{Y\sqrt n}\ll_v\frac{k^{-1/4}}Y .
\]
Finite small k follow by enlarging the constant. This proves (8).

For fixed R the finitely many v therefore contribute
\(o(2^k/Y)\). Taking R arbitrarily large shows
\(L_\infty^\epsilon-L_k^\epsilon=o(2^k/Y)\) for each sign,
as needed for the exact profile.

## 7. Lower bounds from ordinary sources

Suppose \(0<b<M_\epsilon\) and fix \(b<b'<M_\epsilon\).
For \(Y=k^a\), \(a>0\), put \(\nu=\log2-\frac12\log3\).
Along an unbounded sequence of k there are ordinary sources v
of sign \(\epsilon\) with
\[
          |v|\asymp Y e^{\nu k},\qquad D(v)>b'|v| .               \tag{9}
\]
Simply choose k to match successive large witnesses, since
\(k^a e^{\nu k}\) has bounded successive ratios. In the
positive case choose an escaping orbit whose product quotient
in §1 exceeds \(b'\) and take its first crossing of
\(Ye^{\nu k}\). This works at every sufficiently large k, since
each quotient along that orbit is at least its limiting value.

Fix such a v. Choose r with \(t=3^r |v|2^{-k}\in[2Y,6Y)\).
Then \(r=k/2+O(1)\). Of the k-bit words with r ones and
first bit opposite to the parity of v, at least \(c2^k/\sqrt k\)
have \(\beta_w\le B\) for an absolute B. The same holds for
\(|r-k/2|\le C\sqrt k\) with constants depending on C.
Indeed Stirling gives the assertion without the intercept
condition. In the fair law write the intercept as a sum of half
the suffix gains following ones. The expectation of
\(\sqrt{\beta_w}\) restricted to grade r is at most
\[
       \sum_{j=0}^{k-1}
       \left(\frac{1+\sqrt3}{2\sqrt2}\right)^j
                            O((k-j)^{-1/2})\ll k^{-1/2}.
\]
Here condition on the final j bits and use the maximum grade
mass for the remaining bits. Markov's inequality gives the claim.

Each such output has exact denominator \(2^k\), since the
initial wrong parity gives a half-integer and every further
branch doubles the denominator. They are distinct at fixed
grade by the first different bit in \(2^k\beta_w\), whose
contribution to the difference is odd after division by its
power of two. Earlier contributions agree since the grades
agree. The outputs have sign \(\epsilon\) and absolute values
\(y\in[Y,8Y)\) for large k. Moreover
\[
               D(\epsilon y)\ge C_w D(v)>b't>b y
\]
by concatenation and \(y\le t+B\). Taking \(Y=k\) proves both
converses.

For the stronger lower bound take the next \(\lfloor\sqrt k\rfloor\)
sources from v **including v**. Their absolute values are
\(Ye^{\nu k+O(\sqrt k)}\), by the one-step growth bounds.
Their gain quotients remain \(>b''\) for a fixed
\(b<b''<b'\) by concatenation, since all odd-step product
factors differ from one by \(O(e^{-\nu k/2})\).
The corresponding \(r_i\) lie in the wider range just handled.
For \(0\le i<j<\sqrt k\) their translations satisfy
\[
       \log_3(t_i/t_j)=(j-i)\log_3 2
                   \pmod{1} + O(e^{-\nu k/3})
\]
in the sense of distance on the circle. The classical
Baker–Wüstholz bound gives
\(\|d\log_3 2\|_{\mathbb R/\mathbb Z}\gg d^{-\kappa}\)
for some finite \(\kappa\) and \(d\ge1\).
Thus the real translations are separated by
\(\gg Y k^{-\kappa/2}\). For \(a>\kappa/2\) these disjoint
bounded-intercept batches give the claimed order \(2^k\).

The first open step toward excluding escape is an upper bound
for unrestricted positive labels beyond the cap in §3.
Above the ordinary envelope the proof in §5 obtains it by using
that very envelope. The Haar law and every finite-depth sampling
profile in (1) alone do not supply it.

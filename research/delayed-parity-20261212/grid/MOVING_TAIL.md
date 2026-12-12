# Moving the real cutoff through the dyadic support

**PROPOSED written theorem G7, source-qualified.** The fixed
interval asymptotic in
[PR 232, DYADIC_CORES (1),(2)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYADIC_CORES.md)
is an input, with its dependencies. The proposed extension here
allows the cutoff to grow exponentially in the word length. The
main step shows that collisions of distinct last branches are
negligible high in the support, even at the scale of the number
of distinct points.

Use natural logs. Let S be a nonempty finite set of nonnegative
integers. Apply **every** chronological n-bit word of affine
maps \(F_i(x)=(3^i x+i)/2,\ i\in\{0,1\}\) to S. Keep the set
\(U_n(S)\) of distinct values of exact denominator \(2^n\).
Put
\[
 A_n(Y)=2^{-n}\#\{y\in U_n(S):y\ge Y\},\qquad
 \rho=\tfrac34\log3-\log2,\quad \sigma=\tfrac{\sqrt3}4\log3,
 \quad \ell=\frac{\log Y}{\rho}.
\]
As \(Y,n\to\infty\) the following limits hold.

* If \((n-\ell)/\sqrt n\to+\infty\), then
  \[
          A_n(Y)\sim\frac{1}{4\rho Y\sqrt{\pi(n-\ell)}}.           \tag{1}
  \]
* If \((n-\ell)/\sqrt n\to a\in\mathbb R\), then
  \[
      4\rho Y\sqrt\pi\, n^{1/4} A_n(Y)
          \longrightarrow
      \int_{-\infty}^a
      \frac{\rho\,e^{-\rho^2 z^2/(2\sigma^2)}}
           {\sigma\sqrt{2\pi}\sqrt{a-z}}\,dz.                     \tag{2}
  \]

In particular both formulas apply to **all finite compositions
of arbitrary length** starting from any fixed positive integer
whose ordinary shortcut orbit is bounded, counting the outputs
of denominator exactly \(2^n\). Indeed the first wrong parity
produces a half-integer and each further branch doubles the
denominator. Therefore take S equal to the finite ordinary orbit.
On the other hand, for an escaping ordinary orbit and
\(Y=e^{\alpha n}\) with fixed \(0<\alpha\le\rho\), the normalized
count at this denominator in \([Y,8Y)\) alone is bounded below by
a positive constant. The argument is [MAXIMAL_GAIN §7](MAXIMAL_GAIN.md)
using the first crossing of \(Y(2/\sqrt3)^n\). For this Y the separation
of translations follows already from
\(\|d\log_3 2\|_{\mathbb R/\mathbb Z}\gg2^{-d}\) for
\(1\le d\le\sqrt n\), by the integer gap between \(2^d\) and
the nearest power of three.

The proof concerns a fixed finite S. We have no upper estimate
of the form (1) for the union over an arbitrary unbounded
ordinary orbit.

## 1. A tilted word estimate

Write \(q(w)\) for the number of ones and
\[
   F_w z=C_w(z+V_w),\quad
   C_w=3^{q(w)}2^{-|w|},\qquad
   V_w=\frac13\sum_{i:\ w_{i+1}=1} C_{w|i}^{-1}.
\]
Here \(w|i\) is the prefix of length i, with empty gain one.
The tilted law P on j bits has density \(C_w\) against the
fair law, so it has independent bits of bias \(3/4\).
There are absolute \(c,C>0\) such that for every \(B\ge100\)
and \(H\ge B/2\), on writing
\[
 E_j(H)=\{F_{w|i}(2H)>B\ \ (1\le i\le j)\},
\]
we have
\[
 \mathbb E_{\rm P}\!\left[
 (1+V_w/H)^2\,1_{E_j(H)}1_{\{q(w)=r\}}\right]
       \le \frac{C}{\sqrt j}e^{-c(r-3j/4)^2/j} \qquad (j\ge1).       \tag{3}
\]
Indeed on the prefix event through i,
\(C_{w|i}\ge(B/(2H))e^{-i/(3B)}\) by multiplying the true
affine factors along the path from \(2H\). Therefore
\[
 \mathbb E_{\rm P}[(H C_{w|i})^{-2}1_{E_i(H)}]
 \ll \left(e^{1/(2B)}
       \left(\tfrac{\sqrt2}4+\tfrac34\sqrt{2/3}\right)\right)^i
 \le e^{-c_0 i}
\]
for some \(c_0>0\), by leaving the inverse half power inside
the expectation. To bound the square in (3), use Cauchy to
sum the individual squared terms with weights \(O(e^{c_0 i/2})\)
and include a constant. Condition on each i-prefix. For
\(i\le j/2\), the remaining binomial mass is
\[
 \ll j^{-1/2}\exp(-c_1(|r-3j/4|-i)_+^2/j)
\]
by Stirling. The terms with \(i>j/2\) are exponentially
small even without imposing the final grade. Summing and
decreasing c proves (3).

Here are two consequences used below. First, consider
words for which some \(z\in[B/2,B]\) has
\(F_{w|i}z>B\) for every \(1\le i\le j\) and
\(F_w z\in[Y,2Y)\). Their fair probability is at most
\[
             \frac{C_B}{Y\sqrt j}
             \exp(-c_B(\log Y-\rho j)^2/j).                         \tag{4}
\]
Indeed with \(H=B/2\), \(u=Y/C_w\) one has
\(H/2\le u\le 2H+V_w\). At a fixed grade, changing back to
fair law costs \(u/Y\). Use (3) and sum over u, which increases
geometrically as the grade decreases. The resulting weights
apart from \(1/Y\) and the binomial factor are \(O_B(1/u)\).
To retain the Gaussian, write
\(r-3j/4=(\log Y-\rho j-\log u)/\log3\).
On the range of interest \(|\log Y-\rho j|\ll_B j\), since
\(Y\le (B+1)(3/2)^j\) and we only use \(Y\ge1\).
Either \(\log u\le|\log Y-\rho j|/2\) or the geometric weight
alone absorbs a Gaussian of smaller constant.
If we impose \(C_w<Ye^{-L}\), the same argument gives
\(O_B(e^{-L}/(Y\sqrt j))\) without the Gaussian.

Second, for a tilted word the probability that **any** suffix
has V greater than \(e^L\) is \(O(j e^{-L/2})\), since
\(\mathbb E_{\rm P} C_i^{-1/2}\) decays geometrically and
\(\mathbb E_{\rm P}\sqrt{V_i}\) stays bounded without a
prefix event.

## 2. High collisions require an exceptional pair

Fix positive constants \(c_1,c_2,B\). Let \(t\) tend to infinity,
\(L=t^{1/10}\), and \(c_1t\le j'\le j\le c_2t\).
For a P-word w of length j, consider the event that there exists
a word v of length \(j'\) such that

1. the final bits differ,
2. \(e^{-2L}\le C_w/C_v\le e^{2L}\), and
3. \(F_w z=F_v z'\) for dyadics \(0\le z,z'\le B\).

We claim its probability is \(O(e^{-c t^{1/4}})\). The proof
also handles unequal grades and lengths.

Write \(h=j-j'\), \(d=q(w)-q(v)\).
Then \(|d\log3-h\log2|\le2L\) and, as a formal affine map,
\[
       F_v^{-1}F_w(X)=3^d2^{-h}X+b,\qquad
                 b\in 2^{-h}3^{-d_-}\mathbb Z,\quad
                 |b|\le B(1+e^{2L}),                              \tag{5}
\]
where \(d_-=\max(0,-d)\).
Indeed \(2^h b\in\mathbb Z[1/3]\) by the word formulas.
The dyadic coincidence implies \(2^h 3^{d_-} b\) is also
dyadic, hence integral.

Take a binary integer \(X\in\mathbb Z_2\) whose parity word
begins with w, using the ordinary shortcut T. Let
\(X_i=T^i X\), and \(Y_0=3^d2^{-h}X+b\).
Then \(Y_0\in\mathbb Z_2\) with parity word v and
\(Y_{j'}=T^{j'}Y_0=X_j\). This follows by reversing v
from \(X_j\), since a prescribed inverse bit maps binary
integers into the required parity class. In particular for
each h-prefix and d, the numerator \(2^h3^{d_-} b\) is fixed
modulo \(2^h\), by integrality of \(Y_0\). There are thus only
\(O_B(e^{4L})\) choices of b conditional on the prefix,
as \(3^{d_-}\le e^{2L}\).

We may discard pairs for which some suffix of w or v has
\(V>e^{t^{1/4}}\), at total P-probability
\(O(e^{-c t^{1/4}})\). For w this is §1. For v, at fixed d
and v, there are \(O_B(2^h e^{4L})\) possibilities for b
without conditioning on the prefix. Each fixes w uniquely by
(5), since equal-grade words have distinct intercepts by the
first differing bit. Their individual tilted probabilities
are at most \(2^{-h}e^{2L}\) times that of v. Thus the bound
for v follows from the same marginal estimate and a union
bound over d.

Now fix the h-prefix of w and a candidate \(d,b\).
Choose the remaining parity bits of X independently with the
tilted law and generate Y from (5). We do not condition this
continuation on the good suffix event. The suffix bounds are
used only as necessary conditions for retained pairs. For \(0\le i\le j'\) write
\[
      Y_i=3^{-K_i} X_{h+i}+b_i,\qquad
      K_i=q(w|{h+i})-q(v|i)-d .
\]
The relation at i is determined by the sampled prefix through
\(h+i\). In particular \(b_i\in\mathbb Z_2\), and whether
the next bits disagree is known **before** sampling the next
X-bit. At each disagreement K increments by \(+1\) with
probability \(3/4\), by \(-1\) otherwise. Else it stays fixed.
The desired terminal value is zero. Equivalently, these
increments can be drawn from a separate independent list at
the successive disagreements.

If \(h\ge t^{1/3}\), then outside a set of prefix probability
\(O(e^{-c h})\) we have \(K_0\ge c h\), since
\(\log_3 2<3/4\). From there a biased walk ever hits zero
with probability at most \(3^{-K_0}\). These bounds survive
the union over candidates conditional on the prefix. The
exceptional prefix set can be chosen uniformly in d.

If \(h<t^{1/3}\), then \(|K_0|\ll t^{1/3}\).
Except with probability \(O(e^{-c t^{1/3}})\) there is no
run of \(\lceil t^{1/3}\rceil\) agreements starting at a date
with \(K_i\ne0\). At any given date such a run of length m
requires
\[
            (3^{-K_i}-1)X_{h+i}+b_i\equiv0\pmod{2^m}
\]
by the parity bijection. The valuation of the coefficient
is at most \(2+\log_2 |K_i|=O(\log t)\), by the elementary
lifting formula for powers of three. Thus all but
\(O(\log t)\) of the m future parity bits are prescribed by
the prefix, at cost at most \((3/4)^{m-O(\log t)}\).
Sum over the dates.

At \(K_i=0\), \(i<j'\), such a long agreement is impossible
for the retained pairs. Indeed \(b_i\) is an ordinary integer.
The affine expression for it is
\[
 b_i=3^{q(v|i)}2^{-i} b + F_{v|i}(0) - F_{w|{h+i}}(0),
\]
where \(q(v|i)\ge d_-\) since \(K_i=0\).
Thus \(b_i\) is dyadic as well as binary integral. It is
nonzero since otherwise the remaining bits, in particular
the last bits, agree. The two remaining suffix gains are equal,
so \(b_i\) is the difference of their V's by the endpoint
identity. This bounds \(|b_i|\) by \(2e^{t^{1/4}}\).
Its binary valuation is therefore smaller than \(t^{1/3}\).

It follows that there must be \(\gg t^{2/3}\) disagreements.
The probability that a walk with \(|K_0|\ll t^{1/3}\) has
value zero at any such disagreement count is
\(O(e^{-c t^{2/3}})\) by a binomial large deviation and a
geometric sum. The union over \(d,b\) costs at most
\(O_B(t e^{4L})\) after conditioning on the prefix, which
proves the claim.


## 3. A uniform estimate on distinct overlaps

By the fixed-band input, \(|U_n(S)|\ll_S 2^n/\sqrt{1+n}\).
Let
\[
 J_n(Y)=2^{-n}
    \#\{y\ge Y:y\in F_0 U_{n-1}(S)\cap F_1 U_{n-1}(S)\},
                       \qquad n\ge2 .
\]
We claim, for all sufficiently large Y and every n,
\[
               J_n(Y)\ll_S
        \frac{\exp(-c_S(\log Y)^{1/10})}{Y\sqrt n}.                 \tag{6}
\]
First count \(y\in[Y,2Y)\), with \(t=\log Y\) and
\(B\ge100\) fixed larger than every member of S.
For any such output choose a word producing it, and stop
on reading backwards the first time the actual inverse value
is at most B. This determines a suffix w of length j with
preimage in \([B/2,B]\) and all its nonempty forward prefix
values above B. Thus (4) applies. For each such w there are
at most \(|U_{n-j}(S)|\) possible preimages, including S
at \(j=n\). Consequently a collection of suffixes of length
j with fair probability p gives normalized count at most
\[
                     O_S(p/\sqrt{1+n-j}).                          \tag{7}
\]
This uses the exact denominator rule recalled after (2).

The lengths j are at least \(c_1t\) since the growth factor
per step is at most \(3/2\) on the shifted variable \(z+1\).
Those above \(c_2t\) for a large constant \(c_2\) cost
\(O_S(e^{-ct}/(Y\sqrt n))\) by (4),(7), using
\(\sqrt{n/(1+n-j)}\le\sqrt{1+j}\). In the remaining range
we can discard \(C_w<Y e^{-L}\), \(L=t^{1/10}\), at cost
\(O_S(e^{-cL}/(Y\sqrt n))\) by the final bound after (4).
All retained gains are also at most \(4Y/B\).

For a collision keep the longer of its two stopping suffixes,
breaking ties arbitrarily. The final bits differ. Both inverse
sources are dyadic, so §2 bounds the tilted probability of the
longer suffix, at each fixed pair of lengths, by
\(O(e^{-c t^{1/4}})\). To convert to fair probability multiply
by at most \(e^L/Y\). Applying (7) and summing the polynomial
number of lengths proves the asserted bound for the band.
Sum over \([2^aY,2^{a+1}Y)\), \(a\ge0\), to get (6).

## 4. The reverse process and its passage law

Let R be the stationary real intercept, the limit of the
outer-first random composition from zero using fair bits.
Write \(\phi(Y)=\Pr(R\ge Y)\). The fixed-band input gives
\[
      \sqrt n\, A_n(Y)\longrightarrow\phi(Y)/\sqrt\pi
                              \quad\text{for each fixed Y}.         \tag{8}
\]
The input for a single seed and its symmetric difference
bound imply (8) for any fixed S by taking the union.
The limit is continuous. Indeed a maximal atom of positive
mass would have inverse images under both branches of the
same mass, hence infinitely many by doubling any positive
atom. An atom of maximal mass at zero is impossible by
nonnegativity and the odd branch.

With \(G_0Y=2Y,\ G_1Y=(2Y-1)/3\), stationarity gives
\(\phi(Y)=\frac12\sum_i\phi(G_iY)\). We use
\[
                        \phi(Y)\sim (4\rho Y)^{-1}.                \tag{9}
\]
This is the classical Kesten–Goldie perpetuity theorem
(Goldie, *Implicit renewal theory and tails of solutions
of random equations*, Theorem 4.1). Indeed the random gain
C has \(\mathbb E\log C<0\), \(\mathbb E C=1\),
\(\mathbb E C\log C=\rho\), and nonarithmetic \(\log C\)
since \(\log 3/\log 2\) is irrational. The intercept has mean
\(1/4\), both coefficients are bounded, and there is no
common fixed point. The positive-part difference in the tail
constant reduces to the mean intercept by nonnegativity.

Consider the Markov chain starting at \(Y_0=Y\) taking
\(Y\mapsto G_iY\) with probability
\(\phi(G_iY)/(2\phi(Y))\). Use \(\Pr_*,\mathbb E_*\) for this
chain, and \(\tau=\min\{j:Y_j\le B\}\) where now B is any
sufficiently large constant. We need estimates uniform in B.
For \(Y>B,\ H\ge B/2,\ j\ge1\),
\[
 \Pr_*\{j\le\tau,\ H\le Y_j\le2H\}
 \ll j^{-1/2}\exp[-c(\log(Y/H)-\rho j)^2/j].                       \tag{10}
\]
Indeed read the j steps as a chronological word w in reverse
order, so \(Y=C_w(Y_j+V_w)\). The chain probability relative
to tilted word law is
\(\phi(Y_j)/(C_w\phi(Y))\ll1+V_w/H\) by (9).
On the indicated event \(E_j(H)\) holds, since each inverse
value before the j-th step exceeds B. At fixed grade put
\(u=Y/(HC_w)\ge1\). Then \(u\le2+V_w/H\).
Use (3) on the second moment to retain a factor \(O(1/u)\)
and sum geometrically exactly as for (4). Here
\(|\log(Y/H)-\rho j|\ll j\) on the event since each inverse
step before stopping has ratio between \(1/2\) and 2.
This proves (10), including a bound on \(\Pr_*(\tau=j)\)
by taking \(H=B/2\). For sufficiently large B the chain
has strictly negative conditional drift in log coordinates
above B, uniformly bounded away from zero by (9), with
bounded increments through stopping. Optional summation up
to \(n\wedge\tau\) thus gives finite mean passage time.

For B fixed and \(Y\to\infty\),
\[
                \frac{\tau-\ell}{\sqrt\ell}
                          \ \Rightarrow\ N(0,\sigma^2/\rho^2).
                                                                    \tag{11}
\]
Here is a proof that only needs the qualitative limit in (9).
Take \(m=\lfloor\ell-\ell^{3/4}\rfloor\).
Under independent tilted inverse bits, let \(S_j\) be the sum
of the first j log gains. With probability tending to one,
\(\max_{j\le m}|S_j-\rho j|\le\ell^{2/3}\)
by the maximal inequality. Therefore throughout those steps
\(e^{S_j}\le Y e^{-c\ell^{3/4}}\). Each reversed intercept
is at most half the sum of preceding gains
\(\sum_{i<j} e^{S_i}\), by the affine formula. Hence
\(Y_j=e^{-S_j}Y(1+o(1))\) uniformly, remaining large.
On that event the likelihood ratio of the chain path
relative to tilted bits through m is
\(\phi(Y_m)/(e^{S_m}\phi(Y))=1+o(1)\) uniformly by (9).
This transfers the event and the central limit theorem for
\(S_m\) to the chain.

Now \(\log Y_m=\rho\ell^{3/4}+O(\ell^{2/3})\) on the event.
By (10) for the chain restarted at \(Y_m\) with \(H=B/2\),
\(\tau-m=(\log Y_m)/\rho+O_{\Pr_*}(\ell^{3/8})\).
Indeed summing the Gaussian bound outside a large multiple
of that width gives arbitrarily small mass, and the two tails
beyond a factor of two from the center are exponential.
Thus
\(\tau-\ell=-(S_m-\rho m)/\rho+o_{\Pr_*}(\sqrt\ell)\), giving (11).

## 5. Passage with sparse boundary data

For \(n\ge2\) the exact support recursion is
\[
 A_n(Y)=\tfrac12\sum_{i=0}^1 A_{n-1}(G_iY)-J_n(Y).
\]
Divide by \(\phi\), write \(Q_n=A_n/\phi\), and stop the
recursion at \(\tau\) or at one remaining bit. Take B larger
than every point of \(U_1(S)\). Then
\[
 Q_n(Y)=\mathbb E_*\big[1_{\{\tau<n\}}Q_{n-\tau}(Y_\tau)\big]
       -\mathbb E_*\sum_{\substack{0\le j<n-1\\ j<\tau}}
                         J_{n-j}(Y_j)/\phi(Y_j).                   \tag{12}
\]
Assume \(n-\ell\ge-K\sqrt n\) for a fixed K and put
\(D=\sqrt n+(n-\ell)_+\).

We record the elementary convolution estimate, uniform in
\(b\le\ell\),
\[
 \sum_{j=1}^{n-1}
       \frac{\exp(-c(j-b)^2/j)}{\sqrt j\sqrt{n-j}}
                   \ll_{c,K} D^{-1/2}.                            \tag{13}
\]
In the first half of the sum use
\(\sum_{j\ge1} j^{-1/2}\exp(-c(j-b)^2/j)\ll_c1\),
by a central Gaussian sum on \(b/2\le j\le2b\) and
exponential bounds outside. For \(j\ge n/2\) put \(u=n-j\).
If \(u\ge D/4\) use the same bound. For smaller u and
\(D\ll\sqrt n\) sum \(1/\sqrt{nu}\). When
\(D>4\sqrt n\), the smaller u satisfy \(j-b\gg D\)
and the sum is \(O(\sqrt{D/n}\,e^{-c'D^2/n})\), sufficient.

By (6),(9),(10),(13), summing over bands
\([H,2H]\) with \(H=2^a B,\ a\ge0\), the loss term in
(12) is bounded by
\[
       O_{S,K}(D^{-1/2})
         \sum_{a\ge0}\exp[-c_S(\log(2^aB))^{1/10}]
                        =o_{B\to\infty}(1)D^{-1/2},               \tag{14}
\]
including \(j=0\) directly. All implied constants here are
independent of this choice of B. In particular the fixed
threshold used in the proof of (6) stays fixed.

For fixed B, \(Y_\tau\in[B/2,B]\). The convergence in (8)
is uniform on this interval by monotonicity and continuity.
Consequently the first term of (12) is
\[
       \frac1{\sqrt\pi}\mathbb E_*
              [1_{\{\tau<n\}}(n-\tau)^{-1/2}]+o(D^{-1/2}).          \tag{15}
\]
To justify this error, (10),(13) bound the expectation
without \(1/\sqrt\pi\) by \(O(D^{-1/2})\).
For any fixed L the dates \(1\le n-\tau\le L\) contribute
\(O_{B,L}(n^{-1/2}\exp[-c_B(n-\ell)_+^2/n])=o(D^{-1/2})\)
to either expression by (10). Then let L increase.

If \((n-\ell)/\sqrt n\to a\in\mathbb R\), multiply (15)
by \(n^{1/4}\) and use (11). The terms with
\(n-\tau\le\delta\sqrt n\) contribute \(O_B(\sqrt\delta)\)
after rescaling by (10), so the singularity is harmless.
This gives the integral in (2) divided by \(\sqrt\pi\).
If \(n-\ell\gg\sqrt n\) with ratio tending to infinity,
the expectation in (15) is asymptotic to
\((n-\ell)^{-1/2}\). Indeed on
\(n-\tau\ge(n-\ell)/2\) use (11) and bounded convergence
after rescaling. For smaller positive \(n-\tau\), (10)
gives a bound
\(O_B(\sqrt{(n-\ell)/n}\exp[-c_B(n-\ell)^2/n])\),
negligible at this scale. Both limits are independent of B.
Let B tend to infinity in (14) and use (9) to obtain (1),(2).

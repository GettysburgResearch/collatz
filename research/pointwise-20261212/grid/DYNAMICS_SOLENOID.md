# Two orders of sampling the stationary solenoid at dyadic torsion

**Proposed written theorem.** Use the stationary law of the real and
ternary Collatz series. Smooth only the ternary coordinate through
depth j and sample the resulting density on the entire kernel of
multiplication by \(2^k\). We prove a transition formula in the two
depths. One part of that formula is a random affine image of the
**actual** shortcut orbit measures on the binary integers.

* If k grows sufficiently fast compared with the range of j, the
  shape of the sampled distribution always approaches the singular
  stationary law. Its mass need not be known.
* In the opposite order of limits a positive-entropy component of
  an ordinary orbit law gives a **Haar component** in the samples.
  The random multiplier estimate proving this works at individual
  depths k, without an average over those depths.
* At every fixed ratio strictly below 2 the mass tending to one
  would prove universal convergence. We do not establish that
  convergence. At ratios at least 2 the mass tends to one regardless
  of the behavior of individual orbits.

**Concurrent work.** Compare
[CLOCK_ATOM](https://github.com/GettysburgResearch/collatz/blob/4d4d47c15a71610a33f0326758662e28e8bfba70/research/coordinates-20261212/backward/CLOCK_ATOM.md),
which has the analogous single-depth scalar criterion using odd
representatives and a different seed. In particular its all-integer
partial-gap decoding and binomial argument correspond closely to
(3) and §7 here. We retain the locations throughout the transition
formula, so we can analyze the shapes and entropy components as
well as the total mass.

## 1. Definitions and results

Let \(f_b(v)=(3^b v+b)/2\) for \(b=0,1\). Compose independent fair
bits, with the first bit outermost, and take the limit starting
at zero both in \(\mathbb R\) and \(\mathbb Z_3\), denoted by
\((R,Z)\). The coefficients of the initial point tend to zero
in both coordinates by the strong law. The series converges by
the same estimate. Put
\[
 \mathcal S=(\mathbb R\times\mathbb Z_3)/\Delta\mathbb Z,\qquad
 \pi:\mathbb R\times\mathbb Z_3\longrightarrow\mathcal S,\qquad
 \eta=\operatorname{Law}(\pi(R,Z)).
\]
Write m for Haar probability on \(\mathcal S\).
For dyadic q put \(\tau(q)=\pi(q,q)\), depending just on q modulo one.
The kernel of \(2^k\) consists of the \(2^k\) distinct
\(\tau(a/2^k)\) for \(0\le a<2^k\).

Use the bounded, left-continuous real density f, zero on
\(({-}\infty,0]\), from [DENSITY](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md).
We use its stationary density identity everywhere, continuity
away from dyadics, strict positivity at positive integers,
\(f(t)\ll(1+t)^{-2}\) for \(t>0\), and
\(\sum_{x>0\ {\rm odd}} f(x)=1/2\) from
[DIAGONAL](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DIAGONAL.md).
Let \(g_j(t,z)\) be \(3^j\) times the density at t of the R
marginal restricted to \(Z\equiv z\pmod{3^j}\), with the precise
version in §2. Set
\[
 D_j(\pi(t,z))=\sum_{l\in\mathbb Z}g_j(t+l,z+l),\qquad
 \lambda_{N,k} = 2^{-k}\sum_{a=0}^{2^k-1}\sum_{j=1}^N b_{N,j}
        D_j(\tau(a/2^k))\,\delta_{\tau(a/2^k)},\qquad
 b_{N,j}=\frac{2(N+1-j)}{N(N+1)} .
\]
Each \(D_j\) is a normalized density relative to m. In particular
\(D_j\,dm\) tends weakly to \(\eta\), by adding independent
uniform noise in \(3^j\mathbb Z_3\) to Z and projecting.

Let \(T x=f_{x\bmod2}(x)\) be the shortcut map, defined also on
\(\mathbb Z_2\). For positive odd x let \(Sx\) be the next odd
point and \(L_n(x)\) its elapsed shortcut time through n odd steps,
with \(L_0=0\). Use the finite measure on \(\mathbb Z_2\)
\[
 \omega_N=\sum_{x>0\ {\rm odd}} f(x)
   \sum_{n=1}^N b_{N,n}\!\sum_{L_{n-1}(x)<t\le L_n(x)}\!\delta_{T^t x},
 \qquad B_N=\|\omega_N\|.
 \tag{1}
\]
Use \(\omega_0=0\). For a word w of k raw bits let
\[
 F_w(v)=(3^{r_w}v+C_w)/2^k
\]
be the composition, with \(r_w\) its number of ones and \(C_w\) a
nonnegative integer. For a finite positive measure \(\chi\) on
\(\mathbb Z_2\) define \(\mathcal A_k\chi\) on \(\mathcal S\) by
choosing w independently and uniformly, and sending X to
\(\tau(F_w([X]_{2^k}))\) where brackets denote the least
nonnegative residue. The output is unchanged for any other
integer representative.

**Transition formula.** Put
\[
 M=(N-\lfloor k/2\rfloor)_+,\qquad a=\frac{M(M+1)}{N(N+1)}.
\]
As \(N,k\to\infty\) together, without any restriction on the ratio,
\[
 \boxed{\displaystyle
       \lambda_{N,k}=(1-a)\eta+a\,\mathcal A_k\omega_M+o(1)}
 \tag{2}
\]
against every continuous test. For each fixed k the difference
\(\lambda_{N,k}-\mathcal A_k\omega_N\) tends to zero in total
variation as \(N\to\infty\).

Here are two consequences for joint limits. Write
\(\gamma=\log_2 3\).

* If \(k/N\to c\in[2(\gamma-1),\infty]\), then in (2) one can
  replace \(\mathcal A_k\omega_M\) by \(B_M\eta\). Thus the normalized
  shape converges to \(\eta\) starting already at
  \(c=1.169925\ldots\).
* For \(k/N\to c\in[0,2)\), even having
  \(\limsup\|\lambda_{N,k}\|=1\) is equivalent to universal
  convergence. If \(k/N\to c\ge2\) then
  \(\lambda_{N,k}\to\eta\) unconditionally.

**Entropy transfer.** Let \(\omega\) be any subsequential weak
limit in (1). It is T-invariant. Put h equal to the mass of
its ergodic components of strictly positive entropy. Along that
subsequence and for each fixed k the sample limit is
\(\mathcal A_k\omega\). Every subsequent weak limit as
\(k\to\infty\) dominates \(h\,m\). On the other hand the part
of \(\omega\) from bounded ordinary orbits always contributes
its mass times \(\eta\). These two output measures are mutually
singular (§6). For example, any positive-entropy mass in one
limit (1) forces different normalized limiting shapes along
some sequence with \(k\to\infty,\ k=o(N)\) and along \(k/N\to3/2\).

## 2. A finite formula at every ratio

Take \(g_0(t,z)=f(t)\). At depth j condition on the outermost j
geometric gaps, each consisting of zero or more zeros followed by
one 1. The map of such a gap of length d is
\((3v+1)/2^d\) and its probability is \(2^{-d}\). At a word of
total bit length u, use the inverse real argument
\((2^u t-C_w)/3^j\). Add f at this argument when
\(2^u z\equiv C_w\pmod{3^j}\), and zero otherwise. The real
Jacobian cancels the word probability and the normalizing factor
\(3^j\). This specifies the version of \(g_j\). Summing without the
congruence constraint gives \(3^j f(t)\) by iteration of the
real stationary gap identity in DIAGONAL. Thus \(D_j\) is
finite everywhere by the decay of f.

At an integer v, \(g_j(v,v)=0\) for \(v\le0\). At \(v>0\)
the legal inverse branches \((2^d v-1)/3\) preserve positive odd
integrality after the first branch, which itself gives a positive
odd integer. Each preimage x has its first \(j-1\) full gaps
specified by its true forward orbit. The final gap may end at any
of the raw states after the last odd departure through the next
odd arrival. Conversely each such stopping position gives exactly
one word. For \(j\ge1\) this proves
\[
   \sum_{v\in\mathbb Z} g_j(v,v)\,\delta_v =
   \sum_{x>0\ {\rm odd}} f(x)\!
       \sum_{L_{j-1}(x)<t\le L_j(x)}\!\delta_{T^t x}.
 \tag{3}
\]
This extends the odd grid calculation of DIAGONAL by retaining the
even final positions.

Now expose k outer bits and put \(r=r_w\). For \(r<j\), ternary
legality at the first k bits means that the inverse ternary
coordinate is integral. The term at \((l+q,l+q)\) is then
\(g_{j-r}(v,v)\) at the common inverse
\(v=(2^k(l+q)-C_w)/3^r\), which must be an integer for
\(q=a/2^k\). Each v fixes a unique pair \((l,a)\).

For \(r\ge j\) the condition becomes
\(2^k(l+q)-C_w=3^j n\) for some integer n. The term is
\(3^{j-r} f(n/3^{r-j})\). Again n determines the pair. This
calculation may continue the real walk past its jth one, since
the real stationary identity
\(f(t)=f(2t)+f((2t-1)/3)/3\) holds at every argument.
Consequently the depth-j contribution, before multiplying by
\(b_{N,j}\), is exactly the uniform expectation over w of
\[
  \begin{cases}
   \displaystyle\sum_{v\ge1}g_{j-r}(v,v)\,\delta_{\tau(F_w(v))},
       & r<j,\\[4pt]
   \displaystyle\frac1D\sum_{n\ge1} f(n/D)\,
                           \delta_{\tau((C_w+3^jn)/2^k)},       \quad D=3^{r-j},& r\ge j .
  \end{cases}
 \tag{4}
\]
Both sums are finite in mass. For (3) this uses
\(L_j(x)\le2j+\log_2 x\), by \(3x+1\le4x\) on positive odds.
For the second line use the decay of f.

## 3. Averaging the depth

For the first line of (4), set \(n=j-r\). By (3) its input measure
at each w is
\[
 \frac{M_r(M_r+1)}{N(N+1)}\omega_{M_r},
       \qquad M_r=(N-r)_+ .
\]
Replacing r here by \(s=\lfloor k/2\rfloor\) costs at most
\[
 \frac{2|r-s|}{N(N+1)}
    \sum_{x>0\ {\rm odd}} f(x)L_N(x)\ll\frac{|r-s|}{N}
\]
in total variation. Indeed the unnormalized triangular coefficients
change individually by at most \(|r-s|\). For \(k\le4N\) the
expected cost tends to zero by binomial variance. For \(k>4N\)
the first line contributes \(o(1)\) in mass, by the binomial
lower tail and the uniform mass bound on \(\omega_n\). This gives
the second summand in (2). At fixed k replace r by zero instead.

The mass of the second line is uniformly bounded in D and tends to
one as \(D\to\infty\), by Riemann sums on compact intervals and
the uniform tail bound. Indeed f is bounded with at most countably
many discontinuities, and \(n/D>H\ge1\) costs \(O(1/H)\).
In averaging over j, the total weight of \(j<H\) or
\(|r-j|<H\) is \(O(H/N)\), uniformly in w. For \(r\ge j\ge H\)
and \(n/D\le H\) the shift from \(\tau(C_w/2^k)\) in (4) is
represented by
\[
            (3^j n/2^k,\ 3^j n/2^k).
\]
Its ternary component vanishes modulo \(3^H\), and its real
component is at most \(H 3^r/2^k\), tending to zero in probability
for fixed H. Thus against any continuous test one may replace the
second line by a unit mass at \(\tau(C_w/2^k)\), with averaged
error \(o(1)\) as k and N grow, by finally sending H to infinity.
The coefficient of that mass is
\(1-M_r(M_r+1)/(N(N+1))\). It may be replaced by \(1-a\), by the
same variance or tail bound as before. Finally
\(\tau(C_w/2^k)\) has law tending to \(\eta\), by the series
construction. At fixed k the second line has total weight
\(O(k/N)\). This proves (2) and the fixed-k claim.

For the shape assertion suppose first
\(2(\gamma-1)\le c<2\). In \(\omega_M\), one may restrict x
to any sufficiently large finite range with arbitrarily small
mass loss, uniformly in M. In (1) the indices \(n>M-\epsilon N\)
have mass \(O_c(\epsilon+1/N)\) by the triangular coefficients
and the bound on \(L_M\). All other raw states v in (1) satisfy
\[
 v+1\le(3/2)^n(x+1),\qquad
 \log_2(3^r v/2^k)
 \le (\gamma-1)N-k/2-(\gamma-1)\epsilon N+o_{\Pr}(N)
\]
for fixed x. Here \(r=k/2+o_{\Pr}(N)\), and the first inequality
uses the action of an odd step on \(x+1\) followed by any number
of halvings. The extra translation \(\tau(3^r v/2^k)\) tends to
zero, also in the ternary coordinate since \(r\to\infty\) in
probability. This gives the assertion by sending \(\epsilon\)
down to zero. For \(c\ge2\) the coefficient a itself tends to zero.

## 4. What the mass measures

The contribution of a fixed odd x to \(B_N\) divided by \(f(x)\) is
\[
                    \frac{2}{N(N+1)}\sum_{j=1}^N L_j(x).
\]
It is at most \(2+2\log_2 x/(N+1)\). For any x never reaching one,
every odd departure is at least three, so
\(3y+1\le(10/3)y\) improves the 2 in this bound to
\(\log_2(10/3)<2\). For any x reaching one the contribution
divided by \(f(x)\) tends to 2. Positivity, summability and the
odd mesh identity now give
\[
 \limsup_N B_N\le
  1-\big(2-\log_2(10/3)\big)
       \sum_{x>0\ {\rm odd},\ 1\ {\rm never\ reached}} f(x).
 \tag{5}
\]
The limit is one under universal convergence. This proves the
mass criterion by (2), since a stays bounded below for \(c<2\).
Also \(B_N\ge1/2\) for \(N\ge1\), since \(L_j\ge j\).

Test \(T_*\omega_N-\omega_N\) on any function bounded in modulus
by one. Each block of raw states in (1) telescopes to the
difference of the tests at \(T^{L_n+1}x\) and \(T^{L_{n-1}+1}x\).
Summation by parts with the decreasing weights gives a total
variation bound \(O(1/N)\). Each limiting measure is T-invariant,
since T is continuous in the binary integers. The part of (1)
from bounded trajectories converges in total variation to a
countable sum of uniform cycle measures with their coefficients.
For each x this follows by periodicity after first entry, with a
fixed number of raw visits per odd turn. Then use the summable
majorant for the mass above. For each fixed integer v,
\(\mathcal A_k\delta_v\to\eta\), since \(3^r v/2^k\) vanishes in
both coordinates in probability. This proves the claim for the
bounded part, allowing countably many possible cycles.

## 5. Random powers of three at a single binary depth

We prove the following fact for every T-invariant ergodic
probability \(\chi\) on \(\mathbb Z_2\) of positive entropy.
For X of law \(\chi\) and independent \(r\sim{\rm Bin}(k,1/2)\),
\[
 \frac{3^r[X]_{2^k}}{2^k}\pmod1
      \ \Longrightarrow\ \text{Lebesgue probability},\qquad
 \mathcal A_k\chi\Longrightarrow m .
 \tag{6}
\]
The first convergence uses no average over k. For comparison,
[PR 230, NORMAL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan2/NORMAL.md)
proves individual normality in either code when the other is sampled
from a positive-entropy ergodic law. Here the multiplier varies with
k and typically has order \(3^{k/2+o(k)}\).

**Two invariances.** Write \(\sigma_k\) for the circle law in (6).
Tripling changes it by \(O(k^{-1/2})\) in total variation, since
the binomial law is unimodal with largest atom \(O(k^{-1/2})\).
For doubling, substitute TX for X using invariance. With
\(p=X\bmod2\),
\[
 \frac{3^r[TX]_{2^k}}{2^k}\equiv
 \frac{3^{r+p}[X]_{2^{k+1}}}{2^{k+1}}+
                  \frac{3^rp}{2^{k+1}}\pmod1 .
\]
The last term vanishes in probability. Conditional on X the exponent
\(r+p\) can be replaced in law by an independent
\({\rm Bin}(k+1,1/2)\) at cost \(O(k^{-1/2})\). Hence
\(\sigma_{k+1}-\sigma_k\to0\) weakly. Also
\(2_*\sigma_{k+1}-\sigma_k\to0\) by the same binomial comparison.
All weak limits are therefore invariant under both doubling and
tripling.

**Entropy on every component.** The parity code of X is a
stationary ergodic binary process with entropy rate \(h_0>0\) in
bits. Its first i parities specify \([X]_{2^i}\) bijectively. This
follows by induction since changing the next bit switches the
next parity by an odd multiplier.

Fix \(0<d<d'<h_0\). For every \(k\ge l\), every fixed r, and every
collection of at most \(3\cdot2^{dl}\) dyadic cells of length
\(2^{-l}\), the probability of landing in their union in (6)
is \(o_{l\to\infty}(1)\), uniformly in those choices.
Indeed condition on the first \(i=k-l\) parities. The next l
parities determine bijectively the high l bits of
\(3^r X\bmod2^k\), since the low i bits are fixed and the
multiplier is odd.

For clarity, pass to a two-sided extension of the parity law.
The conditional probability of the observed next l parities given
the full past has negative binary logarithm
\(lh_0+o(l)\) in probability, by the chain rule and the ergodic
theorem applied to the integrable one-step information. This is
uniform in i by stationarity. For any \(\delta>0\) the chance that
the conditional probability given the last i symbols exceeds
the full-past one by a factor \(2^{\delta l}\) is at most
\(2^{-\delta l}\). Indeed condition on the entire past and sum
the full-past probabilities over blocks with that property,
using that the finite-past probabilities sum to one. Choosing
\(0<\delta<h_0-d'\), the observed finite-past probability is at
most \(2^{-d'l}\) except with probability tending to zero.
Blocks of at most this probability in the specified collection
cost at most \(3\cdot2^{(d-d')l}\), proving the assertion.

The same vanishing bound with \(2^{dl}\) cells holds in any weak
limit \(\sigma\), since a union of that many cells is contained
in an open set covered by those cells and their two neighbors
apiece. Every normalized restriction to a positive-measure
doubling-invariant set still has this vanishing property.
Its entropy rate is at least d. In fact its cells of mass
greater than \(2^{-dl}\) have vanishing total mass, so the
remaining cells contribute at least \(dl(1-o(1))\) to the
length-l entropy. The dyadic partition generates the doubling
map. By affinity of entropy under ergodic decomposition, the
doubling components have positive entropy almost surely,
since otherwise the union of the zero-entropy components would
contradict the restriction bound.

Apply [Host's theorem, stated in Hochman, Theorem 1.1](https://math.huji.ac.il/~mhochman/preprints/Host-alternate-proof.pdf#page=2)
to these doubling components. Almost every point is Lebesgue
equidistributed under tripling. Integrating the empirical averages
against the tripling-invariant \(\sigma\) shows that \(\sigma\)
is Lebesgue probability. This proves the first part of (6).

**The intercept and the high bits.** The circle projections
\[
        \pi_l(\pi(t,z))=(t-[z]_{3^l})/3^l\pmod1
\]
are compatible by tripling and determine the law on
\(\mathcal S\). At fixed l, on \(r\ge l\), the projection of
\(\tau(3^r[X]_{2^k}/2^k)\) is the first expression of (6) with r
replaced by \(r-l\). This shift changes the exponent law by
\(O_l(k^{-1/2})\). Thus the translation alone converges to m.
Conditional on any fixed number of outer bits of w the same proof
applies, since the remaining binomial count with the fixed shift
is again within \(o(1)\) in total variation of the full count.

The intercept \(\tau(C_w/2^k)\) and the translation are therefore
asymptotically independent. Indeed couple all k by using the
same sequence of outer bits. In this coupling the intercept
converges almost surely and can be approximated in probability
by its version using finitely many outer bits, with error tending
to zero as that number grows. The joint limit is
\(\eta\otimes m\), whose image under addition is m. This proves
(6).

There is a conditional form of (6). At a random X of law \(\chi\),
the probability \(\mathcal A_k\delta_X\) converges weakly to m **in
probability over X**. Indeed for fixed X the circle law of the
translation alone is asymptotically tripling-invariant, uniformly
in X by the binomial comparison. Every subsequential distributional
limit of these random circle laws is supported on tripling-invariant
probabilities and has Lebesgue barycenter by (6). Lebesgue measure
is ergodic under tripling, hence extreme among such probabilities,
so this limit is concentrated on Lebesgue measure. This proves
convergence in probability. The same argument applies at each
fixed circle projection and with any finitely many outer bits
fixed. Approximation of the intercept by finite outer bits has
an averaged error uniform in X by uniform continuity of the test
on the compact group. Thus the conditional assertion follows.

Integrate (6) over the positive-entropy part of the ergodic
decomposition of \(\omega\), using bounded convergence for each
test. Nonnegative continuous tests give the domination by
\(h\,m\) claimed in §1. The fixed-k convergence there uses
continuity of \(\mathcal A_k\) for weak convergence, since it
uses only a fixed finite quotient. To obtain a joint sequence
with this iterated limit choose k tending to infinity along a
convergent subsequence, then N sufficiently large at each k,
with \(N\ge k^2\), by the fixed-k assertion.

There is also structure when k and M grow together. On any
such subsequence every weak limit of
\(\mathcal A_k\omega_M/B_M\) has the form
\[
                             \eta*\zeta
 \tag{7}
\]
for a probability \(\zeta\) on \(\mathcal S\) invariant under
doubling and tripling. In the proof of the two invariances,
substitution of TX now costs \(O(1/M)\) by §4. The comparison
at depths k and \(k+1\) is made using the same input measure
\(\omega_M/B_M\). Pass to a subsequence on which the translation
law alone converges, and use all the circle projections above
and the intercept argument. This proves (7). It supplies no
entropy assertion for a varying input measure.

## 6. Singularity and scope

We include why singularity of \(\eta\) follows from the support
estimate of [PR 230, MAXWELL](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/MAXWELL.md).
There the product volume of the union of the k-bit images of
\([0,1)\times\mathbb Z_3\) tends to zero. The stationary law of
\((R,Z)\) gives every such union at least the fixed positive
probability of \(R<1\), by independence of the new outer bits.
Along a subsequence of summable volumes the limsup set therefore
has zero volume and positive stationary probability. The
stationary law must be entirely singular. Indeed the affine maps
preserve both absolute continuity and singularity relative to
product volume. Each nonzero part of the Lebesgue decomposition
would give a stationary probability after normalization, and the
stationary probability is unique by coupling with the same bits
and using the vanishing initial coefficient. Projection sends a
product-null set to a Haar-null set, by splitting into the
countably many integer translates of the fundamental domain.

The shape transition and (7) explain a limitation of deducing
diagonal information from weak convergence. Even the normalized
limiting shape \(\eta\) across the whole interval
\(2(\gamma-1)\le c<2\) allows a loss of mass in (2). A proof of
no loss at one such ratio would suffice for Collatz. In the
opposite order, proving all limiting shapes singular would at
least exclude positive-entropy mass in every limit of (1).
Neither step is proved here.

[DynamicsSolenoid.lean](DynamicsSolenoid.lean) verifies the
triangular shift bound and endpoint summation by parts used in
§§3–4, and the binary lift identity and high-block injectivity
used in §5. The transfer identities, stationary-law inputs,
entropy arguments and asymptotic claims are written mathematics.

## 7. The boundary at one trit depth

At **one** depth j without triangular averaging put
\[
       P_j=4^{-j}\sum_{a=0}^{4^j-1}D_j(\tau(a/4^j)).
\]
The spacing in the jth circle projection is \(4^{-j}\), or
\((3/4)^j\) in its unscaled real coordinate. This single-depth grid
detects every failure.
Writing \(\Delta\) for the nonnegative subtracted term on the
right of (5), we have
\[
                \limsup_j P_j\le 1-\Delta/2 ,
           \qquad P_j\longrightarrow1
                \quad\text{under universal convergence}.
\]

Indeed take \(k=2j\) in (4). The second line contributes
\(1/2+o(1)\) by symmetry and the vanishing binomial maximum,
using the bounded Riemann sums tending to one. For the first
line put
\[
 d_n=\sum_{x>0\ {\rm odd}} f(x)(L_n(x)-L_{n-1}(x)),\qquad
 p_n=4^{-j}\binom{2j}{j-n}\quad(1\le n\le j),\qquad p_{j+1}=0.
\]
The contribution is
\[
      \sum_{n=1}^j p_n d_n =
      \sum_{n=1}^j n(p_n-p_{n+1})
             \left(\frac1n\sum_{l=1}^n d_l\right).
\]
The parenthesized means have limsup at most \(1-\Delta\) and
tend to one under universal convergence, by the same individual
clock bound as in §4. The weights are nonnegative, tend to zero
at each fixed n and sum to \(1/2+o(1)\). This proves the claims.
A lower estimate at this particular grid remains open.

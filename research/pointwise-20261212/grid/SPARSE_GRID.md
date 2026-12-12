# A sharp threshold for sparse seed sets and the location of escape contributions

**PROPOSED written theorem, source-qualified.** Use the unrestricted
maps, exact-denominator grid, interval \(I=[a,b)\subset(0,\infty)\),
count \(N_k(A)\) and constant \(c_I\) of [THRESHOLD](THRESHOLD.md).
All seeds here are positive integers. Logarithms are to base two
except where a different base is marked. Write
\[
 \gamma=\log 3,\qquad \mu=1-\gamma/2,\qquad
 J(D)=1-h((1-D)/\gamma)\qquad(0\le D\le1),
\]
where h denotes binary entropy in bits.
For \(0\le\rho<1\), let \(D_\rho^-\le D_\rho^+\) be the two
roots, counting a double root once on each side, of
\[
                          J(D)=\rho D.                              \tag{1}
\]
For \(\rho=0\) they coincide at \(\mu\). Otherwise they enclose
\(\mu\) strictly by convexity and the endpoint values. Thus
\[
    D_*<D_\rho^-\le\mu=0.20751874\ldots,\qquad
    1/2\le\beta_\rho=(1-D_\rho^-)/\gamma<\theta_* ,
\]
with \(h(\theta_*)=\gamma\theta_*\) and \(D_*=1-\gamma\theta_*\).

**Upper bound.** For any \(0<D<D_\rho^-\) and any seed sets
\(A_k\subset[1,2^{Dk}]\) of size at most \(2^{\rho D k+o(k)}\),
\[
   \boxed{\displaystyle
          N_k(A_k)\le\left(\frac{c_I}{\sqrt{1-D/D_\rho^-}}+o(1)\right)
                                \frac{2^k}{\sqrt k}.}                \tag{2}
\]

**Sharpness for one set.** For each \(0\le\rho<1\) there exists
a single infinite set A with
\(\#(A\cap[1,X])=X^{\rho+o(1)}\) as \(X\to\infty\) such that,
taking \(A_k=A\cap[1,2^{Dk}]\), all of the following hold.

* Equality holds in (2) up to the displayed error for every
  \(0<D<D_\rho^-\).
* At \(D=D_\rho^-\), \(\sqrt k\,2^{-k}N_k(A_k)\to\infty\)
  if \(c_I>0\).
* For every \(D>D_\rho^-\), all \(c/2^k\in I\) with c prime to
  six are obtained for every sufficiently large k. For \(D<1\)
  these are exactly the outputs counted, giving
  \(N_k(A_k)=|I|2^k/3+O(1)\).

For \(\rho>0\), §3 gives the sharp transition for polynomial changes
of the cutoff at \(D_\rho^-\), including the existence of a set
giving positive grid density right at that transition.
In §4 the opposite root of (1) bounds high contributions on a
hypothetical ordinary escape.

## 1. The upper bound

Put \(t=\lceil(D/D_\rho^-+\epsilon)k\rceil<k\), with
\(\epsilon>0\) small and fixed. The moment argument in
[DYADIC_CORES §3](DYADIC_CORES.md) bounds outputs from words
that stay at least H through t steps by
\[
          O_H\left(2^k\,2^{(\rho+s)Dk+o(k)}\chi_{s,H}^t\right),
   \qquad \chi_{s,H}=\frac{1+(3+1/H)^s}{2^{1+s}} .
\]
For \(\rho>0\) take
\(s=\log_3(\beta_\rho/(1-\beta_\rho))\in(0,1)\).
Then
\[
       -\log\chi_{s,\infty}
    =1-h(\beta_\rho)+s(1-\gamma\beta_\rho)
    =(\rho+s)D_\rho^- .
\]
For \(\rho=0\), use \(-s^{-1}\log\chi_{s,\infty}\to\mu\)
as \(s\downarrow0\), and choose s sufficiently small.
In either case take H large and fixed, giving an exponential
saving. Outputs with a visit below H belong to
\(\bigcup_{k-t\le l\le k}K_{k,l}(H)\), in the notation of
DYADIC_CORES. Equations (3) and (6) there give the upper bound
\((c_I+o(1))2^k/\sqrt{k-t}\) in I. Send \(\epsilon\downarrow0\).

## 2. Simultaneous coverage from a sparse set

We first give a uniform list of candidate seeds at a chosen
exponential size. Fix a rational \(p\in[1/2,\theta_*)\) and
put \(d_p=1-\gamma p\). For every \(\eta>0\) and all large k,
every \(y=c/2^k\in[k^{-10},k^{10}]\) with c prime to six has at
least
\[
              2^{k(h(p)-\gamma p-\eta)}                            \tag{3}
\]
different positive integer seeds of sizes
\(2^{d_p k+O_{p,\eta}(\log k)}\), each giving y in k steps.

Indeed take a fixed large block length d with \(r=pd\) integral.
By [PR 231, MULTIPLICITY, exact-clock assertion](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md),
at any ternary unit there are at least
\(2^{d(h(p)-\gamma p-\eta/2)}\) legal inverse blocks of cost d
and grade r ending in a unit. This is the assertion there at
\(a=1/p\), converting the logarithm to bits. Apply the construction
of [THRESHOLD §2](THRESHOLD.md), keeping all these choices.
For detail, fix an integer H at least one with \(C_w\le H(2^d-3^r)\) for all such blocks,
where \(F_w(v)=(3^r v+C_w)/2^d\). First remove
\(g=\lceil10\log k+\log(2H)\rceil\) outer zeros, so
\(2^g y\ge2H\). Undo \(m=\lfloor(k-g)/d\rfloor\) blocks, then
the remaining \(k-g-md\) inner zeros. Each inverse block satisfies
\[
      z'-H\ge (2^d/3^r)(z-H),\qquad z'\le (2^d/3^r)z .
\]
The final result is an integer since the odd prime denominators
clear by ternary integrality and the dyadic denominator is exhausted.
It lies between \(c/(2\cdot 3^{mr})\) and \(c/3^{mr}\).
At common grade the numerators of different words are distinct,
as in [GRID_BRIDGE](GRID_BRIDGE.md), so their seeds are distinct.
Multiplying the numbers of choices proves (3).

### Positive exponent

Suppose \(\rho>0\). Fix arbitrary constants \(C>0\) and
\(\lambda\in\mathbb R\). Include each integer j independently
with probability
\[
           p_j=\min(1,Cj^{\rho-1}(\log(2+j))^\lambda).
\]
Almost surely
\[
          \#(A\cap[1,X])\sim(C/\rho)X^\rho(\log X)^\lambda.         \tag{4}
\]
This follows by summing the means and applying the Bernoulli
concentration bound at all integer X, with summable errors at
any fixed relative tolerance.

For \(D>D_\rho^-\), choose p rational so that
\(D_\rho^-<d_p<\min(D,\mu)\). The list (3) consists of seeds
below \(2^{Dk}\) and each is chosen with probability at least
\(2^{-(1-\rho)d_p k-O_{p,\eta,C,\lambda}(\log k)}\).
Its expected number of chosen seeds grows exponentially for
sufficiently small \(\eta\), since
\[
           h(p)-\gamma p-(1-\rho)d_p=\rho d_p-J(d_p)>0.
\]
The miss probability is at most \(\exp(-2^{c'k})\) for some
\(c'>0\). This is summable over all k and all \(O(k^{10}2^k)\)
targets at each k. By countable intersection for rational D
and monotonicity, almost surely *every* \(D>D_\rho^-\) gives
eventual coverage of the entire unit grid on
\([k^{-10},k^{10}]\).

### Zero exponent

Take \(p=1/2\) in (3). By a diagonal choice of \(\eta\downarrow0\),
every target has a list of size at least \(2^{\mu k-o(k)}\)
in a common interval \([2^{\mu k-o(k)},2^{\mu k+o(k)}]\).
Indeed for each fixed loss use sufficiently large k that both
the list and size estimates hold within that loss in the exponent.
If the interval contains M integers and the shortest list has L
members, sample \(\lceil 3k M/L\rceil=2^{o(k)}\) integers uniformly
with replacement. Each miss probability is at most \(e^{-3k}\),
so a choice exists meeting all the lists. Take the union of
these choices over all sufficiently large k. The resulting infinite
set has counting function \(X^{o(1)}\) since only \(O(\log X)\)
of the intervals can reach below X. It gives the same eventual
coverage for every \(D>\mu\).

### Recovering the full constant

For \(0<D<D_\rho^-\), choose
\(t=\lfloor(D/D_\rho^- -\epsilon)k\rfloor\) with \(\epsilon>0\)
sufficiently small, and \(j=\lceil3\log k\rceil\).
Then for some fixed \(D'>D_\rho^-\), \(D't<Dk\) eventually.
In \(K_{k,k-t+j}(1)\), after the first j bits from the initial
grid the value has exact denominator \(2^t\), lies in
\([2^{-j},2^j]\subset[t^{-10},t^{10}]\) and has unit numerator,
except possibly for j zeros, as in THRESHOLD §3. The omitted
representations cost at most \(2^{k-j}\) outputs. All retained
intermediate values are covered from \(A\cap[1,2^{D't}]\) in t
steps. Thus DYADIC_CORES (3) gives the lower bound
\[
               (c_I+o(1))2^k/\sqrt{k-t+j}-2^{k-j}.
\]
Let \(\epsilon\downarrow0\). The critical divergence follows by
monotonicity from below. The exact description on the supercritical
side for \(D<1\) follows because a positive grade forces a ternary
unit, and grade zero gives values below I eventually.

## 3. Polynomial changes in the critical cutoff

Assume \(0<\rho<1\), write \(s=\log_3(\beta_\rho/(1-\beta_\rho))\)
and take \(V=2^{D_\rho^- k} k^v\), with an arbitrary fixed real v.
For any set with counting function \(O(X^\rho(\log X)^\lambda)\)
one has
\[
     (\rho+s)v+\lambda<1/2
       \quad\Longrightarrow\quad N_k(A\cap[1,V])\ll 2^k/\sqrt{\log k}.
\]
This is [THRESHOLD (2)](THRESHOLD.md) at
\(m=\rho v+\lambda\). For almost every set constructed in (4),
with the indicated \(\lambda\), one also has
\[
 \begin{array}{ll}
 (\rho+s)v+\lambda=1/2 :&
      \displaystyle\liminf_k 2^{-k}N_k(A\cap[1,V])>0,\\[3pt]
 (\rho+s)v+\lambda>1/2 :&
      \displaystyle\lim_k 2^{-k}N_k(A\cap[1,V])=|I|/3 .
 \end{array}
\]
To see this, use \(q=\lceil\log_3(b2^k/V)\rceil\) and
\(F=\binom kq\). The minimum selection probability through V
is of order \(V^{\rho-1}(\log V)^\lambda\) by eventual decrease.
Multiplying by \(F/3^q\) gives order
\(k^{(\rho+s)v+\lambda-1/2}\).
Thin to a common probability and apply the almost sure part of
[GRID_BRIDGE (1)](GRID_BRIDGE.md), including its dependence on
the conditional clock estimate in PR 231. At equality take
a sufficiently small constant positive intensity.
Intersect the almost sure conclusions for the single threshold
value and countably many v approaching it from above. This
gives the stated assertions simultaneously by monotonicity.

## 4. Which states of a single escaping orbit can contribute?

Take an ordinary shortcut orbit that escapes and let A be its
set of states. Write
\[
  \rho=\limsup_{X\to\infty}
        \frac{\log\#(A\cap[1,X])}{\log X}.
\]
Then \(\rho\le0.9366\) by the proposed two-block bound in
[DYNAMICS_TWOBLOCK](../occupation/DYNAMICS_TWOBLOCK.md). The earlier
occupation argument of [SIMPLE](../rotation/SIMPLE.md) gives
\(\rho\le h(1/\gamma)=0.9499555\ldots\) with an elementary proof.
Take \(I=[1,4)\). By the denominator rule, all reachable values
with exact denominator \(2^k\) arise by starting at an element
of A and taking k unrestricted steps. By [BRIDGES (1)](BRIDGES.md),
their count in I is \(\gg2^k k^{-1/2+\delta}\) for some absolute
\(\delta>0\).

For every fixed \(\epsilon>0\), a proportion tending to one of
these **distinct** outputs satisfy the following property.
**Every** representation from an integer state of A in k steps
uses a seed v in the interval
\[
             2^{(D_\rho^--\epsilon)k}
              \le v\le 2^{(D_\rho^++\epsilon)k}.                  \tag{5}
\]
At the largest allowed \(\rho\) the two exponents before
enlargement are \(0.0362554\ldots\) and \(0.9849299\ldots\).
For \(\rho=0\) they are both \(\mu\).

Indeed (2) bounds outputs with any seed below the strip by
\(O_\epsilon(2^k/\sqrt k)\), taking \(\epsilon\) small.
Above the strip group the seeds by
\(2^l\le v<2^{l+1}\), where \(l\le k+O(1)\) is necessary.
The output upper bound 4 forces grade \(q\le(k-l+2)/\gamma\).
The number of words per seed is at most
\(2^{k(1-J(\min(l/k,1)))+o(k)}\) by the binomial bound and
uniform continuity of h. There are at most \(2^{\rho l+o(k)}\)
seeds in the group. By (1) this gives an exponential saving
uniformly for \(l/k\ge D_\rho^++\epsilon/2\). Summing and
comparing with BRIDGES gives (5).

### A width in terms of the actual count when it is subexponential

For \(\rho=0\) set
\(L=\log(2+\#(A\cap[1,2^{k+2}]))+\log k=o(k)\).
Choose any integer \(n=o(k)\) with \(n/k^{1-2\delta}\to\infty\),
decreasing \(\delta\) to lie below \(1/2\) if needed.
The same conclusion holds with (5) replaced by
\[
       \mu k-C(\sqrt{kL}+n)
          \le \log v\le \mu k+C\sqrt{kL},                          \tag{6}
\]
for an absolute sufficiently large C. For the upper side a grade
at most \(k/2-(C\sqrt{kL}-2)/\gamma\) is necessary, so the fair
binomial tail even after summation over the seeds costs
\(O(2^k k^{-2})\).

For the lower side take \(d=\lceil C_1L\rceil\),
\(j=k-n-d\), and fixed H as in DYADIC_CORES §3 with exponent
\(1/2\) and factor \(\chi_{1/2,H}<1\).
On a fair word let \(Q_j\) be its first j grade and write
\[
               Z_j=3^{Q_j}2^{-j}v+B_j
\]
for the chronological state. The intercept has
\(\sup_j\mathbb E\sqrt{B_j}<\infty\) by the square-root
contraction for the slope and subadditivity.
If \(3^{Q_j}2^{-j}v>1\) for a seed below (6), then
\[
        \gamma(Q_j-j/2)>C(\sqrt{kL}+n)-\mu(n+d).
\]
Take \(C_1\) large first, then C large. The binomial tail after
summation over seeds again costs \(O(2^k k^{-2})\).
On the complementary event, the chance of staying above H
through the next d bits, including date j, is bounded in mean
by \(H^{-1/2}\chi_{1/2,H}^d\mathbb E\sqrt{1+B_j}\).
By the choice of \(C_1\) this costs \(O(2^k k^{-2})\) after
summation too. All other representations visit below H with at
least n bits left and together give \(O(2^k/\sqrt n)\) outputs
by DYADIC_CORES (3), (6). This is negligible against BRIDGES
by the choice of n.

These restrictions use a conjectural escape as a hypothesis.
The constructions of §§2–3 impose no parity relation between
different seeds. They show why an upper bound based solely on
seed counts and sizes would have difficulty reaching the escape
range. They do not construct an ordinary trajectory or rule out
an escape or nonstandard cycle.

# Where a root would approach the positive real axis

**Explore · PROPOSED.** Consider the same count as in
[Binary](../counts/Binary.md). Here ordinary complex zeros at
distance of order $1/t$ from 1 detect the obstruction. The first
version is elementary. A second version keeps a signed trit at
harmonic order and uses only (12) of Binary as an imported
estimate. The required exclusion of roots is **OPEN**.

## 1. A local zero test with no launch or endpoint filter

Use $T(2u)=u,T(2u+1)=3u+2$ on the positive integers.
Let $Q_t(x)$ count odd departures before date $t$. Form
$$
          P_t(z)=\sum_{x=1}^{2^t} \frac{z^{Q_t(x)}}{x^2}.
                                                                    \tag{Z1}
$$
For $t\ge1$ put $R_t=t\min_{P_t(z)=0}|z-1|$.
Then

* If all launches reach 1, $R_t\to\infty$.
* If any launch fails, $R_t$ is bounded as $t\to\infty$.
  More precisely all sufficiently large $t$ have a root
  $z=\exp(w/t)$ with
  $$
      |\Im w|<84,\qquad
      |\Re w|\le C+\frac{2\log M}{\delta},
      \quad \delta=\frac{\log2}{\log(10/3)}-\frac12 ,             \tag{Z2}
  $$
  for an absolute $C$ and the least failure $M$.
  Using $M>2^{34}$ from Binary §4, the same conclusion holds
  replacing 84 by 49 and $\delta$ by $0.13$.
  The bounds allow a different root at each date.

Thus even unboundedness of $R_t$ along a subsequence would
suffice. Equivalently one can test only the strip of angles
in (Z2) and ask whether the nearest root there has unbounded
scaled log radius $t|\log|z||$, assigning infinity if empty.

The same assertions hold for the **signed** polynomial
$$
   P_t^*(z)=\sum_{x=1}^{2^t}
       \left(\frac{3\mathbf1_{x\equiv2\pmod3}}x-\frac1{x+1}\right)
                                  z^{Q_t(x)} .                     \tag{Z3}
$$
This part is **SOURCE-QUALIFIED** by [PR 237, Progressions (1)][prog]
through (12) of Binary. The shift in the baseline leaves a
positive remainder in §4. The proof does not give the assertion
with the baseline $1/x$.

## 2. A zero bound from a gap

We use the following elementary lemma. Let $0<d\le b$, $A>0$,
and let $\mu$ be a finite nonzero positive measure on $[d,b]$.
The entire function
$$
                     G(w)=A+\int e^{uw}\,d\mu(u)
$$
has a zero with $|\Im w|\le2\pi/d$. Furthermore for any
$H>2\pi/d$ a zero can be chosen with
$$
       |\Im w|<H,\qquad |\Re w-r|\le C_{d,b,H},
       \qquad \int e^{ur}\,d\mu(u)=A.                            \tag{Z4}
$$
The real number $r$ exists uniquely and
$|r|\le |\log(A/\mu([d,b]))|/d$.

**Proof.** Normalize $A=1$. Suppose the strip $|\Im w|<H$
has no zeros, with $H>2\pi/d$. Fix $0<a<d$ sufficiently close
to d that $h=2\pi/a<H$. Let $L=\log G$ on the strip, real on
the real axis. On every strictly smaller closed strip
$L(x+iy)=O(e^{dx})$ as $x\to-\infty$ and
$L(x+iy)=O(1+x)$ as $x\to+\infty$. For the latter bound one
can divide $G(x+iy)$ by $G(x)$ and use that the tilted
probability on $\{0\}\cup[d,b]$ concentrates at the supremum
of its support. The quotient therefore tends to $e^{iby}$
uniformly for bounded y if b is the supremum, and one replaces
b by that supremum otherwise. Starting at $y=0$ this gives a
bounded continuous logarithm of the quotient on the vertical
segment for large x. The left bound follows directly from the
power series for $\log(1+v)$ near zero.

Integrate $e^{-aw}L(w)$ around rectangles between heights
0 and h, then let the vertical sides go to infinity. Since
$e^{-iah}=1$,
$$
     \int_{\mathbb R} e^{-ax}
               \left(\log G(x)-\log|G(x+ih)|\right)\,dx=0 .
$$
The integrand is nonnegative by the triangle inequality. Thus
there is equality everywhere, which forces $e^{iuh}=1$
for $\mu$ almost every u since the term 1 has argument zero.
This argument works for every a in an interval below d. Choosing
two with irrational ratio makes simultaneous equality impossible
at any positive u. This proves the existence assertion by taking
$H$ down to $2\pi/d$. To justify the closed bound, as
$x\to\pm\infty$ the same quotient argument rules out zeros
uniformly on bounded vertical segments.

For uniformity translate by r and divide by A. We now have
the term 1 and a probability measure on $[d,b]$. These measures
form a compact set for weak convergence and their transforms
converge locally uniformly under weak convergence. If no common
real bound in (Z4) existed, a limiting function would have no
zero in the open strip by Hurwitz's theorem, contradicting the
first part. This proves the lemma. The compactness argument does
not evaluate $C_{d,b,H}$.

## 3. Passage from finite polynomials to the gap

Put $u_t(x)=Q_t(x)/t-1/2$. Any sequence of dates tending to
infinity has a subsequence along which $u_t(x)$ converges for
every fixed x to some $u(x)$. If x succeeds, $u(x)=0$.
Otherwise every state is at least 3, so
$2^t\le x(10/3)^{Q_t(x)}$ and $\delta\le u(x)\le1/2$.
The improvement from the larger floor follows the same way.
Also $u(Tx)=u(x)$, by shifting one departure.

For (Z1) the functions
$$
               e^{-w/2}P_t(e^{w/t})
                    =\sum_{x=1}^{2^t}e^{w u_t(x)}/x^2
$$
converge along this subsequence locally uniformly on the
complex plane by summability. The limit is constant positive
under success. In case of failure it is $G(w)$ of §2, with
$A\ge1$ from the launch 1, $\mu([\delta,1/2])\ge1/M^2$,
and total mass less than 2. Thus $|r|\le(2\log M+\log2)/\delta$.
Here $2\pi/\delta<84$ and $2\pi/0.13<49$.

On compact sets with no zeros the finite transforms are
eventually zero free. At a limiting zero some finite zeros
approach it, by a small circle and Rouché's theorem. Using
(Z4) with H strictly between the relevant thresholds leaves
room to take this circle, increasing C by one if necessary.
Since the argument applies after taking a subsequence of any
sequence of dates, it gives (Z2) at **all** sufficiently large
dates. Conversely any bounded sequence of $t|z-1|$ gives bounded
$w=t\log z$ using the branch near 1, impossible for zeros in
the successful case. This proves §1 for (Z1).

## 4. Why the signed transform also has a positive limit

Write $v(x)$ for the coefficient in parentheses in (Z3).
By (12) and $v(x)=\chi(x)/x+1/(x(x+1))$, with
$\chi(x)=3\mathbf1_{x\equiv2\pmod3}-1$, we have
$$
 \sup_t\left|\sum_{X<x\le2^t}v(x) f(u_t(x))\right|
        \le \epsilon(X)\,\|f\|_\infty,\qquad\epsilon(X)\to0
$$
for bounded tests. Along the subsequence in §3 it follows that
for any continuous f on $[-1/2,1/2]$ the limit on all launches
is $W(f)=\sum_{x\ge1}v(x)f(u(x))$ in increasing order.
Indeed for a fixed finite interval pass to the limit first,
and difference the two tail bounds for uniform control.
The passage for $f(u)=e^{wu}$ is locally uniform in w.

We show $W(f)\ge0$ for every $f\ge0$. Set $g(x)=f(u(x))$,
so $g(Tx)=g(x)$. Use
$J(Y)=\sum_{x\le Y}g(x)/x$. The same change of variables
as in [PR 237, Current §3][current] gives for integer Y
$$
    2J(2Y)-J(Y)-J(3Y)
     =\sum_{y\le3Y}
       \left(\frac{6\mathbf1_{y\equiv2\pmod3}}{2y-1}-\frac1y\right)g(y).
$$
It holds with $O(\|g\|_\infty/Y)$ error for real $Y\ge1$.
The right side has a limit B since its weight differs from
$v(y)$ by $O(1/y^2)$. Averaging in $Y=e^u$, $0\le u\le U$,
gives
$$
     B=\lim_{U\to\infty}\log(4/3)\,J(e^U)/U\ge0.
$$
Indeed a fixed translation in u changes the integral of J by
that translation times $J(e^U)$ up to bounded error. Finally
change $y\equiv2\pmod3$ back to $x=(2y-1)/3$ in the absolutely
summable difference, obtaining
$$
 W(f)=B+\sum_{x\ge1}\left(
        \frac1{x(x+1)}-\frac{2\mathbf1_{x\ \mathrm{odd}}}{x(3x+1)}
                           \right)g(x).                           \tag{Z5}
$$
Each summand is nonnegative. Its coefficient exceeds
$1/(8x^2)$ for $x\ge3$.

Thus the limiting functional is a positive measure supported on
$\{0\}\cup[\delta,1/2]$. Its total mass is at most
$\log(4/3)+1<2$ by (Z5). The mass at zero is at least $1/6$
from $x=2$. Under failure the upper component has mass at least
$1/(8M^2)$ by taking f equal to one there and zero at zero.
The same proof as §3 now gives all the assertions for (Z3).

## 5. A false stronger shape hypothesis

A tempting way to force concentration in (Z1) is an all-date
log-concavity or even unimodality assertion for its positive
coefficient sequence. Already at $t=9$ there is a strict local
minimum at $k=6$, below both neighbors, following a drop from
$k=5$. The [exact finite check](check_zeros.py) also tests
the two changes of variables behind (Z5) on the full launch
set. It does not test a limiting zero bound.

A general positive polynomial of degree t can have zeros at
angles of order $1/t$, as shown by $1+z^t$. The missing step
is a **Collatz-specific** exclusion in one of these shrinking
regions. Local uniform convergence of transforms on the
nonpositive real axis alone would allow both limiting shapes.

[prog]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/PROGRESSIONS.md
[current]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/CURRENT.md

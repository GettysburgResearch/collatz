# Testing a moving set of primes without a radical conjecture

**Proposed written theorem.** We use the progression estimate in
[LINES (1)](LINES.md#1-a-uniform-bound-for-intervals-of-residues),
hence only classical finite Diophantine type for $\log_2 3$.
No December 11 preprint or Subspace Theorem is needed. The
pool of primes and the polynomial can be selected after seeing
the entire path. The same selections must be used for all
tested dates.

Let $2^{a_i}x_{i+1}=3x_i+1$ on N positive odd states all at
least s, with $N\ge s^\epsilon$ for fixed $\epsilon>0$.
Put $H=\log_2 s$ and fix $C>1$. We test $x_i\le Cs$.
Neither the number nor the sizes of larger states are restricted.
For a finite prime set S put
$$
       [n]_S=\prod_{\ell\in S}\ell^{v_\ell(n)}\quad(n\ne0),
                      \qquad [0]_S=+\infty .
$$

**Theorem.** For any fixed integer $d\ge1$ and $\delta>0$ there
are $\eta,\xi>0$ depending only on $C,\epsilon,d,\delta$ such that
for every set S of at most $H^{1+\eta}$ primes and every primitive
integer polynomial f of degree at most d,
$$
        \boxed{\displaystyle
        \#\{i:x_i\le Cs,\ [f(x_i)]_S\ge s^\delta\}
                                  \ll Ns^{-\xi}.}                  \tag{1}
$$
There is **no coefficient bound** and no squarefree assumption.
The primes themselves need not be small. In particular for any
integer z with $0<|z|\le 2^{H^{1+\eta}}$ the same bound holds
for $\gcd(z,f(x_i))\ge s^\delta$. On a primitive cycle of
minimum s the assertion holds with N the full period by
[the repeat bound in G26](../grid/SHORT_PERIODS.md#1-reduction-to-short-intervals-and-rotation-estimates).
There is no period or spread condition for this specialization.

## 1. Residues at one prime power

For $k\ge1$ the roots of f modulo $\ell^k$ occupy at most d
classes modulo $\ell^{\lceil k/d\rceil}$. Otherwise take integers
$u_0,\ldots,u_d$ representing different such classes and all
vanishing modulo $\ell^k$. In the Lagrange interpolation formula
$$
        f(U)=\sum_{j=0}^d f(u_j)
                  \prod_{i\ne j}\frac{U-u_i}{u_j-u_i}
$$
every denominator has $\ell$-order at most
$d(\lceil k/d\rceil-1)<k$. All coefficients on the right
are therefore divisible by $\ell$ in the local ring, contrary
to primitivity. For any integer $m>1$, the Chinese remainder
theorem thus covers the roots modulo m by at most
$d^{\omega(m)}$ progressions of common modulus
$$
          B=\prod_{\ell^k\parallel m}\ell^{\lceil k/d\rceil}
             \ \ge m^{1/d}.
$$
Here $\omega$ counts distinct prime factors.

## 2. Enumerate only up to the threshold

Every nonzero value in (1) has an S-supported divisor
$m=u\ell\ge s^\delta$ with $u<s^\delta$ and $\ell\in S$.
Multiply its available prime factors one at a time and stop
at the first crossing. This also covers zero when S is nonempty.
One may enlarge an empty S by one prime.

For any fixed $\tau\in(0,1)$ the number of candidate u is at most
$$
        s^{\delta\tau}\prod_{\ell\in S}(1-\ell^{-\tau})^{-1}
         \le s^{\delta\tau}\exp\big(O_\tau(|S|^{1-\tau})\big).
$$
Indeed the logarithm of the product is bounded by a constant
times the sum of $\ell^{-\tau}$, which is largest at the smallest
available primes. Choose $\kappa=\min(1/2,\delta/(2d))$
and let $\xi_0>0$ be the exponent of LINES (1) at this $\kappa$.
Choose $\delta\tau<\xi_0/4$, then choose $\eta>0$ so that
$(1+\eta)(1-\tau)<1$. There are $s^{\delta\tau+o(1)}$ or fewer
candidates for m, including the possible final prime.
Also $\omega(m)\le1+\omega(u)=O_\delta(H/\log H)$ since an
integer with r distinct prime factors is at least $r!$.
Thus each candidate costs $s^{o(1)}$ progressions, even
if the final prime is arbitrarily large. Section 1 gives
$B\ge s^{\delta/d}$. Each progression costs $O(Ns^{-\xi_0})$
hits by LINES, proving (1) with $\xi=\xi_0/2$.

## 3. Consequences with the choices made in either order

* At all but $O(Ns^{-\xi})$ tested dates, the state itself
  has product **with multiplicities** greater than $s^{1-\delta}$
  outside S. One can include all primes up to $H^{1+\eta}$.
  This does not bound the repeated factors outside S.
* Choose any fixed number of other tested states, or even
  $O(H^{\eta/2})$ of them. Use all their prime factors as S.
  The same estimate holds for how many further tested states
  share S-part at least $s^\delta$. This is a single bound
  after fixing the selected group.
* If a positive fraction of all dates are tested, one can
  successively select $\lfloor H^{\eta/2}\rfloor$ tested states
  so that each has a prime absent from every preceding choice.
  Indeed apply the preceding assertion at each stage with
  $\delta=1/2$ and choose any surviving date. The resulting
  states are multiplicatively independent by reading an alleged
  relation backwards. One may also avoid any prescribed fixed
  finite set of primes. Multiplicative independence of this
  chosen set does not assert independence at prescribed shifts.
* If $x_i,y_j$ are two paths with the same floor and length
  hypothesis, for **each** tested i only $O(N_y s^{-\xi})$
  tested j satisfy $\gcd(x_i,y_j)\ge s^\delta$, where $N_y$ is
  the length of the second path. This compares all partners of
  one point. The [synchronized estimate](INTERSECTIONS.md) treats
  a different question, with only one partner prescribed for
  each successive point and a possibly exceptional shift.

## 4. Larger test range

Take $\kappa=\min(1/2,\delta/(2d))$. In (1) we may test
$x_i\le s^{1+\kappa/2}$, possibly reducing $\eta,\xi$.
Use the enlarged range of [LINES §5](LINES.md) for the
progressions in §2, since each has $B\ge s^{\delta/d}\ge
s^\kappa$. Choose $\xi_0$ from that estimate before choosing
$\tau,\eta$ in §2. The counting argument is unchanged.
For §3 one can use a common smaller range and exponents for
the finitely many thresholds involved. Each selected state
still has $O(H)$ prime factors.

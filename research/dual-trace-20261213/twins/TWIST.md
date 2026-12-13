# A minor-arc estimate for additive twists of polynomial twins

**Proposed written theorem, source-qualified.** We use two
ingredients in [Lichtman, *A short proof of the twin prime and
Goldbach conjectures over finite polynomial rings*](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf):
the comparison just before the final averaging in §2, and the
punctured-line estimate in §4 together with the derivative
count in §5. We do not assume a twisted twin estimate.
[The application](EXTRACTION.md) reads quadratic functions of
the coefficient address alongside an entire ordinary Collatz
future.

Let $q$ be a fixed power of an odd prime p. Write $V_s$ for the
polynomials in T of degree below s over $\mathbb F_q$ and $M_s$
for monics of degree s. Fix a nontrivial additive character
$\psi$ of $\mathbb F_q$. For a linear functional $\alpha$ on
$V_n$ over $\mathbb F_q$, write
$$
 r_n(\alpha)=\min\{r:0\le r\le n,\,
   \exists\,0\ne R\in V_{r+1},\
               \alpha(RV_{n-r})=0\}.                               \tag{1}
$$
Thus annihilators may have degree **less** than the displayed
index. This convention retains conditions at infinity.
Every complex additive character on $V_n$ is $\psi\circ\alpha$
for a unique such functional.

**Theorem.** Suppose
$$
 0<\rho\le 1/4,\qquad \log_2 q\ge180/\rho,\qquad
                      \sqrt q>1200 e p .
$$
There is $\epsilon>0$ depending only on $q,\rho$ such that,
uniformly for $0\ne h\in V_n$ and $r_n(\alpha)\ge\rho n$,
$$
 \left|\frac1{q^n}\sum_{F\in M_n}
             \Lambda(F)\Lambda(F+h)\psi(\alpha(F-T^n))\right|
                 \ll_{q,\rho} q^{-\epsilon n}.                     \tag{2}
$$
Here $\Lambda$ is the polynomial von Mangoldt function.
The same holds for $w(F)=n\mathbf1_{\{F\ {\rm irreducible}\}}$
in both places by bounding the proper prime powers directly.
We make no assertion that the field-size restriction is optimal.
For example $q=3^{512}$ works with $\rho=1/4$.

The two changes to the untwisted calculation are as follows.
On short divisors we find, **separately on most progressions**,
a squarefree auxiliary modulus for the restricted character.
On long divisors we take a difference on the derivative fiber.
The character disappears there, at the cost of doubling the
punctures.

## 1. Ranks and restrictions

For $0\le i<n$, the bilinear form
$$
             (A,B)\longmapsto\alpha(AB),\qquad
                       V_{i+1}\times V_{n-i}
$$
has rank at least $\min(i+1,n-i,r_n(\alpha))$.
Indeed write $h_i$ for the rank. We have $h_i=h_{n-1-i}$
by symmetry. Before the first kernel the rank is $i+1$.
Once the left kernel is nonzero it grows by at least one
dimension each step, since the next kernel contains that
space and its multiple by T, which raises the maximum degree.
Thus the ranks never increase thereafter, proving the bound
by symmetry. In particular a middle matrix has rank
$r_n(\alpha)$: if $r_n<n$ its first deficient matrix has
rank at most $r_n$, and $r_n\le\lceil n/2\rceil$ by dimensions.

Set
$$
 J=\lfloor101n/200\rfloor,\quad
 s=\lfloor\rho n/3\rfloor,\quad
 l=\lfloor\rho n/12\rfloor,\quad b=\lfloor\rho n/5\rfloor.
$$
All estimates below are for n sufficiently large. For
$1\le j\le J$ set $D=n-j$. For $C\in M_j$ put
$\beta(B)=\alpha(CB)$ on $V_D$.
Except on a proportion $O_q(q^{2s-\rho n+O(1)})$ of C one has
$$
                             r_D(\beta)>s.                           \tag{3}
$$
In fact if $j+s<\rho n$ there is no exception. Otherwise,
for each fixed $0\ne H\in V_{s+1}$ consider the functional
$\alpha_H(A)=\alpha(H A)$ on $V_{n-s}$. It has index at least
$\rho n-s$ by multiplication of annihilators. Hence
$\alpha_H(CV_{D-s})=0$ costs at least $\rho n-s$ independent
linear conditions on $C\in V_{j+1}$ by the rank bound,
using $D-s\ge\rho n$. Restricting to monics costs at most a
factor q. Sum over H. An annihilator of smaller index also
works at index s.

## 2. A squarefree modulus depending on C

Suppose (3) holds. Put $t=D-l$. We claim that some $G\in M_t$
is squarefree, coprime to C and satisfies
$$
                         \beta(G V_l)=0.                            \tag{4}
$$
Choose G uniformly in $M_t$ subject to (4). For any monic d of
degree $a\le b$,
$$
                              \Pr(d\mid G)=q^{-a}.                  \tag{5}
$$
Indeed after imposing divisibility write $G=d B$, $B\in M_{t-a}$.
The l conditions on the free coefficients of B have full rank.
Any dependence would give $0\ne U\in V_l$ with
$\beta(d U V_{t-a})=0$, an annihilator at index $l+a\le s$.
Taking $d=1$ also verifies consistency and the denominator count.
For arbitrary d the probability is at most $q^{l-a}$ by dropping
the conditions, and it is zero for $a>t$.

Use inclusion-exclusion with $P\mid G$ for $P\mid C$, and
$P^2\mid G$ for all other irreducibles. Its formal main term is
$$
      \prod_{P\mid C}(1-|P|^{-1})\prod_{P\nmid C}(1-|P|^{-2})
                           \ge q^{-o(n)}
$$
uniformly since $\omega(C)=o(n)$ by counting low degree primes.
Here $|P|=q^{\deg P}$. A product d of the forbidden powers
of degree a has at most $2^{\omega(C)}O_q(q^{a/2})$
possibilities, by first choosing the part from C and then the
square root of the remainder. The two tails beyond b together
cost $O_q(q^{l-b/2+o(n)})$, exponentially small. Equation (5)
handles the rest. This proves the claim.

The restriction of $\beta$ to $V_D$ now factors modulo G by
division with remainder. Let L be its primitive squarefree
conductor, i.e. the product of factors of G at which the
induced additive character is nontrivial. Then $\deg L>s$
by (3), since a character trivial on the multiples of L has
its linear functional zero there by $\mathbb F_q$-linearity.
Averaging such a character, or any translate of it, over
unit residues modulo G has absolute value
$$
                         1/\varphi(L)\le q^{-s+o(n)}.              \tag{6}
$$
This follows one prime at a time, since a nontrivial character
sums to $-1$ on the nonzero elements.

## 3. Short divisors

As in Lichtman §1 write $F=CB$ and expand
$\Lambda(F)=-\sum_{C\mid F}\mu(C)\deg C$. In a contributing
term $(F,h)=1$ since any common prime of F and $F+h$ with
both von Mangoldt weights nonzero would force $h=0$.
Impose this coprimality before expanding. For $j=\deg C\le J$
retain $(C,h)=1$ and drop $(B,h)=1$ at a cost at most n
in the inner weighted B sum for each C, by counting prime
powers dividing a power of h as in Lichtman §1.
The exceptional C of §1 above are negligible even by the
trivial bound $n q^D$ on that sum.

For any remaining C contributing to the sum it is squarefree.
Use (4). On each class of $B\bmod G$ the phase is constant,
and $N=CB+h$ runs over one progression modulo $C G$ with
$n-\deg(C G)=l$. The residue modulo C is a unit. Removing
N nonunit modulo G over all classes costs at most $\deg G$
in the weighted sum. For unit classes the comparison in
[Lichtman §2, pole argument](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
gives the common mean over unit classes modulo $C G$ with
absolute error at most
$$
                         n\,2^{l+5n+2} q^{(l+1)/2}.
$$
We use the explicit estimate **before** inserting his lower
bound on the dimension D. The root comparison, Betti estimate
and comparison with the average there use only a squarefree
modulus of degree below n and its positive complementary
dimension. We have used l for that dimension here.

Multiplication by C permutes residues modulo G. The mean
term after summing the phases over the allowed classes is at
most $q^n/\varphi(C)$ times (6). This is
$q^{D-s+o(n)}$. Summing the errors over all $q^t$ classes
costs at most
$$
                  q^{D-l/2+6n/\log_2 q+o(n)}
                        \le q^{D-\rho n/120+o(n)}.
$$
Thus the entire short range gives a power saving even after
summing C and the degrees with absolute values.

## 4. Long divisors with the extra character

Here the argument works for **every** additive character.
We recall the reduction to the precise fiber sums to specify
where the twist enters. Retain $(CB,h)=1$ and expand the
second von Mangoldt function as well. Split each divisor of
$N=CB+h$ at $n/2$, writing $N=Q Z$ with $k=\deg Q\le n/2$
the short member and using either $\mu(Q)$ or $\mu(Z)$.
For $j>J$ fix B and Q. We have $(Q,B)=(Q,h)=(B,h)=1$
on these terms. With $u=-h/B\bmod Q$, $\deg u<k$ (take
zero for $Q=1$), set
$$
 C=u+QW,\quad Z=(h+Bu)/Q+BW,\quad W\in M_d,\quad d=j-k>n/200 .
$$
The original phase in W is a constant times an additive
character on its free coefficients.

Use the derivative decomposition of Lichtman §§4–5. Namely
write $W=r+v^p$ for one monic representative per derivative
and $v\in V_t$, $t=\lceil d/p\rceil$. The surviving weight
$\mathbf1_{(C,h)=1}\mu(C)$, with or without the extra
$\mu(Z)$, has the form
$$
                   \varepsilon\prod_P u_P(v\bmod P).
$$
The phase on v is again a constant times an additive character
since p-th power is additive. The following particulars of the
decomposition are used.

* Each local factor is zero at its punctures, elsewhere a
  product of quadratic characters at **at most two** of those
  points. There are at most three punctures per P, of total
  degree $M<3n$. The scalar has modulus one on the nonzero
  fibers. Zero fibers may be discarded.
* There is a squarefree $A=A(r')$ such that for every $P\mid A$
  the set of points with odd character multiplicity is nonempty.
  Specifically take $P\nmid Qh$ of odd valuation in
  $Q^2r'+Qu'-Q'u$. Its character cannot be cancelled by the
  second factor, since their zeros would then coincide away
  from $Qh$ and B, contradicting $Q Z-B C=h$. At $P\mid B$
  the second factor supplies no variable zero.
* The count in Lichtman §5 yields
  $\sum_{r'}q^{-\deg A(r')}\le q^{d/2+o(n)}$ over nonzero
  fibers, uniformly in B and Q. In that argument the possible
  square part is determined up to signs modulo each prime
  power of Q and has degree at most $\deg Q+d/2$.
  In particular $\deg A<d/12$ costs at most $q^{7d/12+o(n)}$
  fibers, against $q^{d-t}$ total. Since $p\ge3$ these fibers
  give an exponential saving by the trivial bound.

For a remaining fiber put $u(v)=\prod_P u_P(v\bmod P)$.
For any additive character $\lambda$ on $V_t$, differencing gives
$$
        |\mathbb E_v u(v)\lambda(v)|^2\le
            \mathbb E_{s\in V_t} |\mathbb E_v u(v+s)u(v)|.         \tag{7}
$$
The product weight at each shift has at most twice the punctures,
including coincident points only once. Thus its total degree
divided by t is less than $1200p$.
[Lichtman, Lemma 3](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
replaces the inner mean by the product of complete local means
with error $O_q(q^{-\epsilon_1 t})$, $\epsilon_1>0$.

At $P\mid A$ with $P\nmid s$, the nonempty set of odd
multiplicities of size at most two cannot be invariant under
translation by s in the residue field. A nontrivial orbit of
this translation has length $p\ge3$. Thus the two translates
have nonempty symmetric difference. The usual Weil bound for
quadratic character sums of squarefree polynomials of degree
at most four bounds the complete mean by $O(|P|^{-1/2})$,
allowing removal of up to six punctures. Elsewhere use 1.
For $s\ne0$ the shifts having
$\deg\gcd(A,s)>\deg A /2$ have probability at most
$2^{\omega(A)} q^{-\deg A/2}$ by a union bound on the divisors
of A of degree below t. Charge $s=0$ separately at $q^{-t}$.
The product on the other shifts is at most
$q^{-\deg A/4+o(n)}$ by the same divisor estimate as in §2.
This proves exponential cancellation in (7) uniformly on
the retained fibers.

Since t and d are both at least a fixed positive fraction of n
for fixed p, undoing the normalization bounds each W sum by
$O_q(q^{d-\epsilon_2 n})$ for some $\epsilon_2>0$.
There are at most $q^{n-d}$ choices of B and Q per degree pair,
with at most polynomial costs from the degrees and weights.
This completes (2).

## Scope

The short-divisor comparison and the untwisted punctured-line
estimate are imported written results. The auxiliary modulus,
rank restriction and additive-character differencing here are
additional arguments. The bound says nothing by itself about
characters of index $o(n)$, about general polynomial phase
twists, or about three prime translates with prescribed shifts.

[check_twist.py](check_twist.py) checks all 9,840 Hankel
profiles through length eight over the field of three elements,
1,944 conditional divisibility counts, and the nine exact
second-moment identities of EXTRACTION (5) on the degree-seven
primes over that field. These are small algebra checks. The
field is outside the range of the asymptotic comparison.

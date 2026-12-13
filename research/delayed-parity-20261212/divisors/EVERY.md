# Bounded prime gaps in every polynomially likely terminal event

**PROPOSED written theorem.** Use the shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$, $Q_n$ odd departures in
the first n steps. Let $N=2^L$, $1\le A\le C N$,
$I=[A,A+N)$ in positive integers, and
$$
      n\ge J_*=\left\lfloor
        \frac{L-40\sqrt L\log_2 L}{1-(\log_2 3)/2}\right\rfloor.
$$
Take **any** set E of starts in I defined by a test of
the pair $(Q_n(x),T^n x)$ and having $|E|\ge N L^{-D}$,
with $C,D>0$ fixed. Then

1. There are $\gg_{C,D}|E|/L^{50}$ integers x for which
   $[x,x+246]$ contains at least two primes and **every**
   integer within
   $$
                     \exp(c\sqrt{L/\log L})
   $$
   of x belongs to E, for some $c=c(C,D)>0$.
   In fact all these neighboring starts have identical
   state and odd count at date $\lceil L/\log L\rceil$.
   In particular we can take two consecutive primes.
2. For any fixed m one can instead require at least
   $m+1$ primes in a span $D_m\le\exp((4+o(1))m)$ as
   $m\to\infty$, replacing 50 by a fixed $k_m$ and
   allowing constants to depend on m.
3. The prime count in E is
   $$
              \frac{|E|}{\log N}
                  (1+O_{C,D,\epsilon}(L^{-1/8+\epsilon})).
   $$
   This improves the exponent in [PRIMES](PRIMES.md)
   for bounded $A/N$. Its conditional conclusion in
   total variation improves at the same rate.

Here $\log$ without a base is natural. All choices of
terminal data may depend on L, with no upper bound on n.
In particular the first two claims hold on the first-hit
sets of [HITS](HITS.md), with fixed $B,C_1>0$,
$y\le t^B$ prime to 3 and $|j-t/2|\le C_1\sqrt{t\log t}$,
including or omitting strictness and using $L\asymp t$.
The earlier [CLUSTERS](CLUSTERS.md) gives a larger
neighborhood at fixed y on central grades.

This uses the same prime-cluster test as CLUSTERS, hence
[SHARP](../primes/SHARP.md) with its arithmetic inputs
and integer certificate. We use the longer-wavelength
calculation [STRIP](STRIP.md), the fluctuating upper
bound [MAJORANT](MAJORANT.md), the short-interval
input [SHORTBV](SHORTBV.md) and the dynamical inputs
of [SPARSE](SPARSE.md) and [PREFIX](PREFIX.md), each
including its dependencies. The whole neighborhood uses
the mixed family estimate of PR 222 cited in
[TRANSFER §4](../primes/TRANSFER.md). If one needs only
the fixed span of the cluster, individual shifted fusion
bounds suffice. This is a conditional sampling law in
the sense of testing an event E. No such event of
delayed parity is proved likely here.

## 1. Relative transfer with a rate

First take $A\asymp N$, and write
$\ell=\log N$, $H=\lfloor\exp(L^{3/4})\rfloor$.
Use any of the weights w of
[MAYNARD (5)](MAYNARD.md), or $\Lambda'$ alone,
where $\Lambda'(x)$ is $\log x$ on primes and zero otherwise.
We claim for every $F(x)=G(Q_n(x),T^n x)$ with $0\le G\le1$
and $\rho=\mathbb E_{x\in I}F(x)\ge L^{-D}$,
$$
 \boxed{\displaystyle
    \mathbb E_I Fw=\rho\big(\mathbb E_I w+
                            O_\epsilon(L^{-1/8+\epsilon})\big).}   \tag{1}
$$
Here and below constants may depend on the comparison
constants, D and all fixed sieve data.
The weight $|w|$ is bounded by a majorant V from
MAJORANT. For the weights with a tested prime use
$2|AB_i|\le A^2+B_i^2$ in the notation of MAYNARD §2
and insert a smooth divisor factor equal to one on that
prime coordinate as there. Likewise for $\Lambda'$ alone
use one smooth factor of value one on primes and multiply
the square by a constant times $\ell$. These bounds hold
on a slightly larger interval as well.

Fix $0<\epsilon<1/24$ and take
$l=\lfloor L^{1-\epsilon}\rfloor$.
Let W be w averaged over H backward shifts, cyclically
on I. Then
$$
               |\mathbb E_I F(w-W)|
                     \ll \rho L^{-1/8+\epsilon/2}.                \tag{2}
$$
Indeed compare the values of F at x and $x+v$ for
$0<v<H$. A change requires failure of fusion in grade
and state by l, a binary class event of unweighted
probability $O(\sqrt{\log(2H)/l})$ by SPARSE (3).
Charge the change to $F(x)+F(x+v)$, using MAJORANT (6)
on the two starts with weights $V(x)$ and $V(z-v)$
respectively, with $z=x+v$. This gives (2). The wrapped
ends cost $N^{-1+o(1)}$ by the elementary divisor bound
on the original smooth weights.

Take sufficiently small fixed $b>0$ and average W again
over $\lfloor N^{1-6b}\rfloor$ backward shifts, giving
$W'$. Then
$$
 \|\widehat{W-W'}\|_\infty\ll\exp(-c_0 L^{3/4}),
                  \qquad
        \|W'-\mathbb E_I w\|_1\ll_B L^{-B}\quad(B>0).             \tag{3}
$$
The first estimate follows by [STRIP (1)](STRIP.md) on
$N^{-1+4b}\le|\beta|\le\exp(-L^{3/4}/2)$.
Use the same averaging multiplier bounds as [PRIMES (5)](PRIMES.md)
at the two ends of the frequency range, and
$\mathbb E_I |w|\ll1$ by the mean of the majorant.
For the second use the short-interval calculation of
MAYNARD §2, comparing to the actual arithmetic mean.
Specifically each progression in the untested square
has the same density up to rounding, with the total
number of terms bounded by a fixed power below one.
For the prime terms the same main densities
$1/\varphi(d)$ work with errors summing to $O_B(L^{-B})$
at every B after normalization by the interval length.
This follows by SHORTBV (1) with $\eta=8b$, choosing b
small enough for the strict support slack, since the
coefficient sum per modulus is bounded by a fixed
power of $\ell$ times a fixed power of divisor count.
Partition I into complete short intervals to compare
with $\mathbb E_I w$, using $N^{o(1)}$ for the
supremum of $|w|$ on the remainder. This bound absorbs
the omitted wrap regions as well. This proves (3) and
also gives $\|W'\|_\infty\ll1$ away from the wrap.
For a uniform bound everywhere one may use the first
condition of MAYNARD §1 on intervals of length $N^\lambda$
for any fixed $0<\lambda<1-6b$ small, which holds by
[LOCAL (1)](../primes/LOCAL.md) or the elementary prime
upper bound. Cover a wrapped interval by complete
smaller intervals with at most two extra ones.

The crucial substitute for a supremum bound on W is
$$
        |W|\le C_0+Z,\qquad
                Z\ge0,\qquad \|Z\|_1\ll\exp(-c_2 L^{3/4}).       \tag{4}
$$
Indeed by nonnegativity on all integers of V one has
$|W(x)|\le V_H(x)+V_H(x+N)$, using the **noncyclic**
averages of MAJORANT. Use its (3) for each of them,
followed by Cauchy.

Apply SPARSE to $f=\sqrt F$ with exponent $\epsilon/2$
and error $\delta=L^{-1/4+2\epsilon}$. Its projection
P to the list of size M satisfies
$$
 \log M\ll L^{3/4-3\epsilon/2},\quad
 \|F-|P|^2\|_1\le2\rho\sqrt\delta,\qquad
 \|P\|_\infty^2\le \sum_h|\widehat{|P|^2}(h)|\le M\rho .
$$
These are normalized spatial norms and Fourier
coefficients as in [SIEVE (2)](SIEVE.md).
Consequently
$$
 \big|\mathbb E_I(W-W')F\big|
   \ll \rho\sqrt\delta+(1+M\rho)\|Z\|_1+
                         M\rho\exp(-c_0 L^{3/4})
   \ll \rho L^{-1/8+\epsilon}.
$$
Use (4) on the approximation error and (3) on the
projected square. The second bound in (3) and (2)
complete (1).

## 2. From means to counts

For the prime count take $w=\Lambda'$, $F=\mathbf1_E$.
The ordinary mean is one up to arbitrary inverse powers
of L by SHORTBV (1) at modulus one and the division
into intervals used in §1. Replace $\log x$ by $\log N$
with relative error $O(1/L)$ since $A\asymp N$.

For the cluster take $w_0,\ldots,w_k$ as in MAYNARD (5)
at the same scale N and $F=\mathbf1_E$. Their ordinary
means on I agree up to $o(1)$ with those on $[N,2N)$
by the comparison in §1. Use the same strict variational
inequality as in CLUSTERS §1. By (1) the limiting
positive margin over the arithmetic means gives
$$
       \mathbb E_I Fw_0
                  \left(\sum_i\mathbf1_{x+h_i\text{ prime}}-m\right)
                                  \gg \rho .                     \tag{5}
$$
Here $\mathbb E_I$ acts on the whole product. As in
CLUSTERS §1, the prime terms in the smooth auxiliary test
are lower bounds using $A^2\ge2A B_i-B_i^2$.
Replacing the log ratio on primes by one has cost
$O(\rho/\ell)$, using MAJORANT (6) with the entire
binary space on the absolute majorants.

Now put $l=\lfloor L/\log L\rfloor$. Simultaneous
agreement in grade and state by date l of all translates
within $\lfloor\exp(c\sqrt{L/\log L})\rfloor$ fails on a
fraction $O(c)+o(1)$ of the classes modulo $2^l$ by the
mixed family estimate as in CLUSTERS §1. By the last
variant of MAJORANT (6) with shift zero the cost of
discarding this failure in (5) is
$O(\rho(\sqrt c+o(1)))$. Choose c sufficiently small
and discard also the negligible end neighborhoods.
All those translates of any remaining start agree on
the terminal event. Moreover
$\mathbb E_I F w_0^2\ll\rho\ell^k$ by the fourth
power variant of (1) in MAJORANT followed by (6)
there, since $w_0^2$ costs an additional $\ell^k$.
Cauchy on the positive summands in (5) gives the
count claimed, first with $k=50$, $m=1$, then for
the general choices in CLUSTERS.

## 3. Ends and first visits

For $A\le C N$ with no lower comparison divide I into
power-of-two intervals with left endpoint at least their
length, bisecting the leftmost interval while needed.
Discard the last remainder if its length drops below
$\sqrt N$. Each retained interval of length $2^{L'}$
has left endpoint at most $\max(C,2)2^{L'}$ and
$L/2\le L'\le L$. Its threshold $J_*(L')$ is at most
$J_*(L)$ by eventual monotonicity. Discard pieces where
E has density less than $(L')^{-D-4}$, at total cost
$O_D(N L^{-D-4})$ starts. For the prime count trim
also pieces of length below $NL^{-D-5}$, whose total
length is $O(NL^{-D-5})$ by the bisection. The others
have $\log(2^{L'})=\log N+O_D(\log L)$. Apply §2
on each and sum, reducing c uniformly in the neighborhood
claim because $L'\ge L/2$. Once fused the translates
remain fused through date $\lceil L/\log L\rceil$.
This proves all three statements. The conditional prime
conclusion follows as at the end of PRIMES §4.

Finally in HITS the exact first-visit and strict
conditions, when required, are relaxed by dropping
checks through $J_*$. This costs $O_B(NL^{-B})$
for every fixed B, so discard these exceptional **centers**
from the count and keep the full power-log lower bound.
All the retained centers are at least $\sqrt N$, and
their whole neighborhoods stay above the target
$y\le t^B$ through $\lceil L/\log L\rceil$ by halving
alone. Strict checks at these early dates are automatic
given the final grade, since the final score is
$t/20+O(\sqrt{t\log t})$ and $t\asymp L$. Thereafter
the common state and count give the same checks on
every arm. This proves the stated application.

# When can the lift and the prefix both be recovered?

**PROPOSED written theorem.** Continue [DECODE](DECODE.md) with
$Y_k=R-Z\bmod 3^k$ on the real circle of circumference $3^k$,
$J=\lfloor R\rfloor$ and the first b outermost bits $W_b$ of
the affine series. Let $e(k,b)$ be the least probability of error
of any estimator of $(J,W_b)$ from $Y_k$. Use the empty word
when $b=0$. Then for $k\ge1$, $b\ge0$,
$$
 \boxed{\displaystyle
       c\min\!\left(1,\frac{b+1}{k}\right)
        \ \le\ e(k,b)\ \le\ C\,\frac{b+\log(2k)}k .}             \tag{1}
$$
In particular the probability of error tends to zero exactly
for $b=o(k)$. The lower bound includes the case of estimating
**only the integer lift**.

The upper bound is from DECODE with its entropy inputs.
The lower bound uses only [PR 229, DENSITY (1)][F] and the
counted-pair estimate [PR 231, PAIR][P]. With those same two
inputs we obtain upper and lower bounds of the same order for
a second moment of ambiguous representations, in (3) below.

## 1. Densities and the cross term

Put $V=\mathbb R\times\mathbb Z_3$ with Lebesgue times ternary
Haar measure. Let $g_k$ be the density on V after adding
independent ternary Haar noise in $3^k\mathbb Z_3$ to $(R,Z)$.
We use the circle $Y_k$ with Haar probability. Its density
$D_k$ is obtained by summing $g_k$ over all diagonal integer
translates. In coordinates $Y_k=3^k s\bmod 3^k$, $0\le s<1$,
these have representatives
$$
                    (y+3^k s,y),\qquad y\in\mathbb Z .
$$
The integer y specifies the lift since $J=y+\lfloor 3^k s\rfloor$.
Let $D_{k,b;i}(s)$ be the part of $D_k(s)$ with label
$i=(J,W_b)$. We use $0\le b\le k$ in the density calculation.
Write
$$
 \mathcal C_{k,b}=\int_0^1\sum_{i\ne j}
                     D_{k,b;i}(s)D_{k,b;j}(s)\,ds .              \tag{2}
$$
The inner sum counts ordered pairs. For example
$$
 \mathcal C_{k,0}=\sum_{j\in\mathbb Z\setminus\{0\}}
                \int_V g_k(v)g_k(v+(j,j))\,dv .
$$
For an absolute $\delta>0$ and all large N, uniformly in
$0\le b\le\delta N$, we have
$$
       \boxed{\displaystyle
           \sum_{k=\max(1,b)}^N \mathcal C_{k,b}
                             \asymp (b+1)\sqrt N .}               \tag{3}
$$
The lift calculation sums over **all** nonzero integer translations.
For comparison, [PR 237, CORNER (1)][A] gives the total square
integral at depth k of order $\sqrt k$. Its two leading constants
on the double cover agree on the even and odd frequencies.

## 2. Two dates in the same integral

For $k\ge1$ write $f$ for the stationary real density,
zero on nonpositive arguments. For signed integer p let $T$
be the shortcut map with parity in $\{0,1\}$, $q_t(p)$ the
number of odd departures in t steps. Then
$$
 g_k(y+3^k s,y)
   =\sum_{t\ge k}
      \sum_{\substack{p\in\mathbb Z\ {\rm odd}\\
                      q_t(p)=k,\ T^tp=y}} f(p+2^t s).             \tag{4}
$$
The first b bits of each summand are its last b chronological
parities in reverse. To see this expand through the kth one
from outside, stopping there. A word of length t in chronological
order has first bit one, grade k, affine map
$(3^k x+C_w)/2^t$ and probability $2^{-t}$. Its ternary
condition is $2^t y\equiv C_w\bmod3^k$. The real inverse
argument is $p+2^t s$ with $p=(2^t y-C_w)/3^k$. The real
Jacobian cancels the word probability and the trit density
factor. A binary parity error on starting at p would introduce
a negative binary valuation, decreasing further at each step
and contradicting the final integer. Thus every such word
gives exactly the prescribed p and conversely. This is the
signed lift calculation as in [PR 237, SIGNED §3][S].

For $h\ge0$ put
$$
              B_h(d)=\int_{\mathbb R} f(v)f(2^h v+d)\,dv
                    \qquad (d\in\mathbb Z).
$$
By DENSITY, uniformly in h and d,
$$
 \begin{split}
 B_h(d)&\ll 2^{-h}(1+2^{-h}|d|)^{-2},\\
 B_h(d)&\gg 2^{-h}\qquad(-2^h\le d\le-2^{h-1}).                  \tag{5}
 \end{split}
$$
For the upper bound use boundedness of f and integrate the
second factor, using $v\ge2^{-h}|d|$ when d is negative.
For $d>2^h$ bound the second factor and integrate the first.
For the lower bound use $1/2\le2^h v+d\le1$.

Expand (2) by (4) for dates t and $t+h$ with $h\ge0$.
Write the second start as $2^h p+d$ and let
$$
          j=q_h(d),\qquad c=T^h d,\qquad
          X=p,\qquad Y=3^j p+c .
$$
Then $T^h(2^h p+d)=Y$ by the parity dictionary. The two later
grades at common date t are
$$
                   I_t=q_t(X),\qquad J_t=j+q_t(Y).
$$
Here $J_t$ denotes a grade and J without subscript the lift.
The contribution of these two fixed dates to (2) is exactly
$$
  \sum_d B_h(d)\Pr\{p,\ 2^h p+d\ {\rm odd},\ I_t=J_t=k,\
                       \text{different labels at date }t\}.      \tag{6}
$$
In (6) p is now Haar binary. Different labels means different
final states $T^tX,T^tY$ or different parities in the last
b steps. Indeed the test on the integer p is constant modulo
$2^t$. A change by $2^t$ shifts both final integers by $3^k$
when the grades agree. With $v=p+2^t s$ the integrals over p
in one class tile the line, with weight $2^{-t}$. This gives
the Haar probability in (6). On equal grades the state difference
is an ordinary integer, so its vanishing on a binary lift is
the same test. All sums before any estimate are nonnegative.
To reconstruct (2) double the terms with $h>0$ and count $h=0$
once.

## 3. Upper bound by unresolved ties

For a pair in (6) let $\tau$ be the first count tie and let
$\sigma$ be the first tie of both counts and states. The latter
is absorbing. At a counted date with different labels,
$$
                       I_t=J_t,\qquad \sigma>t-b.                \tag{7}
$$
Before $\sigma$ the counted dates are visits to a zero gap.
Starting at $\sigma$ at most b dates are possible.

Use $U=|c|/3^j$. By PAIR (4) with exponent $1/2$, the offset
at the first tie has half moment at most $C(1+U^{1/2})$.
By PAIR §2 with exponent $1/4$, the conditional expected number
of tie dates before fusion, starting at that first tie, is
at most $C(1+|c_\tau|^{1/4})$ for the integer offset $c_\tau$.
These assertions include an initial tie. Also
$\Pr(\tau\le4N)\ll\exp(-c_1j^2/N)$ by the maximal martingale
inequality with bounded increments, since $J_t-I_t$ starts
at j with conditionally mean-zero increments of size at most one.
Consequently Cauchy–Schwarz on $\tau\le4N$ bounds the expected
number of dates satisfying (7) through $4N$ by
$$
                C(b+1)(1+U^{1/4})e^{-c_2 j^2/N}.                \tag{8}
$$

The affine expansion gives $U\le2^{-h}|d|+1$. On each whole
period of $2^h$ integers d the grade j has binomial distribution.
By (5) the sum of $B_h(d)(1+U^{1/4})$ is uniformly bounded,
and the part with $j<h/4$ is $O(e^{-c_3h})$. Indeed sum the
binomial estimate over those periods with the summable majorant
$O((1+|\lfloor d/2^h\rfloor|)^{-7/4})$. Thus the sum of (8)
with weights $B_h(d)$ over h and d is $O((b+1)\sqrt N)$.

For $t>4N$ the condition $q_t(p)\le N$ costs $O(e^{-c_4t})$
under binary Haar. Use this for $h\le4t$, summing the weights
first. When $h>4t$ the equality requires $j\le t<h/4$, covered
by the preceding binomial bound in h. These remaining terms
sum to $O(1)$. This proves the upper bound in (3), in fact
for $0\le b\le N$.

## 4. A matching supply of different labels

We prove the lower bound even with two extra restrictions. For
some absolute $0<c_5<1$, $M_0<\infty$, we use only
$$
       c_5 N\le k\le N,\qquad
       |t-2k|,\ |t+h-2k|\le M_0\sqrt k .                         \tag{9}
$$
Choose a sufficiently small fixed $\epsilon>0$ and all
$\epsilon\sqrt N\le h\le2\epsilon\sqrt N$. Use odd d in the
lower range of (5) with $h/4\le j\le3h/4$. These have
$U\le2$ and total $B_h$ weight bounded below by a positive
constant, by the binomial tail on a whole period.

By PAIR (1), $\Pr(\sigma>N/3)\le1/16$ for sufficiently small
$\epsilon$ and large N. The maximal gap inequality used above
shows that the chance of ever attaining gap 1 by $\rho N$ is
at most $1/16$ for sufficiently small fixed $\rho>0$, since
$j\ge\epsilon\sqrt N/4$. Restrict also to p odd, costing
probability $1/2$. Thus with probability at least $3/8$, p is
odd and the first visit to gap 1 occurs in $[\rho N,N/3]$.
The same lower bound holds for p odd with
$\rho N\le\sigma\le N/3$.

For $b\ge1$ take the dates
$\sigma,\ldots,\sigma+b-1$. At the step just before fusion
the two parities differed. Indeed equal parities would imply
the previous counts already agreed, and each common branch
is injective. Thus throughout the listed dates the last b
bits differ. Taking $b\le\delta N$ with $\delta$ sufficiently
small ensures $t\le N/2$ and $t\ge b$.

For $b=0$ start instead at the first visit to gap 1. With
conditional probability at least $2^{-5}$ a tie with unequal
states occurs in the next five steps, uniformly in the integer
offset. Here is the finite rule. Orient the lower grade first,
write the second state as $3X+c$, and choose the parity of X,
which is fresh and fair at each step. For odd $c\ne1$ choose
one, giving gap zero and nonzero offset $(c-1)/2$. For $c=1$
choose the four parities $0,0,1,1$. The successive gap and
offset pairs are $(2,2),(2,1),(1,-1),(0,-1)$. For $c=4n$
choose one to reach $(1,6n-1)$, with odd offset different
from 1. For $c=4n+2$ choose zero to reach $(1,2n+1)$, one
of the odd cases. These computations use
$2c'=3^f c+f-3^{j'}e$ at new gap $j'=j+f-e$ and parities
$e,f$. The first visit is a stopping time, with the event of
odd p already decided there, so the trial applies.

In either case additionally require
$\max_{i\le N}|q_i(p)-i/2|\le C_6\sqrt N$.
Its failure probability can be made less than half the fixed
success bound by the maximal binomial inequality. At every
selected date $k=q_t(p)\ge \rho N/4$ for large N, and (9)
holds with suitable absolute constants. Reduce $\delta$ to
ensure $k\ge b$. This proves a lower bound of order $b+1$
in (6) summed over k,t for each selected h, since the
$B_h$ weights sum to a positive constant. Summing h proves
(3) with (9).

## 5. From a window of depths to one observation

At depth k restrict (4) to the central dates
$|t-2k|\le M_0\sqrt k$. Denote the resulting densities
by $D^0_{k,b;i}$. Their sum is bounded pointwise by
$C\sqrt k$. In fact each date contributes at most
$\sum_{p\in\mathbb Z} f(p+2^t s)=O(1)$ by the density envelope
and uniqueness of the trajectory from p. At each s choose a
label of largest **full** density. The cross sum of the
restricted densities at s is at most
$$
        2C\sqrt k\,\big(D_k(s)-\max_i D_{k,b;i}(s)\big)
$$
because each distinct ordered pair uses a label other than
the chosen one. Integrating bounds the restricted cross term
by $2C\sqrt k\, e(k,b)$.

For a fixed b the error $e(k,b)$ is nonincreasing in k, since
the observations are nested. Given a large depth n choose
$N=\lceil n/c_5\rceil$. The restricted lower bound of §4
therefore gives
$$
       (b+1)\sqrt N\ll
          \sum_{c_5N\le k\le N}\sqrt k\,e(k,b)
                  \ll N^{3/2} e(n,b)
$$
for $b\le\delta N$. For larger b use monotonicity in b.
For the finitely many smaller n the same lower bound follows
after reducing the constant, using monotonicity in n and
the positive lift error at a sufficiently large fixed depth.
This proves (1).

These overlap estimates are for a stationary observation. They
do not provide an upper bound on the occurrence of a particular
ordinary word or on a prescribed arithmetic progression in the
observation circle.

[F]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[A]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/local/CORNER.md
[S]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/trace/SIGNED.md

The five-step assertion for arbitrary signed integer offset in §4 is
also proved in [Tie.lean](Tie.lean), as theorem
`CorrectionSampling.Tie.five`. It produces an entire residue class
modulo 32. The Lean file concerns the finite steering assertion only.

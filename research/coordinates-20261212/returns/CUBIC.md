# A cubic Fourier estimate for three consecutive parity words

**PROPOSED.** Use the positive shortcut trajectory $y_{i+1}=T(y_i)$,
$T(2b)=b$, $T(2b+1)=3b+2$. Put
\[
  \gamma=\log_2 3,\qquad \alpha=1/\gamma,\qquad \rho=0.9346.
\]
All logarithms below are binary. The constants are ineffective. For
every $a>0$, on any $n$ consecutive **distinct** states,
\[
        \boxed{\qquad
        \bigg(\frac1n\sum_{0\le i<n}y_i^a\bigg)^{1/a}
                       \gg_a n^{1/\rho} .\qquad}                    \tag{1}
\]
In fact for each fixed $a>0$ one can use the weak moment
$\sup_{Y\ge1}Y(\#\{i<n:y_i\ge Y\}/n)^{1/a}$ on the left.
In particular every such segment has maximum $\gg n^{1/\rho}$.
The same results apply to one primitive shortcut lap. An ordinary
trajectory with no repeats thus satisfies (1) on **every** interval,
independently of its starting value.

Here is a finite-time version on translated intervals. Take X
consecutive positive integers, and put $L=\lceil(\log X)/2\rceil$.
All but $O(X^\rho)$ of these starts x satisfy at least one of
\[
 \min_{j\le3L} T^j x < x/2,\qquad
              \max(T^L x,T^{2L}x)> x X^{1/100000}.                 \tag{2}
\]
This permits both a fall and a rise on the same trajectory.

[PR 229, FREE](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/FREE.md)
gives the stronger alternatives of a fall alone or an exception and
counts actual visits to an arbitrary interval with exponent $0.939$.
We improve the exponent for the maximum and moment consequences and
for the alternatives (2). Our estimates permit a large number of
returns from high excursions. We use the same arithmetic of separated
carries. The new steps are a third absolute moment, sampling real
trigonometric polynomials at the frequencies forced by the integer
interval, and a weighted choice of a height where a *local* floor
suffices for (1). The only external Diophantine input is the
[classical $p$-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf).

## 1. The absolute third moment

For a chronological bit word w of length m let $g=g(w)$ count its
ones. Use the carry and residue
\[
       C(w)=\sum_{j:w_j=1} 2^j3^{\#\{h>j:w_h=1\}},\qquad
       R(w)=[-3^{-g}C(w)]_{2^m},
\]
with zero-based indexing. Brackets denote the least nonnegative
residue, using modular inverses if necessary. A start x with this
parity word satisfies
\[
                  2^m T^m x=3^g x+C(w),\qquad x\equiv R(w)\pmod{2^m}.
\]
Conversely the input residue fixes every bit by induction, since
each numerator slope is odd. Each word has $C(w)<2^m3^g$,
for instance by the geometric sum over its odd positions.

Let $e(u)=\exp(2\pi i u)$ and
\[
       P_{m,g}(\theta)=\sum_{|w|=m,\ g(w)=g} e(C(w)\theta).
\]
For $t\ge1$ put $P=t^3+3t$. We claim
\[
 \int_0^1 |P_{m,g}|^3\le t^{-3g}P^m,\qquad
 2^{-m}\sum_{k\bmod 2^m}|P_{m,g}(k/2^m)|^3\le t^{-3g}P^m .         \tag{3}
\]
For complex z and w one has
\[
 \tfrac12\big(|z+w|^3+|z-w|^3\big)\le
                    2t|z|^3+(1+t^{-2})|w|^3.                      \tag{4}
\]
Indeed with $A=|z|,B=|w|$, the two squared norms have fixed
sum and lie between $(A-B)^2$ and $(A+B)^2$. Convexity gives
the largest sum of cubes at the two endpoints. When $B\ge A$
the excess of the right side over this extremal mean equals
$(B-tA)^2(B+2tA)/t^2$. For $A\ge B$ the right side is
nondecreasing in t and the excess at one is $(A-B)^2(A+2B)$.

Separate the first bit for $g\ge1$:
\[
 P_{m+1,g}(\theta)=P_{m,g}(2\theta)
                   +e(3^{g-1}\theta)P_{m,g-1}(2\theta).
\]
Lifts separated by half a turn have opposite signs on the second
summand. Under doubling, circle probability goes to itself and
grid probability at depth $m+1$ goes to that at depth m. Thus
each of the two moments $M_{m,g}$ satisfies
\[
 M_{m+1,g}\le2t M_{m,g}+(1+t^{-2})M_{m,g-1}.
\]
With $g=0$ the moment is one. This gives (3) by induction since
$2t+(1+t^{-2})t^3=P$.

Take $t=31/20$ from now on. We will use
\[
          \rho_*=\tfrac12(\log P-3\alpha\log t)<0.93458.             \tag{5}
\]
For instance $\log P<1070/349,\ \log t>435/688$ and
$\gamma<485/306$ by direct exponentiation.

## 2. Sampling a carry after reduction modulo a power of three

Put $H=2^L$, $B=2^u$ with $u=L$ or $2L$. Take $D=3^q$ with
\[
                H\,2^{-o(L)}\le D\le 3^{2L}.
\]
Let $R\ge1$ be at most $2^{O(L)}$. For words of length L and
fixed grade g define
\[
 S(k)=\sum_{g(w)=g,\ C(w)\le HR}e\big(k[B^{-1}C(w)]_D/H\big).
\]
We claim the uniform transfer
\[
           H^{-1}\sum_{k\bmod H}|S(k)|^3
                         \le 2^{o(L)} R\, t^{-3g} P^L.             \tag{6}
\]

First, for a fixed integer h set
\[
 a_k=\lfloor kD/H\rfloor+h,\qquad
                 \lambda_k=[B^{-1}a_k]_D/D,\quad 0\le k<H .
\]
Any frequency occurs at most $1+\lceil H/D\rceil$ times. Distinct
ones have circle separation $\ge H^{-1}2^{-o(L)}$. Otherwise, on
a sequence and for fixed $\epsilon>0$, a nonzero integer z would
satisfy
\[
  z\equiv B^{-1}(a_k-a_j)\pmod D,\qquad |z|<D H^{-1-\epsilon}.
\]
Consequently $U=HBz$ satisfies $0<|U-V|\le H$ for some integer
V divisible by D, using $H(a_k-a_j)=D(k-j)+O(H)$ with error of
magnitude $<H$. Exact equality is impossible because D is coprime
to HB and $0<|z|<D$. Also $|U|\ge HB$, so $V\ne0$ and $V/U\to1$.
At infinity use the linear forms $U,U-V$ and at two and three the
coordinate forms. Their product of absolute values is
\[
            \le |U|H/(HBD)\le H^{-\epsilon}.
\]
Passing to the primitive pair cannot increase this product by the
product formula. Its height is $2^{O(L)}$, so the Subspace Theorem
places all these pairs on finitely many rational lines. This
contradicts $V/U\to1$ with $V\ne U$. The proof is uniform in h.

Next, the cutoff polynomial
\[
           F(\theta)=\sum_{g(w)=g,\ C(w)\le HR}e(C(w)\theta)
\]
is $P_{L,g}$ convolved on the circle with
$J(\theta)=\sum_{j=0}^{\lfloor HR\rfloor}e(j\theta)$.
The geometric sum bound
\[
     |J(\theta)|\ll \min(HR,1/\|\theta\|),\qquad \int |J|\ll L
\]
uses distance to the nearest integer, with the first argument
of the minimum at zero. Hence
\[
   |F(\lambda)|^3\ll L^2
       \int_0^1|J(\lambda-v)|\,|P_{L,g}(v)|^3\,dv .
\]
By separation,
$H^{-1}\sum_{k<H}|J(\lambda_k-v)|\le 2^{o(L)}R$
uniformly in v. Indeed after removing repetitions, the two nearest
points on either side cost $O(HR)$ each and the others cost a
harmonic sum times the inverse spacing. By (3) this proves
$H^{-1}\sum_{k<H}|F(\lambda_k)|^3\le 2^{o(L)}R\,t^{-3g}P^L$.

Finally expand $e(kv/H)$ for integers $0\le v<D$ on the cyclic
group modulo D. Using frequencies $(\lfloor kD/H\rfloor+h)/D$
with $|h|\le(D-1)/2$, each coefficient has modulus
$\ll 1/(1+|h|)$ by the geometric sum. Evaluating at
$v=[B^{-1} C(w)]_D$ therefore bounds $|S(k)|$ by
\[
          \ll\sum_{|h|\le(D-1)/2}\frac{|F(\lambda_k)|}{1+|h|},
\]
using the corresponding frequency list for each h. Triangle
inequality in normalized $\ell^3$ costs $O(L)$ by the harmonic sum.
This proves (6). The cutoff in this argument is on **C itself**.
An arbitrary subset of words of the same size need not have the
same moment estimate.

## 3. Three words on an integer interval

For a start x write $Q_j$ for its number of odd departures
before time j, and put $D_j=\gamma Q_j-j$. In an arbitrary
translated interval of $H^2$ consecutive positive integers,
count the starts satisfying
\[
  \min_{j\le3L} D_j\ge -O(\log L),\qquad
               D_L\le \log R_1,\qquad D_{2L}\le\log R_2             \tag{7}
\]
with $R_1,R_2\ge1$. The implied constant in the test is fixed.
The count is at most
\[
            2^{2\rho_*L+o(L)}(R_1R_2)^{1/3}.                       \tag{8}
\]
One may cap the R's at $3^{2L}$ by the size of the clock.

Split into three chronological words of length L with fixed ones
totals $g_1,g_2,g_3$. Put $q_i=g_1+\cdots+g_i$. For the two
carries $C_i$ with $i=1,2$ we have
\[
                  C_i\le H\,R_i L^{O(1)}.
\]
In fact, the summand at position j of the full path in block i
is at most $H\,2^{D_{iL}-D_j}$ by taking logs in its definition.
Enlarge to all tuples with the specified totals and these two
carry bounds. We retain one more constraint.

Put $y=T^{2L}x$. Define
\[
           W_1=[2^{-2L}C_1]_{3^{q_1}},\qquad
           W_2=[2^{-L}C_2]_{3^{q_2}} .
\]
The first two affine equations yield
\[
                   y\equiv3^{g_2}W_1+W_2\pmod{3^{q_2}} .
\]
The difference between the two sides can be only one of a bounded
number of multiples of $3^{q_2}$, even when the input interval
has an arbitrary translation. Indeed $y/3^{q_2}$ differs from
$x/H^2$ by less than one by the carry bound for the whole
two-block word. The displayed right side divided by $3^{q_2}$
lies in $[0,2)$. Since y has the starting residue of the third
word $w_3$, we thus need
\[
                3^{g_2}W_1+W_2-R(w_3)\equiv c\pmod H              \tag{9}
\]
for a bounded list of c. Each possible tuple costs at most one
start since the first two words fix x modulo $H^2$.

Count (9) by finite Fourier inversion and Hölder with exponents
$3,3,3$. The first two factors have cubed norms bounded by (6)
with $D=3^{q_i}\ge H\,2^{-O(\log L)}$ by (7), and with R
enlarged by polynomial factors. Multiplication of the first
output by $3^{g_2}$ only permutes characters. The last factor
uses (3) on the dyadic grid, since $R(w_3)$ is $C_3$ times
one fixed unit modulo H. Thus the count is bounded by
\[
     2^{o(L)}P^L t^{-q_3}(R_1R_2)^{1/3}.
\]
Use $q_3\ge3\alpha L-O(\log L)$ and sum over $(L+1)^3$
choices of totals to get (8).

To deduce (2), ignore starts $x< L^2$. If there is no fall
below half through $3L$, then uniformly in $j\le3L$,
\[
              \log(T^j x/x)=D_j+O(L/x) .
\]
This follows by summing the exact errors $\log(1+1/(3y))$
at odd departures y. Thus (7) holds with both R's equal to
$X^{1/100000}$ if neither alternative in (2) holds. Now
$\rho_*+2/(3\cdot100000)<\rho$ gives the claim by (8).

## 4. Weak moments on an arbitrary simple path

Fix $a>0$ and set
\[
      S=\sup_{Y\ge1}Y^a\,\#\{0\le i<n:y_i\ge Y\},\qquad
                  b=\frac{a(\rho-2/3)}{a+2/3}>0 .
\]
For dyadic U from one upward let $n_U$ count the visits to
$[U,2U)$, and choose U maximizing $A=n_U/U^b$. We prove
\[
                         A\ll_a S^{(2/3)/(a+2/3)}.                 \tag{10}
\]
If $n_U\le100(1+\log U)$ this is immediate. Otherwise take
$L=\lceil(\log U)/2\rceil$ and consider the next $3L$
departures from each visit counted by $n_U$. Bounded U
is harmless by distinctness.

Discard starts with fewer than $3L$ further states available.
All but $o(n_U)$ of the remaining starts see only states
$\ge U/L^C$ over these departures and the endpoints, for
$C>3/b$ fixed. Indeed the number of low visits on the entire
trajectory is
$\ll_b A(U/L^C)^b$ by geometric summation and each one
affects at most $3L+1$ starts. At the two prescribed times L
and $2L$, require states at most
\[
                          Y=(16S/n_U)^{1/a}.
\]
At most $n_U/8$ starts fail this by the definition of S.
Observe that $Y\ge U$. Thus a positive fraction of these
$n_U$ visits satisfy both requirements.

All their log errors on $3L$ steps are $O(L^{C+1}/U)$, so (7)
holds for them with $R_1=R_2=Y/U$. All are distinct inputs in
an interval of length at most $H^2$. By (8),
\[
     n_U\ll_a U^\rho (Y/U)^{2/3}
                 \ll_a U^{\rho-2/3}(S/n_U)^{2/(3a)}.
\]
Here $\rho>\rho_*$ absorbs the $o(L)$ losses for each fixed a.
Rearranging proves (10).

For $R=S^{1/(a+\rho)}$, sum the shells below R using A and
bound the rest by the definition of S:
\[
                  n\ll_a A R^b+S/R^a\ll_a S^{\rho/(a+\rho)} .
\]
This proves the weak form of (1), hence (1) since
$S\le\sum_i y_i^a$. The argument is uniform over finite segments.

## Scope

[Cubic.lean](Cubic.lean) checks the complex lift inequality (4),
the induction on its moment recurrence and the integer inequalities
behind (5). [test_cubic.py](test_cubic.py) checks the rational bounds,
45 numerical grid moments and 16380 exact interval equations.
The arithmetic transfer and the deductions on physical trajectories
are written proofs. The restriction in (2) allows a large rise
followed by a fall into the original interval. Neither (1) nor (2)
supplies the same exponent for counts of visits to a fixed interval
on a path of unbounded height. There is no assertion of descent
for any one given input.

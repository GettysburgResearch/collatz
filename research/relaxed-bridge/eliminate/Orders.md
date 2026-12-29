# Sublinear clock cost for arbitrary moduli

**Explore · PROPOSED.** This strengthens
[ShortAdjustment](ShortAdjustment.md). A divisor of low
multiplicative order can be handled by the construction of
[ExactAdjustment](ExactAdjustment.md). A complementary divisor
with large relative order can be handled by exponential sums.
They may share prime factors. The analysis below explicitly allows
this overlap.

## 1. Statement

Use $T(2v)=v$, $T(2v+1)=3v+2$, and let $Q_S$ count odd
departures during $S$ shortcuts. Set
$$
 \gamma=\log_2 3,\qquad
 \beta_*=\frac{3\gamma}{2(1+\gamma)}=0.9197207891\ldots .
$$
For every fixed $\beta>\beta_*$ there is a $C_\beta$ such that
for every modulus $M\ge1$ and residue $s$ one can fix an integer
$$
              1\le J\le C_\beta\log^3(2M)
$$
with the following property. For **every** positive odd $z$ prime
to three and every integer $S\ge C_\beta M^\beta$, there is a
positive $w$ satisfying
$$
            w\equiv s\bmod M,\qquad T^S(w)=z,\qquad Q_S(w)=J .
$$
This prescribes a visit, which need not be the first one.
The constants can be large.

Take $0\le s<M$, write $M=2^m3^v q$ with $(q,6)=1$, and put
$p=Q_m(s)$, $u_*=T^m(s)$ as in
[ExactAdjustment §1](ExactAdjustment.md). Write $Y=3^{p+v}$.
We prove two sufficient budgets. For any fixed $\eta>0$ each of
the following suffices with a suitable constant and odd count
chosen independently of $z,S$:
$$
 \begin{aligned}
  S&\ge m+C_\eta(qY)^{3/4+\eta},                         &&\text{(I)}\\
  S&\ge m+C_\eta q\big(\log^3(2q)+Y^{1/2+\eta}\big).       &&\text{(II)}
 \end{aligned}
$$
Use (I) if $q\ge Y$, (II) otherwise. Since $M\ge qY^{1/\gamma}$
we have
$$
    (qY)^{3/4}\le M^{\beta_*}\quad(q\ge Y),\qquad
    qY^{1/2}\le M^{\beta_*}\quad(q\le Y),
$$
with both power comparisons tight at $q=Y$ when
$M=qY^{1/\gamma}$. Taking $\eta$ sufficiently small gives the
claim.

## 2. Splitting the odd modulus for budget (I)

Fix $0<\delta<\min(1/8,2\eta/3)$ and put $\alpha=1/2+\delta$.
Choose a sufficiently large fixed integer $K$ depending on
$\delta$, as in §4. Set
$$
                        N=3^K Y q .
$$
We can factor $N=UV$ with $3\mid U$, $D=\operatorname{ord}_U 2$,
$$
      D\le2U^\alpha,\qquad
      P_l:=\operatorname{ord}_{Ul}(2^D)>l^\alpha
                         \quad(l\mid V,\ l>1).                   \tag{1}
$$
Indeed start at $U=3$. Whenever some $l>1$ dividing $N/U$ fails
the strict inequality, multiply $U$ by $l$. This multiplies $D$
by exactly $P_l$, because an exponent returning to one modulo
$Ul$ must be a multiple of $D$. The first bound persists and the
procedure terminates. We always have $P_l\le l$ by counting
residues congruent to one modulo $U$.

Write $A=2^D$ and
$$
                        F(h)=(A^h-1)/U .
$$
The function $F\bmod l$ is periodic of period $P_l$ on nonnegative
integers. We next prove two bounds for $e(x)=\exp(2\pi i x)$.
For every $l\mid V$, $l>1$, and every $a$ prime to $l$,
$$
 \begin{aligned}
 \left|P_l^{-1}\sum_{h\bmod P_l} e(aF(h)/l)\right|
                       &\le l^{-\delta},                         \tag{2}\\
 \left|\sum_{h\bmod P_l} e(aF(h)/l+b h/P_l)\right|
                       &\le \sqrt{Ul}\qquad(b\in\mathbb Z).       \tag{3}
 \end{aligned}
$$

## 3. Complete and twisted sums, including shared primes

A basic orbit estimate will be useful. Suppose $A$ has order $P$
modulo $R>1$ and $(c,R)=1$. Then for every integer $b$,
$$
              \left|\sum_{h\bmod P} e(c A^h/R+b h/P)\right|
                                                    \le\sqrt R . \tag{4}
$$
As the frequency varies over $c A^j\bmod R$ the absolute value
is constant by cyclic shift. There are $P$ such frequencies,
while the sum of squares over **all** frequencies is $RP$ by
orthogonality, since the orbit has distinct entries. This proves
(4). Apply it modulo $Ul$ for (3), choosing $a$ within its class
modulo $l$ to be coprime to $U$ as well, by the Chinese remainder
theorem. The constant phase from subtracting one is harmless.

For (2) write $l=u v'$ with all primes of $u$ dividing $U$ and
$(v',U)=1$. At each prime $\ell\mid u$,
$v_\ell(A-1)=v_\ell(U)$, since otherwise $P_\ell=1$ contrary
to (1). The odd-prime valuation formula then gives
$$
     v_\ell(F(h)-F(h'))=v_\ell(h-h')\qquad(h\ne h').
$$
Thus $F$ permutes residues modulo $u$ and every divisor of $u$.
Here $P_u=u$, $P_{v'}=\operatorname{ord}_{v'} A$ and
$P_l=\operatorname{lcm}(u,P_{v'})$, with order one at modulus one.

If $u\nmid P_{v'}$, choose $\ell$ with
$v_\ell(P_{v'})<v_\ell(u)$. Vary $h$ through each class modulo
$P_l/\ell$ inside a full period. The value modulo $v'$ is fixed.
The values of $F(h)\bmod u$ exhaust the $\ell$ lifts of one
class modulo $u/\ell$. The character is primitive, so this sum
is zero.

Otherwise $P_l=P_{v'}$ and $v'>1$. Split the character modulo
$l$ into its primitive characters modulo $u$ and $v'$.
The factor from $u$ is periodic in $h$ modulo $u$ and has
absolute value one. Its normalized Fourier coefficients have
sum of squares one, so their absolute sum is at most $\sqrt u$.
The factor from $v'$ is a constant phase times $e(c A^h/v')$
for some $(c,v')=1$, since $U$ is invertible there. Each Fourier
term from the first factor gives a twist of period dividing
$P_{v'}$, so the complete sum is bounded by
$\sqrt u\sqrt{v'}=\sqrt l$ by (4). Now divide by $P_l$ and use
(1). This proves (2).

## 4. Short intervals and independent choices

We use a length $T_0$ divisible by $3^K$ such that for each
$l>1$ dividing $V$, every primitive character as in (2), and
every interval $I$ of $T_0$ consecutive nonnegative integers,
$$
       \left|T_0^{-1}\sum_{h\in I}e(aF(h)/l)\right|
                    \le l^{-\delta/2},\qquad
       D T_0=O_\delta(N^{3/4+3\delta/2}).                       \tag{5}
$$

* For $U\ge\sqrt N$, take $T_0=3^K P_V$. All periods divide
  $P_V$, so (2) applies. We have
  $D T_0\le 2\cdot3^K U^\alpha V
   \le 2\cdot3^K N^{(1+\alpha)/2}$.
* For $U<\sqrt N$, take $T_0$ to be the smallest multiple of $3^K$
  at least $C_\delta N^{1/2+\delta}$. By (3) and Fourier
  completion, the difference from the complete mean has absolute
  value $O(\sqrt{Ul}\log(2P_l)/T_0)$. Indeed each nonzero
  frequency of least absolute representative $b$ costs at most
  $\sqrt{Ul}/(2|b|)$ in the unnormalized interval sum by geometric
  summation and (3). Thus the error is at most
  $(1-3^{-\delta/2})N^{-\delta/2}$ upon choosing $C_\delta$
  large. Combining with (2) proves the first bound in (5).
  The second follows by $D\le2N^{\alpha/2}$.

Independently sample $h_1,\ldots,h_{K-1}$ uniformly in any intervals
of length $T_0$. We claim that the law of
$$
                   \sum_{i=1}^{K-1}3^{i-1} F(h_i) \pmod V          \tag{6}
$$
has full support for sufficiently large fixed $K$. For $V=1$
this is automatic. Otherwise consider a character with reduced
denominator $3^j r\mid V$, where $(r,3)=1$. The reduced
denominators for the factors are
$r\,3^{\max(0,j-i+1)}$. If $r=1$ and $1\le j<K$, the first
factor has zero mean because $3\mid U$, $F$ permutes residues
modulo $3^j$ and $3^K\mid T_0$. For the other nontrivial
characters use (5) on every factor. Set $b_0=\delta(K-1)/2$.
There are at most $3^j r$ characters of the specified denominator.

For $0\le j<K$ and $r>1$ the sum of absolute Fourier coefficients
is therefore bounded above, even extending the sums, by
$$
       \sum_{r\ge2}r^{1-b_0}
                \sum_{j\ge0}3^{j-\delta j(j+1)/4}.
$$
For $j\ge K$ the sum of the exponents of three in the factor
denominators is at least $(K-1)j/2$. Thus this contribution is
at most
$$
       \sum_{r\ge1}r^{1-b_0}\sum_{j\ge K}3^{j(1-b_0/2)}.
$$
Both bounds tend to zero as $K\to\infty$ at fixed $\delta$.
Take $K$ large enough that their sum is below one. Fourier
inversion proves the claim uniformly in $N,U,V$.

## 5. Fitting the ordinary path

In the construction of [ShortAdjustment §2](ShortAdjustment.md)
use $A_0=p+12$ as the minimum gap, and reserve total
$$
                          H=KD(A_0+T_0).
$$
First use [ExactAdjustment (1)](ExactAdjustment.md) from $z$
with clock $S-m-H$, modulus $U$, and residue
$$
                       3^K u_*+\sum_{i=1}^K3^{i-1}\pmod U .
$$
This modulus is odd, and the order parameter $L$ there is at most
$3D$. Indeed its ternary part requires order at most three times
the original ternary order, and $D$ is a multiple of the order
modulo the part prime to six. Thus the cost beyond $m+H$ is
$O(D\log^3(2U))$ by the precise bound there. The result is an
odd positive unit $a$, with a fixed count of odd departures to
$z$. Including the cost $KD A_0$, these extra terms are
$O_\delta(N^\alpha\log^3(2N))$. By (5) and our choice of
$\delta$, budget (I) suffices.

For the next $K$ inverse letters put $E_0=H$, $E_K=0$ and
$E_i=D h_i$ where $h_i$ ranges over the integers in
$$
         [(K-i)(A_0+T_0),\ (K-i)(A_0+T_0)+T_0).
$$
The successive gaps $E_{i-1}-E_i$ are at least $A_0$.
Since $A=2^D\equiv1\bmod U$, the number
$$
              c=(2^H a-3^K u_*-\sum_{i=1}^K3^{i-1})/U
$$
is integral. Use (6) to attain $c\bmod V$. This gives
$$
             2^H a-3^K u_*-\sum_{i=1}^K3^{i-1}2^{E_i}
                                      \equiv0\pmod N .
$$
In particular all inverse divisions are integral and give a
positive $u\equiv u_*\bmod 3^{p+v}q$.

The same last calculation as in [ShortAdjustment §4](ShortAdjustment.md)
now gives the required $w=s+2^m(u-u_*)/3^p$ and its clocks. To
justify the reduced minimum gap, the affine correction
$u_*-3^p s/2^m$ is at most $(3/2)^p$, by ignoring contractions
on even steps and summing the $p$ odd additions. Thus the bound
$u\ge(2^{p+12}-1)/3$ suffices for positivity. The odd count is
$p+K$ plus the fixed count for modulus $U$, of order
$O_\delta(\log^3(2M))$, independent of $z,S$.

## 6. Budget (II)

Use [ShortAdjustment](ShortAdjustment.md) again, with minimum
gap $p+12$ as in §5, a fixed $K$ sufficiently large that
$(K-1)\eta>2$, and with its parameters
$$
                  B=p+v+K,\qquad
                  R=\lceil(1/2+\eta)B\rceil+C_\eta .
$$
Take $C_\eta\ge K$. In §3 there, the first factor again kills
all characters through level $R$. At a larger level the $K-1$
factor denominators all have positive level and each mean has
modulus at most $(3+2B)3^{-\eta B-C_\eta}$. Thus the sum
of absolute nontrivial Fourier coefficients is at most
$$
                   3^B (3+2B)^{K-1}3^{-(K-1)(\eta B+C_\eta)}.
$$
This is below one for all $B\ge K$ by increasing $C_\eta$.
The adjustment total is $O_\eta(qY^{1/2+\eta})$, while the first
modulus costs $O(q\log^3(2q))$ as before. This proves (II) and
finishes the argument.

## 7. Finite diagnostics

Run `python -B check_orders.py` here. The script checks 810 distinct
pairs of moduli in the orbit argument, including 265 in the
exact-cancellation case and 36 shared-prime cases using the twist.
It checks 30 ternary autocorrelation settings for ShortAdjustment.
For small parameters it enumerates 1,470 quotient targets and
verifies 54 actual paths from the late block and binary prefix.
The sampled blocks use three or four letters with full periods.
Two negative controls confirm that three letters can miss a
quotient. These tests do not replace the large-$K$ estimates.

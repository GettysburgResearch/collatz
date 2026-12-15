# A Gaussian profile in the dyadic Fourier coefficients

**PROPOSED written theorem.** Fix $0<p<\log_3 2$. Let $\eta_p$ be
the law on $\mathbb Z_2$ whose shortcut parities are iid Bernoulli-$p$,
as in [DYADIC](DYADIC.md). Write $e(t)=\exp(2\pi i t)$ and
$\widehat\eta(\xi)=\int e(\xi x)\,d\eta(x)$ on dyadic characters.
For an odd integer $m$ prime to three and $r\ge0$, consider the
primitive characters
$$
                      \xi=3^r m/2^n.
$$
We obtain a local limit in $r$, including a **nonvanishing** assertion
for the family. The only Diophantine input is the rational Subspace
Theorem with primes two and three. A related sparse-frequency argument
is in [PR 231, CUTS §1][cuts]. We need both the real and the trit
version of the argument here.

For the fair terminal parity sign, the corresponding profile
and inverse theorems are in [Wren and Weaver, Paper 95 v2][95]
and [PR 237, TERMINAL][terminal], with the mixed real and trit
character in [JOINT][joint]. Here the primitive dyadic Fourier
coefficient equals $1-2p$ times a conjugated terminal coefficient
with a **biased** parity prefix, as detailed in
[ENERGY](ENERGY.md). That note uses the results here to obtain
a uniform shifted profile and a leading term for high moments.

[95]: https://rstation.ai/problems/collatz/papers/95/v2
[terminal]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TERMINAL.md
[joint]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/JOINT.md

## 1. Conclusions

There are coefficients $C_p(m)$ for nonzero integers, invariant under
$m\mapsto 2m$ and $m\mapsto 3m$, such that for each fixed $m$ and
$r=np+x\sqrt n$ integral,
$$
   \boxed{\displaystyle
      \sqrt n\,\widehat\eta_p(3^r m/2^n)
       = C_p(m)\,\frac{e^{-x^2/(2p(1-p))}}{\sqrt{2\pi p(1-p)}}
                         +o(1) .}                                 \tag{1}
$$
The error tends to zero uniformly for $x$ in compact subsets of
$\mathbb R$. For every $p\ne1/2$ in the stated range, there is some
fixed odd $m$ prime to three with $C_p(m)\ne0$. The proof does not
specify such an $m$.

Thus if $p\ne1/2$, for each fixed $d>0$ the primitive moments satisfy
$$
    U_n(d)=\sum_{\operatorname{ord}(\xi)=2^n}
                 |\widehat\eta_p(\xi)|^d\ \gg_{p,d}\ n^{-(d-1)/2}.    \tag{2}
$$
Indeed use $|x|\le1$ in (1), with $\gg\sqrt n$ distinct characters
since $p\log_2 3<1$. In particular **absolute summability at the
third power fails**. The summability at sufficiently high powers
proved in DYADIC cannot be strengthened to decay faster than all
polynomials at one fixed power. For $p=1/2$ the law is Haar by the
parity bijection.

There is also an upper estimate for a whole range of $m$ growing with
$n$. For $n=\ell+t$, $\ell\ge2,\ t\ge0$, let $D_{n,\ell}$ be the set
of odd representatives $v$, $|v|\le2^{n-1}$, with
$$
                 v=3^r m,\quad 3\nmid m,\quad
                      2^{\ell-2}\le |m|<2^{\ell-1}.
$$
Then for every $d\ge1$,
$$
      \sum_{v\in D_{n,\ell}}|\widehat\eta_p(v/2^n)|^d
             \ \ll_{p,d}\ (1+t)^{-(d-1)/2}\ U_\ell(d).            \tag{3}
$$
For example at $d=6$, on any $n$ with
$U_n(6)=\max_{2\le j\le n}U_j(6)>0$, a fraction $1-O(T^{-3/2})$
of the moment has $|m|\ge 2^{n-T-2}$. This controls the contribution
from small $m$ to a possible large moment. It gives no estimate of
the required strength for the remaining large $m$. In particular it
does not settle $A_6(p)$ of [ADDITIVE](../global/ADDITIVE.md).

## 2. Two coordinates of the same intercept

Write $\{u\}_3$ for the unique element of $[0,1)\cap\mathbb Z[1/3]$
equal to $u\in\mathbb Q_3$ modulo $\mathbb Z_3$. For
$z\in\mathbb Z[1/6]$ use the character
$$
                 \psi_z(y)=e(-z y_\infty+\{z y_3\}_3)
                        \quad (y\in\mathbb R\times\mathbb Z_3).
$$
On rational dyadics $y$ read both coordinates diagonally. For
$w\in\mathbb Z[1/6]$, $w-\{w\}_3$ is the dyadic character represented
by $w$, modulo one. This follows by removing its power of three in
the denominator. In particular $\psi_z(y)$ on rational dyadics is
the negative-phase dyadic pairing for the product $zy$.

Take independent bits $\epsilon_i$ of bias $p$ and
$Q_j=\epsilon_1+\cdots+\epsilon_j$. Define
$$
 B_t=\sum_{i=1}^t\epsilon_i3^{Q_{i-1}}2^{-i},\qquad
 B=\lim_{t\to\infty}B_t\quad\text{in }\mathbb R\times\mathbb Z_3 .
$$
The limit exists almost surely by $Q_j/j\to p$.
Use the transforms
$$
   f_p(z)=\mathbb E\psi_z(B),\qquad
   M_{t,q}(z)=\mathbb E(\psi_z(B_t)\mid Q_t=q),\qquad
   P_{t,q}=\Pr(Q_t=q).
$$
Conditional on the count, the string is uniform and $M_{t,q}$ is
independent of $p$.

Reading the first $t$ parities of a source $X$ **in reverse order**
as the $\epsilon_i$ gives
$T^t X=3^{Q_t} X/2^t+B_t$ with $T^t X$ independent of this string
under the Bernoulli coding. For $n=\ell+t$ and $v=3^r m$, write
$b=m/2^\ell$. Then
$$
  \widehat\eta_p(v/2^n)
     =\sum_{q=0}^t P_{t,q}\,
             M_{t,q}(3^{r-q} b)\,\widehat\eta_p(3^{r-q} b),         \tag{4}
$$
using the dyadic character of the argument on the right. When
$\ell=0$ that last factor is one even for $r<q$, since its argument
is trit-denominator only.

For each fixed $z$, if $q/t\to p$, then $M_{t,q}(z)\to f_p(z)$.
Indeed every fixed initial window converges to iid bits by sampling
without replacement. The trit tail of the character disappears
once sufficiently many ones have occurred. For the real tail, choose
$p<p'<\log_3 2$. The chance of $Q_j>p'j$ for any $j$ beyond a
large cutoff is exponentially small in that cutoff, uniformly in
large $t$. To see the estimate for $j\le t/2$, compare to iid
bits of bias $q/t$ since the ratio on prefix events is bounded by
a constant by binomial atoms. For $j>t/2$ the conditioning costs
at most $O(\sqrt t)$ and the deviation bound is exponential in $t$.
The real tail is geometrically small on the good event. This proves
the convergence.

## 3. The two mask estimates

Use any compact interval $I\subset (0,\log_3 2)$.
Take $q/t\in I$, $b=m/2^\ell$ with $\ell\ge0$, $3\nmid m$,
$|b|\ge1/4$, and let $k$ be an integer. With $C$ a sufficiently
large constant depending only on $I$, assume
$$
     |k|\ge C\log(2+|b|),\qquad
     k+q\ge0,\qquad |3^{k+q} b|\,2^{-t}\le1/2 .
$$
We claim, for every $A>0$,
$$
               |M_{t,q}(3^k b)|\ll_{A,I} (1+|k|)^{-A}.             \tag{5}
$$
In particular $f_p(3^k b)$ has the same bound for $p\in I$ under
only the first condition, by taking $t\to\infty$ at fixed $k,b$
with $q/t\to p$.

We first give a deterministic argument for the jumps that force
cancellation. Put $N=|k|$ for the eventual application. Consider
$J\asymp N$ steps
$$
                3^{r_j}x_{j+1}=4x_j+a_j,\qquad
          r_j\in\{0,1,2\},\quad -1/2<x_j\le1/2,\quad a_j\in\mathbb Z .
                                                                    \tag{6}
$$
Let $R_j=\sum_{i<j}r_i$. In taking subsequences suppose
$R_j\log3=(\rho+o(1))j$ uniformly for $j\ge\sqrt N$, with
$0<\rho<\log4$. The following two alternatives each imply
$$
                  \#\{j:a_j\ne0\}/\log N\ \longrightarrow\infty.   \tag{7}
$$

* **Trit.** $I_j=c\,3^{R_j}x_j$ are nonzero integers at $j\ge1$,
  with $c=1$ or $3$ fixed.
* **Real.** For $1/4\le|u|\le1$ the numbers
  $L_j=4^j3^{-R_j}u-x_j$ are integers. In particular
  $\log |L_j|=(\log4-\rho+o(1))j$ for $j\ge\sqrt N$.

### Proof of (7)

We use the rational Subspace Theorem in
[Evertse and Ferretti §1.1, (1.1)][st], as in [CUTS][cuts].
For fixed dimension at least two, take an independent system of
rational linear forms at each of infinity, two and three. For
integer vectors, a product over the three places and all forms
of their corresponding absolute values bounded by a fixed
negative power of the maximum coordinate magnitude puts the
vectors in finitely many proper rational subspaces. This is a
sufficient version of that height inequality.

Suppose $O(\log N)$ jumps suffice along a subsequence. Choose a
fixed integer $D$ so large that
$$
          (1-1/D)\log4>\rho,\qquad \rho>(\log 4)/D .
$$
Among the disjoint intervals $[h,H)=[D^i,D^{i+1})$ inside
$[\sqrt N,J]$ some interval has boundedly many jumps.
In the two cases respectively the expansions are
$$
 \begin{aligned}
 I_H &=4^{H-h} I_h+
           \sum_{h\le j<H}4^{H-1-j}3^{R_j}c a_j,\\
 3^{R_H-R_h} L_H&=4^{H-h}L_h-
           \sum_{h\le j<H}4^{H-1-j}3^{R_j-R_h}a_j .
 \end{aligned}                                                     \tag{8}
$$
Pass to a subsequence fixing the number of summands and the
limits of their indices divided by $H$. Group by equal limit.
The first group is $Y_0=4^{H-l}I_l$ or $Y_0=4^{H-l}L_l$ with
$l=h+o(H)$, by moving the starting point past any grouped jumps.
It is nonzero for large $H$. Drop all other groups summing to
zero and fix the survivors along a further subsequence.

Each surviving group $Y$ at ratio $\theta>1/D$ has a common
power of four of exponent $(1-\theta)H+o(H)$ and a common power
of three with log equal to $\rho\theta H+o(H)$ in the first case,
$\rho(\theta-1/D)H+o(H)$ in the second. These are obtained by
taking the minimum exponents separately. After removing them, the
nonzero integer has magnitude at most $e^{o(H)}$. In particular
$$
      |Y|_\infty |Y|_2 |Y|_3\le e^{o(H)},\qquad
          v_2(Y)=2(1-\theta)H+o(H).
$$
For $Y_0$ the two-order is at least $2(1-1/D)H+o(H)$.

Use the group sums as coordinates, with the coordinate forms at
every place except as follows. In the trit case replace the first
real form by the sum of all coordinates. By (8) the product of
form values is at most
$$
             |I_H|\,4^{-(H-l)} e^{o(H)}
                 \le \exp((\rho-(1-1/D)\log4+o(1))H).
$$
In the real case replace the first **three-adic** form by the sum.
The product is now at most
$$
        |L_l|\,3^{-(R_H-R_h)}e^{o(H)}
                       =\exp(((\log4)/D-\rho+o(1))H).
$$
Both bounds are exponentially small. With just one coordinate
this is impossible by the product formula for nonzero integers.
Otherwise all coordinates have magnitude at most exponential in
$H$, so the Subspace Theorem forces a fixed rational dependence
on an infinite subsequence. The last participating group has
uniquely smallest two-order even after multiplying by fixed
coefficients, which precludes cancellation. This proves (7).

[st]: https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2
[cuts]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md

### Applying the jumps to (5)

Use iid bits of bias $q/t$ before conditioning their total.
Group the bits in consecutive pairs from the beginning. Reveal the
grade $g$ of each pair, leaving its order random at $g=1$.
An unpaired last bit can be given. At a pair beginning after $i$
bits, write
$$
                 z_i=3^{k+Q_i} b\,2^{-i}.
$$
Its contribution to $3^k b B_t$ is $z_i d/4$ with
$d=1,2$ equally likely at $g=1$, and $d$ fixed otherwise.
Later contributions are unaffected by the swap. Thus the absolute
value of the conditional Fourier coefficient given the grades is
a product of factors in $[0,1]$. At $g=1$ the factor is
$$
              |\cos(\pi(-z_i/4+\{z_i/4\}_3))| .                  \tag{9}
$$
An active pair will mean one for which the distance of
$-z_i+\{z_i\}_3$ to the nearest integer is at least $1/40$.
Then (9) is at most $\cos(\pi/160)$, by multiplying by four on
the circle.

The activity of a pair is known from the preceding grades alone.
Under iid bits the event $g=1$ therefore still has probability
bounded below, conditionally on activity and history. For any
prefix with $b_*$ active pairs, denote its mask product by $W$.
There is a fixed $\delta>0$ such that
$\mathbb E[W\exp(\delta b_*)]\le1$ under iid bits by iterating
conditional expectations. Consequently it suffices to show
$b_*/\log N\to\infty$ on good events for a deterministic prefix
of length $O(N)$, the complement having probability smaller
than any inverse power. Indeed conditioning the total on any
events or nonnegative tests of this prefix costs at most
$O(\sqrt{N+1})$, by the binomial comparison in §2.

Use a prefix through $\min(t,\lceil C_1N\rceil)$ bits, ignoring
an unmatched bit for the pair count, with $C_1$ sufficiently
large depending on $I$. On this prefix require the number of
ones in each subinterval of length $j\ge N^{1/4}$ to be within
$j N^{-1/20}$ of $jq/t$. Failure has probability
$O(\exp(-c N^{1/8}))$ by concentration. On any subsequence
where $q/t\to p_0\in I$, the reversed pair grades on every
even initial segment of length comparable to $N$ now meet
the hypothesis for (7) with $\rho=2p_0\log3$.

For $k=N>0$ there is no trit fractional part. Take the first
even $s$ with $|z_s|\le1$. It exists since $|z_t|\le1/2$
and a last unpaired step can shrink by at most two. It lies
in the specified prefix for large $C_1$, by regularity and
$1-p_0\log_2 3>0$. Also $s\gg N$ since every step shrinks
by at most two. Thus $1/4<|z_s|\le1$. Use $J=s/2$, the grades
in reverse order and $x_j$ the centered representative of
$z_{s-2j}$ modulo one. This gives exactly the real alternative
of (6)–(7) with $u=z_s$.

For $k=-N<0$, take the first date $s'$ reaching $N$ ones and
put $s=2\lfloor s'/2\rfloor$. It exists since $q\ge N$ and
$s\asymp N$ within the specified prefix by regularity.
Use the same reversed grades and $x_j$ the centered representative
of $\{z_{s-2j}\}_3$ modulo one. These satisfy (6). At $s$
the trit denominator is one or three and at every earlier
even date it is exactly $3^{N-Q_{s-2j}}>1$. Thus the trit
alternative holds with $c=3^{N-Q_s}$. The real parts $z_i$
for $i\le s$ are uniformly $o(1)$ in absolute value:
the starting size is $3^{-N}|b|$ and the largest subsequent
log increase is $o(N)$ by regularity and negative mean log
multiplier. Here we use $N\ge C\log(2+|b|)$.

In both cases any jump in (6) has
$\max(|x_j|,|x_{j+1}|)\ge1/13$. Apart from possibly one
end position these large phases give active pairs in the
actual bit order, even with the $o(1)$ perturbation.
Each can cover at most two jumps. Thus (7) proves the required
growth of $b_*/\log N$. The argument on arbitrary convergent
subsequences gives uniformity on $I$. This completes (5).

## 4. The limiting coefficient and the moment estimate

For $m\in\mathbb Z\setminus\{0\}$ define
$$
                    C_p(m)=\sum_{k\in\mathbb Z} f_p(3^k m).        \tag{10}
$$
This converges absolutely by (5) after removing powers of three
from $m$. Invariance under multiplication by three is immediate.
The distributional identity $B=(\epsilon_1+3^{\epsilon_1}B')/2$
with $B'$ an independent copy gives, for $z\in\mathbb Z[1/3]$,
$$
                 f_p(2z)=(1-p)f_p(z)+p f_p(3z)
$$
since $\psi_z(1)=1$. Sum over $z=3^k m$ for invariance under two.

Apply (4) with $\ell=0$, first for $3\nmid m$. Since $p<\log_3 2$,
$|m|3^r 2^{-n}\le1/2$ for large $n$ in the regime of (1).
Restrict $q/n$ to a compact subinterval of $(0,\log_3 2)$
containing $p$ in its interior at exponentially small cost.
Use $k=r-q$. For each fixed $k$ the term after multiplication
by $\sqrt n$ tends to the Gaussian factor of (1) times
$f_p(3^k m)$ by §2 and Stirling's formula. The error for each
such $k$ tends to zero uniformly on compact $x$-sets.
The binomial atom bound and (5) supply a summable majorant
in $k$. This proves (1), with fixed powers of three in $m$
handled by shifting $r$.

For (3) apply (4) at the given $\ell$.
Since $1/4\le|b|<1/2$, (5) gives
$$
           |M_{t,q}(3^{r-q}b)|\ll_{p,A}
                    (1+|r-q|)^{-A}
$$
on the same compact range of $q/t$, including small $|r-q|$
by enlarging the constant. The real endpoint restriction
holds since $|v|2^{-n}\le1/2$.
Thus $\sum_q P_{t,q}|M_{t,q}|\ll_p(1+t)^{-1/2}$ uniformly.
Convexity bounds the $d$-th power of (4) by
$$
  O_{p,d}((1+t)^{-(d-1)/2})
       \sum_q P_{t,q}|M_{t,q}(3^{r-q}b)|
                          |\widehat\eta_p(3^{r-q}b)|^d .
$$
For fixed $r,q$ the characters on the right are distinct
of order $2^\ell$ as $m$ varies, by the representative
interval and invertibility of three. Their full moment is
bounded by $U_\ell(d)$. Sum the mask bound over $r$ for
each central $q$. Outside the central range one can pay the
trivial $O(1+t)$ number of values of $r$ against an exponential
binomial tail. This proves (3), with $t=0$ immediate.

## 5. Why the coefficients cannot all vanish

This issue matters because cancellation in (10) involves both
coordinates and all scales. Suppose $p\ne1/2$. Put
$\gamma=\log_2 3$ and $h=H_2(p)<1$.
For $z\in\mathbb Z[1/3]$ write
$V_z(B)=-z B_\infty+\{z B_3\}_3$ modulo one. For small fixed
$\epsilon>0$ set
$$
         q_0=\lfloor(p-\epsilon)n\rfloor,\qquad
         M=\lfloor 2^{(1-(2\gamma+2)\epsilon)n}\rfloor .
$$
With probability tending to one we have
$|Q_n-pn|\le\epsilon n$ and the independent real intercept
of the suffix after $n$ bits is at most $2^{\epsilon n}$.
There are at most $2^{(h+O_p(\epsilon))n}$ such prefixes for
large $n$. For each of them the circular coordinate
$V_{3^{-q_0}}(B)$ differs from the value on the truncated
prefix by at most
$$
                 3^{Q_n-q_0}2^{-n}2^{\epsilon n}=o(1/M).
$$
Indeed $Q_n\ge q_0$ makes the trit part of the tail vanish.

Take the nonnegative trigonometric polynomial $F$ obtained by
summing
$$
           \left|M^{-1}\sum_{j=0}^{M-1}e(j(x-y))\right|^2
$$
over the prefix centers $y$. Its mean $a_0$ is at most
$2^{-c n}$ for some $c>0$ by choosing $\epsilon$ small.
The sum of the absolute Fourier coefficients is at most
$2^{O(n)}$. But
$\mathbb E F(V_{3^{-q_0}}(B))\ge1/2$ for large $n$, since
the summand at the true center tends uniformly to one on
the specified event.

If all $C_p(m)$ were zero, expanding this finite polynomial
and applying (10) would give
$$
         \sum_{j\in\mathbb Z}\big[
               \mathbb E F(V_{3^{j-q_0}}(B))-a_0\big]=0 .
$$
The term $j=0$ is bounded below by $1/2-a_0$. All other terms
with $|j|\le 2^{c n/2}$ are bounded below by $-a_0$ each and
so can cancel only $o(1)$. Beyond this range, every nonconstant
frequency in the expansion has transform bounded by
$O_{p,A}(|j|^{-A})$ by (5). Indeed its integer frequency has
log size $O(n)$, so removing powers of three and subtracting
$q_0$ changes $j$ by only $O(n)$. Choose $A$ large enough to
absorb the Fourier coefficient sum. The entire remaining tail
is $o(1)$, a contradiction. By the two invariances there
must be a nonzero coefficient at an odd $m$ prime to three.

[check_packets.py](check_packets.py) checks the finite identities
underlying the calculation. It does not check the Subspace Theorem
argument or the limiting coefficient.


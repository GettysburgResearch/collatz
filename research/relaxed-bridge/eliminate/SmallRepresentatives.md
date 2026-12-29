# Inverse moments at the octave threshold

**Explore · PROPOSED.** The uniform bound **at** the threshold
below is elementary, using [Postfix](Postfix.md). Logarithmic
improvements and superpolynomial factors above the threshold
use [Growth](Growth.md), hence the Subspace Theorem. A bound
at any fixed higher order would have consequences for the
maximum exponential growth rate of ordinary Collatz. We do
not prove that higher-order bound.

## 1. The family and the bounds

Fix $s>1$, $\theta=1-2^{-s}$ and put
$$
                   p_0=-\log_2\theta=s-\log_2(2^s-1).
$$
Take iid gaps $h_i$ with probabilities
$(2^s-1)2^{-s h}$ for $h\ge1$. Write $Y_n$ for the positive
odd representative below $2\cdot3^n$ of
$$
               \sum_{i=1}^n 3^{i-1}2^{-h_1-\cdots-h_i}
                                               \pmod{3^n}.
$$
We ask whether $H_n=3^n/Y_n$ has uniformly bounded moments.
These test unusually small representatives. The inverse tilt
is held fixed as the moment order varies, in contrast to
[Survival](../grid/Survival.md).

* For $0\le p\le p_0$, $\mathbb E H_n^p\asymp_{s,p}1$.
  At $p=p_0$ one can include a factor $(1+\log^+ H_n)^A$
  inside the expectation for every $A>0$ if
  $\theta\ne1/\log_2 3$ and every $0<A<1/2$ otherwise.
  In particular $H_n^{p_0}$ is uniformly integrable.
* For $p_0<p<s$ and every fixed $A>0$,
  $$
            \mathbb E H_n^p\ll_{s,p,A}
                 2^{(p-p_0)n}(1+n)^{-A}.                       \tag{1}
  $$
* If $\theta\ne1/\log_2 3$, uniform boundedness at **some**
  $p>p_0$ is equivalent to the existence of $c,C>0$ with
  $$
          E_n(x)\ge c n-C(1+\log x)                            \tag{2}
  $$
  for all $n$ and all positive integer starts $x$, where
  $E_n(x)$ counts even departures of the ordinary shortcut
  $T$ through the first $n$ steps. At the remaining parameter
  the implication from the moment bound to (2) still holds.

Equivalently (2) asks for $T^n x\ll x^B\lambda^n$ for some
fixed $B>0$ and $1<\lambda<3/2$. Indeed
$$
    (3/2)^n3^{-E_n(x)}x\le T^n x
           \le (3/2)^n(2/3)^{E_n(x)}(x+1)
$$
by the ordinary and shifted multipliers. Even (2) would leave
ordinary convergence open.

For $s=2$, $p_0=2-\log_2 3=0.415037\ldots$. The variable in
[Moment](Moment.md) is $R_n=3^{-n/2}H_n$, so the conclusions
include
$$
 \begin{aligned}
    \mathbb E R_n^p &\asymp_p 3^{-pn/2}
                                    &&(0\le p\le p_0),\\
    \mathbb E R_n^p &\ll_{p,A}
             (\sqrt3/2)^{(2-p)n}(1+n)^{-A} &&(p_0<p<2).
 \end{aligned}
$$
This refines the subcritical bounds of Moment §3. No conclusion
at its critical order two follows by letting $p$ increase to two.

## 2. Coding by binary octaves

For odd $x$ let $S$ be the odd return map, $t_n(x)$ the number
of shortcut steps through $n$ odd returns, and
$$
     W_n(x)=2^{t_n(x)}3^{-n}S^n x
       =x\prod_{i<n}(1+1/(3 S^i x)).
$$
Reversing the ordinary gaps gives, for any real $p\ge0$,
$$
   \mathbb E H_n^p=(2^s-1)^n
     \sum_{\substack{x>0\ {\rm odd}\\ S^n x<2\cdot3^n}}
             W_n(x)^{-p}2^{-(s-p)t_n(x)} .                     \tag{3}
$$
Indeed for each sampled word the least odd endpoint in its
cylinder determines a unique positive odd ancestor $x$, and
these are exactly the terms of the sum. The probability of
the word is $(2^s-1)^n2^{-s t_n}$, and $H_n=2^{t_n}/W_n$.
This is the bijection from [Moment §2](Moment.md).

For a contributing $x$, put $b=\lfloor\log_2 x\rfloor$.
The endpoint cutoff implies
$2^{t_n}>W_n/2\ge2^{b-1}$, so $t_n\ge b$.
Let $j=b-E_b(x)$, $m=n-j$. Then $0\le j\le n$ and
$$
       t_n=b+m+f,\qquad
       f\ge E_m(T^b x)\ge0,\qquad H_n\le2^{m+f}.               \tag{4}
$$
Here $f$ counts all even departures between dates $b$ and $t_n$.
In (3) the term of $x$ is at most
$$
        \theta^{-1}\pi_j(x)\, 2^{(p-p_0)m}2^{-(s-p)f},         \tag{5}
$$
where the probability $\pi_j$ is (1) of Postfix. Indeed
$W_n\ge 2^b$ and
$(2^s-1)^j2^{-s b}=\theta^{j}(1-\theta)^{b-j}$.

Already for $p=0$, (4)–(5) imply
$$
 \Pr(H_n\ge 2^u)\ll_s
   \begin{cases}
     \theta^u & 0\le u\le n,\\
     \theta^n 2^{-s(u-n)} &u\ge n.
   \end{cases}                                                 \tag{6}
$$
Sum $\theta^m2^{-s\max(0,u-m)}$ over $0\le m\le n$ and use
$2^s\theta>1$. This alone bounds the moments below $p_0$ but
loses a factor $O(1+n)$ at equality.

## 3. At and above the threshold

Fix $p<s$, $A\ge0$. Multiply (5) by
$(1+\log^+ H_n)^A$. Since
$(1+m+f)^A 2^{-(s-p)f}\ll_{s,p,A}
 (1+m)^A 2^{-(s-p)f/2}$, (4) bounds the full expectation by
a constant times
$$
            \sum_{j+m=n}(1+m)^A 2^{(p-p_0)m} F(j,m),           \tag{7}
$$
using $F$ of Postfix with $t=(s-p)/2$. We can sum over all
positive starts in $\pi_j$ for this upper bound.

At $p=p_0$ and $A=0$, (3)–(5) of Postfix give a uniform
bound. Indeed each positive $r=\min(j,m)$ occurs at most twice.
At the exceptional parameter, on a dyadic block
$R\le r<2R$ the ordinary terms are $O(R^{-2})$ in sum and
the exceptional terms sum to $O(\log^6(2R)/\sqrt R)$.
Both are summable over powers of two. The at most two terms
with $r=0$ are harmless. This proves the elementary part.
Use $H_n>1/2$ for lower bounds.

For logarithmic factors we also use, for each $B>0$,
$$
             F(j,m)\ll_{B,t,\theta}
                           \left(\frac{1+j}{1+n}\right)^B .    \tag{8}
$$
Indeed $\log(T^b x+1)=O(1+b)$ by the shifted multiplier
bound. Apply [Growth (1)](Growth.md) at $T^b x$, obtaining an
upper bound of order $((1+b)/(1+b+m))^B$ on the discount.
Now $b\ge j$, and $1+b$ has the law of a sum of $j+1$
independent geometric waiting times, so its $B$th moment is
$O_{B,\theta}((1+j)^B)$.

For any fixed $0<\epsilon<1$, (8) gives
$$
      (1+m)^A F(j,m)\ll
              (1+r)^A F(j,m)^{1-\epsilon}.
$$
This is immediate for $r=m$ and otherwise follows by using
(8) on $F^\epsilon$ with $B=A/\epsilon$. For $p=p_0$ sum
as before, choosing $\epsilon$ sufficiently small so that
$A<(1-\epsilon)/2$ at the exceptional parameter. At all
other parameters the exponential bound in $r$ allows every
$A$. This proves the logarithmic improvements.

For $p>p_0$, take $A=0$ in (7) and use (8). After extracting
$2^{(p-p_0)n}(1+n)^{-B}$, the remaining sum is bounded by a
constant times $\sum_{j\ge0} 2^{-(p-p_0)j}(1+j)^B$. This proves
(1).

## 4. A higher order and growth

Suppose $\sup_n\mathbb E H_n^p<\infty$ for some $p>p_0$,
decreasing $p$ if necessary to have $p<s$. For odd $x$ put
$e_n=t_n(x)-n$. Since $S^n x+1\le (3/2)^n(x+1)$, we have
$W_n(x)\le2^{e_n}(x+1)$. Any contributing term of (3) is
therefore at least
$$
                    (x+1)^{-p}2^{(p-p_0)n-s e_n}.
$$
Thus $e_n\ge c n-C(1+\log x)$ for some $c,C>0$. The same
inequality holds after increasing $C$ for excluded odd starts
since $S^n x\ge2\cdot3^n$ forces $x+1\ge2^{n+1}$.

In the first $l$ shortcuts from an odd start, the number $d$
of completed odd returns satisfies $d\ge l-E_l(x)-1$ and
$e_d\le E_l(x)$. This yields (2), adjusting constants.
Initial even steps already count toward (2), so it holds for
all starts.

Conversely suppose (2) and $\theta\ne1/\gamma$, where
$\gamma=\log_2 3$. Fix $t=(s-p_0)/4>0$ in Postfix.
If $m\ge C_0(1+j)$ for a sufficiently large fixed $C_0$,
then $F(j,m)\ll e^{-c' m}$. Indeed (2) at $T^b x$ gives
$E_m(T^b x)\ge c m-C'(1+b)$. Under $\pi_j$ the probability
that $C'(1+b)>c m/2$ is exponentially small in $m$, by a
binomial tail bound for the number of successes before this
many trials. Outside this range of $m$, (3) of Postfix
already gives the same exponential estimate with adjusted
constants. Hence for $p>p_0$ sufficiently close to $p_0$,
$(s-p)/2\ge t$ and the exponential discount absorbs
$2^{(p-p_0)m}$ in (7). This proves the converse.

## 5. Quantitative refinement

With [Scales (1)](../grid/Scales.md) the factor $(1+n)^{-A}$
in (1) may be replaced by
$$
                 \exp(-c_{s,p}\log n\log\log n)
$$
for $n\ge3$. Indeed in (7) with $A=0$, discard $j>n^{1/4}$
at cost $O(2^{-(p-p_0)n^{1/4}})$ after dividing out
$2^{(p-p_0)n}$. For smaller $j$ the probability $b>n^{1/2}$
under $\pi_j$ is at most $C e^{-c\sqrt n}$ by the binomial
tail bound. Otherwise $m/(1+\log(T^b x+1))\gg\sqrt n$, and
the count of even departures given by Scales is at least
$c\log n\log\log n$. Sum the resulting estimate with weights
$2^{-(p-p_0)j}$.

For $\theta\ne1/\gamma$ the logarithmic factor at the endpoint
$p=p_0$ can similarly be raised to
$\exp(c_s\log u\log\log u)$ with $u=3+\log^+H_n$ and
sufficiently small $c_s>0$. In (5), $\log^+ H_n\le(m+f)\log2$.
Absorb the growth in $f$ by half the exponential discount, using
$3+m+f\le2\max(3+m,3+f)$. The required bound then follows
from (7) with $(1+m)^A$ replaced by
$\exp(C c_s\log(3+m)\log\log(3+m))$. For $j\ge n^{1/4}$
use (3) of Postfix, giving exponential decay in $m$ up to
$m=j$ and at least $\exp(-c n^{1/4})$ beyond. For smaller $j$
use the preceding argument, absorbing also the factor $n$ for
the number of summands.

# Information in a unit cylinder

**PROPOSED written theorem.** This note records the entropy
counterpart of [POWER](POWER.md). We use its notation and
inputs. Use natural logarithms, $U_n=U\bmod3^n$ and
$M=2\cdot3^{n-1}$. With $G$ a vector of three independent
standard normal variables put
$$
               c_* = \mathbb E\log(2|G|).
$$
The constant below uses the Maxwell law of
[PULSES §3–4](PULSES.md), with its stated inputs. The bounds
for the conditional entropy in (2) do not require that law.

Under $\mathbf P_1$ of [JOINT](JOINT.md) we have
$$
 \boxed{\begin{split}
      H(U_n\mid v=0)&=\log M-\tfrac12\log n-c_*+o(1),\\
      H(U_n)&=\log M-\tfrac12\log n-c_*+H(v)+o(1).
 \end{split}}                                                       \tag{1}
$$
Here v has probabilities $(2/3)3^{-l}$ at $l\ge0$. For
$0\le b\le n$ we have, with absolute constants,
$$
 \boxed{\begin{split}
      H(v,X_b\mid U_n)
          &=\tfrac12\log\frac{1+n}{1+n-b}+O(1),\\
      H(v,X_b\mid U_n)&\ll ((1+b)/n)^c\qquad (b\le n/2)
 \end{split}}                                                       \tag{2}
$$
for some $c>0$. The same bounds hold under conditioning on
$v=0$. Recall that $X_b$ is equivalent to the integer root
and the entire inverse list of b gaps. In particular the
uncertainty in half of that list is bounded independently
of n, even though its unconditional entropy grows linearly.

## 1. Conditional on the unit event

Until §3 take all probabilities given $v=0$. The source
$X_n$ has mass at most $C/(M(1+D)^2)$ at each point with
lift $D=\lfloor X_n/2\rfloor$. In particular
$$
                  H(X_n)=\log M+O(1),\qquad H(D)=O(1).
$$
The lower bound follows by the maximum atom and the upper
bound by recording D and the numerator residue. If E is
any event of probability p positive, then
$$
 \begin{split}
 H(X_n\mid E)&\ge\log M-O(\log(2/p)),\\
 H(D\mid E)+\mathbb E[\log(1+D)\mid E]&\ll \log(2/p),\\
 H(L_n\mid E)&\le\tfrac12\log n+O(\log(2/p)).
 \end{split}                                                       \tag{3}
$$
Indeed use the maximum atom divided by p and the tail
$\Pr(D>d\mid E)\ll\min(1,1/(p(1+d)))$, comparing entropy
to the probabilities proportional to $(1+d)^{-2}$.
The clock has centered second moment $O(n/p)$ around
$2n$ by [JOINT (7)](JOINT.md), with the fixed cost of
conditioning on $v=0$. For the entropy upper bound compare
to probabilities proportional to
$[1+p(l-2n)^2/n]^{-1}$ on the integers, using
$\log(1+t)\le t$ for $t\ge0$.

From $U_n,L_n,D$ recover $X_n$ exactly by POWER (2). Hence
$$
           H(U_n\mid E)\ge
                  \log M-\tfrac12\log n-O(\log(2/p)).             \tag{4}
$$
On the other hand POWER (3) and (3) here give
$$
    H(U_n,X_b\mid E)\le
           \log M-\tfrac12\log(1+n-b)+O(\log(2/p)).               \tag{5}
$$
Condition first on D and bound entropy by log support size.

At $p=1$, subtracting (4) from (5) proves the upper bound
in the first line of (2). Conversely, given $X_b$ only
$L_n-L_b$ remains to determine $L_n$. This difference has
second moment $O(n-b)$ around $2(n-b)$ by the grid shift in
JOINT (3) and its estimate (7), used before conditioning
on $v=0$. Its entropy is at most
$\tfrac12\log(1+n-b)+O(1)$. Thus
$$
       H(U_n,X_b)\ge H(X_n)-\tfrac12\log(1+n-b)-O(1).
$$
Subtract (5) at $b=0,p=1$, dropping $X_0$, to obtain the
matching lower bound.

For $b\le n/2$, use the error event of the decoder in POWER
as E. Recording this event costs $O(p\log(2/p))$. On its
complement the information needed for $X_b$ given $U_n$
is zero. On E subtract (4) from (5), giving
$O(\log(2/p))$ conditional entropy. Use POWER (1) and
decrease the exponent, with zero error handled directly.
This proves the second estimate. The rare-event bounds are
needed because the alphabet is infinite.

## 2. The additive entropy constant

Let $W_n$ denote the density of the law of $U_n$ **relative
to uniform on the unit group**. At the sampled $U_n$ this is
a random variable of mean equal to the second moment of
the density under uniform sampling. We have
$$
                 W_n(U_n)/\sqrt n\Longrightarrow 2|G|.            \tag{6}
$$
To check the normalization, draw the marked $x=X_n$ under
$\nu_n$ and put $u=3^n x\bmod 3^n$, $t_0=L_n(x)$.
Here $L_n(x)$ denotes the n forward gaps as in TRIADIC.
The density is
$$
     W_n(U_n)=
      2\sum_{k\in\mathbb Z}\sum_{x'\in X_n(2^k u)}
                    f(x')1_{\{L_n(x')=t_0+k\}},
$$
where the inner notation denotes the lift row as in TRIADIC.
Indeed the stationary mass of each point times M is $2f(x')$,
and a contributing term determines its own unique k.
After division by $\sqrt n$, the sum without the initial
factor two agrees with PULSES (5) up to an error tending
to zero in every fixed finite moment. This is exactly the
discarded contribution from equal shifted clocks with
unequal labels in PULSES §2, using its unweighted $\nu_n$
case. PULSES §3–4 gives (6) with convergence of positive
moments.

The negative logarithm needs separate control. For
$0<\epsilon<1$ and $d\ge1$, (3) of POWER at $b=0$ gives
$$
 \Pr\{W_n(U_n)<\epsilon\sqrt n\}
       \ll d^{-1}+\epsilon(1+d)^{3/2}.
$$
Indeed discard $D>d$, then sum the maximum allowed mass
$\epsilon\sqrt n/M$ over the union of the possible images.
Take $d=\lceil\epsilon^{-2/5}\rceil$. This gives uniform
integrability of the negative logarithm, while (6) with
moments handles the positive part. Since
$H(U_n)=\log M-\mathbb E\log W_n(U_n)$ in the present
conditioning, this proves the first line of (1).

## 3. All valuations

Use the exact construction of POWER §3 with a fresh
unit-conditioned sample, denoted by a superscript zero,
independent of $v$, and put $i=L_v(y_0)$ for the ordinary
forward elapsed time from its root. We have
$$
                 U_n=2^{-i} U_n^0\pmod{3^n}.
$$
The uncertainty of $U_n$ given $v,U_n^0$ is at most
$H(y_0\mid U_n^0)=o(1)$ by §1 at zero gaps. Conversely
$H(v,U_n^0\mid U_n)=o(1)$. Indeed POWER §2–3 recovers
$(v,y_0)$ from $U_n$ with probability tending to one,
and these variables determine i. Their joint entropy
is finite. For any fixed countable label of finite entropy,
vanishing error gives vanishing conditional entropy:
truncate to a finite alphabet with one overflow symbol,
use the finite error bound there, then let the entropy
tail decrease to zero. The chain rule and independence
now prove the second line of (1).

For (2) first supply $v,y_0$ as extra information.
Their supply costs bounded entropy, and they convert
$U_n$ into $U_n^0$. Given these variables, $X_b$ is
equivalent to $X^0_{(b-v)_+}$, since the first v gaps
are determined and $X^0_0=y_0$. Removing the extra
conditioning on $y_0$ at each fixed v likewise costs
bounded entropy on average. The first estimate of (2)
follows from §1 since replacing b by $(b-v)_+$ changes
the logarithm by at most $\log(1+v)$.

For the power bound, the cost $H(v,y_0\mid U_n)$ itself
has a power saving in n. The error for these two labels
in POWER is $O(n^{-c_1})$ for some $c_1>0$ at $b=0$.
On any event of probability p positive their conditional
entropy is $O(\log(2/p))$ by the geometric and quadratic
tail bounds as in (3). Record the error event and decrease
the exponent as in §1. Now invoke the second estimate of
§1 at each $(b-v)_+\le b$ and average over v. This
finishes (2).

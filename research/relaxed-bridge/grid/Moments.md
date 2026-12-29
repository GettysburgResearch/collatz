# The remaining moment orders and the low-entropy local spectrum

**Explore · PROPOSED, source-qualified.** Use [Local](Local.md)
and [Spectrum](Spectrum.md). The $q>1$ exponent is an existing
proposal in [PR 248, Fourier (23)][fourier]. We use it under
that qualification. The $q\le1$ calculation, including negative
orders, uses no $q>1$ formula. All tilts lie strictly between
zero and one.

## 1. Pressure at all orders

Use $D=\log3$, $L=L_\theta$, $H(a_*)=D$ and the other notation
in Local. Only **unit** cylinders are included in the sum
$$
   P_\theta(q)=\lim_n\frac1n\log
       \sum_{y\in(\mathbb Z/3^n)^\times} m_\theta(n,y)^q.
$$
Every such mass is positive. Set
$$
 W(q)=q\log\theta-\log(1-(1-\theta)^q)\quad(q>0),\qquad
 a_q=(1-(1-\theta)^q)^{-1},\qquad
 q_0=\frac{\log(a_*/(a_*-1))}{t_\theta}.
$$
The proposed exponents are as follows.

* For $q>1$, $P_\theta(q)=\max((1-q)D,W(q))$ by
  [Fourier (23)][fourier].
* For $q\le1$ and $\theta\le\theta_*$, $P_\theta(q)=(1-q)D$.
* For $q\le1$ and $\theta>\theta_*$, one has $0<q_0<1$ and
  $$
       P_\theta(q)=
        \begin{cases}
         D-qL(a_*) & q\le q_0,\\
         W(q) & q_0\le q\le1 .
        \end{cases}                                             \tag{1}
  $$

These are exponential rates. For example the equality
$P_\theta(2)=-D$ by itself does not assert a bounded second
moment of the cylinder densities.

## 2. Proof for $q\le1$

When $\theta\le\theta_*$ use [Local (2)](Local.md) for the
lower bound at $0<q<1$, and concavity with total mass one
for the upper bound. For $q<0$ the inequalities reverse by
convexity and decreasing powers. The cases $q=0,1$ are immediate.

Now suppose $\theta>\theta_*$. Uniformly in unit cylinders,
$$
                 m_\theta(n,y)\ge e^{-nL(a_*)-o(n)}              \tag{2}
$$
by [OptimalSupply §5](../exceptions/OptimalSupply.md) and
[Local (1)](Local.md). To bound the sum from above at
$0<q\le q_0$, first take $q=q_0$. For any $q>0$ the function
$H(a)-qL(a)$ on $a\ge1$ has maximum $W(q)$ attained at $a_q$.
In particular $a_{q_0}=a_*$, and at $q_0$ the inequality
$(\sum v_i)^{q_0}\le\sum v_i^{q_0}$ for nonnegative terms
bounds the log sum divided by $n$ by $W(q_0)=D-q_0 L(a_*)$.
Interpolation with the number of cells gives the upper
bound in (1) at smaller positive orders. For the lower
bound use (2). For $q<0$, (2) gives the upper bound.
The $q_0$ upper bound shows that the number of cells with
mass above $\exp(-n(L(a_*)-\epsilon))$ is at most
$\exp(n(D-q_0\epsilon))$. Thus almost all cells contribute
the required negative-order lower bound as $\epsilon\downarrow0$.

For $q_0<q<1$ we again have the unrestricted word upper bound
$W(q)$. Put $a=a_q<a_*$. Take a fixed dictionary from
[Spectrum §3](Spectrum.md) of length $l$ with total $u$,
size $M$, and approximate mean $a$. At depth $n=kl+r$,
$0\le r<l$, retain $k$ full words followed by $r$ ones. Each
resulting string gives a unit cylinder with at least its word
mass. No cylinder can receive more than $\exp(o(n))$ strings
by Returns as applied in Spectrum §3 to the first $kl$ trits.
Thus the lower exponent is at least $l^{-1}\log M-qL(u/l)$.
Take better dictionaries to reach $H(a)-qL(a)=W(q)$.
This proves (1), including continuity at its break.

## 3. Hausdorff and packing dimensions above the entropy threshold

For $\theta\ge\theta_*$ the full range of lower exponents
$d_\theta$ and of exact exponents $d_\theta=d^+_\theta$
is $[L(1),L(a_*)]$. For $1\le a\le a_*$ both corresponding
level sets at $L(a)$ have Hausdorff dimension $H(a)/D$.
The exact exponent set has packing dimension $H(a)/D$ as well.

First, (2) holds also at equality of tilts and gives the upper
end of the range. For $q>1$ we have $W(q)\ge(1-q)D$ since
$W(1)=0$ and $W'(1)=-H(1/\theta)\ge-D$ by convexity.
A maximum atom is at most the $q$-norm. Letting $q\to\infty$
gives the lower end $L(1)$.

For $1<a\le a_*$ choose $q=H'(a)/t_\theta\ge q_0$ so that
$a_q=a$. Then $P_\theta(q)=W(q)$ by §1. In particular
$$
 \#\{y\bmod3^n:m_\theta(n,y)\ge\exp(-n(L(a)+\epsilon))\}
                \le\exp(n(H(a)+q\epsilon+o(1))).               \tag{3}
$$
Here and below only unit cylinders are counted. The limsup
and eventual covers from Spectrum §2 prove both upper bounds.
For $a=1$ take $a\downarrow1$ in the upper bounds for
$d_\theta\le L(a)$ and $d_\theta^+\le L(a)$.

For the reverse bound use the measure $\lambda$ constructed
in Spectrum §4 at $a=b$. It has cylinder masses at most
$\exp(-nH(a)+o(n))$ and is supported on codes with
$S_n=an+o(n)$. Thus $d^+_\theta\le L(a)$ there by the
single-word bound. For $a>1$, applying (3) with $-\epsilon$
in place of $\epsilon$ gives summable $\lambda$-mass for
$d$-level fluctuations below $L(a)-\epsilon$ at depth $n$.
This proves an exact limit almost surely for $\lambda$,
as well as the dimension lower bound. For $a=1$ take the
all-ones code, using the maximum-atom estimate. This proves
nonemptiness even at dimension zero.

## 4. The intermediate tilts

Let $1/2<\theta<\theta_*$. Then $W'(1)<-D$ and
$W(q)-(1-q)D$ is strictly convex and eventually positive
since $\theta>1/3$. Let $q_c>1$ be its second zero, and
put $a_c=a_{q_c}$. For $1<a\le a_c$, the proof of §3
applies unchanged since $P_\theta(q)=W(q)$ for $q\ge q_c$.
[Local (6)](Local.md) covers $a\le\gamma$ for this tilt.
The packing upper bound for exact limits there follows too.
Indeed, if $A=a\le\gamma$ and $d^+_\theta=d_\theta=L(a)$,
the pointwise finite-depth comparison with the fair law in
Local §4 and its lower exponent $\min(D,A\log2)$ give
$$
         L(a)\ge\min(D,A\log2)+(t_\theta-\log2)B
                                     +L(1)-t_\theta.
$$
It follows that $B=a$, so Spectrum §2 applies.

The value $D$ holds with a limit on a full Haar set by
(2) of Local and total mass one. We do not derive the
intermediate local level sets between $L(\max(\gamma,a_c))$
and $D$ when this leaves a gap. In particular interpolating
moment exponents does not establish the Hausdorff lower bound.
[Local §3](Local.md) shows an explicit failure of this type
of inference at the fair tilt.

[fourier]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/FOURIER.md

# Changing a formal parameter for a dilation and all rotations

**Proposed written lemma.** This is a nonlinear version of the
[scalar descent](DESCENT.md) step. It works with arbitrary
Laurent series as coefficients, and with ordinary composition
of power series in an auxiliary variable t. It is used in
[the algebraic independence argument](ALGEBRAIC.md).

Let $k=\overline{\mathbb F}_2$, $L=k((X))$, $\sigma X=X^3$ and
$\rho_\zeta X=\zeta X$ for all roots of unity of 3-power order.
These maps fix k and act only on coefficients of t-series.
Let $p=2^c$, $c\ge1$, and $m=|3-p|$. On $L_m=k((X^{1/m}))$
use the unique m-th roots in the same group for the rotations.
Write $A\circ B=A(B(t))$.

Suppose $V_\zeta\in tL[[t]]$ have order one in t, and
$U\in t^p L[[t^p]]$ has order p. Assume
$$
 \begin{aligned}
  V_{\eta\zeta}&=(\rho_\eta V_\zeta)\circ V_\eta,\\
  (\sigma V_{\zeta^3})\circ U&=(\rho_\zeta U)\circ V_\zeta.           \tag{1}
 \end{aligned}
$$
There exists $R\in tL_m[[t]]$ of order one such that
$$
   V_\zeta\circ R=\rho_\zeta R,\qquad U\circ R=(\sigma R)(t^p).       \tag{2}
$$
We make no algebraicity claim for R and impose no uniform bound
on the X-poles as the t-index increases.

## 1. Linear term

Changing parameter by H of order one replaces the data by
$$
    (\rho_\zeta H)^{-1}\circ V_\zeta\circ H,\qquad
    (\sigma H)^{-1}\circ U\circ H .
$$
The inverses are compositional. This preserves (1), including
membership of the new U in $t^p L_m[[t^p]]$ since p is a power of two.

Write $v_\zeta=[t]V_\zeta$, $u=[t^p]U$. We have
$$
   v_{\eta\zeta}=(\rho_\eta v_\zeta)v_\eta,\qquad
   (\sigma v_{\zeta^3})u=(\rho_\zeta u)v_\zeta^p.
$$
The X-valuations of $v_\zeta$ vanish, as they are a homomorphism
of a torsion group to the integers. Their constant terms
$\chi(\zeta)$ form a character. If $b=\operatorname{ord}_X u$,
then $\chi(\zeta)^{3-p}=\zeta^b$. Every value of the character
has 3-power order, so $\chi(\zeta)=\zeta^{b/(3-p)}$.
Change by $X^{b/(3-p)}t$. The leading rotation coefficients are
now units with constant term one and the leading dilation
coefficient is a unit.

We can make all the leading rotation coefficients identically
one by a further change $g(X)t$ with g a unit. Indeed suppose
they agree with one up to but excluding exponent $s>0$ in
$m^{-1}\mathbb Z$. Write $w_\zeta$ for the coefficient at s.
Then $w_{\eta\zeta}=\eta^s w_\zeta+w_\eta$, so by commuting
the two rotations, $w_\zeta=(\zeta^s-1)h_s$ for one $h_s\in k$.
Some $\eta^s$ differs from one since s is nonzero. The change by
$(1+h_s X^s)t$ kills all these errors. The product converges in
the X-adic topology. The transformed leading u is invariant
under all rotations, hence is a nonzero constant. A final
constant rescaling of t makes it one since k is algebraically closed.

## 2. Higher terms

For an ordinary integer $d\ge2$ suppose at this stage
$$
    V_\zeta=t+v_\zeta t^d+O(t^{d+1}),\qquad
    U=t^p+u t^{pd}+O(t^{p(d+1)}).
$$
Read (1) at the indicated first possible error indices. Since
the p-th power has no cross terms,
$$
  v_{\eta\zeta}=\rho_\eta v_\zeta+v_\eta,\qquad
  \sigma v_{\zeta^3}+v_\zeta^p=\rho_\zeta u+u .                    \tag{3}
$$
This is the additive system in [scalar descent §2](DESCENT.md).
We include the Laurent-series step. For every nonzero
$s\in m^{-1}\mathbb Z$, commuting the rotations gives coefficients
$h_s\in k$ with $[X^s]v_\zeta=(\zeta^s-1)h_s$. The constant
term of each $v_\zeta$ is zero by odd torsion. Taking a rotation
with $\zeta^s\ne1$ in the second equation gives
$$
                     h_{s/3}+h_{s/p}^p=[X^s]u                     \tag{4}
$$
for all nonzero s, interpreting off-lattice indices as zero.

For $a<0$ compute $h_a$ by (4) at $3a$, continuing with
$3a/p$ as long as that exponent belongs to the lattice.
The process stops after at most $v_p(ma)$ such divisions,
where $v_p$ here counts powers of p dividing a nonzero integer.
If $h_a\ne0$, some $3a(3/p)^i$ sampled in u must be one of
its finitely many negative exponents. The numerator over m
is divisible by $3^{i+1}$ since p is coprime to three.
Thus i is bounded and there are only finitely many possible a.
Choose $h_0$ solving $h_0+h_0^p=[X^0]u$. We now have
$h=\sum_s h_s X^s\in L_m$ with
$$
                 \rho_\zeta h+h=v_\zeta,\qquad
                 \sigma h+h^p=u .
$$
Changing parameter by $t+h t^d$ removes the displayed terms of
both series simultaneously. Iteration converges t-adically by
strict increase of d. The composite of all the changes is R
as in (2).

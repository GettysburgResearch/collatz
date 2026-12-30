# One random low bit of the base of a square

**Explore · PROPOSED · source-qualified.** This combines
[Prefixes (P12–14)](Prefixes.md) with [Probes (P8–10)](Probes.md).
It requires the stronger comparison below. Neither the
marginal Walsh degree bound nor the prefix variance by itself
would locate the degree **inside** a prescribed suffix.

## 1. A finite test at a single edge

Use the shortcut map and a uniform integer V in
$[2^n,2^{n+1})$. Fix $a\ge2$ integral. Let
$$
 B(V)=\mathbf1\{V^a\text{ visits 1 by date }5an\}.
$$
One may instead take eventual success. Choose integers
$n^{.999}\le b=o(n)$, for example $b=\lceil n^{.999}\rceil$,
and let I be uniform on $0,\ldots,b-1$ independently of V.
Write $\oplus$ for exclusive or, so $V\oplus 2^I$
**flips** exactly one bit. Put
$$
        D_n=\Pr\{B(V)\ne B(V\oplus2^I)\}.
$$
Then
$$
 \boxed{\quad \text{Collatz holds}\iff\liminf D_n=0.\quad}       \tag{E1}
$$
In fact under any failure $\liminf D_n>0$ for every such b.
For $a=2$ this uses two squares, a deadline of $10n$
shortcuts and bases at distance at most $2^{b-1}$.
The conclusion also holds for a uniformly chosen bit
after omitting any $o(b)$ of the available positions.
It does not specify that the **lowest** bit is influential.

With a uniformly chosen subset of $m_n\to\infty$ of these
b positions **redrawn** independently and fairly instead,
call the resulting base $V'$. Write $v=d_1(1-d_1)$ and
$A(s)=(2/\pi)\arcsin\sqrt{s}$. Then
$$
       \Pr\{B(V)\ne B(V')\}\to 2v(1-A(1/a)).                    \tag{E2}
$$
For squares this is v. No upper bound driving (E1) to zero
is obtained here. The nonzero alternative for $D_n$ follows
without an effective lower constant.

## 2. The conditional degree bound

Set $R=\lfloor V/2^b\rfloor$ and $u=V\bmod 2^b$.
Write $B_R$ for the Boolean function on the b-bit cube
with prefix R, using the uniform conditional probability.
For **every** integer $k=o(b)$ the normalized conditional
Walsh coefficients obey
$$
 \boxed{\quad \mathbb E_R
      \sum_{1\le |S|\le k}|\widehat B_R(S)|^2=o(1).\quad}         \tag{E3}
$$
The omitted constant may have positive limiting variance.

Take a weight $L(V)$ of Walsh degree at most k in u on each
prefix, with conditional mean zero and conditional squared
norm at most one. The coefficients can vary arbitrarily with
R. We show uniformly that $\mathbb E L(V) B(V)=o(1)$.
Taking the conjugate of the projection on those degrees
proves (E3).

Write the weight as a sum of terms $L_j(R)e(\alpha_j V)$
with $\alpha_j$ a multiple of $2^{-b}$, $|L_j|\le1$, allowing
scalar multipliers of total absolute value $\exp(o(b))$.
Indeed expand in the at most $\sum_{r\le k}\binom br$
Walsh characters, with coefficients of modulus at most one
on each prefix. Then use [Probes §3](Probes.md) at length b
for each character. Let C be an upper bound for this total
with $\log(2+C)=o(b)$, independent of L. Choose real M with
$$
    n^{.9988}+\log(2+C)=o(M),\qquad M=o(b).
$$
This is possible since $b\ge n^{.999}$. Put $X=2^n$,
$\epsilon=100(a+1)M/n=o(1)$, so $\epsilon\ge n^{-.0014}$
eventually. Couple U uniform real in $[X,2X)$ with
$V=\lfloor U\rfloor$. As in Prefixes use
$$
       W=V^a+B_0,\qquad Y=\lfloor U^a\rfloor,
$$
where $B_0$ is independent uniform integral on
$[0,\lfloor X^\epsilon\rfloor)$.

## 3. Allowing a linear phase inside each cell

For any $|L_0(R)|\le1$ and real $\alpha,\beta$ we have
$$
 \left|\mathbb E L_0(R)e(\alpha V)
                  \big(e(\beta W)-e(\beta Y)\big)\right|
                              \ll_a 2^{-c_a M}                  \tag{E4}
$$
with $c_a>0$. Reduce $|\beta|\le1/2$.
For $|\beta|>X^{-\epsilon/2}$ sum out the shift on W.
For Y **condition on V**, leaving a unit interval in U
where the density of $U^a$ is decreasing and bounded by
$1/(aX^{a-1})$. Summation by parts after rounding costs
$O(1/(|\beta|X^{a-1}))$. If $|\beta|X^{a-1}<2^{-M}$,
the coupled phases agree to $O_a(2^{-M})$ since
$X^\epsilon\le X^{a-1}$ eventually.

In the other cases drop rounding at cost $O(X^{-\epsilon/2})$.
For either law it suffices to bound
$$
 \mathbb E_V L_0(R)e\big(\alpha V+\beta(V+r)^a\big)
$$
uniformly for $0\le r\le1$, summing out the independent
shift on W and integrating r on Y. Average translations
of V by $1\le j\le J=\lfloor2^{3M}\rfloor$ **inside the
phase only**, at cost $O(J/2^b)$ by the boundary count
in Prefixes §2. Cauchy–Schwarz eliminates $L_0$.
For $|j-l|>2^{2M}$ the squared average uses the phases
$$
   \alpha(j-l)+\beta\big((V+j+r)^a-(V+l+r)^a\big).
$$
The linear twist has become constant. Every nonconstant
coefficient has modulus at most
$O_a(X^{-\epsilon/2}(J+1)^a)\le2^{-M/2}$ eventually.
The coefficient at degree $a-1$ has modulus
$a|j-l||\beta|$, which after scaling by $X^{a-1}$
exceeds $2^M$. Thus [Moving powers §2](MovingPowers.md)
at fixed degree with parameter $M/n$ gives $O_a(2^{-c'_a M})$,
as in Prefixes §2. The other pairs cost $O(2^{-M})$.
Taking the square root proves (E4).

## 4. Removing the predictable part

As in Prefixes §2, (E4) with constant weight suffices for
(G3) and hence [Probes (P10)](Probes.md). Use that polynomial
for the finite deadline test or eventual success.
Each replacement against L costs $o(1)$ by Cauchy–Schwarz.
The remaining comparison by (E4) costs
$O_a(C\exp(O_a(n^{.997}))2^{-c_a M})=o(1)$.
The shift on W is removable at cost $o(1)$ also against
L by the same merger and Cauchy–Schwarz argument of Probes
§2, since $\epsilon\to0$ and $\epsilon\ge n^{-.0014}$.
On Y one can replace late success by eventual success f
using the bounded marginal density as in (P14). Therefore
$$
              \mathbb E L(V)B(V)=\mathbb E L(V)f(Y)+o(1).
$$

Here the right side can still retain variation across
prefixes. However
$$
 \|\mathbb E(f(Y)\mid V)-\mathbb E(f(Y)\mid R)\|_2^2=o(1).        \tag{E5}
$$
Indeed the two nested projections have the **same**
limiting squared norm, $d_1^2+v A(1/a)$, by
[Prefixes §3](Prefixes.md) with real cell lengths in U
equal to 1 and $2^b$ respectively. Both have limiting
revealed fraction one. The lower bound on b in that file
is needed in the discrete comparison of §2 only. For the
real projection in §3 the cell of length one simply gives
$h=2^{-n}$ and $\log_2 K_\pm/(an)\to1/a$, with the same
low and high estimates. This is where $b=o(n)$ matters.
Use (E5), $\mathbb E(L\mid R)=0$ and Cauchy–Schwarz to
finish (E3).

## 5. Edges, redraws and queries

By (P12) the total expected squared mass of the nonconstant
conditional coefficients tends to $w=v(1-A(1/a))$.
The exact flip identity is
$$
       D_n=4\mathbb E_R\sum_{S\ne\varnothing}
                     (|S|/b)|\widehat B_R(S)|^2.
$$
Thus if $w=0$ then $D_n\to0$. If $D_n\to0$ on a subsequence,
choose $k=\lceil b\sqrt{D_n}+\sqrt b\rceil$ there.
The mass above k is at most $D_n b/(4k)=o(1)$ and the
rest tends to zero by (E3), extending k by zero elsewhere.
So $w=0$, which implies convergence by [Components](Components.md).
Removing $o(b)$ positions changes $D_n$ by $o(1)$.
This proves (E1). For (E2) use the probability of missing
S as in Probes §4, with $k=\lfloor b/\sqrt{m_n}\rfloor$.
This leaves only the conditional constant in the covariance
up to $o(1)$.

Lastly even given R for free, $o(b)$ expected classical or
quantum bit queries cannot improve prediction by a fixed
amount over the **optimal prefix-dependent** rule. For a
sublinear cap the acceptance polynomial in the suffix bits,
centered on each prefix, is an allowed weight for (E3).
Replace the answer by its conditional mean in the success
probability, then optimize on the prefix. Truncation handles
expected cost as in Probes. The prefix-only optimum can
differ from the global majority probability.

For squares there is even a strict prefix advantage under
failure. Write $p=\min(d_1,1-d_1)$ and q for the conditional
probability given R of the less likely limiting bit, breaking a
tie arbitrarily. Then $\mathbb E q\to p$ and by (P12),
$\mathbb E q^2\to p^2+p(1-p)/2$. Hence the improvement
over always predicting its complement has lower limit at
least $p^2$, since
$$
           \mathbb E(2q-1)_+\ge\mathbb E q(2q-1)\to p^2.
$$
The same lower limit holds against the finite global optimum
among constant predictions. The extra queries discussed
above cannot add a further fixed advantage.

[Finite checks](check_probes.py) include the flip identity
on every prefix cell for small squares and cubes, independently
counting edges and computing Walsh coefficients. They make
no test of the limiting claim.

## 6. Consecutive squares and arbitrary short strides

The same proof forces many changes even **without** random
bit flips. Put $H=2^b$, take any positive integer
$h=h_n$ with $\log_2 h=o(b)$ and keep $w=v(1-A(1/a))$.
Then
$$
 \#\{X\le V<2X-h:B(V)\ne B(V+h)\}
                  \ \ge\ (4w-o(1))\,hX/H .                     \tag{E6}
$$
For example under any failure, with $a=2$, $h=1$,
$b=\lceil n^{.999}\rceil$, there are at least
$(2d_1(1-d_1)-o(1))2^{n-b}$ changes between **consecutive
squares** on each sufficiently large octave of bases.
This applies to actual eventual outcomes and separately
to the finite deadlines. For the former outcomes even
a bound $o(2^{n-b})$ on a subsequence would prove Collatz.
For the latter we have no corresponding necessity at this
scale under convergence.

To prove (E6) put $Z=V\bmod h$. Then
$$
 \mathbb E\left|\mathbb E(B\mid R,Z)-\mathbb E(B\mid R)\right|^2
                                                       =o(1).
$$
Indeed take the difference of conditional means as L in
§§2–4. It is bounded by one and has conditional mean zero
given R. For each prefix expand it on the h residues by
the discrete Fourier formula. Every coefficient has modulus
at most one, so this costs at most h terms of the form in
(E4), with arbitrary linear twists $j/h$. Use $C=h$
in the choice of M. The rest of the proof through (E5)
is unchanged. Pairing with B gives the displayed identity.
Hence $\mathbb E\operatorname{Var}(B\mid R,Z)=w+o(1)$.

Each $(R,Z)$ cell is a chain of at most $\lceil H/h\rceil$
bases spaced by h. A constant cell has zero variance and
a nonconstant one has variance at most $1/4$ and contributes
at least one distinct changing edge. Consequently the
number of changing edges is at least
$$
        (4w-o(1)) X/\lceil H/h\rceil .
$$
Since $h/H=o(1)$ this proves (E6).
It even counts only edges wholly within one prefix cell.
The argument leaves open whether the fraction of changing
edges for a fixed stride stays positive under failure.

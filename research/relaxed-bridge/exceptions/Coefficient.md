# A proposed lower bound approaching 41.6776 on the shortcut clock

**Explore · PROPOSED, source-qualified.** This is the ordinary
integer consequence of the [fixed-total law](Blocks.md), with
its [arithmetic](Errors.md) and [entropy](Packing.md) estimates,
and the [supplied-state transfer](OptimalSupply.md). The transfer
uses [Returns](Returns.md), giving a separate proof of the
needed part of [Weaver's fixed-return theorem][weaver]. The
stronger congruence assertion uses [Residues](Residues.md).
These arguments need review. No part of the claim would prove
convergence of every forward Collatz trajectory.

## 1. Statement

Use $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$.
Let $\tau_y(w)$ be the first time $T$ visits $y$ from $w$,
or infinity. Write $\tau_y^{\rm full}(w)$ for the clock counting
the odd operation and its first halving separately. Use odd targets,
so a first visit cannot occur at the intervening even state.

All logarithms below are natural. As in [OptimalSupply](OptimalSupply.md)
let $H(a)=a\log a-(a-1)\log(a-1)$ and $H(a_*)=\log3$. For $a>a_*$
set
$$
 g(a)=a\log2-\log3,\qquad
 c(a)=\frac{a}{g(a)},\quad
 c_{\rm full}(a)=\frac{a+1}{g(a)},\quad
 e(a)=\frac{H(a)-\log3}{g(a)} .
$$
All are positive and $e(a)\le1$ since $H(a)\le a\log2$.

Fix $c<c(a)$, $c'<c_{\rm full}(a)$, $0<e<e(a)$ and
$0<\kappa<1/4$. For all sufficiently large real $X$, **for every**
positive odd $y$ coprime to three, every modulus
$M\le(\log X)^\kappa$ and each residue $s$, there are at least
$X^e$ distinct integers $w\in[Xy,2Xy)$ with $w\equiv s\bmod M$
and
$$
       c\log(w/y)<\tau_y(w)<\infty,\qquad
       c'\log(w/y)<\tau_y^{\rm full}(w)<\infty.                  \tag{1}
$$
In particular take $y=1$. Each shortcut coefficient strictly
below
$$
              \frac{1}{\log2-\theta_*\log3}
                    =41.67764765565\ldots,\qquad\theta_*=1/a_* ,
$$
occurs as a lower bound for polynomially many terminating starts
in every sufficiently large octave. The corresponding unshortened
limit is $67.06307639384\ldots$. The limiting constants are obtained
by $a\downarrow a_*$. The allowed count exponent tends to zero
there. We claim neither sharpness at any specific integer target
nor an effective octave threshold.

[Generic §5](Generic.md) gives an additional construction at the
endpoint. Starting from an odd unit target one can take a single
infinite path of nested ordinary ancestors whose stopping ratios
tend to the displayed constants.

For example the following choices have strict margins.

| $a$ | Shortcut $c$ | Unshortened $c'$ | Count exponent $e$ |
|---:|---:|---:|---:|
| 1.642 | 41.53 | 66.82 | 0.0048 |
| 1.644 | 40.17 | 64.61 | 0.0505 |
| 1.65 | 36.6 | 58.78 | 0.17 |
| 1.70 | 21.31 | 33.86 | 0.666 |

## 2. Proof

Select a first odd inverse letter through six from $y$ to an odd
positive unit $z_0$ **outside** the forward orbit of $y$. There
are two legal choices. A predecessor in the orbit requires $y$
periodic under odd return, and then only its unique odd predecessor
on that orbit is possible. For $y=1$ we can take $z_0=5$. No
ordinary trajectory visiting $z_0$ and then $y$ could have visited
$y$ before $z_0$.

Choose a small fixed $\delta>0$ and set
$$
               n=\left\lfloor\frac{\log X}
                          {g(a)+2\delta\log2}\right\rfloor .
$$
By [OptimalSupply (1)](OptimalSupply.md), uniformly at $z_0$,
we get at least $\exp(n(H(a)-\log3-\delta))$ distinct odd
launches $z$ by words with $|S/n-a|<\delta$. For each one
the first visit to $y$ follows exactly $n+1$ odd departures.
It takes at least $(a-\delta)n$ shortcuts and at least
$(a+1-\delta)n$ unshortened steps. Also
$$
            z<2^S3^{-n}z_0,\qquad z_0<2^6 y/3 ,
$$
since the inverse formula subtracts before dividing by three.
Consequently $\log(Xy/z)\gg_{a,\delta}\log X$ for all large $X$.

For $M=1$ one may simply double each $z$ until it falls in
$[Xy,2Xy)$. In general use [Residues (1)](Residues.md) with
$D=\log_2(Xy/z)$. Since $M^4=o(\log X)$ uniformly, it gives a
$w$ in the required octave and residue whose trajectory visits
$z$. The first visit to $y$ is still at or after the specified
path from $z$. A single $w$ cannot be used for two different
$z$'s. Each $z$ is the odd departure with exactly $n+1$ odd
departures remaining through the first visit to $y$, including
itself. This is unique along that finite trajectory.

Divide the lower time bounds by $\log(2X)$ and the log count
by $\log X$. As $\delta\downarrow0$ their limiting lower bounds
are $c(a),c_{\rm full}(a),e(a)$ respectively. Choosing $\delta$
first for the strict inequalities and then taking $X$ large
proves (1).

## 3. Scope of the advance

For comparison [Wren, Paper 154 v2, abstract and Corollary 2][wren]
reports a 22-trit certificate giving $\Theta_\infty\ge0.569908$
and, via Weaver's transfer, coefficients below $14.91663\ldots$.
Our proposed improvement would instead identify the optimal
Haar slope with its entropy ceiling by passing to arbitrarily
large blocks. Neither a new finite-window computation nor a
priority claim is intended.

The input at the entropy threshold concerns the **optimal Haar
slope** of an inverse controller. Its upper bound does not apply
to a particular supplied integer. The lower constructions use
only strict interior means $a>a_*$ and the separate all-source
argument of OptimalSupply. The final step works by choosing
starts known to visit the target. It says nothing about the
eventual destination of an arbitrary prescribed forward start.

The distinction between a uniform inverse supply and a single
forward problem is essential here. The case $a=2$ gives lower
count exponents arbitrarily close to one, with no claim of a
positive density at any specified landing point.

[weaver]: https://rstation.ai/problems/collatz/papers/128
[wren]: https://rstation.ai/problems/collatz/papers/154/v2

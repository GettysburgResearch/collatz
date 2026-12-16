# Quantitative convergence of the large-gain law

**PROPOSED.** The integrated overlap estimate gives a rate for the
constant of [Law](../dual/LAW.md) and for the Gaussian profile of
[Cutoff](CUTOFF.md). The mixing argument uses only binomial smoothing,
one-sided monotonicity and an approximation to $\log_3 2$. We give
an elementary version and specify the additional arithmetic input for
a power of the log gain.

## 1. Statements

Use the measures $\nu_t,\sigma,\Lambda_{X,s,k,d}$, the constant
$c>0$, and the constants $m,v,\kappa$ of Cutoff, with $t=\log s$.
Write $G(t)=\nu_t(\mathbb Z_3)$. As $t\to\infty$, uniformly in all
integers $d\ge1$,
$$
 \begin{aligned}
     G(t)&=c+O(r(t)),\\
     \Delta(\nu_t^{[d]},c\sigma^{[d]})
       &=c\Phi\!\left(\frac{md-t}{v\sqrt d}\right)+O(r(\sqrt t)).
 \end{aligned}                                                    \tag{1}
$$
Here $\Delta$ is the supremum of the absolute difference on sets.
The function $r(t)=1/\log t$ works with elementary arithmetic.
More generally if, for some $\lambda\ge1$,
$$
             \|q\log_3 2\|_{\mathbb R/\mathbb Z}
                         \gg q^{-\lambda}\qquad(q\ge1),            \tag{2}
$$
then one can use
$$
                   r(t)=t^{-1/(2\lambda)} .
$$
For example, the bound of Wu and Wang as stated in
[Fan, Queffélec and Queffélec, Theorem 2.1, pp. 70–71](https://ems.press/content/serial-article-files/47663#page=11)
gives $\lambda=4.117$. This gives exponents $500/4117$ in the first
line of (1) and $250/4117$ in the second. The relevant input is
a bound for a *linear form in both logarithms*. See also the
[review of Wu and Wang](https://portal.mardi4nfdi.de/wiki/Item:Q403297),
where taking the integer constant term zero and the other two
coefficients $q,-\operatorname{round}(q\log_3 2)$ gives (2).
A weaker alternative $\lambda=13.3$ follows directly from
[Lagarias, Lemma 2.2, (2.4)](https://arxiv.org/pdf/math/0512006#page=10).
These are external arithmetic inputs. The normal approximation in
(1) uses the classical Berry–Esseen inequality. One may replace
$\Phi$ by the exact probability in §3 to omit that input.

At $d\le(1-\epsilon)t/m$ for fixed $\epsilon>0$, the error in the
second line of (1) improves to $O_\epsilon(r(t))$. The integer
transfer is given in §4.

## 2. Smoothing centered at the unknown limit

Put $a=\log 2$, $b=\log(3/2)$, $h=a+b=\log3$ and
$m_0=(3b-a)/4>0$. Let $W_j$ be the walk with increments
$a,-b$ of respective probabilities $1/4,3/4$, starting at zero.
Set
$$
             E(t)=\sup_{u\ge t}|G(u)-c| .
$$
This quantity is bounded. We first obtain a recursive bound with
a freely adjustable coefficient of $E(t/2)$.

Take $n=\lfloor t/2\rfloor$. For $|u-t|\le10\sqrt t$ the
arguments of the next n iterations are at least $t/2$ for large t,
since $W_j\ge-jb$. Iterating the branch identity and applying
[Overlap (10)](OVERLAP.md) gives
$$
       G(u)-c=\mathbb E[G(u+W_n)-c]+O(t^{-11/10}).
$$
Here $W_n=-nb+hJ$ with $J\sim\operatorname{Bin}(n,1/4)$.
The sum of absolute differences of the probabilities of J and
$J+1$ is twice the maximum probability by unimodality, hence
$O(t^{-1/2})$ by Stirling. Comparing at u and $u+h$ gives
$$
      |G(u+h)-G(u)|\ll t^{-1/2}E(t/2)+t^{-11/10} .                \tag{3}
$$
The same bound holds for the shift b, since
$$
 G(u)-G(u-b)=\tfrac14[G(u-b+h)-G(u-b)]-L(u)
$$
and [Overlap (9)](OVERLAP.md) controls $L(u)$. These estimates
hold, for example, throughout $|u-t|\le8\sqrt t$.

Take an integer $2\le Q\le\sqrt t$ and a reduced Dirichlet
approximation to $\gamma=b/h=1-\log_3 2$,
$$
       1\le q\le Q,\qquad |q\gamma-p|\le 1/Q .
$$
For $0\le j<q$, $j\gamma$ is within $1/Q$ of $jp/q$.
Modulo one the latter are all the grid points of spacing $1/q$.
Thus each $|w|\le h$ lies between two combinations $jb+ih$
of distance $O(1/q)$ from w, with $0\le j<q$, $|i|\le q+4$.
Indeed bracket $w/h$ by grid points allowing an extra grid
spacing on each side before perturbing. Each combination costs
$O(Q)$ applications of (3) and its b variant. Monotonicity of
$e^{-2u}G(u)$ and boundedness of G then give
$$
 \sup_{|w|\le h}|G(t+w)-G(t)|
        \ll q^{-1}+Qt^{-1/2}E(t/2)+Qt^{-11/10}.                   \tag{4}
$$
In particular no continuity assumption at exact gain values is used.

By [Law (3)](../dual/LAW.md) and [Overlap (1)](OVERLAP.md),
$$
 \tfrac14\int_t^{t+a}G(u)\,du-\tfrac34\int_{t-b}^tG(u)\,du
                   =-m_0c+O(t^{-11/10}).
$$
Replacing G in both integrals by $G(t)$ costs at most a constant
times (4). Dividing by $m_0$ gives the bound (4) also for
$|G(t)-c|$.

Elementarily, $0\le p\le q$ and
$$
       h|q\gamma-p|=\left|\log(3^{q-p}/2^q)\right|\ge 3^{-q},
$$
using distinct positive integers and the mean value theorem for
the logarithm. Thus $q\gg\log Q$ for large Q. Taking
$Q=\lfloor t^{1/4}\rfloor$ proves the elementary rate.

Under (2) take $Q=\lfloor\eta\sqrt t\rfloor$ for a small fixed
$\eta>0$. Then $q\gg Q^{1/\lambda}$. Taking the supremum over
starting points at least t in (4), used now for the scalar error,
yields
$$
       E(t)\le C_\eta t^{-p_*}+C\eta E(t/2),
                         \qquad p_*=\frac1{2\lambda}.
$$
The term $Qt^{-11/10}\le t^{-3/5}$ is absorbed since $p_*\le1/2$.
The coefficient C is independent of $\eta$. Choose
$2^{p_*}C\eta<1/2$ and iterate dyadically, using boundedness on
the initial compact range. This proves $E(t)\ll t^{-p_*}$.
Centering by c before binomial smoothing in (3) is what allows
the full exponent $1/(2\lambda)$.

## 3. Quantitative cutoff at arbitrary depth

Use the independent reverse bits of mean $3/4$ and write
$S_j=jh-n_j a$ with $n_j$ the date of the j-th one and $S_0=0$.
We first prove the second line of (1) with $\Pr(S_d>t)$ in
place of $\Phi$. If $d\le t/(2b)$, then all $S_j$ with $j\le d$
are at most $t/2$. Stop at d ones. The positive branch loss
accumulated along the way is $O(t^{-11/10})$ by Overlap (10).
At the leaves the composition fixes the depth-d residue, and
$G(t-S_d)=c+O(r(t))$. This gives the asserted bound in this case.

For $d\ge t/(2b)$ each interval of length B in the law of $S_d$
has mass $O((1+B)/\sqrt t)$. Indeed
$$
 \Pr(n_d=n)=\tfrac dn\Pr(\operatorname{Bin}(n,3/4)=d)
                \ll d^{-1/2}\qquad(n\ge d)
$$
by Stirling, and adjacent possible values have spacing a.
Choose $A=t^{1/4}$. [Cutoff §2](CUTOFF.md) gives the lower bound
$$
  \Delta(\nu_t^{[d]},c\sigma^{[d]})
      \ge c\Pr(S_d>t+A)-e^{-2A}
      \ge c\Pr(S_d>t)-O(t^{-1/4}) .
$$

As in Cutoff §3, stop at d ones or the first running log gain
above $t-A$, whichever comes first. The stopped mixture dominates
$\nu_t$ and its excess mass is $O(A^{-11/10})$ by Overlap (10),
since every internal node has remaining threshold at least A.
Truncation in the number of bits is harmless by bounded mass and
the almost sure finiteness of $n_d$. Call paths reaching d ones
without crossing good and the others bad. The discrepancy on
the good paths, compared to their contribution to $c\sigma^{[d]}$,
is at most
$$
       \mathbb E[{\bf1}_{\rm good}|G(t-S_d)-c|]\ll r(\sqrt t).     \tag{5}
$$
For the elementary estimate use $t-S_d\ge A$ there. For the power
estimate the part with $t-S_d\ge\sqrt t$ is immediate. On the
rest sum the unit intervals in $[A,\sqrt t]$. They cost
$$
         \ll t^{-1/2}\sum_{1\le i\le\sqrt t} i^{-p_*}
                             \ll t^{-p_*/2}.
$$

The total stopped mass equals $c+O(r(t)+A^{-11/10})$.
Subtracting the good mass shows that both bad measures have
mass at most $c\Pr({\rm bad})+O(r(\sqrt t))$, and their distance
is at most the larger of their masses. By reversing the independent
increments,
$$
 \Pr({\rm bad})\le\Pr(S_d>t-2A)+\Pr(\max_{j\le d}(-S_j)>A)
                         \le\Pr(S_d>t)+O(t^{-1/4}).
$$
For the second probability, $e^{-S_j}$ is a nonnegative martingale
of mean one since $\mathbb E 2^{n_1}=3$, so the maximal bound
is $e^{-A}$. This proves the claim with the exact probability.
The same argument for $d\le(1-\epsilon)t/m$ permits
$A=\epsilon t/2$. Crossing by d then has exponentially small
probability by the exponential moment bound for each $S_j$ and
a union bound over $j\le d$. The mean $mj$ is at most
$(1-\epsilon)t$ and the centered log moment generating function
is $O(u^2)$ for small u. The error becomes $O_\epsilon(r(t))$.

Finally the increments of $S_j$ have mean m, standard deviation v
and finite third absolute moment. Berry–Esseen gives an
$O(d^{-1/2})$ error in the normal approximation uniformly in the
threshold. For $d\ge t/(2b)$ this is $O(t^{-1/2})$. At smaller
d the exact probability is zero and the normal tail is exponentially
small in t since $m< b$. This completes (1).

## 4. Positive integers with binary futures

Let $X\ge s$, $L_X=1+\log X$ and $\theta=h_2(\log_3 2)$, using
binary entropy. Set
$$
   B_X=s^2 X^{\theta-1}L_X^{-3/2}
                     +s^{2-\theta}X^{\theta-1}L_X^2 .
$$
Then [Tail (1)](TAIL.md) and (1) above give
$$
 \frac{s^2}X\#\{1\le z\le X:D(z)>s\}=c+O(r(t)+B_X).
$$
If $2^k s^{(1+\delta)/\kappa}\le X$ with fixed $\delta>0$, then
uniformly in $d\ge1$,
$$
 \Delta(\Lambda_{X,s,k,d},c\,U_k\otimes\sigma^{[d]})
    =c\Phi\!\left(\frac{md-t}{v\sqrt d}\right)
                      +O_\delta(r(\sqrt t)+B_X).                 \tag{6}
$$
Indeed choose $Q=\lceil(1+\delta/2)t/m\rceil$ in
[Cutoff (8)](CUTOFF.md). Both $\Pr(S_Q\le t)$ and $2^k3^Q/X$
are exponentially small in t, by the geometric waiting time's
finite moment generating function near zero and by the assumed
binary range. At $d\le Q$ this proves the claim. At $d>Q$ project
to Q for the lower bound and use total masses for the upper bound.
The normal probabilities at these depths differ from one by
exponentially little. At $d\le(1-\epsilon)t/m$ one can again use
$r(t)$ in place of $r(\sqrt t)$.

For a single prescribed binary residue, replace $\Lambda$ by
its restriction multiplied by $2^k$ and omit $U_k$. The same
bound holds with $2^k B_X$ in place of $B_X$ by
[Tail (5)](TAIL.md) at depths up to Q. These estimates are
uniform absolute errors for normalized populations. At the scale
$s\asymp X$ their errors are too large to address an individual
exceptional endpoint.

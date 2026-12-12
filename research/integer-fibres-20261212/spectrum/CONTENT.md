# Exact neighborhood length for ordinary corrections

**Proposed written theorem.** For each positive odd target b
prime to three, consider **every** positive integer x visiting b
under $T(2u)=u,\ T(2u+1)=3u+2$. Let $l(x),q(x)$ be the time
and odd count before the first visit, allowing time zero. Set
$$
 z(x)=\log_2 x+\gamma q(x)-l(x),\quad
       \gamma=\log_2 3,\qquad K_b=\overline{\{z(x):x\to b\}} .
$$
Let $\lambda_b$ be the unnormalized limiting natural measure of z
of mass $d(b)$, the natural density of starts visiting b.
For $r>0$ write $(K_b)_r$ for the open r-neighborhood in the
real line. With $c=(1-\gamma/2)^{3/2}$ we get
$$
   \boxed{\displaystyle
   \sqrt{\log_2(1/r)}\,{\bf1}_{(K_b)_r}(z)\,dz
         \ \xrightarrow{\rm weak}\ \frac{2c}{\sqrt\pi}\,\lambda_b .}
                                                                    \tag{1}
$$
In particular for the standard target one, the value
$2c/\sqrt\pi$ for the limit of scaled length is equivalent to
convergence for every positive integer. This uses positive
predecessor density at every odd unit, as in
[PR 230, DENSITY §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/DENSITY.md).
Indeed any counterexample has a forward odd unit, and every
predecessor of that unit is a counterexample. The formula does
not determine that length independently.

We use [PR 230, fiber/MAXWELL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md)
and the companion [octave bound](OCTAVE.md) with their stated
inputs. The all-source neighborhood **order** and earlier
localized estimate are in
[PR 229, SHARP](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md)
and [PR 230, COVER](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/COVER.md).
The point here is to get the **constant at order zero**, accounting
even for corrections from exceptional paths. The ordinary local
mass law alone would only give the lower bound.

## 1. The unshifted image

Use integer m tending to infinity and set
$x(v)=\lfloor2^{m+v}\rfloor$ on $[0,1)$. For integer d,
$|d|\le m^2$, use the map
$$
     P_d(v)=m+v+\gamma q(x(v)+d)-l(x(v)+d)
$$
on hits of b by $x(v)+d$. Denote its image by $E_d$ and its
pushforward of restricted Lebesgue measure by $D_d(z)\,dz$.
Thus $D_d$ counts preimages a.e., by translation on the cells.
The dependence on m is implicit.

For every v giving a hit, except immaterial endpoints,
$$
             D_d(P_d(v))\ \ge\ |C_m(v,d)|.                           \tag{2}
$$
Indeed all arms of [OCTAVE](OCTAVE.md) are above b up to the
common deadline, by the halving bound. Joining implies that
the time at the hit is the same in the common calendar, with
the same effective grade. Therefore
$$
  j_k+l(x(v_k)+d)=l(x(v)+d),\qquad
  k+q(x(v_k)+d)=q(x(v)+d).
$$
These give equality of images. Irrationality makes all the $v_k$
distinct. In particular for any measurable subset A of the
hit domain,
$$
  |P_d(A)|\le
      \int_A \frac{dv}{D_d(P_d(v))}
       +\int_{P_d^{-1}(P_d(A))\setminus A}\frac{dv}{D_d(P_d(v))}.
$$
We will use this formula only with the **full** inverse image
of a set of output points, in which case the first integral
is exactly its image length. In that case (2), Cauchy–Schwarz
and OCTAVE give the upper bound $C |A|^{1/2}/\sqrt m$.

By PR 230, fiber/MAXWELL (6), under the input measure on hits,
the pair $(P_0(v),D_0(P_0(v))/\sqrt m)$ tends in law with total
mass retained to $\lambda_b\otimes\mathcal L(M)$ where
$$
          \Pr(M\in du)=4c^3u^2 e^{-c^2u^2}\,du/\sqrt\pi,\quad u>0.
$$
That formula applies along all m by choosing the real resolution
parameter there with $m=n+n^{1/4}$, or directly by its proof
in §§2–3. By (2) the reciprocals are uniformly integrable.
Consequently for bounded continuous f,
$$
    \sqrt m\int_{E_0} f(z)\,dz
     =\int_{\rm hits} f(P_0(v))\frac{\sqrt m}{D_0(P_0(v))}\,dv
        \longrightarrow \mathbb E[M^{-1}]\int f\,d\lambda_b ,
       \qquad\mathbb E[M^{-1}]=2c/\sqrt\pi .                         \tag{3}
$$

## 2. Very few additional images

For every fixed A,
$$
    \sqrt m\left|\bigcup_{|d|\le A\log m}E_d\ \setminus E_0\right|
                      \longrightarrow0.                            \tag{4}
$$
In fact the inverse image under $P_d$ of $E_d\setminus E_0$
requires failure of counted fusion between $x(v)$ and
$x(v)+d$ by $\lfloor m/3\rfloor$. Otherwise both hit with
identical clocks, or neither hits. This costs
$O((1+\log(2+|d|))/\sqrt m)$ by
[PR 222, mixed families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
and the bounded density ratio on the octave. The inverse-image
bound after (2), summed over d, gives (4).

## 3. Reaching the entire neighborhood

Put $n=\log_2(1/r)$ and $m=\lfloor n-4\log_2 n\rfloor$.
We will cover $(K_b)_r$ by the union in (4) except for length
$o(1/\sqrt n)$. Contributions from starts below $2^{m+1}$
cost $O(2^m r)$, since every point of the open neighborhood
is within r of a finite correction.

For $j>m$, call an integer $u\in[2^j,2^{j+1})$ bad if it
does not go below $2^j$ within $\lceil A_0\log j\rceil$
dates. A sufficiently large fixed $A_0$ gives
$O(2^j j^{-6})$ such integers by the parity bijection
and the binomial tail. Indeed a final odd count at most
$0.55$ times that length suffices, since
$0.55\gamma<1$ and the additive correction is at most
$(3/2)^{\lceil A_0\log j\rceil}$.

For a larger hitting start, stop at its first visit below
$2^{m+1}$. This site is in octave m. At a good site u in a
higher octave j take the entire block ending at the first visit
below $2^j$, hence at octave $j-1$. Its change in z is at most
$C 2^{-j}\log j$. Indeed a single departure at w changes z by
zero or $\log_2(1+1/(3w))$. At a bad site take just one step.
Group each bad step with the consecutive good blocks immediately
**preceding** it. Their octave indices strictly decrease down
to j, so this group's total change is at most
$C_1 2^{-j}\log j$ for a bad site in octave j. The final group
of good blocks has total change at most $C_1 2^{-m}\log m$.
This charges no excursion by its maximum height.

Choose $H=10 C_1 2^{-m}\log m$ with $C_1$ large enough.
For a point z within r of a finite mark, if the change along
that path to the stop exceeds H, examine the groups up to and
including the first one taking the cumulative change past
$H/2$. Every such group ends within $2H$ of z in mark space.
The final good group can cost only $H/10$. All sites along
a first-hit path are distinct. Consequently
$$
  \sum_{j>m}\ \sum_{\substack{u\ {\rm bad\ in\ octave}\ j\\u\to b}}
     C_1\, 2^{-j}\log j\ {\bf1}_{|z-z(u)|\le2H}\ \ge\ 2H/5 .
$$
Integrating shows that the exceptional length is at most
$O(\sum_{j>m}j^{-6}\log j)=o(n^{-1/2})$. It is important
not to pay an r-neighborhood for each bad integer separately
when $j\gg n$.

Otherwise there is an integer w in octave m hitting b with
$|z-z(w)|\le 2H$. Write $v=z-m-\gamma q(w)+l(w)$.
If $0\le v<1$, then $|w-2^{m+v}|=O(\log m)$, so z belongs
to one of the $E_d$ in (4). If v is outside, w is within
$O(\log m)$ integers of an octave endpoint, contributing
length $O(H\log m)$. This proves the asserted cover. Since
$m/n\to1$, (3)–(4) give the upper bound in (1) against
every continuous nonnegative test.

## 4. The matching lower bound and grid count

Partition the line by an arbitrary translated grid of mesh r.
Take every cell J of positive $\lambda_b$ mass. Up to endpoints
its whole length is in $(K_b)_r$. For a sample Z with measure
$\lambda_b$ let $J(Z)$ denote its cell. Then
$$
   \sum_{J:\lambda_b(J)>0} r\sqrt n
       =\int\frac{r\sqrt n}{\lambda_b(J(Z))}\,d\lambda_b(Z).
$$
The grid form of PR 230, fiber/MAXWELL (1), gives a liminf
at least $d(b)\mathbb E[M^{-1}]$ by truncation. This also holds
against nonnegative continuous tests by joint convergence with
Z, replacing the test by its cell infimum. This proves (1).
The same squeeze gives, for the number of grid cells meeting
$K_b$ and the number having positive mass, the **same**
equivalent $2c\,d(b)/(r\sqrt{\pi n})$ including for moving grid
origins. No separation of exceptional boundary cells is required.

Consequently under uniform choice among cells meeting the
compact set, the mass divided by $r\sqrt n$ tends to the
Rayleigh density $2c^2 u e^{-c^2u^2}$ on $u>0$. Indeed the
reciprocal in the last display has convergence of its integral
as well as convergence in law, and is uniformly integrable.
The fraction of extra cells is negligible. In the size-biased
law the same argument, together with PR 230, fiber/MAXWELL (7)
for some order $>1$, gives for every $0<p<1$ also
$$
 \lim_{r\downarrow0}
 \frac{\sum_J\lambda_b(J)^p}{(r\sqrt n)^{p-1}}
       =d(b)\frac{2\,\Gamma((p+2)/2)}{\sqrt\pi\,c^{p-1}} .
$$
For $d=d(b)$ normalize the grid law to probability.
Taking natural logarithms and using the two integrability
bounds gives its Shannon entropy in nats as
$$
   \log\frac{d}{r\sqrt n}+\log c-1+\log 2+
                \tfrac12\gamma_{\rm Euler}+o(1).
$$
Here $\mathbb E\log(cM)=1-\log 2-\gamma_{\rm Euler}/2$ by
the gamma density of $(cM)^2$. Large positive powers, in
particular quadratic energy, do not follow from the reciprocal
estimate alone.

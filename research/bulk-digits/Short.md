# Short arcs with a very large radial frequency

**Explore · PROPOSED.** Throughout this note logs are natural.
Write $\gamma=\log_2 3$, $t_j=\{u+j\gamma\}$. For $\epsilon\in\{-1,1\}$,
an interval $I\subset [0,1)$, an arbitrary real $u$, and real $Z$ with
$\log|Z|/\log H\to\infty$, $\log |Z|\le C(\log H)^{3/2}$, we have
$$
 \frac1H\left|\sum_{0\le j<H,\ t_j\in I} e(Z2^{\epsilon t_j})\right|
 \ll \exp\!\left(-c\,\frac{(\log H)^3}{\log^2 |Z|}\right).       \tag{1}
$$
Here $e(z)=\exp(2\pi i z)$, the constants are absolute, and the
onset can depend on $C$. Thus as $\log |Z|=o((\log H)^{3/2})$ the
pairs $(t_j,\{Z2^{\epsilon t_j}\})$ are asymptotically uniform.
For fixed rectangle tolerances one can use
$H=\lceil\exp(A(\log |Z|)^{2/3})\rceil$ for a sufficiently large
**constant** $A$. These two consequences use interval discrepancy
of the pure rotation and finite Fourier approximations to the
second interval. Multiplying $Z$ by any fixed nonzero integer
leaves the estimates available. See [Rotation §§2–3](Rotation.md)
for polynomial ranges, with the identical proof for the minus sign.

## A quantitative Taylor argument

Use the progressions of Rotation §2 with length parameter $H$,
a sufficiently small fixed $\sigma$, and no perturbation.
Their run lengths $L$ satisfy $H^\sigma\ll L\ll H^{D\sigma}$.
After cutting each run at the wrap and interval endpoints
the phase is $F(z)=B\exp(\lambda_0 z)$ over an interval of
integers in $[0,L)$ with $|B|\asymp |Z|$ and
$|\lambda_0|\asymp 1/L$. It suffices to bound the sum on each
piece, normalized by $L$. Put
$$
 \lambda=\frac{\log |Z|}{\log L},\qquad
 P=\lfloor L^{1/4}\rfloor,\qquad k=\lceil2\lambda\rceil+2.
$$
Here $\lambda\to\infty$ and $\lambda=O_C(\sqrt{\log L})$.
Average the shifted sums on the same interval with shifts
$ab$, $1\le a,b\le P$. Translation costs $O(P^2/L)$ after
normalization. For every base point $z$,
$$
  F(z+ab)=F(z)+\sum_{j=1}^k \xi_j (ab)^j+O(L^{-1}),\qquad
  \xi_j= F(z)\lambda_0^j/j!.
$$
Indeed $(k+1)/2-\lambda\ge 3/2$, and exponential-in-$k$ factors
are $L^{o(1)}$. For $1.2\lambda\le j\le1.6\lambda$
choose $q_j$ nearest $1/|\xi_j|$ and numerator $\operatorname{sgn}\xi_j$.
The error is at most $1/q_j^2$, and uniformly
$$
            q_j=L^{j-\lambda+o(1)}
$$
since $k\log k=o(\log L)$. For other $j$ take $q_j=1$
and a nearest integer. Thus $\log(3Q)\ll k\log L$ with $Q=\max q_j$.

Apply **both** Lemmas 2.4 and 2.5 of [Kerr, Mérai and Shparlinski][kms]
(Ford's explicit mean value estimate and Korobov's double sum).
In their notation, for some integer $2k^2\le r\le4k^2$ the
absolute average $S$ of $e(\sum_j \xi_j (ab)^j)$, meaning the
absolute value **after** averaging, satisfies
$$
 S^{2r^2}\ll(64r^2\log(3Q))^{k/2}
  k^{3k^3}P^{k^2/1000}
 \prod_{j=1}^k\min\{1,q_j^{-1/2}+q_j^{1/2}P^{-j}\}.
$$
The cancellation of the powers $P^{\pm k(k+1)/2}$ here is
essential. For the chosen band both summands are at most
$L^{-.1\lambda+o(1)}$, using respectively
$(j-\lambda)/2$ and $(2\lambda-j)/4$.
Thus the product is $\le L^{-.03\lambda^2}$ for large $L,\lambda$.
The prefactor is $\le L^{.005\lambda^2}$, since the
$k^{3k^3}$ cost contributes $o(\lambda^2)$ to the base-$L$
logarithm. Taking roots gives $S\ll\exp(-c\log L/\lambda^2)$.
Averaging over $z$ and summing the runs proves (1).
All errors for partial intervals used the enclosing length as
normalizer. No Taylor formula across a wrap was used.

## Application to ordinary paths

On a single segment of $H$ odd dates with every state at least
$H^2 |Z|$, the angular phases differ from the pure rotation by
$O(1/(H|Z|))$ modulo one. The mass near cuts is power small
by pure-rotation discrepancy. Hence (1) holds here also for
the perturbed mantissas. The same proof works with
$H^{1+\delta}|Z|$ for any fixed $\delta>0$, allowing the
onset to depend on $\delta$.

For example take depth $d\to\infty$ with
$d=o((\log N)^{3/2})$. Suppose a length $N$ segment has all
states at least $2^{d+s}$ where $s/d^{2/3}\to\infty$.
For any fixed positive number of consecutive readings at this
depth, their joint law over sample dates tends to independent
fair bits. To see this partition into blocks of length $H$
with $d^{2/3}\ll\log H\ll\min(s,d,\log N)$ where both
comparisons can be made little-oh. Apply (1) to each fixed
Fourier mode of the coordinate in [Digits §2](Digits.md)
and use the finite partition argument there. This does
not give the parity law at the units position.

[Relaxed paths](../one-even/Length.md) uses the same estimate
for a different purpose, with no perturbation.

[kms]: https://ems.press/content/serial-article-files/25418#page=6

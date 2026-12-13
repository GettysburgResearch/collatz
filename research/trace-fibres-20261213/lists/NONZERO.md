# Genuine resonances even as the endpoint moves

**PROPOSED written consequence.** In [SPECTRUM](SPECTRUM.md)
the large frequencies include more than bounded conductors.
Given A there is an $\epsilon_A>0$ and a finite list of pairs
with $r\ne0$ such that for every sufficiently large n with
$0\le k-pn\le A$,
$$
          \max_{(r,b)\ {\rm listed}}
                  |F_{n,k}(r3^k+b2^n)|>\epsilon_A .
$$
In particular some coefficients stay large at binary conductors
$2^{n-O_A(1)}$. Here we work at fixed total count k.

Take any sequence of endpoints $y\in[0,A]$ and pass to a
subsequence where y converges and the reversed laws of
SPECTRUM §1 converge on cylinders. The real and ternary
limits W,Z for that limiting law are well defined, by the
same uniform tail bounds as in SPECTRUM §2. The pairs of
random variables converge in distribution by truncation.
Furthermore Z has singular law with respect to Haar measure
on $\mathbb Z_3$. Indeed at each length m the limiting law
on reversed tapes is bounded by $O_A(1+m)$ times iid.
Hence the number of ones is at least $(p-\delta)m$ eventually
almost surely and the word belongs eventually to sets of size
at most $2^{(H_2(p)+\delta)m}$, by the Bernoulli concentration
bound. These words determine the first
$\lfloor(p-\delta)m\rfloor$ trits. Their union of trit
cylinders has exponentially small Haar measure for sufficiently
small $\delta>0$, since $H_2(p)<p\log_2 3=1$. This proves
singularity. It persists on replacing Z by $Z-\lfloor W\rfloor$
by the countable union of integer translates of a null set.

It follows that some $r\ne0$ has
$\mathbb E e(rW-\{rZ\}_3)\ne0$ in the limiting law.
Otherwise for each integer $j\ge0$ all nonzero Fourier
coefficients of the circle variable
$$
           \frac{\{W\}-[Z-\lfloor W\rfloor]_{3^j}}{3^j}
                     \pmod1
$$
vanish, by taking $r=h/3^j$ for integral h. Here $\{W\}$
is the real fractional part. Uniformity of this circle
variable forces the indicated trit residue to be uniform
by its bin of length $3^{-j}$, contradicting singularity.

For this r let $\rho$ be the limit of $\rho_y$. Some dyadic b
has $\mathbb E_\infty e(r\rho R-bX_\infty)\ne0$. Indeed
$e(r\rho R)$ has modulus one and is a measurable function of
$X_\infty$ by the parity bijection. If all coefficients
vanished, its conditional expectations given each finite
binary residue would vanish by finite Fourier inversion.
This contradicts martingale convergence. Both factors in
SPECTRUM (2) thus have nonzero limit for this fixed pair.
If the claim failed we could have started with a sequence
on which all coefficients for the first j pairs of an
exhaustion were smaller than $1/j$ as $j\to\infty$.

# Conditioning a rare terminal test on an early binary prefix

**PROPOSED written estimate.** Use the shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$ and counts $Q_i$ as in
[SPARSE](SPARSE.md). On any N consecutive positive integers
$I=[A,A+N)$ with $N=2^L$, write
$$
         F(x)=G(Q_n(x),T^n x),\qquad
      0\le G\le1,\qquad \rho=\mathbb E_{x\in I}F(x)\ge L^{-D},
             \qquad n\ge L/2
$$
for fixed D. Here and throughout, unweighted expectations
are uniform. Let $\nu$ have density $F/\rho$. Fix any
$0<\theta<1$ and take $m=\lfloor L^\theta\rfloor$.
We have
$$
 \boxed{\displaystyle
  d_{\rm TV}\big(\mathcal L_\nu(x\bmod 2^m),
          \operatorname{Unif}(\mathbb Z/2^m)\big)
                         \ll_{D,\theta} \sqrt{m/L}\log L .}       \tag{1}
$$
In fact on every class whose first m odd count differs from
$m/2$ by at most $C_D\sqrt{m\log L}$, the **relative** error is
of this order for a sufficiently large fixed $C_D$. It also holds after specifying any
one odd class of modulus up to $N^c$ for some $c=c(D)>0$.
The absolute error in every class at all counts can be made
small enough to sieve, in the sense of (3) below.

Write $\Lambda$ for von Mangoldt, zero at nonpositive integers.
If $A\le N^2$, $|v|\le N$, then for every event E determined
by $x\bmod 2^m$ and any fixed $B>0$,
$$
 \boxed{\displaystyle
     \mathbb E_{x\in I} F(x)\mathbf1_E(x)\Lambda(x+v)
       \ll_{B,D,\theta}
           \rho\left(\Pr_{x\in I}(E)+L^{-B}\right).}             \tag{2}
$$
Here the power saving in the error is arbitrary, with a
constant in the main term allowed to depend on B. This
upper bound at prime shifts will be used for the relative
prime law in [PRIMES](PRIMES.md). It does not assert a prime
asymptotic for each binary prefix, which can prescribe parity.

**Dependency.** The dynamical input is the progression
comparison [PROGRESSIONS (1)](../local/PROGRESSIONS.md),
including its dependencies. We use that for any fixed
positive P and intervals of length $\asymp N^{a+o(1)}$
with $1/2<a\le 2$ (or lengths between $N^{1/2}$ and $N^2$),
an odd modulus up to $N^{c_P}$ incurs sum error
$O_P(L^{-P})$ in the joint count and endpoint law, given
at least one quarter of the binary log of the length in
steps. This follows by choosing $c_P$ sufficiently small
in the exponent there.

## 1. An exact prefix followed by an odd modulus

Fix a large P and choose a sufficiently small constant
$\kappa=\kappa(P)>0$. For a length $l\le r=\lfloor\kappa L\rfloor$
and a binary class $x\bmod2^l=w$ write $q=q(w)$ for its
odd count. Uniformly over all odd $d\le N^\kappa$, all
residues b modulo d and every such prefix,
$$
 \mathbb E_{x\in I}
       F(x)\mathbf1_{x=w\bmod 2^l}\mathbf1_{x=b\bmod d}
     =\frac1{2^l d}\left(H_l(q)+O_P(L^{-P})\right),               \tag{3}
$$
where $0\le H_l(q)\le1$ depends on the prefix **only** via q
and is independent of d and b.

Indeed the whole binary prefix has affine map
$T^l x=3^q2^{-l}x+b_w$ with $0\le b_w\le 2^{O(l)}$.
The parity word and binary class determine each other, by
the elementary parity bijection. Adding the class modulo d
maps the intersection onto one progression of spacing $3^q d$
in $3^q2^{-l} I+b_w$. Removing the shift of the interval
costs exponentially little after normalization by the
expected number $N/(2^l d)$, since only $O(1+2^{O(l)})$
points can change. Apply PROGRESSIONS on the integers of
$3^q 2^{-l} I$, which are positive and have count between
$N^{1/2}$ and $N^{1+\kappa}$ for small $\kappa$. Take
$\kappa$ small enough that $3^q d\le N^{c_P}$ and
$n-l$ exceeds the required time. Evaluate the resulting
uniform average of $G(q+Q_{n-l}(y),T^{n-l}y)$ there and
call it $H_l(q)$. Rounding the number in one class incurs
exponentially small error and gives (3).

## 2. Smoothing the dependence on q

Let $\pi_l(q)=2^{-l}\binom lq$, extended by zero. For a
given prefix through m, sum (3) at $l=r$ over the
continuing parity words, taking $d=1$. Compare with (3)
at m, or average over all prefixes. This gives
$$
     H_m(q)=\sum_j\pi_{r-m}(j-q) H_r(j)+O_P(L^{-P}),
       \qquad \rho=\sum_j\pi_r(j) H_r(j)+O_P(L^{-P}).
$$
For $|q-m/2|\le\sqrt m\log L$, $|j-r/2|\le 3\sqrt r\log L$
we have
$$
 \left|\frac{\pi_{r-m}(j-q)}{\pi_r(j)}-1\right|
                          \ll_\kappa \sqrt{m/L}(\log L)^2 .       \tag{4}
$$
Indeed by Stirling, for $s\asymp_\kappa L$ and
$|z|\ll\sqrt L\log L$ at integer $s/2+z$,
$$
 \log\pi_s(s/2+z)
       =-\tfrac12\log(\pi s/2)-2z^2/s+O_\kappa((\log L)^4/L).
$$
Subtracting proves (4). Outside the indicated j range both
tails are smaller than every fixed negative power of L by
Hoeffding. Since $H_r$ is nonnegative and bounded, taking
$P>D+3$ proves
$$
 H_m(q)=\rho\left(1+O_{D,\theta}
                              (\sqrt{m/L}(\log L)^2)\right)
$$
on these q. The same calculation with
$|q-m/2|\le C\sqrt{m\log L}$ and
$|j-r/2|\le 3C\sqrt{r\log L}$ saves one logarithm with
tails $O(L^{-D-3})$ for sufficiently large fixed $C=C_D$.
Thus (1) follows by the narrower q range, (3) and the
binomial tail. In particular a common relative upper bound
of two suffices throughout the full q range.

## 3. The shifted upper bound

Choose P large compared with $D+B+10$. For fixed prefix w
sieve $x+v$ by odd primes with Selberg coefficients
supported on odd squarefree $d\le N^{\kappa/2}$.
As in [FACTORS §1](FACTORS.md), with this support put
$$
      U=\sum_d1/\varphi(d),\qquad
      \lambda_d=\frac dU\sum_{d\mid j}
                            \frac{\mu_{\rm M}(j/d)\mu_{\rm M}(j)}
                                 {\varphi(j)}.
$$
Then $\lambda_1=1$, $|\lambda_d|\le d/\varphi(d)$, and
the formal density of $(\sum_{d\mid x+v}\lambda_d)^2$
is $1/U\ll_\kappa1/L$. For the last inequality group
odd integers up to $N^{\kappa/2}$ by their radicals in
the harmonic sum, as in
[PRIME_INPUTS §1](../slopes/PRIME_INPUTS.md).
The absolute density is at most
$$
  \sum_{d,e}\frac{|\lambda_d\lambda_e|}{[d,e]}
       \le\prod_{2<p\le N^{\kappa/2}}
              \left(1+\frac{2p/(p-1)+(p/(p-1))^2}{p}\right)
           \ll L^3
$$
by Mertens. Apply (3) with modulus $[d,e]$ on expanding
the square. Since the square majorizes primes larger than
$N^{\kappa/2}$ and $\Lambda(x+v)\ll L$,
the large-prime contribution for this prefix is
$$
               \ll_\kappa 2^{-m}\big(H_m(q)+O(L^{4-P})\big).
$$
Here the O term in the upper bound may be taken nonnegative.

Prime powers of exponent at least two cause a negligible
error even for translations up to $N^2$ in size of x.
Indeed positive perfect powers of exponent k in any
interval of length N number at most $1+N^{1/k}$ by
concavity of the kth root, and $k=O(L)$. Small primes
cost $O(LN^{-1+\kappa/2})$ in the normalized sum. Sum
over E and bound the average of $H_m(q)$ there by
$2\rho\Pr(E)$ plus the negligible uniform tail from
§2. This proves (2).

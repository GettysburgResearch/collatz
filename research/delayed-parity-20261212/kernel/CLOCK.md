# The elapsed time and the last odd numerator, all the way to integers

**PROPOSED written theorem.** Use the shortcut map T extended
by parity to positive rationals in $\mathbb Z[1/3]$. Assign
denominator $3^r$ to the initial numerator p. Start either

* uniformly on $1\le p\le 3^r$, or
* uniformly on the odd p in that interval.

After the first k odd departures, stop **just before** the next
odd departure. Thus the time t includes any initial halvings and
the final even run. Write $d=r-k$, $D=3^d$, and v for the final
odd numerator at assigned denominator D. We allow **all $r\ge k$**,
including $d=0$, when the observed state is an ordinary positive
odd integer. Denominators are assigned even when a fraction
simplifies earlier.

Use the densities $c_m$, $c_0=f$, and the grid versions
of [GRIDS](GRIDS.md), and write
$\nabla a(q)=a(q-1)-a(q)$, $\pi_t(q)=2^{-t}\binom tq$.
For the first initial law put $a_t(k)=\pi_t(k)$, and for
the second put $a_t(k)=\pi_{t-1}(k-1)$. Negative lengths and
out-of-range entries are zero. Write $P(t,v)$ for the joint
probability. For every fixed integer $J\ge0$, uniformly in r,
$$
 \boxed{\begin{split}
 P(t,v)&=\frac1D\sum_{m=0}^J c_m(v/D)\nabla^m a_t(k)+R_J(t,v),\\
 \sum_{t,v}|R_J(t,v)|+\sqrt k\sup_t\sum_v |R_J(t,v)|
    &\ll_J k^{-(J+1)/2}.
 \end{split}}                                                     \tag{1}
$$
Here and below t is nonnegative and v is positive and odd.
In particular $a_t(k)/2$ is the fair elapsed-time distribution
and $2f(v/D)/D$ is the limiting endpoint distribution. The latter
is a probability by [PR 229, DIAGONAL (4)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md).

This sharpens [PR 229, Conditioning (2)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Conditioning.md)
which gives the product law up to $O_\epsilon(k^{-1/2+\epsilon})$
for $r\ge3k/2$. We use **its high frequency bound (8)** and the
inputs to GRIDS. The crucial change is to perform the fine mesh
comparison after **half** the requested odd steps, including
the time in the transported stationary law. The rest of the
evolution is deterministic on the observed labels. By
[TILT](TILT.md), the actual dependence in sum norm has exact
order $k^{-1/2}$ uniformly, even with the true marginals.
No assertion controls the behavior of a prescribed integer
after the denominator clears.

## 1. A canonical joint array at time t

Write $g^\rho_{t,q}$ for the formula GRIDS (1) with f in
the right-hand sum replaced by a density $\rho$ on $(0,\infty)$.
Thus $g^f_{t,q}=f_{t,q}$. The input measure on positive
numerators p has masses $3^{-r}\rho(p/3^r)$. The pushforward
on the stopped pair after k odds has **exact** masses
$$
           D^{-1} g^\rho_{t,k}(v/D).                              \tag{2}
$$
For each word of length t and grade k and each possible odd
v its inverse numerator is $p=2^t v-D B_w$, where $B_w$
is the integral word offset. This gives exactly the word
as in [FILTER §1](FILTER.md), and positivity is imposed by
the input. The Jacobian and the fair probability cancel.
Each input stops exactly once since one cannot divide a
positive integer by two indefinitely.

We need only $\rho=\rho_i=2^i\mathbf1_{(0,2^{-i}]}$ with
$i=0,1$, and $\rho=f$. We claim
$$
     \frac1D\sum_{t,v}|g^{\rho_i}_{t,k}(v/D)-f_{t,k}(v/D)|
                          \ll_A k^{-A}                            \tag{3}
$$
for every A, uniformly for $r\ge k$.

On the real line we first prove the following estimate at
$l=\lfloor k/2\rfloor$ odd steps.
$$
       \sum_{l\le t\le3l}\|g^{\rho_i}_{t,l}-f_{t,l}\|_1
                             \ll_A l^{-A}.                        \tag{4}
$$
For low frequencies, couple the same t fair bits and take
independent fresh inputs of densities $\rho_i$ and f. As
in MARKS §2 the difference of the Fourier transforms is
$O(|\xi|^{1/2}((1+\sqrt3)/(2\sqrt2))^t)$, whether or not we
keep only grade l. This is exponentially small in squared
integral up through $|\xi|=2^{c l}$ for sufficiently small
$c>0$.

For larger frequencies MARKS (3) handles $f_{t,l}$.
For the other input, write the word in the outermost-first
order of GRIDS. If a zeros follow the l-th one, their effect
is to change the input to $\rho_{i+a}$, with an unnormalized
factor $2^{-a}$. The other bits encode exactly l geometric
gaps with prescribed total $t-a$. Thus the corresponding
density is $2^{-a}$ times the prescribed-total density of
Conditioning §1 with input $\rho_{i+a}$. Discard
$a>C\log_2 l$ at total integral cost $O(l^{1-C})$ over the
retained t. For each retained a and t, Conditioning (8) gives
arbitrary inverse powers in squared integral on the octave of
index $h\ge cl$, uniformly for these inputs. To combine
this with the low-frequency estimate, take a smooth cutoff.
Take a Schwartz convolution kernel of bounded integral
norm, with transform one through $2^{cl}$ and zero above
$2^{cl+1}$, reducing the original low-frequency constant c
if necessary. Write the difference as this convolution of
the full difference plus the two
high-pass parts. The high-pass parts for discarded terms of
$g^{\rho_i}_{t,l}$ cost $O(l^{1-C})$ by the same integral bound.
All remaining high-pass parts satisfy the octave estimates,
including the entire stationary density.

Thus on $[-l^M,l^M]$ Plancherel and Cauchy–Schwarz give
arbitrary inverse powers, choosing C sufficiently large.
Outside this range use the original laws directly. Their
square-root moments at any t are uniformly bounded by the
real series and the contracted input. Choose M large as well.
This proves (4).

## 2. Transport the comparison

At the intermediate level $D'=3^{r-l}$ we have $r\ge2l$.
For $t\le3l$ the total variations on the real line of the
$g^{\rho_i}_{t,l}$ sum to
$O(2^{3l}/3^l)$ by their word formula and
$\sum_t\pi_t(l)=2$. Hence the cost of replacing the real
integrals in (4) by odd-grid samples for these inputs is
$O(2^{3l}/3^r)$, exponentially small since $8<9$.
For $f_{t,l}$ the sampling argument GRIDS (6), (4)
permits the same replacement up to $O_A(l^{-A})$.
Explicitly replace the density by $P_I f_{t,l}$ with
$I=\lfloor(r-l)/2\rfloor$ there. Both in integral norm and
at the grid samples this costs every inverse power. The
variation of the replacement is at most $2^{I+1}$, costing
$O(2^I/D')$. Absolute values of differences are Lipschitz
in the two inputs. This proves the sampled version on the
retained t, with the factor one half from the odd mesh.

For both laws, retained mass is one up to arbitrary inverse
powers by $\sum_{t=l}^{3l}\pi_t(l)=2+O(e^{-c' l})$.
The latter follows from the negative binomial law, or the
fair binomial tail at $3l+1$. The full sampled masses are
also one to that accuracy by (2) at the initial level. For f
use the same grid approximation at $3^r$ with all labels.
Positivity controls all omitted t. Now from each observed odd
numerator evolve deterministically through $k-l$ further
odd departures to the next odd state, increasing t by the
actual elapsed time. Sum norm cannot increase under this
pushforward. Equation (2) at the final level proves (3).

For unrestricted initial p use (3) with $i=0$. To obtain
the odd initial law subtract the even p, whose evolution
starts with an extra halving and then uses $\rho_1$ with
factor $1/2$. The odd normalization differs from two by
$O(3^{-r})$. Thus the canonical arrays are, up to sum norm
$O_A(k^{-A})$,
$$
        D^{-1} f_{t,k}(v/D),\qquad
        D^{-1}\big(2 f_{t,k}(v/D)- f_{t-1,k}(v/D)\big)
                                                                    \tag{5}
$$
respectively, with the convention of zero at negative time.

## 3. Summing the expansion in t

For $k\le t\le3k$ apply GRIDS (2) through order $J+1$.
The maximum remainder per t in grid sum norm is
$O_J(k^{-(J+3)/2})$. Summed over t this suffices for (1).
The order $J+1$ term itself has the required error bound
by the Gaussian estimate SHELLS (2) and the uniform sampled
absolute bounds for $c_{J+1}$. The same proof with arbitrarily
large J shows that the omitted t in the first array of (5)
have negligible mass to every order. Indeed the total mass
is one to that accuracy by (3). For every fixed $m>0$
and $k>m$, $\sum_t\nabla^m\pi_t(k)=0$, while the sum at
$m=0$ is two. Outside the retained range all the omitted
binomial terms are exponentially small, by the fair tail
bound and the same bound for finitely many neighboring
grades. The order zero mass is exactly one after summing
all t by DIAGONAL (4). Use positivity to conclude.
For the second array of (5) use
$2\pi_t(k)-\pi_{t-1}(k)=\pi_{t-1}(k-1)$ and take differences.
This proves (1).

## 4. Sharp dependence and the conditional clock

Write $\mathcal C_d=D^{-1}\sum_{v\ {\rm odd}}c_1(v/D)$
with positive v. For the actual marginals $P_t,P_v$ one gets
$$
 \sum_{t,v}|P(t,v)-P_t(t)P_v(v)|
   =\frac4{\sqrt{\pi k}}\ \frac1D\sum_{v\ {\rm odd}}
            |c_1(v/D)-2\mathcal C_d f(v/D)|+O(k^{-1}).            \tag{6}
$$
Indeed $\sum_t a_t(k)=2$ and
$\sum_t\nabla a_t(k)=0$ for large k. Apply (1) through
order one. For $\pi_t(k)$,
$\nabla\pi_t(k)=2(\pi_{t+1}(k)-\pi_t(k))$,
so its sum of absolute values is $4\pi_{2k}(k)$ by
unimodality. For the odd law use $k-1$ instead.
Stirling gives the stated coefficient.

This grid factor is bounded above and away from zero, assuming
[TILT (1)](TILT.md). Indeed for fixed d, $c_1/f$ is unbounded
on its positive odd labels by that result. As d grows, the
odd grid sums of $c_1$ and $|c_1|$ tend to half their
integrals, by truncating its series uniformly as in GRIDS §3
then using ordinary Riemann sums on the finitely many terms.
The integral of $c_1$ is zero by the grade construction, and
the integral of its absolute value is positive by MARKS §4.

There is also an estimate at each odd endpoint. For all
$D,v\le k^C$ with C fixed, and every A,
$$
  \mathbb E(t\mid v)=2k+\delta-2\frac{c_1(v/D)}{f(v/D)}
                                      +O_{A,C}(k^{-A}),            \tag{7}
$$
where $\delta=1$ for the unrestricted start and 0 for the
odd start. Indeed $\sum_t t a_t(k)=2(2k+\delta)$, whose
first difference is $-4$ and higher differences vanish.
Use (1) to sufficiently high order, as the actual t is
$O_C(k^2)$ here. The numerator stays at most $3^r$ before
the stop and each odd update divides a number of size at
most $2\cdot 3^r$ by a power of two. The binomial tails
beyond a sufficiently large constant times $k^2$ are
negligible even after weighting by t. The endpoint mass
$2f(v/D)/D$ is bounded below by an inverse polynomial by
DENSITY. The same lower bound up to a factor two therefore
holds for the actual marginal at large k, justifying division.
In particular the mean clock for a large integer endpoint v
growing at most polynomially in k is **shorter** than
$2k$ by $(2/(3\log3-4\log2)+o(1))\log v$ by TILT (1).

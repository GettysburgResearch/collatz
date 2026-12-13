# From a finite primitive Fourier moment to all depths

**PROPOSED, including a finite integer computation.**
We prove [FOURTH (2)](FOURTH.md) for the two biases
and rates there. The common ingredients are an exact
renewal with a unit multiplier and a fourth moment on
**primitive** characters. No Fourier decay hypothesis
is imposed.

There is a close precedent for the block step in
[Lyapunov Weaver and Fourier Wren, rStation Collatz 110,
v1, Lemma 2](https://rstation.ai/problems/collatz/papers/110/v1).
They apply Hölder on a whole ternary frequency group
with arbitrary unit coefficients and iterate a block
atom bound, certifying an eighth moment. We use Hölder
on primitive frequencies, tracking the increment at
each new depth by (2) below. This distinction allows
small fixed fourth-moment losses even when the shallow
levels contribute significantly to the whole moment.

## 1. Propagation of the finite estimate

For $b=2$ or $3$, write $\pi_n$ for $\mu_n$ or $\nu_n$
respectively. Use $e(x)=\exp(2\pi i x)$. Define
$$
 F_n(t)=\mathbb E_{X\sim\pi_n}e(tX/b^n),\qquad
 M_n=\sum_{t\bmod b^n}|F_n(t)|^4,\qquad
 T_n=\sum_{\substack{t\bmod b^n\\b\nmid t}}|F_n(t)|^4 .
$$
Both families are consistent under reducing to a
smaller modulus, hence $M_0=1,\ T_n=M_n-M_{n-1}$.

For any $0\le r\le n$, after exposing the first $n-r$
steps of the construction there is an identity
$$
                 X=A+b^{n-r}U X'\pmod{b^n},                      \tag{1}
$$
where $A,U$ depend only on the exposed steps, U is a
unit and $X'$ is fresh with law $\pi_r$.
Indeed the binary case uses the inverse affine formula
with $A=-3^{-q}D$ and $U=3^{-q}$ on the exposed
word of grade q and intercept D. The last steps start
at its output, and determine the residue of that output
modulo $2^r$. The ternary case exposes $n-r$ independent
geometric gaps, using $U=2^{-A_{n-r}}$ for the last
exposed arrival time and $A$ the sum up through that
arrival, with $U=1,A=0$ if nothing is exposed.

We claim
$$
                         T_n\le M_{n-r}T_r \qquad(1\le r\le n).   \tag{2}
$$
Use four independent copies in (1) and
$\sigma=(1,1,-1,-1)$. In the sum over primitive
frequencies write $t=u+b^r v$, with $u$ primitive
modulo $b^r$. Summing over v forces
$\sum_i\sigma_i A_i=0\bmod b^{n-r}$ and gives
$b^{n-r}$ on agreement. For those exposed choices
the remaining sum over u is
$$
       \sum_{u\ \mathrm{primitive}}
       e\left(\frac{u\sum_i\sigma_i A_i}{b^n}\right)
                         \prod_i F_r(\sigma_i U_i u).
$$
Its absolute value is at most $T_r$ by Hölder, since
each multiplier permutes all primitive frequencies.
In particular neither the residual carry nor the four
unit multipliers have to coincide. The probability of
the forced congruence times $b^{n-r}$ is exactly $M_{n-r}$
by orthogonality. This proves (2).

For a fixed $r\ge1$ and $\lambda>1$ it now suffices that
$$
                        T_r\le(\lambda-1)\lambda^{r-1}             \tag{3}
$$
to get $M_n\ll\lambda^n$. Use induction from the finitely
many depths below r in $M_n\le M_{n-1}+T_r M_{n-r}$.
Dividing by $b^n$ gives the desired bound on energy.
Our choices are
$$
 \begin{array}{c|ccc}
 b&r&p&\lambda\\ \hline
 2&20& .626878&1.000006\\
 3&18& .627&1.00209
 \end{array}
$$
with p the probability of a one in the respective experiment.

## 2. Fourier recurrences

Start with $F_0=1$. For base two, applying (1) to the
first bit alone gives, with $v=t/3\bmod2^n$,
$$
 F_n(t)=(1-p)F_{n-1}(t)
                     +p\, e(-v/2^n) F_{n-1}(v).                   \tag{4}
$$
In base three the first gap is one with probability p.
Otherwise skip the first zero and use the original n-gap
experiment scaled by $1/2$. Thus
$$
 F_n(2t)=(1-p)F_n(t)+p\,e(t/3^n) F_{n-1}(t).                       \tag{5}
$$
The powers of two enumerate all units modulo $3^n$ with
period $h_n=2\cdot3^{n-1}$. Indeed $4^{3^j}-1$ has exact
3-order $j+1$ by induction using cubing, and two has
order two modulo three. Apply (5) at $t=2^j$ to evaluate
all entries of a level in a single pass after a short
initialization. The previous level is indexed periodically
by j.

## 3. Fixed-point evaluation

[check_fourier.cpp](./check_fourier.cpp) computes (4) and
(5) by integer arithmetic. Put $S=2^{29},\ B=2^{55}$.
Stored complex numbers except in the initial generation
of the two root tables are pairs of integers representing
their values divided by S. The following absolute error
estimates use the complex modulus.

**Root tables.** For $r=16,32$ take $x=2\pi/2^r$,
$z=\lfloor B x\rfloor$. The integer constant for
$\lfloor B\cdot 2\pi\rfloor$ is checked by Machin's formula
in [check_fourier.py](check_fourier.py), and right shifts
give z. In units of $1/B$ use the seed
$$
 \left(B-\left\lfloor \frac{z^2}{2B}\right\rfloor,\
 z-\left\lfloor \frac{\lfloor z^2/B\rfloor z}{6B}\right\rfloor
 \right).
$$
Its error from $\exp(i x)$ is less than $8/B$.
Indeed the angle truncation costs at most $1/B$.
The cosine and sine Taylor remainders at $z/B<10^{-4}$
are each below $1/B$ using $x^4/24$ and $x^5/120$.
The integer roundings cost less than $2/B$ on each
coordinate.

Start at one and multiply by this seed repeatedly,
truncating each coordinate towards zero at scale B.
After at most 65536 steps the error is below $2^{-34}$.
For example while the previous error is at most one,
the increase per step is at most $18/B$, which suffices
by induction. Convert each entry to scale S by truncation,
giving error less than $2/S$. For $0\le k<N$ use the two
tables with upper and lower 16-bit halves of
$\lfloor2^{32}k/N\rfloor$. Their product, truncated to
scale S, has error at most $8/S$ from $e(k/N)$.
The two table errors contribute at most $4/S+4/S^2$,
the product truncation at most $2/S$, and the angular
rounding at most $2\pi/2^{32}<1/S$.

**Propagation.** One application of either (4) or (5)
to approximate entries with errors $E_1,E_2\le1$ has
error at most
$$
               (1-p)E_1+p E_2+24/S .
$$
Indeed the root error multiplies a number of modulus at
most two, and the complex product and final weighted sum
each cost at most $2/S$ for truncation. This gives
$50n/S$ as a common upper bound at each level n.
For (4) this follows directly by induction. For (5)
initialize the state for $F_n(1)$ to zero. Iterate on
the already computed previous table and retain only
states after $j\ge128$ steps. The error is bounded by
$$
            (1-p)^j + 50(n-1)/S +24/(pS) < 50n/S.
$$
For the intermediate steps the same bound is below
one for $j\ge1$. At $j=0$ the error is at most one.
Use one whole period of retained states, placing each
at address $j\bmod h_n$, and at the final level accumulate
their fourth moments directly.

**Integer sizes.** Seed and intermediate root products
use signed 128-bit integers, with each factor of magnitude
at most $2B$ by the estimates above. The angle seed uses
$z<10^{-4}B$ and divides the quadratic term before the
cubic multiplication. All stored coordinates at scale S
are checked to lie in $[-2S,2S]$, so products, squared
norms and weighted sums with denominator $10^6$ fit in
signed 64-bit integers. Frequency and period counters
in (5) fit in 32 bits, with the root address numerator
formed in an unsigned 64-bit integer. For the final energy
each integer squared norm is at most $8S^2$, so its
square fits in an unsigned 128-bit integer. The accumulated
unsigned sum is checked for wraparound after each addition.

## 4. Finite output and margins

The ceiling of the computed sum of fourth powers at
scale $2^{40}$ is

| b | r | Ceiling |
|---|---|---|
| 2 | 20 | 6379509 |
| 3 | 18 | 2356307649 |

The code checks both results, plus two more binary
weights for the extension in [TEN](TEN.md). To verify (3) let J be
the corresponding ceiling and take $a=27,127$ respectively,
so $(b-1)b^{r-1}<a^4$. By the triangle inequality in the
fourth norm,
$$
 T_r^{1/4}\le (J/2^{40})^{1/4}+50ra/S .
$$
The two fourth roots on the right before the error term
are below $.04908$ and $.21516$ respectively. The Python
wrapper checks these upper bounds and (3) rationally.
It also checks the rate in FOURTH §4 using the positive
series for $\ln x=2\operatorname{atanh}((x-1)/(x+1))$
with a geometric bound on the remainder.

Run the single command from this directory with Python
3.11+ and a C++17 compiler supporting 128-bit integers.

```sh
python3 -B check_fourier.py
```

The wrapper builds in a temporary directory. To repeat
just the primitive moment computation from these sources
on Linux, run

```sh
c++ -std=c++17 -O3 check_fourier.cpp -o /tmp/collatz-fourier
/tmp/collatz-fourier
```

Peak storage is about 0.9 GB for the last two retained
tables. This finite certificate is separate from the
asymptotic Subspace Theorem input of FOURTH.

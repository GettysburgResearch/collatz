# The critical dyadic moment tends to three at a fair source

**Proposed written theorem, conditional on [Packets (3), (5)][pack]
with its rational Subspace Theorem input.** We examine the small
moment pressure question of [Loops][loops] and [Bootstrap][boot].
There is a neighborhood of the fair source on which the **fourth**
and **sixth** moment pressures vanish. The neighborhood below is
ineffective, and we do not show it includes the bias $1/3$. See [Six](../bands/SIX.md) for a separate proof at $1/3$ and exponent six.

## 1. Statement

On binary integers let $T(x)=(3^e x+e)/2$, $e=x\bmod2$.
Give the parity sequence the iid Bernoulli-p law, and let
$\eta_p$ be the resulting law of x. The bijection at every
finite length follows by lifting each parity word by one digit.
On dyadic characters $\xi\in\mathbb Z[1/2]/\mathbb Z$ write
$$
   F(\xi)=\int e(\xi x)\,d\eta_p(x),\qquad
   U_n(d)=\sum_{\operatorname{ord}(\xi)=2^n}|F(\xi)|^d,\qquad
   e(t)=\exp(2\pi i t).
$$
At a fixed $d>3$ put $a=(d-1)/2$. There exist
$\epsilon_d,C_d>0$ such that for every $|p-1/2|<\epsilon_d$,
$$
       \boxed{\quad U_n(d)\le C_d |1-2p|^d\, n^{-a}
                                      \qquad(n\ge1).\quad}        \tag{1}
$$
Consequently the sum of d-th powers over the nonzero characters
is $O_d(|1-2p|^d)$. By [Packets (1)–(2)][pack] the power of n
cannot be improved for fixed nonfair p in this interval.
In particular, writing
$$
        d_*(p)=\inf\{d>0:\sum_{n\ge1} U_n(d)<\infty\},
$$
we obtain
$$
                 \lim_{p\to1/2,\ p\ne1/2} d_*(p)=3 .             \tag{2}
$$
Indeed at nonfair p the packet lower bound precludes summability
at three, and (1) applies for every fixed $d>3$. At the fair
source itself the measure is Haar. The order of the quantifiers
in (1) does not give $d_*(p)=3$ on an open interval.

For any fixed even $D\ge4$ in the role of d, (1) gives
$A_D(p)=0$ in [Loops (5)][loops], since
$M_n=1+\sum_{j=1}^n U_j(D)$ is then bounded. For example, for
six independent words of length n and any fixed grade k, the
probability that all six have grade k and that their integer
intercept numerators sum to the same value on the two halves
is at most $2^{-n}$. Indeed a larger normalized count would
multiply under concatenation and contradict boundedness.
The previous [high moment estimate][dyadic] gives some large
finite power for each bias. Here the exponent d is prescribed
first. The proof also gives a quantitative loss estimate valid
at the fair source, useful in perturbing the bias.

## 2. A strict loss on two-bit lifts

Write $\|s\|$ for distance to the nearest integer on the circle.
Division of a dyadic character by an odd integer means the unique
division **in the dyadic group**. Put $u=1-p$, $v=p$.
Conditioning on the first two parity bits gives, for $4x=s$,
$$
  F(x)=u^2 A+uv\big(e(-x/3)+e(-2x/3)\big)B
                              +v^2 e(-5x/9)C,                   \tag{3}
$$
where $A=F(s)$, $B=F(s/3)$, $C=F(s/9)$. This is the affine
inverse formula for the four words with intercept numerators
$0,1,2,5$ respectively. Each s has four lifts x differing by
$j/4$. The four individual phase factors, including 1, change
by four distinct characters of j, since the residues
$0,-1/3,-2/3,-5/9$ modulo four are distinct.

Regard $A,B,C$ as arbitrary complex numbers, and write $L_p(x)$
for the right side of (3). Let
$$
          W=(|A|^d+2|B|^d+|C|^d)/4 .
$$
For every $d>2$ there are positive constants $c_d,C_d'$ such that
$$
  \sum_{4x=s}|L_p(x)|^d
      \le (1+C_d' |p-1/2|) W
                - c_d \|s/3\|^2\, W .                           \tag{4}
$$
The strict term comes from comparing the **two occurrences of B**
on whichever lift has the largest modulus.

Here are details. It suffices by homogeneity to take $W=1$.
At the fair source the sum of squared moduli is
$$
          H=(|A|^2+2|B|^2+|C|^2)/4\le1
$$
by the four-point Fourier identity and convexity. Let x be a
maximizing lift and $M=|L_{1/2}(x)|^2$. Then
$$
   \sum_{4z=s}|L_{1/2}(z)|^d\le M^{d/2-1}H\le M^{d/2-1}.
$$
If $|B|<1/2$ then $H\le1-c$ for some $c=c(d)>0$ by compactness
and strict convexity, since equality requires all moduli one.
Otherwise the variance identity for the average of four terms
gives
$$
    H-M\ \ge\ |B|^2 |1-e(-x/3)|^2/16
       \ \ge\ \|s/3\|^2/64 .
$$
Indeed $|1-e(t)|\ge4\|t\|$ and $\|4t\|\le4\|t\|$.
For $0\le M\le1$ one has
$1-M^{d/2-1}\ge\min(1,d/2-1)(1-M)$. This proves the
strict estimate at $p=1/2$. The four d-th powers are uniformly
Lipschitz in p on the compact unit set for W, giving (4).

Sum (4) over the primitive characters of level n. Both
$s\mapsto s/3$ and $s\mapsto s/9$ permute that level. Every
lift has exact level $n+2$ when $n\ge1$. Keeping just the
contribution of B to the loss and decreasing the constant,
$$
 U_{n+2}(d)\le (1+C_d'|p-1/2|)U_n(d)
         -c_d'\sum_{\operatorname{ord}(s)=2^n}\|s\|^2|F(s)|^d .   \tag{5}
$$
In particular a long stretch of almost extremal transfers
at biases tending to $1/2$ would need primitive mass very close
to the zero angle.

## 3. A uniform estimate near the zero angle

Fix a compact interval of biases in $(0,\log_3 2)$ with $1/2$
in its interior. There is a constant $C=C(d)$, also depending
on this interval, such that for all integers $h\ge1$,
$$
 \sum_{\substack{\operatorname{ord}(s)=2^n\\\|s\|<2^{-h-2}}}
       |F(s)|^d
       \le C\sum_{h\le t\le n-2}(1+t)^{-a}U_{n-t}(d).             \tag{6}
$$
To see this, write $s=v_0/2^n$ with $v_0$ odd and centered,
and $v_0=3^r m$ with $3\nmid m$. Take the unique $\ell\ge2$
with $2^{\ell-2}\le|m|<2^{\ell-1}$. The small-angle condition
forces $\ell\le n-h$. Apply [Packets (3)][pack] with $t=n-\ell$
and sum. For $n=1$ the small-angle set is empty.

For clarity, the implied constant there is uniform in the
indicated interval. In [Packets (4)][pack] the conditional mask
at a fixed grade q is independent of p. Its estimate (5)
is stated uniformly for $q/t$ in a compact subinterval of
$(0,\log_3 2)$. Enlarge the bias interval slightly inside this
range for the central values of $q/t$. The complementary
binomial probability is exponentially small uniformly, while
the maximal binomial mass is at most $C/\sqrt{1+t}$ uniformly.
In the packet range $1/4\le|m|/2^\ell<1/2$, the conditional
mask is bounded by $C(1+|r-q|)^{-2}$ for central grades,
and $r=O(1+t)$. The two sums, first over q for each r and then
over r for each q in the convexity argument there, therefore
use only uniform constants. No nonvanishing packet lower bound
is used in (6).

## 4. Summing the recurrence

Now $a>1$. Choose h so large that
$$
              2^a C\sum_{t\ge h}(1+t)^{-a}\le 1/4 .
$$
Keep h fixed and put $\rho=c_d'2^{-2h-4}$, decreasing $c_d'$
if needed so that $0<\rho<1$. Restrict the bias interval so
that $C_d'|p-1/2|\le\rho/4$. From (5) and (6), dropping d from
the notation,
$$
       U_{n+2}\le(1-3\rho/4)U_n+
                  \rho C\sum_{h\le t\le n-2}(1+t)^{-a}U_{n-t}.
                                                                    \tag{7}
$$
Summing up to any finite n and bounding the convolution by its
full coefficient sum gives
$$
    \sum_{n\ge1}U_n\le 2(U_1+U_2)/\rho
                      \ll_d |1-2p|^d .
$$
In detail, the left side of the finite sum of (7) contains the
partial sum up to n less $U_1+U_2$ as a lower bound, while the
right side is at most $1-\rho/2$ times that partial sum.
Here $F(1/2)=1-2p$, and the single-step identity gives
$U_2=2(u^2+v^2)^{d/2}|1-2p|^d$.

For the pointwise conclusion divide by $|1-2p|^d$ in the nonfair
case and denote the resulting sequence by V. Let
$R_n=\max_{1\le j\le n} j^a V_j$.
In (7) the terms with $t\le n/2$ cost at most
$(\rho/4)n^{-a}R_n$ by the choice of h. The other terms cost
at most $C''_d\rho n^{-a}$ by the sum estimate. Thus
$$
    (n+2)^a V_{n+2}
        \le (1+2/n)^a\big[(1-\rho/2)R_n+C''_d\rho\big].
$$
For all sufficiently large n the coefficient of $R_n$ is
at most $1-\rho/4$, so the running maxima are bounded. Initial
indices are bounded uniformly by the sum estimate. At fairness
all primitive levels vanish. This proves (1).

### What remains for a specified bias

For $d=6$ the open bias $p=1/3$ would require enough control of
the small-angle term to absorb the two-step perturbation at that
specific value, or a different argument. In particular one
cannot increase h freely at fixed bias, since the loss in (7)
decreases with h. Even a complete sixth-moment estimate there
would address the pressure question in [Loops][loops] and
would still leave the pointwise positive-integer question open.

[pack]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/PACKETS.md
[loops]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/LOOPS.md
[boot]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/BOOTSTRAP.md
[dyadic]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/DYADIC.md

## 5. Consequences at the fair source

At $p=1/2$ itself the quotient $F(s)/(1-2p)$ at each nontrivial
dyadic character has a continuous extension in p. At exact level n,
it is the ordinary uniform Fourier coefficient of the terminal sign
$(-1)^{T^{n-1}x}$ on the residues modulo $2^n$. Indeed conditional
on the first $n-1$ parities, the two final lifts are separated by
$2^{n-1}$. They therefore have opposite characters, and multiplying
by the terminal sign makes the contributions equal. Applying
(1) after division and taking the finite-level limit gives
$$
  \sum_{j\bmod 2^n}\left|2^{-n}\sum_{x<2^n,\ x\ge0}
         (-1)^{T^{n-1}x}e(jx/2^n)\right|^d \ll_d n^{-(d-1)/2},
                          \qquad d>3 .
$$
The even frequencies vanish by the same lift symmetry. For the full
sequence on nontrivial characters the convergence of the quotient
is in $\ell^d$ by the summable majorant in (1). In particular this
argument handles the endpoint of the **bias interval** by a limit
and makes no claim at the moment exponent three.

Also for all p sufficiently close to $1/2$, sums of four
independent copies of the Bernoulli parity source, with any
prescribed odd binary multipliers, have continuous densities
relative to binary Haar measure between $1/2$ and $3/2$. Indeed
each odd multiplier permutes the dual group. Apply Hölder with
$d=4$ to the nonconstant coefficients and sum the Fourier series
absolutely, decreasing the bias interval once. This is an
additive statement on binary integers, without a conclusion on
the trajectory of one ordinary integer.

[Finite checks](check_fair.py) compare (3) with direct parity
enumeration and test the four-point identity and variance
inequality on small samples.

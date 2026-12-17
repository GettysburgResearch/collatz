# Fewer possible sums at a comparison endpoint

**D14, PROPOSED written proof, elementary.** Keep
[Slopes §2](../bridge/SLOPES.md), including distinct positive
shortcut states $x_0,\ldots,x_N$ in $[Y,DY]$, $Y\ge2$, and
$\rho=\log_3 2$. For fixed $3<D<6$ let
$$
       \sigma=\log_3(D/3),\qquad
       \beta=(\sigma+\rho-1)_+.
$$
Let $H_{k,t}$ denote the entropy in bits of the histogram from k
independent draws from the uniform distribution on t symbols.
Define
$$
      E_k(\sigma)=\frac{(\sigma-2\beta)H_{k,2}
                              +\beta H_{k,3}}{k}.                 \tag{1}
$$

**Theorem.** Whenever k is allowed in Slopes §2 with parameters
strictly above $\sigma$ and $v<\rho$, the following holds for
each fixed $\epsilon>0$.
$$
                  N\ll_{D,k,\epsilon}Y^{E_k(\sigma)+\epsilon}.
$$
In particular, throughout each of the following strict ranges
one can take the indicated exponent of Y, with no $\epsilon$
added to that column.

| Shortcut factor D | Odd-state factor C | k | Rounded upper exponent |
|---|---|---:|---:|
| $D<6$ | $C<4$ | 2 | 0.409 |
| $D<9/2$ | $C<3$ | 3 | 0.223 |
| $D<4$ | $C<8/3$ | 8 | 0.084 |
| $D<27/8$ | $C<9/4$ | 255 | 0.00213 |

For odd states start with any fixed $D>3C/2$ within the stated
range, as in Slopes. For $D\le3$ the logarithmic bound of
[Shortcut §5](../bridge/SHORTCUT.md) is stronger.
The table is a consequence of (1) and the strict inequalities
in the parameter choices. These bounds are for uninterrupted
segments only. There is no gain here on a trajectory allowed
arbitrarily many excursions.

## 1. A histogram bound

Let $U$ be the histogram of k independent draws on t letters
with arbitrary and possibly different laws. Then
$$
                           H(U)\le H_{k,t}.                      \tag{2}
$$
Here is a proof, using natural logs until the final conversion.
Write $p_j=\mathbb E U_j/k$. Ignore letters of mean zero.
The multinomial probability $R(u)=k!\prod_j p_j^{u_j}/u_j!$
has cross-entropy with the actual law at least its actual entropy,
by concavity of the logarithm or nonnegative relative entropy.
Consequently
$$
       H(U)\ln2\le -\ln(k!)+\sum_j
              \big[-kp_j\ln p_j+\mathbb E\ln(U_j!)\big].
$$
For each j, $U_j$ is a sum of k independent indicators with mean
sum $kp_j$. The expectation of a convex function of this sum
only increases weakly if two probabilities are replaced by their
average. Conditional on the rest, the coefficient of their product
in the expectation is the second difference of the function and
is nonnegative. Repeatedly average the smallest and largest
probabilities. The variance of the list decreases by half their
squared difference in the unnormalized sum of squares, so all
probabilities converge to $p_j$. Apply this to $\ln(n!)$.

The resulting one-variable function
$$
     F(p)=-kp\ln p+\mathbb E_{B\sim\mathrm{Bin}(k,p)}\ln(B!)
$$
is concave. For $k\ge2$ differentiating the binomial expansion
twice gives, with $J\sim\mathrm{Bin}(k-2,p)$,
$$
 F''(p)=-k/p+k(k-1)\mathbb E\ln(1+1/(J+1))\le0.
$$
Indeed $\mathbb E[1/(J+1)]=(1-(1-p)^{k-1})/((k-1)p)$.
The endpoints follow by continuity, and $k=1$ is immediate.
Jensen's inequality on all t letters, including any with zero
mean, bounds the sum by $t F(1/t)$. This proves (2) since
$H_{k,t}\ln2=tF(1/t)-\ln(k!)$.

## 2. A shorter description of a sum

Take $\sigma<\sigma'<v<\rho$ obeying the strict conditions of
Slopes §2, using $\sigma'$ in its lift. We can truncate first as
in [Shortcut (4)](../bridge/SHORTCUT.md) to guarantee the small
drift condition. Alternatively the already proved sublinear
bounds of Slopes suffice for $D<6$ and large Y.

Use $m=\lfloor c_0 N\rfloor$ for a sufficiently small fixed
$c_0>0$. Choose k disjoint open subintervals of
$(1-v,1-\sigma')$, at positive mutual separation, then one
shift in $[1,m]$ in each subinterval according to its phase.
As in Slopes, there are $\gg m$ choices in each. At the
comparison endpoint the k-term sums of the integral lifts
$K_i(l)$ are all distinct. To see this explicitly, a collision
would give the bound at the end of Slopes §2,
$$
 N\le 2h+2+\max\{100(1+S)k^2m/c,\ 2m+1+\log_2(4DY+1)\},
$$
where $S<2$ and c is the fixed separation. That deduction uses
only the collision and $m<N/3$, independently of how m was
chosen. Choose $c_0$ small relative to $c/k^2$. This excludes a
collision when N is a large enough multiple of $1+\log Y$.
Shorter N already satisfy the theorem.

Select the k shifts independently and uniformly from their
respective lists. Write $B_i$ for the sum of the k lifts and
$M_i$ for the sum of their marks $R_i(l)\in\{1,3\}$.
The entropy of $B_*$ at the comparison endpoint is at least
$k\log_2 N-O(1)$ by distinctness. We have
$$
     2B_{i+1}=3^{s_i}(B_i+M_i),\qquad
      1\le B_i\le 3k(4DY+1),\qquad
      s_i=\mathbf1_{\theta_i<\rho},\quad
      \theta_{i+1}=\{\theta_i-\rho\}.                              \tag{3}
$$
All phases in (3) are fixed before choosing the shifts.

Take $n=\lceil\log_2 Y\rceil$, and use the n rows of (3) adjacent
to the endpoint, beginning at $a=0$ for the initial endpoint or
ending at $a+n=N-m$ for the terminal one. Conditional on those
n values of $M_i$, two possible sequences of sums satisfy
$$
     2^n\Delta B_{a+n}=3^{s}\Delta B_a,\qquad
         s=\sum_{a\le i<a+n}s_i=\rho n+O(1).
$$
Thus $2^n\mid\Delta B_a$ and $3^s\mid\Delta B_{a+n}$.
Both moduli are $\gg Y$, so only $O_{D,k}(1)$ different
endpoint values are possible given the mark sums. In particular
$$
       k\log_2 N\le H((M_i)_{a\le i<a+n})+O(1).                 \tag{4}
$$

## 3. Counting one-row and two-row blocks

Only rows in $J=[1-v,1)$ on the phase circle can contribute
entropy. Outside J the marks all equal one. The switch from
one mark to another is restricted by
$$
                     R_{i+1}(l)=3^{s_i-e_{i+l}} R_i(l),
$$
where $e_{i+l}$ is the shortcut parity, by
[Shortcut (5)](../bridge/SHORTCUT.md).
If $\theta_i,\theta_{i+1}\in J$, then $\theta_i<\rho$ since
$v<\rho$. Thus $s_i=1$ and each mark can only increase weakly.
There are exactly three possible letters for this ordered pair
of marks. A run in J has length at most two since
$v<\rho<2(1-\rho)$. The start of a consecutive pair is
$\theta_i\in[1-v,\rho)$, of length $b=(v+\rho-1)_+$.

Uniformly in the starting phase, irrational rotation gives
$vn+o(n)$ active rows and $bn+o(n)$ consecutive pairs, with
a possible bounded truncation at the ends. For uniformity one
may approximate each interval indicator above and below by
continuous functions, then by trigonometric polynomials. Each
nonconstant exponential has bounded partial sums uniformly in
the starting point.

For a singleton row, the mark sum is a function of a histogram
on two letters. For a consecutive pair the two sums are a
function of a histogram on three letters. The k draws within
each block are independent by construction. Distinct blocks
need not be independent. By subadditivity and (2), (4) gives
$$
      k\log_2 N\le n\big[(v-2b)H_{k,2}+bH_{k,3}+o(1)\big].
$$
Taking fixed parameters $\sigma',v$ as close to $\sigma$ as
needed proves (1) with the stated $\epsilon$. For the table use
the choices of h in Slopes. At $k=2$, $H_{2,2}=3/2$ and
$H_{2,3}=2\log_2 3-2/3$. For the other rows $b=0$.

The [checker](check_entropy.py) verifies the rounded exponents,
finite histogram identities and endpoint congruences. The
entropy method here uses the earlier no-collision theorem for
distinct shortcut states. See also
[paper 259](https://rstation.ai/problems/collatz/papers/259/v1)
for entropy arguments on rank translates of cycles.

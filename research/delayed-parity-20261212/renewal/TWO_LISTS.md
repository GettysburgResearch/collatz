# An absolutely convergent ternary Fourier series at small bias

**PROPOSED written theorem with the analytical inputs of
[CLOCKS](../trits/CLOCKS.md).** Take independent bits of bias p
and apply the affine shortcut maps $x\mapsto(3^b x+b)/2$
on $\mathbb Z_3$, reading the bits from the outside in.
Equivalently let
$$
     Y=\sum_{i\ge1}3^{i-1}2^{-G_1-\cdots-G_i},
       \qquad \Pr(G_i=g)=p(1-p)^{g-1}\quad(g\ge1),
$$
where the gaps are independent. Its Haar density $D_p$ is
studied in [TILTED](../trits/TILTED.md). Here we obtain a
uniform estimate at **every** address in a smaller bias
range. We split fixed-grade digit lists into two independent
parts given the clocks and balance their logarithmic sizes.
The two conditional Fourier bounds then multiply.

## 1. Statements

For a character $\chi$ of $\mathbb Z_3$ let $h(\chi)$ be
the least $h\ge0$ such that the character factors through
$3^h$. With normalized Haar measure and $B\ge0$ put
$$
       \|f\|_{\mathcal A_B}=\sum_\chi
                   (1+h(\chi))^B|\widehat f(\chi)|.
$$
For **$0<p<1/5$** the law of Y has a continuous density
$D_p$, smooth in p with values in every $\mathcal A_B$,
and
$$
       0<c\le D_p(y)\le C\quad (3\nmid y),\qquad
                   D_p(y)=0\quad (3\mid y).                      \tag{1}
$$
These bounds and all norm bounds below are uniform on
compact subintervals of $0<p<1/5$. In particular there is
uniform convergence of the density on the k-trit cylinders,
with pointwise error $O_A(k^{-A})$ for every A, also for
each fixed number of p derivatives. This follows from the
norm bounds by Fourier truncation.

For every n and k, let $N_n(k,y)$ count binary words of
length n with k ones whose affine endpoint has residue
$y\bmod3^k$. The starting value has no effect on that
residue. This is the count in [SQUARE](../harmonic/SQUARE.md)
and [BRIDGE](../trits/BRIDGE.md). At $p=k/n$ in the same
range we have for every B
$$
 \boxed{\displaystyle
   \left\|\frac{3^kN_n(k,\cdot)}{\binom nk}-D_p\right\|_{\mathcal A_B}
                                     \ll_B \frac1n .}             \tag{2}
$$
In particular every unit target has
$N_n(k,y)\asymp3^{-k}\binom nk$, including targets chosen
after inspecting all the counts. These are **unrestricted**
inverse counts, without a record condition. Each word of
the indicated residue decodes a unique positive precursor
of any positive target in the class, since reversing the
maps uses doublings and divisions $(2y-1)/3$ whenever
integral. The residue condition ensures each division,
and every such division gives a positive odd integer.

More generally the full expansion of BRIDGE (1) holds in
$\mathcal A_B$ for these p, including the corresponding
uniform-composition law. The range $p<1/5$ is sufficient,
with no necessity claim. At $p>1/3$ the all-one word alone
makes the Haar density on the depth-k cylinder of $-1$
at least $(3p)^k$, so that (1) cannot hold on that range.
The statements give no boundedness claim for the fair bias.

## 2. Endpoint of the clock estimate

We need [CLOCKS (1)](../trits/CLOCKS.md) at $q=1$:
$$
   \mathbb E_\pi(Q/d)<1
             \quad\Longrightarrow\quad
            \mathbb E_\pi Z_j\ll_A (1+j)^{-A}.                  \tag{3}
$$
Use all the hypotheses there, including a positive mean
logarithmic drift and a clock with the stated mask test.
The arguments invoked there include PR 231's entropy and
Subspace Theorem inputs. We explain the endpoint change
since the stated range of that note has $q>1$.

In CLOCKS §§2–4 use $q=1$ and hence omit the terms with
factor $q-1$. In particular
$$
              F_1\le C B_0-K/2+C\log(j+1),                      \tag{4}
$$
with $B_0$ the expected number of jumps, K the causal
divergence of the clocks and j the length. This follows
from the chain rule and
[PR 231, GAPS (11)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md)
with $\epsilon=1/2$, using $\log w\le0$ there. Thus a
sequence approaching equality with $\log(j+1)=o(B_0)$
still satisfies $K=O(B_0)$ and the marginal divergence
is at most K. These give the hypotheses for marking and
the item limit of CLOCKS §2. No additional cost from §3
is needed. In §4 the finite retained component bound
(CLOCKS (6)) now uses
$$
    \mathbb E_\gamma\log(Q/d)-D(\gamma\Vert\pi)
                              \le\log\mathbb E_\pi(Q/d)<0
$$
when the expectation on the left is positive. The
nonpositive case, the marked components and the infinite
components have the same strictness arguments as there.
Consequently CLOCKS (2) holds for $F_1$.

For the last summation in CLOCKS §5, on the regular clock
strings the minimum number of jumps divided by $\log(j+1)$
still tends uniformly to infinity, which gives (3) there by
the same variational identity. On the exceptional clock
strings $K\ge c\sqrt j-O(1)$ by the marginal divergence.
If $B_0\ge c'\sqrt j$ use CLOCKS (2) for $F_1$ directly.
If $B_0<c'\sqrt j$ take $c'$ sufficiently small in (4).
Either way $F_1\le-c''\sqrt j$ for large j. This replaces
the auxiliary $q'<q$ in that summation and proves (3).
The argument is uniform on compact sets of strictly
positive clock laws for the same fixed lists with the
two strict margins bounded below, as in TILTED §2.
Specifically in a sequence of laws tending to a strictly
positive law one uses that limiting law in the item
limits and finite-component entropy inequalities of
CLOCKS §§2,4. The drift and gap estimates have uniform
margins, and the strict inequality in (3) persists at
the limiting law. As in TILTED, no comparison of the
likelihoods of two laws on an entire long string is made.

## 3. Balanced conditional lists

Take positive integers m and K to be chosen and use a
block length $L=2+Km$. Read one block in outer-first
order, and put $M=2^L$. For r ones in positions
$1\le s_1<\cdots<s_r\le L$ its map is
$$
       x\longmapsto\frac{3^r x+d}{M},\qquad
                   d=\sum_{i=1}^r3^{i-1}2^{L-s_i}.              \tag{5}
$$
The clock t reveals the number h of ones among the first
two bits, then each number $u_j$ of ones in the following
K consecutive blocks of m bits, and an independent fair
coin. Write $Q_t=3^r$ with $r=h+\sum u_j$. Given the clock
the orders within these pieces are independent and uniform.

Divide the m-bit pieces into two lists. Process the pieces
in order, putting the next one into the list of smaller
current sum of $\log\binom m{u_j}$, breaking ties toward
the first list. Each summand lies in $[0,m\log2]$,
so the two sums differ by at most $m\log2$. If
$d_i(t)$ is the product of the binomial counts assigned
to list i, then for both lists
$$
       d_i(t)\ge 2^{-m/2}
                   \left(\prod_{j=1}^K\binom m{u_j}\right)^{1/2}.
$$
Assign the initial pair to one of the lists by the fair
coin. For now place its one second if $h=1$. In list i
use the contributions to d of just the positions in
that list, retaining the full exponents of three from
(5). These are functions only of the choices for that
list given the clock, since all previous piece counts are
known. Each list has exactly $d_i(t)$ distinct integers
modulo M. Indeed at the last differing bit the difference
has an odd coefficient times the corresponding power of
two, and all terms to its right agree including their
exponents of three. If $r=0$ the only integer is zero.
For $h=1$ restoring the possible initial swap adds
$2^{L-2}$ with probability $1/2$ to its assigned list,
independently of all remaining choices. Thus for that
list the squared Fourier mask in CLOCKS is
$\cos^2(\pi 2^{L-2}x)$, and for a list without a mixed
pair it is 1. Each list has a positive probability clock
enforcing the dyadic test by the coin.

It remains to check the clock condition. For each i,
$$
 \begin{aligned}
   \mathbb E Q/d_i
   &\le 2^{m/2}(1+2p)^2
       \left(\sum_{u=0}^m
             \binom mu^{1/2}(3p)^u(1-p)^{m-u}\right)^K\\
   &\le 2^{m/2}(1+2p)^2
       \left(\sqrt{m+1}\big((1-p)^2+9p^2\big)^{m/2}\right)^K .
 \end{aligned}                                                    \tag{6}
$$
The second bound is Cauchy–Schwarz. For $0<p<1/5$ the
quantity $(1-p)^2+9p^2$ is strictly below one. On any
fixed compact subinterval first choose m to make the last
parenthesis strictly less than one, then K to give
$\mathbb E Q/d_i<1$ uniformly. The mean log drift is
$L(\log2-p\log3)>0$ and the grades are nonconstant.
This verifies all the clock conditions in §2.

## 4. Multiplying the Fourier estimates

Fix j outer-first clocks $\omega=(t_1,\ldots,t_j)$.
Take the conditional distribution of the image of Haar
measure under these j blocks, with density $H_{\omega,j}$.
It is a density on cylinders of depth
$s_j=\sum_{i=1}^j r_{t_i}$. Let $H_{\omega,0}=1$.
For each of the two lists use the same construction,
with the block multiplier $Q_t/M$ unchanged and the
translation coming only from that list. Denote these
densities by $H_{\omega,j}^{(1)},H_{\omega,j}^{(2)}$.
Given the clocks,
$$
                    H_{\omega,j}
                 =H_{\omega,j}^{(1)}*H_{\omega,j}^{(2)} .
$$
Indeed all digit choices, including the restored swaps,
are independent between the lists, their translations
add, and two independent Haar inputs sum to Haar.

For each of the three constructions the difference
between j and $j-1$ blocks has Fourier support exactly
in the sense of containment in
$s_{j-1}<h(\chi)\le s_j$. In the lower frequencies the
new block is invisible and above $s_j$ Haar kills the
coefficient. On this band each list's sum of squared
moduli is its $Z_j$ of CLOCKS at the **reversed** clock
string. This is the lift identity of TILTED §2. To see
it directly write a character frequency as
$\xi/3^{s_j}$ and take the centered phases of the block
digits in (5) in reverse order. At the block a in the
original order the phase is the residue fraction of
$\xi 3^{s_{a-1}}M^{-a}/3^{s_j}$, with M inverted.
The successive reverse phases then obey
$Q_{t_a}x_{\rm new}=M x_{\rm old}\pmod1$ starting at
$x_{\rm old}=0$. The band condition says the first new
phase is nonzero. The lifts give a bijection with these
frequencies since the final phase is
$\xi M^{-1}/3^{s_j}$ and determines all previous ones
on the ternary torsion group. The squared modulus of
each factor is the corresponding list mask times its
squared digit transform.

Cauchy–Schwarz on this band, then on the clocks, and (3)
give for any $B\ge0$ and N
$$
 \begin{aligned}
 \mathbb E\|H_{\omega,j}-H_{\omega,j-1}\|_{\mathcal A_B}
   &\le (1+jL)^B\mathbb E\sqrt{Z_j^{(1)} Z_j^{(2)}}\\
   &\le (1+jL)^B\sqrt{\mathbb E Z_j^{(1)}
                               \mathbb E Z_j^{(2)}}
        \ll_{B,N} (1+j)^{-N}.                                    \tag{7}
 \end{aligned}
$$
The expectations in the second line are at the same
clock law, and no independence of these two $Z_j$ is
being asserted.

Summing increments gives convergence of the mean densities
in every $\mathcal A_B$. The limit is the law of Y by
testing fixed trit cylinders, since the number of ones
diverges almost surely. The clock law depends smoothly on
p, and each fixed derivative of order a of a string
probability is bounded by $O_a((1+j)^a)$ times that
probability on the compact p set. Differentiate the series
using (7). In particular this specifies a jointly continuous
version. It satisfies pointwise
$$
       D_p(y)=(1-p)D_p(2y)
           +3p\mathbf1_{y\equiv2\ (3)}
                              D_p\big((2y-1)/3\big)
$$
by the first bit decomposition. The measure is supported
on the units. If the density vanished at one unit, it
would vanish under all subsequent doublings of that unit.
Those points are dense in the unit group because 2 has
order $2\cdot3^{h-1}$ modulo $3^h$ for each h, by cubing
and induction. This contradicts integral one. Compactness
now proves (1).

## 5. Conditioning on an exact grade

For a word of length n expose the first $b=n\bmod L$
outer bits individually, then the successive clocks on
the remaining full blocks. Take density increments as
in §4 with those initial maps applied as well. Use as
the term at $j=0$ the image of Haar under just the
initial bits. Since an affine push by these b maps
costs at most $3^b(1+b)^B$ in $\mathcal A_B$, (7)
continues to hold for the remaining increments.
Indeed a multiplier $3^u 2^{-b}$ on the input takes
each frequency to one having at most $3^u$ preimages,
of depths increased by at most u.

At $p=k/n$ in the compact interval, conditioning on the
exact grade costs $O(\sqrt n)$ by Stirling. The increments
with $j>n^{1/4}$ can therefore be discarded with error
smaller than every polynomial. Each earlier increment F
depends only on $s=b+jL$ bits and independent coins,
via the indicated clocks. The ratio of its prefix
probabilities under exact grade to the iid law is
$$
       \frac{(k)_u(n-k)_{s-u}}
                 {(n)_s\,p^u(1-p)^{s-u}}=1+O(s^2/n)
$$
at u ones, using falling factorials. Thus the conditioning
error summed with (7) is $O_B(1/n)$. Conditional on the
full clock string with the specified total, the digit
choices are still independent and uniform, so the
conditioned sum gives precisely the first density of (2).
The unrestricted infinite sum gives $D_p$. This proves
(2).

For higher orders use [BRIDGE §§2–3](../trits/BRIDGE.md)
on the same increments in $\mathcal A_B$. Its finite
exchangeability identity is linear and the error estimate
there uses only the triangle inequality and the expected norm
of each increment, here supplied by (7). The cutoff may use
$s\le n^{1/4}$ directly. This gives its full expansion,
with the stated order of error in $\mathcal A_B$.
For the innermost-one version use the subtraction in BRIDGE,
or directly the identity
$k C_{n,k}=n R_{n,k}-(n-k)R_{n-1,k}$ in its notation,
since an innermost zero preserves Haar. The corresponding
exchangeable population for the first s bits then has
length $n-1$ and grade $k-1$, giving the shifted coefficients.

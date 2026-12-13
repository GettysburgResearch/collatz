# A square-root weighted sibling criterion

**Proposed written theorem.** Let b be a binary coloring of the positive integers invariant under
the shortcut $T(2x)=x$, $T(2x+1)=3x+2$. On the octave
$I_j=[2^j,2^{j+1})\cap\mathbb Z$ put
$$
 U_j=2^{-j}\sum_{x\in I_j}|b(2x+1)-b(x)|,\qquad
 V_j=2^{-j}\sum_{x\in I_j}|b(x+1)-b(x)|.
$$
Assuming the joint mixing and selected block inputs specified below,
every nonconstant b satisfies
$$
             \boxed{\quad\sum_{j\ge1} U_j/\sqrt j=\infty.\quad}     \tag{1}
$$
In particular $U_j=O(j^{-1/2}(\log j)^{-1-\epsilon})$ is impossible.
The upper order $O(1/\sqrt j)$ follows from [BLOCK](BLOCK.md) for
adjacent pairs, by conditioning on the first input being even.
Convergence up to order $(\log j)^{-1}$ relative to that upper
bound remains an open case for this method.

The test applies to the indicator of eventual arrival at one.
For that indicator, summability in (1) is equivalent to the
Collatz conjecture. Uniform lower density in intervals used below
is supplied by [DENSE](DENSE.md), with the elementary alternative
[ELEMENTARY](ELEMENTARY.md). The new input from the same
[Weaver–Wren 48](https://rstation.ai/problems/collatz/papers/48)
as TARGET is its selected-block control in (70)–(75).
For comparison see [212](https://rstation.ai/problems/collatz/papers/212)
on sibling disagreements and [275](https://rstation.ai/problems/collatz/papers/275)
on finite deadlines. The criterion concerns the actual invariant color.
[WINDOW](WINDOW.md) §1 gives a quantitative version on finite windows.

## 1. Transport across a fixed fraction of the bits

Write $\gamma=\log_2 3$, $\rho=2-\gamma$ and
$$
                    f_m(\theta)=b(\lfloor 2^{m+\{\theta\}}\rfloor)
$$
on the unit circle with normalized Lebesgue measure. We prove that for
each large integer m there are an integer $.94m\le n\le .98m$ and
a rotation $\psi$ such that
$$
 \|f_m-f_n(\cdot+\psi)\|_1
 \ll m^{-3}+\frac1{\sqrt m}
           \sum_{.9m\le j\le m}(U_j+V_j).                          \tag{2}
$$
The constants are independent of b.

Here is why this suffices. Separating even and odd x gives
$V_j\le U_{j-1}+V_{j-1}/2$ for $j\ge1$. If the series in (1)
converges then so does its version with V, by geometric summation.
Iterate (2) until the scale first goes below a large fixed integer
$J$. The errors sum to $o_{J\to\infty}(1)$ uniformly in the starting
scale, because the windows $[.9m,m]$ have bounded overlap under the
geometric decrease. The composed rotations preserve the norm.
Thus each large $f_m$ is approximated to this accuracy by a rotation
of one of the finitely many $f_n$, $.94J\le n\le J$.

For nonconstant b choose a target of each color prime to three.
Such a target exists by taking a forward step from any odd multiple
of three after removing initial twos. DENSE with $A=1$ and
$H=1$, $r=0$, gives a fixed positive lower fraction for each color
on every interval of length a fixed positive fraction of an octave
for sufficiently large octaves. The lower fraction can be chosen
independent of that fixed length, because only the threshold on
the octave need grow. Equivalently this holds in the logarithmic
coordinate $\theta$ by bounded distortion. A rotated $f_n$ has
$O(2^J)$ intervals of constancy. Discard pieces of length less than
$2^{-J-5}$, retaining at least half the circle. On the remaining
intervals $f_m$ must disagree with this approximation by a fixed
positive fraction for m large enough in terms of J. This contradicts
(2) iterated with J sufficiently large.

## 2. Selecting many dates with controlled endpoints

For $0\le\theta<1$ start $x=\lfloor2^{m+\theta}\rfloor$.
Its law is bounded by a constant times uniform measure on $I_m$.
Under the latter measure its first m shortcut parities are independent
fair bits by the binary parity bijection. Write $p_t$ for the number
of odd departures before t, and set
$$
       L_t=t-\lfloor\gamma p_t\rfloor,\qquad
       T^t x=3^{p_t}2^{-t}x+D_t.
$$
Use integers $.05m\le t\le .35m$, and keep only
$.01m\le p_t\le .30m$. Except on an exponentially small set all
these count restrictions hold, and $L_t$ travels from below $m/40$
to above $m/20$, by binomial concentration. It changes by at most
one per step.

For a word with p odd departures, read from the end. Its positive
gap lengths $e_1,\ldots,e_p$ count back through each successive odd
departure, including it, omitting an initial run of evens. Put
$$
 S_j=\sum_{i\le j}e_i,\qquad
 \beta_j=\sum_{i=1}^j3^{i-1}2^{-S_i},\qquad
 \omega_j=3^j2^{-S_j}.
$$
Then $D_t=\beta_p$. All gap probabilities below use independent
geometric letters of mass $2^{-e}$.

Use the block lengths $b_i$, prefix families $\Gamma_i$, lengths
$d_i$ and depths $Q_i=d_i+k_i$ of [48, (70)](https://rstation.ai/problems/collatz/papers/48).
Choose i so $b_i\asymp m^{1/10}$, whence
$d=d_i\asymp k_i\asymp Q=Q_i\asymp m^{1/10}$. We use the following
consequences of (70)–(75):
$$
 \Pr(\Gamma_i)\ge p_*>0,\quad
 S_d\le3d,\quad \beta_d\le B_*,\quad \omega_d\le16^{b_0-b_i}
                       \quad\text{on }\Gamma_i,                  \tag{3}
$$
and
$$
             \sup_z 3^Q\Pr(\Gamma_i,\ \beta_Q=z\bmod3^Q)
                          \le C.                                  \tag{4}
$$
To see (4) explicitly, for fixed i the left-hand density times
$2/3$ is the fixed-base limit $g_i$ of (75). Indeed at any
$n\ge Q$ with central total $2n$, (71)–(74) count the event
$\Gamma_i,\ \beta_n=z\bmod3^Q,\ S_n=2n$, multiplied by
$(2/3)3^Q$. The residue is determined by the first Q letters.
Conditioning on $S_n=2n$ tends on these letters to the original
geometric law, by the negative binomial formula for each fixed
tuple and total mass one. Now (75) bounds the sup norm of
$g_{i+1}$ minus lifted $g_i$ by the summable $\epsilon_i$, proving
(4) uniformly. This step uses neither an upper bound on
unrestricted atoms nor a rate for the fixed-base limit.

Call t selected when the reversed gaps begin with $\Gamma_i$ and
$D_t\le B_*+1$. Uniformly except on a set of measure $O(m^{-5})$,
every interval of $\lfloor m^{.4}/2\rfloor$ consecutive t in our
range contains $\gg m^{.4}$ selected dates. Indeed the prefix test
uses only the last $3d$ parity bits by (3) and has probability at
least $p_*$. Split the dates by residues modulo $3d$, so windows
in any one group are independent. Apply the binomial lower tail
in each group and sum over all groups and intervals. Also
$\mathbb E\sqrt{D_j}\ll1$ for $j\le m$ since the fair update
$d\mapsto(3^a d+a)/2$ contracts the square root in expectation
up to a bounded additive term. Thus $\max_{j\le m}D_j\le m^{20}$
except on a set of measure $O(m^{-9})$. On this event the
prefix test implies the required offset bound by
$D_t=\beta_d+\omega_d D_{t-S_d}$.

Consequently, for every integer interval
$\mathcal B\subset[m/40,m/20]$ of $W=\lfloor m^{.4}\rfloor$
consecutive losses, at least $cW$ selected t have
$L_t\in\mathcal B$, except on a single set of measure $O(m^{-5})$.
Indeed while crossing the interval it spends W consecutive dates
there between the last visit to the lower end before first reaching
the upper end and that first upper visit.

## 3. The endpoint measure at a fixed clock

Fix t and p in the ranges above,
$L=t-\lfloor\gamma p\rfloor\in[m/40,m/20]$, and $\ell=m-L$.
For any set $A\subset[2^{\ell-1}, 5\cdot2^\ell]\cap\mathbb Z$,
$$
 \Pr(t\text{ selected},\ p_t=p,\ T^t x\in A)
 \ll \frac{e^{-c(t-2p)^2/m}}{\sqrt m}\,\frac{|A|}{2^\ell}
                         +m^{-10}.                                \tag{5}
$$
Here probability on the left is over $\theta$. Each word and
endpoint z determine x uniquely. Necessarily
$z\equiv\beta_p\bmod3^p$, with dyadic rationals reduced as usual.
Each composition of total $s\le t$ gives one word by prepending
$t-s$ even bits. Thus the probability is at most a constant times
$$
   2^{-\ell}\sum_{z\in A}\sum_{s\le t} 2^{s-t}
        3^p\Pr(\Gamma_i,\ \beta_p=z\bmod3^p,\ S_p=s).             \tag{6}
$$
Indeed $2^{t-m}/3^p\le2^{-\ell}$.

Replace the density inside by
$3^Q\Pr(\Gamma_i,\ \beta_Q=z\bmod3^Q,\ S_p=s)$.
This costs $O(m^{-10})$ by the averaged joint mixing estimate
[48, (65)–(66)](https://rstation.ai/problems/collatz/papers/48)
at power 120. To justify the restriction to $\Gamma_i$, condition
on each accepted prefix of d letters. The tail of length $p-d$
has the original law and is observed modulo $3^{p-d}$.
The map $v\mapsto\beta_d+\omega_d v$ bijects it to one fiber
modulo $3^d$ at depth p, carrying averaging at depth $k_i$
to averaging at depth Q. The total S is translated by $S_d$.
Thus the summed absolute oscillations over all s are at most
$C k_i^{-120}$ by averaging over prefixes and the triangle
inequality. Each residue modulo $3^p$ occurs $O(2^\ell/3^p)$
times in the displayed range, since $3^p\ll2^\ell$.

The coarse law with $S_Q>3Q$ contributes exponentially little
in Q to (6) by the geometric tail bound on that total and the
same residue count at depth Q. Otherwise, given the first Q
letters, the remaining $p-Q$ letters have total with mass at
$s-S_Q$ bounded by
$$
              \frac{C}{\sqrt m} e^{-c(s-2p)^2/m}.
$$
This follows by Stirling from $2^{-v}\binom{v-1}{p-Q-1}$ at
$v=s-S_Q$, since $p-Q\asymp m$, $v\le t=O(m)$ and
$Q=o(\sqrt m)$. Applying (4) and summing with weights $2^{s-t}$
proves (5). For this last convolution split at $t-s=|t-2p|/2$.

## 4. Comparing the two mantissas

For a bin $\mathcal B$ put $n=m-\max\mathcal B$ and take integer
$p_0$ nearest to $(\max\mathcal B)/\rho$. Fix a selected t with
$p_t=p$ and $L\in\mathcal B$, and set $z=T^t x$, $\ell=m-L$.
Define for integer j
$$
                     z_j=\lfloor2^{\ell+\{\theta+j\gamma\}}\rfloor.
$$
Then
$$
  |z-2^{\ell+\theta+\{p\gamma\}}|\le B_*+2 .
$$
In particular z lies in the range of (5) for large m.
It differs from $z_p$ or $2z_p$ by a bounded integer.
For **every** j the number of possible integer z given $z_j$
is bounded by an absolute constant, independent of $|j-p|$.
Indeed $2^{\ell+\theta+\{p\gamma\}}$ is a multiple of
$2^{\ell+\{\theta+j\gamma\}}$ by one of finitely many factors
$2^{\{(p-j)\gamma\}+a}$ with $a\in\{-1,0,1\}$.
The bounded rounding error does not accumulate. At any lower
level $i\le\ell$ the corresponding count is $O(2^{\ell-i})$
by grouping fine cells.

If $b(z)\ne b(z_p)$, the possible z number at most
$C2^\ell\sum_{i=\ell-1}^{\ell+2}V_i$ by invariance under
doubling and the bounded integer difference above.
For consecutive j we have $2^a z_{j+1}=3z_j+O(1)$ with
$a=1$ or 2. Comparing this to
$b(3z_j+2)=b(2z_j+1)$ shows that the number of possible z
with $b(z_j)\ne b(z_{j+1})$ is at most
$$
               C2^\ell\left(U_\ell+
                      \sum_{i=\ell-1}^{\ell+3}V_i\right).
$$
Indeed a bounded shift changes the color only within bounded
distance of an adjacent disagreement. Each potential discrepancy
there determines only a bounded number of $z_j$ and hence of z.
Finally, descending from $\ell$ to n at the fixed phase
$\{\theta+p_0\gamma\}$, the dyadic floors are parents of one
another. At each level i the number of z that can witness a
disagreement is at most $C2^\ell U_i$ by the lower-level count.
Together these comparisons bound the number of z on which
$f_m(\theta)\ne f_n(\theta+p_0\gamma)$ is possible by
$$
  C2^\ell\left(
   (1+|p-p_0|)\sum_{i=\ell-1}^{\ell+3}(U_i+V_i)
                +\sum_{i=n}^{\ell} U_i\right).                    \tag{7}
$$
We used invariance along the actual t steps to obtain
$f_m(\theta)=b(z)$.

Apply (5) to (7). For fixed L the clock t is determined by p.
Since $t-2p=L-\rho p+O(1)$ and $W\le\sqrt m$, the Gaussian
factor in (5), including $1/\sqrt m$, sums over p to $O(1)$
and its first absolute moment about $p_0$ is $O(\sqrt m)$.
Sum next over L in the bin and divide by $cW$, using the
multiplicity from §2. We obtain
$$
 \|f_m-f_n(\cdot+p_0\gamma)\|_1
   \ll m^{-4}+\frac{\sqrt m}{W}
                     \sum_{n-1\le i\le n+W+3}(U_i+V_i).
$$
Here the dyadic descent term has coefficient $O(1)$, absorbed
since $W\le\sqrt m$. Average over $\gg m/W$ disjoint bins in
the loss range. Their slightly enlarged ranges have bounded
overlap, so at least one gives (2). This proves (1).

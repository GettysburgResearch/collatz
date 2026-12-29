# Normality in growing windows at the bottom of ordinary numerals

**Explore · PROPOSED.** This applies [Oscillation](Oscillation.md)
to the same ordinary, positive, odd-to-odd trajectory, using the
bit argument of [Digits][digits] with a variable margin at the
bottom. The single-trajectory conclusion concerns a spatial
average in each row and a density-one set of rows. In particular,
it allows the units bit to be one on every row. All logs are binary.

## 1. Main consequence

Take $N$ consecutive odd states $x_i$ and suppose
$$
           N^a\le M\le N^B,\qquad
           \#\{i:x_i<M\}\le N^{1-\eta}
$$
for fixed $0<a<B,\eta>0$. Let $L$ be an integer satisfying
$$
          L/\log\log N\longrightarrow\infty,\qquad
                             L\le\lfloor\log M\rfloor .
$$
Fix any sequence $\epsilon_N\to0$ of nonnegative numbers.
Except on $o(N)$ rows, the following holds for every row with
$$
                       M\le x_i\le M\,2^{\epsilon_N L}.          \tag{1}
$$
In the **bottom $L$ bits** of the ordinary base-two numeral
of $x_i$, each fixed binary word $w$ occurs with frequency
$$
                             2^{-|w|}+o(1).                      \tag{2}
$$
Use the usual order of the digits and count all contiguous
occurrences wholly inside the window, permitting overlaps.
One may require (2) throughout all subintervals of the bottom
window of lengths at least $\zeta L$ for any fixed $\zeta>0$,
and simultaneously for any fixed finite list of test words.

In particular consider primitive positive integer cycles with
least odd period $N\to\infty$, minimum $M$, and maximum odd
state at most $M(\log N)^A$ for some fixed $A$. Then (2)
holds for all but $o(N)$ of the odd states for **every
choice of the length sequence** above. Indeed $M\ge
N/(\log N)^A$ by distinctness, and $M\le N^{O(1)}$
by the classical two-logarithm estimate as in
[Orbits §3][orbits]. To see the latter with the odd clock,
write $2^{a_i}x_{i+1}=3x_i+1$ around the cycle and put
$m=\sum_i a_i$. Then $m\le2N$ and
$$
      0<m-N\log 3=\sum_i\log(1+1/(3x_i))\ll N/M .
$$
The cited lower bound for the difference gives the assertion.
Now $\epsilon_N=A(\log\log N)/L$ in (1) tends to zero.

For example on such cycles one can take
$L=\lceil(\log\log N)^2\rceil$. The claim gives no fair law
at a single fixed position above the units bit and does not
exclude these cycles.

## 2. Runs read from the leading end

Retain the notation of Oscillation. Write $n=\log N$ and
$B_d(i)=\lfloor2^d m_i\rfloor\bmod2$, so $d=1$ gives the bit just
below the leading one. Fix $a_0>0$ and take a depth $d$ with
$$
      a_0 n\le d,\qquad S=\lfloor\log M\rfloor-d\ge1,
              \qquad \omega(S)=S/(1+\max(0,\log(n/S))).
$$
There are constants $c,c'>0$, $c'>6c$, such that for
$1\le r\le c\omega(S)$ the law of $r$ consecutive bits at
depths $d,\ldots,d+r-1$ over the $N$ rows differs in total
variation from uniform by
$$
                              O(2^{-c'\omega(S)}).              \tag{3}
$$
We give also the time version. For intervals $J\subseteq[0,N-r+1)$,
$I\subseteq[0,1)$ and $E\subseteq\{0,1\}^r$,
$$
 \begin{aligned}
 \frac1N\#\{i\in J:\theta_i\in I,\
                       (B_d(i+j))_{0\le j<r}\in E\}
           =\frac{|J\cap\mathbb Z|}N\,|I|\,\frac{|E|}{2^r}
                                  +O(2^{-c'\omega(S)}).
 \end{aligned}                                                    \tag{4}
$$
For intervals extending all the way to the end in the
spatial assertion the missing last $r$ rows may simply be
added back. As in Digits, one can also take any list of sites
$(j,d')$ with $0\le j<r$, $|d'-d|\le r$ provided that
$\lfloor\theta+j\log3\rfloor-d'$ are distinct on each
phase cell inside $I$. The uniform probability in (4)
then refers to the length of the list.

Here are details of the transfer. We can decrease the fixed
lower exponent $a$ in Oscillation so it is at most $a_0$.
Use the fine coordinate
$$
          D=d+r,\qquad R=4r+3,\qquad
                           Y_i=\{2^{D-R}m_i\}.
$$
Choose $c$ sufficiently small. The frequencies
$h2^{D-R}$ for $1\le h\le 2^{\nu\omega(S)}$, $\nu>0$
small and fixed, lie between $N^{a/2}$ and $M2^{-S/2}$
for large $N$. By (1) of Oscillation at these frequencies,
using $\omega(S/2)\gg\omega(S)$, and Erdős–Turán as in
[Digits §2][digits], the joint tests
$i\in J,\theta_i\in I,Y_i\in U$ for intervals $U$ have
normalized discrepancy $O(2^{-\nu'\omega(S)})$ from
$(|J\cap\mathbb Z|/N)|I||U|$ for some $\nu'>0$. The total
mass estimate uses the phase discrepancy of Oscillation.
These estimates hold uniformly in sufficiently small $c$.

We recall the triangular digit test to make the error dependence
explicit. Discard starts with any low state in the next $r$ dates,
at cost $O(rN^{-\eta})$. At time $i+j$ the unwrapped phase is
$\theta_i+j\log3+O(r/M)$ up to an integer. Apart from a proportion
$O(r^2/M+rN^{-c_0})$ near the phase cuts, with $c_0$ from
Oscillation (2), the normalization gives
$$
       m_{i+j}=3^j2^{-p_j}m_i+O(r/M),\qquad
                         p_j=\lfloor\theta_i+j\log3\rfloor .
$$
Separate the $O(r)$ phase cells fixing all $p_j$.
At site $(j,d')$ put $s=p_j+D-d'$, so $0\le s<R$.
The test with the error omitted is
$$
                     \left\lfloor 3^j 2^{R-s}Y_i
                             \right\rfloor\bmod2 .
$$
For uniform $Y$ condition on $\{2^R Y\}$. The bit at position
$s$ from the right in the uniform $R$-bit integer
$\lfloor2^R Y\rfloor$ enters exactly once with odd multiplier.
The lower bits and conditioned fraction determine the remaining
carry. Distinct positions therefore give independent fair
outputs. This includes the horizontal and vertical lists.

The physical error after scaling is $O(r2^{r-S})$ at each site.
For uniform $Y$ the probability of lying within this distance
of a test boundary in its scaled coordinate is $O(r2^{r-S})$.
There are at most $R$ sites and each test and error set uses at
most $2^{O(r)}$ intervals on the $Y$ circle. Apply the joint
discrepancy estimate to their common refinement and to the
phase cells. Since $\omega(S)\le S\le Bn$, all the resulting
errors are $O(2^{-c'\omega(S)})$ for suitably small fixed $c'$
and then $c<c'/6$ sufficiently small. This proves (3) and (4).

## 3. Returning to the bottom

Fix a small tolerance $\delta>0$. In depth coordinates use
the length-$L$ strip ending at $d_*=\lfloor\log M\rfloor$.
Omit the first and last $\lceil\delta L\rceil$ digits.
All remaining depths satisfy the requirements of §2 with
$a_0$ depending only on $a,\delta$, and $S\ge\delta L$.
Split them into blocks of length
$$
        r=\left\lfloor c\,\omega(\delta L)/2\right\rfloor ,
$$
discarding a last incomplete block. Here $r\to\infty$ and
$r\le\delta L$ after decreasing $c$. For a uniform $r$-bit
word the expected absolute deviation of the frequency of $w$
from $2^{-|w|}$ is $O_w(r^{-1/2})$, by the variance estimate
using independence of nonoverlapping tests. By (3) the
mean over rows of the same deviation in each block is
$O_w(r^{-1/2}+2^{-c'\omega(\delta L)})$.

Average these absolute deviations **before** using Markov's
inequality on rows. The mean remains $o(1)$ even when there
are many blocks. Tests crossing block boundaries cost
$O_w(1/r)$ in frequency. This controls also every subinterval
of length at least $\zeta L$, since its whole blocks contribute
at most $O(1/\zeta)$ times the average absolute deviation
and its two partial blocks and the omissions cost
$O_w(\delta/\zeta)$.

Finally on a row satisfying (1) the bottom $L$ bits correspond
to translating this original length-$L$ strip by at most
$1+\epsilon_N L$ positions. The resulting frequency change on
each subinterval is $o(1)$ uniformly in the row. For any fixed
error tolerance choose $\delta$ sufficiently small first.
The fraction of violating rows tends to zero. Letting the
tolerance decrease slowly yields (2), including its uniform
version for the stated subintervals.

[digits]: ../bulk-digits/Digits.md
[orbits]: ../cycle-count-dec29/Orbits.md

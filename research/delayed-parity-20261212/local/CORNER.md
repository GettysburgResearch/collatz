# Simultaneous real and ternary Fourier cutoffs

**PROPOSED written theorem.** Use the group $\mathcal S$, the
joint stationary Fourier coefficients $\phi(r)$, and
$\nu=\log2-\tfrac12\log3$ of [APERTURE](APERTURE.md).
Put
$$
 \mathcal U_1=\{b/3^d:b\text{ odd},\ d\ge0\},\qquad
 \mathcal U_0=\{b/3^d:b\text{ even},\ d\ge0\}.
$$
Here b is integral and $d(r)$ denotes the least nonnegative d
with $3^dr\in\mathbb Z$. For either $i=0,1$ we have
$$
 \boxed{\displaystyle
   \sum_{\substack{r\in\mathcal U_i\\ |r|\le e^m,\ d(r)\le k}}
                   |\phi(r)|^2
       \ \sim\ 2\sqrt{\frac{\min(m/\nu,2k)}{\pi}} .}               \tag{1}
$$
The limit is as $\min(m,k)\to\infty$, allowing either parameter
to be infinite. The sums are finite whenever at least one
parameter is finite. We assume [APERTURE](APERTURE.md) and
its inputs, and the real density result
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).

In fact we obtain two localization bounds with a square-root
transition. They are independent of the leading constant in
APERTURE. As $D\to\infty$ after the main parameter, we have
$$
 \begin{split}
  \sum_{\substack{r\in\mathbb Z[1/3],\ |r|\le e^m\\
                      d(r)>m/(2\nu)+D\sqrt m}}|\phi(r)|^2
                                      &=o_D(\sqrt m),\\
  \sum_{\substack{r\in\mathbb Z[1/3],\ d(r)\le k\\
                      \log |r|>2\nu k+D\sqrt k}}|\phi(r)|^2
                                      &=o_D(\sqrt k).
 \end{split}                                                       \tag{2}
$$
The notation means that the upper limit of each normalized
error tends to zero as D grows. The first estimate has a
Gaussian upper bound on that upper limit. We count both signs
of r throughout. We do not identify the finer shape of a
single boundary increment.

## 1. From the real cutoff to the depth

Let $g^\delta$ be the density on $\mathcal S$ obtained by
adding uniform noise on $[0,\delta]$ in the real coordinate.
Let $\mathcal T_k$ be averaging in $3^k\mathbb Z_3$ in
the trit coordinate. This is the orthogonal projection onto
characters of depth at most k. For $\delta=e^{-m}$ we prove
$$
 \limsup_{m\to\infty}m^{-1/4}
     \|(1-\mathcal T_k)g^\delta\|_2\ll e^{-cD^2}
            \quad(k\ge m/(2\nu)+D\sqrt m,\ D\ge1).              \tag{3}
$$
Since $|\Psi(\delta r)|$ from APERTURE (4) is bounded below
on $|r|\le e^m$ this implies the first bound of (2).

We give an adaptive version of the suffix cut of APERTURE §3.
Take a fair word, chronological order, last bit outermost.
Use the strict decomposition at the first maximum of
$\beta j-Q_j$ with $\beta=11/20$. The word consists of
primitive strict pieces followed by a root, as defined there.
An empty root is allowed. A word w of length j and grade u
has affine map $F_w(v)=\beta_w+A_wv$, $A_w=3^u2^{-j}$.

Starting with the root, include successive whole primitives
from the end until the accumulated suffix has
$A_w\le\delta$. If already true on the root, stop there.
For fixed suffix length j the stopping condition is a test on
the suffix word only, once we impose strictness on the earlier
part. In fact any strict prefix may be concatenated with the
primitives and root in that suffix. The internal record
boundaries continue to be given by the same decomposition,
since the joining date is a strict record. Thus one obtains
disjoint lists of suffixes as the location of the cut varies.
Failure to stop within a finite word of length N entails
$3^{Q_N}2^{-N}>\delta$, whose probability tends to zero at
fixed $\delta$.

For any one list $\mathcal W$ of stopping words with fixed j,u,
put $p=2^{-j}\#\mathcal W$ and $A=3^u2^{-j}$. Its contribution
to the stationary density is
$$
 U(v,z)=\frac{2A}{\delta}
   \sum_{\substack{w\in\mathcal W,\ l\in2\mathbb Z\\
                          z+l-\beta_w\in3^u\mathbb Z_3}}
        \Lambda_{F_w^{-1}(z+l)}
         \left(\frac{[v+l-\delta,v+l]-\beta_w}{A}\right).         \tag{4}
$$
Here $\Lambda$ is the limit of the strict rows of APERTURE.
To justify (4), first take a fair finite word of length N,
with the real noise and projection. For a prescribed suffix
word the strict prefix measures are the row sums
$\sum_h B_{N-j,h}$ if its final trit cell is filled uniformly.
Equivalently add independent ternary Haar noise on the
cylinder $3^{Q_N}\mathbb Z_3$ at the end of the experiment,
without conditioning on $Q_N$. This vanishes weakly in the
limit by the binomial law. The finite formula follows from
APERTURE (6) before grade conditioning. For each list these
strict rows converge on intervals uniformly in the trit input
by [JETS (3)](../renewal/JETS.md), giving (4).

There is no escape of probability to arbitrarily long
stopping words in this passage. The tail bounds in §2 below
show that the fair probabilities p over all lists of large j
are summable, with a tail tending to zero at fixed $\delta$.
The probability with the additional strict prefix
requirement is at most p. Together with the vanishing
failure probability this gives the density identity by
weak convergence, and we shall see absolute convergence
of the sum of norms as well.

The estimates from APERTURE (5) and (9) give
$$
       \|U\|_1\ll p,\qquad \|U\|_\infty\ll1,\qquad
                              \|U\|_2\ll\sqrt p .                \tag{5}
$$
Indeed $A\le\delta$ now holds for **every** list, and
the number of legal pairs in the displayed window at
each point is $O(1+\delta/A)$ by folded spacing and bounded
strict support. Also for each fixed B,
$$
       \|(1-\mathcal T_k)U\|_2
                        \ll_B (1+(k-u)_+)^{-B}\sqrt p .          \tag{6}
$$
When $k\ge u$, legality is unchanged under trit moves of
depth k and the inverse trit arguments change by elements
of $3^{k-u}\mathbb Z_3$. The strict measure changes on any
interval by $O_B((1+k-u)^{-2B})$. Indeed its uniform
approximation by the row of length $k-u$ has that error
by summing JETS (3), and the row is periodic modulo $3^{k-u}$
on trit inputs. The supremum norm thus gains the same power
by (4). For the first norm use $O(p)$, and interpolate.
For $k<u$ contraction and (5) suffice.

## 2. The stopping depth

The lists stopping on the root alone have
$j\ge m/\log2$ and $u\ge\beta j$. Their total
$\sum\sqrt p$ is $O(e^{-cm})$ by the binomial tail,
summing at most $j+1$ grades at each j. For every other
list keep one more label, the length h of the first
chronological primitive in the suffix. Then
$$
            0\le j\log2-u\log3-m\le h\log2                     \tag{7}
$$
by the first crossing. In particular $j\ge m/\log2$.
Moreover
$$
       p=p_{j,u,h}\ll j^{-1/2}
                   \exp(-c h-c(u-j/2)^2/j).                     \tag{8}
$$
Indeed progress to a first strict record at date h costs
$O(e^{-c h})$ since $Q_{h-1}\ge\beta(h-1)$ on the primitive.
If $h\le j/2$, the remaining fair bits give a grade bound
$O(j^{-1/2})$ after conditioning on these h bits, ignoring
the other restrictions. For $h>j/2$ absorb this factor into
the exponential. Take the geometric mean of this result with
the ordinary Gaussian point bound for the grade.

Since
$|\nu j-m|\le(\log3)|u-j/2|+h\log2$ and $h\le j$,
the square root of (8) is at most
$$
 C j^{-1/4}
    \exp\left(-c h-\frac{c(u-j/2)^2}j
                     -\frac{c(\nu j-m)^2}j\right)
$$
for new positive constants. At each j,h there are $O(1+h)$
eligible grades by (7). This is summable at fixed m.
The total is $O((1+m)^{1/4})$. Indeed at
$m/\log2\le j\le2m/\nu$ sum the Gaussian over j at cost
$O(\sqrt m)$ for large m and retain the factor $j^{-1/4}$.
Beyond that range the bound is exponential in j.

On restricting to $u>m/(2\nu)+(D/2)\sqrt m$, the sum in
the first range gains $O(e^{-c'D^2})$, since
$|u-j/2|+|j-m/\nu|$ must be at least $(D/2)\sqrt m$.
For all the smaller u use (6) with $k-u\ge (D/2)\sqrt m$.
The negligible residual ranges and this estimate prove (3).

## 3. From the depth to the real cutoff

Let $G_k$ be the density of the projected stationary law
smoothed only in the trits by $\mathcal T_k$, $k\ge1$.
We first verify its existence in $L^2$. Read the outer
fair bits through the k-th one. For length j this selects
the words with k ones whose first **chronological** bit
is one. Denote the list by $\mathcal W_{j,k}$, and put
$$
         p_j=2^{-j}\#\mathcal W_{j,k}
             =2^{-j}\binom{j-1}{k-1},\qquad A=3^k2^{-j}.
$$
The remaining real seed is independent with density f
from DENSITY, and the remaining trit information is removed
by the smoothing, even though the two seeds may be dependent.
Thus the part $G_{k,j}$ of $G_k$ with this length is
$$
             2\sum_{\substack{w\in\mathcal W_{j,k},\ l\in2\mathbb Z\\
                           z+l-\beta_w\in3^k\mathbb Z_3}}
                          f((v+l-\beta_w)/A).                     \tag{9}
$$
Here $2^{-j}$ times $3^k$ times the real Jacobian $1/A$
is one. The factor two is for the real Haar normalization.
By the folded spacing of APERTURE (5) the arguments of f
are separated by at least one, even as l varies. Since
$f(v)\ll(1+|v|)^{-2}$ we obtain
$$
                \|G_{k,j}\|_\infty\ll1,\qquad
       \|G_{k,j}\|_1=p_j,\qquad \|G_{k,j}\|_2\ll\sqrt{p_j}.
$$
The Gaussian binomial point bound gives
$\sqrt{p_j}\ll j^{-1/4}\exp(-c(j-2k)^2/j)$. Summation gives
$\|G_k\|_2\ll k^{1/4}$.

Any real translation by h costs at most
$p_j\omega_1(f,|h|/A)$ in first norm in (9), by unfolding,
where $\omega_1(f,u)$ is the supremum of first-norm translation
differences through u. For $|h|\le\delta=\exp(-2\nu k-D\sqrt k)$
and $j\le2k+D\sqrt k/(2\log2)$ we have
$$
                      |h|/A\le e^{-D\sqrt k/2}.
$$
Thus these terms after translation change by
$o(\sqrt{p_j})$ in second norm by interpolation, uniformly
as $k\to\infty$ at fixed $D\ge1$. For the larger j, the
sum of $\sqrt{p_j}$ is $O(k^{1/4}e^{-cD^2})$ for k large
at fixed D, by the Gaussian bound and its exponential
tail for $j>4k$. Averaging the real translation, we get
$$
          \limsup_{k\to\infty} k^{-1/4}
                 \|G_k-\mathcal T_k g^\delta\|_2
                              \ll e^{-cD^2}.
$$
Here the two smoothings commute. The difference multiplier
satisfies $|1-\Psi(\delta r)|\ge1-2/\pi$ whenever
$|r|\ge1/\delta$, proving the second bound of (2).

## 4. The leading constant for both parity classes

For odd numerators the unrestricted real-window statement
is APERTURE (1). It holds with the **same constant** also
for even numerators, by the following changes in that proof.
All density estimates and Plancherel comparisons in
APERTURE §§1–4 hold on an arbitrary subset of the character
group. For even h replace the sign transform $M_{n,q}(h)$
by the Fourier transform of $1_{Q_n=q}$ on the same cyclic
group of order $2^{n+1}$. This function has only even
frequencies. The affine identity gives exactly (4) of
APERTURE for these frequencies with the new transform.
In fact $h=3^q r$ even makes the terminal character
identically one, instead of the terminal sign. The same
alias identity in APERTURE §5 holds with even h. Take
$g_q=1$ in EDGE (7) there. Its leading term is identical
since $\beta_q=1$. Monotonicity under tripling the aperture,
the real continuity argument, and the sharp cutoff then
apply verbatim. Thus the real-window sum through $e^m$
is asymptotic to $2\sqrt{m/(\pi\nu)}$ in each parity class.
This also gives the finite central-grade statements
APERTURE (2)–(3) for the pure count transform on the even
class with the same adjustment.

For the upper bound in (1) use this unrestricted result
at $m'=\min(m,2\nu k+D\sqrt k)$ and the second bound
of (2) if the depth constraint is the smaller one. Here
one needs the real-tail error only when $m>2\nu k+D\sqrt k$.
For the lower bound take
$m''=\min(m,2\nu k-D'\sqrt k)$ where $D'$ is a sufficiently
large fixed multiple of D. Then
$k\ge m''/(2\nu)+D\sqrt{m''}$ for large k. Use the real
result at $m''$ and the first bound of (2). Letting D
grow gives (1), with the case $k=\infty$ already known.
Finiteness at fixed k follows also from (9) and Parseval.

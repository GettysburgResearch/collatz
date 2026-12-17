# An inverse residue with a bounded number of halvings per odd step on average

**Proposed elementary theorem.** In [Routing](ROUTING.md) one can take
the same exponent $8/5$ for **both** the odd clock and the halving
budget. In fact put
$$
 \gamma=\log_2 3,\qquad E=\sum_{a\ge1}(1-\cos(2\pi/2^a)).
$$
Any $K>\exp(\gamma/E)$ works. Throughout, an unmarked log is natural.

For every $D\ge1$ one can choose positive integers $q,H_0$ with
$$
             q\le H_0\ll_K (1+\log D)^K
$$
such that for **every** odd $y>0$ prime to three, every odd residue
representative $u$ and every integer $H\ge H_0$, there is an odd
$x>0$ in that residue modulo $D$ satisfying
$$
         S^q(x)=y,\quad \sum_{i<q}v_2(3S^ix+1)=H,
         \qquad S(x)=(3x+1)/2^{v_2(3x+1)} .
$$
The witnesses depend on the requested data. No orbit from an
independently specified launch is asserted to reach $y$.

The change to Routing is to fix a large **constant** width $L$.
One row of phases then cannot separate the frequencies. Instead
use a sequence of adjacent rows to recover a whole prefix by
integer carries. A carry at the edge of a group costs just as much
as one inside it, once we count the preceding row.

## 1. Fourier estimate to prove

Write $\theta=1/K$, $d$ odd, $k=\max(2,\lceil\log_3 d\rceil)\le n^\theta$.
We use (2) of Routing with
$$
 b_j=b_*+(j-1)L,\qquad L=2\cdot3^{2B-1},\qquad M=3^n d,
$$
where $B$ is a sufficiently large fixed integer and $b_*\ge0$ is
arbitrary integral. For each frequency $h$ modulo $M$ set
$$
 x_j=\frac{h2^{b_j}}{3^j d}\bmod1\quad\text{in }[-1/2,1/2),\qquad
 \phi(x)=\left|\frac1L\sum_{r=0}^{L-1}e^{2\pi i 2^r x}\right|,
 \qquad w_j=-\log\phi(x_j),\quad W=\sum_{j=1}^n w_j .
$$
Infinite loss means zero weight. In particular $x_j$ is equivalent
to the prefix $h\bmod 3^j d$. We prove, for some fixed $\eta>0$,
$$
                \sum_{h\not\equiv0\bmod 3d} e^{-W}
                          \ll_K n^{-\eta}.                        \tag{1}
$$
This gives (3) of Routing, including its relative error. Indeed, for
a nonzero frequency with zero prefix at the first row, the first
nonzero prefix has order three, and the next has order nine if
present. At that next row the amplitude is zero. Only $0,M/3,2M/3$
remain in addition to (1), with coefficients $1,-1/2,-1/2$.

## 2. Constant-width continuations

Fix a small $\delta>0$. For $B$ sufficiently large depending on
$\delta$, the sum of $\prod_{j>p}\phi(x_j)^\delta$ over **all**
continuations of any one prefix through row $p$ is $O_\delta(1)$.
We give the detail that makes the bound uniform in the number of
blocks even with fixed $B$.

Use (6)–(8) of Routing. These only require $L$ divisible by
$2\cdot3^{2B-1}$. For a full block of $B$ rows from prefix $p$,
write $V(r)$ for the product of the $\delta$-powers for extension $r$,
$s(p)=\max_r V(r)$, and $s(r)$ for the corresponding maximum on the
next block when present. We have
$$
 \sum_r V(r)^{1/2}\le C_0(\delta),\qquad
 s(r)^{1/a}+s(r')^{1/a}\le1\quad(r\ne r'),\qquad a=\delta B/2.
$$
The second estimate uses the orthogonal pair of phase vectors at
each row of the next block, as in Routing. In place of (9) there,
we have the exact inequality
$$
               \sum_r V(r)\sqrt{s(r)}\le\sqrt{s(p)}.             \tag{2}
$$
Indeed let $z=\max_r s(r)^{1/a}$. If $z\le1/2$, the ratio to
$\sqrt{s(p)}$ is at most $C_0 2^{-a/2}$, with zero parent handled
directly. Otherwise keep one maximizing child, and bound the ratio by
$$
                    z^{a/2}+C_0(1-z)^{a/2}\le z+(1-z)=1
$$
once $a/2\ge1$ and $C_0 2^{1-a/2}\le1$. Here $V(r)\le s(p)$.
The last block costs at most $C_0\sqrt{s(p)}$, and the partial
block at most $C_0$. Iteration proves the claim.

## 3. The cost of a group of carries

For adjacent rows use the integer
$$
                    a_i=2^L x_i-3x_{i+1}.
$$
In a window of $\ell$ rows record all $\ell-1$ carries and
write $U$ for the sum of the losses on those rows. The number $J$
of nonzero carries satisfies $J\ll_L U$. Indeed a nonzero carry
requires $|x_i|\ge2^{-L-1}$ or $|x_{i+1}|\ge1/6$, and the continuous
amplitude attains one only at zero. Each row is used at most twice.

Group consecutive nonzero carries into maximal runs. To each last
carry $a_i\ne0$ of a run, except at the first or last carry
position in the window, assign the pair of rows $i-1,i$. These
pairs are disjoint since successive last carries differ in index
by at least two. For any fixed $\epsilon>0$, taking $L$
sufficiently large gives
$$
                       w_{i-1}+w_i\ge (E-\epsilon)/L .            \tag{3}
$$
In fact $a_{i+1}=0$ implies $|x_{i+1}|\le3/2^{L+1}$. Consequently
$x_i$ is within $O(2^{-2L})$ of $a_i/2^L$, of exact dyadic order
$2^v$ with $1\le v\le L$, since $0<|a_i|<2^L$. The preceding
$x_{i-1}$ is within $O(2^{-3L})$ of
$(a_{i-1}+3a_i/2^L)/2^L$, of order $2^{v+L}$.

For these two dyadics, among their first $L$ doublings each
(counting the original argument), all orders $2^a$ for
$1\le a\le v+L$ occur. A point of order $2^a$ has distance at
least $2^{-a}$ from zero on the circle. Thus the combined sum of
$1-\cos(2\pi\,\cdot)$ for the two actual rows is at least
$E-o_{L\to\infty}(1)$ by the geometric error bound after doubling.

To pass to losses it suffices to consider both $w\le E/L$.
If $1-A+iC$ is the complex mean in a row, the double-angle estimate
of Routing §3 gives $A\le 4w+2/L$ and $|C|\le2A+2/L$.
Hence $A\le w+O(L^{-2})$. Multiplying by $L$ and adding gives (3).

There are therefore at most $LU/(E-\epsilon)$ run ends away from
the two boundary positions. The number of possible carry lists
with loss at most $u$ is bounded by
$$
                C_L\exp\left(\frac{Lu}{E-\epsilon}
                                      \log\ell+C_L u\right).     \tag{4}
$$
Indeed choose these run ends among $\ell$ positions, with two
optional boundary positions. For $J\ll_L u$ total nonzeros, a
composition of $J$ gives the run lengths, and every nonzero carry
has $O(2^L)$ choices. Summing over the possible counts costs at
most another constant times $\exp(O_L(u))$. The bound includes
the all-zero list.

## 4. Recovering a prefix cheaply

Put $R=2^L/3>1$ and $k_0=\lceil n^\theta\rceil$. Starting at
$j=1$, take the disjoint windows
$$
    \ell_j=2+\left\lceil\frac{\gamma(k_0+j)}{L-\gamma}\right\rceil,
    \qquad [j,j+\ell_j-1],
$$
advancing by $\ell_j$ each time and stopping before a window exceeds
row n. For each full window the carry list determines the frequency
prefix through its **last** row. Indeed two lists agreeing throughout
would multiply a difference of initial phases by $R^{\ell_j-1}$,
giving a difference less than one in magnitude. But
$R^{\ell_j-1}>3^j d$, and the initial mesh is $1/(3^j d)$.
Thus the initial phases agree and so do all the others. For the
frequencies in (1) the all-zero list is impossible, by comparison
to the zero frequency. In particular each window costs at least
a positive constant depending on $L$ by the bound on $J$.

Write $\mathcal J$ for the window starts. Then
$$
  |\mathcal J|\asymp_{L,\theta}\log n,\qquad
  H_n:=\sum_{j\in\mathcal J}\frac1{\log\ell_j}
       \longrightarrow
        \frac{\log(1/\theta)}{\log(L/(L-\gamma))}.               \tag{5}
$$
Indeed successive $\log(k_0+j)$ have spacing
$\log(L/(L-\gamma))+O_L(1/k_0)$ and $\log\ell_j=\log(k_0+j)+O_L(1)$.
The first and last such logarithms differ from $\theta\log n$
and $\log n$ respectively by $O_L(1)$. Comparing the sum of
reciprocals with the integral of $1/t$ gives (5).

The hypothesis on $K$ gives $\gamma/(E\log(1/\theta))<1$.
Choose small $\delta,\epsilon,\alpha>0$, then $B$ sufficiently
large, so for all large n
$$
              \frac{(1+\alpha)L}{(E-\epsilon)H_n}<1-3\delta .     \tag{6}
$$
This is possible by (5) and $L\log(L/(L-\gamma))\to\gamma$.

Consider a shell $m\le W<m+1$ for an integer $m\ge0$. For each
frequency there, windows satisfying
$$
              U_j\le\frac{(1+\alpha)(m+1)}{H_n\log\ell_j}
$$
have total weight at least $\alpha/(1+\alpha)$ under the
probabilities $1/(H_n\log\ell_j)$, since $\sum_j U_j\le W$.
For any one window, (4) and (6) bound the number of prefixes
at its end passing this test by
$C_L\exp((1-2\delta)(m+1))$, as $\min_j\log\ell_j\to\infty$.
Each contributes at most $O_\delta(e^{-(1-\delta)m})$ to (1)
in this shell by keeping the $\delta$-power of the continuation,
using §2 and dropping the corresponding prefix factors.
Average over the windows. The entire shell costs
$O_K(e^{-\delta m})$. The positive cost of each full window
implies $W\gg_K\log n$, so summing proves (1).

## 5. The clock and the launch

Apply [Routing §5](ROUTING.md) with exactly these consecutive
blocks, $b_*=2b$. For $D=2^{b'}d_0$ with $d_0$ odd take
$b=\max(1,b')$, $d=3^bd_0$ and
$n=\lceil\max(n_0(K),k^K)\rceil$. This gives $q=n+b$,
$H_0=2b+nL$, and at every $H\ge H_0$ at least
$$
          \frac{3L^n}{2\cdot3^q d_0}(1-O_K(n^{-\eta}))
$$
distinct launches meeting the prescription. The constants can be
very large. At $H=H_0$ the construction uses only gaps of length
at most $2L+2b$. The ratio $H_0/q$ is bounded independently of $D$.

Only a polynomial cost in $\log D$ is proved here. The elementary
counting obstruction is linear, since the $q$-part compositions
of $H$ number at most $2^{H-1}$ and each gives at most one
launch at a specified target. With a two-logarithm input, [Linear](LINEAR.md) recovers the logarithmic order of earlier results using a small random variation of the intervals.

# A moving profile for a single trit increment

**PROPOSED written theorem.** Compare [Sparse](../coordinator/SPARSE.md)
for the occupancy of the largest entries and [Flux](FLUX.md)
for a reciprocal sum. This version takes **one** difference
in trit depth and does not divide the result by the depth.
We use only the class modulo three in [Transfer](TRANSFER.md)
and the existence and positivity of component means in Flux.

## 1. A maximum test

For i.i.d. gaps of law $2^{-g}$ on the positive integers, put
$S_i=G_1+\dots+G_i$, $Z_n=\sum_{i=1}^n3^{i-1}2^{-S_i}$ modulo
$3^n$, and
$$
     h_n(y)=3^n\Pr(Z_n\equiv y\bmod3^n),\quad h_0=1,\quad
     I_n=\{1,3,\ldots,2\cdot3^n-1\}.
$$
Extend by periodicity before taking the difference
$$
               \Delta_n(y)=\frac{h_n(y)-h_{n-1}(y)}{y}
                                   \qquad(y\in I_n).
$$
The following limits exist. They vanish simultaneously, and
either vanishes exactly when there are no positive escapes,
$$
      \lim_n\max_{y\in I_n}|\Delta_n(y)|,\qquad
      \lim_n\sum_{y\in I_n}|\Delta_n(y)|.                         \tag{1}
$$
Even the maximum of $\Delta_n(y)$ without absolute value works.
The open estimate is **zero** for one of these limits. As in
Flux, positive cycles require a separate test.

Here is the stronger profile result. Write
$\Phi x=(3x+1)/2^{v_2(3x+1)}$ for the odd map and
$$
 w_m(x)=\prod_{0\le j<m}\frac{3\Phi^j x}{3\Phi^j x+1},
           \qquad w(x)=\lim_m w_m(x)
$$
for odd $x$. Extend these functions to all positive integers
by first removing powers of two. For each escaping component
$C$, fix an odd reference $z_C$ and put $y_{C,j}=\Phi^j z_C$.
For odd $x\in C$ let
$$
        k(x)=j-i\qquad\text{when }\Phi^i x=\Phi^j z_C.
$$
This is well-defined since the common future has no repetitions.
Extend $k$ also by ignoring initial even steps. With
$\chi(0)=-1$, $\chi(1)=0$, $\chi(2)=1$ extended modulo three,
define
$$
   d_C(k)=\lim_{X\to\infty}
        \sum_{\substack{x\le X,\ x\ \mathrm{odd}\\x\in C,\ k(x)=k}}
                               \frac{\chi(x)w(x)}x.                \tag{2}
$$
The sums are ordered by **ordinary size**. Convergence holds in
sum norm over $(C,k)$, with truncation error $O_A((\log X)^{-A})$
for every $A$. Write $E_C$ for the natural mean of
$w\mathbf1_C$, and $\nu=\log 2-\tfrac12\log3$. Then
$$
                     \sum_{k\in\mathbb Z}d_C(k)=\nu E_C>0.        \tag{3}
$$
For every $n$ give $d_C(k)$ the location $y_{C,n-1+k}$,
omitting negative indices and locations outside $I_n$.
We have
$$
  \boxed{\displaystyle
   \sum_{y\in I_n}\left|\Delta_n(y)-
    \sum_C\sum_{k\ge1-n} d_C(k)\mathbf1_{y=y_{C,n-1+k}}
                                   \right|=o(1).}                 \tag{4}
$$
In particular the two limits (1) are the supremum and sum of
$|d_C(k)|$, respectively, with zero for the empty family.
The maximum without absolute value tends to
$\sup(\{0\}\cup\{d_C(k)\})$.

## 2. The signed initial measure

We have $h_1=1+\chi$ by summing even or odd first gaps.
For odd $y>0$ the first-gap identity gives
$$
      \frac{h_{n+1}(y)}y
           =\sum_{x\ \mathrm{odd}:\Phi x=y}
                         \frac{3x}{3x+1}\frac{h_n(x)}x .
$$
Subtract adjacent depths and iterate this identity to get
$$
      \Delta_n(y)=\sum_{x\ \mathrm{odd}:\Phi^{n-1}x=y}
                         \frac{\chi(x)w_{n-1}(x)}x.                \tag{5}
$$
The sums at each finite depth and target converge absolutely,
by comparison with the same iteration from $h_0=1$.
What matters is cancellation over **large starting integers**,
uniformly as the depth grows.

## 3. Uniform cancellation in the starting band

Let $J\subseteq[X,2X)$ be any interval for large $X$, and
$h=\lfloor(\log X)/1000\rfloor$. Let $f$ be any function
of period three, mean zero, $|f|\le1$. The following two
signed sums, taking values in spaces of summable arrays with
point masses denoted by $\delta$, have sum norm
$O_A((\log X)^{-A})$ for each fixed $A$.
$$
 \begin{split}
     &\sum_{x\in J,\ x\ \mathrm{odd}}
        \frac{f(x)w_m(x)}x\,\delta_{\Phi^m x}
                                   \qquad(m\ge h),\\
     &\sum_{x\in J,\ x\ \mathrm{odd},\ x\ \mathrm{escaping}}
        \frac{f(x)w(x)}x\,\delta_{(C(x),k(x))}.
 \end{split}                                                       \tag{6}
$$
Here $C(x)$ denotes the component of $x$. These claims also
hold without the factor $1/x$ inside the sums, multiplying
the error bound by $X$.

To verify (6), first use all integers and write $R_m(x)$ for
$\Phi^m$ applied after removing powers of two. Use shortcut
time $r=\lfloor h/2\rfloor$. For $m\ge r$ we have
$$
        R_m(x)=R_{m-Q_r(x)}(T^r x),\qquad
        w_m(x)=e^{-\alpha_r(x)} w_{m-Q_r(x)}(T^r x),
$$
where $\alpha_r$ is the log correction of Flux §1. The factor
$e^{-\alpha_r(x)}$ can be replaced by one at cost $O(2^r/X)$
pointwise since $T^i x\ge2^{-i}x$. The second array has the
same feature. Membership in each escaping component is invariant,
$k(T^r x)=k(x)+Q_r(x)$ and the weight splits at $r$.
After this removal both marks are functions of
$(Q_r(x),T^r x)$ of norm at most one.

On blocks of $2^{4r}$ consecutive inputs the unweighted sum
against $f$ of such a mark costs
$O_A(2^{4r}r^{-A}+1)$ by Transfer (9), since the unrestricted
law and each of the three class laws agree to that precision
after accounting for rounding. Use one remainder interval and
freeze any $1/x$ weights on the blocks. The additional relative
errors are $O(2^{4r}/X+2^{-4r})$. To retain only odd inputs
subtract the even part by $x=2u$ and use the identical comparison
on $J/2$ with $f(2u)$, still of mean zero. Both marks ignore
initial even steps. This proves (6).

Summing the second estimate over dyadic bands, increasing
the exponent first, proves the convergence with error in (2).
For (5) the first estimate likewise gives a uniform bound
on the tail $x>X$, up to $6\cdot2^{8n}$. Indeed throughout
those bands we can take $h\le n-1$ when $n$ is large.
For $y\in I_n$ a word of $n-1$ inverse gaps with total $s$
has $x\le 2^s y/3^{n-1}\le6\cdot 2^s$. Thus larger starting
integers require $s>8n$. Their total absolute contribution is
at most
$$
   \left(\sum_{y\in I_n}1/y\right)
        3^{n-1}\Pr(S_{n-1}>8n)\ll n e^{-cn},
$$
by exponential Markov as in Transfer §2, since the individual
weight in (5) before $\chi(x)$ is $3^{n-1}2^{-s}/y$.
This proves that the tail of (5) on $I_n$ in sum norm has
limsup at most $O_A((\log X)^{-A})$.

## 4. Transport and normalization

At fixed cutoff $X$ there are only finitely many starts in (5).
For those reaching cycles $w_{n-1}(x)\to0$. Each remaining
start has $\Phi^{n-1}x=y_{C(x),n-1+k(x)}$ for all large $n$
and $w_{n-1}(x)\to w(x)$. Transport of an array on $(C,k)$
to the prescribed locations, omitting out-of-range indices,
does not increase sum norm. Thus the two tail estimates and
then $X\to\infty$ give (4). Distinct prescribed locations are
disjoint, since escaping rays have no repetitions and the
components do not meet. Every fixed one lies in $I_n$ for
large $n$, since $\Phi^j z+1\le(3/2)^j(z+1)$. Truncating
the summable profile to finite sets proves the limit formulae
following (4).

For (3) put $w_C=w\mathbf1_C$. The finite cutoff identity is
$$
  \sum_{x\le Y,\ x\ \mathrm{odd}}\frac{\chi(x)w_C(x)}x
   =\sum_{z\ \mathrm{odd}}\frac{w_C(z)}z
                  (\mathbf1_{\Phi z\le Y}-\mathbf1_{z\le Y}).      \tag{7}
$$
Indeed use $\chi=h_1-1$, the first-gap formula and
$w_C(z)=3z w_C(\Phi z)/(3z+1)$. The right side is absolutely
convergent at this cutoff.

For each fixed $g\ge1$, the natural mean of
$w_C(z)\mathbf1_{v_2(3z+1)=g}$ on positive integers is
$2^{-g-1}E_C$. To see this, $w_C$ on odd integers has the
same mean as on all integers, by $w_C(2x)=w_C(x)$.
Among odd integers its three class means are the same by
the second estimate of (6), using unweighted sums on adjacent
bands and summing the coordinates for $C$. For fixed $g$
the substitution $z=(2^g y-1)/3$ takes one class of odd $y$
modulo three to exactly the indicated class of $z$, with
$w_C(z)=w_C(y)(1+O(1/z))$ and counting density $2^{-g-1}$.
This gives the asserted mean.

Now for each $g$ apply partial summation to the right side of
(7) on that class between the two cutoffs $Y$ and
$(2^gY-1)/3$. The limit is
$2^{-g-1}E_C(g\log2-\log3)$. As in Flux §5, the contributions
are dominated in absolute value by $O((1+g)2^{-g})$ uniformly
in $Y$, since $0\le w_C\le1$. Sum in $g$ to obtain (3).
This proves the claims about (1), including positivity when
there is any escape.

## Checks and open issue

[check_increments.py](check_increments.py) verifies the signed
seed and finite versions of the transport identities. The
cancellation, convergence and limit arguments are written
proofs. Settling the maximum test still requires ruling out
a nonzero profile.

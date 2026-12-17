# One grade, including every possible cycle and every endpoint

**PROPOSED written theorem.** We use [Transfer](TRANSFER.md),
[Center](CENTER.md) and [Diagonal](DIAGONAL.md). Singularity of
the derivative term and the resulting nonconstancy use
[Gauge](GAUGE.md). The upper bound in [Nine][nine] remains open.

## 1. The endpoint profile

Use $a=\log2$, $b=\log3$, $\nu=a-b/2$ and the shortcut $T$.
Let $X$ be uniform in the integers of $[N,4N)$ and set
$$
 n=\lfloor\log N/\nu\rfloor,\quad u=n/2-k,\quad
 p_n(k)=2^{-n}\binom nk,\quad \delta=N3^k2^{-n},\quad
 t=-\log\delta=bu+O(1).
$$
Fix $z_0>0$ and $L<\infty$. We work uniformly in integer grades
$k$ with
$$
            z_0\sqrt n\le u\le L\sqrt{n\log n}.                    \tag{1}
$$
For each positive shortcut cycle $C$, let $p,q$ be its period
and odd count and write
$$
   P=ap-bq,\qquad c_C=P/(\nu p).
$$
Here $C$ denotes just the cycle, $d_C$ the natural density of
its entire basin. We have $0<c_C\le1$, with equality for the
cycle $\{1,2\}$ and a uniform strict upper gap for the others
by Center §4. For $y\in C$ use the slope $g_y$ of Diagonal (1)
to define the continuous periodic function
$$
     W_y(r)=\frac{4g_y(r-\log4)-g_y(r)}3.
$$
At the argument below this is the normalized mass of a short
interval for the **unrestricted** ternary fibre,
$$
     W_y(t+\log y)
          =\frac{\mathcal F^y([y-4\delta,y-\delta])}{3\delta}.    \tag{2}
$$

Define $B_y=0$ for nonperiodic $y$. For $y\in C$ put
$$
     B_y=\exp\!\left(-\frac{2u^2}{n}(c_C^{-2}-1)\right)
                                   W_y(t+\log y).
$$
Our claim, in sum norm over the **exact positive endpoints**, is
$$
   \boxed{\quad
     \sum_{y\ge1}
       \left|\frac{\Pr(Q_n(X)=k,\ T^n X=y)}{p_n(k)}-B_y\right|
                        =o(1).\quad}                               \tag{3}
$$
For each fixed cycle its contribution has the indicated profile
even *after* dividing by its own extra exponential factor.
In particular the formula does not require the absence of further
cycles or escaping components.

Here are two consequences.

* If $u/\sqrt n\to\infty$ then
  $$
     \frac{\Pr(Q_n(X)=k)}{p_n(k)}
                       =W_1(t)+W_2(t+a)+o(1).                     \tag{4}
  $$
  The right side without the error is a **nonconstant** continuous
  function of period $2\nu$ and mean $d_1$. Even for the canonical
  $k=\lfloor n/2-\sqrt{n\log n}\rfloor$ the set of subsequential
  limits is its whole range. This explains the role of the grade
  averaging in Center (3).
* If $u/\sqrt n\to z>0$, averaging over any $h\to\infty$
  consecutive grades beginning at $k$, $h=o(\sqrt n)$, gives
  $$
    \frac{\Pr(k\le Q_n(X)<k+h)}{h p_n(k)}
       \longrightarrow
          \sum_C \frac{d_C}{c_C}
                  e^{-2z^2(c_C^{-2}-1)}.                         \tag{5}
  $$
  If $u/\sqrt n\to\infty$ in (1) and $h=o(n/u)$, the same limit
  is $d_1$, as in Center.

The level of the mean in (4) remains the unsolved issue. An
isolated high or low value of a single-grade ratio is insufficient
to fix that mean.

## 2. From binary words to unrestricted rows

For a fixed positive integer $y$, define $R^y_{k,n}$ as the
measure on real intercepts that assigns mass $3^k2^{-n}$ to each
legal binary word of length $n$, grade $k$, ending at $y$. On
such a word the initial integer $x$ and intercept $B$ satisfy
$y=3^k2^{-n}x+B$. Inverting the shortcut gives positive integers
exactly on the legal words. Then
$$
      \Pr(Q_n(X)=k,T^n X=y)
               =\frac{R^y_{k,n}((y-4\delta,y-\delta])}{3\delta}.
                                                                    \tag{6}
$$
The first endpoint is excluded because $x<4N$.

Use $U_j(s,v,I)$ and $H_l(v,I)$ of Transfer §§2–3, and abbreviate
$H^v=H_0(v,\cdot)$. With $U_j$ viewed as a real measure set
$$
       V^v_{j,m}=\sum_{s\le m}2^{s-m}U_j(s,v,\cdot),
$$
zero for negative $m$. For a record $w$ of length $d$ as in
Diagonal §2 write $s_w=S_d(w)$. We have
$$
       R^y_{k,n}=\sum_{w:\,d\le k}
                 A_d(w)(f_w)_*V^{x_w}_{k-d,n-s_w}.                \tag{7}
$$
Indeed a binary word with $k$ odd departures consists of $k$
inverse gaps of total $s\le n$, then $n-s$ inverse even steps.
These extra even steps leave the intercept unchanged and account
for the weight $2^{s-n}$. Apply the first-minimum split of
Diagonal §2 to the gaps.

Write $p_m(j)=2^{-m}\binom mj$ for $0\le j\le m$ and zero
otherwise. For $j\ge1$, every $M\ge0$ and all real intervals
$I$, Transfer (6) implies
$$
   V^v_{j,m}(I)=\sum_{l=0}^M H_l(v,I)\nabla_m^l p_m(j)
                    +O_M((1+j)^{-(M+2)/2}).                       \tag{8}
$$
Here $\nabla_m$ takes the backward difference in $m$. The filter
commutes with these differences and
$\sum_{s\le m}2^{s-m}2^{-s}\binom{s-1}{j-1}=p_m(j)$, summing
from $s=j$. All coefficient functions are bounded uniformly
in $v,I$. At each unit target we also have
$$
                        H^v(\mathbb R)\gg1.                       \tag{9}
$$
For this, use the fixed good trit cylinder of Transfer §3 and
the bounded first gap steering into it as in §5, making that
gap at least $\sigma=7/4$. The restricted tail then enforces
the full restriction, and its contribution has uniformly
positive mass. At nonunits, every $V^v_{j,m}$ with $j\ge1$
vanishes.

### A fixed-address limit and a uniform upper estimate

We claim first, for each fixed $y$, that uniformly in intervals
and $0\le u\le L\sqrt{n\log n}$,
$$
             \frac{R^y_{k,n}(I)}{p_n(k)}=\mathcal F^y(I)+o_y(1).
                                                                    \tag{10}
$$
For the second claim assume $y$ nonperiodic. For any $A>0$,
uniformly over $y$ and $0\le k\le n/2$,
$$
 \begin{split}
 R^y_{k,n}(\mathbb R)
   &\ll_A \big(n^{-1/2}e^{-2u^2/n}+n^{-A}\big)
                      \mathcal F^y(\mathbb R)\\
   &\quad +2^{-n/8} y(1+n+\log y).
 \end{split}                                                       \tag{11}
$$

To prove both, in (7) use $j=k-d$, $m=n-s_w$. Since $s_w\le\sigma d$,
$$
           m\ge n/8,\qquad m/2-j\ge u+d/8.                       \tag{12}
$$
For $j\ge n/1000$ use (8) to any sufficiently high order.
For each fixed $l$, $p_{m-i}(j)\le2^i p_m(j)$ when $0\le i\le l$,
and
$$
               p_m(j)\ll n^{-1/2}e^{-2u^2/n}
$$
by (12) and the binomial point bound in Center §5. Thus
$V^v_{j,m}(\mathbb R)\ll_A n^{-1/2}e^{-2u^2/n}+n^{-A}$.
For $1\le j<n/1000$ the same follows from
$V^v_{j,m}(\mathbb R)\le3^j p_m(j)\ll e^{-c n}$ by (12) and
$j/m\le 8/1000$. Using (9) and summing against record weights
proves the first term of (11), by (5) of Diagonal.

For $j=0$ the remaining mass is $2^{-m}\le2^{-n/8}$. At fixed
$y$ the record weights sum to a finite number by Diagonal §2.
For varying nonperiodic $y$, the records of length $k$ have
distinct starting integers $x_w\le y2^{\sigma k}$, and
$A_k(w)\le y/x_w$. Summing this harmonic bound proves (11).

For (10), Stirling gives
$p_n(k)\sim\sqrt{2/(\pi n)}e^{-2u^2/n}$ in the stated range.
For each fixed record $w$, $p_{n-s_w-i}(k-d)/p_n(k)\to1$
uniformly for each fixed $i$. Thus all positive-order difference
terms vanish relatively in (8), and the leading term gives
$H^{x_w}$. Use $A$ large enough that $n^{-A}=o(p_n(k))$.
The same bounds give a constant majorant after division by
$p_n(k)$ for every record term apart from its summable factor
$A_d(w)$. Dominated convergence, uniform in intervals, now
proves (10) by Diagonal (5). Its additive error alone would
be too large on the interval in (6). We next remove complete
laps before applying (10).

## 3. Which cycles and side branches can contribute?

Let $H$ be the absolute upper bound for the correction on a
simple path from Diagonal (6), with $\eta=e^{-H}$. In (1),
the endpoint must be periodic for large $N$, by Center §4
or the same gap applied to (6). Remove as many complete cycle
laps as possible at the end, say $m$ laps. The path remaining
to $y$ is simple. Hence
$$
       mP=bu+\log y+O(1),\quad
       1/c_C\ll n/u,\quad p\ll n/u.                               \tag{13}
$$
Indeed the first identity follows by summing corrections with
$\log x=\nu n+O(1)$, and the next two use $mp\le n$ and
$P\le H$. Every state of such a cycle has logarithm $O(p)$.
To see this,
$$
     2^{-p}\le1-e^{-P}\le P\le\frac{p}{3\min C},
     \qquad \max C\le2^p\min C.
$$
Thus for large $n$ no allowed initial integer can itself be on
that cycle.

For each $y\in C$ use the off-cycle predecessors $z$ of
Diagonal §4, one for each available side on a reverse lap.
The simple path from $z$ to $y$ has length $h_z\le p$, grade
$l_z$, multiplier $A_z=3^{l_z}2^{-h_z}$. For each possible
choice of $z,m$ put
$$
      n'=n-mp-h_z,\quad k'=k-mq-l_z,\quad
      \delta'=N3^{k'}2^{-n'}=\delta e^{mP}/A_z .
$$
Every contributing start has a unique first entry onto the
cycle, and the preceding state is one of the $z$. Its
contribution for these indices equals
$$
     \frac{R^z_{k',n'}((z-4\delta',z-\delta'])}{3\delta'}          \tag{14}
$$
when $0\le k'\le n'$, and zero otherwise. The path to $z$ is
simple, so a necessary condition for (14) to contribute is
$$
                        \eta z/4\le\delta'\le z.                 \tag{15}
$$
There are $O(1/P)$ such $m$ per side, since $P\le H$. Also
$\log z=O(p)$, since $z\le2\max C$. The relation
$n'a-bk'=\log N-\log\delta'$ forces $n'\gg n$ for every
contributing term. Finally
$$
  u'=n'/2-k'=\frac{\nu(mp+h_z)-\log\delta'+O(1)}b
              \ge\frac{u-O(1)}{c_C},                              \tag{16}
$$
by (13) and $p=O(1/c_C)$. All constants here may be chosen
absolute. For a fixed cycle, (15) gives $mP=bu+O_C(1)$ and
$$
        n'=n-O_C(u),\qquad u'=u/c_C+O_C(1).                       \tag{17}
$$
These hold for every side and $m\ge0$ satisfying (15) on that
cycle, whether or not a word exists.

## 4. Proof of the profile

First fix a cycle and $y$ on it. All indices satisfying (15)
are in the valid grade and length ranges for large $n$ by (17).
For each such term,
$$
 \frac{p_{n'}(k')}{p_n(k)}
       =(1+o_C(1))\exp\!\left(-\frac{2u^2}n(c_C^{-2}-1)\right)
$$
by Stirling and (17), using $u^3/n^2\to0$. Apply (10) to (14).
After dividing by $p_n(k)$ and the extra exponential factor
the result is, up to $o_C(1)$, the sum over $z,m\ge0$
of
$$
             \frac{\mathcal F^z([z-4\delta',z-\delta'])}{3\delta'}.
$$
Here $z$ ranges over the sides. The measures are nonatomic,
and only (15) can contribute. This sum equals (2) by expanding
Diagonal (11) around the cycle. Indeed each side term has
multiplier $e^{-mP}A_z$, sends $z$ to $y$, and carries the
indicated interval into the one in (2). This proves the
fixed-cycle assertion.

To sum over varying cycles, let $d_z$ be the density of all
starts visiting a nonperiodic side $z$. By Diagonal (7),
$$
     \mathcal F^z(\mathbb R)/z\le\nu d_z,
     \qquad \sum_{z\ \mathrm{sides}}d_z=d_C
$$
for the sides of any one lap. Apply (11) to (14), using
(15), (16) and $n'\gg n$. The last term of (11) after division
by $\delta'$ is $O(e^{-c n})$, uniformly. Summing the other
terms over $O(1/P)$ indices per side and all $p$ endpoints on
the cycle gives an upper bound
$$
   \ll_A\frac{d_C}{c_C}\left(
       n^{-1/2}e^{-2(u-C_0)^2/(n c_C^2)}+n^{-A}
                            \right),                             \tag{18}
$$
with absolute $C_0$ and large $n$. Across all eligible cycles
the exponentially small remainders still sum to $O(e^{-c'n})$.
Indeed the number of candidate endpoints is at most
$\exp(O(n/u))$ by (13), and there are only $O(p/P)=O(n/u)$
side and lap choices per endpoint.

Since $\sum_C d_C\le1$ and $1/c_C\ll n/u$ for eligible cycles,
choosing $A$ large controls the sum of the power errors even
after dividing by $p_n(k)$. After the same division the leading
term of (18) is $O_{z_0}(d_C)$ uniformly, since $c_C\le1$ and
$u^2/n\ge z_0^2$. In detail, factor the exponential ratio as
$$
   e^{2(u^2-(u-C_0)^2)/n}
       e^{-2(u-C_0)^2(c_C^{-2}-1)/n}.
$$
The first factor is bounded and the second absorbs $1/c_C$.
The proposed weights satisfy the same summable bound since
$\sum_{y\in C}W_y(t+\log y)\ll d_C/c_C$ by Diagonal (2).
Truncate to finitely many cycles, use the fixed-cycle result,
and let the omitted total density go to zero. This proves (3).

## 5. Interpreting the oscillation

By Diagonal (2) the sum of profiles on each cycle has mean
$p\nu d_C/P=d_C/c_C$. Each $W_y$ has distributional derivative
equal to $W_y$ plus a singular measure, by Diagonal (3) and
Gauge. Hence the derivative of the sum of the translates on
a cycle has absolutely continuous part equal to that sum.
The sum is nonconstant since its mean is positive. In the
ordinary cycle we even have $\mu_1=\mu_2$, hence $g_1=g_2$
and $W_1=W_2$. Indeed a visit to 2 followed by a step to 1
increases the time by one, keeping the grade and changing
the target logarithm by $-a$.

For (4) the uniform gap in $c_C$ makes the terms from all
other cycles negligible by (18) or the same summable bound
on the proposed weights. For the canonical grades take $n$
even and $N=\lceil e^{\nu n}\rceil$. Then $u=\lceil\sqrt{n\log n}\rceil$
runs through every sufficiently large integer as $n$ ranges
over even integers, since the increments before rounding
are eventually smaller than one. Thus $t=bu+o(1)$ runs densely
modulo $2\nu$ by irrationality of $a/b$. Continuity gives
exactly the stated range of subsequential limits. In particular
the canonical limsup strictly exceeds $d_1$, and its liminf is
strictly smaller.

For (5), the binomial atom and the exponential factor on each
fixed cycle vary by relative $o(1)$ over the allowed window.
As $k$ increases by one the phase decreases by $b$ on each
circle of length $P$, an irrational rotation. The average of a
continuous function on that circle converges uniformly in the
initial phase to its mean, by the geometric sum on each
nonconstant Fourier mode. Truncating the summable cycle bound
as before gives (5), and (4) gives the analogous assertion in
the deeper range.

## Verification and limits

[check_profile.py](check_profile.py) compares exact finite rows
from binary inversion and from (7), tests the binomial filter
and reconstructs fixed-grade counts by the unique side and
lap decomposition. The uniform estimates and all limit passages
above are written proofs. No test determines $d_1$.

[nine]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/NINE.md

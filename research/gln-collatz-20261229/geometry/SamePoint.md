# Mixing both bases at the same interior integer

**Explore · PROPOSED · written proof for review.** This strengthens
[TwoSides](TwoSides.md) in a different choice of experiment. One
fixed interval of gaps is revealed. The two windows are now at
**the very same interior odd integer**, and their **joint** law,
conditional on the entire revealed word and an auxiliary label, is
tested. Every positive height exponent is covered. The size of the
selected windows is smaller here, and their distance from the
ends can vary. As in TwoSides, the strips in the hypotheses need
not exist. No bound on all orbits follows.

We use the same notation $F,M,K,N,h,\gamma,\theta,x_i,g_i$ as
[TwoSides §1](TwoSides.md) and binary logarithms. In particular
$K$ consecutive distinct odd states stay in $[M,FM]$ with $F$
fixed, $N=\log M\to\infty$, $\log K/N\to h>0$. Write
$e(u)=\exp(2\pi i u)$. Unless we discuss optional stronger
parameters below, no external Diophantine estimate is used.

## 1. Statement

Fix $0<\delta<\beta<h$ and $\epsilon>0$. Let $r\to\infty$ be an
integer with $R=3^r$ satisfying $R^2=o(\log N)$. Put
$b=\lceil\gamma r\rceil+C_F$ where $C_F$ is a large fixed integer
such that any $r$ successive gaps total at most $b$, and $P=2^b$.
Thus $P\asymp_F R$.

There are $c>0$ and an integer $cN\le m\le N/\gamma$ such that a
set $G_0$ of starting dates has
$$
       |G_0|/K \ge ((h-\beta)/(\theta-\beta))^2-\epsilon .      \tag{12}
$$
For any nonempty $G\subseteq G_0$, let $i$ be uniform in $G$ and
$w=|G|/K$. Reveal
$$
          W=(g_i,\ldots,g_{i+m-1})
$$
and any additional label $Z$ of $i$ with at most $R^{\beta-\delta}$
values. This label can depend on all the data, but it is the same
as the lag varies. For each $0\le t\le m$ define
$$
 S_t=\sum_{j=m-t}^{m-1}g_{i+j},\quad
 U_t=x_{i+m-t}/2^{S_t+1+b},\qquad
 V_t=x_{i+m-t}/3^{m-t+r}.
$$
Both lower suffixes are already known. For any interval $I$ of at
least $c'N$ such lags, $c'>0$ fixed, and integers
$0<\max(|u|,|v|)\le R^{\delta/4}$,
$$
 \frac1{|I|}\sum_{t\in I}
   \mathbb E\left|\mathbb E(e(uU_t+vV_t)\mid W,Z)\right|^2
       \ll_{c',F} w^{-1}(1+r)R^{-3\delta/4}.                   \tag{13}
$$
In particular for $w$ bounded below the joint law modulo one tends
to Haar on the two-torus in the conditional mean-square sense for
each fixed continuous test. In (12) we may require $m$ to be less
than any given fixed positive multiple of $N$, by changing $c$.
The width $m$ and eligible dates $G_0$ are chosen *before* the
auxiliary label and test frequencies.

## 2. Achieving high conditional information on both sides

Use a uniform cyclic index among the $K$ dates, padding the missing
last gap with 1 in a noncyclic segment. This defines a stationary
process. Dropping $O_F(N)$ starts near the padded boundary at the
end will cost $o(1)$ in mass. One symbol $B_j$ is now a string of
$r$ gaps starting at position $jr$ relative to the random origin.
Let $A_n=H(B_0,\ldots,B_{n-1})$, $a_n=A_{n+1}-A_n$.
By [TwoSides §2](TwoSides.md), the support of one symbol has
binary log at most
$$
          D=\theta\gamma r+O_F(\log(2+r))
$$
and $a_n$ is nonincreasing. For $n_* =\lceil(N+C'_F)/(\gamma r)\rceil$
with $C'_F$ large, $A_{n_*}\ge(h-o(1))N$. Hence, for $n\le n_*$,
$A_n/n\ge(h-o(1))\gamma r$.

Fix an integer $J\ge 4$ large and $\eta>0$ small. There is a scale
$q\asymp_{J,\eta,F} N/r$ with $2Jq\le n_*$ and
$$
              A_q/q-a_{Jq}\le \eta\gamma r.                   \tag{14}
$$
Indeed, $A_{2Jq}\le A_{Jq}+Jq a_{Jq}$ and $A_{Jq}/(Jq)\le A_q/q$.
Failure costs at least $\eta\gamma r/2$ in the nonincreasing
sequence $A_q/q$ upon multiplication of $q$ by $2J$. Take more
than $4/\eta$ consecutive geometric scales, starting at
$\lfloor n_*/(2J)^d\rfloor$ for a sufficiently large fixed $d$.
Starting the same construction below any fixed fraction of $n_*$
is allowed.

At a position $j$ let $X_j^+$ be minus the log probability of the
realized symbol given the preceding $Jq$ symbols. Let $X_j^-$
be the corresponding value given the following $Jq$. Partition
the first $Jq$ symbols into $J$ consecutive blocks $D_l$ of length
$q$ each, and put $f_l=-\log\Pr(D_l)$ at the realized word.
For either sign,
$$
 \mathbb E\left|\sum_{j\in D_l}\min(X_j^\pm,D)-f_l\right|
                 \le q(\eta\gamma r+O(1)).                    \tag{15}
$$
Here and below $j\in D_l$ denotes a position in that block.
To see this, replace the conditioning by just the preceding or
following symbols *within* the block, obtaining $Y_j^\pm$. Their
sum is exactly $f_l$. The sum of the expectations of $Y-X$ is
$A_q-q a_{Jq}$ for either sign. Also $\mathbb E2^{X-Y}\le1$ by
summing the shorter-context conditional probabilities over the
support in each longer context. Thus $\mathbb E(X-Y)_+=O(1)$.
The expectation lost by clipping $X$ at $D$ is $O(1)$ by the
support bound. This proves (15).

Choose $\beta<\beta'<h$. Let $p_l^\pm$ be the fraction of
positions in block $l$ satisfying $X_j^\pm>\beta'\gamma r$.
Define $z_l$ by clipping
$$
        \frac{f_l/q-\beta'\gamma r}{D-\beta'\gamma r}
$$
to $[0,1]$. Equation (15) gives
$\mathbb E(z_l-p_l^\pm)_+\ll_{\beta',\theta}\eta+o(1)$.
Moreover $\mathbb E z_l\ge(h-\beta')/(\theta-\beta')-o(1)$
because clipping negative values helps and the support bound $2^{qD}$
gives $\mathbb E(f_l-qD)_+=O(1)$.

Take an ordered pair of distinct blocks $l<k$, sampled uniformly
among such pairs, and one uniformly sampled position in each.
The probability of a high minus value on the left and a high plus
value on the right is at least
$$
    ((h-\beta')/(\theta-\beta'))^2-
          O_{\beta',\theta}(\eta)-O(1/J)-o(1).
$$
Indeed the products $p_l^-p_k^+$ are bounded below by
$z_lz_k-(z_l-p_l^-)_+-(z_k-p_k^+)_+$, and averaging the $z_lz_k$
uses the square of their sum, Jensen, and a diagonal loss $O(1/J)$.
Discard adjacent blocks at a further cost $O(1/J)$.
Fix a pair of positions attaining at least this lower bound.
The gaps strictly between their two symbols form a word $W$ of
length $qr\le m\le Jqr$. Shift the origin to its start.

For either endpoint symbol the conditioning on $W$ alone is a
subconditioning of the one just used. The probability that
$X_j^\pm>\beta'\gamma r$ while the shorter-context information
is less than $\beta\gamma r$ is at most $R^{-(\beta'-\beta)}$
by the same exponential estimate as in (15). We may therefore
take $G_0$ to be dates avoiding the padding and having both
realized adjacent symbols of probability at most $R^{-\beta}$
given $W$. Choose $\beta'$ close enough to $\beta$, $J$ large
enough, then $\eta$ small enough. This proves (12), also when
$h=\theta$.

## 3. Passing to endpoint residues

Put
$$
       Y_2=(x_{i+m}-1)/2\bmod P,\qquad Y_3=x_i\bmod R .
$$
The former determines the right adjacent symbol since its total
is at most $b$, and the latter leaves only $O_F(1+r)$ possible
left adjacent symbols by the intercept estimate of
[TwoSides §2](TwoSides.md). Thus on the restricted uniform law
over $G$,
$$
   \mathbb E\max_y\Pr(Y_p=y\mid W,Z)
                    \ll_F w^{-1}(1+r)R^{-\delta},\quad p=2,3. \tag{16}
$$
For each $W$ one can guess at most $R^{\beta-\delta}$ different
residues using the labels. In the original fibre each corresponding
eligible symbol had probability at most $R^{-\beta}$. Sum the
original masses of correct guesses and divide by $w$. No independence
of the endpoints or extra labels is assumed.

## 4. Joint visits of the two rotations

In a fixed $W$-fibre put $s_t=\sum_{j=0}^{m-t-1}g_{i+j}$. It is
the number of shortcuts reaching the test point from the left,
and $s_t=\gamma(m-t)+O_F(1)$. For each pair of residues
$a\bmod P, d\bmod 2R$, we claim
$$
   \#\{t\in I:t\equiv a\pmod P,\ s_t\equiv d\pmod{2R}\}
                         \ll_{F,c'} |I|/(P R).                 \tag{17}
$$
Write $t=a+Pj$. We need a rotation of step $\gamma P/(2R)$
to land in an arc of length $O_F(1/R)$, for $H\asymp |I|/P$
consecutive $j$. By the pigeonhole principle take a reduced
rational approximation $a'/q$ to the step with
$q\le H$ and error $\le 1/(qH)$, using the integer $H$ counting
these $j$. We have $q>R$. Otherwise
$$
       \|qP\gamma\|_{\mathbb R/\mathbb Z}\le 2R/H,
$$
whereas $\|n\gamma\|\gg 3^{-n}$ for positive integers $n$,
by comparing $3^n$ to the nearest-by-log power of 2. This is
impossible for $n\le RP=o(\log N)$. In any run of $q$ consecutive
steps the rotation is within $1/H$ of a shifted $q$-grid. Counting
the hits over the $\lceil H/q\rceil$ runs proves (17).

If one assumes any explicit estimate $\|n\gamma\|\gg n^{-d}$
with fixed $d>0$, the same proof allows $R^{2(d+1)}=o(N)$.
This statement is conditional and no value of $d$ is used above.

## 5. The same interior point

Given $W,Z$, the two observations up to constant phases are
$$
          3^{-t}Y_2/P,\qquad 2^{-s_t}Y_3/R
$$
as elements of $\mathbb R/\mathbb Z$, with inverses taken in
their respective residue rings. This follows from (1),(2) of
[PowerWindows](PowerWindows.md) by comparing any two rows of
the fibre. The map from $(t\bmod P,s_t\bmod 2R)$ to
$(3^{-t}\bmod P,2^{-s_t}\bmod R)$ has bounded multiplicity by
the orders of the two powers. Applying (17), the average in
(13) is bounded by a fixed constant times the average of
$$
       |\mathbb E[e(uaY_2/P+vdY_3/R)\mid W,Z]|^2
$$
over **all** residues $a\bmod P,d\bmod R$, then averaged over
$W,Z$. The enlargement uses nonnegativity. By orthogonality
this is the conditional collision probability of
$(uY_2\bmod P,vY_3\bmod R)$. Use the marginal of a nonzero
frequency and (16), losing at most $R^{\delta/4}$ by
multiplication. This proves (13).

## 6. Remaining obstruction

The two tests see coarse digits above a fixed mixed suffix in
the middle of the scale range. The lower suffix may already
be highly constrained. The entire string of observations at
all lags is determined, given $W$, by just the two endpoint
residues. A positive resolution would need an additional
argument transporting this type of information to actual
departure parities, or to a full-height exclusion test. The
present result is compatible with conditional entropy strictly
below the digit count.

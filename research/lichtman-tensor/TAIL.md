# A shifted octave and the upper tail of the cycle

**PROPOSED written theorem with exact finite certificate.** For
distinct primitive positive odd cycles $2^{a_i}x_{i+1}=3x_i+1$
with minimum $s\to\infty$, least odd period p, write
$$
 d=\frac{\log p}{\log s},\qquad
 \delta(A)=p^{-1}\#\{i:x_i\ge As\}.
$$
The [five-axis estimate](AXES.md) gives the following bounds with
a different octave for each A.

| A | If $\delta(A)\to0$ then $\limsup d$ is strictly below | If $\delta(4)\to0$ and $\liminf d\ge1/3$ then $\liminf\delta(A)$ is strictly above |
|---|---:|---:|
| $7/2$ | 0.33161 | $1/12500$ |
| $879/250=3.516$ | 0.33323 | $1/300000$ |

In particular, under the single assumption $\liminf d\ge1/3$,
$$
                       \liminf\delta(3.516)>0 .
$$
Indeed a subsequence tending to zero would contradict the first
column of bounds. Getting the explicit constant in the last column
uses $\delta(4)\to0$. For comparison,
[PR 229, PREFIX_SPREAD](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PREFIX_SPREAD.md)
bounds the **number** of visits at arbitrary fixed ratios below four,
and [PR 237, OCCUPANCY](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/OCCUPANCY.md)
bounds the proportion at three.

The period assumption would follow from the bound
$\mu(\log_2 3)\le3$ announced in
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
since $0<\sum_i a_i/p-\log_2 3\ll 1/s$. We leave that input
unverified and explicit. No irrationality exponent is needed for
the upper bounds on d. The argument does not exclude cycles or
escapes.

## 1. Which tags matter after moving the octave?

Use $\gamma=\log_2 3$, $r=2-\gamma$, $t=2\gamma-3$,
$h=\log_2(4/A)$ and binary logs. We prove the following for any
fixed h in $[t,r-t]$, which includes both rows of the table.
Assume $\delta(4)\to0$. Fold into the octave
$$
 Y_i=2^{g_i-1}x_i\in[As/2,As),\qquad
 u_i=\log(2Y_i/(As)),\qquad Z_i=2Y_i .
$$
Then $2^{b_i}Z_{i+1}=3Z_i+2^{g_i}$ and $a_i=b_i+g_{i+1}-g_i$,
with winding $b_i=1$ or 2. Call $x_i\ge4s$ marked. On unmarked
dates we have the mutually exclusive choices
$$
 \begin{array}{c|c|c}
  &u_i<h & u_i\ge h\\\hline
  \text{possible }x_i& Y_i,2Y_i & Y_i,Y_i/2\\
  2^{g_i}&2-e_i&2+2w_i
 \end{array}
$$
where $e_i=1_{x_i=2Y_i}$ and $w_i=1_{x_i=Y_i/2}$. Indeed the
cut is exactly $Y_i=2s$. The bit e on such a date registers
$x_i\ge As$. At any one date at most one kind of bit varies.

The phase advances by $\gamma+O(1/s)$ modulo one. In the
limiting rotation there is a two-date letter 12 starting
at $u\in[0,r)$ and a singleton T of winding 2 at $u\in[r,\gamma-1)$.
The two-date letters have a second phase at least $\gamma-1$,
above h. Split their starting interval at h as follows.

| Type | Starting phase | Regular w choices | Extra e bit | Nonzero signed digits for w |
|---|---|---|---|---|
| U | $[0,h)$ | 00, 01 | first date | $\pm 2$ modulo 9 |
| R | $[h,r)$ | 00, 01, 11 | none | $\pm 2,\pm 3,\pm 5$ modulo 9 |
| T | $[r,\gamma-1)$ | 0, 1 | none | $\pm1$ modulo 3 |

As in [AXES §1](AXES.md#1-the-common-calendar), positivity
of $a_i$ excludes 10 on R. The U w-digit $3w_i+2w_{i+1}$
is 0 or 2. We use no constraint linking e to its neighbors.

Let $N=\lfloor\log_3 s\rfloor$ and take a fixed, sufficiently
large integer L. One can assume p grows as a positive power of s
on any sequence relevant to a violation of our bounds. For every
fixed $\epsilon>0$, retain windows with LN departures, low endpoints,
$o(N)$ marks and mean of e at most $\delta(A)+\epsilon$.
These account for a positive fraction of cyclic starts, by
averaging the indicators of the two height events. Fix the calendar,
marks, marked grades, phase types and all letters touching a mark
or a cut error, as well as incomplete end letters, retaining a
family of at least $p2^{-o(N)}$ paths. Here a run of marks starts
at grade zero, since its first x is in $[4s,6s+1)$, below $2As$.
The remaining grades have the same encoding as in AXES.
There are polynomially many ideal rotation itineraries through
the fixed phase cuts by varying the initial phase. The actual
phases stay within $O(LN/s)$ of these. Uniform equidistribution of
irrational rotations shows that only $o(N)$ dates can be affected,
by first using fixed neighborhoods of the cuts and then shrinking
them. Freezing these positions and adapting the partition at the
ends costs $o(N)$ bits. Give frozen sites zero charges throughout.

Subtract one reference path in Z to get integral paths X by backward
induction as in AXES. They are distinct at every date and satisfy
$$
 2^{b_i}(X_{i+1}-Y_{i+1})=3(X_i-Y_i)
               +2(w_i(X)-w_i(Y))-(e_i(X)-e_i(Y)) .                \tag{1}
$$
In (1) Y denotes a second path after subtraction. Frozen bits
have zero differences. In particular a difference at an anchor
determines all earlier signed bit differences by reduction modulo
three, since the varying kind is known and its coefficient is
a unit modulo three.

## 2. Charging extra bits locally

Set $\lambda_0=621/1000$. Use the entropy construction of
[AXES §§2–3](AXES.md#2-vector-projections) with its prefix of
$\lfloor\lambda_0 N\rfloor$ dates, now requiring equality of
**both** kinds of bits in the prefix. At stage j this gives an
anchored vector $A_j$ of j differences. On a regular letter we
use the label v for the index with nonzero signed w-digit, or
zero if absent. At most one such index can occur on that letter.
Indeed, its digit fixes the retained path's w-word there. Every
later resampling conditional on that vector therefore preserves
this word. The extra bits e need no such disjointness property.

Write $\langle\cdot\rangle_I$ for sum over letter starts divided
by dates in I. Let $D_j$ at a U count the coordinates with
nonzero signed e-digit and put it zero elsewhere. For any constant
$k>0$, define
$$
        \ell_1=\log(1+2^{-k}),\qquad
        \ell_2=\log(1+2^{1-k}).
$$
Write $u_c=\log a_c$ for the regular log alphabet size at type c.
The two changes in the entropy bounds are as follows.

1. Conditional prefix entropy now costs the sum on prefix letters
   of $u_c1_{v=0}+k\,e+\ell_1 1_{c=\mathrm U}$ in expectation,
   up to bounded end errors. Use weights $1,2^{-k}$ on the extra
   bit choices.
2. The vector estimate (4) of AXES, with weights $w_{c,v}$ there
   and the regular prices $P_j$, becomes
   $$
   \frac{\mathsf H(A_j)}N+\mathbb E\langle\log w_{c,v}\rangle_I
    \le \langle P_j\rangle_I+
       k\mathbb E\langle D_j\rangle_I+
       j\ell_2\langle1_{c=\mathrm U}\rangle_I+O(1/L')+o(1)        \tag{2}
   $$
   on $L'N$ dates. To see this, fix a window of N dates as
   in that estimate. Inside the window condition on **only**
   the signs $0,1,-1$ of the extra bits' differences for each
   coordinate. Their entropy is bounded by the sum of
   $kD_j+j\ell_2 1_{c=\mathrm U}$ using weights
   $1,2^{-k},2^{-k}$. For fixed signs the regular carries enter
   the congruences multiplied by two, with an additional fixed
   translate. Multiplication by a unit leaves the block
   convolutions unchanged. In the Cauchy step the translate
   contributes a phase of modulus one and disappears in each
   squared norm. In the terminal list estimate any common
   translate cancels on subtraction. This gives the same
   regular price bound uniformly over the signs. Apply the
   entropy chain rule, then average the resulting bound over
   the windows as in AXES. The cost of the signs is paid
   on N dates even though I can be much longer.

For every date in the current interval,
$\mathbb E D_j\le 2j\,\mathbb E e$. Each coordinate was made by
resampling with the same marginal law as the retained X, which
does not change at subsequent stages. Hence one can sum the
disagreement bound for the j pairs. This is true for each fixed
history of anchor locations, before averaging over anchors.

## 3. Closing the estimate

Use all parameters of [AXES §4](AXES.md#4-certificate), adding
$b^*_{\mathrm U}=1.69$ and using the T rows of x for U.
On U the vector has its own modulus 9 and digits from §1.
With individual letters as blocks the certificate gives all three
comparisons $c^*<\log b_c^*$ in (8) of AXES.

For clarity the bootstrapped estimate on any law of paths with
arbitrary additional regular letters frozen is
$$
 \frac{\mathsf H(X)}{N}\le
   \langle\log b_c^*\rangle_I+
   (\lambda_0+2)k\,\mathbb E\langle e\rangle_I+
   (\lambda_0\ell_1+\ell_2)\langle1_{c=\mathrm U}\rangle_I+
   \eta+o(1).                                                     \tag{3}
$$
Freezing the regular part of U here sets just its regular price
to zero. The extra-bit charges remain. The estimate starts at
$\eta=2$ by the size bound on X. Apply the five successive entropy
identities with the same potentials as in AXES. Stage five uses
(3) conditionally on the five differences, freezing all regular
letters where $v\ne0$. The estimate holds for arbitrary laws
because the resampling identities use only conditional entropy.
In iterating, prefix terms accrue coefficient
$\lambda_0\sum_{j=0}^4 2^{-j-1}=31\lambda_0/32$, while the
additional terms of (2), with $D_j$ bounded as above, have the
common sum $\sum_{j=1}^5 j 2^{-\min(j+1,5)}=31/32$. The remaining
$1/32$ of each extra charge comes from the terminal use of (3).
All means pass through averaging over anchors with the same end
errors as in AXES since all costs are bounded for fixed k. Thus
(3) improves to any error above $\eta/32$ with sufficiently large
fixed interval lengths. This proves it for arbitrarily small error.

Now use full blocks around T in the last application, with (3)
available at the terminal stage. A letter immediately following
T starts at a phase $v\in[0,t)$. Successive two-date starts add
t until reaching r. Thus the lists from just after one T through
the next T are

| Phase v | List | Frequency per date |
|---|---|---:|
| $[0,h-t)$ | UURT | $a=h-t$ |
| $[h-t,r-2t)$ | URRT | $b=r-t-h$ |
| $[r-2t,t)$ | URT | $c=3t-r$ |

For $j=1$ use each list as one block. For $j=2$ split off
the first U if the length is four letters. For $j=3$ use RT
blocks and the rest individually. At stages four and five
use single letters. Let $P_j^{\rm av}$ denote the price sum for
the corresponding partition weighted by the displayed limiting
frequencies. Put
$$
  D(h)=\frac{\lambda_0}2((r-h)\gamma+h+t)
           +\sum_{j=1}^5 2^{-\min(j+1,5)} P_j^{\rm av} .
$$
Since $\langle1_{c=\mathrm U}\rangle\to h$, the resulting estimate
for the family from §1, letting $\epsilon$ and end errors go to
zero, is
$$
 \boxed{\quad
   \gamma d\le D(h)+(\lambda_0+2)k\,\delta(A)
                   +h(\lambda_0\ell_1+\ell_2)+o(1).
 \quad}                                                           \tag{4}
$$
For $\delta(A)\to0$ let k tend to infinity after taking the limit
superior, giving $\limsup d\le D(h)/\gamma$. For the lower
bounds take $k=11,16$ respectively.

Run the [integer certificate](check_tail.py) from this folder
with assertions enabled.

~~~sh
python3 -B check_tail.py
~~~

It uses the convolution and rounding routines from
[check_axes.py](check_axes.py), checks the individual letter
bootstrap and evaluates the two strict comparisons at every
corner of rational enclosures of $\gamma,h$. With the letter
price bounds fixed the comparisons are affine in these two
variables. It checks only the finite estimates. The entropy
and arithmetic projection arguments remain written.

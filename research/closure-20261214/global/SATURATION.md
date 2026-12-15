# Sharp compact mass from exact coincidences on dyadic rationals

**Proposed written theorem with a merger input.** The logarithmic
factors in [COMPACT](COMPACT.md) can be removed, giving the actual
order of the elementary spacing bound. The extra input is a
prescribed family of affine mergers. Each such merger yields a
single dyadic point represented by words of many distinct grades
at the **same length**. Using that point in place of the simple
prefix of COMPACT supplies linearly many large contributions per
round.

## Sharp version

Keep the notation, assumptions and analytic dependencies of
[COMPACT](COMPACT.md). In addition use only the following consequence
of [PR 242, LINEAR (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md)
with that note's stated dependencies. There is a fixed integer K
such that for every large H some ordinary integer x, as large as
desired, makes all
$$
                 3^h x-1\qquad(0\le h\le H)
$$
agree after $L=KH$ shortcuts, both in actual state and in
$h+\text{odd count}$. Take the one offset $-1$ from that result,
using its positive lower bound at this linear length and lifting
a successful binary residue.

Then in every trit unit cylinder the z satisfying
$$
        V_j^z(I)\gg_z j,\qquad
        \min_{|t-2j|\le D\sqrt j} W_{j,t}^z(I)\gg_{z,D}\sqrt j
                        \quad\text{for every fixed }D>0            \tag{1}
$$
form a set of Hausdorff dimension $h_*$. Here $I=(a,b)$ for
arbitrary fixed $0<a<b$, and constants can depend on I. A set of
the same dimension with local dimension one for the trit law
satisfies (1) after dividing the two lower bounds by $\log j$.

For every sufficiently large integer m and each $1\le R\le
3^{\theta m}$ with fixed $0<\theta<\log_3(3/2)$, there is an odd
positive unit $3^m<y<3^{m+1}$ for which
$$
 \begin{split}
          V_j^y(RI)&\gg Rm && (j\ge2m),\\
          W_{j,t}^y(RI)&\gg Rm &&
                   (j\ge m^2,\ |t-2j|\le D\sqrt j).
 \end{split}                                                       \tag{2}
$$
The constants depend only on $I,D,\theta$. In particular, if
$m=\lfloor\sqrt j\rfloor$, a **positive fraction** of all ordinary
integers in
$$
  (y-bR)2^t3^{-j}<x<(y-aR)2^t3^{-j}
$$
are odd and reach y in exactly j odd steps and t shortcuts. This
holds simultaneously for every total t in the prescribed central
window. The positive fraction is uniform in m and R.

This obstruction to a uniform upper bound holds with $R/y\to0$.
It gives no positive constant at proportional scale and does not
affect the upper-bound questions of [PLATEAU](PLATEAU.md)
or [PEAKS](../coordinator/PEAKS.md).

## A dyadic point with many representations

Let $w_h$ be the reversed parity word of the h-th input in the
merger, $q_h$ its number of ones and
$a_h=3^{q_h}2^{-L}$. The words are distinct since $q_h=q_0-h$.
The numbers
$$
              F_{w_h}(-1)=\beta_{w_h}-a_h
$$
are all the **same** dyadic rational p. Indeed the common endpoint is
$3^{q_h+h}2^{-L}x+F_{w_h}(-1)$. Also
$$
                      |p|\le\lambda^L,\qquad \lambda=3/2,          \tag{3}
$$
by the all-ones upper bound $\beta_{w_h}\le\lambda^L-1$ and
$a_h\le\lambda^L$. No prescribed parity condition is imposed
when evaluating the affine formulas at $-1$.

It follows that for every $P\ge L$ the trit cylinder
$p\bmod3^P$ accepts **all** the prefixes
$$
                  w_h 1^{P-q_h},                                  \tag{4}
$$
since $F_1$ fixes $-1$ and the images have depth P. In particular
we can stop each of these words at its own chosen grade less
than P, leaving a unit residual if the next letter is a 1.
## New rounds

As in COMPACT, use $[u,v]\subset I$ and $\eta>0$ with
$[u-3\eta,v+3\eta]\subset I$. Require also $u<v$. Take the same
initial prefix at a sufficiently large initial index and the same
inductive bound $A_{\rm old}\asymp i^{-32}$ at round i.
Write $n=\log_2 i$, $\gamma=\log_2 3$ and
$\alpha=\log_2(3/2)$, so $0.58<\alpha<0.59$.
In (5) of COMPACT set
$$
         t_f=\left\lceil\gamma d_i+
                          \log_2(A_{\rm old}i^{32})\right\rceil .
$$
Thus $i^{-32}/2<A_{\rm pre}\le i^{-32}$ after the choice of f.
Keep the same prefix condition on f. Take
$$
           H=\lfloor n/K\rfloor,\qquad L=KH\le n,\qquad
                                P=\lceil59 n\rceil .
$$
Prescribe the cylinder $p\bmod3^P$ of (4) in the residual trit
coordinate after f.

For $\gg_I H$ indices $1\le h\le H$ choose an integer $r_h$
with
$$
               U_h=A_{\rm pre}a_h\lambda^{r_h}\in[u,v].           \tag{5}
$$
Indeed $\log_\lambda a_h=\log_\lambda a_0-h\log_\lambda3$
is an irrational rotation modulo one, by unique factorization.
Every block of a sufficiently large fixed number of h hits an
interior subinterval of the projection of
$[\log_\lambda u,\log_\lambda v]$, uniformly in the initial phase.
Since $2^{-L}\le a_h\le\lambda^L$, for large i we have
$$
          1\le r_h\le (33/\alpha)n+O_I(1)<P-q_h .
$$
Thus stop at $w_h1^{r_h}$ in (4). Each selected word ends in 1,
has a unit residual, and after including the prefix through f
has mark
$$
                      \beta_{\rm pre}+A_{\rm pre}p+U_h             \tag{6}
$$
by (3). The middle term is $O(i^{-32+\alpha})$.

For the continuation choose the unused index **zero**. Follow
$w_0$ and then replace $1^{P-q_0}$ by the alternative in (4)
of COMPACT, consuming exactly $P-q_0$ trits. In that construction
choose l least such that
$$
     B_l\ge\log_2(D_i(i+1)^{32}),\qquad
     D_i=A_{\rm pre}a_0\lambda^{P-q_0}
        =A_{\rm pre}\lambda^P2^{q_0-L}.
$$
Since $-n\le q_0-L\le0$, we have $i\ll D_i\ll i^3$.
Consequently
$$
                 8n\le l\le 35n+O(1)<P-q_0
$$
for large i, using $1\le B_l-B_{l-1}\le4$. The new multiplier
$D_i2^{-B_l}$ lies in $[(i+1)^{-32}/16,(i+1)^{-32}]$.
The increase of the mark after f on this continuation is at most
$$
       A_{\rm pre}\lambda^L+2D_i\lambda^{-l}
              \ll i^{-32+\alpha}+i^{3-8\alpha},
$$
summable since $3-8\alpha<-1$. Thus the continued mark stays
below $\eta$ after taking the initial index large, including
the same summable cost of f as before. The new word maps the
trit space onto the prescribed cylinder relative to the prefix
through f, so the construction can continue. Every selected
word is disjoint from the continuation and from the others at
this round, since they begin the new part with different words
of length L. In particular no selected word at any round is a
prefix of another.

## Counts and consequences

For $d_i=\lceil C\log_2 i\rceil$ the depth through round i is now
$$
               Q_i=(C+59+o(1))i\log_2 i .
$$
The number of selected words is $\gg_{C,I} Q_i$, by summing the
lower bounds proportional to H. Their total multipliers are
in $[u,v]$, hence each has length at most $\gamma Q_i+O_I(1)$
in bits. Formula (6) puts their marks in
$[u-\eta,v+2\eta]$. Append one large bounded legal gap preserving
a unit, then strict completions, exactly as in
[COMPACT](COMPACT.md#putting-mass-on-the-selected-words).
The contribution per selected word is bounded below by a positive
constant at $j\ge Q_i^2$ for $W_{j,t}$ and $j\ge2Q_i$ for $V_j$.
This proves (1). At each C the free choices of f give dimension
at least $h_* C/(C+59)$ as in COMPACT. Taking the union over
positive integral C and using the exceptional-set upper bound
there gives exactly $h_*$. For the local-dimension-one version
use $d_i=\lceil(\log_2 i)^2\rceil$, giving depth asymptotic to
$i(\log_2 i)^2$ and $\gg_I i\log_2 i$ selected words, and remove
the exceptional lower local dimensions as in COMPACT.

To obtain (2) take $C=1$, use the largest $Q_i\le m$ at $R=1$
and choose an odd positive lift. For other R apply the same
prepending of ones and finite choice of test intervals as in
[COMPACT](COMPACT.md#ordinary-targets-and-variable-r).
The remaining trit budget is $\gg_\theta m$. Thus there are
$\gg_{I,\theta}m$ selected words, each supplying $\gg_{I,D}R$
after completion. For the asserted proportion the definition of
$W_{j,t}$ gives $\gg R\,2^t3^{-j}$ sources at
$m=\lfloor\sqrt j\rfloor$, as required.

Run `python -B check_saturation.py` here for exact finite
checks of the merger identity, shared trit cylinder, distinct
selected words and continuation. These checks do not establish
the uniform merger or strict completion estimate.

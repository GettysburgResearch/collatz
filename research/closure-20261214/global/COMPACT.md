# Large trit masses inside a fixed real interval

**Proposed written theorem.** A compact restriction on the real mark
does very little to the worst possible trit mass. At a single exact
central clock the elementary spacing upper bound can be approached
within a logarithmic factor, even at ordinary targets. This limits
one possible approach to [PLATEAU](PLATEAU.md). See
[SATURATION](SATURATION.md) for matching lower and upper orders
with an additional simultaneous merger input. The arithmetic
relation between the target and the size of the mark is important.

The only analytic input for the mass lower bounds is the uniform
strict estimate (3) of [INTERVALS](INTERVALS.md), including its
signed mixing dependencies. We further use the exceptional-set
upper bounds of PR 231 for the dimension statements.

## Bounds

Use the reversed gaps, $A$, $\beta$ and
$W_{j,t}^z$ of [INTERVALS](INTERVALS.md). Also use the sum stopped
at exactly j gaps, with the total clock unrestricted,
$$
 V_j^z(I)=\sum_{\substack{w\ {\rm legal\ at}\ z,\ |w|=j\\
                              \beta_w\in I}} A_w
         =j^{-1/2}\sum_t W_{j,t}^z(I).
$$
Here $|w|$ counts gaps. For $I=(a,b)$ with $0<a<b<\infty$ and
every $z\in\mathbb Z_3$, the elementary bounds are
$$
        W_{j,t}^z(I)\le 4b\sqrt j,\qquad
        V_j^z(I)\ll (1+b)j .                                      \tag{1}
$$
Let $h_*=h_2(\log_3 2)$, with $h_2$ the binary entropy in bits.
In **every** nonempty trit cylinder consisting of units, the set
of z satisfying both of
$$
 \begin{split}
   V_j^z(I)&\gg_z j/\log j,\\
   \min_{|t-2j|\le D\sqrt j} W_{j,t}^z(I)&\gg_{z,D}\sqrt j/\log j
                      \qquad\text{for every fixed }D>0
 \end{split}                                                       \tag{2}
$$
has Hausdorff dimension exactly $h_*$ in the trit metric.
The constants can also depend on I. There is a set of that same
dimension on which (2) holds with both denominators replaced by
$(\log j)^2$ and the trit law has local dimension **one**.

Here is the ordinary integer version with some uniformity as the
real interval grows. Fix $0<\theta<\log_3(3/2)$ and $D>0$.
For every large integer m and every $1\le R\le3^{\theta m}$,
there exists an odd positive unit y with $3^m<y<3^{m+1}$ such that
$$
 \begin{split}
   V_j^y(RI)&\gg Rm/\log m &&(j\ge2m),\\
   W_{j,t}^y(RI)&\gg Rm/\log m
        &&(j\ge m^2,\ |t-2j|\le D\sqrt j).
 \end{split}                                                       \tag{3}
$$
The implied constants depend only on $I,\theta,D$. In particular
take $m=\lfloor\sqrt j\rfloor$ in the second line. At this exact
clock the counted sources are actual positive odd integers x in
$$
   (y-bR)2^t3^{-j}<x<(y-aR)2^t3^{-j}
$$
reaching y after j odd steps and t shortcuts. Their proportion
among all integers in the interval is $\gg 1/\log j$.
In (3) we have $R/y\to0$. The result leaves open the order of
limits at the proportional mark scale in PLATEAU.

To check (1), at fixed counts the different legal words have
distinct marks spaced by at least $A=3^j/2^t$. In fact take any
positive integer lifting the prescribed trits. Then their decoded
sources are different integers, since a source determines its
itinerary, and the marks equal the target minus A times the
sources. Also $A\le3\beta$ by the final gap increment. Thus
the total A at fixed counts is at most $b+A\le4b$ when nonempty.
Sum this for $t\le 10j$. For larger t drop all restrictions except
the grade and the total. The tail is bounded by
$3^j\Pr(G_1+\cdots+G_j>10j)$ for independent
$\Pr(G=k)=2^{-k}$, exponentially small by
$\mathbb E(4/3)^G=2$.

## How to get two different words on one trit cylinder

Write $\lambda=3/2$, $\alpha=\log_2\lambda$, $\gamma=\log_2 3$.
Use reverse **bits** for concatenation, so gap e means
$0^{e-1}1$. Each bit acts by $F_0(x)=x/2$ or $F_1(x)=(3x+1)/2$,
the earlier bits on the outside of the composition. A word with
q ones and length t has affine form $F_w(x)=\beta_w+A_w x$,
$A_w=3^q/2^t$, and maps the trit space bijectively to its cylinder
of depth q. This works also with trailing zeroes.

For any $r\ge1$, the trit cylinder $-1\bmod 3^{r+1}$ accepts
$1^{r+1}$. For our mass contribution we stop after just r ones,
leaving a unit residual trit since one more 1 is legal. The
r-bit map is $v\mapsto\lambda^r(v+1)-1$. We need another route
through the same cylinder that keeps the mark much smaller.

Starting at the trit $-1$, choose successive inverse gaps
$c_k\in\{2,3,4,5\}$ preserving a unit after each step.
Of the two candidates of correct parity, the new states have
the form u and $4u+1$, at least one a unit. Set
$$
                   B_l=\sum_{k\le l}(c_k-1).
$$
For $2\le l\le r+1$ use $r+1-l$ ones followed by those l gaps.
This is legal on the entire specified cylinder, since inverse
1 fixes $-1$ and legality uses just $r+1$ trits.
This alternative word has
$$
            A=\lambda^{r+1}2^{-B_l},\qquad
            \beta\le 2\lambda^{r+1-l}.                            \tag{4}
$$
The gaps $c_k$ alone have mark at most
$\sum_{k\ge1}(3/4)^k/3=1$. The alternative diverges from the
first r ones within those r bits. Most importantly, it maps the
trit space onto the **same whole cylinder** as $1^{r+1}$.
So after taking it we can prescribe the next cylinder freely.
## A sequence of disjoint contributions

Fix a closed interval $[u,v]\subset I$ of positive length with
some room on each side. Choose $\eta>0$ with
$[u-3\eta,v+3\eta]\subset I$. The word that continues to the next
round will keep total mark below $\eta$. Begin at a sufficiently
large round $i_0$. Initially choose one word whose trit cylinder
is contained in the desired unit cylinder, with
$A\asymp i_0^{-32}$ and mark $O(i_0^{-32})$. This is possible
by taking the first gap $32\log_2 i_0+O(1)$ legal with a unit
successor, then finitely many bounded legal gaps with unit
successors, using any lift of the prescribed trits. The constants
here can depend on the initial cylinder.

At round i, suppose the current word has slope
$A_{\rm old}\asymp i^{-32}$. Choose a fixed constant $C>0$.
First append a word f with
$$
        d_i=\lceil C\log_2 i\rceil\ \text{ones},\qquad
        t_f=\gamma d_i+O_I(1)\ \text{bits}.                        \tag{5}
$$
For the first round the length error may also depend on the initial
cylinder. We will allow many choices of f with the same counts.
Write $A_{\rm pre}=A_{\rm old}3^{d_i}2^{-t_f}$. Choose the
integer $t_f$ and an integer r so that
$$
      r=(32/\alpha)\log_2 i+O_I(1),\qquad
                   U=A_{\rm pre}\lambda^r\in[u,v].                \tag{6}
$$
Indeed as r runs from $\lfloor(32/\alpha)\log_2 i\rfloor$ through
a bounded number of further values, the fractional parts of
$\log_2 A_{\rm old}+\gamma d_i+r\alpha$ hit the projection of
$[\log_2 u,\log_2 v]$ by irrational rotation, uniformly in the
initial phase. Subtraction of an integer then gives the required
$t_f$, which satisfies (5) and is at least $d_i$ for large i.

Use only f for which each prefix multiplier is at most
$\max(1,3^{d_i}2^{-t_f})$. They exist by rotating any word to
start just after a maximum of its partial log multipliers.
Thus the contribution of f to the total mark is $O(d_i i^{-32})$.
Any choice of f sets its own next trit cylinder.

Now prescribe the cylinder $-1\bmod3^{r+1}$ in the remaining
trit variable. Take the first r ones for the contribution to
the mass in I. Including everything up to that point the word
has multiplier U and mark
$$
                 \beta_{\rm pre}+U-A_{\rm pre}.                   \tag{7}
$$
For the continuation to round $i+1$ instead take (4), with
l the first index such that
$$
                B_l\ge\log_2\big(\lambda U(i+1)^{32}\big).
$$
Since $1\le c_k-1\le4$, we have
$$
     8\log_2 i-O_I(1)\le l\le32\log_2 i+O_I(1)<r .
$$
The new total multiplier is $\lambda U 2^{-B_l}$, between
$(i+1)^{-32}/16$ and $(i+1)^{-32}$. The increase of the mark
from (4) is at most $2\lambda U\lambda^{-l}\ll_I i^{-8\alpha}$.
Both this and the cost of f are summable. Taking $i_0$ large
enough makes the continued mark, including every
$\beta_{\rm pre}$, less than $\eta$ throughout. Also
$A_{\rm pre}<\eta$ throughout. This proves the promised control
in (7) while leaving a free residual trit variable for each new
round.

The number of trits fixed through round i is
$$
          Q_i=(C+32/\alpha+o(1))i\log_2 i .                        \tag{8}
$$
Every selected contribution through these rounds has at most
$Q_i$ ones and at most $\gamma Q_i+O_I(1)$ bits by (6).
No selected word can prefix another, since at its own round
it separates from the continued word before its r-th 1 or on
that bit. The count schedules and multiplier bounds do not
depend on which f's of those counts are chosen.

## Putting mass on the selected words

For any trit target z extending the constructed cylinder through
round i, all the selected words so far have legal unit residuals.
Append one more gap e, chosen in a fixed interval of four
consecutive sufficiently large integers so it is legal and
preserves a unit. Then use the strict completions ending in 1
of [INTERVALS, (3)](INTERVALS.md). The total extra mark is at
most $v2^{-e}(1+3C_0)<\eta$, with $C_0$ the absolute bound
there for strict marks. By (7) the full mark lies in I.

For $j\ge Q_i^2$ and $|t-2j|\le D\sqrt j$, the remaining grade
is $k=j-O(\sqrt j)$ and the remaining length is
$2k+O_{I,D}(\sqrt k)$. Thus (3) of INTERVALS gives at least a
constant times $1/\sqrt j$ in slope sum for those completions.
Multiplying by $\sqrt j\,U3\cdot 2^{-e}$ shows that every selected
word contributes $\gg_{I,D}1$ to $W_{j,t}^z(I)$. For $j\ge2Q_i$
and no clock condition simply sum the strict lower bound over
all remaining lengths within $\sqrt k$ of $2k$, for a contribution
$\gg_I1$ per word to $V_j^z(I)$. All these contributions are
disjoint. On an infinite construction, use (8) with the largest
$Q_i\le\sqrt j$ or $Q_i\le j/2$ respectively. This proves (2).

The same argument works if $d_i$ in (5) is replaced by
$\lceil(\log_2 i)^2\rceil$. The continued mark costs remain
summable, and (8) becomes $Q_i\sim i(\log_2 i)^2$. This gives
the variant with square logarithms.
## Dimension

Here we follow the rotation and spacing count of
[PR 231, TRIT_SPECTRUM, §3](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TRIT_SPECTRUM.md)
on the freely chosen words in (5). At least a fraction $1/t_f$
of the $\binom{t_f}{d_i}$ words satisfy the prefix multiplier
condition by rotation. Their marks are $O(d_i)$ and their
multipliers bounded above and below by positive constants,
uniformly in i. Thus only $O(d_i)$ of these words can yield
the same trit cylinder by the spacing proof in (1), which also
allows trailing zeroes. Keep one per distinct cylinder. The
logarithm to base three of the number retained is at least
$$
                      h_*d_i-o(d_i)
$$
by the binomial entropy formula. The subsequent prescribed
cylinder in each round preserves disjointness.

Give equal mass to the retained choices at each round. At depth
$Q_i$ the mass of any cylinder is at most
$3^{-(h_*-o(1))\sum_{k\le i} d_k}$ with the sum starting at $i_0$.
Intermediate depths give the same dimension lower bound since
$Q_{i+1}/Q_i\to1$. Thus the set in (2) has dimension at least
$h_* C/(C+32/\alpha)$, for **every** C. The reverse bound
follows from PR 231, TRIT_SPECTRUM (1), since $V_j^z(I)\to\infty$
implies infinite trace. For the square logarithm variant the
mass estimate gives lower dimension $h_*$ directly. Each set
of points with lower local dimension at most $1-1/n$ has strictly
smaller dimension by the same PR, or is empty. Removing their
countable union preserves full mass here. The upper local
dimension is at most one by the unit lower bound of PR 231,
which proves the claim.

## Ordinary targets and variable R

For $R=1$ fix one construction with $C=1$ and take the largest
$Q_i\le m$. The mass proof applies at every lift of these trits,
and $i\gg m/\log m$. There is an odd lift in $(3^m,3^{m+1})$
since the trit residue is a unit. This proves (3) for $R=1$.

For general R, prepend s ones with
$$
 s=\max(0,\lfloor\log_\lambda R\rfloor-L)
$$
for a fixed L large enough that $a\lambda^L>2$. The inverse image
of $RI$ in the real coordinate is
$$
        (aR/\lambda^s-1+\lambda^{-s},\ bR/\lambda^s-1+\lambda^{-s}).
$$
These intervals lie in a fixed compact subset of $(0,\infty)$
and their lengths are bounded below. Thus each contains one of
a fixed finite list of intervals. Use the construction for that
interval with trit budget $m-s\gg_\theta m$. Prepending s ones
multiplies the slope of each selected word by
$\lambda^s\asymp_I R$, and adds s to both counts, so each selected
word still has at most m ones and at most $\gamma m+O_I(1)$ bits.
Choose the odd lift of the resulting cylinder as before. The
strict completion count is unchanged up to constant factors and
the new marks are in $RI$. This proves (3).

## Consequence and finite checks

There is also a simultaneous qualitative conclusion. For a
dense countable intersection of relatively open sets in the
units, **every** open interval meeting $(0,\infty)$ has
$V_j^z(I)\to\infty$ and
$\min_{|t-2j|\le D\sqrt j}W_{j,t}^z(I)\to\infty$ for every
$D>0$. Indeed, in any unit cylinder and for each fixed I, D
and lower bound, finitely many rounds give a smaller cylinder
forcing both bounds from some grade onward. Take the intersection
of the resulting open dense unions over rational intervals
contained in $(0,\infty)$ and positive integer D and lower
bounds. This argument asserts no dimension or rate for the
simultaneous statement.

Run `python -B check_compact.py` in this directory for finite
checks of the compatible branches, their marks, disjointness
and the trit decoding. These checks do not address the strict
mixing estimate or any asymptotic statement.

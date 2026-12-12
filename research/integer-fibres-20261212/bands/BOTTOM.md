# Fixed-width binary words without a spread restriction

**Proposed written theorem.** Let $x_0,\ldots,x_{N-1}$ be distinct positive integers along the shortcut Collatz map $T(2u)=u,\ T(2u+1)=3u+2$. Read ordinary binary numerals high to low, numbering positions from zero at the units bit. Fix a nonempty word $W$, $B\ge1$, $0<\eta,\epsilon<1$ and $\tau>0$. All logs in this note are binary.

Suppose **at least $N^{1-o(1)}$** of the states are at most $N^B$ along a sequence $N\to\infty$. In particular the whole path may have that bound. There is a fixed width $C$ such that for all large $N$ on this sequence at least $N^{1-\epsilon}$ different launch dates have the following property, with $n=\lceil\tau\log N\rceil$:

> For **every** integer $0\le A\le(1-\eta)\log N$, at least $n/C$ of the next $n$ departures, starting at the launch, are odd and contain $W$ wholly in $[A,A+C]$.

In particular, at each such $A$ at least $N^{1-\epsilon}/C$ odd states in the original trajectory are hits. The width and the onset can be taken uniform over all paths bounded throughout by $N^B$. One may replace the full-exponent hypothesis by the finite condition that at least $N^{1-\epsilon'}$ states are at most $N^B$, for some sufficiently small $\epsilon'>0$ depending on the fixed parameters, again with uniform width and onset. The theorem does not give a positive fraction of all launches. It gives a positive fraction within the subsequent logarithmic window, simultaneously for all these positions.

[INTERIOR](INTERIOR.md) has a positive fraction of *all* hits for positions bounded away from zero on the log scale. [REVERSE](REVERSE.md) gives positive fractions near the bottom for a restricted $B$. [ABSOLUTE](ABSOLUTE.md) gives digit laws in growing bands with subpower spread. Here even the positions $A\to\infty$, $A=o(\log N)$ allow **fixed width** and arbitrary fixed $B$. The critical change is to apply iterated sums to launches near a lower height quantile measured in exponents. Very deep drops are discarded with a power saving there. There is no bound on how high the intervening states can rise.

## 1. Locating enough launches

We argue by contradiction to the finite statement. Take paths with widths $C\to\infty$, $N\to\infty$ and at least $N^{1-o(1)}$ states below the stated cap but fewer than $N^{1-\epsilon}$ successful launches. Such paths would exist by taking $\epsilon'\downarrow0$ if the finite statement failed. Width, count and required proportion all improve monotonically as $C$ increases.

Pass to a subsequence on which
$$
 \log(1+\#\{i:x_i\le N^r\})/\log N
$$
converges at all nonnegative rational $r$ and at $B$. Let $h$ be the infimum of the tested exponents giving limit one. Monotonicity and distinctness give $1\le h\le B$. For every fixed $\delta>0$,
$$
 \#\{i:x_i<N^{h-\delta}\}\le N^{1-c_\delta}                       \tag{1}
$$
eventually for some $c_\delta>0$. On the other hand $N^{1-o(1)}$ states have $\log x_i=(h+o(1))\log N$ with a uniform error, by a slow diagonal choice of shrinking neighborhoods of $h$. Shrink to one octave $[H,2H)$ by pigeonholing. We can discard the last $n$ dates, all successful launches, and any launch with an intervening state before or at its date $n$ below $N^{h-o(1)}$. For the last discard choose the tolerance tending to zero slowly using (1), since each low date costs only $n+1$ launches. We still have $N^{1-o(1)}$ launches. Keep a failing position $A$ common to $N^{1-o(1)}$ of them, losing at most a logarithmic factor. In each of their $n$-windows the hit count is $o(n)$.

## 2. Iterated sums at the selected height

Write $X=N^h$, $a=1/h$. For **any** set $E$ of $N^{1-o(1)}$ states in the chosen octave, and each fixed $\kappa>0$, some fixed integer $j$ has
$$
                            |jE|\ge X^{1-\kappa}                     \tag{2}
$$
eventually. Here $jE$ is the ordinary set of sums of $j$ elements with repetition. In case $a=1$ this is immediate. We give the details of the extension when $a<1$ because a saturation argument requiring all heights to be comparable cannot simply be applied.

Follow the [iterated sumset proof on PR 232, §§1–3](https://github.com/GettysburgResearch/collatz/blob/340b1e0a636c82dc8d0db9bf4370b99844e1f7f5/research/pointwise-20261212/sums/SATURATION.md), an alternative to [PR 230, SUMPRODUCT](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SUMPRODUCT.md). We use those written arguments for minimal growth, covering and projection. The only trajectory estimates needed are the coarse interval estimate (5) and the dilations immediately following it in SATURATION. Here is a replacement for both, valid after any further thinning retaining exponent $a$.

Assign to every date its number of preceding odd departures, called its grade in this section. The selected dates are in one octave, so no grade repeats among them. Two dates with the same grade would differ only by halvings. There are at most $N+1$ grades altogether. For each fixed $0<d<1$ the number of grades containing a departure below $X^{1-d}$ is at most $X^{a-b_d}$ for some $b_d>0$ by (1). For selected grades $g<g'$ with no such low **odd** departure from $g$ up to but excluding $g'$, the actual dates $i,i'$ satisfy
$$
 \log(x_{i'}/x_i)=(g'-g)\gamma-(i'-i)+O((g'-g) X^{-1+d}),
                  \qquad\gamma=\log 3.                              \tag{3}
$$
Only low odd states can make this estimate worse, by the exact product.

For the coarse estimate, use $d=1/4$. Split the grade axis into blocks of $\lfloor X^v\rfloor$ grades with $0<v<\min(b_d/2,1/4,a/2)$. Discard the blocks containing a low departure, at a power cost in the count of selected grades. On each remaining block the angles $\{\log(x_i/H)\}$ at selected grades lie within $O(X^{v-3/4})$ of one translate of the rotation by $\gamma$ at the corresponding grades, by (3). The rotation on the whole block has interval discrepancy $O(X^{-c_1})$ for some $c_1>0$ by the two-logarithm bound and rational grids in SUMPRODUCT §1. Pad the last block for the upper bound. Summing the block bounds and dividing by $X^{a+o(1)}$ shows that the uniform measure on $E/H$ gives every interval of length $X^{-c}$ mass at most $X^{-c+o(1)}$ for some fixed $c>0$. Reduce $c$ further if needed.

For the dilations fix any sufficiently small $\beta>0$, put $\Delta=X^{-1+\beta}$, and now use $d=\beta/4$. Choose
$$
 0<v'<\min(\beta/4,b_d/2,a/2),\qquad Q=\lfloor X^{v'}\rfloor .
$$
Use grade blocks of length $Q$, again discarding those with a low departure. The surviving $X^{a+o(1)}$ selected grades supply $Q X^{a+o(1)}$ increasing pairs within blocks by Cauchy–Schwarz. Since each fixed difference occurs at most $N+1$ times, at least $Q X^{-o(1)}$ differences $1\le q\le Q$ each occur $X^{a+o(1)}$ times, with a common subpower loss. For each such $q$, on a constant fraction of its pairs the integer part of the rotation adjustment is the same, from a bounded list since the endpoints lie in one octave. Thus for some bounded integer $k_q$, the slope
$$
 \lambda_q=2^{k_q+\{q\gamma\}}
$$
maps a subset of $E/H$ of exponent $a$ into $E/H+[-e,e]$, where $e=O(X^{-1+\beta/2})$, by (3).

For precision about dependencies, the coarse saving $c$ was obtained **before** choosing $\beta$. In SATURATION the minimal growth exponent $b<1$ under a failure of (2) is also chosen before $\beta$. Take $0<\beta<\min(c/4,(1-b)/4)$. The shifts there used a particular positive power for $Q$. Only positivity matters. The separation proof takes a fixed number $J$ so that the rotation discrepancy on $Q$ dates is $o(\Delta^{1/J})$, possible since $v'>0$. Its dilation error after any subpower number of sums is $o(\Delta)$. All other steps are unchanged. In particular the collision upper costs there are $X^{-b+\beta-c+o(1)}$ at close pairs and $X^{-1+\beta+c+o(1)}$ at far pairs, against $X^{-b-o(1)}$ from covering. Reduce $c$ below $(1-b)/4$ before the choice of $\beta$. This proves (2).

## 3. The common record has too few sums

Set $L=\log N$, $l=\lfloor\min(\tau/2,\eta/4)L\rfloor$. Use the [rounding argument of BAND_CODE §2](BAND_CODE.md) separately on the $n$-window from each retained launch. Choose the auxiliary $R\to\infty$ so slowly that $R=o(L)$, $2R\le C$ and $R$ times the uniform upper bound on hit proportion tends to zero. For a fixed positive integer $D$ supplied by Furstenberg's topological theorem there, put
$$
 b=A+2R,\quad M=2^b,\qquad D x_t=M V_t+r_t,\quad -M/2\le r_t<M/2
$$
using dates relative to the launch. The mask in the first $l$ steps has $o(L)$ changes and $o(L)$ marked odd dates. On every unmarked departure $2V_{t+1}=3^{x_t\bmod 2} V_t$. No restriction on the number of marked **even** dates is needed.

The $l$ steps have odd count
$$
                  q\ge l/\gamma-o(L) .                            \tag{4}
$$
Indeed $x_l\ge N^{h-o(1)}$, $x_0<2H=N^{h+o(1)}$, and all intermediate states exceed $N^{h-o(1)}$. Apply (3) directly to these dates using the product, with an error $o(1)$. Freeze the mask and every run's odd count. This costs $o(L)$ bits by the binomial bound for the change positions and by concavity for the run counts. A most frequent record therefore still gives a set $E$ of $N^{1-o(1)}$ distinct starts. If $p$ steps are marked then
$$
                        p\le l-q+o(L)\le(1-1/\gamma)l+o(L).
$$

Fix any positive integer $j$. For each tuple from $E^j$, record the sum of the initial $r_0$'s at cost $b+O_j(1)$ bits. On a run $[t,t+s)$ of odd count $u$ write
$$
                 K=2^s V_{t+s}-3^u V_t .
$$
On unmarked runs $K=0$. On marked runs $|K|\le3\cdot2^s3^u$ by the ordinary affine equation, $D\le M$ for large $N$, and the remainder bound at both ends. The sums of K over the tuple on all marked runs thus cost at most $p+o(L)$ bits in total since $j$ is fixed and both the number of runs and the total marked odd count are $o(L)$.

These data determine the sum of the initial $V_0$'s modulo $2^l$, by concatenating the equations and using that $3^q$ is odd. Since $0\le V_0\le 2DH/M+1$, the number of possible lifts is $O_{j,D}(1+H2^{-b-l})$. Here $b+l\le (1-\eta/2)L$ for large $N$. So for every fixed $j$
$$
 \log |jE| \le b+p+\log H-b-l+o(L)
              \le h L-l/\gamma+o(L).
$$
This contradicts (2). The launches near the lower height exponent need not constitute a positive fraction of all dates. Each recorded hit belongs to at most $n$ of the windows, which gives the stated consequence for the whole path.

The argument also treats a fixed finite list of words with the same successful launches. Apply the result to their concatenation. It does not imply normality or exclude an individual escape or extra cycle.

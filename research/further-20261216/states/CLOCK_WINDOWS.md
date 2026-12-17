# Bounded numbers of factors with growing gaps

**PC13, PROPOSED, written extension of [PC8](WINDOWS.md) and [PC9](CURVES.md).** Use the same simple odd path and total clock bound. In this extension the cardinality of the chosen sets replaces the bound on their span. The gap words can grow with $N$. The same respective arithmetic assumptions apply.

Fix an integer $M\ge2$. Delete $o_C(N)$ **individual dates** from consideration. For some $\theta,\eta>0$ depending only on $C,M$, take any two weighted windows with at most $M$ selected dates each, all selected dates surviving. Require for each window
$$
                A_{i_0,i_{m-1}}\le\theta\log x_{i_0}.            \tag{1}
$$
The clock on the left includes every intervening gap, also across deleted dates. Use either of the following assumptions on the coefficients.

* As in PC8, there are at least two different nonzero residues modulo $k$ in each window, with zero terms dropped.
* As in PC9, there are at least three selected dates in each window. All selected coefficients are nonzero modulo $k$, with arbitrary repetitions.

Then
$$
      \Delta((I,c),(J,d))
              \ge\eta\max(\log x_{i_0},\log x_{j_0})
$$
unless the relative indices, accumulated clocks and coefficients match and all corresponding states are proportional by a common factor. In particular the exception requires identical weighted windows if the two words between the **first two selected dates** agree, regardless of all subsequent words.

## 1. Uniformity as the gaps increase

Use precisely the deletions of the first date, all states below $\sqrt N$, and the individual radical exceptions of PC8 §1 with a threshold tending slowly to zero. Suppose no fixed $\theta,\eta$ work. Taking both parameters tending to zero produces a sequence of violations with $N\to\infty$. On this sequence each total intervening clock is $o(\log X)$, for the respective start $X$. The number of intervening steps is no larger than the clock.

All the estimates of PC8 §§1–2 continue to hold for the selected states. Indeed $\log x_{i_t}=\log X+o(\log X)$ and the logarithmic heights of $3^{s_t}2^{-A_{s_t}}$ and $\rho_{s_t}$ are $O(1+A_{s_t})$ by the positive carry bound. Pair gcd logs are bounded by a constant times the total clock. The number of selected states stays bounded. Thus the two transfer ratios of PC8, or the single ratio of PC9, still have log height $o(\max(\log X,\log Y))$.

The rest of PC8 uses only polynomial degrees bounded in terms of $M$, these height estimates and the distinct orders $v_3(\rho_s)=-s$ for $s>0$. The moving-parameter argument in PC9 uses only the fixed numbers of roots after passing to a subsequence, the same small heights and the properties of the specialized root lists proved there for arbitrary finite words. Both arguments therefore give all the asserted exceptions, a contradiction. Once proportionality holds, a common first word forces the proportionality factor to be one by its positive carry.

## 2. Counting products on arbitrary marked sets

Suppose at least $\delta N$ marked states have log height at least $H$, with $H\to\infty$. We can always take $H=\tfrac12\log N$ after slightly reducing the density. Put $L=\min(H,N)$. Fix a number of factors $2\le m\le M$. Under PC8 we obtain at least
$$
      \gg_{C,\delta,m,M} N L^{m-2}
                    \big((k-1)^m-(k-1)\big)
$$
different classes of weighted products on the marks for every $k\ge3$. Under PC9, for $m\ge3$ the lower bound is
$$
      \gg_{C,\delta,m,M} N L^{m-2}(k-1)^m
                 \qquad(k\ge2).                                \tag{2}
$$
In both cases one can insist on pairwise distance at least $\eta H$.

Indeed take the surviving marks above the height cutoff and partition the cumulative clock into half-open intervals of length $L'=\min(1,\theta)L$. There are $O_C(N/L')$ intervals, so those containing at least $c L'$ marks account for $\gg_\delta N$ marks if $c=c(C,\delta)>0$ is small enough. In each such interval pair successive marks disjointly in its first half **by rank among the marks**, reserving its later half. There are $\gg_\delta N$ pairs and the sum of their intervening clocks is at most $CN$. Extract a common bounded first word on $\gg_{C,\delta}N$ of the pairs. For each such pair choose $m-2$ additional marks from the reserved half in its interval. Every window meets (1), and the common first word removes every exception except literal equality. This proves the counts.

If in addition $H\ge N^\alpha$ for fixed $\alpha>0$ and **the entire path** has log heights at least $\beta$ times its largest log height for fixed $\beta>0$, both counts gain a further factor $L$, with constants now also depending on $\alpha,\beta$. Shrink $\theta$ if needed and make the additional deletions of [PC11](LOCAL.md). In an exceptional match the rational factor is the ratio of the first positive shifts, so its height is at most a constant times $\theta\max(\log X,\log Y)$, using the explicit carry bound. By PC11 two different starts cannot meet that condition. Thus count all $m$-subsets in the retained intervals without imposing a first word. The same argument works if the lower height condition holds only on the temporal hull of the tested marks.

## 3. Why the proportional alternative appears

The odd path
$$
                 245,\ 23,\ 35,\ 53,\ 5
$$
has gap list $5,1,1,5$. The windows $(245,35)$ and $(35,5)$ give exactly the same ratio, 7, with equal total clocks. Their relative time indices are $0,2$ in each case. This finite example illustrates the algebraic alternatives for a single path. It does not address the size of asymptotic deletion sets.

There are also **two-path** examples with arbitrarily many matched factors. The words $(3,1,3)$ and $(4,2,1)$ have the same length and clock, with carries
$$
     9+3\cdot 2^3+2^4=7^2,\qquad
     9+3\cdot 2^4+2^6=11^2.
$$
Given $b\ge1$, choose $D_0$ positive so that the recurrence
$$
                D_{j+1}=(27D_j+1)/128
$$
runs for $b$ steps in positive odd integers. It suffices to impose
$$
      27^b D_0+\sum_{j=0}^{b-1}27^{b-1-j}128^j
                                   \equiv128^b\pmod{2^{7b+1}},
$$
a single invertible congruence in $D_0$. The endpoint condition implies all preceding integrality and oddness by reducing modulo $128$ and then dividing successively. One can take arbitrarily large positive lifts.

Launch the two paths at $7^2D_0$ and $11^2D_0$. The displayed words repeat $b$ times on the respective paths, with every third state $7^2D_j$ and $11^2D_j$. To check exact gaps, start at the odd endpoint of each block and invert the odd-step formulas. Equivalently reducing the three-step integer identity at successively higher powers of two forces precisely the listed gaps, since the final quotient is odd. Each finite path can be made simple by choosing a sufficiently large lift. Between any two different fixed dates the ratio of linear coefficients in $D_0$ is $3^u2^{-v}$ for positive $u,v$, hence different from one.

The selected states match modulo squares point by point, with fixed nontrivial proportionality $(11/7)^2$. These examples across two paths do not give such a family on one path. The accompanying [integer checks](check_windows.py) verify the finite example, enumerate equal-length, equal-clock word pairs until the first different carries of common square class, and check the construction through selected repetition counts.

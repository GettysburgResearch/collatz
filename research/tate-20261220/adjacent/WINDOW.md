# A finite-budget converse and control of rare landing pairs

**PROPOSED, source-qualified.** The limiting input is the *two-address* total variation law [PR 239, LAW (2)][law] with its hypotheses. The binary arguments are in [Ties](TIES.md). The count of classes is motivated by [PR 239, Dominance §4][dom]. Here a bound for the number of classes alone would not control the multiplicity of adjacent disagreements. Section 3 handles this issue.

## 1. Result

Use the rational grid, S, X and $M_n(b)$ of [Rotation](ROTATION.md). The landing measure is $\pi_*$. Write
$$
 Y(u,l)=S^n(X(u)+2l),\quad
 K_n(A)=\frac14\sum_{l=0}^3
   \Pr\{(Y(u,l),Y(u,l+1))\in A\}.
$$
For **any** sequence $A_n$ of symmetric sets of unequal positive odd pairs,
$$
 \boxed{\displaystyle \limsup_n\sqrt n\,K_n(A_n)
           \ \le\ C\sqrt{\limsup_n(\pi_*\otimes\pi_*)(A_n)} .}       \tag{1}
$$
Here and below C denotes an absolute upper constant, not necessarily the same at different occurrences. In particular $\sqrt n$ times the off-diagonal adjacent landing measures are tight. Ordinary unscaled tightness alone would be insufficient.

Apply (1) with $A_n$ the pairs not meeting by $b_n$ odd steps on each side, including date zero. For **any** deterministic budgets tending to infinity, however slowly, the right hand mass tends to $B=1-\sum_C w_C^2$ by dominated convergence. Hence
$$
 \frac{B}{2\sqrt{2\pi}}\le \liminf_n\sqrt n\,M_n(b_n)
 \le\limsup_n\sqrt n\,M_n(b_n)\le C\sqrt B .                       \tag{2}
$$
The lower bound is [Rotation (1)](ROTATION.md). In particular full positive Collatz is equivalent to $\liminf_n\sqrt n\,M_n(n)=0$, and also to the full limit being zero. This handles the cost of late mergers without assuming any rate for convergence of an ordinary successful orbit. The estimate excluding positive B is **open**.

## 2. Aligning the columns

Use integer columns $i\ge0$ with unit $2^i u$ and the five rows $l=0,\ldots,4$. At common date t run **$t+i$ shortcut steps** from $X(2^i u)+2l$, recording the actual state and its total number of odd departures, called its grade. Equality of both is fusion; it persists. If $t+i\le n$ for all columns in use, fusion implies equality of their integer landings, since at most n odd departures have been made. If the last departure just occurred, continue through its final halvings.

For columns through $R=O(\sqrt n)$ and dates through $N+R$ where $N=\lfloor n/2\rfloor$, the corresponding fusion process can be analyzed on the following common binary tape to exponentially small error in total variation. Draw a uniform real $z\in(0,2)$ and independent fair binary digits after a forced first one in the units position. Write the latter odd tape as $\xi$. For $i\ge1$ let $B_i$ be the odd integer for which $0<2^iz-B_i<2$, ignoring null endpoints. Set $B_0=0$. Use the starting tapes $2^i\xi-B_i+2l$, with real shadows $2^iz-B_i+2l$. The shadows follow the same sampled affine branches. They stay positive.

Indeed partition $(0,2)$ by the breakpoints of all the $B_i$. On a piece the exact grid has $X(2^i u)=2^i X(u)-B_i$. For each odd binary class through m bits the numerator count on that piece is its length times $3^n(2/3)2^{-m}$ up to $O(1)$ by excluding multiples of three. Multiplying by the odd inverse of $3^n$ merely permutes odd classes. The accumulated probability error is $O(2^{R+m}/3^n)$, exponentially small for $m=N+R+O(1)$. The first i steps in column i only read the offset modulo $2^i$. The state then equals $3^q\xi+c$ with integer c, by running the same i steps on the integer offset. After one more step every arm is a chart as in Ties with a common fresh tape. Fusion and grade events up to the cut are determined by the bits exposed because the common linear terms cancel at equal grades. We do **not** read the terminal landings from independent tapes.

Marginally the first i bits at column i are uniform subject to oddness, from the uniform odd possibilities for $B_i$ modulo $2^i$. The higher bits follow by the tape and the same piece-count comparison, or just by the uniform unit marginal on the grid for every fixed column. More explicitly $B_i$ runs from $-1$ to $2^{i+1}-1$ in steps of two with half weights at the endpoints, which agree modulo $2^{i+1}$. Thus the entire marginal is fair after its initial one. At common date one, the grade gap from column zero to column i has mean $i/2$ and law $\operatorname{Bin}(i,1/2)$. At any fixed date the real shadow of each arm has uniformly bounded square-root expectation, by starting below 10 and using marginal fairness after its first step and the contraction in Ties. This comparison with an upper start of 10 does not require independence of the shadow and its early parities. At equal common date the normalized displacement V for any pair is at most the sum of the two shadows.

## 3. Two separated row disagreements

For one fixed $l\in\{0,1,2,3\}$ let $E_i$ be the event that rows $l,l+1$ of column i have their landing pair in $A_n$. They cannot have fused by N. There is a summable sequence $a_j$ independent of the sets such that
$$
             \limsup_n\sqrt n\,\Pr(E_0\cap E_j)\le a_j
                          \qquad (j=1,2,\ldots).                    \tag{3}
$$
The order here is important: j is fixed during the n limit. It suffices to use the larger event of both pairs being unfused at N on the tape. In that model, by [Ties §4](TIES.md), three or more distinct classes among the four arms at $\lfloor N/2\rfloor$ cost $o_j(1/\sqrt N)$. Indeed after the alignment step there are only finitely many charts at each fixed j.

Take j large and $L=\lfloor j^{3/2}\rfloor$. We record three estimates for the prefix through L, with constants uniform in j.

1. Through j **own** steps, survival of the two within-column pairs costs $O(1/j)$ jointly. For one pair the first odd departure leaves displacement three and a fresh marginal tape with equal grades. Use [Ties (1)](TIES.md). The first j bits of column j depend only on $B_j$ and those of column zero only on $\xi$, hence these two early tests are independent. Survival at **common** date j implies both tests.
2. At common date j the gap inside column zero is at most $C\sqrt j\log j$ except with probability $O_A(j^{-A})$ for every fixed A by the two marginal binomial tails. Its shadows are at most $j^{100}$ except with probability $O(j^{-50})$. Condition now on the prefix through common j, including the real piece. By the first bound in Ties, the conditional probability that the column-zero pair stays unfused to L is $O(j^{-1/4}\log j)$ on these good prefixes. Thus joint survival to L costs $O(j^{-5/4}\log j)$.
3. At L all column-zero grades are strictly below all column-j grades except with probability $O(\exp(-c\sqrt j))$, since their marginal centers differ by $j/2$. The four shadows are at most $j^{100}$ with exception $O(j^{-50})$. Exceptional prefixes in this step cost only $O(j^{-40}/\sqrt N)$ for joint survival to N. Indeed even on those prefixes the grade gaps and logs of one plus the shadows are deterministically $O(L+j)$ and we can use the first bound in Ties for a single pair at L. Here N may be taken arbitrarily large compared to L.

On the remaining prefixes both pairs survive to L and their grades are strictly ordered across the columns. If only two classes remain at $\lfloor N/2\rfloor$ and both pairs survive to N, each column occupies both classes. Select one arm from column zero in the higher class and one from column j in the lower class, breaking a grade tie arbitrarily between distinct classes. The selected arms are still unfused at N: otherwise the two classes would have fused and neither original pair could have survived. The two selected grades must have tied between L and $\lfloor N/2\rfloor$, as their difference moves by at most one.

Take the union over the four possible cross pairs. From L, at the first such grade tie use the displacement moment and then the uniform fusion bound in Ties. The conditional probability of this tie by $\lfloor N/2\rfloor$ followed by nonfusion to N is at most
$$
             C\big(1+\sqrt{\log(2+V_L)}\big)/\sqrt N
                         \ll\sqrt{\log j}/\sqrt N .
$$
This uses Jensen on the displacement at the tie and a restart at that prefix. No conditioning on future survival or order is imposed. Multiplying by step 2 proves (3) with $a_j=Cj^{-5/4}(1+\log j)^{3/2}$, enlarging C at finitely many j. This extra tie cost is needed for summability.

## 4. One short window

Fix a large integer r for now. Include all five rows of columns 0 through r and let $C_r$ count classes at N. The following comparison concerns only the prefix:
$$
 \limsup_n\sqrt n\,\mathbb E\left[C_r-1-
    \mathbf1_{\text{row zero at columns 0 and r unfused at N}}\right]=o(r)
                           \quad(r\to\infty).                     \tag{4}
$$
The quantity inside the expectation is nonnegative. To prove this, use the tape and first run to common $m=\lfloor r^{2/3}\rfloor$. At that time the expected grade range is at most $r/2+O(\sqrt{r\log(2r)})$ by the marginal binomial bounds. The expected class count there is $O(1+r/\sqrt m)$: join consecutive rows within each column and consecutive columns at row zero. Each link is unfused with probability $O(1/\sqrt m)$ by Ties, applied in the chart beginning at the left endpoint's own column, using the fixed offset 0 or 1 in column index. Equivalently, on the actual grid use invariance of u under multiplication by two and discard extra common dates, then pass to the tape for fixed r.

Order the classes by grade at m. The final class count minus one is at most the number of consecutive pairs in this list still unfused at N. Apply the last bound of Ties (1) conditionally for each fixed prefix. The main terms sum to $\kappa$ times the grade range in the $\sqrt N$ normalization. The expected sum of the error terms is $o(r)$: on the event all shadows are at most $r^{100}$ it is bounded by $O((1+r/\sqrt m)\sqrt{\log r})$. On the complement use the deterministic $O(\sqrt{m+r})$ bound per link and the union bound on shadows. The extreme pair alone has scaled liminf at least $\kappa r/2$ by the grade hitting bound and its mean gap at date one. This proves (4), converting from $\sqrt N$ to $\sqrt n$ by a bounded factor.

Put $P_n(r)=\Pr\{(Y(u,0),Y(2^r u,0))\in A_n\}$. Whenever the excess in (4) is zero, either everybody has fused or there are two classes represented by the two extremes. In the latter case any bad row pair has the very same unordered landing pair as the extremes. Thus
$$
       \limsup_n\sqrt n\left[\Pr\left(\bigcup_{i<r}E_i\right)-P_n(r)\right]
                              \le o(r).                            \tag{5}
$$

## 5. From a short rotation to a diffusive one

Let $c>0$ be fixed, $m=\lfloor c\sqrt n/r\rfloor$, $R=mr$. Use row zero at columns $0,r,\ldots,R$, at common N. For each link, count its nonfusion and separately its bad landing event. Delete fused links. If exactly one link remains, its two classes represent the extremes. A path of two or more unfused links can have all links bad and the extremes unfused but good. We therefore use a factor two on the excess. More precisely, writing F for the number of unfused links and I for the extreme nonfusion indicator, use
$$
          \#\{\text{bad links}\}\le\mathbf1_{\text{bad extremes}}+2(F-I).
$$
For $F\ge2$ this holds since $F\le2(F-1)$. This argument does not require any order preservation.

Each bad link has probability $P_n(r)$ exactly. Each nonfusion probability is at most that for the first link, by stationarity of the addresses and discarding extra common dates. For that link the scaled limsup, with factor $\sqrt n$, is at most $\sqrt{2}\kappa r/2+O(1)$ by Ties (1), since the initial aligned mean gap is $r/2$ and the shadow cost has bounded expectation. The extreme nonfusion probability has liminf at least $\operatorname{erf}(c/\sqrt2)$ by the grade-only limit in Ties, since its gap at common date one divided by $\sqrt N$ tends in probability to $c/\sqrt2$. Write $b=\limsup_n(\pi_*\otimes\pi_*)(A_n)$. The full landing law [LAW (2)][law] gives
$\limsup P_n(R)\le b\operatorname{erf}(c/\sqrt8)$ in total variation, since the diagonal contributes zero.

Take expectations, divide by m and use $\sqrt n/(mr)\to1/c$. We obtain
$$
 \limsup_n\frac{\sqrt n}{r}P_n(r)
 \le b\,\frac{\operatorname{erf}(c/\sqrt8)}{c}
      +2\left(\frac{\kappa}{\sqrt2}
       -\frac{\operatorname{erf}(c/\sqrt2)}{c}\right)+O(1/r).
$$
Let c decrease to zero. The parenthesis vanishes, leaving $b/\sqrt{2\pi}+O(1/r)$. In particular if only marginal tightness is available, for sets requiring one landing to leave a growing finite set the first term can instead be bounded by twice the marginal tail divided by c before c decreases.

## 6. Accounting for the number of bad links

The events $E_i$ are stationary in the column index before any conditioning. Let $Z=\sum_{i<r}\mathbf1_{E_i}$. For fixed r,
$$
 \limsup_n\sqrt n\,\mathbb E Z^2\le Cr
$$
by (3) and the one-link upper bound in [Rotation](ROTATION.md), or directly Ties. The constant is independent of r. From (5) and §5, $\limsup_n\sqrt n\Pr(Z>0)\le rb/\sqrt{2\pi}+o(r)$. By Cauchy–Schwarz,
$$
        r^2\Pr(E_0)^2=(\mathbb E Z)^2\le\Pr(Z>0)\mathbb E Z^2 .
$$
Multiply by n, take limsup, then send r to infinity. This proves (1) separately for each of the four starting rows, hence for their average. No limit over growing numbers of angular inputs from LAW has been used. In particular an unspecified $o(1)$ in that source was never multiplied by $\sqrt n$ at a single adjacent pair.

[law]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/LAW.md
[dom]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/grid/DOMINANCE.md

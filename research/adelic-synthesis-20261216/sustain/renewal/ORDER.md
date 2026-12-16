# Ordered first-arrival symbols at a growing cutoff

**PROPOSED, conditional on [Meeting](../dual/MEETING.md), [Prefix](PREFIX.md) and the affine pair bound in [Two groups (2)](../dual/TWOGROUP.md).** This is a three-point extension of a pair meeting probability. We use the calendar order and lower-grid bracketing of [Lean Assurance Lab 355 v1, C1356–C1357](https://rstation.ai/problems/collatz/papers/355). That work already treats comparable-size paths on a common clock, including conditional coalescing limits. Here the label is the actual first-arrival symbol at a growing height. The proof needs a one-coordinate comparison with each lower grid failure event. We give that step directly from the single-mask estimate. [Landing share](LANDINGSHARE.md) applies the order property to all fixed moments of a local statistic.

## 1. Order statement

Use $d=2-\log_2 3$, $B=2^b\to\infty$, $R\to\infty$, $X=B2^R$. Let x be uniform real on $[c_1X,c_2X)$ for fixed $0<c_1<c_2$. Write $L_B(y)$ for the first state at most B on the shortcut trajectory of a positive integer y, with one extra symbol for no arrival. At each integer k set
$$
    m(k)=\lfloor k/d\rfloor,\quad \nu(k)=2m(k)-k,\quad
    \lambda_k=3^{m(k)}2^{-\nu(k)}=2^{[k]_d},\qquad
    A_R(k)=L_B(\lfloor\lambda_k x\rfloor).
$$
The dependence on the common B and x is suppressed. For every fixed C, uniformly for $-C\sqrt R\le i\le j\le k\le C\sqrt R$,
$$
                \boxed{\quad
    \Pr(A_R(i)=A_R(k)\ne A_R(j))=o(1).\quad}                                 \tag{1}
$$
Thus on every fixed finite list, except with probability tending to zero, equal labels occupy consecutive blocks in index order. We do not assert simultaneous order on the whole growing interval.

We use [Additive (4)](ADDITIVE.md), the two-point formula from Meeting on a fixed-factor interval. It gives
$$
       \Pr(A_R(i)=A_R(k))
          =\operatorname{erfc}\!\left((k-i)\sqrt{d/(8R)}\right)+o(1).         \tag{2}
$$
Indeed use $y=\lambda_i x$, at rank $R+[i]_d$ above the cutoff, and ratio $\lambda_k/\lambda_i$. The changed rank differs from R by a bounded amount. Nonarrival has probability $o(1)$ in each marginal.

By taking subsequences, in proving (1) we can assume both initial gaps divided by $\sqrt R$ have limits. If either tends to zero, (2) already proves (1). In the other case both gaps are bounded below by a positive constant times $\sqrt R$.

## 2. Dates and order

We describe the common binary sampling used through a short part of the descent. An arm has starting value $\lfloor3^m2^{-\nu}x\rfloor$, starting date $\nu$ and starting grade m. At common date $t\ge\nu$ its grade and its position are
$$
       P(t)=m+p_{t-\nu},\qquad Z(t)=2P(t)-t ,
$$
with $p_l$ the odd count through l shortcuts from this arm. Each grade goes up by zero or one. An order reversal between two active arms must pass through equal grade.

Use any fixed finite collection of the original arms of §1. In §4 we also insert a fixed finite list of lower arms, with $m=q+m(l)$ and $\nu=2q+\nu(l)$ where $q=\lfloor R/100\rfloor$ and $|l|=O(\sqrt R)$. Thus they start at $\lfloor\lambda_l 2^{-dq} x\rfloor$. The minimum grade $m_*$ and minimum date $\nu_*$ belong to the same original arm for large R, by monotonicity of $m(k),\nu(k)$. Put $y=3^{m_*}2^{-\nu_*}x$. Its physical interval has length comparable to X. Reveal the fractional part of y and then the low binary digits of its integer part. At date t the number of digits revealed is $t-\nu_*$. With that prefix each active endpoint is an integer affine function of the unused quotient with slope $3^{P(t)-m_*}$. This holds at entry by taking the floor and persists under each shortcut by the parity rule. In particular each arm's future parities individually are fair bits when the unused quotient is Haar.

At each use below the total number of digits through the designated horizon is at most $b+R-cR$ for some fixed $c>0$. On the actual real interval their joint law with the fractional part has total variation error $O(2^{-cR})$ from that on complete binary periods, up to adjusting c. We can therefore prove statements about these prefixes with fresh binary Haar suffixes. Claims about future labels after the binary horizon use actual trajectories and equality of already merged paths.

The value on an active arm at date t is
$$
                           2^{-t}3^{P(t)}x+D_t .
$$
The correction includes the initial floor error multiplied by the current gain. At any one date within $O(R)$ dates of entry, $\mathbb E |D_t|\ll R+1$ in the binary experiment. Indeed the initial absolute error is at most one, the mean multiplicative factor at the next step is one given the past, and the additive increment is bounded by one. Thus with probability $1-o(1)$ all these corrections over a fixed list of arms and $O(R)$ dates are bounded by $R^5$. At gap g between the grades the higher value is $3^g$ times the lower plus an integer intercept, and the absolute intercept divided by $3^g$ is at most the sum of the two absolute corrections. These data are known at the date in question.

At a first equality of grades between any two arms after a specified comparison date, the chance of failing to merge in value and grade within the next $\lceil R^{1/4}\rceil$ steps is $o(1)$, when these steps fit in the binary horizon. This follows from Two groups (2) with $g=0$, testing the current correction bound and charging any failure of that test separately. It applies at first contact by the fresh suffix. A union bound covers a fixed number of such tests. The original arms have their initial order at $t_a=\lceil R^{2/3}\rceil$ with probability $1-o(1)$, since each has position equal to its starting index plus $o(\sqrt R)$ by the marginal binomial bound. Therefore at every later comparison date with the stated time allowance, either they keep their order or an inversion has size at most $2\lceil R^{1/4}\rceil$ in position. Indeed after a contact they merge within the allowance except on the charged event.

## 3. A cutoff large enough for the full binary experiment

First take $b\ge100R$. We can use the preceding experiment through common date $\lceil20R\rceil$. Besides B use $B^+=B2^{R^{3/4}}$. The event of common outer symbols at B is contained up to $o(1)$ probability in the same event at $B^+$. In fact equality at the higher cutoff implies equality at the lower one by determinism, and (2) gives the same limiting probabilities there since $R-R^{3/4}\sim R$.

With probability $1-o(1)$ all three first arrivals at $B^+$ occur on the common calendar at
$$
           2(R-R^{3/4})/d+O(\sqrt R\log R),
$$
and those at B at $2R/d+O(\sqrt R\log R)$. Indeed the marginal counts throughout this time are within $O(\sqrt R\log R)$ of half their elapsed times by the binomial tails. The additive corrections can be ignored in these bounds since $R^5=o(B)$ and all initial dates are $O(\sqrt R)$. Comparing the log multiplicative term to each threshold excludes an earlier crossing and forces one by the upper end of each indicated range.

Suppose the outer arrivals at $B^+$ coincide. The coefficients $2^{-t}3^{P(t)}$ at their two arrival dates must agree. Otherwise their difference is at least $2^{-20R-O(\sqrt R)}$ by a common denominator, since negative grades are bounded in magnitude by $O(\sqrt R)$. This is impossible with $x\gg B2^R$ and errors bounded by $R^5$. Unique factorization gives the same date and grade. By this date the middle arm must have made grade contact with an outer one, since it was between them at $t_a$. The contact estimate of §2 gives actual merger by at most $\lceil R^{1/4}\rceil$ dates later. All three paths are still above B then. Hence they have the same first state at most B. This proves (1) in this range.

## 4. One cut and a lower grid

For general b take $q=\lfloor R/100\rfloor$ and
$$
              r=R-dq,\quad x'=2^{-dq}x,\qquad
              t_*=2q+\lceil R^{2/3}\rceil .
$$
Suppose (1) holds at r for each fixed bound on the scaled indices, with source $x'$ and the same B. We prove it at R. Take a fixed large $K>C+2$ and a fixed small $\delta>0$. Use the lower arms in §2 with indices l given by a grid of mesh $\delta\sqrt R$ from $-K\sqrt R$ to $K\sqrt R$, rounded to integers and with the last interval shortened. Omit a repeated last endpoint. Use the binary experiment through
$$
                 t_f=t_*+\lfloor R/16\rfloor+2\lceil R^{1/4}\rceil .
$$
This uses less than $R/4$ digits for large R. Every actual arm stays above B through these dates by the deterministic lower bound $Tz\ge z/2$.

For one original arm with initial index h let
$$
             t'=2q-\lceil R^{9/10}\rceil,\qquad
             U_h=h+2p_{t'}-t'.
$$
Here $t'$ is an elapsed time from its entry. With probability $1-o(1)$ its position at $t_*$ differs from $U_h$ by at most $R^{0.48}$. The extra centered increments are on a stretch of length $O(R^{9/10})$. The lower arms at $t_*$ likewise have positions within $R^{0.48}$ of their indices, by binomial tails. The probability any of the three $U_h$ lies within $4R^{0.49}$ of a grid endpoint is $o(1)$ by the maximum binomial mass and the fixed list size. The total probability of lying outside the grid is $O(\exp(-c(K-C)^2))+o(1)$. On the remaining good histories each original position is strictly bracketed at $t_*$ by its selected lower endpoints, and the three selected intervals are in nondecreasing order by §2.

For a grid interval I write $E_I$ for failure of its two lower arms to have merged in grade and value by $t_*+\lfloor R/16\rfloor$. Their grade gap at $t_*$ is at most $\delta\sqrt R+O(R^{0.48})$ on the good histories. Two groups (2) applied at that date gives
$$
                              \Pr(E_I)\ll\delta+o(1).                           \tag{3}
$$
We need this estimate on the **selected** interval. We claim for every fixed I and each original arm that
$$
       \Pr(U_h\in I,\ E_I)
            =\Pr(h+2\,\operatorname{Bin}(t',1/2)-t'\in I)\Pr(E_I)+o(1).
                                                                                \tag{4}
$$

Indeed let $W=2^{dq-R^{4/5}}$. The test $E_I$ is a function of the two lower integer starts. Translating x by at most W changes it only where one of the floors $\lfloor\lambda_l2^{-dq}x\rfloor$ changes, a set of relative measure $O(2^{-R^{4/5}})$ up to end cells. Thus in the left side of (4) one can average the indicator of $U_h\in I$ over these x translations at cost $o(1)$, moving the integration interval back at cost $O(W/X)$. In the coordinate $\lambda_h x$ this is convolution $K_{\lambda_h W}$ applied to a count test of duration $t'$.

To check this convolution, for every count p with $|p-t'/2|\le(t')^{2/3}$ put $G=3^p2^{-t'}$. Then
$$
             \log_2(G\lambda_h W)\ge c R^{9/10}
$$
for large R. The fixed-time proof [Prefix (7)–(10)](PREFIX.md) gives $L^1$ error smaller than every power of $1/R$ from the corresponding binomial mass, on a period of $2^{t'}$. Explicitly (8) there uses only $p/t'\le0.55$, and (9) needs only $p\asymp t'\asymp R$. Take trit precision $\lfloor R^{1/2}\rfloor$ in (10). The rounding and displacement errors are then exponentially small in a power of R. The interval in $\lambda_h x$ contains exponentially many periods. Sum over the central counts, treating the remaining tails by their binomial mass. This proves (4).

Summing (4) over the grid intervals and using (3) costs $O(\delta)+o(1)$ per original arm, since the binomial weights sum to at most one. If its two selected grid arms merge, the original path strictly between them at $t_*$ must contact at least one in grade by their merger. By §2 applied after $t_*$ it joins that path in actual value and grade by $t_f$, except on an event of probability $o(1)$ for the fixed grid. Thus its first-arrival label equals that of the left grid endpoint. No conditioning on a label is used in (4).

By hypothesis (1) holds on all triples of this fixed grid at rank r, up to total $o(1)$ by a finite union. Since the selected endpoints are in nondecreasing order, a violation at R now costs at most
$$
                        O(\exp(-c(K-C)^2))+O(\delta)+o(1).
$$
First take R large at fixed K and $\delta$, then increase K and decrease $\delta$. This proves the one-cut implication.

## 5. Completing the order argument

Put $\eta=1-d/200<1$. For large R the next rank $r\le\eta R$. Starting with §3 and applying §4 inductively, (1) holds whenever $b\ge100\eta^k R$ for any fixed nonnegative integer k. In particular it holds for $b\ge cR$ at each fixed $c>0$. Each step applies at all fixed bounds on the scaled indices, so any finite lower grid is allowed.

For arbitrary $b\to\infty$, first use $B'=B2^{\epsilon R}$ with $0<\epsilon<1/2$ fixed. Its available rank is $(1-\epsilon)R$ and the order result applies. Equality at $B'$ implies equality at B, including the common symbol for failure. Thus a violation of order at B requires either a violation at $B'$ or outer equality at B without outer equality at $B'$. The second probability is $O_C(\epsilon)+o(1)$ by (2) and smoothness of the kernel at bounded scaled separations. Send $\epsilon$ to zero to conclude (1).

This establishes order for a fixed number of observations at growing cutoffs. Equality of **colors** assigned to distinct arrival symbols need not have this order property.

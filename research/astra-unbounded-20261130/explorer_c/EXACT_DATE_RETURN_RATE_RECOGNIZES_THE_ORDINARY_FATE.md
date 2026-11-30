# The exact-date conditional Schur return rate recognizes each ordinary fate

For an ordinary positive \(w\) and raw date \(N\), let \(p_w(N)\) be the fraction of residues \(u\bmod2^N\) on which the three true words from \(u,w-u,w\) have the same grade and the first two endpoint states sum to the third. Integer representatives \(0\le u<2^N\) may be used, with the possibly signed complementary representative \(w-u\). At grade equality the endpoint sum test depends only on the finite words. Equivalently this is Haar probability with one free binary summand at the *prescribed* total \(w\).

* If \(w\) reaches one, then \(p_w(N)\ge \exp(-C_w\sqrt N)\) at **every sufficiently large specified date** \(N\).
* If \(w\) misses one, then \(p_w(N)\le \exp(-c N)\) for all sufficiently large \(N\), with absolute \(c>0\) and a \(w\)-dependent onset.

Thus \(w\) reaches one if and only if \(\liminf_N p_w(N)^{1/N}=1\), or equivalently \(\limsup_N p_w(N)^{1/N}=1\). This is stronger than an almost-everywhere result on binary totals and is an exact finite-word pressure criterion at each positive integer. The direction needed for full convergence is subexponential return cost on every positive ordinary total. No such uniform lower bound is inferred from the [two-independent-summand recurrence](RECURRENT_EXACT_ADDITION_ON_TWO_HAAR_STARTS.md).

## Repair after a typical prefix on a convergent total

Suppose \(w\) reaches one. After a fixed transient its true state alternates between 1 and 2, with total grade \(j/2+O_w(1)\) at date \(j\). Conditional on the fixed total, both free arms \(u,w-u\) are separately Haar. Each has binomial \((t,1/2)\) grade through \(t\), and its ordinary nonnegative forward intercept \(e=C/2^t\) has a uniformly bounded \(p\)-th moment for some small \(p>0\). The latter follows by iterating the one-arm drift in the planar recurrence proof; each arm's native bits are fair. By the variance bound and Markov's inequality, on a fraction at least \(1/2\) of all large-\(t\) prefixes, both grades differ from the true total-arm grade by at most \(A_w\sqrt t\) and both intercepts are bounded by a fixed constant. A union bound suffices for these four estimates.

After any one of these good prefixes the two-arm affine-sum chart still has an odd-unit coefficient which is a power of three after choosing an orientation. Therefore the [eleven-tick grade table](INDEPENDENT_OPPOSITE_GRADE_CALENDARS.md) independently programs both new grades in \(\{4,5,6,7\}\). Over successive pairs of such blocks program each arm's 22-tick grade in \(\{8,\ldots,14\}\) independently. The third, ordinary arm advances by exactly eleven in those 22 ticks. If a free arm is ahead by \(d\) at a block start, prescribe \(11-\max(-3,\min(3,d))\) new odds. This attains a tie of all three total grades after \(O_w(\sqrt t)\) raw ticks, and maintains any already attained tie until both are ready.

The two free endpoint states then have ordinary positive sum
\[
              M=3^g2^{-j} w+e_1+e_2
\]
at the common grade \(g\) and date \(j\). It is an integer by substitution of integer representatives; it is positive by the displayed formula. The homogeneous first term is at most \(T^j(w)\le2\). During the bounded multiple of \(\sqrt t\) programmed ticks each forward intercept grows by at most a multiplicative \(3/2\) and additive \(1/2\) per tick. Consequently \(\log(2+M)=O_w(\sqrt t)\), uniformly over the selected prefixes.

Now require both free arms on every next eleven-tick block to have exactly the third arm's own new grade, which is either five or six. All totals remain tied. By the same table at least one such split is available at each block. The new positive integer sum obeys
\[
          M'\le (729/2048)M + 2\big((3/2)^6-1\big)<0.356M+21 .
\]
Indeed for six or fewer odd dates the largest possible forward intercept arises from the last six odd dates. Iteration takes at most \(O(\log(2+M))\) more ticks to attain \(1\le M\le65\).

## Bounded carry reset and exact-date padding

At a fixed even duration ten with both grades five, define a directed edge \(M\to M'\) when \(2^{10}M'=3^5M+C_1+C_2\) for two actual five-odd carries. Every such edge is realized by selecting the two words on the current binary sum chart. The [exact finite replay](check_fixed_sum_cycle_repair.py) verifies that in the graph restricted to \(1,\ldots,65\), every vertex has a path to 1 and a path to 2. Follow the path to the third arm's present state; that state stays the same after each even duration with five odd departures, so at the end we have exact additive identity as well as equal grades. This costs a fixed bounded number of ticks.

From a true standard sum 2, exact addition and matched grades admit a two-tick, grade-one loop back to 2, and a one-tick common-even transition to 1. For a matched sum 1 there is an eleven-tick, grade-six transition to 2. These three facts are verified by the same carry formula. Thus every desired additional duration of at least eleven can be filled, preserving the correct actual phase and the eventual equal grades.

In total every good prefix of length \(t\) has some completion to a matched standard sum in at most \(A'_w\sqrt t\) extra ticks. Given the target clock \(N\), start the argument at \(t=\lfloor N-B_w\sqrt N\rfloor\) with \(B_w>A'_w+12\). All sufficiently large \(N\) leave at least eleven ticks for the exact padding. Each such \(t\)-prefix supplies at least one residue modulo \(2^N\) and distinct prefixes give disjoint completions. Hence \(p_w(N)\ge \tfrac12\,2^{-(N-t)}\), as claimed.

## A nonstandard ordinary total

If \(w\) misses one, its odd inputs are at least three and its positive states are at least one. Thus \(Q_N(w)\ge(\log2/\log(10/3))N-O_w(1)\), with coefficient greater than \(1/2\). The Haar first arm has exactly binomial \((N,1/2)\) grade. Its equality to this particular true grade has probability at most \(e^{-cN}\) for all sufficiently large \(N\), by the elementary exponential-moment bound for a binomial variable. This proves the second direction and the stated fate recognition. The result concerns a conditional finite-word count; it does not determine which side occurs for every ordinary \(w\).

## An ordinary carry representation count

Let \(\mathcal C_{N,g}\) be the set of ordinary carries \(\sum_{i=1}^g3^{g-i}2^{d_i}\) of length-\(N\) words of grade \(g\), and let \(C_w\) be the carry of the *actual* word of \(w\), \(g=Q_N(w)\). There is an exact formula
\[
        2^N p_w(N)=\#\{(A,B)\in\mathcal C_{N,g}^2:A+B=C_w\}.
\]
The carries at fixed grade distinguish the words even modulo \(2^N\): the initial residue is \(-3^{-g}A\bmod2^N\), and the native length-\(N\) word is unique on that residue. Every displayed additive decomposition therefore selects the two unique true input classes, whose sum is \(w\bmod2^N\). Equality of grades and the *ordinary* carry identity give exact additivity of the endpoints. Conversely every counted return gives that identity by cancellation of the homogeneous terms. The theorem consequently identifies the exponential growth rate of this entirely finite exact representation count along each ordinary source.

For Haar-almost every **binary** total \(w\), the same test has \(\limsup_N p_w(N)^{1/N}=1\). Indeed the independent-plane recurrence and Fubini give infinitely many exact returns on almost every conditional split, so the conditional expected count \(\sum_N p_w(N)\) is infinite. An upper exponential rate below one would make it finite. This obtains the generic pressure statement in the same normalization as the individual ordinary criterion. Its restriction to all positive ordinary totals is the unresolved step.

There is a one-clock ordinary sufficient condition. Fix \(D>(\log2-\tfrac12\log(10/3))^{-1}\), about 10.97, and take \(N=\lfloor D\log X\rfloor\). Uniformly for bad \(w\in[X,2X]\), the displayed grade bound exceeds \(N(1/2+c_D)\) at all large \(X\), so \(p_w(N)\le e^{-c_D' N}\). A density-one lower bound \(p_w(N)\ge e^{-o(N)}\) at this single date on each large ordinary octave would exclude all nonstandard components: if one exists, visiting a ternary-unit vertex on it has positive lower ordinary octave density. This last density input is, for example, the integer-parameter case \(a=1\), fixed target, of [PR225's ordinary progression floor](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md). The direct comparison of uniform ordinary residues to Haar in the planar theorem only reaches \(2^N=o(X)\).

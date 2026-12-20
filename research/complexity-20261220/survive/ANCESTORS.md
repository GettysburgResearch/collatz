# Least ancestors with prescribed leading and future words

**PROPOSED.** Use the notation and estimates of [Survival](SURVIVAL.md). This proves its (1) for $A(t;t-k)$, with no deadline on incoming clocks. Section 6 also gives relative accuracy for **each** pair of leading and future words, retaining the coarse record and the low trits in sum norm. The arithmetic input is the Subspace Theorem used in Phase and Survival. The proof of (1) below does not depend on a prior asymptotic for $|A_t|$.

The argument builds on PR 252 at **38e099e37705d8034fb46dd2f848aefb5ed1349e**, especially [Log §3](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/LOG.md), [Sandwich §§4–6](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/SANDWICH.md) and [Flip §5](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/FLIP.md). The new difficulty is to bound **all** errors on a label of exponentially small relative mass. For the more distant comparisons we need to certify early fusion, including time spent at slope one with nonzero translation.

## 1. Accuracy and the deadline

Fix $D>0$, and prescribe any length-$b$ leading word $l_*$ and length-$s$ future parity word $f_*$ with $b+s\le\delta t$. Let $\mathcal B$ be the event $L_b=l_*, F_s=f_*$. We may decrease $\delta>0$ finitely many times, independently of $D$. A negligible set means $O_D(2^{-b-s}t^{-D}M_t)$ launches with this label, uniformly including $b=s=0$. Work on positive words $w$ of length $t$ with ordinary launches $x<2^t$ and $Y=T^t x$. The cost of $x<2^{0.85t}$ or the discrepancy with $G_t$ is negligible by Survival. For any given $Y$ there are $O(t^2)$ positive words producing it, since the total count $q$ has at most $t+1$ choices and $x=2^{-S(w)}Y-R(w)$ with $0\le R(w)\le t$.

We will repeatedly use the following transfer. Under $\Pr_p$ a bad event of probability $O_D(t^{-D-4})$ visible after hiding the mixed orientations of **any one fixed interior band of positive relative length** costs negligibly many launches. Use Survival (5) with the specified $\mathcal B$, then (3) and positivity. The band can differ from event to event. This also works with product restrictions as in Phase. For a bad event of probability $O(e^{-ct})$ we can instead decrease $\delta$ and pay for the label directly. No visibility is needed in that case.

Take $B=\lceil C_B\log_2 t\rceil$ with $C_B$ sufficiently large depending on $D$. Compare first against arrivals at $Y$ through time $t+B$. There is a subtlety here. A prescribed future tape might itself force long survival. We use two different cutoffs.

Set $J_*=B+25(b+s)$. Remove launches staying at least $x/2$ through time $t+J_*$. Using Survival (7) with leading length $J_*$ at this later horizon, the cost is
$$
                O(2^{-(1-H)J_*}M_t),
$$
negligible even up to any needed fixed polynomial factors by choosing $C_B$ large, since $25(1-H)>1$. Decrease $\delta$ enough for this application.

If a smaller launch reaches $Y$ but all such arrivals miss the deadline $t+B$, take the last $m<x$ on such a path before $Y$. The remaining length $j$ exceeds $t+B$, and $m\ge x/2$ as $T(m)\le2m$. Its path stays at least $x$ from the first step through $j$. For $j>t+J_*$ this $m$ too is counted by the same half-height estimate. Its first strict drop below $m$ occurs after $j$ and by $j+J_*$, by following the common path from $Y$. Hence $m$ permits at most $J_*$ choices of $j$, thus of $Y$. Including the $O(t^2)$ endpoint multiplicity still gives a negligible cost.

For $t+B<j\le t+J_*$ use the label. We have $m\in G_j$ and its word $v$ is positive by Survival §2, since $m\ge x/2\ge 2^{0.8j}$ for small enough $\delta$ and large $t$. For each choice of the two counts,
$$
                m=2^{S(w)-S(v)}(x+R(w))-R(v).
$$
The multiplier is at most 2, since $m<x$ and both intercepts are $O(t)$. Thus the specified leading word of $x$ forces $m$ into an interval of length at most $3\cdot 2^{t-b}$, covered by a bounded number of leading cells of length $b+j-t$ bits at date $j$. Also the $s$ future bits of $m$ from date $j$ are precisely $f_*$. By Survival (6) there are
$$
 O(2^{-(b+j-t+s)} M_j)
               \ll 2^{-b-s}2^{-(1-H)(j-t)}M_t
$$
possibilities for $m$, decreasing $\delta$ as needed. Summing over dates and counts and including the endpoint multiplicity is still negligible by the choice of $C_B$. Finally smaller launches below $2^{0.8t}$ reaching $Y$ by the deadline cost negligibly by direct counting with that multiplicity.

## 2. A polynomial list after each cut

If any smaller launch reaches $Y$ by the deadline, take the smallest such $m$ and its first arrival of length $l$, word $v$. It stays strictly above $m$ after departure through arrival, by minimality of $m$ and then $l$. By Survival §2 this word is positive and $S(v)\ge S(w)$. Indeed a smaller multiplier on the smaller launch cannot be repaired by $R(v)\le t+B$, by the stated separation of scores.

We may ensure additionally
$$
 q(v)\le q(w)\quad(l\le t),\qquad
 q(v)\le q(w)+B\quad(l>t).                                     \tag{1}
$$
If the relevant bound fails, delete a prefix through the excess $q(v)-q(w)$ ones. The suffix has length strictly less than $t$, count $q(w)$, and hence score strictly greater than $S(w)$. Delete any negative-score prefixes repeatedly, preserving this strict inequality and decreasing the count. The result is a nonempty positive word. Its start on the original path still reaches $Y$ and is smaller than $x$, by separation applied to the strictly larger multiplier. We use this new witness in place of the original. We need only a witness, so it need no longer minimize the launch.

Align the words from the right,
$$
 w=zu,\quad v=z'u',\quad a=|z|=(t-l)_+,\quad a'=|z'|=(l-t)_+,
 \qquad |u|=|u'|.
$$
Set $U=T^a x,\ V=T^{a'}m$. At equality of endpoints we have
$$
 U=3^g V+c,\qquad
 g=q(u')-q(u),\qquad c=3^gR(u')-R(u).
$$
If $l\le t$, then
$$
 S(z)/\lambda\le g\le q(z),\quad c\in\mathbb Z,\qquad
 2^a c\equiv D(z)\pmod {3^g},\qquad |c|\le 2t\,3^g .             \tag{2}
$$
The bounds on $g$ use $S(v)\ge S(w)$ and (1). The congruence follows from $2^aU=3^{q(z)}x+D(z)$, the size bound from $R(u)\le2^{S(z)}R(w)$ by concatenation. So for each $a,g$ the list of $c$ given $z$ has $O(t)$ entries, including for linear $g$.

If $l>t$, then $a'\le B$, $q(w)\le q(v)\le q(w)+B$, $|g|\le B$. Here $c\in3^{-\max(0,-g)}\mathbb Z$ has magnitude $t^{O_D(1)}$ since $R(u')\le2^{S(z')}R(v)$. Including $z'$ and these rational $c$ gives a polynomial list too. Use the full ranges above as supersets, so the lists do not require any unseen part of $u$.

## 3. Predictable jumps and late cuts

For each listed relation read the first tape $u$ and the second from $V=3^{-g}(U-c)$ over the binary integers. At aligned time $i$ the relation becomes
$$
 U_i=3^{K_i} V_i+c_i,\quad (K_0,c_0)=(g,c),\qquad
 K_{i+1}=K_i+e_i-f_i,\qquad
 c_{i+1}=(3^{e_i}c_i+e_i-3^{K_{i+1}}f_i)/2,
$$
where $e_i,f_i$ are the respective parities. Since the slope is odd in the binary integers, a mismatch $e_i\ne f_i$ is predicted before seeing $e_i$, exactly when $c_i$ is odd. At equality of endpoints for the claimed count difference we must have $K_{|u|}=c_{|u|}=0$. Call any such simultaneous zero fusion. It persists thereafter.

Under $\Pr_p$ after exposing $z$, each mismatch makes an upward jump in $K_i$ with probability $p$, otherwise a downward jump. If $N_i$ counts jumps by time $i$, then for fixed $\tau,\eta>0$ small enough,
$$
                \exp(\eta N_i-\tau(K_i-g))                        \tag{3}
$$
is a nonnegative supermartingale, since $p>1/2$. In particular the chance to hit zero from $g>0$ is at most $e^{-\tau g}$. All these bounds are taken before restricting positivity, total count or launch.

It follows that successful candidates with $g>\beta t$ are negligible for any fixed small $\beta>0$, by a polynomial union and the exponential version of the transfer in §1. For cuts $a\ge t/4$ we can exclude every $g>C_1\log t$ by choosing $C_1$ large. Indeed when $g\le\beta t$, the portion from position $\lceil t/8\rceil$ to $\lfloor t/4\rfloor$ contains at least $g$ ones except with exponentially small probability for small enough $\beta$. The congruence in (2) uses only the last $g$ ones of $z$, with their absolute positions. For the probability bound it suffices to test all $c$ satisfying that congruence and size bound, ignoring the other restrictions once $a,g$ are fixed. The tests for hitting zero can therefore be made from the suffix starting at $\lceil t/8\rceil$. Apply the transfer hiding an interior band before that suffix. The union bound for each $a$ conditions first on its prefix, so it never pays for exponentially many possible $z$.

## 4. Early cuts force early fusion

We claim that for $a\le t/2$, except negligibly, every successful listed witness has $|g|\le C_1\log t$ and fuses within $o(t)$ aligned dates, uniformly. Increase $C_1$ if necessary. The events used to bound all exceptional cases here read only the first
$$
                         r_0=\lfloor(1-\omega)t\rfloor
$$
letters, with $\omega>0$ a small absolute constant chosen below. Thus the transfer in §1 applies by hiding a band strictly after $r_0$. Write $J=r_0-a$ for the last aligned date read. First work under $\Pr_p$ with each prefix $z$ given. Take all polynomial error exponents large enough for the list sizes, all cuts and the transfer.

* By (3), through $J$ a visit to $K_i=0$ requires $g\le C_1\log t$ except with the allowed error. At every such visit $N_i=O_D(\log t)$ except with that error, using (3) again and $g\ge-B$.
* There are at most $O_D(\log t)$ visits to zero through $J$, counting a whole uninterrupted stay as one visit. Indeed the jump signs are obtained from a fresh independent stream, using the next sign on each predictable mismatch. The number of visits is bounded by that of the resulting infinite biased walk. After each departure from zero its return probability is $2(1-p)<1$, by the elementary gambler's ruin formula or the martingale $\rho^{K_i}$ for the jump walk.
* We may require $\max_{i\le r_0}|S_i(w)|\le t^{2/3}$ by the ordinary centered tail estimate on the original word before any prefix conditioning.

Here are details of a fourth requirement. With stretched exponentially small error for each comparison, simultaneously for every $j\le J$,
$$
       \#\{i<j:K_i\ne0\}\le C_2 N_j+O(t^{2/3}\log t)              \tag{4}
$$
for an absolute $C_2$. For $K_i\ne0$ write $v_i=v_2(3^{-K_i}-1)\le 2+v_2(K_i)$, by factoring powers of three. This is $O(\log t)$ since $|K_i|\le2t$ for large $t$. At the start of each constant nonzero visit predict the first tape by the parities of
$$
                 \frac{3^{-K_i}c_i}{3^{-K_i}-1}
$$
when binary integral, or by zeros otherwise. If the tapes agree for $l$ dates the two inputs there must coincide modulo $2^l$ by the parity bijection. Hence at least their first $(l-v_i)_+$ predicted symbols are correct. Even including the final mismatch, at most $1+v_i$ errors are possible per visit. On the other hand Azuma applied to the predictable attempts at nonzero $K$ gives at least $(1-p)\#\{i<j:K_i\ne0\}-O(t^{2/3})$ errors except with the stated small probability.

To bound the sum of $1+v_i$ at jumps, for each $L=2^b\le2t$, $b\ge1$, put $f(k)=1/L-\mathbf1_{L\mid k}$. The periodic sequence
$$
          d_k=p^{-1}\sum_{r\ge0}\rho^r f(k-r)
$$
has sum zero and absolute sum at most $2/(2p-1)$ over one period. Use it as forward difference of a uniformly bounded periodic potential. The expected change at a jump from $k$ is $p d_k-(1-p)d_{k-1}=f(k)$. By Azuma and telescoping, the number of jumps through $j$ from multiples of $L$ is at most $N_j/L+O(t^{2/3})$. Take a union over $j,L$. Summing these bounds and adding $3N_j$ bounds the total error budget for completed nonzero visits. A final unfinished visit costs $O(\log t)$. This proves (4).

For an **actual witness** before fusion with $K_i=0$, $c_i$ is a nonzero ordinary integer. For the aligned prefixes $u_i,u_i'$ of length $i$,
$$
           c_i=2^{S(u_i)}\big(c+R(u_i)-3^g R(u_i')\big).
$$
Here $g=O_D(\log t)$ by the visit bound and $g\ge-B$. The prefix scores deleted on the two arms are $O_D(\log t)$, by (2) or the length bound on $z'$. Thus both $R$ terms and $|c|$ are polynomial by positivity and concatenation. Also $S(u_i)\le t^{2/3}$. Hence $\log_2|c_i|\le t^{2/3}+O_D(\log t)$, and a run of further agreements cannot exceed this since it requires $2^l\mid c_i$. Over all visits such dates before fusion cost $O_D(t^{2/3}\log t)$, including jumps.

Suppose fusion has not occurred by $J$. For $\omega<1/8$ we have $J\ge3t/8-1$, so (4) forces $N_J\ge c_3t$ with $c_3>0$ independent of $\omega$. Since at most $\omega t+1$ letters remain, success requires $K_J\le\omega t+1$. By (3) the probability of these two requirements is at most
$$
                  \exp(-\eta c_3t+\tau(\omega t+1+B)).
$$
Choose $\omega$ small enough. This excludes successful nonfusion through $J$. At the first fusion, the first bullet gives $O_D(\log t)$ jumps. Apply (4) through this date and add the bound for time at zero before fusion. This gives a uniform $O_D(t^{2/3}\log t)$ bound on time to fusion, proving the claim. Only the visible bad events were tested probabilistically. The size bound on $c_i$ for an actual comparison was a deterministic implication.

## 5. A visible comparison test

Use $Z$ hiding the orientations of consecutive pairs in $[\lfloor t/3\rfloor,\lfloor t/2\rfloor)$, leaving any final unpaired letter visible. Partition these pairs into successive blocks with lengths between $t^{9/10}$ and $3t^{9/10}$ pairs. Call a block low if any of its pair-start scores is at most $F\log t$ for fixed $F>\lambda C_1+4$. This is visible from $Z$.

**Cost of many low blocks.** We may ignore words with $S(w)>H_0\log t$ for a sufficiently large $H_0$. Indeed use (3) of Survival with its decaying weight, together with $\Pr_p(\mathcal B)\ll 2^{-b-s}$ from Survival (5). If at least $2J_0$ blocks are low, choose a low pair-start in each of $J_0$ nonadjacent low blocks. There are at most $t^{J_0}$ date lists. On positive words of the remaining terminal scores all the $J_0+1$ segments have start and end heights $O_D(\log t)$. The first and last have length $\gg t$, the others $\gg t^{9/10}$. By (4) of Survival and summing over endpoint height bins, the total probability including the union over dates is
$$
 O_D\left(t^{J_0-3-1.35(J_0-1)}(1+\log t)^{3(J_0+1)}\right).
$$
Take $J_0$ large enough that this is $O_D(t^{-D-4})$. Use the transfer of §1 with the full band and positivity as a product test. Also every such block has at least $C_1\log t$ ones except at stretched exponentially small cost under $\Pr_p$. This event uses the pair sums only, so the transfer applies here too.

Now reveal the orientations in the first and last blocks, every low block and both immediate neighbors of each low block when present. Call the resulting finer record $Z'$. Words with too many low blocks may be rejected by the test. Otherwise there are $O_D(1)$ revealed intervals of length $O(t^{9/10})$, with polynomially many patterns. Every successful cut $a$ in the paired band must be in a low block by (2) and the bound $g\le C_1\log t$. At an intermediate letter the score can fall by at most one from the pair start. For any such cut strictly inside the band we consequently know the positions of the last $g$ ones in $z$, and the first $\gg t^{9/10}$ aligned letters after the cut. At the extreme blocks these stretches may extend outside the band, which is fully visible. For a cut at either edge use the corresponding exterior case below.

**Cuts at or after the right edge.** Here $l<t$. Enumerate all positive words $v$ of length $l$ with $S(v)>S(w)$, $q(v)\le q(w)$ and $g=q(v)-q(u)\le C_1\log t$. Equality of scores is impossible at unequal lengths. Require
$$
                      2^lY\equiv D(v)\pmod{3^{q(v)}}.
$$
This is visible from $Z'$, since the visible suffix containing the last block contains all of $u$ and at least $C_1\log t$ other ones. Its affine formula therefore determines $Y$ modulo the required power of three. The congruence gives an integer inverse $m=2^{-S(v)}Y-R(v)$ with the indicated parity word by the parity bijection. It is positive, as $Y\ge x\ge2^{0.8t}$, $S(v)\le(\lambda-1)t$ and $R(v)\le t$. It is smaller than $x$ by separation. This enumeration can be exponentially expensive.

**Cuts before the right edge, including all longer clocks.** These are the early cuts in §4. Use the lists of §2 with $|g|\le C_1\log t$. For $l>t$ also require $0\le q(z')+g\le B$. For $l\le t$ the count $q(z)$ and congruence in (2) are visible even if earlier orientations in $z$ are hidden. Before the paired band all of $z$ is visible. The tested launch is
$$
             m=2^{a'}3^{-q(z')-g}
                 \left(2^{S(z)}(x+R(z))-c\right)-R(z').
$$
If $l\le t$ integrality is automatic from (2). Otherwise $z$ is empty, and integrality is determined by $x\bmod3^{2B}$, as the denominator divides $3^{2B}$. For an integral $m$ the proposed $V=3^{-g}(U-c)$ is an integer too, since it has odd denominator and $2^{a'}V=3^{q(z')}m+D(z')$. This ensures the prescribed word $z'$ and state $V$. The slope of $m$ in $x$ is a ratio of powers of 2 and 3 with exponents $O(t)$, lies between inverse polynomial and polynomial bounds, and the additive term is polynomial. Indeed $S(z)\le\lambda g$ for $l\le t$, and $a'\le B$ otherwise. Thus $0<m<x$ is decided by the slope and separation, using the additive term on an exact slope tie. Such a tie requires $a=a'=0$ by unique factorization and the fact that one length is zero. In particular we never need $R(z)$ from a partly hidden prefix to decide a tie.

Finally require fusion within the first $\lfloor t^{9/10}\rfloor$ aligned steps. This can be computed from $c,g$ and the visible first tape after the cut. This many visible letters are available even for a cut just before the band, and the time is enough by §4. Any detected fusion gives an actual meeting, since the aligned states coincide and have equal remaining time. Conversely, on the retained launches any witness from §2 in this case is detected.

We have thus produced a test $P_t(Z',x\bmod 3^{2B})$ on positive words, accepting when there are fewer than $2J_0$ low blocks and no detected smaller ancestor. It can be defined arbitrarily on unavailable data. Crucially the same test works for every prescribed label, with disagreement with $A_t$ on that label bounded by
$$
                              O_D(2^{-b-s}t^{-D}M_t).             \tag{5}
$$
The late-arrival analysis exceptions and the other discarded cases need not themselves be recognized by the test.

## 6. Count and joint law

For some fixed $\delta>0$, all $D>0$ and $b+s+\lambda K\le\delta t$, we obtain
$$
\begin{aligned}
 \max_{l,f}\sum_{z,c}\Big|&
 2^{b+s}\#\{x\in A_t: Z=z,\ C_K=c,\ L_b=l,\ F_s=f\}\\
 &-\#\{x\in A_t: Z=z,\ C_K=c\}\Big|
                                    \ll_D t^{-D}M_t .             \tag{6}
\end{aligned}
$$
Indeed fix each possible pattern of low blocks and use Survival (6) for positive words with this pattern, retaining $Z'$ and taking $K'=\max(K,2B)$ trits. The pattern is visible on this record. By Phase §7 the exponent for the band does not shrink as the number of revealed blocks increases with $D$. All other bands in the proof have fixed geometry independent of $D$, and all exponential errors used without a visible test have decay exponents bounded below independently of $D$. Allowing also for the $O_D(\log t)$ extra trits, one $\delta>0$ suffices for all $D$.

Require $P_t$ by keeping the appropriate trit labels for each record. In the first line summing the maximum-label bound over $3^{K'}$ trit labels costs no extra factor since the multiplier in Survival (6) is $2^{b+s}3^{K'}$ and the multiplier here is $2^{b+s}$. For the second line use the same estimate with only trit labels. Both lines therefore agree up to the stated sum error with the same expression based on uniform trit labels restricted by $P_t$. Sum over the polynomially many patterns after increasing the accuracy in Survival (6), forget the extra trits and extra orientations, and apply (5) for the restricted and unrestricted counts.

Taking $s=0,\ b=k,\ l=0$ and summing proves Survival (1) for $A$. Using also $|A_t|\gg M_t$ from [Profile §6](PROFILE.md#6-recovering-the-bit-horizon-lower-bound-within-this-argument), division gives relative accuracy $O_D(t^{-D})$ for the mass of **every** specified pair of leading and future labels. Even conditional on that pair, the joint law of the record and trits differs in total variation by $O_D(t^{-D})$ from their actual unconditional law on $A_t$. The maximum in (6) is outside the sum. We have no guarantee for a leading or future label chosen adaptively from the record, or of uniform trits in $A_t$.

# Which input positions can a stationary stream forget?

**PROPOSED.** This strengthens the stationary offset obstruction. It accounts for actual positions retained by a history register. A construction using a short recent suffix and the canonical state now has to retain almost the full causal range. A separate statement for expanding multipliers needs no restriction on how much hidden history the stream retains, apart from boundedness.

## 1. Interface and claims

Use the exact interface [History §1](History.md). To recall it, $T(2x)=x,\ T(2x+1)=3x+2$. A finite raw history $u$ has an integer offset $p(u)$. On every incoming letter $c\in\{0,1\}$ the stream satisfies

$$
 T^{k_c}(A_c+p(u))=B_c+p(uc),\qquad
 Q_{k_c}(A_c+p(u))=q_c,\qquad A_c+p(u)>0,\quad 1\le k_c\le k .
$$

Here $Q$ counts odd departures. The clocks, counts, and anchors depend only on $c$ for a given depth $d$. After $2d$ bits, equal offsets must imply equal depth-$d$ Rule 110 future outputs on every common continuation. Let $s(u)$ be the canonical vector of the $d$ three-valued streaming states.

Index past bits by age, starting at 0 for the most recent. Define

$$
        L=5\lceil d/3\rceil-4.
$$

Fix any $U\subseteq\{0,\ldots,L-1\}$ of size $u_*$. When the canonical state, history length, and **all bits outside the ages in $U$** are specified, suppose there are at most $R$ possible offsets. Thus a retained raw register may use all other positions at no cost. Even older bits, outside the displayed range, may be used freely. We assume the entire set of reachable warm offsets is bounded for this depth, with no numerical bound prescribed. This is automatic with any finite auxiliary memory.

**Theorem.** With absolute implied constants,

1. For arbitrary $U$,
   $$
         \frac{u_*^3}{L^2}=O\big(\log(k+2)+\log(R+1)+\log(d+2)\big).
   $$
2. If $U$ is the interval $h,\ldots,L-1$, the left hand side can be replaced by $L-h$ for $0\le h\le L$.
3. For arbitrary $U$ and $R\le c u_*$ with a sufficiently small absolute $c>0$,
   $$
         u_*=O\big(\log(k+2)+\log(d+2)\big).
   $$
4. Put $\alpha=3^{q_0}/2^{k_0}$ and $\beta=3^{q_1}/2^{k_1}$. If $\alpha^9\beta^{11}>1$, then
   $$
                            \log(k+2)=\Omega(d)
   $$
   with no use of $U$ or $R$.

For example, if the offset is a function of the canonical state and any specified subset of recent raw bits, it has $R=1$ for the omitted ages. Polynomial clocks then permit only $O(\log d)$ omissions among the last $L$ positions. With a suffix of $h$ bits and a further $r$ bits of arbitrary history, polynomial clocks require $h\ge 5d/3-O(r+\log d)$. The scale is relevant because three levels of Rule 110 ignore the earliest of their seven inputs. Hence the whole future response needs at most $5\lfloor d/3\rfloor+2(d\bmod3)$ raw bits from the past, differing from $L$ by a bounded constant.

This is a necessary condition on a representation. For example, retaining every raw bit in the causal window satisfies the memory threshold automatically. Nothing here shows that doing so yields a working stream. The results do not apply to general logspace reductions, unbounded offsets, or arbitrary dependence of clock and count on the history.

## 2. The fastest delay and a one-bit erasure

Align each application $F$ of Rule 110 with the rightmost of its three inputs. Take tiles

$$
              A=\mathtt{100110},\qquad P=\mathtt{11111000100110}.
$$

For $X,Y\in\{A,P\}$ the string $F^3(XY)$ equals $XY$ with one initial and five final symbols deleted. Windows of length seven in any concatenation meet at most two tiles. Hence every bi-infinite concatenation is reproduced with delay five by three levels. This is the maximum possible delay per three levels, by the ignored input above.

A single change is also useful. At the fourth bit of any $P$ preceded by a tile, the 13-bit window centered on that bit is

$$
                     \mathtt{110111}\ \boxed{1}\ \mathtt{100010}.
$$

Changing the boxed bit to 0 gives exactly the same seven outputs $\mathtt{1011111}$ after three applications of $F$. Thus $F^3$ is unchanged on the whole tape. By six dates after the flip, the canonical state is unchanged as well. The first three levels depend on trailing pairs of the raw, first, and second rows, and all later levels have seen the same input. Several flips with disjoint 13-bit neighborhoods can be made at once. We call such changes silent. The finite facts are checked in **check_positions.py**.

Use periodic input tapes based on concatenations of $A,P$ with some silent changes. Compare two histories at aligned dates at least six sites past the latest such change. Complete the future with copies of $A$ at a tile boundary. If their offsets agree then the future depth-$d$ outputs agree. Applying up to two further levels gives equality at depth $3\lceil d/3\rceil$ from future date four onward. This row delays the underlying unchanged tape by $5\lceil d/3\rceil$. Hence the last $L$ bits of the unchanged tapes agree. When the common aligned period has length at most $L$, this distinguishes all labels differing in that period. The same argument works if a fixed test on the period changes the location of one or more silent flips. Only finite histories are needed, taken sufficiently far past warmup.

## 3. Choice of blocks

Ignoring the additive corrections of odd steps gives affine letter maps $f_c(p)=m_c(A_c+p)-B_c$, with $m_0=\alpha,m_1=\beta$. The multiplier of a word with $x$ zeros and $y$ ones is $\alpha^x\beta^y$. Write the count vector of a word $V$ as $[V]$. Thus $[A]=(3,3),[P]=(6,8),[AP]=(9,11)$. The logarithm of the multiplier is linear on vectors, and is nonzero on every nonempty word by prime factorization.

Select $Z\in\{A,P\}$ whose multiplier is on the same side of 1 as that of $AP$. Such a $Z$ exists by multiplication. Use

$$
      Y=APZ,\qquad H=Y^{1000},\qquad
      W_0=H\,AP\,H,\qquad W_1=H\,PA\,H,\qquad W=|W_0|.
$$

In $W_0$ designate the fourth site of its central $P$ as the silent site. Write $W_*$ for $W_0$ with that one flip. The count vector $[H]+v$ has log multiplier of the chosen sign whenever the two entries of $v$ have absolute value at most 40. Indeed $[H]=1000([AP]+[Z])$ and the determinant of the two basis vectors has magnitude 6. By Cramer's rule each coordinate of $v$ in that basis has absolute value less than 200. In particular the common multiplier of $W_0,W_1$ and the multiplier of $W_*$ have the same sign of logarithm as $AP$.

Let $C$ be the absolute difference of the intercepts of the two compositions $f_1\circ f_0$ and $f_0\circ f_1$. Swapping two adjacent unlike letters therefore changes the intercept of the whole word by $C$ times the multiplier of the suffix strictly after the pair, in absolute value. Equivalently, the absolute intercept change **divided by the whole multiplier** is

$$
                          \frac{C}{\alpha\beta\,m_{\rm pre}},             \tag{1}
$$

where $m_{\rm pre}$ is the multiplier strictly before the pair. If a zero is moved across an interval, all the nontrivial changes have the same sign. A move across another zero has no effect, including when the zero being tracked is designated by its position.

Passing between $W_0,W_1$ takes at most $J=400$ adjacent exchanges in the central 20 positions. Let $\Delta$ be their affine intercept difference.

* In the contracting case $\alpha^9\beta^{11}<1$, the multiplier of every suffix containing a swapped pair and everything after it is at most 1, by the padding $H$. Thus
  $$
                            |\Delta|\le JC/(\alpha\beta).                \tag{2}
  $$
  Consider a string of $W_0$ blocks with exactly one silent flip at a designated site. Compare any two choices for this flip. The two words have the same multiplier $m$. Moving the earlier extra zero to the later location crosses at least one 1, immediately at the first step. The prefix before that pair has multiplier at most 1 by the same padding estimate, and all changes have the same sign. The intercept difference divided by $m$ is therefore at least $C/(\alpha\beta)$.
* In the expanding case $\alpha^9\beta^{11}>1$, take an alternative spelling of $W_0$ by interchanging the final two bits of the **first** $Y$. This interchange changes $\mathtt{011010}$ to $\mathtt{010110}$, since the next $Y$ starts in $A$. It leaves the first row, seams and canonical endpoint unchanged. Write $\delta$ for the absolute change of intercept. Every prefix before a data exchange contains the prefix before this early exchange and a segment whose multiplier is at least 1. The extra segment contains 999 copies of $Y$, two trailing bits of the first $Y$ and at most 20 central bits. Applying the same basis estimate and (1) yields
  $$
                              |\Delta|\le J\delta.                      \tag{3}
  $$

## 4. Counting bad tapes

Here are the analytic facts from [History §§3, 6](History.md) in the form used below. They depend on the stated exact offset interface. For one fixed raw test word with clock $K'\le K$, multiplier $M$, and starting offsets of diameter at most $D>0$, write the exact final offset as the affine composition plus $E$. With $m_i=3^{Q_i}/2^i$ for cumulative departures, $m_0=1$, and $\ell=\min_i m_i$,

$$
      0\le E=\frac{M}{2}\sum_{i=0}^{K'-1}\frac{\epsilon_i}{m_{i+1}}
        \le\frac{MK}{2\ell}\le \frac{MK2^K}{2},
$$

where $\epsilon_i$ is the departure parity. The slot translations between successive identities are accounted for in the affine part. At a minimizing date the accumulated parity error is at most $K/2$.

Suppose every possible endpoint under this fixed test identifies at most one tape. For $B\ge1$, at most

$$
                          (K+1)^2(B+K+2)                              \tag{4}
$$

tapes have **any** tested path with $\ell\le B/D$. Indeed, grouping by minimizing date and odd count there fixes all affine contributions of the anchors through that date. The integer values in one group lie in an interval of length at most $B+K/2$. Each value determines the endpoint under the common remaining test. The bound follows by summation. Delete the exceptional tapes. On every remaining path

$$
                             E/M\le e=KD/(2B).                          \tag{5}
$$

We also use the fixed-number logarithm estimate from [History §3](History.md). For any nonempty word of clock at most $K$ there is an absolute polynomial $P_0(K)\ge1$ such that its multiplier $M$ satisfies $\max(1,M)/|1-M|\le P_0(K)$. This applies uniformly to all our blocks because their exponents of 2 and 3 have absolute values at most $K$.

## 5. Expansion discards the multiplicity restriction entirely

Suppose $\alpha^9\beta^{11}>1$. Form a period of $\lfloor L/W\rfloor$ blocks, the first $W_0$ and every other block independently $W_0$ or $W_1$. We work for large $d$, giving $2^{\Omega(d)}$ aligned tapes. Put $M>1$ for the common block multiplier and $K=Wk$.

At each phase (block boundary) of each tape take **all** warm offsets of histories having that tape's canonical state at the phase. These sets are finite by boundedness and integrality, and nonempty by the periodic inputs. Any actual one-block step sends the set into the set at the next phase. So does the alternative spelling in §3 at the first phase. For a fixed tape and phase, continuation outputs depend only on the canonical state. The distinction argument of §2 thus applies to every member of each set, including all tested endpoints.

For a subfamily write $D$ for the maximum diameter across tapes at a common phase, and $S$ for the maximum diameter within a single tape at a single phase. For a nonempty family with simultaneous bound $E/M\le e$, the outgoing images of a maximizing pair for $S$ satisfy

$$
                         (M-1)S\le Me,
$$

since the two histories use the same next word. Applying both spellings of the first block at one starting offset shows $\delta\le S+Me$. For a maximizing pair for $D$, apply their respective next data words and use (3). It follows that

$$
       (M-1)D\le J\delta+Me,\qquad
       D\le P_0(K)\big(J(P_0(K)+1)+1\big)e.                            \tag{6}
$$

There is no factor here for the number of hidden states.

For the full family take $e=K2^K/2$ for an initial bound. For each subsequent round with current diameter $D>0$, test both actual next words by phase, where used, and the alternative spelling at the first phase. Delete the exceptions of (4) for all tests. With $B=2K P_0(K)(J(P_0(K)+1)+1)$, apply (6) to the surviving subfamily with (5) from the old diameter. The new diameter is at most $D/4$. After $O(K+\log(K+2))$ rounds at most one tape remains. The number removed was polynomial in $k,d$, by (4) and the number of phases. This proves claim 4.

## 6. Contraction and a comparison at a prescribed age

For the rest assume $\alpha^9\beta^{11}<1$. We use periods containing a fixed initial test word and some number of data chunks. Every symbol belongs to a $W_0,W_1$ or $W_*$ block. All underlying periods have equal aligned length at most $L$. The data chunks distinguish the labels when all silent changes are undone. The test word may have variant spellings with the same multiplier, differing only in silent flips and preserving the canonical endpoint. We apply these variants from the starting point of the actual test word on each tape.

The following timing detail is important. Within this test word, choose a date just before its end or exactly at its end. When comparing variants, all differing flips occur **before this date**, at ages in $U$ measured at that date, with every such age at least 6. Thus starting from the same history all these variants give the same canonical state and identical raw bits outside the allowed ages at this date. There are at most $R$ possible offsets then and hence at most $R$ at the end of the test word, since its remaining part is common. The comparison date need not be a block boundary.

For each periodic tape, run the actual words from the empty history. Eventually the offsets at the indicated phases are periodic, possibly with a longer period, by boundedness, integrality and determinism. Take all the offsets on this eventual cycle at each phase. The phases are just the start of the test word and the start of each data chunk. Every such offset now has an actual incoming transition as well as an outgoing one. Every tested endpoint at a given phase distinguishes the tapes by §2, even on variant paths. The latter need not lie on the cycle.

Here is a sufficient estimate for the argument. Suppose that whenever $E/M\le e$ simultaneously for all these tests on any nonempty subfamily, the difference of the affine intercepts of any two **actual** choices at a common phase is at most $Je$. Assume all actual multipliers are strictly below 1 and take $K=Lk$. With $D$ as in §5 but just for the cycle offsets, an incoming pair at maximum diameter gives

$$
                   (1-M)D\le (J+1)e,\qquad D\le P_0(K)(J+1)e,          \tag{7}
$$

where $M$ is the multiplier at that incoming phase. Indeed the incoming offsets have diameter at most $D$ and the actual additive errors are between 0 and $Me$. The same deletion proof as in §5 works with $B=2K P_0(K)(J+1)$. Thus **if the total number of tests, grouped by phase and raw word, is polynomial in $k,d,R$, the number of tapes is polynomial in $k,d,R$**. No bound on offset size enters the count. A common long part of the test word costs only in $K$, because the normalized error $E/M$ in (5) divides out its multiplier.

## 7. Many possible locations for one flip

We prove claim 3. Bounded values of $u_*$ can be absorbed into the constants. Of the allowed ages, discard the six youngest possible positions and ages at least $L-\lfloor u_*/4\rfloor$. At least $u_*/2$ remain for large $u_*$. Some residue class modulo $W$ contains at least $u_*/(2W)$ of them. With $c$ sufficiently small this gives $R+1$ different allowed ages in the same residue class.

Use a sequence of $W_0$ blocks as test word, with exactly one designated site changed to make its block $W_*$. Choose that site in $R+1$ possible ways, matching the selected ages. More precisely use the first block's designated site for the oldest age, and the sites of the later blocks displaced by the differences of the ages for the other possibilities. Set the comparison date one place plus the oldest age past the first site. Round up to the end of the current block for the end of the test word. Its length is at most $L-\lfloor u_*/4\rfloor+2W+1$. Take any one spelling as actual baseline. Fill the remaining space up to length $L$ with whole data blocks $W_0,W_1$, independently selected, leaving any excess space unused. There are $2^{\Omega(u_*)}$ tapes as $u_*$ grows.

On a surviving tape two spellings give the same ending offset from a common start, by §6. Their normalized intercept difference is at most $e$, since both normalized errors lie in $[0,e]$ and they have the same multiplier. By §3 this gives $C/(\alpha\beta)\le e$. Thus (2) verifies the premise of (7) at every data step, and the actual baseline is fixed. All actual steps are contracting by §3. There are at most $R+1$ test spellings and two data choices per phase. The count of §6 gives claim 3, since $R\le c u_*\le d\,O(1)$.

## 8. Many independent pairs of ages

For arbitrary $R$, we first specify the combinatorial resource required. Suppose there are $m$ distinct pairs of allowed ages $(a_i,a_i+g)$ such that

* $g$ is a positive multiple of $W$,
* all $a_i$ are congruent modulo $2g$,
* all paired ages are at least 6, and lie in an interval of length at most $s$ with oldest age at most $L-s$.

Here $s$ can be real. We show that

$$
                      m=O(\log(k+2)+\log(d+2)+\log(R+1)).            \tag{8}
$$

Let $t=2\lceil\log_2(R+1)\rceil$. The bound is automatic if $m<200t$, so suppose $m\ge200t$. Sort the pairs by address. There are $\lfloor m/t\rfloor$ disjoint successive groups of $t$ of them, ignoring a remainder. Some such group spans an interval of length at most $2st/m$, counting from its youngest to its oldest site. The separation of starting points by multiples of $2g$ makes the groups disjoint. Form a template of $T$ cells of length $2g$ each, from the first to the last pair of the chosen group, including intervening cells. Thus

$$
                b=2gT\le 2st/m+2g\le 4st/m .
$$

In the second inequality we used $(2m-1)g\le s$. Chronological order puts the oldest pair first and the oldest bit of each pair first. Write $I\subset\{0,\ldots,T-1\}$ for the $t$ selected cell indices.

Each cell consists of $2g/W$ copies of $W_0$. In the baseline flip the designated site in the first copy, turning it into $W_*$. There are two uses of a cell.

* In a test, either leave it at baseline or move its one flip right by $g$ places.
* In a data chunk, keep the first flip fixed and choose $W_0$ or $W_1$ for the **last** copy. The first and last copies are different positions since $g\ge W$.

All choices have the same cell multiplier $\rho<1$. Denote the test intercept difference by $\delta_*$ in absolute value. The data intercept difference is $|\Delta|$. By §3,

$$
                  \delta_*/\rho\ge C/(\alpha\beta),
                  \qquad |\Delta|\le J\delta_*/\rho.                  \tag{9}
$$

The complete test word begins with the $T$ cells, with free test choices only at the indices of $I$. As in §7, set the comparison date from the oldest chosen site and its age. Include the whole template and fill to at least this date with $W_0$ blocks, rounding up to a block boundary. There is no need for extra blocks if that date is inside the last cell. The word has length at most $\max(b,L-s+2W+1)$. All differing sites are exactly at the specified ages when compared. These sites have disjoint neighborhoods. Fixed silent changes elsewhere in the word are harmless. Use the baseline as actual spelling.

Fit $n$ whole data chunks of length $b$ into the remaining space up to period length $L$. We have $n\ge c_1m/t$ for an absolute $c_1>0$. Indeed $b\le4st/m\le s/50$, and $s\ge(2m-1)W$, leaving at least $s/2$ places. In each chunk only cells at positions of $I$ can change from baseline.

For $\theta\in\{0,1\}^I$ set

$$
                H_I(\theta)=\sum_{j\in I}\theta_j\rho^{T-1-j}.
$$

As in [History §4](History.md), let $\eta$ be the minimum maximum diameter in these values among partitions into at most $R$ classes. Choose a largest class $\mathcal V$ of a minimizing partition. Its size is at least $2^t/R\ge 2^{t/2}$. Independently use a member of $\mathcal V$ for each data chunk. The resulting number of tapes is $|\mathcal V|^n\ge2^{\Omega(m)}$.

For the test word, on one surviving tape vary all $2^t$ choices at the same starting offset. Group by ending offset. There are at most $R$ classes. The normalized affine intercept differences are exactly $\delta_*$ times the differences of the $H_I$ values in absolute value, divided by $\rho^T$. Any common trailing multiplier cancels in this normalization. Within a class equal final offsets imply that the difference is at most $e$. Hence

$$
                       \delta_*\eta\le \rho^T e .
$$

For data chunks, any two actual choices have intercept difference at most $|\Delta|\eta\le J\rho^{T-1}e\le Je$ by (9). This is the premise of (7). The number of tests is at most $(n+1)2^t\le4(n+1)(R+1)^2$. Applying §6 proves (8).

## 9. Finding the pairs

In the interval case $U=\{h,\ldots,L-1\}$ use $s=(L-h)/3$. Its middle third contains $\Omega(L-h)$ pairs of the specified form for $g=W$, taking one fixed residue modulo $2W$ and excluding ages below 6. Here and below the asymptotic assertions may ignore bounded left hand sides. Claim 2 follows.

For general $U$, discard the at most six ages below 6. Split the other ages by the distance $L-a$ from the far end of the window. For $j=0,1,\ldots$ let $s_j=L/2^{j+1}$ and take those with $s_j<L-a\le2s_j$. Each age group lies in an interval of length $s_j$ and has oldest age at most $L-s_j$. If $v_j$ counts the allowed ages therein, some nonempty group satisfies

$$
           \frac{v_j}{s_j^{2/3}}\ \ge\
                       c_2\,\frac{u_*-6}{L^{2/3}},
$$

since $\sum_j s_j^{2/3}=O(L^{2/3})$. Write $v=v_j$, $s=s_j$. This gives $v^3/s^2=\Omega(u_*^3/L^2)$ for large $u_*$. The cases $v<4W$ contribute only a bounded left hand side since a nonempty group has $s\ge1/2$.

Group these $v$ ages by residue modulo $W$ and consider consecutive pairs within each group. There are at least $v-W$ pairs and the sum of their gaps is at most $Ws$. Hence at least $v/2$ of the pairs have gap at most $4Ws/v$. Some common gap $g$, a multiple of $W$, occurs at least $c_3v^2/s$ times. Among them at least $c_4v^3/s^2$ have the same younger-age residue modulo $2g$. This gives the required pairs, proving claim 1 by (8).

## 10. Scope and checks

The use of $R$ in the contraction argument is local. Even the history length and all older raw symbols can be fixed when its defining bound is applied. Boundedness of warm offsets, separately, supplies the cycle sets for the actual periodic inputs. For an expanding multiplier the proof uses forward closure of the bounded sets, so it needs no control of cardinality per logical state. The assumption of exact integer transitions remains essential in both directions.

The checker verifies the finite Rule 110 and count-vector identities. The asymptotic proof is a written argument for review. To address the remaining contracting case without the multiplicity assumption one would need to control a stream that records essentially the entire recent raw history, or obtain an independent limit from how the outputs are observed.

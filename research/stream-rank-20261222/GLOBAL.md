# Generating the adaptive reduction in logarithmic work space

**PROPOSED, for review.** This is an alternative to [SYNTHESIS](historywork/SYNTHESIS.md). Prescribe one random ordinary input for all the reference trajectories. Each exchange temporarily changes that input and then rejoins the reference trajectories in their exchanged order. Later gate descriptions can be generated without simulating earlier gates.

Use $T(2x)=x,\ T(2x+1)=3x+2$ and let $Q_t$ count odd departures. The clean program and decision conventions are those of [BRANCH §1](BRANCH.md). Randomness throughout means a **polynomial-length two-way read-only random string**, with $O(\log n)$ extra work bits, as in [NESTED](NESTED.md). A single choice of the string must work simultaneously for all data assignments.

## 1. Result and scope

The many-one reduction of [BRANCH](BRANCH.md) from logspace postprocessing of a fixed list of polynomial-horizon trajectories to either ordinary binary-length decision admits this randomized logarithmic-work-space generation for logspace-uniform source descriptions. More precisely, a generator independent of the raw data produces a clean affine program for the answer, and hence a nonuniform $\mathrm{TC}^0$ map when the constants are fixed. For any fixed $c>0$ the probability that the resulting program fails on even one assignment is at most $n^{-c}$. The entire transformation with a supplied random string can be evaluated in deterministic logspace. This existence result has very large constant exponents and no numerical onset supplied.

For example the source machine may choose its next index $(j,t,i)$ using previous answers and read bit $i$ of $T^t(x_j)$. All launches are given in advance. It can use polynomial time and logarithmic space, so the dated configuration graph has polynomial size. Logspace preprocessing of the launches is also allowed for the **space** guarantee. For the fixed-constants $\mathrm{TC}^0$ map on raw data bits we take the list with bits directly supplied, or compose with $\mathrm{TC}^0$ preprocessing. These are separate uniformity statements.

First prepare the individual clean controls by [NESTED](NESTED.md), reserving a quarter of the error budget. Condition on an output correct on every data assignment. The remaining randomness is independent. The reversible conversion of [BRANCH §5](BRANCH.md) is indexable with logarithmic space. Enumerate dated configurations, potential edges, counter values and adjacent decompositions by nested polynomial counters of fixed nesting depth. Reversing a scan recompiles it at the desired reverse index. The controls are constants, literals or individual clean answers. Indexing a query is part of the configuration. Prepare [the local XOR switch](historywork/XOR.md) for either orientation of an adjacent pair.

## 2. Reference trajectories and time allocation

Take a sufficiently large power $w$ of the source size, with fixed minimum, dominating the number of data bits, slots, switches, clean control sizes and the clocks, counts and description lengths of both orientations of each local XOR. Require $g$, the number of switches, to satisfy $g\le w^{1/8}$, and $w\ge n^{16(c+2)}$. Increase powers and the fixed minimum for constant slack. Use $L,N,\eta$ from [TILT](historywork/TILT.md) with $\eta$ of order $1/\sqrt N$. Set
$$
 U\ge(wLN)^{20},\quad D=U^{11},\quad R=U^2,\quad H=\lceil D/w^{5/2}\rceil,
 \qquad B=U^{15},\quad P=\lfloor D^2/w^2\rfloor,\quad M=U^{13}.
$$
Take $U$ a fixed power of $w$, and $w$ square. Each gate gets exactly $M$ active dates followed by $B+P$ unprogrammed dates. Use one global word $V$ of independent fair bits long enough for all gates, filling unspecified higher bits with zero when computing representatives. At date $t$ the reference record for slot $i$ has value, absolute exponent and position
$$
 Y_i(t)=T^t(3^{iD}V),\qquad a_i(t)=iD+Q_t(3^{iD}V),\qquad p_i(t)=a_i(t)-t/2 .
$$
At a gate start $t$, write $V=V_{<t}+2^t Z$ with the low representative in $[0,2^t)$. The records are
$$
 b_i+3^{a_i}Z,\qquad b_i=T^t(3^{iD}V_{<t})=3^{a_i}V_{<t}/2^t+d_i .
$$
Here $a_i=a_i(t)$ uses only the low $t$ bits. The corrections $d_i$ are dyadic. Zero representatives are allowed internally. Agreement at a gate boundary includes equality of absolute exponents and hence equality **for every further continuation**.

For precision, write $X_{<j}$ for $V$ plus the global corrections (1) of preceding gates only. The invariant at date $t=t_j$ for every initial label $h$, its current slot $i=\pi_z(h)$, and every $W\in\mathbb Z[1/3]$ is
$$
 T^t(3^{hD}(X_{<j}+2^t W))=Y_i(t)+3^{a_i(t)}W,\qquad
                 hD+Q_t(3^{hD}(X_{<j}+2^t W))=a_i(t).
$$
At the first gate this is immediate. During induction substitute $W=3^{-a} C_j(z)+2^{M+B+P}W'$. Agreement with the reference at the next cut for $W'=0$, including exponents, implies agreement for all $W'$ by the ordinary lift formula. Earlier launch corrections need never vanish as numbers.

The reference positions stay within $D/20$ of $iD$ at all program dates with failure probability $O(w\exp(-\Omega(w^2/g)))$ for $g\ge1$. Apply maximal Hoeffding to each trajectory through $g(M+B+P)$ steps, using marginally independent fair parities. The $d_i$ stay polynomial in $w$ throughout, up to any prescribed inverse-polynomial failure probability. Indeed the absolute square-root recurrence of [NESTED §3](NESTED.md) starts at zero, giving a uniform constant expectation of $\sqrt{|d_i|}$. A polynomial cap and a union bound suffice. The procedure there tracks a desired reference path in logspace using its count and the bounded correction relative to $\lfloor 3^{a_i}V/2^t\rfloor$. Querying bits of $b_i$ then takes logspace.

## 3. Local program with two tracked slots

At gate start $t$ assume entrance agreement with the references in slot order. Let the selected neighbors be $\ell,\ell+1$ and put $a=a_\ell(t)$. First plan a replacement of the low $M$ bits of $Z$ over $\mathbb Z[1/3]$. The two records have known intercepts and odd slopes on the remaining common variable. Positions always subtract half the absolute date. Their initial positions $p_-,p_+$ differ by between $0.9D$ and $1.1D$. Each group must finish close to the original **slot position** of its destination.

Use [TILT](historywork/TILT.md) in blocks of length $L$, with one target moving up or down. The conditional centered increment of the target in the desired direction has mean between $\eta$ and $5\eta$. Every record separated from that target by more than $L$ has conditional drift in absolute value $O(w^{-3}\eta)$. The other records need no mutual separation. A run of at most $m=\lceil3D/\eta\rceil$ blocks targeting the same record in one direction is accessible in logspace, including the two selected records and the common prefix at any stopping boundary. We use the parity-coordinate simulation of TILT. We reason with its ideal law. Inverse-polynomial total variation error for the whole construction is enough.

For estimates stop early on loss of a required separation. Stops involving untracked histories are proof devices only. The algorithm checks only the selected records. For a specified other record the total drift through the stopped run is $O(Dw^{-3})=o(H)$. For every tracked or hypothetical record the martingale deviations exceed $H/100$ at some block boundary with probability at most
$$
              2\exp(-\Omega(H^2/(m L^2)))=\exp(-\omega(w^2))
$$
by maximal Azuma with differences bounded by $2L$. We can union bound over $w2^w$ records. Over both runs the entire length $2mL$ is $o(M)$. Only the target has large systematic motion.

**Chase.** Tilt the lower selected record up until the gap first becomes at most $R$. Abort if this has not happened in $m$ blocks. All other records, including the higher selected one, have tiny drift. Until the threshold is reached, the lower record stays above $p_- - H/100$ and below the higher record, except on the stated exceptional event. No other group can come near the target, so the separation stop cannot occur on the good event. The gap is at least $R-L$ at first crossing. The lower displacement by time $m$ would exceed $2D$ on the good event if there were no crossing.

**Tie and switch.** From gap $[R-L,R]$, append fresh fair bits to the first count tie, using the five-step exception of [NESTED §3](NESTED.md) to prevent merger. These are fresh local planning bits, independent of the global word. Cap this at $R^2w^8+5$ steps. Failure costs $O(w^{-4})$ by the first-tie bound. Absolute exponents include entering counts, so their difference follows exactly that walk. At equal exponent the two different values have integral difference. Before any data-dependent substitution all records are evaluations on $3^{iD}$ times the same altered initial variable. The common leading term cancels at the tie, leaving a dyadic rational in $\mathbb Z[1/3]$.

In fact, except for a negligible probability, the displacement at this tie is polynomial in $w$ in **magnitude**. At entry the correction terms $d_i$ have that bound. They obey $d'=(3^e d+e)/2$ throughout. For a tilted $L$-block its conditional density relative to fair common bits is at most two. Consequently
$$
 \mathbb E(\sqrt{|d_{\rm end}|}\mid\text{past})
                    \le 2\chi^L\sqrt{|d_{\rm start}|}+O(1),
 \qquad\chi=(1+\sqrt3)/(2\sqrt2)<1.
$$
The analogous bound holds for each subprefix with $L$ replaced by its length. Iterate up to the fixed block cap using an extension after stopping, then union bound over dates. The fair segment obeys the simpler one-step bound, and the five forced steps cost a fixed factor. At the tie the displacement is a difference of the two corrections. This is also an alternative space bound for the first simulation.

Normalize this tie to adjacent offsets by [COMPILER §2](historywork/COMPILER.md), including the small-space option. The cost is $O(1+\log w)$. Use [XOR](historywork/XOR.md) to perform the controlled exchange. This is the only data-dependent substitution. For the common remaining variable the ordered pair of selected outputs is identical across all assignments, with a known common absolute exponent. Assign the smaller output to the lower slot and choose the control orientation accordingly. Force the lower output to take $2R$ even steps. The higher displacement at gap $j$ changes from 1 to 2 and then to 1 at gap $j+1$, so the gap is now $R$. This uses one substitution with the lower intercept known. The tie, normalization, switch and opening cost $o(H)$ and $o(M)$ steps in total.

**Return.** Tilt the new lower record down until its position first falls to or below $p_-$. Abort after $m$ blocks. The upper and all other positions have the same deviation bounds, now uniformly over the possible data histories of unselected slots. The selected gap starts at $R$. Its conditional drift until stopping is at least $\eta/2$, so reaching $R/2$ at block $j$ would require a martingale deviation at least $R/2+j\eta/2$. The failure probability is bounded by
$$
 \sum_{1\le j\le m} 2\exp\big(-\Omega((R+j\eta)^2/(j L^2))\big)
             \le 2m\exp(-\Omega(R\eta/L^2)).
$$
The same position bounds prevent interference with other groups. The lower record reaches its target by the drift bound, with overshoot at most $L$. The choices after the XOR use a fixed assignment with outputs relabeled in slot order. The return only needs to target the new lower record. It does not require exact simulation of the other data histories.

Fill the rest of the $M$ active dates with a single common fair local word. On each record the deviation from half its length is at most $H/100$ except with probability $2\exp(-\Omega(H^2/M))$. No simulation of that padding is needed. At the end of the active segment every position is within $H/2$ of its intended entrance position simultaneously for all assignments. The actual states can still differ from the references.

## 4. The global correction and its exact cancellation

Let $S(z)$ be the affine expression for the proposed low $M$ bits of $Z$ from §3 for data $z$, so that $Z=S(z)+2^M H'$ realizes all prescribed active parities. Its coefficients may have odd denominators. This planning used only the entrance reference words, the local steering and local padding randomness. Let $Z_M=Z\bmod2^M$ from the **unmodified** global word. Reduce the coefficients, including the constant term, of
$$
                     3^a(S(z)-Z_M)
$$
individually modulo $2^M$ to their least nonnegative integer representatives, obtaining an affine integer form $C(z)$. In the global launch add just
$$
                        2^t 3^{-a}C(z).                            \tag{1}
$$
The actual common variable at this gate becomes $Z+3^{-a}C(z)$. It agrees with $S(z)$ modulo $2^M$, giving the required active counts and positions. We do **not** assert agreement of full endpoints at this date. The key bound is $|C(z)|\le(w+1)2^M$, independent of the much larger elapsed clock and exponents. No reference with unknown data needs to be evaluated to find $C$.

To see the cancellation, fix the entire past and the active random choices, including $V$ through date $t+M$. Compare all records going to a given destination $j$, together with the unmodified reference trajectory of $j$. At the gate entrance each modified record from slot $i$ has the expression
$$
       3^{a_i}V/2^t+d_i+3^{a_i-a}C(z).
$$
For the reference take $i=j,C=0$. Write $J=\lceil 3wD\rceil$. We have $|a_i-a|\le J$ by the entrance bounds. The correction term has magnitude at most $2^{O(J+M)}$. Its only possible odd denominator divides $3^J$, since $d_i$ is dyadic. After $l$ further steps with $q$ odd departures the expression is
$$
      3^{a_i+q}V/2^{t+l}+d',\qquad
      d'=\frac{3^q(d_i+3^{a_i-a}C(z))+G}{2^l},\quad 0\le G<3^l.
$$
Thus $d'$ becomes dyadic once $q\ge J$. At a fixed date the difference of two records after matching absolute exponents by a factor $3^s$, $s\ge0$, is then integral. Indeed the common term cancels, while the actual states are in $\mathbb Z[1/3]$. This is the unit-spacing property needed in [BRANCH §3](BRANCH.md). The **absolute** exponent, rather than just the increment $q$, indexes the count rows. The possibly different entering exponents cause no other change to that proof.

The unmodified reference has position within $H/2$ of its own entrance position at $t+M$ except with exponentially small probability, by Hoeffding. Apply the simultaneous reset argument of [BRANCH §3](BRANCH.md) with the following minor details. Use $M$ preliminary steps and $B$ fresh **baseline** bits, then $P$ more. After the first third of $B$, every record whose fair counts have stayed within $H$ of half the time has $q\ge J$, since $H+J=o(B)$. Its offset has the square-root bound there, starting with magnitude $2^{O(J+M)}$ and $J+M+w=o(B)$. The number of candidates per destination, including its reference, is at most $1+2^w$. Count span after clipping is $O(H)$ because each starting position at $t+M$ was within $H$ of a common target. Consequently the failure probability on any destination combined is at most
$$
       O(w(1+H)/\sqrt P)+O(w2^w)\exp(-\Omega(H^2/B))
                    =O(w^{-1/2}).                                  \tag{2}
$$
For clarity, the first term follows by summing the pair-merger bounds only over neighbors of the compressed list of distinct records. The expectation of the sum of square roots of their absolute offsets is $O(1+H)$ by contraction and unit spacing. The other term is the probability that any candidate had to be clipped. The bits of $V$ beyond $t+M$ were unused in the active decisions, so all conditional fair-bit estimates here apply.

On the success event each modified entrance reaches the exact unmodified destination record at the next boundary. Equality holds as a function of the remaining unread bits because the exponents also agree. Reference concentration events over the whole time interval need not be conditioned upon when proving (2). Bound their failures separately and use conditional estimates only on a good past.

## 5. Assembly, readout and space accounting

Use the global launch
$$
                    V+\sum_{\text{gates }j}2^{t_j}3^{-a(j)}C_j(z) , \tag{3}
$$
where $t_j=(j-1)(M+B+P)$ and $a(j)$ is the lower reference exponent at its start. Later corrections only change the continuation at earlier boundaries. By induction (3) runs all controls in order and returns to the reference records with the prescribed permutation of labels. Slot zero starts at the actual launch, so the absolute exponent on its path at any date is exactly its odd count. Other slots are used for the proof.

At the final boundary $t_*=g(M+B+P)$, only two possible reference slots matter by the reversible readout. From those two known records use fresh fair bits to the first tie and the same five-step exception, capping at $(D+1)^2w^8+5$ for the two adjacent designated slots (choose slots zero and one). The gap is at most $2D$ on the reference event. Normalize the distinct endpoints to the desired adjacent pair as above. Concretely all this specifies a replacement of the continuation at $t_*$ by a fixed residue or a fixed rational in $\mathbb Z[1/3]$, plus the free high bits for terminal translation. It thus selects $V$ above the fixed $t_*$ low bits in (3). This works for the two different initial exponents because at the tie the absolute exponents agree, and hence the two endpoints can then be translated together by any desired amount. The terminal count from slot zero is fixed. This gives a clean bit, to which [COMPILER §6](historywork/COMPILER.md) applies. If there are no controls, use a constant program.

Here are the space details that distinguish this construction from storing a polynomial list of evolving states.

1. The reference input $V$ is on the read-only random string. Reconstruct any desired reference gate entrance by an independent scan from time zero. In particular the second gate need not call a subroutine for generating the first. Gate lengths are fixed even though internal movement times are variable.
2. In the chase, [TILT](historywork/TILT.md) gives the full target parity word independently of the intercepts, and hence the common variable by inversion of one affine parity word. For the pair at a stopping date use the prefix of that word, recomputing the corresponding representatives by random-access arithmetic. In a fresh fair segment use the same simulation without tilt. Detect the exceptional pair by exact bit comparison, overriding at most five bits. No storage of a path of polynomial length is needed.
3. At the tie, the displacement has polynomial magnitude on the good event, with a fixed polynomial cap. Use the signed adjacent triple and the affine row substitution of COMPILER. The exchange is supplied with its entire affine launch, count and terminal anchor. No evaluation of the unknown control bit is used. When the two starts before a row are $b+3^u H,b-1+3^u H$ and the row calls for $C(z),C(z)-1$, substitute $H=(C(z)-b)3^{-u}+2^k H'$. The two new intercepts in increasing order are $B_1-1,B_1$, independently of the control value. For the $2R$ prescribed lower evens one may use the zero lower lift and the explicit companion displacement. The return is another call to TILT, targeting the same lower record throughout. Its higher intercept and all inactive slots need no data-dependent evaluation.
4. These are a **constant number** of composable logspace transductions per gate, independent of the number of blocks. For each run of many blocks the one inversion formula in TILT avoids nesting the computation of a previous block. All quantities have polynomial bit lengths, including rational numerators and powers of three in denominators. Access individual bits by rescanning. The affine coefficients of $S$ can also be recovered by evaluating its algebraic expression at zero and the unit vectors and subtracting. This operation evaluates no unknown trajectory answer. Apply the modular arithmetic of COMPILER to (1) and sum (3) by gate index. All low representative choices and cap comparisons can be implemented with integer arithmetic, taking $w$ a power of four, $L$ a power of two, and computing ceilings involving $\sqrt N$ by squaring.
5. Cap all loops and all stored small corrections. Use fixed polynomial reservations of independent random bits for each phase and a dummy output on detected failure. Hypothetical untracked histories need no failure test. The total failure probability, besides NESTED, is at most $O(g w^{-1/2})$ plus the smaller tie, separation, reference and simulation errors. With the stated slack it is below the remaining budget. All bounds use a union over stages and, within the simultaneous reset, over data only where the tails permit it.

In particular the successful reduction uses one fixed positive integer per input, no fresh randomness during its orbit, and the exact binary-length deadline. Generation may rescan its random string. This gives neither a deterministic logarithmic-space generator nor a polynomial-size simulation of unrestricted adaptive circuit evaluation. In particular an adaptive source that **writes a fresh long query bit by bit from earlier answers** need not have a polynomial list of possible queries.

# Large groups of counted mergers at one source

**PROPOSED, conditional on the counted pair estimate (1) in
[Aliases](ALIASES.md).** Force a merger with one distant level.
Every intermediate level then has to touch at least one of the two
outer levels. Averaged over a whole interval of offsets at each
intermediate level, almost all those contacts also give mergers.

## 1. A lower bound at a distant level

Let $X$ have Haar binary digits through $2m$ steps. An ordinary
integer source with that distribution suffices throughout. For
$\sqrt m\le D\le m^{0.6}$ put $Y_*=3^D X$. As in Aliases use the
grade $j+K_t(Y)$ for an arm $Y$ of initial level $j$. Use levels
$0,D$ for the two outer arms. We claim
$$
      \Pr(\text{counted merger of } X,Y_*\text{ by }m)
         \ \ge\ c\exp(-C D^2/m)-O(m^{-0.35}) .                   \tag{1}
$$

Until the grade gap first hits zero, the current pair has the form
$x,3^s x+b$ with $s>0$ its current gap. The lower arm $x$ is Haar
in the unread quotient. At the first parity mismatch the gap walks
by $+1$ or $-1$ according to a fresh fair bit. The decision that a
mismatch occurs is known before reading that bit, since the parity
difference is determined by $b$. Thus the gaps sampled at
mismatches form a simple symmetric random walk
$S_j=D+\epsilon_1+\cdots+\epsilon_j$ until zero. We may extend the
bits and continue with independent signs after hitting zero.

For the waiting time $R$ to the next mismatch, including that step,
the conditional probability of $R>h$ is the probability that
$(3^s-1)x+b\equiv0\pmod{2^h}$. Indeed equal parity itineraries of
length $h$ are exactly equality of the initial binary residues to
that depth. Thus
$$
           \mathbb E[R\mid\text{past}]
              \le 2+v_2(3^s-1)\le 4+v_2(s).                    \tag{2}
$$
The second bound follows by factoring successive differences of
squares, with $v_2(3^s-1)=1$ for $s$ odd and $2+v_2(s)$ for $s$
even. The same expectation bound holds given the past and the
remaining prescribed mismatch signs. The next sign is independent
of the wait and the past, and every subsequent sign is again fair
given the entire preceding record. This also shows that the waits
before zero are finite almost surely.

Take $l=\lfloor m/100\rfloor$ and let $J$ be the first walk index
at zero. We use the elementary estimate
$$
 \Pr\left(\sum_{0\le j<\min(l,J)}v_2(S_j)>2l\right)
                     \ll l^{-1/2}(\log l)^2 .                   \tag{3}
$$
For detail, if $N_q$ counts $0\le j<l$ with $S_j=0\bmod q$ for
a power of two $q\ge2$, then uniformly in the starting value,
$$
      \mathbb E N_q=l/q+O(\sqrt l),\qquad
                  \operatorname{Var}N_q=O(l^{3/2}).
$$
At each time the binomial probabilities on the permitted parity
class are unimodal with maximum $O((j+1)^{-1/2})$. Summing one
residue on that class gives $2/q$ up to this error when eligible,
and zero otherwise. This proves the mean for every length. For
$p_j=\Pr(S_j=0\bmod q)$, condition on a visit and use that mean
for the remaining times. The second moment is
$2\sum_{j<l}p_j(l-j)/q+O(l^{3/2})=l^2/q^2+O(l^{3/2})$
by summation of the prefix means. For large $m$, $|S_j|\le2l$
on the relevant time interval. Summing the $N_q$ for $q\le2l$
bounds the sum in (3), even counting zeros at every one of those
moduli. The sum has mean at most $l+O(\sqrt l\log l)$ and centered
$L^2$ norm $O(l^{3/4}\log l)$, proving (3).

The probability of $S_l\le0$ is at least $c e^{-C D^2/m}$ by
Stirling's bounds, summing over the permitted values in
$[-\sqrt l,0]$ and using $D\le l/4$ for sufficiently large $m$.
These signs give $J\le l$. Outside the event in (3), the conditional
expected elapsed time to zero is at most $6l$ by (2). With conditional
probability at least one half the time is at most $m/2$.

At the first zero the state difference is the difference of the
affine intercepts, since the initial slopes now agree after
propagation. For either arm the intercept through any date $t$ has
expectation $t/4$, so the probability either exceeds $m^5$ at any
time through $m$ is $O(m^{-3})$. At the stopping time test that
the absolute difference is at most $2m^5$ and that the time is at
most $m/2$. On passing these tests the failure probability for a
counted merger by $m$ is $O(m^{-1/2+5/100})$ by Aliases (1) in
the unread quotient. Here one conditions only on the bits through
the stop, without retaining the sign or intercept conditions from
later dates. Together these estimates prove (1).

## 2. Intermediate levels and offsets

Take any fixed real $0\le C_0\le m^6$ and all the arms
$$
       Y_{j,k}=\lfloor3^j(X-C_0)\rfloor+k,\qquad
  D/4\le j\le3D/4,\qquad 0\le k<3^j
$$
with assigned initial level $j$. Let $E$ denote the outer merger
event in (1). For each individual arm,
$$
   \Pr(E,\ Y_{j,k}\text{ has not merged countedly with }X
                           \text{ by }2m)\ll m^{-0.4}.          \tag{4}
$$
On $E$, its grade must have touched at least one outer grade by
$m$. Indeed the differences start with opposite signs, each moves
by at most one per step, and the outer grades end equal. Let $\tau$
be the first touch, allowing no touch by the deadline as a separate
outcome. Every grade difference is a martingale with jumps bounded
by one, since each arm has odd slope in the common unread input.
The probability of a touch before $m^{0.8}$ is $O(e^{-c m^{0.2}})$
by the martingale tail bound and $D\ge\sqrt m$.

Write $Y_{j,k}=3^j X+e$, $|e|\le3^j(C_0+2)$. On meeting a grade,
the state difference is the difference of two intercepts plus
$g_\tau(Y_{j,k})e$. Except with exponentially small probability
the multiplier is $\le e^{-c\tau}$ at every $m^{0.8}\le\tau\le m$,
by the fair count law and a binomial tail. Thus its product with
$e$ is bounded by one eventually. For this arm and the two outer
arms the same intercept estimate as in §1 applies. At the first
touch test the resulting bound $2m^5+1$ on the absolute difference.
Again (1) of Aliases gives counted merger with the touched arm by
$2m$ with the needed probability, testing only information at the
stop. On $E$ the two outer arms are also identical by $2m$.
This proves (4) uniformly in $j,k,C_0$.

In particular, with failure probability $O(m^{-0.4})$, on $E$ we have
$$
      \sum_j3^{-j}\#\{k:\ Y_{j,k}
                   \text{ failed at }2m\}\le D/100 .            \tag{5}
$$
This is the unconditional bound on the event that $E$ holds and
(5) fails. It follows by averaging (4) and applying Markov's
inequality. It requires no simultaneous independence over the
exponentially many offsets.

For ordinary $X$ with $X\ge 10(m^6+2)$, on $E$ and (5), retain
the merged $Y_{j,k}$ which are odd units at three. They are distinct,
since the intervals for successive $j$ do not overlap. Each interval
contains at least $3^j/4$ odd units for large $m$. Hence
$$
                  \sum_{Y\ {\rm retained}}1/Y\gg D/X .          \tag{6}
$$
Every estimate above also holds if the law of the common $2m$
low bits differs from Haar by an exponentially small total variation
error. All merging and contact tests only use those bits. The
arithmetic count of units in the final conclusion holds for each
ordinary realization.

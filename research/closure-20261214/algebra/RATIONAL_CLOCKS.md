# Three inverse clocks near a rational trit target

**Proposed theorem.** At rational trit points the finite maxima from [NO_RAY](NO_RAY.md) obey an arithmetic restriction. Positive exponential growth forces an actual periodic inverse tail. Here we give quantitative versions on **whole cylinders** near rationals with growing denominators. The growth rates on all three clocks come from the same negative cycle. The error bound uses its total log gain, which can be small even when its period is large.

[PR 231, TERNARY_TRACE §5][T] classifies the rational points of infinite stationary trace by the same signed rational map. [SHADOW](../weights/SHADOW.md) gives the exact phase winners at an integer negative cycle. The maximum estimates here are elementary. For the mass estimates we use [PR 231, TRIT_SPECTRUM (2)][S], [TERNARY_TRACE §1][T], and [HEIGHT_TRACE (3)](HEIGHT_TRACE.md) with their dependencies. The packing proof uses the contraction argument of [RAYS](../weights/RAYS.md) on the negative side of a rational lattice.

## 1. Statement

Set $\kappa=\log_3 2$, $\theta=H_2(\kappa)$ with binary entropy in bits, and
$$
                B(d)=d^\theta/\sqrt{\log(2+d)} .
$$
Take a unit $z\in\mathbb Z_3$ with a rational approximation
$$
          z\equiv y=\frac{a}{2^r d}\pmod{3^L},
    \qquad L\ge1,\quad r\ge0,\quad d\ge1,\quad (d,6)=1,\qquad
          E=1+r+\log(2+|a|)+B(d).                                  \tag{1}
$$
Read binary words in inverse order. The legal bits 0 and 1 send u to $2u$ and $(2u-1)/3$ respectively, requiring integrality at three. For a word w let $t=|w|$, $q=q(w)=\#1(w)$,
$$
     A_w=3^q2^{-t},\qquad R(w)=2q-t,\qquad
     M(w)=\max_{v\preceq w}R(v).
$$
Prefixes include the empty word. For the rational y take every legal first r bits. Each resulting state is $b/d$ with integral b. On the signed integer lattice use
$$
                  T_d(b)=\frac{3^e b+de}{2},\qquad e=b\bmod2 .
$$
Collect the negative cycles of $T_d$ containing any of these b. Put
$$
  \alpha=\max\big(\{\kappa\}\cup
       \{\,\text{odd fraction of a collected cycle}\,\}\big).
$$
Only the r bits at **y** enter this definition. The maximum over cycles is a mathematical definition even if deciding nonperiodicity is hard.

Let $U_t,V_j,W_h$ denote the maximum multiplier at z over legal words with, respectively,
$$
             |w|\le t,\qquad q(w)\le j,\qquad M(w)<h .
$$
Include the empty word. All these maxima are finite since a word with $A_w\ge1$ has $q\ge\kappa|w|$ and so $R(w)\ge(2\kappa-1)|w|$.

**Main estimates.** With absolute errors and natural-number clocks in the indicated ranges,
$$
 \boxed{\begin{aligned}
   \log_3 U_t &= (\alpha-\kappa)t+O(E)                       &&(t\le L),\\
   \log_3 V_j &= (1-\kappa/\alpha)j+O(E)                    &&(j\le L),\\
   \log_3 W_h &= \frac{\alpha-\kappa}{2\alpha-1}\,h+O(E)    &&(1\le h\le 9L/22).
 \end{aligned}}                                                       \tag{2}
$$
For the same formulae with masses in place of maxima, add $O(\log(2+t)),O(\log(2+j)),O(\log(2+h))$ to the respective errors. Use
$$
    D_t=\sum_{|w|=t} A_w,\qquad
    \rho_j=\sum_{w\text{ stopped at its }j\text{-th one}} A_w,
    \qquad K^h1=\sum_{w\text{ stopped on first reaching }R=h} A_w ,
$$
always with legality at z. Set $\rho_0=1$.

**Literal periodic segments.** For $\epsilon=\alpha-\kappa>0$ and $t>C E/\epsilon$, every word realizing $U_t$ consists of the first r bits, complete reverse turns of a collected cycle, and a final segment. At least $t-O(E/\epsilon)$ bits are in the complete turns. If we insist on maximizing at length **exactly** t, the same assertions hold on replacing $E/\epsilon$ by $E/\epsilon^2$. The cycle may depend on the optimizer when the approximation varies.

For example, if $E=o(L)$ on a sequence of approximations, the three slopes agree under the displayed transformations up to $o(1)$ at every fixed positive fraction of the allowed scales. If at those scales a fixed positive growth rate holds, the required cycles have period $O(E)$, even when their numerators are unbounded. No single history through successive cylinders is asserted.

## 2. A denominator estimate for negative cycles and paths

For every odd d and every X at least two,
$$
   \#\{b:-X\le b<0,\ b\text{ periodic for }T_d\}
                      \ll X^\theta/\sqrt{\log(2+X)}.                \tag{3}
$$
The same bound counts visits to this interval along any finite simple negative orbit segment. In each case let $N(X)$ count the sites in question. Use $m=\lfloor\log_2 X\rfloor$. The first m parities still specify one residue class modulo $2^m$ since d is odd. At most $O(2^{m\theta}/\sqrt m)$ sites have $q\ge\kappa m-1$ by the binomial estimate with Stirling's formula and the geometric ratio bound on the upper tail. On the other sites after m steps, if still negative, the magnitude is at most $X3^q2^{-m}< X/3$. At periodic points all those images are negative and distinct. On a simple segment discard the last m sites, leaving distinct images on the same segment. Thus
$$
                    N(X)\le N(X/3)+O(X^\theta/\sqrt{\log(2+X)}).
$$
Geometric summation proves (3). In particular the bound is uniform in d.

Every negative periodic magnitude is at least d. Below d, negative magnitudes strictly decrease as long as the path remains negative. In fact there are $O(\log(2+d))$ steps from the first such point until the path becomes nonnegative. While the magnitude m is between $d/2$ and d, the difference $d-m$ increases by a factor at least $3/2$. Below $d/2$ the same holds at an odd step that stays negative, and each even step halves the magnitude. More directly, once $m\le d/2$, the first subsequent odd step either leaves the negative side or brings the magnitude below $d/3$. After that, only even steps can stay negative.

On any simple signed path from c to b, with word multiplier A, we have
$$
                     A(d+|c|)\le \exp(C B(d))(d+|b|).              \tag{4}
$$
Indeed compare the true ratio of $d+|x|$ at a step to the multiplier $3^e/2$. Even steps and nonnegative inputs have no loss. A negative odd departure of magnitude $m\ge d$ costs at most $C d/m$ in logarithm, by the identity
$$
          \frac{d+|T_d(-m)|}{(3/2)(d+m)}
                       =1-\frac{2d}{3(d+m)} .
$$
For smaller magnitudes the ratio is at least $1/3$. Apply the preceding small-magnitude bound and sum (3) over dyadic shells starting at d. The resulting total log loss is $O(B(d))$, proving (4).

On **all** negative cycles together, of least periods P and odd fractions p, this gives
$$
       p>\kappa,\qquad
       \boxed{\displaystyle
          \sum_{\text{negative cycles of } T_d}(p-\kappa)P
                         \ll B(d).}                                \tag{5}
$$
The strict sign follows by multiplying the magnitude factors around each cycle, since each odd factor is smaller than $3/2$. For the bound use the log comparison in (4) through one turn of each cycle, with the simultaneous version of (3). In particular the sum of all periods with $p\ge\kappa+\eta$ is $O(B(d)/\eta)$, without any restriction on the spread of those cycles. The sum in (5) can be taken as a supremum over finite families.

## 3. Extracting the turns

Each of the three maxima in (2) is the same at z and y. A word using at most L ones has identical legality. At the third clock we can restrict to $A_w\ge1$, so
$$
       h>R(w)\ge (2-1/\kappa) q(w)>(9/22)q(w)
$$
for nonempty words, using $\kappa>22/35$.

Invert any such word at y. When its length is at least r, after those first r bits the state is $b/d$, as powers of two have cleared and the inversion is integral at three. Moreover
$$
                     d+|b|\le 2^r d+|a|
$$
by $1+|u'|\le 2(1+|u|)$ at each inversion. Every further inverse step on this lattice is genuine inversion of $T_d$, since the branch with division by three produces an odd numerator when integral, and doubling gives an even numerator.

Starting from b, remove all complete reverse turns on its own cycle before the path departs from it. If b is nonperiodic take none. What remains is simple since a repetition in a deterministic forward system would have forced another initial reverse turn. Nonnegative cycles have multiplier at most one by the affine equation, including the zero cycle. Let I count the removed steps if the cycle is negative, with odd fraction p, and set $I=0$, $p=\kappa$ if no negative turns are removed. By (4), and bounding the r preliminary bits trivially,
$$
                      \log_3 A_w\le (p-\kappa)I+O(E).              \tag{6}
$$
This bound also works on words shorter than r with $I=0$.

For the three clocks use $I\le t,\ p I\le j,\ (2p-1)I\le h+r$ respectively, the last from the prefix immediately after the turns. Both $(p-\kappa)/p$ and $(p-\kappa)/(2p-1)$ are increasing for $p\ge\kappa$. This proves the upper bounds.

If $\alpha=\kappa$ the empty word gives every required lower bound. Otherwise choose r bits bringing y to a fastest cycle, of period P. Each full turn has log gain $(\alpha-\kappa)P=O(B(d))$ by (5). For the bit clock take the r bits followed by as many complete turns as fit. For the odd clock allow r ones for the initial bits and likewise use turns. For the surplus clock allow for the r bits and reserve an additional $P+1$ units so that excursions within the last turn cannot violate the strict cap. Thus we can use at least
$$
     \max\left(0,\left\lfloor\frac{h-r-P-1}{(2\alpha-1)P}
                                                      \right\rfloor\right)
$$
whole turns. In all three cases one may take the empty word if the preliminary bits or the reservation do not fit. The loss in log gain from rounding and reserving is $O(r+(\alpha-\kappa)P+1)=O(E)$ since $2\alpha-1$ is bounded below absolutely. This proves (2).

For any word realizing $U_t$ with $\epsilon=\alpha-\kappa>0$, compare (6) with $\epsilon t-O(E)$ to obtain $t-I=O(E/\epsilon)$. At length exactly t the lower construction uses also a partial reverse turn, losing at most $O(P+1)=O(E/\epsilon)$ by (5) and the one-bit bound. Thus $t-I=O(E/\epsilon^2)$ for these maximizers. This proves the periodic segment assertions.

## 4. Passing to masses

The second mass assertion follows directly from [TRIT_SPECTRUM (2)][S]. For the other two, at fixed length and number of ones, the real intercepts $\beta_w$ of distinct legal words at a common trit target are separated by at least $A_w$. Indeed their numerators with denominator $2^{|w|}$ differ by a multiple of $3^{q(w)}$. Equal intercepts are impossible by lifting to a positive integer target of the indicated trit class and using deterministic iteration from the resulting identical source.

Every intercept at length t lies in $[0,tU_t/2]$, by summing one half of each multiplier before an inverse one. Hence for fixed q the sum of multipliers at length t is $\ll (1+t) U_t$, proving a polynomial upper factor for $D_t$. For the lower bound remove a final one from a nonempty word maximizing $U_t$, leaving a unit state. Such a word cannot end in a zero. For the empty maximum use the initial unit. The remaining length can be filled with a total multiplier bounded below by an absolute constant by the strict mass lower bound of TERNARY_TRACE §1, using the zero string at bounded lengths.

Finally [HEIGHT_TRACE (3)](HEIGHT_TRACE.md) compares $K^h1$ to
$$
              \sum_{u} A_u\Lambda(z_u)
$$
over all legal u with $M(u)<h$ for which $D=22|u|-35q(u)$ attains a weak prefix minimum at the end. Here $\Lambda$ is bounded above everywhere and below on units. Such u have length $O(h)$ since $D\le0$. Their intercepts are bounded by $O(hW_h)$ so the same separation argument gives a polynomial upper factor. For the lower bound start with a word maximizing $W_h$. Remove its final one if nonempty to ensure a unit at every remaining prefix. Take any prefix minimizing D on that shortened word. The discarded tail after this prefix has nonnegative D, hence multiplier at most one. The chosen prefix contributes $\gg W_h$, as required.

## 5. Fixed rational roots

At a fixed rational unit with no collected negative cycle, the maximum at **exact** bit length t in fact tends to zero. Otherwise a sequence bounded below away from zero would have, after the r bits, simple tails starting in a bounded set of lattice sources by (4). The complete nonnegative turns lose a fixed factor less than one whenever present, so their number is bounded as well. With only finitely many sources and a deterministic map, the lengths of the simple tails to the finitely many b are bounded. This is a contradiction.

If $\alpha>\kappa$, an eventually periodic inverse history has odd frequency $\alpha$. Moreover the maximal odd count at exact length t minus $\alpha t$ is eventually periodic. Indeed by §3 only boundedly many bits can lie outside complete turns. There are finitely many choices of these bits, and of the first r bits and the selected cycle. Slower cycles eventually lose. For each remaining choice any number of complete turns can be inserted, and the centered count is constant in that progression of lengths. Taking the maximum gives eventual periodicity. No algorithm to decide nonperiodicity is assumed.

This rational alternative explains why the roots in NO_RAY must be irrational. It leaves open the ordinary positive forward dynamics. At a positive integer y all inverse states are positive and the maximum at exact lengths decays, regardless of whether y later reaches one.

[Rational replay](rational_clocks.py) checks signed lattice inversion and the three clocks on finite cylinders, and checks exact eventual phases at small examples.

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[S]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TRIT_SPECTRUM.md


# A rational obstruction to a mixed-sign entropy shortcut

**Exact finite certificate and written asymptotic deduction.** This is a calibration of the full binary residue model, not an ordinary integer counterexample. It shows why vanishing survivor counts at short clocks do not by themselves support an asymptotic entropy estimate. The coordinator found the rational certificate and the all-completions cylinder bound. Explorer A independently reconstructed that argument and supplied the stronger fair-suffix bound below, which the coordinator then reconstructed. No Lean formalization is claimed.

Write \(Q_H(x)\) for the number of odd inputs in the first \(H\) shortcut steps. The map extends to rational numbers with odd denominator using their binary parity. For
\[
 {\cal A}=\{1,-1,-3,-5,\ldots,-31\},\qquad
 F_H(p)=\{x\bmod 2^H: Q_H(ax)\ge pH\text{ for every }a\in{\cal A}\},
\]
one has, for every \(1/2<p<17/27\),
\[
 \liminf_{H\longrightarrow\infty}\frac{\log|F_H(p)|}{H}
 \ \ge\ \log 2\,\frac{17/27-p}{17/27-1/2}.                 \tag{1}
\]
In particular, at \(p=3/5\), the lower exponent is
\[
                 \frac{8\log 2}{35}=0.1584336412708446\ldots . \tag{2}
\]

## The finite rational witness

Put
\[
                  v=\frac{548440271}{5077565}.
\]
The positive orbit of \(v\) is a cycle of period 27, with 17 odd inputs, whose minimum is \(v>108\). Each of the sixteen negative rational starts \(-av\), for odd \(1\le a\le31\), eventually enters a positive rational cycle with exactly the same grade ratio \(17/27\). These are actual rational trajectories; the intermediate numerator can change sign. Negative ordinary integers do not have that behavior.

The [standalone exact verifier](check_rational_mixed_sign_floor.py) uses only integer arithmetic on the fixed odd denominator. It checks the first repeated numerator, the preperiod and period, the grade count, and a uniform bound on all prefix deficits. Its exact data are:

| Multiplier of \(v\) | Preperiod | Period | Odd inputs per period |
|---:|---:|---:|---:|
| \(1\) | 0 | 27 | 17 |
| \(-1\) | 13397 | 27 | 17 |
| \(-3\) | 13370 | 27 | 17 |
| \(-5\) | 251 | 54 | 34 |
| \(-7\) | 25756 | 54 | 34 |
| \(-9\) | 13370 | 27 | 17 |
| \(-11\) | 15015 | 135 | 85 |
| \(-13\) | 907 | 54 | 34 |
| \(-15\) | 278 | 54 | 34 |
| \(-17\) | 1530 | 54 | 34 |
| \(-19\) | 2460 | 27 | 17 |
| \(-21\) | 25783 | 54 | 34 |
| \(-23\) | 1030 | 108 | 68 |
| \(-25\) | 232 | 135 | 85 |
| \(-27\) | 13424 | 27 | 17 |
| \(-29\) | 4963 | 54 | 34 |
| \(-31\) | 2569 | 108 | 68 |

Since a complete period has zero deficit \(17L-27Q_L\), checking the preperiod and one complete period proves, simultaneously for every listed arm and every \(L\ge0\),
\[
                    27Q_L(av)\ge17L-95794.                  \tag{3}
\]
The maximum 95794 is attained in the \(-21\) arm. The calculation is a finite certificate for (3) at all lengths, not an extrapolation from finite grade averages.

## The binary cylinder deductions

For rationals with odd denominator, \(x\equiv v\pmod{2^L}\) implies that \(ax\) and \(av\) have the same first \(L\) native parities for every listed odd \(a\). This follows by induction: a same-parity shortcut step divides their difference by two and possibly multiplies it by the odd number three.

Choose
\[
                  L=\left\lceil\frac{27pH+95794}{17}\right\rceil.
\]
For all sufficiently large \(H\), one has \(L\le H\). Every one of the \(2^{H-L}\) residues modulo \(2^H\) in that single \(L\)-bit cylinder has already accumulated at least \(pH\) odd inputs on every arm by time \(L\). The remaining bits cannot subtract odd inputs. Thus \(|F_H(p)|\ge2^{H-L}\), giving the weaker lower rate \(\log2(1-27p/17)\) for \(0<p<17/27\).

For \(p=3/5\), this gives the explicit inequality
\[
 |F_H(3/5)|\ \ge\
 2^{\left\lfloor(4H-478970)/85\right\rfloor}
                 \qquad (H\ge119743).                       \tag{4}
\]
The large starting threshold explains why the coordinator's separate exact search through \(H=26\), which found no survivors for these arms, has no asymptotic force.

To obtain (1), the unused bits can contribute their usual grade rather than being discarded. Put \(r=17/27\), fix
\[
             \frac{p-1/2}{r-1/2}<\lambda<1,
             \qquad L=\lceil\lambda H\rceil .
\]
Condition on the same rational cylinder. For each arm separately, its state at date \(L\) is an odd affine function of the remaining \(H-L\) input bits. Indeed its coefficient is \(a3^{Q_L(av)}\), which is odd even when \(a<0\). Therefore its suffix grade has exactly the binomial distribution with parameters \(H-L\) and \(1/2\). The suffixes need not be independent across arms.

Since \(r\lambda+(1-\lambda)/2>p\), a fixed positive grade margin remains after accounting for the constant deficit in (3). The elementary binomial exponential tail bound and a union bound over the seventeen arms show that a \(1-O(e^{-c_\lambda H})\) fraction of the \(2^{H-L}\) completions belongs to \(F_H(p)\). Consequently the lower entropy rate is at least \((1-\lambda)\log2\). Letting \(\lambda\) decrease to \((p-1/2)/(r-1/2)\) proves (1). This argument uses the fresh marginal of every arm and does not assume independent suffix streams.

## Effect on the proposed closing target

The [global-closure worklog](GLOBAL_CLOSURE_WORKLOG.md#mixed-signs-and-a-possible-entropy-route) records an open sufficient target with exponent strictly below
\[
             \epsilon_+(B)=\log2-\frac35\log(3+1/B),
\]
when all nonstandard positive odd states are at least \(B\). Since
\[
 \epsilon_+(B)<\log2-\tfrac35\log3
       =0.0339798073590794\ldots
       <\tfrac8{35}\log2,                                    \tag{5}
\]
the seventeen-arm strict entropy target at \(p=3/5\) is **false for every \(B>0\)**, regardless of how large a finite verification range is available. The last strict comparison can also be checked without decimal approximations: it is equivalent to \(3^7>2^9\).

For comparison, the weaker all-completions estimate alone would have ruled out only \(B\le146\); the verifier retains the exact integer comparisons at 146 and 147. Explorer A's fair-suffix strengthening removes that restriction. The certificate does not rule out changing the tested multipliers, using a threshold at least \(17/27\), or incorporating the size of the least positive representative instead of counting the entire residue space.

The distinction about source size is concrete. If \(2^L>5077565X+548440271\), no positive integer \(x\le X\) lies in the rational cylinder: its membership would force \(5077565x-548440271\) to be a multiple of \(2^L\) of absolute value less than \(2^L\), hence zero, but \(v\) is not an integer. Thus the entropy population used in the obstruction can be wholly absent from the actual small-source interval.

The missing result is still an ordinary positive-source estimate strong enough to exclude a bad component. The rational cylinder is a lower bound on the full residue model and supplies no such exclusion. It eliminates the specified proposed entropy shortcut rather than merely leaving that shortcut unproved.

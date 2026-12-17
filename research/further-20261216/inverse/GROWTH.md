# Repeated recovery from the following clocks

**Proposed written strengthening of the jump lower
bound.** Use the law of [Chronology §§1–4](CHRONOLOGY.md),
the estimates [Raw (1),(16)](../bands/RAW.md), and the
inputs used for the preliminary jump estimates of
[Thermal §4](THERMAL.md). We give a direct version of
the elementary prediction in [Shadow §2](../sieve/SHADOW.md).
We do not need the stronger sparse prediction result or
the subpower inverse-record hypothesis for this argument.
Logs are base two.

## 1. The exponent

Use the notation of Chronology with b large enough for
both Raw bounds, taking parameter one in Raw (16).
Put
\[
       r=(\log 3)/3,\qquad u=1-r,\qquad
       \xi=\frac{\log(7.05/6.05)}{\log(1/u)}
                                    =0.20356\ldots .
\]
For all sequences of maximal increments as in Chronology
and all sequences of prefix lengths \(s\le n\) with
\(\log^2(s+2)/\log(N+2)\to\infty\), the **same law**
satisfies
\[
                  \boxed{\displaystyle
            \liminf \frac{\log B_s}{\log s}\ \ge\ \xi .}         \tag{1}
\]
In particular this applies at the full length n.
If no such sequence of maximal increments exists the
assertion is vacuous. It is a necessary condition under
unboundedness of the record masses.

## 2. Causal entropy from a future interval

Let \(P_j\) denote the full history through j, consisting
of the initial sign and the clocks and labels on
\([0,j)\). Use
\[
 \begin{split}
  R_j &= H(a_{-1})+
         \sum_{i<j}H(a_i\mid P_i,C_i),\\
  K_j &= \sum_{i<j}\mathbb E
                   D(\mathcal L(C_i\mid P_i)\Vert\pi),\qquad
  T_j = K_j+V_j ,
 \end{split}
\]
where the sums start at zero and \(V_j\) is the expected
negative log mask sum in Chronology. The chronological
chain rule and the last inequality accompanying
Chronology (3) give
\[
                    R_j\ge T_j-O(\log(N+2)).                     \tag{2}
\]
In fact \(H_j-D_j=R_j-K_j\). We have two comparisons
uniformly in j,
\[
       B_j\le T_j+C_b\log(N+2),\qquad
       T_j\le C_b(B_j+\log(N+2)).
                                                                    \tag{3}
\]
Use Raw (16) for the first, allowing the initial sign,
and Gaps (11) from Thermal §4 for the second with a
small coefficient on \(K_j\).

Fix a real \(c>1/u\). Use consecutive intervals
\([0,j),[j,t)\) with \(t=\lceil c j\rceil\le n\)
and \(j\ge(\log(N+2))^2\). Write F for the entire
second interval of clocks and labels. The recovery
inequality is
\[
                        R_j\le I(P_j;F)+O_c(\log(N+2)),            \tag{4}
\]
where I denotes mutual information. We justify it
including the clock terms.

The clock test is
\[
                         \prod_{i<t} Q_{C_i}<M^{t-j}.             \tag{5}
\]
Its failure requires a fixed positive deviation of
the mean grade on the first t clocks, by the choice
of c. The proof of Chronology (10) and its probability
bound (9) show that failure has probability at most
\(C(N+2)^2 2^{-c' t}\) for constants depending on c
and the fixed model. In particular the probability
times t is bounded.

Besides F supply the initial sign, total grade on the
first j clocks, and a failure flag. On failure supply
the labels on the first j clocks too. These data E
have entropy \(O_c(\log(N+2))\). Given F and E one
can obtain each prefix label from the earlier history
and the current clock. Indeed, consider two possible
continuations of those data which first disagree in
the label at i before j with a common current clock
and common past at i. On failure the labels were
given. Otherwise for \(i\le l\le t\) define
\[
                  Z_l=Q_{[i,l)}x_l-Q'_{[i,l)}x'_l .
\]
One has \(Z_i=0\) and \(Z_{i+1}\) is a nonzero integer
of absolute value less than \(Q_{C_i}\), by the lift
equations and the common choice of half-open phase
representatives. Every later \(Z_l\) stays nonzero
modulo \(Q_{C_i}\), by
\[
         Z_{l+1}=MZ_l+Q_{[i,l)}a_l-Q'_{[i,l)}a'_l .
\]
From date j on the two additive terms cancel. This
uses the total prefix grade in E, the common past
before i and the second interval F. Consequently
\(|Z_t|\ge M^{t-j}\), contradicting (5) by centering.
This proves the claimed causal recovery.

Expand \(I(P_j;F,E)\) by the initial label and then
in chronological order, at each date taking the clock
before the label. Each label contributes its full causal
entropy because its remaining conditional entropy is
zero. The clock contributions are nonnegative. Thus
\(R_j\le I(P_j;F,E)\le I(P_j;F)+H(E)\), proving (4).

## 3. Accounting for the information already in the future

Put \(S=H(a_{[j,t)}\mid C_{[j,t)})\). Let \(D'\) be the
divergence of this second clock list alone from its
reference product. The chain rule gives
\[
   I(P_j;F)= S-D'-(R_t-R_j)+(K_t-K_j).
\]
Indeed expand \(H(F)-H(F\mid P_j)\), subtracting the
same expected negative reference log probability from
both terms. Inserting (4) cancels \(R_j\) and yields
\[
           R_t\le S-D'+(K_t-K_j)+O_c(\log(N+2)).
\]
Apply the proof of Raw (1) to the second interval
only, with its past including \(P_j\). The initial
phase of that interval is known in the past and is
nonzero. The entropy S does not give this past.
There is one saving in the coefficient of K. In Raw
§3 the cost of supplying the endpoint precision is
bounded by \(O(b)+K/2\). The random excess precision
is a function of **just the clocks of this interval**,
with reference second exponential moment at most 12.
The same argument bounds this cost by \(O(b)+D'/2\).
This changes \((4.5+\epsilon)K\) in Raw (8) to
\((4+\epsilon)K+D'/2\). Leave the other arguments,
including the absorption using Raw (16), unchanged.
We conclude
\[
  S\le 6.05(K_t-K_j)+D'/2+6.2(V_t-V_j)+O(\log(N+2)).
\]
The negative \(-D'\) from the information identity
pays this extra term. Hence by (2),
\[
                 T_t\le 7.05(T_t-T_j)+O_c(\log(N+2)).            \tag{6}
\]
All these quantities are evaluated under the original
single law, so (6) can be iterated.

Take \(j_0=\lceil(\log(N+2))^2\rceil\) provisionally.
To ensure a sufficiently large initial value of T, instead
start the iteration at
\[
   j_* = \left\lceil
     2^{\sqrt{\log(s+2)\sqrt{\log(N+2)}}}
                   \right\rceil .
\]
The hypothesis of (1) implies \(j_*\ge j_0\) for large N,
\(\log j_*=o(\log s)\), and
\(\log^2 j_*/\log(N+2)\to\infty\).
By Chronology (5) and (3), \(T_{j_*}/\log(N+2)\to\infty\).
Apply (6) successively with dates \(j\mapsto\lceil c j\rceil\)
as long as they stay at most s. For a sufficiently large
fixed \(C_c\), the quantity
\(T_j-C_c\log(N+2)\) increases at least by the factor
\(7.05/6.05\) at each step. There are
\((1-o(1))\log s/\log c\) steps, by summing the bounded
rounding errors in the geometric progression. Since
\(T_j\) is nondecreasing and (3) holds, we obtain
\[
          \liminf\frac{\log B_s}{\log s}
                   \ge \frac{\log(7.05/6.05)}{\log c}.
\]
Decrease c to \(1/u\) to prove (1).


**Finite checks.** [check_chronology.py](check_chronology.py)
checks the causal recovery rule, the character identity
of Chronology, the three-even extension in Tilt and the
strict crossings in Real Packet. See
[chronology_checks.txt](chronology_checks.txt) for the
counts. These checks use exact integers and do not test
the limiting entropy argument.

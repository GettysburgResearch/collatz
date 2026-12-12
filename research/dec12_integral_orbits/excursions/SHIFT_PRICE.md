# Using the local odd frequency at the unpredictable dates

**Proposed theorem.** Use \(T(2x)=x,\ T(2x+1)=3x+2\).
Fix a nonempty binary word W and a constant B. Take N consecutive
distinct positive states bounded by \(N^B\). For an integer A, a
hit means an odd state containing W, read from high to low, wholly
in the band \([A,A+C]\) numbered from the units bit. Only actual
digits count. Write
\[
 \gamma=\log_2 3,\quad c=\gamma-1,\quad
 \delta=1-1/\gamma,\quad H(r)=-r\log_2 r-(1-r)\log_2(1-r).
\]
For a real \(m\ge1\) put
\[
       z_m=\min_{0<r<1}\frac{c(m+1)+r}{H(r)},\qquad
                         B_m=\frac{z_m}{c\delta}.
\]
Suppose \(B<B_m\). There exist constants \(C,\eta,\epsilon>0\)
such that for all sufficiently large N the following hold.

* If m is an integer, take **any** \(m+1\) distinct integers in
  \([0,\eta\log_2 N]\). At least one positive difference A gives
  at least \(\epsilon N\) hits.
* If \(m=1+1/k\), k a positive integer, take any positive integer
  q with \((k+1)q\le\eta\log_2 N\). At least one of
  \(A=kq,(k+1)q\) gives at least \(\epsilon N\) hits.

In particular for \(B\le7.488638\) this covers **every**
\(1\le A\le\eta\log_2 N\). It includes \(A=0\) after increasing
C by one. At \(B=10\) it covers at least one of \(q,2q\),
and at \(B=13\) one of \(q,2q,3q\). The number m in the second
part is a packing factor, so a pair such as \(2q,3q\) needs no
assumption on q being a good or bad shift.

| m | Certified lower bound for \(B_m\) |
|---|---:|
| 1 | 7.488638 |
| 4/3 | 8.418679 |
| 3/2 | 8.881577 |
| 2 | 10.264128 |
| 3 | 13.011508 |
| 4 | 15.745671 |
| 5 | 18.472532 |
| 6 | 21.194926 |

[REVERSE](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/bands/REVERSE.md)
and [DIFFERENCES §4](DIFFERENCES.md) charge one bit per date
requiring a forward letter, and separately upper bound reverse
branching. The same dates contribute to both budgets. High
forward entropy requires a local odd fraction near one half,
where reverse branching per even step is below its maximum.
We keep the **same** frequency in both counts.
The inverse estimate used here comes from [BINARY](../independent/BINARY.md)
within this packet. This argument does not require a stationary
ternary dimension formula.

## 1. Which letters must be sent?

Suppose a conclusion fails. As in DIFFERENCES §4, take a
sequence of widths tending to infinity, shifts \(A=o(\log N)\)
in the indicated list and \(o(N)\) hits at every listed shift.
Use the **common** mask M there, including its neighborhoods of
the ends. This uses the finite circle test derived from
Furstenberg's topological theorem. Recall the resulting properties.

1. M has \(o(N)\) changes and encloses \(o(N)\) odd departures.
   On the cyclic list set
   \[
        U=\{t\notin M:t-A\in M\ \text{for every listed A}\}.
   \]
   The U indicator also has \(o(N)\) changes. On a forward
   window the entire parity word is determined by the mask and
   its needed translates, the marked ones, the parities at U
   and an initial \(o(\log N)\) parities. This is the predictor
   of DIFFERENCES §§2,4, with the displacement of the observation
   window already included in M.
2. For one fixed choice from the list there are a fixed odd
   positive D and a precision \(b=o(\log N)\), tending to infinity.
   On every unmarked step the centered representative
   \(r_t\equiv D x_t\bmod2^b\) satisfies
   \[
                2r_{t+1}=3^{e_t}r_t+D e_t,\qquad e_t=x_t\bmod2 .
   \]
   On marked steps the previous remainder is recovered from
   the next one using this identity modulo \(2^b\) and the
   supplied parity. These equations are needed only off the join.

We have \(|M|\ge m|U|\). For integer m this is the disjoint
translate count of DIFFERENCES. For the pair put
\(V=U-kq\subset M\). For \(x\in U\), the string
\(x,x-q,\ldots,x-kq\) leaves U by its last point. Write y
for the last member before its **first** exit. Then
\(y-(k+1)q\in M\setminus V\). This point and the number
of steps from x to y, in \([0,k-1]\), recover x, proving
\(|U|\le k(|M|-|U|)\).

## 2. A flat subword with given terminal remainder

Use pieces of length n having q ones, with \(q/n\to r\) and
all partial one counts differing from their linear interpolation
by \(o(n)\) uniformly. The number of parity words on an
unmarked piece at a given terminal remainder is at most
\(2^{nP(r)+o(n)}\), where one can use
\[
 P(r)=
 \begin{cases}
   \max\{H(r)-\gamma r,\ r\log_2(1/r)\} &0\le r<0.18,\\
   H(r)-\gamma r &0.18\le r<1/2,\\
   (1-\gamma r)_+ &1/2\le r\le1 .
 \end{cases}                                                      \tag{1}
\]
At zero take \(P=0\). At \(r\ge1/2\) use the real interval:
at fixed q every initial remainder is within
\(O_D(n2^{\max_{j\le n}(j-\gamma Q_j)})\) of
\(2^n r_{\rm end}/3^q\), where \(Q_j\) counts earlier ones.
Each initial integer gives at most one word, since D is odd.

For \(0<r<1/2\), discard the initial segment through the
\(v_3(D)\)-th odd step, empty for \(3\nmid D\). Its parity
word has polynomially many possibilities, but it might be
long. To avoid any uniformity issue, under the assumed positive
slope and flatness that length is \(o(n)\). The resulting
remainder is divisible by \(3^{v_3(D)}\), as are all later
ones. Dividing by D gives a legal inverse address on ternary
integers with a common terminal, even if the signed integer
representatives were negative. Apply BINARY (1) to the remaining
flat word, converting nats to bits. In the second branch there
one can use \(3^r-1\ge r\). On \([0.18,1/2]\) we have
\(1-r\le3^{-r}\) by concavity of \(\log(1-r)+r\log3\)
and the endpoint checks. This proves (1).

## 3. Pricing both descriptions at the same slope

Put \(z=z_m\). We claim for all slopes
\[
       P(r)\le c(1-r),\qquad
       (z-1)H(r)+P(r)\le c(m+1-r).                              \tag{2}
\]
For \(P=H-\gamma r\) the first inequality follows from
\(\max_r(H(r)-r)=\log_2(3/2)=c\), and the second is the
definition of z. On \([0,0.18]\) the other price
\(r\log_2(1/r)\) is at most 0.45 and \(H(r)<0.7\).
Use \(0.5849<c<0.585\) and
\(1< z\le c(m+1)+1/2\) to get both inequalities.
For \(1/2\le r\le1/\gamma\) the width price gives the first
bound from \(1-c<1/2\). In the second use \(H\le1\) and
\(r\ge1/2\). For \(r\ge1/\gamma\) use
\(m+1-r\ge(m+0.2)H(r)\), by separating at \(r=0.8\)
and using \(H(0.8)<0.8\) on the upper portion.
This also suffices since \(c-1/2<0.2c\). The price inequalities
hold at the limits from either side of the break points.

For use on arbitrary long unmarked subwords of constant U status
we give a uniform version. Fix a small tolerance \(\rho>0\).
If every partial discrepancy is at most \(\rho n\), at a given
grade q and terminal remainder the reverse log count is at most
\[
 n\big[c(1-q/n)+u\{cm-(z-1)H(q/n)\}+\epsilon_\rho\big]+O_\rho(1),\tag{3}
\]
where u is the U indicator and \(\epsilon_\rho\to0\).
Indeed failure of such a bound would yield \(n\to\infty\),
\(\rho\to0\) and a convergent subsequence of slopes contradicting
(1)–(2). Without the terminal constraint, the forward log count
for \(u=1\) is at most \(nH(q/n)\), by binomial counting.

To apply (3), split each unmarked constant-status run at a
prefix violating the tolerance. Do this on all offending pieces
in parallel until their total length is at most a \(\rho\)
fraction of that run. There are \(O(\rho^{-3})\) rounds,
since each nonfinal round increases the length-weighted mean
square slope by at least \(4\rho^3\). This follows by expanding
the variance of the two child slopes. The number of pieces
per run is bounded in terms of \(\rho\). The remaining bad
pieces can be charged at one bit per letter in either direction.

## 4. Recovering a date

Use a uniformly random length \(L=\lfloor B\log_2 N\rfloor+1\)
window, with the cyclic convention of DIFFERENCES. Its parity word
determines the date on nonwrapping windows by the parity bijection,
distinctness and the height bound. Its entropy is therefore at least
\(\log_2 N-o(L)\). Wrapping windows have probability \(O(L/N)\)
and can be sent literally.

For precision about overhead, first cut all runs at a regular
grid of mesh \(\lfloor\sqrt L\rfloor\), then apply the splitting
above to each unmarked run between the cuts. Use this one global
partition for both descriptions. At fixed \(\rho\) there are
\(o(N)\) boundaries. In the random window the mask, U, marked
one indicators, boundaries and bad-piece indicators cost
\(o(L)\) entropy, by the sparse change or sparse indicator
bound of DIFFERENCES. Include the needed mask padding of
\(o(L)\) positions. Send grades on the complete pieces as
well. The expected sum of their \(\log_2(1+n)\) costs is
\(o(L)\) by concavity and the expected \(o(L)\) count.
Two partial boundary pieces can be sent literally.

Let F be the average over all N dates of \(u H(q/n)\) on
good unmarked pieces, zero elsewhere. The forward description
from §1 gives
\[
          1/B\le F+O(\rho)+o(1).
\]
Supply each required substring in full at the indicated
forward price, with the first \(o(L)\) letters literal.
For the reverse description start from the final remainder
in b bits. Charge (3) on good complete unmarked pieces and
use the supplied parity on marked dates. A decoded unmarked
word and terminal remainder specify its initial remainder
uniquely. Conditional entropy can therefore be bounded in
this order by the indicated log counts. Averaging and adding
\((z-1)\) times the forward bound gives
\[
 \frac zB\le
  c\left(1-\frac{\#\{\mathrm{odd}\}}N-\frac{|M|}N+
                         m\frac{|U|}N\right)+O_m(\rho+\epsilon_\rho)+o(1).
\]
The omitted marked ones number \(o(N)\). Dropping bad pieces
from the nonnegative combined budget costs only \(O_m(\rho)\).
The odd proportion is at least \(1/\gamma-o(1)\), since
the total logarithmic correction to the multiplicative steps
is \(O(\log N)\) by distinctness and the endpoint logs are
\(O_B(\log N)\). Use \(|M|\ge m|U|\) and then let \(\rho\)
decrease to zero. This contradicts \(B<B_m\).

## 5. Checks and limitations

[ShiftPrice.lean](ShiftPrice.lean) verifies the two-delay packing
inequality and the linear combination of the two budgets.
[Disjoint.lean](Disjoint.lean) checks the integer-m packing.
The coding and asymptotic arguments are written proofs.
[check_shift_price.py](check_shift_price.py) uses rational series
bounds for the table. For \(B_*\) in the table set
\(z_*=B_*c\delta\). A tangent to H at x bounds H by
\(-(1-r)\log_2(1-x)-r\log_2 x\). The script verifies
\(z_*\) times this line is strictly below \(c(m+1)+r\)
at both endpoints. It also checks the elementary constants.

The result only forces one good difference among the stated
choices. At unrestricted polynomial heights the frequency
question for one prescribed small shift remains open.

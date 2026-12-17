# Equal intercepts at the first inverse contraction

**PROPOSED written results.** This is a reduction of **escape**. It
does not exclude any nontrivial positive cycle. Sections 1–4 are
elementary. The stronger quantitative reduction in §5 explicitly
assumes the prescribed-target merger result of PR 242 and hence its
own inputs. None of the upper bounds below excludes escape.

Use the shortcut
\[
  T(v)=(3^b v+b)/2,\qquad b=v\bmod 2,
\]
on positive integers. For a segment of t steps from x to y let
\[
  q=\#\text{odd departures},\qquad A=3^q/2^t,\qquad
  T^t x=Ax+\beta,\qquad
  \frac{Ax}{y}=\prod_{\text{odd departures }v}\frac{3v}{3v+1}.
\]
We keep **the real affine intercept** \(\beta\) as an exact dyadic
rational. It is not its representative at either small prime.

For each positive integer y consider segments ending at y with
\(t\ge1\), \(A\le1\) and **every nonempty proper suffix**
having multiplier strictly above one. These are stopped at the first
multiplier at most one when read in reverse. Write \(M_y(b)\)
for the number of these segments with \(\beta=b\), and put
\[
  N_\delta(y,H)=\#\{b\ge\delta y : M_y(b)\ge H+1\},
             \qquad 0<\delta<1,\quad H\in\mathbb Z_{\ge0}.
\]
The tests are finite. The following are consequences of the proofs.

* For every y and H,
  \[
    N_\delta(y,H)\le 2y\,3^{-H}.                               \tag{1}
  \]
* On any escaping orbit, for some fixed \(\delta>0\), there
  are record endpoints y meeting every sufficiently large octave
  such that
  \[
    N_\delta(y,\lfloor c\log\log\log y\rfloor)\ge1              \tag{2}
  \]
  with an absolute \(c>0\). The coincidence can be required to use
  consecutive odd counts. In fact its starts, after removing some
  initial halvings, are \(X,3X,\ldots,3^H X\) for a single odd X.
  The weak growth rate in (2) allows a short elementary proof.
* **Conditional on the input in §5**, along the same record endpoints
  there exist positive constants \(c,c_0,C\) such that
  \[
    N_\delta(y,H)\ge c_0 y\,3^{-H}
          \exp(-C H^2/\log y)\qquad (1\le H\le c\log y).          \tag{3}
  \]
  In particular the elementary upper bound has the correct order for
  **all** \(H\le\sqrt{\log y}\) there. Given \(0<\epsilon<1\)
  the number of distinct intercepts with at least
  \(c_\epsilon\log y\) contacts each is at least \(y^{1-\epsilon}\)
  for all sufficiently large such y.
* Conversely, even \(N_\delta(y,0)\ge1\) at unbounded y for
  a fixed \(\delta>0\) implies escape of one ordinary integer.

Thus the one-word question admits a version asking for a deficit in
the number of repeated **exact** intercepts. For example, conditional
on the input in §5, no positive escape is equivalent to
\[
  \liminf_{Y\to\infty}\,
     \max_{Y\le y<2Y}
        \frac{3^{H(y)}}y N_\delta(y,H(y))=0
    \quad\text{for every }0<\delta<1,\qquad
               H(y)=\lfloor\sqrt{\log y}\rfloor .               \tag{4}
\]
It would suffice to check a sequence of positive \(\delta\)
tending to zero. **Open step.** A proof of the upper estimate
in (4) has to improve on divisibility alone. The lower bound is
allowed by (1), and no independence of the coincident starts is
available.

## 1. What is being counted

The first step of a stopped path is even. Apart from the single
halving segment this follows by dividing its total multiplier by
that of the remaining suffix. We have
\(1/2\le A<1\). Equality to one is impossible, since
\(2^t\ne3^q\). Thus every start x lies in
\[
               y-\beta < x\le 2(y-\beta).
\]
Every strict intermediate state lies below y, since its suffix has
multiplier above one and nonnegative intercept. No two departures
can be equal. Otherwise the endpoint would be on a cycle already
traversed by the segment, giving a proper suffix from y to y with
multiplier below one. Indeed, if equal departures occur at
\(i<j<t\), then \(T^{t-(j-i)}x=y\). This also shows that for fixed y
there is at most one stopped segment from each x. We have \(t\le y\)
since the last \(t-1\) departures are distinct in \([1,y-1]\).

At a common intercept b we have
\[
                2^{-t}3^q x=y-b .
\]
Consequently q and \(v_3(x)\) sum to a fixed integer. At fixed q
the multiplier restriction gives just
\(t=\lceil q\log_2 3\rceil\) for \(q>0\) and \(t=1\)
for \(q=0\). The start is then fixed as well. In a group of
size \(H+1\), some start is therefore divisible by \(3^H\).
Distinct groups use distinct starts in \([1,2y]\), proving (1).

There is a useful converse description of the arithmetic in one
group. If \(b>0\) write \(b=B/2^s\) with B odd. Removing the
initial \(k=v_2(x)\) even steps leaves exactly s steps, since the
first remaining step is odd and the integer numerator of its
composed intercept stays odd. Hence
\[
               3^q (x/2^k)=2^s y-B .
\]
All the odd parts of the starts are powers of three times one
fixed integer prime to six. They arrive at y at the same shortcut
time after removing the initial halvings, with the corresponding
odd counts adjusted by the powers of three. Only a subset of
the possible powers need occur.

## 2. A bounded state on any macroscopic contact

On a finite path with distinct departures, uniformly in its length,
\[
      \sum_{\text{departures }v\ge U}1/v\ll U^{-.02}
                          \qquad (U\ge2).                         \tag{5}
\]
Here is the elementary dyadic-shell argument, also used for infinite
simple paths in the recent corrected-height work. In a shell
\([L,2L)\) let \(k=\lfloor\log_2 L\rfloor\), discarding at most
k final departures to allow k-step lookahead to another departure.
For a segment with at most \(.6k\) odd steps the k-step endpoint
is at most \(2L3^{.6k}2^{-k}+(3/2)^k<L^{.98}\) for large L,
by summing the geometric bound on the affine intercept. These
endpoints are distinct. In the other case the binomial bound gives
at most \(2^{h_2(.6)k}\) words, where \(h_2\) is binary
entropy in bits and \(h_2(.6)<.98\). Each fixes a single residue
modulo \(2^k\), giving at most three starts in this shell. Indeed
the two lifts of one parity prefix modulo the next power of two
have opposite next parities by the odd numerator of the slope.
Summing the resulting reciprocal bound over dyadic shells gives (5).

If \(\beta\ge\delta y\), the product formula gives
\[
  \log(1/(1-\delta))
       \le\sum_{\text{odd departures }v}\log(1+1/(3v))
       \le\tfrac13\sum_{\text{departures }v}1/v.
\]
By (5) a bounded positive state must occur, with a bound depending
only on \(\delta\). At unbounded y a **single** bounded state
therefore sees infinitely many different forward endpoints. Its
orbit escapes every fixed bound by determinism. This justifies the
ordinary converse including possible finite paths around cycles.

## 3. An elementary construction of equal intercepts

For any positive odd m prime to three and any \(H\ge1\) there are
an odd X, a time s and a count Q such that
\[
  T^s(3^h X)=m,\qquad Q_s(3^h X)=Q-h
                            \quad (0\le h\le H),                 \tag{6}
\]
where \(Q_s\) counts the odd departures through the s steps. We can
take \(s\le 3^{2\cdot64^{H+1}}\). This uses only existence.
The stronger, much shorter mergers in PR 242 provide a separate
input in §5.

Choose X one low bit at a time, starting with its odd bit. When t
bits have been chosen, write \(X=b+2^t z\) with
\(0\le b<2^t\). Each arm at step t has the form
\[
              3^{p_h}z+c_h,\qquad p_h=h+Q_t(3^h X).
\]
Every fresh bit flips each next parity. Once two formulas have
equal coefficients and constants they stay equal.

First match the exponents of two arms. If their difference is a
positive d, the difference of their slopes has 2-order
\(r=v_2(3^d-1)\). One can choose z so their values differ
modulo \(2^{r+1}\), since the difference changes by an integer
of 2-order exactly r when z increases by one. Let j be the 2-order
of this chosen difference. Fixing the first j bits of z forces
j common parities, then a mismatch. The mismatch persists for
either choice of bit j because the slopes have even difference.
Use that bit to give the smaller exponent the odd step. This
reduces d by one in at most \(1+r\) steps. For odd d the value
of r is one, and for even d it is \(2+v_2(d)\), by repeatedly
factoring differences of squares. Since
\(\sum_{j\le d}v_2(j)\le d\), at most \(4d\) steps suffice
to match the exponents.

At equal exponents, order the two values as \(u,u+D\), with
constant \(D\ge0\). Even positive D can be halved by giving
both an even step. If \(D\equiv1\pmod4\), take u odd with
the next value even. The two parity words are then 10 and 01
and the new difference is \((3D+1)/4\). If \(D\equiv3\pmod4\),
take \(u\equiv2\pmod4\), giving 01 and 10 and new difference
\((3D-1)/4\). These operations preserve equality of exponents.
For \(D>1\) each reduces D by a factor at most \(4/5\).
For \(D=1\), take \(u\equiv4\pmod8\). The two values then
coincide after three steps with one odd departure apiece.
All congruences on u are available since its slope in the
unread quotient is odd.

If the exponent tie is at date l, then
\(D<(3/2)^l\), since the linear parts in X are equal and both
intercepts are nonnegative and less than \((3/2)^l\). Hence
the tie can be completed to a merger by date \(6l+3\), using
\(2\log(3/2)/\log(5/4)<4\). Merging one additional arm at a
time with the zeroth arm thus replaces t by at most
\(6(t+4(t+H))+3=30t+24H+3\), since \(d\le t+H\).
Starting at one, after H mergers we have \(t\le64^{H+1}\).

The common endpoint on this binary class is \(3^Q z+C\),
where \(Q=Q_t(X)\le t\) and C is positive and prime to three
by the initial odd step. Also \(C<2\cdot3^t\), by applying
the elementary growth bound to b. The powers of two generate all
units modulo \(3^Q\). For instance \(v_3(4^{3^j}-1)=j+1\)
follows by cubing, which gives the required order. Choose
\(L\ge 2t+2\) with \(2^L m\equiv C\bmod 3^Q\), at cost at most
\(2\cdot3^{Q-1}\) above that lower bound. Taking
\(z=(2^L m-C)/3^Q\) and appending L even steps proves (6).
The displayed bound on s follows from \(s=t+L\).

## 4. Raising the same intercept to a record endpoint

Start on an escape at a positive odd ternary unit m. Such a state
occurs after an odd step and its following halvings. Write
\(y=T^n m\), \(G_n=3^{Q_n(m)}2^{-n}\). On the escape
the states are distinct, so (5) and the product formula imply
\[
        G_n/y\longrightarrow c_m>0,\qquad G_n\to\infty.
\]
Take successive strict records of \(G_n\), including
\(G_0=1\) in the comparison. Their ratios are at most \(3/2\),
so the corresponding y increase and meet each sufficiently large
octave. Every nonempty suffix of one such record path has
multiplier above one. Its intercept \(\beta_n\) satisfies
\(\beta_n/y\ge\delta=1/(3m+1)\) by the first odd departure.

Prepend the arms of (6) to the record path. Their total multipliers
are \(G_n 3^{Q-h}2^{-s}\), and the common intercept is
\[
           b=\beta_n+G_n(m-3^Q 2^{-s}X)\ge\delta y .             \tag{7}
\]
If \(G_n>2^s\), every nonempty suffix of each combined path has
multiplier above one. Prepend even steps until the multiplier
first falls below one. This preserves its intercept, and each h
gives a distinct stopped segment by the different counts.
Since \(G_n\asymp_m y\), the time bound in §3 allows
\(H=\lfloor c\log\log\log y\rfloor\) with c sufficiently
small. This proves (2). No statistical input is needed.

## 5. A conditional lower bound matching the divisibility count

The only outside input in this section is the following consequence
of [PR 242, TARGET (1)–(3), fixed-scale construction](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/TARGET.md).
Its proof depends in particular on LINEAR, BLOCK and a result
attributed there to Weaver–Wren 48. This section treats the
consequence as a hypothesis. The elementary merger in §3 does
not establish the required cardinality.

**Input.** For fixed odd ternary unit m, all sufficiently large X
and \(1\le H\le c'\log X\), there are at least
\[
              a_m X\exp(-K H^2/\log(X/m))                          \tag{8}
\]
distinct odd \(u\in[X,2X)\) for which (6) holds with u in place
of the launch X. The clock pair \((s,Q)\) can depend on u,
but satisfies
\[
  s\le5.1\log_2 X,\qquad 3^Q 2^{-s}\ge c'_m/X .                     \tag{9}
\]
Indeed use the prescribed odd bit in the fixed-scale construction,
where the odd count Q is within \(O(\sqrt{\log(X/m)})\) of
\(\log(X/m)/\log(4/3)\), the ordinary step count is \(s+Q\)
and \(m2^s3^{-Q}\) is between X and \(2X\). Then
\(s/\log_2 X\to2/\log_2(4/3)<5.1\).
The construction can retain \(h=0,\ldots,H\) with additive
offset zero, dropping its other arms.

**Elementary peak estimate.** There is an absolute \(b>0\) such
that, outside \(O(X^{1-b})\) integers \(v\in[X,2X)\), one has
\[
       3^{Q_i(v)}2^{-i}<1\qquad
       (\tfrac13\log_2 X\le i\le5.1\log_2 X).                     \tag{10}
\]
Here is a direct proof of the fixed-deviation version of the usual
block estimate. Write \(L=\log_2 X\), \(\gamma=\log_2 3\) and
\(\lambda=1-\gamma/2\). First control the parities through
\(\lfloor4L\rfloor\) in 80 blocks with boundaries
\(n_j=\lfloor jL/20\rfloor\). For any prescribed
\(0<\epsilon\le.02\), at the end of any fixed number j of
blocks the relative exceptional count for
\[
     \max_{i\le n_j}|Q_i(v)-i/2|>\epsilon L
\]
is \(O_{j,\epsilon}(X^{-b_{j,\epsilon}})\) for some positive
exponent. Induct on j, the empty case immediate. For the step
use a smaller fixed tolerance \(\eta<\epsilon/2\) through
\(n=n_{j-1}\). At each admissible count q there, write
\(A=3^q2^{-n}\). We have
\[
  AX\ge 2^{(1-4\lambda-.02\gamma)L}>2^{.13L},
                 \qquad A\le 2^{\gamma\eta L}.
\]
By subtracting the counts for any two prefix lengths, every suffix
through n has multiplier at most \(2^{2\gamma\eta L}\).
Thus \(T^n v=Av+O(L 2^{2\gamma\eta L})\).
Taking \(\eta\) small enough, these integer images are in a common
interval of length at most \(3AX\), and any one has at most
\(O(1+L2^{2\gamma\eta L}/A)\) preimages among the retained
starts for this q. The interval exceeds a period of the next
block's parity words, since that block has at most \(L/20+1\)
bits. Counting the residues in complete periods and using a
binomial tail bound summed over the prefix lengths of the block
gives at most
\(O(AX L e^{-c_1\epsilon^2 L})\) possible images
with some new block count off its mean by \(\epsilon L/2\).
Multiplying by the preimage bound and summing over
\(O(L+1)\) counts q gives a power saving once
\(2\gamma\eta\log2<c_1\epsilon^2/2\). This completes the
induction. With \(\epsilon=.02\), the log multiplier in bits
is at most \(-\lambda i+.02\gamma L\), negative for
\(i\ge L/3\). From date \(\lfloor4L\rfloor\) the possible
extra growth through \(5.1L\) is at most
\((1.1L+1)\log_2(3/2)\) bits, still leaving a negative bound.
This proves (10).

For the earlier dates, let u be uniform integral in \([X,2X)\).
For each h the low \(\lfloor L/2\rfloor\) bits of \(3^h u\)
have probabilities at most twice uniform for large X, since
\(3^h\) is odd. Under uniform bits the multipliers have mean one
and form a nonnegative martingale by the parity bijection. Thus
for any \(D>0\),
\[
   \Pr\left(\max_{i\le L/2} 3^{Q_i(3^h u)}2^{-i}\ge D\right)
                         \le 2/D .                              \tag{11}
\]
This is the elementary maximal inequality obtained by stopping
at the first crossing. For \(h\le H\le c''\log X\) with
\(c''\) small, applying (10) on the full interval of length
\(3^h X\) and summing over h excludes at most
\(O(X^{1-b/2})\) centers u. Indeed the factor \(3^H(H+1)\)
is absorbed by decreasing \(c''\), and
\(\log_2(3^H X)/3\le(\log_2 X)/2\). On all other centers,
every arm satisfies (10) throughout the late part of (9).

**Choosing the scale.** Fix the record y of §4, and set
\[
       X=\eta_0 y 3^{-H}\exp(-B H^2/\log y).
\]
First take \(B>2K+1\), then \(\eta_0>0\) sufficiently small
depending on the constants and m. Reduce c in (3) so that
\(\log(X/m)\ge\tfrac12\log y\) for large y and the bounds on H
above hold. For each supplied center u the full multiplier of
its h-th arm followed by the record satisfies
\[
       D_h=G_n 3^{Q-h}2^{-s}
             \ge c''_m (y/X)3^{-h}>1
\]
by (9) and the choice of \(\eta_0\). Every nonempty suffix
starting within the incoming arms has multiplier above one if
all their prefix multipliers are strictly below \(D_h\).
For the early prefixes use (11) at the displayed **lower bound**
for \(D_h\), before restricting to the supplied centers. Summed
over h this costs a fraction
\[
         O_m(X3^H/y)=O_m(\eta_0\exp(-B H^2/\log y)).
\]
The late prefixes cost a further \(O(X^{-b/2})\).
The first cost is less than one quarter of the fraction in (8)
by taking \(\eta_0\) small, and the second is as well for large
y by reducing c further so \(2K c^2<b/4\).

As in §4, prepend halvings to each retained arm to obtain stopped
paths sharing (7), now with u in place of X. Distinct retained
centers give distinct intercepts. Indeed they are odd parts of
starts in their group, so centers in the same group differ by
a power of three, impossible in one half-open octave. We have
therefore proved (3) with \(C=B+2K\) and a positive \(c_0\).
Taking H a small enough multiple of \(\log y\) proves the
\(y^{1-\epsilon}\) assertion. Formula (4) follows from (3)
and §2.

**Scope check.** In (6) the equal intercepts alone imply
\(2^s m=3^Q X+C\) for every arm, with exactly the same
integer C. Their fixed-launch normalizations
\(2^s m/(3^{Q-h}3^h X)\) coincide identically. A separation
bound for two different normalized offsets of *one* launch
cannot be applied to these coincidences.

## 6. Finite evidence and boundary cases

Run
`python -B check_contacts.py --max-y 2000000 --forward-y 10000 --arms 20`
in this directory. In a bounded run the inverse enumeration checked
3,376,406 stopped segments, with a separate forward enumeration
agreeing through \(y=10{,}000\). The first endpoints setting a
new positive-intercept multiplicity record were

| Endpoint | Multiplicity | Starts |
| ---: | ---: | --- |
| 2 | 1 | 2 |
| 350 | 2 | 440, 660 |
| 125252 | 3 | 126306, 168408, 224544 |
| 638468 | 4 | 654288, 736074, 872384, 981432 |

For the last row the common intercept is
\(1509938269388153/4398046511104\), and the respective odd
counts are 29, 27, 30 and 28. Thus even very precise coincidences
can occur at positive endpoints. The script also constructs binary
mergers through H = 20, and routes the small cases through H = 3
to targets 1, 5, 17 and 101. These checks give no asymptotic bound.

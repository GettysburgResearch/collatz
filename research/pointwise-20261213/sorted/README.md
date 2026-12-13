# Counting four adjacent ranks by the sizes of their second differences

**PROPOSED written theorem with integer checks.** Consider a primitive
cycle of distinct positive odd integers
\[
    2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\in\mathbb N,\quad a_i\ge1 .
\]
Let \(p\) count the odd states, \(s=\min_i x_i\), \(X=\max_i x_i\)
and \(A=\sum_i a_i\). Assume \(X<4s\). Our main estimate is
\[
 \boxed{\qquad p\le 2^{270} L^4 M^{13/18},\qquad
   M\le 2s/p,\qquad L=\lceil\log_3(4M)\rceil .\qquad}                 \tag{1}
\]
Here \(M\) is the first gap in the sorted list defined below. We assume
the finite strict convexity criterion in §1, \(s\ge 2^{16}\), and
\(L\ge64\). The proof requires no external number-theory input under
these finite hypotheses.

Consequently
\[
 \log_2 p\le \frac{13}{31}\log_2 s
                  +\frac{18}{31}(271+4\log_2 L) .
\]
The exponent \(13/31=0.41935\ldots\) is useful with **explicit constants**.
For comparison, [PR 237, PROJECTED](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/period/PROJECTED.md)
already gives the stronger *asymptotic* exponent 0.38344 on a larger
class, with an ineffective input.

**SOURCE-QUALIFIED consequence.** The existing
[continued-fraction certificate](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/cycles/LONG_CLOCK_EXCLUSIONS.md)
for denominators through \(2^{33,554,432}\) and the small-height input
specified in §6 give
\[
       1<s\le2^{80,000,000}\quad\Longrightarrow\quad X>4s .
\]
The [earlier outlier theorem](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/PHYSICAL_OUTLIER_OCCUPATION.md)
gives a stronger spread and occupation conclusion through
\(2^{77,000,000}\). The argument here reaches the larger upper endpoint
by a different count at exactly fourfold spread. Using the longer
[clock bound](../energy/README.md#1-the-clock-comparison) in this
packet as input extends the endpoint to \(2^{119,000,000}\) in §6.
This proves no all-height exclusion.

## 1. Rank order and the size of curvature

We use [PR 229, ORDER, finite theorem](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
For clarity, the finite criterion and argument are recalled here.
Write
\[
 \gamma=\log_2 3,\qquad \rho=A/p,\qquad e=A-p .
\]
The cycle product gives \(0<\rho-\gamma<1/(2s)\), in particular
\(1.5849<\rho<1.5851\). Each odd state has a unique lift
\(Y=c x\in[2s,4s)\), with \(c=1\) or \(2\). Sort the lifts, indexed
by \(0\le r<p\), and extend \(Y_{r+p}=2Y_r,\ c_{r+p}=2c_r\).
Thus \(Y_0=2s,\ c_0=2\).

Folding the numerator \(3Y_r+c_r\) of each step into the same interval
divides it by \(2^{b_r}\) with \(b_r\in\{1,2\}\), and the sum of these
windings is \(A\) by telescoping tag exponents. The numerators increase
strictly and the last is less than twice the first. Thus the images
of the \(e\) final ranks have winding two and precede the other images.
The successor is \(\sigma r=(r+e)\bmod p\) with
\(b_r=1+\mathbf1_{r+e\ge p}\). This permutation is transitive, and
\[
   2Y_{r+e}=3Y_r+c_r,\qquad
   b_r=1\ \Longrightarrow\ c_r\le c_{\sigma r}\quad (r<p).
\]
The implication follows from \(2^{b_r} c_{\sigma r}/c_r=2^{a_i}\ge2\)
at the date of rank \(r\).

Set \(D_r=Y_{r+1}-Y_r,\ H_r=D_{r+1}-D_r\).
The **finite criterion** is \(p>1\) and, for some integer \(m_0\ge0\),
\[
  D_{e-1}<2^{m_0},\qquad
  2\le te\bmod p\le p-2\quad (1\le t\le m_0+1).                    \tag{2}
\]
Then all \(H_r>0\). Indeed
\[
   2^{b_r} H_{\sigma r}=3H_r+c_{r+2}-2c_{r+1}+c_r .
\]
Away from \(p-2,p-1\) the error has absolute value at most two.
At these two exceptional ranks it lies in \([1,4]\) and \([-5,-2]\)
respectively, with divisor four. At least one \(H_r>0\) since
\(\sum_{r<p}H_r=D_0\). If the conclusion fails, going from positive
to nonpositive must land at \(H_{e-1}=0\). If a negative term occurs,
also \(H_{e-2}=0\).

Follow the four ranks at offsets \(-2,-1,0,1\) about \(e\) for
\(m_0\) updates. By (2) the ranks stay fundamental, with a common
divisor at each update. In the negative-term case the four labels
are in arithmetic progression. Its gap must be even since no label
is divisible by four, so the four tags coincide and the progression
persists. Otherwise the last three are in progression. Their tag
second difference is even and nonnegative by the update. It cannot
be two, since \(2,1,2\) is impossible for three terms in progression
modulo four. Thus the tags coincide and that progression persists
as well. This forces \(2^{m_0}\mid D_{e-1}\), a contradiction.

In particular, with \(M=D_0\),
\[
  M=D_0<D_1<\cdots<D_{p-1}<D_p=2M,\qquad
  p\le M,\qquad \sum_{r<p}D_r=2s,\qquad \sum_{r<p} H_r=M .        \tag{3}
\]
The last equality lets us specify **two** consecutive second
differences by quite short words. We use the strict increase in
(3) again to recover the rank from just one gap.

## 2. The calendar and admissible letters

In chronological time, pair each winding one with the two following
it, producing a letter \(R\) of length two. Each remaining two is a
letter \(T\) of length one. There are no adjacent ones since
\(e>p/2\). Put \(d=2e-p,\ U=p-e\). The letter \(T\) occurs at ranks
in \([U,e)\), exactly the twos preceded by a two. The rank after
a \(T\) is in \([0,d)\). Each \(R\) increments the rank by \(d\),
until it first reaches \([U,e)\). As \(2d<U<5d/2\), the number of
such \(R\)'s is two or three. Three can occur only from an initial
rank below \(U-2d\), and the next initial rank is then at least
\(3d-U>U-2d\). Consequently each doubled lap can be partitioned
into blocks consisting of **two** consecutive returns, with the
three possibilities
\[
                 RRTRRT,\qquad RRTRRRT,\qquad RRRTRRT .             \tag{4}
\]
Fix one such partition, periodic with period \(2p\). Each block
has length at most twelve dates.

Follow four adjacent ranks \(r,r+1,r+2,r+3\) for some number of
dates, from base rank \(r\). Provided the base and all three offsets
remain fundamental including at the last arrival, the four
trajectories share all windings. On a letter \(c\) the lift of
each obeys
\[
 B_c Y'=G_cY+\text{constant}+z ,
 \qquad
 (B_R,G_R,\mathcal A_R)=(8,9,\{0,2,5\}),\qquad
 (B_T,G_T,\mathcal A_T)=(4,3,\{0,1\}),                            \tag{5}
\]
where \(z\in\mathcal A_c\). Indeed, on \(R\) the two tag bits
\(c_i-1,c_{i+1}-1\) are \(00,01,11\), and the coefficients are
three and two. The constants are five on \(R\) and one on \(T\).

Record one symbol per letter, the triple of signed differences
\[
     v=(z_1-z_0,z_2-z_1,z_3-z_2)
          \quad(z_j\in\mathcal A_c),
\]
counting each distinct triple once. This includes one all-zero
symbol. Put \(E(v)=(v_2-v_1,v_3-v_2)\) for \(v=(v_1,v_2,v_3)\).
The three gaps transform by \(B_c D'=G_cD+v\), where \(D\)
denotes their vector. The two adjacent curvatures
\(h=(H_r,H_{r+1})\) transform by
\[
                          B_c h'=G_ch+E(v).                       \tag{6}
\]
A raw single date outside a complete block can be recorded by its
four tags, at most sixteen possibilities, with the same difference
updates.

## 3. A small table of powers

For a block \(w\) write \(Q_w=\prod_{c\in w} B_c\). A string of
signed symbols prescribes one initial residue \(h\bmod Q_w\)
componentwise by (6), since each \(G_c\) is odd. Equivalently,
run (6) backwards modulo \(Q_w\) from the terminal zero. The
initial residues are precisely those for which all intermediate
curvatures are integral, by reversing the congruences or by
successively cancelling the factors \(B_c\).

Let \(F_w(t)\) count strings prescribing \(t\in(\mathbb Z/Q_w)^2\),
and let \(S_j(w)=\sum_t F_w(t)^j\). The table is computed by
[check.py](check.py).

| \(w\) | \(\log_2 Q_w\) | \(S_3(w)\) | \(S_4(w)\) |
|---|---:|---:|---:|
| \(RRTRRT\) | 16 | 614617686729 | 8553123016597 |
| \(RRTRRRT\) | 19 | 97367619483711 | 2041420703716803 |
| \(RRRTRRT\) | 19 | 90760306893945 | 1810933218520037 |

Thus with \(u=18/5\), Hölder and the integer comparison
\(S_3(w)^2 S_4(w)^3<Q_w^{13}\) give
\[
               \sum_t F_w(t)^u < Q_w^{u-1} .                       \tag{7}
\]
For every realized block \(1\le F_w(t)\le 2^{|w|}\), with length
in dates. Indeed for fixed input residues at a single letter
there are at most three admissible signed triples on \(R\) and two
on \(T\), by enumeration. Apply (6) successively.

Here is the computation of the integer moments in the table.
For \(j\) copies track the quantity \(\sum_t\prod_i F_w(t+\eta_i)\),
starting with all offsets zero. Strip the first letter \(c\) of
\(w\), splitting \(t=x+B_c y\) with
\(x\in\{0,\ldots,B_c-1\}^2\). For each copy choose any signed
triple \(v_i\) making
\[
       \eta'_i=\big(G_c(x+\eta_i)+E(v_i)\big)/B_c
\]
integral. The rest of the word receives \(G_c y+\eta'_i\).
Since \(G_c\) permutes the remaining residues by multiplication,
the new moment for the suffix uses offsets \(\eta'_i\). Sum over
\(x\) and the choices in all copies. The empty suffix has value
one. A common translation, a permutation of copies and a
simultaneous interchange of the two coordinates preserve the
moment. The last symmetry follows by reversing the four digits,
which exchanges the two errors. These reductions keep the finite
calculation small. For a final \(RT\) the script builds the table
of \(F_{RT}\) by direct enumeration. It evaluates the translated
product sum by expanding each factor in binary and counting
intersections of the resulting sets of residues. The script also
compares the recurrence with direct enumeration on short words.
Run with Python 3.10 or newer and assertions enabled.

~~~sh
python3 -B check.py
~~~

## 4. Reading one short part and one long part

Let \(\alpha=1-1/u=13/18\), and suppose \(p\ge M^\alpha\), since
otherwise (1) follows already. Set
\[
        m=\lceil L/u\rceil+\lceil\log_3 L\rceil+12,\qquad
        V=L M^{1/u} .
\]
Here \(m<L\) for \(L\ge64\).
Use all \(2p\) possible starts on the doubled lap. A start is good
when the four adjacent ranks stay fundamental on dates \(0,\ldots,L\)
relative to the start and both initial curvatures are at most \(V\).
For each of the \(L+1\) dates at most three base ranks fail per lap.
By (3), at most \(2M/V\) further ranks fail the size test.
The total number of bad starts per lap is at most
\[
       3(L+1)+2M/V\le 3p/L ,
\]
since \(p\ge M^\alpha>(3^{L-1}/4)^\alpha\ge3L(L+1)\).

A good start is read on two parts, the first \(m\) departures
and the remaining \(L-m\) departures. Use the blocks of (4)
contained wholly in each part. Record the at most 22 uncovered
dates of each part by their four tags per date. A complete
record on the first part prescribes the initial vector \(h\)
modulo \(2^{\sum_{j<m} b_j}\), by (6). Here and below the index
\(j\) counts dates from the chosen start. For any \(\ell\)
consecutive windings,
\[
     \ell\rho-1 < \sum b_j < \ell\rho+1
\]
by the floor formula for rotation. Thus the modulus is at least
\(3^m/2>V\). This identifies the two actual curvatures at the start
and therefore also those at the end of the first part. The record
on the **whole** interval prescribes the first gap modulo
\(2^{\sum_{j<L} b_j}\ge3^L/2>M\). By (3) this identifies the
base rank. In a doubled lap each fixed record, including the
calendar, is therefore used at most twice.

Give each covered block with initial residue \(t\) weight
\(F_w(t)^{u-1}\) on the first part and \(1/F_w(t)\) on the second.
Give uncovered dates weight one. Write \(W_i\) for the resulting
product at a good start \(i\). For a fixed calendar and placement
of blocks the total weight of all records used is at most
\[
                    16^{44}\, 2^{(u-1)(\rho m+1)} .               \tag{8}
\]
Indeed the weighted count on a first-part block is (7).
Their combined exponents \(\log_2 Q_w\) sum to at most
\(\rho m+1\). Once a first part has been read, the initial
curvatures for the next date are known. Whenever a second-part
block is reached, (6) permits at most \(F_w(t)\) choices, each
of weight \(1/F_w(t)\). For each choice the next curvatures are
then determined. This proves (8) including the uncovered dates.

Specifying the calendar from 12 dates before through 12 dates
after the interval costs at most \(L+25\) choices by cutting the
initial phase at the thresholds of its successive floors.
It identifies the \(T\)'s in and just outside the interval.
The choice of which alternating \(T\)'s end blocks costs at most
two more choices. With the multiplicity two above, (8) gives
\[
            \sum_{\rm good} W_i\le
                 4(L+25)\,2^{176+(u-1)(\rho m+1)} .               \tag{9}
\]

## 5. Cancelling the charges on the actual cycle

At any absolute block start of the doubled lap let \(f=\log_2 F_w(t)\)
from the actual four ranks if all offsets are fundamental through
the block. Use \(f=0\) otherwise. Thus \(0\le f\le |w|\). Assign
to **every** start \(i\), good or bad, the score
\[
      Z_i=(u-1)\sum_{\text{first-part blocks}} f
                       -\sum_{\text{second-part blocks}} f .
\]
This agrees with \(\log_2 W_i\) on good starts.
Over all starts a block of length \(j\le12\) receives total
coefficient
\[
    (u-1)(m-j+1)-(L-m-j+1)=um-L-(u-2)(j-1)\ge0 .
\]
This uses \(L-m\ge12\). Hence \(\sum_i Z_i\ge0\).
Each discarded score is at most \(3L\), and the proportion
discarded is at most \(3/L\). The average score on good starts
is at least \(-9/(1-3/L)>-10\). By the arithmetic-geometric mean
inequality the left side of (9) is at least \(p\,2^{-10}\).

Finally \(\rho m<\gamma m+1\) since \(m<L<2s\).
Using \(m\le L/u+\log_3 L+14\) and \(3^L\le12M\) we get
\[
 p\le 2^{194}(L+25)\,3^{(13/5)m}
    \le 2^{270} L^4 M^{13/18}.
\]
For the last inequality use \(L+25\le2L\),
\(3^{(13/5)14}<2^{58}\), and \(12^{13/18}<8\).
This proves (1).

## 6. An explicit height range

We separate the period estimate from the computational input.
Put \(z=\log_2 s\). Assume
\[
 \begin{gathered}
    65536\le z\le 2^{27},\qquad
    K\ge 100,\qquad 220+(13/31)z\le K,\\
    \|t\gamma\|> 2^{-32}/t\qquad (1\le t\le 2^K,\ t\text{ an integer}).
 \end{gathered}                                                     \tag{10}
\]
The double bars denote distance to an integer. Then \(X>4s\).

Suppose otherwise, so \(X<4s\) by oddness. We have \(p>2^{100}\).
Indeed \(p\le2^{100}\) in (10) would force
\(s<2^{32}p^2\) by \(0<A-p\gamma<p/(2s)\). For (2) take
\(m_0=\lceil z\rceil+2\), so \(D_{e-1}<2^{m_0}\).
If any tested residue were \(0,\pm1\bmod p\) then
\[
     \|t\gamma\| \le 1/p+t/(2s)
       < 2^{-32}/t\qquad (t\le m_0+1<2^{28}),
\]
impossible. This verifies strict convexity, giving \(M\ge p\)
and \(64\le L<z\). Thus (1) yields
\[
     \log_2 p\le (13/31)z+(18/31)(271+4\log_2 L)
                < (13/31)z+220 ,
\]
since \(L\le\log_3(8s)+1\le (2/3)z<2^{26.5}\). Thus \(p\le 2^K\).
Apply (10) at \(p\) to obtain \(z<32+2\log_2p\),
contradicting \(z\ge65536\).

Taking the earlier
[LONG_CLOCK_EXCLUSIONS, (1)](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/cycles/LONG_CLOCK_EXCLUSIONS.md)
as an external premise gives (10)'s clock bound with
\(K=33,554,432\), since \(14,465,969<2^{32}\).
This covers \(65536\le z\le80,000,000\).

Alternatively assume the large instance of
[the clock comparison, (1)](../energy/README.md#1-the-clock-comparison)
from [clock_bound.py](../energy/clock_bound.py). Multiplying its
inequality by the denominator gives (10)'s clock bound with
\(K=50,000,000\). Since
\(31\cdot220+13\cdot119,000,000=1,547,006,820<31K\), we obtain
\[
      65536\le\log_2 s\le119,000,000
                   \quad\Longrightarrow\quad X>4s .
\]

For smaller minima we use the earlier
[EXACT_FINITE_FOUR](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/creative/EXACT_FINITE_FOUR.md),
which in turn uses [Bařina's verification](https://doi.org/10.1007/s11227-025-07337-0).
The consequence for nontrivial cycles is conditional on those
external computations and the written arguments of their sources.

**Boundary.** There is no bound here on all the partial quotients
of \(\gamma\). The proof of (1) needs four consecutive ranks with a
common calendar at almost every date, small *positive* curvatures
in total, and recovery of the rank from its first gap. An arbitrary
unclosed trajectory in the same physical interval need not satisfy
these requirements. Cycles reaching the next dyadic level can have
a third tag, invalidating both the convexity argument and (5).

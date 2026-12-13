# Sampling several intervals before taking a difference

**PROPOSED written theorem with an exact integer and rational certificate.**
Let s be the minimum of a positive primitive odd Collatz cycle,
with least odd period p and
\[
             2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1.
\]
Along any sequence with \(s\to\infty\),
\[
 \boxed{\quad \#\{i:x_i\ge4s\}=o(p)
  \quad\Longrightarrow\quad
  \limsup\frac{\log p}{\log s}<0.382408.\quad}                      \tag{1}
\]
The same upper exponent applies to the length of a segment of
distinct odd states with all states at least s and a vanishing
proportion at or above \(4s\). No irrationality measure is
required for (1). There is still a gap to \(1/3\).

The comparison is with the bound 0.38344 in
[PR 237, PROJECTED](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/PROJECTED.md).
There the two paths in a new difference agree on one interval
of a fixed length. Here we condition on a random collection of
intervals. We use both the entropy of these observations and
the amount of information gained on adding another interval.
The latter gives an inequality involving the *same* mismatch
frequencies as in the carry estimate. One difference at a time
suffices. We also bound the cost of an arbitrary subset of free
letters using the last two preceding letters.

## 1. The family

All logarithms are binary. Put
\(\gamma=\log 3\), \(N=\lfloor\log_3 s\rfloor\).
For arbitrarily large fixed integers L we use a family on
\(l=LN\) dates. The states \(X_i\) of each path are integers
of absolute value at most \(8s\), with distinct final states
across paths. There are bits \(w_i\) such that every pair satisfies
\[
 2^{b_i}(X_{i+1}-Y_{i+1})=3(X_i-Y_i)+w_i(X)-w_i(Y).
\]
The positive windings are common, with
\(B_i=\sum_{j<i} b_j=\gamma i+O(1)\). Apart from
\(o(N)\) exceptions the calendar is the mechanical word of
increments of \(\lfloor u+i\gamma\rfloor\). We require that
at the exceptional dates the bits are fixed. In the template,
pair winding one and the following two into a letter R.
Unpaired twos are T. A cut letter at either end may be frozen.
Use the following alphabet, with the accumulated powers of two
and three and the set of nonzero signed digit differences.

| Letter | Allowed words | \(b_c\) | \(m_c\) | \(D_c\) |
|---|---|---|---|---|
| R | 00, 01, 11 | 8 | 9 | \(\{\pm2,\pm3,\pm5\}\) |
| T | 0, 1 | 4 | 3 | \(\{\pm1\}\) |

A fixed letter has just one allowed word. We permit any set of
additional fixed letters. The term *free* refers to the remaining
ones, even when the actual family uses a proper subset of the
alphabet there. Write \(\tau_c\) for the number of free letters
of type c divided by l. At the initial application
\[
          \tau_R=2-\gamma+o(1),\qquad \tau_T=2\gamma-3+o(1).
                                                                    \tag{2}
\]
The R digit for bits \((a,b)\) is \(3a+2b\). On either letter the
signed differences, including zero, are distinct modulo \(m_c\).
Each nonzero difference specifies the ordered pair of words.

Here is the reduction for the segment statement. If the segment
has M states, we may assume \(M\ge s^{1/3}\) on a subsequence,
since shorter segments already have the required upper bound.
For each odd state put \(Y_i=2^{g_i} x_i\in[2s,4s)\) and
\(v_i=\log(Y_i/(2s))\). The equations are
\[
 v_{i+1}=v_i+\gamma+\epsilon_i-b_i,\quad
 0<\epsilon_i=\log(1+1/(3x_i))\le1/s,\qquad
 b_i=a_i+g_i-g_{i+1},\qquad
 2^{b_i}Y_{i+1}=3Y_i+2^{g_i}.
\]
In particular \(b_i\in\{1,2\}\). A low state, meaning
\(x_i<4s\), has \(g_i=0,1\), and its tag \(2^{g_i}\)
is \(1+w_i\) for a bit w. A winding one forces
\(g_i\le g_{i+1}\).

All but \(o(M)\) launches have low endpoints on their l-step
windows and only \(o(N)\) high states there, by averaging.
The partial winding sums differ from the floors of
\(v_{\rm start}+i\gamma\) at \(o(N)\) positions, uniformly
by equidistribution of the irrational rotation and
\(l/s\to0\). There are \(O(l)\) template words and
\(2^{o(N)}\) choices of the exceptions, altered floors and high
positions by the binomial bound. A run of j high states starts
with grade \(-1\), and the internal increments
\(1+g_{i+1}-g_i\) are nonnegative with sum at most \(j-1\).
There are at most \(4^j\) possibilities. Keep a largest
class, freezing also all letters touched by those exceptions.
This leaves at least \(M2^{-o(N)}\) launches. Subtract the
folded states of one reference path from every path. All the
differences are integers, by induction forward from the initial
low state in the ring of dyadic rationals and backward from
the final low state in the ring of rationals of denominator
a power of three. The high tags cancel. We can set their
bits to zero. Final states are distinct by odd parts. This
gives the family above. A lap of a primitive cycle gives the
cycle version.

## 2. A carry estimate with prescribed silent intervals

For an interval U write \(m_U=3^{|U|}\) and \(b_U\) for the
corresponding power of two. The integer carry of any digit string
is formed by \(C_{UV}=m_V C_U+b_U C_V\), starting at zero
with the individual letter digits above. Its absolute value
is \(O_L(Nm_U)\) for bounded digits, by winding balance.
On each free letter give the signed digit zero weight 1 and
every nonzero signed digit weight \(w_c>0\). On fixed letters
keep only zero with weight 1.

Let \(R_U(d)\) be the histogram modulo \(m_U\) of differences
of carries of **two** independent signed strings on U, with
product weights. Use an integer \(k\ge2\). Suppose
\[
   \log\sum_d R_U(d)^k
       \le(k+1)\sum_{i\in U} e_i+o(N)                               \tag{3}
\]
on every interval, with uniformly bounded charges. For arbitrary
free sets take \(e_i=U_c\) at the start of each free letter
of type c, zero elsewhere. For the initial family we can instead
use a constant charge \(e_i=U_*\) per date. Section 5 supplies
both choices. A bounded number of cut letters never matters.

Let P be any union of a bounded number of disjoint intervals of
total length \(tN+O(1)\), \(0\le t\le0.8\). Let H be the final
difference of any pair of paths with identical bits throughout P.
By reduction modulo three H specifies all the signed digits back
to the start. We allow any probability law on such H. With
\(q_c\) its mean mismatch probability per free letter of type c,
and zero contribution for absent types, we have
\[
 \frac{\mathsf H(H)}N\le
       (1-t)\left(\frac{1}{l}\sum_i e_i +\sum_c\tau_c V_c q_c\right)
               +O(1/L)+o(1),\qquad
         V_c=-\frac{2k}{k+1}\log w_c.                              \tag{4}
\]
Here and below constants may depend on the fixed number of
intervals. Limits take s to infinity before L. For clarity,
we give details of the extension of PROJECTED §1.

Take any window J disjoint from P consisting of \(2k\) consecutive
pieces of length \(h=\lfloor (1-t)N/(k+1)\rfloor\).
Split them into two sets A and B of k pieces each. In the group
\(\mathbb Z/3^l\), impose
\[
  2^{B_l}H\equiv\sum_{[a,b)} 3^{l-b} 2^{B_a} C_{[a,b)}
                                           \pmod {3^l},
\]
where the intervals are the pieces, the intervals of P with
carry zero, and the remaining intervals of the complement.
On J use signed strings with their weights. For every other
unprescribed interval allow all integers in place of its carry,
with a triangular weight \((1-|u|/R)_+\) of integer radius
twice the carry bound, rounded up. Give H such a weight of
radius \(32s\). Each actual H contributes at least a fixed
multiple of its J weight. The auxiliary transforms are
nonnegative by autocorrelation. Fourier inversion and Cauchy
between A and B against their product bound the total by the
geometric mean of two moments. In the A moment replace the
carries on A by differences of two signed strings, and set
those on B to zero. The other moment exchanges A and B.
One may permit the cut bits independently on both sides of
any boundary with bounded weights and bounded cost.

Fix the **integer** difference of carries on one A piece.
There are only \(2^{o(N)}\) possible lists of H and all
interval carries in this moment. Indeed, realize the auxiliary
carries by errors of size \(O_L(N)\) on their respective
intervals. To do so read the last error in \(\{-1,0,1\}\)
by reduction modulo three, subtract its term and divide by
three, iterating as far as the first date which absorbs
the remaining integer. Winding balance bounds the magnitude
divided by the power of three of the remaining length by
\(O_L(N)\) at every step. The congruence gives an integral
trajectory \(2^{b_i} y_{i+1}=3y_i+d_i\) ending at H, since
the powers of two are units modulo three.

Two witnesses with final difference in absolute value between
\(N^4\) and \(s^{1-\epsilon}\) would give a difference trajectory
everywhere nonzero, of size \(O_L(s^{1-\epsilon}+N^2)\).
On the fixed piece replace its errors by zero, preserving both
endpoints and integrality by coprimality. It now has zero errors
on P, on B and on the fixed piece, a bounded union of length
\(N+O(1)\). This contradicts
[PR 234, SHORT_BLOCKS §1](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md),
a written consequence of the rational Subspace Theorem.
In its notation take length \(l=LN\), any
\((1-\epsilon/2)/L<\rho<1/L\) and tolerance smaller than
\(1/L-\rho\). Subdivision into intervals of length
\(s^{1-\epsilon}\), then arbitrariness of \(\epsilon>0\), gives
\(2^{o(N)}\) choices of H. Each H leaves \(O_L(N)\) integer
lifts per interval by reading from the latest one and dividing
by its modulus. This proves the list bound.

Drop auxiliary weights after keeping their supports. Apply
Hölder on lists, with exponent k for each of the k histograms
of **integer** carry differences in A. Each individual projection
has the subpower multiplicity just proved. The kth moments of
these histograms are bounded by their residue versions by
positivity. Using (3) and the geometric mean of the two moments
now gives
\[
 \log\sum_H \prod_{i\in J}w_i(H)
      \le \frac{k+1}{2k}\sum_{i\in J}e_i+o(N),
\]
where \(w_i(H)\) is the stated weight at a letter start and one
elsewhere. The entropy bound
\(\mathsf H(H)+\mathbb E\log f(H)\le\log\sum_H f(H)\) applies.
Average over window starts. Except on \(O(N)\) dates near P or
the ends, each date is covered \(2kh\) times. The number of usable
starts is \(l-O(N)\). Bounded charges and log weights give (4).

## 3. Information gained at a new observation

Use a fixed \(n=5000\) and partition the l dates into \(Ln\)
chunks of length \(N/n+O(1)\). Move boundaries by at most a
bounded number of dates to avoid splitting letters. For
\(0\le j\le 4n/5\) let P be a uniformly random set of j chunks,
always fixed when sampling paths. Let X be a random path
with any law, \(X_P\) its observed word, and define
\[
  d=\mathsf H(X)/N,\qquad f_j=\mathbb E_P\mathsf H(X_P)/N.
\]
Given P and \(X_P\), draw Y independently from the same conditional
law. Use \(H=X_l-Y_l\). For a fixed P, the pair \((X,H)\)
determines \((X,Y)\) by final distinctness. Hence
\[
  2d=f_j+\mathbb E_P[\mathsf H(H)+\mathsf H(X\mid H)]/N .           \tag{5}
\]
The conditional entropy in (5) is for the fixed-P law.

For a free letter i let p be its probability vector in X
conditioned on P and \(X_P\). Then \(q(p)=1-\sum p_a^2\)
is the conditional probability of mismatch at that letter.
Write \(q_c\) for its average and \(h_c\) for the corresponding
average of \(\mathsf H(p)\), over observations, P and all free
letters of type c. With \(t=j/n\), (4) averaged over P uses
exactly these \(q_c\). Also
\[
          n(f_{j+1}-f_j)\le\sum_c\tau_c h_c+O(1/L).               \tag{6}
\]
Indeed the left side is n times the expected conditional entropy
of the next uniformly chosen unused chunk divided by N.
Subadditivity and \(Ln-j=Ln(1+O(1/L))\) give (6).
We have \(f_j\le t\sum_c\tau_c\log a_c\), with \(a_R=3,a_T=2\),
by subadditivity and uniform sampling of the chunks.

To handle \(\mathsf H(X\mid H)\), set
\[
              z_R=1.14945,\qquad z_T=0.7692 .
\]
On the original calendar and path set take D to be the maximum
of \(d-\sum_c\tau_c z_c\) over all subfamilies obtained by fixing
arbitrary additional letters, and all probability laws on them.
For the purpose of the maximum, any subset of the unfixed
letters may always be left free. We have \(D\ge0\) by a point
mass and fixing the entire word. For any such subfamily,
conditioning on H fixes the first member's letters wherever
the signed digits are nonzero. Every remaining conditional law
is supported on an allowed subfamily. Therefore
\[
 \mathbb E_P\mathsf H(X\mid H)/N\le D+\sum_c\tau_c z_c(1-q_c).
                                                                    \tag{7}
\]
This argument permits the new observation intervals to be
scattered throughout the same calendar each time.

## 4. Combining (4) and (6)

Write \(E=l^{-1}\sum_i e_i\) and \(x=1-t\). The weights
and k in (4) may vary with j. From (4), (5), (7) we obtain
\[
  2d-D\le f_j+xE+\sum_c\tau_c[z_c-(z_c-x V_c)q_c]+o_L(1).         \tag{8}
\]
Here \(o_L(1)\) denotes an error tending to zero as s tends
to infinity followed by L tending to infinity. For \(m=2,3\) put
\[
 h_m(u)=\max_{p\in\Delta_{m-1}}[\mathsf H(p)-u q(p)].
\]
Multiply (8) by \(r>0\), add (6), and use the pointwise
definition of this maximum. Then
\[
 \begin{split}
 f_{j+1}&\le (1+r/n)f_j-(r/n)(2d-D)+G(x)/n+o_L(1),\\
 G(x)&=rxE+\sum_c\tau_c[r z_c+h_{a_c}(r(z_c-xV_c))].
 \end{split}                                                       \tag{9}
\]
Start at \(j=59n/100\) with the subadditive bound above.
Use (9) through \(j=80n/100-1\). For each group of \(n/100\)
successive values of j use the same r, k and weights, as
specified by one row of [check_increment.py](check_increment.py).
The function G is convex in x, so the chord between the two
endpoints of this group gives an upper bound. At \(t=0.80\)
use (8) alone, bounded by \(f_j+G(x)+o_L(1)\) with the last
row, \(r=1\) and \(h_m(u)\) replaced by
\(\max(0,-u(1-1/m))\).

If F starts at the subadditive bound and undergoes
\(F\gets(1+r/n)F+G/n\) and A starts at 1 and undergoes
\(A\gets(1+r/n)A\), then
\(f_j\le F-(A-1)(2d-D)+o_L(1)\). Thus the final comparison gives
\[
             d\le \frac{F+G_{\rm end}}{2A}+D/2+o_L(1).            \tag{10}
\]
First use \(E=\sum_c\tau_c U_c\), valid for every subfamily.
The certificate bounds the coefficients of \(\tau_R,\tau_T\)
in the fraction on the right of (10) strictly below
\(z_R,z_T\), respectively. Maximize over the subfamilies
to get \(D\le D/2+o_L(1)\), hence \(D=o_L(1)\).
Finally use (10) with \(E=U_*\), (2) and the uniform law
on the original family. The fraction divided by \(\gamma\)
is strictly below 0.382408. The retained size from §1
proves (1).

## 5. Certifying the carry bounds

Use the scalar recurrence of PROJECTED §2. For integer k-tuples
v put
\[
   F_U(v)=\sum_{x\bmod m_U}\prod_{a=1}^k R_U(x+b_U v_a).
\]
It is maximized at the zero tuple by Hölder. We may permute
entries, translate all by the same integer and negate them
all, since \(R_U\) is symmetric. Normalize to a sorted tuple
of minimum zero and take the lesser of the two sign choices.
For the empty string \(F=1\) everywhere. If \(P_c\) counts
integer differences of signed digits with product weights,
appending c gives
\[
 F_{Uc}(v)=
 \sum_{b_c v_a+d_a\equiv d_1\bmod m_c\;\forall a}
   \left(\prod_a P_c(d_a)\right)
     F_U\left(\left(\frac{b_c v_a+d_a-d_1}{m_c}\right)_a\right).
                                                                    \tag{11}
\]
Here \(v_1=0\). Use the negative differences \(-d_a\) at
the last letter, by symmetry. Subtract their contributions
and divide by \(m_c\) to get (11). The same formula for
a fixed letter uses only zero.

For the arbitrary free set use a two-letter suffix. Suppose
the three latest letters, newest first, are c,d,e, with c free.
There are exactly the possibilities listed in the script,
since consecutive T's are separated by two or three R's in
a mechanical calendar. Either earlier letter may be fixed.
Apply (11) backwards at zero on c,d,e and on d,e alone.
Call the resulting rows p and q. Applied to the vector y of
the preceding normalized counts \(F_U(v)/F_U(0)\), their
ratio is the factor of increase in the central moment at c.
We have \(y_0=1\), \(0\le y_i\le1\). So a rational g
satisfying
\[
           p_0-g q_0+\sum_{i\ne0}\max(0,p_i-gq_i)\le0
\]
bounds that ratio. A fixed latest letter has factor one.
The code checks g separately on each possibility and takes
\(U_c\) as an upper bound for \((\log g)/(k+1)\) after
restoring the weight denominator. No states are discarded
in these short row calculations. The initial two letters
of each regular stretch cost a bounded factor.

For \(U_*\) allow every regular letter, enlarging the
alphabet on any originally fixed letters with weight 1
at zero. Use (11) on tuples of range at most 9 for \(k=3\)
and at most 7 for \(k=4,5\). For untracked terms use the
component at zero. Cap each output at the output at zero.
This gives positive monotone homogeneous maps preserving
upper bounds. Use the two return words of
[PR 237, PERIOD §3](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/PERIOD.md).
Their counts on h dates are
\((65-41\gamma)h+O(1)\), \((12\gamma-19)h+O(1)\) respectively.
The comparison vector is the image of ones under the longer
word. For each word i the script checks that its image is
bounded componentwise by this vector multiplied by a factor
of log at most \((k+1)u_i\) after normalization. This includes
all zero entries. The first long return absorbs the bounded
initial fragment, since return times to its interval are
bounded by irrational rotation. It follows that we can use
\[
        U_*=(65-41\gamma)u_{12}+(12\gamma-19)u_{41}.
\]
In both calculations concatenating stretches costs no extra
factor per letter. Indeed prescribed relative residues can be
read first on the latest stretch and then on preceding ones
by subtracting actual carries and dividing by the modulus.
Each translated moment is bounded by its central one.
Only \(o(N)\) exceptions and cuts require bounded losses.
This proves (3).

## 6. Reproducing the calculation

Run `python3 -B check_increment.py` from this directory
with Python 3.10 or later and assertions enabled. The arithmetic
uses integers and fractions. Floating outputs are for display.
The script also tests central counts on one- and two-letter
examples directly against the transfer for each k.

For \(h_m(u)\) with \(u\le0\) take the uniform distribution.
For \(u>0\) every maximizing p is interior, since moving a
small mass to a zero coordinate gains entropy of order
\(-x\log x\) at a cost \(O(x)\). The derivative condition
makes \(-\log p_a+2u p_a\) constant. This strictly convex
function decreases and then increases, so there are at most
two distinct probabilities. If there are two, the larger
one cannot occur twice. Perturbing two copies of it in
opposite directions would give strictly positive second
derivative at a maximum. Thus it suffices to take
\(p=(1-v,v/(m-1),\ldots,v/(m-1))\).
Partition \([0,1]\) at \((i/512)^2\). On each subinterval
use the tangent upper bound for entropy at its midpoint c,
\[
       -(1-v)\log(1-c)-v\log(c/(m-1)).
\]
Adding \(-u v(2-mv/(m-1))\) gives a convex function, so only
the endpoints must be checked.

The routine for upward logarithms maintains the bound
\(t\le2^{j/2^i}(r/2^{90})^{1/2^i}\), with
\(2^{90}\le r\le2^{91}\), by squaring and upward division.
All quantities depending on \(\gamma\) in the final numerator
are affine after using its upper endpoint for the initial
letter entropy. Testing both endpoints therefore suffices.

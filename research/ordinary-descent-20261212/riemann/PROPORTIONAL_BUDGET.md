# Worst-case extra orbits at a proportional delay

**Proposed written theorem, source-qualified.** This extends
[BUDGET](BUDGET.md) in two directions. The horizon may exceed
the number of starting bits by a fixed fraction. When the logarithm
of the extra-orbit budget also changes by a fixed fraction of the
bit length, the answer has a nonlinear rate function. The proofs
use [SOURCE](../proportional/SOURCE.md) and its extension to a
fixed negative drift in [REVERSE](REVERSE.md), including the
p-adic Subspace Theorem input to [FREQUENCIES](../proportional/FREQUENCIES.md).
We also use the entropy argument of [PRELUDE, §1](PRELUDE.md)
and the first-crossing comparison in [VETO](../avoidance/VETO.md).
The underlying question and the returning-mark construction are
from [Weaver, rStation paper 176 v1, §§5.4–5.5](https://rstation.ai/problems/collatz/papers/176).

## 1. Result

Use the definitions in [BUDGET, §1](BUDGET.md). In particular
\(k=\lfloor\log_2 M\rfloor,\ m=k+s,\ Q(m)=M2^{-\delta m}(m+1)^{-3/2}\),
\(\lambda=\log_2 3,\ \alpha=1/\lambda,\ h(p)=H_2(p),\
h=h(\alpha),\ \delta=1-h,\ z_*=\alpha/(1-\alpha),\
\theta=\log_3 z_*,\ \gamma=(1-\theta)/(1+\theta)\).
Let \(\mathcal U\) contain the whole forward orbits of every
positive integer through M and up to B additional whole forward
orbits. We minimize over such choices, exactly as in BUDGET.
Write \(\mathsf H_m(B)\) for the infimum of the reciprocal-square
mass of positive odd starts still avoiding \(\mathcal U\) at m,
and \(\mathsf P_{m+1}(B)\) for the infimum for first entrance
at exactly \(m+1\).

Define near zero
\[
       b(u)=u+h(\alpha(1-u))-h,\qquad
       b(0)=0,\qquad b'(0)=1+\theta>0.
\]
Use the inverse function \(u(\beta)\) on a sufficiently short
nonnegative interval. There are absolute \(c,\beta_0>0\) such
that, uniformly along sequences
\[
 k\longrightarrow\infty,\quad 0\le s\le ck,\quad
 t\longrightarrow\infty,\quad t\le\beta_0 m,\qquad
                       B=\lfloor Q(m)2^t\rfloor,
\]
we have for either \(\mathsf X=\mathsf H_m(B)\) or
\(\mathsf X=\mathsf P_{m+1}(B)\)
\[
 \boxed{\displaystyle
       \log_2\!\left(\frac{M^2\mathsf X}{Q(m)}\right)
                    =t-2m u(t/m)+o(t).}                         \tag{1}
\]
As usual the infimum for survival is at least the infimum
for first entrance. We prove the upper bound by exhibiting a
choice of added orbits and the lower bound for **every** choice.
For \(t=o(k)\), (1) is \(-\gamma t+o(t)\). In fact the inequalities
(1) of BUDGET hold in the longer delay window \(0\le s\le ck\),
with \(0\le t\le c_\epsilon k\) there.

For the full dyadic budget \(B=\lfloor Q(k)\rfloor\) set
\[
             t=\delta s+\tfrac32\log_2((m+1)/(k+1)).
\]
After decreasing c, this lies in range. For \(s\to\infty\)
the answer is now
\[
       \log_2\!\left(\frac{M^2\mathsf X}{Q(k)}\right)
                =-2m u(\delta s/m)+o(s).                        \tag{2}
\]
If \(s/k\to\sigma>0\) the exponent per starting bit tends to
\(-2(1+\sigma)u(\delta\sigma/(1+\sigma))\).
Only the orders of **finite** avoidance and actual first entrance
are at issue. No tail for infinite avoidance is inferred.

## 2. Relative count estimates and the upper bound

Here are details of the counting convention used below.
For N free letters of total grade d, the Bernoulli-p probability
of an individual word is
\[
                w_p(N,d)=p^d(1-p)^{N-d}.
\]
Suppose a prescribed prefix of length L, with at most N ones,
precedes them. Count initial integers x in an interval of length X
in one residue class modulo an odd q, and prescribe the terminal
value after the free letters modulo \(2^b\). For fixed prefix
and free word there is one residue of the progression index modulo
\(2^{L+N+b}\). This is the identity in SOURCE (2) with its
fixed-prefix extension. Thus the real interval for this index,
normalized by the period, has length
\[
                        \mathcal L=\frac{X}{q\,2^{L+N+b}} .
\]
One can use real half-open endpoints and test the index residue
directly. With any fixed \(c_0>0\) take an exchange interval in
the first half of the N letters of length at least \(c_0 N\) in
four-block units. Fix a large power saving, say 12.
There is \(\eta_0>0\) such that whenever
\[
         q\le2^{\eta_0 N},\quad b\le N/2,\quad
                     \mathcal L\ge2^{-\eta_0 N},                 \tag{3}
\]
the count for a record event E at exact total d equals
\[
 \frac{\mathcal L}{w_p(N,d)}
       \left[\Pr_p(E,Q_N=d)+O(N^{-12})\right].                  \tag{4}
\]
This holds uniformly for \(1/2\le p\le\alpha\), by REVERSE (1)
and the whole-period convention. The same conclusion holds for a
nonnegative record weight, with the error multiplied by its maximum.
At \(p=\alpha\) we can also allow a range of totals by weighting
the probability by \(z_*^{-S_N}\), where \(S_i=Q_i-\alpha i\),
and replacing \(1/w_p(N,d)\) in (4) by \(2^{hN}\). The error
inside the brackets then costs at most \(O(N^{-12})\) times
the maximum weight on the event. All the exchange intervals used
below have **fixed** positive length fractions. Whenever one
fraction depends on an earlier use of (3), we choose it first
and use the corresponding smaller constant thereafter.

In this horizon window both shell and last-exit estimates (4),(5)
of BUDGET hold, now without the additive error in (5). More
explicitly:

* In \(2^iM\le x<2^{i+1}M\), the number staying above M through m
  is \(\ll Q(m)(1+i)2^{(1+\theta)i}\).
* For \(j\asymp k,\ j\le m\), the number of \(1\le x\le M\)
  with \(\min_{i\le j}S_i\ge-1,\ S_j\ge E-1\), \(E\ge0\),
  is \(\ll Q(j)(1+E)z_*^{-E}\).

Indeed, for the first bound the word must satisfy the barrier
\(\min S_l\ge-\alpha(i+1)-1\). It is record-measurable because both
swaps have positive internal displacements relative to the block
start. Apply (4) with \(p=\alpha\) in the variable-total version,
no prefix or residue requirements, and use (3) of BUDGET for the
abstract word count. The maximal likelihood weight is
\(O(2^{\theta i})\). The second bound is identical using the
second form of (3) there and maximal weight \(z_*^{1-E}\).
The normalized source lengths are at least \(2^{-s}\) when less
than one, so (3) here holds for small enough c. This proves both
estimates. In particular §3 of BUDGET gives the upper bound in
its (1) throughout the present window.

For the nonlinear bound put \(u_*=1-\lambda/2>\delta\).
For \(0\le i\le u_*m\) we have the sharper exponential estimate
\[
 \#\{\text{survivors above M in shell i}\}
          \ll Q(m)(m+1)^{3/2}2^{m b(i/m)} .                     \tag{5}
\]
In fact \(Q_m\ge \alpha(m-i)-O(1)\); use (4) at
\(p_i=\alpha(1-i/m)\in[1/2,\alpha]\) with the weight
\((p_i/(1-p_i))^{-(Q_m-p_i m)}\) on this count range.
Its maximum is bounded uniformly, and extracting
\(2^{mh(p_i)}\) proves (5). On \([0,u_*]\),
\(1\le b'(u)\le1+\theta<2\). For \(t/m\to\beta>0\), choose
\[
                I=\lfloor m u(t/m)-4\log_2(m+1)\rfloor.
\]
By (5) and \(b'\ge1\), adding every surviving odd orbit from
the shells \(i<I\) costs at most B for large m. Sum the bounds
for \(i\ge I\) through \(u_*m\) with factor \(2^{-2i}M^{-2}\).
The exponent \(b(u)-2u\) is decreasing with derivative bounded
away from zero, giving the upper estimate in (1) up to \(O(\log m)\).
Above those shells even the unrestricted reciprocal-square tail
contributes \(O((m+1)^{3/2}2^{-m(u_*-\delta)})\) after normalization.
Take \(\beta_0\) small enough that this is exponentially negligible.

## 3. An ordinary count for a competing path

The endpoint selection below uses an integer threshold A, a
large constant \(D=2^{A+4}\), and \(\ell=\lceil\log_2(8D)\rceil\).
We seek marks \(DM\le y<7DM,\ \nu_2(y)=\ell\).
A forbidden witness is an inverse word whose gain first crosses
\(2^A\) when read backwards, using b odd steps. In physical order
write v for that word and l for its length. Then
\[
     A<\lambda b-l\le A+\lambda-1,\qquad
     W_i(v)=\lambda Q_i(v)-i>0\quad(1\le i\le l).                \tag{6}
\]
The length is determined by b. Let Z be the competing ordinary
source, so \(T^l Z=y\). In particular \(1\le Z<7DM2^{-A}\).

Suppose the actual path begins with a known prior word c' of grade f,
and has a remaining suffix w' of length H with b ones.
Here the actual path starts at the unpadded initial integer,
and \(X'\) denotes its state after c'. Write
\(\chi=H-\lambda b\) and \(\Delta=H-l\). Assume
\[
             \chi\ge-C_1,\qquad \beta_{w'}\le C_1,\qquad
             A>C_1+2.
\]
The common endpoint gives the **integer** relation
\[
       X'=2^\Delta Z+B',\qquad
       B'=2^\Delta V(v)-V(w'),\qquad
       |B'|\le C_{C_1}\,2^\Delta(1+V(v)).                       \tag{7}
\]
Indeed \(V(w')=2^\chi\beta_{w'}\) and
\(\Delta=\chi+A+O(1)\ge1\).
For fixed c' and \(B'\), the requirement on Z is a single class
modulo \(3^f\):
\[
      Z\equiv 2^{-\Delta}
           (2^{-|c'|}C_{c'}-B')\pmod {3^f}.                      \tag{8}
\]
Conversely for the **upper** count, each Z and \(B'\) determine
at most one actual initial integer since \(X'\) is known and the
prior affine branch is injective. The same estimate applies if
there is a further fixed prefix before that initial integer.

Use (3) at length l with no prefix, input progression \(q=3^f\),
an interval of length \(7DM2^{-A}\), and terminal class
\(2^\ell\bmod2^{\ell+1}\). In the applications
\(l\asymp k,\ f\) is at most a sufficiently small absolute
multiple of k and
\[
             l+\lambda f\le m+O(1)
\]
with a constant allowed to depend on the other fixed parameters.
Thus (3) holds for all large k after choosing the fixed small
delay fraction. No knowledge of w' is used in (8).

The number of possible actual initial integers with this fixed
c', H and b, admitting such a witness, is at most
\[
             C_{C_1}(1+A)\,Q(l)\,2^{\chi-\theta A}\,3^{-f}.       \tag{9}
\]
To prove this, on the critical driver of length l impose only
positive prefixes and the prescribed grade b. The quantity
\[
        U(v)=1+5\sum_{0\le4i<l}2^{-W_{4i}(v)}
\]
is measurable in the record and dominates \(1+V(v)\), as in VETO.
On this event it is \(O(l+1)\). Its expected value times the
event indicator is at most \(C(1+A)(l+1)^{-3/2}\).
Indeed apply the killed kernel of BALLOT (3) from zero to a
block-boundary height and then to the endpoint height \(A+O(1)\)
in base-two units. Sum against the decaying exponential on the
height lattice and convolve the time weights as in VETO §1.

Partition by \(2^i\le U(v)<2^{i+1}\). In a bin there are at most
\(C_{C_1}2^{\Delta+i}\) possible integers \(B'\). For each one
apply (4) to (8) and this bin. Summing uses the preceding weighted
estimate, while \(\sum_i 2^i l^{-12}=O(l^{-11})\).
The factor \(1/w_\alpha(l,b)\) is at most
\(2^{hl}2^{-\theta A}\). The interval and terminal modulus together
give
\[
               \frac{7DM2^{-A}}{2^{\ell+1}}\ll M2^{-A},
\]
so the factor D has disappeared. Multiplication by \(2^\Delta\)
proves (9). In particular its constant is independent of A.
This uses a relative comparison **on the competing path**, with
the prior letters of the actual path entering only through (8).

## 4. A proportional horizon for the initial-segment construction

We prove the bound from below in (1) of BUDGET, now at the
proportional horizon. Fix \(\epsilon>0\), choose p and L as
in (6) of BUDGET, and write \(u=1-\lambda p>0\).
As in that note we use \(R=\lceil Lt\rceil,\ n=m-g-R\) and
a bridge of length n with \(r=\lceil\alpha n\rceil\) ones.
The integer g will be fixed after A, with \(g\ge\ell+20\).
Take t larger than a constant depending on \(\epsilon\);
bounded t will follow by monotonicity.

Choose a small **absolute** \(\eta>0\) such that (9) is applicable
when \(f\le 3\eta k,\ l\ge k/2\), using a fixed exchange
interval of length a small absolute fraction of l.
Require \(R\le\eta k\) by taking \(c_\epsilon\) small enough,
and take c small in terms of \(\eta\), also allowing (4) on
a bridge exchange interval contained in the first \(\eta n\)
letters. These choices are independent of p and L except for
the upper bound on \(c_\epsilon\). We may assume
\(\eta,c<1/100\).

Sample the R-letter initial word w independently at parameter p,
and keep the event \(\mathcal W\) of PRELUDE §3. In particular
with \(d=\#1(w)\),
\[
 d=pR+O(R^{2/3}),\quad a=R-\lambda d,\qquad
 \beta_{w'}\ll_p 1,\quad
 q-\lambda e\ge u q/2-K
\]
for every terminal segment \(w'\) of w of length q with e ones.
The initial bit is one, and at grade d the trit multiplicity
of w is \(2^{o(R)}\). This event has probability bounded below.
For the likelihood bound in PRELUDE (5), fix
\(D_2(p\Vert\alpha)<\xi<-u\log_2(2p_0)/2,\ p_0=1-\alpha\).
We will use
\[
 2^q p^e(1-p)^{q-e}\rho^{\lambda e}
     =(2p_0)^{q-\lambda e}(p/\alpha)^e
                    ((1-p)/p_0)^{q-e}
     \ll_p 2^{\xi q}(2p_0)^{u q/2}.                             \tag{10}
\]
The identity uses \(\log_2(2p_0)=\delta-\theta<0\).
The right side decays exponentially in q.

For fixed w use the padded word \(1111\,w f_0\,0^\ell1\) with
an n-letter bridge \(f_0\). If the initial padded lift is x,
require
\[
             v_0=T^4x\in[DM2^a,(3/2)DM2^a).
\]
As in (7) of BUDGET, these restrictions on x give normalized
interval length \(\asymp M3^{-d}2^{-n}\) for this entire coding.
The comparison constants are absolute since \(D/2^\ell=1/8\).
This length is \(\gg2^{-s}\). Require the block sum of VETO
§1 on \(f_0\) to be bounded by \(C_*\), and exclude any
witness of grade \(b\le r\) whose actual suffix through the
b-th odd bit from the end begins at a date \(j\ge\eta n\)
inside \(f_0\). This is a bridge record event when all exchanges
are earlier than \(\eta n\). Its bridge probability is at least
\(3/4\) by VETO §§1–2 for A sufficiently large. Thus (4), or
SOURCE §4 applied directly to the bridge, gives a count
\(\gg Q(n)3^{-d}\) of possible \(v_0\), with absolute constant.
Here \(d+4\le n\) and the endpoint class is as in §3.
All the resulting marks y have the required height and valuation
by the bounds on \(\beta_w\) and \(V(f_0)\).

Sum these counts over the kept w with weights
\(3^d\Pr_p(w)\). The total is at least a constant times \(Q(n)\).
We bound the remaining vetoes in this **same weighted count**.

### Suffixes beginning near the start of the bridge

For \(b\le r\) and the corresponding \(0\le j<\eta n\), let
\(q=r-b\), \(w_0=\lambda q-j\ge0\),
\(d_n=\lambda r-n\). In (9) use the whole word w followed by
j bridge letters as prior, so
\[
 f=d+q,\quad H=n-j,\quad \chi=w_0-d_n,\quad
             l=n-\lambda q-A+O(1).
\]
The suffix intercept is bounded since
\(\beta_{w'}\le 2^{d_n} V(f_0)\) for the actual remaining suffix.
Also \(f\le3\eta k,\ l\ge k/2\) for large k, and
\(l+\lambda f\le m+O(1)\). The number of possible j-letter
bridge prefixes with q ones is at most
\[
               C 2^{hj}(1+j)^{-3/2}(1+w_0)z_*^{-w_0/\lambda}
\]
by the killed kernel. Multiplying (9) by this number and by
\(3^d\), the result is at most
\[
        C Q(n)(1+A)(2p_0)^A
                 (1+j)^{-3/2}(1+w_0)(2p_0)^{w_0}.              \tag{11}
\]
Indeed \(Q(l)/Q(n)\ll 2^{\delta(\lambda q+A)}\);
combining this with \(3^{-q}2^{hj}\) leaves
\(O(2^{\delta A-hw_0})\). Sum first over \(q\ge j/\lambda\),
then over j, and average over w. The two sums are uniformly
bounded.

### Suffixes beginning within w

For \(b=r+e,\ e\ge1\), suppose the actual suffix contains
the last q letters of w with e ones. Write c' for its prior
\(R-q\) letters. Then
\[
 f=d-e,\quad H=n+q,\quad\chi=q-\lambda e-d_n,
                  \quad l=n+\lambda e-A+O(1).
\]
The suffix has bounded intercept by the two separate intercept
bounds and \(2^{d_n}<3\). The lower bound on \(\chi\) and all
precision conditions of (9) hold as well. For each c' use (9)
only **once** at fixed q,e. Given \(B'\) and Z in (7), the
actual suffix, including those q initial letters, is determined
by the integer \(X'\). Therefore its weight is precisely
\(3^{f+e}\Pr_p(c')p^e(1-p)^{q-e}\), with no binomial factor.
Summation over c' now costs only \(\sum\Pr_p(c')=1\).
Since \(Q(l)/Q(n)\ll 2^{\delta A}\rho^{\lambda e}\), (9)
gives the upper bound
\[
 C_p Q(n)(1+A)(2p_0)^A
                     2^q p^e(1-p)^{q-e}\rho^{\lambda e}.
\]
The sum in \(1\le e\le q,\ q\ge1\) is bounded using (10) at
the admitted counts. This proves that the weighted cost of
all remaining vetoes is \(O_p(Q(n)(1+A)(2p_0)^A)\).

### Extracting the marks

Fix A sufficiently large that these costs leave weighted count
\(\gg_p Q(n)\), then fix g. Each counted \(v_0\) determines w
and the bridge, and its weight is at most
\[
       2^{R(\lambda p-h(p))+O_p(R^{2/3})}.
\]
As in §4 of BUDGET the number of these \(v_0\) per mark is at
most \(2^{o(R)}\): the bridge has bounded V and the given grade
of w is determined up to \(R+1\) choices. For each grade use the
low trit multiplicity from PRELUDE §1. Thus there are at least
\[
         \gg_p Q(m)2^{R(u+h(p)-h)-o(R)}
                          =Q(m)2^{L b(u)t-o(t)}                 \tag{12}
\]
distinct marks, more than the budget scale by (6) of BUDGET.
The bound (8) there holds since every veto has been removed.
When estimating last exits take
\(T_*=\min_d(n+\lambda d)=m-g-uR+O_p(R^{2/3})\) over the kept
grades. The second counting estimate of §2 here gives the
same cost \(O(Q(T_*))\) by the proof of BUDGET §5.
The corrections on a witness of length at most m are still
\(1+o(1)\) uniformly, and
\((3/2)^{r+d}=o(M)\) since \(r+d\le\alpha m+1\) and c is small.
The halving and exact-time construction there applies verbatim.
Each resulting start is \(O_p(M2^{uR+O_p(R^{2/3})})\).
This proves the lower bound of BUDGET (1) as claimed, since
\(L b(u)>1,\ \delta Lu<1\) and
\(2Lu<2/(1+\theta)+\epsilon/2\).

## 5. One biased word and the nonlinear rate

It remains to obtain the lower bound in (1) when \(t/m\to\beta\)
for some \(0<\beta\le\beta_0\). Fix u slightly larger than
\(u(\beta)\) and \(p=\alpha(1-u)\) so that
\[
                   b(u)>\beta>\delta u,\qquad p>1/2.             \tag{13}
\]
We may take \(\beta_0\) small enough that p is always in the
range used in §4. Replace the two words there by **one** word w
of length \(N=m-g\) with \(d=\lfloor pN\rfloor\) ones.
Now \(a=N-\lambda d=uN+O(1)\).
The parameters A,D,\(\ell\),g follow the same convention as
in §4 and will be fixed in the same order. The target initial
interval is again
\[
               v_0=T^4 x\in[DM2^a,(3/2)DM2^a).
\]
The entire padded word is \(1111\,w\,0^\ell1\).
For the following selections, start with the Bernoulli-p law
conditioned on d, uniform at that grade. Its unconditioned
binomial atom is \(\asymp_p N^{-1/2}\).

### Admissible suffixes and long tested suffixes

Keep words starting with 1. Require the two inequalities (5)
of PRELUDE on every length-q suffix with e ones, using the fixed
parameters of §4. One can enforce this from the counts at
aligned four-block boundaries and the terminal count. Require
the inequalities there with a large fixed constant, then increase
that constant K by a bounded amount to cover the intermediate
dates. The event on the boundaries is recorded in every exchange
window. Its failure probability under the fixed-total law can
be made arbitrarily small. Indeed up to \(q\le N/2\), probabilities
of specified suffixes are bounded by a constant times the
independent probabilities, by the ratio of the remaining binomial
atom to the original one. Use PRELUDE (5) there. At larger q
a violation costs \(O_p(e^{-c_p q})\) by the strict mean
margins and a binomial tail, even before paying the polynomial
conditioning cost. In particular every actual suffix has
\(\chi=q-\lambda e\ge u q/2-K\) and bounded intercept.
The resulting marks y again lie in \([DM,7DM)\).

Exclude vetoes whose actual suffix begins at \(j\ge\eta N\).
This is measurable along with the preceding restrictions using
an exchange interval before \(\eta N\) disjoint from the initial
letter. Its probability of exclusion on those restrictions
is \(O_p((1-p)^A)\). To verify this, fix the suffix length q
and odd count e. Its probability costs at most a constant
depending on p and \(\eta\) times the independent Bernoulli-p
probability, by the remaining atom estimate since \(N-q\ge\eta N\).
Choose one first-crossing word per admitted terminal trit residue
at grade e, as in VETO. For each, there are \(O_p(2^\chi)\)
actual suffixes at this grade and length by bounded intercept
and spacing of V. Each has independent probability at most
\((1-p)^{A+\chi}\) times that of the chosen competitor.
At a fixed e all the competitors have the same length and
their total probability is at most one. Now
\(2(1-p)<1\) and \(\chi\ge u q/2-K\), so summing over
\(e\le q,\ q\ge1\) gives the assertion.

### Low multiplicity visible to separate records

We need many **different** marks, even if the initial interval
in normalized coordinates has exponentially small length.
Low multiplicity for the whole word is not known to be preserved
by a given exchange. We therefore control it on two separate
portions, by small consecutive blocks.

For a word v of length L let \(M_L(v)\) count all words of that
length and grade whose terminal trit cylinder is that of v.
In particular it counts v. By PRELUDE §1,
\[
              \mathbb E_p\log_2 M_L=o_p(L)
\]
under the independent law. Fix arbitrarily small \(\epsilon'>0\)
and then a sufficiently large **fixed** L. Split the word at a
multiple of four near \(N/4\). Partition each part into blocks
of length L and a final shorter remainder. Require that in each
part the sum of \(\log_2 M_L\) on its complete blocks is at most
\(\epsilon' N\). Each failure probability under conditioning
on d can be made arbitrarily small by choice of L. For a fixed
block the conditioning costs at most an absolute constant for
large N by the same binomial atom ratio, and Markov applies to
each sum. Each test can be made with an exchange interval **in
the other part**. There is room for a fixed linear length in
both parts within the first half of the full word. Thus these
costs can be transferred separately by (4), without prescribing
the outcomes of both records at once.

To see the resulting count per y, first specify both remainders
and the grades of all blocks. The cost is at most
\[
              2L+(N/L)\log_2(L+1)
\]
bits. Decode in reverse block order. At any step the current
ordinary terminal integer is known, so the number of possible
words in that block is at most \(M_L\) of the word actually
used. In the tree with that terminal value and grade, all these
possibilities have the same \(M_L\). Assign equal shares of
incoming mass to its children and start with unit mass.
Each retained leaf has mass at least \(2^{-2\epsilon'N}\);
the leaf count is at most \(2^{2\epsilon'N}\).
Choosing L large enough, the total number of possible \(v_0\)
for a mark is therefore at most \(2^{4\epsilon'N}\) for
sufficiently large N. The constant in the delay window does
not decrease when L increases.

### Counting lifts and disposing of the remaining vetoes

As in §4, the normalized initial interval length is
\(\asymp M3^{-d}\gg2^{-s}\), with absolute constants.
The event that w starts with 1 has probability \(d/N\).
Make the preceding losses sufficiently small by choosing K,
then L, then A large. Using the separate record estimates (4)
and a union bound, the ordinary count before the remaining
vetoes is
\[
            \gg_p M3^{-d}\binom Nd
                \asymp_p M3^{-d}2^{Nh(p)}N^{-1/2}.               \tag{14}
\]
The comparison is relative to the normalized interval length,
so a polynomial error on the uniform word law suffices.

For an actual suffix of length \(q=N-j,\ j<\eta N\), with e
ones, use (9) with \(b=e,\ f=d-e,\ H=q,\ \chi=q-\lambda e\).
Here \(f\le\eta N,\ l=\lambda e-A+O(1)\ge k/2\) for large k
after taking \(\beta_0,\eta\) small, and
\(l+\lambda f=\lambda d-A+O(1)\le m+O(1)\).
There are at most \(1/w_p(j,d-e)\) prior words at that grade.
Divide (9) times this number by (14). Up to a constant depending
on p and A and a polynomial in N, the ratio is at most
\[
     3^e\,2^\chi\,\rho^{\lambda e}\,
             \frac{2^{-Nh(p)}}{w_p(j,d-e)}
               \ll_p 2^q \rho^{\lambda e}p^e(1-p)^{q-e}.
\]
The last step uses \(w_p(N,d)\asymp_p 2^{-Nh(p)}\).
By (10) this is exponentially small in q on the admitted
suffixes, and \(q\ge(1-\eta)N\). It absorbs all polynomial
losses and the sum over j and e. This proves (14), up to a
constant, with no competing inverse gain above \(2^A\).

Combining (14) with the multiplicity bound gives
\[
   \#\{\text{distinct marks}\}
         \ \ge\ Q(m)2^{m b(u)-4\epsilon'm-o(m)} .
\]
By (13) we may choose \(\epsilon'\) small enough that this
exceeds the budget by an exponentially growing factor.
The last-exit count as in §4, now using \(T_*=\lambda d\),
is \(O(Q(\lambda d))=Q(m)2^{\delta u m+o(m)}\), smaller than
the budget. The remaining marks are mutually unreachable as in
BUDGET §5. After the extra orbits are removed at least
\(Q(m)2^t\) marks still remain, each giving an odd start of
size \(O_p(M2^a)\) entering at exactly \(m+1\) by the same
two-odd adjustment. Therefore
\[
 \liminf\frac1m\log_2\!\left(\frac{M^2\mathsf P_{m+1}(B)}{Q(m)}\right)
                       \ge\beta-2u .
\]
Let \(u\downarrow u(\beta)\). This proves (1) when \(t/m\)
has positive limit. When \(t/m\to0\), §4 and the linear-rate
upper bound in §2 give (1) since
\(u(t/m)=t/((1+\theta)m)+o(t/m)\).
Every sequence in the theorem has a subsequence on which \(t/m\)
converges. Applying the two cases also to subsequences proving
a putative error bounded away from zero after division by t gives
the asserted uniform result.

## Scope

The sharpness here is on the logarithmic scale. Even at a fixed
positive limiting \(t/m\) no matching subexponential factors are
asserted. The small admissible constants are not effective.
The witnesses for the lower estimate all reach the comparison
set after the specified finite delay.

## Finite checks

[ProportionalBudget.lean](ProportionalBudget.lean) proves the
integer translation (7), uniqueness of the residue class (8) among
admissible competitors, injectivity from the translation and the
competing source, and the finite variable-branching leaf bound
in §5. It also proves the seed congruence of REVERSE §3. Compile
[TritTrace.lean](TritTrace.lean) to a local \(\texttt{TritTrace.olean}\)
first. [check_proportional_budget.py](check_proportional_budget.py)
uses [check_budget.py](check_budget.py) for exact tests of the
competitors and reverse block decoder, and separately tests
binary clock crossings and seed distributions. The Fourier,
probabilistic, entropy and asymptotic arguments are written
proofs.

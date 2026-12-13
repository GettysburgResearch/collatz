# Recovering an unknown character in disjoint windows

**Proposed written results.** The trit address of a reverse shortcut
word is its affine intercept. A word with R ones tests just R trits of
an inverse target. What if a continuation tests an additional j trits?
For independently sampled blocks on an arbitrary prescribed schedule
we get an entropy cost \(o(j)\), in a double limit where j is linear
in the word length with the coefficient tending to zero. For a single
block type the bound is quantitative even for sublinear j.

We use the proposed results [FLATTENING §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/FLATTENING.md)
and, for the stronger single-type statement, [HOMOGENEOUS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/HOMOGENEOUS.md)
from PR 231. We explain the needed extensions. All logarithms are natural.

## 1. Statement

Fix a finite family of triples \((M,Q,D)\), where
\(M=2^\ell>Q=3^r>1\) and D is a finitely supported random integer.
For each triple require
\[
 \gcd\{d-d': d,d'\in\operatorname{supp}D\}=1,\qquad
             \sum_{b\bmod M}\Pr(D=b\bmod M)^2 < Q^{-1}.          \tag{1}
\]
Choose any n triples from this family, allowing repetitions, and
sample their digits independently. Put
\[
 R=\sum_{i=1}^n r_i,\qquad
 Y_n=\sum_{i=1}^n \frac{Q_1\cdots Q_{i-1}}{M_1\cdots M_i}D_i
       \in\mathbb Z_3,\qquad
 g_{n,j}(y)=3^{R+j}\Pr(Y_n=y\bmod 3^{R+j}).
\]
Use \(L^p\) norms under trit Haar probability. There are positive
constants C and \(\eta\), and an error \(\omega(n)=o(n)\), such that
uniformly in the schedule and every integer \(j\ge0\)
\[
 \boxed{\displaystyle
         \log\|g_{n,j}\|_2^2
       \le \omega(n)+ C j \min\{1,(j/n)^\eta\}.}                  \tag{2}
\]
The left side is exactly the order-two Rényi entropy deficit of the
residue. In particular it is at least its ordinary Shannon deficit.
For \(j=\lfloor\epsilon n\rfloor\) the upper limiting cost per extra
trit is \(O(\epsilon^\eta)\).

For a single triple one can take \(\omega(n)=O(1)\). In this case
write g for the Haar density of the corresponding infinite series
from HOMOGENEOUS. For some \(\rho>0\) and every fixed \(A>0\),
\[
             \sup_{0\le j\le n^\rho}\|g_{n,j}-g\|_2
                         \ll_A n^{-A}.                           \tag{3}
\]
The exponent \(\eta\) in (2) uses only elementary constants from the
family and the argument below. The uniform error and (3) have no
effective onset asserted here.

For instance take all reverse words with r ones in \(\ell\) bits
uniformly, and let D be the numerator of their intercept with
denominator \(2^\ell\). At fixed r these numerators are distinct
modulo \(2^\ell\). In fact the numerator is
\(\sum_{i=1}^r3^{i-1}2^{\ell-t_i}\) for the one positions
\(1\le t_1<\dots<t_r\le\ell\). The valuation identifies the last
one and subtraction recovers the others. Swapping the first one
between positions 1 and 2 with all other ones later gives a
power-of-two difference. Swapping the last one between the last
two positions gives a power-of-three difference. Thus (1) holds
whenever \(\binom\ell r>3^r\) and \(0<r<\ell\). This includes
positive biases above one half, for instance \((\ell,r)=(50,27)\),
and every fixed rational bias p satisfying
\(H(p)>p\log3\) when \(\ell\) is a sufficiently large multiple
of its denominator.

## 2. A uniform bound before adding the extra digits

We first justify a trit estimate with varying triples. Replace D in
each triple by a new integer digit Z of finite support with
\[
             \sup_{b\bmod M}\Pr(Z=b\bmod M)<1/Q .                \tag{4}
\]
We claim the maximal mass of a residue modulo \(3^R\) in the
resulting sum is at most \(3^{-R}e^{o(n)}\), uniformly in the list.

Here is the extension of FLATTENING we use. Work in counting norms
in this paragraph. Fix \(1<q<\infty\). Consider ternary laws u
on m digits with the following bound on every conditional law of
l consecutive digits given any lower digits of positive mass,
\(\|\cdot\|_q\le a_l\), where
\(\log a_l=\lambda l+o(l)\) and
\(\lambda>(1/q-1)\log 3\). For every \(\delta>0\), uniformly for
such u and independent v satisfying \(\|v\|_\infty\le e^{-\delta m}\),
\[
              \|u*v\|_q\le e^{(\lambda-c)m}                       \tag{5}
\]
for all sufficiently large m, with \(c>0\). This uses the proof
of FLATTENING §1 verbatim with a varying u. To see the only
limiting issue, failure of (5) forces
\(\log\|u*v\|_q=\log\|u\|_q+o(m)=\lambda m+o(m)\) on a subsequence
by the bound on u. In its variational identity (1) the four
nonnegative losses are \(o(m)\). On a block of length l the
entropy plus q times the expected log reference mass is still at
most \(q\log a_l\) conditionally. Thus the proportion of blocks
nearly uniform in its argument has limsup at most a constant
times \((\log a_l)/l-\lambda\), tending to zero. All remaining
estimates there are on finite groups using these losses, fixed
block lengths, and all offsets. They force entropy \(o(m)\) for
the second summand in the optimizing law, contradicting the
lower bound \(\delta m-o(m)\). No consistency of the maximizing
laws for different m is used.

Take \(a_l\) to be the supremum of the indicated conditional norms
for the family of all infinite schedules of Z digits, starting
at any trit, including inside a triple. Then
\(a_{l+k}\le a_l a_k\) by conditioning, giving the limit
\(\lambda=\lim(\log a_l)/l\). Denote by \(b_l\) the corresponding
supremum for unconditional laws at the very start of a schedule.
Given lower trits, after at most \(r_{\max}\) additional trits
the conditional law of all following digits is a mixture of
translates and unit multiples of laws starting at a triple
boundary. Indeed give also the whole initial list of digits
through that boundary, after which the remaining digits are
independent. It follows for \(l\ge r_{\max}\) that
\[
        b_l\le a_l\le\max_{0\le i\le r_{\max}} b_{l-i}
                    \le 3^{(1-1/q)r_{\max}} b_l .
\]
For the last inequality marginalize at most \(r_{\max}\) digits
using Hölder. Thus \(b_l\) has the same log rate.

If \(\lambda>(1/q-1)\log3\), split an arbitrary long list at a
triple boundary after s trits, with \(s/L\) a sufficiently small
fixed positive fraction up to rounding, where L is the full
trit depth tested. Write \(m=L-s\). The first part of the sum
has denominator \(M_*=\prod M_i\) and an integer numerator B,
with \(|B|\ll M_*\), since \(Q_i/M_i\) are uniformly below one.
Any fixed B has probability at most \(3^{-s}e^{-c_0 s}\)
for a uniform \(c_0>0\). Indeed its residue modulo the last
\(M_i\) specifies the last digit class since the preceding Q's are
units there. Condition on each choice of the actual last digit
to apply the same estimate to the remaining numerator, using (4).

Group prefixes by their residue z in \([0,3^s)\). Given z, the
remaining m trits are the sum of the independent fresh digits in
the prescribed continuation and the translation
\((B-M_* z)/3^s\), followed by multiplication by \(M_*^{-1}\).
For small enough \(s/L\), distinct B's give distinct translations
modulo \(3^m\) by the size bound. In any group of mass
\(p_z\ge 3^{-s} e^{-c_0s/2}\) apply (5) with a fixed \(\delta>0\)
to the conditional translation law. For the other groups use the
norm \(b_m\) and
\[
  \sum_{\rm small}p_z^q
       \le (3^{-s}e^{-c_0s/2})^{q-1}
       \le e^{-c_0(q-1)s/2} b_s^q .
\]
Adding q-th powers on disjoint cylinders now bounds \(b_L\)
by \(e^{\lambda L-c_1 L}\) for some \(c_1>0\) eventually, a
contradiction. Hence the log rate equals
\((1/q-1)\log3\). Let q increase to infinity and use
\(\|\cdot\|_\infty\le\|\cdot\|_q\) to prove the claim.

## 3. Character lifts and a perturbed mask

Set \(f_i(x)=|\mathbb E e^{2\pi iD_i x}|^2\) on the circle,
\(w_i=(1-t)f_i+t\) for a sufficiently small fixed \(0<t<1\).
Then \(w_i\) is the characteristic function of a digit satisfying
(4), namely the difference of two independent digits with
probability \(1-t\), and zero otherwise. Condition (1) gives (4)
by Cauchy–Schwarz, uniformly for sufficiently small t.

Use centered phases in \((-1/2,1/2]\). Start at
\(x_0\in3^{-j}\mathbb Z/\mathbb Z\), and take in succession
\(i=n,n-1,\ldots,1\)
\[
 Q_i x_{u+1}=M_{i+1}x_u+a_u,\qquad u=n-i,\quad a_u\in\mathbb Z,
 \qquad M_{n+1}=M_n .                                           \tag{6}
\]
Thus \(x_u\) lies on the grid of denominator
\(3^{R_u}\), \(R_u=j+\sum_{i>n-u}r_i\).
All possible paths, with initial phases included, give
\[
           \|g_{n,j}\|_2^2
            =\sum_{\rm paths}\prod_{i=1}^n f_i(x_{n-i+1}).        \tag{7}
\]
Indeed for character numerator v modulo \(3^{R+j}\), the phase
of the i-th digit in \(vY_n/3^{R+j}\) is
\[
       x_{n-i+1}
        =\frac{v (M_1\cdots M_i)^{-1}}{3^j Q_i\cdots Q_n}
                                                       \pmod 1,
\]
where the inverse is taken modulo the denominator. These
phases satisfy (6), with the extra initial phase uniquely
determined by (6) on its grid since \(M_{n+1}\) is a unit.
Distinct v give distinct final phases. There are exactly
\(3^{R+j}\) paths, so (7) follows by Parseval.

Summing the products with \(w_i\) instead, for any *fixed*
starting phase, gives at most \(e^{\omega(n)}\),
\(\omega(n)=o(n)\) uniformly. In fact the sum as a function of
the starting phase has nonnegative Fourier coefficients. Each
backward summation over one lift multiplies by \(w_i\) at the
new phase, keeps only frequencies divisible by \(Q_i\), then
rescales those frequencies by \(M_{i+1}/Q_i\) with a factor
\(Q_i\) on the coefficients. Consequently the maximum is at
zero. There, take \(j=0\) in the character parametrization
and use orthogonality. The sum equals \(3^R\) times the
probability of residue zero in §2 with the perturbed digits.
This proves the assertion.

Every nonzero \(a_u\) forces at least one adjacent phase a fixed
distance away from zero by (6). The gcd hypothesis in (1) gives
\(f_i(x)<1\) away from zero on the circle. On the indicated
compact sets \(f_i/w_i\) is therefore uniformly below one.
A tested phase touches at most two labels and the initial phase
is untested. Writing J for the number of nonzero labels, we obtain
\[
       \prod_i f_i(x_{n-i+1})
       \le e^{c-cJ} \prod_i w_i(x_{n-i+1}),\qquad c>0 .           \tag{8}
\]

## 4. Paying for an unknown initial phase repeatedly

For any nonempty collection of paths of positive total weight
W in (7), sample proportionally to those weights. With
\(h=H(x_0)\) and \(B=\mathbb E J\), the entropy variational
formula and (8) give
\[
             \log W\le h+\omega(n)+c-cB .                       \tag{9}
\]
Indeed condition on the initial phase and bound the conditional
entropy plus the expected log perturbed product by the log of
the corresponding row sum. We next use a feature absent in a
general path-counting problem. Every sufficiently long later
window must encode the **same** initial phase, at disjoint
costs in jumps.

Take a window \([k,k+l)\) of labels. If
\[
                   \prod_{u=k}^{k+l-1}M_{n-u+1}
                                \ge 3^{R_{k+l}},                 \tag{10}
\]
the labels there determine \(x_0\). To see this, put
\(N_u=3^{R_u}x_u\), an ordinary integer. Then
\[
               N_{u+1}=M_{n-u+1}N_u+3^{R_u}a_u .
\]
If two paths agree in the window labels, their difference
in N is multiplied by the product in (10) across that window.
At its end the difference has magnitude strictly below
\(3^{R_{k+l}}\). So \(N_k\) agrees. Each earlier N is recovered
by reducing the next one modulo \(3^{R_u}\), since powers of
two are units. This proves the assertion.
[Overhang.lean](Overhang.lean) proves this window implication
in cleared integer arithmetic.

Take \(j\ge1\). There is a fixed integer \(d\ge2\) such that
every full window between the successive dates
\[
                     k_i=j(d^i-1),\qquad i=0,1,\ldots
\]
satisfies (10). Indeed the log of the product on the left
minus \((R_{k+l}-R_k)\log 3\) is at least
\(l\min\log(M/Q)-O(1)\), by cancellation of adjacent M terms.
Also \(R_k\ll j+k\) and the window length is
\(l_i=(d-1)(j+k_i)\).
There are \(K=\lfloor\log_d(1+n/j)\rfloor\) full windows.

Let \(B_i\) be the expected number of jumps in window i.
The labels range over a fixed finite alphabet. By binary entropy
of the jump indicator and concavity,
\[
            h\le H(a_{[k_i,k_{i+1})})
               \le B_i\log(C_0 l_i/B_i)                          \tag{11}
\]
for an absolute choice \(C_0\) relative to that alphabet,
with value zero when \(B_i=0\). For \(h>0\) this implies
\[
              B_i\ge \frac{c_2 h}{D+i},
             \qquad D=\log(C_2 j/h)\ge1 .                       \tag{12}
\]
For detail increase \(C_2\) using \(h\le j\log3\).
Writing \(z=\log(C_0 l_i/h)\ge1\) after enlarging \(C_0\),
one has \((h/(4z))\log(4z C_0 l_i/h)<h\).
The right side of (11) is increasing for \(B_i\le l_i\);
this proves (12) since \(z\ll D+i\).
Summing the disjoint costs yields
\[
                       B\ge c_2 h\log(1+K/D).
\]
If \(B\ge 2h/c\), (9) gives
\(\log W\le\omega(n)+c-c B/2\). In the other case
\(D\ge c_3 K\), and hence
\(h\le C_3 j(1+n/j)^{-\eta}\) for a fixed \(\eta>0\).
Combining these two alternatives, including \(j=0\) or \(h=0\)
directly in (9), we get
\[
             \log W\le \omega(n)+c+C_3 j(1+n/j)^{-\eta}
                                         -c B/2                 \tag{13}
\]
with the j term defined to be zero at zero. Taking all paths and
absorbing the constant proves (2).

## 5. Homogeneous improvement

For a single triple the row bound in §3 has \(\omega(n)=O(1)\).
Here are details of the extra input needed for that assertion.
In HOMOGENEOUS use two perturbations \(0<t<t'<1\) small enough
that both perturbed digit laws meet (4). No grouping or gcd
rescaling is needed by (1). Its per-jump estimate (4) applies to
the larger perturbed mask \(w_{t'}\). Its §5 comparison applies
with \(w_t\) in place of f, since \(w_t/w_{t'}\) is uniformly
below one away from zero and \(w_t(0)=1\). Thus the sum of
\(w_t\) products starting at zero with a nonzero first label is
\(O_A(n^{-A})\) for every A. Partition all paths at zero by
the number of leading zero labels. The resulting sum is bounded,
as the all-zero path has weight one. The maximum-at-zero argument
then gives the claimed uniform bound at arbitrary starts.

Choose \(0<\rho<\eta/(1+\eta)\). In (7) the contribution with
\(x_0=0\) equals \(\|g_{n,0}\|_2^2\). We show that in the
remaining paths J divided by \(\log n\) tends uniformly to
infinity for \(1\le j\le n^\rho\). This is the argument of
[PR 231, FOURIER_GAP](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/FOURIER_GAP.md)
with the denominator \(3^j Q^u\) at date u. We include the
changes, since using an estimate for the entire extended path
could charge jumps solely to the *omitted* dates.

All \(N_u\) are nonzero by backward recovery. Suppose there
are \(O(\log n)\) jumps on a subsequence. Fix
\(\rho<\sigma<1\). Among disjoint geometric windows
\([s,k)=[D^i,D^{i+1})\) in \([n^\sigma,n]\), for a sufficiently
large fixed integer D one has boundedly many nonzero labels.
On each such window
\[
 N_k=M^{k-s}N_s+
       \sum_{t=s}^{k-1}a_t M^{k-1-t}3^j Q^t,\qquad
                 M^{k-s}>e^{c_4 k}3^j Q^k                       \tag{14}
\]
for some \(c_4>0\), since \(j=o(s)\).

Fix the number of nonzero labels by a subsequence, and for
successive positions including s arrange that every gap stays
bounded or tends to infinity. Absorb the bounded cluster at s
by moving s to just after it, retaining (14) with a smaller
constant. Combine each other cluster into one coordinate
\(Y_i=d_i M^{k-1-t_i}3^jQ^{t_i}\), taking the last position
in the cluster and passing to fixed nonzero rational \(d_i\)
after discarding zero sums. These coordinates are integers by
the original formula. Put \(Y_0=M^{k-s}N_s\). If all the other
coordinates disappear, (14) is impossible. Otherwise apply the
rational Subspace Theorem in the form
[Evertse–Ferretti, §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
Use the sum of the coordinates and all but \(Y_0\) at the real
place, and all coordinate forms at each of 2 and 3. These are
independent systems at each place. The product of the absolute
values is at most a constant times
\(3^j Q^k M^{-(k-s)}\), since each \(Y_i\), \(i>0\), is a fixed
rational times powers of two and three. The coordinate height
is at most \(e^{O(k)}\). The exponentially small product gives
the theorem's inequality with a fixed positive exponent,
including for nonprimitive integer vectors since the untested
finite-place maxima are at most one. A fixed nonzero rational
linear relation must hold on a subsequence. But the last
participating coordinate has strictly least two-adic valuation
after multiplication by those coefficients, by the growing
gaps and integrality of \(N_s\). This contradiction proves the
required jump bound.

The j term in (13) is bounded for \(j\le n^\rho\).
Apply (13) to the paths with nonzero initial phase. Their
contribution is \(O_A(n^{-A})\) for every A. Since \(g_{n,0}\)
is the trit conditional expectation both of \(g_{n,j}\) and of g
at depth R, this contribution is exactly
\(\|g_{n,j}-g_{n,0}\|_2^2\). Combine with HOMOGENEOUS (2) and
increase A to obtain (3).

## 6. A consequence for extra constraints and the remaining gap

If a continuation is a single prescribed word with j ones, it
forces one value of the fresh trits. At any full test depth
\(3^{R+j}\), sampling the early blocks and appending that fixed
word just translates \(g_{n,j}\) by a trit constant. Thus (2)
applies to its density as well. More generally one can append
an independent distribution on continuations of that grade by
convexity. For any exceptional target set E of Haar measure p the
probability of landing there is at most
\[
   p^{1/2}\exp\left(\tfrac12\omega(n)
       +\tfrac12 Cj\min\{1,(j/n)^\eta\}\right).
\]
This is a statement averaged over target residues, strong enough
to exclude concentration on an exponentially small fraction at
the scale of the additional j trits for sufficiently small
\(j/n\). An unrestricted pointwise estimate at a **specified**
target would need additional information. Likewise (1) is a
local block hypothesis, so the conclusion does not apply directly
to a schedule known only to have the indicated *overall* mean.
No conclusion on a particular infinite positive orbit follows here.

Run `lean -DwarningAsError=true Overhang.lean` for the integer
recovery step and `python check_overhang.py` for small exact
Parseval and reconstruction checks. The entropy and asymptotic
bounds in this note are written arguments.

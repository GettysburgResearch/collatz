# Extending the five-offset estimate to every odd modulus

**Proposed written theorem, with an integer certificate.** Under the
hypotheses of [Five](FIVE.md), its estimate (1) holds **for every odd
integer \(k\ge3\)**, including multiples of three. More explicitly,
outside finitely many positive odd launches X, for every sufficiently
large N depending on X, take \(I\subset\{1,\ldots,N\}\) with
\(\max I=N,\ |I|\le5\), and integer coefficients with \(k\nmid B_N\).
Then
\[
       \sum_{\substack{q\ \mathrm{prime},\ q\nmid 6X\\
                k\nmid\sum_{n\in I}B_n v_q(C_n)}}\log_2 q
                              \ \ge 10^{-9}N .
\]
For five coefficients nonzero modulo an odd prime \(k=p\), the
bound improves to \(10^{-7}N\). The proof uses the geometric
inequalities and exceptional-monomial argument of Five §§1–3.
The independent finite check here covers all odd primes. No result
for the prime two follows from it.

## 1. Keeping a second estimate for each real gap

Repeat the reduction of Five §1, allowing \(p=3\). In its notation
\[
       T_i=100K_i-63 L_i,\qquad
       0\le T_0\le T_1\le T_2\le T_3\le T_4 ,
\]
since \(A_{n_j}-A_{n_i}\ge n_j-n_i\) and \(1/\gamma>0.63\).
The normalized negative log weights \(m_{ij}\) of the positive
differences \(Y_j-Y_i\) satisfy
\[
            m_{04}=\min_{0\le r<4}m_{r,r+1}.
\]
Indeed the full difference is a sum of four positive gaps, hence
lies between the largest of the four and four times that largest.
Choose s attaining this minimum. For every \(h<l\) we obtain
two bounds
\[
   100m_{hl}\ge37L_h-T_l,\qquad
   100m_{hl}\ge37L_s-T_{s+1}.                                   \tag{1}
\]
The first is Five (2), the second follows from \(m_{hl}\ge m_{04}\)
and the first bound on the consecutive pair \(s,s+1\).

Before estimating the gap, the two pair inequalities from
[Diagonal §2](../offsets/DIAGONAL.md) are
\[
             G_{ij}\le L_j-K_i-m_{ij},\qquad
             E_{ij}\le H_i+H_j-m_{ij}.                           \tag{2}
\]
The monomial test of Five §3 likewise has the stronger form
\[
       W(u,v)\ge K_i+{\bf1}_{v\ne0}K_j+m_{hl}                   \tag{3}
\]
when the balanced real gain is used. We can omit the last term
as in that section. In particular the only needed exceptional
relation remains \(M_0^2 M_4=M_1 M_2 M_3\), which Five §2 excludes
without any restriction on p.

## 2. The allowed blocks

Let \(b_i\in\mathbb F_p^*\) and \(S=\{i<4:b_i=-b_4\}\) as in
Five §4. We again have \(|S|\ge2\) by the same \(2.5d+e<1\)
argument, where \(d=37/100\) and \(e\le10^{-7}\) is the total
normalized log weight of the bad primes. Here a prime is bad if
\(\sum b_i a_i\ne0\) with \(a_i=v_q(C_{n_i})\), including such
primes dividing X.

Remove all possible pairs \(\{i,4\}\) with \(i\in S\) from the
order multiset at each prime. These pairs have coefficient sum
zero. If at least three entries remain, split the remainder into
blocks of size three through five by repeatedly removing three
while at least six remain. If one or two entries remain at a bad
prime, set them aside as an error. At a good prime a singleton is
impossible, and a remaining pair must have zero coefficient sum.

Every retained block is therefore of one of two types.

* A pair of distinct labels, neither both in S nor a pair involving
  4 with its partner outside S. Indeed \(2b_i\ne0\) for every label.
* Any block of size three through five with no simultaneous
  occurrence of 4 and a member of S.

In particular we now allow a triple lying entirely in S, and a
triple consisting of three copies of 4. These are the additional
possibilities needed at \(p=3\).

## 3. Certificate conventions and proof

For a local order vector a, take the following expressions before
adding the real gain. Here T is a formal five-vector. The variables
and the first active indices of the monomials have the meanings
in Five §3.
\[
\begin{aligned}
 G_{ij}:\quad &100\big(\min(a_i,a_j)-a_j\big)+63a_i+T_i,\\
 E_{ij}:\quad &100(a_i+a_j-1)_+-37(a_i+a_j)+T_i+T_j,\\
 w_{u,v}:\quad &63a_i+T_i+{\bf1}_{v\ne0}(63a_j+T_j)
         -100\,{\bf1}_{u\cdot a\ne0\ \mathrm{or}\ v\cdot a\ne0},\\
 t_i:\quad &T_i-T_{i+1}.
\end{aligned}
\]
For the first three rows, the last entry of the row specification
is a flag. In G and E put \((h,l)=(i,j)\). In w take h and l
from the balanced vector of Five §3 when using a real gain.

* Flag 4 adds \(37a_h-T_l\).
* Flag s in the case with chosen minimum s adds \(37a_s-T_{s+1}\).
* Flag \(-1\) is allowed only for w and adds zero.

Thus the indicated expression summed over the prime orders with
T zero and normalized log weights, plus its value at \(a=0\) with
the actual T, is at most zero, by (1)–(3) and monotonicity of T.

The file [cubic_certificates.json](cubic_certificates.json)
gives positive integer combinations of these inequalities for all
eleven sets S. A key listing just the members of S covers every
choice of s. For three of the sets there are four keys instead,
each with suffix indicating one of the four possible s.
The [integer checker](check_cubic.py) verifies the coverage, the
monomial conditions of Five §3, and the following bounds on each
combination.

* At every allowed block with T zero the value is at least 1.
* At \(a=0\) and T any standard basis vector the value is at least
  1, hence the contribution from the actual T is nonnegative.
* The sum of the row multipliers is at most 3700.

In total the checker uses 20 certificates with 248 weighted rows,
2656 order checks and 100 clock checks. Run it with Python 3 without
optimization flags. It uses the standard library only.

Every row at T zero is superadditive in a as in Five §5, because
the new terms are linear. On an error of size at most two the
value of any row is at least \(-200\). The normalized weight of
the retained blocks with multiplicity is at least \((1-2e)/5\),
by covering the terminal order. Hence
\[
                      0\ge (1-2e)/5-200\cdot3700\,e ,
\]
impossible for \(e\le10^{-7}\). This proves the asserted
prime-field estimate. The reduction in Five §6 now applies to
every odd k, since all its prime divisors are covered.

## Scope of the Lean check

[Cubic.lean](Cubic.lean) verifies all twenty combinations by
kernel reduction. The tag 5 represents flag $-1$ in this
formalization. A branch number of 5 indicates that no
smallest-gap choice is required. Every row used in that branch
must then be valid without such a choice. The order columns
are enumerated by five nested loops over nonnegative integers
with sum at most five, filtering by the two conditions in §2.

The theorem **Collatz.Cubic.exclusion** takes any one of the
twenty cases, assigning nonnegative real weights to the listed
columns with sum at least $(1-2e)/5$. It rules out simultaneous
upper bounds $200e$ on every admissible row when
$0\le e\le10^{-7}$. The translation of the prime weights and
the clock terms to these assumptions is the written argument
above, with the measure on columns as described in Five §5.

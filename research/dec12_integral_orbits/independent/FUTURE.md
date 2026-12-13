# A polynomial size condition for recovery from the next blocks

**Proposed written theorem.** This is a forward version of
[Elimination](../curves/ELIMINATION.md). It has a different proof
and uses an external theorem on linear forms in logarithms.
In the contracting case there is also an elementary version below.
The boundary state is determined by a short part of its **future**.
In particular a dictionary of \(r=L^{c}\) words of length L with
a common near-critical grade is allowed for any fixed \(c<1/5\)
and all large L.

Here is the mechanism. On a short window use a multiplier of degree
less than the start of the missing band. Treat the starting state as
an extra symbol, independently of all correction labels. A single
exact relation then solves for that state. A height hypothesis on
the state enters this argument. We maintain it by ruling out the
first crossing of a lower threshold. There are two ingredients.

* A single exceptionally long block cannot follow a small state,
  by binary divisibility of its first update.
* In the expanding case an exact relation at a high state would
  make a small polynomial extremely small at an S-unit. An
  archimedean lower bound rules this out even for variable clocks.

## 1. Parameters and consequences

Take positive integers \(y_0,\ldots,y_m\) with
\[
             2^{\ell_i} y_{i+1}=3^{q_i}(y_i+b\cdot a_i),
                  \qquad 0\le i<m.                               \tag{1}
\]
Take integers \(s\ge2,\ Z,H,L,k\ge1,\ q,R\ge0\).
The vector b of s integers has coordinates of magnitude at most
\(2^{ZL}\), and the \(a_i\) are s-vectors of integers of magnitude
at most H in each coordinate. The \(\ell_i,q_i\) are nonnegative
integers. Suppose
\[
\begin{split}
 y_0&\le 2^{(Z+1)L},\qquad
        q\log_2 3\le(1+1/(2s))L,\\
 k_i&\ge k,\qquad
 |\ell_i-k_iL|\le R,\qquad |q_i-k_i q|\le R
\end{split}                                                       \tag{2}
\]
for integers \(k_i\). The signs of the correction labels do not
matter in this statement. All states must be positive.

Let
\[
\begin{split}
 n&=64s(Z+3),\quad h=n-36(Z+3),\quad
 l=\lceil n/k\rceil,\quad w=lR,\\
 C&=nH6^{2w},\qquad V=(4C)^5,\qquad T=2^L/3^q,\\
 \mathcal B&=\log_2(4s n V C).
\end{split}
\]
Assume
\[
       10^{16} n^5(1+\log_2 n)(1+\log_2 L)\,\mathcal B < L .       \tag{3}
\]
For **every** \(0\le i\le m-l\) one has
\[
                    y_i\le2^{(Z+1)L}.                             \tag{4}
\]
The state \(y_i\) is determined by the next l letters
\((k_j,\ell_j,q_j,a_j)\), \(i\le j<i+l\), with the same rule for
all those i. If there are r different letters and the boundary
states are distinct, then
\[
                       m\le l-1+r^l .                             \tag{5}
\]
There are two **elementary** alternatives. Replace (3) by
\(\mathcal B<L/8\) if either of the following holds.

* Every block multiplier satisfies \(3^{q_i}/2^{\ell_i}\le1/2\).
* The reference multiplier satisfies \(T\le 1/(2nV)\).

There is no bound on the accumulated clock deviations over the
whole path.

For shortcut Collatz blocks take \(y_i=Mx_i\) as in Elimination,
so \(b\cdot a_i=M C_i/3^{q_i}\) and M is a common positive integer
clearing the correction denominators. For example, allow r binary
words of length L with counts \(q_i\) of ones satisfying
\[
 |q_i-q|\le R,\qquad q\log_2 3\le(1+1/(2s))L,\qquad s=\max(r,2).
\]
Set \(k_i=k=H=1,\ Z=3,\ M=3^{\max q_i}\). Use one coordinate
for each correction, padding by zeros. Indeed \(C_i<3^L\) and
\(M C_i/3^{q_i}\le3^{L+2R}\), at most \(2^{3L}\) under (3).
Also \(x_0\le2^L\) gives \(y_0\le2^{4L}\). Thus (4)–(5) hold.
For \(R=0\), (3) allows \(r\le L^c\) for fixed \(0<c<1/5\) at
large L. For bounded R it allows fixed \(0<c<1/6\).
This does not show that every escaping itinerary has a small
enough dictionary.

## 2. The local relation

Use a fresh numbering starting at a boundary with at least l
further blocks. Here write y for its state, and suppose
\[
                           y\le 2^{(2Z+5)L}.                       \tag{6}
\]
Either size condition in §1 implies \(\mathcal B<L/8\).
Set \(t_i=\sum_{j<i} k_j\), and let u be the first index with
\(t_u\ge n\), so \(u\le l\). Write
\[
 \delta_i=\prod_{j<i}2^{\ell_j-k_j L}3^{k_j q-q_j},\qquad
 G(X)=6^w\sum_{i<u} \delta_i X^{t_i}a_i.
\]
Both prime exponents of \(\delta_i\) have absolute value at most w
for \(i\le u\). Thus G is an integer vector polynomial with each
component of coefficient sum norm at most C. Equation (1) gives
\[
                  6^w y+b\cdot G(T)=6^w\delta_u T^{t_u}y_u .       \tag{7}
\]
The right side has binary valuation at least nL.

There is a nonzero integer polynomial Q of degree **less than h**
with coefficients of magnitude below V such that
\[
                     Q G=P+X^n W,\qquad \deg P<h .                \tag{8}
\]
Indeed, the forbidden coefficients give \(s(n-h)<4h/5\)
homogeneous conditions on h unknowns. Inputs in \([0,V)^h\) of
integer coefficients give at most \((3CV)^{4h/5}<V^h\) outputs,
so subtract two with the same output. Each component of P has
norm at most \(nVC\).

By (7)–(8) the rational
\[
                       6^w y Q(T)+b\cdot P(T)
\]
has binary valuation at least nL. Clearing by \(3^{q(h-1)}\)
gives an integer of absolute value at most
\[
       (6^w y nV+s\,2^{ZL}nVC)\max(2^L,3^q)^{h-1}<2^{nL}.
\]
For the strict inequality use (6), \(6^w\le C\),
\(\mathcal B<L/8\) and
\(n-(1+1/(2s))h\ge4(Z+3)\).
Thus
\[
                          6^w y Q(T)=-b\cdot P(T).                \tag{9}
\]
The rational root test gives \(Q(T)\ne0\), since after stripping
initial zero coefficients its nonzero constant coefficient has
magnitude below \(2^L\). Therefore the next l letters determine y
whenever (6) holds. For example choose the first admissible Q in
any fixed enumeration of the finite box for its coefficients.

## 3. An archimedean estimate

Under (3), for any nonzero integer polynomial U of degree below n,
nonzero constant term and norm at most \(nV\), we have
\[
                       |U(T)|>2^{-L/8}.                          \tag{10}
\]
We give the details including the external quantitative input.
In this paragraph logs without subscripts are natural. Use
[Matveev's theorem in the positive real form, Theorem 2 here](https://link.springer.com/content/pdf/10.1007/s40590-019-00263-1.pdf#page=3).
For positive real algebraic numbers \(\gamma_i\) in a real number
field of degree d, it bounds the log of the absolute nonzero
difference \(\prod_i\gamma_i^{b_i}-1\) below by
\[
 -1.4\,30^{t+3} t^{4.5} d^2(1+\log d)(1+\log B)\prod_i A_i ,
\]
where t is the number of factors, \(B\ge\max(1,|b_i|)\), and
\(A_i\ge\max(d\,h_{\rm abs}(\gamma_i),|\log\gamma_i|,0.16)\)
in terms of absolute logarithmic height. Omit zero exponents.

Put \(J=\log(2nV)\). Each root \(\alpha\) of U is nonzero.
Its degree d is at most n, and
\(d\,h_{\rm abs}(\alpha)\le\log\|U\|\le J\)
by the Mahler measure of its primitive minimal polynomial.
In particular \(|\log|\alpha||\le J\), applying the same height
to \(\alpha^{-1}\) if needed. For a positive real root, take
\(\gamma_i=2,3,\alpha\) and exponents \(L,-q,-1\), omitting
the factor 3 when \(q=0\), or the last factor when \(\alpha=1\).
Here \(q\le L\) by (2), and \(T/\alpha\ne1\) by the rational
root test. Use \(B=L\) and the bounds \(2d,2d,J\) for the
corresponding \(A_i\), enlarging J to 1 if necessary. Allowing
also for the factor \(\alpha\) gives
\[
        \log |T-\alpha|>
          -10^{14}n^4(1+\log n)(1+\log L)\,J .                   \tag{11}
\]

For a negative root this follows from \(|\alpha|\ge e^{-J}\).
For a nonreal root, \(\alpha-\overline\alpha\) is nonzero,
has degree at most \(n^2\), and has absolute logarithmic height
at most \(2J+\log 2\), by the elementary sum bound for heights.
Thus \(|T-\alpha|\ge|\alpha-\overline\alpha|/2\)
also gives (11). Multiply over the roots with multiplicity,
using an integral nonzero leading coefficient. Inequality (3)
gives (10).

## 4. The first crossing and the count

Suppose first that \(T\le 2\cdot 6^R\) and (3) holds.
In (9) strip the same initial power of X from Q and P, allowed
by (8). Apply (10) to the stripped Q. We obtain
\[
       y\le s2^{ZL}\,nVC\,(2\cdot 6^R)^n 2^{L/8}
          <2^{(Z+1)L}.                                           \tag{12}
\]
Here (3) absorbs \(n(1+R\log_2 6)+\mathcal B\).
Thus every local state satisfying (6) meets the sharper bound.

If a first violation of (4) occurs, the preceding state y is
at most \(2^{(Z+1)L}\). Positivity and coprimality in (1) imply
\[
                 2^{\ell_i}\le y+b\cdot a_i\le2^{(Z+2)L}.
\]
Consequently \(k_i\le Z+3\), since \(R<L\).
The next state is bounded above by
\[
       2^{(Z+2)L}\,6^R\,2^{(Z+3)L/(2s)}
                       \le 2^{(2Z+5)L}.
\]
It still has at least l future blocks at the asserted violation,
so (12) is a contradiction.

In the elementary expanding alternative \(T\le 1/(2nV)\),
the stripped Q has a nonzero constant coefficient. The sum of
the absolute values of the other terms at T is at most
\(nVT\le1/2\), so the lower bound in (10) can be replaced by
\(1/2\). In (12) the factor \((2\cdot 6^R)^n\) can then be
replaced by one, since \(T\le 1\). Thus the same first-crossing
argument works with only \(\mathcal B<L/8\).

If \(T>2\cdot6^R\), every multiplier in (1) is at most
\(6^R T^{-k_i}<1/2\). Whenever all multipliers are at most
\(1/2\), even under the weaker elementary size condition, the
bound (4) follows directly by induction from
\(s H 2^{ZL}\le 2^{(Z+1)L}\). This case needs no use of §3.

Now (6) holds at all the required boundaries. Equation (9)
gives the common future rule. Among distinct boundary states
there can be at most \(r^l\) eligible indices, proving (5).

## 5. A linear obstruction for expanding words

For nonnegative corrections in (1), (4) gives the additional estimate
\[
        \sum_{j=i}^{i'-1}(q_j\log_2 3-\ell_j)\le(Z+1)L
                   \qquad(0\le i\le i'\le m-l).                 \tag{13}
\]
Indeed \(y_i\ge1\), and iteration of the multiplicative lower bounds
gives this from the upper bound on \(y_{i'}\). This does not require
distinct states.

In the equal-length Collatz example of §1, take every word to have
the same number q of ones. Set \(d=q\log_2 3-L\) and \(s=\max(2,r)\)
as above. For all large L, whenever
\[
           8\log_2 L\le d\le L/(2s),\qquad x_0\le2^L ,
\]
the number of consecutive such words obeys the **elementary** bound
\[
                          m\le384s+4L/d.                           \tag{14}
\]
In fact \(n=384s,\ C=n,\ V=(4n)^5\), and
\(s\le L/(16\log_2 L)\). This gives \(n\le L\) eventually,
\(\log_2(2nV)=11+6\log_2 n\le d\) and \(\mathcal B<L/8\).
Use the second elementary alternative and (13).
For example with \(L/(4s)\le d\le L/(2s)\) and
\(s\le L/(32\log_2 L)\), (14) gives **at most \(400s\) blocks**.
The upper restriction on d in (14) is needed by this argument.
Sequences of high-grade words outside that range are not covered.

[Future.lean](Future.lean) checks the gap budget, the bound on the
next clock by divisibility, the growth step from an upper bound on
the multiplier, the first-crossing induction and the count from a
common future rule. The multiplier construction and archimedean
estimate remain written arguments.

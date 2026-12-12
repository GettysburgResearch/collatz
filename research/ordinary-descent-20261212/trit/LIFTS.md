# A Fourier estimate with a free choice of lifts at every level

**Proposed written theorem.** This estimate allows a prescribed
endpoint to growing precision in an ordinary inverse trajectory.
The new feature relative to [RUN_COST](../proportional/RUN_COST.md)
is a tree of possible lifts of each frequency. We use a
strictly expanding real ratio, randomness in the binary clock,
and a bound on the total mass of the lifts. There is no
conditioning on a fixed choice of all the successive lifts.

## 1. Hypotheses and conclusion

Fix \(Q=3^r,\ r\ge1\) and a positive integer L with
\(2^L>Q\). Write \(M=2^{L+1}\) and choose
\(0<c<1/(4(M+Q))\). Use representatives on the circle in
\((-1/2,1/2]\). Draw iid fair clocks \(l_i\in\{L,L+1\}\).
From \(x_i\) go to any lift
\[
              Q x_{i+1}=2^{l_i}x_i+a_i,\qquad a_i\in\mathbb Z,   \tag{1}
\]
with nonnegative weights of sum at most one after \(l_i\)
is drawn. We view the missing mass as killing. The law
can depend on all previous data but cannot use future
clocks. Use only living paths in all expectations below.
At a black vertex, defined by \(|x_i|\le c\), assume
\[
          \sum_{a_i\ne0}\text{weight of lift}
                         \le C_*|x_i|^2                         \tag{2}
\]
for a fixed constant. Every other vertex is good.
Write G for the number of good vertices from 1 through n.

Given \(D,\xi>0\), some \(\delta>0\) gives, for every odd
\(d\le e^{\delta n}\),
\[
   \boxed{\displaystyle
    \sum_{b=1}^{d-1}
            \mathbb E_{x_1=b/d}\exp(-\xi G)\ll n^{-D}.}          \tag{3}
\]
Each initial value may have its own adapted rule. An initial
odd modulus may include powers of three. The bound includes
nonprimitive fractions. Constants can depend on the fixed
parameters in (1) and (2).

We will use the standard finite irrationality type of
\(\log_2 Q=r\log_2 3\), for example from
[Rhin as quoted in Simons–de Weger, Lemma 12](https://www.impan.pl/shop/publication/transaction/download/product/82263?download.pdf).
Only \(\|q\log_2 Q\|\gg q^{-C}\) for integers \(q\ge1\)
and some finite C is required. This follows also from a
fixed two-logarithm theorem. The proof here does not
use the Subspace Theorem.

## 2. The cost of a long run

Put \(\gamma=L-\log_2 Q>0\). At a black vertex the zero-carry
lift is \(2^{l_i}x_i/Q\), and every other lift is good by
the choice of c. In particular a continuing black run has
only zero carries. Start anywhere in such a run with current
value x. In our application x is nonzero, since after
multiplying (1) back to the first vertex one gets a power
of two times \(b/d\) modulo one. Put
\(R=2+\log_2(c/|x|)\). The number of consecutive black
vertices is at most \(1+R/\gamma\).

For this local argument renumber the current vertex by zero.
If the first subsequent good vertex is \(t+1\), the last
black vertex is
\[
           x_t=x\,2^{S_t}Q^{-t},\qquad
           S_t=l_0+\cdots+l_{t-1} .                            \tag{4}
\]
Before the last black vertex the path follows the unique
zero-carry continuation. Set \(P=\lceil\kappa\log R\rceil\)
for a fixed \(\kappa>0\), for instance \(\kappa=1\).
For any fixed \(\beta>0\) there is \(\sigma>0\) such that
\[
     \sum_t\mathbb E\big[
        1_{\{\text{first good is }t+1\}}
               e^{-\beta G(t+1,t+P)}\big]\ll_\beta R^{-\sigma}. \tag{5}
\]
Here \(G(i,j)\) counts the good vertices on the indicated
inclusive interval. We can restrict the exits to any dates
that leave room for the observations. All estimates are
conditional on the starting history.

Take R large, and fix \(0<\lambda<\kappa\gamma\log2/2\).
If \(|x_t|<R^{-\lambda}\), exit requires a nonzero carry.
Conditional on the clock string, use (2) and sum over
these possible dates on the zero-carry trajectory. The
magnitudes grow by at least \(2^\gamma\) per step, so this
costs \(O(R^{-2\lambda})\). Equivalently the entire iid
clock string can be sampled first independently of the
auxiliary randomization for the transition weights.

At the other exits
\[
         R^{-\lambda}\le |x_t|\le c,\qquad
         S_t-t\log_2Q=R+O(1+\log R).
\]
Thus \(t\asymp R\). Outside a window of
\(O(\sqrt{R\log R})\) integers t centered at
\(R/(\gamma+1/2)\), the cost is \(O(R^{-2})\), by the
binomial tail bound with a sufficiently large window
constant and a union bound over t. Each particular \(S_t\)
in the window has probability \(O(R^{-1/2})\). At a given
t at most \(O(1+\log R)\) values are relevant.

It remains to estimate paths having at most \(\rho P\)
good vertices on \(t+1,\ldots,t+P\), where \(\rho>0\)
will be sufficiently small. All other paths in (5) cost
at most \(e^{-\beta\rho P}\) in total, by disjointness of
the first exits. Fix the **future** string
\(l_t,\ldots,l_{t+P-1}\). For each t this string has the
same law and is independent of \(S_t\). We may bound the
sum over t for one common string, and then average it.
During these P steps there are at most \(2\rho P\)
nonzero carries, since each such edge touches a good
vertex and the vertex at t was black. The carries have
absolute values at most \(M+Q\). There are at most
\[
                    C_\rho e^{\eta(\rho)P},\qquad
                         \eta(\rho)\to0\quad(\rho\downarrow0)
\]
possible carry strings by binomial counting. For each
one, (1) and \(|x_{t+P}|\le1/2\) confine \(x_t\) to a
real interval of length at most \(2^{-\gamma P}\).
On the prescribed sign and \(|x_t|\ge R^{-\lambda}\), this
confines \(\log_2|x_t|\) modulo one to an arc of length
\[
           O(R^\lambda 2^{-\gamma P})\ll R^{-\lambda'}
\]
for some \(\lambda'>0\) independent of \(\rho\).
By (4) this tests only
\(\log_2|x|-t\log_2Q\) modulo one.

In any window of length \(W\asymp\sqrt{R\log R}\) the
number of t passing **one** such arc test is
\(O(W R^{-\lambda''})\) for some \(\lambda''>0\).
Indeed divide into consecutive pieces of length
\(\lfloor R^\chi\rfloor\) with
\(0<\chi<\min(1/3,\lambda'/C)\), for the irrationality
exponent C of §1. Two visits in one piece are impossible
for large R by the stated lower bound. Take
\(\lambda''=\chi\).
Choosing \(\rho\) sufficiently small and multiplying by
the atom bound, the number of candidate \(S_t\) per t and
the number of carry strings yields a negative power of R.
Here we bound by **existence** of a compatible carry string,
so no cost for the number of ways to choose lifts in earlier
steps is needed. This proves (5).

## 3. Paying for all black runs

Use \(I=[1,\lfloor n/2\rfloor]\), and let
\[
       W=G+\sum_B\log(1+|B|)
\]
where the sum is over maximal black runs in I. For every
\(\xi>0\) there exist \(\epsilon,C>0\) with
\[
               \mathbb E\exp(\epsilon W-\xi G)\ll(n+1)^C .      \tag{6}
\]
This is uniform over the allowed d with \(\delta\le1\).
Indeed \(x_i\ne0\) has denominator dividing \(dQ^{i-1}\),
so all the starting values of R in I are \(O(n+1)\) and
\(P=O(\log(n+1))\).

Scan I. Whenever a black vertex is found, even in the
middle of a preexisting run, take the length l of its
remaining black segment up to the first good vertex or the
end of I. If a first good vertex occurs within I, include
the P observations beginning at this good vertex, using
the value of P at scan entrance, then resume after them.
If no such good vertex occurs, stop. This is an adapted
procedure with disjoint observation intervals, all inside
the sample for large n. Pass over other good vertices.

For a processed segment with exit in I charge
\(\log R\) and use the discount in (5) with \(\beta=1\).
By (5) a small fixed positive power of R times this discount
has bounded conditional expectation with the indicator of exit, uniformly in
the entrance history. Assign factor one to an unfinished
segment. Dividing by a common bound \(C_0\ge1\) at every
entrance and iterating conditional expectations gives
\[
      \mathbb E\exp\left(\sigma_0\sum_{\rm exited}\log R
                       -G-(G+1)\log C_0\right)\le1
\]
for some \(\sigma_0>0\). In fact each completed entrance
uses a distinct good vertex. With killing use zero weight
on dead paths. Every processed length has
\(\log(1+l)\ll1+\log R\), and the skipped observations
cost at most the sum of their lengths, \(O(\sum\log R)\).
A last unfinished segment costs \(O(\log(n+1))\). Splitting
a run can only increase the sum of its logarithmic costs.
These facts and Jensen, raising the last estimate to a
sufficiently small positive power, give (6).

## 4. Recovering the small starting denominator

Fix a large positive integer J. Choose J disjoint consecutive
intervals within I, each of length at least \(c_J n\) for a
constant \(c_J>0\), so that each \([i,j]\) satisfies
\[
                2^{\gamma(j-i)}> 2d Q^{i-1}.                   \tag{7}
\]
For example take the endpoints to grow geometrically with
a fixed ratio \(B>2+2\log_2 Q/\gamma\), ending at
\(\lfloor n/2\rfloor\), rounding and using disjoint intervals
between successive endpoints. Then make \(\delta>0\) small
enough depending on J. This is the only place the exponential
range is shortened.

Describe the good and black pieces of \([i,j]\) by giving
each good vertex separately, the length of each maximal
black run, the sum of its **internal** edge clocks, and
the clock and signed carry of each edge between pieces.
Also give the sum of the clocks before i. The possible
descriptions with local cost
\(E=\#\mathrm{good}+\sum\log(1+\text{run length})\le u\)
number at most
\[
                        C(n+1)e^{C u}                           \tag{8}
\]
with constants independent of J, by length coding as in
[FREQUENCIES §2](../proportional/FREQUENCIES.md).
Within a black run all carries are zero. Two paths with the
same description therefore have a difference at j of magnitude
at least \(2^{\gamma(j-i)}\) times the difference at i,
unless both differences vanish. The grid at i has spacing
\(1/(dQ^{i-1})\), so by (7) the values at i must coincide.
Multiplying (1) back to the first vertex and using the given
initial clock sum recovers b modulo d, since d is odd.
This identification works across **all clock and lift paths**.

No interval can be entirely black, by (7), the lower bound
on \(|x_i|\), and pure real expansion. Thus a black run
in I meets at most two intervals. The sum of the J local
costs is at most \(2W\). Each local cost is at least
\(\log(1+c_J n)\) by multiplying one plus the piece lengths,
so \(W\ge(J/2)\log(1+c_J n)\).

On \(u\le W<u+1\) one interval has cost at most
\(2(u+1)/J\). By (8) at most \(C J(n+1)e^{2C(u+1)/J}\)
initial numerators b can occur. For each such b use (6)
with the given \(\xi\) to bound the discounted mass by
\(O((n+1)^{C'}e^{-\epsilon u})\).
First take J large enough that \(2C/J<\epsilon/2\) and
\(\epsilon J/4>D+C'+3\), then sum over the permitted u.
This proves (3).

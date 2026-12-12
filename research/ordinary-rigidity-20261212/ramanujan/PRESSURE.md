# Polynomial stopping-time moments on the starts without early descent

**Proposed written theorem.** Use the shortcut \(T(2m)=m,\ T(2m+1)=3m+2\).
Choose either row in [EXPONENTS](../pressure/EXPONENTS.md).
In the first, P is all positive integers and \(L=\nu=\tfrac12\log(4/3)\).
In the second, P is the set visiting 1 and \(L=c=\lim_n c_n\), where
\[
 c_n=\sum_{T^n x=4,\ x>0}1/x,\qquad s(x)=\min\{j\ge0:T^jx\le2\}.
\]
An empty minimum is infinity. Use the exponents of that note
\[
 \alpha=\sup\{a>0:(L-c_n)_+=O_a(n^{-a})\},\qquad
 \beta=\inf\{b>0:s(x)=O_b(x^b)\text{ on P}\}.
\]
Take empty suprema to be zero and empty infima to be infinity,
with extended reciprocals \(1/0=\infty,\ 1/\infty=0\).

Take any integer-valued g satisfying
\[
   g(x)\ge g_0(x)=4\lceil(1+\log_2 x)/3\rceil,\qquad
   \log g(x)=o(\log x).
\]
No monotonicity is required. Write
\[
   D_g=\{x\in P:T^i x\ge x\ \ (1\le i\le g(x))\}.
\]
For example g can exceed every fixed power of the logarithm.
Define, for \(u\ge1\),
\[
 \Theta_g(u)=\sup\left\{v>0:
      \sum_{x\in D_g}\frac{s(x)^v}{x^u}<\infty\right\}.
\]
Then \(\Theta_g=\Theta\) is independent of g. We have
\[
 \boxed{\quad
 \Theta(1)=\alpha,\qquad
 \Theta(u)=\sup\left\{v>0:
       \sum_{x\in P}\frac{s(x)^v}{x^u}<\infty\right\}
          \quad(u>1).\quad}                                       \tag{1}
\]
Thus the single reciprocal sum at 4 detects exactly the moment
threshold **at weight \(1/x\)** on these sparse sets. At \(u>1\)
the same stopping-time pressure is obtained even if the restriction
is dropped entirely. With \(\kappa=0.06102\) from
[PR229, Barrier (3)](https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/BARRIER.md),
for \(u>1\) we have
\[
 \boxed{\qquad
 \alpha+\frac{u-1}{\beta}
 \ \le\ \Theta(u)\
 \le\ \min\left\{\frac{u}{\beta},
             \alpha\left(1+\frac{u-1}{\kappa}\right)\right\}.
       \qquad}                                                    \tag{2}
\]
In particular \(\Theta(1+)=\alpha\) and
\(\lim_{u\to\infty}\Theta(u)/u=1/\beta\).
When finite, \(\Theta\) is concave by Hölder's inequality.
Attaining the first upper bound throughout would require a stronger
count of unusually late starts, as explained in §4.

## 1. Dropping to a selected start

We use exactly the logarithmic forms estimate of
[CASCADE §1](../altitude/CASCADE.md).
Starting at x, while a strict decrease is available within
the next \(g(x)\) steps, go to the **first** strictly smaller
state and repeat with the new state in place of x.
There are only finitely many strict drops. The resulting y is
in \(D_g\), by forward invariance of P, and if j steps were used,
\[
               T^j x=y,\qquad T^i x\ge y\quad(0\le i\le j).
\]
For \(x\le X\) the total j is at most
\[
        J_g(X)=O_g\left((1+\log X)
                    (1+\max_{z\le X} g(z))^{B+1}\right),            \tag{3}
\]
for an absolute finite B. In particular this is \(X^{o(1)}\)
and for \(g_0\) it is a fixed power of \(1+\log X\).

Indeed for a drop from z after l steps with q odd departures,
\(3^q2^{-l}<1\) by the nonnegative affine correction. Thus
\(l\log2-q\log3\gg (1+l)^{-B}\), including \(q=0\).
The logarithmic correction accumulated in the l steps is at most
\(l/(3z)\), since all departing states are at least z.
For large z this costs at most half the lower bound as
\(l\le g(z)=z^{o(1)}\). Sum the resulting logarithmic drops and
allow a fixed total cost for the finitely many smaller z.
This proves (3).

For fixed j,y and \(U\ge1\), the number of possible sources
in \([U,2U)\) obeying the above minimum condition is
\[
                      O((1+j)U/y).                                 \tag{4}
\]
We can restrict to \(y<2U\). For \(j>y\) this is trivial.
Otherwise use the fiber estimate of the same PR229 Barrier note,
or argue directly. The formula \(2^j y=3^q x+C\) gives
\(0\le C\le j 2^j/3\), since each odd step contributes to
\(C/(2^jy)\) at most \(1/(3y)\). Thus \(3^q U\le 2^j y<3^{q+1}U\),
fixing q. The possible x have diameter at most \(jU/y\).
In particular for every \(u\ge1\), their total \(x^{-u}\) weight
is \(O_u((1+j)y^{-u})\).

## 2. Reading the pressure using tails

For \(D\subset P\) write
\[
           A_D(N,u)=\sum_{\substack{x\in D\\s(x)>N}}x^{-u}.
\]
When \(\sum_{x\in D}x^{-u}<\infty\), the supremum of the
positive v with finite moment is exactly the supremum of the
positive a such that \(A_D(N,u)=O(N^{-a})\). One implication
is Markov's inequality. For the other use any \(0<v<a\) and
sum over dyadic time bands. A positive decay rate automatically
excludes infinite times in D.

The required summability on \(D_g\) holds even at \(u=1\).
In the octave \([2^m,2^{m+1})\) this set has size
\[
                            O(2^{(1-\kappa)m})                      \tag{5}
\]
by Barrier (3), since none of these starts drops even below
its own initial value in the indicated time.

For \(u>1\) dropping from all of P, and for \(u=1\) dropping
only from \(D_{g_0}\), gives equality of the respective tail
exponents with that for \(D_g\). In either case restrict first
to \(x\le N^C\) for a fixed large C. By (3), \(j=N^{o(1)}\)
is an upper bound on the time used, so a start with \(s(x)>N\)
gives a y with \(s(y)>N/2\), including the infinite case.
Sum (4) over all possible j and \(O_C(\log N)\) octaves.
The restricted weight is at most
\[
                        N^{o(1)} A_{D_g}(N/2,u).
\]
Above the cutoff the cost is \(O_u(N^{-C(u-1)})\) for \(u>1\),
and \(O(N^{-C\kappa})\) on \(D_{g_0}\) at \(u=1\) by (5).
Take C as large as necessary for any strictly smaller exponent.
The other inequality follows by inclusion. This proves the
independence and the second assertion of (1).

## 3. The scalar endpoint

Use [LATE (1)](../pressure/LATE.md) with parameter
\(0<\theta<1\) and \(J=\lfloor N^\theta\rfloor\).
If \(0<a<\alpha\), its lower bound gives
\[
    \max_{0\le i\le J}
     \sum_{\substack{2^i<x\le2^{i+1},\ x\in P\\s(x)>2N}}1/x
                   \ll_{a,\theta} N^{-a}.
\]
Sum over these octaves and use (5) for the remaining tail
on \(D_{g_0}\). As \(\theta\) is arbitrary this proves
\(\Theta(1)\ge\alpha\).

For the converse take just the octave \((Y,2Y]\),
\(Y=2^{\lfloor N^\theta\rfloor}\). The unsmoothed inequality
of [EXPONENTS](../pressure/EXPONENTS.md) is
\[
          L-c_N\le \tfrac12
          \sum_{\substack{Y<x\le2Y,\ x\in P\\s(x)>N}}1/x
                      +O_A((\log Y)^{-A}).                          \tag{6}
\]
It follows from the nonnegative loss in LATE (5).
Apply the drop procedure directly with \(g_0\).
The bound in (3) is \(O(N^{(B+2)\theta})\), hence \(o(N)\)
for sufficiently small fixed \(\theta\). Using (4) and summing
over j bounds the sum in (6) by
\[
                 O\left(N^{2(B+2)\theta}
                             A_{D_{g_0}}(N/2,1)\right).
\]
Two dyadic octaves may be used for the endpoint convention.
Take \(\theta\) arbitrarily small, then A large. This proves
\(\alpha\ge\Theta(1)\) and finishes (1).

## 4. Interpolation and the counting issue

For any finite \(b>\beta\), \(s(x)^w\ll x^{bw}\) when \(w>0\).
Multiply any convergent moment at \(u=1\) on \(D_g\) by
\(s(x)^{(u-1)/b}x^{1-u}\), a bounded factor. The zero moment
is also available by (5). This proves the lower estimate in (2)
by letting b decrease to \(\beta\), using monotonicity alone for
\(\beta=\infty\). The first upper estimate follows since any
convergent moment on all of P forces \(s(x)\ll x^{u/v}\).

For the other upper estimate suppose the v moment at u converges.
With \(0<\lambda<\kappa/(u-1+\kappa)\), Hölder gives
\[
  \sum_{x\in D_g}s(x)^{\lambda v}x^{-1}
    \le\left(\sum_{x\in D_g}s(x)^v x^{-u}\right)^\lambda
        \left(\sum_{x\in D_g}
              x^{-1+\lambda(u-1)/(1-\lambda)}\right)^{1-\lambda}.
\]
The last sum is finite by (5). Thus \(\alpha\ge\lambda v\).
Let \(\lambda\) increase to its upper endpoint to obtain (2).

For instance when \(0<\beta<\infty\), if \(\alpha=1/\beta\)
then at most \(X^{o(1)}\) integers in \([X,2X)\) can have
\(s(x)\ge X^{\beta-o(1)}\) in P. Indeed use (1) at any fixed
\(u>1\) with any \(v<u/\beta\), then let v increase to \(u/\beta\).
More generally \(\alpha=1/\beta\) in this range is equivalent
to the bounds, for every fixed \(0<w\le\beta\),
\[
 \#\{x\in D_g\cap[X,2X):s(x)\ge X^w\}
                    \le X^{1-w/\beta+o(1)} .                       \tag{7}
\]
Necessity follows from the moments at \(u=1\). Conversely take
\(0<v<1/\beta\) and split \(\log s(x)/\log X\) into bands of
a sufficiently small fixed width h. Up to exponent h use (5),
giving octave cost \(O(X^{hv-\kappa})\). In a band starting at
\(0<w\le\beta\) use (7), giving cost at most
\(X^{hv-w(1/\beta-v)+o(1)}\).
For the very small w bands use the minimum of this and
\(O(X^{(w+h)v-\kappa})\). The exponents are uniformly negative
for h small by splitting at \(w=\kappa\beta/2\).
Use \(\beta\) itself as a final left endpoint, since
\(s(x)\ll_h x^{\beta+h/2}\).
This gives convergence of the v moment, proving sufficiency.

No polynomial time bound or vanishing of the scalar deficit is
assumed in (1)–(2). This argument does not establish (7) or
universal convergence.

## 5. A further restriction to the least members of local meeting classes

In fact one may use the much smaller set
\[
     D_g^*=\{x\in P:\ \text{there are no } z<x,\quad z>0,\quad
                       i,j\le g(x)\text{ with }T^i x=T^j z\}.
\]
The quantifier is over nonnegative dates, which may be different.
In particular **all conclusions (1)–(2) and (7) hold with**
\(D_g^*\) **in place of** \(D_g\).
For example every sufficiently large selected x is odd and cannot
be 2 modulo 3. The further tests include all other ways of joining
x at an early state. At equal dates and equal odd counts, a smaller
z might be extremely close to x. In this case bounding the number
of consecutive moves is essential.

Whenever a replacement of x is available, use the smallest such z
and keep a pair of witnessing paths. This stays in P. Every state
on both paths is at least z. On the path from x this follows by
taking the state itself as the other source. On the path from z
use its remaining distance to the meeting. At each step both
paths of the replacement are thus entirely above or at the new
minimum.

Consider only successive replacements with both endpoints in
\([U,2U)\) for large dyadic U, and put \(G=\max_{w\le2U}g(w)\).
Write \(p,q\) for the respective odd counts of the two paths.
Then
\[
 \left|\log(x/z)-(i-j)\log2+(p-q)\log3\right|
                           \le 2G/(3U).                            \tag{8}
\]
Whenever \((i,p)\ne(j,q)\), the logarithmic forms bound makes the
positive logarithmic decrease at least \(c(1+G)^{-B}\), since
\(G=U^{o(1)}\). There are at most \(O((1+G)^B)\) such moves
inside this octave.

Consider one consecutive run with the two clocks equal on
each move. Let l be the greatest common meeting date used
by any of its moves, so \(l\le G\). At l all members in the run
have the same state and odd count by continuing the shorter
meetings synchronously. In fact all their states through l are
at least U. To see this at date \(t\le l\), connect neighbors
along the run if their meeting date is less than t. Inside each
connected interval all states at t agree. There is an edge with
date at least t, so each such interval has a member incident to
one of these edges. That member has a witness through t staying
at least U, as required. Apply the logarithmic correction bound
at date l to the largest and smallest members of the run.
Their log ratio is \(O(G/U)\), so the run has length \(O(1+G)\)
by strict decrease in integers.

There is at most one exit from each octave. Thus at most
\(O((1+G)^{B+1})\) moves start there, counting also the possible
exit, each costing at most \(2G\) steps. Small octaves cost a
constant. Starting at any \(x\le X\), the total cost is bounded by
\[
          J=O_g((1+\log X)(1+\max_{w\le 2X}g(w))^{B+2})
                     =X^{o(1)}.
\]
Let y be the final member in \(D_g^*\).
All these paths compress to one meeting
\(T^i x=T^j y\), \(i,j\le J\), with all states on both paths
at least y. Indeed two successive meetings can be combined at
the later of the two dates on their shared path. Continue the
earlier meeting along the intervening portion of that path, so
no additional states are needed. Apply this inductively.

On \(x\in[U,2U)\), for fixed y and given \(i-j,p-q\), (8) now
holds with right side \(2J/(3y)\). If \(y\ge J\) the possible
sources are contained in an interval of length \(O(JU/y)\).
Summing over the two integer differences and using \(y<2U\)
gives \(O((1+J)^3 U/y)\) possible sources per y. When \(y<J\)
this is already trivial. Their total \(x^{-u}\) weight is
\(O_u((1+J)^3 y^{-u})\) for \(u\ge1\).

In the tail proof of §2, take \(X=N^C\), so \(J=N^{o(1)}\).
If \(s(x)>N\), the initial path has not yet visited the pair,
and \(s(y)>N-J\) by the meeting. The last weight bound and
summation over the octaves again cost only \(N^{o(1)}\).
This proves equality of the tail exponents between \(D_g\)
and \(D_g^*\) including \(u=1\). Use inclusion for (5) and
the same moment argument in §4 for (7). The restriction does
not rule out an absolute component minimum different from 1.

## 6. A bound using only distances to smaller integers

For \(x>2\) in P put
\[
    r(x)=\min\{\max(i,j):T^i x=T^j z,\quad 1\le z<x\},
    \qquad
    b_*=\inf\{b>0:r(x)=O_b(x^b)\text{ on this domain}\}.
\]
Use infinity at an empty minimum. The inequality \(r(x)\le s(x)\)
is immediate on this domain. The reverse bound at the level
of powers is
\[
                     b_*\le\beta\le(B+2)b_* .                     \tag{9}
\]
In particular, for the all-positive population, a uniform
subpower distance to *any smaller meeting partner* is equivalent
to a uniform subpower time to 1. Testing \(r(x)>n\) uses only
the dates through n on the integers through x.

In fact suppose all these distances through X are at most R,
with \(R\ge1\). Starting from any \(x\le X\) in P repeat §5
with this fixed cap until reaching the pair. A smaller member
meeting an integer in P is still in P, since membership is
invariant under T. In each octave with
\(U\ge C(1+R)^{B+1}\) the same proof works, taking C large enough
that \(2R/(3U)\) in (8) is less than half the lower bound from
logarithmic forms. There are \(O((1+R)^{B+1})\) moves per such
octave. In all the remaining octaves together there are also
\(O((1+R)^{B+1})\) moves, simply by strict decrease in integers.
Compress the paths into one meeting. The pair \(\{1,2\}\) is
forward invariant, so
\[
         \max_{x\in P,\ x\le X}s(x)
                \ll(1+R)^{B+2}(1+\log X).
\]
This proves (9), including the possibility of a nonterminating
component.

There is a moment version involving only the local test r. Define
\[
     a_*=\sup\left\{v>0:
       \sum_{\substack{x\in P,\ x>2\\ r(x)>g_0(x)}}
                                      \frac{r(x)^v}{x}<\infty\right\}.
\]
Then
\[
                 \frac{\kappa a_*}{B+2}\le\alpha\le a_* .           \tag{10}
\]
For the upper bound use (1) on \(D_{g_0}^*\) and \(r\le s\).
Finiteness at v in the definition of \(a_*\) implies
\(b_*\le1/v\), using also the logarithmic bound on the omitted
terms. Now (9) and \(\alpha\ge\kappa/\beta\) give the first bound.
The latter inequality follows from (2) by dividing by u and
letting u grow, or directly by combining (5) with any polynomial
time bound. This does not establish a positive v in (10).

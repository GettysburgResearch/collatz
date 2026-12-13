# Counting doubled periods at the first determinant

**PROPOSED written result, source-qualified.** The probabilistic inputs
are [PR 237, REFLECTION (1)][R] and [PR 231, PAIR (1)][P], with
their stated dependencies. Use the shortcut $T(x)=(3^ex+e)/2$,
$e=x\bmod2$, on rationals with odd denominator. Write $Q_m$ for the
number of odd departures in m steps. Fix $C>0$. Uniformly for integers
$|k-n/2|\le C\sqrt n$, let $D=2^n-3^k$, positive for n large.

**Theorem.** The number of distinct positive rational orbits with
least period $2n$, exactly $2k$ odd departures and reduced denominator
dividing D is
$$
                      2^n n^{-2+o(1)}.                              \tag{1}
$$
Already this many have opposite phases differing by one at an
equal-count cut. Thus testing the [Frobenius trace](../grid/TOWER.md)
at extension degree D on primitive necklaces of length $2n$ and
grade $2k$ gives $2^n n^{-1+o(1)}$ with the log weight there. Compare
the contribution $\asymp_C 2^n/\sqrt n$ of period n and grade k,
by the central binomial estimate and removal of word powers.

The second determinant is $D(2^n+3^k)$. A primitive orbit counted
here cancels the **whole** second factor. This is far less cancellation
than would be needed for an integer orbit. The central grade is
essential to this result. Nothing is inferred at the critical slope
$\log_3 2$.

## Exchange at a tied cut

Slide the length-n window around a $2n$ cycle. Its grade changes
by at most one per date and the opposite window has complementary
grade out of $2k$. Thus at some cut the two grades are k. Write
$X,Y=T^n X$ for the opposite phases. Since
$2^n(Y-X)=C_w-DX$ for the first affine constant $C_w\in\mathbb Z$,
the difference has both odd denominator and denominator dividing
$2^n$. It is integral and nonzero by the least period. Choose X to
be the smaller, write $c=Y-X>0$ and put $x=X\bmod2^n$.

Use the following event on one uniform residue x modulo $2^n$.
$$
 E_n(k,c):\qquad Q_n(x)=Q_n(x+c)=k,\qquad
                    T^n(x+c)=T^nx-c.                              \tag{2}
$$
It is unchanged by shifting the representative by a multiple of
$2^n$ because the grades agree. The cut above gives (2). Conversely,
given (2), set
$$
       X=x+\frac{2^n}D(T^nx-x-c),\qquad Y=X+c.
$$
Both initial n-words persist and direct substitution gives
$T^nX=Y$, $T^nY=X$. These points are positive since the full word has
positive intercept and multiplier less than one. They have
denominator dividing D. This gives a bijection with rooted exchanges,
including those of smaller period. The latter have least period
dividing $2n$ but not n, hence at most $2n/3$, and contribute at most
$\sum_{\ell\le 2n/3}2^\ell$ rooted exchanges by uniqueness of the
affine fixed point and of the opposite phase.

[Exchange.lean](Exchange.lean) checks the scaled affine calculation,
the forward construction from the test, the discrete crossing lemma
and three short loops. The asymptotics are written proofs.

## The counted pair and two estimates

Use one Haar binary input. Sort the two current arms by their counts
(including any initial count offsets). With gap $h\ge0$ the states
are $Z,3^h Z+v$, where $v\in\mathbb Z$ for the charts we use. Use
the original order on an initial tie, and preserve order on reaching
a tie. At any binary prefix Z is fresh Haar. Indeed the next bit e
of Z is fair, the other parity f is determined by e and v, and after
conditioning the new base is an affine function of the unused binary
tail with odd slope. This holds for either arm. Before reordering,
$$
   h'=h+f-e,\qquad 2v'=3^f v+f-3^{h'}e .
$$
If $h'=-1$ exchange arms and use $(1-3v)/2$ as offset. Accordingly
$U=|v|/3^h$ satisfies $U'\le3^e U/2+1$. For any fixed $0<\theta<1$,
$$
 \mathbb E U_t^\theta\le \rho^t U_0^\theta+(1-\rho)^{-1},\qquad
 \rho=(1+3^\theta)2^{-1-\theta}<1.                                \tag{3}
$$
Write $\sigma$ for the first simultaneous tie and zero offset
(fusion, absorbing), and $\tau$ for the first count tie. By [P, (1)][P]
$$
 \Pr(\sigma>t)\ll_\theta (1+h+U_0^\theta)/\sqrt{t+1}.               \tag{4}
$$
The $U_0^\theta$ in (4) can be replaced by
$\sqrt{\log(2+U_0)}$ by allowing $O(1+\log(2+U_0))$ initial
steps in (3), as in [GRID (5)](../grid/GRID.md).

Subtract the starting lower count from both counts and keep the
starting order fixed when naming the two final coordinates i,j.
For $1\le h\le t^A$ the comparison [R, (1)][R] says the joint
subprobability on $\tau>t$ differs in sum norm by
$O_A(t^{-\delta}\min(1,h/\sqrt t))$ from
$$
 K_t(i,j)=1_{i<j}\{\pi_t(i)\pi_t(j-h)-\pi_t(j)\pi_t(i-h)\},
 \qquad \pi_t(u)=2^{-t}\binom tu,                                  \tag{5}
$$
zero-extending the binomial masses. Put $K_t=0$ for $h=0$.

For use on successive blocks we need the weaker absolute estimate
$$
 \left\|\Pr((i,j)\in\cdot,\sigma>t)-K_t\right\|_1
       \ll_A t^{-\delta'}\quad(0\le h,U_0\le t^A)                  \tag{6}
$$
for some $\delta'>0$. Indeed (3) and a union bound allow us to stop
if U exceeds $t^{A'}$ up to date t at cost $O_A(t^{-3})$ by
choosing $A'$ large. If $\tau\le t-\lfloor\sqrt t\rfloor$, restart
(4) with its logarithmic dependence at the tie to get
$O_A(t^{-1/4}\sqrt{\log t})$ remaining survival probability on
prefixes with U in range. Later first ties have mass
$O_A(t^{-\delta}+t^{-1/4})$ by differencing (5) at the two dates.
Indeed the sum of K is $\Pr(-h<S\le h)$ with S the difference of
two independent fair binomials. Adding the independent final
$\lfloor\sqrt t\rfloor$ steps changes this probability by at most
the largest initial atom $O(t^{-1/2})$ times twice the expected
absolute increment $O(t^{1/4})$. This proves (6) including initial
ties.

## Upper bound by approaching the diagonal on several scales

The following bound is useful because a single application of the
sum-norm error in (5) need not resolve an individual cell. Start
with any counts and a chart $h,U_0\le n^A$. For $N\asymp n$,
uniformly over targets k, the probability of surviving without
fusion through N and **both** counts being within $(\log n)^2$
of k at N is at most
$$
                         n^{-3/2+o(1)}.                            \tag{7}
$$
Here and below an upper bound with $o(1)$ allows an arbitrarily
small fixed exponent loss.

To prove it, fix a small $\eta>0$ and take $0<a<1/2$ with
$3a/2<\delta'$. Starting at $m=N$ dates remaining, while
$m\ge n^\eta$ run a block down to $m'=\lfloor m^{1-a}\rfloor$
remaining. There are boundedly many blocks for fixed $a,\eta$.
At the new date require both counts to be within
$2\sqrt{m'}\log n$ of $k-m'/2$. The part of the desired event
failing any such test is superpolynomially small by conditional
binomial tails on the remaining dates, since even the last $m'$
dominates $(\log n)^4$. Each arm separately has independent fair
future parities. We also discard any prefix with U larger than
$n^{A'}$ for a sufficiently large constant at total cost $O(n^{-10})$
by (3). These are unconditional errors, incurred only once per test.

At a retained starting prefix, (6) applies to the next block,
since its length $t=m-m'\asymp m$ and $n\le m^{1/\eta}$.
By $\|\pi_t\|_\infty\ll t^{-1/2}$ and
$\|\Delta\pi_t\|_\infty\ll t^{-1}$ (e.g. Fourier inversion of
the binomial), subtract the two products in (5) to obtain
$K_t(i,j)\ll |i-j|t^{-3/2}$. Thus the conditional probability
of passing this test without fusion is
$$
 \ll (m'/m)^{3/2}(\log n)^3+m^{-\delta'}
 \ll (m'/m)^{3/2}(\log n)^3 .
$$
Multiplying gives $O(n^{-3(1-\eta)/2}(\log n)^{O_{a,\eta}(1)})$.
Letting $\eta$ be arbitrarily small proves (7).

In (2), first restrict $1\le c\le n^8$. Set $L=\lceil B\log n\rceil$
with B sufficiently large. Survive to $\lfloor n/2\rfloor$ at
cost $n^{-1/2+o(1)}$ by (4) with logarithmic dependence. At $n-L$
both counts must be within L of k and still unfused. Apply (7) on
this next block. At both cuts discard $U>n^{A'}$ as above, with
total cost now $O(n^{-20})$ per c. Finally, $U_n=c$. From (3) on
the last L dates with B chosen after $A',\theta$, the conditional
probability of $U_n\ge c$ is $O_\theta(c^{-\theta})$. Thus
$$
 \sum_{c\le n^8}\Pr(E_n(k,c))
     \ll_\theta n^{-2+o(1)}n^{8(1-\theta)}+O(n^{-12}).
$$
Take $\theta$ arbitrarily close to one.

It remains to count orbits with maximum greater than $n^8$. There
is a phase at most $M=100$ for n large, since the log deficit
$2n\log 2-2k\log3$ equals the sum over odd phases of
$\log(1+1/(3x))$. Take the last such low phase before the climb.
Among starts $0<x\le M$ of denominator dividing D, every j-bit word,
$j\le n$, occurs at most $O_M(2^{n-j})$ times by the parity bijection.
For fair bits the real affine recursion starting at M dominates
that from x with the same bits, and has mean $M+j/4$. Markov and a
union bound give $O(2^n n^{-6})$ possibilities reaching the high
level within n dates. Otherwise the first n images after the low
phase all exceed M. From the first image, at most $(3M+1)/2$,
the next $n-1$ factors are at most $(3+1/M)^e/2$. Hence the
fraction of odd bits exceeds $1/2$ by a fixed amount for n large,
giving exponentially fewer than $2^n$ possibilities. This handles
all remaining orbits and proves the upper bound.

## Lower bound by steering from an interior box

We prove $\Pr(E_n(k,1))\ge n^{-2-o(1)}$. Start $x,x+1$ with e zero,
at cost $1/2$, giving $h=1,v=2$ and counts $I=0,J=1$. Impose
**no count tie** from here through a sequence of checkpoints. At
a checkpoint with m dates remaining require
$$
 \sqrt m\le k-I-m/2\le2\sqrt m,\qquad
 -2\sqrt m\le k-J-m/2\le-\sqrt m,\qquad U\le H .                    \tag{8}
$$
H will be a large constant. First run to $m=\lfloor n/2\rfloor$.
The probability of the two count conditions and no tie is
$\gg_C n^{-1/2}$ by (5) with its **relative** error. To see this,
for $h=1$ all cells of the box have mass $\gg_C n^{-3/2}$
under K by the adjacent binomial ratio and Stirling. There are
$\asymp n$ cells. The U condition can be imposed for large H.
Indeed if this block has length t, (3) from its midpoint gives
$$
 \mathbb E[U_t^{1/2}1_{\tau>t}]
     \ll \rho^{\lfloor t/2\rfloor}+\Pr(\tau>\lfloor t/2\rfloor)
     \ll t^{-1/2}
$$
using (5). Thus the discarded mass is $O(H^{-1/2}t^{-1/2})$.

Fix a large integer R. Repeat from m to $m'=\lfloor m/R^2\rfloor$
remaining provided $m'\ge m_0$, a sufficiently large constant.
Uniformly at each retained prefix the next box with no intervening
tie has probability at least $c_*R^{-3}$, for an absolute $c_*>0$.
Indeed $h=J-I\in[2\sqrt m,4\sqrt m]$ at the start, and $j-i$
in the next box is comparable to $\sqrt{m'}$. All four binomial
arguments in (5) lie within an absolute multiple of $\sqrt t$
of $t/2$, where $t=m-m'$. In this range
$$
 K_t(i,j)\gg \frac1m\frac{h(j-i)}m.
$$
For detail, $r(s)=\pi_t(s-h)/\pi_t(s)$ is bounded above and
below by positive constants there and
$r(s+1)/r(s)=(s+1)(t-s+h)/((s+1-h)(t-s))\ge1+h/t$.
Factor out $\pi_t(i)\pi_t(j)$ and difference r. Summation over
$\asymp m'$ cells gives the bound for K. First choose H large
depending on $R,C$ so that (3) with $\theta=1/2$ discards at most
a quarter of this bound for t large enough, then choose $m_0$ large
so that the transient term in (3) and the error of (5) are small
enough. This establishes the assertion with $c_*$ independent of R.

There are at most $\log n/(2\log R)$ such transitions. We now show
that from the last box, $m_0\le m<R^2(m_0+1)$, some prescription of
the remaining m binary bits gives both counts exactly k and offset
$-1$ in the original order. Its cost is bounded below by a positive
constant depending only on $R,C$.

### Closing with the desired sign

We can steer from (8) to a tie with offset $-1$ in
$O_H(\sqrt m)$ steps. Keep the original lower arm as the base
until the gap vanishes.

* If $v\ge0$, choose $e=0$ for $O_H(1)$ steps. The gap never
  decreases and $v/3^h$ is halved with additive error at most
  $1/(2\cdot3^h)$. Once the ratio is less than $1/4$, take $e=1$.
  For either f the offset becomes strictly negative and the gap
  remains positive for m large.
* With negative offset and gap $h>0$, force a mismatch and take
  $e=1,f=0$ at that mismatch. Matching steps and this mismatch
  preserve negativity. At most $\nu_2(3^h-1)$ matching steps are
  needed. Otherwise, writing $s=1+\nu_2(3^h-1)$, all base words of
  length s would match, requiring $2^s\mid(3^h-1)Z+v$ for all Z
  by the parity bijection, which is impossible. At the mismatch
  the bit is still free. Decrease the gap one by one. The total
  cost is $O_H(\sqrt m)$ since $\nu_2(3^j-1)\le2+\nu_2(j)$.
* At the tie write $v=-p$, with $p\ge1$ and $\log(1+p)=O_H(\sqrt m)$
  by the one-step bound for U. If p is even, choose both even
  to halve it. For odd $p\ge3$ choose $e=0,f=1$, obtaining gap
  one and offset $-r$ for $r=(3p-1)/2$. Use $b=\nu_2(r)$ common
  even steps then $e=1,f=0$ to return to a tie with
  $p'=(r/2^b+1)/2$. This is at most $(3p+1)/4\le5p/6$ and at
  most $3p/2^{b+1}$. The first bound limits the number of returns
  and the second bounds the sum of b by telescoping logarithms.
  Thus $O(\log(1+p))$ steps suffice.

At the resulting tie there remain $\ell=m-O_H(\sqrt m)$ steps
and a common number q of odd departures to fill with
$|2q-\ell|=O_H(\sqrt m)$. There are loops at the chart $(0,-1)$
with (length, grade) equal to $(2,1),(5,2),(11,6)$, given by
the base words of $2,4,1148$ paired with their predecessors.
Use $|2q-\ell|$ copies of the appropriate longer loop to supply
the signed excess, then copies of $(2,1)$. This fits for large
$m_0$, and any concatenation can be prescribed because the
remaining base is fresh.

Combining the bounds gives probability at least
$\gg_{C,R} n^{-2-O(1/\log R)}$. Take R arbitrarily large.

### Forgetting the root

On an unfused pair each visit to a tie with $|v|=1$ has conditional
probability at least $1/8$ of fusion within three steps. At $v=1$
choose base bits $0,0,1$ to run through $(1,2),(1,1),(0,0)$.
For $v=-1$ interchange the arms. Taking trials at least three
steps apart and excluding the final two dates shows that surviving
paths with more than $A\log n$ such visits are negligible
($O(n^{-10})$ for large A). In the first n dates from a root,
the difference of the two running counts is zero exactly when
the shifted length-n window has grade k. Shifting by n merely
exchanges the arms. Thus every other positive unit root on that
same primitive orbit corresponds to a distinct visit at a date
modulo n. Discard the exceptional paths and the shorter periods,
then divide by at most $A\log n$. This proves (1).

## Boundary

The proof uses a complete binary residue block, the typical
binomial scale, and the first determinant as an allowed denominator.
Replacing it by one ordinary starting value loses the randomness
at the very first step. The missing integer problem includes
ruling out full cancellation near the critical slope as well as
ruling out simple escaping integer orbits.

[R]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/probe/REFLECTION.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md

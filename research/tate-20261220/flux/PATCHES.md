# Long ordinary trajectories cannot consist of a few short-period pieces

**PROPOSED written theorem.** This is about individual positive
integer trajectories, including finite ones. It uses the
[p-adic Subspace Theorem, Theorem 9.2 on p. 152][ST].
The threshold below is ineffective. The normalization with
forms at $2,3,\infty$ is also used in
[PR 246, Four parity blocks §2](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/bridge/FOURTH.md).
We use the theorem directly in variable but bounded dimension,
with fixed forms in each dimension. No conjectural arithmetic
input is needed.

Let $T(2a)=a$, $T(2a+1)=3a+2$, and $b_i=T^i x\bmod 2$.
A piece of a finite parity word has period $p$ if its letters
agree at all pairs of positions distance $p$ apart in the piece.
The last copy may be partial and length itself is an allowed
period. All logarithms of sizes in this note are to base two.

## 1. Statement

For any fixed integer $k\ge1$ and $\epsilon>0$ there are
$c=c(k,\epsilon)>0$ and $N$ such that the following holds.
Suppose
$$
   n\ge N,\qquad 1\le x\le 2^{(1-\epsilon)n},\qquad
                 x,Tx,\ldots,T^n x\ \text{are distinct}.
$$
In **every** partition of the first $n$ parity bits into at most
$k$ consecutive pieces with respective periods $p_i$ we have
$$
                          \boxed{\max_i p_i\ge cn.}                \tag{1}
$$
The periods, words, cut positions and launch can all vary with $n$.
No survival above the launch is assumed. In particular even a
bounded number of exceptions to a varying period $o(n)$ is
impossible. The single-piece constraint also follows by ordinary
binary divisibility. Applying that argument independently to each
piece loses the full input length at every new cut. The point of
(1) is to pay for the launch once.

Here is a general form used in the proof. For a binary string $w$,
write $F_w$ for the composition of the indicated affine branches
$v\mapsto(3^b v+b)/2$ over the rationals, without branching tests.
For a reduced rational $a=A/B$ with $B>0$, let
$H(a)=\max(1,|A|,B)$.

**Rational version.** Consider a sequence of such trajectories with
$n\to\infty$ and with $x\le 2^{(1-\epsilon)n}$. Distinctness is
unnecessary for this version. Suppose there are a fixed number
of consecutive blocks, each of length at least $\eta n$ for
fixed $\eta>0$. On block $i$ there are rational numbers $a_i,b'_i$
such that
$$
        F_{w_i}(a_i)=b'_i,\qquad
        \max_i\log H(a_i)+\max_i\log H(b'_i)=o(n).
$$
Then for all sufficiently large members of the sequence,
$$
                          T^n x=b'_{\rm last}.                    \tag{2}
$$
The claim allows small rational images to differ at each cut.
The terminal equality is a genuine exception.

## 2. The arithmetic argument

Write $t_0=0<t_1<\ldots<t_l=n$ for the cuts, $q_i=Q_{t_i}(x)$
and $q=q_l$. Since the slope on block $i$ is
$3^{q_i-q_{i-1}}/2^{t_i-t_{i-1}}$, telescoping gives
$$
 2^n(T^n x-b'_l)=3^q(x-a_1)+
          \sum_{i=1}^{l-1} 2^{t_i}3^{q-q_i}(b'_i-a_{i+1}).       \tag{3}
$$
Suppose that the left side is nonzero along a subsequence. Clear
all rational denominators by a common positive $D=2^{o(n)}$,
for example their product. Call the resulting terms on the right
$V_0,V_i$, omitting zero internal terms and passing to a further
subsequence with the retained indices fixed. Each remaining
internal term satisfies
$$
       v_2(V_i)=t_i+o(n).
$$
Indeed its coefficient after clearing denominators is a nonzero
integer of size at most $2^{o(n)}$. Thus the valuations of
different internal terms have gaps tending to infinity. They are
also below $n$ by at least $\eta n-o(n)$.

If $V_0=0$, the internal terms cannot sum to a nonzero multiple
of $2^n$, by their unique least valuation. If $V_0$ is the only
term, then $0<|D(x-a_1)|\le2^{(1-\epsilon)n+o(n)}$ cannot be
divisible by $2^n$ (we may take $0<\epsilon<1$). It remains to
consider at least two nonzero coordinates including $V_0$.

At infinity and at 3 use the coordinate forms. At 2 replace
the first coordinate form by the sum of all coordinates. Each
list is independent. The product of absolute values in [ST]
is at most
$$
       2^{-n}|D(x-a_1)|
               \prod_{i\ \mathrm{retained},\ i>0}|D(b'_i-a_{i+1})|
              \ \le\ 2^{-\epsilon n+o(n)} .                       \tag{4}
$$
In fact the sum has 2-adic absolute value at most $2^{-n}$.
The powers of three cancel between the ordinary and 3-adic
places. All displayed powers of two in the internal coordinates
cancel between the ordinary and 2-adic places. The integer
coefficient factors at the finite places are at most one.

The maximum coordinate is at most $2^{4n}$ for large $n$, so the
theorem with exponent $\epsilon/8$ puts these vectors in finitely
many proper rational linear subspaces. Take a fixed nonzero
rational relation on an infinite subsequence. It must involve
$V_0$, since any nonempty combination of the internal terms
with fixed nonzero rational coefficients has a unique least
2-adic valuation. Solve the relation for $V_0$ and substitute
in (3) after clearing denominators. The result is either zero,
contradicting the choice of subsequence, or again has a unique
least valuation strictly below $n$. This proves (2).

## 3. From arbitrary cuts to substantial blocks

If (1) fails, take a sequence with every $p_i=o(n)$ and pass to
a fixed number of pieces whose lengths divided by $n$ converge.
At least one limiting fraction is positive. Discard the initial
and final groups of pieces of total length $o(n)$ lying outside
the first and last positive fractions. The remaining length is
$n'=n-o(n)$, and the new launch $x'$ still satisfies
$\log x'\le(1-\epsilon/2)n'$ for large $n$ since $T v\le2v$.
Assign each internal gap of total length $o(n)$ to the following
substantial piece as a prefix. The resulting block lengths are
all at least $\eta n'$ for some fixed $\eta>0$.

For a substantial piece beginning with a period word $u$ of
length $p$, let $a$ be the unique rational fixed point of $F_u$.
The slope is different from one. Explicitly,
$$
       F_u(v)=\frac{3^{|u|_1}v+D_u}{2^p},\qquad
       a=\frac{D_u}{2^p-3^{|u|_1}} .
$$
Here $|D_u|\le p\,6^p$ by expansion. Thus $\log H(a)=O(p+1)$.
The image of $a$ after any number of copies followed by a
partial copy also has log height $O(p+1)$. For an assigned short
prefix, take the inverse affine image of $a$ under that prefix
as the entry value for the whole block. This adds only
$O(1+\text{prefix length})$ to the log height, by the same
integer formula. All hypotheses of (2) now hold.

The last substantial piece ends the trimmed trajectory and
contains at least one complete period. By (2) the actual and
rational exits coincide. The branch composition is injective,
so the actual entry to the periodic piece equals $a$. The state
therefore repeats after $p$ steps within the original trajectory,
contrary to distinctness. This proves (1).

## 4. Consequences on one escaping orbit

For each fixed $0<\delta<1$, on any one escaping trajectory,
$$
 \boxed{\displaystyle
 \lim_{N\to\infty}\ \min_{1\le p\le N^{1-\delta}}
  \frac{\#\{0\le i<N-p:b_i\ne b_{i+p}\}}{\log N}=\infty .}         \tag{5}
$$
Use full dyadic intervals $[m,2m)$ with
$N^{1-\delta/2}\le m\le N/2$. There are order $\log N$ such
intervals. Since $T^m x+1\le (3/2)^m(x+1)$, each interval
satisfies the input condition of (1) with $\epsilon=1/4$ for
all sufficiently large $N$. Cut immediately before the later bit
of every unequal pair within the interval. Every resulting piece
has period at most $p$ (use its length if shorter). For any fixed
$k$ this requires more than $k$ pieces for large $N$, uniformly
in the indicated $p$, since $p/m\to0$. Sum the disjoint lower
bounds and then let $k$ increase.

In particular the number of even departures through date $N$
is $\omega(\log N)$, as is the number of odd departures. Each
switch at shift one uses a bit of each kind and any bit occurs
in at most two such pairs. This excludes, for every fixed $A>0$,
escape with
$$
              T^N x+1\ \ge\ (3/2)^N N^{-A}
$$
infinitely often. Indeed while $v$ is large each even departure
has $(Tv+1)/(v+1)\le 3/4$, compared with $3/2$ at an odd departure.
A fixed launch factor is harmless. The argument leaves open
substantially slower growth and does not exclude a cycle.

[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf

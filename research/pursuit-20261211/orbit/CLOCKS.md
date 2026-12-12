# Shorter clocks and all-time multiplier survivors

**PROPOSED.** For the positive shortcut map
\(T(2z)=z,\ T(2z+1)=3z+2\), consider two requirements at **every**
prefix of a parity sequence.

1. Its linear multiplier is at least one.
2. No shorter shortcut walk has the same odd count and can reach the
   same terminal from a positive integer.

The second test has an exact finite interpretation on binary words,
given below. An escaping positive orbit exists **if and only if** both
requirements hold forever for some one ordinary positive start.
The shortest-clock condition gives a second way to force descent from
a putative least counterexample, applicable also to a long initial
segment in a cycle basin.

The main result here is a limitation on that approach. For every
\(1/\log_2 3 < u < 1\), the set of infinite words satisfying **both**
conditions has **positive probability** under independent bits of
one-probability \(u\). Its Hausdorff dimension in the binary prefix
metric is exactly \(H_2(1/\log_2 3)\), the full dimension allowed by
the first condition alone. This includes shortestness against all
positive competitors at every finite clock. The measure and dimension
statements concern a formal word space. The existence of even one
positive ordinary realization is open.

## 1. Arithmetic of two walks

Number positions from zero. For a binary word \(w\) of length \(n\),
put \(Q_i=\sum_{j<i}w_j\), \(q=Q_n\), and

\[
 B(w)=\sum_{i:w_i=1}2^i3^{q-1-Q_i},\qquad
 C(w)=\frac{B(w)}{3^q}=\sum_{i:w_i=1}\frac{2^i}{3^{Q_i+1}}.
\]

A walk with this prefix from \(x\) to \(y\) satisfies

\[
 2^n y=3^q x+B(w).
 \tag{1}
\]

Each word specifies one class of starts modulo \(2^n\).
Indeed two starts of the same parity are mapped to points whose
difference is half the original difference times an odd factor.
It follows by induction that agreement of the first n parities is
equivalent to congruence modulo \(2^n\). All \(2^n\) words occur
by counting.

For every positive integer \(y\), the word \(w\) reaches \(y\)
from a positive integer if and only if
\(2^n y\equiv B(w)\pmod{3^q}\). To see the converse, peel the
first letter. The remaining word satisfies its terminal congruence
since 2 is invertible modulo powers of 3. If it starts at \(z>0\),
the full start is either \(2z\) or \((2z-1)/3\), the latter integral
by the full congruence and necessarily positive and odd. The empty
word starts at \(y\) itself.

Call \(v\) a rival saving \(k\) when

\[
    |v|=n-k,\qquad \#1(v)=q,\qquad
              B(w)\equiv 2^k B(v)\pmod{3^q}.
    \tag{2}
\]

Thus \(v\) reaches every positive terminal of \(w\), and one common
positive terminal suffices for (2). Let \(D(w)\) be the largest saving,
including zero. Say \(w\) is shortest if \(D(w)=0\).
For an infinite word let \(D_n\) be the saving at length n, and
\(D_\infty=\sup_n D_n\). The following properties will be useful.

* Appending a common suffix preserves a saving, by following the
  same physical continuation. Savings add under successive
  replacements. In particular \(D_n\) is nondecreasing.
* If \(D_\infty=k<\infty\), take a prefix attaining k, replace it
  by a shortest rival, and leave its infinite tail intact. Every
  prefix of the new word is shortest. A further saving at or after
  the replacement would give an original saving greater than k.
  An earlier saving could be extended to the end of the replacement.
* Prepending a one to a shortest word preserves shortestness.
  Otherwise, from a shorter walk with the common terminal remove
  the initial segment through its first odd move, including any
  leading even moves. The remaining walk would shorten the original
  word. Consequently arbitrarily many ones can be prepended to an
  infinite word of shortest prefixes.

## 2. What the test does to ordinary starts

If \(w\) takes \(x\) to \(y\) and its rival takes \(z\) to
the same \(y\), then

\[
                  z+C(v)=2^{-k}\big(x+C(w)\big).
 \tag{3}
\]

Thus whenever \(C(w)<x\), a strict saving forces \(z<x\).
This implication only needs the terminal to be positive. If
\(x>1\) were the least positive start missing 1, the rival would
also miss 1, since any path that has ever visited 1 stays in
\(\{1,2\}\). Hence \(z\ge x\). With \(x_i=T^i x\) we obtain

\[
 2^{D_n}\le 1+C(w)/x
      =\prod_{i<n:\,w_i=1}\left(1+\frac1{3x_i}\right)
      \le\left(1+\frac1{3x}\right)^q .
 \tag{4}
\]

There is a bound independent of the time elapsed up to the first
repetition. In a simple positive trajectory segment, consider the
starts in \([2^j,2^{j+1})\) that have j more steps available. Those
using at least \(3j/5\) ones in these steps number at most
\(2^{H_2(3/5)j}\) by the binary entropy bound and the parity
bijection. All others reach distinct points less than
\(3\cdot3^{3j/5}\), by (1) and \(C(w)<2^j\) for a j-letter word.
At most j starts lack the j further steps. Both exponents in bits,
\(H_2(3/5)\) and \((3/5)\log_2 3\), are less than \(0.98\).
Summing by octaves gives

\[
 \sum_i 1/x_i\ll X^{-1/50}
 \quad\text{on any simple segment with }x_i\ge X .
 \tag{5}
\]

Here \(H_2(v)=-v\log_2 v-(1-v)\log_2(1-v)\).
The estimate also holds on an infinite simple ray by passage
through finite initial segments.

For a least counterexample x large enough, (4) and (5) force
\(D_n=0\) until and including the first repeated terminal. If the
eventual cycle is then followed several times, the same conclusion
holds through the initial simple segment and \(\lfloor x^{1/100}\rfloor\)
additional laps, by applying (5) to each lap separately. This is a
necessary finite condition in the periodic case.

For escape there is an all-time characterization. On any escaping
orbit \(H(x)=x+C_\infty\) is finite, by (4)'s product identity and
(5). The cumulative correction \(C_\infty\) means the increasing
limit of the prefix corrections. For a prefix of length n with q
ones,

\[
                H(T^n x)=3^q2^{-n}H(x).
\]

This follows by splitting the series or taking a limit in (1).
If any positive orbit escapes, choose one initial point minimizing
\(H\) over all escaping points. Such a minimum exists since
\(H(x)\ge x\). Every later point still escapes, forcing
\(3^q\ge2^n\). A rival with \(k>0\) also escapes from its
own start z, but \(H(z)=2^{-k}H(x)\), which contradicts minimality.

Conversely a positive ordinary start with \(3^q\ge2^n\) at every
prefix must escape. Otherwise some value occurs twice, since any
sequence of distinct positive integers tends to infinity. A periodic
lap containing an odd move has multiplier strictly smaller than one
by (1) at the repeated value. A positive all-even lap is impossible.
Iterating a periodic lap would therefore violate the prefix condition.
This proves the claimed equivalence. The argument makes no assumption
that a nontrivial cycle is impossible.

## 3. Bounded correction gives a probabilistic repair

Now work on infinite binary words. Let \(\mu_u\) denote independent
bits with one-probability \(u\). Put \(\gamma=\log_2 3\).
When \(1/\gamma<u<1\), the strong law makes
\(\gamma Q_i-i\) grow linearly with a strictly positive rate almost
surely. Thus \(C_\infty<\infty\) almost surely.

For integers \(R,K\ge1\) we claim the estimate, uniform in n,

\[
 \mu_u\{C(w)<R,\ D_n\ge K\}
                     \le R(1-u)^K/u .
 \tag{6}
\]

For fixed k and fixed shorter word v, (2) says that
\(C(w)-2^k C(v)\) is integral. In \([0,R)\) there are at most R
candidates for \(C(w)\). Each fixes \(B(w)\) and hence w, with
length and q known. Indeed the low bit of B determines the first
letter. Remove its term if present, halve B and continue. Also
\(\mu_u([w])=(1-u)^k\mu_u([v])\), where brackets denote cylinders.
Sum first over all v of length \(n-k\), then over \(k\ge K\),
to get (6).

On \(C_\infty<R\), an eventual saving of K or more persists for all
later prefixes. This gives the same upper bound in (6) with
\(C_\infty,D_\infty\). Send K to infinity and then take the union
over R. Almost every word has \(D_\infty<\infty\).

By §1, almost every word can therefore be made shortest at every
prefix by one finite prefix replacement. The linear drift is unchanged.
Prepend sufficiently many ones so that \(\gamma Q_i-i\ge0\) at
every i. This uses that the unmodified drift tends to positive
infinity and each prepended one adds \(\gamma-1>0\). Shortestness
survives. We have proved

\[
 \mu_u(\mathcal G)>0,\qquad
 \mathcal G=\{w:\ D_n=0,\ 3^{Q_n}\ge2^n\ \text{for every }n\}.
 \tag{7}
\]

Indeed a specified prefix replacement preserves null sets in both
directions, since the unchanged tail has the same product law and
both cylinder probabilities are positive. There are only countably
many replacements, including prepending. If \(\mathcal G\) had
zero measure, the words that can be sent into it this way would
also have zero measure.

## 4. Size of the all-time obstruction and the dyadic section

In the metric where a length-n cylinder has diameter \(2^{-n}\),

\[
                  \dim_H \mathcal G=H_2(1/\gamma).
 \tag{8}
\]

The upper bound follows by covering with the at most
\(2^{H_2(1/\gamma)n}\) length-n words having at least
\(n/\gamma\) ones. For the lower bound, the strong law gives
\(-n^{-1}\log_2\mu_u([w_{<n}])\to H_2(u)\) almost surely.
For any \(d<H_2(u)\), restrict to a positive-measure subset of
\(\mathcal G\) on which the masses of all cylinders through each
word are at most \(2^{-nd}\) for all n beyond a common threshold.
This is possible by (7) and a countable union over thresholds. Any
sufficiently fine cover then has positive total d-cost, since a
non-singleton set in the prefix metric fits in a cylinder of its own
diameter, and singletons have measure zero. Let \(u\downarrow1/\gamma\).

By the parity bijection this is also the dimension in the 2-adic
metric on starts. For every n, every surviving prefix has a distinct
positive ordinary realization in the dyadic section

\[
              2^{n+6}\le x<\tfrac{65}{64}\,2^{n+6}.
\]

Indeed this interval contains one representative of each residue
modulo \(2^n\). Every such word starts with one. The number of
prefixes extendible to \(\mathcal G\) is
\(2^{(H_2(1/\gamma)+o(1))n}\), by the same cover and mass bounds.
Their ordinary realizations have no shorter rival and no return below
the initial value during those n shortcut steps. This includes every
section return made within that clock.

**OPEN.** The ordinary representatives in these intervals change with
n. A fixed positive integer giving a word of \(\mathcal G\) would
be an escape. Excluding it requires more than showing that the two
all-time tests hold on a sparse set. The finite version for a least
counterexample in a cycle basin also leaves the cycle case open.

## Scope of the formal check

`Orbit12Clocks.lean` uses Lean 4.36.0 and the standard library.
`Rival.landing` proves exact positive replacement and
`Rival.descent` proves the strict descent implication of (3).
`repair` checks preservation of shortestness along a specified
extension after a maximal saving, `prepend_odd` checks prepending a
one, and `fibre` with `bucket_range` checks the finite multiplicity
bound used in (6). The product measure, dimension, occupancy and
infinite-path arguments are written mathematics. No quantitative
inverse-routing theorem is needed.

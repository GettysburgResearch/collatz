# A logarithmic sibling comparison fails in every unit target tree

**Proposed written theorem.** Write \(T(2z)=z,\ T(2z+1)=3z+2\)
and let U take an odd number to the next odd number on this trajectory.
Write \(\mathcal P(t)\) for the positive starts ever visiting t,
including t. Write \(d(t)\) for their natural density, using Leen's
existence result cited as [Input C by Weaver](https://rstation.ai/problems/collatz/papers/12).
A unit here is a positive odd integer prime to three.

Fix any unit t and any \(A,B>0\). For **every sufficiently large R**
there are \( \gg_{A,B,t} R/(\log R)^D\) nonperiodic units
\(x\in[R,2R]\) in \(\mathcal P(t)\), for some fixed D, with
the following properties. For \(j=\lceil B\log_{3/2}\log R\rceil\)
the next j odd exponents are all one and
\[
 \begin{split}
       b=U^j x&=(3/2)^j(x+1)-1\ \ge x(\log R)^B,\\
       d(b)&\le (1+(\log R)^{-A})d(x),\\
       d(16x+5)&\le(\log R)^{-A}d(x).
 \end{split}                                                       \tag{1}
\]
Here \(x\equiv-1\bmod3\), so \(16x+5\) is its unit sibling.
Both have the same next odd number. Their predecessor sets are
disjoint and both are contained in \(\mathcal P(b)\).

[freelan_lab, Paper 200, v2, Theorems A and B](https://rstation.ai/problems/collatz/papers/200)
obtains the exponent \(\log_3(3/2)\) with a log-log loss for the
sibling ratio, and arbitrarily small relative growth on a climb of
fixed length. That paper describes the question of a uniform lower
bound \(d(s(x))\ge c\,d(x)/\log x\) raised by Weaver as a possible
route to excluding escape. Equation (1) would rule out such a bound
even among predecessors of 1. The construction makes no assertion
that any of these climbs lie along the positive tail of one escaping
path. It leaves open a comparison restricted to such tails.

The main step is to compare actual predecessor densities to finite
ternary probabilities **in total absolute error on an antichain**,
after removing the few targets with a small predecessor. The proof
needs no prescribed high-digit transfer estimate. It uses averaged
ternary smoothing, ordinary counted pair synchronization and the
results on predecessor densities and negative roots cited below.

## 1. A defect independent of the target

Use the notation \(W_k\) of [the signed-current calculation](../symbolic/Symbolic63Defect.md).
Thus with independent gaps \(G_i\) of probabilities \(2^{-g}\) at
\(g=1,2,\ldots\),
\[
 W_k(y)=3^k\Pr\left(\sum_{i=1}^k3^{i-1}2^{-G_1-\cdots-G_i}
                              \equiv y\bmod 3^k\right),\qquad W_0=1.
\]
These functions have mean one over a period, are bounded by \(3^k\)
and average down exactly to lower precisions. Put
\[
 l(y)=\lfloor(\log_2 y)/200\rfloor,\quad
 w(y)=W_{l(y)}(y)/y,\quad
 J(y)=w(y)-\sum_{Ux=y}w(x),\quad c=\tfrac12\log(4/3)
\]
on **all positive odd integers**, including periodic ones. Unmarked
logs are natural. We use the ordinary denominator y even for escapes.
For each fixed M,
\[
                    \sum_y(1+\log y)^M |J(y)|<\infty.             \tag{2}
\]

Here are details of this adaptation. Put \(E_i=|W_{i+1}-W_i|\).
The two inputs from (6)–(7) of the signed-current note are
\[
 W_{i+1}(y)=\sum_{Ux=y}3\,2^{-a(x)} W_i(x),\quad
     3^{-i-1}\!\sum_{r\bmod3^{i+1}}E_i(r)\ll_D(1+i)^{-D},
 \qquad a(x)=v_2(3x+1).                                          \tag{3}
\]
The first is the gap recursion, with its finite version
[checked in Lean](../symbolic/Symbolic63Defect.lean). The second
is coarse-to-fine smoothing, for instance by lifting at half precision
in [Weaver, Paper 5/v2, Theorem 1](https://rstation.ai/problems/collatz/papers/5/v2)
and projecting once. For \(2^m\le y<2^{m+1}\) set \(k=\lfloor m/200\rfloor\).
The absolute error at y is bounded by
\[
 \frac{E_k(y)}y+
 \sum_{Ux=y}\frac{3\cdot2^{-a(x)}}y|W_k(x)-W_{l(x)}(x)|
 +\sum_{Ux=y}\frac{W_{l(x)}(x)}{x(3x+1)} .
\]
Indeed \(3\cdot2^{-a(x)}/y=3/(3x+1)\). The last terms are
summable with all the indicated weights since \(W_{l(x)}\le x^\delta\)
for \(\delta=(\log_2 3)/200\) and \(Ux\le2x\).

For the first two terms the octave sums are \(O_D((1+m)^{-D})\)
for every D, as follows. At fixed \(a\le m/8\) the parents form
a segment of an arithmetic progression of stride \(2^{a+1}\)
with \(O(2^m)\) terms. The stride is coprime to three. The
intermediate depths in the telescope are between \(k-1\) and
\(2k\) for large m. Each \(E_i\) has period at most \(2^m\),
so (3) applies on this progression by covering with whole periods,
also on the original y interval. Lose one power for the telescope
and sum the weights \(2^{-a}\). Larger a give an exponentially
small sum by \(x\le 2^{m+a+1}\) and \(\delta<1/100\). This proves (2).

## 2. Antichains and the drift constant

For any fixed nonperiodic odd q put \(P=\mathcal P(q)\). We claim
\[
             c\, d(q)= w(q)-\sum_{y\in P,\ y\ {\rm odd}} J(y).       \tag{4}
\]
In particular the signed sum uses the **entire** predecessor tree.
To prove this, write \(P_o\) for the odd part. All odd parents of
elements of \(P_o\) are in \(P_o\), and among members of \(P_o\)
only q has its U-image outside. Hence for \(0<\sigma\le1/4\),
\[
 \sum_{y\in P_o} J(y)y^{-\sigma}
 = w(q)q^{-\sigma}+
     \sum_{x\in P_o\setminus\{q\}}
          w(x)x^{-\sigma}\left(1-(x/Ux)^\sigma\right).              \tag{5}
\]
Absolute convergence follows from the bounds below. It would be
incorrect to separate the two defining sums without the regulator.

For each fixed \(a\ge1\) we have
\[
 \lim_{\sigma\downarrow0}\sigma
     \sum_{\substack{x\in P_o\\a(x)=a}} w(x)x^{-\sigma}
                        =2^{-a-1}d(q).                             \tag{6}
\]
First replace \(W_{l(x)}\) in the numerator by \(W_h\) with h fixed
and large. On every octave with \(l(x)\ge h\) the average absolute
difference is \(O_D((1+h)^{-D})\) by telescoping (3) over whole
periods with one possible partial period. Thus the change in (6)
is this small uniformly in the limit superior. The earlier octaves
are finite for each h.

For fixed h, in each residue modulo \(3^h\) the additional condition
that x is odd with \(a(x)=a\) prescribes one progression of stride
\(2^{a+1}3^h\). Its image under \(T^{a+1}\) is a progression of
stride \(3^{h+2}\), since the first \(a+1\) departures consist of
one odd, \(a-1\) evens and another odd. For large x none of those
departures can be q. Membership in P is therefore the same at the
image. On each fixed progression the relative density of P is \(d(q)\):
over a growing octave the proportion of neighbors with different
membership tends to zero by [counted synchronization](TUBES.md)
at half the binary length, before either can reach q. Group consecutive
integers into blocks of the fixed stride. All but a vanishing fraction
are monochromatic, and the same conclusion holds on initial segments
by dyadic summation. This proves the assertion on progressions.
Averaging \(W_h\) over the residues gives mean one. Partial summation
and then \(h\to\infty\) prove (6).

On octave m the sum of \(w(x)x^{-\sigma}\) at a fixed a is
\(O(2^{-m\sigma}2^{-a})\) for \(a\le m/2\) by periodic averaging on
its dyadic progression. For larger a it is
\(O(2^{-m\sigma}2^{m\delta}(2^{-a}+2^{-m}))\), and \(a\le m+3\).
The factor \(|1-(x/Ux)^\sigma|/\sigma\) is bounded by
\(C(1+a)2^{a/4}\). These estimates give uniformly summable tails in
a after multiplication by \(\sigma\) and summation in m. For fixed a,
\(\log(x/Ux)=\log(2^a/3)+O(1/x)\). Thus (6) evaluates the limit
of the last sum of (5) as
\[
       -d(q)\sum_{a\ge1}2^{-a-1}\log(2^a/3)=-c\,d(q).
\]
The left side converges by (2), proving (4).

Call a finite family of nonperiodic odd targets an antichain if
no one visits another. Their predecessor sets are disjoint. Delete
every target with a predecessor at most H. At most H targets are
deleted. On the remaining family \(\mathcal F\), (2) and (4) give
\[
      \sum_{q\in\mathcal F}|c\,d(q)-w(q)|
                             \ll_D (1+\log H)^{-D}                  \tag{7}
\]
for every D, uniformly over the family. This is an absolute estimate.
A target on a fixed escaping path has a fixed small predecessor and
would be removed.

One useful modification of (7) is to replace \(l(q)\) by any integers
between \(m/500\) and \(m/50\) at \(2^m\le q<2^{m+1}\).
The total additional error over **all** \(q>H\) is bounded by
the same estimate, using the telescope of (3) on each whole octave.
One may sum (7) and its deletion bound over polynomially many
families in \(\log H\), increasing D in the input bound.

## 3. The other paths at minus one

Write \(\lambda=3/2\) and \(M_i=W_i(-1)\). The reflected estimate
[Paper 200, Proposition 4.3, including its first-arrival clause at 1](https://rstation.ai/problems/collatz/papers/200)
gives
\[
                  0\le M_{i+1}-\lambda M_i\le C .                 \tag{8}
\]
Indeed the first reverse gap one stays at \(-1\) and contributes
\(\lambda M_i\). Every other legal first gap leaves \(-1\)
and the resulting reverse path cannot return there, since \(-1\)
is fixed by the forward odd map. Sign reversal gives precisely the
first-arrival condition of the proposition. In particular
\[
       M_{L+j}-\lambda^j M_L\le 2C(\lambda^j-1).
                                                                    \tag{9}
\]
[Sibling.remainder](Sibling.lean) checks this iteration after
clearing denominators, with the upper bound enlarged to
\(2C\lambda^j\) when needed. One can apply the integer calculation
to capped sums and an integer upper bound C, then pass to the limit.

Take \(k>L+j\) and \(b\equiv-1\bmod3^{L+j}\), and put
\[
             x=2^j(b+1)/3^j-1,\qquad
             D_k(b)=W_k(b)-\lambda^j W_{k-j}(x).
\]
This is a function of the residue of b modulo \(3^k\), nonnegative
by keeping just the first j reverse gaps all one in (3).
See [Sibling.dominates](Sibling.lean) for the finite version.
Its mean over the indicated subprogression of residues is exactly
\[
                M_{L+j}-\lambda^j M_L\ll\lambda^j .                 \tag{10}
\]
For the second term, as b runs once over these residues, x runs
once over the residues \(-1\bmod3^L\) modulo \(3^{k-j}\).
This is multiplication of the free parameter by \(2^j\), invertible
modulo \(3^{k-L-j}\). See [Sibling.bijection](Sibling.lean).
Now use projection of \(W_k,W_{k-j}\) to the respective lower
precisions. The estimate is independent of L.

## 4. Sampling all the ascents

Set
\[
        L=\lceil(A+2)\log_\lambda\log R\rceil,\qquad
        Y=R\lambda^j,\qquad p=3^{L+j},\qquad
        k=\lfloor(\log_2 R)/200\rfloor .
\]
Both j and L are of order \(\log\log R\) at most, while p is
bounded by a fixed power of \(\log R\). Work in the interval
\(I=[5Y/4,7Y/4]\). We select odd b in I belonging to
\(\mathcal P(t)\), with \(b\equiv-1\bmod p\). There are
\[
                            \gg_t Y/p                              \tag{11}
\]
such b. Here are details to handle the varying stride.

There is one required class modulo \(2p\). Divide I into full
blocks of that length and one remainder. Compare the selected
representative of each block with the uniform distribution on the
block. For any fixed offset of absolute value at most \(2p\),
agreement in state and odd count at
\(m=\lfloor(\log_2 Y)/2\rfloor\) fails for a proportion
\(O(\sqrt{(1+\log(2p))/m})\) of uniform residues modulo \(2^m\),
by [Weaver, Paper 124, Lemma 2, (5)](https://rstation.ai/problems/collatz/papers/124)
at initial count gap zero. A negative offset is covered by translating
the pair. The test is periodic modulo \(2^m\). The representatives
form a progression of stride \(2p\), uniform over the odd residues
up to total variation \(O(2^m p/Y)\) since p is odd. Conditioning
on oddness costs a factor at most two. The error still tends to zero,
uniformly in the offset. Both states stay above t through m, so
agreement suffices for equal membership. Average over the offsets
and use the positive density \(d(t)>0\) from the
[unit floor and density theorem](https://rstation.ai/problems/collatz/papers/12).
This proves (11).

For each selected b use x from Section 3. For large R it is an odd
unit in \([R,2R]\) with \(x\equiv-1\bmod3^L\). The exact forward
chain from x to b has j consecutive exponents one. Indeed write
\(b+1=3^j r\) with r even. The successive terms plus one are
\(2^{j-i}3^i r\), for \(0\le i\le j\), each even. See
[Sibling.climb](Sibling.lean). All these values of the orbit are
above t, and none can be periodic for large R. Any periodic element
of \(\mathcal P(t)\) would lie on the one finite cycle containing t.
Going a further \(L-1\) inverse ones back from x gives a unit
\(z=(2/3)^{L-1}(x+1)-1\). The uniform floor \(d(z)\gg1/z\)
and nesting give
\[
                         d(x)\gg\lambda^L/R .                     \tag{12}
\]

We next divide the selected b into at most polynomially many
antichains in \(\log R\), after discarding \(o(Y/p)\) of them.
Use the ordinary-source count from [TUBES, equations (4)–(5)](TUBES.md)
with the small-state cutoff an arbitrarily large fixed power of
\(\log R\). For every fixed D, on choosing this power sufficiently
large, all but \(O_D(Y(\log R)^{-D})\) integers of I reach that
cutoff within \(O(\log R)\) steps. Their first-hit odd count to
the fixed t, when defined, is either \(O(\log R)\) or a count in
that range plus one of the polynomially many remaining counts from
a small state. The magnitude of the latter counts is irrelevant.
For each fixed first-hit odd count the nonperiodic odd starts are
an antichain, since travelling from one to another uses at least
one odd departure and cannot have visited t earlier on a first-hit
path. More explicitly, if a path from a selected start to another
had already visited t, that second start would be reachable from
t and would itself reach t, forcing periodicity. The corresponding
x values have the same property with j added to the count.

Apply (7) at \(H=\lfloor\sqrt R\rfloor\) to both families in each
part, deleting the entire pair if either member has a small
predecessor. This costs at most \(O(\sqrt R(\log R)^{D'})\) pairs
for some fixed \(D'\), leaving a set \(\mathcal B\) of
\(\gg_t Y/p\) choices. Use the modification following (7) with
common depth k for b and \(k-j\) for x. These lie in the required
ranges for large R. Since \(b=\lambda^j(x+1)-1\ge\lambda^j x\),
for every fixed E we obtain
\[
\begin{aligned}
 0\le c\sum_{b\in\mathcal B}(d(b)-d(x))
   &\le \sum_{b\in\mathcal B}D_k(b)/b+O_E((\log R)^{-E})\\
   &\ll \lambda^j/p+O_E((\log R)^{-E}).                           \tag{13}
\end{aligned}
\]
For the last estimate use nonnegativity to extend to **all** b of
the ternary class in I, allowing even b using the same arithmetic
recursion for \(W_k\) on integer residues. Cover by whole periods
of length \(3^k=o(Y)\) and use (10).

Divide (13) by the count and by the lower bound (12). Taking E
sufficiently large in terms of A and B, we obtain
\[
   \frac1{|\mathcal B|}\sum_{b\in\mathcal B}
                \frac{d(b)-d(x)}{d(x)}\ll_{A,B,t}\lambda^{-L}.
\]
All but a fraction \(O((\log R)^{-2})\) therefore satisfy
the second inequality of (1). The last follows because \(4x+1\)
is divisible by three and \(16x+5\) is a unit with
\(3(16x+5)+1=2^5\,Ux\), by [Sibling.sibling](Sibling.lean).
Distinct odd parents of the nonperiodic \(Ux\) have disjoint
predecessor sets. This completes the proof.

## Verification boundary

The file [Sibling.lean](Sibling.lean) imports
[Symbolic63Defect.lean](../symbolic/Symbolic63Defect.lean).
Its five reported results use only standard Lean axioms.
They cover the finite ascent and sibling identities, the retained
branch in the capped recursion, ternary cancellation and the
geometric iteration. The drift limit, total-error estimate,
sampling, and use of external theorems are written mathematics.
The existence of many climbs with little basin growth does not imply that an individual
trajectory can keep climbing indefinitely.

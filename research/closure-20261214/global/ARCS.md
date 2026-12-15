# Large Fourier coefficients of a fixed-grade shortcut block

**Proposed elementary theorem.** If the weight of an individual
binary block at a real frequency is bounded away from zero after
averaging over the parities, the frequency must lie within
$O(2^{-n})$ of a rational with bounded denominator supported on
two and three. At tilt $1/3$ we obtain an absolute bound outside
a single short interval around the integers.

Use $e(t)=\exp(2\pi i t)$, $\|t\|=\operatorname{dist}(t,\mathbb Z)$,
and $\gamma=\log_2 3$. For a uniform binary word $w$ of length n
with k ones in forward order put
$$
 q_i=\sum_{j<i}w_j,\qquad
 D_w=\sum_{j<n} w_j 2^j 3^{k-q_{j+1}},\qquad
 \phi_{n,k}(x)=\mathbb E e(D_w x).
$$
This is the numerator of the shortcut intercept in
[ADDITIVE (2)](ADDITIVE.md). The denominator of the intercept
is $2^n$.

## 1. Statements

Fix a compact subinterval of $0<p<1/\gamma$. For each
$\epsilon>0$ there is C such that whenever $k/n$ lies there,
$$
 |\phi_{n,k}(x)|\ge\epsilon\quad\Longrightarrow\quad
       \left\|x-\frac{a}{2^b3^c}\right\|\le C 2^{-n}
       \quad\text{for some }a\in\mathbb Z,\quad 0\le b,c\le C.    \tag{1}
$$
A consequence, with the explicit finite certificate below, is
$$
 \boxed{\displaystyle
  \limsup_{\substack{n\to\infty\\k/n\to1/3}}
       \ \sup_{2^n\|x\|\ge1/2}|\phi_{n,k}(x)|\le 16/25.}          \tag{2}
$$
In particular the bound $13/20$ applies eventually on this
whole set, uniformly for $k/n$ in a fixed neighborhood of $1/3$.
Here x can be any real number and the constants in (1) can
depend on the compact interval. This result is about a single
mask. It does not assert a summable estimate over all the
frequencies.

The proof uses the fact that the **last long stretch with no
integer carry** in an atypically quiet path has a location
determined from the right hand boundary. The number of ones
over the preceding long stretch must then hit a bounded set
of values, which has small probability. The use of prime-power
valuation in a sparse path is related in spirit to
[DYADIC](../weights/DYADIC.md), where the path has different
boundary conditions.

## 2. Pair swaps and boundedly many carries

Suppose along a sequence $n\to\infty$ we have
$|\phi_{n,k}(x)|\ge\epsilon$. Write
$$
  2^i3^{k-q_i}x=m_i+z_i,\qquad -1/2<z_i\le1/2,\quad
  3^{w_i}z_{i+1}=2z_i+a_i,\quad a_i=2m_i-3^{w_i}m_{i+1}.
$$
The $m_i,a_i$ are integers. Call a date with $a_i\ne0$ a jump.

Pair the bits consecutively, leaving a possible last bit
unpaired. Given the sums in the pairs and the leftover bit,
mixed pairs have independent fair orientations. In a pair
starting at i the swap of a mixed pair changes the numerator
by $2^i 3^{k-q_{i+2}}$ up to sign. Thus the expectation of
the product over mixed pairs of
$$
                    |\cos(\pi 2^i 3^{k-q_{i+2}}x)|
$$
is at least $\epsilon$. On a mixed pair this factor is bounded
away from one if $|z_i|$ or $|z_{i+2}|$ is at least $1/20$,
since multiplying its argument before the $\pi$ by three or
four respectively gives those phases modulo one. With probability
bounded away from zero, only boundedly many such pairs are
mixed, by restricting to product at least $\epsilon/2$.

Consequently there are fixed $J_0$ and $\delta>0$ such that
$$
                   \Pr(\#\text{jumps}\le J_0)\ge\delta.          \tag{3}
$$
Here are details. In the first half of the pairs the left phase
is known before revealing the pair. Except on an event of
exponentially small probability all these reveals start with
both bits having proportions bounded below in the remaining
population. This follows from sampling without replacement
or by conditioning iid Bernoulli-$k/n$ trials on the total,
which costs only $O(\sqrt n)$ for an exponential deviation test.
Thus when the left phase is large and the proportions are
acceptable, each trial is mixed with conditional probability
at least a fixed positive constant. The probability of at least
R such trials with only boundedly many successes tends to zero
as R grows, by the elementary binomial lower-tail bound applied
to the successive selected trials. Equivalently stop at the
R-th trial, extending by independent trials if necessary.
Run the second half from the right, using the right phase,
known from the suffix, and the identical argument. This bounds
the number of large even-index phases on a positive probability
event. If both end phases of a pair are below $1/20$ in absolute
value then $3^{w_i+w_{i+1}}z_{i+2}-4z_i$ is an integer of
absolute value below one. Hence $2a_i+3^{w_i}a_{i+1}=0$.
The size bound $|a_i|<3^{w_i}$ from $|z_i|<1/20$ forces both
labels zero. Allow for the leftover bit and boundary phases.
This proves (3).

## 3. Two long stretches cannot occur with positive probability

For fixed J, the probability of having J jumps and a jump at
distance at least H from both ends tends to zero as first n
and then H go to infinity. We argue by contradiction. Denote
the jump dates by $j_1<\dots<j_J$ and the intervening zero
lengths by $g_0,\dots,g_J$, including the two ends. On the
contrary sequence, after passing to a subsequence and an event
of probability bounded below, each length is fixed or tends
uniformly to infinity, with at least two infinite lengths.
For example take a limiting law of the gap vector on the
finite product of the one-point compactifications of the
nonnegative integers. A positive mass of the limit has at
least two infinite lengths, by the interior jump. Choose one
such atom and take shrinking windows about it by diagonal
selection.

Write $g_a,g_b$, $a<b$, for the last two lengths tending to
infinity. The cluster of steps from $t=j_{a+1}$ through
$j_b$ has bounded length m. The long gap $g_b$ ends at the
fixed distance $n-E$ from the right boundary, where
$E=j_b+1+g_b$. Fix also these boundedly many final bits at a
positive probability cost. Thus $m_E$ is fixed for each n
by the suffix and x.

The last long gap has positive linear log multiplier
$g_b-\gamma(q_E-q_{j_b+1})\gg g_b$ with probability tending
to one on our event. Indeed all sufficiently long intervals
ending at E have the requisite upper bound on odd proportion
with arbitrarily high probability. The bound follows by
a geometric sum of exponential sampling tails. To recall an
elementary tail proof, in a sample of length l the expectation
of the product of any i specified bits is at most $(k/n)^i$.
Expanding $\prod(1+(e^s-1)w_j)$ for $s>0$ gives comparison
with the iid exponential moment. Apply also to zeros for
lower tails.

It follows that $z_{j_b+1}$ tends uniformly to zero after
discarding a negligible probability. Hence $a_{j_b}=\pm1$
by the bound on $z_{j_b}$. In particular $m_{j_b+1}$ is odd
by the integer equation. The zero gap now gives
$$
  3^{q_E-q_{j_b+1}}m_E=2^{g_b}m_{j_b+1},\qquad
                            g_b=v_2(m_E).                         \tag{4}
$$
Thus $m_E\ne0$ and both $j_b$ and t are **deterministic**
once the bounded data at the right have been fixed.
In addition
$$
              3^{q_{j_b+1}-q_t}z_{j_b+1}=2^m z_t+A
$$
for an odd integer A, since the final label of the cluster
is odd. Hence $|z_t|\gg 2^{-m}$.

Expose the prefix up to $s=j_a+1$, using $s=0$ when $a=0$.
This is a stopping time, since k and x are given and the
phases are computable from the read bits. On the specified
event $t-s=g_a\to\infty$ and $E-t\to\infty$. The required
zero stretch gives
$$
                z_t=2^{t-s} 3^{-(q_t-q_s)} z_s .
$$
The lower and upper bounds on $|z_t|$ leave only boundedly
many possible values of $q_t-q_s$ given the prefix. But with
the fixed suffix after E and this prefix exposed, the count
in $[s,t)$ has the hypergeometric law in $[s,E)$. Use this
law before imposing any further events. Except with probability
tending to zero the proportion in $[s,E)$ stays away from
zero and one, by the same uniform tail argument at E.
The largest atom of that hypergeometric law is
$O((1/(t-s)+1/(E-t))^{1/2})$. Indeed view it as independent
binomial counts at the population proportion conditioned on
their total, using the two maximum atom bounds and the
central lower bound from Stirling. This contradicts the
positive probability and proves the claim.

Apply the claim to (3). For a bounded H some word has no
jumps from H through $n-H-1$. Then
$$
 m_H=3^{q_{n-H}-q_H}a,\qquad
  |z_H|\le 2^{-(n-2H)}3^{q_{n-H}-q_H}
$$
for an integer a. Divide $2^H3^{k-q_H}x=m_H+z_H$ by the
factor on x. This gives (1), since $k-q_{n-H}\le H$.
A contrary sequence would have to have unbounded n, so
the argument proves uniformity.

## 4. The limiting coefficients

Take $k/n\to1/3$ and a sequence with nonvanishing absolute
coefficient in (1). After subsequences write
$$
                   x=\frac{a}{2^b}+\frac{v}{3^c}+2^{-n}s_n
                       \pmod 1,\qquad s_n\to s
$$
with fixed integers in the rational part, using lowest
denominators and omitting trivial terms. In absolute value
the limit factors into

* the modulus of a dyadic Fourier coefficient of the
  Bernoulli-$1/3$ parity law at order $2^b$, or one if $b=0$,
* $|\chi(s,\xi)|$ at a trit character of order $3^c$, where
  $\chi(s,\xi)=\mathbb E e(sB+\xi Z)$ for the simultaneous
  real and ternary intercepts of [PROJECT §2](PROJECT.md)
  with iid inverse bits of parameter $1/3$. Here $\xi Z$
  denotes the ordinary character argument modulo one.

Indeed $D_w\bmod 2^b$ is $-3^k$ times the dyadic source
residue, determined by the first b forward bits. On the
trit side $D_w$ is $2^n$ times the intercept. Take fixed
subsequential residues of the two multipliers. Every bounded
prefix and suffix converge jointly to independent iid samples.
For a fixed number of trits one can use a bounded inverse
prefix up to arbitrarily small probability. For the real
intercept the expected tail after l inverse bits tends
uniformly to zero. In fact the expected multiplier up to i
is at most $(1/2+k/n)^i$ by the product estimate in §3.
This proves the factorization. No entropy input from PROJECT
is used.

Every nontrivial dyadic coefficient has modulus at most
$1/3$. The order-two case is parity bias, and conditioning on
the first bit reduces each larger order by a factor of two
in both branches. For $\chi$, on one iid inverse step the
new real argument is $s/2$ or $3s/2$ and the trit argument
is $\xi/2$ or $3\xi/2$, with the latter divisions in the
trit character group. The other factor in each term has
modulus one. Thus for $\xi\ne0$ the bound follows from
the order-three case by stopping when that order is reached.
The stopping time is almost surely finite and the remaining
tail of the expansion costs at most its probability.
For $\xi=0$ and $|s|\ge1/2$, first bound the range
$1/2\le|s|\le1$. Larger real arguments reduce to it by
stopping at the first crossing below one, almost surely
finite by negative log drift. For order three and $|s|>1$
the same stopping rule leaves either order three or the
trivial character. Conjugation permits either sign of s
at the fixed trit argument $1/3$.

This reduces everything to the following two finite tests,
certified by [check_arcs.py](check_arcs.py). Use the intercepts
$(B_7,Z_7)$ of seven iid inverse bits of bias $1/3$ and their
odd count k. In each case bound
$$
       \sum_{j=0}^7
       \left|\mathbb E\left[
             \mathbf 1_{k=j} e(s B_7+\xi Z_7)\right]\right|.
$$
This dominates $|\chi|$ since the remaining characteristic
function conditional on k has modulus at most one.
For $\xi=1/3$ and $-1\le s\le1$, and for $\xi=0$ and
$1/2\le s\le1$, the sum is below $3/5$ on the hundredth
grid by rational Taylor enclosures. Its Lipschitz constant
is at most $2\pi\mathbb E B_7<7$. Hence on the intervals it
is below $16/25$. If both rational terms were trivial,
the frequency restriction in (2) gives $|s|\ge1/2$.
This completes (2).


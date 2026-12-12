# Explicit high-grade exponents on digit languages

**Proposed written consequence of [INTERSECTION](INTERSECTION.md)**.
This time both observations come from finite ordinary integers.
We give an exponent even if neither empirical tape is required
to have a fixed limiting distribution.

Use binary entropy $H(u)=-u\log_2 u-(1-u)\log_2(1-u)$, with
the usual conventions at 0 and 1. For $0<h\le1$ put
$a=2^{h-1}$, and on $1/2\le u\le1$ define
$$
 B_h(u)=
 \begin{cases}
      h+H(u)-1&u\le a,\\
      (1-u)\log_2(a/(1-a))&u>a .
 \end{cases}
$$
Reflect this formula about $1/2$ on the other half, and set
$B_0=0$. Then $B_h$ is the smallest concave majorant of
$(h+H(u)-1)_+$. Indeed at $u=a<1$ the tangent to $h+H(u)-1$
passes through $(1,0)$ by direct differentiation. In particular
$B_h(1/2)=h$ and $B_h(u)<h$ for $u>1/2$ and $h>0$.

## 1. Counting shortcut exceptions on a subshift

Let $\mathcal L$ be a closed shift-invariant language of infinite
binary sequences of topological entropy h in bits per digit.
Test the first n binary digits of x, low first, for membership
in the length n language. Allow any one integer per residue
modulo $2^n$. Write $Q_n$ for the number of odd departures
of the shortcut T through n steps. Uniformly over the choice
of representatives, for any $u\in[1/2,1]$ we have
$$
 \boxed{\quad
 \#\{x:\text{digit test passes},\ Q_n(x)\ge un\}
                       \le 2^{n B_h(u)+o(n)} .
 \quad}                                                         \tag{1}
$$
The exponent applies also with $un-o(n)$ in the threshold,
for any prescribed sublinear error. More generally the digit
test may require prescribed empirical frequencies on every
fixed word with errors tending to zero, for a fixed ergodic
law of entropy h. In that version one takes any sequence
of finite populations all of whose empirical laws have the
same prescribed limit.

For the proof take a uniform sample on the passing set along
any subsequence on which it is nonempty and the normalized log
count has a limit. Apply INTERSECTION §3 with $S=R,V=T,P(x)=x$.
On each ergodic component of the stationary limit write v for
the probability of an odd output departure, and b for the entropy
of the input marginal. In the first case $b\le h$ by support.
In the second $b=h$ almost surely by ergodicity of the prescribed
law. When $v>0$, INTERSECTION (3) gives
$$
              r\le (b+H(v)-1)_+\le B_h(v).
$$
When $v=0$ the second bit is deterministic and again $r=0$,
since it determines the input bit given the coefficients.
Average and use concavity, the mean of v being at least u.
Then INTERSECTION (6) proves (1).

For $x\ge 2^{n-1}$,
$$
                 T^n x=3^{Q_n(x)}2^{-n}x+\beta,\qquad
                       0\le\beta\le(3/2)^n-1 .
$$
Thus the same exponent bounds the number with $T^n x\ge x$
at $u=\alpha=\log_3 2$, including those with no descent
through time n. More generally if $\log_2(3)u-1>0$ or is
a sufficiently small negative number, the threshold
$T^n x\ge 2^{n(u\log_2 3-1)}x$ uses (1) with that u.
Indeed the relative error from $\beta$ is exponentially
small for every $u\ge1/2$, since $3^u>3/2$. These bounds
use the actual value at a specified time.

Examples at $u=\alpha$ (rounded, before the $o(n)$):

| Allowed low digits | h | Upper exponent for $T^n x\ge x$ |
|---|---:|---:|
| Arbitrary | 1 | 0.949956 |
| No consecutive ones | 0.694242 | 0.644197 |
| Free in one residue class of positions modulo two, zero elsewhere | 0.5 | 0.449956 |
| Free in one residue class of positions modulo three, zero elsewhere | 0.333333 | 0.283292 |

The second language has $2^{nh+o(n)}$ words by the Fibonacci
recursion. For the last two take the union over phases or
any one phase, with the entropy immediate by counting. In
general among the $2^{nh+o(n)}$ words of the full language
the exceptional fraction in (1) is exponentially small for
$u>1/2$ and $h>0$. Compare
[rStation 301 v1](https://rstation.ai/problems/collatz/papers/301/v1)
for independent and Markov laws and sparse inputs. Here we
use the stationary entropy identity to bound the number of
exceptional words without requiring a model for the digit law
within an arbitrary fixed subshift.

## 2. Two languages and one orbit

More generally let the binary and shortcut n-words be required
to be in two fixed subshift languages of entropies b,h.
Their joint count on a complete residue system is
$$
                     \le 2^{n(b+h-1)_++o(n)} .                    \tag{2}
$$
As in §1, the all-even component gives $r=0$ so no disjointness
condition is needed. In the other components use the two
topological entropy bounds directly in INTERSECTION (3).
In particular if an orbit has all its shortcut words in a
language of entropy h, the number of **distinct** states in
any interval of $2^n$ integers whose low n digits lie in the
first language satisfies (2). For a finite segment it suffices
to impose the shortcut condition on the n dates beginning
at each counted state. This is a pointwise packing bound and
does not require a statistical law for the orbit.

Neither result bounds an individual infinite trajectory
whose exceptional starts could be arbitrarily sparse.
In particular replacing an arbitrary digit word by the
language of just that one word as n increases is not justified.

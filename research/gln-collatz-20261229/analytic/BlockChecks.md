# Independent reconstruction of the alternating argument

**Explore · SOURCE-QUALIFIED.** Checked the arguments for
[Code (Z1)–(Z3)](../cutoff/Code.md) and
[Alternating (A3)–(A9)](../cutoff/Alternating.md) in
the drafts with these file digests.

| File in `research/gln-collatz-20261229/cutoff/` | SHA-256 |
|---|---|
| Code.md | `027d8c9378e6717b8c3cee7e26c84b232c3657c17c366f2e7c9ed96dfe8c7430` |
| Alternating.md | `63f153c457ca43451d256a554721a343cd8fe110d4c39c240aac055b0ea429f4` |

Both arguments check out on the stated inputs. This is
separate from checking [PowerGrid](../cutoff/PowerGrid.md)
or its use at a varying exponent. In particular I use
[Sparse (F2)](Sparse.md), including the merger input, and
the elementary character and real comparison arguments
of [Products §§2–3](Products.md). The map throughout is
$T(x)=(3^e x+e)/2$, $e=x\bmod2$.

## 1. The minimum and the projection

In (Z3) the high indicator is multiplied by the exponential
of the remaining cost. For a reduction to the frequency z
at level $j-k$, the latter is at most
$$
   e^{\theta(k-1)}\min_{0\le a\le k}
                        e^{\theta D_{j-k}(3^{-a} z)} .
$$
This upper bound already lives on the smaller frequency
group. After applying (F2) to the restricted energy, use
the particular a in each projected summand. No independence
of an optimal path and the frequencies is being assumed.
The sine proof of (F2) gives the $1/8$ restriction at any
positive length k simply by averaging shifts through 16.
The unrestricted term uses $k=1$. In particular the
terminal precision u is unchanged and its size does not
enter (Z3). The first $1/\theta$ increments cost at most
$C\theta\sum_{j\le1/\theta}j^{-1/2}=O(1)$ in log norm,
and the rest cost $O(n\theta^{3/2})$. When neither
endpoint is high the two integers compared at an edge
differ by less than $(2+3)/8$ of the smaller modulus,
hence coincide if congruent. An initial edge can always
be paid in addition to twice the high count. This proves
the stated list estimate, including the exponential tail.

## 2. The retained set and the size exponents

For the stages in Alternating, $(.87)^{2\log d}d$
has exponent less than $.722$ in d, below $.81$.
Also $.003+2\log(1.001)<.005$ and
$.9999\cdot1.001>1$. The cap failure bound after
summing over all starting integers in the previous cap
therefore has a strict margin. On intermediate dates,
the direct bound is at most
$$
       M_i(C+M_i^{.9999})e^{-.9999 d^{.01}}
                                    +O(M_i e^{-c l})
$$
per possible stage, date and grade, up to a constant.
Here $l\gg m$ until the last stage, so polynomial unions
are harmless. The first stage going over grade h contains
$t_h$, using the convention that the odd bit at $t_h$
is the next odd departure. This proves the required
truncation under the uniform law only. The last inference
about the sampled law uses transfer of total retained mass.

## 3. Products

On fixing the lower digits at the next cut of the same
color, the present canonical numerator is uniform on a
progression of odd spacing with at least
$3^{(.9-o(1))n}$ terms, exponentially more than
$2^{n+1}$. Its reduction to binary digits is thus admissible
even for squared errors with a factor $\exp(o(n))$.
The final real fractional part at the prescribed grade
has at least $3^{(.45-o(1))n}$ possible equally spaced
values under the same conditioning, before filtering by
the grade event. The small fractional part test may be
applied before this filtering. This gives (A8) with no
assumed regularity of a conditional distribution after
the grade has been imposed.

Within one color, after conditioning at its next cut all
later factors of that color are already measurable.
This proves (A9) by integrating earliest factors first.
For transfer of a square with one exact test the log cost
of that test, allowing two copies, is at most
$2n\log 2+O(\log d)<D/100$ for large d.
The other log costs are
$O(d^{.19+.61}\log d)=o(D)$.
After Cauchy–Schwarz between colors the error is at most
a constant times $K(e^{-c d^{.21}}+e^{-D/4})$.
The number of sequences has log size
$O(d^{.19}(d^{.01}+\log d))$, strictly below the error
exponent. Finally the arbitrary lower trit test costs
$3^{m/2}$, within the available margin. Thus one can
take sum norm before summing the retained sequences.
These comparisons do not address the value of the
absolute mean under either law.

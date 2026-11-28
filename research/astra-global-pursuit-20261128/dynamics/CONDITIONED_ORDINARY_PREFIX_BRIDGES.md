# A binary prefix may be tested after selecting its true corrected-height cell

Suppose an ordinary positive component \(C\) escapes, and work on its
odd sources. Fix a base height \(P_0\), grade orientation
\(g(Ux)=g(x)+1\), and write \(\lambda=(v,l)\) for the cell with
\(g(x)=v,\ P(x)=\xi(x)=P_\lambda=P_0 3^v2^l\). Write
\[
       m_\lambda=P_\lambda^{-1}\#\{x\in C\text{ odd in cell }\lambda\}.
\]
All empty cells have weight zero. The following inputs are written
results, with their source qualifications. PR 195 gives the uniform
local row upper bound \(m_\lambda\ll(1+\log P_\lambda)^{-1/2}\), and
the stronger uniform local limit
\[
       m_{v,l}=H_C g_{-v}(l)+o_C((\log P_\lambda)^{-1/2}),\qquad
       g_d(s)=2^{-s}\binom{s-1}{d-1}{\bf1}_{s\ge d},                 \tag{1}
\]
at large \(P_\lambda\), with the usual empty and zero-lag conventions.
Weaver–Wren 48, Theorem 6, supplies joint fine ternary mixing retaining
the entire exponent total. The first stage below is the multi-digit,
joint-variation form of PR 195's one-extra-digit physical-source
argument. It is the sum norm over all the source residues, with the
true future cell retained.
[PR 195, LOCAL_HEIGHT_LAW, 3fa7ef4a](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/LOCAL_HEIGHT_LAW.md) ·
[PR 195, PHYSICAL_SOURCE](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/PHYSICAL_SOURCE.md) ·
[Weaver–Wren 48, Theorem 6, (65)–(66)](https://rstation.ai/problems/collatz/papers/48).

## Ordinary joint source equidistribution with growing ternary precision

Let \(m_{\lambda,r}^{h}\) restrict \(m_\lambda\) to odd integers
\(x\equiv r\bmod3^h\). For each \(B>0\) there is \(c_B>0\) such that,
for all \(Y\ge3,\ h\le c_B\log Y\),
\[
  \sum_{\lambda:P_\lambda\ge Y}\sum_{r\bmod3^h}
                 |m_{\lambda,r}^{h}-3^{-h}m_\lambda|
                \ll_B(1+\log Y)^{-B}.                               \tag{2}
\]
The same proof permits the component label to be retained and summed
over all escaping components if their bases have been specified.

Here are the physical rounding and the absence of a \(3^h\) loss.
First restrict the ordinary odd source \(z\) to an octave interval
\(I\subset[V,2V]\), choose
\(t=\lfloor(\log_2 V)/32\rfloor\), \(q=3^t\), and take \(h\le\delta t\)
for the deficit allowed by Theorem 6 at the chosen power. Transport
the first \(t\) odd steps to the actual positive odd \(u=U^t z\),
retaining their total \(s\). With slope \(A=q2^{-s}\) and affine
offset \(\beta\) one has \(u=Az+\beta\), \(0<\beta<q\), and the
transported weight is exactly \(1/P(z)=A F(u)/u\) on escape.
Moreover \(u,s\) recover the true label of \(z\), from the cell of
\(u\) by subtracting \(t\) from its grade and adding \(s\) to its
binary exponent.

Discard \(s>4t\) at reciprocal cost \(O(e^{-ct}+2^{4t}/V)\),
by the geometric-tail and physical parity-cylinder count in PR 195.
For the remaining words replace \(z\in I\) by \(u\in A I\).
Any changed positive source lies within \(2^{4t}+1\) of an endpoint
since \(\beta/A\le 2^s\), and each ordinary source determines its
word. Thus total variation cost, including arbitrary residue and
label restrictions, is \(O(2^{4t}/V)\). For all large \(V\) newly
admitted sources are positive and of size comparable to \(V\).

Let \(P_s(c)\) be the iid geometric *joint probability mass* of
the forward offset \(\beta\equiv c\bmod3^{t+h}\) and total \(s\).
Reversal of the exponent order preserves the joint distribution.
For fixed \(u,s\) with \(u\) odd, the possible source residue \(r\)
corresponds to
\[
                  c(r)=u-3^t 2^{-s}r\pmod {3^{t+h}},
\]
and these are all the fine residues above \(u\bmod3^t\), once each.
The coefficient at \(r\) after replacing the filter is
\(qF(u){\bf1}_{u\in A I}P_s(c(r))/u\). Average over the \(3^h\)
source residues. Summing the absolute deviations in \(r\) gives the
sum of the fine deviations of \(P_s\) over this *single coarse
class*. It is independent of the higher digits of \(u\), apart from
the harmless weight \(F(u)\le1\) and the physical factor. In \(AI\)
there are \(O(1+AV/q)\) ordinary representatives per coarse class,
and \(AV/q=V/2^s\gg1\). Thus summing \(q/u\) over representatives
costs \(O(1)\). Summing \(s\) now costs
\(O(\mathcal J_{t,t+h}^{(t)})=O_B(t^{-B-2})\) by (66).
The subsequent pushforward to \(\lambda\), including omission of
other components, is a contraction in the joint sum norm. Since
\(F(z)\ge c_*>0\) uniformly on escape, \(P(z)\ge Y\) forces
\(z\ge c_*Y\). Sum the physical octave estimates above this cutoff
and then restrict the true cells to \(P_\lambda\ge Y\), including
the same restriction in their uniform lifts. This proves (2).

## Prefix tests varying arbitrarily with the true cell

Let \(L=\log X\). Fix \(B>0\) and choose a sufficiently small
\(c=c_B>0\). Take \(k=\lfloor cL\rfloor\) odd gaps. For every
cell \(\lambda\) with \(X\le P_\lambda\le 2X\) choose an arbitrary
subset \(\mathcal B_\lambda\) of length-\(k\) forward gap words.
Let \(m_\lambda(\mathcal B_\lambda)\) count the ordinary members
whose genuine word belongs to that set, with the same \(1/P_\lambda\)
weight. There are nonnegative errors \(e_\lambda\) of total
\(O_B(L^{-B})\), for which
\[
 m_\lambda(\mathcal B_\lambda)
   \ \le\ \frac{C}{\sqrt L}\Pr_{\rm geom}(\mathcal B_\lambda)
                    +e_\lambda.                                    \tag{3}
\]
The constant in the main bound may depend on the fixed small clock
fraction. The sum-norm errors can be taken simultaneously for all
word sets. Raw parity tests of length at most \(k\) are included,
since a length-\(k\) odd-gap word covers at least \(k\) raw steps.

More precisely, up to an error of summed absolute size \(O_B(L^{-B})\),
the true prefix-word measure at each cell equals, on the retained
words below, the submeasure
\[
               w\longmapsto 2^{-s(w)}m_{v+k,l-s(w)}.                \tag{4}
\]
The sigma-algebra on the words is the full power set. Its retention
does not reveal any future label beyond the specified ordinary cell.

For the proof discard \(s>4k\), \(A_w=3^k2^{-s}>L^D\), and
\(\beta_w>L^D\), where \(D\) is a sufficiently large fixed power
depending on \(B\). Under iid geometric gaps the discarded probability
is \(O_B(L^{-B-3})\). Indeed \(s\) has an exponential upper tail,
and for some \(0<\alpha<1\), \(\mathbb E(3\,2^{-e})^\alpha<1\)
by strict concavity and \(\mathbb E(3\,2^{-e})=1\). Both the product
multiplier and the affine intercept have uniformly bounded fractional
moments by iteration (or by reversal). The actual contribution across
all the source cells is \(O_B(L^{-B-2})\): their ordinary sources are
in \([c_* X,2X]\), the retained \(s\le4k\) tests depend only on at
most \(4k+1\) binary digits, and the rounding error
\(O(2^{4k}/X)\) is negligible. The event \(s>4k\) itself is decided
by that same raw budget.

A retained word of total \(s\) maps the source to
\(\lambda'=(v+k,l-s)\), of height \(P'=A_wP_\lambda\).
After decreasing \(c\), all such \(P'\ge X^{1/2}\), and
\(k\le c_{B'}\log(X^{1/2})\) for (2) at a power \(B'>B+D+4\).
All retained targets have physical size at least \(c_*X^{1/2}\), exceeding the retained offset for large \(X\). The resulting inverse source is positive. The terminal congruence imposes integrality at every inverse step by successive reduction modulo the smaller powers of three. Legal odd targets are exactly the residue
\(\beta_w\bmod3^k\). The count in the original cell divided by
\(P_\lambda\) is therefore \(A_w m^k_{\lambda',\beta_w}\).
At a fixed \(s\) the offsets of distinct \(k\)-letter words are
distinct dyadics with denominator \(2^s\); decoding the odd numerator
backwards proves uniqueness. In a common residue modulo \(3^k\)
they have real spacing at least \(A_w\). Thus for the retained words
\[
      A_w\,\#\{w:s(w)=s,\ \beta_w=r\bmod3^k\}\le A_w+L^D\le2L^D.
\]
This upper bound is valid for arbitrary subfamilies. Replacing each
\(m^k_{\lambda',r}\) by \(3^{-k}m_{\lambda'}\) in the *sum of absolute
word errors* consequently costs at most \(2L^D\) times the norm in
(2), for each \(s\); the map \(\lambda\mapsto\lambda'\) is injective
at a fixed \(s\). Summing over \(s\le4k\) proves (4). Since
\(A_w3^{-k}=2^{-s}\), the upper row bound in (1) at \(P'\ge X^{1/2}\)
proves (3). In particular, summing a cell-dependent test of Haar
probability at most \(\delta\) over \(O(\sqrt L)\) candidate cells
costs \(O(\delta)+O_B(L^{-B})\), without an extra square-root factor.

## Total variation at a central ordinary cell

For a fixed component and base choose cells \((v,l)=(-d,l)\) with
\(d\to\infty,\ |l-2d|\le M\sqrt d\), \(M\) fixed. For the preceding
sufficiently small clock fraction, the distribution of the first
\(k=\lfloor c\log P_{-d,l}\rfloor\) odd gaps of a uniformly chosen
odd member converges in total variation, uniformly in this window, to
the first \(k\) gaps of \(d\) independent geometric gaps conditioned
on total \(l\). The latter probability of the individual word \(w\)
is exactly
\[
                  2^{-s(w)}g_{d-k}(l-s(w))/g_d(l).                  \tag{5}
\]
Indeed the denominator of the physical law is
\(m_{-d,l}=H_Cg_d(l)+o_C(d^{-1/2})\gg_{C,M}d^{-1/2}\).
Apply the uniform local limit (1) to \(m_{-d+k,l-s}\) in (4).
Since the iid weights sum to one, the resulting absolute error
is \(o_C(d^{-1/2})\) in the word sum norm of each cell.
For the discarded words of (5), \(g_{d-k}(\cdot)\ll_M d^{-1/2}\)
uniformly, so their conditional total tends to zero. The physical
discard also costs \(o_C(d^{-1/2})\). Division gives the claim.

These statements concern the native prefix at an actual high
corrected-height cell, including cells chosen before observing
their prefix. They do not authorize identifying a future-adapted
sequence of selected physical representatives with a fresh uniform
sample from its entire new cell.

# Exact quasipolynomial counts below the endpoint of every dilated escape class

Work in a hypothetical escaping component. Use the notation of the
[ordered grade spectrum theorem](GRADE_ORDERED_REAL_SPECTRA.md), with
fixed positive integer \(x\), \(j=g(x)\), and \(K\) the balanced
equal-clock, equal-count class. For any fixed real \(t<1\) put
\[
 N_{x,t}(a)=\#\{m\in K(2^a x):m\le 2^a\xi(x)t\},
 \qquad N_x(a)=\#K(2^a x), \qquad a\in\mathbb Z_{\ge0}.
\]

**Theorem.** \(N_{x,t}(a)\) agrees eventually with a quasipolynomial
in the exponent \(a\). Thus for some finite period its values at all
sufficiently large integers in each residue class come from one
polynomial. The degree is the largest eligible odd depth of the finitely
many crossing vertices specified below, with the zero function allowed.
The untruncated \(N_x(a)\) grows faster than every fixed polynomial in
\(a\), and \(N_x(a)=o_x(2^a)\). With the external central fixed-total
atom floor, at every sufficiently large integer \(a\)
\[
 N_x(a)\gg_x (4/3)^a/\sqrt{a+1},\qquad
 \frac{N_{x,t}(a)}{N_x(a)}
       \ll_{x,t}(1+a)^{D_{x,t}+1/2}(3/4)^a.                         \tag{1}
\]
In particular the counting probability of the *entire* normalized
class \(2^{-a}K(2^a x)\) tends to a point mass at \(\xi(x)\), with the
displayed exponential bound outside each fixed upper neighborhood.
These are fixed-source statements.

## The finite crossing set and the exact count

The ordinary grade set \(S_j\) is compact and well-ordered. For
\(0\le t<1\), choose \(t'\in(t,1)\) inside an open complementary
interval with no points of \(S_j\) in \((t,t']\). This is possible
because the infimum of the points strictly above \(t\) is their actual
minimum, strictly above \(t\). The case \(t<0\) has count zero.
Let \(D\) be the odd vertices \(b\) with \(g(b)\ge j\) and
\(F(b)<t'<F(Ub)\). Every such edge spans the full complementary
interval about \(t'\), since its two marks belong to \(S_j\).
But its length is \(F(b)/(3b)\). Hence \(D\) is finite. Every
exact-grade-\(j\) odd source of mark at most \(t\) meets precisely
one of these vertices, by strict increase to one along its path.
Conversely every exact-grade-\(j\) odd ancestor of a vertex in \(D\)
has mark at most \(t\).

For \(b\in D\), write \(d_b=g(b)-j\ge0\), and put
\(\xi(b)/\xi(x)=3^{d_b}2^{p_b}\) with \(p_b\in\mathbb Z\).
A \(d_b\)-step legal inverse word from \(b\) of exponent total \(s\)
has unique positive odd source \(v\) with
\[
                  \xi(v)=2^{s+p_b}\xi(x).
\]
It gives the member \(2^{a-p_b-s}v\) of the class at dilation \(a\)
exactly when \(s\le a-p_b\). This is the only such member with odd
part \(v\). Different words contributing to the count give different
odd parts, since the forward dynamics is deterministic and the
crossings form an antichain. There is a single empty word for \(d_b=0\).

For \(d=d_b\ge1\), set \(M_d=2\cdot3^{d-1}\). Legality depends only
on the \(d\) inverse exponents modulo \(M_d\). Indeed each step
requires the numerator divisible by three, and powers \(2^e\bmod3^d\)
are determined by \(e\bmod M_d\). Each exact division consumes one
ternary digit of precision; all intermediate states remain positive
odd integers for every legal choice. Let \(\mathcal R_b\) be the
admissible vectors \(r\in\{1,\ldots,M_d\}^d\). Each exponent is
\(r_i+M_dk_i\) with \(k_i\ge0\). At all sufficiently large \(a\),
the contribution of \(b\) is exactly
\[
 \sum_{r\in\mathcal R_b}
   \binom{\left\lfloor(a-p_b-\sum_i r_i)/M_d\right\rfloor+d}{d}.
                                                                    \tag{2}
\]
If \(d>0\) a nonunit root contributes zero, and a unit admits legal
words of every finite depth, by consistently taking unit children.
Every nonzero degree-\(d\) contribution in (2) has strictly positive
leading coefficient independent of the residue class of \(a\).
Taking the finite sum over \(D\) establishes the first claim.

## Size of the whole class

For any integer \(d\ge1\), follow the fixed source to a positive odd
unit \(b\) of grade \(j+d\). If the odd part of \(x\) is already a
nonunit, its first odd image is a unit, so the same choice is
available. Choosing a single legal residue vector at this \(b\) in
(2) produces \(\gg_{x,d} a^d\) distinct members for all large \(a\),
without imposing a mark cutoff. Increasing \(d\) proves the
superpolynomial assertion independently of the fixed-total floor.

For the upper bound, all \(2^{-a}m\) lie in the compact countable
set \(\xi(x)D_j\), with \(m\) a positive integer. A finite interval
cover of this compact null set of total length smaller than any
fixed \(\varepsilon>0\) gives
\(N_x(a)\le 2^a\varepsilon+O_{\varepsilon,x}(1)\), and hence
\(N_x(a)=o_x(2^a)\). More precisely its isolated points are exactly
the represented dyadics \(2^{-p}v\) for positive odd grade-\(j\)
sources \(v\). A finite-rank accumulation point of rank \(d\ge1\)
has the unique form \(2^k3^{-d}u\) with \(u\) an odd ternary unit of
grade \(j+d\). This follows from the derivative formula, since these
values have ternary valuation exactly \(-d\), while exact-grade
points have nonnegative ternary valuation. The only remaining point
is \(\xi(x)\), of infinite derivative rank. Consequently
\[
     2^{-a}K(2^a x)=
          (\,\xi(x)D_j\setminus\{\xi(x)\}\,)\ \cap\ 2^{-a}\mathbb N.
\]
The odd part of a grid point uniquely determines its grade-\(j\)
representative, so this equality holds at every nonnegative dilation.

To see (1), follow the odd part \(x_0\) of \(x=2^h x_0\). Let
\(y_q=U^q x_0\) and \(s_q\) be its total raw shortcut clock after
\(q\) complete odd steps. Put \(a_q=2q-s_q\). This sequence tends
to infinity: \(2^{s_q}3^{-q}y_q\le\xi(x_0)\) implies
\(a_q\ge (2-\log_2 3)q-O_x(1)\). It increases by at most one per
step, and \(a_q\le q\). Therefore every sufficiently large integer
\(a+h\) is attained by some \(a_q\), with
\(a+h\le q\le C_x(a+1)\). At the positive unit \(y_q\) the central
fixed-total bound at exact odd depth \(q\) and division count \(2q\)
supplies \(\gg (4/3)^q/\sqrt q\) distinct odd sources.
All of them meet \(2^{a_q}x_0=2^a x\) at that same clock and grade.
This gives (1) by combining the all-dilation count with (2).
PR 193 had already proved the all-dilation lower bound in (1), including the integer upcrossing argument, even for the odd members alone. [PR 193, equation (2), pin 100ba857](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/GRADED_CORRECTION_SETS.md). The central lower bound at the dates \(a_q\) is the previously proved
balanced-class estimate; the integer upcrossing observation makes
its all-dilation form explicit here. The cited estimate has not been
formally rebuilt in this note.
[PR 221, fixed-total class floor, cb3fb6a1](https://github.com/GettysburgResearch/collatz/blob/cb3fb6a19de26cb55f5564a8907c325a5f00d8b4/research/astra-nine-hour-resolution-20261128/wild/BALANCED_CLASS_EXTREMA.md) ·
[Freelan 200/v1, Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1).

At a fixed escaping source the dyadic lifts themselves remain a
positive relative distance below the concentrating endpoint, since
\(x<\xi(x)\). Their exceptional sampling is compatible with (1).
No uniform onset over growing initial sources is asserted.

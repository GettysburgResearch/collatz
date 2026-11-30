# Finite comparisons in fast ordinary grade slices

In a hypothetical escaping positive component, let \(H\) be the homogeneous height, \(g\) the signed odd grade, and \(h_g=h_*2^{p_g}3^g\) the least height at that grade. Write \(J(v)\ge0\) for the integer with \(H(v)=2^{J(v)}h_g\), and \(F(v)=v/H(v)\). All sources below are positive ordinary integers from this component unless a different source set is specified. For odd \(v\) put \(e(v)=v_2(3v+1)\) and \(Uv=(3v+1)/2^{e(v)}\). A unit here is odd and coprime to three. The conventions give \(g(Uv)=g(v)+1\) and
\[
        F(Uv)-F(v)=1/(3H(v)),\qquad d_g=p_g-p_{g+1}.
\]
[Corrected height and counted classes](DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md).

**Written theorems.** The minimum-height transition \(d_g\) has an exact ordinary parent formula and lies between one and four. In the uniform growth alternative, fix any dyadic excess cap \(J_0\). Every sufficiently high-grade odd source of excess at most \(J_0\) is separated from every other odd source of its grade by a common positive gap in the coordinate \(h_gF\). One finite number of native odd steps then orders this source against every other same-grade source by truncated correction, uniformly over the high grades. A second result gives the exact bounded integer carries of the unit minimizers. A non-native minimizer transition increases the dyadic excess by at least two. An eventual cap of one would give a single actual positive ray consisting entirely of exponents one and two, with every native prefix maximizing the unrestricted-clock offset among actual unit leaves at its terminal.

The fixed-grade isolation, the physical unit minimizers and their transition inequality are inputs from Explorers B and C. The uniform gap and comparison clock below use uniform forward growth of the least heights. The bounded integral coordinate and slack identity were also derived by Explorer C. [Fixed-grade closed layers](../explorer_b/FIXED_SOURCE_WORKING_LOG.md) · [Fixed ordinary minima](../explorer_c/FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md) · [Uniform growth alternative](../explorer_c/DEEP_INVERSE_CLOCKS_OR_NARROW_ORDINARY_SLICES.md).

## Exact least-height transition

For an odd unit \(z\), put \(e_0(z)=1\) if \(z\equiv2\bmod3\) and \(e_0(z)=2\) if \(z\equiv1\bmod3\). This is the smallest legal exponent for an odd parent. Its parent is allowed to be a multiple of three. At every grade
\[
            d_g=\min_{z\ {\rm unit},\, g(z)=g+1}\{J(z)+e_0(z)\}.
            \tag{1}
\]
Indeed a minimal-height representative at \(g\) is odd, since an even member would halve within its grade. Its image is a unit. Conversely the smallest positive odd parent of any such \(z\) has height \(2^{e_0(z)}H(z)/3\). Comparing to \(h_g=2^{d_g}h_{g+1}/3\) proves (1). There is a unit of height at most \(4h_{g+1}\): from a minimal odd nonunit \(w\), the positive unit \(4w+1\) has the same \(U\)-image with two extra halvings. Thus \(1\le d_g\le4\).

More generally the source \(v\) and the smallest odd parent of its own \(Uv\) have exponent difference \(2\lfloor(e(v)-1)/2\rfloor\). Their heights at the same grade differ by the corresponding power of two, so
\[
                 2\lfloor(e(v)-1)/2\rfloor\le J(v).
                 \tag{2}
\]
This uses odd parents of both ternary types, even when \(v\) itself is a unit.

## Uniform separation and finite comparison

Assume constants \(c,\lambda,B>0\) and \(g_0\) such that, for all \(g\ge g_0, k\ge0\),
\[
     h_{g+k}\ge c e^{\lambda k}h_g,\qquad
     0<1-F(v)\le B/h_g\quad(g(v)=g).
     \tag{3}
\]
These are the conclusions of the uniform-growth branch of the grade dichotomy. A bare positive lower asymptotic slope from one starting grade need not supply (3).

For every finite \(J_0\) there is \(\delta>0\) such that for odd \(n,v\) of the same grade \(g\ge g_0\), \(J(n)\le J_0\) and \(v\ne n\),
\[
                       h_g|F(v)-F(n)|\ge\delta .                    \tag{4}
\]
Suppose there were a sequence of counterexamples with gaps tending to zero. For bounded \(J(v)\), both coordinates are dyadic with bounded denominator. They are distinct since their odd numerators determine their reduced dyadic forms. Hence pass to a sequence with \(J(v)\to\infty\). Choose \(K\) with \(B c^{-1}e^{-\lambda K}<2^{-J_0}/12\). The normalized loss \(h_g(1-F(n))\) is at least \(2^{-J_0}/3\) by its first odd toll. Consequently the first \(K\) steps from \(v\) must supply a sum of normalized tolls bounded below by a positive constant, using (3) at its terminal. If \(D_i=p_g-p_{g+i}\), the term at date \(i\) is
\[
                  \frac{2^{D_i-J(U^iv)}}{3^{i+1}},\qquad 0\le D_i\le4i .
\]
Therefore some date \(i<K\) admits a subsequence of bounded \(J(U^iv)\). Take the earliest such date, and pass to a realizing subsequence. It has \(i\ge1\); the earlier tolls all tend to zero. In particular the distance between
\[
                \frac{n}{2^{J(n)}}\quad\hbox{and}\quad
                \frac{2^{D_i} U^iv}{3^i2^{J(U^iv)}}
                \tag{5}
\]
tends to zero. Their denominators divide a common fixed integer, so these two rationals would eventually coincide. The left side is dyadic and the right side has exact ternary denominator \(3^i\), since \(U^iv\) is an ordinary ternary unit. This contradiction proves (4). The sources, grades and actual meetings were allowed to vary throughout this proof.

Put \(S_i(v)=\sum_{t<i}e(U^tv)\), including \(S_0=0\). For an odd \(v\) of grade \(g\) define the finite score
\[
        L_K(v)=\frac{1}{3\cdot 2^{J(v)}}
                    \sum_{i=0}^{K-1}\frac{2^{S_i(v)}}{3^i}
               = h_g\bigl(F(U^Kv)-F(v)\bigr).
               \tag{6}
\]
Increase \(K\) if necessary until \(Bc^{-1}e^{-\lambda K}<\delta/2\). By (3), the normalized remaining loss lies between zero and this bound for *every* competing source. Hence \(F(n)<F(v)\) if and only if \(L_K(n)>L_K(v)\), and the corresponding scores differ by at least \(\delta/2\), for every pair in (4). The score uses the assigned excess and one finite ordinary trajectory. For an input of excess \(J\) the total raw clock through these \(K\) odd steps is \(S_K=J+D_K-J(U^K v)\le J+4K\).

For an odd \(n\) from (4), any distinct counted sibling \(y\) of \(2^t n\) has
\[
                         |y-2^tn|\ge 2^{t+J(n)}\delta
                         \qquad(t\ge0).
\]
Strip the dyadic factor of \(y\) and apply (4), since stripping preserves \(F\). If the resulting odd source were \(n\) itself then the common height fixes the dyadic factor as well. The earlier one-source isolation theorem permits a separate gap for each physical \(n\). Equation (4) permits one gap at arbitrarily large ordinary sources under (3) and the fixed excess cap. The finite score compares sources *already belonging to the supplied grade*, and supplies neither an oracle for that membership nor a uniform upper bound on their actual meeting clocks.

## Carries of the physical unit minimizing sequence

Let \(u_g\) be the unique unit that minimizes \(F\) at grade \(g\), let \(f_g=F(u_g)\), and write \(J_g=J(u_g)\). The ordinary minimizing theorem gives \(J_g\le J_*\) for one fixed \(J_*\) in (3). In particular (6) identifies \(u_g\) as the unique maximum of one finite score over all true unit inputs of its grade.

Write \(q_g=J_*-J_g\) and \(s_g=2^{q_g}u_g\). Native comparison at \(Uu_g\) and the strict increase of the unit minima give \(0<f_{g+1}-f_g\le1/(3H(u_g))\). Therefore
\[
    2^{d_g}s_{g+1}=3s_g+a_g,\qquad
    a_g=3\cdot2^{J_*}h_g(f_{g+1}-f_g)\in\{1,\ldots,2^{q_g}\}.
    \tag{7}
\]
For any actual unit \(v\) at grade \(g\) of excess \(J\), the nonnegative integer \(b_g(v)=2^{J_*}v-2^J s_g\) satisfies
\[
       2^{e(v)}b_{g+1}(Uv)=3b_g(v)+2^{J_*}-2^J a_g .             \tag{8}
\]
Indeed \(J(Uv)=J+d_g-e(v)\). Substitution in both sides proves (8). The minima have zero slack.

When \(a_g=2^{q_g}\), (7) and oddness give \(Uu_g=u_{g+1}\). In every other case \(q_g>d_g+q_{g+1}\): if the inequality were reversed, dividing (7) by \(2^{q_g}\) would make \(a_g/2^{q_g}\) an integer. Thus a non-native step has
\[
      b=q_g-d_g-q_{g+1}\ge1,\qquad
      u_{g+1}=3\cdot2^b u_g+c_g,\quad c_g\ {\rm odd},\
      1\le c_g<2^b,\qquad J_{g+1}=J_g+d_g+b.
      \tag{9}
\]
In particular such a step increases the actual excess by at least two. If the eventual unit-minimizer excess cap is one, all subsequent steps are native. By (2) their exponents belong to \(\{1,2\}\). Since each node minimizes \(F\) at its grade, all native segments from these nodes maximize normalized offset at the indicated unit depth, without a clock restriction. All these states lie on the one ordinary forward ray selected at the first high grade. Its physical size grows at least exponentially by (3) and the uniform comparison \(H(v)\le C v\).

For an eventual cap of two, the only non-native type has \(J_g=0,\ d_g=1,\ J_{g+1}=2,\ u_{g+1}=6u_g+1\). At \(u=u_g\), the identity \(J(Uu)=1-e(u)\ge0\) gives \(e(u)=1\), so \(u\equiv3\bmod4\). Now \(6u+1\equiv3\bmod8\), giving another single-halving step. The cap rules out another jump at that grade and forces \(d_{g+1}=1,\ J_{g+2}=2,\ u_{g+2}=9u+2\). The latter unit is one modulo four and two modulo three. If its valuation were at least three, the smaller ordinary unit \((u_{g+2}-1)/4\) would have the same odd successor and height \(H(u_{g+2})/4\), hence strictly smaller \(F\). Thus \(e(u_{g+2})=2\), forcing \(u\equiv7\bmod8\) and \(u_{g+3}=(27u+7)/4\).

Even the bounded pair \((d_g,a_g)\) cannot be eventually periodic. For a fixed period \(P\) let \(D\) be the sum of its \(d_g\), and \(C>0\) the positive integer intercept after composing (7) over that period. Then \(2^D s_{g+P}=3^P s_g+C\), with the same \(D,C\) on successive laps starting at \(g\). Uniform forward growth gives \(3^P>2^D\). Iteration shows that \(2^{mD}\) divides \((3^P)^m((3^P-2^D)s_g+C)\) for every \(m\) (multiply the iterated recurrence by \(3^P-2^D\)). The odd factor is a unit modulo every power of two. The remaining integer is strictly positive and cannot have all these divisibilities.

## A literal finite cap-two switch

At a fixed positive unit terminal \(z\), take the actual odd inverse tree of depth \(k\). Give an arm of raw clock \(E\) the finite label \(H=2^Ez/3^k\). Let \(m_k\) be the minimum raw clock among *all* odd leaves, and let \(u_k\) be the unit leaf maximizing normalized offset. These finite rooted levels reproduce the comparisons in (1), (7) and (8) with grade \(-k\), even in the standard component. They make no assertion of a finite homogeneous height for the infinite standard orbit.

At \(z=1157\), every unit winner at depths zero through eleven has excess at most two. The following actual levels realize all three transitions of the cap-two switch calculation.

| Odd depth \(k\) | Minimum all-odd clock \(m_k\) | Unit winner excess | Unit winner \(u_k\) |
|---:|---:|---:|---:|
| 11 | 20 | 0 | 6847 |
| 10 | 19 | 2 | 41083 |
| 9 | 18 | 2 | 61625 |
| 8 | 17 | 1 | 46219 |

The first change is \(41083=6\cdot6847+1\); the other two are the true odd successors of the preceding winners. The checker searches integer residue states for the all-leaf clock and the unit maximum score independently. For the latter, an initial legal unit edge of exponent at most four ensures score at least \(1/16\). At remaining depth \(k\) the bound \(\beta_{k-1}\le(3/2)^{k-1}-1\) excludes all initial exponents at least \(k+6\) from the maximum. All maximizing words are replayed on the supplied positive terminals. Across five terminals the checker verifies 55 finite carries and 2,550 individual slack identities. [Exact finite replay](check_fast_grade_carries.py) · [Machine-readable result](../../../reports/edit-cover-20261130/explorer_a/check-fast-grade-carries.json).

What remains is an ordinary construction that forces a competing member of a protected grade, or a contradiction from its infinite sequence of actual transitions. Enumerating a fixed finite cap of the entire grade is insufficient by itself. A source at excess \(J\) may have a successor at \(J+d_g-e(v)>J\); even a finite number of reverse updates can require information above the original cap. The finite score eliminates the remote forward correction when ranking actual members. It does not supply an autonomous finite-state evolution of their membership or imply periodicity in (7).

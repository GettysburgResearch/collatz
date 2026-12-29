# All dyadic dilations in characteristic three

**Proposed written argument for review.** Let $a,b\in\mathbb F_3^\times$
and suppose $f_n\in\mathbb F_3$ satisfy
$$
             f_{2n}=a f_n,\qquad f_{2n+1}=b f_{3n+2}
$$
off a finite set of left indices. Put $k=\overline{\mathbb F}_3$,
$F(z)=\sum_{n\ge1} f_n z^n$ and
$G(z)=\sum_{n\ {\rm odd}} f_n z^n$.

If the odd sequence $f_{2n+1}$ is not eventually constant, the
following two families are each algebraically independent over $k(z)$.
$$
 \boxed{\quad (F(z^{2^i}))_{i\ge0},\qquad
              (G(z^{2^i}))_{i\ge0}.\quad}                          \tag{1}
$$
Each argument may have an independent dyadic root-of-unity factor.
Only one argument per dilation index in each family is asserted.
The union of the two families has the obvious linear relations.
By [Pair §1](Pair.md), the hypothesis applies to a nonconstant
exact invariant label and to the signed hitting-time example.

This builds heavily on [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALL_DILATIONS.md),
which treats characteristic two and ternary dilations. Several
ingredients are used as written mathematical lemmas from that
branch, with explicit changes of primes and hypotheses detailed
in the linked proofs. This is not an independent verification of
all those lemmas. In particular the proposed argument is conditional
on the correctness of the written ingredients cited there. The
separate [two-dilation result](Pair.md) includes its own proof.
No result of the GL project is an input. The connection to that
project is the simultaneous use of compact digit operators and
local Frobenius projections described in [GLSources](GLSources.md).

## 1. Reduction to a deformation

Write $\sigma z=z^2$, $\rho_\zeta z=\zeta z$ for dyadic roots.
A relation at distinct indices on a rotated family implies finite
transcendence degree on the unrotated one. Indeed take a minimal
dependent sublist, divide out the first substitution and normalize
the first rotation. One can first express the monomials over the
field of the substituted variable, by splitting coefficients on
a basis of the finite extension. Algebraicity of the first entry
over the others is also preserved or descended through this finite
extension. Thus an entry $U(z)$, for U equal to F or G, would be
algebraic over $k(z)$ with finitely many later
$U(\zeta_j z^{2^{i_j}})$ adjoined, $1\le i_j\le d_0$.
Take a finite group D of dyadic roots containing all $\zeta_j$.
For any $\eta\in D$ substitute $\eta z^{2^i}$. The new rotations
at later indices are still in D. Consequently a finite list of
initial dilations is algebraic over a sufficiently late window
of width $d_0$ and rotations D. Its transcendence degree is
at most $d_0|D|$, independent of the list.

Since $G=F-a\sigma F$ up to a polynomial, it suffices to disprove
finite transcendence degree for the unrotated family of G. That
series is transcendental by [Pair §1](Pair.md). Suppose the
transcendence degree is finite. The construction in
[Arcs](Arcs.md) then gives the following data.

* A positive rational $\lambda=p/h$, $P=3^p$, $\ell=2^h$,
  and m prime to six. Necessarily $\lambda\ne\gamma:=\log_3 2$.
  The pair $(p,h)$ may be replaced by any common multiple.
* For each sufficiently late integer phase i, a formal series
  $R_i\in t k((W))[[t]]$, where $W=z^{1/m}$. Some series is nonzero.
  At each t-degree n the pole order in W is $O_i(n)$.
  Only odd W-exponents occur. For odd x in $m^{-1}\mathbb Z$,
  meaning $mx$ is odd, set $\Xi_{i,x}=[W^{mx}]R_i$.
  At nonzero even addresses extend by
  $\Xi_{i,2x}=a\Xi_{i+1,x}$, and put $\Xi_{i,0}=0$.
  On this lattice the identities are
  $$
   \Xi_{i+h,x}=\Xi_{i,x}(t^P)=(\theta\Xi_{i,x})^P,\quad
   \Xi_{i+1,x/2}=a\Xi_{i,x}\ \ (x\ {\rm even}),\quad
   \Xi_{i+1,(3x+1)/2}=b\Xi_{i,x}^3\ \ (x\ {\rm odd}),              \tag{2}
  $$
  where $\theta$ takes P-th roots of coefficients and fixes t.
* All dyadic rotations of the series $R_i(W^{2^i},t)$ together
  generate a field of finite transcendence degree over $k((W))$.
  In particular, any fixed i has this property for its rotations
  without the substitution, by finite extension of the base.

## 2. Two tests exclude these data

Call x supported if $\Xi_{i,x}\ne0$ at the indicated phase.
Equations (2) propagate support along every legal edge in both
directions, moving the phase in tandem with the shortcut step.
The following proof uses both directions at the same time.

1. [Edges](Edges.md) shows that no negative ternary unit is
   supported, where unit means $3\nmid mx$. Every supported
   negative odd address therefore lies in $(-1/3,0)$ and moves
   to a positive unit. Thus there is positive unit support.
   The same proof shows that at least one supported positive
   unit has a trajectory escaping every bounded set. The
   argument uses a sublinear version of the Hasse derivative
   test, then separates whole residue classes by taking inverse
   paths with distinct offsets modulo $3^q$.
2. [Escaping](Escaping.md) rules out this last possibility by
   applying the first-outside-coefficient and pole arguments of
   PR 238 to the positive **unit** series, including its even
   terms. The change to a unit series is essential. Reverse paths
   of prescribed length and controlled size need not exist at a
   multiple of three. Unit series at all phases are expressed
   directly through odd series two phases earlier.

This contradiction proves (1) subject to the written inputs
specified above.

## 3. What this tests on actual Collatz labels

If there were any second positive component, its indicator
would be an exact nonconstant label. Thus any proof that the
arrival-at-1 series has finite algebraic transcendence degree
under dyadic dilation in characteristic three would imply
Collatz. Equivalently one could prove any finite polynomial
dependence among distinct dyadic dilations. We have no such
upper bound. In fact any argument that also forced this for all
finite-error labels would run into unconditional obstructions.
For example, first hitting a specific transient vertex gives
finite errors, and the odd part of that indicator need not be
eventually constant. For a concrete instance use the vertex 5.
The points $8n+5$ follow the common successor of $2n+1$ after
two extra halvings. Alternatively the odd sister $x\mapsto4x+1$
takes 5 to 21, whose path skips 5, so this operation starting at
5 alone does not give an infinite family of hits. To get such a
family, the odd inputs $(2^{2r+1}\cdot5-1)/3$ for $r\ge0$
all reach 5. The infinite family $(2^{2r}-1)/3$ for $r\ge1$
goes straight to a power of two and avoids 5 except for the
possible starting index 5. This illustrates the need for an
argument using exact global invariance.

# Boundary decoding from local messages

**PROPOSED auxiliary result for the entropy bound.** This is
a variant of the boundary flux lemma in
[OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1707-L1764).
We assume its modular flats, high precision theorem and
the intermediate constructions specified below, without
an independent verification of the preprint.

The variant permits the message at a point to depend on
the direction, and only a subset of the boundary words
needs to be decodable. The decoder must still distinguish
each retained word from **all** other words in the support.

## 1. Hypotheses

Use binary logs, Euclidean dimension d and the notation
of [CODES §1](CODES.md). Fix a finite terminal set
$S_0\subset\mathbb R^d$ and a finite arrangement of linear
hyperplanes. For each scale $N\to\infty$ take a tensor B
on these terminals using $O(N)$ register bits in total.
Group all indices at each point. Let $A=O(N)$ with
$$
 |\operatorname{supp}B|\le2^{A+o(N)},\qquad
 \mathcal D\subseteq\operatorname{supp}B,\qquad
 |\mathcal D|\ge2^{A-o(N)}.
$$
The entries on $\mathcal D$ have values $+1$ or $-1$.
Other nonzero coefficients can be arbitrary. For each
directional chamber and each point $x_j\in S_0$, a function
of the single local symbol there produces a message with
at most $2^{r_j(g)}$ possible values, where $r_j(g)\ge0$
is constant on that chamber. Require
$$
                         \sum_j r_j(g)=A .
$$
In each chamber, for every $z\in\mathcal D$ the tuple of
messages at z must be attained by no other element of
$\operatorname{supp}B$.

Suppose an approximant $B'$ has uniform bound M in the sense
of CODES §1. Use the high precision hypotheses of
[Lower bound at high precision](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1483-L1505)
at scale N. Thus $B-B'$ has maximum norm $2^{-\omega(N)}$,
or else for a fixed even integer $D\ge2$ it is the sum
of an entrywise $D^{\omega(N)}$-divisible integer array
and a small array of maximum norm $D^{-\omega(N)}$ whose
entries become integral on multiplication by $D^{h_N}$
with $\log(2+h_N)=o(N)$.

**Lemma.** Under these hypotheses,
$$
                 M\ge F-o(N),\qquad
 F=\int\sum_j r_j(g)\langle x_j,g\rangle\,d\sigma(g),               \tag{1}
$$
where $\sigma$ is the rotation invariant sphere measure
normalized by $\int\max_{v\in V}\langle v,g\rangle\,d\sigma(g)
=\Delta(V)$ for every finite nonempty V.

## 2. Repeating the boundary at a fixed number of poles

In this section the auxiliary preparation bounds are
[spectral bounds on fixed terminals](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1458-L1482),
as in the cited interpolation proof. In particular a common
selector on P costs at most $\Delta(P)$ per bit in that
comparison. The input hypothesis on $B'$ is stronger. Its
uniform bound M gives the required terminal bound $2M$ after
doubling the coordinates at every test spectral point, by
the Lipschitz argument in the preprint. No such uniform
bound on a general selector is assumed here.

We use the following parts of the pinned preprint.

* [Endpoint interpolation and copying on consistent inputs](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1768-L1908).
  For a fixed finite placement, $O(N)$ bits and arbitrarily
  small fixed $\epsilon>0$, these operations bound the cost up
  to $\epsilon N$ after subtracting independent auxiliary
  diagonals that are both supplied and returned. Their adjusted
  bound for the midpoint of two placements is the average of
  the bounds at those placements. Copying a label of r bits
  readable on P to additional points Q costs at most
  $(\Delta(P\cup Q)-\Delta(P))r$. Interpolation uses integral
  maps with at most $2^{O_\epsilon(N)}$ amplification of the
  entrywise maximum norm and copying has the same property on
  the complete map, including inconsistent inputs.
* [The remote-pole argument](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1910-L1999)
  uses these operations and uniform bounds to test a final
  product of diagonals by the high precision theorem. We give
  the cost and decoding details in this setting.

Refine the arrangement by the coordinate hyperplanes. Choose
a pole v for each chamber by summing a normal to each
hyperplane signed to pair positively with the directions
in the chamber. Their set V has support function
$h_V(g)=\max_{v\in V}\langle v,g\rangle$, with the indicated
v exposed uniquely on its chamber. Scale V so $h_V(g)$ is
strictly larger than $\max_j\|x_j\|$ on the unit sphere.

For large fixed H, duplicate each symbol j of B at all points
$x_j+Hv$ for $v\in V$. This is one copy of the coefficient for
each support word with its symbols repeated. At the placement
with every $x_j$ replaced by zero and every $Hv$ doubled,
the exact tensor is obtained locally from a common diagonal
indexing the entire support. Its bound is
$2H\Delta(V)\log|\operatorname{supp}B|$.
One pole supplies each coefficient. At the other placement
with each $Hv$ replaced by zero and every $x_j$ doubled,
duplicating the symbols locally in $B'$ costs at most $2M$.
Interpolate to the stated midpoints. The adjusted bound is
at most
$$
                  H\Delta(V) A+ M+\epsilon N+o(N).
$$
The large coefficients outside $\mathcal D$ do not multiply
the error. In each interpolation summand one uses either the
exact first preparation or the second preparation once.
The first has no error, and in the second the difference
is a fixed integral map of $B'-B$. This is exactly the
linear use of the approximate input in the preprint's
interpolation argument.

## 3. Sending different messages to different poles

For a point j and pole v, the message for v is readable on
$P_j=x_j+HV$ by a local table. Copy this message to
$(H+1)v$. Do this separately for all pairs. The increase
in adjusted bound, apart from an arbitrarily small fixed
multiple of N, is at most
$$
      \sum_{j,v} r_j(v)
              [\Delta(P_j\cup\{(H+1)v\})-\Delta(P_j)],
$$
where $r_j(v)$ means $r_j(g)$ in v's chamber. Every new
copy operation reads a function of the original symbol.
Its width increment has integrand
$$
  [H(\langle v,g\rangle-h_V(g))+\langle v-x_j,g\rangle]_+.
$$
As H increases this tends almost everywhere to zero off
v's chamber and to $h_V(g)-\langle x_j,g\rangle$ inside.
The integrands are uniformly bounded for the fixed set of
poles. Since all $r_j(v)$ are $O(N)$ with constants independent
of H, the displayed increase is at most
$$
          \Delta(V)A-F+o_{H\to\infty}(1)N.
$$

At each outer pole decode a word in $\mathcal D$ from its
messages, rejecting all other tuples. No word outside
$\mathcal D$ can mimic a retained one at even one pole, by
the uniqueness hypothesis. All poles therefore agree on the
ideal input. Multiply by the decoded sign at one pole and
erase the old symbols and messages. The result is exactly
a diagonal of dimension $|\mathcal D|$ on $(H+1)V$, together
with the returned auxiliary diagonals. The value of the outer
diagonal alone is
$$
                (H+1)\Delta(V) A+o(N).
$$
All new maps preserve the lattice, and have at most $2^{O(N)}$
maximum norm amplification because the number of bits is
$O(N)$ at fixed H and accuracy. The errors meet the high
precision hypotheses for the final product. The auxiliary
diagonals have the same values on the two sides of the
comparison, as in the remote-pole argument. Consequently
$M\ge F-O(\epsilon N)-o_{H\to\infty}(1)N-o(N)$, with the
interpolation and copying tolerances chosen after H. This
proves (1).

For the version with only a maximum norm error and no lattice
the same argument permits arbitrary unit-modulus coefficients
on $\mathcal D$, using their inverses in the decoder.

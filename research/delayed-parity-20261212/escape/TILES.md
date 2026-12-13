# Integer endpoints exclude bounded dictionaries of long parity words

**Prior results.** The automatic and primitive substitutive
consequences are covered by [rStation 16 v3](https://rstation.ai/problems/collatz/papers/16).
See [PRIOR](PRIOR.md) for [rStation 173](https://rstation.ai/problems/collatz/papers/173)
and related slope-translation and dictionary methods.

**PROPOSED written theorem.** Use the positive shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$. A word is any consecutive
string of the actual departure parities. We use the classical
rational S-adic Subspace Theorem and the classical S-unit
equation theorem. The conclusion is ineffective. No recent
preprint and no distribution assumption on the parities
is required. We give a separate proof from the single-period
and few-power results of [ENDPOINTS](../height/ENDPOINTS.md).

## 1. The obstruction

Fix integers $r\ge1$ and a constant $B\ge1$. There are constants
$L_0,J$ with the following property. Start at any positive
integer $x\le 2^{B L}$, with $L\ge L_0$. Suppose an actual parity
prefix is the concatenation of more than J words chosen from a
list of at most r distinct words, **each of length between L
and $B L$**. Then two of the states at the word boundaries
coincide, including the initial and final boundaries among
the possibilities.

The words can depend on x and L, and their order is completely
arbitrary. Even a two-word dictionary can be
repeated according to an arbitrary tape in this test. The bound
is uniform above the length threshold. It does not supply
a numerical J or identify any cycle reached. The condition is
about covering an entire prefix, including the initial boundary.

Consequently no fixed escaping orbit can have an automatic
parity sequence in any integer radix, a linearly recurrent
parity sequence, or a parity sequence obtained by coding a
fixed point of a growing primitive substitution. See §6.
These exclusions leave general tapes open.

The key estimate applies the Subspace Theorem to many shifted
copies of a **single** high-precision identity. All the shifts
are monomials in a fixed collection of S-units. One must first
eliminate exact rational-function dependencies. At the end it
is the support of a Laurent polynomial that becomes bounded
in one direction, forcing an endpoint to depend only on a
bounded suffix.

## 2. Tiling data and extraction

Assume the theorem fails. Take examples indexed by n with
both the lengths $L=L_n$ and the numbers of tiles tending
to infinity, and all boundary states distinct. The scale
hypothesis matters. For instance the two one-bit words
would cover any tape if bounded scales were included.

Pad the lists to r labels if needed by repeating an entry.
By diagonal extraction suppose the labels at each fixed
finite prefix are eventually a single fixed sequence
$a_0,a_1,\ldots$. Write $\ell_{n,a},q_{n,a}$ for the length
and number of ones for tile a. Its composed map is
$$
                 z\longmapsto
              (3^{q_{n,a}} z+C_{n,a})/2^{\ell_{n,a}},
         \qquad 0\le C_{n,a}\le3^{\ell_{n,a}} .
$$
This follows by composition, comparing with the all-odd word.
Put
$$
       u_{n,a}=2^{\ell_{n,a}}3^{-q_{n,a}},\qquad
       c_{n,a}=C_{n,a}3^{-q_{n,a}}.
$$
Use the finite places two and three and the real place,
collectively S. All u's are positive rational S-units. The c's
and the initial $x_n$ are rationals integral outside S, of
logarithmic heights $O_{r,B}(L)$ and with their numerators and
denominators bounded by $2^{O_{r,B}(L)}$. For multi-indices t
write $u_n^t$ for the associated monomial. Let $t_i$ be the
vector counting labels before tile i and $X_{n,i}$ the state
there, with $X_{n,0}=x_n$. For every fixed j, eventually
$$
         X_{n,j}
          =u_n^{-t_j}\left(x_n+
                        \sum_{i<j}u_n^{t_i}c_{n,a_i}\right).
                                                                    \tag{1}
$$

Extract limits of $\ell_{n,a}/L$. Extract also so that every
fixed finite rational linear relation among the sequences
$u_n^t b_n$, for $t\in\mathbb Z^r$ and b from the list
$1,x,c_1,\ldots,c_r$, holds eventually or fails eventually.
There are only countably many such tests, so this is ordinary
diagonal selection. We use equality of sequences to mean
eventual equality.

## 3. Removing all exact dependencies

Let $\Lambda\le\mathbb Z^r$ consist of exponents t for which
$u_n^t$ is eventually a fixed rational constant. This subgroup
is saturated, since all units are positive. Thus
$\Gamma=\mathbb Z^r/\Lambda$ is free abelian. Choose a basis
and lifts, identify $\Gamma$ with $\mathbb Z^k$, write
$\pi:\mathbb Z^r\to\Gamma$ for projection, and write
$U_n^m$ for the monomial using the chosen lifts. Thus
$u_n^t$ is a **fixed positive rational multiple** of
$U_n^{\pi t}$ eventually, for every fixed t. Define the
linear weight
$$
      w(m)=\lim_n L^{-1}v_2(U_n^m),\qquad
      w(\pi t)=\sum_a t_a\lim_n\ell_{n,a}/L .                     \tag{2}
$$
In particular the weight of a tile is in $[1,B]$, so $k\ge1$.

The monomials $U^m$ are linearly independent over $\mathbb Q$
as sequences. Indeed a nontrivial relation of minimal support
would eventually give a nondegenerate S-unit equation with
fixed coefficients, by the diagonal selection for all proper
subrelations. Dividing through by one term, the S-unit equation
theorem gives only finitely many possible tuples of ratios.
Pass to an infinite constant subsequence. Our diagonal selection
makes a ratio constant eventually, contrary to distinct exponents
in $\Gamma$. Here we use just the classical result that fixed
nonzero coefficients in a rational linear equation with
right side one give finitely many nondegenerate solutions in
a fixed finitely generated group of rational units.

Consequently the Laurent polynomial ring
$\mathcal R=\mathbb Q[Z_1^{\pm1},\ldots,Z_k^{\pm1}]$ embeds
in the ring of sequences by evaluation at $U_n$. Every nonzero
element is eventually nonzero by our extraction. Its fraction
field therefore acts by pointwise multiplication on sequences
modulo eventual equality. Select a maximal linearly independent
sublist $b_1,\dots,b_D$ of $1,x,c_1,\ldots,c_r$ over that field.
There is a common nonzero $P\in\mathcal R$ such that for
every label b of the original list
$$
                   P(U_n)b_n=\sum_{s=1}^D A_{b,s}(U_n)b_{n,s}
                        \quad\text{eventually},                  \tag{3}
$$
with fixed Laurent polynomials $A_{b,s}$. All the coordinates
$U_n^m b_{n,s}$ together are linearly independent as sequences
over the rationals. By the diagonal choice any fixed finite
vector of distinct such coordinates avoids every fixed proper
rational subspace eventually, with the threshold allowed to
depend on that subspace.

## 4. A uniform bound on cancellation

Use binary logs and normalized local absolute values
$|2|_2=1/2, |3|_3=1/3$. We prove that there is a constant C
depending only on the chosen list of independent b's and
the scale bounds such that for **every** fixed nonzero finite
linear combination
$$
                 F_n=\sum_{s,m} A_{s,m} U_n^m b_{n,s},
                            \qquad A_{s,m}\in\mathbb Q,
$$
one has
$$
        \limsup_n L^{-1}v_2(F_n)
              \le \min_{A_{s,m}\ne0}w(m)+C .                     \tag{4}
$$
Neither the number of terms nor their exponent spread occurs
in C. The estimate is for each fixed expression separately.

Choose H such that for every independent b and all large n,
$$
             \sum_{v\in S}\log |b_n|_v\le H L,\qquad
                              v_2(b_n)\le H L .
$$
Such H exists by the height bounds. We may take $C=H(1+D)$.
Pick $(s_0,m_0)$ attaining the minimum in (4), breaking ties
by any translation-invariant total order on $\mathbb Z^k$
refining w, for example w followed by lexicographic order.
Choose one label in case of a further tie.

Take all translates by $t\in[0,R)^k\cap\mathbb Z^k$ for a
large fixed integer R. Include as coordinates all
$U_n^m b_{n,s}$ for $1\le s\le D$ and all m in a box containing
all required translated exponents, of side $R+O_F(1)$.
At the real place and at three use the coordinate forms.
At two replace the $R^k$ forms at $(s_0,m_0+t)$ by
$$
                             U_n^t F_n .
$$
These are fixed rational linear forms in the coordinates.
They still give a basis. On the replaced columns their matrix
is triangular with nonzero diagonal by the choice of $m_0$.
Indeed every other exponent in the same label in such a
form is strictly larger than $m_0+t$ in the chosen order.

If (4) failed by some fixed $\epsilon>0$ on a subsequence,
the saving in the binary log product at two **per replaced
column** would be at least
$$
        v_2(F_n)-v_2(U_n^{m_0})-v_2(b_{n,s_0})
                         \ge (D H+\epsilon/2)L
$$
eventually there. The original product over all three places
has log at most $D(R+O_F(1))^k H L$ because the monomials
are S-units. Choosing R sufficiently large gives a log product
at most $-\epsilon R^k L/4$. This contradicts the rational
S-adic Subspace Theorem. In detail, the vector is integral
outside S and clearing the common denominators by S-units
preserves this product, with integral height $2^{O_{R,F}(L)}$.
Primitive reduction can only decrease the product. Exponential
saving would force containment in a finite union of fixed
proper rational subspaces, impossible by §3. Bounded primitive
heights reduce to finitely many lines, and dimension one to
the product formula, as in [REALIZATION §2](../gates/REALIZATION.md).
This proves (4).

## 5. The endpoint depends on a bounded suffix

Let $w_P$ be the least weight in P. For each fixed j multiply
(1) by $P(U_n)$ and use (3) to expand the right side as a
Laurent expression in the independent b's. This gives
$$
 \begin{split}
  P(U_n)X_{n,j}
   =\sum_{s=1}^D b_{n,s}\left(
       u_n^{-t_j} A_{x,s}(U_n)
           +\sum_{i<j} u_n^{t_i-t_j} A_{c_{a_i},s}(U_n)
                                     \right).                    \tag{5}
 \end{split}
$$
Each u-monomial is a fixed rational multiple of its projected
U-monomial, separately for each fixed j. The left side is
eventually nonzero. Its normalized binary order has lower
limit at least $w_P$ by integrality of $X_{n,j}$ and the
ultrametric inequality. By (4), **after collecting equal
terms** no nonzero coefficient in (5) can have weight below
$w_P-C$.

Now project the formal expression on the right onto the
monomials of weight at least $w_P-C$, deleting all others.
By the preceding paragraph this operation leaves its value
unchanged eventually. Let V be the greatest weight in any of
the fixed polynomials in (3), and choose an integer
$K>V-w_P+C+1$. For $j\ge K$ the initial term is deleted
because $w(-\pi t_j)\le-j$. Every term with $i<j-K$
is deleted because
$$
                       w(\pi(t_i-t_j))\le -(j-i).
$$
Thus for each fixed $j\ge K$ the projected expression uses
only the last K labels of that prefix. In particular the
fixed rational factors in projecting the u-monomials depend
only on counts **in that suffix**, since the exponents there
are $t_i-t_j$. The formal projected expression depends on
no earlier labels.

Choose two fixed distinct indices $j,j'\ge K$ with the same
K-label suffix by finiteness of the alphabet. For both indices,
(5) agrees eventually with the same projected expression.
Cancelling $P(U_n)$ gives $X_{n,j}=X_{n,j'}$ for all large n.
This contradicts the distinct boundary states and proves §1.
No estimate uniform in the choice of a polynomial in (4)
at a given n is used.

## 6. Three applications to the whole parity tape

Each of the following mechanisms would give tilings at unbounded
scales for a fixed initial integer. They therefore cannot occur
on an escape.

* **Automatic tapes.** Suppose a fixed deterministic finite
  automaton reads the index in radix $k\ge2$ from the most
  significant digit and supplies the parity. In aligned blocks
  of length $k^n$ starting at multiples of $k^n$, the outputs
  depend only on the state after the common high prefix.
  Allow one more type for the initial block starting at zero.
  This gives a bounded dictionary with equal lengths.
* **Primitive substitutions.** Suppose a fixed point of a
  nonerasing primitive substitution is coded letter by letter
  to give the parities, and the lengths under iteration grow.
  Use as tiles the images of individual letters after n iterations
  and coding. Their lengths are comparable. Indeed a fixed power
  of the substitution sends each letter to a word containing
  every letter. Applying this power first shows that the new
  minimum after that many more iterations is at least the old
  maximum, and the new maximum at most a fixed multiple of
  the old maximum.
* **Linear recurrence.** Suppose there is an integer $D\ge2$
  such that each block of length m occurring in the tape occurs
  in every block of length Dm, for all m. If eventually periodic,
  use long repeated periods from the start of the periodic part.
  Otherwise all occurrences of a prefix of length m have
  successive spacings at most Dm and at least $m/D$.
  Indeed a smaller spacing l makes this prefix l-periodic,
  so every l-word occurs inside an l-periodic string by the
  recurrence assumption. This gives at most l such words,
  forcing eventual periodicity by the elementary complexity
  bound. For that bound, the numbers of words of successive
  lengths starting at length zero increase weakly from one.
  If they ever agree then each word at the smaller length has
  a unique successor letter and the tape is eventually periodic.
  For the tiling, cut at all starts of the chosen m-prefix.
  Each resulting tile together with the next prefix has length
  at most $(D+1)m$ and occurs inside the initial $D(D+1)m$
  letters. Its first prefix start there determines the tile by
  taking the next prefix start. The spacing lower bound therefore
  gives only boundedly many types, as required.

The automatic and substitution cases also apply if the described
structure begins only after a fixed initial portion. For each
application, repetition of an actual state forces eventual
periodicity by determinism. None of the arguments distinguishes
the known cycle from a possible extra cycle.

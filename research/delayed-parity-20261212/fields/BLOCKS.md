# All joint limits of the marked odd orbit

**PROPOSED written theorem.** Use [RATIONAL](RATIONAL.md)
with N positive odd states, repetitions allowed,
$\log_2 x_0\le CN$, any prescribed prime $q\to\infty$
and a uniform multiplicative character $\chi$ modulo q.
Take $N\to\infty$ at any rate. Record the two sequences
$$
          a_i=v_2(3x_i+1),\qquad z_i=\chi(x_i).
$$
View the orbit from a uniform date in $[0,N)$, keeping
the whole future. Write $\mu_{N,\chi}$ for this empirical
probability measure on pairs of one-sided sequences, and
$\nu_N$ for its first marginal. One can pad past the
available steps by ones. For fixed-length tests the
boundary convention costs $O(1/N)$ with a constant
depending on length.

Let B be product Haar probability on the circle sequence.
With the same random multiplicative character $\psi$ of
signed rationals as in RATIONAL, for each rational odd
cycle c let

* $\sigma_c$ be the uniform law on the phases of its
  periodic sequence of exponents a,
* $\tau_c(\psi)$ be the joint law recording also $\psi(v)$
  at the corresponding rational phase v at every date.

Use weak convergence of probability measures, giving the
positive integer alphabet the discrete topology and taking
marks in the unit circle together with zero. On some
subsequence the random empirical measure converges in law
to
$$
  \boxed{\displaystyle
      \left(\nu-\sum_c p_c\sigma_c\right)\otimes B
                             +\sum_c p_c\tau_c(\psi) .}           \tag{1}
$$
Here $\nu$ is any subsequential limit of $\nu_N$, stationary
with finite mean first exponent. Pass to a further subsequence
to take $p_c$ as the limiting fraction of indices at residues
of c. Necessarily
$$
                       p_c\ge0,\qquad \sum_c p_c\sigma_c\le\nu .   \tag{2}
$$
Conversely, for every such $\nu$ and any compatible weights
(2), (1) is attained by changing **simple ordinary** paths,
with some fixed C and a choice of growing primes. Thus even
a truly periodic exponent law can carry any proportion from
zero to one of independent Haar marks. A fixed starting
integer is a separate restriction.

In particular **one moment suffices to test all finite blocks**.
The following three conditions are equivalent along any
specified sequence of paths and primes.
$$
 \begin{split}
 &\mathbb E_\chi\left|N^{-1}\sum_{i<N}\chi(x_i)\right|^2\to0,\\
 &\rho=\max_{y\bmod q} N^{-1}\#\{i<N:x_i\equiv y\pmod q\}\to0,\\
 &\mu_{N,\chi}-\nu_N\otimes B\to0
          \quad\text{weakly in probability}.                    \tag{3}
 \end{split}
$$
Even arbitrary bounded deterministic weights on the dates
work in every nonconstant monomial test under these conditions.
The inputs are RATIONAL §§1–3 and polynomial root counting.

## 1. One block away from the occupied residues

Let $e_0,\ldots,e_h$ be integers with
$D=\sum|e_j|>0$ and take $|b_i|\le1$, fixed before the
character but allowed to depend on q. Restrict to an
arbitrary such set I of starts $i<N-h$, and set
$$
    \rho_I=\max_{y\bmod q}
            N^{-1}\#\{i\in I:x_i\equiv y\pmod q\}.
$$
For any integer $0\le H\le(\log_2 q)/16$,
$$
  \left\|\frac1N\sum_{i\in I} b_i\prod_{j=0}^h z_{i+j}^{e_j}
            \right\|_{L^2(\chi)}
       \le \frac{(C+2)h}{1+H}+\sqrt{2^H D\rho_I}.                \tag{4}
$$
As in [MODULUS](MODULUS.md), nonzero powers at zero
are zero and a zero power is one. Indeed the total
clock of the h steps exceeds H at a fraction at most
the first term by summing over starting positions.
There are at most $2^H$ words on the remaining starts,
by counting compositions of integers through H. For
each word the product of the indicated powers of
states is a nonconstant rational function of $x_i$
**over the prime field**. The affine factors have
distinct rational roots by the strictly increasing
offset formula of STEINHAUS §2. The roots remain
distinct modulo q since their numerators and denominators
are at most $2^{3H}$ in absolute value by the affine
formula. The slopes are units when $q>3$. Thus a given
nonzero value comes from at most D starting residues
per word, by clearing denominators. Its mass is at most
$2^H D\rho_I$. Orthogonality of characters over the
nonzero values proves (4).

Take I to be all the tested indices. By (5) of RATIONAL
the fraction in the zero residue is $o(1)$.
Orthogonality then gives the equivalence of the first
two conditions of (3). Under the second condition use
(4) with H large and fixed, then let H tend to infinity.
This proves vanishing in probability for all the
nonconstant monomial tests, including weights describing
any finite exponent pattern. The finitely many shifts
of the zero residue cost $o(1)$ for fixed-length tests.
The third condition implies the first by testing the
first mark and using boundedness.

## 2. Identification of the limits

The deterministic marginal $\nu_N$ is tight, because
each exponent coordinate has mean bounded by $C+3$
using the clock sum and padding. For example restrict
the jth coordinate to a finite set with exceptional
probability at most $\epsilon 2^{-j-1}$ and use the compact
product. Each limiting law $\nu$ is stationary by the
single end-term error on shifting and has bounded mean
first coordinate by truncation. The joint laws with
circle and zero marks are tight as well, uniformly
over the character. Thus the finite cylinder tests in
§1 suffice for weak convergence, completing (3).

Take a subsequence with these marginal and phase limits
as in RATIONAL §2. For any fixed c, all but $o(N)$
occurrences at each of its phase residues have the
correct next exponents and the consecutive phase residues
of the cycle, for any fixed number of future steps.
Indeed the one-step exception is $o(N)$ by RATIONAL §1
with $K=\lfloor(\log_2 q)/16\rfloor$, and we may sum
over a fixed number of translates of those exceptions.
Phases within c have equal limiting frequencies by the
same argument. For finitely many cycles the occupied
residues are disjoint for large q. This proves (2) by
testing finite exponent patterns and increasing the list.

Keep first the finite set $\mathcal V_K$ of all rational
phases with total clock per lap at most K. On those
residues the limiting marked law is exactly the indicated
sum of $p_c\tau_c(\psi)$ over these cycles. Indeed the
joint convergence of the character values on these fixed
rational phases was proved in RATIONAL §2. For all other
starts use (4) with
$\rho_I\le 1/N+(C+2)/K$ by RATIONAL §1. With H fixed
first let N and q tend to infinity, then K tend to
infinity, and finally H tend to infinity. This proves
that the only remaining contributions to nonconstant
mark monomials vanish. The unmarked marginal is known,
so the remaining measure is exactly the product term
in (1). These arguments apply jointly to every finite
list of monomials and exponent events by using the
same finite phases. Tightness and trigonometric
approximation now give (1).

## 3. Realization of every compatible law

Use stages $k\to\infty$ and retain a growing finite list
of cycles with their exact weights $p_c$. The remainder
of $\nu$ after removing their contributions is a
nonnegative stationary measure of mass at most one
and first-coordinate first moment bounded uniformly.
Represent it, to error tending to zero in finite
cylinders, by finitely many other periodic words
with **all their least periods going to infinity**.

Here are details. Use the length-k marginal of the
remaining measure to give weights to length-k words.
Replace all words with an exponent above a sufficiently
large cutoff by the word of k ones, keeping their total
mass below $1/k$ before replacement. This does not
increase the mean. If each word were repeated cyclically
with uniform phase, the error on an l-letter event
would be at most $(l-1)/k+1/k$ for $l\le k$ by
stationarity and the boundary positions. For each of
these finitely many words take many copies, followed
by one exponent larger than every entry in the word.
The new periodic word is primitive since the marker
occurs once. Take enough copies that its least period
exceeds k and all listed periods, the marker contributes
at most $1/k$ to its mean exponent and the change in
each fixed cylinder tends to zero. Every resulting
word has a rational odd cycle by RATIONAL (4).

Apply the construction of RATIONAL §3 to this finite
weighted list, choosing q large enough to keep all
its phases and the first k fixed cycles distinct except
for actual coincidences. Choose the integer scale large
enough for the exponent cost of bridges and rounding,
the frequency changes from boundaries of the blocks,
and the changes at the ends of the path to tend to zero.
The procedure gives distinct ordinary states and a
uniform $O(N)$ log height at the start because the means
are bounded. It gives limiting exponent law $\nu$ and
exactly the prescribed limiting residue masses at each
fixed cycle. The direct implication already proved now
gives (1).

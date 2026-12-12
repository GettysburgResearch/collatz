# Repeated real suffix values and separate limits of the parity series

**REFUTED** for the all-distinct assertion of López and Stoll, Lemma 24,
and for two auxiliary implications about the real series, all in
[arXiv:2101.12747v1](https://arxiv.org/pdf/2101.12747v1) (29 January 2021).
**OPEN** here for their Theorem 1. The example gives no divergent ordinary
trajectory and makes no claim of rationality or irrationality for its 2-adic
sum. The [Lean file](Symbolic63Series.lean) checks the arithmetic,
aperiodicity and convergence estimates using only Std. The real and 2-adic
interpretations of those integer estimates below are written mathematics.

## Which sequence is at issue?

In the normalization of the paper, put $T_0(x)=x/2$ and
$T_1(x)=(3x+1)/2$. The actual map $T$ selects the branch by parity. On
$\mathbb Q_{\rm odd}$, rationals with odd reduced denominator, parity is
well-defined. The prescribed maps $T_{v_i}$ can instead follow **any**
binary word. Write $S$ for the left shift, with the least significant
digit first. For positions $d_0<d_1<\cdots$ of ones the two sums are

$$
\Phi(v)=-\sum_{j\ge0}\frac{2^{d_j}}{3^{j+1}}\quad\text{in }\mathbb Z_2,
\qquad
\Phi_{\mathbb R}(v)=-\sum_{j\ge0}\frac{2^{d_j}}{3^{j+1}}\quad
\text{in }\mathbb R\text{ when convergent}.
$$

[Pages 3–4, Schemes 1 and 2](https://arxiv.org/pdf/2101.12747v1#page=3)
distinguish the actual 2-adic trajectory of $\Phi(v)$ from the real
pseudo trajectory starting at $\Phi_{\mathbb R}(v)$ and using the given
branches. The latter is also the sequence of real suffix sums.
[Page 28, Lemma 24](https://arxiv.org/pdf/2101.12747v1#page=28) assumes an
aperiodic word and existence of $\zeta=\Phi_{\mathbb R}(v)$. It asserts
“The elements of trajectory $\mathcal T(\zeta)$ are all different from
each other”. The proof explicitly compares the values obtained from
two nonempty prefixes. There is no additional density or rationality
hypothesis in the statement. The proof uses the identification of the
two trajectories when the real limit belongs to $\mathbb Q_{\rm odd}$.
The next example has that property, satisfies the stronger lower-density
condition of Lemmas 23 and 26, and separates the trajectories.

## The word and its uniform estimates

Start at $r_0=5$. Use the first eight bits $11011000$. From index 8 on,
choose $v_i=1$ if $r_i<2$, and $v_i=0$ otherwise. Throughout put

$$
r_{i+1}=\frac{3^{v_i}r_i-v_i}{2}.
$$

Thus the proposed real values $-r_i$ follow the prescribed affine maps.
The initial magnitudes are

$$
5,\ 7,\ 10,\ 5,\ 7,\ 10,\ 5,\ 5/2,\ 5/4.
$$

For $i\ge8$ the interval $[1,5/2)$ is invariant. Each zero gives a next
magnitude below $5/4$, followed under three one-steps by magnitudes below
$11/8$, $25/16$, and $59/32$. All four numbers are below 2, so at least
four ones separate consecutive zeros in this tail. If $h(i,\ell)$ counts
ones in the $\ell$ digits starting at $i$, discarding the first eight of
those digits suffices to get a uniform bound. With
$q=\lfloor\max(\ell-8,0)/5\rfloor$,

$$
h(i,\ell)\ge4q,\qquad
\frac{2^\ell}{3^{h(i,\ell)}}\le 4096\,2^{-q}.
$$

Indeed $\ell\le5q+12$ and $3^4\ge2^6$. The lower asymptotic density in
every suffix is at least $4/5>\log 2/\log 3$, since $3^4>2^5$.
No existence of an ordinary density limit is used.

Let $P_i=2^i r_i$. These are positive integers. Define $C(i,0)=0$ and

$$
C(i,\ell+1)=3^{v_{i+\ell}}C(i,\ell)+2^\ell v_{i+\ell}.
$$

The rational partial sum for these digits is $-C(i,\ell)/3^{h(i,\ell)}$.
Iteration gives the integer identity

$$
P_{i+\ell}+2^iC(i,\ell)=3^{h(i,\ell)}P_i.
$$

Consequently the partial sum exceeds $-r_i$ by exactly
$r_{i+\ell}2^\ell/3^{h(i,\ell)}$. For $k\ge0$ and $\ell\ge5(k+16)$
we have $q\ge k+14$ and $r_{i+\ell}<5/2$. The error is strictly less
than $2^{-k}$. This proves $\Phi_{\mathbb R}(S^iv)=-r_i$ for every $i$,
including the repeated value $-5$ at the two nonempty prefix lengths
3 and 6.

For $i\ge7$, $P_i\equiv64\pmod{128}$. Indeed $P_7=320$ and the
recurrence multiplies by an odd number and subtracts a multiple of 128
thereafter. Thus the reduced denominator of $r_i$ is exactly $2^{i-6}$.
All real values from index 7 on are distinct. Equal infinite suffixes
would have equal real sums. Hence the word is **not ultimately periodic**.
Lean proves this directly using the integer error bounds at a finite
length depending on the two putative starting indices.

## Three consequences and the remaining gap

1. The real sequence repeats at indices 3 and 6. This refutes the
   all-distinct assertion of Lemma 24. Its infinite-set conclusion still
   holds. In general eventual injectivity suffices. A repeat forces the
   initial value to be rational by the distinct affine slopes. If parity
   agrees forever, a repeat forces eventual periodicity of the word.
   Otherwise the first disagreement introduces an even denominator,
   whose power of 2 then grows at every step. A rational starting with
   even denominator already has that growth. See
   [the corrected statement](../arithmetic/REAL_FIBERS.md) and
   [its Lean treatment](../arithmetic/Corrected.lean).
2. The bounded, pairwise distinct tail has an accumulation point, although
   $\Phi_{\mathbb R}(v)=-5\in\mathbb Q_{\rm odd}$. This refutes the
   unqualified inference from real accumulation to exclusion from
   $\mathbb Q_{\rm odd}$ in the [page 29 proof](https://arxiv.org/pdf/2101.12747v1#page=29).
   It is consistent with the accumulation conclusion of Lemma 26.
   The genuine map cycles from $-5$ through $-7,-10$ and back. At
   index 6 the word prescribes branch 0 at the odd value $-5$.
   An accumulation argument for the genuine rational orbit cannot be
   applied to this prescribed real sequence.
3. The shifted word $S^7v$ has real sum $-5/2$ and is still aperiodic
   with the same density and error bounds. This refutes the exclusion
   of rational real limits with even denominator immediately after
   [equation (16), page 8](https://arxiv.org/pdf/2101.12747v1#page=8).
   The finite-prefix residues themselves are compatible, as they should
   be. For the unshifted word the integer identity at $i=0$ gives
   $5\cdot3^{h(0,\ell)}-C(0,\ell)=P_\ell\equiv64\pmod{128}$
   for every $\ell\ge7$. Since $3^{h(0,\ell)}$ is odd, the 2-adic sum
   agrees with $-5$ modulo 64 but differs modulo 128.

Theorem 1 on page 6 starts with a **genuine divergent rational 2-adic
trajectory**. We have no such example. In particular, the inference from
$\Phi_{\mathbb R}(v)\notin\mathbb Q_{\rm odd}$ to
$\Phi(v)\notin\mathbb Q_{\rm odd}$ for the indicated aperiodic words is
not established by compatibility of the finite residues. These examples
do not decide that implication. For a positive escaping trajectory
one would have to rule out that its prescribed word simultaneously
gives a positive integer at 2 and a negative real limit at infinity.
The two evaluations are distinct by sign whenever the latter exists.

## Replaying the certificates

Run `lean -DwarningAsError=true Symbolic63Series.lean` with Lean 4.36.0.
The statements `density`, `multiplier`, `expansion`, `real_rate`,
`distinct`, `aperiodic`, `repeated`, `disagreement` and `compatibility`
give the corresponding integer assertions. The file has no dependency
on a formal real or 2-adic number library.

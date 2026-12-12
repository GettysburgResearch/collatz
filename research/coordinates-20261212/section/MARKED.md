# Retaining the erasure count in fine-scale ternary mixing

**PROPOSED written proof.** The only non-elementary input in this
note is the nonnegative renewal estimate in [Tao, *Almost all orbits
of the Collatz map attain almost bounded values*, Proposition 7.3,
equation (7.10)](https://arxiv.org/pdf/1909.03562). We use the
estimate for white points itself. A bound on an unconditional
Fourier coefficient would not suffice.

The point is to keep both the division clock and a different additive
integer statistic when testing the **exact ordinary endpoint**. It is
important here that the elementary random choice used in Tao's
argument interchanges gaps 1 and 2. It leaves both marks unchanged.
The argument adapts the Plancherel reduction in §6 of that paper.
It needs one extra trit. It does not need a proportional extra
observation horizon or the pressure conjectures in other packets.

## 1. The marked law

Use independent gaps $G_i$ with $\Pr(G_i=g)=2^{-g}$, and write
$$
 S_i=\sum_{j\le i}G_j,\qquad D_i=\sum_{j\le i}\lfloor(G_j-1)/2\rfloor,
 \qquad Z_i=\sum_{j=1}^i 3^{j-1}2^{-S_j}.
$$
All trit reductions invert the power of two in the denominator.
For $q\ge2$, set $l=\lfloor q/2\rfloor$. In the joint law of
$$
                  (S_q,D_q,Z_q\bmod 3^{q+1}),                        \tag{1}
$$
one may keep the first l trits of $Z_q$ and replace **all** remaining
trits by fresh independent uniform trits at a cost $O_A(q^{-A})$ in
total variation, for every fixed $A>0$.

The same argument works for any fixed finite list of bounded
integer-valued functions of a gap summed over the word, and for
integer functions of at most linear growth. One just increases
the polynomial cost of retaining all the marks. We give the details
for the indicated pair.

## 2. Primitive coefficients in the presence of the marks

Fix $h\ge1$ and a primitive additive character $\chi$ modulo $3^h$.
Let $n=h$ or $h-1$. Then
$$
 \sup_{|v|\le1}\left|\mathbb E\chi(Z_n)v(S_n,D_n)\right|
                                                \ll_A h^{-A}.        \tag{2}
$$
Use h gaps, omitting the last one from the expression if $n=h-1$.
Pair consecutive gaps from the outside as in Tao §7.1. Condition
on the pair sums $b_j=G_{2j-1}+G_{2j}$ and reveal all pairs except
those with sum three. Reveal any unpaired singleton and any pair
intersecting the omitted last position in full. The unrevealed
pairs are independent and uniform on $(1,2),(2,1)$. Their choice
does not change either mark. Writing $s_j=b_1+\cdots+b_j$, their
two contributions to $Z_n$ are
$$
                3^{2j-2}2^{-s_j}\cdot 5,
                \qquad 3^{2j-2}2^{-s_j}\cdot 7.
$$
All other pair contributions are fixed by the conditioning.
Consequently at each white point in Tao's notation the modulus
pays a factor at most $\exp(-\epsilon^3)$ by his Lemma 7.2.
Omitting the last gap loses at most one such factor, so the bound
is at most $\exp(\epsilon^3)$ times the expectation in his (7.10).
This gives (2), uniformly even for complex v. If $n>h$ the same
bound holds since terms after h vanish modulo $3^h$ and one may
first fix their gaps, which add constants to the marks.

## 3. Plancherel with a short initial segment

For each $l<h\le q+1$ we compare level h with the uniform lift
of level $h-1$. Discard all $S_q>4q$ at exponentially small cost
when taking the final sum over marks. For the estimate of each
remaining mark we use the original law. Fix an arbitrarily large
power B for exceptional probabilities.

Put $r=\lfloor h\log_2 3\rfloor$ and stop at the first k with
$S_k\ge r$. Except on a set of probability $O_B(h^{-B})$ we have
$$
      k\le .9h,\quad r\le S_k\le r+C_B\log h,\quad Z_k\le h^{C_B}.
$$
For the first inequality use the exponential tail for a sum of
geometric variables (for large h, $q\ge h-1$). For the second use
a union bound on the largest gap. For the third, $Z_k$ is at most
the infinite sum, which has a finite moment of any order
$0<\delta<1$: use subadditivity and
$3^\delta/(2^{1+\delta}-1)<1$. The latter strict inequality also
follows by strict concavity applied to $3\cdot2^{-G}$ of mean one.
All restrictions can be made using only the stopped prefix.

Fix $k,S_k=s,D_k=d$ in this good set. The subprobability P of
$Z_k$ modulo $3^h$ in this cell satisfies
$$
                  \max_z P(z)\le h^{O_B(1)}3^{-h}.                   \tag{3}
$$
Indeed the integers $2^s Z_k$ are distinct for different prefixes
of this length and total. Their 2-adic valuations after removing
successive last terms recover all the exponents, because the
coefficients $3^{i-1}$ are odd and the binary exponents strictly
decrease. These integers are between zero and $h^{O_B(1)}3^h$.
Each word has probability $2^{-s}\le 2\cdot3^{-h}$, proving (3).

For prescribed total marks the subprobability at level h is the
convolution of P with the law of $3^k2^{-s}Z_{q-k}$ restricted
to the required residual marks. This is exact by independence.
At every primitive frequency of level h the second factor has
Fourier modulus $O_A(h^{-A})$ by (2) at conductor $h-k\ge .1h$,
since $q-k\ge h-k-1$. Subtract the lift of the same cell from
level $h-1$. The remaining Fourier coefficients are precisely
those of primitive frequencies. With unnormalized Fourier sums,
Cauchy–Schwarz and Plancherel bound its counting $\ell^1$ norm by
$$
  O_A(h^{-A})\left(3^h\sum_z P(z)^2\right)^{1/2}
                    \le O_A(h^{-A}) h^{O_B(1)}.
$$
There are polynomially many good cells, total marks in the
retained range, and levels h. The discarded submeasure costs at
most twice its mass at each level, summing over marks before taking
this bound. Choose B first and then the Fourier power A as large
as necessary. Uniform lifting is an isometry in counting $\ell^1$.
Telescoping over h proves the assertion in §1.

## 4. From the marked law to ordinary odd inputs

Let x be uniform on any N consecutive nonnegative integers,
$m=\log_2 N$, $q=\lfloor \delta m\rfloor$
for fixed $0<\delta\le 1/8$. From the odd start $2x+1$
take q complete odd gaps in chronological order, and write Y for
the exact terminal odd integer. Let S and D be the total gap
and erasure counts. For every fixed A the law of
$$
                        (S,D,Y,x\bmod 3)                              \tag{4}
$$
is within $O_A(m^{-A})$ in total variation of the following
experiment.

1. Draw independent gaps as in (1), in **reverse** chronological
   order. Keep their two marks and the first l trits of $Z_q$.
   Complete the trits uniformly through depth $q+1$, obtaining z.
2. Given $S=s$, choose an odd Y congruent to z modulo $3^q$
   uniformly in the real interval
   $[3^q2^{-s}n_0,3^q2^{-s}(n_0+2N))$, where $n_0$ is the first
   odd source. For $s>m/2$ choose an arbitrary default output.
3. For $s\le m/2$ recover the residue of the represented input
   $2x+1$ modulo three as
   $2^s(Y-z)/3^q\bmod 3$, then solve for x.

In particular in the model x modulo three is uniform independent
of $(S,D,Y)$ (use a uniform residue also on default). The exact
division in step 3 explains why one extra trit is kept.

To justify the model, first omit $s>m/2$, exponentially rare for
the iid law and for the actual inputs. For the latter, reading
$\lfloor m/2\rfloor$ free bits after the initial one already
decides this event, and the complete binary periods fit by the
argument in [CLOCK §2](CLOCK.md#2-the-physical-clocks). A word of
total $s\le m/2$ has actual probability $2^{-s}+O(1/N)$, with
relative error $O(N^{-1/2})$. Given that word, the formula for Y is
$$
                       Y=3^q2^{-s}(2x+1)+Z_q.
$$
The permitted outputs are exactly the odd integers in its trit
class in the displayed real interval translated by $Z_q$.
Indeed the inputs form one index residue class modulo $2^s$ and
successive outputs differ by $2\cdot3^q$. Removing the translation
changes at most a bounded number of terms since
$0\le Z_q\le (3/2)^q$. The interval contains $N2^{-s}+O(1)$
permitted outputs. For the input residue use the exact formula
with the original trits. This comparison is made on the full set
of integer odd outputs of the approximate interval, which are
positive. These errors cost $O(N^{-1/2})$ in total variation.
One can now replace the trits by §1 and apply the same random
kernel. This proves the assertion about (4).

## 5. A clock that no prediction from the endpoint can remove

In the experiment the last $q-l$ gaps in outermost-first order
do not affect the retained trits. Group those gaps into disjoint
pairs. Reveal every pair except for the order and split of those
whose sum is four. With exponentially high probability there are
at least $c m$ such pairs, since each succeeds independently with
probability $3/16$. Their possibilities $(1,3),(2,2),(3,1)$ are
equiprobable. Each contributes either **one** or **zero** erasures.
Conditional on all the other information, including S, Y and the
input residue, D is an integer shift of a binomial variable of
parameter $2/3$ on this many trials. This statement is about a
mixture over the extra revealed variables. It does not assert
uniformly good conditional probabilities at rare endpoints.

For any complex function $|v|\le1$ of $(S,Y,x\bmod3)$ and any
real $\theta$, actual inputs therefore satisfy
$$
 \left|\mathbb E[v\exp(2\pi i\theta D)]\right|
       \le C\exp(-c m\|\theta\|^2)+O_A(m^{-A}),                     \tag{5}
$$
where the norm denotes distance to the nearest integer. In
particular an arbitrary integer prediction from that observation
hits D with probability $O(m^{-1/2})$. One may use any subsequent
ordinary trajectory data in v, since the entire future after the
observed epoch is a function of Y. The proof uses no regularity
conjecture for a stationary joint density.

## 6. Formal scope

[Gaps.lean](Gaps.lean) checks the ordinary slicing used in §4.
The theorem `gaps_lattice` uses a chronological list of positive
gaps. It supplies a single least residue for the input index
modulo $2^S$ and a simultaneous progression for the output index
with step $3^q$. The characterization is an equivalence, in the
same nonnegative integer parameter for both progressions.
Theorem `gaps_steps` checks the section endpoint and erasure
counter, and `gap_exists` supplies an odd successor at every input.
The analytic estimates here are written arguments. For replay on
Lean 4.36.0 with Mathlib, put the local folder on LEAN_PATH and
compile Section.lean and Budget.lean to their same-stem .olean
files before checking Gaps.lean.

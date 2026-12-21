# One ordinary first descent for a batch of exact trajectory checks

**Proposed theorem, 21 December 2026.** Use the positive shortcut $T(2v)=v$, $T(2v+1)=3v+2$. Let $Q_t(x)$ count odd departures at dates $0,\ldots,t-1$, let $\ell$ be binary length, and write
$$
             G(X)=[T^j X<X\text{ for some }1\le j\le\ell(X)] .
$$

Given a list of tuples $(x_i,t_i,q_i,y_i)$, with positive binary inputs and proposed states, unary times and binary proposed counts, there is a **deterministic logspace many-one** construction of one positive integer X with
$$
       \boxed{G(X)=1\quad\Longleftrightarrow\quad
              \text{for every i, } (Q_{t_i}(x_i),T^{t_i}x_i)=(q_i,y_i).}
$$
It has the following promise for $n=\ell(X)$.

* On a true conjunction, the first strict drop occurs at $n-1$ with ratio strictly between $.5$ and $.96$.
* On a false conjunction there is no drop through n and $T^n X>2^{n/8}X$.

There is no advice, randomness or change to T. Only the specified pairs are needed. The encoder does not run the trajectories. In particular exact **verification** admits a single query even for states reached during arbitrary growth. The claims concern conjunctions. They do not compute the unknown states or take an arbitrary disjunction of witnesses.

[PR 248, Records][rec] tests one proposed pair with several nonadaptive ordinary questions. [PR 248, Sums][sums] introduces the unrestricted sum used here and gives one ordinary question for it. We use the last-odd perturbation from Records to impose a deadline on sums. The separation argument below **packs** all the resulting membership tests together. We also give a direct realization with the promised size gap. Neither the erasure estimates in the analytic part of this branch nor a branching-program simulation enters.

## 1. Separating consecutive sums

Let $A(q,C)$ mean that for some strictly increasing nonnegative positions
$$
                      C=\sum_{j=1}^q 3^{q-j}2^{a_j}.
$$
Use $A(0,C)=[C=0]$. For $q>0$ necessary conditions are $C>0$, $3\nmid C$ and $q\le\ell(C)$, by the last term modulo three and $C\ge3^{q-1}$. The least position is forced by the two-adic valuation. Removing the least term and continuing gives uniqueness.

For a nonempty list of sums passing those checks, let $Q=\sum_i q_i$, $h=\max_i\ell(C_i)$,
$$
      D=h+(Q+1)(2Q+1),\qquad
      C_*=\sum_{i=0}^{s-1}2^{iD}3^{\sum_{j>i}q_j} C_i .
$$
Then
$$
                     A(Q,C_*)=\bigwedge_i A(q_i,C_i).             \tag{1}
$$
One direction follows by shifting each list of positions by $iD$, since every individual position is below h.

Conversely suppose we have a representation of $C_*$. Consider the first block $L=3^{Q-q_0}C_0$. Among the $Q+1$ intervals of length $2Q+1$ partitioning the integer positions from h through $D-1$, one contains no position in the representation. Let a be its left end. The total of all terms at positions strictly below a is less than
$$
                   2^a 3^Q < 2^{a+2Q+1}.
$$
This uses distinct positions. The same upper bound holds for L. The two quantities are congruent modulo $2^{a+2Q+1}$ by the empty interval and the formula for $C_*$. Hence they agree exactly. If there were p positions below a, their sum would have three-adic valuation **exactly** $Q-p$, from the last of these positions. The valuation of L is $Q-q_0$. Thus $p=q_0$, and dividing the low sum by $3^{Q-q_0}$ represents $C_0$.

After subtraction the next position, if present, is at least D by the two-adic valuation of the remainder. Divide by $2^D$ and repeat. The original gap size still suffices as the remaining count decreases. This proves (1). The empty list maps to $A(1,1)$, and a failed preliminary condition can map to $A(1,5)$, a fixed false instance.

## 2. Excluding positions after a deadline

Let $A_{<t}$ require that all positions be strictly below t. For $q\ge1$ passing the preliminary conditions,
$$
        A_{<t}(q,C)= A(q,C)\ \land\
              \bigwedge_{i=t}^{\ell(C)-1} A(q+1,3C+2^i).         \tag{2}
$$
If all positions are below t, append i. Otherwise the largest position j is tested. In $3C+2^j$ the preceding $q-1$ positions are forced by successive lowest bits. What remains is $4\cdot2^j$, a power of two. It cannot be a sum of the prescribed final two terms, since $3\cdot 2^u+2^v$ with $u<v$ has odd part strictly above one. This proves (2). For example the proposal $(2,1,1,4)$ gives $C=2$ and passes $A(1,2)$. The deadline test asks also for $A(2,8)$, which fails.

For any valid range $0\le q\le t$,
$$
         (Q_t(x),T^t x)=(q,y)
               \quad\Longleftrightarrow\quad
                    A_{<t}(q,2^t y-3^q x).                       \tag{3}
$$
This is the shortcut affine identity. For the reverse implication, insert the specified parities in the affine formula. An incorrect parity at the first error makes the intermediate value a nonintegral dyadic rational. Multiplication by an odd integer, addition of an integer and division by two cannot clear the denominator. The integer endpoint y therefore forces the genuine word. For $q=0$ directly test $2^t y=x$. Apply (2) to each nontrivial row and use (1) once on the flattened list.

## 3. From one sum to an ordinary launch with a large gap

For one instance with $q\ge1$, $C>0$, $3\nmid C$, $q\le h=\ell(C)$ write
$$
  D=h+(q+1)(2q+1),\qquad m=4(D+2q+5).
$$
Use $r=2m$ or $2m+1$, $b=\ell(3^{r+q})$, choosing the first r such that
$$
          1/2<B=3^{r+q}/2^b\le19/20 .
$$
If the first value exceeds $19/20$, the next is $3/4$ times that value. Set $L=b-r>m$ by $3^2>2^3$. Take $1\le u\le2^L$ solving
$$
       3^{r+q}u\equiv 3^q-C\pmod{2^L},\qquad
                        X=2^r(u+2^L)-1.                         \tag{4}
$$
This has length $n=b+1$. The initial r odd steps give $3^r(u+2^L)-1$. The subsequent L departures agree with those of $w=-C/3^q$, by congruence with odd denominators, losing one bit per step. Only the proof uses a rational start.

By the same affine identity, $A(q,C)$ means w reaches zero with exactly q odd departures, and fewer cannot suffice by $3\nmid C$. In the yes case this happens within h steps. In **both cases** the q-th odd departure occurs by step D of the suffix. In fact after j steps with $p<q$ odds the rational value has form
$$
 \frac{-C+\sum_{i=1}^{p}3^{q-i}2^{a_i}}{2^j3^{q-p}} .
$$
Its numerator after cancelling $2^j$ is a nonzero integer (a unit modulo three) of magnitude at most $C/2^j+3^q$. After h steps this is less than $2^{2q+1}$. Thus no run of $2q+1$ consecutive halvings is possible while $p<q$ after date h. This proves the bound on the q-th odd date.

Through suffix step D the multiplier alone is at least $(3/2)^r 2^{-D}>1$ throughout the copy, and every initial odd step increased the state. Once q suffix odds have occurred the multiplier through suffix time $j\le L$ is at least $B2^{L-j}$. Thus no earlier drop than b is possible. On a yes, the multiplier at b is B, and since earlier states are at least X,
$$
          1/2<B\le T^bX/X\le B\exp(b/(3X))<.96 .
$$
The last estimate uses $X\ge2^b$ and $b\ge10$.

On a no, immediately after the q-th odd step at some time $k\le D$ the rational process has a **nonzero integer** z with $|z|\le C+3^q<2^{h+2q+1}$. It remains a nonzero integer. An even step halves its magnitude and an odd step increases it by a factor at most two. If the remaining $L-k$ steps have e odd departures, then
$$
             1\le |z|2^{2e-(L-k)},\qquad
                 e\ge (L-D-h-2q-1)/2>L/4 .
$$
Here $L>4(D+2q+5)$ and $D\ge h$. For the positive launch the multiplier at b is $B3^e$. At n even an uncontrolled halving leaves ratio at least $B3^e/2>2^{n/8}$, since $b>1.58(r+q)$ implies $n=r+L+1<2.8L$, and $L>4(7+2+5)=56$ gives $(1.58/4-2.8/8)L>2$. Thus there is no drop through n.
## 4. Space, transfer and the remaining P-hardness question

All numbers in (1) have polynomial bit length. If the input to (1) has s tests of maximum size h after preliminary checks then $Q\le sh$ and $\ell(C_*)\le sD+2Q+\ell(s)+h$. In (2) each source contributes only linearly many tests in its expanded bit length. In (3) this length is polynomial by the unary horizon. The final launch has length $O(\ell(C_*)+Q^2+1)$. The fixed false pair $(1,5)$ and true pair $(1,1)$ may be used throughout to retain the promise even on trivial inputs.

For the uniform reduction use [Hesse, Allender and Barrington][hab] for binary iterated multiplication and division. Powers have polynomially bounded exponents. In (4) use $(1+2^{2L+1})/3$ as the inverse of three modulo $2^L$, then raise it to $r+q$ and reduce. Lists, sums, lengths, shifts and comparisons can be generated by logarithmic-space index counters with recomputation of individual bits. More explicitly, at each of the constant number of stages enumerate slots up to polynomial bounds, skipping unused slots, taking sums of preceding counts to locate shifts, and evaluating each requested arithmetic bit by its uniform threshold circuit. Constant-depth threshold circuits of polynomial size can be evaluated in logarithmic space by depth-first counting. Nesting a fixed number of such bit procedures still takes logarithmic space. This is a complexity claim for the formulas, independently of how the replay materializes integers.

There is a further exact interpretation. Unrestricted $A$ and verification of a specified pair are interreducible by logspace many-one maps. For the remaining direction take $t=\ell(C)$ on a nontrivial A instance, let x be the positive representative through $2^t$ of $-C3^{-q}$, and set $y=(3^q x+C)/2^t$. Apply (3), since all positions are automatically below t. Thus polynomial conjunctions of either problem can also be represented by one **specified pair**.

The result would transfer a circuit-value compiler producing a conjunction of positive exact-state-and-count tests directly to P-completeness of ordinary G, including the gap promise. G is in P by n direct steps with at most $2n+1$ bits. The missing reduction is from Circuit Value. A transcript with all gate answers supplied would not suffice. In particular (1) separates the blocks so completely that no later block can read an unprovided earlier answer. For comparison [Sums §2][sums] goes from G to a **disjunction** of sums, and [PR 249, Equivalence][eq] recovers unknown states through a batch with more general processing. Neither gives the required direction by conjunction packing.

## 5. Replay

Run `python3 -B ordinary/pack.py` from the packet directory. The checks include 2,304 word and deadline combinations, 5,625 pairs of sums, 1,800 individual sum launches, 370 proposed pairs, and all sixteen truth patterns of a four-row batch plus the empty batch. They check the chronological promise by running the positive shortcut. They do not verify the general proof.

[rec]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/oracle/RECORDS.md
[sums]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/extensions/SUMS.md
[eq]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/EQUIVALENCE.md
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9

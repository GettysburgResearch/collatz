# Two affine formulas and the exact sparsity threshold for this example

**Proposed result, 26 December 2026.** This note starts from the two separate restrictions in deckard's screenshots. One is the form of the updates. The other is what can select the update. We retain only two ordinary rational affine formulas, let a very sparse set of even integers switch branches, and obtain a sharp threshold for that set. There is no claim for a periodic selector or for ordinary Collatz.

## 1. Statement

Let $E$ be a decidable set of positive even integers and put
$$
   F_E(x)=
    \begin{cases}
       2x+2 & \text{if $x$ is odd or $x\in E$},\\
       x/2 & \text{otherwise}.
    \end{cases}
$$
Write $e_n=\#(E\cap[2^{n-1},2^n))$ for the number of exceptions of binary length $n$.

1. **Rigidity for boundedly many exceptions.** If $\liminf_{n\to\infty}e_n<\infty$, both deciding whether a positive launch reaches 1 and deciding whether its forward orbit is finite are computable. The conclusion is for each fixed map. It does not give a uniform algorithm taking an arbitrary program for $E$ as input.
2. **Any unbounded allowance suffices.** For every nondecreasing unbounded computable $f:\mathbb N\to\mathbb N$, there is one fixed $E$ with $e_n\le f(n)$ for every $n$ such that these two questions are halting-complete. The selector is a DLOGTIME-uniform depth-two DNF with $O(\log(n+2))$ terms on $n$-bit inputs, and $F_E$ is uniform $\mathrm{AC}^0$. The digit range examined is unbounded. The output branches use no highest-bit operation.

The proof of the second part is deliberately transparent. All computation is in a fixed test on a growing clock. This is a different resource from a queue that simulates a machine by local rewrites. In particular the result does not replace the finite-residue or bijectivity assumptions in the posted permutation claim.

## 2. First entries and an elementary obstruction

The default map $F_\varnothing$ sends an even $x$ to $x/2$ in one step, and sends an odd $x$ through
$$
                   x\ \longmapsto\ 2x+2\ \longmapsto\ x+1\
                    \longmapsto\ (x+1)/2.
$$
Thus it repeatedly implements $x\mapsto \lceil x/2\rceil$, and every positive launch reaches 1. Its largest value from $x$ is at most $2x+2$, and from an even $x$ at most $x+2$. For the latter, first halve and then apply the general bound.

Say two trajectories coalesce if they share a value, allowing different times. This is an equivalence relation by determinism. Each unbounded orbit of a map on positive integers tends to infinity, since any repeat makes the trajectory eventually periodic.

Let $Y=2^n$ be larger than $2x+2$ for a launch $x$. If a trajectory under $F_E$ first reaches $[Y,\infty)$, there must have been a last exceptional input $u<Y$ before entry. Its next state is $2u+2$, an even integer. Up to the entry the remaining steps are default steps. The bound for an even integer gives
$$
                   Y\le 2u+4,\qquad   Y/2-2\le u<Y .
$$
There are at most $e_n+1$ such even exceptions. Consequently the number of **distinct first-entry values** over all launches with $2x+2<Y$ is at most $e_n+1$, because a fixed last exception determines the entry.

Take representatives of any finite collection of different unbounded coalescence classes. For all sufficiently large $n$ each of their trajectories must use a different exception in this window. If $\liminf e_n=M<\infty$ there are therefore at most $M+1$ such classes.

For any fixed computable map with only finitely many unbounded classes, choose a representative of each whose future avoids 1. This is possible by starting beyond the last visit if required. Hardwire these finitely many integers. Simulate the input and the representatives, retaining the values seen. A visit to 1 settles the hit question. A repeat settles finiteness and also rules out a later first hit. Intersection with a representative's future certifies divergence and rules out a later first hit. Check for an earlier hit as the input simulation proceeds. For the finiteness question continue past 1 if needed. Each test terminates, proving the first assertion. No effectiveness in finding the representatives is asserted.

More generally, if the number of distinct first entries for a fixed computable map is bounded along any sequence of launch intervals $[1,X_j]$ and levels $Y_j>X_j$ with $X_j\to\infty$, the same argument gives finitely many unbounded classes and these two decidability conclusions.

## 3. A one-integer clock

Fix a deterministic universal Turing machine $U$. Encode its binary input $w=w_0\cdots w_{m-1}$ by
$$
              A=1+4^{m+1}+\sum_{j=0}^{m-1} w_j4^{j+1}.
$$
Thus $A\ge5$ is odd, $A\equiv1\bmod4$, the length is recoverable from the top bit, and $A-1$ has no adjacent one digits in binary. For $t\ge4$ use the even integers
$$
                        X(A,t)=2^t A-2 .
$$
The code is unique since $t=v_2(X+2)$. The two formulas have particularly useful effects:
$$
              2X(A,t)+2=X(A,t+1),\qquad
              X(A,t)/2=2^{t-1}A-1 .
$$

Let $s(t)=\lfloor\log_2 t\rfloor$. To impose the allowance $f$, fix one search machine which on input $A$ enumerates positive integers $r$ and computes $f(r)$ until finding $r_A$ with $f(r_A)\ge A$. This always succeeds. Use the following admission test.

* $A\le s(t)$ and $t\ge4$.
* The search has returned $r_A$ within $s(t)$ machine steps and $t\ge r_A$.

For fixed $A$ admission is monotone in $t$, eventually true, and independent of $U(w)$. We may compute the first admitted $t_0(A)$ by search.

Define $E$ to contain exactly those $X(A,t)$ with a valid code, admitted at $t$, for which $U(w)$ has not halted within $s(t)$ machine steps. All other positive even numbers use the default branch. From $X(A,t_0)$ a nonhalting computation visits $X(A,t)$ for all $t\ge t_0$ in order and tends to infinity. A halting computation eventually takes the halving branch. The following check ensures that it never encounters another exceptional input.

### Why halving releases the orbit

From the release point the next values are
$$
      2^{t-1}A-1,\quad 2^t A,\quad 2^{t-1}A,\quad\ldots,\quad A .
$$
The first is odd, all $2^jA$ with $j\ge2$ are divisible by four, and $2A+2$ has valuation two. None of these even arguments is exceptional, since exceptions are $-2\bmod16$.

From $A$ the default halving stages start at
$$
                  y_j=1+\lfloor(A-1)/2^j\rfloor .
$$
Put $z=\lfloor(A-1)/2^j\rfloor$. It has no adjacent binary ones. An even $y_j=z+1$ could be exceptional only if $z\equiv13\bmod16$, impossible since $13$ ends in binary 1101. For odd $y_j$ the intermediate $2y_j+2$ is divisible by four, while $y_j+1=z+2$ could be exceptional only for $z\equiv12\bmod16$, also impossible. This proves by induction that the entire tail is ordinary for $F_\varnothing$ and reaches 1. The cycle of 1 is unchanged.

We have a computable many-one reduction from the halting problem to both questions. Membership in the semidecidable sets follows by iterating until a hit or a repeated value, respectively.

## 4. Sparsity and the selector

If $X(A,t)$ has length $n$, then $t=n-\ell(A)$ since $A$ is an odd integer greater than one. For a fixed $n$ there is at most one candidate per $A$. Admission implies
$$
             A\le\lfloor\log_2 n\rfloor,\qquad
             A\le f(r_A)\le f(t)\le f(n).
$$
Thus $e_n\le\min(\lfloor\log_2 n\rfloor,f(n))$, as claimed. In fact $e_n\to\infty$ because there are infinitely many distinct nonhalting inputs and each occupies every sufficiently large length. Restricting the initial $t$ by any additional fixed cutoff can keep any prescribed finite initial segment unchanged.

On $n$ bits use one literal for oddness and one equality term for each possible $A\le\lfloor\log_2 n\rfloor$. The equality term tests the exact $n$-bit constant $2^t A-2$ by a conjunction of literals. Suppress the term if the code or admission tests fail, or if the simulation has halted by $s(t)$. This yields one OR of $O(\log(n+2))$ conjunctions, each of length at most $n$.

To verify uniformity, the direct-connection algorithm is given $n$ and gate and digit indices in binary. In $O(\log n)$ time it can check the code format, subtract $\ell(A)$ from $n$, compute $s(t)$ from the leading bit, and run each of the two fixed machines for at most $s(t)$ steps. The program for $f$ need not itself run quickly. Its fixed search is cut off by this same budget. A fixed multitape machine can simulate these fixed machines with constant overhead, using a unary step counter of length $O(\log n)$. If the search finishes, its output has at most $O(\log n)$ bits for the comparison. To determine any equality literal, the lowest $t$ bits of the constant are all ones except for the zero low bit, and the upper part is $A-1$. These tests also fit the budget. The formulas use a shift and an increment or a right shift, so the entire transition has uniform constant-depth Boolean circuits with unbounded fan-in.

## 5. Why this does not give a fixed-residue example

The exceptional set is infinite and has zero density. A nonempty periodic set cannot have that property. Even when restricting the selector to even inputs, it therefore cannot be replaced by a fixed residue test. The whole map is also noninjective. For instance $1$ and $8$ both map to $4$. The significance for the screenshots is a separation of resources. With this particular pair of ordinary affine updates, the growth of the number of exceptionally selected even inputs per bit length has an exact threshold, and those inputs can be extremely rare. For these same two formulas, [CommonBase](CommonBase.md) proves that every fixed residue selector gives decidable questions, even without a sparsity bound.


## 6. Finite tests

Run `python3 -B check_two_affine.py`. The finite test checks all 8,191 binary input words of length at most 12 at five release dates each. It also checks 10,793 small exception-set and level combinations against the last-exception window and first-entry bound. These are tests of the arithmetic arguments. The uniformity and computability arguments are written proofs for independent review.

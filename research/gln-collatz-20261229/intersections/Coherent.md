# An interval estimate on the coherent winner alternative

This is a **finite-depth counting consequence** of the winner criterion in [Peak §1](../winners/Peak.md). No height ratio, drift constraint, or external irrationality input is needed here. The estimate does not apply to the order reversal alternative in that note.

For a positive odd unit $y$ (prime to three), write $Sy=(3y+1)/2^{g(y)}$, with $Sy$ odd. Put $B_j(y)=\sum_{i<j}g(S^iy)$. Among unit launches reaching a fixed target in $j$ odd steps, a winner minimizes $y/2^{B_j(y)}$. See [PR 251, Winner pairs][pairs] for the arithmetic and for the additional hypotheses in applications to permanent winners.

In **any interval of $m$ consecutive integers**, the number of positive odd units $x$ such that every forward subpath of length at most 13 is winning between its endpoints is
$$
                          O(m^{0.805}).                            \tag{1}
$$
Here every subpath includes ones starting at successors of $x$, and winning means that its initial state is the winner for the target and stated depth. It suffices to test subpaths lying in the first $\lceil\log_2 m\rceil$ odd departures, up to the first point where the accumulated gap sum reaches that threshold. This includes the coherent permanent path in Peak. It is substantially stronger as a hypothesis than a single launch winning at every depth.

## 1. A graph with two residue states

Let $F_n(v)$ be the best intercept $v-3^ny/2^{B_n(y)}$ for a unit target $v$ and depth $n$. Comparing intercepts is equivalent to comparing the objectives above. Put $F_0=0$. Then
$$
 F_n(v)=\max_g\; 2^{-g}(1+3F_{n-1}(u)),\qquad
           u=(2^g v-1)/3                                          \tag{2}
$$
where $g\ge1$ and $u$ must be a positive odd unit. The minimum legal $g$ is at most 4 by reduction modulo nine. Any optimal choice has $g\le n+5$. Indeed $F_j\le(3/2)^j-1$ by induction, while the least legal gap gives a candidate at least $1/16$. Thus larger $g$ in (2) cannot win. The scores, legal branches and winning comparisons are determined by $v\bmod 3^{n+1}$, since reversal consumes one trit. An even residue representative can be evaluated using any positive odd lift.

A completely winning length-$n$ subpath must follow the least legal inverse gap at every edge, by the length-one test. Conversely that particular inverse path is completely winning exactly when its first inverse choice attains the maximum in (2) and both overlapping length-$(n-1)$ subpaths are completely winning. This is induction on the length, including the check of the entire path itself. There is no need to infer the property of the shorter paths from the optimum at the last target alone.

For length $n=13$ build $W(t)$, a two by two nonnegative matrix. Use one term $t^G$ for each terminal unit residue modulo $3^{14}$ passing the above test, where $G$ is its total gap sum. Put this in entry $(u\bmod3,v\bmod3)$ with $u$ now the very first launch of the path and $v$ the terminal state. Use rows and columns ordered 1,2. A given path of length 13 fixes a legal term, and the term identifies the entire gap word. Consecutive blocks must agree in their common residue. Counting all concatenations with that compatibility gives an upper bound regardless of any stronger conditions at the junction.

The exact finite calculation gives, at $t=1431/2500$,
$$
 W(t)\approx
 \begin{pmatrix}
 0.43524924 & 0.76039350\\
 0.32323495 & 0.56470117
 \end{pmatrix},\qquad
            \det(I-W(t))>0.000049 .
$$
Both diagonal entries are less than one. Hence the spectral radius is strictly less than one by the quadratic formula. The total of $t^G$ over all finite words built from complete compatible blocks, followed by fewer than thirteen choices from gaps 1 through 4, is bounded by an absolute constant. This uses convergence of the matrix series; the bounded end fragment contributes a fixed factor.

## 2. Conversion to launches

For a qualifying launch take the shortest prefix with gap sum $G\ge n_0=\lceil\log_2 m\rceil$. Except for $m=1$, handled separately, one has $G\le n_0+3$ since every gap is at most four. This word identifies the input modulo $2^G$ by the usual odd affine formula since three is invertible modulo $2^G$. Thus at most one launch in the interval gives the word. Each such word contributes at least $t^{n_0+3}$ to the uniformly bounded sum. This proves (1), since $-\log_2(t)<0.805$.

The same estimate holds for all conditional bit blocks of inputs passing these tests indefinitely. At a fixed lower residue, the next bits specify a shortcut parity segment bijectively. Along a qualifying path such a segment differs from whole odd gap words by at most a bounded number of positions at each end, since every odd gap is at most four. Thus the word count just given bounds the number of $l$-bit refinements by $O(t^{-l})$. In particular [Lattice §1](Lattice.md) applies to such starts with exponent $-\log_2 t$ and a bounded error. This still allows an infinite sparse orbit.

## 3. Reproduction

```sh
g++ -O3 -std=c++17 -Wall -Wextra greedy_controls.cpp -o /tmp/greedy
/tmp/greedy > /tmp/greedy.txt
cmp greedy_controls.txt /tmp/greedy.txt
python3 -B verify_greedy.py /tmp/greedy.txt
```

[The program](greedy_controls.cpp) computes (2) through depth 13. It compares candidates on a common dyadic scale $2^{5n+1}$ and tests divisibility before storing the optimum on scale $2^{4n}$ for the next round. The bound $F_n\le(3/2)^n-1$ shows the stored numerators fit unsigned 64-bit integers and the comparisons fit 128 bits, and the needed modular inverse steps have $v<3^{14}$ and $g\le18$. [The rows](greedy_controls.txt) give the depth $n$, the total and accepted counts, then four histograms by starting and ending residue in row-major order, with gap sum from $n$ through $4n$. At length 13 there are 1,176,196 accepted out of 3,188,646 terminal residues. [The checker](verify_greedy.py) uses rational arithmetic for the final spectral inequality.

[pairs]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md

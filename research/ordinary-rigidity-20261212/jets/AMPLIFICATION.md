# A direct estimate using codes for either endpoint

This is an alternative proof of the final step of [the exponential-range theorem](EXPONENTIAL.md). It gives a finite bound without the entropy of a tilted path measure. [Amplitude.lean](Amplitude.lean) checks the combination for finite weighted paths. The probabilistic hypotheses are the same as in the written proof.

Let \(H,Q_2,Q_3,Q_\infty\) be the four nonnegative costs there. For \(M\ge\log d\) take \(\ell=-\log(1-\rho)>0\) from Section 7, and in (5) choose \(\kappa=\ell\). Decrease s to use the same positive value for all three estimates. Give each path w weight
\[
 w^*=\prod_{j<M}p_{l_j}f_{l_j}(y_j).
\]
Use the four scores
\[
 g_0=\ell H,\quad g_1=sQ_2-\ell H,\quad
 g_2=sQ_3-\ell H,\quad g_3=sQ_\infty-\ell H .
\]
For score 2 condition on the terminal frequency, for the others on the initial frequency. In each case let \(K_i\) bound **every** sum of \(w^*\exp(g_i)\) over a fiber at the specified endpoint. The row estimate and (5) allow \(K_i\le(M+2)^{O(1)}\), since the product of the f factors is at most one. For score 0 include the cost of the last site.

Put \(q=H+Q_2+Q_3+Q_\infty\) and \(\alpha=\ell s/(s+6\ell)\). At least one score is at least \(\alpha q\). In fact the positive linear combination
\[
              (s+3\ell)g_0+\ell(g_1+g_2+g_3)=\ell s q
\]
proves exactly this inequality.

## The finite estimate

For each i allow a separate codebook for the corresponding endpoint, with nonnegative costs in nats and total exponential mass at most 1. For every path and every i suppose a code identifying that endpoint is available with cost
\[
                         L_i\le \alpha q-z .
\]
The code can depend on the whole path. Give each endpoint the sum of the exponential masses of its codes, denoted \(p_i(y)\). For the maximizing score,
\[
                 e^z w^*\le p_i(y)e^{g_i} w^* .
\]
Sum over the paths, bounding each right side by the sum over i. By the fiber estimates and the bound on code mass,
\[
                    S_M\le e^{-z}\sum_i K_i.                         \tag{1}
\]
No path multiplicity or modulus occurs in this step. This is `ClockMass.mass_bound`, with score and inclusion of the reverse fiber explicit. Codes of different kinds can use the same set of finite bit strings by taking the union of their string sets, using a common decoder pool with a shared self-delimiting format for the endpoint specified below.

## Choosing the code

Take \(b=1+\lceil\log_4 d\rceil,\ m=\lfloor (M+1)/b\rfloor\ge1\). Divide the first mb sites into m equal blocks. The sum of their costs is at most \(Q+m\log(1+b)\le2Q\) because splitting a global run at a block edge increases cost by at most the log cost of the piece on the left, of length at most b. Also \(Q\ge m\log(1+b)\) by the run length bound.

Send the index and code for a least-cost block from Section 2 and the sum of labels from the initial site to the beginning of that block, or from there to the terminal site. The block code fixes the frequency at its start. The additional sum determines either requested endpoint because the action is by commuting permutations. Unused strings and impossible encodings can be discarded or decoded arbitrarily. Use a fixed-length binary field for each sum and for the block index, and identical syntax in the two directions. The common finite set of syntactically valid codewords is prefix free. Consequently codes with cost equal to their bit length times \(\log 2\) meet the required mass bound. Both endpoints admit codes with
\[
 L_i\le C Q/m+C\log(M+2)\le C q/m+3C\log(M+2),
\]
since the two boundary runs cost at most \(2\log(M+2)\). Choose \(m\ge 2C/\alpha\). Then a permissible z is
\[
 z=\tfrac12\alpha m\log(1+b)-(3C+\alpha)\log(M+2).
\]
In particular the argument gives
\[
               S_M \le (M+2)^{O_\eta(1)}(1+b)^{-c_\eta m}.
\]
This implies the exponential modulus range by choosing \(M/\log d\) sufficiently large. For example \(\log(1+b)/b\) is decreasing, so for bounded-above \(b\le M/J\) the exponent \(m\log(1+b)\) is at least \((J/2)\log(1+M/J)\). One takes J sufficiently large and fixed.

## Formal scope

Using a checkout of [Mathlib v4.36.0](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) with the matching Lean toolchain and compiled dependencies, run `lake env lean -DwarningAsError=true /absolute/path/to/Amplitude.lean` from that checkout. The proof uses only finite sums, real exponentials and elementary inequalities. The code construction, moment estimates, Fourier path representation and conversion to fixed weight are written mathematics. [The separate arithmetic check](FORMAL.md) includes the crucial uniqueness of the decoded state.

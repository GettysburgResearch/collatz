# Erased digits and a second distributed test

**PROPOSED, SOURCE-QUALIFIED.** We use [PR #248, Degree (2),(4),(5)][degree], including its arithmetic comparison of one- and two-trit changes, and the low-trit conditional law of [PR #239][fork]. We do not assume any conclusion of the rank test in [the starting note](Collatz-Tate-rank-test.md). In particular the citation to the starting note in #248 describes motivation only. Our finite formulas below need no analytic input.

Use the same unit landing mark $F=F_n$ at ternary depth n. Write $V_n=\operatorname{Var}(F_n)\to V=p(1-p)$. In the nonconstant case draw a nonempty subset B of the trit positions according to their normalized product Fourier energies, equivalently the orthogonal decomposition by **exact** sets of active coordinates. Put $D=|B|$, $M=1+\max B$. Index trits from zero, including the two-valued unit trit at zero. Use $A(t)=2\arcsin(\sqrt t)/\pi$ and $\Pr(X\le t)=A(t)$ on $[0,1]$. When $V>0$ the input law gives
$$
              (M/n,D/n)\ \Rightarrow\ (X,2X/3).
$$

## 1. The optimum among arbitrary fixed sets of digits

For $s/n\to\rho\in[0,1]$, the best squared prediction error from any s trits chosen before seeing their values satisfies
$$
           \min_{|S|\le s}\|F-\mathbb E[F\mid u_S]\|_2^2
                          \ \longrightarrow\ V(1-A(\rho)).       \tag{1}
$$
The low s trits attain the limit. In fact for bounded continuous concave loss $\psi$ on posterior probabilities, the same choice is asymptotically optimal, with value $\lim\mathbb E\psi(E_sF)$. This includes the probability of a wrong Boolean guess and the [conditional prediction curve](DIAGONAL.md). The same conclusions apply to adaptive decision trees whose *possible final queried sets* are drawn from any fixed bounded number of sets of size at most s, including when this menu varies with n. We do not obtain (1) for arbitrary adaptive trees.

Here is the uniformity argument, since convergence against fixed continuous test functions alone would not suffice. Write $a=2/3$. The inputs [Degree (5)][degree] give
$$
 \Pr(i\in B)=a(1-A(i/n))+o(1),\qquad
 \Pr(i,j\in B)=a^2(1-A(j/n))+o(1)\quad(i<j),
$$
where the **absolute** errors average to zero over indices and pairs, respectively. The unit position changes these averages negligibly. They imply
$$
 \sup_{C\subseteq[0,n)}\mathbb E\left|
       \frac1n\sum_{i\in C}
                (\mathbf1_{i\in B}-a\mathbf1_{i<M})\right|^2=o(1). \tag{2}
$$
To see this, split $[0,1)$ into L equal intervals $[v,w)$ for fixed L. In a given interval put $c=\#\{i\in C:i/n\in[v,w)\}/n$, and let Z be the mass of selected indices in B there, divided by n. Then $Z=0$ on $M/n\le v$. By summing the marginal lower and pair upper estimates, uniformly in C,
$$
 \mathbb E Z\ge ac(1-A(w))-o(1),\qquad
 \mathbb E Z^2\le a^2 c^2(1-A(v))+o(1).
$$
Consequently $\mathbb E|Z-ac\mathbf1_{M/n>v}|^2\le2a^2 c^2(A(w)-A(v))+o(1)$. Sum the squared bounds and multiply by L by Cauchy–Schwarz. Replacing the left endpoints by the individual thresholds changes the sum by at most $a(1/L+1/n)$ because at most one bin is cut. Send n and then L to infinity. This proves (2).

Take $h=\lfloor(\rho+\delta)n\rfloor<n$ for fixed $\delta>0$. For every allowed set S at least $\delta n/2$ digits below h are omitted for large n. Apply (2) to precisely these omitted digits. Uniformly in S,
$$
 \|\mathbb E[F-E_h F\mid u_S]\|_2^2
             =V_n\Pr(B\subseteq S,\ M>h)=o(1).                  \tag{3}
$$
The equality is the product orthogonality formula. The event forces the discrepancy in (2) to be at least $a\delta/2$. For a finite menu of masks, condition on the full transcript of the decision tree. On each final mask the record is a function of that mask's values, including the event of finishing with that mask. Its squared contribution is bounded by the corresponding norm in (3), by conditional contraction. Sum these bounds, fixing independent coins first if needed.

Thus in the posterior one can replace F by $E_hF$ at vanishing cost. Conditional Jensen now bounds the resulting expected loss below by that for $E_h F$ itself. Finally let $\delta$ decrease to zero. Nested projections and the continuous conductor law control the distance of $E_h F$ from $E_s F$ in mean square. The distribution at an interior fraction is given in [PR #239][fork]. Use the variance endpoints for $\rho=0,1$ and the constant limit when $V=0$. This proves the claim. For squared risk alone one can equivalently bound the total energy of the union of the allowed Fourier supports by $\Pr(M\le h)+o(1)$.

## 2. Hiding a random, arbitrarily slowly growing number of coordinates

See also [PR #248, Bands](https://github.com/GettysburgResearch/collatz/blob/ff59f446699f8b8036ef4574d1893789112a12a7/research/complexity-20261220/landing/BANDS.md) for the overlapping sparse-hole and sublinear-query conclusions, including arbitrary full-support bands. Here we record the positive fractional degree curve and use the finite resampling identity in the rank construction. [Optimal](OPTIMAL.md) uses Bands to compare arbitrary ordinary binary masks.

Choose a uniform subset C of size $r\le n-1$ from the ordinary ternary positions $1,\ldots,n-1$, independently of the input. Write $D'=|B\setminus\{0\}|$. Reveal **every other coordinate**. Then the expected variance explained by those revealed values is exactly
$$
           V_n\mathbb E\frac{\binom{n-1-D'}r}{\binom{n-1}r}
    \ \longrightarrow\
      \begin{cases}
        V\,\mathbb E (1-2X/3)^r & r\text{ fixed},\\
        0 & r\to\infty .
      \end{cases}                                                \tag{4}
$$
Use the disjointness probability and product orthogonality, then monotonicity in r for the divergent case. In particular hiding **any** growing number of random positions destroys all fixed prediction advantage even if the hidden fraction goes to zero. This conclusion holds with probability tending to one over the mask, in the sense that its optimal advantage tends to zero in probability. It contrasts with reading a designed prefix in (1).

More generally if $r\to\infty$ and $t/r\to\beta$, the optimal mean squared error for predictors using arbitrary visible digits and product degree at most t **in the hidden digits** tends to
$$
                 V[1-A(\min(1,3\beta/2))].                       \tag{5}
$$
Indeed at fixed C the exact error is $V_n\Pr_B(|B\cap C|>t)$. Under joint sampling $|B\cap C|/r-D'/(n-1)\to0$ in mean square by sampling without replacement. The continuous limiting distribution shows the threshold events differ with probability $o(1)$, so the formula holds in mean absolute error over C. In particular for typical masks any fixed advantage still costs order r hidden queries even quantumly. Apply the degree and truncation argument of [Degree §3][degree] to the hidden coordinates, whose acceptance degree is at most twice the query count, while permitting all visible inputs as free controls.

For [PR #248's ordinary binary result][binary] the proof of (4)–(5) uses its limiting normalized degree Y directly in place of $2X/3$, drawing C from all free bits. Its predicted risk is $V\Pr(Y>\beta)$ with the mean p for that ordinary label. In particular random sparse omissions also suffice there. The binary and ternary laws have different underlying experiments.

## 3. A distributed test without carries on the actual table

For any $1\le k\le n-1$ take $z\in\mathbb F_3^k$. Index the diagonal by a uniform unit u, a uniform injection of k positions into the ordinary trits, and a uniform vector $r\in\mathbb F_3^k$. Compare F at u to F after adding $r_i z_i$ in the indicated trits modulo three **individually**. Let $g_*(z)$ be the loss of rank fraction of the equality diagonal. For Hamming weight w,
$$
  \boxed{\quad g_*(z)=2 V_n\left(1-
  \mathbb E\frac{\binom{n-1-D'}w}{\binom{n-1}w}\right).\quad}     \tag{6}
$$
For a constant table use zero. This is (4) since the w nonzero positions are independently resampled. The worst nonzero shift is a single position. Its gap is $2 V_n\mathbb E D'/(n-1)\to 2V/3$ since $\mathbb E X=1/2$. Every diverging weight gives limiting gap $2V$. Thus this test works even with $k\to\infty$ arbitrarily slowly. All injective placements are in the workspace. We do not give an efficient algorithm for generating it.

Under failure the gap is positive for the actual miss test by the pinned inputs. [MASKS](MASKS.md) now applies at $d\asymp k^2$ with the whole odd-size label set. In the linear observation model of [INTERSECTION §3](INTERSECTION.md) a constant gap at *every* nonzero vector forces order $k^{1-1/d}$ trits per cell. Conversely the detection construction there gets arbitrarily high constant loss at every nonzero sum, enough for the one-sided comparison since $g_*\le2V_n\le1/2$. It also gets vanishing error relative to the requested **upper bound on rank** with sublinear log list whenever $d=o(\log k)$. This gives a transition in one specific local model using the original Collatz table. The extension to general nonlinear observations, to degeneration with large perturbation cost in [FLAGS](FLAGS.md), and the construction using actual invariant marks at large d remain OPEN.

[degree]: https://github.com/GettysburgResearch/collatz/blob/0be1cc7d73b3b695065c8b22e62148cbdb174997/research/complexity-20261220/landing/DEGREE.md
[binary]: https://github.com/GettysburgResearch/collatz/blob/0be1cc7d73b3b695065c8b22e62148cbdb174997/research/complexity-20261220/landing/BINARY.md
[fork]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/DISTORTION.md

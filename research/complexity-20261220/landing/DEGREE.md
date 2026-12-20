# How many ternary digits interact in a Collatz landing?

**PROPOSED, source-qualified.** We use the proposed joint law and binary comparisons in [PR 239][P], with their inputs. The new arithmetic and probabilistic step here is [changing one or two prescribed digits](TRITS.md). The rest of the argument below deduces a degree distribution and a query lower bound. Neither the dependencies nor the new analysis have been independently certified.

The question comes from the [finite miss test in PR 250][T]. The address is an ordinary list of trits supplied to an algorithm. The number of trits used by a product Fourier term and the highest trit it reaches are different quantities. On these tables their ratio concentrates near $2/3$ for terms of macroscopic extent. The proof makes no local matrix approximation hypothesis from PR 250.

## 1. Table and claim

Use the shortcut map $T(2x)=x,\ T(2x+1)=3x+2$. For a uniformly random unit $u\bmod 3^n$ take its unique odd representative $0<a<2\cdot 3^n$. Starting with $a/3^n$, repeat n times the operation
$$
  a/3^l\ \mapsto\ \operatorname{odd}(a+3^{l-1})/3^{l-1},
  \qquad \operatorname{odd}(z)=z/2^{v_2(z)}.
$$
This gives an odd positive integer $Y_n(u)$. Let $F_n$ be any fixed Boolean function of this landing, or use a sequence of Boolean functions converging pointwise to $f$ on positive odds. In the fixed case write $f$ for that function too. For example
$$
   F_n(u)=\mathbf 1\{T^jY_n(u)\ne 1\ \text{for }0\le j\le n\}.       \tag{1}
$$
Its limiting mark is failure to ever hit one. Let $\pi_*$ be the limiting **unit** landing law from [LAW][L]. Write $p=\pi_*(f)$ and $V=p(1-p)$. The pointwise case reduces to the fixed case in $L^2$ by total variation convergence on this countable space. In particular $\mathbb E F_n\to p$ and $V_n=\operatorname{Var}(F_n)\to V$.

Use independent input coordinates $u_i$ in $u=\sum_{i=0}^{n-1}3^i u_i$. Coordinate 0 is uniform on $\{1,2\}$, the others on $\{0,1,2\}$. Give each coordinate a probability-orthonormal basis beginning with the constant 1. In the product expansion of $F_n$ let $w_n(B)$ be the sum of squares of absolute coefficients whose nonconstant factors are precisely at $B$. This is basis independent by orthogonal projection. For $V>0$, draw a nonempty subset $B$ with probability $w_n(B)/V_n$ for large n. Write
$$
  D=|B|,\quad M=1+\max B,\qquad A(t)=\frac2\pi\arcsin\sqrt t
      \quad(0\le t\le1).
$$

**Theorem.** Along the full sequence of depths,
$$
 \boxed{\displaystyle (M/n,D/n)\ \Longrightarrow\ (X,2X/3),
                  \qquad \Pr(X\le t)=A(t).}                       \tag{2}
$$
More fully, the random measure $n^{-1}\sum_{i\in B}\delta_{i/n}$ approaches density $2/3$ up to $M/n$ and zero above, in the sense of mean-square error against any fixed continuous test. In particular $\mathbb E D/n\to1/3$. No lower bound on the size of $V>0$ enters this normalized law.

A **degree** $d$ predictor below is a sum of functions each depending on at most d trits, with arbitrary overlap and coefficients. This is the product degree, equivalently the polynomial degree in one-hot digit variables. For $d/n\to\rho$, $0\le\rho\le1$, (2) gives the exact limiting risk
$$
 \boxed{\displaystyle
  \min_{\deg G\le d}\mathbb E|F_n-G|^2
       \ \longrightarrow\ V[1-A(\min(1,3\rho/2))].}               \tag{3}
$$
Indeed orthogonal projection discards total energy $\sum_{|B|>d}w_n(B)$. Formula (3) also holds if $V=0$ by the constant mean predictor. The minimizer need not be bounded, efficient, or computable from d queries.

For (1), any counterexample would give $0<p<1$. In the notation of [LAW][L] the unrestricted landing law $\pi$ has positive mass at each positive odd input, and $\pi_*=\tfrac32\pi-\tfrac12 S_*\pi$, with $S$ the ordinary odd return. Invariance under $S$ gives $\pi_*(f)=\pi(f)$ and a failing even input has a failing odd part. Thus vanishing mean-square approximation error in (1) along **any** subsequence with $\limsup d/n<2/3$ would suffice for the positive Collatz conjecture. Degree $\lceil 2n/3\rceil$ already gives vanishing error for *every* such mark by (3), so that endpoint alone would give no information. This is an equivalence at lower degrees. We have no vanishing-error construction there.

## 2. From two resamplings to the distribution

The distribution of M follows from [LAW (1)][L]. The span of the first k trits is exactly the functions of reduction modulo $3^k$. On the unit group it is also the span of multiplicative characters of conductor at most k (in trit exponents). Thus its centered squared projection norm is $V_n\Pr(M\le k)$ in either decomposition. The same limit holds for varying marks by $L^2$ approximation.

For $C$ a set of coordinates let $u^C$ resample its digits independently. Orthogonality gives
$$
    R_C=\frac{\operatorname{Cov}(F_n(u),F_n(u^C))}{V_n}
                      =\Pr(B\cap C=\varnothing).
$$
For $i,j>0$, $i<j$, write $A_i=A(i/n)$. By [TRITS](TRITS.md) the following errors vanish in **mean absolute value over indices**, using all i or all ordered pairs $i<j$, respectively:
$$
\begin{aligned}
 R_{\{i\}}&=\tfrac13+\tfrac23 A_i+o(1),\\
 R_{\{i,j\}}&=\tfrac19+\tfrac23 A_i+\tfrac29 A_j+o(1).
\end{aligned}                                                     \tag{4}
$$
In the second line, either no digit changes, the lower digit changes, or only the upper digit changes. The probabilities are $1/9,2/3,2/9$. Events in which a resampled digit stays put leave the original digit uniform. When a digit changes one must handle conditioning on its original value. Comparing the two addresses as if the original were still uniform can introduce a carry. The proof of TRITS includes this conditioning.

With $a=2/3$, inclusion-exclusion now gives
$$
 \Pr(i\in B)=a(1-A_i)+o(1),\qquad
 \Pr(i,j\in B)=a^2(1-A_j)+o(1)                                   \tag{5}
$$
with the same averaging convention. For any fixed $I=[s,t)\subset[0,1]$ let $Z_I$ be the mass of our random measure on I. Summing (5), discarding the diagonal and the one exceptional binary coordinate at a cost $O(1/n)$ in the second moment, yields
$$
 \mathbb E Z_I\to a\mathbb E L_I(X),\qquad
 \mathbb E Z_I^2\to a^2\mathbb E L_I(X)^2,\qquad
 L_I(x)=|I\cap[0,x]|.
$$
The key extra constraint is $Z_I=0$ unless $M/n>s$. Therefore
$$
 \lim_n\mathbb E\left(Z_I-a|I|\mathbf 1_{M/n>s}\right)^2
    = a^2\mathbb E\left(L_I(X)-|I|\mathbf 1_{X>s}\right)^2
    \le a^2 |I|^2\Pr(s<X\le t).
$$
On a partition into k equal intervals, the squared $L^2$ error after summation is at most k times the sum of these errors. Its limsup is at most $a^2/k$. The approximating sum differs from $a M/n$ by at most $a/k$. Let k increase. This proves $D/n-aM/n\to0$ in $L^2$ and hence (2). Multiplying interval contributions by bounded samples of a continuous test and using uniform continuity gives the random measure version.

## 3. Query consequence

For a Boolean output algorithm, let $g(u)\in[0,1]$ be the probability of answering one. With at most t classical trit queries it has degree at most t, even with adaptive choices, by expanding acceptance paths as products of digit tests. With t quantum trit queries it has degree at most $2t$ in the usual oracle model adding the selected digit into a response register. Each oracle matrix is linear in the one-hot variables. Thus amplitudes have degree at most t after interspersing input-independent operations, and squaring and summing gives the claim. Intermediate measurements can be retained as branch registers, or each branch's unnormalized amplitudes treated separately.

Write $p_n=\mathbb E F_n$. The success probability is at most
$$
  \max(p_n,1-p_n)+2\operatorname{Cov}(F_n,g)
    \le\max(p_n,1-p_n)+
       \|\operatorname{Proj}_{\le 2t}(F_n-p_n)\|_2
$$
by Cauchy-Schwarz and $\operatorname{Var}(g)\le1/4$. It follows that **any fixed improvement over majority requires $\Omega(n)$ expected queries** under the same uniform input law, classically or quantumly. For example if the improvement is at least $\epsilon>0$ along a sequence with $V>0$, truncate at
$$
 t=\left\lfloor\frac n3\sin^2(\pi\epsilon^2/2)\right\rfloor.
$$
By (3) the norm above tends to $\sqrt V\,\epsilon\le\epsilon/2$. Truncation can cost at most the expected query count divided by t, giving liminf expected count divided by n at least $\epsilon\sin^2(\pi\epsilon^2/2)/6$. The expectation includes the input and the internal outcomes. Reading all trits costs n. This bound concerns the **rational landing table**, with no free precomputation depending on the queried input. It gives no matching time lower bound for ordinary binary iteration.

## 4. Exact checks

[check_landing.py](check_landing.py) constructs the tables, uses integer orthogonal transforms and rational masses, and checks every one- and two-digit resampling identity directly through depth 8. It checks the finite formulas for (1) and the control $\mathbf1_{Y_n=1}$. For a longer run use `python3 -B check_landing.py --depth 11`. The following control figures use the actual nonconstant spectral law at finite depth.

| n | Landings equal to 1 | $\mathbb E D/n$ | $\mathbb E M/n$ | $\mathbb E[(D-2M/3)^2]/n^2$ |
|---|---:|---:|---:|---:|
| 6 | 254/486 | 0.581897 | 0.843097 | 0.026096 |
| 8 | 2157/4374 | 0.571572 | 0.814721 | 0.022241 |
| 11 | 55692/118098 | 0.560184 | 0.812397 | 0.015399 |

The first two moment ratios remain far from $1/3,1/2$ at these depths. The checks test finite algebra, and are insufficient for a limit or a rate. No positive limiting variance for (1) is inferred from delayed finite successes.

[P]: https://github.com/GettysburgResearch/collatz/tree/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213
[L]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/LAW.md
[T]: https://github.com/GettysburgResearch/collatz/blob/2be9cca7e3833d663c7ccba9b3ed36ba7df2550a/research/tate-20261220/Collatz-Tate-rank-test.md

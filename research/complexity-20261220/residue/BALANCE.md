# A mod-nine potential for the residue of a distinct orbit segment

**PROPOSED, with exact finite arithmetic.** For the positive shortcut
$T(2a)=a,\ T(2a+1)=3a+2$, take $x_i=T^i x$, $e_i=x_i\bmod2$ and $q=\sum_{i<N}e_i$. Suppose the **inputs** $x_0,\ldots,x_{N-1}$ are pairwise distinct and greater than one. The endpoint may be 1 or a repetition. Put
$$
 R=\sum_{i<N}e_i/x_i,\qquad
 \rho=\frac{2^N x_N}{3^q x_0}
      =\prod_{i<N}(1+e_i/(3x_i))\le \exp(R/3).
$$
The following table gives strict upper bounds. Each high sum concerns paths whose inputs all exceed the cutoff. Each product bound concerns **all** paths under the initial hypothesis.

| Cutoff | High sum $R$ | Full product $\rho$ | Extra input |
|---|---:|---:|---|
| $M=18\cdot 2^{17}=2359296$ | 0.901 | 1.692 | None |
| $D=28019077177231758495$ | 0.095 | 1.294 | All starts through $D$ reach 1 within 2456 shortcuts |

The [clock application](CLOCK.md) uses only the first row. For any escaping orbit the first high-sum bound applies at **every** start, since every number through $M$ reaches one. Thus $\rho<\exp(0.901/3)<\sqrt2$ even on the infinite tail. See [Staircase §1](../orbit/STAIRCASE.md) for an application to phases.

**Sources and scope.** The idea of taking the best prefix balance in a dyadic shell, then paying for the possible positive balances by enumeration, comes from Nikzad, Frinkle and Bagherzadeh, [On Bounds for Reciprocal Sums and Residues in Collatz Orbits, and Their Consequences, Appendix 1](https://hexagonmath.org/pdf/2611.00033v1), pp. 101–106. See also the [earlier residue problem](https://arxiv.org/abs/1911.01229). We replace a constant numerator in the potential by two values depending on the class modulo nine. We bound the integrated count by a rounded recurrence with a proved tail estimate. The second row takes the large delay input reported in the appendix as a hypothesis. An ordinary delay bound implies the weaker shortcut bound. We have not replayed that record. No estimate on the delay of an arbitrary start is assumed or obtained.

## 1. Charging positive blocks

Set $L=M$ or $D$, with $s=17$ or 60 respectively, so $L\ge18\cdot2^s$. On inputs $>L$ use
$$
 H(c)=\begin{cases}12&c\equiv2,8\bmod9,\\223/32&\text{otherwise},\end{cases}
 \qquad \Phi(x)=H(x)/x,\qquad
 g=3/2+2^{-22}.
$$
The odd step ratio is at most $g$. At a new block start $x$ in
$[18\cdot 2^k,36\cdot2^k)$, $k\ge s$, if $k$ steps remain, take the **minimizing** $1\le j\le k$ of
$$
        B(x,j)=\sum_{i<j} e_i/x_i+\Phi(x)-\Phi(x_j),
$$
using local indices from this start. Otherwise take a single step. Restart after the chosen block. The sum of positive parts of the selected balances plus $24/L$ bounds $R$ by telescoping, since the final endpoint exceeds $L/2$.

Each single step selected for lack of remaining time costs at most $13/x$. In shell $k$ there are at most $k$ such dates. Their total is at most $13\cdot2(s+1)/(18\cdot2^s)$. At most one odd input can be divisible by three, since it then leaves the multiples forever. Allow an additional $13/L$ for such a full block start. For a full block beginning on an even step, the one-step balance is negative as $2\min H>\max H$. An odd unit modulo three always goes to 2 or 8 modulo nine. Thus $g(1+223/32)<12$ rules out positive contributions from low-potential odd units as well.

## 2. Counting the remaining words

For an odd start of residue 2 or 8 integrate over $0\le a\le13$ the indicator
$$
                 x\min_{1\le j\le k}B(x,j)>a.
$$
Dividing the integral by $x$ gives exactly the positive part, using the one-step bound. This test means that
$$
 b_j=x_j\left((H(x)-a)/x+\sum_{i<j}e_i/x_i\right)>H(x_j)
 \quad\text{for all }1\le j\le k .
$$
The first step gives $b_1\le g(13-a)$ and residue 8 modulo nine, for either allowed initial residue. Thereafter update by $b\mapsto b/2$ or by the upper bound $b\mapsto g(b+1)$. We need the bound only while alive. Simultaneously update the residue by $c\mapsto5c$ or $5(3c+1)$ modulo nine. Kill a path whenever its upper value is at most the new $H$.

For each length-$k$ binary departure word there is exactly one input residue $u\bmod2^k$, $0\le u<2^k$, by the parity bijection. Its representatives in the shell are $2^k j+u$ for $18\le j<36$. The condition on the starting residue restricts $j$ to a translate of $\{2,8\}$ modulo nine, since multiplying the difference by a unit preserves the pair of differences $\{\pm3\}$. The total weight $1/x$ is at most $2^{-k}f$ where
$$
 f=\max_b\sum_{\substack{18\le j<36\\j+b\equiv2,8\bmod9}}1/j
   <0.173545 .
$$
Distinctness lets us count each launch at most once. Thus the remaining total is bounded by
$$
                  f\int_0^{13}\sum_{k\ge s}
                       \Pr(\text{alive at }k)\,da .
$$
The probability is just a way to count binary words with weight $2^{-k}$, killing the even first word. It asserts no independence of visits on the orbit. Words that would have left the shell or crossed the cutoff may freely be overcounted. For included blocks all the true inputs used in the comparison exceed the cutoff.

## 3. An infinite tail with a finite certificate

Round every upper value up to the first grid point at least that value,
$$
 v_i=4\cdot2^{\lfloor i/A\rfloor}(1+(i\bmod A)/A),\qquad A=512 .
$$
Values at or below the cutoff may be killed directly, since both cutoff values are grid points. On a live index $i$, the even index is $i-A$ and the odd index $o_i$ is the ceiling index for $g(v_i+1)$. Negative indices are dead. The replay checks $o_i-i\le 0.9A$ through $24A$ by integer comparisons. This continues forever as $v_{i+A}=2v_i$ and $g(2v_i+1)\le2g(v_i+1)$. The expected remaining number of live dates including the present one is bounded by
$$
 V(i)=20(1+i/A)
$$
on live states, and zero on dead ones. Indeed $1+(V(o_i)+V(i-A))/2\le V(i)$, even if both successors are charged their affine upper bounds. That affine expression is nonnegative for every possible child. Induct first for truncated lifetimes and pass to the limit.

At date 320 and upon leaving the range $i\le24A$ charge this entire bound, including any dates before $s$. Within the range take zero for dead states and for live states compute backwards
$$
 E_j(c,i)=\mathbf1_{j\ge s}
 +\tfrac12(E_{j+1}(5c,i-A)+E_{j+1}(5(3c+1),o_i)),
$$
with residues reduced modulo nine, rounding each result **up** to a multiple of $2^{-48}$. At the first date the interval of parameters mapping to a live index $i$ has length
$$
 \min(13,v_i/g)-\min(13,v_{i-1}/g).
$$
Sum these lengths times $E_1(8,i)/2$, accounting for the odd first step. This gives upper integrals $5.1876660097$ and $0.5464150832$ respectively (rounded upwards). Multiplying by $f$ and adding the three boundary charges gives $0.9005074073$ and $0.0948275912$.

## 4. Completing the product

[check_balance.py](check_balance.py) exhausts $2\le x\le M$. For each $x$ it iterates to the first lower launch and appends that launch's already computed time and odd count. It checks by integer cross multiplication that every product to 1 in this range is at most
$$
                 \rho_*=\rho(993)=2^{61}/(993\cdot3^{32}).
$$
The maximum shortcut time and odd count found were 351 and 208. For a partial segment the product can only be smaller or equal. The segment cannot continue past 1 under the input restriction.

Split at the first value at most $M$. The first row follows from $\rho_*\exp(0.9005074073/3)$. For the second row first split at $D$. The intervening portion above $M$ after this entry contributes at most $2456/M$ to the reciprocal sum under the extra hypothesis. The result is bounded by $\rho_*\exp((0.0948275912+2456/M)/3)$. The script uses exact fractions before reporting the decimals, with a geometric upper tail for the exponential after Taylor degree 12.

The first row has no dependence on a large external record. Neither row applies to indefinitely repeated inputs. In particular this cannot bound the product over repeated laps of a cycle.

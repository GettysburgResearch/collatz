# Correlation against polynomial phases of the actual input bits

**PROPOSED.** A small change of representation in a prediction bound can destroy it. Here the tested variables are the **native binary digits of the launch**, with no parity advice. The key is to keep the odd count as an auxiliary output in a degree induction. A high input block changes the arriving state by a power of three times that block. Averaging this multiplier over a short period kills the character left after differencing. The proof works for all fixed biases strictly between zero and one.

## 1. Results

Take $T(2v)=v,\ T(2v+1)=3v+2$. Write $Q_n(x)$ for the number of odd departures through n steps. Use $e(u)=\exp(2\pi i u)$. Let $X\in[0,2^n)$ be chosen by giving it n independent departure parities, each one with probability p. The distribution at $p=1/2$ is exactly uniform. Put $Y=T^n X$, $q=Q_n(X)$. For fixed integers $m\ge1,s\ge0$, take a nontrivial character
$$
                 \chi(q,Y)=e(aq/m+bY/2^s) .
$$
Then for every fixed nonnegative integer d,
$$
 \boxed{\quad
   \sup_{\deg P\le d}\left|
      \mathbb E\,\chi(q,Y)\,e(P(X_0,\ldots,X_{n-1}))
                      \right|\longrightarrow 0 .
 \quad}                                                         \tag{1}
$$
Here $X_i$ is binary digit i and P is an arbitrary real multilinear polynomial. Its coefficients can depend on n and there is **no** size restriction. Convergence is uniform for p in a fixed compact subinterval of $(0,1)$. A constant number of input bits can be prescribed with positive limiting probability (or probability bounded below), since the indicator has a bounded expansion in linear phases. This includes leading bit one by [Fourier](FOURIER.md).

Examples:

* On uniform **positive n-bit integers**, no polynomial over $\mathbb F_2$ of any fixed degree in the actual input digits predicts $T^n X\bmod2$ with nonvanishing advantage. Use half the integer lift of the polynomial in (1). The same holds with any constant number of adaptive polynomial queries over any fixed finite residue rings, even with arbitrary postprocessing. The proof below also allows $Q_n$ modulo any fixed integer to be given for free for the parity prediction. Replacing Y modulo $2^s$ by its next s departure letters is a permutation of the cells.
* Arbitrary real phase approximations are included. For example no bounded absolute coefficient sum of such phases correlates by a fixed amount with terminal parity. A real polynomial *threshold* is a different test.
* The proof gives vanishing correlation against products of bounded functions each missing one of a fixed number of specified input blocks. In particular it rules out constant-communication prediction by the corresponding number-on-forehead protocols on these partitions. The blocks need not be balanced.

These are average-case conclusions for the actual map. They complement the real low-degree and two-party results in [PR 248, Parity][pa] and [Prediction][pd]. Degree one over $\mathbb F_2$ already allows the parity of **all** n bits, which has degree n as a real sign polynomial. We do not infer this result from a real low-degree estimate. Conversely (1) gives no general lower bound for threshold circuits.

## 2. A cylinder version

For each fixed number $r\ge1$, partition the n digits into r nonempty consecutive blocks. Let a mask be any product of r complex functions of modulus at most one, with the ith function independent of block i. Call the supremum of the absolute correlation with $\chi$ the discrepancy of the partition for this character and law. The assertion is

> For any finite set of characters as above, the minimum over r-block partitions of the maximum discrepancy tends to zero. The same partition works uniformly over the given range of biases. One may require that the block lengths tend to infinity.

The last requirement means one can choose a sequence of such partitions with minimum block size tending to infinity and maximum discrepancy tending to zero. This implies (1) by using $r=d+1$: each monomial misses at least one block, so the exponential factors upon assigning each monomial to one missed block. The protocol conclusion follows by partitioning a deterministic transcript into products of conditions on what each participant sees. There are at most $2^c$ leaves for c bits. Include the predicting participant's output factor with its own missing block, and average over public or private coins. For prescriptions of a bounded number of native bits at $r\ge2$, each fixed-bit condition can be absorbed into a mask missing a different block.

The case $r=1$ has just constant masks. If $b\not\equiv0\bmod 2^s$, use [Fourier (1)](FOURIER.md) with a fixed number of terminal bits and the free record, which determines q. For a pure count character use the binomial characteristic function. This proves the assertion for one block. This is the only use of the arithmetic mixing theorem in the induction.

## 3. Removing the last block

Fix a high block length K, eventually large but held fixed as $n\to\infty$, and let $l=n-K$. Write $X=x+2^l B$, $0\le x<2^l$, $0\le B<2^K$. Under the biased experiment the marginal for x is the corresponding length-l experiment, with $q_0=Q_l(x),\ t=T^l x$. Exactly
$$
           T^l X=t+3^{q_0} B .
$$
Conditional on x, the weight at B relative to uniform B is
$$
        L(y)= (2p)^{Q_K(y)}(2(1-p))^{K-Q_K(y)},\qquad
                         y=t+3^{q_0}B .
$$
Indeed $B\mapsto y\bmod 2^K$ is a permutation and the next K departure letters are a bijection of this residue. Define the $2^{K+s}$-periodic function
$$
            g(y)=L(y) e(aQ_K(y)/m+bT^K y/2^s).
$$
The correlation for an $(r+1)$-block mask is
$$
   \mathbb E_x F(x)e(aq_0/m)
           \mathbb E_{B\ {\rm uniform}}\;G(x,B)g(t+3^{q_0}B),
$$
with $|F|\le1$ and G a product missing one low block per factor. Cauchy–Schwarz in x removes F and the initial count phase. Expand the square with independent uniform $B,B'$. At each fixed pair, the mask $G(x,B)\overline{G(x,B')}$ is an r-block mask on x. The remaining function
$$
             g(t+3^{q_0}B)\overline{g(t+3^{q_0}B')}
$$
depends only on $t\bmod2^{K+s}$ and $q_0$ modulo the order of three at that modulus. Expand it on this finite group. By the r-block hypothesis, with the low partition chosen for **all** its nontrivial characters, only the constant term contributes up to $o(1)$ uniformly in the masks, biases and pairs. For fixed K the sum of the absolute expansion coefficients is bounded independently of n, even including the weights L. The surviving mask mean has modulus at most one. Thus the squared discrepancy is at most
$$
 \mathbb E_{B,B'}\left|
           \mathbb E_{u,z}\,g(z)\overline{g(z+3^u(B'-B))}
                         \right|+o_{n\to\infty;K}(1),              \tag{2}
$$
where z is uniform modulo $2^{K+s}$ and u uniform over the period, independently. We used translation invariance of the uniform t after fixing u. In particular, taking absolute values has **not** discarded the average over u. The r-block assertion for the constant term is neither needed nor true.

## 4. The finite cancellation

Take $K\ge4$. For $B'\ne B$ put $v=v_2(B'-B)$, with v infinite for equality. If $v\le K-3$ the uniform multiplier $3^u$ makes the shift uniform on two residue classes modulo $2^{v+3}$ inside the group modulo $2^{K+s}$, each with half the mass. Indeed three generates $\{1,3\bmod 8\}$ at every binary precision at least three: its order at precision j is $2^{j-2}$ by repeated squaring, and these are precisely the residues occupied. Multiplying by the odd part just translates these two classes multiplicatively. Conditional on the class and z modulo $2^{v+3}$, the two lifted inputs in (2) therefore have **independent** uniform higher bits.

If the terminal character is nontrivial, the average of g on *every* class modulo $2^K$ vanishes. Its K-step count is fixed and $T^K(y+2^K h)=T^K y+3^{Q_K(y)}h$, with odd slope. Thus all pairs with $v\le K-3$ give zero exactly.

For a pure nontrivial count character, condition on the low $j=v+3$ bits. Uniform higher bits yield independent fair remaining parity letters. The modulus of the resulting conditional average of g is
$$
               L_j\,\theta^{K-j},\qquad
   \theta=|1-p+p e(a/m)|<1 ,
$$
where $L_j$ is the analogous j-step likelihood. Each of the two low inputs has uniform marginal, so the average of the product of the two likelihoods is at most $\kappa^j$ by Cauchy–Schwarz, where
$$
                  \kappa=2(p^2+(1-p)^2)<2,\qquad
                         \mathbb E L_j^2=\kappa^j.
$$
For the remaining pairs $v>K-3$, including equality, use $\mathbb E|g|^2=\kappa^K$. The probability of $v\ge j$ is $2^{-j}$ for $j\le K$. Consequently (2) is bounded in both cases by
$$
    O\left((\kappa/2)^K+
           \sum_{v=0}^{K-3} 2^{-v}\kappa^{v+3}
                                      \theta^{2(K-v-3)}\right)+o(1), \tag{3}
$$
omitting the sum for a nontrivial terminal character. Both $\kappa/2$ and, when used, $\theta$ stay below one uniformly. The sum goes to zero.

Take the limsup in n for each fixed K, then take K arbitrarily large. For a finite character family use the union of the required finite Fourier lists in §3 and the worst bound (3). This proves the induction. To have growing minimum length, at accuracy $1/j$ choose $K\ge j$ and low partitions with lengths at least j, then increase the threshold on n so all estimates hold. Use the resulting choices with j tending to infinity sufficiently slowly. For any constant number of residue queries, expand each leaf condition by finite Fourier inversion, multiply the phases and sum the finitely many leaves. This proves the stated consequences.

**Limit.** This induction keeps the output count modular. If the count is prescribed **exactly**, its random multiplier need no longer range over the period used in (2). In particular, applying this proof unchanged to the rare population with first descent undecided at date $n-1$ would be unjustified. The separate history result in [Predictors](PREDICTORS.md) has a different representation.

[pa]: https://github.com/GettysburgResearch/collatz/blob/d70b95d7dfbcf349e0141cc47b4d5bbe22d4c36b/research/complexity-20261220/landing/PARITY.md
[pd]: https://github.com/GettysburgResearch/collatz/blob/d70b95d7dfbcf349e0141cc47b4d5bbe22d4c36b/research/complexity-20261220/prediction/README.md

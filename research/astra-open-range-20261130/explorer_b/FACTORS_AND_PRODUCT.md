# Joint parity of independent factors and their actual product

**PROPOSED written theorem, elementary apart from the functional CLT.** Take $r\ge2$ independent Haar binary inputs $x_1,\ldots,x_r$ and let $z=x_1\cdots x_r$. Almost surely the true shortcut trajectories from **all $r+1$ starts** are jointly normal: every specified $(r+1)$-tuple of $k$-bit parity words occurs with limiting frequency $2^{-(r+1)k}$. Their centered grade processes have $r+1$ independent Brownian limits. Neither a logarithmic-form estimate nor an external Collatz passage theorem is required.

The same statement holds with $z=F(x_1,\ldots,x_r)$ for an integer polynomial genuinely depending on every parameter. In particular it permits sums or a simultaneous additive and multiplicative combination. The parameters here are independently sampled. The different one-parameter square case is covered in [POLYNOMIAL_DIAGONAL.md](POLYNOMIAL_DIAGONAL.md). The numerical height of the product does not buy extra parameter digits in the ordinary transfer below.

## Normalize the available bits

The $r$ formal partial derivatives of $F$ are nonzero polynomials, so simultaneous nonvanishing at the random binary point has probability one. This uses Fubini and the univariate finite-root property, inductively. On sufficiently fine product cells their valuations $e_i$ are fixed. A convenient choice is to take any large integer $H>2\max e_i+1$ and the local product cell
$x_i=a_i+2^{H-e_i}w_i$ at the point, with independent Haar $w_i$. Because these cylinder lengths exceed the maximal valuation, each $e_i$ is constant on that cell. One can condition on a countable cover of such positive-measure cells; at each cell the conditional law is precisely product Haar in its $w$ coordinates.

Use $H-e_i$ initial raw ticks on arm $i$ and $H$ on the polynomial arm. The expansion
$$
  F(x)=F(a)+2^H\left(\sum_i 2^{-e_i}\partial_iF(a)w_i+2R(w)\right)
$$
has an integral $R$ containing only terms of degree at least two. Indeed every higher term contains at least two factors of divisibility $2^{H-\max e_i}$. All these initial paths have the indicated fixed prefixes, by the parity/residue bijection. Each ordinary coordinate after this prefix is an affine polynomial of its own free variable with odd slope. The transformed output is a polynomial with odd linear coefficient in each variable and even higher coefficients. Hence each next normalized parity after revealing $t$ bits of all parameters is a known sign plus its corresponding free bit on the input arms, or a known sign plus the XOR of **all** $r$ fresh bits on the output arm. For $t\ge1$ this follows from Taylor expansion on a residue cell, and at $t=0$ from the even nonlinear coefficients. In particular any two of these $r+1$ next bits are independent fair bits conditional on the entire past. This does not assert simultaneous independence of all $r+1$ at a single next step.

Let $A_i(t),B(t)$ denote the normalized-arm grades and put $D_i=B-A_i$. The increments of each individual $D_i$ are iid with probabilities $1/4,1/2,1/4$ for $-1,0,1$: their conditional law is constant at every date. It follows, for any fixed $M$, that the empirical occupation of each residue of $D_1$ modulo $M$ tends to $1/M$ almost surely, by the finite irreducible lazy-walk ergodic theorem. Only this one marginal is needed for the whole tuple.

## Two or more shared inputs provide the Fourier constraints

Let $\nu$ be any subsequential weak pathwise empirical law of the $r+1$ normalized current states. Pass to a further subsequence on which the joint empirical grade-residue vector $(D_1,\ldots,D_r)\bmod M$ has a limit $\pi_k$ at each $M=2^{k-2}$, $k\ge3$. Its first-coordinate marginal is uniform. In particular
$$
                         \sum_s\pi_k(s)^2\le 1/M.                     \tag{1}
$$
For instance, in each first-coordinate fiber the sum of squared atoms is at most the square of its total $1/M$.

At frequencies $(u_1,\ldots,u_r,v)$ on the quotient of modulus $q=2^k$, the conditional average of the current character at $t\ge k$ is zero unless
$$
                 u_i+v\,\theta_i\,3^{D_i(t)}=0\bmod q
                          \quad\hbox{for every }i.                    \tag{2}
$$
Here $\theta_i$ is the partial derivative of the normalized output divided by the odd slope of normalized input $i$, evaluated at the *fixed* initial parameter tuple on the path. On the current common parameter cell it is already known modulo $2^k$. This follows by applying the native affine formula on each arm and Taylor expanding the input polynomials at the low representative: all their higher terms in the remaining $r$ free variables are divisible by $2^t$ after the $t$ shortcut divisions. Conditional averaging over the independent high parts imposes all $r$ equations. The empirical character averages can be replaced by their conditional ones with pathwise $o(1)$ error, by delayed bounded martingale differences split into the $k$ time classes as in [the affine proof](AFFINE_JOINT_NORMALITY.md).

At a primitive character $v$ must be odd for (2) to hold, since otherwise every $u_i$ is even. Fix this odd $v$. As the grade vector $s\bmod M$ varies, the $r$ corresponding frequencies in (2) are all distinct tuples, by $\mathrm{ord}_{2^k}(3)=2^{k-2}$ and the fact that each $\theta_i$ is a unit. The absolute limit coefficient of the character at that tuple is bounded by $\pi_k(s)$. Summing its square and then summing over the possible $v$ gives
$$
             \sum_{\text{primitive at }2^k}|\widehat\nu|^2
                                     \le q\sum_s\pi_k(s)^2\le4.        \tag{3}
$$
This use of the multiple simultaneous frequency equations is stronger than bounding every coefficient separately. Parseval up to conductor $2^K$ gives collision entropy of the $K$-bit joint word partition at least $(r+1)K\log2-O(\log(K+1))$. Invariance and block subadditivity force maximal entropy at every individual length, exactly as in the affine proof. All subsequential empirical laws are therefore product Haar. Applying the finite extra powers of $T$ needed to bring the individually shifted arms to one common initial clock preserves product Haar and recovers the original synchronized processes.

The $r+1$ normalized next centered bits have conditional covariance matrix exactly $I/4$ because of pairwise conditional independence. The bounded vector martingale functional CLT gives independent Brownian components after grade normalization by $\sqrt N/2$. Finite coordinate-clock adjustments do not affect the process limit; condition on the initial cells and integrate by bounded convergence.

## Ordinary and prime inputs

For independent integer parameters in fixed octaves $(X_i,2X_i]$ with $X_*=\min_i X_i\to\infty$, take $N=N(X_*)\to\infty$. True polynomial values preserve congruences, so the observed frequency table through $N$ dates is determined by the tuple of original residues through $N+k$ digits. At $2^{N+k}=O(X_*)$ their joint law is bounded by a fixed multiple of product Haar on the growing quotient. This transfers joint word normality in probability. At $2^{N+k}=o(X_*)$ the full joint residue law approaches product Haar in total variation and the independent Brownian law transfers too.

For independent uniform prime parameters on the same octaves, the word-frequency conclusion holds without RH at $N\le(1-\epsilon)\log_2 X_*$. Brun–Titchmarsh gives the required fixed-factor domination on the tuple of odd residue classes. Under Dirichlet GRH the Brownian law transfers for $N\le(1/2-\epsilon)\log_2 X_*$ by the total variation of the separate prime laws from uniform odd residues, proved in [the polynomial companion](POLYNOMIAL_DIAGONAL.md#what-transfers-to-positive-ordinary-integers). The repeated-prime event has probability $o(1)$ for fixed $r$ and can be removed. For two primes this gives the full empirical triple table and joint grade fluctuations for the two actual factors and the *same* squarefree product. In contrast with an invariant component mark on a product rectangle, the tests examine synchronized raw trajectories. They impose no restriction on the fates of those trajectories after the indicated clock.

# A four-offset exception forces a drop below a cube root

**P4, PROPOSED written corollary, conditional on PR 245.** This uses [Growth §§1–2, equations (3)–(5)][g] at commit bf3a79dc58091db7afa33a0eac20e9a4a4070137 and all its inputs, including the geometry and the finite exclusions. The new ingredient is the [simple-path packing estimate](PACKING.md). The cited argument gave the square root.

On the odd map $2^{a_i}x_{i+1}=3x_i+1$ with positive odd states and fixed $X=x_0$, put $A_i=\sum_{j<i}a_j$, $C_i=2^{A_i}x_i-3^iX$. Let $\operatorname{sf}$ be the product of primes of odd order. For some $\delta_X>0$, all sufficiently large N and all positive $i<j<l<N$,
$$
 \min_{s>N}x_s\ge x_N^{1/3}
    \quad\Longrightarrow\quad
 \log_2\operatorname{sf}(C_iC_jC_lC_N)\ge\delta_X N.
$$
Thus an exact square would force a strict future drop below the cube root. There is no assumption on the location of the three earlier dates.

If the assertion fails, take a sequence of such quadruples with squarefree log size $o(N)$. [Growth][g] gives a simple trajectory and a subsequence with $z_n=2^{A_n}x_n/3^n$ tending to a finite $\xi>X$ and
$$
                 \limsup\frac{-\log(\xi-z_N)}{\log x_N}<1/60.
$$
Put $L_N=\min_{s\ge N}x_s$. On summing the count in [Packing](PACKING.md) over dyadic octaves,
$$
 \xi-z_N=\sum_{s\ge N}\frac{z_s}{3x_s}
     \ll_X L_N^{H-1}(1+\log L_N)^{-3/2},\qquad
 H=h_2(\log_3 2)<19/20.
$$
The strict entropy comparison can for instance be checked using $\log_3 2>63092/100000$ and monotonicity of binary entropy to the right of half. Raising to integer powers gives $3^{63092}<2^{100000}$ and
$100000^{100000}<2^{95000}63092^{63092}36908^{36908}$.
Thus $L_N\ge x_N^{1/3}$ contradicts the displayed limsup because $(1-H)/3>1/60$.

The existence of such a quadruple on an arbitrary escaping orbit is still open. The corollary only constrains the future if the arithmetic relation is supplied.

[g]: https://github.com/GettysburgResearch/collatz/blob/bf3a79dc58091db7afa33a0eac20e9a4a4070137/research/further-20261216/states/GROWTH.md


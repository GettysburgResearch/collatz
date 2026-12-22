# Exact and approximate degree for the least-ancestor bit

**PROPOSED.** An ordinary incoming comparison has a sharp square-root scale for approximation by polynomials **over the binary field**. Two tools come from the general mathematics in [Anthropic note 207][A]. Its every-frequency theorem gives the low-degree majority result. Its method of measuring errors by a multiplication rank motivates a separate elementary proof at and above the square-root scale. The latter does not need a theorem from the note.

Use $T(2u)=u,\ T(2u+1)=3u+2$ on positive integers. For a deadline $t\ge1$ or $t=\infty$, set
$$
 I_t(y)=\mathbf1\{\exists\,0<a<y,\ 1\le j\le t:\ T^j a=y\}.
$$
A zero means $y$ is its own least positive ancestor. This asks about the launch itself, not the endpoint after moving the launch. In particular the bit need not vanish if Collatz holds.

Let $y$ be uniform in $[2^n,2^{n+1})$, with $n$ free raw bits. Let $\varepsilon_n(d,t)$ be the minimum error probability for a multilinear polynomial over $\mathbb F_2$ of degree at most $d$ in those bits. All assertions are uniform in $t$, including a deadline varying arbitrarily with $n$.

* For $d=o(\sqrt n)$, the best accuracy equals the majority accuracy plus $o(1)$, conditional on [EveryFrequency][EF]. For deadline one this follows already from the note's modulo-three bound.
* **Unconditionally**, $\varepsilon_n(d,t)\to0$ if and only if $d/\sqrt n\to\infty$. In fact at $N=n-2\ge0$,
  $$
      \boxed{\displaystyle
        \varepsilon_n(d,t)\ \ge\
        \tfrac14\,\Pr\{\operatorname{Bin}(N,1/2)<(N-2d)/2\}.}        \tag{1}
  $$
  At $d\le C\sqrt n$ the liminf is at least $\Phi(-2C)/4$, with $\Phi$ the standard normal cdf. Exact computation requires $d\ge(n-2)/2$.

The [earlier analysis][I] obtained a two-atom law for real Walsh degree. The two notions of degree differ.

## 1. Four consecutive launches give a ternary character

For every allowed deadline, $I_t=0$ on multiples of three, since only repeated doublings are available in reverse. On $y\equiv2\bmod3$ one has $I_t=1$ via $(2y-1)/3$. Leave the entire third class arbitrary. For $y=4u+c$ write $b_c=I_t(4u+c)$. Then
$$
      A=(1-b_0)b_2=\mathbf1_{u\equiv0\bmod3},\qquad
      B=(1-b_1)b_3=\mathbf1_{u\equiv2\bmod3}.
$$
Indeed for any $v$ the test $(1-I_t(v))I_t(v+2)$ works precisely on $v\equiv0$. Let $\omega$ be a primitive cube root in $\mathbb F_4$. Hence
$$
              \omega^u=\omega+(1-\omega)A+(\omega^2-\omega)B.
$$
For a degree-$d$ approximation replace the four bits by its restrictions to the indicated raw two-bit suffixes. The result has degree at most $2d$ on the $N$ free bits of $u$, and error at most four times the original error by summing the four conditional error probabilities.

## 2. A rank bound in shifted variables

More generally $G(x)=\lambda\prod_{i=1}^N \alpha_i^{x_i}$ on a Boolean cube over a field, with $\lambda\ne0$ and all $\alpha_i\notin\{0,1\}$. Suppose $P$ has degree at most $e$. Multiplication by $G-P$ in the algebra of functions on the cube has rank equal to the number of errors, by the point basis. It is injective on polynomials of degree at most $k$ whenever $2k+e<N$.

To see this, take the multilinear representative of $Gx_S$ for $|S|\le k$. It is
$$
    \lambda\left(\prod_{i\in S}\alpha_i x_i\right)
                 \prod_{i\notin S} (1+(\alpha_i-1)x_i).
$$
After the invertible formal variable change $z_i=1+(\alpha_i-1)x_i$, all monomials have degree at least $N-k$ in $z$. Every output of multiplication by $P$ on this subspace has degree at most $k+e$ in $z$, since reducing powers on the Boolean cube before changing variables only lowers degree. Thus equality of the two outputs makes both zero, and $G$ has no zeros. The rank is at least $\sum_{i<(N-e)/2}\binom Ni$. This argument also works for $e\ge N$ with the empty bound. Take $\alpha_i=\omega^{2^{i-1}}$, include the fixed high bit in $\lambda$, and use §1 to obtain (1).

## 3. Approximation by a fixed trit depth

Here are details of the elementary cutoff from [PR 248, Ancestors §2][I] so the uniformity in the incoming deadline is explicit. For fixed $J$, at sufficiently large $y$ every test $I_{\min(t,J)}$ is a function of $y\bmod3^J$. Indeed a candidate parity word of length $j\le J$ with $q$ ones requires the parent $(2^j y-D)/3^q$ to be integral. Here $D\ge0$ is the affine intercept numerator. The congruence suffices for following the word by backward division, or by the parity bijection. For all sufficiently large $y$ positivity is automatic and the comparison with $y$ is decided by $2^j<3^q$.

The probability of a discrepancy with $I_t$ is at most
$$
             O(2^{-(1-H)J})+o_n(1),\qquad
       p=\log_3 2,\quad H=h_2(p)<1,                              \tag{2}
$$
where $h_2$ is binary entropy in bits. For a discrepancy choose a witnessing path and retain the segment from its last state $a<y$ to $y$. Its length $j$ still exceeds $J$, one has $y/2\le a<y$, and each subsequent state through arrival is at least $y$. Thus for $s=\min(j,n)$ the count satisfies $3^{Q_s}\ge2^{s-1}$ for large $n$ by multiplying the step ratios, since the additive corrections cost at most $(1+2/(3y))^n<2$. There are $O(2^{Hs})$ such words by the binomial bound. For $j\le n$ each word restricts $y$ to a single class modulo $3^{Q_s}\ge2^{s-1}$. Summing gives the first term.

For $j>n$ there are $O(2^{Hn})$ starts $a<2^{n+1}$ by the first $n$ parities. Outside exponentially small probability, $T^n y<y/2$ since $Q_n(y)$ is a fair binomial and the additive remainder is at most $(3/2)^n-1$. Consequently the first strict drop below $a$ is after $j$ but by $j+n$. Its date is fixed by $a$, hence each such $a$ permits at most $n$ endpoints. This completes (2).

## 4. Upper bound and the low-degree majority result

For fixed $M=3^J$, write $y\bmod M$ as a constant plus the weighted binary sum $S=\sum a_i x_i$ with $a_i\in[1,M-1]$ representing $2^i\bmod M$. For a power of two $D$, any function of $S\bmod D$ has binary degree at most $D-1$. Indeed duplicate input $x_i$ exactly $a_i$ times. The binary digit at $2^j$ of the weight is the elementary symmetric polynomial of degree $2^j$ modulo two, by extracting that coefficient from $(1+z)^S$ in characteristic two. Multilinearize any function of the low digits. Substituting the duplicates cannot raise degree. Choose $D$ just below or equal to $d+1$ among powers of two. On the $D$ consecutive integers nearest the mean, $S\bmod D$ identifies $S$. The error is $O(nM^2/D^2)$ by the variance bound for large $D$. First let $n$ grow with $d/\sqrt n\to\infty$, then increase $J$ in (2).

For the opposite regime use [note 207, Theorem 3.1][EF] as a stated input. For fixed $J$ and each nontrivial frequency $r\bmod M$, condition outside the indices $i$ divisible by the order of two modulo $M$. There remain at least $n/M$ independent bits of coefficient one. The conditional correlation magnitude of $(-1)^P$ with $\exp(2\pi i r y/M)$ is at most
$$
           \cos\big(\pi/(MD)\big)^{n/M},
$$
where $D\ge2$ is the smallest power of two exceeding $d$. The frequency $r/M$ has distance at least $1/(MD)$ to the nearest multiple of $1/D$. Thus this bound tends to zero for $d=o(\sqrt n)$. Finite Fourier expansion gives asymptotic decorrelation from the centered sign of every periodic approximation, uniformly over its truth table at fixed $J$. By (2) the same holds for the original test. The constant part of the sign contributes at most the majority advantage, proving the claim.

No independent replay of the note's Lean proofs is assumed. The elementary lower and upper estimates in §§1–4 do not use its correlation theorem.

[A]: https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound
[EF]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound/lean/ModThree/Statements.lean
[I]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/coupled/ANCESTORS.md

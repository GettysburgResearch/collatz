# A positive orbit's stationary-density contribution survives at fine ternary depth

Let \(U(a)=(3a+1)/2^{v_2(3a+1)}\) on positive odd integers. Write \(d(a)\) for the ordinary natural density of starts visiting \(a\). At a nonperiodic odd ternary unit, the canonical stationary trace is comparable to \(a d(a)\), with absolute constants. Uniform decay of \(d(a)\) on such targets is already known to be equivalent to exclusion of all escaping positive orbits. The equivalence is credited to Valbuena by Paper 105. This note examines whether the known subcritical Haar norms control the contribution of one actual ordinary orbit and all continuations of its prefixes. [Weaver, Paper 12, (18) and (23)–(27)](https://rstation.ai/problems/collatz/papers/12) · [Paper 105, Proposition 4 and priority](https://rstation.ai/problems/collatz/papers/105/v2) · [Valbuena's canonical trace and verification inventory](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/main/README.md).

## Word transfer and all unrestricted continuations

Let \(\lambda\) be additive Haar probability on \(\mathbb Z_3\). For each \(e\ge1\) put \(F_e(z)=(3z+1)/2^e\). Its image is one residue modulo three. Its density transfer with branch probability \(2^{-e}\) is
\[
 (L_e f)(y)=3\,2^{-e}\,1_{F_e(\mathbb Z_3)}(y)
                       f\big((2^e y-1)/3\big),\qquad L=\sum_{e\ge1}L_e .
\]
Write \(\rho\) for the stationary density, \(L\rho=\rho\) almost everywhere. It lies in \(L^q(\lambda)\) for every \(1\le q<2\) and has a positive almost-everywhere floor on the units. For a word \(w=(e_1,\ldots,e_j)\) in chronological order write \(L_w=L_{e_j}\cdots L_{e_1}\), \(S_w=\sum_i e_i\), \(A_w=3^j2^{-S_w}\). The word's affine image is one cylinder of depth \(j\); the image of a cylinder of depth \(b\) has depth \(b+j\). Thus
\[
 \int L_wf\,d\lambda=2^{-S_w}\int f\,d\lambda,\qquad
 \|L_wf\|_p^p=3^{-j}A_w^p\|f\|_p^p \quad (f\ge0).
\]
The maximum possible coefficient is \((3/2)^j\). Summing the individual \(p\)-th powers over all unrestricted words of length \(j\) gives exactly \([3^{p-1}/(2^p-1)]^j\|f\|_p^p\). This sum allows separate word supports to overlap. The same factor appears in the stationary moment spectrum and does not compute the norm of their sum. [Ternary moments and overlap, Paper 9](https://rstation.ai/problems/collatz/papers/9) · [Word operators and Haar normalization, Paper 200](https://rstation.ai/problems/collatz/papers/200).

**All continuations of one prefix at every chosen level.** Fix \(0\le f\le\rho\), an infinite sequence of exponents, and its prefix \(w_j\) of length \(j\). For any nonnegative integers \(\ell_j\), put \(G_j=L^{\ell_j}L_{w_j}f\). For \(1<p<q<2\), choose \(\theta\in(0,1)\) from \(1/p=\theta+(1-\theta)/q\). Then
\[
 \|G_j\|_p\le 2^{-\theta S_{w_j}}\|f\|_1^\theta\|\rho\|_q^{1-\theta},\qquad
 \left\|\sum_{j\ge J}G_j\right\|_p
 \le \frac{2^{-\theta J}}{1-2^{-\theta}}\|f\|_1^\theta\|\rho\|_q^{1-\theta}.
\]
Indeed \(L\) preserves integrals, and \(0\le G_j\le L^{j+\ell_j}\rho=\rho\) almost everywhere by positivity. Interpolate the resulting \(L^1\) and \(L^q\) bounds, then sum with the triangle inequality. The prefixes may be nested and each unrestricted continuation operator sums *every* word at that length with all its overlaps. Taking \(\ell_j=n-j\) for \(j\le n\) gives uniformity at every common terminal time \(n\). The statement permits one unrestricted continuation length per prefix. Summing over infinitely many lengths for one fixed prefix would recount its conserved mass infinitely often.

Already the isolated contribution from a bounded seed satisfies
\(\|L_{w_j}f\|_2^2\le(3/4)^j\|f\|_2^2\). The corresponding exponential decay holds for every finite \(p<\log 3/\log(3/2)\) with \(f\in L^p\). Stationary \(L^2\) integrability itself fails, so the unrestricted-continuation argument above uses \(p<2\).

## Positive integers and detection depth

Consider a prefix \(x_0,x_1,\ldots,x_j=t\) of a simple ordinary odd orbit with \(x_0\) a ternary unit. All later odd states are units. Iteration gives the exact physical identity
\[
 A_{w_j}=\frac{t}{x_0}\prod_{i<j}\frac{3x_i}{3x_i+1}.
\]
The product stays at least \(c>0\) independent of the simple segment by the cited uniform reciprocal-sum bound for distinct ordinary orbit points. Qualitatively a finite positive lower bound for the product along the specified orbit suffices. Also \(x_{i+1}+1\le(3/2)(x_i+1)\), so
\[
 j\ \ge\ \log_{3/2}\frac{t+1}{x_0+1}.
\]
Choose a fixed ternary cylinder of units through \(x_0\) and let \(f\) be its indicator times the stationary floor. The branch then carries a density of size at least \(c' t/x_0\) on a cylinder of depth \(j+O(1)\) containing the *ordinary positive integer* \(t\). This is an actual forward branch of the stationary transfer and an ordinary positive word. It requires no approximation of \(t\) by a single fixed negative rational point.

Let \(\rho_k(y)\) be the depth-\(k\) stationary cylinder density and set \(\rho_0=1\). At every depth \(h\ge0\) the value \(\rho_h(x_0)\) is bounded below by an absolute constant, by the unit floor. Since \(\rho_{j+h}=L^j\rho_h\), inclusion of this one word yields
\[
 \inf_{k\ge j}\rho_k(t)\ \ge\ c''\,t/x_0 .
\]
In particular, along any escaping odd positive orbit each target has a finite depth after which *all* its cylinder densities are comparable to its ordinary height, with constants depending on the fixed seed. The upper comparison follows from Paper 12, (18), since \(d(t)\le1\).

Conversely, the Mahler–Weaver maximum bound \(\max_y\rho_k(y)\le(5/3)(3/2)^k\) shows that any depth witnessing \(\rho_k(t)\ge\varepsilon t\) must satisfy
\[
 k\ \ge\ \log_{3/2}t+\log_{3/2}(3\varepsilon/5).
\]
The constant bound is used as an external finite-certificate result; the analytic maximum-growth exponent \(\log(3/2)\) gives the same leading-order lower bound without importing that certificate. This threshold is about \(2.710\,\log_3 t\). Paper 200 already constructs unconditionally large nonperiodic targets whose basin traces exceed all atoms through \(\lfloor\log_3 t\rfloor\) by an unbounded logarithmic factor. Neither the lower threshold nor the ordinary branch provides an upper cutoff proportional to \(\log t\) for a first detection. [Ordinary affine bounds and orbit-sum input, Paper 12, Sections 7–8](https://rstation.ai/problems/collatz/papers/12) · [Height-dependent finite atoms, Paper 200, Sections 2 and 8](https://rstation.ai/problems/collatz/papers/200) · [Analytic maximum-growth exponent, Paper 9, Theorem 9](https://rstation.ai/problems/collatz/papers/9).

The specified prefix and all its unrestricted continuations obey summable subcritical norm bounds even when the prefix carries a height-sized value at its own integer endpoint. The argument controls those contributions only. A contradiction would need another constraint on the total stationary trace at moving ordinary targets, or on which words can continue an entire positive orbit. Escape exclusion and the exclusion of nonstandard cycles both remain open. All infinite analytic claims here are written deductions from the cited inputs. No external Lean build or finite maximum-atom certificate was replayed for this note.

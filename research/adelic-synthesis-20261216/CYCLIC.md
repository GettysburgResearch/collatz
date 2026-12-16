# Why full cyclic time addition still cannot overspend

**PROPOSED.** The all-leg determinant barrier applies to *every* full cyclic time-sum tensor on any nonzero integer list, even if some Fourier coefficients vanish. The same conclusion holds on finite abelian groups. Neither a conjecture on the distribution of iterates nor a transcendence theorem is required. We refer to [Diagonal](DIAGONAL.md) for the axioms.

## 1. Rectangular maps

Let the d factors $G_i$ of Diagonal have m independent columns but possibly more rows, with entries in a number field K. For a finite place v define
$$
 c_v(G)=-\log\max_{|I|=m}|\det G_I|_v
$$
using row subsets. For a complex embedding $\sigma$ define
$$
 C_\sigma(G)=\tfrac12\log\det((\sigma G)^*(\sigma G)).
$$
Over the local DVR the rectangular Smith decomposition has m nonzero entries and can be projected to those coordinates and reinserted integrally. Their valuations sum to $c_v$, by the maximal minor ideal. Thus Diagonal (1) applies with the negative log determinant replaced by $c_v$. At infinity the rectangular singular value decomposition gives the same argument with $C_\sigma$. For each factor choose one nonzero maximal minor. Its log size at infinity is at most $C_\sigma$ by Cauchy–Binet, and its negative log size at a finite place is at least $c_v$. The product formula gives
$$
 \sum_v n_v c_v(G)\le [K:\mathbb Q]^{-1}\sum_\sigma C_\sigma(G)
$$
with $n_v=[K_v:\mathbb Q_p]/[K:\mathbb Q]$ and the sum on the left over finite places. Hence the same global margin $\frac12\log m$ holds with independent rectangular columns.

## 2. A Fourier refinement

Let A be a finite abelian group of size N and $y:A\to\mathbb Z$ nonzero. Use d legs, $d\ge2$, with all N indices on **each** leg. Put
$$
 T(t_1,\ldots,t_d)=y(t_1+\cdots+t_d),\quad
 a_\chi=N^{-1}\sum_{t\in A}y(t)\overline{\chi(t)},\quad
 J=\{\chi:a_\chi\ne0\},\quad m=|J|.
$$
Work over a cyclotomic field containing the characters. The character matrix restricted to J has orthogonal columns of norm $\sqrt N$. Fourier inversion is exactly a transformed diagonal with that matrix on each leg, multiplying the first leg's columns additionally by $a_\chi$. The archimedean volume is unchanged across embeddings after summing the log magnitudes, since all embeddings permute J and the coefficients. Thus
$$
 \lambda^{-1}\sum_p\mathbb E\ell_p
 \le \tfrac d2\log N+\frac1m\sum_{\chi\in J}\log|a_\chi|.
$$
Since $\|T\|_F^2=N^d\sum_{\chi\in J}|a_\chi|^2$, writing $p_\chi=|a_\chi|^2/\sum_{\psi\in J}|a_\psi|^2$ gives
$$
 \boxed{\quad h_\infty(T)-\lambda^{-1}\sum_p\mathbb E\ell_p
   \ \ge\ \tfrac12\log m+\tfrac12 D_{\rm KL}(\mathrm{Uniform}(J)\,\|\,p).
 \quad}                                                         \tag{1}
$$
This is a lower bound for slack. Spectral concentration only *increases* this guaranteed margin. No Fourier transform over a residue field of characteristic dividing N was used. Its bad primes are included in the maximal minor costs.

## 3. Ordinary orbit and boundary

For an odd cycle take A cyclic of the odd period and y the actual sequence of heights. The same estimate holds for any other nonzero integral observation of the cycle, including halving counts, truncated binary words, ternary words or rounded logarithmic phases. A nonconstant positive list has at least two Fourier modes. The conclusion also holds on a finite escaping segment artificially wrapped into a circle, without asserting a valid recurrence across the seam.

This rules out violating the simultaneous comparison by a direct estimate on the **whole** time-sum array, regardless of how high its slice rank is. It leaves open bounding the rank from above by an independent construction and contradicting [the lower bound on one orbit](rank/HANKEL.md). For a truncated table, the restricted Fourier columns can be dependent, and the rectangular argument then fails. Simply padding the truncated observation and applying (1) to the larger tensor does not justify subtracting local and global costs for the padded part.

# Interpolation at the common zero

**Proposed written result.** Assume the hypotheses in [Curve4](../words/CURVE4.md), and use its notation for a hypothetical sequence on a curve in the remaining case of [Mixed](MIXED.md). We obtain

\[
                    \boxed{\deg P_3=b\ge 26.}                  \tag{1}
\]

The interpolation obstruction below works at arbitrary degrees. The finite check applies it through degree 25 and leaves larger degrees open. This is a degree constraint on a possible parametrization of the normalized prefixes. It gives no upper bound for the degree and no contradiction to escape in general.

Write \(M_i=1-P_i/X\), \(d_i=\deg P_i\), \(m_i=\operatorname{ord}_0P_i\), \(e_i=d_i-m_i\) for \(0\le i\le3\). Recall that the degrees and orders are strictly increasing, the \(M_i\) have product a polynomial square and \(M_i(0)=1\). Use the matching of Curve4 §2. Choose the same matching at conjugate roots. Then there are real polynomials \(D_{ij}=D_{ji}\) with constant term 1 and degree \(q_{ij}\) such that
\[
                M_i=D_{ii}^2\prod_{j\ne i}D_{ij}.                \tag{2}
\]
The choice at each root first uses all possible loops, then pairs the remaining odd occurrences.

## 1. A test using Laurent monomials

Take a nonempty finite list of integer vectors \(u\in\mathbb Z^4\) whose entries have the same parity within each vector. Set

\[
  l_{ij}=\min_u (u_i+u_j)/2,\qquad
  h_u=\tfrac12 d\cdot u-\sum_{i\le j}q_{ij}l_{ij},\qquad H=\max_u h_u .
\]
These are integers by (2). Put \(G=\prod_{i\le j}D_{ij}^{-l_{ij}}\). As formal series at zero,

\[
   U_u=G\prod_i M_i^{u_i/2}
      =\prod_{i\le j}D_{ij}^{(u_i+u_j)/2-l_{ij}} .
\]

Here all powers use the branch with constant term 1. The last expression shows that each \(U_u\) is a polynomial of degree exactly \(h_u\).

For \(s\in\mathbb Z_{\ge0}^4\) write \(u^s=\prod u_i^{s_i}\) with \(0^0=1\). Consider rational coefficients \(a_u\). Either of the following conditions is impossible.

* Exactly one \(h_u\) equals H, its coefficient is nonzero and \(\sum a_u u^s=0\) for every \(m\cdot s\le H\).
* For some \(K>H\), among the moments \(\sum a_u u^s\) with \(m\cdot s\le K\), exactly one is nonzero, of weight K.

Indeed set \(w_i=\tfrac12\log M_i\), a formal series of order precisely \(m_i\). We have

\[
       \sum a_u U_u
           =G\sum_s (\sum a_u u^s)\prod_i\frac{w_i^{s_i}}{s_i!}.
\]
In the first case the left side has degree H while the right side vanishes through order H. In the second case the right side has order exactly K, again impossible.

For an additional necessary condition omit the requirement of a unique largest degree. For any rational \(H_0\) and integer lower bounds \(l_{ij}\), take points with \((u_i+u_j)/2\ge l_{ij}\) and \(d\cdot u/2\le H_0+\sum q_{ij}l_{ij}\). Then

\[
     \#\{d\cdot u\}\le
        \#\{s\in\mathbb Z_{\ge0}^4:m\cdot s\le H_0\}.            \tag{3}
\]

Choose one representative for each distinct value. Any excess over the right side gives a nonzero linear dependence of their moment rows through weight \(H_0\). After discarding zero coefficients the largest degree is unique and bounded by \(H_0\). This contradicts the first test.

## 2. Real roots

Use \(F_i(s)=P_i(\tau s)/\xi\) and \(\lambda=X/\xi\in(0,1)\) from Curve4 §3. Then \(F_i(1)=1\). For a single label drop its index and put \(g=e-q_{ii}\). Let \(a,b',c\) be the numbers of roots of odd multiplicity of \(F=\lambda\) in the intervals \((0,1),(1,\infty),(-\infty,0)\), respectively. Thus a is odd. Let \(l=q_{ii}\bmod 2\). We use

\[
             g\ge a+b'-1+
           \begin{cases}
              c+l & m\text{ odd},\\
              |c+l-1| & m\text{ even}.
           \end{cases}                                         \tag{4}
\]

To prove (4), let \(l_+,l_-\) be the numbers of loops at positive and negative roots. From the derivative degree subtract the \(m-1\) zeros at 0 and all loops, including complex ones. This leaves g. At a real root of multiplicity v, the remaining derivative multiplicity is \(v-1-\lfloor v/2\rfloor\). Count also the derivative zeros between successive distinct roots on each side. This costs \(a+b'+l_+-1\) on the positive side and \(c+l_--1\) on the negative side if that side has roots. If m is odd and both sides have roots, F starts with negative values on one side, costing an extra derivative zero before its first root of \(F=\lambda\). If m is even and the negative side has no root, one extra zero is also needed. Either F starts with negative values on the positive side or it starts positive on the negative side and must turn there since it is unbounded and avoids \(\lambda\). Thus the bound with \(l_+\) added to the first term and \(l_-\) in place of l holds. Moving \(l_+\) into \(l_-\) can only decrease this bound. Replacing the sum by its parity l also preserves the inequality.

For \(g=0\) it follows that \((a,b',c)=(1,0,1-d\bmod 2)\), where the third entry means \(1-(d\bmod 2)\). In particular odd m rules out odd \(q_{ii}\). Use \(d=m+q_{ii}\) in this case.

An index with \(e_i\le1\) and \(g_i=0\) will be called an anchor. By Curve4 §3, there is at most one. At an anchor, either the polynomial is the monomial \(s^{m_i}\) or
\[
             F_i=s^{m_i}(1+z_i(s-1)),\qquad 0<z_i<1 .
\]
In both cases the sample points approach 1 from below. The derivatives \(F_j'(1)\) are nonincreasing with the index. At any other index with \(e_j=1\), write the same formula with parameter \(z_j\ne0,1\). For an earlier index \(z_j>1\), and for a later index \(z_j<0\), by comparing \(m_j+z_j\) to the anchor derivative. In the first case \((a,b',c)=(1,0,m_j\bmod 2)\) and in the second case \((a,b',c)=(1,1,1-(m_j\bmod 2))\). This follows by considering signs on the three intervals and the single nonzero critical point.

An earlier index of this form cannot share a root in \((0,1)\) with the anchor. Indeed with the monomial parameter taken as zero and \(h=m_i-m_j>0\), such a root s would give
\[
 h\le z_j-z_i=(1-s^h)\big(1/(1-s)-z_i\big)\le h.
\]
The last inequality is strict except at \(h=1,z_i=0\), which would give \(z_j=1\).

To test these conditions, assign to every nonloop pair its three numbers of real matched roots. Their sum is at most \(q_{ij}\) and has the same parity, by conjugation. The three counts at a label are the sums of the incident counts. It suffices to keep each edge count modulo two in each interval. Subtracting two preserves the necessary parity and can only weaken (4), and it does not alter any prescribed label count since each such count is at most one.

## 3. Exact replay

[check_moments.py](check_moments.py) and [moments.jsonl](moments.jsonl) use only integer arithmetic. In addition to the real tests above the enumeration uses (3)–(6) and the clock relaxation of [Curve4](../words/CURVE4.md), and (1)–(2) of [Gaps](../words/GAPS.md). The bound on the multiplicity at \(\tau\) in the clock test may also be capped at \(e_i+e_j+1\). In fact \(P_j-P_i\) has at most \(e_i+e_j+2\) monomials. At a nonzero point a nonzero polynomial with r monomials has multiplicity at most \(r-1\), by applying \((T\,d/dT)^k\) for \(0\le k<r\) and using a Vandermonde determinant. The order generator uses \(\sum_{i<3}d_i\ge 2m_3-d_3\), since label 3 has at most \(e_3\) loops.

The resulting 61 arrays each have a certificate of one of four types. In each, the first list consists of d, m, then q in lexicographic order of pairs \(i\le j\), followed by the type, the vectors u and any extra data. A moment matrix has rows u and columns s, with entries \(u^s\). The first two types check full column rank modulo 65521, sufficient for full rank over the rationals. The others use explicit integer coefficients. In the second and fourth types K is the smallest jet weight strictly above H.

| Type | Count | Check |
| --- | ---: | --- |
| 1 | 15 | The rows other than the unique top one span all moments through H, so reproduce the top row. |
| 2 | 30 | The rows span all moments through K, so isolate one column of weight K. |
| 3 | 14 | Verify a dependence through H with nonzero coefficient at the unique top degree. |
| 4 | 2 | Verify a combination isolating a specified moment of weight K. |

By §1 every surviving array is impossible. This gives (1).

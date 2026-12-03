# Strict fourfold odd spread through a 77,000,000-bit minimum

Every nontrivial positive ordinary cycle with least odd state \(s\le2^{77,000,000}\) has greatest odd state \(M>4s\). This extends the [strict fourfold theorem through 65,536 bits](EXACT_FINITE_FOUR.md) using 75 further finite lattice certificates and the [directly checked continued-fraction prefix](../cycles/LONG_CLOCK_EXCLUSIONS.md). The result places no restriction on native valuations.

Take the same four consecutive segments, their quantization, and the ordinary source count
\[
                       p\le 6(n+1)E\,(L_0L_1L_2L_3)^{1/4}.
\]
For a slab \(2^{z_0}\le s\le2^{z_1}\), the [long integer replay](check_long_exact_four.py) chooses its segment length \(l\) by a rational upper approximation to \(z_1/(3\log_23)\), rounded up and increased by three. Put \(n=4l\) and \(h=\lfloor n\log_23\rfloor-z_1-1\). The rational bracket certifies all floors used here. Every signed numerator difference has magnitude at most \(D_0\le5l3^{l-1}<2^d\), where \(d=\lfloor l\log_23\rfloor+1+\operatorname{bitlength}(2l)\). If \(t\) matched pairs lie inside a segment, \(t>.415l-1.415\), and
\[
         \log_2 E = l\log_2 6-t\log_2(12/5)< 2.063l+3.
\]

For segment \(i=0,1,2,3\), set \(m_0=\lfloor(4-i)l\log_23\rfloor\), \(v=(i+1)l\). All actual binary moduli \(2^m\) have \(m_0\le m\le m_0+2\). On the first segment the replay checks \(3^v B+D_0<2^{m_0}\) even at the greatest admissible residue bound \(B\). The ternary decoder gives \(L_0=1\). On the last it checks \(m\le h\), so \(L_3\le1+2\lfloor D_0/2^{m_0}\rfloor\).

For each of the two middle segments, enlarge the lattice once for the entire range of \(m\). Every admissible difference satisfies \(D\equiv-3^v Z'\bmod 2^{m_0}\), and \(Z'\) ranges over an interval of fewer than \(2^k\) integers, \(k=m_0+4-h\). Apply the rational-grid count in the [finite proof](EXACT_FINITE_FOUR.md), with modulus \(2^{m_0}\) and \(e=|q(3^v\bmod2^{m_0})-a2^{m_0}|\). Writing \(q_b,e_b\) for binary bit lengths, this gives
\[
 \log_2 L_i\ \le\ 1+\max(0,k-(q_b-1))
       +1+\max(0,q_b+2+\max(d,e_b)-m_0).
\]
The accelerated [half-GCD helper](../cycles/large_cf_approximants.py) produces the candidate fractions. The consumer explicitly verifies their coprimality via the neighboring determinant or a greatest common divisor, checks \(1\le q\le2^k\), and calculates the residual by exact multiplication. The grid estimate is valid for any such candidate. Its correctness does not require optimality of the approximation.

For the first part of the range, either \(p\ge\sqrt{s}\), or \(p\le2^{33,554,432}\) and the long continued-fraction estimate applies. In the upper part the lattice calculation establishes \(p<2^{33,554,432}\) directly. The prefix gives \(|A/p-\log_23|>1/(14,465,969p^2)\), while the native product bounds the same error by \(1/(2s)\). Thus \(p>2^{-12}\sqrt{s}\) wherever the prefix is needed. Every slab instead has \(\log_2p<z_0/2-12\).

The replay joined \([65536,72089]\) through \([75,770,875,77,000,000]\) in binary logarithm. On the final slab \(l=16,193,867\), the four bounds on \(\log_2 L_i\) are \((0,20,20,28)\), and the computed upper bound on \(\log_2 p\) is \(33,407,997\). The next partial quotients for the stated clock-denominator range were checked independently of this source count. [Direct quotient certificate](../cycles/check_long_cf_prefix.py) · [Pinned external half-GCD implementation](https://github.com/jamescwoods/effective-diophantine-constants/blob/8f245373ce2844e07093c05d4575e7faf99ef2eb/audit/myhgcd.py)

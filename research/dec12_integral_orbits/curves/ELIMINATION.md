# Exact recovery from a short suffix, with changing block lengths

**Proposed elementary theorem.** On a long sequence of shortcut
Collatz blocks, a small list of corrections can force the boundary
state to be determined by its last few blocks. We give effective
bounds when the clocks of the blocks are close to multiples of a
common pair. They may drift away from one another by an unbounded
amount over the full path. The number of distinct corrections can
grow exponentially in block length, provided their integer span
has a short description as specified below.

Here is a special case, with all constants deliberately loose.
Let \(r\ge1,\ s=r+1\). Choose any r binary words of length L with
\[
 6^s \log_2(10^{10}s^6) < L,\qquad
 \left|q_i-q\right|\le \frac{L}{10^6s^2 6^s},
 \qquad q\log_2 3\le (1+1/(2s))L,                                \tag{1}
\]
where q is a common nonnegative integer and \(q_i\) counts ones.
An actual parity prefix tiled by these words from
\(1\le x_0\le 2^L\) must repeat a boundary state if the number
of blocks exceeds
\[
                    64s^2 + 64s + r^{64s^2}.                       \tag{2}
\]
In fact, aside from an initial and final margin, the last
\(64s^2\) words determine each boundary state on this path.
For instance one can let \(r=\lfloor c\log L\rfloor\)
for any fixed \(0<c<1/\log 6\) and take all counts within one
of \(\lfloor L/\log_2 3\rfloor\). This gives a quantitative
restriction even for growing dictionaries and arbitrary order.

See [BLOCKS](BLOCKS.md) for much smaller constants for two equal
grades. Compare [PR 237, TILES](https://github.com/GettysburgResearch/collatz/blob/9649e4d5/research/delayed-parity-20261212/escape/TILES.md)
for the unrestricted bounded-dictionary result using the Subspace
Theorem. We will instead eliminate one integer label at a time
by multiplying a short part of a formal series by a polynomial.
Even when the first nonzero coefficient lies far from the start,
the elimination costs depend only on the clocks near that coefficient.

[Elimination.lean](Elimination.lean) verifies the tail budget,
the dimension and norm inequalities, the forced integer zero and
the evaluated row update. The polynomial construction and the
passage to a suffix are written proofs.

## 1. Statement with parameters

Use \(x\mapsto x/2\) on evens and \(x\mapsto(3x+1)/2\) on odds.
Let \(x_i\) be the state at the start of block i, numbering from
zero. For m blocks the equations are
\[
          2^{\ell_i} x_{i+1}=3^{q_i}x_i+C_i,\qquad 0\le i<m .
\]
Here the length, odd count and correction are determined by
the word, and \(0\le C_i<3^{\ell_i}\) by comparison with the
all-odd affine composition. We use only the equations and
integrality of the states.

* Take integers \(s\ge2,\ Z\ge1,\ H\ge1\). Suppose there is a
  positive odd M and a vector b of s integers of magnitude at most
  \(2^{ZL}\), with
  \[
            M x_0=b\cdot a_*,\qquad
            M C_i/3^{q_i}=b\cdot a_i .
  \]
  All a-vectors have integer entries of magnitude at most H.
  Thus individual labels as well as short linear combinations
  are allowed.
* Choose integers \(L\ge1,\ q\ge0,\ k\ge1,\ R\ge0\) with
  \(q\log_2 3\le(1+1/(2s))L\).
  Each clock has an integer \(k_i\ge k\) with
  \[
           |\ell_i-k_i L|\le R,\qquad |q_i-k_i q|\le R.
  \]
  Take the block letter to be \((k_i,\ell_i,q_i,a_i)\).
  Denote the number of different letters by r.
* Set
  \[
  \begin{split}
     n&=16s(Z+1),\qquad h=n-12(Z+1),\qquad D=sh,\\
     w&=(3+\lfloor(D+n)/k\rfloor)R,\quad
     E=n(D+2)H\,6^{2w},\qquad B=8n E .
  \end{split}
  \]
  Assume the explicit size condition
  \[
                              B^{6^s}<2^L.                          \tag{3}
  \]

Put \(t_j=\sum_{i<j}k_i\). For **all** j with
\(D<t_j\le t_m-n\), the state \(x_j\) is a function on this
path of just the last \(\lfloor D/k\rfloor\) letters, padding at
the left if necessary. In particular distinct boundaries imply
\[
                    m\le \lfloor D/k\rfloor+
                          \lceil n/k\rceil +r^{\lfloor D/k\rfloor}.
                                                                    \tag{4}
\]
The suffix rule is common to all those j, though it may depend
on the path. The stronger count (4) uses only the unpadded suffixes.

For (1), use \(M=3^{\max q_i}\), one label for \(Mx_0\)
and one for each \(M C_i/3^{q_i}\). Take \(Z=3,\ H=k=k_i=1\),
\(R=\max |q_i-q|\), using only words that occur.
These choices work since \(\max q_i\log_2 3\le (1+1/(2s))L+
R\log_2 3<1.26L\). Thus \(n=64s,\ D\le64s^2\). For \(s\ge2\),
\(w\le100s^2 R,\ 8n^2(D+2)\le 10^7s^4\).
To verify (3), it suffices that
\[
            6^s \log_2(10^7s^4)+600s^2 6^s R < L .
\]
Here the R term costs at most \(0.0006L\), whereas
\(\log_2(10^7s^4)<0.8\log_2(10^{10}s^6)\). This proves (2).

## 2. Keeping the errors local

Write \(T=2^L/3^q\), \(d_i=2^{\ell_i-k_i L}3^{k_i q-q_i}\),
\(\delta_j=\prod_{i<j}d_i\), so \(\delta_0=1\). Work first
with formal vector polynomials. Set
\[
        F_j(X)=a_*+\sum_{i<j}\delta_i X^{t_i}a_i,\qquad F=F_m.
\]
Then
\[
                  b\cdot F_j(T)=M\delta_j T^{t_j} x_j .           \tag{5}
\]
In particular the evaluation of the full polynomial has binary
valuation at least \(v_2(\delta_m)+t_m L\).

We maintain a polynomial matrix N with integer coefficients, s
columns, and at most s rows, a sublist c of b matching its rows,
and a nonzero integer polynomial J. Initially these are the
identity, b and 1. For **every** vector y of size s we maintain
\[
           c\cdot N(T)y=J(T)b\cdot y,\qquad J(T)\ne0.              \tag{6}
\]
After \(a\) eliminations, every entry of N has degree at most
\(a h\le D\). The sum of absolute coefficients across each
entire row is at most \(U=B^{6^a-1}\).
Only the case \(a\le s\) will occur.

If all coefficients of \(N F\) of degree less than \(t_m-n\)
are zero, stop. Otherwise let t be the lowest nonzero degree
and \(p=\max\{i:t_i\le t\}\), so \(p<m\).
Take the next n coefficients starting at t, forming an integer
polynomial vector G by the following normalization
\[
       G_u=6^w\delta_p^{-1}[X^{t+u}]N F,\quad 0\le u<n .
\]
For an input term contributing to this window,
\(t-D\le t_i\le t+n-1\). Its index differs from p by at most
\(1+\lfloor(D+n)/k\rfloor\), since the spacings are at least k.
This includes the initial term at index zero if it contributes.
Hence both prime exponents in \(\delta_i/\delta_p\) have magnitude
at most w. The factor \(6^w\) clears denominators and the resulting
weight is at most \(6^{2w}\). With at most \(D+2\) input terms
for any coefficient, each entry of \(G_u\) has magnitude at most
\[
                            (D+2)H\,6^{2w} U .
\]

Crucially,
\[
                              v_2(c\cdot G(T))\ge nL.               \tag{7}
\]
For the full normalized evaluation this follows from (5)–(6)
after dividing by \(\delta_p T^t\) and multiplying by \(6^w\).
Indeed \(v_2(J(T))\ge0\). For the terminal term put
\(u=t_m-t\ge n\). Then \(m-p\le1+u/k\), so its valuation is at
least \(uL+w-(1+u/k)R\ge nL\), using \(R<L\) from (3).
The same estimate applies to each discarded term of degree
\(t+u,\ u\ge n\) arising from index \(i\ge p\), as
\(i-p\le1+u/k\). If \(i<p\), the degree bound D gives
\(p-i\le D/k\), also sufficient. There are no lower terms by
choice of t. This proves (7) even if individual \(\delta_i\)
have arbitrarily large denominators.

## 3. Elimination at the first surviving coefficient

Each component of G has norm at most EU. Seek a polynomial Q
of degree less than n whose product with G has zero coefficients
in degrees h through \(n-1\) in every component. There are
at most \(s(n-h)=3n/4\) equations in n unknowns. Put
\(V=(4EU)^4\). Inputs in \([0,V)^n\) with integer coordinates
give at most \((3EUV)^{3n/4}<V^n\) different output vectors.
Subtract two inputs with equal output. Thus there exists a
nonzero integer Q with coefficients of magnitude below V and
\[
                      QG=P+X^n W,\qquad \deg P<h .
\]
The vector P is nonzero since \(G_0\ne0\) and the first nonzero
coefficient of Q occurs before n. By (7),
\(v_2(c\cdot P(T))\ge nL\). Each component of P has norm at most
\(nVEU\), and
\[
           2nVEU\le B^5 U^5,\qquad s nVEU<2^L.                   \tag{8}
\]
Indeed \(a\le s-1\) when a row remains, and \(s\le B\), so the
last bound follows from \(B^{6^s}<2^L\).
Multiply the evaluation by \(3^{q(h-1)}\). This gives an integer
divisible by \(2^{nL}\), with absolute value at most
\[
       s nVEU\,2^{ZL}\max(2^L,3^q)^{h-1}< 2^{nL},
\]
since \((1+1/(2s))h+Z+1<n\).
Consequently \(c\cdot P(T)=0\) **exactly**.

Choose \(\lambda\) with \(P_\lambda\ne0\). Then
\(P_\lambda(T)\ne0\). After stripping any powers of X, its
constant coefficient is nonzero and of magnitude less than
\(2^L\) by (8). It cannot be divisible by the numerator of T
as a rational root would require.

Delete \(c_\lambda\). Replace every other row \(N_j\) by
\(P_\lambda N_j-P_j N_\lambda\), deleting row \(\lambda\)
itself. Replace J by \(P_\lambda J\). The just-proved relation
gives (6) on all vectors y. The degree increases by at most h
and the new row norm is at most
\(2nVEU^2\le B^5 U^6=B^{6^{a+1}-1}\). This finishes one
elimination. After at most s eliminations the stop condition
must hold, since a matrix with no rows satisfies it trivially.

## 4. Recovering the state

Use the final N, c and J. For \(D<t_j\le t_m-n\),
all terms of \(N F_j\) below degree \(t_j\) vanish, since
\(N(F-F_j)\) starts at degree at least \(t_j\). By (5)–(6),
writing \(N_v=[X^v]N\), we obtain
\[
  M J(T)x_j =
       \sum_{\substack{i<j\\t_j-t_i\le D}}
       \frac{\delta_i}{\delta_j}
       \sum_{v=t_j-t_i}^{D} T^{v-(t_j-t_i)}
                                  c\cdot N_v a_i .                 \tag{9}
\]
There is no initial term because \(t_j>D\). Each ratio and
exponent difference is determined by the intervening letters,
and \(j-i\le\lfloor D/k\rfloor\). The multiplier on the left is
nonzero and independent of j. This proves the suffix assertion.
Use just the indices
\(\lfloor D/k\rfloor+1\le j\le m-\lceil n/k\rceil\)
to obtain (4).

In particular the argument never enumerates all possible products
of the \(d_i\). Bounding the accumulated clock deviation of the
entire tape in (7) would lose exactly this uniformity.

## 5. A variable-length consequence

Fix r, \(C\ge1\) and \(0\le\rho\le 1/\log_2 3\). Suppose for
arbitrarily large N one chooses r words of lengths
\(\ell_i\in[N,CN]\) with
\[
                       q_i=\rho\ell_i+o(N).
\]
There is a bound depending just on r and C on the number of
these words one can concatenate in a prefix from \(x_0\le2^{CN}\)
with distinct boundary states. The argument gives an effective
test at each N and also permits a small fixed relative error
in the displayed approximation. Here are details of the choice
of scales.

Put \(s=r+1\) and fix a sufficiently large integer U depending
only on s and C. By pigeonholing the fractional parts of
\(j(\ell_1/N,\ldots,\ell_r/N)\), \(0\le j\le U^r\), in
\(U^r\) equal boxes, take \(1\le u\le U^r\) and integers \(k_i\)
with \(|u\ell_i/N-k_i|\le1/U\).
In particular \(u\le k_i\le(C+1)u\).
Take
\[
 L=\lfloor N/u\rfloor,\quad q=\lfloor \rho L\rfloor,\quad k=u,
 \qquad Z=\lceil 8 C u\rceil .
\]
The same individual labels as in §1 work, with \(H=1\).
Indeed \(M\le 3^{CN}\), and the labels are bounded by
\(3^{2CN}\le 2^{ZL}\) for large N.
The clock errors are at most \(2L/U\) eventually, since
u is bounded before N tends to infinity. We may take
\(R=\lceil2L/U\rceil\). In (3), \(n\le160s C u\),
\(D\le160s^2 C u\), hence \(w\le 250s^2 C R\).
Choose for example \(U=\lceil10^5 s^2 C\,6^s\rceil\).
The contribution of \(2w\log_2 6\) to \(6^s\log_2 B\) is
then less than \(L/2\) for large N, and the remaining terms
are bounded in terms of s and C. The same proof works with
\(|q_i-\rho\ell_i|\le N/(4U^{r+1})\) in place of \(o(N)\).
Equation (4) now applies with \(\lfloor D/k\rfloor\le160s^2 C\)
and \(\lceil n/k\rceil\le160s C+1\).

The unrestricted case of very different odd densities, or an
escape whose parity words have large dictionaries at every
scale, is not ruled out by this method.

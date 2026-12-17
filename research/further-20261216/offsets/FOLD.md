# At most two algebraic dependencies among any number of dates

**Proposed written theorem.** Assume the rational-point Vojta inequality of [Triples](TRIPLES.md). Let \(k\ge2\) be fixed. On a positive odd trajectory with distinct states take k dates tending to infinity, the last date being N. Assume their coordinates \(Y_i=2^{A_{n_i}}x_{n_i}/(3^{n_i}X)\) are generic on an irreducible algebraic locus of dimension at least \(k-2\), and each pair containing the terminal coordinate is generic in the plane. Then
\[
     \boxed{\displaystyle
       \liminf\frac1N\sum_{p:\,\sum_{i=1}^k v_p(C_{n_i})=1}
                               \log_2 p>0.}                       \tag{1}
\]
Here X is the fixed positive odd launch. In particular, for five dates with generic terminal pairs, only dimension two remains open for this assertion.

The argument also works along sequences with varying launches and \(\log X=o(N)\), provided the same genericity hypotheses hold. All point heights are then \(O(N)\), and \(1/(3X)\le Y_i-1\ll1\) by the absolute visit bound of [Regular §2](REGULAR.md). Primes dividing X together have log weight \(o(N)\). In using the forest estimate for the normalized coordinates below, at these primes the order of \(Y_i-1\) differs from that of \(C_{n_i}\) by \(-v_p(X)\). Hence for a fixed number of dates the error in the lower estimate from the star at 1 is \(O_k(\log X)\). The same error covers the denominators at three. Thus normalization by X is allowed in this varying-launch version.

## 1. The independent sets

Use the notation of [Torus](../words/TORUS.md). In particular weights are limits of binary logs divided by \(H_*=\gamma N\), \(\gamma=\log_2 3\), after passage to subsequences. Put
\[
 d=3691/10000,\quad \alpha=1-d,\quad \Delta=3d-1 .
\]
Write \(L_i,K_i,H_i,m_{ij},\tau_i\) as there. For any algebraically independent list B containing the terminal coordinate, (4) of Triples and its proof give
\[
 E(B):=\operatorname{wt}\!\left(
    \frac{\prod_{i\in B} C_{n_i}}{\operatorname{rad}\prod_{i\in B} C_{n_i}}
    \right)
 \le \sum_{i\in B}H_i-\sum_{i,j\text{ consecutive in } B}m_{ij}\le d.       \tag{2}
\]
All algebraic independence statements refer to the functions on the fixed generic locus.

If the earlier labels can be partitioned into two lists each independent with the terminal coordinate, count (2) on both enlarged lists. The sum charges every terminal valuation in full except when the prime occurs exactly once in the whole product. Indeed for terminal order \(b\ge2\) the two lists charge at least \(2(b-1)\). Thus primes private to the terminal coordinate alone have weight at least \(1-2d\) up to the primes dividing \(6X\), and (1) follows.

Choose a transcendence basis of coordinates containing the terminal label. At most two labels are left out. If these are independent with the terminal label, we have the partition. Otherwise there are two left out and they lie with the terminal label in a set of rank two. Call the maximal set of labels algebraic over that triple F. If no basis label other than the terminal one lies in F, exchange one of the two omitted labels into the basis in place of a nonterminal basis label. Such an exchange exists since the omitted label is independent with the terminal one. The two now omitted labels are independent with the terminal one, by maximality of F. This gives the partition again.

It therefore suffices to treat a set F of rank two, consisting of the terminal and three earlier labels, together with a list O of all remaining labels algebraically independent over F. Relabel F as \(1,2,3,4\) in increasing order, with \(n_4=N\). The other dates may be anywhere before N.

## 2. Absorbing the other dates

Suppose the weight in (1) is zero. Put
\[
    w=\sum_{j\in O}L_j,\qquad \delta=d w,\qquad
    E_i=E(\{i,4\}\cup O),\quad s_i=d-E_i,\quad S=s_1+s_2+s_3 .
\]
For \(i=1,2,3\) these lists are independent. Inserting an extra date into the ordered list \(i,4\) raises the first bound of (2) by at most that date's H. This uses \(m_{ij}=\min(m_{it},m_{tj})\) for \(i<t<j\) in time order. Consequently
\[
  s_i\ge0,\quad E_i\le H_i+H_4-m_{i4}+\delta,\quad
  \tau_i\le s_i+\delta .                                         \tag{3}
\]

Use the counts of Torus §2 with **b equal to the combined order of the terminal and all labels in O** at each prime. Thus \(a_i=v_p(C_{n_i})\), \(A=a_1+a_2+a_3\), \(c_i=(a_i+b-1)_+\), \(\sigma=\sum c_i-b\). Primes with \(A+b=1\) have zero weight and may be dropped. We have \(\sigma\ge(b-1)_+\). Set
\[
 D=\operatorname{wt}\big((b-1)_+\big),\quad
 G=\operatorname{wt}(\sigma)=\Delta-w-S,\quad J=G-D\ge0,          \tag{4}
\]
where the weight of a multiplicity is its sum against \(\log_2 p/H_*\) in the limit. In particular \(w\le\Delta\).

Among primes with \(b=0,A>0,\sigma=0\), let \(t_{ij}\) count the weight on which just i and j occur, and \(t_0\) the weight on which all three occur. Put \(T=t_{12}+t_{13}+t_{23}+t_0\). Let \(u_i\le J\) count the weight with \(b=0,a_i>0,\sigma>0\). Exactly as in Torus (4),
\[
 \begin{aligned}
 L_i&=d-s_i-D+T-t_{jl}+u_i && (\{i,j,l\}=\{1,2,3\}),\\
 t_{ij}+t_0&\le L_j-L_i+\tau_j &&(i<j).
 \end{aligned}                                                  \tag{5}
\]
In particular \(L_i\ge d-\Delta>0\).

## 3. The toric tests with extra independent coordinates

Put \(f_i=Y_i-1\), \(R=f_1 f_2 f_3/f_4\), \(Q=f_1 f_2/(f_3 f_4)\), \(M=m_{14}\). We claim
\[
 \begin{aligned}
 K_1&\le T+G+\delta,\\
 K_1+M&\le d-s_3+t_{12}+t_0+J+\delta,\\
 K_i+K_l+M&\le d-s_i+T+J+\delta
 \end{aligned}                                                  \tag{6}
\]
for at least one \(i\le3\) in the last line, with \(l=\min(\{1,2,3\}\setminus\{i\})\).

For a list of rational numbers count the weight W of the union of the prime supports of their numerators and denominators. Apply Torus §3 to the lists
\[
          (R),\qquad (Q),\qquad (-f_i,-R/f_i),
\]
**adjoining every \(-f_j\) for \(j\in O\) to each list**. The first two one-coordinate lists are nonconstant by the exact order at two of \(R-1,Q-1\). For some i the third list is generic on its plane as in Torus, and adjoining O preserves independence in each case. Use the rational-point Vojta argument there on the appropriate product, with boundary \(0,1,\infty\) on the extra lines. In the log frame the extra coordinates \(v=-f_j\) give the choice of coefficients 1 and \(v/(v-1)\) independently in each wedge. Thus each adds \(K_j\) to the lower bound at two, costs nothing at infinity, and pays for any extra contact at 1 away from the prime supports. The first two lists use the same argument in one coordinate, with \(Q-1\) giving gain at least M at infinity. When launches vary, the required estimates \(|Q-1|\) and \(|-f_i+R/f_i|\) are at most \((Y_4-Y_1)2^{o(N)}\), and all undifferenced \(f_j\) have real log weight zero. This proves that the respective left sides of (6), plus \(\sum_{j\in O}K_j\), are lower bounds for W.

For the upper bounds, at primes outside the support of the other labels in O the counting in Torus (5) applies word for word, since b there is exactly the order of the terminal offset. At the remaining primes the total extra charge to W is at most w. All the multiplicities used in the upper bounds are nonnegative. As \(w-\sum_{j\in O}K_j\le\delta\), this proves (6).

## 4. The remaining inequalities

For clarity we give both cases of the numerical argument, retaining the extra terms.

If \(M=m_{13}\), then \(K_1+M\ge L_1-s_3-\delta\) by (3). By (5) and the second line of (6),
\[
        t_{13}+u_1\le s_1+G+2\delta.
\]
Using the bound on \(t_{23}\) in (5),
\[
 t_{23}\le s_2+t_{13}+u_3+\delta
            \le \Delta-w-s_3+J+3\delta .
\]
The third line of (6), \(K_i+K_l\ge K_1+\alpha L_2\), and (5) give
\[
    \alpha L_2\le t_{23}+G+s_1+s_3+2\delta .
\]
Since \(L_2\ge d-s_2-D+t_{23}\),
\[
 \begin{aligned}
 \alpha d
 &\le d t_{23}+G+s_1+s_3+\alpha(s_2+D)+2\delta\\
 &\le 2(\Delta-w)+(3d+2)\delta\le2\Delta ,
 \end{aligned}
\]
by \(G+S=\Delta-w\), \(D+J=G\), and \(d<\alpha\). This contradicts \(2\Delta<\alpha d\).

Otherwise \(M=m_{34}\) and \(m_{i4}=M\) for \(i\le3\). Write \(x=L_2-L_1, y=L_3-L_2\). Using (3) with \(H_4-M\le d(1-L_3)\) gives
\[
       d(x+y)\le s_1+\delta,\qquad dy\le s_2-\tau_2+\delta.
\]
Also (5) gives
\[
 \begin{aligned}
 t_{12}&\le x+\tau_2,\qquad t_{23}+t_0\le y+s_3+\delta,\\
 2t_{12}&\le s_1+\tau_2+u_3-u_1+\delta,\\
 t_{13}&=y+s_3-s_2+t_{12}+u_2-u_3 .
 \end{aligned}
\]
The second line follows by adding the two consecutive bounds in (5) and substituting \(x+y=s_1-s_3+t_{23}-t_{12}+u_3-u_1\). Now \(\alpha L_1\le T+G+\delta\) and (5) imply
\[
 \begin{aligned}
 \alpha d
 &\le d(t_{12}+t_{13}+t_0)+t_{23}+G+\alpha(s_1+D)-\alpha u_1+\delta\\
 &\le 2d t_{12}+(1+d)(y+s_3)-d s_2+d(u_2-u_3)
                +G+\alpha(s_1+D)-\alpha u_1+2\delta .
 \end{aligned}
\]
Bound \(2t_{12}\) by the weighted average with weights \(1/3,2/3\) of its second-line bound and \(2(x+\tau_2)\). Use \(u_2\le J\), discard nonpositive coefficients of \(u_1,u_3\), and use the bounds for \(d(x+y),dy\). The coefficient of \(\tau_2\) is \(5d/3-1/d+1/3<0\). Hence
\[
 \begin{aligned}
   \alpha d\le{}&
    (\alpha+d/3+4/3)s_1+(1/d-1/3-d)s_2
       +(1+d)(s_3+J)+(1+\alpha)D
       +(3+d/3+1/d)\delta\\
    \le{}& 2.1(\Delta-w)+(1+3d+d^2/3)w
       \le 2.16\Delta<\alpha d .
 \end{aligned}
\]
This contradiction proves (1). The proof leaves open loci of codimension at least three when no partition into two independent lists is available.

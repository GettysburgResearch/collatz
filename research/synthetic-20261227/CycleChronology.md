# Chronological rank from a single positive projection

**Proposed written theorem.** Here the matrix is in the actual order of the orbit. A direct norm argument gives a square-root bound with the classical logarithm estimate alone. The observation that permits one auxiliary binomial is positivity of a compression of the time average. No assumption on the spread, no synthetic Riemann–Roch theorem, and no December 11 input is needed for this bound.

Use [CycleLayers §§1–2](CycleLayers.md) for notation. On a primitive positive integer odd cycle of period $p$ with $A$ halvings, put $g=\gcd(A,p)$ and $(e,q)=(A/g,p/g)$. For $0\le i<p$ write
$$
  k_i=\sum_{j<i}a_j-\lfloor ie/q\rfloor,\qquad
  K_i=k_i-\min k_j,\qquad y_i=2^{K_i}.
$$
Extend these lists periodically. The chronological cyclic rank is
$$
           R=\operatorname{rank}_{\mathbb Q}
                    (y_{i+j\bmod p})_{0\le i,j<p}.
$$
Let $r$ count the nonzero Fourier coefficients of $y$ at frequencies $\lambda$ satisfying $\lambda^q=1$, including the constant coefficient. As $p\to\infty$ we have
$$
            \boxed{\quad Rr\gg q,\qquad R\gg\sqrt q .\quad}       \tag{1}
$$
Also $R\gg\ell$ for every prime $\ell\mid q$. Consequently if $q$ has a prime factor $q^{1-o(1)}$, then $R\ge q^{1-o(1)}$. If $q$ itself is prime, then $R\ge q$ for all sufficiently large such cycles.

The bound holds even for the **minimum** over all choices of the time origin. This qualification matters. For arbitrary words, even rational ones, the mean of $r$ over the $q$ possible initial phases is at least $q-\tau(q)$, where $\tau$ counts positive divisors. At most one phase can have $r<q/4$. See §5.

These are necessary conditions for a counterexample. They do not rule out high rank. This is a rank for the powers of two formed from the valuation list, distinct from the Schanuel-based phase matrix of [PR 244][phases].

## 1. A range bound in time order

Write $y_i=\sum_{\lambda\in S}c_\lambda\lambda^i$ with $S$ the active $p$-th roots of unity. The Fourier matrix is invertible, so $R=|S|$. The set $S$ is Galois stable since $y_i$ are rational. Thus $\prod_{\lambda\in S}(X-\lambda)$ is a monic integer divisor of $X^p-1$. It gives a recurrence of order $R$ valid at every date. Any run of $R$ even values would force all entries even, contradicting the occurrence of one.

For all sufficiently large cycles $1<e/q<2$, as in CycleLayers §6. Thus $K_{i+1}\ge K_i-1$. Starting at a maximum $L=\max K_i$ there are at least $L$ consecutive even values. Hence
$$
                             L<R.                                \tag{2}
$$
The same reasoning applies to every choice of starting date.

For comparison with [CycleSpread](CycleSpread.md), the rank sum $F$ there satisfies $F\le R$. Indeed $j_i=q-1-(ie\bmod q)$, $t_i=vi+w\lfloor ie/q\rfloor\bmod g$ and $vq+we=1$ give
$$
                     i=q t_i+w(q-1-j_i)\pmod p .
$$
Each frequency contributes to just one column character of that table and is geometric in the row variable. It contributes at most one to the Hankel rank on that projection.

## 2. Compression with no positive root

Use the averaged polynomial
$$
    B_1(U)=\sum_{j=0}^{q-1} b_j U^j,
                  \qquad b_j=\sum_{i:j_i=j} y_i .
$$
All its coefficients are positive and at most $g2^L$. By the preceding formula for $i$, the sum over $t_i$ kills precisely the frequencies with $\lambda^q\ne1$. We can write
$$
      b_j=\sum_{\mu\in S'} h_\mu\mu^j,
         \qquad S'=\{\lambda^{-w}:\lambda\in S,\ \lambda^q=1\},
                   \qquad |S'|=r .
$$
Here $w$ is invertible modulo $q$ and $S'$ is Galois stable and contains one. The monic polynomial
$$
                 V(U)=\prod_{\mu\in S'}(U-\mu^{-1})
$$
is an integral divisor of $U^q-1$. Summing the geometric series gives
$$
              V B_1=(U^q-1)Q,\qquad Q\in\mathbb Z[U],
                              \qquad \deg Q<r .                  \tag{3}
$$
Integrality also follows by monic division. Crucially, $Q$ has **no positive real zero**, since $B_1=Q((U^q-1)/V)$ has none. Its coefficients up to degree $r-1$ are the negatives of those of $VB_1$ there. Consequently
$$
              \log\|Q\|_1\le \log p+(L+r)\log 2
                                  \ll R+\log q .                 \tag{4}
$$

Set $D_1=2^e-3^q$ and $u=2^v3^w\bmod D_1$. Integrality of the orbit gives $B_1(u)=0$, by CycleLayers §2. Since $u^q=2\bmod D_1$, equation (3) gives $Q(u)=0\bmod D_1$ as well. The only size information used from CycleLayers §6 is
$$
      \log p=O(\log q),\qquad
      \log D_1\ge q\log3-O(\log q),\qquad e/q\to\log_2 3,
$$
which uses a classical finite irrationality measure.

## 3. The norm

Fix a sufficiently small constant $c>0$. If $r>cq/2$, (1) is immediate. Otherwise pigeonhole multiples of $e/q$ up to $M=\lfloor cq/r\rfloor\ge2$ and reduce the fraction. We obtain coprime positive $a,b$ with $b\le M$, $a\le 3b$, and
$$
              0<|k|=|eb-qa|\le q/M\le 2r/c .
$$
The strict inequality uses $M<q$ and $(e,q)=1$. Form the binomial
$$
              G(U)=2^a U^{\max(k,0)}-3^b U^{\max(-k,0)}.
$$
It vanishes at $u$ modulo $D_1$, by $u^q=2$ and $u^e=3$. It is irreducible over $\mathbb Q$. Indeed if $\xi$ is its positive real root of degree $s$, then taking norms in $\xi^{|k|}=(3^b/2^a)^{\operatorname{sgn} k}$ gives $|k|\mid as$ and $|k|\mid bs$. Hence $|k|\mid s$.

The positivity assertion in §2 now proves that $G$ and $Q$ are coprime over $\mathbb Q$. Their nonzero integral resultant is divisible by $D_1$. Hadamard's bound and (4) imply
$$
  q\log3-O(\log q)
       \le |k|\log\|Q\|_1+ r\log\|G\|_1
       \le O_c\big(r(R+\log q)\big)+C cq
$$
for an absolute $C$, since $a\le 3b$. Choose $c$ with $Cc<\tfrac12\log3$. This yields $r(R+\log q)\gg q$. Since $r\le R$ we first get $R\gg\sqrt q$, and can then absorb $\log q$ to prove (1).

## 4. Prime factors of the reduced clock

If $S'$ contains a frequency of order divisible by a prime $\ell\mid q$, it contains its whole Galois orbit of size at least $\ell-1$, and also the constant. Thus $R\ge r\ge\ell$. Otherwise $r\le q/\ell$, giving $R\gg\ell$ by (1).

For prime $q$ either $r=q$ or $r=1$. In the latter case $B_1$ has a constant coefficient list of value $C_0$, and (3) gives $Q=C_0$. Then $D_1\mid C_0$ and $0<C_0\le g2^{R-1}$ by (2). Hence $R\ge (\log_2 3)q-O(\log q)>q$ for large $q$.

For composite $q$ whose prime factors are all small, this calculation allows $r$ and $R$ both of size $\sqrt q$. It does not give a uniform near-linear bound.

## 5. What rotating the starting point already forces

This section requires no integrality or growth assumption, only the definitions of the clock and the positive labels. It explains why a large rank at a *chosen favorable origin* would be a weak conclusion.

Use the increasing phase $h_i=ie\bmod q$ and let $b_h^*=\sum_{i:h_i=h}y_i$, the reverse of the list $b_j$. Rotating the chronological origin to a date $m$ with $h_m=s$ changes the list, up to rotation and a common nonzero scalar, to
$$
                b_h^{(s)}=2^{\mathbf 1_{h<s}} b_h^*
                           \quad (0\le h<q).
$$
Indeed
$$
     \lfloor ie/q\rfloor-\lfloor me/q\rfloor
          -\lfloor (i-m)e/q\rfloor=\mathbf 1_{h_i<s}.
$$
The rotation of indices and the normalization at the new minimum do not change the support size of the Fourier transform. Its size on this $q$-term list equals the new $r$, denoted $r_s$, by §2.

For $0\le s<t<q$ put $h=t-s$. The differences $b^{(t)}-b^{(s)}$ and $2b^{(s)}-b^{(t)}$ are supported on complementary cyclic intervals of lengths $h$ and $q-h$. A nonzero list supported on $j$ consecutive sites has at least $q-j+1$ active frequencies, by rotating it to a polynomial of degree below $j$. Both difference lists have Fourier support contained in the union of the original two. Therefore
$$
              r_s+r_t\ge\max(q-h+1,h+1).                       \tag{5}
$$
In particular at most one phase can be below $q/4$.

For the mean, fix a frequency of order $d\mid q$. If it is absent at both $s,t$, it is absent from the two differences. After rotation they yield nonzero rational polynomials of degrees at most $h-1$ and $q-h-1$ vanishing at a primitive $d$-th root. Thus both cyclic distances are greater than $\varphi(d)$. The number of phases missing this frequency is at most $q/\varphi(d)$ by summing successive gaps, also valid if there is at most one. Summing over the $\varphi(d)$ frequencies of each order gives
$$
              \frac1q\sum_{s=0}^{q-1}r_s\ge q-\tau(q).
$$
An exceptional origin is possible for a rational word. For example $a_i=\lfloor (i+1)e/q\rfloor-\lfloor ie/q\rfloor$ with $g=1$ and $2^e>3^q$ gives $y_i=1$ at the displayed origin, so $R=r=1$. The arithmetic estimate in §3 is needed precisely to constrain such an exceptional phase on an integer cycle.

[Exact controls](check_cycle_chronology.py) test the compression, the norms, and the rotation inequalities. They do not verify the asymptotic theorem.

[phases]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/rotation/PHASES.md

# Prime multiplicity in a product of offsets

**Proposed written theorem.** Use the notation of [Classes](../offsets/CLASSES.md) and its [rational abc input](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/AbcConjecture.lean). All logs are binary. For any positive odd launch \(X\), select arbitrary dates
\[
              1\le i_1<i_2<\cdots<i_r=l,\qquad r\ge3 .
\]
Set
\[
   P=\prod_{d=1}^r C_{i_d},\qquad T=\log P,\qquad R=\log\operatorname{rad} P,
       \qquad \gamma=\log 3 .
\]
The ratio \(T/R\) is the average prime exponent in P weighted by \(\log p\).

* For fixed r with \(l\to\infty\) and \(\log X=o(l)\),
\[
                    T/R\le \frac{\gamma r}2+\frac{\gamma(\gamma+1)}4+o(1).                  \tag{1}
\]
* For \(r\to\infty\) with \(\sqrt r\log X=o(l)\), in particular for fixed X,
\[
              T/R\le\left(\tfrac32\gamma^{3/2}+o(1)\right)\sqrt r
                        <3\sqrt r .                            \tag{2}
\]

These bounds hold uniformly in the spacing and arrangement of the selected dates, regardless of escape, cycling or convergence. For any integer \(k\ge2\), let \(M_k(P)\) be the product of primes p with \(k\nmid v_p(P)\). Then
\[
           \log M_k(P)\ge R-T/k,\qquad R\ge (1-o(1))l .         \tag{3}
\]
In particular \(\log M_k(P)\gg l\) for any fixed r and \(k>\gamma r/2+\gamma(\gamma+1)/4\), or in the regime of (2) with \(k\ge3\sqrt r\). This includes **all triple products and all \(k\ge4\)** since \(3\gamma/2+\gamma(\gamma+1)/4<3.403\). It also covers all \(k\ge r\) for fixed \(r\ge5\). Triple squares and cubes remain outside these estimates. The assertions concern a product with coefficient one on every selected offset.

## 1. Prime sets and the clock

Write \(c_i=\log C_i,\ r_i=\log\operatorname{rad} C_i\). By the offset formula,
\[
   C_j=3^{j-i}C_i+2^{A_i}F_{ij},\quad
   F_{ij}=\sum_{i\le h<j}2^{A_h-A_i}3^{j-h-1}
               < 2^{A_j-A_i-(j-i)}3^{j-i}
               \le 3^{A_j-A_i}.                                \tag{4}
\]
Indeed \(A_h\le A_j-(j-h)\), giving a geometric sum. Taking \(i=0\) gives \(c_j\le\gamma A_j\). As in Classes, \(j\le A_j\le2j+\log X\). Give each prime p mass \(\log p\), and write \(B_i\) for the set of prime divisors of \(C_i\). The union of the selected \(B_i\) has mass R. As \(C_i\) is odd for positive i, \(D=\gcd(C_i,C_j)\) divides \(F_{ij}\). Thus
\[
    \mu(B_i\cap B_j)\le\log D\le\gamma(A_j-A_i),\qquad i<j .     \tag{5}
\]
For each fixed \(\epsilon>0\), rational abc applied to \(3^iX+C_i=2^{A_i}x_i\) gives
\[
                r_i\ge A_i/(1+\epsilon)-L,
     \qquad L=O_\epsilon(1+\log X).                             \tag{6}
\]
In detail, divide by the common gcd, at most X since \(3\nmid C_i\), and bound the radical by \(6Xx_i\operatorname{rad}C_i\). With abc constant \(K_\epsilon\ge1\), one may use \(L=\log(6X)+\log(XK_\epsilon)\). In either asymptotic regime \(r_i\ge A_i-o(l)\) uniformly, by fixing \(\epsilon\) first and then sending it to zero. This proves the lower bound on R in (3). The other inequality in (3) holds because the primes counted by R and absent from \(M_k(P)\) have exponent at least k.

## 2. A bound for fixed r

For any two selected dates \(i<j\), combining (5) and (6) gives
\[
       A_i+A_j-R\le\log\gcd(C_i,C_j)+o(l)\le\gamma(A_j-A_i)+o(l).
\]
Write \(u_i=A_i/R,\ q=(\gamma-1)/(\gamma+1)\). Thus
\[
           u_i-1/2\le q(u_j-1/2)+o(1),\qquad u_l\le1+o(1).      \tag{7}
\]
Starting at l, iterate (7) across the selected dates in reverse order. Thus
\[
       T/R\le\gamma\sum_{d=1}^r u_{i_d}
        \le\gamma r/2+\frac\gamma2\sum_{j=0}^{r-1}q^j+o(1)
        \le\gamma r/2+\gamma(\gamma+1)/4+o(1),
\]
as claimed.

## 3. A counting lemma for many prime sets

Let \(B_1,\ldots,B_n\) be measurable sets in a probability space with associated parameters
\[
    1\ge u_1\ge\cdots\ge u_n\ge0,
    \quad \mu(B_h)\ge u_h,\quad
    \mu(B_h\cap B_k)\le G(u_h-u_k)\quad (h<k).
\]
Here G is a fixed positive constant. Then uniformly as \(n\to\infty\),
\[
                  \sum_{h\le n}u_h
                      \le (\tfrac32\sqrt G+o(1))\sqrt n .       \tag{9}
\]

To see this, count the b indices with \(v\le u_h<V\), for \(0<v<V\). They are consecutive. On each window of m of them, for any integer m with \(mv>1\), the first two terms of inclusion-exclusion give
\[
     mv-1\le G\sum_{h<k\text{ in window}}(u_h-u_k).
\]
As the window slides through the block, a single adjacent decrement \(u_j-u_{j+1}\) receives coefficient at most
\(\sum_{s=1}^{m-1}s(m-s)=m(m^2-1)/6\). Consequently
\[
          b\le m-1+G\frac{m(m^2-1)}{6(mv-1)}(V-v).              \tag{10}
\]
This also holds when \(b<m\).

Let \(D(v)=\#\{h:u_h\ge v\}\). For fixed \(\eta>0\), sum (10) on the bands starting at \(w=(1+\eta)^j v\), \(j\ge0\), with upper end \((1+\eta)w\), stopping when \(w>1\). On each band take \(m=\lceil 3/(2w)\rceil\). Since
\[
      \frac{m(m^2-1)}{6(mw-1)}=\frac{9}{8w^3}+O(w^{-2}),
\]
the resulting geometric sums give
\[
      D(v)\le\frac{9G\eta}{8(1-(1+\eta)^{-2})v^2}
                       +O_{G,\eta}(1/v).
\]
First sending v to zero and then \(\eta\) to zero gives \(D(v)\le(9G/16+o(1))v^{-2}\) uniformly in the family. Integrate \(D(v)\) from zero to one, also using \(D(v)\le n\). For any fixed \(C>9G/16\), the part above a fixed sufficiently small v is bounded independently of n, and the rest is bounded by
\(\int_0^\infty\min(n,C/w^2)\,dw=2\sqrt{Cn}\). This proves (9).

## 4. Applying the count

Fix \(\epsilon>0\) in (6). Use the probability measure on the union of the selected prime sets obtained by dividing every prime mass by R. Order the dates from latest to earliest and take
\[
            u_i=\max\{0,(A_i/(1+\epsilon)-L)/R\}.
\]
For positive \(u_i\) take the original prime set, and for zero parameter replace it by the empty set. By (5) and (6) the counting lemma applies with \(G=\gamma(1+\epsilon)\). It follows that
\[
 \frac{T}{R}\le\gamma(1+\epsilon)
          \left((\tfrac32\sqrt{\gamma(1+\epsilon)}+o(1))\sqrt r
                           +\frac{rL}{R}\right).
\]
Here \(rL/R=o(\sqrt r)\) for each fixed \(\epsilon\), since \(R\ge(1-o(1))l\), \(r\le l\), and \(\sqrt r\log X=o(l)\). Sending \(\epsilon\) to zero proves (2), since \(\gamma<1.585\) implies \(\gamma^3<4\).

For instance, on any fixed trajectory the full product through l has radical of log size at least \((1/(3\sqrt\gamma)-o(1))l^{3/2}\), by (2) and \(C_i\ge3^{i-1}\). These estimates alone do not imply ordinary descent.

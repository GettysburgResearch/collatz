# A square-root frequency cost for the positive edge

**PROPOSED.** We reduce the bandwidth of the positive Fourier test in [Lowpass](../circle/LOWPASS.md). Instead of inserting a zero at every negative cycle point, charge each cycle by an upper bound on its **mean** log expansion. Only $O(\sqrt q)$ points need individual zeros at depth q. The rest can be suppressed simultaneously. On record dates of any positive escape this gives a frequency fraction $O(z^{-1+\theta/2})$ with $\theta=h_2(\log_3 2)$, in two bands. Keeping just the band at zero costs a logarithmic factor. The cancellation estimate itself is OPEN.

## 1. A budget for the negative cycles

Use the odd maps $S_\pm(w)=(3w\pm1)/2^{v_2(3w\pm1)}$ on positive odd w. For a primitive $S_-$ cycle B, put
$$
 \rho_B=\frac1{|B|}\sum_{w\in B}1/w.
$$
Then
$$
   \sum_B |B|\rho_B\ll1,\qquad
   \#\bigcup_{B:\rho_B>a} B\ll1/a .                               \tag{1}
$$
Indeed [Lowpass §2](../circle/LOWPASS.md) proves that the union of negative periodic magnitudes has bounded reciprocal sum. The second bound follows by positivity.

Let $W_q$ be the union of the cycles of odd period (number of odd departures) at most q with $\rho_B>q^{-1/2}$. For any bounded interval membership is decidable by q iterates and exact rational comparisons. The log correction $-\log(1-1/(3w))$ is at most $1/w$. In the notation $L=3^q$, $h_q(z)=L\sigma(z+L\mathbb Z_3)$ of [Mass](MASS.md),
$$
    \sum_{w>0\ {\rm odd},\, w\notin W_q}h_q(-w)/w^2
                                     \ll \exp(2\sqrt q).           \tag{2}
$$
For any contributing path of q odd steps, the inverse-square correction is the product of $(1-1/(3w_i))^{-2}$. Its initial simple part and one partial lap cost a bounded factor by the same reciprocal estimate on simple segments. Repeated full laps cost at most $\exp(2q\rho_B)$, since the terminal cycle is then of period at most q. Summing the reciprocal squares of the launches proves (2). These estimates are unconditional on the number of negative cycles.

## 2. Sampling odd representatives only

For each trit residue choose the unique odd representative $n\in(-L,L]$. Write $e(t)=\exp(2\pi i t)$ and put
$$
 \phi_q(k)=\sum_{n} \frac{h_q(n)}L e(kn/L).
$$
Fix odd $1\le z\le L/4$ and put $m=\lceil 12 L/z\rceil$, $r=\lceil 3\sqrt q\rceil+2$.
Use the same individual factors $Q_w$ as [Lowpass §3](../circle/LOWPASS.md) but with
$t_w=\|(z+w)/(2L)\|_{\mathbb R/\mathbb Z}$, for $w\in W_q\cap[1,L)$.
Concretely set $j_w=\lceil(4t_w)^{-1}\rceil$, $a_w=\cos(2\pi j_w t_w)$ and
$$
 P(t)=\left|\frac1m\sum_{j=0}^{m-1}e(jt)\right|^{2r}
       \prod_w \left(\frac{\cos(2\pi j_w t)-a_w}{1-a_w}\right)^2
     =\sum_{|k|\le K}c_k e(kt).
$$
The coefficients are nonnegative, symmetric and sum to one. Also $c_0\le1/m$. The degree satisfies
$$
                        K\ll L\sqrt q/z                           \tag{3}
$$
since $t_w\gg(z+w)/L$ and there are $O(\sqrt q)$ individual factors. Let $\bar2$ denote the inverse of 2 modulo L. As n and z are odd,
$$
   e(k(n-z)/(2L))=e(\bar2 k(n-z)/L).
$$
Thus the two physical frequency bands are near zero and one half. Define the real test
$$
     J_q(z)=\frac L{z^2}
      \sum_{0<|k|\le K}c_k\,e(-\bar2 k z/L)\phi_q(\bar2 k).
$$
Then
$$
        \frac{h_q(z)}{z^2}-O(1/z)\ \le\ J_q(z)\
                      \ll M_q(2)+\exp(-c\sqrt q)                  \tag{4}
$$
for an absolute $c>0$.

Indeed adding $Lc_0/z^2$ gives the nonnegative spatial sum of $h_q(n)P((n-z)/(2L))/z^2$. Its n=z term gives the lower bound. For $0<n\le2z$ use $P\le1$. For $n>2z$ the ordinary sine quotient gives
$P((n-z)/(2L))\le (L/(m(n-z)))^{2r}\ll(z/n)^4$. This bounds all positive terms by $O(M_q(2))$. The term at $n=-w$ vanishes for each exceptional w, while for all other $1\le w<L$ one has
$$
 P(-(w+z)/(2L))
   \le (2L/(m(w+z)))^{2r}
   \le 6^{-2r}(z/(w+z))^{2r}.
$$
Here $\|(w+z)/(2L)\|\ge(w+z)/(4L)$ since $w+z\le5L/4$. Thus (2) gives the exponential error. The residue of zero has $h_q(0)=0$.

## 3. A test on record dates

By [Critical](../renewal/CRITICAL.md), the number of distinct positive shortcut states of an escape in $[1,z]$ is $O(z^\theta/(1+\log z)^{3/2})$. On its infinitely many record odd dates $z=S_+^q y$, this number is at least $q+1$, so eventually $z\ge q^{1/\theta}$. Also $z\le L/4$ eventually by $S_+(x)+1\le3(x+1)/2$. By Mass (2), $h_q(z)/z^2\ge H(y)^{-2}$ at every such date. We conclude from (4)
$$
 \boxed{\quad
 \text{no positive escape}\quad\Longleftrightarrow\quad
 \limsup_{q\to\infty}\ \max_{\substack{q^{1/\theta}\le z\le L/4\\z\ {\rm odd}}}
                  (J_q(z))_+=0 .
 \quad}                                                         \tag{5}
$$
In this range $K/L=O(z^{-1+\theta/2})$. Only the necessity of a large signed projection is proved on an escape.

## 4. A single band

One may return to the centered representatives $|n|\le(L-1)/2$ and the denominator L in the spatial argument. Use $m=\lceil 12 L/z\rceil$ and the same r. Include zeros at $-2^b w$ for each exceptional w and all $2^b w\le L/2$. The cost per w is at most
$$
  O\left(\sum_{b\ge0}\frac{L}{z+2^b w}\right)
                            \ll L(1+\log z)/z .
$$
This gives a single band at zero of degree $O(L\sqrt q(1+\log z)/z)$. The test uses $k$ in place of $\bar2 k$. For negative representatives the kernel bound is then $(z/(8(w+z)))^{2r}$ with w the full magnitude, since $\|(w+z)/L\|\ge(w+z)/(3L)$. Applying $h_q(\pm 2^b w)\le 4^b h_q(\pm w)$ to odd w, then summing $(2^b w/z)^2$ times the corresponding kernel bound over b as in Lowpass §4, costs an absolute constant on the positive side and $O(8^{-2r})$ on the negative side. Thus (4)–(5) persist with this alternative test.

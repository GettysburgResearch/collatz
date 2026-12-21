# A small list misses almost all of the parity spectrum

**PROPOSED.** Use $T(2x)=x$ and $T(2x+1)=3x+2$. Let $M_j=2^{j+1}$, $e(u)=\exp(2\pi i u)$, $f_j(x)=(-1)^{T^j x}$ and
$$
           F_j(k)=\mathbb E_{x\bmod M_j}f_j(x)e(-kx/M_j).
$$
The first $j$ departures depend on $x\bmod 2^j$ and adding $2^j$ flips $f_j$, so $F_j$ is supported on odd frequencies and has squared Euclidean norm one. Frequencies always use the **centered integer representative** $-M_j/2<k\le M_j/2$.

**List bound.** For $n\ge1$, every nonempty set $E$ of frequencies modulo $M_n$, and each fixed $\eta>0$,
$$
   \boxed{\displaystyle
       \sum_{k\in E}|F_n(k)|^2
            \ll_\eta n^{-1/4+\eta}\sqrt{1+\log |E|}.}              \tag{1}
$$
In particular for any $0<\delta<1/2$ every list of $\exp(n^{1/2-\delta})$ frequencies carries $O_\delta(n^{-\delta/4})$ squared mass. A Shannon entropy lower bound by itself would allow almost all mass on just one frequency. The [earlier entropy argument](../space/STREAM.md#4-why-the-entropy-grows-at-least-as-sqrt-h) and the result here address different questions.

The proof uses [two forbidden regions](PHASE.md) and elementary operator estimates. Its key distinction is between an exact multiplication by three on signed integers and a multiplication followed by adding a nonzero multiple of the current modulus. The latter events are controlled in two directions. Forward damping forces the norm down, since most of the evolution then resembles binomial averaging. A final vector on a small list changes little under that damping in its pairing with the evolution, by a backward norm estimate. See [the applications](APPLICATIONS.md) for ordinary inputs.

## 1. The forward isometry

Define $U_j$ from frequency vectors at level $j$ to level $j+1$ by
$$
 (U_jv)(k')=\frac12\left(v(k'\bmod M_j)+e(r/M_{j+1})v(r\bmod M_j)\right),
 \qquad r=3^{-1}k'\bmod M_{j+1}.                               \tag{2}
$$
Then $F_{j+1}=U_j F_j$. Split the transform over $x=2y,2y+1$, which give $f_j(y),f_j(3y+2)$ respectively. The odd branch has phase $e((4r-k')/M_{j+1})=e(r/M_{j+1})$. Summing squares over the two lifts of $k'\bmod M_j$ cancels the cross term as the odd phase changes sign. Summing over all such residues proves that $U_j$ is an isometry for the ordinary counting $\ell^2$ norm. Odd input frequencies stay odd.

Label the two summands by $b=0,1$. A directed edge from $k$ to $k'$ has
$$
                       k'=3^b k+m M_j
$$
for an integer $m$. Call the edge a wrap if $m\ne0$. Put
$$
             B_j=\{k: |k|/M_j\ge1/16\},
$$
and also use $B_j$ for its coordinate projection. Every wrap touches at least one $B$ because $2/16+3/16<1$.

For a parameter $D\ge5$, project out the two regions in [PHASE (1)](PHASE.md) at all $j\ge D$. Denote this diagonal projection onto the **remaining** frequencies by $P_j$. Put $P_j=I$ below $D$. Set $u_0=F_0$, $u_{j+1}=P_{j+1}U_j u_j$. At each step the difference from $F_{j+1}$ grows by at most $\|(I-P_{j+1})F_{j+1}\|_2$. Thus for every fixed $A>0$,
$$
                \|u_n-F_n\|_2\ll_A n D^{-A}.                      \tag{3}
$$

At any endpoint $(s,k)$ of a wrap that survives these projections,
$$
                2^{-D}\le |k|/M_s,\qquad v_3(k)\le D.              \tag{4}
$$
This also holds for the initial point $(0,1)$ and any nonzero odd frequency when $s<D$, by size. At later times, if $k\in B_s$ the second region gives the valuation bound. If $k\notin B_s$, the centered parent of the even branch is $k$ itself, so a wrap must use the odd branch. The integer $m$ satisfies $0<|m|<3$ by centered sizes. Hence $3\nmid k$ and the first region gives (4). This is where testing both regions matters.

## 2. The backward inequality

For a unit terminal vector $g_n$ supported on $E$, set
$$
                  g_j=U_j^* P_{j+1} g_{j+1}.
$$
We prove
$$
           \sum_{j=0}^n\|B_jg_j\|_2^2\ll 1+\log |E|.                \tag{5}
$$
This holds for arbitrary diagonal zero-one masks in place of all $P_j$.

Let $V=U_{j-2}^* P_{j-1} U_{j-1}^*P_j$ for $j\ge2$. Its $\ell^2$ operator norm is at most one. For each input frequency $k$ at level $j$, four labeled paths run backward, each of modulus $1/4$ before masking. Their absolute column sum is at most one. The two mixed paths end at the same residue $r\bmod M_{j-2}$, where $r=3^{-1}k\bmod M_j$. Their phases are $e(-r/M_j)$ and $e(-2r/M_j)$, by (2). If $k\in B_j$, then $\|r/M_j\|_{\mathbb R/\mathbb Z}\ge1/48$ since tripling gives $k/M_j$. If both paths survive, their combined modulus is at most $\frac12\cos(\pi/48)$. If one is removed the sum is at most $1/4$. The other paths can add at most $1/2$. Thus the column sum is at most
$$
           w(k)=\begin{cases}
           (1+\cos(\pi/48))/2 & k\in B_j,\\
           1 & k\notin B_j .
           \end{cases}
$$

For $1<p<2$ interpolation gives
$$
                 \|Vv\|_p^p\le \sum_k w(k)^{2-p}|v(k)|^p.           \tag{6}
$$
Indeed the analytic family $V\operatorname{diag}(w^{z-1})$ has norm at most one on $\ell^1$ at $\Re z=0$ and on $\ell^2$ at $\Re z=1$. At $\theta=2-2/p$ the same bound holds on $\ell^p$. To see it by the three-lines lemma, pair the family with unit vectors of $\ell^p$ and $\ell^{p'}$ under bilinear duality, replacing their nonzero magnitudes by powers $p(1-z/2)$ and $p'z/2$ respectively and keeping phases. The two boundary norms of the test vectors are one in the required spaces, and both exponents equal one at $\theta$. Substitution gives (6).

Summing the loss from (6) over the two parities of $j$ gives
$$
       (2-p)\sum_{j=2}^n\|B_j g_j\|_p^p\ll \|g_n\|_p^p+\|g_{n-1}\|_p^p
           \le 2 |E|^{1-p/2}.
$$
Here $1-w^{2-p}\ge(2-p)(1-w)$ on $B_j$. One adjoint step with a mask is a contraction on both $\ell^1$ and $\ell^2$ by its column sum and (2), hence also on $\ell^p$. All $g_j$ have Euclidean norm at most one, so their coordinate squares are bounded by the $p$th powers. Taking $2-p=1/(2+\log|E|)$ proves (5), adding the first two dates by hand.

## 3. Damping and the last wrap

Take $0<\epsilon\le1/2$. Define
$$
 h_0=F_0,\quad v_{j+1}=P_{j+1}U_j h_j,\quad
 h_{j+1}=(I-\epsilon B_{j+1})v_{j+1}.
$$
The norms of $h_j$ are nonincreasing and
$$
          \sum_{j=1}^n \|B_jv_j\|_2^2\le1/\epsilon,                \tag{7}
$$
by the squared norm loss $2\epsilon-\epsilon^2$ on these coordinates. Consequently $\sum_{j=0}^n\|B_j h_j\|_2^2\le 1+1/\epsilon$.

Let $W_j$ denote the part of $U_j$ using wrapped edges only. Put
$$
   a_0=h_0,\qquad
   a_{j+1}=(I-\epsilon B_{j+1})P_{j+1} W_j h_j.
$$
Each row of $W_j$ has at most two summands of modulus $1/2$, each input column supplies at most four. Thus $\|W_j\|_{2\to2}\le\sqrt2$ by Cauchy–Schwarz and counting. The same bound holds for $U_j-W_j$. Each wrap touches the large-frequency band. Separate outputs at $|k'|/M_{j+1}=1/8$. A wrap below that threshold can come only from $B_j$, since $1\le |m|\le 3|k|/M_j+2|k'|/M_{j+1}$. At or above that threshold, write the masked wrap part as the full output there minus the masked nonwrap part. Any such nonwrap has $|k|/M_j\ge1/12$ so also comes from $B_j$. Hence
$$
 \|a_{j+1}\|_2\le \|B_{j+1}h_{j+1}\|_2+2\sqrt2\|B_j h_j\|_2,
 \qquad \sum_{s=0}^n \|a_s\|_2^2\ll 1/\epsilon.                   \tag{8}
$$

Expand $h_t$ by its last wrap. More precisely, substitute the recurrence with $a_s$ as source and only nonwrap edges in the homogeneous part. For a point $(s,k)$ in the support of $a_s$, that homogeneous propagation after $r=t-s$ steps only reaches $3^b k$, $0\le b\le r$, with coefficients of modulus at most $2^{-r}\binom rb$. This follows by counting the possible ordered edge labels, since all masks have modulus at most one. No wrap means ordinary signed equality, and all these target integers are distinct for fixed $k\ne0$. The squared Euclidean norm from that unit point is at most
$$
                    4^{-r}\binom{2r}r\ll(1+r)^{-1/2}.
$$

For any fixed terminal point $(t,k')$, only $O(D^2)$ source points contribute. Indeed the signed three-free part $l=k'/3^{v_3(k')}$ is preserved, and (4) gives $k=3^a l$, $0\le a\le D$. Each such $k$ allows $O(D)$ levels $s$ since $2^{-D}\le|k|/2^{s+1}\le1/2$. Cauchy–Schwarz at the terminal point, followed by summation, now gives
$$
   \|h_t\|_2^2\ll D^2\sum_{s=0}^t \frac{\|a_s\|_2^2}{\sqrt{1+t-s}}.
$$
Sum over $t\le n$, use (8), and use the nonincrease of the full norms to obtain
$$
                \|h_n\|_2^2\ll \frac{D^2}{\epsilon\sqrt n}.          \tag{9}
$$

## 4. Comparison on a small list

Pair the difference between the two masked forward evolutions against the undamped masked adjoint. Telescoping gives
$$
   |\langle u_n-h_n,g_n\rangle|
     = \left|\epsilon\sum_{j=1}^n\langle B_jv_j,g_j\rangle\right|
     \ll \sqrt{\epsilon(1+\log |E|)}
$$
by (5) and (7). In particular there is no assumption that damping preserves the arithmetic estimates of [PHASE](PHASE.md). The deletion of the two regions was compared with the true vector **before** any damping in (3).

Take $g_n$ in the direction of $F_n$ restricted to $E$ if this is nonzero, and write $L=1+\log|E|$. By (3) and (9),
$$
   \left(\sum_{k\in E}|F_n(k)|^2\right)^{1/2}
       \ll_A nD^{-A}+D\epsilon^{-1/2}n^{-1/4}+\sqrt{\epsilon L}.
$$
Take $0<\eta<1/4$, $D=\lceil n^\eta\rceil$ and $\epsilon=Dn^{-1/4}/\sqrt L$ for sufficiently large $n$. Choosing $A$ large in terms of $\eta$ proves (1) after squaring. Remaining bounds follow by decreasing $\eta$ or adjusting the constant.

The argument concerns the distribution of an entire Fourier transform. It does not require exponential decay at each individual frequency. A single coefficient of polynomial size is consistent with (1).

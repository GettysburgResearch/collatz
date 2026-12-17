# When a parity mark first feels the standard cycle

**Proposed written companion to [Signs](SIGNS.md), with the same inputs.** The signed response on the earlier side has order $n^{-k/2}$. We locate the first competing term for a cluster of $k$ positions. Even the standard cycle gives an obstruction at this scale.

## 1. A second term

Use the notation and input population of [Signs §§1–2](SIGNS.md). Let $0<\eta<1/8$, fix $C>0$ and let
$$
   m=n-d,\quad n^\eta\le d\le C\sqrt{n\ln n},\qquad
   I\subset[m,m+n^\eta/2],\quad \min I=m,\quad |I|=k\ge1.
$$
Write
$$
   v_m=\frac{\nu m-L}{h_m},\qquad p_m=\Phi(v_m),\qquad
   G_m(j)=\frac1{\tau\sqrt m}\phi\left(v_m-\frac j{\tau\sqrt m}\right).
$$
The following measure is the part of (4) of Signs at $m$ corresponding to cycles and escapes. Its mass is $p_m(1+o(1))$.
$$
   C_m=p_m\sum_{A\ {\rm cyclic}}d_A U_A+
          \sum_{A\ {\rm escaping}}d_A\sum_{j\ge0}
                         G_m(j)\delta_{r_{A,j}} .
$$
For a signed measure $\mu$ define the contraction
$$
    \mathcal T\mu=\sum_y\mu(y)
                \left(\prod_{i\in I}s_{i-m}(y)\right)\delta_{T^d y}.
$$
Then uniformly for the indicated dates and marks,
$$
 \boxed{\displaystyle
  \mathbb E\left[\left(\prod_{i\in I}s_i(X)\right)\delta_{T^n X}\right]
       = n^{-k/2}\mathcal D_n^{(k)}(t_n)+\mathcal T C_m
                          +o_{\ell^1}(n^{-k/2}+p_m) .}              \tag{1}
$$
As in Signs, we may also initially condition on any individual residue modulo an odd $M$ with $\log M\le n^{1/8}$.

For example if every positive orbit reaches one and $k=1$, testing (1) against the terminal parity gives
$$
     \mathbb E[s_m(X)s_n(X)]
               =(-1)^d p_m+o(n^{-1/2}+p_m).                        \tag{2}
$$
This term does not require any nonstandard behavior. Under the same assumption the norm of $\mathcal T C_m$ for any $k$ is $p_m$ because the two starting states have disjoint terminal images on the standard cycle.

In particular when $d/\sqrt{n\ln n}\to c>0$,
$$
                p_m=n^{-c^2/(2\tau^2)+o(1)}.
$$
At the finer scale $-v_m=\sqrt{k\ln n-\ln\ln n+z+o(1)}$,
$$
      n^{k/2}p_m\longrightarrow \frac{e^{-z/2}}{\sqrt{2\pi k}} .
$$
Both assertions follow from the elementary Gaussian tail estimate $\Phi(-u)\sim\phi(u)/u$. Thus the constant $\tau\sqrt k$ for earlier marks in [Signs (5)](SIGNS.md) is sharp even under positive Collatz.

## 2. A cut before the marked interval

Choose a fixed $A>C+1$ so large that $A>\tau\sqrt{k+4}$. Set
$$
   l=n-\lceil A\sqrt{n\ln n}\rceil,\qquad R=m-l,
   \qquad u_j=(2j-l)/\sqrt l .
$$
By [Signs §3](SIGNS.md) with no marks up to $l$ and a buffer ending before $m$, replace the first $l$ bits by fair bits and take a fresh harmonic sample at
$$
   w_j=L-\nu l+h_l u_j,\qquad j\sim{\rm Bin}(l,1/2).
$$
The cost in sum norm for the entire observed measure is $o(n^{-k/2})$. Indeed the earliest required genuine observation is at $m$, the available buffer is $R\gg\sqrt{n\ln n}$, and the maximal inequality there has exponent $A^2/(2\tau^2)$. If $w_j$ is too small to define a sample, give it any law.

Put
$$
      z_j=w_j-\nu R=L-\nu m+h_l u_j,\qquad D=n^{1/3}.
$$
We use these estimates on the binomial weights $p_l(j)$,
$$
\begin{split}
     \Pr\{z_j\le-D\}&=(1+o(1))p_m,\qquad
     \Pr\{|z_j|\le D\}=o(p_m),\\
     \Pr\{z_j<-\sqrt n\,(\ln n)^{1/4}\}&=o(p_m).                   \tag{3}
\end{split}
$$
For details, $v_m$ is bounded above and $|v_m|=O(\sqrt{\ln n})$. By Stirling's formula the binomial masses are $(1+o(1))(2/\sqrt l)\phi(u_j)$ uniformly for $|u_j|\le B\sqrt{\ln n}$, with $B$ any fixed constant. Beyond that range the total probability is $o(p_m)$ for sufficiently large $B$ by a binomial tail estimate. The mesh moves each standardized Gaussian argument by $O(n^{-1/2})$. The boundary $z_j=0$ is at $u_j=(h_m/h_l)v_m$, within $O((\ln n)/\sqrt n)$ of $v_m$. Shifting this by $O(D/\sqrt n)$ changes the cumulative probability by a relative $o(1)$ since $\phi(v)/\Phi(v)\ll1+|v|$ for $v$ bounded above. Shifting it to the left by a multiple of $(\ln n)^{1/4}$ reduces the probability to $o(p_m)$, by the Gaussian tail or by the density ratio. This proves (3). The same comparison at mesh $1/(\tau\sqrt m)$ justifies the asserted mass of $C_m$.

## 3. The large negative values of the nominal log size

On
$$
    -\sqrt n\,(\ln n)^{1/4}\le z_j\le-D
$$
we have $w_j\sim\nu R$, tending uniformly to infinity. The law at date $m$ from this fresh sample is given by [Signs (8)](SIGNS.md), with log-size mean $z_j$ and standard deviation $h_R$. The background has norm $o(1)$ since $D/h_R\to\infty$. The cyclic coefficient is $1+o(1)$ and the escaping weights are
$$
              \frac{\nu}{h_R}\phi\left(\frac{z_j+\nu i}{h_R}\right),
                       \qquad i\ge0.                              \tag{4}
$$
All errors here are uniform $o(1)$ before multiplication by the probability of this range. Thus after summing we pay only $o(p_m)$. The omitted negative tail and $|z_j|\le D$ can be dropped at cost $o(p_m)$ by (3).

On averaging (4) over the retained $j$, the weights on $i\ge0$ differ from $G_m(i)$ by $o(p_m)$ in sum norm. To check the relative error, first use the local binomial estimate of §2 and replace the sum over $u_j$ by the normal integral over the same range. For the density weights this has relative error $o(1)$ on each mesh cell with $|u_j|\le B\sqrt{\ln n}$. For (4) itself, a mesh cell moves $z_j$ by $O(1)$, changing the entire vector in sum norm by $O(1/h_R)$ by differentiation and the variation estimate of Signs §2. Boundary cells cost $o(p_m)$ by (3) and the same density bound. The full integral over all $u$ gives $G_m(i)$ exactly by Gaussian convolution since $h_l^2+h_R^2=h_m^2$. To extend the range, the omitted negative and central regions cost $o(p_m)$ as before. On $z>D$ the sum over $i\ge0$ of the kernel is $O(\exp(-cD^2/R))=o(p_m)$, since $p_m$ is at least an inverse power of $n$. This proves the claim. Applying $\mathcal T$ to the resulting law gives precisely the term $\mathcal T C_m$ in (1), up to $o_{\ell^1}(p_m)$.

## 4. The large positive values

On $z_j>D$, start a second fair replacement from $l$ to
$$
      \ell=m+\lfloor 3n^\eta/4\rfloor .
$$
Use [Signs §3](SIGNS.md) with all $k$ marks, $H_*=\lceil n^{\eta/4}\rceil$, width cutoff $D/2$ and no additional modulus. Take the logarithmic accuracy exponent sufficiently large in terms of $k,\eta$. There is room on both sides of this second cut for the buffers containing no marks. The nominal drift by $\ell$ leaves size parameter at least $D-O(n^\eta)$, so the probability of crossing the width cutoff during this second replacement is $O(\exp(-cD^2/R))$. Uniformly over retained $j$ the cost is $o(n^{-k/2})$.

After this replacement the signed conditional measure for each $j$ has norm $O_k((\ell-l)^{-k/2})$ by [Signs (7)](SIGNS.md). We can therefore **extend the fair formula to all first-block grades** including $z_j\le D$ at cost $O_k(p_m(\ell-l)^{-k/2})=o(p_m)$ by (3). This uses the norm bound for the fair conditional measure, with arbitrary probability at an empty band. It does not replace the actual negative part twice.

The two blocks now combine into the single expression (6) of Signs with cut $\ell$. Its norm is $O_k(n^{-k/2})$ by the signed binomial estimate again. If $d/\sqrt{n\ln n}\to0$, we have $n^{-k/2}=o(p_m)$, so this is already enough for (1). If that ratio is bounded below by a positive constant, then $n-\ell\gg\sqrt{n\ln n}$, and the Gaussian convolution in [Signs §4](SIGNS.md) evaluates the expression as
$$
         n^{-k/2}\mathcal D_n^{(k)}(t_n)+o_{\ell^1}(n^{-k/2}).
$$
That convolution needs only $n-\ell\gg\sqrt{n\ln n}$ here. The larger constant in the earlier result was used for the probability of a premature width stop during replacement, already accounted for in this proof. The two cases suffice by taking subsequences, completing (1).

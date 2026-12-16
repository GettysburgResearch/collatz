# A low-frequency positive edge with the negative cycles removed

**PROPOSED.** This is a one-sided Fourier criterion for the stationary
measure in [Mass](../dual/MASS.md). All its Fourier weights are
nonnegative and sum to one **before** applying the phase for the
selected positive integer. Only a vanishing fraction of the trit
frequencies is needed as the selected integer grows. The desired
cancellation of this signed sum remains **OPEN**.

## 1. The test

Write $L=3^q$, $q\ge1$, $h_q(n)=L\sigma(n+L\mathbb Z_3)$, where
$\sigma=\sigma_2$ in Mass. Use $e(t)=\exp(2\pi i t)$ and the actual
stationary phases
$$
 \phi_q(k)=\int_{\mathbb Z_3} e(k(n\bmod L)/L)\,d\sigma(n).
$$
Write $M_q=M_q(2)$ for the decreasing positive mass in Mass, and put
$\theta=H_2(\log_3 2)<1$, with $H_2$ the binary entropy in bits.

For each positive odd $z\le L/4$ the finite construction in §3 gives
$c_{-k}=c_k\ge0$, $\sum_k c_k=1$, supported on integers
$$
         |k|\le K\ll \frac{L z^{\theta-1}}{\sqrt{1+\log z}} .
$$
Define the real sum
$$
           F_q(z)=\frac L{z^2}\sum_{0<|k|\le K}
                     c_k e(-kz/L)\phi_q(k).
$$
There is an absolute constant $C$ with
$$
 \boxed{\quad
       \frac{h_q(z)}{z^2}-Cz^{-3/2}
              \ \le\ F_q(z)\ \le\ C M_q+Cz^{-2} .\quad}           \tag{1}
$$
Thus absence of positive escapes is equivalent to
$$
           \lim_{R\to\infty}\liminf_{q\to\infty}
            \max_{\substack{R\le z\le L/4\\z\ {\rm odd}}}
                         (F_q(z))_+ =0 .                         \tag{2}
$$
The liminf can equally be a limsup. Indeed, with no escapes $M_q$
tends to zero. On an escape from a fixed odd launch $y$ the endpoint
$z=S^q y$ tends to infinity and is eventually $\le L/4$, since
$S(x)+1\le(3/2)(x+1)$. By Mass (2) its term has
$h_q(z)/z^2\ge H_q(y)^{-2}\ge H(y)^{-2}>0$. The upper bound in (1)
does not assert the needed cancellation.

**The sign obstruction.** Direct smoothing can be exponentially
misleading. For $w>0$ odd put
$$
                  R_-(w)=\frac{3w-1}{2^{v_2(3w-1)}} .
$$
The signed odd map fixes $-1$, so $h_q(-1)\ge(9/4)^q$ by taking
the inverse branch $a=1$ at every step. For instance the kernel
$|\frac1m\sum_{j<m}e(j(n-z)/L)|^2$ has value bounded below at
$n=-1$ when $m(z+1)\le L/4$, by the sine quotient. Its nonnegative
spatial test $\sum_{n\bmod L}h_q(n)P(n)/z^2$ therefore costs at least
a constant times $(9/4)^q/z^2$ from this one residue. This diverges
even on many growing scales. The treatment of the negative edge
below is essential.

## 2. Sparse negative return points and the other negative mass

Let $W_q$ consist of the positive odd $w$ with $R_-^j(w)=w$ for
some $1\le j\le q$. At any bounded range this is a finite decidable
test. We need two estimates
$$
 \#\{2^b w\le Y:w\in W_q,\ b\ge0\}\ll
             Y^\theta/\sqrt{1+\log Y},\qquad
       \sum_{\substack{w>0\ {\rm odd}\\w\notin W_q}}
                         \frac{h_q(-w)}{w^2}\ll1 .               \tag{3}
$$
Both are uniform in $q$.

Here is an elementary count for the negative branch. Use
$T_-(x)=(3^u x-u)/2$ with $u=x\bmod2$, on positive integers.
For the union of all its periodic states, or the states of any
finite simple trajectory segment, let $N(Y)$ count members $\le Y$.
Take $k=\lfloor\log_2 Y\rfloor$ and $\alpha=\log_3 2$. In the segment
case discard the last $k$ dates. The $k$-step map is injective on the
retained starts in either case. Words with $r\le\alpha k-1$ ones
go to heights at most $3^r 2^{-k}Y\le Y/3$, thus give at most
$N(Y/3)$ starts. Each other word fixes one residue modulo $2^k$ and
thus at most two starts. Their word count is
$O(2^{\theta k}/\sqrt{k})$ by Stirling and a geometric binomial
tail since $\alpha>1/2$. Iterating
$$
          N(Y)\le N(Y/3)+O(k+Y^\theta/\sqrt{k})
$$
for $Y\ge2$ gives $N(Y)\ll Y^\theta/\sqrt{1+\log Y}$. The last
half of the geometric sum is negligible compared with the claimed
bound. This is the origin-interval version of the counting argument
in [Critical](../renewal/CRITICAL.md) with the negative branch sign.
In particular $\sum 1/x$ on any such simple segment is bounded by
an absolute constant by dyadic summation. The $w\in W_q$ are
periodic states of $T_-$. Summing $N(Y/2^b)$ proves the first
estimate of (3).

For the second, apply the inverse formula of Mass to a negative odd
endpoint $-w$. Each allowed step has predecessor
$-(2^a w+1)/3$, negative and odd. Its exact halving count for $R_-$
is $a$. Each contributing path $y_0,\ldots,y_q=w$ of magnitudes is
simple if $w\notin W_q$, since any repetition puts $w$ on a cycle
of odd period at most $q$. Inserting all intermediate shortcut
states preserves simplicity. A repetition of an even state would
give a repetition of the next odd state. For a word of gain $g$,
$$
         \frac{g^2}{w^2}
          =\frac1{y_0^2}\prod_{i<q}(1-1/(3y_i))^{-2}
          \ll \frac1{y_0^2}.
$$
The reciprocal sum bound just proved controls the product. Every
positive odd $y_0$ has only one endpoint, proving (3).

Finally for either sign and $b\ge0$, the inverse recurrence gives
$$
                  h_q(\pm 2^b w)\le 4^b h_q(\pm w).             \tag{4}
$$
Indeed the allowed first inverse exponents $a$ on the left become
the subset $a+b>b$ on the right with weights smaller by $4^b$.

## 3. Constructing the Fourier weights

Use representatives $|n|\le (L-1)/2$. Write
$\mathcal W=\{2^b w\le (L-1)/2:w\in W_q,\ b\ge0\}$.
For $d\in\mathcal W$ let
$$
 t_d=\|(z+d)/L\|_{\mathbb R/\mathbb Z},\qquad
 j_d=\left\lceil\frac1{4t_d}\right\rceil,\qquad
 a_d=\cos(2\pi j_d t_d).
$$
Since $0<t_d\le1/2$, $1/4\le j_dt_d<3/4$ and $a_d\le0$.
The polynomial
$$
        Q_d(t)=\left(\frac{\cos(2\pi j_d t)-a_d}{1-a_d}\right)^2
$$
lies in $[0,1]$, peaks at zero and vanishes at $t=-(z+d)/L$.
All Fourier coefficients are nonnegative by expansion. Because
$z+d\le 3L/4$ we have $t_d\ge(z+d)/(3L)$, so its degree is
$O(L/(z+d))$.

Take $m=\lceil L/\sqrt z\rceil$ and put
$$
      P(t)=\left|\frac1m\sum_{j=0}^{m-1}e(jt)\right|^4
                        \prod_{d\in\mathcal W}Q_d(t)
          =\sum_{|k|\le K} c_k e(kt).
$$
All factors have nonnegative Fourier coefficients summing to one.
The first factor has largest coefficient at most $1/m$ by convolution
of the two normalized triangular coefficient lists. Thus $c_0\le1/m$.
The degree bound follows from (3) by dyadic summation of
$L/(z+d)$ below and above $z$. The first factor has degree $2(m-1)$,
which fits the same bound since $\theta>1/2$. Frequencies are written
as integers, so only when $K<L/2$ do they form a single proper band
without wrapping. This holds uniformly once $z$ is large.

## 4. Testing both signs

The nonnegative spatial expression
$$
       \frac1{z^2}\sum_{|n|\le(L-1)/2}h_q(n)P((n-z)/L)
                    =F_q(z)+\frac L{z^2}c_0                     \tag{5}
$$
includes $h_q(z)/z^2$. The last term is at most $z^{-3/2}$. This
proves the lower bound. For the upper bound the zero residue has
$h_q(0)=0$ by the inverse rule, and all $n=-d$ for $d\in\mathcal W$
give exactly zero. The sine quotient and $|n-z|\le3L/4$ give
$$
          P((n-z)/L)\ll\min\{1,\ z^2/|n-z|^4\}
$$
with the value one allowed at $n=z$. For fixed odd $w>0$, over
$u=2^b w\le (L-1)/2$,
$$
 \sum_b (u/z)^2 P((u-z)/L)\ll1,\qquad
 \sum_b (u/z)^2 P((-u-z)/L)\ll z^{-2}.
$$
In the first sum use the trivial bound through $u\le2z$ and then
the fourth-power decay. In the second sum use the fourth-power
bound throughout and split at $u=z$. Both comparisons are geometric.
Combining them with (4) and then (3) gives the upper bound in (1).

This construction removes negative periodic leakage without any
classification of negative cycles. The remaining Fourier test is
signed because of the translation by $z$. Positivity of the weights
cannot be substituted for cancellation of the phases.

Run `python3 -B check_lowpass.py` to check the finite inverse rows,
frequency multipliers, negative zeros and the transform identity.

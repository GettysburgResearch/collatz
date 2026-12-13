# All large mixed coefficients and all large primitive profiles

**PROPOSED written theorem.** We classify the characters for which
the order in [JOINT (1)](JOINT.md) is attained. For the parity
profiles we get a two-term representation with bounded coefficients
and a sharp limiting maximum in terms of the largest single profile.

Let $G_h$ be the constants of [PRIMITIVE](PRIMITIVE.md) and
$\varphi$ the standard normal density. Put
$$
 \mathcal I=\{h\in\mathbb Z_{>0}:(h,6)=1\},\qquad
 M=\max_{h\in\mathcal I}|G_h|.
$$
This is a positive attained maximum by PRIMITIVE (1) and
[PR 229, Profile](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md).
For every fixed $\epsilon>0$, all sufficiently large $h\in\mathcal I$
satisfying $(\log_2 h)|G_h|\ge\epsilon$ have the form
$$
  \boxed{\displaystyle
       h=2^{m+1}a+3^j b,\quad
       a,|b|\in\mathcal I,\quad a+|b|\ll_\epsilon 1,\quad
       |2j-m|\ll_\epsilon\sqrt m.}                                \tag{1}
$$
The exponents are nonnegative integers. In particular
$$
 \begin{split}
   &\#\{h\in\mathcal I: 2^N\le h<2^{N+1},\
                    (\log_2 h)|G_h|\ge\epsilon\}\ll_\epsilon\sqrt N,\\
   &\boxed{\displaystyle
        \limsup_{\substack{h\to\infty\\ h\in\mathcal I}}
                      (\log_2 h)|G_h|=2\varphi(1) M^2 .}
 \end{split}                                                       \tag{2}
$$
We do not compute M. The arguments include the inputs of
[tripling separation](SEPARATION.md), in particular the classical
Subspace Theorem. The constants are ineffective.

## 1. A mixed inverse statement

Use the simultaneous real and ternary limits $(R,Z)$ and set
$$
 \chi_{\lambda,\theta}(R,Z)=e(\lambda R-\{\theta Z\}_3),\qquad
 \mathcal F(\lambda,\theta)=\mathbb E\chi_{\lambda,\theta}(R,Z).
$$
Here $\theta$ is taken modulo $\mathbb Z_3$. Its depth is
the least integer $k\ge0$ with $3^k\theta\in\mathbb Z_3$.
Take $\lambda>0$, and for $k\ge1$ put
$n=\lfloor\log_2(3^k\lambda)\rfloor$. If n is sufficiently
large and $n|\mathcal F(\lambda,\theta)|\ge\epsilon$, then
$$
 \boxed{\begin{aligned}
    &|2k-n|\ll_\epsilon\sqrt n,\qquad
       H=2^m a,\quad a\in\mathcal I,\quad
       a+|m-n|\ll_\epsilon 1,\\
    &\lambda=3^{-k}H+\lambda_0,\qquad
       \theta=3^{-k}H+\theta_0\bmod\mathbb Z_3,\qquad
       |\lambda_0|+\operatorname{depth}(\theta_0)\ll_\epsilon1 .
 \end{aligned}}                                                    \tag{3}
$$
The key restriction is that **one integer H fits both coordinates**
up to a bounded real error and a character of bounded depth.

## 2. Keeping one count

Write $Q_l$ for the number of ones among the outermost l
independent bits in the series. Uniformly in $l\ge0$ and every
complex function w of modulus at most one,
$$
 \left|\mathbb E\, w(Q_l)\chi_{\lambda,\theta}(R,Z)\right|
      \ll (1+k+\log(1+|\lambda|))^{-1/2},\qquad
                          k=\operatorname{depth}(\theta).         \tag{4}
$$
This estimate permits either sign of $\lambda$ and also zero.

The rapid tails of JOINT (4) are still valid with this mark.
In the pair-of-gaps proofs of [FOURIER §1](FOURIER.md)
and the primitive trit estimate in [JOINT §1](JOINT.md),
condition on all pair totals, including the later ones if
necessary. The count at a fixed bit length l depends on
the split of at most one pair, the one straddling the
cutoff. Reveal this split as well. This costs at most a
constant factor in the positive upper bound using the number
of white pairs of sum three. In the trit proof reveal any
unpaired gap used by the character. The square-root
perturbation bound is unchanged. This gives the marked
version of the compact-frequency input and the pure
marginal estimates with the mark.

Use conjugation for negative $\lambda$. As in JOINT,
$k=0$ or $\lambda=0$ or $3^k|\lambda|<2$ are settled by
the marginal estimates and the small perturbation bound.
Otherwise expose n bits. On the remaining series the
frequency pair has the form in JOINT (4) with
$s=-k+Q_n$, real parameter $2^{-n}3^k\lambda\in[1,2)$
and unit parameter $2^{-n}3^k\theta$. The remaining mark
is constant or a function of $Q_{l-n}$ on the fresh
series. The intercept contributes a unit complex factor.
Thus the absolute expectation is at most
$$
                  C_A \mathbb E(1+|Q_n-k|)^{-A}.
$$
The maximum fair binomial mass gives $O(n^{-1/2})$,
and $k>2n$ gives $O_A(k^{-A})$. This proves (4).

## 3. The large dyadic part

In (3) write $a_0=2^{-n}3^k\lambda,\ u_0=2^{-n}3^k\theta$
with a fixed representative for $\theta$. Use the array
$G_{i,s}=F_s(2^i a_0,2^i u_0)$ of JOINT, distinct from
the single-index profile constants. We have
$\mathcal F(\lambda,\theta)=G_{n,-k}$.
The first restriction on k follows at once from JOINT (3).

Apply JOINT §§3–4 at horizon $N=\lfloor3n/4\rfloor$,
with K fixed sufficiently large depending on $\epsilon$.
If there is no quiet path as in §3 there, §4 gives
$$
       \|G_N\|_1\le \rho^K C n^{-1/2}+O_K(n^{-2}),
$$
since the row at $\lfloor N/2\rfloor$ has norm
$O(n^{-1/2})$. The constant C is independent of K,
and $\rho<1$ is fixed. Smoothing by the dominating
binomial kernel from N to n gives a contradiction to
the lower bound, first choosing K and then n large.

So we have a quiet path from dates l through r of length
$\gg_\epsilon n$, and $t=\lfloor(l+r)/2\rfloor$. By
JOINT §3 there is a positive integer h prime to three with
$h/2^l\in[1/4,8]$ such that
$$
 \sum_s\left|G_{t,s}-F_s(2^{t-l}h,2^{t-l}h)\right|
                                \ll_\epsilon n^{-3}.             \tag{5}
$$
In addition, for some fixed $\eta,c>0$ depending on
$\epsilon$, whenever $|s+t/2|\le\eta N$ the two
ternary characters at this index agree and the real
frequencies differ by $\ll_\epsilon e^{-cn}$.
These stronger statements before taking expectations
are part of the proof of (5).

Write $h=2^b a$ with a odd. By JOINT (6), the integer
row at t is the difference of a binomial kernel convolved
with $B_s(a)$, divided by two. Its supremum is at most
$$
     \frac{C_\epsilon}n\sum_s |B_s(a)|
                        \ll_\epsilon \frac1{n(1+\log a)}.         \tag{6}
$$
Here $t-l+b\gg_\epsilon n$, and the maximum absolute
first difference of the binomial is $O(1/n)$ by splitting
into two halves as in SIGNED §7. The last bound uses
[PRIMITIVE (1)](PRIMITIVE.md).
Since the supremum norm can only decrease in the actual
recursion, (5)–(6) and the starting hypothesis imply
$a\ll_\epsilon1$. Put $m=n-l+b$, so that $|m-n|\ll_\epsilon1$
by the bounds on $h/2^l$, and $H=2^m a$.

## 4. The residual character

Subtract the diagonal $3^{-k}H$ from both coordinates as
in (3). We prove that the residual pair stays bounded.
Expose the outermost $p=n-t$ bits of the series. In the
diagonal character the intercept contributes exactly one,
as $m\ge p$ and every integer multiplied by a power of
three has trivial diagonal phase. The diagonal part on
the tail has conditional expectation
$$
               V(Q_p)=F_{-k+Q_p}(2^{t-l}h,2^{t-l}h).
$$
This has modulus $O_\epsilon(1/n)$ by (6).

In the residual character we can discard the remaining
series in mean modulus at cost $O_\epsilon(e^{-c' n})$.
Indeed the residual tail has precisely the difference
of the frequencies at index $s=-k+Q_p$ in (5).
With exponentially high probability $|s+t/2|\le\eta N$,
by the restriction on k and the binomial tail. On this
event the trit difference vanishes and the real difference
is exponentially small, so use the finite square-root
moment on the fresh tail. Discarding this residual tail,
taking the conditional expectation of the diagonal part
and restoring the residual tail in the resulting average
therefore gives
$$
       \mathcal F(\lambda,\theta)=
          \mathbb E\, V(Q_p)\chi_{\lambda_0,\theta_0}(R,Z)
                                      +O_\epsilon(e^{-c'n}).
$$
By (4) with the normalized mark $nV/C_\epsilon$, the
right side would be too small unless
$|\lambda_0|+\operatorname{depth}(\theta_0)\ll_\epsilon1$.
This proves (3).

## 5. The limiting values

Conversely, suppose the parameters in (3) have a fixed a,
$m\to\infty$, $(2k-m)/\sqrt m\to z$ finite, and residual
frequencies in a bounded set as specified there. Then
$$
     m\mathcal F(\lambda,\theta)=
              -2z\varphi(z)G_a\,\mathcal F(\lambda_0,\theta_0)
                      +o(1).                                     \tag{7}
$$
Expose $\lceil C\log m\rceil$ bits with a sufficiently
large constant C. As in [PRIMITIVE §2](PRIMITIVE.md), removing
the residual tail costs $o(1/m)$ by the square-root moment,
the bounded trit depth and the binomial tail. The diagonal
intercept again has trivial phase, and the conditional
expectation times m tends to $-2z\varphi(z)G_a$ uniformly
over the exposed grades by [SIGNED (12)](SIGNED.md).
This proves (7) with an error uniform on each fixed bounded
residual set.

In particular, with k fixing the **exact** depth,
$$
 \boxed{\displaystyle
  \lim_{k\to\infty} k\sup_{\lambda\in\mathbb R,\
          \operatorname{depth}(\theta)=k}
           |\mathcal F(\lambda,\theta)|=\varphi(1)M .}           \tag{8}
$$
Indeed if $k|\mathcal F|$ is bounded away from zero,
conjugate to take nonnegative real frequency. The pure
or tiny real case $3^k\lambda<2$ is excluded by JOINT §1.
The marked-input argument in §2 also excludes bounded n
or $k>2n$ when k is large by taking a sufficiently high
power of saving off the binomial support. Thus
$n|\mathcal F|$ is bounded below and (3) applies.
Pass to subsequences with fixed a and limiting z. We
have $k/m\to1/2$, $|\mathcal F(\lambda_0,\theta_0)|\le1$
and $\sup_z|z\varphi(z)|=\varphi(1)$. This gives the upper
bound by (7). For the lower bound take a maximizing a,
$m=2k-\lfloor\sqrt{2k}\rfloor$ and zero residual pair.
The depth is exactly k since a is a unit at three.

## 6. Primitive profiles

Now write p temporarily for a large primitive numerator.
If $(\log_2 p)|G_p|\ge\epsilon$, then
$$
            |B_{-k}(p)|\gg_\epsilon 1/\log p
$$
for some k by [PRIMITIVE (5)](PRIMITIVE.md). Indeed retain
a fixed sufficiently large radius about its maximizing
index so the tail is less than half the required amount.
By JOINT (3) this index $-k$ is negative with
$2k=\log_2 p+O_\epsilon(\sqrt{\log p})$.
Use (3) for $\lambda=\theta=3^{-k}p/2$,
$n=\lfloor\log_2(p/2)\rfloor$. Then
$$
        p-2^{m+1}a=2\cdot3^k\lambda_0
                     \equiv0\bmod 3^{k-O_\epsilon(1)}
$$
where the divisibility follows from the bounded depth of
$\theta_0$. The difference is odd and nonzero.
Removing all its powers of three writes it as $3^j b$
with $|j-k|+|b|\ll_\epsilon1$ by the real size bound.
This proves (1).

In an octave $m=N+O_\epsilon(1)$, so counting representations
gives the first line of (2). For the limit superior take any
sequence with normalized magnitudes bounded below and pass
to a subsequence in (1) with a and b fixed, $(2j-m)/\sqrt m$
convergent and $\log_2 p=m+O(1)$. Apply [PRIMITIVE (2)](PRIMITIVE.md).
That proof also permits negative b since its character is
the conjugate of the one for $|b|$ and the tail errors use
absolute values. This gives the upper bound in (2). For
the lower bound take a and b both maximizing, and
$j=\lfloor(m+\sqrt m)/2\rfloor$.

For each $0<\epsilon<2\varphi(1)M^2$, the order $\sqrt N$
of the count is attained on all large octaves. Indeed choose
a and b positive maximizing and
$m=N-1-\lfloor\log_2 a\rfloor$. Then $2^{m+1}a$ is in
the octave and all $3^j b$ with $|2j-m|=O(\sqrt m)$ are
exponentially smaller. For the normalized count parameter
$(2j-m)/\sqrt m$ in a sufficiently small closed neighborhood
of 1, the limit formula gives a strict excess over the
threshold, uniformly by subsequence compactness. These
$\gg_\epsilon\sqrt N$ numerators are all distinct.

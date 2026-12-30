# A smooth signed sum on the scale of the ternary modulus

**Explore · PROPOSED · source-qualified.** We obtain an exact
limit for a signed statistic supported away from both tails
of the frequency axis. No exceptional launch is removed. Use
[Halving](Halving.md) and [Discrepancy](Discrepancy.md),
including their finite checks and source inputs.

For $M=3^n$, use the n independent inverse gaps, event $C_n$
and odd binary residue v of Halving §2. Let
$$
         \Phi_n(l)=\mathbb E\big[
               \mathbf1_{C_n}\exp(2\pi i l v/2^{s_n})\big].
$$
Use the smooth real F from Halving §3 with
$\int F=\nu/p_\infty$ and the transform
$\widehat F(\xi)=\int F(x)e^{-2\pi i\xi x}\,dx$.
Fix an even smooth cutoff $\chi$ between zero and one,
equal to one on $[-1,1]$ and zero outside $[-2,2]$.
For $R\ge 2$ consider
$$
  K_n(R)=2\Re\sum_{l>0}
      \big(\chi(l/(MR))-\chi(Rl/M)\big)
                         \widehat F(l/M)\Phi_n(l).
$$
Only $M/R<l<2MR$ matters. Then for every $B>0$,
$$
  \boxed{\quad
     \limsup_{n\to\infty}
         |K_n(R)+\nu(1-d_1)|\ll_B (1+\log R)^{-B}.\quad}          \tag{F1}
$$
Here $d_1$ is ordinary success density. With **any** $R_n\to\infty$
one has $K_n(R_n)\to-\nu(1-d_1)$. One may, for example, use
$R_n=\log(n+7)$ and restrict to words of total length
$s_n\le8n$ without changing the limit.

Consequently a nonnegative upper limit on this last finite
sum would suffice for ordinary Collatz, by the positive
component densities in [Components](Components.md). The
necessary lower bound is open. In particular (F1) does
not say that $K_n(R)$ converges to zero at fixed R under
ordinary convergence. The error is in R and there is no
claimed rate in n for this implication.

## Proof

For any Schwartz function G the periodic sum in (H3) gives
$$
       \int G\,d\sigma_n=\sum_{l\in\mathbb Z}
                                   \widehat G(l/M)\Phi_n(l).
$$
Indeed the Fourier coefficient of the periodization of G is
$\widehat G(l/M)/M$ and the sum is absolutely convergent at
each n. The zero mode is $p_n\int G$. By (D1),
$\sigma_n([-T,T])\ll1+T$ uniformly. Removing
$(1-\chi(\xi/R))\widehat F(\xi)$ costs $O_B(R^{-B})$
in any fixed Schwartz seminorm after inversion, by rapid
decay, hence also in integral against these measures.

For the lower end put $L_R=F*(R^{-1}\check\chi(\cdot/R))$.
It satisfies
$$
         |L'_R(x)|\ll_N R^{-2}(1+|x|/R)^{-N}.
$$
A primitive of the signed measure $\sigma_n-p_n\,dx$
anchored at zero is $O_B((1+|x|)/(1+\log(1+|x|))^B)$
by (D1). Integrate by parts against $L_R$ and split at
$|x|=\sqrt R$. The inside costs $O(1/R)$ and the outside
$O_B((1+\log R)^{-B})$ using $N=4$. This handles all the
low frequencies, with the zero mode subtracted. The two
errors are uniform even for varying R, so (H5) gives both
limit statements.

Finally the moment of $(3/2)^{g_i}$ is three. Omitting
$s_n>8n$ costs at most
$$
          O\big(R_n[9(2/3)^8]^n\big)
$$
by bounding each summand absolutely on the omitted event.
This tends to zero for the indicated choice of $R_n$.

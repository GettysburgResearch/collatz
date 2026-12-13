# Descent by an exponentially small factor, with growing prefixes and insertions

**PROPOSED elementary theorem.** Use the shortcut map, input
parities and notation $U,a,b,h,\gamma,d,L,\tau,c_*$ of
[BOOST](BOOST.md). We only need its estimate (2) and
$0<L<\tau b$. In particular $\tau=\gamma$ works with the short
elementary argument there. All logarithms below are binary.

Choose constants $\kappa,\xi,\omega\ge0$ and $\rho>0$. Put $\psi=\gamma\omega$, $K=\kappa+\omega/a$ and assume
$$
 \begin{aligned}
       \psi&<(1-\psi/h)L,\\
 \rho/c_*+K(b+L)+b\psi/h+(1+1/\tau)(\xi+\psi)+3\psi/2
                               &< b-L/\tau .
 \end{aligned}                                                     \tag{1}
$$
For all sufficiently large $k$, let $P,W$ be **any** words with
$$
             p(P)\le\kappa ak,\qquad |W|\le\omega k ,
$$
where $p$ counts ones. Suppose the parity sequence of a positive
integer $x$ begins with $P$ and then continues indefinitely as an
arbitrary concatenation of $U$ and $U^kW$. Then at least $2^{\rho k}$
distinct positive integers $y$ have prefix $P$, never reach one, and
satisfy
$$
       \frac23\,2^{-\lfloor\xi k\rfloor}
             <\frac yx<\frac56\,2^{-\lfloor\xi k\rfloor}.         \tag{2}
$$
If $x$ escapes, these starts and $x$ escape on pairwise disjoint
orbits. Thus a least failing or least escaping start cannot have
the specified parity stream. The bounds are uniform also in the
number of zeros of $P$.

For instance, take $U=110$, $\tau=\gamma$.
One may use $\kappa=1/4,\ \xi=1/8,\ \omega=1/40,\ \rho=1/2$.
That permits $k/2$ arbitrary odd decisions in the prefix, an arbitrary
insertion of up to $k/40$ bits, and gives
at least $2^{k/2}$ smaller starts at a fraction of order $2^{-k/8}$.
Only one insertion word may occur in any one stream, but the
threshold no longer depends on the particular word.

## 1. Correcting an arbitrary residue with a short word

Use the [logarithmic length lemma](RESIDUES.md). Given $N$
coprime to six there is $M=(3/2+o(1))\log N$ as $N\to\infty$
such that words $J$ of $M$ zeros and $M$ ones have all possible
values of $C_J$ modulo $N$, still with $T_J(0)=O(1)$. Take $M=0$
for $N=1$. A surrounding fixed context multiplies changes in
$C_J$ by a unit modulo $N$. Therefore specifying this word after
the other pieces fixes the full numerator in any required class.
The use of logarithmic length is what lets the insertion grow
linearly with $k$.

## 2. Keeping the real error small enough

Use $G=3^a-2^h$, $H=C_U$, $w=|W|$, $i=p(W)$ and
$R=G C_W+H(2^w-3^i)$ as in [TEMPLATES](TEMPLATES.md).
That proof handles $R=0$ by impossibility. Otherwise
$|R|\le 2\cdot3^{h+w}$. Take $N$ to be its part coprime to six and
choose $j,r$ minimally so that
$$
             jh\ge v_2(R),\qquad ra\ge p(P)+1+v_3(R).
$$
Put $t=k-j-r$. Uniformly $j\le(\psi/h)k+O_U(1)$,
$r\le Kk+O_U(1)$ and $t\ge(1-K-\psi/h)k-O_U(1)$. The count in §1
satisfies $M\le(3\psi/2+o(1))k$ by $\log N\le\psi k+O_U(1)$.
This remains uniform for bounded moduli by absorbing any fixed
initial segment of values of $M$ into $o(k)$.

By (1) choose $\theta>\rho/c_*$ and $\alpha>\xi+KL+\psi$ with
$$
      \tau\big(b(1-K-\psi/h)-\theta-3\psi/2-\alpha\big)
                         > L+\xi+\psi .
$$
Use the construction $F=F_1 F_2 J 0^s$ of BOOST §2, with the
following counts.
$$
 \begin{aligned}
 s&=\lceil\alpha k\rceil,\quad B_2=\lfloor\theta k\rfloor,
       \quad A_2=\lceil B_2/d\rceil,\\
 B_1&=bt-B_2-M-s,\qquad A_1=at-A_2-M .
 \end{aligned}
$$
Then $\tau B_1>(L+\xi+\psi)k+\Omega(k)$, and $dA_1\ge B_1+s-O(1)$
by $da>b$ and $d<1$, so both counts tend to infinity.

Write $\beta=2^{tL}$, $\sigma=2^{rL}$ and
$$
       \mu_0=(3/4)\,2^{-\lfloor\xi k\rfloor},\qquad
       e_0=(\mu_0-1)R/(G3^i\sigma).
$$
Since $|R|=O_U(2^{\psi k})$ and $\sigma\beta=2^{(k-j)L}$,
the first inequality of (1) gives $e_0/\beta=o(1)$. The target
for $C_{F_1}/3^{A_1}$ is again $((\beta-1)H/G+e_0)/\beta$,
tending uniformly to $H/G>1$. The slope $\lambda_1$ of $F_1$
satisfies $\lambda_1\ge(2/3)\beta 2^s$ by the slope bounds on
$F_2,J$. Thus the output error from BOOST (2), multiplied by
$\sigma$, is
$$
 O\!\left(\sigma\beta(2^{-\tau B_1}+1/\lambda_1)\right)
               =o(2^{-(\xi+\psi)k}).
$$
Use all the prefix-noncontracting choices of $F_2$ in BOOST §2.
There are $2^{(c_*\theta+o(1))k}$ or more. In every such choice
$T_{F_2}(0)=O(k)$, and $T_J(0)=O(1)$ by §1, with slope $(3/4)^M\le1$. Hence even after adjusting
$J$ to give $C_F\equiv C_{U^t}\pmod N$, the remaining contribution
is $O(k\sigma 2^{-s})=o(2^{-(\xi+\psi)k})$. We have proved
$$
           \sigma (T_F(0)-T_{U^t}(0)-e_0)=o(2^{-(\xi+\psi)k}).
$$

Since $|3^i/R|\le 2^{\psi k}$, with $e=T_F(0)-T_{U^t}(0)$,
$$
       v=3^i\sigma e/R,\qquad \mu=1+Gv=\mu_0+o(2^{-\xi k}).
$$

## 3. Ordinary starts

As in BOOST §3 replace $U^k W$ by $U^j F U^r W$,
leaving $U$ unchanged. The congruence and the buffers $j,r$ make
$v$ dyadic of denominator dividing $2^{hk}$ and divisible by
$3^{p(P)+1}$ in the dyadic rationals. At every boundary
$2^{hk}\mid Gz+H$, so the partner $z+v(Gz+H)$ is an integer.
It exceeds two uniformly for large $k$ by $\xi<h$ and
$z\ge(2^{hk}-H)/G$. The formal identities in TEMPLATES §3
therefore give actual infinite paths staying away from one
at the boundaries.

Pull back through $P$ by the same argument. The difference between
$y/x$ and $\mu$ is $O_U((1+T_P(0))/z)$ at the first boundary.
Now $T_P(0)\le 2^{d\,p(P)}\le 2^{\kappa(b+L)k}$, and (1) gives
$\kappa(b+L)+\xi<h$. Thus (2) holds. Distinct choices of $F_2$
give distinct slopes by parity uniqueness for $F$. The individual
slopes avoid every power of two and their pairwise ratios lie in
$(1/2,2)$. All are units at three, so the fixed-shift argument
in TEMPLATES proves disjointness in the escaping case.

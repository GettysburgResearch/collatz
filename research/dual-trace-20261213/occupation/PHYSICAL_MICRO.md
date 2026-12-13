# The coarse real and ternary coordinates of one lifted pair

**Proposed written theorem.** Use [PHYSICAL_PAIR](PHYSICAL_PAIR.md)
and [UNEQUAL_HORIZONS](UNEQUAL_HORIZONS.md), with their analytic
inputs. Let $U,V$ be independent stationary real and ternary
endpoints of fair words. Write $R=U_{\mathbb R}$, $Z=V_3$,
$e(x)=\exp(2\pi\mathrm i x)$ and
$$
  \varphi(t)=\mathbb E e(tR),\qquad
  \psi_m(a)=\mathbb E e(a[Z]_{3^m}/3^m),\qquad
  \widehat h_s(\theta)=\sum_D H_s(D,D)e(\theta D).
$$
Here $[z]_{3^m}$ denotes any integer representative of a ternary
residue. Then for each $A>0$ there is $c_A>0$ such that
$$
 \boxed{\displaystyle
  \widehat h_s(a/3^m+t/3^s)=
      \psi_m(a)\varphi(t)+O_A((1+s)^{-A})
       \quad(m\le c_A s,\quad |t|\le 2^{c_A s}).}                 \tag{1}
$$
The bound is uniform in integer $a$, real t and nonnegative
integers m,s in this range. The real coordinate and the ternary
coordinate are taken from *different* stationary copies in the
limit. The estimate follows from a stronger statement on both
prefixes under a prescribed projection. At other projections
there is a version with explicit count weights in (4) below.

## 1. Simultaneous prefixes

Let $P=(x,z)\in G=\mathbb R\times\mathbb Z_3$. The mass at the
ordinary lift D is $H_s(P+D)$, where D is added to both coordinates.
The total mass is $f_s(\pi P)$, uniformly bounded. Take two
outermost-first words w and v of the same length l representing
prefixes of U and V respectively. Let $i=q(w)$, $j=q(v)$,
$k=s+i-j$, and suppose $l<s$. By PHYSICAL_PAIR (7) we can
split the mass at every D nonnegatively among all such pairs.
Call the total mass of a pair, summed over D, $\lambda(w,v)$.
Put
$$
       P_j'=2^l(P+u_j)/3^j,\qquad
                u_j\in\mathbb Z,\quad u_j\equiv-z\pmod{3^j}.
$$
The same change of lift as in UNEQUAL_HORIZONS (4) gives
$$
  \lambda(w,v)
       =2^{-l}\sum_{d\equiv-3^{-j}(C_v+3^s C_w)\bmod2^l}
                                H_k(P_j'+d).                       \tag{2}
$$
The factors $2^{-l}$ and $3^{-j}$ here come respectively from
the prefix Jacobian after multiplying its probability, and the
change of congruence in the ordinary lift.

For every fixed B there is $b_B>0$ such that $l\le b_B s$
implies
$$
   \sum_{w,v}
    \big|\lambda(w,v)-4^{-l} f_{s+i-j}(\pi P_j')\big|
                                 \ll_B (1+s)^{-B}.                 \tag{3}
$$
Take $b_B$ sufficiently small for UNEQUAL_HORIZONS (3) with
power $B+2$, uniformly for $k\ge s-l$. At fixed i,j each
residue in (2) has at most $2^l$ possible word pairs. Indeed
after fixing w the remaining v is unique if present, by the
parity bijection at count j. The multiplicity cancels the
prefactor $2^{-l}$ in (2). Summing the error over the
$(l+1)^2$ count pairs proves (3). For $P=0$ the f factors in
(3) can all be replaced by one by UNEQUAL_HORIZONS (1).

## 2. Testing a real and a ternary coordinate

The following statement includes the phase correction. For
each fixed A choose $l=\lfloor b s\rfloor$ with b sufficiently
small for (3) and $b<1/4$. Uniformly under the restrictions
of (1), decreasing $c_A$ if necessary,
$$
 \begin{split}
   &\sum_{D\in\mathbb Z} H_s(P+D)
           e\left(\frac{a[z+D]_{3^m}}{3^m}
                       +\frac{t(x+D)}{3^s}\right)\\
   &\quad=4^{-l}\sum_{w,v} f_{s+i-j}(\pi P_j')
           e\left(\frac{a[2^{-l}C_v]_{3^m}}{3^m}
                       +\frac{t C_w}{2^l}\right)
                             +O_A((1+s)^{-A}).                      \tag{4}
 \end{split}
$$
Here $2^{-l}$ in a ternary residue denotes inversion modulo
$3^m$. For arbitrary P the right side simplifies to
$\psi_m(a)\varphi(t)+O(1/(1+s))$ by TWO_PROFILE (1). At $P=0$
the simplification has the rapid error of (1).

We verify the approximation uniformly in P. In the split among
pairs from §1, the mass where either prefix of length l has
count outside $[.4l,.6l]$ is bounded by $O_A((1+s)^{-A})$
using (3), the binomial tails and the uniform bound on f.
The same estimate holds on the right of (4). At each retained pair,
the ternary coordinate at $P+D$ agrees with $2^{-l}C_v$
through depth m if $m\le.4l$ and $m\le s$, by the prefix
formula.

In the real coordinate, at each lift $d$ in (2) the
exact identity is
$$
    \frac{x+D}{3^s}=\frac{C_w}{2^l}
                +\frac{C_v}{3^s2^l}
                +\frac{3^i}{2^l}\frac{(P_j')_{\mathbb R}+d}{3^k}.
$$
The middle term is $O(3^{-s}(3/2)^l)$ by the all-ones
bound. For the final term, the normalized new real lift
$((P_j')_{\mathbb R}+d)/3^k$ is nonnegative on the support.
Its part above $2^{\epsilon l}$ has total mass at most
$C(l+1)^2 2^{-\epsilon\eta l}$ by the periodized tail bound
of PHYSICAL_PAIR §2 at the new phase, the multiplicity
cancellation in (3) and the positive tail exponent $\eta$
there. Take $0<\epsilon<1-.60\log_2 3$. Outside this discarded
part the last term is exponentially small in l.

Taking $c_A$ small compared with b now makes the phase error
exponentially small in s. Applying (3) proves (4). Under
independent fair prefix weights the same truncation of the
stationary series approximates the product of characteristic
functions with exponentially small error by the binomial tail
bounds. Replacing the f factors as stated above proves (1).

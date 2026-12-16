# Transport by all visits of the ideal binary clock

**PROPOSED, conditional on [Exact packets](../renewal/EXACTPACKETS.md),
hence on its joint trit and affine pair inputs.** We separate the
contributions of all intermediate widths instead of stopping the
comparison at a small positive power of log height. This sharpens
[Dissociated (1)](DISSOCIATED.md) to
$$
 \boxed{\quad
 \left|\frac1X\int_X^{2X} w(x)g(x)e(\xi x)\,dx\right|
                    \ll R^{-3/4}\sqrt{\log(2+R)} .
 \quad}                                                         \tag{1}
$$
The same bound holds for the maximum in Dissociated (6).
In particular the real rank conclusion of [Entropy](ENTROPY.md)
improves to $\gg_f R^{3/2}/\log(2+R)$ under its other inputs.
The argument controls a physical frequency after summation over
clock times. There is no interchange of the average over positive
starts with a statement at a single integer.

Keep the notation of Dissociated, including
$X=B2^R$, $2^{-bR}\le|\xi|\le2^{-aR}$,
$0<a<b<c<1$, $|w|\le1$, $\operatorname{Lip}(w)\le2^{-cR}$,
$e(t)=\exp(2\pi i t)$ and $g(x)=f(\lfloor x\rfloor)$.
We can use scalar f by duality. Take $J=1/(4|\xi|)$ and
$L=\log_2 J$. Let $\alpha=\log_2 3$ and $d=2-\alpha$.
Use the exact difference
$$
           D(y)=g(y)-\tfrac12g(y/2)-\tfrac12g(3y/2).
$$
For positive y and V we have identically
$$
     A_V D(y)= A_Vg(y)-\tfrac12 A_{V/2}g(y/2)
                    -\tfrac12 A_{3V/2}g(3y/2).                 \tag{2}
$$
Extend labels boundedly below one. The small error after this
averaging is [Exact packets (6)](../renewal/EXACTPACKETS.md).
We will only use its integrated $L^1$ bound.

## 1. The exact expansion

Run the ideal fair shortcut walk with odd count $q_t$ and
$G_t=3^{q_t}2^{-t}$. Stop at the first $\tau$ with $G_\tau J\le1$.
Then
$$
       g(x)=\mathbb E g(G_\tau x)+
                          \mathbb E\sum_{t<\tau} D(G_t x).      \tag{3}
$$
This is telescoping in conditional expectation. The walk
$t-\alpha q_t$ has positive drift $d/2$, so $\mathbb E\tau=O(R)$
by the binomial tail after a sufficiently large multiple of R.
Thus all the terms are integrable.

For $t<\tau$ put $l=\lceil\log_2(G_t J)\rceil\ge1$.
Use $l=0$ for the terminal contribution. Within each l, for
a given count q there is just one possible integer date,
$$
     t(l,q)=\lceil L-l+\alpha q\rceil,\qquad
       \frac{2^{l-1}}J < G_{lq}=3^q 2^{-t(l,q)}\le\frac{2^l}J. \tag{4}
$$
Indeed $L-l+\alpha q\le t<L-l+\alpha q+1$. In particular if the left
endpoint is integral use it. The final overshoot is less than
one. Denote by $p_{lq}$ the probability of such a visit before
stopping when $l\ge1$, or the probability of stopping with count
q for $l=0$. It is zero for impossible dates. At each l the sum
of the weights is bounded by an absolute constant by the drift
and return argument in [Packets §1](PACKETS.md).

Retain $0\le l\le R^{1/10}$ and
$|q-(L-l)/d|\le\sqrt R\log^2 R$ for the moment. In that range
$$
       p_{lq}\le C R^{-1/2}
               \exp(-c_1(q-(L-l)/d)^2/R)                       \tag{5}
$$
with $c_1>0$. Indeed drop the stopping condition and use the
binomial point bound from Stirling at $t(l,q)\asymp R$. Outside
the q range for those l the total weight is $O_A(R^{-A})$ for
every A, using the binomial tail and geometric summation above
a large multiple of R.

## 2. Put the same function on each visit in a layer

For a retained l set $Y_l=2^l X/J$. Substitute $y=G_{lq}x$
on each integral of (3) against $w(x)e(\xi x)$. Its interval
$I_{lq}$ lies in $[Y_l/2,2Y_l]$ and the frequency is
$\theta_{lq}=\xi/G_{lq}$, with
$2^{-l}/4\le|\theta_{lq}|<2^{-l}/2$.
Use
$$
         H_l=A_{2^l}D\quad(l\ge1),\qquad H_0=(A_1-A_2)g .
$$
We can replace D or g by $H_l$ at the cost of a scalar of
bounded modulus depending on q and l, and error
$O(J/X+J2^{-cR})$ per visit. Indeed transfer the averaging
back to the weight and character. For $l\ge1$ its multiplier
has modulus $|\sin(\pi z)|/(\pi |z|)$ with
$1/4\le |z|<1/2$. For $l=0$ the difference multiplier has
modulus $\sin^2(\pi z)/(\pi|z|)$ on the same range.
Both are bounded below. The same replacement works for all
l, even high l, since $2^l/G_{lq}\le2J$. The total error is
exponentially small by the expected length bound. By (2) and
Exact packets, for every fixed A,
$$
       |H_l|\le2,\qquad
       Y_l^{-1}\int_{Y_l/2}^{2Y_l}|H_l|
                       \ll_A R^{-1/2}(1+l)^{-A}.                \tag{6}
$$
In this application the available distance after division
by the current width is $R-L+O(1)\gg R$ bits for **all** l.
For $l=0$ use the bounded-width case. By the bounded total
weight per l, (6) disposes of the entire tail $l>R^{1/10}$
with arbitrary inverse power accuracy.

## 3. Using a logarithmic tail of the Riesz product

At each retained l repeat [Dissociated §2](DISSOCIATED.md).
More explicitly, signed nonempty sums of distinct
$\theta_{lq}$ have magnitude at least
$2^{-l-O(\sqrt R\log^2 R)}=2^{-o(R)}$ by distinct orders at
three after division by the frequency of smallest count.
Choose fixed $0<\eta<\min(c-b,1-b)$. Partition at all interval
endpoints in this layer and use full pieces U of length
$2^{\eta R}$, discarding leftovers. Freeze $w(y/G_{lq})$ on
each piece, with exponentially small total error. What remains
is bounded by
$$
  \frac1{Y_l}\sum_U\int_U|H_l(y)P_U(y)|\,dy,\qquad
     P_U=\sum_q b_{Uq}e(\theta_{lq}y),\qquad |b_{Uq}|\ll p_{lq}.
$$
Use $z=R^{1/4}\sqrt{\log(2+R)}$ in the product estimate there.
Indeed $z\max|b_{Uq}|=o(1)$,
$z^2\sum|b_{Uq}|^2=O(\log(2+R))$, and
$\exp(z\sum|b_{Uq}|)=2^{o(R)}$.
The normalized exponential moment on U for z times either
sign of either part of $P_U$ is therefore at most $R^{C_0}$.
By Markov's inequality the fraction of U where
$|P_U|>C_A R^{-1/4}\sqrt{\log(2+R)}$ is $O_A(R^{-A})$,
for a sufficiently large fixed $C_A$. On this exceptional
fraction both factors in the integral are bounded absolutely.
On the rest use (6). With exponent two in (6) and a sufficiently
high exceptional exponent this sums over l to (1).

The same transfer of the two averages onto the character as in
Dissociated §3 now gives the claimed discrete version. This
argument uses the one-pair estimate for terminal errors. A sharp
bound on *squared energy* in one band instead requires the
interaction between different q values.

# A limit for each Boolean pattern on a finite affine list

**Explore · PROPOSED.** For actual probabilities the conclusion
is **SOURCE-QUALIFIED** by the fixed-chart *unsigned* pair law
[Labels (2)](Labels.md), from [PR 251, Local Law][ll] with its
inputs. The binary masses below do not use that law. Write
$\gamma=\log_2 3,\ \lambda=1-\gamma/2$, and take
$T(2u)=u,T(2u+1)=3u+2$.

## 1. Fixed patterns

Fix affine inputs $3^{a_i}X+b_i$ with integer $a_i\ge0$
and integer $b_i$. Take any nonconstant bit assignment to this
finite list. It specifies an unordered bipartition D by the bits.
Use the random binary chart process of [Ties](Ties.md). Each arm
starts at its given grade and intercept, and reads the same fair
low bits of X. Write $E_D(t)$ for the event that the partition
by equal charts at date t is **exactly D**, and $G_i(t)$ for
the grade of arm i. For any i and j in different parts define
$$
       H_D(t)=\mathbb E\big[1_{E_D(t)} |G_i(t)-G_j(t)|\big],
       \qquad H_D=\lim_t H_D(t).
$$
These quantities are independent of the representatives.
The limit exists, is finite, and is positive exactly when the
split admits a finite [certificate](Language.md). For $t\ge2$
we have
$$
   0\le H_D-H_D(t)\ll\sqrt{(\log t)/t},\qquad
             H_{ij}=\sum_{D:\,i,j\ \mathrm{separated}} H_D        \tag{1}
$$
with $H_{ij}$ as in [Labels](Labels.md). Constants can depend
on the list. Thus every cut mass can be approximated by complete
finite binary residue tables.

Let f be any Boolean label invariant under T above a fixed
height, of ordinary mean $p\in(0,1)$. Assume Labels (2)
for f with the stated constant. For uniform integer X in
$[2^n,2^{n+1})$, write $P_n$ for the probability of the
**specified orientation** of D on the labels of the inputs.
Then
$$
         \boxed{\displaystyle
             \lim_n\sqrt n\, P_n
                    =2p(1-p)\sqrt{\lambda/\pi}\ H_D.}             \tag{2}
$$
The complement has exactly the same leading coefficient.
For example under ordinary failure with f the indicator of
arrival at one, the positive means of the two bits follow
from [PR 248, Renewal (2)][rw] and
[Predecessors](Predecessors.md) as in [Language](Language.md).

For arbitrary f as above, if $H_D=0$ then
$P_n=O_\epsilon(n^{-3/2+\epsilon})$ for all $\epsilon>0$,
by [Chambers (1)](Chambers.md), without assuming the ordinary
pair law. Indeed the pattern requires at least three distinct
charts through $\lfloor n/2\rfloor$ bits. Any merger across
the two groups would contradict the prescribed labels, and
exactly two classes would give a certificate. For arrival
at one, [Language §2](Language.md) excludes even a single
occurrence in this zero-mass case.

## 2. Approximating the binary mass

Write $Z_t=|G_i(t)-G_j(t)|$. This is a submartingale by
conditional Jensen. Once $E_D$ occurs, its only possible
loss is an absorbing full merger with zero gap. Consequently
$H_D(t)$ is increasing in the weak sense. It is bounded by
$H_{ij}$, finite by Ties (3). A certificate gives two distinct
charts. If they have equal grade, the parity bijection gives
different parities after $v_2(c-c')$ matching bits, where c
and $c'$ are the intercepts. Their grades then differ, giving
strictly positive mass. The converse is immediate.

Let $H^{ij}(t)$ be the pair distance on a fresh tape from
the current two charts. It is a conditional expectation limit
at fixed t. The auxiliary residuals $R_i(t)$ of Ties §1 satisfy
$\sup_t\mathbb E|R_i(t)|^{1/2}<\infty$. Put
$$
                  L_t=1+\sqrt{\log(2+|R_i(t)|+|R_j(t)|)} .
$$
By the burn estimate in Ties §1,
$$
                   Z_t\le H^{ij}(t)\le Z_t+C L_t .
$$
Indeed the common part cancels in the current normalized
displacement, so the moment estimate can start at the current
auxiliary residuals. Also $\Pr(L_t>v)\ll \exp(-cv^2)$ for
large v. Write $B_t$ for at least three surviving classes.
For any fixed $\epsilon>0$,
$$
           \mathbb E[1_{B_t}(Z_t+L_t)]\ll_\epsilon t^{-1+\epsilon}.
                                                                   \tag{3}
$$
Use $\Pr(B_t)\ll_\epsilon t^{-3/2+\epsilon/2}$ by Chambers
and a union over triples. The bounded-increment martingale
estimate permits restricting $Z_t$ to $O(\sqrt t\log t)$
and the residual estimate permits $L_t\le\log t$, costing
less than any inverse power in expectation.

Now
$$
    0\le H_D-\mathbb E[1_{E_D(t)} H^{ij}(t)]
                         \le\mathbb E[1_{B_t} H^{ij}(t)] .
$$
In fact conditional on $E_D(t)$ the future contribution is
exactly the pair contribution. Already having one class,
or a different two-class split, rules out any later
contribution. This proves an $O_\epsilon(t^{-1+\epsilon})$
error if the terminal pair distance is used. Replacing
that distance by $Z_t$ costs $O(\sqrt{(\log t)/t})$, by
the tail of $L_t$ and $\Pr(E_D(t))\ll t^{-1/2}$ from
Ties (2). Summing contributions to $H_{ij}$ over the
different splits at t, (3) shows that all omitted mass
tends to zero. This proves (1).

## 3. Removing the bias between two orientations

We show for each fixed affine chart that
$$
        \mathbb E f(3^a X+b)-\mathbb E f(X)=o(n^{-1/2}).          \tag{4}
$$
At positive real scale u let $M(u)$ be the mean of f over
the integers in $[2^u,2^{u+1})$. Then $M(u)\to p$.
The fixed-trit comparison [Extensions (3)](Extensions.md)
works at every such real scale, by its interval proof.
Thus the initial mean in (4) differs from $M(n+a\gamma)$
by $O_A(n^{-A})$ for every A. Average over all $3^a$
residues and change boundedly many endpoints.

Split the octave at real scale u by parity. The even half
runs to the preceding octave and the odd half to the class
two modulo three in the octave at $u-1+\gamma$ up to
bounded endpoint errors. The same comparison gives
$$
        M(u)=\tfrac12 M(u-1)+\tfrac12 M(u-1+\gamma)+O_A(u^{-A}).
$$
Iterate $m=\lfloor n/2\rfloor$ steps from $u=n$ and
$u=n+a\gamma$, at total cost $O_A(n^{1-A})$. For
$Z\sim\operatorname{Bin}(m,1/2)$ the remaining difference
is the comparison of $M(n-m+\gamma Z)-p$ averaged at Z
and at $Z+a$. This function is uniformly $o(1)$ over
both supports, and the two binomial laws differ by
$O_a(n^{-1/2})$ in sum norm by unimodality. This proves
(4). Subtracting (4) for two charts yields an
$o(n^{-1/2})$ difference between the probabilities of
the two oriented disagreements, as required.

## 4. From pairs to a complete list

For fixed t condition on the low t bits of X. Each new
chart is a fixed affine function of the remaining uniform
integer in the octave of exponent $n-t$. The first t steps
preserve all labels for sufficiently large n. On $E_D(t)$,
the assumed unsigned law and (4) therefore give the
contribution
$$
       2p(1-p)\sqrt{\lambda/\pi}\ \mathbb E[1_{E_D(t)}H^{ij}(t)]
$$
to the limit of $\sqrt n\,P_n$. Only $B_t$ could add
further contributions. There, opposite bits require i
and j to stay separate through $\lfloor n/2\rfloor$ bits,
since all ordinary iterates through that date are still
above the exceptional height. The remaining bits used by
this test are exactly fair conditionally. By Ties (9)
the scaled limsup contribution from $B_t$ is bounded by
$$
                 C\mathbb E[1_{B_t}(Z_t+L_t)] .
$$
Use (3) and let t grow to obtain (2). This order of limits
uses the fixed-chart comparison only on fixed charts.
In particular it imposes no uniformity in moving offsets.

[ll]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/LOCAL_LAW.md
[rw]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md

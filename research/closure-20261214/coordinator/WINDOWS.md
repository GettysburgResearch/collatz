# Information in a contiguous part of a conditioned word

**Proposed theorem with research inputs.** In [FIBRES](FIBRES.md) and [TRIT_FIBRES](TRIT_FIBRES.md) the observations repeat with fixed spacing. Here we read **every bit** in a single long window ending at date t. Its information has a square-root transition. For the full prefix of the trit law at any positive unit, the error to the linear entropy law can be evaluated to within a bounded term. Exactly one arithmetic delay occurs. It can have very low entropy even when the size of its mean is unknown.

Use those two notes, including their couplings and definitions of $P_x^R,P_y^Z,P_y^+$ (real, ternary, strict ternary respectively), with [OVERLAP §2](OVERLAP.md). For the unconditioned forward process on intervals compare [INFORMATION](../global/INFORMATION.md). Here the observations are on the inverse tape and all window lengths have a common right end.

## 1. Statement

Use binary logarithms, $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Under any of the three laws take the first t bits, write $Y_m$ for their **last** m letters, and $I_m=-\log_2\Pr(Y_m)$ for their marginal information, evaluated at the sample. There are couplings with a single fair counting process $G_i$ (ones through date i) such that
$$
       \mathbb E\max_{0\le m\le t}
          \left| I_m-\min(m,V_t)\right| \ll \log(2+t),              \tag{1}
$$
where the corresponding $V_t$ are
$$
\begin{array}{c|c}
 P_x^R\ (x\text{ positive integral}) &\gamma G_t\\
 P_y^+\ (y\text{ any trit unit}) & t-\gamma G_t\\
 P_y^Z\ (y\text{ positive integral unit}) &
                 (t-L)_+-\gamma G_{(t-L)_+}.
\end{array}
$$
In the third row L is the length of the initial word in the last-minimum decomposition of TRIT_FIBRES §4, independent of the fair process. Constants may depend on the ordinary target in the first and third rows. In the second they are absolute.

For the **whole tape through t**, the last two rows give the sharper entropy laws
$$
 \boxed{\quad
 \mathsf H_y^+(Y_t)=\mu t+O(1),\qquad
 \mathsf H_y^Z(Y_t)=\mu t-\mu\,\mathbb E_y\min(L,t)+O_y(1).
 \quad}                                                          \tag{2}
$$
In particular bounded deficit for a fixed positive unit is equivalent to $\mathbb E_y L<\infty$. In the unrestricted law conditioning on a rare target can have a large cost. The proof below does not assume a uniform bound on this cost.

For example for any row let $b=\gamma/2$ in the real case and $b=\mu$ otherwise. At $m=\lfloor bt+z\sqrt t\rfloor$,
$$
        \frac{m-I_m}{\sqrt t}
            \ \Rightarrow\ (z-\tfrac12\gamma N)_+,
                 \qquad N\sim {\cal N}(0,1).                       \tag{3}
$$
Indeed L is finite almost surely. In particular the TV distance of this block from fair has lower limit at least $\Phi(2z/\gamma)$. Use the set of atoms with information below $m-t^{1/4}$, of fair mass at most $2^{-t^{1/4}}$. For $m\ge (b+\epsilon)t$ the distance tends to one. For $m\le (b-\epsilon)t$ these arguments give full entropy to first order. For fixed positive ordinary trit targets, [CONTIGUOUS](CONTIGUOUS.md) now supplies the matching TV upper bound below b with any fixed linear margin. For the real law at positive integers see [REAL_BLOCK](REAL_BLOCK.md) for the corresponding upper bound.

## 2. The real law

For each t-bit word w with q ones the residual
$v=(2^t x-C_w)/3^q$ is positive on the support. At fixed q these v are distinct on a mesh of spacing $3^{-q}$. Thus $\Pr(v>B)\ll_x(t+1)/B$ for $B\ge1$, by $P_x^R(w)=3^{-q} f(v)/f(x)$ and $f(v)\asymp(1+v)^{-2}$. In particular
$$
         I_t=\gamma q+O_x(1+\log(1+v)),\qquad
                       \mathbb E\log(1+v)\ll_x\log(2+t).
$$
With a prescribed last m letters the numerator $C_w$ is fixed modulo $2^m$ at each fixed q. This follows by composition since the count in the preceding part is then fixed as well. The spacing is now $2^m3^{-q}$. Therefore every joint cell of the last m letters and q has mass
$$
                 \ll_x 3^{-q}+2^{-m}.                              \tag{4}
$$
The difference between joint and marginal information is $-\log\Pr(q\mid Y_m)$. The probability that this exceeds h is at most $(t+1)2^{-h}$ by counting, so even the maximum over m costs $O(\log(2+t))$ in expectation. The same estimate holds for $\max_m(I_m-m)_+$ using $2^m$ cells. Combining (4) with $I_m\le I_t$ proves (1) with q in place of $G_t$. The coupling of FIBRES substitutes $G_t$ at a bounded cost.

## 3. The strict trit law

All strict prefixes have $0\le B_w\le C$ since at each date i the multiplier is at most $(3^{22/35}/2)^i$. At fixed q use an ordinary positive representative of y to sufficient trit precision. The distinct legal inverse sites lie in an interval of length $C2^d$ with $d=t-\gamma q>0$. Prescribing the last m letters imposes one residue modulo $2^m$ on the site, by the forward parity bijection. Thus at most $1+C2^{d-m}$ sites qualify. The representative can be taken larger than C.

Let J be the last date of minimum of the relative score $22i-35q_i$ on the infinite suffix starting immediately after t, with its initial date zero allowed. Uniformly in y and t, J has all moments bounded. Indeed couple histograms of sufficiently many bits in successive fixed blocks to a fair tape as in TRIT_FIBRES §5. The maximum absolute discrepancy of the partial counts has finite moments of all orders, uniformly, by the rapid tail bound there. For $J\ge j$ either this discrepancy exceeds $c j$ or the fair count on some suffix of length $k\ge j$ exceeds $(1/2+c)k$. Take c sufficiently small. The latter probability decays exponentially. This argument also proves existence of J.

For a strict prefix w of positive mass we have
$$
           P_y^+(w)\gg 2^{-d},\qquad
           P_y^+(w,J=j)\ll 2^{-d}2^j.                             \tag{5}
$$
The first bound is TRIT_FIBRES (6). For the second, after each legal extension by j bits require only strictness of the remaining suffix. The conditional mass multiplier at its start is bounded by the uniform upper bound for $\Lambda$. Summing multipliers over j-bit extensions costs at most $(1/2+3/2)^j$. Here is the justification that this calculation survives taking the infinite limit.

At finite grade beyond t ones split the remaining tested word after w at the last relative minimum j. For fixed j the ensuing strictly positive suffix implies the original strict test provided it holds up to $t+j$. The subsequent law therefore tends to the strict measure at the new address. No mass escapes to infinite j. Indeed for an extension h to the cut the score satisfies $-D_t(w)<D_j(h)\le0$. With t fixed this gives $R=1/A_h\gg_t 2^{(1-22\gamma/35)j}$. Its intercept is $O_t(1)$ since wh is strict, so the candidate sites at fixed grade are distinct integers in an interval of length $O_t(R)$. Their first $\lfloor c j\rfloor$ forward parities have at least a fraction $22/35$ of ones, because the score ends at a relative minimum in the reverse reading. For small absolute positive c the parity bijection and a binomial bound give $O_t(R e^{-c' j}+2^{cj})$ sites. Multiply by $1/R$, the uniformly bounded finite strict continuation mass and sum over grades. This gives a summable tail for each fixed t. The cylinder limit thus has the exact split with the designated minimum j, proving (5).

By (5), $I_t\le d+O(1)$ and
$$
          I_t\ge d-J-O(1)+\log\Pr(J\mid Y_t).
$$
The expected loss is bounded since $\mathsf H(J)$ is bounded. This proves the first part of (2) by the count coupling. For m letters, multiply the second estimate of (5) by the site bound above. It gives
$$
        \Pr(Y_m,q,J)\ll 2^J(2^{-d}+2^{-m}).
$$
The expected maximum over m of $-\log\Pr(q,J\mid Y_m)$ is $O(\log(2+t))$. For instance use the reference distribution $2^{-j-1}/(t+1)$ for a pair $(q,j)$. For each m the chance that the actual conditional probability falls below $2^{-h}$ times the reference is at most $2^{-h}$ by summation. Use a union bound and $\mathbb E J\ll1$. The argument after (4) now gives (1).

## 4. Why the entire initial irregular word costs bounded entropy

Under $P_y^Z$ let W be the initial inverse word through the last global minimum. Its law is $A_w\Lambda(y_w)/H(y)$ on legal weak minima. Given W the remainder has the strict law. We show that $\mathsf H(W)<\infty$ at each fixed positive ordinary unit y.

Read W forward from $u=y_W$. Its prefix grades are at least $22/35$ of their lengths. Also $A_W\le y/u$. In the octave $2^l\le u<2^{l+1}$ its length is at least $l-\log_2 y$ by $T(v)\ge v/2$. The first $\max(0,l-\lceil\log_2 y\rceil)$ binary parities therefore give at most $O_y(2^{l H_2(22/35)})$ possible u by the parity bijection. For each such u there is at most one length unless y is periodic. In that case each further lap multiplies $A_W$ by the fixed cycle multiplier, strictly below one by positivity of the affine offset. Hence for $H_2(22/35)<s<1$,
$$
           \sum_w\Pr(W=w)^s\ll_{s,y}
                       \sum_{l\ge0}2^{l(H_2(22/35)-s)}<\infty.    \tag{6}
$$
This proves the entropy claim, with L equal to $|W|$.

Given W the last m letters consist of a known part, possibly empty, and the last $\min(m,(t-L)_+)$ letters in a strict prefix of length $(t-L)_+$. Its comparison process can be taken fair with a law independent of W. The positive excess of marginal information over conditional information is at most $-\log\Pr(W)$, simultaneously for every m. In the other direction a likelihood ratio bound gives a tail $2^{-h}$ for excess above h at each m, so the expected maximum costs $O(\log(2+t))$. For entropy alone the difference is between zero and $\mathsf H(W)$. This proves (1) and (2).

The distinction between the size of L and the information in W is important. If an integer travels for an extremely long time before first arriving at y, recording the start can be cheap regardless of the duration. The next note [DELAY](DELAY.md) relates this to time bounds.


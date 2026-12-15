# Affine contact with a rational translation matched in the trits

**PROPOSED written theorem, source-qualified.** Use [INTERSECTION](INTERSECTION.md) and its notation, with the analytic inputs of that note. We can drop its separation hypothesis (1) for pairs with the following arithmetic condition. In this note a rational number is embedded at both the real and ternary places.

Take fixed rational slopes $r_i\ne0$ and shifts $c_i\in\mathbb R$, and arbitrary targets $y_i\in\mathbb Z_3$. For each pair with
$$
           R=r_i/r_j=2^u3^v,\qquad u,v\in\mathbb Z,
$$
suppose that
$$
  C=c_i-Rc_j\in\mathbb Q\setminus\mathbb Z[1/6],
            \qquad y_i-Ry_j=C\quad\text{in }\mathbb Q_3.            \tag{1}
$$
Uniformly with the reduced denominators in (1) bounded, the conclusions (2) and (3) of INTERSECTION hold. In particular, with $d$ the number of observations and any $\epsilon>0$,
$$
 \left|\{x:r_i x+c_i\in V_{2^{-M}}(K_{y_i})\ \forall i\}\right|
                 \ll M^{-d/2+\epsilon}.                             \tag{2}
$$
The constant can depend on the slopes, denominator bound and $\epsilon$. Two examples with $r_i=1$ are translation by $1/5$ and any fixed finite list of distinct shifts $i/p$ for $0\le i<p$, at a prime $p>3$. The targets are shifted by the same amounts in the trits.

Together with [DYADIC](DYADIC.md), this classifies when two unit strict measures have a nonzero common part under any **rational** affine change $x\mapsto R x+C$, $R\ne0$, with $y_i=Ry_j+C$ in the trits. A common part is possible only at a finite pair of prefixes with exactly that affine change. We do not assert this for an arbitrary mismatch between the real and ternary translations.

## 1. Equal grades and a prime outside two and three

Use all the notation of INTERSECTION §§2–4, including its normalization $r_1=1,c_1=0$. The change of variables does not affect (1). In this proof write $Y_i$ for the positive integral lifts used there, keeping $y_i$ for the trit targets. If $B_i=B_j$ in INTERSECTION §4 then $u=u_i-u_j$ and $v=v_i'-v_j'$. Fix such a pair and write
$$
                       \Delta=Y_i-RY_j-C .
$$
With $v_p$ denoting additive valuation at $p$,
$$
 \begin{gathered}
   v_3(\Delta)\ \ge\ 3M/\rho-O(1),\qquad v_2(\Delta)\ge-O(1),\\
   v_p(\Delta)<0\quad\text{for some prime }p>3.
 \end{gathered}                                                     \tag{3}
$$
The first two follow from the lifts and bounded denominators. For the last take any prime $p>3$ in the denominator of $C$, since $Y_i-RY_j$ is integral there. The part of the denominator prime to six divides a fixed bounded integer.

Consider the surviving labels in (13) of INTERSECTION under the good test (6), with its parameter $B$ fixed. The unread variable is $w$. For nominal remaining times and grades $l_i,g_i$ as in (8), put
$$
       P_i(w)=2^{l_i}3^{-g_i}(Y_i-r_i x-c_i),\qquad
       p_i(w)=B_i3^{e_i}w+c_i'=P_i(w)+b_i .
$$
Here $x$ is the real argument at the corresponding point of the full cell. The offsets $b_i$ are independent of $w$ and $|b_i|\le2^{O(\sqrt M)}$ by (6). In fact the local base was $X_i=2^{t_{j_i}}3^{-j_i}(Y_i-r_i x-c_i)$, and $P_i=3^{G_i}2^{-T_i}X_i$ is exactly the reference value at $T_i$. We have $l_i-l_j=-u$ and $e_i-e_j=v-g_i+g_j$. Thus as real affine functions of $w$,
$$
          P_i(w)-3^{e_i-e_j} P_j(w)
                        =2^{l_i}3^{-g_i}\Delta .                    \tag{4}
$$
The letters $v,x$ here denote respectively the integer exponent of three and the real argument. The use of $v$ for the real argument in INTERSECTION has been changed in this proof.

## 2. The new pair estimate on a short tape

The only change to [PROGRESSION](PROGRESSION.md) is in its short-interval bracket calculation. Use one deterministic input for each coordinate at a starting time $s>0$, and the actual initial labels at $s=0$. Let $n_s=\lfloor sM\rfloor$ and $k_i=n_s/2+O(\sqrt M)$ be the prospective count, zero at zero. The state on a short tape at time $s$ is
$$
      Z_i=\lfloor 3^{k_i}2^{-n_s}p_i(w)\rfloor .
$$
At a positive start use the jointly uniform record in PROGRESSION §1, conditioning on its fractional entry and excluding the rounding boundaries of probability $o(1)$. Each $Z_i$ is then an integer affine in a common uniform binary residue with coefficient $B_i3^{e_i+k_i-g}$, $g=\min_i(e_i+k_i)$ over the requested evaluations. To use (4), for any integer lift of that binary residue take the real $w$ obtained by using this lift as $\lfloor U\rfloor$ and any fixed point of the fractional record cell as $\{U\}$ in PROGRESSION. The floors represent the same residue experiment and (4) holds identically. At time zero use the initial labels directly. All parity calculations on the tape may use signed integer states.

After $a$ further forward steps from $Z_i$, let $q_i(a)$ be the odd count in these steps. The state is
$$
 T^a Z_i=2^{-n_s-a}3^{k_i+q_i(a)}P_i(w)+\eta_i(a).
$$
Initially $|\eta_i(0)|\le 1+2^{O(\sqrt M)}$. The error then follows $\eta\mapsto(3^b\eta+b)/2$ with conditionally fair bit $b$. As in INTERSECTION (7), the conditional mean of its absolute square root is bounded by $\chi\sqrt{|\eta|}+1$, $\chi<1$. Thus for any fixed $\tau>0$, with probability $1-o(1)$ we have
$$
                         |\eta_i(a)|\le M^8
                 \quad(\tau M\le a\le\text{tape length})
$$
simultaneously by a union bound. The errors depend only on the read bits and the chosen fractional point. Conditioning on the fractional record is therefore harmless in this argument.

At an effective grade tie $e_i+k_i+q_i(a)=e_j+k_j+q_j(a)$, (4) gives the integer difference
$$
  d=T^a Z_i-T^a Z_j
       =2^{l_i-n_s-a} 3^{-g_i+k_i+q_i(a)}\Delta
                            +\eta_i(a)-\eta_j(a).                    \tag{5}
$$
All tapes are before the horizon $(1-\kappa-\mu\delta)/\mu$ in INTERSECTION §4. We have $l_i/M\to1/\mu-\delta$, so $l_i-n_s-a$ is bounded below by a positive multiple of $M$. Also $g_i\le j_i<M/\rho$. Hence the first term on the right has valuation $\gg M$ at two, is integral at three and retains the prime $p$ in its denominator. In particular $\eta_i(a)-\eta_j(a)$ is **nonzero** with bounded odd denominator. For $a\ge\tau M$ on the good event its valuation at two is at most $O(\log M)$ by its real size. Consequently $v_2(d)=O(\log M)$. At each further common parity the difference is multiplied by $1/2$ or $3/2$. The wait at this tie through the next mixed departure is therefore $O(\log M)$, truncated if necessary at the end of the tape.

Use [PR 230, TRACK §1, (1)][T]. Its common-tape estimates apply with the common signed odd factor $B_i=B_j$ by changing the binary variable through this unit. They bound the centered-sign product sum away from equal grades by $o(M)$ in probability, and the number of mixed departures at ties by $O(M^{2/3})$ with probability tending to one. After $\tau M$ there are at most this many tie runs plus one. Thus the tie dates occupy at most $\tau M+O(M^{2/3}\log M)$ with probability tending to one. Sending $\tau$ to zero proves the vanishing bracket on the full tape and on any fixed list of initial subintervals. The result is uniform along all the allowed label sequences.

[T]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/TRACK.md

## 3. Completing the argument

Pairs with $B_i\ne B_j$ use the original bracket from PROGRESSION. The marginal maps, simultaneous record comparison, independence of short-interval arrays and propagation of the actual counts use no distinctness of the $B_i$ beyond this pair calculation. Thus the conditional joint passage law and (14) of INTERSECTION still hold. The preliminary bound (12), the marginal failure and moment estimates and the entire recursive summation also apply. At each smaller precision one may choose fresh lifts of the same trit targets, so the arithmetic condition persists in the recursion. This proves (2) here and the small-interval and singularity conclusions by INTERSECTION §6.

The argument only uses the two coordinates at the same **effective** grade in (5). Ignoring the calendar shift $l_i-l_j$ would make (4) fail, and the bound for the tie runs would no longer follow.

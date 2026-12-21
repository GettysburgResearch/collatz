# Coarse height and a small-error transfer for parity

**PROPOSED.** Two consequences of [GAUSSIAN](GAUSSIAN.md). The first reads out the same logspace answer to widely different precisions on trajectories with square-root fluctuations on all windows. The second gives a conditional error lower bound for circuits predicting parity. It uses an arbitrary low-bit prefix, free apart from a high-probability test. Neither gives a time lower bound for general algorithms.

Use the shortcut $T$ on ordinary binary inputs and write $Q_j$ for the odd count through the first $j$ steps. Use $b(n)=\lceil\log_2(n+1)\rceil$ and let $\mathcal G_C(n)$ denote the $n$-bit inputs with
$$
   |Q_{i+l}-Q_i-l/2|\le C\sqrt{l\,b(n)}
                       \qquad(0\le i\le i+l\le n).
$$

## 1. A height gap near the natural scale

Fix a positive rational $a$ and take either $f(n)=\sqrt n$ or $f(n)=\sqrt{n\,b(n)}$. The reduction of GAUSSIAN can be made to give **all three outputs simultaneously** as follows. All reductions are nonuniform TC⁰, with deterministic polynomial-time description generation for ordinary logspace sources. One sufficiently large fixed $C$ works for every source with the given $a$.

| Answer | Parity of $T^n(X)$ | $Q_n-n/2$ | $\log_3(2^n T^n(X)/X)-n/2$ |
|---|---|---|---|
| Yes | Odd | $-a f(n)+o(f(n))$ | $-a f(n)+o(f(n))$ |
| No | Even | $+a f(n)+o(f(n))$ | $+a f(n)+o(f(n))$ |

Both kinds of output belong to $\mathcal G_C(n)$. Thus the total languages that require membership in $\mathcal G_C(n)$ and test $2Q_n<n$ or $(2^n T^n(X))^2<3^n X^2$ are in uniform L and L-hard under these reductions, for all sufficiently large fixed $C$. The tests use integer arithmetic. The simulation and recomputation in [RECORDS §1](../space/RECORDS.md#1-deterministic-simulator) apply after the window test. In particular distinguishing a factor $3^{\Omega(f(n))}$ around the reference height already suffices to read the computation on these instances. Heights remain exponentially large for both answers.

**Construction.** Let $K$ be the physical length of the GAUSSIAN program before the terminal parity choice and padding. It starts at label zero. Only the final slots zero and one are possible. Their centered positions satisfy $p_0=O(U), p_1=D+O(U)$ in that notation, with $D=U^{11}$, $P=D^2L$, $K\ge P$, $K=O(wP)$ and $h=\lceil\log_2 w\rceil$. All are independent of the inputs' control values.

Take one more steering stage on these two arms only. Let $M$ be the smallest multiple of $L$ at least $K$. Put $n_0=K+M+6$. The linear target endpoints are $-\lfloor a f(n_0)\rfloor$ and $+\lfloor a f(n_0)\rfloor$. For the choice $f(n)=\sqrt{n\,b(n)}$ we ensure $b(n_0)$ remains unchanged under the later $O(\log w)$ addition. If $n_0$ lies within $w$ below the next power of two, or is exactly a power of two minus one, increase $M$ by $2wL$ and update $n_0$. This moves past the threshold while adding $o(K)$ steps. Alternatively one can accept a relative $o(1)$ error in the displayed asymptotics from that change of $b$.

Here are the details justifying this stage. The number of blocks $N'=M/L$ is polynomial and at least $D^2$. The velocities are
$$
      O\big(L\sqrt{h/M}\big)=o(Lh/U).
$$
Use GAUSSIAN §3 with $N'$ in place of $N$ and an enlarged fixed $C_0$ if needed. The proof of the error estimate (5) there used only $|\nu_i|\le\mu$, where $\mu=Lh/U$. The two trajectories maintain separation greater than $L$ since their target gaps are at least $D/2$ for large $w$ and their errors are $O(U)$. For an interval of $s$ blocks the target displacement is at most
$$
       O\big((s/N')\sqrt{Mh}\big)=O(\sqrt{sLh}),
$$
which is exactly the long-window estimate needed in GAUSSIAN §4. Thus all windows still have the same square-root control. The two endpoint positions have error $O(U)=o(\sqrt K)$.

Apply [BALANCED §5](BALANCED.md) to the resulting two affine outputs. This uses another $j=O(\log w)$ steps plus six initial steps, giving $n=n_0+j$ and the required parity. A terminal position equals the centered count from slot zero for every computation reaching that position. Thus $Q_n-n/2$ has the indicated value, allowing $O(j+6)$ for the extra steps. Concatenating a bounded number of pieces preserves the window test with a changed constant. Since every height on this trajectory exceeds $2^{n/2}$ for large $n$, the exact product of step ratios gives
$$
 0\le\log_3\!\left(\frac{2^n T^n(X)}{X}\right)-Q_n
                  \le n\log_3(1+2^{-n/2}/3)=o(1).
$$
This proves both readouts. The only roots used in the construction are rounded constants in the advice. The actual tests require no real arithmetic.

## 2. Free prefixes and an error threshold

Here is a different use of the original parity readout. For any fixed $\epsilon>0$, suppose a family of nonuniform TC⁰ circuits predicts the bit-length parity on uniform $n$-bit starts with at most $2^{-n^\epsilon}$ error for all sufficiently large $n$. Then
$$
                          \mathrm L\subseteq\text{nonuniform TC}^0 .
$$
In fact it suffices to bound the fraction of **all** $n$-bit inputs that are both in $\mathcal G_C(n)$ and incorrectly predicted, for a sufficiently large absolute $C$. The same conclusion therefore holds for predictors of the total language in GAUSSIAN with this error guarantee. The unrestricted parity assertion only needs the switch compiler and the exact bit-length readout. The argument also works for any nonuniform circuit class closed under polynomial padding and composition with TC⁰ reductions.

**Proof.** For an arbitrary L language on $m$ bits let the unpadded parity computation require $k$ steps, including the terminal orientation, before the six-step length adjustment in BALANCED §5. Thus a residue
$$
                 S(x)\pmod {2^{k+1}}
$$
is available in nonuniform TC⁰, $k=\operatorname{poly}(m)$, and its parity at time $k$ is the desired answer. Every representative gives that answer by the odd multiplier at every unread bit. For the window restriction take the construction in GAUSSIAN.

Choose $n$ a sufficiently large polynomial in $m$ so $p=n-k-6>0$ and $n^\epsilon>m+k+10$. For each $r\in[0,2^p)$ let $u=Q_p(r)$ and $v=T^p(r)$. Zero is allowed as an auxiliary prefix. These values can be advice for the chosen $r$. Define
$$
             Y_r(x)=r+2^p 3^{-u}(S(x)-v)\pmod{2^{p+k+1}} .
$$
Then $T^p(Y_r(x))\equiv S(x)\pmod{2^{k+1}}$. Apply the six-step length adjustment to $Y_r(x)$ at clock $p+k$ to get an ordinary $n$-bit seed $X_r(x)$ with the specified answer at time $n$. For a fixed $x$ all $2^p$ seeds are distinct since $T^6(X_r(x))\bmod 2^p=r$.

At least half the choices of $r$ have the required square-root window bound on the prefix, by independent fair parities and the same elementary union bound as in GAUSSIAN. These choices work **simultaneously for every $x$** since the remainder has the known window bound. A single absolute enlargement of $C$ covers the two pieces and the six initial steps. The number of such choices spoiled by any input $x$ is at most
$$
                 2^m\,2^{n-1}\,2^{-n^\epsilon}<2^{p-1}
$$
by injectivity for each fixed input and the assumed error bound. Fix one surviving prefix as advice. Its TC⁰ encoding followed by the predictor solves all $m$-bit inputs, proving the claim. Finitely many short lengths are harmless.

Equivalently, under the unproved separation of L from nonuniform TC⁰, every such parity predictor has more than $2^{-n^\epsilon}$ error infinitely often, for every fixed $\epsilon>0$. The bound is tiny. It permits inverse-polynomial error and gives no constant-error hardness or uniform circuit lower bound.

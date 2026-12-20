# Several future bits even given the predictor's whole state

**PROPOSED.** At the bit horizon, some further departures are close to fresh fair bits even jointly with a bounded-query observer. Here "close" means total variation distance for a classical transcript or trace distance for a finite quantum register. This is a statement about information available through probes, with no computational restriction between them.

Let $z$ be uniform on the ordinary $h$-bit interval $[2^{h-1},2^h)$. Fix $a$ odd and $b$ integral. Put
$$
             Y=T^h(az+b)\bmod 2^t.
$$
Let $R$ be the final register of any algorithm making at most $q$ bit probes of $z$. The algorithm can depend on all fixed parameters. Compare the joint law $(Y,R)$ to $(U,R)$ with an independent uniform $t$-bit string $U$ and the same marginal state of $R$.

1. For fixed $0<\delta<1/2$, $q\le h^{1/2-\delta}$ and $1\le t\le(\delta/32)\log_2 h$, the distance is $O_\delta(h^{-\delta/16})$, uniformly over $a,b$.
2. For each fixed $t$, $a=3^A$, $0\le A\le Ch$ and $q=o(h)$, the distance tends to zero uniformly in $A,b$ for fixed $C$. Here only queries in $0.80h$ through $0.95h$ need be charged. More generally one can take any band satisfying [Terminal (7)](TERMINAL.md) with a fixed margin.

In particular one may give the observer the entire low $r$-bit word $x$ of a positive $n$-bit launch $X=x+2^r z$, $n=r+h$. Then $T^n X=T^h(3^{Q_r(x)}z+T^r x)$. The first assertion applies to every $x$ for $h\to\infty$, the second when $h\ge c n$ for fixed $c>0$. Both conclusions of vanishing distance still hold under the uniform [global least ancestor promise](ANCESTORS.md) through $r$ steps, in their respective ranges. The same results hold for the $t$ departures at dates $n$ through $n+t-1$, since that word is a permutation of the residues of $T^n X$ modulo $2^t$.

The first assertion uses the small-list theorem. The second uses the stronger, source-dependent gap theorem of [Terminal](TERMINAL.md). Neither argument establishes hardness with the whole launch already supplied.

## 1. The small-list bound with a different terminal character

Write $e(u)=\exp(2\pi i u)$, $1\le l\le t$, $w$ odd and
$$
                G(y)=e(w T^h y /2^l),\qquad M=2^{h+l}.
$$
Use the cyclic spectrum on the group of order $M$. For $t=O(\log h)$ and fixed $\eta>0$, the analogue of [Paths (1)](PATHS.md) is
$$
               \sum_{k\in E}|\widehat G(k)|^2
                  \ll_\eta h^{-1/4+\eta}\sqrt{1+\log |E|}          \tag{1}
$$
for every nonempty list $E$, with the implicit constant also allowed to depend on the bound for $t/\log h$.

To check the change, begin at level $j_0=l-1$ with $e(w y/2^l)$, a unit point in frequency coordinates at an odd residue. Evolve by the isometries $U_j$ from [Paths §1](PATHS.md) through level $h+j_0$. Each step precomposes the current function with $T$, so the final transform is the one desired and remains supported on odd frequencies. Start the two forbidden-region masks at $j=j_0+D$, $D=\lceil h^\eta\rceil$ for $0<\eta<1/4$. At each masked level there are at least $D$ departure bits available. The proof of [Phase (8)](PHASE.md) applies unchanged using the same terminal character at the shorter level. That shorter spectrum has Euclidean norm one, which is all the region argument needs from it. Thus the total masking error in norm is $O_B(hD^{-B})$ for arbitrary fixed $B$.

For the initial point and all odd points of levels before the masks, size gives the bounds of Paths (4) with $D+j_0$ in place of $D$. After masking the same bounds hold at each surviving wrapped endpoint. Hence the overlap count in Paths §3 is $O((D+j_0)^2)=O(D^2)$. The backward inequality holds on any interval of levels with the first two handled directly. The damping proof has $h$ steps, and the final parameters of Paths §4 give (1).

## 2. Translating a quantum observation into scalar tests

Write $\rho(z)$ for the state of $R$ on $z$. The expectation of a bounded joint observable depends only on its diagonal blocks $A_y$ at classical labels $y$, each of operator norm at most one. For $L=2^t$ write
$$
            A_y=\sum_{k=0}^{L-1} e(ky/L) B_k,\qquad
                          \|B_k\|_{\rm op}\le 1 .
$$
The term $k=0$ cancels in the real-minus-independent experiment. For each nonzero $k$, reduce $k/L=w/2^l$ with $w$ odd. Its contribution is
$$
               \mathbb E_z P_k(z) G(az+b),\qquad
                       P_k(z)=\operatorname{Tr}(B_k\rho(z)).       \tag{2}
$$
These complex polynomials have modulus at most one and degree at most $2q$ in the charged bits. Indeed the same [query argument](../space/IP.md#5-polynomial-degree-and-arbitrary-probes) works for any final operator by linearity, or directly by tracking density matrix entries. Free bits may be fixed arbitrarily when bounding this degree. We allow an extra fixed factor $e(\theta z)$ in (2), with arbitrary real $\theta$, for later conditioning.

Let $s=h^{1/2-\delta/2}$ and split the spectrum into coefficients above $e^{-s}$ in modulus and the remainder. The large list has size at most $e^{2s}$, so by (1) with $\eta=\delta/32$ its squared mass is $O_\delta(h^{-7\delta/32})$. The map $z\mapsto az+b$ permutes the full group since $a$ is odd. Restricting to the actual interval costs at most $2^{(l+1)/2}$ in norm. Consequently Cauchy–Schwarz bounds the large-list contribution in (2) by
$$
                         O_\delta(2^{(l+1)/2}h^{-7\delta/64}).       \tag{3}
$$

For the remainder extend $P_k$ by zero to the full group of order $M$. This costs $l+1$ Walsh degrees, for the leading fixed digits. The [Fourier one-norm estimate](APPLICATIONS.md) bounds the cyclic one-norm of the extension by $\exp(O((2q+t+1)\log(h+t+2)))$. The extra factor $e(\theta z)$, using representatives in $[0,M)$, costs at most $O(h+t+1)$ by geometric summation as in [Ancestors §3](ANCESTORS.md). The affine permutation only permutes frequencies and multiplies by phases. Pairing the remainder with the extension and multiplying by $2^{l+1}$ for normalization gives $O(e^{-s/2})$ for large $h$. Here the logarithm of the one-norm is $o(s)$.

Sum the bound (3) and the remainder over fewer than $2^t$ frequencies. Since $2^{3t/2}\le h^{3\delta/64}$ the total is $O_\delta(h^{-\delta/16})$. Trace norm duality gives the first claim. In particular it bounds any classical function of an adaptive transcript together with all its public and private randomness. Arbitrary classical coins may also be handled by conditioning on them before the uniform estimates.

## 3. Fixed terminal length and the linear query threshold

For fixed $t$ we adapt [Terminal §§1–3](TERMINAL.md) to $G$. We spell out the change to the external Fourier input [PR 233, WIENER (11)][W]. Put $N=2^m$, $P=N2^l$ and
$$
  g_{m,q}(y)=1_{Q_m(y)=q}\,e(w T^m y /2^l),\qquad
                        g_m=\sum_q g_{m,q}.
$$
In this section $q$ in a subscript denotes an odd count. Under addition of $N$, on a fixed count class the terminal value shifts by $3^q$, so the cyclic transform of $g_{m,q}$ is supported on $k\equiv w3^q\bmod 2^l$. For such $k$ write $\chi_k(v)=e(k[v]_P/P)$ on $\mathbb Z[1/3]$ with reduction modulo $P$. For a length-$m$ departure word with $q$ ones, $N T^m y=3^q y+c$ on its class. The congruence for $k$ gives exactly
$$
            e(w T^m y /2^l)\overline{\chi_k(y)}
                          =\chi_k(3^{-q} c).
$$
Thus $\widehat g_{m,q}(k)=N^{-1/2}P_m(\chi_k)_{0,q}$ with the matrix of WIENER (3). As $k$ runs through this congruence class the characters are the $N$ lifts of one fixed character under the $N$th power map. WIENER (11) is uniform in that character and applies to a unit coordinate vector. Summing over counts gives
$$
            \sum_k|\widehat g_m(k)|\ll (m+1)\rho_0^m\sqrt N
$$
for some $\rho_0<1$. Only odd frequencies occur.

Consequently the average over a period of $d$ of
$$
           \sup_b\big|\mathbb E_{y\bmod P}
                         g_m(y)\overline{g_m(3^d y+b)}\big|
$$
is exponentially small in $m$. Indeed each fixed odd frequency multiplied by $3^d$ takes each possible value with probability at most $4/P$. Sum the Fourier absolute products as in WIENER §5. The period is at most $P$. When used at $m=\lfloor(\log_2 h)/8\rfloor$, this costs at most $2^t h^{1/8}$, below the scale $h^{1/6}$ used in Terminal §3. The count estimates in Terminal are unaffected by the extra leading bits. This proves its short-tape cancellation (3) for the terminal character pair with complex conjugation.

Now [Terminal §§4–6](TERMINAL.md) give the same concentration of the squared Walsh spectrum in the charged band for $G(3^A z+b)$, first on the full group and then after fixing $l+1$ leading digits. The product factor $e(\theta z)$ is allowed by the argument of [Ancestors §2](ANCESTORS.md). Thus (2) tends to zero for $q=o(h)$ queries to the band, and summation over the fixed $2^t-1$ characters proves the second assertion. This step uses qualitative count separation and supplies no growing-$t$ rate at the linear probe threshold.

## 4. Conditional population and variable cost

For the survivor law first replace its indicator by the approximation of [Ancestors (4)](ANCESTORS.md). For each low word $x$ the selector is a subset of $z\bmod 3^K$. Expand that indicator in the $3^K$ characters $e(\theta z)$. For fixed $K$ the previous proofs bound the real-minus-independent expectation multiplied by this selector by $o_K(1)$ uniformly in $x$ and in the **whole** bounded joint observable. The zero label-frequency cancels pointwise even with the selector. Sum over $O(M_r)$ low words in the notation of Ancestors, then apply its (2) and (4). The cost of restoring the true distribution is bounded using the original observable of norm one, so no factor $2^t$ multiplies this approximation error. Taking $K$ to infinity proves the stated vanishing distances.

Expected probe counts $o(h^{1/2-\delta})$ and $o(h)$ respectively give the corresponding vanishing distances as well, by truncating at a cap with vanishing abort probability and applying the triangle inequality to the two experiments. In the linear case choose any $o(h)$ cap growing sufficiently fast relative to the expectation. This uses ordinary measured stopping flags for the variable-cost quantum convention. The statements are about additive statistical distance. They do not guarantee relative error for rare future words.

[W]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/WIENER.md

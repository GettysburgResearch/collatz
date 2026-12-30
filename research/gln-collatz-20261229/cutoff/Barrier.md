# An interval bound for a linearly falling barrier

**Explore · PROPOSED · source-qualified.** Use the entropy
replacement and separation arguments of [PR 266, Omission §§2–4][om],
including the finite-place Subspace Theorem input there.
The earlier result allows only a small **fixed** loss relative
to the initial bit length. Here the permitted loss can reach
the entire initial bit length. This is needed for the nearly
balanced words of [PR 265, Bridge envelope][be]. We change
the choice of the pieces as a function of the prefix, and
allow two different biases in the entropy estimate.

Write $\gamma=\log_2 3$, $Q_j$ for the number of odd departures
of the shortcut $T(2v)=v,T(2v+1)=3v+2$ through j steps,
and $\Delta(j)=\gamma Q_j-j$. All logarithms in §§1–3 are binary.
Take $c=.03462$. We obtain for any translated interval I of
$2^k$ nonnegative integers
$$
 \boxed{\quad
 \#\{x\in I:\Delta(j)\ge-cj-O(1)
                 \text{ for every }0\le j\le\lceil k/c\rceil\}
                         \ll 2^{.9363 k} .\quad}                  \tag{B5}
$$
Any fixed additive allowance is permitted. The onset can depend
on that allowance but is uniform in the translate. The proof
does not require a trit condition on the endpoint.

Let $a_*>1$ solve
$a_*\log a_*-(a_*-1)\log(a_*-1)=\log3$. Use **natural**
logs for the rates $C(\beta),g(\beta)$ of Bridge envelope, so
$g(\beta)=(\beta-\gamma)\ln 2$. We obtain
$$
       \boxed{\qquad C(\beta)\le .9363\,g(\beta)
                  \qquad(\gamma\le\beta\le a_*) .\qquad}         \tag{B6}
$$
In (1) there the coefficient is $H_2(1/\beta)$, between .949
and .966 in this range. Section 4 gives the corresponding
ordinary moment estimate. The bound still allows a positive
count exponent at $a_*$ and even a zero minimum growth rate.

## 1. Entropy accounting at a variable stop

We specify the use of Omission. Fix a sufficiently small
$\delta>0$. Split the first $\lceil k/c\rceil$ steps into
pieces of size at most $\delta k$ with $O_c(1/\delta)$ pieces.
Cut each one at a minimum of $\Delta$, using the first in
case of a tie. Discard empty pieces. Write $\ell_i$ for the
length of each resulting piece, $q_i$ for its count of ones,
$r_i$ for the cumulative count through that piece, $s_i$ for
its **starting** date. Set
$$
 v_i=\gamma q_i-\ell_i,\qquad
 R_i=\Delta(s_i+\ell_i)-
          \min_{s_i\le j\le s_i+\ell_i}\Delta(j).
$$
A piece before a cut has $v_i\le0$, $R_i=0$, called type
$-$, and a piece after has $v_i\ge0$, $R_i=v_i$, type $+$.
Freeze the lengths, counts, cut types and the further schedule
below. These data have polynomially many possibilities at
fixed mesh. We count in one class.

Through a stop at a piece end $t\ge k$ use retained pieces A
and omitted pieces G. The constants are
$$
 \begin{array}{c|cc}
        &p&a\\\hline
    - & .604 & .458\\
    + & .627 & .439
 \end{array}
 \qquad d=\log_3(p/(1-p)),\qquad B=-\log_2(1-p)-d .
$$
Subscripts on $p,a,d,B$ denote types or individual pieces.
Let $\mathcal I$ include G and independently each $i\in A$
with probability $a_i$. Write $\ell(\mathcal I)$ for its total
length, and likewise for partial lists through piece j. Suppose
$$
 \begin{split}
  \sum_{i\in A}(1-a_i)\ell_i&=k+O(\sqrt\delta\, k),\\
  \mathbb E\ell(\mathcal I_{\le j})&\le
                \gamma r_j+O(\sqrt\delta\,k+1)
                          \qquad(\text{every piece end }j).
 \end{split}                                                      \tag{B7}
$$
We will have $R_i=0$ throughout G. For W the t-letter parity
word of a uniformly chosen start in the class we claim
$$
  H(W)\le k-\sum_{i\in A}(1-B_i)\ell_i
       -\sum_{i\in A} d_i v_i+\sum_{i\in A}a_i R_i
          +O_c(\sqrt\delta\,k)+o(k).                             \tag{B8}
$$
Constants on mesh errors do not grow as the mesh is refined.
The $o(k)$ term may depend on the fixed mesh.

Here are details to isolate any dependence on the previous
flat barrier. Write $Z_i$ for the numerator of the additive
term in the piece over $2^{\ell_i}$. If u is the start of I,
the residue of
$$
     -u-\sum_i2^{s_i}3^{-r_i}Z_i\bmod2^t
$$
is the launch index within I, so its upper $t-k$ bits are zero.
Replace the omitted pieces by independent uniforms of
$\ell_i+\lceil R_i\rceil+\lceil\log_2(t+1)\rceil$ bits.
Use the fair split on the retained pieces and binary channel
of [Omission §3][om], independently activating with probability
$2a_i$ in the selected half. This is allowed by
$(2/(1-2a_i)-1)(1-2p_i)^2\le1$ in [Three §1][three].
The reference is the product with parameter $p_i$ on
each retained piece. The split identity in §3 uses only
the symmetry of the two halves and the product across pieces.
The coefficient on the divergence remains two for either bias.

Thus if $H_{\rm obs}$ is the entropy of the same upper bits
with independent uniforms on $\mathcal I$ and zero elsewhere,
conditional on that list, Omission §3 gives
$$
 H(W)\le\ell(G)+\sum_{i\in A}
       (B_i\ell_i-d_i v_i+a_i R_i)-H_{\rm obs}+o(k).
$$
Indeed the omitted pieces cost their lengths less
$H(W_G\mid W_A)$ up to rounding, since they have no rise.
The other divergence is the displayed cross entropy less
$H(W_A)$, with the additional rise charge averaged over
the activations.

For clarity, [Omission §4][om] gives
$H_{\rm obs}\ge t-k-O_c(\sqrt\delta\,k)-o(k)$ under (B7).
The expected maximum fluctuation of the partial selected
lengths is $O_c(\sqrt\delta\,k)$ by the $L^2$ martingale
maximal inequality and $\sum_i\ell_i^2\le\delta k t$.
At each realization delete from the beginning of the selected
list as many length units as its largest positive prefix
excess over $\gamma r_j$, rounded up, plus $\lceil\delta k\rceil$.
Keep at most $(t-k-\lceil\delta k\rceil)_+$ further units.
If the deleted length exceeds the list just keep none.
The remaining amounts $e_i$ have expected total at least
$t-k-O_c(\sqrt\delta\,k)$ by both parts of (B7).
For $e_j>0$ we now have
$$
             \sum_{i\le j}e_i\le\gamma r_j-\delta k .
$$
Condition on the high uniform bits to leave precisely $e_i$
low bits per piece. The separation argument of Omission §4,
with stride one and margin $\delta k$, gives injectivity of
the observed upper bits on this box for sufficiently large k.
Only the displayed prefix inequalities and the total
$\sum_i e_i\le t-k-\delta k$ for nonempty boxes are needed
there. Thus the claimed lower entropy follows. Substitution
using (B7) gives (B8). Since $t\ge k$, the parity bijection
shows that $H(W)$ is the log count in this class.

## 2. Allocating the losses over all prefixes

Put $\tau=c/(1-a_-)$. Retain all type $+$ pieces. Retain a
fraction $\tau$ of type $-$ pieces so that at **every** prefix
both the retained minus length and the retained total drop
are within $O_c(\sqrt\delta\,k)$ of the same fraction of the
corresponding minus totals. Such a deterministic choice
exists by independent retention of probability $\tau$, using
the same maximal inequality twice, since $|v_i|\le\ell_i$
on type $-$. Choose it from the frozen data.

The cumulative sum of $(1-a_i)\ell_i$ over retained pieces
through any end $t'$ is at least
$ct'-O_c(\sqrt\delta\,k)$ since $1-a_+\ge c$.
Stop the first time this sum reaches k, or at the whole horizon
if it never does. Then $t\ge k$ and the first part of (B7)
holds, including overshoot at most $\delta k$. At each earlier
end, including the stop, the expected selected length is at most
$(1-c)t'+O_c(\sqrt\delta\,k)$. The barrier gives the other
part of (B7).

Write $U$ for the total rise of type $+$ and $L_-,L_+$ for the
two **retained** lengths. The retained drop $D_-$ satisfies
$$
 \begin{split}
 D_-&\le\tau(U+ct)+O_c(\sqrt\delta\,k+1)\\
    &\le\tau U+c L_-+\tau c L_++O_c(\sqrt\delta\,k+1).
 \end{split}
$$
Here we used the barrier at the stop and
$\tau(t-L_+)=L_-+O_c(\sqrt\delta\,k)$.
Use (B8) to get
$$
 \begin{split}
 H(W)\le k
    &-(1-B_--d_-c)L_--(1-B_+-d_-\tau c)L_+\\
    &-(d_+-a_+-d_-\tau)U+O_c(\sqrt\delta\,k)+o(k).
 \end{split}
$$
The coefficient of U after the minus sign is positive.
The two length coefficients after their minus signs exceed
$.0637(1-a_i)$ for their respective types. See the rational
checks in [check_barrier.py](check_barrier.py).
Thus (B7) gives (B5) on choosing a sufficiently small fixed
mesh. The strict margins also absorb the polynomial number
of classes.

## 3. Nearly balanced inverse words

Fix $\gamma<\beta\le a_*$. Count the inverse words of
[Bridge envelope §2][be] at one trit source and total
$u=\lceil\beta n\rceil$. For a common positive odd lift y
of the source the resulting odd ancestors x are distinct,
since their forward valuations recover the word. They lie
in an interval of length $O_\beta(2^{(\beta-\gamma)n})$,
by the exact formula there
$$
     x=2^u3^{-n} y-\tfrac13\sum_{i=1}^n 2^{u-S_i}3^{i-n}
$$
and the cone $S_i\ge\beta i$. Each suffix of l inverse gaps
costs at most $\beta l+1$, so in forward order every
$t\le u$ has $Q_t(x)\ge (t-1)/\beta-O(1)$. Consequently
$\Delta(t)\ge -(1-\gamma/\beta)t-O(1)$.

By the same check $1-\gamma/a_*<c$. Thus with
$k=(\beta-\gamma)n+O_\beta(1)$ chosen integrally to cover the
interval we have $u\ge\lceil k/c\rceil$ for large n.
Apply (B5) and convert logs to obtain (B6). When
$\beta=\gamma$ the displayed interval has length $O(n)$,
which gives the zero exponent directly.

## 4. Application to ordinary moments

For the next odd map S set
$$
    W_n(x)=x\prod_{i<n}\left(1+\frac1{3 S^i x}\right),\qquad
    g(A)=\liminf_n n^{-1}\ln\min_x W_n(x).
$$
As in [PR 265, Rigidity §§1–2][rigid], take all positive odd
launches, or just those with $S^n x=y$ for a fixed positive
odd y prime to three. In both cases that note gives
$\gamma\le A\le a_*$ and, with its inputs,
$$
 \boxed{\quad 1.0637\,g(A)
    \ \le\ \liminf_n-\frac1n\ln\sum_x W_n(x)^{-2}
                  \ \le\ 2g(A).\quad}                            \tag{B9}
$$
Indeed its lower bound before estimating multiplicity is
$2g(A)-C(A)$, to which we applied (B6).
The issue of proving **any** positive lower bound for $g(A)$
in the global domain remains. Even proving $C(a_*)=0$ would
not imply that lower bound by (B9).

[om]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/tilted-compression/Omission.md
[three]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/tilted-compression/Three.md
[be]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/supply/BridgeEnvelope.md
[rigid]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/supply/Rigidity.md

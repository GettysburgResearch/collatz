# Recovering the integer lift and a growing prefix from finite trits

**PROPOSED written theorem.** For the stationary affine point, keep
the real coordinate exactly and k trits. Even after quotienting by
the diagonal integers, the integer lift and the first $b=o(k)$
outer bits can be decoded with error $O((b+\log(2k))/k)$. Before
the quotient the conditional entropy of the very first bit is
asymptotic to $1/(4k)$ in nats. We give an entropy formula also
through the transition at $b=2k+O(\sqrt k)$.

The exact entropy identity is elementary under the real density
hypothesis. We use the moment asymptotic in
[PR 237, CORE (2)][C], with all the inputs there, to obtain
the particular constants. For integer lifts we use the counted
fusion estimates [PR 231, PAIR (1),(3)][P].
Compare the almost sure infinite-data inverse in
[PR 233, CODING (1)][D]. The use of coupled random words in §3
transfers a finite precision statement to the quotient.

## 1. Observations and entropy

Write $F_e(v)=(3^e v+e)/2$ on the reals and on the ternary
integers. Let $(R,Z)$ be the limit of independent fair branches
from zero in both coordinates with the first bit outermost.
Let $W_b$ be the first b bits in that order. In particular the
tail after these b bits is independent of $W_b$ and has the same
stationary law. Put
$$
 X_k=(R,[Z]_{3^k}),\qquad
 Y_k=(R-[Z]_{3^k})\bmod 3^k,\qquad J=\lfloor R\rfloor .
$$
Here $[Z]_{3^k}$ is an integer representative. The circle in
$Y_k$ has circumference $3^k$. The pair $(Y_k,J)$ and $X_k$
determine each other exactly. In particular two lifts of the
same observation have real difference an integer j, and trit
difference j modulo $3^k$ with the same sign.

Use discrete entropy $H$ in natural logs. Write $h_k$ for the
entropy of the density of $X_k$ relative to Lebesgue measure
times uniform probability on the $3^k$ trit residues. These
entropies are finite. Indeed we use from
[PR 229, DENSITY][F] the bounded real density with inverse-square
tail, so the real entropy and $H(J)$ are finite. The finite
residue changes the real entropy by at most $k\log 3$.

For every $b,k\ge0$, take $Q\sim\operatorname{Bin}(b,1/2)$. Then
$$
 \boxed{\displaystyle
 H(W_b\mid X_k)=\mathbb E\big[h_{(k-Q)_+}+(Q-k)_+\log3\big]-h_k .}
                                                                  \tag{1}
$$
For a fixed word of grade q the real map has derivative
$3^q/2^b$. If $q\le k$ the trit map is injective from the
$3^{k-q}$ possible remaining residues to the output residue,
so its contribution to the relative entropy change is
$-q\log3$. If $q>k$ the trit output is fixed, contributing
$-k\log3$. Thus the conditional entropy of the observed density
given that word is
$h_{(k-q)_+}-b\log2+(q-k)_+\log3$. The chain rule gives (1).

## 2. Prefix uncertainty

We first claim for an absolute constant $c_0$ that
$$
                       h_k=-\tfrac12\log k+c_0+o(1).              \tag{2}
$$
Use the intermediate quotient by even integers. Its observation
can be written
$Y_k^{(2)}=(R-B_k)\bmod 2\cdot3^k$ with $B_k$ any even integer
representing $Z$ modulo $3^k$. Use Haar probability on this
circle. Its density is the density of CORE for only trit smoothing
($m=\infty$), viewed on its factor circle. Indeed subtracting
an even representative of the trits puts the point on the real
circle, and adding an independent Haar trit tail makes the
distribution within that fibre uniform. Equivalently this
identification follows by summing over the even translates of
a lift.

By CORE (2) the entropy of this density is
$-\log(2\sqrt{2k})+c_1+o(1)$. To see the entropy passage, the
density divided by $2\sqrt{2k}$, sampled with that density,
converges in law by the stated result. Moments of orders $1/2$
and $-1/2$ are bounded, giving uniform integrability of its log.
Before quotienting add $\log2$ for the volume normalization
and the conditional entropy of $\lfloor R/2\rfloor$ given
$Y_k^{(2)}$. The latter has a limit since the observations are
nested and the unconditional discrete entropy is finite.
This proves (2) without presupposing any rate of lift recovery.

Set $a_k=H(W_1\mid X_k)$ for $k\ge1$. The observations $X_k$
are nested, so $a_k$ decreases, and (1) gives
$2a_k=h_{k-1}-h_k$. By (2) the sum of $a_j$ on
$k<j\le\lfloor ck\rfloor$ tends to $(\log c)/4$ for $c>1$.
Use these forward averages and the backward ones starting at
$\lfloor k/c\rfloor$, then let $c\downarrow1$. This proves
$$
                  \boxed{\displaystyle a_k\sim\frac1{4k}.}       \tag{3}
$$
In particular $H(W_b\mid X_k)\sim b/(4k)$ when $1\le b=o(k)$,
by (1) and telescoping over the Q indices, uniformly since
$Q\le b$. For $b/k\to\theta\in(0,2)$, (1) and binomial
concentration give the limit
$$
                    \tfrac12\log\frac{1}{1-\theta/2}.             \tag{4}
$$
The small probability of $Q$ near or above k costs $o(1)$ by
(2) and an exponential tail. On the transition scale
$b=2k+s\sqrt{2k}+o(\sqrt k)$, for fixed real s,
$$
 \frac{H(W_b\mid X_k)}{\sqrt{2k}}
        \ \longrightarrow\
          \frac{\log 3}{2}\big(\phi(s)+s\Phi(s)\big),             \tag{5}
$$
with standard normal density and distribution function.
Indeed the terms from the $h_j$ are $O(\log(2k))$. The positive
part in (1) has the displayed limit by the binomial central
limit theorem with bounded normalized second moments.

## 3. The missing lift

We show that the minimum error in estimating J from $Y_k$ is
$O(\log(2k)/k)$ and
$$
               H(J\mid Y_k)\ll\frac{\log^2(2k)}{k}.              \tag{6}
$$
Here and below take $k\ge1$. In particular
$$
 H(J,W_b\mid Y_k)=H(W_b\mid X_k)+O(\log^2(2k)/k)
$$
at every b. The minimum error of estimating both J and $W_b$
from $Y_k$ is at most $C(b+\log(2k))/k$. Indeed after a correct
lift we can use the true-data prefix decoder, and the error of
a maximum posterior decoder is bounded by conditional entropy
in nats. For $b>k/2$ use the trivial error bound.

To prove (6) we need a short simultaneous meeting for the shortcut
map $T(x)=(3^e x+e)/2$ with $e=x\bmod2$. For a Haar binary input
$p\in\mathbb Z_2$ and an integer $|j|\le k^2$, there is an absolute
$t=\lceil C\log(2k)\rceil$ for which
$$
       \Pr\{q_t(p)=q_t(p+j),\ T^tp=T^t(p+j)\}\ge1/2 .             \tag{7}
$$
Here $q_t$ counts odd departures. For clarity, take
$m=\lceil C_2\log(2k)\rceil$ first. The count difference is a
martingale with steps bounded by one, since each parity bit is
conditionally fair given the previously exposed low bits.
Its expected absolute value at m is at most $\sqrt m$. Orient
the arms by increasing count. At this date the higher-count
state is $3^d$ times the lower-count state plus an integer offset
c, where d is the nonnegative gap. Given the prefix, the
lower-count state is fresh binary Haar. These properties follow
also from the updates in PAIR. By PAIR (3) the expected value of
$(|c|/3^d)^{1/2}$ at m is $O(1+\chi^m |j|^{1/2})=O(1)$
for $C_2$ sufficiently large and an absolute $\chi<1$.
Restart PAIR (1) at m with exponent $1/2$. The failure probability
at t is at most $C_3(1+\sqrt m)/\sqrt{t-m+1}$, giving (7) on
increasing C.

Now take two conditionally independent copies of $X_k$ given the
same $Y_k$. Write $j=J'-J$. Use fresh p and draw the chronological
parity words of length t of $p$ and $p+j$. Compose each word in
chronological order onto the corresponding copy, on both the
real and the trit coordinate. On each side separately the word
is uniform even conditional on the pair of original copies.
Indeed translation preserves binary Haar and each parity word
of length t has probability $2^{-t}$. Thus the new observation
on each side, together with the word in reverse order, has the
joint law of $(X_k,W_t)$.

On the event in (7), the two word maps $F_w,F_v$ satisfy
$$
                         F_w(z)=F_v(z+j)                          \tag{8}
$$
identically. Their slopes agree, and they agree after the shift
at p by the endpoint condition. Equivalently this follows by
matching the integer affine numerators, so (8) applies over
the reals and modulo $3^k$. The new observations are identical.
If $j\ne0$ the words are distinct, since a common word has
nonzero slope. A decoder for $W_t$ from $X_k$ must err on at
least one side. Taking a maximum posterior decoder and using
(3) gives
$$
  \tfrac12\Pr(0<|J'-J|\le k^2)
       \ \le\ 2H(W_t\mid X_k)\ \ll\ \frac{\log(2k)}k .
$$
The excluded probability is $O(k^{-2})$ by the real density tail.
Given a posterior $(p_i)$, $1-\max p_i\le1-\sum p_i^2$,
so the desired lift error follows.

Finally lump all $J>k^2$ into a single symbol. For this finite
alphabet the conditional entropy is bounded by the entropy
of the error indicator plus the error probability times
$\log(k^2+1)$, giving (6). Refining the lump costs at most
$O(k^{-2}\log(2k))$ by the unconditional tail entropy using
$\Pr(J=i)\ll(1+i)^{-2}$. This finishes the claim.

These are estimates under the stationary sampling law. In
particular (7) concerns an auxiliary Haar input. No estimate
here transfers the decoding bound to prescribed torsion samples
at the critical spacing or bounds the failure probability of
a fixed ordinary start.

[C]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/local/CORE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[D]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/CODING.md
[F]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md

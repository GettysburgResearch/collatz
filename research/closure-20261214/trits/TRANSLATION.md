# Almost invariant translations in the two completions

**PROPOSED written theorem, source-qualified.** For the strict measures of [DYADIC](DYADIC.md) we get small **total variation** under changes of the target and the observed intercept by the same number. There is no cutoff on the resolution of the observation. The cost has a sharp order on the families in §3. In particular there are continuum many pairs of shifts with arbitrarily large common mass which do not come from any one rational affine change. The construction changes the ternary root along with the real shift. It does not give an exceptional real translation for a fixed pair of positive integer roots.

Let $\tau_h$ translate the real line by $h$ and $\|\cdot\|$ denote the full variation norm of finite signed measures. For integers $n,q,p$ with $n>0,q\ge1$, regard
$$
      h=p3^q/2^n
$$
in both $\mathbb R$ and $\mathbb Z_3$. Put
$$
  W=|q-n/2|+\log_2(1+|p|)+\sqrt n .
$$
Uniformly over the parameters and every trit unit $y$,
$$
  \boxed{\quad\|\nu_y-(\tau_h)_*\nu_{y-h}\|
             \ll \min(1,\sqrt{W/n}) .\quad}                        \tag{1}
$$
It holds for normalized laws too. This uses [BLOCKLAW](BLOCKLAW.md) with its inputs and the scalar absorption bound [PR 242, PAIR (1)][A]. For the lower estimate we also use the matched-pair theorem of DYADIC.

[A]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md

The integer additive-gap estimate and its matching lower bound by averaging shifts are already in [GROWING_ADDITIVE_GAPS](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md). We use that mechanism with a denominator that may be a growing power of three, retaining the dependence between this power and the observed count. The lower proof adapts the same reflection construction to strict reverse words and uses DYADIC for its contact interpretation.

## 1. An individual pair with a large rational offset

Use $T(x)=(3^e x+e)/2$ with parity $e$ on rationals of odd denominator. Write $Q_t$ for the forward odd count through $t$ departures. On a uniform binary tape $x$ compare the starts
$$
              X=x,\qquad X'=x+p3^d,\qquad d\in\mathbb Z .
$$
Let $A$ be the first time both states and counts agree. For every $r\ge1,u\ge0$, with absolute constants,
$$
 \Pr\{A>r,\ |Q_r(x)-r/2|\ge u\sqrt r\}
       \ll e^{-c u^2}\sqrt{H/r},
             \quad H=1+|d|+\log_2(1+|p|).                         \tag{2}
$$
All finite tests may use integer lifts of the tape. When counts agree the difference of states is independent of the unread bits and hence of the lift.

First omit the count test. Expose $l=\lceil C H\rceil$ bits for a large absolute $C$, assuming $2l\le r$ as the other case is trivial. Each path separately has fair departure bits, by the odd coefficient in the unread binary tape. Except with probability $O(\exp(-c' l))$, $Q_l(X')\ge |d|$, so both current states are integers. To avoid an additive error independent of $r$, use instead the stopping time
$$
   L=\min\{t\ge l:Q_t(X')\ge |d|\}.
$$
Then $\Pr(L>t)\ll e^{-c't}$ for $t\ge l$, and
$\mathbb E|Q_L(X)-Q_L(X')|\ll\sqrt H$ by the fair estimate at $l$ and the mean of $L-l$.

Write each current state as $3^{Q_t}2^{-t}x+b_t$ with the corresponding count. Initially the offsets are zero and $p3^d$. Their real square-root moments have one-step upper bound $\chi\sqrt{|b|}+1$ conditional on the read prefix, where $\chi=(1+\sqrt3)/(2\sqrt2)<1$. Thus both square-root moments at $l$ are $O(1)$ on taking $C$ large. The same holds at $L$ by the stopped inequality with $\chi$ replaced by one after $l$, and $\mathbb E(L-l)=O(1)$. At $L$, orient by lower count, and write the higher state as $3^j$ times the lower plus the integer $D$, where $j$ is the count gap. Then $\sqrt{|D|/3^j}$ is bounded by the sum of the two square-root offsets. The lower state has fresh fair bits. On $L\le r/2$ apply [A, (1)][A] conditionally with at least $r/2$ steps left. Including $\Pr(L>r/2)$ gives $\Pr(A>r)\ll\sqrt{H/r}$.

Now take $u\ge1$ and divide the first $r$ bits into the blocks between $\lfloor r/2^{i+1}\rfloor$ and $\lfloor r/2^i\rfloor$, omitting empty blocks. If the displayed deviation in (2) occurs, some block has absolute centered sum at least $c_0 u\sqrt r\,2^{-i/4}$ for a fixed small $c_0$. Survival through $r$ requires survival through the start of that block. The deviation on it has conditional probability $\ll\exp(-c_1u^2 2^{i/2})$ by the fresh marginal tape. The survival probability to its start is $\ll\sqrt{H/r}\,2^{i/2}$, including the block starting at zero. Summation proves (2).

## 2. Transferring a strict prefix

First work at a positive integer unit lift of $y$. Draw a legal strict prefix $w$ of length $n$ by the normalized strict path law, and let $x$ be its integer endpoint and $k$ its grade. Put $r=\lfloor\delta n\rfloor$ with $\delta$ as in BLOCKLAW, reduced below $1/100$. Test the pair
$$
                           x,\qquad x'=x+p3^{q-k}
$$
for counted merger by $r$. At any given $k$ the test depends only on $x\bmod 2^r$. The rule has to use **the same** $k$ as the observed word, so the low bits cannot simply be taken independent of it.

By BLOCKLAW the joint law is within $O(n^{-1/2})$ in total variation of the law of $(U,k)$ with $U$ a uniform binary tape, $k=Q_r(U)+B$ with $B$ an independent fair binomial of length $n-r$. At fixed proposed $k$ let $b=|k-n/2|$. The conditional probability mass $\Pr(B=k-Q_r(U)\mid U)$ is $\ll n^{-1/2}\exp(-c b^2/n)$ on $|Q_r(U)-r/2|\le b/2$ by the binomial mass bound. Else use the bound $\ll n^{-1/2}$ and (2) with $u=b/(2\sqrt r)$. Thus the total failure at this $k$ in the comparison experiment is
$$
   \ll n^{-1/2} e^{-c' b^2/n}
              \sqrt{(1+|q-k|+\log_2(1+|p|))/r}.
$$
Summing and including the total variation error gives $O(\sqrt{W/n})$, also after discarding $|k-n/2|>n/100$.

On success the two starts reach the same root in $n$ steps with the same grade. Their reversed parity words $w,w'$ agree for the first $n-r$ outward bits. The word $w'$ is strict since the final score $22n-35k$ exceeds $22r$ and earlier scores already agree. Moreover
$$
                \beta_{w'}=\beta_w-h,\qquad A_{w'}=A_w ,
$$
as follows by substituting $x'$ into the affine identity. Hence $w'$ is a legal word at $y-h$ with **the same trit endpoint** as $w$ at $y$. Indeed the affine identity with that endpoint guarantees legality at all intermediate steps by reading the maps back toward the root in the trits. This does not require $x'$ itself to be a trit integer.

All the matched prefixes have the same credit as their partners, so by DYADIC (4) the entire suffix measures correspond exactly. There is no repeated use of a partner since length, grade and intercept specify its word. This constructs a common submeasure missing at most $O(\sqrt{W/n})$ of the first mass. Reversing the argument at $y-h$ with $-h$ bounds the deficit on the other side. The estimates apply at trit roots by ordinary lift approximation. In detail the success test depends on the prefix bits only, since $x\bmod 2^r$ is the residue prescribed by its final $r$ bits. The cylinder probabilities vary continuously with the root by DYADIC §1. The word pairing remains valid in the trits by the intercept identity. This proves (1). Division by the masses, bounded above and below on units, gives the normalized version.

## 3. A matching lower estimate on the window

Let $n$ be large and $\sqrt n\le B\le n/100$ with $B$ integral. Write $m$ for additive Haar probability on $\mathbb Z_3$, and extend $\nu_y=0$ at nonunits. We claim
$$
 \frac{1}{B\,2^B}
 \sum_{\substack{q\ge1,\ |q-n/2|\le C B\\0\le p<2^B}}
    \int\|\nu_y-(\tau_{p3^q/2^n})_*\nu_{y-p3^q/2^n}\|\,dm(y)
         \asymp \sqrt{B/n}                                        \tag{3}
$$
for a sufficiently large fixed absolute $C$. The upper follows from (1). To see the mechanism in the lower bound, draw a uniform binary tape $x$ and an independent $p$ uniform in $[0,2^B)$. Fix any $d=0,1,\ldots,B-1$. For the starts $x,x+p3^d$ the first $B$ bits are independent uniform tapes. At that time the grade gap has magnitude at least $c_0\sqrt B$ with probability bounded below by an absolute constant, by the binomial limit or fourth moments.

Until a grade tie, at each mixed departure the gap moves in a fair direction, since unequal parity is predictable and each parity is marginally fair. Continue this walk with fresh signs if the observed mixed departures end. Conditional on the prefix at $B$, it thus suffices that a simple walk starting from the gap avoids zero in its first $n$ moves. The reflection estimate gives
$$
       \Pr\{\text{no grade tie from }B\text{ through }n\}
                                     \gg\sqrt{B/n}.                \tag{4}
$$
We require strictness of the **reverse** word of $x$ as well. The following refinement avoids conditioning the fresh walk on this additional event.

Let $L=\lceil A_0\log n\rceil$ with $A_0$ a large constant. In (4) one can require that the gap stays above $2L$ from $B$ through time $n-L$, by applying the reflection estimate with the barrier increased to $2L=o(\sqrt B)$. On the final $L$ steps the gap cannot reach zero. The last $L$ bits of $x$ are still fair on conditioning at $n-L$, so the probability of strictness through these $L$ reverse positions is bounded below by a positive constant. Indeed a fair score walk has positive drift and positive probability to stay strictly positive forever after an initial string of zeros. The probability of any later violation is $O(n^{-2})$ unconditionally by a binomial tail bound and choice of $A_0$. Thus (4) persists with strictness.

We can also require $|Q_n(x)-n/2|\le (C-1)B$. To prove this without a logarithmic loss, apply the block argument in the proof of (2) to the event in (4) without the strictness or extra barrier. Its probability up to a positive date $r$ is $\ll \sqrt{B/r}$ for $r\ge B$ since that event precludes counted merger by $r$ and $H\ll B$. Before $B$ the same upper bound is trivial. The block argument then bounds the contribution of $|Q_n(x)-n/2|>(C-1)B$ by $O(e^{-c(C-1)^2}\sqrt{B/n})$. Take $C$ large.

Discard the all-zero word of probability $2^{-n}$. On this event put $k=Q_n(x)$ and $q=k+d$. The resulting $q$ is in the sum (3). A prefix $w$ of grade $k$ given by the reversed first $n$ bits of $x$ cannot contribute to the first projection of the common part. Otherwise DYADIC §2 gives a partner $w'$ through depth $n$ with the same grade and $\beta_{w'}=\beta_w-p3^q/2^n$, since the minimal cut is at most $n$. In particular $x+p3^{q-k}$ must reach the same endpoint with the same grade as $x$ through time $n$. This follows by the forward parity bijection on the integral starts, using $d\ge0$. We excluded even a grade tie there.

Finally, integration of the unnormalized strict path measure over $y$ gives each strict word $w$ of length $n$ mass at least a positive constant times $2^{-n}$. By (4) of DYADIC its integrated mass is exactly
$$
              2^{-n}\int \|\nu_{a,D(w)}\|\,dm(a),
$$
since on the legal trit cylinder of Haar mass $3^{-k}$ the endpoint $a$ ranges uniformly. This is bounded below by the strict integral. The first projection deficit thus bounds the event used in (4) from below up to an absolute factor. At fixed $p$ there is no repetition of any pair $(w,q)$ when summing in $d$, because $d=q-k$. Summing the bound over these $B$ values proves (3).

## 4. Continuum many nonrational changes

Choose $n_i\to\infty$ sufficiently rapidly, put $q_i=\lfloor n_i/2\rfloor$,
$h_i=3^{q_i}/2^{n_i}$, and consider all sequences $\epsilon_i\in\{0,1\}$. Write
$$
             H_\infty=\sum_i\epsilon_i h_i\quad\text{in }\mathbb R,
       \qquad H_3=\sum_i\epsilon_i h_i\quad\text{in }\mathbb Z_3 .
$$
Given $\eta>0$, choose the sequence so that (1) gives a summable total cost below $\eta$. The triangle inequality applies to the partial sums since the estimate is uniform in the target. The translated measures converge in total variation and also weakly to $(\tau_{H_\infty})_*\nu_{y-H_3}$ by the trit continuity in DYADIC §1. Consequently
$$
    \sup_{y\ \mathrm{unit}}
     \|\nu_y-(\tau_{H_\infty})_*\nu_{y-H_3}\| <\eta .
$$
Take the $q_i$ strictly increasing and $h_i>2\sum_{j>i}h_j$. Different sequences then give different shifts at each place. Removing even all sequences with a rational coordinate leaves continuum many possibilities. Thus exact common mass can survive infinitely many coordinated changes at vanishing scales. This construction does not identify any two distinct ordinary integers with that property.

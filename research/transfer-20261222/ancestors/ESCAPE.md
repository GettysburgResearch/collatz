# A summable error bound at an escaping integer

**PROPOSED.** Work with $T(2a)=a,\ T(2a+1)=3a+2$ on positive integers.
An orbit either repeats or escapes to infinity. Two starts are in the same component if their forward orbits meet, allowing different clocks. A component escapes when any one of its starts escapes.

## 1. A test on ordinary integers

Fix a positive integer $m$. For each $n$ put $t=\lfloor n/20\rfloor$ and sample **one** uniform integer $v$ in $[2^n,2^{n+1})$. For each $J\ge1$ form
$$
      X_J=m+2^t3^J v.
$$
Call $J$ a loss if some $0<b<X_J$ reaches $T^t X_J$ in at most $2t$ steps. One can also allow **unlimited** incoming time, with the same conclusions.

**Dichotomy.** There is an absolute $\eta>0$ with the following properties.

* **Exactly one $m$ per escaping component** has the following behavior. The expected number of losses for $1\le J\le\eta n$ is bounded uniformly in $n$ by a constant depending on $m$. For any $b_n\to\infty$, with probability tending to one there are *no* losses for $b_n\le J\le\eta n$.
* **Every other $m$** has a loss for **every** $v$ once $J,n$ are sufficiently large, depending only on $m$. This includes every eventually periodic orbit.

In particular, showing for every fixed $m$ that at $J=\lfloor\eta n\rfloor$ the loss probability stays bounded away from zero on some subsequence would rule out escape. This leaves cycles as a separate problem. The clock $t$ here occupies only a fraction of the binary length, unlike the full bit horizon of [PR 255][P]. The assertion is a reduction. No estimate excluding the exceptional behavior is proved.

## 2. Corrected height and the distinguished start

On an escaping orbit define
$$
  D(a)=a\prod_{i\ge0:\ T^i a\ {\rm odd}}
                      \left(1+\frac1{3T^i a}\right).
$$
Then $a\le D(a)\ll a$. Here is the short argument from [PR 248, Gap §2][G]. For visits through $2^h$, run $h$ steps forward from each. All but $O(2^{Hh})$ have at most $q\le h\log_3 2-2$ odd steps, by the parity bijection and binomial bound with $H=h_2(\log_3 2)<1$. For these the destinations are at most $3^q+(3/2)^q\le2^{h-1}$ by placing all odd additions as late as possible. Destinations are distinct since the orbit escapes and the clock shift is fixed. Induction gives $O(2^{Hh})$ visits. Summing reciprocal states on dyadic shells proves the product assertion.

Write $Q_t(a)$ for the number of odd departures before date $t$. Cancellation gives
$$
             D(T^t a)=3^{Q_t(a)}2^{-t}D(a).
$$
Choose $m$ minimizing $(D(m),m)$ lexicographically on its escaping component. This exists since $D(a)\ge a$. For $T^l a=T^t m$, write
$$
 j(a)=Q_l(a)-Q_t(m),\qquad k(a)=l-t,\qquad
          D(a)/D(m)=2^{k(a)}3^{-j(a)}.                            \tag{1}
$$
The two differences depend only on $a,m$, by uniqueness of the powers in the last ratio. Every nonempty prefix of $m$ has multiplier $3^{Q_t(m)}2^{-t}>1$ by minimality and coprimality. In particular $T^t m>m$ for $t>0$.

## 3. One ternary random variable, all clocks

For a binary parity word $w$ use the affine formula of [Prefix §1](PREFIX.md),
$$
    F_w(z)=M_w(z+R_w),\qquad M_w=3^{q_w}2^{-|w|},
$$
with $q_w$ its count of ones. Order words by the pair $(M_w,R_w)$, lexicographically, larger first. Include the empty word $(1,0)$. At a ternary integer $y\in\mathbb Z_3$ a word $u$ is eligible if $F_u^{-1}(y)\in\mathbb Z_3$, one congruence class of $y$ modulo $3^{q_u}$. At a positive ordinary integer $y$ this means exactly that the word arrives from some positive integer.

Freeze the parity words $w_t$ of $m$ through all $t$. For $U$ uniform in $\mathbb Z_3$ (independent uniform trits), put $z=m+3^J U$. Let $E_J(m)$ be the probability that for some $t\ge0$ and some finite word $u$, $u$ is eligible at $F_{w_t}(z)$ and outranks $w_t$. There is no restriction on either clock. We use the **same** $U$ throughout.

If $m$ is distinguished as in §2, then
$$
 \boxed{\displaystyle
    E_J(m)\ \le\ \sum_{a:\ j(a)=J}\big(D(m)/D(a)\big)^2,\qquad
    \sum_{J\ge1} E_J(m)^s <\infty\quad(s>1/2).}                    \tag{2}
$$
If $m$ is any other positive integer, $E_J(m)=1$ for all large $J$.

**Proof.** For distinguished $m$ no rival outranks $w_t$ at the true endpoint $y=T^t m$. Indeed such a rival would give either smaller $D$ by (1), or equal $D$ with smaller start by the offset comparison. Since
$$
                 F_{w_t}(z)=y+3^{Q_t(m)+J}2^{-t}U,
$$
a rival must therefore contain *more* than $Q_t(m)+J$ ones. Read it backwards up to and including the $(Q_t(m)+J)$-th one. This suffix of length $l$ is eligible at the true $y$, coming from a positive integer $a$ with $j(a)=J$. At the displaced endpoint the inverse suffix lands on
$$
                         a+2^{k(a)}U .
$$
The remaining inverse steps must give a word of multiplier strictly above $B=D(a)/D(m)\ge1$ since the full counts differ. For fixed $a$, both this threshold and the ternary point above are the **same for every possible meeting time**. Moreover the point is uniform, including when $k(a)$ is negative.

Stop this backward reading the first time the multiplier of the remaining part read so far exceeds $B$. The stopping words, in reading order, form a prefix-free set. For length $d$ and odd count $s'$ eligibility of the corresponding inverse segment costs $3^{-s'}$. But
$$
             3^{-s'}=(2^d/3^{s'})^2\,\frac{3^{s'}}{4^d}
                     < B^{-2}\frac{3^{s'}}{4^d}.
$$
The final factor is the probability of that word on a Bernoulli tape with odd probability $3/4$. Prefix-freeness bounds its sum by one. Union over $a$ gives the first inequality of (2). For $1/2<s\le1$, subadditivity and disjointness of the classes $j(a)=J$ give the second by comparison to $\sum_{a\ge1}a^{-2s}$. Larger $s$ follow immediately. In particular almost surely all sufficiently large $J$ work simultaneously for all clocks.

For a different start on an escaping component, the distinguished start gives a fixed rival outranking the template at some finite meeting, and its eligibility persists for all large $J$. On an eventually periodic orbit the multiplier of a period is strictly less than one by the positive additive term. Some finite prefix thus loses to the empty word for all $J$.

## 4. Returning to ordinary integers

For any other $m$ the fixed rival from §3 supplies a smaller integer arrival on every large lift. Indeed at the fixed target date $d$ the competing start is affine in $X_J$ with slope below one, or slope one and negative shift. It is integral by the congruence for large $J$ and the matching binary prefix for $t\ge d$. Follow the common tail to time $t$. The incoming length is $t+O_m(1)$, eventually at most $2t$.

For the distinguished $m$ let $r=\lfloor n/4\rfloor$. By [Prefix §§1–3](PREFIX.md), truncation to incoming lengths below $t+r$ costs probability $O(2^{-c n})$ for an absolute $c>0$, **uniformly in $1\le J\le\eta n$** for small enough absolute $\eta$. To see the cost of the progression restriction, first run the bound there over the full octaves of upper inputs $v'=3^J v$. These are contained in at most two octaves with free bit counts $N=n+\lfloor J\log_2 3\rfloor$ and $N+1$. For $n$ large the fixed lower residue is $m<2^t$, and $t\le N/20$. The discarded proportion in the full octaves is exponentially small in $n$ since $r=\lfloor n/4\rfloor$. Restriction to the progression costs at most $O(3^J)$, absorbed by choosing $\eta$ small. For instance $\eta=10^{-5}$ suffices from the three costs there, up to polynomial factors,
$$
     2^{-(1-H)r},\qquad 2^{H(N+t)-N},\qquad \exp(-0.005 N),
$$
using the binomial Hoeffding bound for the last cost. For the deadline $2t$, no long-clock estimate is needed.

Every truncated loss gives a word outranking $w_t$, with eligibility determined by $X_J\bmod3^r$, by Prefix §1. In that finite trit test replacing $2^t v$ with uniform $U$ changes probabilities by at most $3^r 2^{-n}$, by counting representatives of each class. Thus
$$
        \Pr(J\text{ is a loss})\le E_J(m)+O(2^{-c' n})
$$
uniformly in the stated range for some absolute $c'>0$. Summing and using (2) gives both conclusions of §1.

The difficulty left by this calculation is to prevent a specific integer from retaining least-ancestor status in these shrinking congruence classes. An average over all lower words would not provide such a bound.

[P]: https://github.com/GettysburgResearch/collatz/blob/a3037ee6e0c3def931750c3c48f15d6b049638d4/research/ancestor-jumps-20261222/README.md
[G]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/signed/GAP.md

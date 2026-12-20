# A sharp lower bound for growth with no earlier arrival

**PROPOSED.** This develops [the critical record argument](../growth/CRITICAL_RECORDS.md) with a constant initial reserve, a two-sided ballot estimate and a coarser residue class for the terminal comparison. It uses the [endpoint ordering in Records](../growth/RECORDS.md). The proof below is self-contained except for the elementary ballot estimates recalled from [CRITICAL §5](CRITICAL.md), and a fixed logarithm bound in the ordinary corollary. In the main word estimate no ternary digits of the input need to be independent of its binary digits.

## 1. Result and definitions

Let $T(x)=(3^e x+e)/2$ with $e=x\bmod2$. Put
$$
 \lambda=\log_2 3,\qquad p=1/\lambda,\qquad
 \rho=(1-p)/p<1,\qquad h=h_2(p).
$$
For a departure word $w$ of length $l$ with $q=q(w)$ ones at positions $0\le i_1<\cdots<i_q<l$, define
$$
 D(w)=\sum_{a=1}^q 2^{i_a}3^{q-a},\quad R(w)=3^{-q}D(w),\quad
 S(w)=\lambda q-l,\quad
 C(w)=\{y\in\mathbb Z_3:2^l y\equiv D(w)\pmod{3^q}\}.
$$
Thus $T^l(x)=2^{S(w)}(x+R(w))$ for a start with those departures. Any actual endpoint belongs to $C(w)$. For words $u,v$,
$$
 D(uv)=3^{q(v)}D(u)+2^{|u|}D(v),\qquad
 R(uv)=R(u)+2^{-S(u)}R(v). \tag{1}
$$
A word is eligible at $y$ if $y\in C(w)$. Prefer higher $S$, then higher $D$. A tie in $S$ requires equal counts and lengths by irrationality. At fixed length and count, $D$ distinguishes all words. At the first differing position the difference of the two sums has exactly that binary valuation. The empty word is allowed with $S=0$.

Call a length-$n$ word **universally preferred through n** if it wins against every word of length at most $n$ at **each** endpoint of its own cylinder. Call it **positive** if every nonempty prefix has strictly positive $S$. Every universally preferred word is positive. Otherwise dropping a prefix of negative score gives a better eligible suffix at the same endpoint. Every prefix of a universally preferred word is universally preferred through its own length. Indeed a better history at any eligible prefix endpoint would remain a better history after appending the common remaining suffix. Eligibility follows by (1), or by applying the suffix affine map to the chosen trit endpoint. A score tie preserves the comparison of intercepts.

**Theorem.** For some absolute $H,c>0$ and all sufficiently large $n$,
$$
 \mu_p\{w:\ |w|=n,\ w\text{ universally preferred through }n,\
                         S(w)\le H\}\ge c n^{-3/2}, \tag{2}
$$
where $\mu_p$ gives independent bits probability $p$ of one. In particular the number of universally preferred words is
$$
                  \asymp 2^{hn}n^{-3/2}.
$$
This is also the order of the total number of positive words.

**Ordinary corollary.** There is a fixed $r$ such that at least $c'2^{hn}n^{-3/2}$ distinct $2^{n-r}\le x<2^n$ satisfy
$$
 \begin{split}
 T^i(x)&>x &&(1\le i\le n),\\
 T^j(m)&\ne T^i(x) &&(0<m<x,\ 0\le j\le i\le n).
 \end{split} \tag{3}
$$
This covers every smaller positive source arriving at or before the distinguished path. The set is of positive relative size among starts below $2^n$ surviving through time $n$. It need not be of positive relative size in the very top octave alone. Later arrival of the competing source is a separate problem.

## 2. Ballot bounds and an additive budget

We use [CRITICAL (5)](CRITICAL.md), multiplied in height by the constant $\lambda$. In particular the probability of a positive path of length $l$ with score in $[a,a+1]$ is at most
$$
                     C(1+a)(1+l)^{-3/2}\quad(a\ge0). \tag{4}
$$
Allowing initial height $b\ge0$ multiplies this bound by $1+b$, with the terminal interval referring to the height including $b$. Intervals of any fixed bounded length only change constants. The probability that a length-$n$ word $a$ is positive with $q(a)=\lceil pn\rceil$ is at least $c(1+n)^{-3/2}$.

Moreover there is a fixed $B$ such that the last lower bound still holds with another positive constant if we impose $R(a)\le B$. Indeed $R(a)$ is the sum at one positions $j$ of $2^{-S(a_{<j})}/3$, where $a_{<j}$ is the length-$j$ prefix. For such a positive bridge, at a cut $j$ with height in $[b,b+1)$, the prefix and suffix probabilities together are bounded by
$$
 C(1+b)^2(1+j)^{-3/2}(1+n-j)^{-3/2}.
$$
This follows by conditioning on the prefix and using the terminal height bound $S(a)\le\lambda$. Sum against $2^{-b}$ over nonnegative integer $b$ and then over $j$. Splitting $j$ at $n/2$ proves
$$
 \mathbb E_p[R(a)\,\mathbf 1_{\text{positive bridge}}]\ll (1+n)^{-3/2}.
$$
Markov now gives the required $B$.

## 3. Preserve the score against short competitors even on a coarser cylinder

Fix a large constant integer $k$ to be chosen and form $w=1^k a$ from §2. Put
$$
 L=n+k,\quad q_*=k+\lceil pn\rceil,\quad
 H_0=(\lambda-1)k,\quad r_*=\lfloor pk\rfloor .
$$
These words have total probability at least $c p^k(1+n)^{-3/2}$, common score $S_*\in(H_0,H_0+\lambda)$ and $R(w)\le1+B$ by (1). Enlarge the endpoint cylinder of $w$ to
$$
 \widetilde C(w)=\{y: 2^L y\equiv D(w)\pmod{3^{q_*-r_*}}\}.
$$
Remove $w$ if any word $v$ of length at most $n$ with score at least $S_*$ has $C(v)$ intersecting $\widetilde C(w)$. In case of removal, choose a witness of maximal score over this finite range. Such a witness is positive, since dropping any negative prefix would preserve eligibility at the intersection point and improve the score.

Write $|v|=L-d$, so $d\ge k$, and split $w=zu$, $|z|=d$. Put $b=q(v)$ and $q_u=q(u)$. At any intersection point the eligibility conditions imply
$$
 3^{q_u}D(z)+2^dD(u)\equiv 2^dD(v)
                    \pmod{3^{\min(b,q_*-r_*)}}. \tag{5}
$$
For fixed $z,v,d$, $q_u=q_*-q(z)$ is already determined. Distinct possible $R(u)$ are therefore spaced by at least $2^{S(z)}$. Indeed
$$
 b-q_u=\frac{S(z)+S(v)-S_*}{\lambda}\ \ge\ S(z)/\lambda,
 \qquad
 q(z)-r_*\ge q(z)-pd=S(z)/\lambda .
$$
This is precisely the point of choosing the coarsening at depth $r_*$ and requiring $d\ge k$. Since $0\le R(u)\le (1+B)2^{S(z)}$ by (1), only $O(1+B)$ choices of $u$ are possible.

For each such choice,
$$
 \mu_p(u)=\mu_p(v)\rho^{(S(z)+S(v)-S_*)/\lambda}.
$$
Sum first over $z=1^k z'$ with $z'$ positive, then over positive $v$ of length $L-d$ with $S(v)\ge S_*$. By (4), summing endpoint heights in unit bands with the displayed geometric factors gives
$$
 \begin{aligned}
 \sum_z \mu_p(z)\rho^{S(z)/\lambda}
   &\ll p^k\rho^{(1-p)k}(1+d-k)^{-3/2},\\
 \sum_v \mu_p(v)\rho^{(S(v)-S_*)/\lambda}
   &\ll (1+k)(1+L-d)^{-3/2}.
 \end{aligned}
$$
The bounds include the empty prefix or suffix where applicable. Their convolution over $k\le d\le L$ bounds all removed probability by
$$
 C'(1+B)(1+k)\rho^{(1-p)k} p^k (1+n)^{-3/2},
$$
with $C'$ independent of $k,n$. Choose $k$ once so this is below half the initial mass. A positive constant times $(1+n)^{-3/2}$ remains.

## 4. Transfer to a universal winner

For each retained $w$ choose the preferred word $v$ among **all** words of length at most $L$ whose cylinders intersect $\widetilde C(w)$. We have $n<|v|\le L$ by §3 and $S(v)\ge S_*$ since $w$ was available. Thus
$$
 q(v)\ge q_*-p(L-|v|)\ge q_*-r_* .
$$
In the last step use integrality and $L-|v|\le k$. Nestedness of trit cylinders gives $C(v)\subseteq\widetilde C(w)$. Every word eligible anywhere on $C(v)$ was included in the comparison, so $v$ is universally preferred through its length.

Fix $v$ of length $l$. All $w$ charging it have the same coarse cylinder, length and count, and $0\le R(w)\le1+B$. Their distinct $R(w)$ differ by multiples of $3^{-r_*}$ by the coarse congruence. There are at most $1+(1+B)3^{r_*}$ such $w$, a constant. Their respective weights satisfy
$$
 \mu_p(w)/\mu_p(v)
       =(1-p)^{L-l}\rho^{q(v)-q_*}\le\rho^{-r_*}.
$$
Furthermore the ratio decreases geometrically as $S(v)$ rises, since $L-l\le k$ and $q(v)-q_*=(S(v)-S_*)/\lambda-p(L-l)$. Equation (4) summed over $n<l\le n+k$ now bounds the charged mass with $S(v)>J$ by
$$
 C_k(1+n)^{-3/2}\sum_{a\ge\lfloor J\rfloor}(1+a)\rho^{a/\lambda}.
$$
Choose a fixed $J$ large enough to lose at most half the remaining mass. At some $l\in(n,n+k]$ universally preferred words of score at most $J$ have $\mu_p$-mass at least $c_k(1+n)^{-3/2}$. Their length-$n$ prefixes inherit universal preference and have score at most $J+k$. Projection of a probability event cannot reduce its mass. This proves (2).

Each word of length $n$ has probability $2^{-hn}\rho^{-S/\lambda}$. This gives the claimed lower count. Summing (4) against $\rho^{S/\lambda}$ gives the matching upper bound for all positive words.

## 5. Ordinary inputs

Each parity word fixes a unique ordinary representative in $[0,2^n)$ by the odd slope after clearing denominators. We can ensure $x\ge2^{n-r}$ at constant cost. Indeed if the last $r$ input digits, read from low to high, all vanish, the first $n-r$ departure bits must form a positive prefix of final score at most $H+r$. Under $\mu_p$ that event costs at most $C(1+H+r)^2(1+n-r)^{-3/2}$ by (4). Each specified further input digit requires one specified further parity, with conditional probability at most $p$. Choose fixed $r$ so multiplying the bound by $p^r$ loses less than half the mass of (2) for all large $n$.

Now take such a representative $x$. Positivity implies strict growth. Every prefix has the universal property, so a smaller $m$ reaching its endpoint by an earlier or equal date would have to have strictly lower score. At equal score the counts and clocks match and the smaller launch would require a strictly higher intercept. With lower score, the multiplier ratio to that of $x$ is at most $1-c n^{-C_1}$ by the [fixed logarithm estimate used in CRITICAL §2](CRITICAL.md). The competitor's additive term is less than $(3/2)^n=o(x n^{-C_1})$. It cannot compensate for the multiplier deficit. This proves (3).

For the upper count among all starts below $2^n$, starts below $2^{0.9n}$ cost at most $2^{0.9n}$. Above that cutoff the same additive estimate forces every surviving prefix to have positive score, so the previous counting upper bound applies.

## 6. Independent ternary endpoint variant

In the [model of Records](../growth/RECORDS.md), with a Haar ternary launch independent of the parity word, (2) remains true upon replacing universal preference through $n$ by preference against **all finite lengths at the sampled endpoint**. This does not strengthen the trit quantifier. The endpoint may no longer be prescribed.

At any Haar endpoint $y$, a length-$l$ eligible word has joint density
$$
 f(w)=3^{q(w)}\mu_p(w)=\Gamma^l B_0^{S(w)},\qquad
 \Gamma=2^{1-h}>1,\quad B_0=(3/\rho)^{1/\lambda}>1.
$$
For almost every endpoint a preferred finite word exists. The Haar mass of admitting a length-$l$ word with nonnegative score is at most $2^{hl}3^{-pl}=\Gamma^{-l}$ by the binomial upper bound, which is summable. Only such words can beat the empty history.

At each endpoint charge the universally preferred length-$n$ word of score at most $H$ from (2), if present, to the global winner there. There is at most one such source word. Its winner $v$ has $l\ge n$, $S(v)\ge S(w)$ and is positive. The density ratio is at most
$$
 \Gamma^{n-l} B_0^{H-S(v)}.
$$
Upon integration, (4) bounds the charge to $l\ge n+K$ or $S(v)\ge K$ by
$$
 O_H\left((1+n)^{-3/2}
   \sum_{\substack{j,a\ge0\\j\ge K\ \mathrm{or}\ a\ge K-1}}
                  \Gamma^{-j}(1+a) B_0^{-a}\right).
$$
Choose $K$ sufficiently large and retain a fixed positive proportion from (2). For some $l\in[n,n+K]$ the global winners of score at most $K$ thus have probability $\gg n^{-3/2}$. Their length-$n$ prefixes are global winners at their own sampled endpoints, with score at most $2K$, by common suffix extension. This proves the variant. Arbitrary longer histories at a sampled endpoint do not amount to an answer for fixed ordinary starting and ending integers.

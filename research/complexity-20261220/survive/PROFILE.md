# The leading factor as a function of the fractional part

**PROPOSED.** This strengthens the bounded-factor statement of [Survival](SURVIVAL.md). It uses that note and the alignment and soundness calculations of [Ancestors](ANCESTORS.md). Section 6 includes an alternative derivation of the bit-horizon lower bound from the same ingredients. The bounded cut argument builds on [PR 252, first note §4](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/Collatz-Mixing-After-Survival.md).

## 1. Statement

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$, $p=\log_3 2$, $H=h_2(p)$, $\rho=(1-p)/p$. Here it is convenient to give scores in **units of one odd departure**, so
$$
       \sigma(w)=q(w)-p|w|=S(w)/\log_2 3.
$$
There are right-continuous functions $F_G,F_A$ on $[0,1)$, bounded above and away from zero under the stated inputs, such that for $E=G,A$ and the same range of $k$ as in Survival (1),
$$
 |E(t;t-k)|=2^{Ht-k}t^{-3/2}\left(F_E(\{pt\})+o(1)\right).         \tag{1}
$$
The fractional part is taken at the **full** horizon $t$. For $G$ the $o(1)$ here is $O(t^{-1/2})$. In both cases $\rho^x F_E(x)$ is nonincreasing on $[0,1)$. For $G$ this weighted function has a dense set of jumps. No such discontinuity claim for $A$ is needed.

For example the ratio at $t=n+k$ to the count through $n$ below the same $2^n$ is
$$
      2^{-(1-H)k}\left(\frac n{n+k}\right)^{3/2}
           \frac{F_E(\{p(n+k)\})}{F_E(\{pn\})}(1+o(1)).
$$
It suffices to prove (1) for $k=0$ and use Survival. We give formulae for both functions. The approximation for $A$ involves a limit in an auxiliary window size, with no numerical rate claimed.

## 2. A local ballot estimate at bounded heights

Let $P_i^\pm(a)$ be the Bernoulli-$p$ probability of count $a$ with all nonempty prefix scores strictly positive for $+$, strictly negative for $-$. Both have the empty mass $P_0^\pm(0)=1$. Put
$$
  U^\pm(h)=\sum_{i\ge0}\sum_{\pm(a-pi)<h}P_i^\pm(a),
                \qquad \kappa=(2\pi p(1-p))^{-1/2}.
$$
These increasing functions vanish on $h\le0$ and are left-continuous. Indeed by Survival (4), also applied to the negated walk, the row at $h>0$ is $O((1+h)^2(1+i)^{-3/2})$.

For $s=q-pn>0$ we have
$$
         n^{3/2}P_n^+(q)
          =\kappa U^+(s)+O((1+s)^4 n^{-1/2}).                   \tag{2}
$$
The negative version uses $-s$ and $U^-$. To prove this use the formal generating functions $P^\pm(z,y)$ of these arrays, where $z$ marks time and $y$ count. The unique minimum partial score splits any word into a reversed negative prefix and a positive suffix, with either side possibly empty. Uniqueness follows from irrationality of $p$. Thus
$$
        P^-(z,y)P^+(z,y)=\frac1{1-z(1-p+py)}.
$$
In the formal logarithms of the two factors only strictly negative and strictly positive score monomials occur respectively. Extract the positive part of the logarithm on the right, apply $z\partial_z$, and multiply by $P^+$. With $B_j(b)=\Pr(\operatorname{Bin}(j,p)=b)$ this gives
$$
      nP_n^+(q)=\sum_{0\le i<n}\sum_{a-pi<s}P_i^+(a) B_{n-i}(q-a).
$$
For $i\le n/2$ replace $\sqrt n B_{n-i}(q-a)$ by $\kappa$ with error $O((i+(1+s)^2)/n)$ on the contributing terms. This follows by Stirling for deviations up to $\sqrt{n-i}$ and the maximal atom bound thereafter. For $i>n/2$ use $O(\sqrt{n/(n-i)})$. Summing with the row bound and adding the missing tail of $U^+$ proves (2).

For a walk starting at $h>0$, count $q$ and final height $y=h+q-pn>0$, let $P_n(h,q)$ require strict positivity through all $n$ steps and the specified count. Uniformly for $h,y$ bounded above,
$$
            n^{3/2}P_n(h,q)
                =\kappa U^-(h)U^+(y)+O(n^{-1/2}).               \tag{3}
$$
Indeed split again at the minimum, now requiring the reversed prefix loss $d=pi-a<h$. For minimum time $i\le n/2$ use (2) on the positive suffix. The resulting main term divided by $\kappa$ is
$$
                \sum_{i,a:\ d<h} P_i^-(a)U^+(y-h+d),
$$
now extended over all $i$. For the later minima apply the negative version of (2) to the prefix instead, with suffix length $j$ and gain $e=b-pj$. This gives the additional main term
$$
              \sum_{j,b:\ e<y} P_j^+(b)U^-(h-y+e).
$$
A nonempty negative or positive side must have strictly positive loss or gain respectively, handled by $U^\pm(0)=0$. The two main terms together count the product $U^-(h)U^+(y)$ except the pairs with $e=y-h+d$. These require $i+j=n$ by irrationality and contribute $O(n^{-3/2})$ by the row bounds. Extending the two short sides to infinity, replacing longer segment lengths $n-i,n-j$ by $n$ in the normalization, and summing the errors of (2) cost $O(n^{-1/2})$ by the same row bounds. This proves (3).

## 3. The plain growth factor

With $x=\{pt\}$, possible positive scores are $s=r-x$, $r=1,2,\ldots$. Multiply (2) by the counting weight $2^{Ht}\rho^s$ from Survival and sum. Small launches are exponentially negligible. This proves (1) for
$$
                   F_G(x)=\kappa\sum_{r\ge1}\rho^{r-x}U^+(r-x). \tag{4}
$$
The polynomial error in (2) is summable with this weight. The series is uniformly convergent. Its weighted version $\rho^x F_G(x)$ is nonincreasing and right-continuous.

For evaluation, let $N_i$ count the positive words of length $i$, including $N_0=1$. Then
$$
       F_G(x)=\frac{\kappa}{1-\rho}
             \sum_{i\ge0}2^{-Hi}N_i\,\rho^{1-\{x-pi\}}.
$$
Indeed interchange sums in (4). A term $P_i^+(a)$ first contributes at $r=1+\lfloor x+a-pi\rfloor$, and $\sum_a P_i^+(a)\rho^{a-pi}=2^{-Hi}N_i$. The tail past $I$ is $O(I^{-1/2})$ by Survival §2. In particular at $\{pi\}$ for $i\ge1$ the downward jump of $F_G$ itself is exactly $\kappa 2^{-Hi}N_i$. All other summands are continuous there by irrationality, and the all-ones word makes $N_i>0$.

## 4. Fixed windows for the two ends of a least-ancestor word

For a fixed integer $L\ge1$ take positive words of length $t>2L$. Keep the word if it passes the following two tests.

* **Initial test.** Exclude a smaller positive launch meeting $x$ with **both** clocks at most $L$, including clock zero. For sufficiently large $x$ this is a fixed function of the first $L$ letters and $x\bmod3^L$. For a prefix $a$ of the first arm and each candidate word $v$ of length at most $L$, test integrality of
  $$
           m=2^{S(a)-S(v)}(x+R(a))-R(v)
  $$
  by the endpoint congruence modulo $3^{q(v)}$. This uses the given trits. The comparison $0<m<x$ uses only the fixed slope and the fixed additive term for large $x$. Use this limiting test for all words.
* **Terminal test.** Write $b$ for the last $L$ letters. Enumerate positive words $v$ of length at most $L$ with $q(v)\le q(b)$. Call $v$ eligible when $2^{|v|}Y\equiv D(v)\pmod {3^{q(v)}}$ at $Y=T^t x$. This is known from $b$. Require $\sigma(w)>\sigma(v)$ for all such eligible words. Scores cannot tie at these unequal lengths. A detected larger score gives a positive smaller ordinary inverse for $x\ge2^{0.8t}$, by the same separation as in Ancestors §5.

Denote the resulting population by $P_{L,t}$. We claim
$$
            \lim_{L\to\infty}\limsup_{t\to\infty}
                   \frac{|P_{L,t}\triangle A_t|}{M_t}=0.          \tag{5}
$$
The soundness direction holds up to small launches. For completeness the following estimates bound the omitted cases. Constants chosen for one error tolerance remain fixed as $t$ grows.

**Restrict the terminal data.** We may impose $\sigma(w)\le H_0$, $R(w)\le R_0$ with arbitrarily small loss in units of $M_t$, choosing these constants successively. For the score use the weighted ballot bound. For the intercept, the probability of positivity, the bounded ending, and height in $[a,a+1)$ at date $i$ is
$$
 O_{H_0}\big((1+a)^2(1+i)^{-3/2}(1+t-i)^{-3/2}\big)
$$
by Survival (4) on both sides, with heights rescaled by the constant $\lambda$. Sum against $3^{-a}$ and apply Markov to $R(w)$. Each fixed endpoint now permits only $O_{H_0,R_0}(1)$ launches.

**Restrict the competitor lengths.** Use the last smaller entrance argument of Ancestors §1 with fixed deadline $t+B$, using Survival (7) for the half-height estimate. With the improved endpoint multiplicity, the missed cost is $O_{H_0,R_0}((1+B)2^{-(1-H)B}M_t)$. Choose $B$ large. Remove small competitors as there and use the positive witness $v$ of Ancestors §2 satisfying its (1).

At $l=|v|\le t$ write $w=zu$, $|u|=l$, and $g=q(v)-q(u)\ge\sigma(z)$. At fixed $q(w),z,v$, at most $1+R_0$ choices of $u$ are possible. Indeed $q(v)\le q(w)$, so $2^tY\equiv D(w)\pmod {3^{q(v)}}$. Using $D(w)=3^{q(u)}D(z)+2^{|z|}D(u)$ and eligibility of $v$, all possible $D(u)$ are congruent modulo $3^{q(v)}$. Thus distinct $R(u)$ differ by at least $3^g$, whereas $R(u)\le 3^{\sigma(z)} R_0$. The numerator at fixed count distinguishes words by the parity bijection.

Under $\Pr_p$ the mass of $w$ equals $\Pr_p(z)\Pr_p(v)\rho^g$. Multiplying by its counting weight leaves $2^{Ht}\rho^{\sigma(z)+\sigma(v)}$ times those two probabilities. There are boundedly many $q(w)$. Sum over positive $z,v$ using the weighted ballot estimate. The charge for each $l$ is
$$
      O_{H_0,R_0}\big(2^{Ht}(1+t-l)^{-3/2}(1+l)^{-3/2}\big).
$$
Thus $D_0\le l\le t-D_0$ costs $O_{H_0,R_0}(M_t/\sqrt{D_0})$. Choose $D_0$ large. For $l<D_0$ the terminal test covers the witness once $q(b)\ge D_0$. For $L\ge D_0$ this failure costs $O_{H_0}((1+L)e^{-cL}M_t)$ for all sufficiently large $L,t$ in that order. Indeed under $\Pr_p$ the suffix failure is exponentially unlikely and at fixed total count the prefix must reach a specified height $O_{H_0}(1+L)$ while staying positive.

**Bound the two clocks at the first meeting.** For $t-D_0<l\le t+B$ we may further bound $R(v)$ by a large fixed constant. Its score is bounded by (1) of Ancestors and the length restrictions. Use the same intercept tail at length $l$, observing that a parity word there selects at most $2^{D_0}$ launches below $2^t$. Charge through the bounded endpoint multiplicity and the fixed number of lengths.

In the aligned relation of Ancestors §§2–4 the initial exponent $g$ and translation $c$ now have a fixed finite list of possibilities. For each candidate, a first fusion at aligned time $j$ on the retained paths forces a bad event measurable through that date with independent-letter probability $O(e^{-c_1 j^{1/4}})$ for large $j$. Here is the detail.

* If at least $j^{1/4}$ jumps have occurred and $K_j=0$, use Ancestors (3). Also discard input prefix score deviations above $j^{2/3}$ and a run of $j^{2/3}$ agreements at nonzero exponent. The former uses Hoeffding. For the latter the run predictor of Ancestors §4 forces the first $j^{2/3}-O(\log j)$ letters of that run up to rounding, and one sums over its start.
* Before fusion, at exponent zero the nonzero integer translation has log magnitude $O(j^{2/3})$ by the prefix formula of Ancestors §4, since the original intercepts are bounded and only bounded prefixes have been removed. Hence each such visit also lasts $O(j^{2/3})$. With fewer than $j^{1/4}$ jumps these durations cannot cover $j$ dates for large $j$.

For $j\le t/2$ the probability cost can be multiplied by $O((1+j)t^{-3/2})$ by the ballot estimate on the remaining dates of the first arm, since its current height is $O(1+j)$ and its terminal height is bounded. For larger $j$ use the bad-event bound alone. Thus first fusions past $L-\max(B,D_0)$ have vanishing relative cost in the ordered limits. All earlier fusions give actual meetings covered by the initial test. This proves (5).

## 5. The ancestor factor

For a fresh Bernoulli-$p$ word $a$ of length $L$ and an independent uniform residue modulo $3^L$, put
$$
 c_L=\mathbb E\left[\mathbf1_{\{a\text{ positive and initial test passes}\}}
                                   U^-(\sigma(a))\right].
$$
For a separate such word $b$, let $D_b$ be the maximum of the scores $\sigma$ of all its suffixes, including the empty suffix, and the scores of the eligible words in the terminal test. Put
$$
 \phi_L(s)=\mathbb E\left[\mathbf1_{\{s>D_b\}} U^+(s-\sigma(b))\right],
 \qquad F_{A,L}(x)=\kappa c_L\sum_{r\ge1}\rho^{r-x}\phi_L(r-x).
$$
For fixed $L$,
$$
            |P_{L,t}|=2^{Ht}t^{-3/2}\big(F_{A,L}(\{pt\})+o(1)\big).       \tag{6}
$$
Indeed replace the trits by independent uniforms using Survival (6) on positive words with the two end blocks and total count retained. Uniformly over bounded total scores $s=q-pt$, positivity of the final segment and the terminal test impose exactly $s>D_b$, including its starting height. The middle $t-2L$ letters then have prescribed count and run from height $\sigma(a)>0$ to $s-\sigma(b)>0$. Apply (3), multiply by the two end probabilities and the counting weight, and sum. The omitted large scores cost arbitrarily little uniformly by the weighted ballot bound. For fixed $L$ the series tail is uniformly small as well by the polynomial bound on $U^+$.

Each $\rho^x F_{A,L}(x)$ is right-continuous and nonincreasing by construction. By (5)–(6) the $F_{A,L}$ are uniformly Cauchy. Indeed the sup norm of the difference of two such right-continuous functions equals the limsup of its absolute value along $\{pt\}$, by density in every tail of this sequence. Their uniform limit $F_A$ proves (1) and inherits the asserted regularity. Its positive lower bound uses $|A_t|\gg M_t$ from §6 and the same density argument. This limit addresses finite surviving populations. The fate of any fixed launch is outside its scope.

## 6. Recovering the bit-horizon lower bound within this argument

Here is a shorter way to supply $|A_n|\gg M_n$ using the fixed-window approximation, so the earlier proposed lower bound in [Tail §4](../growth/TAIL.md) can be bypassed. The forced initial ones and the passage from finite to unlimited clocks follow [PR 252, Sandwich](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/SANDWICH.md). The point is to handle the binary size restriction **after** excluding the short competitors. For clarity this argument uses only Survival §§2–4, Ancestors §§1–4 and §4 above, none of which needs a lower bound on $A$.

Fix a positive integer $r$ and put $t=n+r$. Take
$$
 \mathcal W=\{w=1^r b: |b|=n,\ b\text{ positive},\
                                      q(b)=\lceil pn\rceil\}.
$$
Then $|\mathcal W|\ge c M_n$ for some absolute $c>0$ by rotation. First allow every ordinary launch below $2^t$. Denote by $\mathcal W_0$ the words with **no smaller positive launch reaching $T^t x$ through time $n$**. We show $|\mathcal W_0|\ge cM_n/2$ for sufficiently large fixed $r$ and then all sufficiently large $n$.

Discard $R(b)>R_0$ at cost at most $cM_n/8$ by the intercept tail of §4 with an absolute $R_0$. Thus $R(w)\le 1+R_0$ since $R(1^r)=1-(2/3)^r$. Small launches or witnesses below $2^{0.8t}$ cost $o(M_n)$ for fixed $r$ by the endpoint multiplicity. For a lost word take a minimal smaller launch through $n$ and its first arrival, trimming as in Ancestors §2. This still leaves length $l\le n$, a positive word $v$ with $q(v)\le q(w)$ and $\sigma(v)\ge\sigma(w)\ge (1-p)r$.

Repeat the fixed-$z,v$ bound of §4 with $w=zu$, $|u|=l$. The count $q(w)$ is fixed and $z=1^r z_0$ with $z_0$ positive or empty. There are at most $2+R_0$ choices for $u$. The weight on $z$ now has the exact cancellation
$$
              2^{Hr}p^r\rho^{(1-p)r}=1.
$$
The weight on $v$, by summing Survival (4) only at scores at least $(1-p)r$, contributes at most $C(1+r)\rho^{(1-p)r}(1+l)^{-3/2}$. Thus the full charge over all $l$ is at most
$$
 C_{R_0}2^{Hn}(1+r)\rho^{(1-p)r}
     \sum_{l=0}^n(1+n-l)^{-3/2}(1+l)^{-3/2}
                 \ll_{R_0}(1+r)\rho^{(1-p)r} M_n.
$$
Taking $r$ large proves the lower bound claimed for $\mathcal W_0$.

For this fixed $r$,
$$
          \#\{w\in\mathcal W_0:x<2^n\}
                     =2^{-r}|\mathcal W_0|+o_r(M_n).             \tag{7}
$$
Here are the changes to (5). Test only those initial meetings in which the clock on $x$ exceeds the competitor clock by at least $r$. A detection extends to a competitor by date $t-r$. The fixed terminal test remains sound once $L\le t-r$. In bounding missed comparisons one starts with the deadline $t-r$ and needs no estimate on later arrivals. Every aligned first fusion used there has the required clock difference $t-l\ge r$. Thus all omission estimates still apply, including after restriction to $\mathcal W$, since at fixed $r$, $M_t\asymp_r M_n$. For fixed $L,r$ the two tests use the same bounded end data, count and trits as before. Membership of $\mathcal W$ imposes a fixed prefix, a count and positivity of the remainder, the latter again factoring by pair. Survival (6) therefore gives the uniform leading $r$ bits up to $o_r(M_n)$ at each fixed $L$. Then let $L$ grow using the modified (5). This proves (7).

Increase the intercept cutoff if needed after (7), so there remain $\gg_r M_n$ launches $2^{0.85t}\le x<2^n$ with bounded intercept and fixed total count. They give $\gg_r M_n$ distinct endpoints $Y=T^t x$. Also $x$ itself cannot arrive there by time $n$, since its shorter positive prefix has a different multiplier and separation dominates the intercepts.

Choose a fixed $B\ge r$ sufficiently large after these choices. For each endpoint take the smallest positive $m$ arriving by time $n+B$ and its first arrival $l$. We have $m\le x<2^n$ and $n<l\le n+B$. Minimality of $m$ and then $l$ gives strict growth through $n$. Remove those $m$ not dropping below $m/2$ by date $n+B$, at cost $O(B\,2^{-(1-H)B} M_n)$ endpoints by Survival (7) since each $m$ allows at most $B$ arrival dates.

If a smaller launch reaches $T^n m$ at any date, it reaches $Y$. Its last value $z<m$ before $Y$ must take $j>n+B$ more steps to $Y$. Again $z\ge m/2$, and $z$ stays above its launch through $j$. It drops below $z$ after $j$ but by $j+B$, by following the common path after $Y$ up to the drop of $m$. Its first drop therefore allows at most $B$ choices of $j$, hence $Y$. Applying Survival (7) to $z$ bounds this last loss by the same order. For $B$ sufficiently large a positive proportion remains, yielding $|A_n|\gg M_n$ since each retained $m$ permits at most $B$ endpoints. This uses the unrestricted incoming clock in the conclusion.

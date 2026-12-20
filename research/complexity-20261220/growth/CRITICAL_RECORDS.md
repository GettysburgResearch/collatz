# Only logarithmically many spare bits for two arbitrary clocks

**Proposed strengthening.** Use the notation of [Synchronous](SYNCHRONOUS.md), [Records](RECORDS.md) and [Two clocks](TWO_CLOCKS.md). The argument here replaces the positive-drift estimates by a polynomial estimate at the critical drift. It gives an explicit rate of approach in the two-clock result. All logarithms in this note are to base two.

**Theorem.** Let $p=\alpha=\log_3 2$, $h=h_2(p)$, $\lambda=1/p$. For all sufficiently large n and

$$
               t=n-\lceil6500\log n\rceil,
$$

at least $2^{hn}$ ordinary n-bit integers x have both

* $3^{Q_i(x)}>2^i$ for every $1\le i\le t$, in particular $T^i(x)>x$,
* $T^i(x)\ne T^j(m)$ for **all** $0<m<x$ and **all** $0\le i,j\le t$.

Conversely, even the single test $T^t(x)>x$ allows at most $O(2^{hn}n^{6500(1-h)})$ such n-bit starts. Thus allowing the two clocks to vary independently, and testing against every smaller launch, costs at most a polynomial factor in this range. The numerical constant 6500 is deliberately loose and the threshold in n is not optimized.

## 1. A critical terminal-record estimate

The model of Records §1 has independent Bernoulli-p parities and a Haar ternary launch. A word w maps that launch to a conditionally uniform ternary endpoint y on its residue class $C(w)$ of modulus $3^{q(w)}$. Thus the joint law of w and y has density
$$
 f(w)=(3p)^{q(w)}(1-p)^{|w|-q(w)}
      =\Gamma^{|w|} B^{S(w)},\qquad
 \Gamma=2^{1-h},\quad B=(3p/(1-p))^{1/\lambda},                   \tag{1}
$$
on eligible endpoints relative to Haar measure. Here $S(w)=\lambda q(w)-|w|$ and $\rho=(1-p)/p$. The following loose inequalities suffice:
$$
 .630<p<.631,\quad .949<h<.951,\quad
 (1-p)\log(1/\rho)>.28,\quad -\log p<.67,\quad
  .48<\log(1/\rho)/\lambda<.50 .
$$
In particular $\log B>1.48$. These inequalities can also be checked by the series for $\log_e x=2\sum_{j\ge0}((x-1)/(x+1))^{2j+1}/(2j+1)$ with a geometric remainder bound.

**Claim.** For all sufficiently large t, with probability at least $t^{-21}$ the length-t prefix is the preferred word among *all* finite eligible histories at its terminal y and has $S\le540\log t$. As in Records, prefer largest score and then largest intercept. In particular this implies prefix growth.

### 1a. Produce many histories that cannot be beaten too early

Take $k=\lceil24\log t\rceil$, $L=t+k$. Use words $w=1^k a$ where a has length t, exactly $\lceil pt\rceil$ ones, and each nonempty prefix of a has strictly positive score. Their total probability is at least $c p^k t^{-3/2}$ with $c>0$ absolute. Indeed the count condition alone has probability $\gg t^{-1/2}$ by Stirling's formula. Among the cyclic rotations of any such a at least one has positive prefix scores, by starting after the minimum of the partial sums. Averaging rotations proves the bound.

Remove a word if **any** eligible endpoint also admits a history v of length $L-d$ with $d\ge k$ and $S(v)\ge S(w)$. For fixed d split $w=zu$, $|z|=d$. Then
$$
 S(z)\ge(\lambda-1)k,\qquad
 b=q(v)\ge q(u)+S(z)/\lambda.
$$
The endpoint congruence is
$$
  3^{q(u)}D(z)+2^d D(u)\equiv 2^d D(v)
                        \pmod{3^{\min(b,q(w))}}.
$$
Fix $z,v,q(u)$. As u varies, this fixes $D(u)$ modulo the displayed power. Distinct possible $R(u)=D(u)/3^{q(u)}$ are spaced by at least
$$
     3^{\min(b-q(u),q(z))}\ge 2^{S(z)}.
$$
This extra modulus beyond $3^{q(u)}$ is important. The nonnegativity and prefix growth of w give $R(w)\le L$, since each summand is at most $1/3$ times the inverse preceding multiplier. Also $R(w)=R(z)+2^{-S(z)}R(u)$. Thus at most $L+1$ choices of u are possible. Each has Bernoulli probability
$$
             \mu_p(u)=\mu_p(v)\rho^{b-q(u)}
                         \le\mu_p(v)\rho^{(1-p)k}.
$$
Sum over v at its fixed length, over the at most $L+1$ possible counts of u and over d. The prefix z begins with k ones, hence its probabilities at fixed d sum to at most $p^k$. This bounds the total removal cost by
$$
                 (L+1)^3 p^k\rho^{(1-p)k}=o(p^k t^{-3/2}).
$$
The surviving mass exceeds $t^{-18}$ for all large t.

### 1b. Charge to the globally best history at the same endpoint

For Haar-almost every y there is a preferred word over all lengths. Indeed the Haar measure of admitting a length-j word of nonnegative score is at most $2^{hj}3^{-p j}=2^{-(1-h)j}$ by a union bound over words. Summability and the empty word suffice. The exceptional null set also has zero probability under each finite density (1).

At y charge each retained w to that preferred v. By §1a its length j is strictly larger than t, and $S(v)\ge S(w)$. At fixed y there are at most $L+1$ possible retained w. They have a common count, intercepts in the same residue class and $0\le R(w)\le L$. Their individual weight relative to v satisfies
$$
                   f(w)/f(v)=\Gamma^{L-j} B^{S(w)-S(v)}.
$$
The integrated charge from $j>t+500\log t$ is bounded by
$$
                 (L+1)\Gamma^k\sum_{d>500\log t}\Gamma^{-d}
                           =o(t^{-18}),
$$
using total weight at most one for each length j. Likewise $S(w)\le(\lambda-1)k+\lambda<15\log t$ for large t, so the charge from $S(v)>40\log t$ is at most
$$
            (L+1)\Gamma^k B^{-25\log t}\sum_{d>0}\Gamma^{-d}
                           =o(t^{-18}).
$$
Consequently, summing over $t<j\le t+500\log t$, the probabilities of a preferred length-j word with score at most $40\log t$ total at least
$$
                \frac{t^{-18}}{2(L+1)\Gamma^k}.
$$
One of these lengths has probability at least $t^{-21}$ for large t, since $\Gamma^k=O(t^{24\cdot .051})$. Along the same sampled path the length-t prefix must then itself be preferred at its own endpoint. An improvement would persist upon appending the remaining suffix. Its score is at most $40\log t+j-t\le540\log t$. This proves the claim.

## 2. Use the spare binary digits

Apply the ordinary transfer in Two clocks §2 with $p=\alpha$, $r=n-t$, $K=\lfloor r/3\rfloor$. Use the claim in place of the positive constant there, retaining the score cutoff. Neither the transfer nor the long-delay argument needs $p>\alpha$ once we have this estimate.

For clarity the top-bit discrepancy is $O(3^K/2^r)=o(n^{-21})$. Each removed history of greater count excess $b>K$ in Two clocks (3) has weight ratio at least $2^{.038K}$. Indeed the three cases there give exponents at least $K\log(1/\rho)$, $K\log\Gamma/(2\alpha)$ or $K\log(1/\rho)/2$. Thus $(n+1)(t+1)2^{-.038K}=o(n^{-21})$. A mass at least $n^{-21}/4$ remains for large n.

For any retained start, using the score cutoff,
$$
 W_t(x)=2^{-n+(1-h)t}(1/\rho)^{S(w)/\lambda}
                       \le 2^{-n+(1-h)t}n^{270}.
$$
By Two clocks §3 the resulting at least $2^{n-(1-h)t}n^{-291}/4$ starts pass every comparison with $j-i\le r$. For the other comparisons, Two clocks §4 excludes at most $O(n 2^{hn})$ more. In fact the relevant length-n words have $s>\alpha(n-2)$ ones and Bernoulli-$\alpha$ weight at least $2^{-hn}\rho^{2\alpha}$. The n is the number of possible delays. Since $(1-h)6500>318$, the remaining count is at least $2^{hn}$. The upper bound follows from $Q_t>\alpha t-1$ and the same fixed-weight estimate.

**What is still missing.** The argument does not force nonconvergence of any integer. In particular it uses spare high digits and allows a different start for each length. It does not establish this theorem for $t=n$.

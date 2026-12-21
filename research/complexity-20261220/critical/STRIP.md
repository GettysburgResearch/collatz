# Terminal preference inside a cube-root strip

**PROPOSED.** This argument combines the eligibility order of [Records](../growth/RECORDS.md) with a new use of biased, predictably selected parity differences. The comparison can use *arbitrarily long* histories. The endpoint law here is ternary. [One exceptional date](DIP.md) supplies a transfer to ordinary positive starts.

Use the shortcut map $T(x)=(3^e x+e)/2$ where $e=x\bmod 2$. Write $\lambda=\log_2 3$, $p=1/\lambda$, $H=h_2(p)$, $\rho=(1-p)/p$, $\kappa=\log_2(1/\rho)/\lambda$. Thus $.949<H<.951$, $.48<\kappa<.50$. For a word $w$ of length $l$ with ones at positions $i_1<\cdots<i_q$ numbered from zero, put
$$
 S(w)=\lambda q-l,\quad D(w)=\sum_{a=1}^q 2^{i_a}3^{q-a},\quad R(w)=D(w)/3^q.
$$
The word's affine map is $F_w(x)=2^{S(w)}(x+R(w))$. Concatenation gives $R(uv)=R(u)+2^{-S(u)}R(v)$. Every length-$l$ word occurs on a unique residue of ordinary launches modulo $2^l$ by successive odd-coefficient lifting. In particular $D$ distinguishes words of a fixed length and count. Write $S_i(w)$ for prefix scores.

Sample independent Bernoulli-$p$ letters and an **independent** Haar launch $x\in\mathbb Z_3$. The endpoint $y=F_w(x)$ is uniform on the cylinder $2^l y\equiv D(w)\pmod{3^q}$. A word is eligible at $y$ when its cylinder contains $y$. Among all eligible finite histories including the empty word, prefer greatest score, breaking ties by larger $D$. Call this the winner if it exists. Equal scores require equal lengths and counts by unique factorization.

**Claim.** For all large $r$, with probability at least $2^{-O(r^{1/3})}$ the length-$r$ prefix is the winner at its own endpoint and
$$
                   0<S_i\le C r^{1/3}\qquad(1\le i\le r).       \tag{1}
$$
Here $C$ is absolute. In particular for every $K\ge0$, one can fix the count $q$ at that length and obtain at least
$$
                  2^{Hr-O(r^{1/3})}\,3^K                         \tag{2}
$$
pairs of such words and residues $x\bmod 3^K$ with (1) and with preference against **every** eligible history of count at most $q+K$, at any length. An eligible competitor within that count range is detected by those trits alone. No ordinary seed has been inferred from the unrestricted comparison.

## 1. Keeping random walks in a strip

We use the following elementary estimate repeatedly. Put $h=\lceil n^{1/3}\rceil$. Over $l=\Theta(n)$ independent Bernoulli-$p$ bits, for any fixed $A$ and any piecewise linear target score $s(i)$ starting at zero with slopes at most $Ah/n$ in absolute value, the event
$$
                  |S_i-s(i)|\le M h\qquad(0\le i\le l)           \tag{3}
$$
has probability at least $2^{-C_0 h}$, for $l\le n$. The constants $M,C_0$ can be independent of $A$ for sufficiently large $n$ depending on $A$.

Partition into consecutive blocks of lengths between $h^2$ and $2h^2$. The target changes by $O(A)$ per block. Starting within $h$ of the desired value, the probability of ending within $h$ of the next desired value is bounded below by a positive constant, by the binomial formula and Stirling's bounds on a fixed number of standard deviations. The probability of maximum absolute score change above $(M-2)h$ in the block is at most $2\lambda^2/(M-2)^2$ by the maximal inequality for independent centered sums. Take $M$ large enough and multiply the remaining constant lower bounds over $O(h)$ blocks. The same proof works at $A=0$.

## 2. Moving to a winning history

For this section take $n=r$, $h=\lceil r^{1/3}\rceil$, $k=\lceil B h\rceil$ with a sufficiently large fixed $B$. Work with words $w=1^k a$ of length $L=k+r$. Sample $a$ under the independent law. Require (3) for $a$ with target zero, at cost at most $C_0 h$ bits. Then $w$ is positive (every nonempty prefix has strictly positive score), all its scores are $O(k)$ and
$$
                       S_i(w)\ge .4 k \qquad(k\le i\le L)
$$
for $B$ large enough. Every positive word has $R\le L/3$ at length $L$ by the summand formula $2^{-S_{i_a}}/3$.

Under Haar measure on endpoints the probability of any length-$l$ eligible word with nonnegative score is at most $2^{Hl}3^{-pl}$ by counting words. These probabilities are summable. Hence almost every endpoint has a winner, also under the conditional law given any finite word. A winner is positive, as dropping a negative-score prefix improves the score while preserving eligibility. In particular its normalized intercept is at most a third of its length. The same common-suffix argument as in [Records §3](../growth/RECORDS.md) shows that a prefix of a winner is a winner at its own endpoint. Any improvement at that prefix would persist upon appending the remaining letters.

If $w$ has count $q$, its joint density with the endpoint on its cylinder under the *unconditioned* Bernoulli law is
$$
 f(w)=3^q p^q(1-p)^{L-q}=\Gamma^L J^{S(w)},\qquad
 \Gamma=2^{1-H}>1,\quad J=(3/\rho)^{1/\lambda}>1.             \tag{4}
$$
At a fixed endpoint there are $O(L^2)$ positive length-$L$ words, since for fixed count their $R$ values differ by integers. This observation and (4) will bound the cost of replacing the random word by a winner.

### A winner cannot usually be too short

Suppose a winner $v$ of length $l\le r$ exists, and write $w=zu$ with $|u|=l$. Let $g=q(v)-q(u)$. Then
$$
        \lambda g\ge S(z)\ge .4 k,\qquad
        c=3^g R(v)-R(u)\in\mathbb Z,\quad
        c\equiv F_z(x)\pmod{3^g}.                               \tag{5}
$$
Indeed, at the shared endpoint the ternary preimages satisfy $F_z(x)=3^g Y+c$ for $Y\in\mathbb Z_3$. The denominator of $c$ is a power of three, proving integrality. Also $R(u)\le2^{S(z)}R(w)$, so $|c|\le 2L3^g$. Given $l,g,z,x$, only $O(L)$ choices of $c$ remain.

Now work on the binary side. If $U$ is the binary residue of $u$, the residue for $v$ must be
$$
                     V=3^{-g}(U-c)\pmod{2^l}.                      \tag{6}
$$
This follows by reducing the defining numerators modulo $2^l$. Formula (6) is triangular on the two departure sequences. Given all bits of $u$ before a date, the corresponding past for $v$ is known and whether the next two parity bits agree is already determined. Both next parities depend on the same one fresh binary digit with odd coefficient, by lifting.

For any fixed such transformation, let $N$ count mismatches and $\Delta=q(v)-q(u)$. Choose $0<\theta<\ln(p/(1-p))$ and $\gamma>0$ with
$$
             e^\gamma\big((1-p)e^\theta+p e^{-\theta}\big)\le1 .
$$
If the next bit of $u$ has conditional probability at least $p$ of being one, then
$$
                      \mathbb E e^{\theta\Delta+\gamma N}\le1.      \tag{7}
$$
Indeed on each predictable mismatch the increment of $\Delta$ is $+1$ for a zero of $u$ and $-1$ for a one. At agreements the factor is one. Iterate conditional expectation.

Apply this before imposing (3), conditioning only on $1^k$, the prefix $z$ and the independent trit launch. Sum over $l,g$ and the possible $c$ in (5). The conditional probability given $1^k$ of the retained strip event with such a winner is at most $O(L^3)e^{-.4\theta k/\lambda}$. Choose $B$ large enough that this is negligible compared with $2^{-C_0 h}$.

### A winner cannot usually be too long or have too many mismatches

For $l>r$ charge each retained $w$ to the winner $v$ at the same endpoint. The density ratio is $\Gamma^{L-l} J^{S(w)-S(v)}$ with $S(v)\ge S(w)$. For every length the total integrated weight of all words is one. Using the multiplicity $O(L^2)$ and geometric sums as in [Critical records §1b](../growth/CRITICAL_RECORDS.md), the unconditioned mass with $l>L+C_1k$ is $O(L^2\Gamma^{-C_1k})$. For $l>r$ and $S(v)>C_1k$ it is $O(L^2\Gamma^k J^{(2-C_1)k})$ since $S(w)\le 2k$. Take $C_1$ large enough that both are negligible compared with $p^k 2^{-C_0h}$.

In the remaining length and score ranges, align the two words on their right ends. Delete the excess initial letters of the longer word, leaving suffixes $u$ of $w$ and $v'$ of $v$. Their counts differ by $g=q(v')-q(u)=O(k)$, since only $O(k)$ letters were removed and the original total scores were $O(k)$. The original words are positive, so the two suffix intercepts are at most $O(L)2^{O(k)}$ by concatenation. As before the shared endpoint gives
$$
 c=3^g R(v')-R(u),\quad 3^{\max(0,-g)}c\in\mathbb Z,
 \qquad |c|\le O(L)2^{O(k)} .
$$
For $g<0$ multiply the ternary preimage relation by $3^{-g}$ to obtain the integrality assertion. There are thus only $2^{O(k)}$ possible transformations (6), allowing rational constants with odd denominator. Each still has odd binary slope. Apply (7) for each transformation, with the original distribution of $u$ given $1^k$ before imposing the strip. Any retained deterministic ones still satisfy the lower bound on the next-bit probability. The mass with $N>C_2 k$ conditional on $1^k$ is at most $2^{O(k)}e^{-\gamma C_2 k}$ since $\Delta=g\ge-O(k)$. Choose $C_2$ sufficiently large.

Outside these losses the score at **every** date of the winner is $O(k)$. The alignment removed $O(k)$ initial symbols, $w$ satisfied the strip bound, and changing $O(k)$ letters costs $O(k)$ in each partial score. This is where the mismatch estimate is needed. A bound on the terminal score alone would leave the internal maximum uncontrolled.

## 3. Project and count

The retained words have unconditioned mass at least $p^k2^{-C_0h}/2$. For $l>r$ each density ratio in (4) is at most $\Gamma^k$. With $O(L^2)$ multiplicity and $O(k)$ lengths, some length $l\ge r$ therefore has mass $2^{-O(h)}$ of winners with the asserted strip bound. Pass to the first $r$ letters under the same Bernoulli and ternary launch law. This proves (1). A word satisfying (1) has Bernoulli weight
$$
                 2^{-Hr+\kappa S_r}\le 2^{-Hr+O(h)} .
$$
For fixed $K$, count the successful pairs of a word and the launch modulo $3^K$ using this upper bound. In this step restriction to eligible histories of count at most $q+K$ only enlarges the event. Pigeonhole over at most $r+1$ counts. This proves (2), with constants independent of $K$.

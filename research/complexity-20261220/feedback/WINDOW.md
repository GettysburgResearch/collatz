# A forbidden return window for thin regular configurations

20 December 2026. **Proposed theorem for review.** This is a strengthening of [the fixed-clock result](RETURNS.md). It deals with a clock chosen after seeing the input and its trajectory. All constants depend on the two languages and the base. They could be extremely poor.

## 1. The result

Use the shortcut $T$ and automatic sets $S,B$ in the same radix $r$ as in [RETURNS](RETURNS.md). Suppose
$$
             0< D(S)=d<1,\qquad D(B)\le d .
$$
There exist $J\ge1$ and $\eta,\epsilon>0$ such that
$$
 \#\{x\in S\cap[1,X]: \exists\, J\le t\le x^\eta,\quad
  T^t x\in B,\quad T^j x\ge x\ (0\le j\le t)\}
             =O(X^{d-\epsilon}).                                  \tag{1}
$$
This holds in **every radix**. In particular almost all accepted starts, counted relative to $S$ through $X$, cannot implement a first feedback operation of such duration entirely above their launch. The deadline $x^\eta$ is exponential in input bit length. The statement allows the controller unlimited computation when selecting the deadline.

The following version applies even when the trajectory falls. Fix $0<\alpha\le1$. Replace the floor by $x^\alpha$. In radices with an odd prime divisor (1) still holds with adjusted constants. In a power-of-two radix impose also $p_t(x)\ge J$, where $p_t$ counts odd departures. This extra condition is automatic in the original statement up to increasing the minimum clock, as shown below.

There is also a version without any floor. By Section 5, after reducing $\eta$ as necessary, the **total number of distinct outputs in $B$** from all eligible starts and all eligible clocks is $O(X^{d-\epsilon'})$. Thus even a choice of trajectories with many temporary losses in height cannot carry a full exponent of distinct inputs injectively back to these languages.

For comparison, [Freelan Lab, rStation 203](https://rstation.ai/problems/collatz/papers/203) studies leading words and frequencies on individual orbits, with a restriction to odd states for the power-of-two frequency result. Here we count starts admitting even one return in a prescribed time range. There are no restrictions on the leading digits between the two visits.

The proof combines three facts.

1. The finite list of exact embeddings from [RETURNS](RETURNS.md) has rational slopes. For an approximate embedding close to a listed slope, the discrepancy tests **earlier** digits after a delay logarithmic in the inverse discrepancy.
2. A nonzero discrepancy for a Collatz slope has delay $O(\log(2+t))$ by the lower bound for linear forms in logarithms.
3. On an orbit staying above $x^\alpha$, the additive corrections distort the logarithmic height by at most $t/(3x^\alpha)$. Only the clock and odd count are needed to predict many leading output digits up to a bounded ambiguity. There is no union bound over the $2^t$ parity histories.

## 2. A uniform finite-scale overlap estimate

Fix all source recurrent components of exponent $d$. Let $K_i$ be their digit sets and $\mu_i$ the Perron path probabilities of [RETURNS §3](RETURNS.md#3-geometry-of-a-regular-language). Let $G$ be the union of the target digit sets in **all** cyclic components, translated by arbitrary integers. It is closed and $rG\subset G$. We can assume $B$ infinite. Otherwise the asserted floor prevents all large hits.

Take slopes $a\in I=[1/(2r),2r]$ and reduce intercepts $b$ modulo 1, writing $\mathbb T=\mathbb R/\mathbb Z$. The set
$$
 \mathcal E=\{(i,a,b):aK_i+b\subset G\}
$$
is finite and its slopes are rational. Indeed Lemmas 3–4 of [RETURNS](RETURNS.md) work on any fixed compact positive slope range, enlarging the finite portion of $G$ used for the measure budget and adjusting regularity constants. Adding lower-dimensional target components costs zero $\mathcal H^d$ measure. The same periodic-point argument makes the intercepts rational too.

Let $P$ be the set of slopes in $\mathcal E$. For $a\notin P$, write
$$
 \Delta(a)=\min(1,\operatorname{dist}(a,P)),
$$
setting it to one for empty $P$.

**Lemma 1.** There are constants $c,C>0$ such that for any $i$, any $a\in I\setminus P$, any real $b$, and $m\ge1$,
$$
 \mu_i\{z:\operatorname{dist}(a z+b,G)\le r^{-m}\}
 \ \le\ C\exp[-c(m-\log_r(1/\Delta(a)))].                        \tag{2}
$$
It is harmless if the bound exceeds one.

**Step A. Parameters away from embeddings.** For $z$ sampled by $\mu_i$, let $D_k$ be the value of its first $k$ digits, $i_k$ the current state, and $z_k$ the remaining fraction, so $r^k z=D_k+z_k$. Put
$$
                 b_k=r^k b+aD_k\pmod1 .
$$
Survival in (2) forces
$$
          \operatorname{dist}(a z_k+b_k,G)\le r^{k-m}             \tag{3}
$$
for each $k$. Call $k$ good when $(i_k,a,b_k)$ is within $\delta$ of some member of $\mathcal E$ with the same state, in the maximum of ordinary slope distance and circular intercept distance. The small constant $\delta$ will be fixed in Step B. A bad time is known from the first $k$ digits.

On the compact parameter set at distance at least $\delta$ the continuous function
$$
                   \max_{u\in K_i}\operatorname{dist}(a u+b,G)
$$
has a strictly positive minimum, taking all finitely many states. If that parameter set is empty there are no bad tests. Otherwise some fixed depth $l$ suffices for the following conclusion: whenever $k$ is bad and $k\le m-l$, one admissible word of length $l$ immediately after position $k$ violates (3) for every continuation. Choose $l$ so the possible image diameter $2r\cdot r^{-l}$ and tolerance $r^{-l}$ sum to less than the minimum. The forbidden word has conditional probability at least $u_0>0$, uniformly by the Perron path law.

**Step B. A good parameter restricts a delayed block.** If there can be a good time, for $\delta$ smaller than half the minimum spacing of distinct elements of $P$, there is a unique $c_0\in P$ with $|a-c_0|\le\delta$. Set
$$
 h=a-c_0\ne0,\quad \tau=\lceil\log_r(1/|h|)\rceil,
 \quad \sigma=h r^\tau,\quad 1\le |\sigma|<r .
$$
Rationality of $c_0$ is critical. The residues $c_0 D_k\bmod1$ lie in a fixed finite set. Consequently at a good $k$, $hD_k\bmod1$ must be within $\delta$ of a translate by $-r^k b$ of a fixed finite set $Q$ consisting of the possible embedding intercepts minus the possible rational residues. We can take the union of these sets for all $c_0\in P$.

For $k\ge\tau$, condition on the first $k-\tau$ digits. Then
$$
                hD_k=\sigma D_{k-\tau}+\sigma z_{k-\tau}-h z_k .
$$
The last term has size at most $\delta$. Thus a good time implies that $\sigma z_{k-\tau}$ is within $2\delta$ modulo one of a known translate of $Q$. There is a test of only the next $j_0$ digits giving a necessary condition. Choose $r^{1-j_0}\le\delta$ and check the truncated value with tolerance $3\delta$. Passing this test puts the full value within $4\delta$. Since $1\le|\sigma|<r$, the preimage in $[0,1]$ is covered by at most $(r+3)|Q|$ intervals of length $8\delta$. Conditional on the earlier prefix, the upper regularity bound makes the test probability at most $C_1|Q|\delta^d$. Fix $\delta$ small enough to make this less than $1/16$. All constants here precede the choice of $l$ in Step A. This test may finish after $k$. Its position relative to the Step A test will not matter.

**Step C. Count the two types separately.** In the near-slope case select test times from $\tau$ to $m-l$, spaced by $\max(l,j_0)$, and let $N$ be their number. If at least half are good, the necessary delayed tests pass on a subset of at least $N/2$ disjoint blocks. For each fixed subset, sequential conditioning gives probability at most $(1/16)^{N/2}$. The total is at most $2^{-N}$.

For survival with at least half bad, use only the immediate tests of Step A. At each selected time multiply the running weight by one if good. If bad, multiply it by the indicator of avoiding the forbidden word divided by $1-u_0$ (decrease $u_0$ to at most $1/2$ if needed). Its conditional expectation cannot increase. The consecutive immediate tests are disjoint. On the event of interest the weight is at least $(1-u_0)^{-N/2}$, giving probability at most $(1-u_0)^{N/2}$. There is no independence assumption between the two types of tests. If no slope is near, use only Step A with tests starting at zero. Since $N$ is at least a fixed positive multiple of $m-\log_r(1/\Delta(a))$ minus a fixed constant in the near case, this proves (2). $\square$

## 3. Passing to finite words

Fix $\gamma>0$. Suppose a source word of length $n$ and a target word of length at least $\gamma n$ represent normalized fractions $z=x/r^n$ and $w=y/r^{L_r(y)}$ satisfying
$$
                  |az+b-w|\le r^{-\gamma n},\qquad a\in I\setminus P.
                                                                    \tag{4}
$$
The intercept may be arbitrary but is fixed when counting source words. Assume $0<\gamma\le1$. There are $\kappa,\xi>0$ depending only on the automata and $\gamma$ such that if
$$
                         \log_r(1/\Delta(a))\le \kappa n ,
                                                                    \tag{5}
$$
the number of such source words is $O(r^{(d-\xi)n})$ uniformly in $a,b,n$.

To prove this, follow the two accepting paths for the first $\lfloor\gamma n\rfloor$ letters. Only a fixed number of edges can cross strongly connected components. Thus there is a common block of $h\ge\theta n$ consecutive internal edges for some fixed $\theta>0$ and all sufficiently large $n$. Sum over the polynomially many possible block endpoints and the finitely many states. Write $k$ for the length before that block.

If the source block lies in a component of lower exponent, there is already a fixed exponential saving there. In a maximal source component extend the internal word by any infinite path within that component to get a fraction $u\in K_{i_k}$. Extend the target block likewise. The two replacements change the respective tails after $k$ by at most $r^{-h}$ each. Multiply (4) by $r^k$ and ignore the integral target prefix. With $D_k$ the source prefix value,
$$
         \operatorname{dist}(au+r^k b+aD_k,G)\le(2r+2)r^{-h}.
$$
For a fixed source prefix, Lemma 1 with $m=h-O_r(1)$ and $\kappa<\theta/2$ gives an exponential saving in $n$ in the block probability. Every admissible length-$h$ internal path has probability $\gg r^{-dh}$. Converting to counts, the number of choices for this block is at most $O(r^{dh}e^{-c' n})$. The counts for the source prefix and remaining suffix are at most polynomial factors times $r^{dk}$ and $r^{d(n-k-h)}$, respectively, by the component bounds. No factor for the number of target prefixes is needed because the target prefix was discarded modulo one. Absorb the polynomial factors in a smaller saving. This proves the finite-word assertion.

## 4. Applying the bounds to the trajectory

Write $x_j=T^j x$, $s=p_t(x)$ and assume $x_j\ge x^\alpha$ for $0\le j\le t$. The exact relation
$$
   \frac{x_t}{x}=\frac{3^s}{2^t}
         \prod_{0\le j<t,\ x_j\ \mathrm{odd}}(1+1/(3x_j))
$$
shows that the logarithm of the final product is between zero and $t/(3x^\alpha)$. Let $n=L_r(x)$ and $m=L_r(x_t)$. For $t\le x^\eta$, $\eta<\alpha/2$, and all sufficiently large $x$ this gives
$$
 a=r^{n-m}3^s/2^t\in I,\qquad
 |a x/r^n-x_t/r^m|\le r^{-\alpha n/3},\qquad m\ge\alpha n/3 .
$$
For fixed $t,s$ there are $O_r(1)$ possible integers $n-m$ by the bounded slope range, and each has absolute value $O_r(t+1)$.

If the slope belongs to $P$, the valuation argument in Corollary 2 of [RETURNS](RETURNS.md) bounds $t$ in the non-power-of-two case, or $s$ in the power-of-two case. Choose $J$ beyond those bounds. In the original nondecreasing-floor assertion $x_t\ge x$, every step multiplies by at most $2$ if odd and exactly $1/2$ if even, so $s\ge t/2$. Increasing the minimum $t$ suffices in all bases.

For remaining slopes we use the [Baker–Wüstholz bound for nonzero linear forms in logarithms, Theorem 5.2.3 in these notes](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf). For each fixed positive rational $c_0\in P$, the nonzero expression
$$
           \log(a/c_0)=(n-m)\log r+s\log3-t\log2-\log c_0
$$
has absolute value at least $(2+t)^{-C_2}$ after enlarging $C_2$. Omit zero terms. Equivalently, first collect coefficients of logs of the finitely many distinct primes to avoid dependent inputs. The coefficients are $O(1+t)$, and all algebraic numbers here are fixed. Since the slopes range over a compact positive interval and $P$ is finite, $\log_r(1/\Delta(a))\le C_3\log_r(2+t)$. This external theorem is only needed to extend the deadline to a positive power of $x$. Comparing rational numerators and denominators directly gives $O(t+1)$, enough for a sufficiently small positive multiple of the input length.

Apply Section 3 with $\gamma=\alpha/3$ and $b=0$. Choose $\eta>0$ smaller than $\alpha/2$, $\kappa/(2C_3)$ and $\xi/4$ (take $C_3\ge1$). Condition (5) holds at all sufficiently large $n$. Summing over at most $O(r^{2\eta n})$ triples $(t,s,n-m)$ leaves $O(r^{(d-\xi/2)n})$ sources. Decrease the saving if necessary to be less than $d$. Summing input lengths proves (1). $\square$

## 5. Counting distinct outputs removes the floor

**Corollary.** Under the language hypotheses in Section 1, there are $J$ and $\eta,\epsilon'>0$ with
$$
 \#\{T^t x\in B:x\in S,\ x\le X,\ J\le t\le x^\eta\}
                =O(X^{d-\epsilon'}) .                               \tag{6}
$$
In a power-of-two radix impose $p_t(x)\ge J$ as in the second version of (1). There is **no lower bound** on intermediate values. All clock choices are counted together, once per distinct output. Outputs may be much larger than $X$.

Take $\alpha=d/3$ in the variable-floor result and shrink its $\eta$ to be smaller than both $d/3$ and $\epsilon/2$. Trajectories satisfying that floor start from at most $O(X^{d-\epsilon})$ inputs and have at most $X^\eta$ possible clocks each. Each remaining trajectory has passed through an integer $z\le X^{d/3}$ and has at most $X^\eta$ steps left. Its endpoint is specified by just $z$ and the remaining clock. This gives
$$
                  O(X^{d-\epsilon+\eta}+X^{d/3+\eta}),
$$
as claimed. $\square$

For $B=S$, an encoding that requires each of a full-exponent family of inputs to have its own distinct final configuration cannot achieve such returns, even with a separate clock for each input. The conclusion also holds for $X^{o(1)}$ starting inputs per endpoint. A decision device with only two possible terminal values is compatible with (6).

## 6. Scope

The order of the quantifiers is important. The time and the target configuration may be chosen separately for every input. The languages and the base must be fixed first. The theorem does not force descent of a particular trajectory. An escaping orbit could use configurations outside a thin automatic set, or occupy only an exceptional fraction of that set. No complexity-class separation or general prediction lower bound follows from these counts.

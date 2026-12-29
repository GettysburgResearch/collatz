# Additive entropy under parity bias and a sharp obstruction

**Written argument, proposed.** This is an elementary finite theorem and a family of counterexamples to a possible strengthening. It addresses a restricted set of starts in an interval. The examples need not occur as consecutive dates on one orbit. No theorem from the GL repository is used.

Use $T(x)=(3^e x+e)/2$, $e=x\bmod 2$, $J_n(x)=\sum_{j<n} (T^jx\bmod 2)$, $\gamma=\log_2 3$. Logs and entropies are binary except $\ln$. Set
$$
       \rho=2(1-1/\gamma)=0.73814\ldots.
$$

## 1. A quantitative inequality

Let $X$ be an arbitrary finitely supported random nonnegative integer, and $X'$ an independent copy. For either sign and any $n\ge1$,
$$
 H(X\mathbin\pm X')-H(X)
 \ \ge\ \frac{[H(X\bmod 2^n)-2\,\mathbb E(n-J_n(X))]_+^2}{2n\ln 2}. \tag{1}
$$
Here $[a]_+=\max(a,0)$. Replacing $n-J_n(X)$ by $J_n(X)$ is also valid. In fact the parity of $T^i X$ can be replaced by any choice of bit $i$ or its complement made from the lower $i$ bits, separately for each $i$.

Consequently, for finite nonempty $B$ in an arbitrary translated interval of $2^n$ nonnegative integers with $\mathbb E J_n(X)\ge (1/\gamma-\epsilon)n$ under uniform sampling on $B$,
$$
 \frac{\log |B|}n\le \rho+2\epsilon
 +\sqrt{\frac{2\ln2}{n}\log\frac{|B\pm B|}{|B|}}. \tag{2}
$$
In particular, if every start is balanced to $o(n)$ at date $n$ and the doubling ratio is $2^{o(n)}$, the upper exponent is $\rho$. The square-root scale comes from XOR near a fair coin.

### Proof

Write $h(t)=H_2((1+t)/2)$ for $-1\le t\le 1$, with $H_2$ the binary entropy function. The convergent series
$$
  1-h(t)=\frac{1}{\ln2}\sum_{j\ge1}\frac{t^{2j}}{2j(2j-1)}
$$
follows by integrating the logarithmic derivative, then taking limits at the endpoints. The arithmetic-geometric mean inequality in each term gives $h(tu)\ge (h(t^2)+h(u^2))/2$.

We will also use $h(t)\le\sqrt{1-t^2}$. For $0<t<1$ the derivative of $\sqrt{1-t^2}-h(t)$ has the sign of
$\operatorname{artanh}(t)\sqrt{1-t^2}/t-\ln2$.
On writing $t=\tanh v$ the first term is $v/\sinh v$, strictly decreasing from 1 to 0. The difference vanishes at both endpoints and is therefore nonnegative. Thus
$$
  [h(t)-1+t]_+\le |t|\sqrt{1-t^2},
  \qquad
  h(t^2)-h(t)\ge\frac{t^2(1-t^2)}{2\ln2}. \tag{3}
$$
For the first inequality substitute $|t|$ for $t$ and use
$(1-|t|)\sqrt{1-t^2}\le 1-|t|$. The second retains only the first term of the series difference.

Condition on the residue $X\bmod 2^i$ and put $t_i=2\Pr(T^iX\text{ odd}\mid X\bmod 2^i)-1$. The lower bits fix the parity prefix, and bit $i$ determines the next parity bijectively. Indeed changing $X$ by $2^i$ leaves the first $i$ parities unchanged and changes $T^i X$ by $3^{J_i(X)}$. Thus bit $i$ of $X$ has conditional entropy $h(t_i)$. The $i$th bit of $X\pm X'$ conditional on **both** lower prefixes is an XOR up to a known complement, of entropy $h(t_i t_i')$. Conditioning only on the lower bits of the sum or difference can only increase that entropy. The remaining high integer part above bit $n-1$ has conditional entropy at least that of the high part of $X$ given its low residue, by conditioning further on both residues and on $X'$. This also works for a negative difference, using the Euclidean remainder. The chain rule and (3) now give
$$
 H(X\pm X')-H(X)\ge \sum_{i<n}\mathbb E[h(t_i^2)-h(t_i)]
 \ge\frac1{2\ln 2}\sum_{i<n}\mathbb E[h(t_i)-1+t_i]_+^2.
$$
Jensen gives (1). Under the hypotheses of (2) the first $n$ bits determine $X$, so the support bound on $H(X\pm X')$ finishes the proof.

### Stability information

If the left side of (1) is $o(n)$, then outside $o(n)$ positions, $|t_i|$ is close in probability to either zero or one. Even the choice between those two types can be made from the date alone, apart from a vanishing average error probability. Indeed
$$
 \mathbb E[h(t_it_i')-h(t_i^2)]\ge\frac{\operatorname{Var}(t_i^2)}{2\ln2}
$$
by the same series, so the sum over dates of $\mathbb E(t_i^2)(1-\mathbb E(t_i^2))$ is $o(n)$. In a saturating family in (2) with $\epsilon=o(1)$ and exponent tending to $\rho$, the deterministic bits of **parity** must overwhelmingly be ones. Each fair date accounts for half a zero in expectation, already using the whole available budget. These assertions follow by choosing the date type via $\mathbb E(t_i^2)\ge1/2$ and applying continuity of $h$ and Cauchy–Schwarz on each type.

## 2. Sharpness and a longer-horizon obstruction

For every fixed $1\le\lambda<1/(1-\rho)=3.81\ldots$, there are arbitrarily large $n$ and sets $B$ in some interval of $2^n$ nonnegative integers such that
$$
 \begin{split}
  &|\gamma J_i(x)-i|=o(n)\quad(0\le i\le \lceil\lambda n\rceil,\ x\in B),\\
  &|B|\ \ge\ 2^{(1-(1-\rho)\lambda)n-o(n)},\qquad
  |B\pm B|\le 2^{o(n)}|B| .                                  \tag{4}
 \end{split}
$$
The $o(n)$ in the first line is uniform. At $\lambda=1$ this attains (2) even with balance at **every** date. Taking the starts in $[2^n,2^{n+1})$ in that case also keeps the entire trajectories in $[2^{n-o(n)},2^{n+o(n)}]$ through date $n$. For larger $\lambda$ the location of the interval in (4) is uncontrolled. A translated interval matters here.

### Construction

Take $b=\lfloor\sqrt n\rfloor$, and round $\lceil\lambda n\rceil$ up to a multiple $m$ of $b$. Let $a$ be the nearest even integer to $\rho b$. In each block of $b$ parity symbols allow all words of length $a$ with $a/2$ ones and all prefix counts within $a^{2/3}$ of half the prefix length. Follow this by $b-a$ ones. There are $2^{a-o(b)}$ choices independently in each block. For instance the central binomial coefficient is at least $2^a/(a+1)$ and the fraction of unrestricted words violating a prefix test is at most $2a\exp(-2a^{1/3})$ by the fair-coin tail bound. Full blocks have weight $q=b-a/2=b/\gamma+O(1)$, so every prefix of the full word has discrepancy $O(b+m/b)=o(n)$.

For any word $w$ write $C(w)=2^{|w|}T^{|w|}(x)-3^{J_{|w|}(x)}x$ on its residue class. Each word of length $m$ occurs on exactly one class modulo $2^m$ by the bit bijection above. An allowed initial part $u$ of length $a$ has
$$
   C(u)=\sum_{0\le j<a:\ u_j=1}
                    2^j3^{a/2-J_{j+1}(u)}
          \ \le\ a\,2^{a+O(a^{2/3})}
$$
where $J_{j+1}(u)$ denotes the prefix weight. This follows from $j+\gamma(a-j)/2\le a$. Thus $C(u1^{b-a})$ lies in a translate of $3^{b-a}$ times an integer interval of size $2^{a+o(b)}$, since
$C(uv)=3^{J(v)}C(u)+2^{|u|}C(v)$.
For any fixed number of summands with either signs, the corresponding sums of block offsets have at most $2^{a+o(b)}$ possible values too.

Let $A\subset[0,2^m)$ be the set of least residues for the full words. It has size $2^{\rho m+o(m)}$. The full offset is the sum of the block offsets with **fixed integer coefficients**. The input modulo $2^m$ is $-3^{-qm/b}$ times this offset. Hence every fixed signed sum of copies of $A$ has size at most $2^{\rho m+o(m)}$, first modulo $2^m$, then in the integers by the bounded number of lifts.

Partition $[0,2^m)$ into intervals of length $2^n$, of which $K\le2^{m-n}$ meet $A$. Take $B$ in a most populated interval. Then $|B|\ge |A|/K$. From at least $K/3$ occupied intervals with indices equal modulo three, choose one translate each in $A$. The translates of $B\pm B$ by these representatives are disjoint, by the bound on the diameter of $B\pm B$. Consequently
$$
   |B\pm B|\le 3|A+B\pm B|/K\le 2^{o(n)}|A|/K\le 2^{o(n)}|B|.
$$
This proves (4). For the asserted location at $\lambda=1$, one may instead take $m=n=b^2$, then translate $A$ by $2^n$. The prefix identity
$T^ix=2^{\gamma J_i-i}(x+\sum_{j<i:e_j=1}2^j3^{-J_{j+1}})$
and uniform discrepancy give the stated size range.

## 3. Interpretation for the rank approach

* [PR 266, Hereditary](https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Hereditary.md) obtains an energy gain on **every** subset in a fixed factor strip via a missing word at a bounded length. The analogous statement with a uniform power gain over all subpower strips through one bit length is false. By Cauchy, (4) gives pair energy at least $|B|^4/|B-B|=|B|^{3-o(1)}$. There is no conflict because the allowed factor in (4) can grow.
* [PR 264, Boxes](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Boxes.md) uses a sufficiently long fixed multiple of the bit length. Its translated-interval setup is precisely where $\lambda>1$ in (4) has force. In particular, no uniform exponent strictly below $1/2$ for all such starts can work for $\lambda\le 1/(2(1-\rho))=1.90\ldots$. This says nothing about larger multiples or the special case of consecutive dates.
* The local alphabet can be large because the contracting fair part contributes half-ones at full binary entropy and the rising tail contributes pure ones at zero entropy. Measuring the average branch deficit alone misses this separation of scales. A rank argument using additive expansion must either reach beyond the one-height alphabet, exploit bounded runs or exploit the fact that consecutive dates lie on the **same** path. The example pays no stationarity condition.

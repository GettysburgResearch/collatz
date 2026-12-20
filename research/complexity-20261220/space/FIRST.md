# Exact communication lower bounds for the first strict descent

**Proposed written proof, 20 December 2026.** On a positive $n$-bit input let
$$
 T(x)=\begin{cases}x/2 & x\text{ even},\\(3x+1)/2 & x\text{ odd},\end{cases}
 \qquad G_n(x)=\mathbf1\{T^j(x)<x\text{ for some }1\le j\le n\}.
$$

For every sufficiently large $n$ there is a cut between consecutive binary digits for which the low-versus-high communication matrix of $G_n$ contains an identity submatrix of order
$$
                       2^{n/48-O(\log n)} .
$$
On **every** input in that submatrix all positive times before a common $t\in[n-5,n-1]$ are strictly above the start. On the diagonal the first descent is at $t$. Off the diagonal there is no descent through $n$.

Consequently exact deterministic interactive communication requires at least $n/48-O(\log n)$ bits. Under [the same machine conventions as the parity problem](STREAM.md), $p$ full passes with $S$ bits of state require $p(S+1)=\Omega(n)$. A single two-way sequential input head needs $T_{\rm run}(S+1)=\Omega(n^2)$. These are **exact** bounds. The identity submatrix alone gives no such lower bound for protocols allowed bounded error.

## 1. Pick a deadline with a short amount of slack

Write $\alpha=\log_2 3$. Take $m=\lfloor(n-1)/\alpha\rfloor$. For at least one $s\in\{m,m-1,m-2\}$ the fractional part $\{\alpha s\}$ lies in $(0,1/2]$. Indeed the successive fractional parts increase modulo one by $2-\alpha\in(2/5,1/2)$, so if the first exceeds $1/2$ the first wrap occurs within two steps and lands below $1/2$. For large $n$ all choices are positive and $\alpha$ is irrational. Put
$$
   t=\lfloor\alpha s\rfloor+1,\quad b=n-t,\quad
   R=3^s/2^t.
$$
Then $1\le b\le5$ since $t>n-1-3\alpha$, and $1/2<R\le1/\sqrt2$.

Set $D=192\lfloor n/1536\rfloor$, $h=2D$, and $k=t-h$. Here $D=n/8+O(1)$ is divisible by 64 and 12. The cut is after the low $k$ bits. We shall use initial words of length $k$ with exactly $s$ odd departures. The final $D$ positions of such a word will vary.

## 2. Two collections of terminal words

For a binary parity word $w$ of length $D$, with $u$ ones, let $C(w)$ be its additive numerator, so
$$
                 2^D T^D(z)=3^u z+C(w)
$$
when $z$ realizes $w$. Appending a bit $e$ at position $i$ starting from zero replaces $C$ by $3^e C+2^i e$. Thus $0\le C(w)\le3^D-2^D$. At fixed $u$, distinct words have distinct $C$ even modulo $2^D$. Indeed the residue of $z$ modulo $2^D$ is determined by $C$, and low bits and parity words correspond bijectively. The bijection follows by flipping each next input bit, which changes the corresponding parity by an odd multiplier.

Use the following two families, each with a fixed $u$ within that family.

**Family A.** Concatenate $D/64$ blocks of 64 bits with 32 ones each. Then $u=D/2$ and there are more than $2^{15D/16}$ words, since $\binom{64}{32}>2^{60}$. Moreover $C(w)\le C_* 2^D$ for an absolute constant $C_*$. Each block contracts by $3^{32}/2^{64}<1$ and has additive term bounded by $(3/2)^{64}$, so a geometric series suffices.

**Family B.** Use an arbitrary balanced word of length $D/6$ and append $5D/6$ ones. Then $u=11D/12$ and there are at least $2^{D/6}/(D/6+1)$ words by the largest binomial coefficient. The distinct $C(w)$ have spacing at least $3^{5D/6}$ by appending the common suffix. In particular that spacing exceeds $2^{5D/4}$ because $\alpha>3/2$.

Prepend to each word, independently for each family, the same initial run of $s-u$ ones followed by $k-D-(s-u)$ zeros. These lengths are nonnegative for large $n$. Indeed $s=n/\alpha+O(1)$, $u\in[D/2,D]$ and $t-s=(1-1/\alpha)n+O(1)>(5/2)D$. The multiplier ignoring additive terms after $k-D$ steps is
$$
        3^{s-u}/2^{k-D}=R\,2^{h+D}/3^u .
$$
Even after another $D$ halvings this exceeds $2^{2D-1}/3^D>1$ for large $n$. The initial run increases strictly and the zero run decreases to its final multiplier. Therefore **every positive-time multiplier through the cut exceeds one**. This argument applies to all high-bit completions.

## 3. Why the residues cannot concentrate in both families

Let $a_w\in[0,2^k)$ realize the length-$k$ initial parity word and put $r_w=T^k(a_w)$. Within either family write $a_w=a_0+2^{k-D}v_w$, with common $0\le a_0<2^{k-D}$ and distinct $0\le v_w<2^D$. Put $z_0=T^{k-D}(a_0)$. The parity lifting formula gives
$$
                 2^D r_w=3^u z_0+3^s v_w+C(w).               \tag{1}
$$
The constants $a_0,z_0,u$ may differ between families. The coefficient $3^s$ is identical.

For any collision $r_w\equiv r_{w'}\pmod{2^h}$ **within** one family, the difference pair $(v,C)=(v_w-v_{w'},C(w)-C(w'))$ has $v\ne0$ and
$$
                 3^s v+C\equiv0\pmod{2^{D+h}}.              \tag{2}
$$
Any two such pairs, even if obtained from different families, have determinant divisible by $2^{D+h}$ and of absolute value less than $2^{D+1}3^D<2^{D+h}$. Hence they have a single common rational slope $C/v=\eta$. If there is no collision the conclusion below is immediate.

* If $|\eta|\le2^{D/4}$, no collision is possible within B. A difference there satisfies $|C|>2^{5D/4}$ but $|v|<2^D$.
* If $|\eta|>2^{D/4}$, each residue class in A has all its $v_w$ in an interval of length at most $C_*2^{3D/4}$. Since these are distinct integers, at least $\gg2^{(15/16-3/4)D}=2^{3D/16}$ different residues occur.

Thus there are at least $2^{D/6-O(\log D)}$ distinct residues $r_w$ modulo $2^h$ in a single family, each with a concrete low input $a_w$. The determinant argument avoids assuming any distribution of middle binary digits of powers of three.

## 4. An identity submatrix

The set of residues modulo $2^h$ giving fewer than four odd departures in $h$ steps has size $\sum_{i=0}^3\binom hi=O(h^3)$ by parity coding. From the preceding residues retain a subset such that **both signs** of every nonzero difference avoid that set. Greedily choosing a point removes at most $O(h^3)$ points including itself, preserving $2^{D/6-O(\log D)}$ elements.

For each retained $w$ take the column
$$
       q_w=2^{h+b-1}+(-3^{-s}r_w\bmod 2^h),
$$
using the least nonnegative residue. Since $b\ge1$, this has exactly $n-k=h+b$ bits and the columns are distinct. The cut value on $x=a_w+2^k q_{w'}$ is
$$
              T^k(x)=r_w+3^s q_{w'}\equiv r_w-r_{w'}\pmod{2^h}.
$$
Every such input stays strictly above $x$ until time $t-1$ inclusive, since even $h-1$ additional halvings leave multiplier $2R>1$ after the cut.

On the diagonal all $h$ additional steps are halvings. The endpoint is $R x$ plus an additive term at most $(3/2)^s-1$ by counting contributions backward through the odd steps. As $x\ge2^{n-1}$, $s\le n$ and $R\le1/\sqrt2$, this is strictly below $x$ for large $n$. Off the diagonal there are at least four additional odd steps, so even after $b$ further halvings the multiplier is at least $R3^4/2^b>81/64>1$. This proves the identity claim.

## 5. Machines and limitations

The rank of the identity gives the deterministic communication bound by the monochromatic rectangle argument. Even if $\lfloor n/100\rfloor$ high positions of the low word are required to have a fixed common pattern, pigeonholing retains an identity of order $2^{\Omega(n)}$ by keeping matching rows and columns. These known positions form a spacer for the sequential-head argument of [STREAM §5](STREAM.md#5-sequential-input-consequences). A worst-case lower bound does not imply a typical-input lower bound.

[rStation paper 373](https://rstation.ai/problems/collatz/papers/373) uses distinguishable digit concatenations for first hitting **one**. The condition here is the first drop **below the original input**, with input length tied to the deadline. [The separate NC¹ reduction](../descent/Collatz_first_descent.md) uses permutation blocks. Neither the complexity reduction nor the prediction hardness draft is used in this proof.

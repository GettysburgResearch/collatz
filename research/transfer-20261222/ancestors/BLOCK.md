# An exact binary-degree obstruction from tripling blocks

**PROPOSED.** For every nonconstant label $f$ invariant under positive shortcut Collatz, with values in $\mathbb F_2$, let $d_n$ denote its exact multilinear degree on the integers of binary length $n$. Then
$$
                        d_n\ge (2/7)n-O_f(1).                        \tag{1}
$$
In particular this holds for the eventual hit-at-1 bit if Collatz fails. The argument strengthens [Cubes §1](CUBES.md) in characteristic two. It uses a small finite certificate.

## 1. Certificate

Write $B=21,\ D=6$. There is a finite set $S$ of 12,784 nonnegative integers including zero with the following properties.

1. $3a<2^B$ on $S$.
2. For every nonzero $a\in S$, $T^B a=T^B(3a)$ and $Q_B(a)=1+Q_B(3a)$, where $Q$ counts odd departures.
3. The binary sum of any monomial of degree less than $D$, including the constant, vanishes separately on the two sets of $B$-bit strings $S$ and $3S$.

The complete set appears in [offsets.txt](offsets.txt). Run [certificate.py](certificate.py) with assertions on. It checks the two trajectories at every nonzero offset and all 55,792 monomial sums, including both constants. To obtain a set, take the positive offsets satisfying the first two tests. Give each one a column of the two lists of monomial evaluations. Solve over the binary field for a subset summing to the column at zero, then add zero. Checking a supplied subset suffices.

## 2. Tensor powers

For any positive $v$, the affine form of the shortcut on a fixed parity word gives
$$
                 T^B(a+2^B v)=T^B(a)+3^{Q_B(a)}v.
$$
Thus $a+2^B v$ and its triple meet after $B$ shortcuts for every nonzero $a\in S$. For the zero offset both simply halve $B$ times.

For $k$ independent offsets $a_0,\ldots,a_{k-1}\in S$ let
$$
             X=2^{Bk}v+\sum_{i<k}2^{Bi}a_i,\qquad Y=3X.
$$
Then
$$
                 \sum_{S^k} (f(X)+f(Y))=f(v)+f(3v).
$$
Indeed the first nonzero offset merges the pair. Only the zero vector contributes. By condition 1, tripling produces independent blocks $3a_i$ without carries between blocks. Each monomial on either octave of total degree below $Dk$ has degree below $D$ on at least one block. Hence its sum vanishes by condition 3, even with the leading bits fixed as here.

There exists $v$ with $f(v)\ne f(3v)$. Otherwise the set of integers with label $f(1)$ is closed under tripling. The elementary induction of Cubes §1 then makes that label constant on all positive integers. Therefore the larger degree on these two octaves is at least $Dk$. Degree on octaves is nondecreasing since $f(2x)=f(x)$ restricts a longer octave to its even subcube. Taking $k=\lfloor(n-b(3v))/B\rfloor$, with $b$ binary length, proves (1).

The test uses exact parity cancellation. It gives no constant lower bound for the fraction of errors under random inputs.

## 3. An unconditional bound for a finite table

Let $G_{n,L}$ be the bit on **all $n$ raw bits** asking whether the represented positive integer reaches 1 by $L$ shortcuts. Leading zeros are allowed and the value at zero can be chosen arbitrarily. Then, unconditionally,
$$
                         \deg_{\mathbb F_2} G_{n,n}\ge 6\lfloor(n-6)/21\rfloor .
$$
Take $v=21$, $3v=63$, which first hit 1 after 6 and 68 shortcuts respectively by direct iteration. Put $k=\lfloor(n-6)/21\rfloor$ for $n\ge6$. Both $X,Y$ fit in the table and have exactly the same deadline. Every nonzero control vector causes a merger by step $Bk$. If one input hit 1 before the merger, both are already in the cycle $\{1,2\}$ there and both hit by step $Bk+1$. Otherwise the common tail gives identical finite answers. On the zero vector just halve $Bk$ times. The spare $n-Bk$ steps number between 6 and 26, so the answers differ. The same monomial-sum argument applies.

If Collatz fails, then **uniformly for every $L\ge n$**, the degree of $G_{n,L}$ is at least $(2/7)n-O(1)$. Indeed take a fixed differing pair $v,3v$ for the eventual hit bit as in §2. Fix $R\ge b(3v)$ greater than the hitting time of the member that reaches 1, and put $k=\lfloor(n-R)/B\rfloor$ for $n\ge R$. At least $R$ steps remain at the zero control, giving distinct answers even with an arbitrarily extended deadline. This consequence uses no approximation of an infinite label by a finite one on random inputs.

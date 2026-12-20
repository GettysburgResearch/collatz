# A linear-cost inner product inside one Collatz prediction bit

**Proposed proof, 20 December 2026.** Let $T(x)=x/2$ on even integers and $T(x)=(3x+1)/2$ on odd integers. An input $X$ has $n$ bits with leading bit one. Let
$$
                     F_n(X)=T^n(X)\bmod2 .
$$
For all large $n$ the following bounds hold.

| Task, worst case | Bound |
|---|---|
| Two-party communication of $F_n$ across a suitable contiguous cut | $\Theta(n)$ bits, even with public randomness and bounded error |
| Quantum communication across that cut | $\Theta(n)$ qubits, even with prior entanglement and bounded error |
| Uniform real polynomial approximation of the sign $(-1)^{F_n}$ to any fixed error below 1 on the Boolean input domain | Degree $\Theta(n)$ |
| Random-access query complexity for $F_n$, classical or quantum, bounded error | $\Theta(n)$ bit probes |
| Sequential passes $p$ with $S$ bits of state, bounded error | $p(S+1)=\Omega(n)$ |
| One two-way sequential input head with $S$ work bits, bounded error | $T_{\rm run}(S+1)=\Omega(n^2)$ |

Bounded error means probability of error at most $1/3$ **on each input**. See [STREAM](STREAM.md) for the machine conventions. These are unconditional lower bounds for reading or communicating about input bits. They do not force sequential Collatz iteration, rule out shallow circuits, or bear directly on eventual convergence.

The two ingredients are an elementary inverse construction and three of [Tristan Stérin's permutation blocks](https://tristan.st/computing_with_collatz/a5-constants.txt). In particular the argument needs neither an unverified logspace-hardness draft nor Barrington's theorem. The key property is that an entire program can be loaded as a **sum of two locally computed integers**, one per party.

## 1. Cyclic sums with a fixed leading digit

Let $h=59\lfloor n/(6\cdot59)\rfloor$, $k=n-h$, $\ell=\lfloor n/8\rfloor$, $M=2^h$, and choose the least $s$ with $3^s\ge 4M\cdot 2^\ell$. For all sufficiently large $n$, $4s\le k$. For residues $r,z\bmod 2M$, put
$$
                       K(r,z)=(-1)^{T^h(r+z)} .
$$
This is well-defined because adding $2^{h+1}$ preserves all $h$ departures and changes the endpoint by an even integer.

We recall [the direct construction](STREAM.md#1-a-full-translate-matrix-inside-inputs-with-their-leading-bit-fixed). Bob, given $z$, chooses $q=M/2+(3^{-s}z\bmod M/2)$. He sends $j\in\{0,1,2,3\}$ with $3^s q-z\equiv jM/2\pmod{2M}$. Alice chooses $0<v<4M$ prime to three in the class $r-jM/2\bmod 2M$. Starting from $v$ she takes $s$ inverse odd steps, each preceded by $e\in\{0,1,2,3\}$ doublings, keeping each inverse odd result integral and prime to three. This is possible since the two $e$ giving $2^e v\equiv2\bmod3$ differ by two, so at most one has $2^{e+1}v\equiv1\bmod9$. Pad with doublings at the end to $k$ steps. The resulting $a$ satisfies
$$
   0<a\le 2^k v/3^s<2^{k-\ell},\qquad T^k(a+2^k q)=v+3^s q .
$$
Thus $X=a+2^k q$ is an ordinary $n$-bit input, with a known spacer of $\ell$ zero bits between the parties' bits. Its predicted sign is $K(r,z)$. The extra communication cost is two classical bits. Later we also use that, conditional on a fixed $j$, all low bits are functions of Alice's input alone and all high bits are functions of Bob's alone.

## 2. A controlled involution

Use $d=(0,1,3,7,10)$, $B=2^{59}$, $A=3^{34}$. Let $g_0$ be the identity, $g_1=(0\ 1\ 2)$ and $g_2=(0\ 1\ 2\ 3\ 4)$ in cycle notation. For $i\in\{0,\ldots,4\}$ and any nonnegative integer $u$ we use
$$
            T^{59}(r_g+Bu+d_i)=w_g+Au+d_{g(i)} .
            \tag{1}
$$
The [three rows and their arithmetic check](../descent/Collatz_first_descent.md#2-the-finite-input-from-st%C3%A9rin) are sufficient. At $u=0$ this takes just 15 sequences of 59 steps, each with 34 odd departures. Increasing $u$ preserves those parities, proving (1).

Words below apply permutations **left to right in time**. Word $1$ has inverse $11$. Word $21122$ acts by $(0\ 2)(1\ 3)$ and is its own inverse. For an Alice bit $x$ and Bob bit $y$, use four words in order.

| Word | Controller |
|---|---|
| $1$ | $x$ |
| $21122$ | $y$ |
| $11$ | $x$ |
| $21122$ | $y$ |

If the controller is zero replace every letter of its word by $0$, preserving total length 13. The resulting transformation is the identity if either bit is zero. With both bits one it is $(0\ 1)(2\ 3)$, by substitution. Repeat this 13-letter program for each pair of bits in $x,y\in\{0,1\}^d$, now writing $d$ for the inner-product dimension rather than the offset list. Take $d=\lfloor h/(13\cdot59)\rfloor$ and fill any remaining positions through $m=h/59$ letters with identity letters. Starting in state zero, the final state is
$$
                       \mathrm{IP}_d(x,y)=\sum_i x_i y_i\bmod2 .
$$

## 3. Load the program by addition

Write $g_1',\ldots,g_m'$ for the programmed letters, and $C=BA^{-1}\bmod 2M$. A starting anchor in the residue class
$$
      a_* = \sum_{i=1}^m C^{i-1}\big(r_{g_i'}-Cw_{g_i'}\big)
                              \pmod{2M}                            \tag{2}
$$
ends at an even anchor plus the offset for the final state. Indeed require an even final anchor, then work backward modulo increasing powers of two. If the next anchor must equal $b\bmod 2^j$, choose $u\equiv A^{-1}(b-w_g)\bmod 2^j$, so the preceding anchor is $r_g+Bu\bmod 2^{j+59}$. Expansion yields (2). All nonnegative representatives in each required class work, taking $0\le r_g<B$. The two possible final offsets are 0 and 1.

Each term of (2) depends on at most one party. Assign fixed terms to Alice. Their two local sums $r(x),z(y)$ give
$$
                    K(r(x),z(y))=(-1)^{\mathrm{IP}_d(x,y)}.       \tag{3}
$$
These maps are injective because all rows and columns of the right-hand side are distinct. This special set of translates coexists with [the small entropy of the unweighted full spectrum](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/ENTROPY.md). A rare hard submatrix need not carry substantial mass under uniform sampling.

## 4. Communication and sequential time

Let $H$ be the sign matrix on the right of (3), of order $N=2^d$. Orthogonality of its rows gives $H H^\top=NI$, so its operator norm is $\sqrt N$. A deterministic $b$-bit protocol with fixed sign at each leaf partitions the matrix into at most $2^b$ rectangles. On each rectangle the absolute sum of $H$ is at most $N^{3/2}$ by the operator norm. Randomizing preserves this correlation upper bound after multiplying by $2^b$. Pointwise error $1/3$ requires correlation sum at least $N^2/3$. Therefore $b\ge d/2-O(1)$, allowing a final output bit. The two extra bits for the cyclic reduction do not affect the order.

For a fixed-schedule quantum protocol with arbitrary finite prior entanglement, the expected sign matrix of a $b$-qubit protocol has trace norm at most $4^bN$ by [the product-operator argument](STREAM.md#3a-quantum-variant). Its correlation with $H$ is at most $4^b N^{3/2}$ by trace norm duality. Hence $b\ge d/4-O(1)$. Communicating all the input bits gives the linear upper bounds.

In $p$ sequential passes, at most $2p$ transfers of the state simulate the machine between the parties. For one two-way input head, one party can simulate the known spacer until entry to the other party's bits. Each additional transfer costs at least $\ell$ head moves. This gives the two sequential claims as in [STREAM §5](STREAM.md#5-sequential-input-consequences).

## 5. Polynomial degree and arbitrary probes

Suppose a real polynomial $P$ of degree $D$ satisfies $|P(X)-(-1)^{F_n(X)}|\le\epsilon<1$ on all canonical input strings, with $\epsilon$ fixed. Multilinearize it on bits. For each of the four possible messages $j$ in §1, substitute the low bits $a_j(r(x))$ and the high bits $q(z(y))$. Every monomial becomes the product of a function of $x$ and a function of $y$. Multiply each resulting matrix by the column mask selecting exactly the $y$ that lead to this message. Summing the four matrices gives a pointwise approximant to $H$ of rank at most
$$
                         4\sum_{i\le D}\binom ni .
$$
A rank-$u$ approximant to $H$ has squared Frobenius error at least $(N-u)N$ since all singular values equal $\sqrt N$. Thus this rank must be at least $(1-\epsilon^2)N$. As $d=\Theta(n)$, the binomial bound $\sum_{i\le D}\binom ni\le (en/D)^D$ for $1\le D\le n/2$ forces $D=\Omega(n)$. Degree $n$ always suffices by multilinear interpolation.

A classical decision tree of depth $q$ has a degree-$q$ output polynomial by writing the indicators of its leaves. Averaging over coins preserves the degree. With the standard quantum bit oracle, each query increases the degree of each state amplitude by at most one (the oracle is affine in individual bits), while input-independent unitaries preserve the degree bound. The expected output sign therefore has degree at most $2q$ by squaring amplitudes. Bounded error on each input approximates its sign to error at most $2/3$. Both query models require linearly many probes, with the matching upper bound obtained by reading the input. This concerns access to input bits and gives no lower bound on extra arithmetic work after they are known.

## Verification

Run `python3 check_communication.py` and `python3 check_inner.py` from this directory. The first checks 21,840 entries of small full translate matrices and modular rank witnesses, 60 instances of [the martingale disagreement identity](STREAM.md#4a-a-comparison-of-two-fixed-shifts), and 2,592 pairs of inputs for [the separate exact first-descent lower bound](FIRST.md). The second checks the controlled permutation and additive encoding, including the leading digit and spacer, against direct integer iteration. Neither finite test is a verification of asymptotic complexity.

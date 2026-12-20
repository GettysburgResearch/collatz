# Boolean computation at the critical Collatz slope

**PROPOSED.** 20 December 2026. The new ingredient is a five-state return with an arbitrarily long joint ascent. [Lean](Return.lean) checks its arithmetic for all lifts and lengths. The combined 59-step instruction and return, the prefix tests, their meaning and their stability on lifts are also checked there. The circuit argument below is on paper. [Exact replay and encoder](critical.py).

Use $T(2x)=x,\ T(2x+1)=3x+2$, $Q_j$ odd departures through $j$ steps, $\lambda=\log_2 3$, $n$ the binary length of an ordinary positive input $X$ without leading zeros. Write $\tau$ for first strict descent below $X$. The critical slope is $1/\lambda$.

**Claim.** Each of the following remains $\mathrm{NC}^1$-hard by nonuniform $\mathrm{TC}^0$ many-one reductions on inputs satisfying
$$
  \big|\lambda(Q_j-Q_i)-(j-i)\big|<80\qquad(0\le i\le j\le n).
$$

* Parity of $T^n(X)$.
* Whether $\tau\le n$. For this reduction $t=n-1$, every $1\le j<t$ has $X<T^j(X)<2^{76}X$ and the cases are
  * yes, $\tau=t$ and $X/2<T^t(X)<4X/5$,
  * no, $2^{56}X<T^t(X)<2^{76}X$ and $\tau>t+56$.

The bound holds on **every window**, independently of the size of the computation. The height gap here is constant. An exponential-in-$n$ relative gap would contradict the window condition. The encoder uses no pending logspace switch result. The [previous gap construction](https://github.com/GettysburgResearch/collatz/blob/6f2276043280d001087592199764d5c88476a0fc/research/complexity-20261220/descent/Collatz_first_descent.md) of PR 248 put a linear-length ascent before a contracting computation. Here the initial ascent is just 60 steps, and even the computing part stays in a fixed band. The [earlier balanced construction](https://github.com/GettysburgResearch/collatz/blob/6f2276043280d001087592199764d5c88476a0fc/research/complexity-20261220/programs/BALANCED.md) targets a different slope, $1/2$, and a different hardness class.

## 1. A return with adjustable drift

Use Stérin's offsets $d=(0,1,3,7,10)$ numbered from zero. A row $(k,s,r,w,g)$ has
$$
 T^k(r+2^k H+d_i)= w+3^s H+d_{g(i)},\qquad Q_k=s
$$
for each label and all integers $H$. Indeed increasing a start by $2^k H$ changes step $j\le k$ by $2^{k-j}3^{Q_j}H$, preserving all departure bits through step $k$.

Here are two small tables. Let $h=(0,10,24,17,7)$ and $P=(4,1,0,2,3)$ in **image notation**. Set $R=227173386544968089795$, $V=252657212304059462359$. For every $i$,
$$
\begin{array}{lll}
 T^{131}(-90251439+d_i)=-1, & Q_{131}=66+h_i,\\
 T^{68}(3^{h_i}R-1)=V+d_{P(i)}, & Q_{68}=43-h_i .
\end{array}
$$
The first table was found by checking small negative translates for joint entry into $-1$ with distinct even counts before entry. For the second I searched forward on sorted affine forms $3^{g_i}Z+c_i$, fixing one low bit of $Z$ at a time, retaining tuples with small exponent spread and dropping collisions. The word of chosen **current least-exponent anchor** parities (ties by lowest intercept) was
~~~text
01010111001111111100100111110011100111011111111001101110010100111111
~~~
Only the two displayed table identities are needed.

Fix any $l\ge0$. Lift the first table by $2^{131+l}u$. Its outputs become $-1+2^l3^{66+h_i}u$. Thus every arm rises through $l$ odd steps to $-1+3^{66+l+h_i}u$ on a positive lift. Take
$$
  3^{66+l}u=R+2^{68}v .
$$
The second table now gives $V+3^{43}v+d_{P(i)}$ with total odd count $109+l$ on **each** arm. This is [return_five](Return.lean), including signed lifts. Taking the least nonnegative $u$ in that class gives a row
$$
  (199+l,\ 109+l,\ -90251439+2^{131+l}u,\ V+3^{43}v,\ P).
$$
Its anchor is in $[0,2^{199+l})$ since $R$ is odd. The negative integer in the proof merely specifies low bits.

## 2. All five-state instructions at bounded discrepancy

Use three rows of [Stérin's table](https://github.com/tcosmo/computing_with_collatz/blob/b224f76c1746dd23dfc081a1c21a4e3a6c291e90/NC1/a5-constants.csv) with $(k,s)=(59,34)$ and images $01234,12034,12340$. In each letter do one such row followed by the return with $l=53$ or $54$. Its permutation is independent of $l$. Six letters suffice for every even permutation. To check, start with the identity and form all products by appending one of the three choices. The successive set sizes are $3,8,19,41,57,60$ and the last products are even. Thus the [Barrington program theorem](https://people.cs.umass.edu/~barring/publications/bwbp.pdf) gives a polynomial number of letters, each chosen by a literal or constant, starting from label 0 and finishing at 1 for yes and 0 for no. One can relabel the distinguished point and its nonidentity image by an even permutation. Pad to at least six letters.

Call $\lambda Q_j-j$ the score. The two letter types $(311,196)$ and $(312,197)$ have scores $a=196\lambda-311<0$ and $a+b>0$, where $b=\lambda-1$. Begin with $D_0=60b-36\in[-1,-1+b)$. At each letter add $a$ if the result is at least $-1$, otherwise add $a+b$. This keeps $D$ in the same half-open interval. All tests are comparisons between integer powers. The schedule depends only on position. At letter boundaries the computational score measured from the start of the body is $D-D_0$.

For each of the 30 combinations of letter, length and incoming label, every prefix of that letter has score in $(-32,39)$. This finite assertion is checked in [check_tables](critical.py) by the integer inequalities
$$
  2^{32}3^q>2^j,\qquad 3^q<2^{j+39}.
$$
The check starts each row independently at its specified anchor plus the corresponding offset. The Lean declarations for these computations are `row_prefixes`, `compatible` and `return_prefixes`. Their connection to each prefix of each lifted row is given by `prefix_meaning` and `prefixes_lift`. The lifting identity makes this valid within any program. In particular, the score range in the body has width below $72$.

## 3. Encode without evaluating

For a required terminal anchor $z$ modulo $2^p$, process rows backwards. If a desired anchor after a row is $z$ modulo $M$, a power of two, require the input anchor
$$
  r+2^k((z-w)3^{-s}\bmod M)\pmod {2^k M}.
$$
All row lengths and counts are fixed before any literal is read. Unrolling these affine updates gives a sum of literal-selected constants modulo the final power of two. Explicitly with $B_j=2^{k_j}3^{-s_j}$ in this ring, the sum is
$$
 \left(\prod_j B_j\right)z+\sum_j \left(\prod_{a<j} B_a\right)(r_j-B_j w_j).
$$
Inverse powers of three exist. Modulus changes during substitution are valid because the preceding coefficient supplies the missing factors of two. The bit length of the modulus is polynomial. Iterated addition and the final elementary arithmetic are in nonuniform $\mathrm{TC}^0$ by [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9). This argument never reads the intermediate label.

For parity, choose terminal anchor zero modulo 2. Let $K$ be the body length and $M=2^K$. The body input is prescribed modulo $2M$. Use the six-step padding of [Stérin's logspace draft](https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf). Take a representative $y$ in $[9M/2,9M)$ prime to three, possible among two consecutive representatives. Write $y=9q+c$. Then $M/2\le q<M$. For $c=1,2,4,5,7,8$ take respectively $r=4,8,24,34,49,48$. Direct iteration gives $T^6(64q+r)=9q+c$ in each case. This seed has length $K+6$ and its final parity is the answer. Six extra steps extend the score range by at most six.

## 4. First crossing

Require terminal anchor $-1$ modulo $2^{36}$. Write $z$ for the resulting body input residue modulo $M=2^{K+36}$. Set
$$
 u=3^{-60}(z+1)\bmod M,\quad q=M+u,\quad X=2^{60}q-1 .
$$
Here $0<u<M$ because the initial row's low 59 bits are never all ones. The bit length is $n=60+K+36+1$. The first 60 departures are odd, ending at $3^{60}q-1\equiv z\bmod M$. The body follows. At body boundaries the score measured from $X$ is $36+D\in[35,35+b)$ and inside the body it is between 3 and 75. The last 36 steps all halve on yes and all use the odd branch on no, since the output residues are 0 and $-1$. Thus every positive prefix through $t-1$ has positive score. At $t=n-1$ the multiplier is in $[1/2,3/4)$ on yes and at least $3^{36}/2>2^{56}$ on no. The score is at least $-1$ and below 75 through $t$. Including one more step gives range width below 80.

To pass from multipliers to exact heights, with $a_j=3^{Q_j}/2^j$ one has
$$
 T^j(X)=a_j X+\tfrac12\sum_{i<j,\ T^i X\text{ odd}}a_j/a_{i+1}.
$$
The correction is at most $n2^{80}<X/20$ since $n\ge 1963$, and is strictly positive at $t$. This proves the height bounds. Even 56 further halvings on no cannot descend.

**Boundary.** The construction keeps five alternatives alive. Critical slope does not force simple predictions. It also does not supply arbitrary writable memory. The bounded-window simulator of [PR 248](https://github.com/GettysburgResearch/collatz/blob/6f2276043280d001087592199764d5c88476a0fc/research/complexity-20261220/space/RECORDS.md) gives a logspace upper bound for the promise here since all interval multipliers are bounded. No positive infinite control stream, P-hardness, or counterexample is inferred.

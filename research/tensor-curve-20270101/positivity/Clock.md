# A single unshifted trit on the raw odd clock

**Explore · PROPOSED.** The forward implication below is elementary, with a finite first-drop check. The converse uses the elementary estimate in [Towers](Towers.md). The upper estimate needed for Collatz remains **OPEN**. We use the positivity idea of recovering a loss from a nonnegative difference, inspired by [Paper I, Determination by the limiting loss][price]. Here the loss comes from an ordinary random walk. We assume no arithmetic tensor curve theorem.

[PR 267, Attempts §3][attempts] asks for the unshifted sign $\chi(x)=(x\bmod 3)-1$ with just the ordinary raw clock and original weight $1/x$, including on irregular escapes. [Raw][raw] and [Records][records] pair two adjacent columns. [Bands][bands] changes the weight on escapes. [Path][path] uses a different sign and the shortcut clock. We use the monotone hitting test of Path with the actual clock as boundary. **Telescoping the future minima of a walk gives a uniform lower bound on its loss at that boundary**, even with arbitrarily long gaps. This answers the raw-clock question with a cumulative sum. In particular it gives a lower bound on the sum of positive parts of the individual columns.

## 1. Statement

On positive odd integers put
$$
 g(x)=v_2(3x+1),\qquad Sx=(3x+1)/2^{g(x)},\qquad
 B_n(x)=\sum_{i=0}^{n-1}g(S^ix).
$$
At every $n\ge0$ take the signed row
$$
 d_n(s)=\sum_{\substack{1\le x\le 2^{s+1},\ x\ {\rm odd}\\ B_n(x)=s}}
             \frac{\chi(x)}{x},\qquad
 D_n=\max_{-1\le b\le\lfloor 8n/5\rfloor}\sum_{s=0}^b d_n(s).
$$
The empty prefix has value zero. At positive $n$ one row entry uses exactly one representative per composition of $s$ into $n$ positive gaps. The $s+1$ shortcut parities have ones at the partial sums, including zero and $s$. Each word gives exactly one residue by lifting the input one bit at a time.

If any positive integer fails to reach 1 and $M$ is the least failure, then
$$
 \boxed{\displaystyle
  \liminf_{N\to\infty}\frac1N\sum_{n<N}D_n>\frac{.002}{M}.}       \tag{1}
$$
Only the first trit of the launch and its unmodified total gap occur. We can even replace the maximum by the expectation of a single random cutoff defined in §3 from the clocks of $M$ through date $N$.

If all starts succeed then $D_n\to0$ by §5. The test can also split at $2^s=3^n$ with the same weight on both sides. The upper estimate needed for a proof is a subsequence of the averages tending to zero.

## 2. A one-sided comparison

Let $m_n(s)$ have the same definition as $d_n(s)$ with $1$ in place of $\chi$. Let $m_{n,r}$ restrict $m_n$ to $x\equiv r\pmod 3$. Then
$$
                  m_n+d_n=m_{n,1}+2m_{n,2}.
$$
For every $n$ the array is locally finite, with $m_n(s)\ll 1+s$ for $s\ge0$. All unspecified negative entries vanish. Let $Y=1+2J$, where $\Pr(J=j)=3\cdot4^{-j-1}$ for $j\ge0$. Thus $\mathbb EY=5/3$. Write $P^*h(s)=\mathbb E h(s+Y)$.

For every nonnegative nonincreasing test $h$ of finite support on the nonnegative integers,
$$
 \langle m_{n+1},h\rangle\le
 \langle m_n+d_n,P^*h\rangle+\langle f_{n+1}+e_{n+1},h\rangle .    \tag{2}
$$
Here $f_n$ uses the same row as $m_n$ with weight $1/x-1/(x+1/3)$. For the corrected term, set $y=Sx$, $s=B_n(y)$ and $a=g(x)$. Then
$$
          x=(2^a y-1)/3,\qquad 1/(x+1/3)=3\cdot 2^{-a}/y .
$$
For $y\le 2^{s+1}$ the valid gaps are odd on residue 2 and even on residue 1. Their weights have total factors 2 and 1, with respective laws $Y$ and $Y+1$. Replacing the second by $Y$ increases the pairing. This is where monotonicity removes the shift. The remaining $y$ lie in $(2^{s+1},3\cdot2^{s+1}]$ by the cutoff on $x$. Their corrected terms define $e_{n+1}$. There are two full periods, so with independent $G_i$ of law $\Pr(G_i=a)=2^{-a}$ for $a\ge1$,
$$
      0\le e_{n+1}(u)\le 3\Pr(G_1+\cdots+G_{n+1}=u).
$$
Indeed for a given $a$ use $1/y\le2^{-s-1}$ and twice the composition count at $s=u-a$, also at $n=s=0$ with the empty composition.

## 3. Loss at an irregular boundary

Let $a_n=B_n(M)$. All ordinary shortcut states from $M$ are at least $M$. The elementary check in §4 gives $M\ge2^{26}$ and hence
$$
               a_n\le n\log_2(3+1/M)<1.586 n\quad(n\ge1).
$$
Take independent $Y_i$ of law $Y$, write $W_n=Y_1+\cdots+Y_n$ and $W_0=0$. Fix $N$ and set
$$
 K_n=\max_{n\le j\le N}(a_j-W_j+W_n),\qquad
 h_n(s)=\Pr(s\le K_n).
$$
These tests are decreasing in $s$. By the identity $K_n=\max(a_n,K_{n+1}-Y_{n+1})$, the function $h_n-P^*h_{n+1}$ is nonnegative for $n<N$. Its value at $a_n$ is
$$
 r_n=\Pr(K_{n+1}-Y_{n+1}<a_n).
$$

**Loss lemma.** With no regularity assumption on $a_n$ beyond the displayed bound, $a_0=0$ and $a_{n+1}-a_n\ge1$,
$$
            \sum_{n<N}r_n\ge\tfrac38 (5N/3-a_N).                \tag{3}
$$
In fact put $L_n=\min_{n\le j\le N}(W_j-a_j)$. Then
$$
       L_{n+1}-L_n=(Y_{n+1}-(K_{n+1}-a_n))_+ .
$$
Conditional on $K_{n+1}$, the integer threshold $K_{n+1}-a_n\ge1$ is independent of the next step $Y_{n+1}$. Given a strict crossing, the mean overshoot is at most $2+2\mathbb E J=8/3$ by geometric memorylessness. Thus the expected increment is at most $(8/3)r_n$. Sum and use $L_0\le0$, $\mathbb E L_N=5N/3-a_N$.

At $(n,a_n)$ the mass $m_n$ is at least $1/M$ once $2^{n+1}\ge M$. Subtract (2) from $\langle m_n,h_n\rangle$ with test $h_{n+1}$ in (2), then telescope and use the nonnegative terminal term. We get
$$
 \frac1M\sum_{n<N}r_n-O_M(1)
 \le\sum_{n<N}\langle d_n,P^*h_{n+1}\rangle+
          \sum_{n<N}\langle f_{n+1}+e_{n+1},h_{n+1}\rangle.       \tag{4}
$$
On $s>1.6n$, $h_n(s)\le C\exp(-c(n+s-1.6n))$ uniformly in $N$. Indeed a hit at $j=n+l$ requires a sum of $l$ steps no larger than $1.586 l+1.586 n-s$. Apply an exponential tilt with small negative exponent since $\mathbb EY>1.586$, then sum in $l$. The total error from these positions in all terms of (4) is bounded, since $|d_n(s)|\le m_n(s)\ll1+s$ and $P^*h_{n+1}\le h_n$.

The signed pairing in (4) takes a prefix through the random integer $K_{n+1}-Y_{n+1}$. Clamping it to $[-1,\lfloor1.6n\rfloor]$ therefore costs $O(1)$ in total expectation and bounds the resulting term by $D_n$. The low part of $e_{n+1}$ is summable by the same exponential tilt with $\mathbb E G=2$. For the low part of $f_n$, each fixed successful odd $x$ has $B_n(x)=2n+O_x(1)$, so dominated convergence and §4 give
$$
 \limsup_n\sum_{s\le1.6n} f_n(s)\le
    \sum_{x\text{ odd failure}}1/(3x^2)<.028/M.
$$
Thus (3)–(4) prove (1), since $(3/8)(5/3-1.586)-.028=.00225$.

## 4. Exact finite bounds

[check_floor.cpp](check_floor.cpp) checks first drop for each odd start between 3 and $2^{26}$, enough by strong induction. [check_clock.py](check_clock.py) verifies the constants of [Raw §2][raw], which we rederive for convenience. On a shortcut parity word of length 22 beginning in one let
$$
     h=\min_{0\le i\le22} 3^{Q_i}2^{-i}
$$
with $Q_i$ the odd count in the first $i$ slots. Every odd failure in this residue class has $x\ge M/(1.001h)$ since its first 22 multiplicative corrections have product at most $(1+1/(3M))^{22}<1.001$. Its class has spacing $2^{22}$. The first term and an integral bound for the remaining inverse squares give
$$
 M\sum_{x\text{ odd failure}}\frac1{3x^2}
 \le\frac13\left(\frac{2^{21}}{M}1.001^2\mathbb E h^2+
                    \tfrac12\cdot1.001\mathbb E h\right)<.028.
$$
The mean is over uniform words with first bit one. Rational recursion gives $\mathbb E h<.158$ and $\mathbb E h^2<.091$.

## 5. Converse and the exact split

Use the elementary version of [Towers (5)](Towers.md), which strengthens the uniform trit estimate used in [PR 267, Green (59)][green] and [TritMix][mix]. For clarity, on a dyadic octave $[X,2X)$ its fixed-trit sum norm with marks $(S^k x,B_k(x))$, $k=\lfloor(\log_2 X)/10\rfloor$, is $O_A((\log X)^{-A})$ with harmonic weights on any subinterval. This is the estimate before pushing the retained marks to the synchronized classes. For the rows here any contributing octave has $X\le2^{1.6n+1}$, so $k\le n$. The marks determine $B_n(x)$ and membership in every fully invariant union of components. The cutoff $x\le2^{s+1}$ on octave $[2^l,2^{l+1})$ is precisely $s\ge l$ for odd $x>1$. Therefore the sum norm of the tail from $X$ onwards is uniformly small as $X\to\infty$. Under universal convergence the bounded starts leave the low region, which proves the converse.

One can restrict the prefixes to either $2^s<3^n$ (escapes) or $3^n<2^s\le2^{1.6n}$ (nonstandard cycles). For the former use $n>0$. For each test (1) still holds with $M$ the minimum of the corresponding nonempty family, and it tends to zero when that family is empty. Indeed restrict the proof of (2)–(4) to the family, which is closed under $S$ and all its preimages. The same border bound holds by positivity. Replace membership by the stated region for fixed starts and use the uniform signed tail twice. For a cyclic trajectory the average gap over its cycle is strictly greater than $\log_2 3$ by multiplying the positive affine corrections. On a simple escape,
$$
   B_n(x)-n\log_2 3=\log_2(x/S^n x)+
            \sum_{i<n}\log_2(1+1/(3S^ix))\longrightarrow-\infty .
$$
Here is the short reason for convergence of the correction sum, following [TritBoundary §3][simple]. Count distinct states of a simple shortcut orbit up to $Y$, calling their number $A(Y)$. Apply $j=\lfloor\log_2Y\rfloor$ shortcuts. At most $O(Y^{1-\delta})$ starts up to $Y$ have over $.55j$ odd departures, by parity lifting and a binomial tail estimate. Every other such start maps below $Y/2$ for large $Y$, since the multiplicative term is at most $Y(3^{.55}/2)^j$ and the additive term at most $(3/2)^j$. The orbit is simple, so these images are distinct. Thus $A(Y)\le A(Y/2)+O(Y^{1-\delta})$, giving a convergent reciprocal sum by dyadic summation. This split requires the mixing estimate even for the lower. The unrestricted (1) does not.

## 6. A fixed launch can select a single column

Write
$$
 C_n(x)=
 \mathbf 1_{B_n(x)\le1.6n}\,[d_n(B_n(x))]_+ ,
 \qquad [v]_+=\max(v,0).
$$
In either split test insert also the appropriate side condition on $B_n(x)$.
If the corresponding family is nonempty, some finite set $F$ of **fixed ordinary odd failures** in that family satisfies
$$
 \liminf_{N\to\infty}\frac1N\sum_{n<N}\max_{x\in F} C_n(x)>0 .
$$
Consequently a single fixed $x$ has $\limsup_N N^{-1}\sum_{n<N}C_n(x)>0$.
No effective lower bound independent of $F$ is asserted for these single columns. We need the positive part here.

Indeed fix a launch cutoff large enough that the uniform sum norm of the tail in §5 is below $.001/M$. Below the cutoff, remove the starts outside the family, which eventually leave the tested region. Take $F$ to be the remaining finite set. At large dates any prefix sum is at most $|F|\max_{x\in F} C_n(x)+.001/M$. Columns missed by the starts in $F$ are paid for by the tail. Now use (1), and for the last claim bound the maximum by the sum. Conversely, under emptiness even the maximum over all columns tends to zero by §5.

## 7. Evidence and boundary

Run from this folder using Python 3 and a C++17 compiler.

```sh
c++ -O3 -std=c++17 check_floor.cpp -o /tmp/odd-floor
/tmp/odd-floor
python3 -B check_clock.py
```

The script also checks finite clock transport and the loss inequality on independent test boundaries. These are bounded checks. No estimate here controls cancellation at small launches conditional on their long clocks. In particular an upper on a uniform residue class without conditioning cannot be inserted into (4).

[price]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/I/paper.tex#L18207
[raw]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/Raw.md
[records]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/counts/Records.md
[bands]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/Bands.md
[path]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/counts/Path.md
[attempts]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/Attempts.md
[green]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/Green.md
[mix]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/TritMix.md
[simple]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/TritBoundary.md

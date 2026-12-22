# Decoding an earlier count from one terminal parity function

**PROPOSED.** Let $T(2x)=x$, $T(2x+1)=3x+2$. On ordinary positive n-bit inputs X, consider the single bit $T^n X\bmod 2$. For every fixed $\epsilon>0$ and **every sufficiently large n**, any randomized polynomial over $\mathbb F_2$ computing this bit with pointwise error at most $1/3$ has degree greater than
$$
                        n^{1/2-\epsilon}.                         \tag{1}
$$
Consequently, for every fixed $h\ge1$ and $\epsilon>0$, any randomized depth-h circuit of unbounded AND, OR, NOT and XOR gates meeting the same error requirement has
$$
                         \log S>n^{1/(2h)-\epsilon}                \tag{2}
$$
at every sufficiently large n. These are worst-case bounds, including deterministic exact computation. They give no P-hardness reduction. The ingredients are the proposed arithmetic theorem [Rows](../ROWS.md), [Parity §1](../PARITY.md) based on [Anthropic 207][A], and the quarter-period case of [Peak §3](../PEAK.md). The decoder and a short string of forced even departures avoid a spectral list or a limit law.

## 1. The decoder

Let $Q_i(z)$ count odd departures before i, and $f_i(z)=(-1)^{T^i z}$. The first i parities depend only on the lowest i digits and
$$
             T^i(z+2^i v)=T^i z+3^{Q_i(z)}v .                     \tag{3}
$$
Thus $f_i$ has period $2^{i+1}$ and changes sign under translation by $2^i$.

Fix
$$
       l=\lceil\log_2(n+1)\rceil+3,\quad R=2^{l+1},
       \quad m=\lfloor n/4\rfloor,\quad p=n-m-l .
$$
For a known nonnegative r, the R values
$$
                 f_l(z+3^{r+q}v),\qquad 0\le v<R,                 \tag{4}
$$
determine **both** $0\le q\le m$ and z modulo R. The proof uses only antiperiodicity.

Indeed an affine permutation $g(v)=av+b\bmod R$ preserving $f_l$, with $a\equiv1\bmod4$, has to be the identity. If some v moves with $e=v_2(g(v)-v)\le l$, each squaring of g increases that valuation by exactly one until l is reached, since the displacement of $g^2$ equals $(a+1)(g(v)-v)$ and all squared slopes still equal one modulo four. Then $g^{2^{l-e}}$ moves v by $2^l$ modulo R, impossible. For any odd slope, the square of a preserving map therefore has identity slope modulo R.

Two identical tables give a preserving map with slope $3^{q'-q}$ by changing variables in the first table. Hence $3^{2(q'-q)}=1\bmod R$. The order of three is $2^{l-1}$ by $v_2(3^{2^s}-1)=s+2$ for $s\ge1$, proved by squaring. Thus $2^{l-2}\mid q'-q$, forcing equality. The remaining translation is the identity by the first argument. This proves the decoder. There are only $(m+1)R=O(n^2)$ legal tables. Any Boolean predicate of the decoded pair can be computed on these tables as an OR of at most this many exact pattern matches, each an AND of R literals.

## 2. Obtaining a full table from ordinary launches

Let $m\le r<2m$ be chosen later. Put $B=m+l+1$ and define a function on B bits
$$
                      H(y)=f_{m+l}(3^r y).
$$
Consider a fixed p-bit low residue A with $Q_p(A)=r$. Ordinary launches of the form $X=A+2^p u$ allow precisely $2^{B-2}\le u<2^{B-1}$. They evaluate
$$
        f_n(X)=H(u+s_A),\qquad
             s_A=3^{-r}T^p A\bmod 2^B .                          \tag{5}
$$
A bounded number of such intervals translated by $s_A$ cover the entire period for all sufficiently large n, uniformly in r.

Here is the quarter-cover check from [Peak §3](../PEAK.md) explicitly. Take the twenty length-six parity prefixes w of weight three, each followed by $r-3$ ones and then zeros through p. These words give unique A by triangularity of (3). Write $C_w=2^6 T^6 z-27z$ on the prefix w. For two such prefixes the common tail cancels, giving
$$
    27\cdot 2^p(s_{A_w}-s_{A_v})
        \equiv 27(A_w-A_v)+C_w-C_v\pmod{2^{p+B}} .
$$
Divide the integer equality with a multiple of $2^{p+B}$ removed by $27\cdot 2^{p+B}$. Up to common translation, the points $s_{A_w}/2^B$ on the circle differ by $O(2^{-B})$ from
$$
             \frac{(-2^{-(p+B)}C_w)\bmod 27}{27}.
$$
Indeed the multiple is determined modulo 27 by reducing that equality modulo 27. The largest circular gap for any unit multiplier of these $C_w$ is $6/27<1/4$, checked in [peak.py](../peak.py) or [check_decode.py](check_decode.py).

Given y, all values $H(y+2^m v)$ can therefore be obtained from $O(n)$ calls to the original n-bit function with **constant-depth polynomial-size** pre- and postprocessing. For each v and each of the twenty possible A compute $u=y+2^m v-s_A\bmod 2^B$, test membership in the accessible quarter by its top two bits, and use one valid launch in (5). For unused launches force the leading bit to one so all calls are ordinary. Addition by a fixed constant has constant-depth polynomial-size circuits. For example the carry into position j compares the lower j bits with a fixed threshold, expressed by the first differing bit, and the output bit is the XOR of that carry, the current bit and the fixed bit. The postprocessing can OR the answers gated by validity, since valid answers agree.

By (3) these values are exactly the table (4) for
$$
              z=T^m(3^r y),\qquad q=Q_m(3^r y).
$$
The decoder thus supplies any desired Boolean test of the pair on a full B-bit period. All constants and pattern lists may be nonuniform.

## 3. A coefficient with no cancellation problem

Put $L=24$ and take n large enough that $l\ge L$. Use y uniform on the lowest $J=m+L+1$ bits, extending by zeroes to B bits. Put $q_0=\lfloor m/2\rfloor$. Form the difference of two Boolean tests supplied by §2,
$$
  G(y)=\mathbf 1_{\{q=q_0,\ z\equiv0\bmod 2^{L+1}\}}
       -\mathbf 1_{\{q=q_0,\ z\equiv2^L\bmod 2^{L+1}\}} .
$$
Let $k=3^{r+q_0}$. For the parity word w of the first m departures from $3^r y$, put $C_w=2^m z-3^{r+q}y$. The normalized cyclic coefficient is exactly
$$
   \widehat G(k)=
   \mathbb E_y G(y)\exp(-2\pi i k y/2^J)
     =2^{-L}\Pr\{\mathrm{Bin}(m,1/2)=q_0\}
         \mathbb E_{w\mid q_0}\exp(\pi i C_w/2^{m+L}).             \tag{6}
$$
Indeed w is uniform by (3) and the odd slope. Conditional on w, z modulo $2^{L+1}$ is uniform by (3) on the remaining bits. When $2^L\mid z$ the sign of $G$ cancels $\exp(-\pi i z/2^L)$ on the requested count. This is the effect of imposing L more even steps at a fixed probability cost.

To bound the phase, read w in reverse order $b_1,\ldots,b_m$, putting $U_j=\sum_{i\le j}b_i$. Then
$$
       C_w/2^m=\sum_{j=1}^m b_j 3^{U_{j-1}}2^{-j}.
$$
Under the conditional expectation in (6),
$$
    \mathbb E\sqrt{3^{U_s}2^{-s}}
       \le\left(\frac{1+\sqrt3}{2\sqrt2}\right)^s<0.966^s
               \qquad(s\ge1).
$$
This is the elementary symmetric mean inequality applied to a sample without replacement from $q_0$ copies of $\sqrt3$ and $m-q_0$ copies of 1. At $s=0$ the expectation is one. Subadditivity of the square root gives $\mathbb E\sqrt{C_w/2^m}<30$. Since $|\exp(\pi i t)-1|\le4\sqrt t$ for $t\ge0$, the final expectation in (6) lies within $120\cdot2^{-12}<0.03$ of one. The central binomial bound proves $|\widehat G(k)|\gg n^{-1/2}$ uniformly in r.

## 4. Testing this coefficient

For any fixed small $\eta>0$, [Rows](../ROWS.md) with odd seed $3^{m+q_0}$ gives a choice $m\le r<2m$ on **each** sufficiently large n for which the lowest m digits of k have at least $m^{1-\eta}$ changes. Hence
$$
       \sum_{j=0}^{J-1}\sin^2(\pi 2^j k/2^J)\ge m^{1-\eta}/2 .
$$
Each differing pair gives a separate summand with leading two fractional bits 01 or 10.

Suppose the original bit had a randomized binary polynomial of degree at most $n^{1/2-\epsilon}$ with pointwise error at most $1/3$. Independently repeat $O(\log n)$ times per call and take the exact majority, a polynomial of degree at most the number of copies, for inverse polynomial error as small as desired. Replace the gates of the constant-depth polynomial-size pre- and postprocessing, including pattern tests, by the randomized polynomials of [Parity §5](../PARITY.md). For clarity, an OR of any number of inputs can be replaced by the OR of $O(\log n)$ independent random linear combinations of the inputs, which fails on a fixed nonzero input with arbitrarily small inverse polynomial probability. The latter OR has degree $O(\log n)$. AND follows by complementation. A union bound on the intended gate values and calls gives each Boolean test defining G a randomized polynomial of degree
$$
                  d\le n^{1/2-\epsilon}(\log n)^{O(1)}
$$
with pointwise error at most $n^{-3}$. Only one layer of calls is needed.

Take $\eta<\epsilon$ and apply the unequal-angle bound [Parity (2)](../PARITY.md) on the J raw bits. Multiplication of k by the least power of two greater than d loses at most $O(\log n)$ summands of the displayed cost. Each polynomial sign for fixed coins therefore has correlation at most $\exp(-\Omega(m^{1-\eta}/d^2))$ with the character of k. Convert the two Boolean outputs to signs and average over coins. This gives $|\widehat G(k)|=O(n^{-3})$, contradicting (6). This proves (1).

For a randomized circuit with $\log S\le n^{1/(2h)-\epsilon}$ the same gate replacement with $O(\log(nS))$ linear combinations per gate, after independent repetition for the original error, gives pointwise error below $1/3$ and degree $O_h(\log n\cdot(\log(nS))^h)$. This contradicts (1) at a smaller fixed loss. This proves (2).

[A]: https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound

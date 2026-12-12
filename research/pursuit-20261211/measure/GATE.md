# A finite gap test and the full scale of stopping times

The [Lean theorem](Gate.lean) compares two explicit finite statements.
Its equivalences in §1 do not require any analytic input. The proposed
written result in §2 uses the [real density](../arithmetic/DENSITY.md).
It identifies the rate in a word-counting problem that would imply a
logarithmic bound on **every** stopping time.

## 1. Finite comparison, checked in Lean

For a list g of strictly positive integers put \(s=\sum g_i\),
\(v=|g|\), and
\[
          B(g)=\sum_{i=1}^v 3^{i-1}2^{s-g_1-\cdots-g_i}.
\]
This is `Decode.num`. Call \((g,x,y)\) a witness at k if
\[
 \begin{gathered}
 x,y\text{ positive odd},\quad v=4k,\qquad
  2^s y=3^{4k}x+B(g),\qquad 2^s\le 2^{7k} x .                    \tag{1}
 \end{gathered}
\]
Write \(C(j,k)\) for **absence** of a witness with \(x\le 2^j\).
It suffices to use \(s\le 7k+j\) and \(y\le 2^{8k+j}\) by
`Gate.finite_bounds`. Let \(F(j,t)\) say that every positive
integer through \(2^j\) reaches 1 in at most t shortcut steps.
For every \(k>0\),
\[
                F(j,k)\ \Longrightarrow\ C(j,k)\
                           \Longrightarrow\ F(j,8k+2j).             \tag{2}
\]

Indeed g in (1) reads off the reverse gaps between successive
positive odd states from x. If the first \(4k\) odd departures end
before ever visiting 1, or end on the first visit, all odd inputs
are at least three. The inequality \((3z+1)^4\le 2^7 z^4\)
gives the final test of (1). If x reaches 1 after at most k raw
steps then at most k odd departures were needed. All later gaps
are two, making the final inequality impossible. Even starting
points cost at most j extra initial halvings.

The formal statements `Gate.all` and `Gate.uniform` yield
\[
\begin{aligned}
  \text{every start reaches 1}
       &\iff \forall j\ \exists k>0,\ C(j,k),\\
  \text{all shortcut times are }O(\log(2x))
       &\iff \exists M>0\ \forall j,\ C(j,M(j+1)).
\end{aligned}                                                       \tag{3}
\]
The second left side in Lean is the explicit uniform bound
\(F(j,M'(j+1))\) for some positive integer \(M'\) and all natural j.
From M one can take \(M'=8M+2\). Neither right side is proved.

## 2. How the same test enters a word count

Write \(U(x)=\mathrm{oddpart}(3x+1)\) for odd positive x,
\(\tau(x)=\min\{i\ge0:U^i(x)=1\}\), possibly infinite, and
\(E_v(x)\) for the raw time at \(U^v(x)\). Take
\(v=4k,\ n=128v\). Draw an unrestricted binary word w of length n
uniformly. As in [Runs](../arithmetic/RUNS.md), put
\[
 B_w=\sum_{i<n} w_i 2^i3^{\sum_{i<l<n} w_l},\quad
 D_w=(B_w-2^n)3^{-v}\bmod 2^{n+1},\quad
 S_k=2^{7k}\Pr\{0<D_w\le 2^{n-7k}\}
\]
with the least nonnegative convention. We propose the comparison
\[
 \boxed{\qquad
     S_k\asymp\sum_{\substack{x>0\\x\ {\rm odd}}}
        \frac{1}{x^2}\min\{1,\ 2^{-k}(4/3)^{\tau(x)}\}
             \qquad(k\to\infty). \qquad}                           \tag{4}
\]
At infinity the minimum means 1. The constants are absolute.
In particular the **same** finite sequence has these properties.

* \(S_k\to0\) if and only if every positive integer reaches 1.
* \(\sum k^{a-1}S_k<\infty\) if and only if
  \(\sum_x x^{-2}(1+\tau(x))^a<\infty\), for each \(a>0\).
* For every \(0<b<1\), we have
  \[
       \sum_{k\ge1}2^{bk}S_k<\infty
             \iff \sum_x x^{-2}(4/3)^{b\tau(x)}<\infty .          \tag{5}
  \]
* An exponential upper bound \(S_k=O(2^{-\eta k})\) for **any**
  \(\eta>0\) is equivalent to the uniform logarithmic time bound
  in (3). A positive exponent is open.

For the second and third parts sum the kernel in (4) at each x,
splitting at \(k=\tau(x)\log_2(4/3)\). The final assertion follows
from (5) since finiteness bounds each summand and a logarithmic
time bound allows sufficiently small b. The two times are comparable
in the required sense since for odd arrivals
\(E_\tau\le2\tau+\log_2 x\) and \(\tau\le E_\tau\). Initial even
steps cost at most \(\log_2 x\). For example even a polynomial
bound \(S_k\ll k^{-A}\), \(A>0\), would force
\(\tau(x)\ll (1+x)^{2/A}\) by applying (4) near the split point.

### Proof of the comparison

Take \(h_x=2^{E_v(x)-7k}\). [Sides, (3)–(4)](../arithmetic/SIDES.md)
with \(\epsilon=3^v 2^{-7k}\) gives
\[
                S_k=\sum_x \frac1{h_x}
                      \int_0^{h_x}f(x+t)\,dt+O(2^{-2k}).          \tag{6}
\]
Here we record the error explicitly. The failure to see v ones
in n bits costs at most \(2^v(3/4)^n\). The real offset error
exceeds \(2^{-10k}\) with probability at most
\(O(2^{5k}((1+\sqrt3)/(2\sqrt2))^{512k})\) by the half moment.
All real boundary intervals together cost \(O(2^{-10k})\)
by \(f(x)\ll(1+x)^{-2}\). These estimates allow the scaling
by \(2^{7k}\) in (6). The two-sided real density bound gives
\[
          \frac1{h_x}\int_0^{h_x}f(x+t)\,dt
             \asymp \frac1{x(x+h_x)}
             \asymp \frac1{x^2}\min(1,x/h_x).                     \tag{7}
\]
The term at 1 alone is \(\gg2^{-k}\), so the error is harmless.

For the unique reverse word of length v from x, condition (1)
is precisely \(h_x\le x\). More quantitatively, put
\[
 R_i(x)=x4^i2^{-E_i(x)}
        =U^i(x)\prod_{a<i}\frac{4U^a(x)}{3U^a(x)+1}.
\]
Then \(x/h_x=2^{-k}R_v(x)\). If \(\tau(x)\ge v\), the product
is at least \((6/5)^{4k}>2^k\). Both minima in (4) and (7)
are one. Otherwise \(R_v(x)=R_\tau(x)\) and
\[
  R_\tau(x)=(4/3)^{\tau(x)}
             \prod_{a<\tau(x)}(1+1/(3U^a(x)))^{-1}
                   \asymp(4/3)^{\tau(x)}.                        \tag{8}
\]
The uniform lower factor follows from
[Occupation, (1)](../arithmetic/OCCUPATION.md) applied to the
distinct states before the first visit, since the logarithmic loss
is at most a third of their reciprocal sum. This proves (4).
In fact (6) gives \(\lim S_k=\sum_{\tau(x)=\infty} f(x)\)
by continuity at odd x and domination by \(O(x^{-2})\). For an
infinite time, \(h_x/x\le (2(5/6)^4)^k\to0\). For a finite time
\(h_x\to\infty\).

## 3. A limit on the best possible exponent

This deduction additionally uses the lower bound of
[PR231, Rates (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/RATES.md).
Let \(a_*\in(\log_2 3,2)\) be the root of
\(a\log a-(a-1)\log(a-1)=\log3\), using natural logarithms.
Even if every start converges, the word count must satisfy
\[
        \limsup_k\frac{-\log_2 S_k}{k}
          \le \frac{2(a_*\log 2-\log 3)}{\log(4/3)} .             \tag{9}
\]
Indeed fix \(a>a_*\) close to \(a_*\) and choose
\(\log X=(a\log 2-\log 3)(k/\log_2(4/3))\).
At each sufficiently large X the stated input supplies at least
one terminating start of size at most \(2X\) with
\(k/\log_2(4/3)+O_a(\sqrt k)\) odd departures to 1. Taking its
odd part preserves this number and can only increase the reciprocal
square weight. Apply (4) and then let \(a\downarrow a_*\).
This leaves unanswered whether the lower limit of the same exponent
is positive, or even whether the normalized count vanishes.

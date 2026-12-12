# Cost of large individual valuations

**PROPOSED elementary extension of [SAMPLES](SAMPLES.md).**
Use the odd-state map with \(x_0\) a positive odd integer,
\[
                2^{1+u_i}x_{i+1}=3x_i+1,\qquad u_i\ge0 .
\]
Write \(\log\) for base two. With \(C=2^{20}\) and
\(s=\lfloor N/C\rfloor\), set
\[
     k=\#\{s\le i<N:u_i>0\},\qquad R=\sum_{i=s}^{N-1} u_i .
\]
Whenever \(N\ge2^{120},\ \log(x_0+1)\le N/C\), we claim
\[
                  \boxed{64 k+2\log(1+R)>\log N.}              \tag{1}
\]
In particular, for fixed starts,
\[
                 \sum_{i<n}\log(1+u_i)\gg(\log n)^2 .          \tag{2}
\]
More generally, writing \(M_n=\max_{i<n} u_i\),
\[
  \#\{i<n:u_i>0\}\gg
            \left(\log^+\frac{n}{1+M_n}\right)^2                 \tag{3}
\]
for all sufficiently large n, with \(\log^+ v=\max(0,\log v)\).
For instance along any subsequence with \(M_n\le n^{1-\delta}\),
\(0<\delta<1\) fixed, there must be
\(\gg\delta^2(\log n)^2\) interrupted odd steps. The coefficient
in this last estimate can be absolute, with onset depending on
the start and \(\delta\). A uniform bound of this order **without**
the maximum valuation condition is open here.

## 1. The sampled recurrence

Suppose (1) fails. Then \(k\le(\log N)/64\) and \(R\le\sqrt N\).
Use the periods L, h, w, the boundaries \(b_j\), and l of
SAMPLES §3 for these k exceptional dates on the odd clock.
In particular
\[
 L\ge N^{29/32}/(2C),\quad R+2\le L/100,\quad
        w\le L/16+3,\quad lL\ge(1-3/C)N .
\]
Define
\[
 D_t=\sum_{i=s}^{s+t-1}u_i,\qquad Z_t=2^{D_t}(x_{s+t}+1).
\]
The recurrence is now
\[
            2 Z_{t+1}=3 Z_t+2(2^{D_{t+1}}-2^{D_t}).
\]
The forcing is nonnegative and at most \(2^{R+1}\).
Again \(y_j=Z_{b_j}/3^{L-w}\) are positive integers by
the preceding \(L-w\) uninterrupted dates. This gives
\[
             0\le2^L y_{j+1}-3^L y_j
                    \le 3^w 2^{R+1}\le2^{L/6} .
\]
Indeed the weights of the \(w\) possible forcing positions
sum to \(3^w-2^w\). Also
\(x_i+1\le(3/2)^i(x_0+1)\), so
\(\log y_0\le\log(x_0+1)+s+b_0+R\le4N/C\).
This contradicts SAMPLES (5), proving (1).

## 2. Actual counts and logarithmic weights

On each such interval the sum of \(\log(1+u_i)\) is at
least k and at least \(\log(1+R)\), by expanding the
product. Thus (1) gives at least \((\log N)/66\) in total.
Sum over the disjoint intervals with \(N=2^{20j}\le n\)
as in SAMPLES §4 to get (2).

For (3) use the same chosen periods except for the choice
of the lower cutoff. Put \(M=M_n\). In a single interval,
\[
                   1+R\le(1+k)(1+M).
\]
To keep the full coefficient of \(\log(1+M)\) in a test,
repeat §1 under the assumption
\[
                 64 k+\log(1+M)\le\log N-50 .
\]
Now \(L\ge N/(2C\cdot64^k)\) by SAMPLES §3. Hence
\[
 \frac{R}{L}\le 2 C k 64^k M/N
      \le 2 C k\,2^{-58k-50} .
\]
This is less than \(1/200\) even at \(k=1\), and the
case \(k=0\) has zero cost. All the steps of §1 go through,
including \(R\le L/100\le N/(100 C)\). This gives
\[
                  64 k>\log N-\log(1+M)-50.                   \tag{4}
\]
Sum (4) over the disjoint qualified intervals. For clarity,
put \(J=\log(n/(1+M))\). If J is large, take all
\(N=2^{20j}\) in \([n 2^{-J/2},n]\). They are at least
\(\sqrt n\), so eventually qualify for fixed \(x_0\).
There are \(\gg J\) of them, each giving \(\gg J\) in k.
Bounded positive J costs at most an absolute factor since
a fixed ordinary trajectory cannot have an all-odd tail.
This proves (3).

In particular a sequence of prefixes with
\(o((\log n)^2)\) interrupted odd steps must have
\(M_n\ge n^{1-o(1)}\). This is a statement about a single
very large halving run somewhere in each prefix, distinct
from the count of even departures in (1) of SAMPLES.

## 3. Checked version of the product bound

[Weight.lean](Weight.lean) proves a variant with explicit integer
constants. For arbitrary natural sequences satisfying
\(2^{1+u_i}x_{i+1}=3x_i+1\), integers \(m\ge10\) and
\(n\ge2^{40m}\), it gives
\[
 x_0+1\le 2^{2^{20m}}
 \qquad\Longrightarrow\qquad
             \prod_{i<n}(1+u_i)\ge 2^{m^2}.
\]
In particular no extra assumption on the initial odd state
or the length of the valuations is needed. The intermediate
result Horizon.Weight.segment says that for \(s=2^{20j}\),
\(j\ge10\) and \(x_0+1\le 2^{2s}\), the first \(1025s\)
odd steps have more than j interruptions or \(1+R\ge2^{7j+40}\),
with R the total of those extra halvings. The proof of (3) and
the constants in (1) at arbitrary scales remain written arguments.

After the build in [SAMPLES §5](SAMPLES.md#5-verified-lean-statement),
run

    lean -DwarningAsError=true -o Weight.olean Weight.lean

Both Horizon.Weight.segment and Horizon.Weight.square use only
propext, Classical.choice and Quot.sound as axioms.

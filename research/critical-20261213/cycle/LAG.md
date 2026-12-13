# A one-sided bound for every cyclic window length

**PROPOSED written theorem.** Let \(x_0,\dots,x_{p-1}\) be the distinct
odd members of a positive primitive cycle, in order, and write
\[
 2^{a_i}x_{i+1}=3x_i+1,\quad A=\sum_i a_i,\quad
 s=\min_i x_i,\quad \gamma=\log_2 3,\quad \epsilon=A-p\gamma .
\]
All indices wrap modulo \(p\). No upper bound on valuations or
on the largest state is assumed. For every \(1\le r<p\), put
\[
 A_{i,r}=\sum_{j=0}^{r-1}a_{i+j},\quad
 b=\min_i A_{i,r},\quad k_i=A_{i,r}-b,\quad
 m=\sum_i k_i=rA-pb.
\]
Write \(\rho=A/p\) and
\(n=\lceil\log_2((2^{1+\epsilon}-1)s)\rceil\). Then
\[
 p\le m(1+\log_3 s+m\log_3 2),
 \qquad
 \frac{m}{p}\ \ge\
 \left[1+\sum_{t=1}^{n}\left(t-
        1-\lfloor(t-1)/\rho\rfloor\right)\right]^{-1}.
 \tag{1}
\]
In particular, uniformly over all these lengths as \(s\) grows,
\[
 \boxed{\quad
 \frac{m}{p}=\frac{rA}{p}-\min_i A_{i,r}
 \ \ge\ \frac{2\gamma/(\gamma-1)-o(1)}{(\log_2s)^2}.
 \quad} \tag{2}
\]
The same lower bounds on the distance from the mean apply to
\(\max_i A_{i,r}-rA/p\), by using the complementary length \(p-r\).
This is a restriction on deviations from the *extreme* count.
For example, if some length has only its two rounded counts,
each count occurs with frequency at least the right side of (2).
For bounded spread the denominator in (2) can
be reduced to order \(\log s\), as detailed below.
The bound does not exclude arbitrary cycles.

## 1. Positive differences

Define
\[
 z_i=2^{k_i}x_{i+r}-x_i.
\]
Because \(k_{i+1}-k_i=a_{i+r}-a_i\), direct substitution gives
\[
               2^{a_i} z_{i+1}=3 z_i+2^{k_i}-1.               \tag{3}
\]
We have \(2^A>3^p\) by the cycle product. Iterating (3) around a
full tour shows that every \(z_i\ge0\), strictly unless every \(k_i=0\).
In that exceptional case (3) forces all \(z_i=0\), contradicting distinct
states. Thus \(m>0,\ z_i>0\).

Here is a short first estimate. Put \(d=\gcd(p,r)\). Each orbit of
addition by \(r\) has total \(k_i\) equal to \(m/d\), since each
valuation index occurs \(r/d\) times in the corresponding windows.
Within a class, iterate \(x_i<2^{k_i}x_{i+r}\) from \(i+r\) up to a
minimum in that class, without reusing the step from \(i\). This gives
\[
 2^{k_i}x_{i+r}\le 2^{m/d}\min_{j\equiv i\pmod d} x_j .
\]
Each class is reached from a global minimum in at most \(d-1\)
ordinary odd steps, each multiplying by at most two. Consequently
\(0<z_i<2^{m/d+d-1}s\le 2^m s\) since \(m\ge d\). A run of
\(L\) consecutive zero values \(k_i\) forces \(3^L\mid z_{i+L}\)
by (3). There are at most \(m\) positive sites, so counting them
and the intervening runs proves the first inequality of (1).

## 2. A chain of ordered prefixes

The stronger bound uses a periodic height \(H_i\) defined by
\[
        H_{i+1}-H_i=\rho-a_i,\qquad \min_i H_i=0.
\]
Choose \(i_0\) with \(H_{i_0}=0\) and put \(i_j=i_0+jr\).
Since
\[
 H_{i+r}-H_i=m/p-k_i,
\]
each \(0\le j<p/m\) has
\(H_{i_j}=jm/p\) and \(k_{i_h}=0\) for \(0\le h<j\), since
the sum of those nonnegative integers is at most \(jm/p<1\).
In particular these visited states are distinct.

The cycle product gives
\[
 \epsilon=\sum_i\log_2(1+1/(3x_i))>0.
\]
The oscillation of \(\log_2 x_i-H_i\) is at most
\(\epsilon\), since its increment is
\(\log_2(1+1/(3x_i))-\epsilon/p\). Comparing with a minimum of
\(x_i\), all the visited states lie in
\([s,2^{1+\epsilon}s)\), an interval of width at most \(2^n\).

For any length \(l\ge1\),
\[
       A_{i+r,l}-A_{i,l}=k_{i+l}-k_i.
\]
Along the list of visited states all the partial sums \(A_{i,l}\)
therefore increase weakly, for every \(l\) at once. For the shortcut
map \(T(x)=x/2\) on evens and \((3x+1)/2\) on odds, the odd inputs
starting at \(x_i\) occur at dates \(0,A_{i,1},A_{i,2},\ldots\).
Consequently \(q_{i,t}\), the number of odd inputs in the first
\(t\) steps, decreases weakly along the list for every \(t\).

The first \(n\) parities distinguish the visited states. Indeed equal
parities would imply \(2^n\mid x_i-x_{i'}\) by the affine difference
after \(n\) steps, impossible for distinct integers in the indicated
interval. For any visited state and \(t\ge1\), the next odd input
after the \(q=q_{i,t}\) counted ones occurs no earlier than time \(t\).
Consequently
\[
        0\le H_{i+q}=H_i+q\rho-A_{i,q}<1+q\rho-t,
   \qquad 1+\lfloor(t-1)/\rho\rfloor\le q\le t.
\]
The sum of the \(n\) prefix counts drops by at least one at every
transition between distinct states in the list. Bounding its range
gives the second inequality of (1), since the list has
\(\lceil p/m\rceil\) members.

The range can also use an upper bound \(W\) for all the \(H_i\).
For instance \(W=\log_2(\max_i x_i/s)+\epsilon\) suffices.
Since \(A_{i,q-1}\le t-1\), one has \((q-1)\rho\le W+t-1\).
Thus the same chain gives
\[
 \frac{p}{m}\le
 1+\sum_{t=1}^n
 \big[\lfloor(t-1+W)/\rho\rfloor-\lfloor(t-1)/\rho\rfloor\big]
 \le 1+n\lceil W/\rho\rceil .
\]

For a fixed shortcut length \(1\le b'<A\), let \(r'\) be the
maximum number of odd departures in such a window. If \(r'<p\),
then \(b'\le\min_i A_{i,r'}\), since a longer window could
start at the first and include the \((r'+1)\)-st odd input.
Thus \(Ar'-pb'\) satisfies both lower bounds for \(m\) as
well. For \(r'=p\) this follows from \(Ar'-pb'\ge p\).

## 3. Elementary reciprocal estimate

For completeness, \(\epsilon=o((\log s)^{-2})\) follows uniformly
without a number-theoretic input. Let \(S\) be the shortcut cycle
and \(R=\sum_{x\in S}1/x\). In the shell \(2^h\le x<2^{h+1}\)
put \(q\) equal to the number of odd inputs among the next \(h\)
steps. Each parity word occurs at most once within the shell,
by the divisibility argument above. The words with \(q>3h/5\)
therefore contribute at most
\[
  2^{-h}\sum_{j>3h/5}\binom hj
   \le \left[\tfrac54(2/3)^{3/5}\right]^h=\alpha^h
\]
by weighting with \((3/2)^j\). For the other words,
\(T^h x\le 3^q(x/2^h+1)\) because after normalizing by
\(2^h/3^q\), the additive terms are bounded in total by
\(\sum_{j<h}2^j\). Hence \(T^h x/x\le2\eta^h\),
\(\eta=3^{3/5}/2\). The map \(T^h\) permutes \(S\), so these
states in the shell contribute at most \(2\eta^h R\).
Both \(\alpha,\eta<1\). Summing from \(h_0=\lfloor\log_2 s\rfloor\)
gives
\[
 R\le \frac{\alpha^{h_0}}{1-\alpha}
       +\frac{2\eta^{h_0}}{1-\eta}R.
\]
For large \(s\) the last term is absorbed, and
\(\epsilon\le R/(3\ln2)\). This proves the required decay.
Now \(n=\log_2 s+O(1)\) and \(\rho=\gamma+\epsilon/p\),
so the bracket in (1) is
\((1-1/\gamma)n^2/2+O(n)\), proving (2).
## Finite controls

Run python -B cycle/check_lag.py from the packet root. It checks
the prefix-chain inequalities for all primitive words of lengths
two through nine with entries in \(\{1,2,3\}\) and \(2^A>3^p\).
These represent positive rational cycles, scaled to integers by
a common odd denominator \(D\), so that the odd numerator update
uses \(3x+D\). The first-parity distinction and height chain still
work after scaling. The check uses the minimum of the scaled states
in the width formula. It does not test the asymptotic estimate or
claim ordinary integer cycles from these words.

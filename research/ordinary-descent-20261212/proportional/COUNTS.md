# Binomial relative errors beyond one binary period

**Proposed written consequence.** Equations (4)–(6) of
[SOURCE](SOURCE.md), valid at critical bias there, also hold
for **all independent Bernoulli biases in a compact subinterval
of \((0,1)\)**. Above the critical bias use [DRIFT](DRIFT.md)
and below it use [the reverse argument](../riemann/REVERSE.md).
This allows us to count a single, even exponentially rare,
odd-step total with relative error.

Let \(T(x)=(3^e x+e)/2\) with \(e=x\bmod2\), and let \(Q_n(x)\)
count odd decisions on the first n dates, including time zero.
Fix \(0<\epsilon<1/2,\ D>0\). There exists \(c>0\) such that
for all large k, simultaneously over
\[
 \begin{gathered}
 k\le n\le(1+c)k,\qquad \epsilon n\le r\le(1-\epsilon)n,\\
 I\text{ any interval of }2^k\text{ consecutive integers},\\
 1\le q\le 2^{ck}\text{ odd},\quad 0\le b\le ck,\quad
 a\bmod q,\quad y\bmod 2^b,
 \end{gathered}
\]
we have
\[
 \boxed{\displaystyle
 \#\{x\in I:x=a\bmod q,\ Q_n(x)=r,\ T^n x=y\bmod2^b\}
   =\frac{2^k}{q2^b}\,2^{-n}{n\choose r}
                        \big(1+O(n^{-D})\big).}                 \tag{1}
\]
Among these x the law of the exchange record of SOURCE differs
by \(O(n^{-D})\) in total variation from the record on uniform
words of weight r. Here take an exchange interval of block indices
\([\lfloor n/32\rfloor,\lfloor n/16\rfloor]\). More generally
use any allowed exchange interval there, with c now depending
also on its minimum relative length.

To prove this sample at \(p=r/n\). By Stirling, the desired total
has probability \(\gg_\epsilon n^{-1/2}\) uniformly. It is
record measurable, and conditional on it all words with that
total are equally likely. Pay \(O_\epsilon(\sqrt n)\) in
SOURCE (6), increasing the initial power saving by two. Formula
(2) there determines a unique input parameter at modulus
\(2^{n+b}\). The allowed normalized interval has length
\((2^k/q+O(1))2^{-n-b}\), sufficiently large for small c.
The counting and total variation arguments in SOURCE §4
give (1) without any multiplier or correction tests.

## Exponential moments

One can also sum without conditioning on a total. For any
\(0<a_0<a_1<\infty\), uniformly for \(a_0\le z\le a_1\),
with the same conditions on the interval and progressions
and a sufficiently small c,
\[
     \sum_{\substack{x\in I,\ x=a\bmod q\\ T^n x=y\bmod2^b}}
                    z^{Q_n(x)}
        =\frac{2^k}{q2^b}
                 \left(\frac{1+z}{2}\right)^n(1+O(n^{-D})).
                                                                    \tag{2}
\]
Indeed take \(p=z/(1+z)\) and apply the same comparison **directly**
to its product law. This accounts also for the extreme terms with
total 0 or n. The normalized tilted record law is similarly within
\(O(n^{-D})\) of its product-law counterpart. One may keep any
record event of probability at least \(n^{-B}\) under that product
law with the corresponding relative estimate after adjusting c to B.

These are uniform estimates on translates. Rare records of
exponentially small probability under every available choice of
bias can still select individual exceptional integers.

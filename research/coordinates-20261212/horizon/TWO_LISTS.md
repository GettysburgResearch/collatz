# A lower bound at every target under a tilt

**PROPOSED, conditional on the pressure theorem of PR 231.**
The bias in the argument below can be very far from the fair
one. Write \(h(p)=-p\log p-(1-p)\log(1-p)\) using natural logs.
Suppose
\[
                0<p<1,\qquad h(p)>2p\log3.                        \tag{1}
\]
This means \(0<p<p_2\), where \(p_2\simeq0.261539514695\)
is the unique root of \(h(p)=2p\log3\) in the open unit
interval. In fact \(h(p)/p\) is strictly decreasing from infinity
to zero by differentiation.

For each positive integer y prime to three let \(N_y(n,d)\)
count positive starts ending at y after n shortcut steps, with
exactly d odd departures. This counts arrival at time n, with
earlier visits allowed. For any fixed C there is a constant
\(c=c(p,C)>0\) such that
\[
  \boxed{\displaystyle
      N_y(n,d)\ \ge\ c\,3^{-d}\binom nd
         \qquad (|d-pn|\le C\sqrt n,\ n\text{ sufficiently large}).
         }                                                        \tag{2}
\]
Here both c and the threshold are **uniform in y**. The result
also holds for the analogous count of words legal at any unit
of \(\mathbb Z_3\).

At \(p=1/2\), outside (1), see the different selected-word
method of
[fourier_wren, rStation 10 v2, §4](https://rstation.ai/problems/collatz/papers/10/v2).
The use of a bounded final adjustment of n and d in §4 below
likewise keeps the conditioning on the final pair. Here our
source of pointwise control is a split into two independent
conditional laws. We use just the pressure result
[PR 231, PRESSURE (3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md)
and the lift computation recalled in §2. We do not need the
extra trits of [OVERSHOOT](OVERSHOOT.md).

## 1. Finite words

Let \(\mathbf e\) be a binary word of length n with ones at
\(1\le s_1<\cdots<s_d\le n\). Its order here is the reverse
of the forward chronological order. Put
\[
      Z(\mathbf e)=\sum_{i=1}^d3^{i-1}2^{-s_i}.
\]
Starting from x and using this forward branch sequence gives
\(y=2^{-n}3^d x+Z\). For any given integer y a unique integer
input with these branches exists exactly when
\(Z\equiv y\bmod3^d\). Indeed, inverting a zero step multiplies
by two and inverting a one step uses \((2y-1)/3\). For a one
the congruence at the first trit ensures integrality. At either
step the remaining congruence is exactly the next one after
removing the letter in the affine formula. Each integer
predecessor has the prescribed parity. For positive y the
predecessors so obtained are positive, by inspection of
the two formulas. Different words cannot give the same
integer input because shortcut iteration is deterministic.

Use independent bits of probability p for one, and set
\(D=\sum e_i\). Conditional on \(D=d\), the word is uniform
on its grade. Thus the desired bound is equivalent to
\[
          3^d\,\Pr(Z\equiv y\bmod3^d\mid D=d)\ \ge\ c.            \tag{3}
\]
All the probabilities and trit densities below concern finite
words.

## 2. Independent lists with a common clock

Take L large and even, to be fixed, and first use \(n=Lm\).
At each block reveal the numbers of ones in the two halves
and in the first pair of each half. Call this four-tuple the
clock t. Write r for the sum of the half counts. The clocks
are independent from block to block. With
\(M=2^L,\ Q_t=3^r\), the affine map of the block on the trit
input is
\[
        z\ \longmapsto\ (A+B+Q_t z)/M .
\]
If the positions in the block are \(s_1<\cdots<s_r\), the two
integers A, B are the sums of \(3^{i-1}2^{L-s_i}\) over
positions in the first, respectively second, half. The index
shift by the number of ones in the first half is already known
from the clock. Thus conditional on all clocks, A and B are
independent, also across blocks.

For each half use the list of possible digits with any mixed
initial pair of that half forced to 01, and add the independent
uniform displacement between the two possibilities. At fixed
clock all list elements have equal probability. The entries of
each list are distinct modulo M. At the last differing position
the coefficient is odd times the corresponding power of two,
and all contributions after it agree since the half counts are
fixed. At r zero both lists consist of zero. The displacement
when present is \(3^a2^b\), with \(a=0\) for the first half
and a the first half count for the second half. For each half
separately there is a clock of positive probability with mixed
initial pair and \(a=0\). Thus its squared displacement mask
satisfies PRESSURE (2).

Writing \(\mathcal D\) for either list, we have
\[
   \mathbb E\log|\mathcal D|
           \ge (L/2)h(p)-\log(3(L/2+1))-\log2
                  > Lp\log3=\mathbb E\log Q_t                    \tag{4}
\]
for sufficiently large L by (1). The first inequality follows
by subtracting the entropy of the two counts of the half and
the one reserved choice from the entropy of its bits.
Also \(\log M>\mathbb E\log Q_t>0\), and r is nonconstant.
These verify the hypotheses of PRESSURE separately for the
two lists.

For a fixed clock string write \(d_j\) for the total grade
through j blocks. Write \(f_j,g_j\) for the conditional densities
modulo \(3^{d_j}\) of the two contributions to Z from the
first j blocks, including the displacements. We view these as
functions on \(\mathbb Z_3\) with probability Haar measure.
At j zero both densities are one. By the lift calculation of
[PR 231, AC §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md)
and PRESSURE (3), there is a fixed \(0<a\le1\) such that
for every \(B_0>0\)
\[
    \mathbb E\big[
          \|f_j-f_{j-1}\|_2^a+\|g_j-g_{j-1}\|_2^a\big]
                                  \ll_{B_0} (1+j)^{-B_0}.         \tag{5}
\]
Indeed each squared norm is the sum of the squared Fourier
weights for the new trit levels. It equals the primitive lift
sum with the clocks reversed. Reversal leaves the product law
unchanged. Take a small enough a for both lists by concavity.
The randomness of the conditional densities in (5) comes
solely from clocks.

## 3. A uniform cylinder at central grade

Let
\[
                      F_j=f_j*g_j
\]
be the trit convolution. By independence this is the
conditional density of Z through j blocks. By the convolution
inequality \(\|f*g\|_\infty\le\|f\|_2\|g\|_2\), (5) gives
\[
          \mathbb E\|F_j-F_{j-1}\|_\infty^{a/2}
                                   \ll_{B_0} (1+j)^{-B_0}.        \tag{6}
\]
In detail, the a-moments of both full \(L^2\) norms are
uniformly bounded by the triangle inequality and summation
of (5). Expand the difference into two convolutions, each
with one difference factor, then use Cauchy–Schwarz over
clocks and (5) with a larger exponent of j. This argument
requires no independence of the two densities as functions
of the clocks.

Now condition on the **final** \(d_m=d\), where
\(|d-pLm|\le C\sqrt{Lm}\). For any nonnegative function of
the first j clocks the cost in expectation is bounded by
\[
  \frac{\sup_u \Pr(\mathrm{Binomial}(L(m-j),p)=u)}
       {\Pr(\mathrm{Binomial}(Lm,p)=d)}
       \ \ll_{p,C,L}\sqrt{\frac{m+1}{m-j+1}}
       \ \le\ O_{p,C,L}(\sqrt{1+j})
\]
by the central binomial estimate, including \(j=m\).
Thus (6) still holds with every polynomial decay rate under
that conditioning. Therefore
\[
       \lim_{J\to\infty}\sup_{m\ge J,\ d\ {\rm central}}
       \Pr(\|F_m-F_J\|_\infty>1/6\mid d_m=d)=0 .                 \tag{7}
\]

To get a common cylinder first remove conditioning and use
the infinite clock sequence. By (6) the \(F_j\) converge uniformly almost
surely to a continuous function \(F\) of integral one. There
is a fixed cylinder U of finite depth K on which
\[
              \Pr\{\inf_U F>3/4\}=b>0 .                          \tag{8}
\]
Indeed each such F exceeds \(3/4\) on some cylinder and the
collection of all cylinders is countable. Increase J, keeping
U fixed, until
\(\Pr\{\inf_U F_J>2/3\}\ge b/2\) and the supremum in (7)
is at most \(b/8\). The latter
is possible by the uniform summability just proved. The
event for \(F_J\) depends only on a fixed finite prefix, so
its probability conditional on \(d_m=d\) is at least \(b/3\)
for large m by the ratio of binomial probabilities for the remaining bits and all bits. Therefore
\[
        \inf_{y\in U}\mathbb E[F_m(y)\mid d_m=d]\ge b/12           \tag{9}
\]
for all sufficiently large m. This is (3) on one common
cylinder for lengths divisible by L.

## 4. Reaching that cylinder from every unit

Obtain (9) with \(C+1\) in place of C. For lengths not divisible
by L, require the remaining fewer than L bits at the innermost
end to be zero. The main \(Lm\) bits are then unchanged in
the formula for Z. In conditional probability given central d,
this requirement costs at most a fixed positive factor,
by the same binomial ratio or by counting completions. Use
\(C+2\) instead of \(C+1\) at (9) if also reserving the
following outer prefix.

Let u be any point of U. For every unit y there is a
\(v\in[1,2\cdot3^K]\) with
\[
                       2^v y\equiv 1+3u\bmod3^{K+1}.
\]
Indeed two generates the units at every ternary level. This
follows from \(v_3(4^{3^a}-1)=a+1\) by induction using the
cube expansion, together with reduction modulo three.
Require the outer prefix to be \(v-1\) zero bits followed by
one. The needed value for the remainder is
\((2^v y-1)/3\in U\), taken modulo \(3^{d-1}\). The
probability of the prefix conditional on grade d tends to
\(p(1-p)^{v-1}\) uniformly over the bounded v and central d.
The remaining length \(n-v\) and grade \(d-1\) are still in
the enlarged central window for sufficiently large n.
Applying (9) and the bounded innermost adjustment proves
(3), and hence (2).

## 5. What this supplies on a nonrepeating orbit

Fix a positive x with nonrepeating orbit and use the signed
labels of [GRADES](GRADES.md) with root x. Write
\(q_n=Q_n(x)/n\), \(a=\xi(x)\). Then
\(y_n=T^n x\) is prime to three for all sufficiently large n.
Indeed some odd departure occurs, after which divisibility by
three is impossible. Because \(a\,3^{Q_n(x)}/2^n\ge1\),
we have \(\liminf q_n\ge\log_3 2\).

For \(d=\lfloor pn\rfloor\) all starts counted by (2) at \(y_n\)
lie at signed row zero and grade \(-k\), where
\(k=Q_n(x)-d\). Their corrected height is \(H=a3^k\).
Consequently
\[
         N_{\lambda,0,-k}\ \gg_p\
                     n^{-1/2}\exp(n(h(p)-p\log3)) .               \tag{10}
\]
This concerns starts which actually synchronize with x at
exactly the same time, possibly earlier as well. If
\(q_{n_i}\to q\), the lower exponent of (10) relative to H
along that sequence is
\[
                \frac{h(p)-p\log3}{(q-p)\log3} .
\]
In particular, for every fixed
\(\delta<p_2/(1-p_2)\simeq0.3541685979\) and every such
orbit we have \(N_{\lambda,0,-k}\ge H^\delta\) for all
sufficiently large k. Indeed use \(q_n\le1\) and choose p
sufficiently close to \(p_2\) from below. The integer
\(Q_n(x)-\lfloor pn\rfloor\) tends to infinity with increments
of at most one, so it visits every sufficiently large k.
No assumption on the rate of escape has been made.

It follows, for example, that the series
\(\sum_{k\ge0} W_{\lambda,0,-k} v^{-k}\) with \(v>0\)
diverges whenever
\(v<3^{p_2/(1-p_2)-1}\). We do not infer convergence for
larger v. The lower bound alone does not exclude escape.
The extension to \(p=1/3\), which would improve the
threshold in this application to \(1/2\), is open here.

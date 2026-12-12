# Full conditional entropy dimension gives decay at every frequency

**PROPOSED written lemma.** This is the local real argument
used in [RAJCHMAN](RAJCHMAN.md). It permits contraction only
on average, arbitrary dependence, and no tail moment on the
real random variable. Logarithms are natural.

## 1. The statement

On an invertible ergodic probability system with shift
\(\sigma\), let \((\mathcal A_i)_{i\in\mathbb Z}\) be a
stationary increasing filtration. Let \(D_i,u_i,s_i\)
be jointly stationary real variables, finite almost surely,
with
\[
        D_i=u_i+\exp(-s_i)D_{i+1},
   \qquad u_i,s_i\text{ measurable for }\mathcal A_{i+1}.
\]
Use the shifted versions of all variables and fields.
Assume \(s_i\) bounded with \(\mathbb E s_i>0\).
Let \(\lambda_\omega\) be the conditional law of
\(D_0\) given \(\mathcal A_0\). We claim
\[
 \boxed{\quad
 H(\lfloor2^n\{D_0\}\rfloor\mid\mathcal A_0)=n\log2-o(n)
 \quad\Longrightarrow\quad
 \lim_{|t|\to\infty}
     \mathbb E\left|\int e(t x)\,d\lambda_\omega(x)\right|=0 ,
 \quad}                                                         \tag{1}
\]
where \(e(v)=\exp(2\pi i v)\). In particular the law of
\(D_0\) is Rajchman, meaning its Fourier transform tends
to zero at infinity. The conditional full dimension in
(1) is in the mean, sufficient for the conclusion in
the mean. The proof does not infer Fourier decay for an
arbitrary measure of full entropy dimension. The stationary
affine recursion will spread a single scale over a whole
interval of scales.

## 2. A translated mesh

For a real probability \(\lambda\), \(X\sim\lambda\),
define the mean binary child entropy deficit at log
scale v by
\[
   \delta_\lambda(v)=\log2-
       \int_0^1 H\big(\lfloor2\{e^v X+u\}\rfloor
                  \ \big|\ \lfloor e^v X+u\rfloor\big)\,du .    \tag{2}
\]
Here and in real scales only \(e^v=\exp(v)\). Each
conditional entropy in (2) is finite even if the integer
part has infinite entropy. We have \(0\le\delta_\lambda\le
\log2\). Write \(\delta_\omega=\delta_{\lambda_\omega}\).

Under the hypothesis of (1),
\[
              \int_0^T\mathbb E\delta_\omega(v)\,dv=o(T).
                                                                    \tag{3}
\]
Indeed at \(v=v_0+j\log2\), \(0\le j<n\), the sum of
the mean child entropies is the mean entropy of n
successive refinements given the original bin and
\(\mathcal A_0\). Use the same initial translate u,
so that \(\{2^j u\}\) is uniform at each refinement.
Equivalently the n refinements record
\(\lfloor 2^n\{e^{v_0}D_0+u\}\rfloor\) given
\(\lfloor e^{v_0}D_0+u\rfloor\) and u.

Uniformly for \(0\le v_0\le\log2\), this entropy is
at least \(n\log2-o(n)\). In fact taking the original
bin as extra conditioning costs at most
\[
     \log2+O(\log(2+R))+
                        n\log2\,\Pr(|D_0|>R)
\]
on the n fractional bits of (1), by splitting at any
fixed \(R\ge1\). Given the original bin and all n
refinements, the real variable lies in an interval of
length at most \(2^{-n}\), so the n fractional bits
have at most three possibilities. First send n to
infinity and then R to infinity. This proves the
assertion, and integration over \(v_0\) proves (3).

## 3. Uniform continuity of the local statistic

We give details because the sampled scales in §4 need
not lie on an evenly spaced mesh. The continuity modulus
of \(\delta_\lambda(v)\) can be taken independent of
the whole probability \(\lambda\).

For \(r>0,\ 0\le U<1\), write
\[
       J_r(x,U)=[x-rU,x+r(1-U)).
\]
Take \(X\sim\lambda\) and U independent uniform on
\([0,1)\). Given \(0<r\le R\) with
\(\eta=1-r/R<1/2\), one has
\[
 0\le\mathbb E\log\frac{\lambda(J_R(X,U))}
                         {\lambda(J_r(X,U))}
       \le H(\eta,1-2\eta,\eta)+2\eta .                         \tag{4}
\]
The H on the right is the entropy of the probability
vector. To see this, generate \(U=\{X/R+u\}\) by
a uniform independent mesh translate u. Condition on
u and on the containing large bin. Within this bin,
scaled to \([0,1)\), the position z of X has the
normalized restriction of \(\lambda\) and equals U.
The smaller interval is
\[
                          [\eta z,1-\eta+\eta z).
\]
It contains the entire central interval
\([\eta,1-\eta)\). If z is in the left edge of length
\(\eta\), it contains the part of that edge at and above z.
If z is in the right edge, it contains the part of that
edge at and below z.

Let the three conditional masses be a,b,c from left
to right. The conditional expectation of the log ratio
is at most \(H(a,b,c)+a+c\). For the central part use
the lower bound b on the retained mass. Within each
edge the negative log of the retained fraction of that
edge has expectation at most one. Indeed for a random
variable sampled from any probability on the line,
the inclusive tail probability evaluated at the sample
has probability at most u of being below u, and the
same holds for the lower tail. This follows by taking
the outermost such tail, or a monotone union, and
integrating the resulting exponential bound gives one.
This argument also permits atoms. The three masses
have means \(\eta,1-2\eta,\eta\) because the
unconditional U is uniform. Concavity proves (4).

At mesh size r the child entropy in (2) averaged over
the translate can be written as
\[
            \mathbb E\log\frac{\lambda(J_r(X,U))}
                   {\lambda(J_{r/2}(X,\{2U\}))}.
\]
This is the negative log of the conditional probability
of the actual child averaged over X and the translate.
Subtract this formula for sizes r and R, coupling by
the same X and U. The absolute difference is bounded
by twice the right side of (4), also using that
\(\{2U\}\) is uniform. This calculation involves
only log ratios with finite expectations. It proves
the required uniform continuity in v.

## 4. A single scale is controlled by many preceding scales

Set \(S_j=\sum_{i=0}^{j-1}s_i\) for positive j, \(S_0=0\)
and \(S_{-j}=-\sum_{i=-j}^{-1}s_i\). For every \(j\ge1\)
we have
\[
           \mathbb E\delta_\omega(v)\le
           \mathbb E\delta_{\sigma^j\omega}(v-S_j)
                 =\mathbb E\delta_\omega(v+S_{-j}).             \tag{5}
\]
For the inequality, condition additionally on
\(\mathcal A_j\) in the child entropy given the
coarse bin and \(\mathcal A_0\). This can only lower
that entropy. On this field \(D_0\) is a known
translation plus \(\exp(-S_j)D_j\). The uniform
mesh translate absorbs the translation, giving the
right side. The equality is by stationarity.

Take \(J=\lfloor v/(2+2\|s_0\|_\infty)\rfloor\) for
v large and average (5) over \(1\le j\le J\). The
new log scales lie in \([v/2,2v]\). We may discard
at most an \(\epsilon\) fraction in expectation to
ensure that each interval of length one contains at
most a fixed number L of retained scales. In fact
\[
                  \#\{i\in\mathbb Z: |S_i|\le1\}<\infty
                               \quad\text{a.s.}
\]
by the ergodic theorem in both directions and positive
mean. Take L large so the probability of exceeding it
is below \(\epsilon\). At j discard when this test
fails on \(\sigma^{-j}\omega\). Every other scale in
a unit interval containing a retained one is counted
by that retained test, by the cocycle identity.

By §3 fix \(0<b<1\) so for every \(\omega,w\)
\[
     \delta_\omega(w)
        \le\epsilon+\frac1b\int_{w-b}^{w}\delta_\omega(u)\,du .
\]
Use this for the retained scales. The integrals have
overlap at most L, giving
\[
      \mathbb E\delta_\omega(v)
        \le (1+\log2)\epsilon+
             \frac{L}{bJ}\int_0^{2v}\mathbb E\delta_\omega(u)\,du .
\]
With \(\epsilon\) fixed, (3) makes the second term tend
to zero. Thus \(\mathbb E\delta_\omega(v)\to0\).

## 5. Fourier decay

At \(v=\log|t|\), fix an integer l. The conditional
entropy deficit of l successive binary refinements,
averaged over the past and original mesh translate,
is
\(\sum_{j<l}\mathbb E\delta_\omega(v+j\log2)=o(1)\).
It is the mean KL divergence from the uniform law
of the l-bit child. By Pinsker the mean total
variation tends to zero. Replace \(e(|t|D_0+u)\)
by its value at the left endpoint of that child,
at cost at most \(2\pi 2^{-l}\). Its uniform mean
over children is zero for \(l\ge1\). Average first
within the coarse bin and then use the triangle
inequality over bins. Removing the translate multiplies
the expectation by a factor of modulus one. This
bounds the limsup in (1) by \(2\pi 2^{-l}\). Let
l tend to infinity and use conjugation for negative t.

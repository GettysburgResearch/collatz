# Where the large values of the ternary density occur

**PROPOSED written theorem.** Use the Haar probability m on the
ternary integers, the raw and geometric rows \(R_n,W_n\), and
their common pointwise limit D from [VARIATION](VARIATION.md).
We use the moment and tail limits in [TAIL](TAIL.md) and the
coding bound in [SPECTRUM](SPECTRUM.md), with their stated inputs.
In particular the claims at the critical power two use the
comparison in [TAO](TAO.md).

Write \(\mu_r\) for the law from SPECTRUM §4. Read independent
bits of mean r **backwards** from the output. For a chronological
word v write \(q(v)\) for its number of ones,
\(a_v=3^{q(v)}2^{-|v|}\) for its slope and \(B_v\) for the
cylinder of addresses at which v is legal. Thus \(m(B_v)=3^{-q(v)}\).
Each additional bit on the left gives a nested cylinder, and
\(\mu_r\) is the law of the intersection point.

We claim the weak convergence of probability measures
\[
 \boxed{\displaystyle
            m(\,\cdot\mid D>x)\ \longrightarrow\ \mu_{3/4}
                                  \qquad(x\to\infty).}             \tag{1}
\]
There is a sharp transition in (1) if the number of trits k
is allowed to grow. Let \(\Phi\) be the standard normal
distribution function. With natural logarithms put
\[
   a=\log3-\tfrac43\log2>0,\qquad b=\tfrac23\log2.
\]
Use total variation distance on the first k trits, the supremum
over unions of depth-k cylinders. Uniformly for integers \(k\ge1\),
\[
 \boxed{\displaystyle
  \left\|m(\,\cdot\mid D>x)-\mu_{3/4}\right\|_{\mathrm{TV},k}
      =1-\Phi\!\left(\frac{\log x-ak}{b\sqrt k}\right)+o(1)
                          \qquad(x\to\infty).}                    \tag{1a}
\]
In particular the transition is at \(k\sim(\log x)/a\),
with a window of order \(\sqrt{\log x}\).

For every fixed \(p\ge2\) there are also two weak limits
\[
 \boxed{\displaystyle
 \frac{W_n^p\,dm}{\int W_n^p\,dm}\longrightarrow \mu_{1-2^{-p}},
 \qquad
 \frac{R_n^p\,dm}{\int R_n^p\,dm}\longrightarrow
                    \mu_{3^{p-1}/(1+3^{p-1})}.}                   \tag{2}
\]
Thus both square weights give exactly the law in (1).
The comparisons in (2) hold in total variation **on the first k
trits** for any \(k=o(n)\). At \(p>2\) they hold even for
\(n-k\to\infty\) in the geometric case and
\(\limsup k/n<3^{p-1}/(1+3^{p-1})\) in the raw case.

Each limiting law is singular. With \(\gamma=\log_2 3\),
\(\mu_r\)-almost every z has
\[
 \lim_{k\to\infty}
     \frac{-\log_3\mu_r\{z':z'\equiv z\bmod 3^k\}}{k}
                      =\frac{H_2(r)}{\gamma r},\qquad D(z)=\infty ,
                                                                    \tag{3}
\]
where \(H_2\) is binary entropy. Thus the limits record the
location of high values at every fixed precision. They do not
exclude peaks at moving ordinary addresses.

## 1. Conditioning on a high value

Use \(K>0\) and \(\mu=\tfrac34\log3-\log2\) from TAIL §§7–8
with natural logs. Put \(C=K/(2\mu)\), so that
\(x^2 m\{D>x\}\to C\). For a chronological word v write
\[
          T_v f(z)=a_v\mathbf1_{B_v}(z) f(I_v z)
\]
where \(I_v\) inverts its affine map. With m conditioned on
\(B_v\), the inverse is Haar distributed. For a gap of length g
(one followed by \(g-1\) zeros), \(T_v\) is \(C_g\) of TAIL.

For a word v of j gaps put
\[
      d_v=T_v D,\qquad p_v=m(B_v)a_v^2=3^{-j}a_v^2 .
\]
The number \(p_v\) is the probability of its gaps in reverse
order with independent lengths G of probabilities
\(\Pr_*(G=g)=3\cdot4^{-g}\) for \(g\ge1\). These are just the
waiting times for ones at bias \(3/4\). In particular the
depth-k cylinder containing a code sampled from \(\mu_{3/4}\)
is \(B_v\) for the word of its first k backwards gaps.

### A uniform estimate for stopped words

Starting with the empty word, at each stage either stop at v
or prepend every possible gap to v. Stop by depth k, allowing
different depths on different branches. Let \(\mathcal L\)
be the countable set of stopped words. We have
\[
       \sum_{v\in\mathcal L}p_v=1,\qquad
       D=\sum_{v\in\mathcal L}d_v \quad\text{almost everywhere}.
\]
The second identity follows by iterating the geometric recurrence
of TAIL §7 since \(T_v\) sends null functions to null functions.
Cylinders of different stopped words can overlap.

Suppose \(x\to\infty\) and \(\sup_{\mathcal L} a_v=o(x)\),
allowing k and the stopping rule to vary. Uniformly over every
sublist I of \(\mathcal L\), put
\(Y_I=\sum_{v\in I}d_v,\ p_I=\sum_{v\in I}p_v\). Then
\[
                x^2 m\{Y_I>x\}= C p_I+o(1).                      \tag{4}
\]
Indeed \(H(t)=\int(D-t)_+\,dm\sim C/t\) by integrating TAIL (14).
For \(t\) any fixed positive multiple of x we have
\[
 \begin{split}
     \int(Y_I-t)_+\,dm
       &\ge \sum_{v\in I}\int(d_v-t)_+\,dm\\
       &=\sum_{v\in I}m(B_v)a_v H(t/a_v)
        = (C p_I+o(1))/t .
 \end{split}
\]
Here \(t/a_v\) tends uniformly to infinity. The inequality uses
superadditivity of the positive part after subtracting the
threshold. Since the integrals for I and its complement sum
to at most \(H(t)\), this is equality up to \(o(1/t)\).
For \(0<\epsilon<1\), differences at \(x,(1+\epsilon)x\)
divided by \(\epsilon x\) give a lower bound on \(m\{Y_I>x\}\).
Differences at \((1-\epsilon)x,x\) give the upper bound.
After multiplying by \(x^2\) these bounds are
\(C p_I/(1+\epsilon)+o(1)\) and \(C p_I/(1-\epsilon)+o(1)\).
Let \(\epsilon\) decrease to zero to get (4).

At fixed k take all k-gap words, with slopes at most
\((3/2)^k\). For a union B of depth-k cylinders keep just the
words with \(B_v\subset B\). Then \(Y_I=D\mathbf1_B\) almost
everywhere and \(p_I=\mu_{3/4}(B)\). This proves (1) and
(1a) for bounded k.

### The growing precision threshold

It remains to consider any sequence \(k\to\infty,\ x\to\infty\).
Set \(u=k^{1/4}\) and
\(S_j=\sum_{i=1}^j(\log3-G_i\log2)\) under \(\Pr_*\), starting
at \(S_0=0\). Thus \(S_j\) is the log slope through j gaps and
its increments have mean a and standard deviation b.

Stop at the first \(j\le k\) with \(S_j\ge\log x-u\), or
at k if there is none. Allow stopping at zero. Every stopped
slope is at most \(\max(1,(3/2)xe^{-u})=o(x)\). For any B
as above let I consist of the depth-k words that **did not**
reach the threshold through k and have \(B_v\subset B\).
Then \(Y_I\le D\mathbf1_B\), and
\[
    p_I\ge\mu_{3/4}(B)-\Pr_*\{\max_{0\le j\le k}S_j\ge\log x-u\}.
\]
By (4), \(m(B\mid D>x)\ge p_I-o(1)\) uniformly in B. This
bounds the distance in (1a) from above by the crossing
probability plus \(o(1)\).

For a lower bound let B be the union of \(B_v\) for **all**
k-gap words with \(\log a_v>\log x+u\). Then
\[
       \mu_{3/4}(B)\ge\Pr_*\{S_k>\log x+u\},\qquad
       m(B)\le\sum_{\text{these }v}p_v/a_v^2\le x^{-2}e^{-2u}.
\]
Thus \(m(B\mid D>x)=o(1)\). Both bounding probabilities have
the asymptotic in (1a) by the central limit theorem. Indeed
\(\max_{0\le j\le k}S_j-S_k\) has the law of
\(\max_{0\le j\le k}(-S_j)\) by reversing the increments, and
is tight by positive drift. The two threshold displacements
are \(o(\sqrt k)\), and convergence to a continuous distribution
function is uniform. This proves (1a).

## 2. Sampling by a power of a finite row

For either family \(F_n=W_n,R_n\) let \(J_n=\int F_n^p\,dm\).
Take v to range over words of l gaps or l raw bits respectively,
\(0\le l\le n\). In both cases \(F_n=\sum_v T_v F_{n-l}\).
The nonnegative density
\[
             \frac1{J_n}\sum_v (T_v F_{n-l})^p
\]
is at most \(F_n^p/J_n\) and has integral
\[
          \frac{J_{n-l}}{J_n} B_p^l,\qquad
 B_p=\begin{cases}
       3^{p-1}/(2^p-1)&\text{geometric},\\
       (1+3^{p-1})/2^p&\text{raw}.
    \end{cases}
\]
Here each term contributes \(3^{-q(v)}a_v^p J_{n-l}/J_n\).
By TAIL §§5,7 the integral tends to one for \(l=o(n)\) at
\(p=2\), or for \(n-l\to\infty\) at \(p>2\). Thus after
normalizing this smaller density the total variation error
is \(o(1)\).

The normalized sum first samples v with probability
\(3^{-q(v)}a_v^p/B_p^l\), then an address in \(B_v\).
For geometric rows take \(l=k\). The gap probabilities are
\((2^p-1)2^{-pg}\), giving the first law of (2) on k trits.
For raw rows the bits have mean \(r=3^{p-1}/(1+3^{p-1})\)
independently. Couple them to the first l backwards bits of
the coding. The two addresses agree through k trits whenever
\(q(v)\ge k\). At \(k=o(n)\) take, for example,
\(l=\lceil\sqrt{n(k+1)}\rceil\) for large n. For \(p>2\)
and \(\limsup k/n<r\) take \(l=n-\lfloor\sqrt n\rfloor\).
The failure probability tends to zero by the binomial law.
This proves all comparisons in (2).

## 3. Local dimension

For each indicated bias \(r>\log_3 2\), [SPECTRUM §4](SPECTRUM.md)
gives \(D=\infty\) almost surely under \(\mu_r\), and zero mass
for every Borel set of dimension below \(d=H_2(r)/(\gamma r)\).
At depth k there are at most \(3^{k(d-\epsilon)}\) cylinders
of mass greater than \(3^{-k(d-\epsilon)}\). The set covered
infinitely often by these has dimension at most \(d-\epsilon\)
for \(0<\epsilon<d\), so is null. This gives the lower limit
in (3). For the opposite direction stop the sampled backwards
bits at the first time t with k ones. Their word has probability
\(r^k(1-r)^{t-k}\), a lower bound for the mass of its cylinder.
Since \(t/k\to1/r\) almost surely, this gives upper limit d,
proving (3).

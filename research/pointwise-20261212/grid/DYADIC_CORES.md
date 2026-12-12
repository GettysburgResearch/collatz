# Common dyadic supports from exponentially many integer seeds

**Proposed written theorem, source-qualified.** Let
\(F_b(x)=(3^b x+b)/2\), for either bit b without parity restrictions.
Write \(U_k(v)\) for the set of distinct outputs from an integer v
using exactly k bits, retaining only exact denominator \(2^k\).
Use the real random variable R of
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md),
obtained by composing independent fair bits starting from zero with
the first bit outermost and passing to the limit. Put
\(c_I=\Pr(R\in I)/\sqrt\pi\) for an interval I, possibly all of
\(\mathbb R\). In particular \(c_{[1,4)}>0\).

We obtain the following upper estimates complementary to
[DYNAMICS_REACH](DYNAMICS_REACH.md) and [BRIDGES](BRIDGES.md).

* For any \(V=2^{o(k)}\), \(V\ge1\),
  \[
       \#\left(I\cap\bigcup_{0\le v\le V} U_k(v)\right)
                   =(c_I+o(1))\,2^k/\sqrt k.                       \tag{1}
  \]
  In fact the entire union differs from \(U_k(0)\) by
  \(o(2^k/\sqrt k)\) points. The seeds range over integers.
* For some absolute \(a>0\) the union for \(V=2^{ak}\)
  is still \(O(2^k/\sqrt k)\) even on the whole line.
* For **each fixed** nonnegative integer v,
  \[
      |U_k(v)\mathbin\triangle U_k(0)|
                        \ll_{v,\epsilon} 2^k k^{-3/2+\epsilon}.      \tag{2}
  \]
  Thus for every positive x with bounded ordinary orbit the **full**
  arbitrary-length reachable set of exact denominator \(2^k\)
  has the same asymptotic (1) and the same symmetric difference
  estimate (2), with constant allowed to depend on x.
  Indeed the full set is the union over the finitely many ordinary
  states v by the denominator rule of DYNAMICS_REACH §1.

In particular the escape side of BRIDGES requires the contribution of
states exponentially large in k. Our estimates do not bound that
contribution for arbitrary x.

## 1. A dyadic grid at several depths

For \(1\le n\le k\) and positive integer H let
\[
   K_{k,n}(H)=
    \{F_w(z): |w|=n,\quad 0\le z<H,\quad z\text{ dyadic of
                      exact denominator }2^{k-n}\}
                            \cap \{a/2^k:a\text{ odd}\}.
\]
At n equal to k, the input z is an integer, and the first bit of w
must be wrong for z. At n less than k, every word qualifies. Read
words in chronological order. We will use
\[
 \begin{aligned}
 |I\cap K_{k,n}(1)|&=(c_I+o(1))2^k/\sqrt n,                         (3)\\
 |K_{k,n}(H)\setminus K_{k,n}(1)|&\ll_{H,\epsilon}
                                      2^k n^{-3/2+\epsilon},        (4)
 \end{aligned}
\]
uniformly in \(k\ge n\to\infty\). Statement (4) also holds for
inputs in \([0,H)\) compared with inputs in \([v,v+1)\) at the
same depth, for every integer \(0\le v<H\). This last version gives
(2) by using both choices of the reference interval at \(n=k\).

### Applying the class theorem

We specify the inputs from
[PR 230, MAXWELL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md).
The seed in that note is a pair consisting of a real and a ternary
value. For \(z\in[0,1)\) of exact denominator \(2^{k-n}\), take
\((z,z)\), since a dyadic rational belongs to \(\mathbb Z_3\).
For any sampled word w and an alternative grade indexed by
\(d=Q_w-Q_{w'}\), where Q counts ones, the only possible new input
in \([0,1)\) is
\[
                z_d=3^d z+h_d,\qquad h_d\in\mathbb Z[1/3].
\]
Here \(h_d\) is uniquely specified by requiring the new input to
belong to \(\mathbb Z_3\) as well. This is the map of MAXWELL §1.
It gives a dyadic rational of the **same** reduced denominator,
including the integer case. Indeed a common denominator has only
primes 2 and 3, ternary integrality clears 3 and adding \(h_d\)
preserves a negative dyadic valuation. Equality of real outputs of
the two words implies equality also at three, since all the data
are rational. The endpoint multiplicity in \(K_{k,n}(1)\), counting
all word and seed representations, is therefore exactly the fused
class size M in MAXWELL (4). In the integer case retaining the odd
numerators does not remove any representation of a retained point.

For a uniform chronological word and any fixed seed, the law of
\(M/\sqrt n\) converges uniformly in the seed to
\[
                   4u^2 e^{-u^2}\,du/\sqrt\pi\qquad(u>0)
\]
by MAXWELL §§1–5, with uniformly integrable reciprocals by (7)
there. The limiting real endpoint R is independent of this class
limit. Indeed, for \(l=\lfloor\sqrt n\rfloor\), the class by date
\(n-l\) is contained in the final class, and their sizes divided
by \(\sqrt n\) have the same limiting law. Hence the difference
of the scaled sizes tends to zero in probability. The earlier size
is independent of the last l bits. The real endpoint differs by
\(o_{\Pr}(1)\) from the result of applying just those l bits to
zero. This follows for example by the uniform square-root moment
bound for the preceding endpoint and the geometric decay of the
square-root moment of the l-bit slope.

When \(n=k\) we require that the first bit be one. For seed zero
all the comparison arms start at \(3^d U\) with U Haar binary, so
their first parities agree. After that step use the first state
\(U'=T U\), still Haar under the conditioning. The new d-arm is
\[
                        3^d U'+(1-3^d)/2 .
\]
These are exactly the comparison arms for the new fixed seed
\((1/2,1/2)\), since the displayed offsets belong to
\(\mathbb Z[1/3]\) and the image of \(1/2\) is \(1/2\). Relative
grades have not changed. The same class limit and integrability
therefore hold under this conditioning, and the independence
argument still applies. In either case there are exactly \(2^{k-1}\)
sample pairs of seed and word. Weight the endpoint indicator by
\(1/M\) and use the limiting reciprocal mean \(2/\sqrt\pi\).
There is no boundary mass by DENSITY. This proves (3).

### Comparing two different seed intervals

Fix z in \([0,H)\) as in the grid definition. Keep the central
source U Haar and use all **nonzero** d with inputs \(z_d\) now
required to lie in \([v,v+1)\) instead. The same choice of
\(h_d\in\mathbb Z[1/3]\) exists uniquely by translating by v.
Use the dyadic arms \(U_d=3^d U+h_d\), the central arm being
\(U_0=U\) with \(h_0=0\). Any fusion with the center by time n
gives an alternative representation from the specified interval
by the affine identity of MAXWELL §1. We claim
\[
          \Pr(\text{no such fusion by time }n)
                           \ll_{H,p} n^{-p/2}\qquad(0<p<3).       \tag{5}
\]

Here are details of why the small-class argument still applies
despite changing the seed interval on all the other arms.
On any finite list with smallest index a, relative to \(U_a\)
each arm is
\[
  U_d=3^{d-a}U_a+c_d,\qquad
  c_d=z_d-3^{d-a}z_a\in\mathbb Z,\qquad
  |c_d|\le H(1+3^{d-a}).
\]
Use \(z_0=z\) here. Integrality follows from membership both in
\(\mathbb Z[1/3]\) and in \(\mathbb Z_3\). Every low binary
prefix is equivalent to the corresponding prefix on the center.

In MAXWELL §§3–4 take \(s=1\) and any fixed test indices
\(d_j^\pm\) in the two specified ranges at each scale. No fusion
implies every event \(A_j\) of that argument. The proof of its
conditional estimate (8) uses the displayed bounds of MAXWELL (5)
only through the offset
\(2^{-t}3^{Q_d(t)}|c_d|\) after a restart. On the good-grade
event this is \(O_H(2^{-\mu t+O_B(\sqrt t)})\), where
\(\mu=1-\tfrac12\log_2 3\), so the same three-arm estimate (8)
holds for all sufficiently large t at fixed B, K and H. The
exceptional prefix event there uses only single-arm moments.
The moment estimate (9) and the iteration in §4 use the fair
conditional laws and this same (8), and give (5) with the initial
bounded scales absorbed in the constant. This use includes their
coalescing grade limit input. There is no need to average over the
test indices. The estimate is under unrestricted fair bits, an
upper bound that can be used before imposing an exact denominator.
Summing (5) over at most \(H2^{k-n}\) seeds and \(2^n\) words
proves (4).

## 2. Simultaneous control over a linear range of depths

Fix H large and let \(n\to\infty\) with \(n\le k\). We show
uniformly that
\[
     \left|\left(\bigcup_{n\le l\le k} K_{k,l}(H)\right)
                 \setminus K_{k,n}(1)\right|=o(2^k/\sqrt n).        \tag{6}
\]
The option of **all** these depths is important. In particular
we avoid summing the error in (4) over a linear number of dates.

Take
\[
            \rho=\frac{1+\sqrt{3+1/H}}{2\sqrt2}<1.
\]
For a current state \(z\ge H\), a random fair step gives
\(\mathbb E\sqrt{F_b(z)}\le\rho\sqrt z\).
Starting in \([0,H)\), the first new state is at most \(2H\).
The chance that each of the next j states is at least H is
therefore at most \(\sqrt2\rho^{j-1}\), by restricting to the
surviving states at each step and applying Markov's inequality.

For any output in the union choose the last visit to \([0,H)\)
before or at the date n bits remain in its representation.
There are \(n+j\) bits left at that visit, \(0\le j\le k-n\).
The current state has exact denominator \(2^{k-n-j}\):
if the original state was an integer, the output restriction forced
a wrong first branch, and otherwise the exponent always increases
by one. Thus this output belongs to \(K_{k,n+j}(H)\). For each
\(j\ge1\) the first j further states must stay at least H. There
are at most \(H2^{k-n-j}\) possible inputs at the visit, and
\(2^{n+j}\) possible words before that restriction. Consequently
\(j>C\log n\) together cost \(O_H(2^k n^{-2})\) by the geometric
bound for a sufficiently large fixed C.

For the remaining j, use
\[
               K_{k,t+1}(1)\subset K_{k,t}(2)
                         \qquad(n\le t<k).
\]
Indeed the first new state is less than two, and its denominator
is as required. The union for \(0\le j\le C\log n\) therefore
adds to \(K_{k,n}(1)\) at most
\(O_H(2^k(1+\log n)n^{-5/4})\) points by (4), used on the
initial comparison with H and on each consecutive inclusion with
2. This proves (6). The proof would fail without the condition
\(l\le k\), since an integer path can run before the denominator
starts to grow.

## 3. Removing the high initial segment

Let \(0\le t<k\) and put \(n=k-t\). A length-k word from
an integer \(0\le v\le V\) giving the required denominator
either reaches \([0,H)\) by time t, or avoids it through t.
In the first case its output belongs to the union in (6). In the
second case the fair-word probability is at most
\(\rho^t\sqrt{v/H}\) by the same moment argument, so a bound
for the number of exceptional outputs from **all** seeds is
\[
                         O_H(2^k \rho^t V^{3/2}).                  \tag{7}
\]
For \(V=2^{o(k)}\) choose
\(t=\lceil C'(\log V+\log k)\rceil=o(k)\) to make (7)
\(O(2^k k^{-2})\). Use (6), (3) and the inclusion of
\(U_k(0)=K_{k,k}(1)\) in the union of outputs. This proves (1)
and the symmetric difference assertion for that union.
For the exponential claim take \(t=\lfloor k/2\rfloor\)
and any \(0<a<-(\log_2\rho)/3\). Then (7) is exponentially
smaller than \(2^k\), and (6) and (3) give the desired bound.

More generally (7) is valid with \(V^{3/2}\) replaced by the sum
of the square roots of the chosen seeds. Also the exponent
\(1/2\) on each seed may be replaced by any \(0<\theta<1\),
using
\(\rho_\theta=(1+(3+1/H)^\theta)/2^{1+\theta}<1\)
for H sufficiently large depending on \(\theta\). For example
if there are only \(2^{o(k)}\) chosen seeds, each of size
\(\le 2^{(\mu-\epsilon)k}\), they have \(O_\epsilon(2^k/\sqrt k)\)
outputs together. Indeed
\(-\theta^{-1}\log_2\rho_\theta\) tends to \(\mu\)
on sending H to infinity and then \(\theta\) to zero.
Choose these parameters so that this ratio exceeds
\(\mu-\epsilon/2\), and use \(t=\lfloor(1-c)k\rfloor\)
for a sufficiently small positive c. This leaves a linear
number of outer bits for (6).

## 4. Verification scope

[DyadicCores.lean](DyadicCores.lean) checks the binary denominator
step, the successive-depth inclusion, the extraction of a
representation beginning at the last bounded visit with n or more
bits left, and the affine comparison in the first-bit conditioning.
The class estimates with their imported limit theorem, the counting
estimates and the asymptotics are written arguments.

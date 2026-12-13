# Brownian motion with intervals of absorption

**PROPOSED written results.** The critical-scale law in
[CROSSOVER](CROSSOVER.md) extends to the two entire count
processes. This note also gives an explicit class of shifts
with arbitrarily many absorption intervals. The basic version
uses classical inputs. One extension to variable primes is
conditional on an unverified December 11 OpenAI preprint.

## 1. The joint process at critical scale

Use \(T(2u)=u,\ T(2u+1)=3u+2\), Haar binary x and
\(y=x+2^a g\), where \(a\to\infty\) and g is any odd positive
integer varying with a. Let \(k/\sqrt a\to c\in(0,\infty)\).
Write \(Q_j\) for the number of odd departures through j steps,
\(b_*=\lfloor a/2\rfloor,\ z=(Q_a(x)-b_*)/k\).
Consider the two processes at times \(t=j/k\in[0,1]\),
interpolated linearly,
\[
       \frac{2(Q_{a+j}(v)-Q_a(v))-j}{\sqrt k},
                    \qquad v=x,y .                               \tag{1}
\]
Use \(\gamma=\log_2 3,\ A=1/2,\ B=1/\gamma-1/2\).
For all integers \(q\ge0,\ u\ne0,\ \gcd(u,6)=1\) put
\[
           Q=(q-b_*)/k,\qquad r=k^{-1}\log_2 |u|,\qquad
           p=\min(1,k^{-1}v_2(g3^q-u)).
\]
Keep \(r<p\). Pass to any subsequence on which these lists
converge locally on \(r<p\) as in CROSSOVER §1, writing the
limiting list as \((Q_i,r_i,p_i)\). Put
\[
 \tau_i(z)=\max\left(\frac{Q_i-z}{A},
                \frac{z-Q_i+r_i/\gamma}{B}\right),\qquad
                 J_i(z)=(\tau_i(z),p_i).                          \tag{2}
\]
Use the empty interval when its lower endpoint is no smaller
than the upper one. These are precisely the times in triangle i
at spatial location z.

**G14.** On this subsequence z and the two processes (1) converge
jointly to \(Z,\ Y-X,\ Y+X\) with the following construction.

1. Draw \(Z\sim N(0,1/(4c^2))\) and two independent standard
   Brownian motions U,W independent of Z.
2. Starting at zero let X follow \(U/\sqrt2\) in increments.
   During each \(J_i(Z)\) freeze X from its first hit of zero
   until the right endpoint. Include a zero at the starting
   endpoint as a hit. If there is no hit, continue as usual.
   At release use the subsequent increments of U.
3. Write \(L(t)\) for half the total unfrozen time through t.
   Put \(Y(t)=W(t-L(t))\).

Almost surely only finitely many nonempty intervals are used
and they have disjoint interiors. The number of disagreeing
dates through the first \(\lfloor kt\rfloor\) released steps
divided by k converges jointly to L. If the limiting list is
empty the two limiting processes are independent standard
Brownian motions.

**Proof.** We use CROSSOVER §§1–4 with all dependencies there.
By (4) of that note, \(\sum_i(p_i-r_i)\le1\). The projection
of triangle i on the z axis has length
\((p_i-r_i)/\gamma\), and Z has bounded density. The count
of nonempty intervals has finite expectation. Disjointness
follows from disjoint interiors of the triangles.

Let \(X^{(k)}\) be half the difference of (1), second minus
first, and \(Y^{(k)}\) half their sum. Thus \(X^{(k)}=D_j/\sqrt k\)
where \(D_j\) is the gap in the released odd counts. Keep the
two clocks of CROSSOVER §3, the fractions of the k dates so far
spent on disagreements and on ties of the odd counts. As there,
pass to a further limit \(Z,X,Y,L,J\). Conditional on almost
every Z, X and Y are continuous martingales starting at zero
with
\[
    [X]=L,\quad [Y] (t)=t-L(t),\quad [X,Y]=0,\qquad
             2L(t)=t-J(t).
\]
Indeed at each date one of the two has a fresh fair increment
of size \(1/\sqrt k\), the other has zero increment, and this
choice is predictable. The fourth moment bounds and martingale
passage apply to both. By CROSSOVER (6)–(7), \(dJ\) is carried
by \(X=0\) inside the indicated intervals.

We need the converse dynamical assertion, that X stays at
zero after a hit inside an interval. For any rectangle
\[
                 [z_1,z_2]\times[s,t]
\]
strictly inside a limiting triangle, one has
\[
  \mathbb E\big[(|X(t)|-|X(s)|)1_{\{z_1<Z<z_2\}}\big]=0.        \tag{3}
\]
Indeed approximate the triangle by actual \(q,u\). Take the
first tie j at or after \(\lfloor ks\rfloor\) and consider
only ties up to \(\lfloor kt\rfloor\). For \(z\in[z_1,z_2]\)
and common grade m within \(k^{2/3}\) of \(j/2\), the strict
interior margins give
\[
    b+m\ge q,\quad 2^{-j}|u|3^{b+m-q}\le1,\quad
          v_2(g3^q-u)\ge\lfloor kt\rfloor,\qquad b=Q_a(x).
\]
These are the three inequalities used in CROSSOVER §4.
The same replacement of the fresh shift at the tie by
\(2^{-j}u3^{b+m-q}+I'_j-I_j\) is integral and preserves every
parity through \(\lfloor kt\rfloor\). The stopped intercept
estimate and uniform future moment bound in
[DEFECT_CAPACITY §4](DEFECT_CAPACITY.md) give \(O(1)\)
expected further absolute drift on the retained tie prefixes.
Atypical grades at that tie have probability \(o(1)\) by a
binomial union bound and cost \(O(\sqrt k)\) conditionally.
There is no expected absolute drift before the tie on this
interval. Divide by \(\sqrt k\) and pass to the limit to get (3).

Conditionally on Z, \(|X|\) is a submartingale. Thus (3)
over rational rectangles, then continuity and the moment bounds,
give that \(|X|\) is a martingale on the closure of each nonempty
\(J_i(Z)\) for almost every Z. A nonnegative martingale stays at
zero after its first hit there by optional sampling. Consequently
\(dL/dt=0\) after the hit up to release. Before the hit and outside
these intervals, \(dL/dt=1/2\) almost everywhere by the support
of \(dJ\). This identifies L as in step 3.

For clarity, write \(\ell=dL/dt\) using the preceding predictable
version up to time-null sets. In the conditional law enlarge
by an independent Brownian motion B' and set
\[
  U=\sqrt2 X+\int 1_{\{\ell=0\}}\,dB',\qquad
  W'=\int (1-\ell)^{-1/2}\,dY .
\]
Their bracket matrix is time times the identity. By Lévy's
characterization these are independent standard Brownian motions.
The equation \(dX=1_{\{\ell>0\}}dU/\sqrt2\) and the finite list
of intervals construct X from U alone by step 2. Conditional on
U, \(Y=\int\sqrt{1-\ell}\,dW'\) thus has law \(W(t-L(t))\)
with an independent standard Brownian W. This proves uniqueness
of the subsequential limit and G14.

## 2. Shifts given by sparse rational sums

Allow a fixed positive number d of summands, and prescribe
\[
         g3^{b_*}\equiv\sum_{i=1}^d y_i\bmod 2^k,\qquad
          y_i=2^{m_i}3^{n_i}u_i,\qquad v_2(u_i)=v_3(u_i)=0 .     \tag{4}
\]
All exponents are integers. The \(u_i\) are nonzero rationals
with numerators and denominators of log size \(O(k)\).
Use binary congruence for rationals with odd denominators.
Take \(0=m_1<m_2<\cdots<m_d<k\) with limits
\(0=t_1\le t_2\le\cdots\le t_d\le t_{d+1}=1\) for \(t_i=\lim m_i/k\)
when \(i\le d\). Assume \(n_i=O(k)\) of either sign,
\(\log_2|u_i|=O(k)\), and the indicated limits exist,
\[
       N_j=\min_{i\le j}\lim n_i/k,\qquad
       \Lambda_j=\max_{i\le j}\lim k^{-1}\log_2|y_i| .
\]
Consider the following two versions.

* **Classical.** Outside some fixed finite prime set, the parts
  of the numerators and denominators, with multiplicity, have
  logarithm \(o(k)\). In particular one can use any rationals of
  log height \(o(k)\), or arbitrary powers of fixed primes within
  the stated size bounds.
* **Conditional.** Allow any primes, provided
  \(\log\operatorname{rad}(u_i)=o(k)\), where the radical
  is the product of distinct prime factors of numerator and
  denominator together. We assume precisely
  the short logarithmic tangent input specified in
  [TANGENT](../cycles/TANGENT.md), from
  [OpenAI, December 11 preprint, pinned source](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L5316-L5339).
  Its proof has not been verified here.

**G15.** Put \(S_j=\sum_{i\le j}y_i\). Pass to a subsequence
on which each assertion \(S_j\in\mathbb Z[1/3]\) has constant
truth value. This is automatic when all \(u_i\) are integral.
The complete limiting triangle list is given by
\[
    (Q_j,r_j,p_j)=(-N_j,\ \Lambda_j-\gamma N_j,\ t_{j+1})
         \qquad(1\le j\le d),                                    \tag{5}
\]
omitting a term whenever \(r_j\ge p_j\) or
\(S_j\notin\mathbb Z[1/3]\).
Thus G14 gives the full limit in either version without
further subsequence extraction. The intervals
even have disjoint time projections, since \(r_j\ge t_j\).

For example with \(m_i=\lfloor (i-1)k/d\rfloor,\ n_i=0,\ u_i=1\)
there are d consecutive time ranges. At \(Z=-At_j\) triangle j
starts at \(t_j\), but each later apex has moved to the left.
To obtain d intervals on **one** vertical line of positive
probability, take \(n_i=-\lfloor A(i-1)k/d\rfloor\) instead.
Then \(\Lambda_j=(1-\gamma A)t_j,\ Q_j=At_j,\ r_j=t_j\),
so all apices lie on \(z=0\), and all d intervals are nonempty
for Z sufficiently close to zero.

**Proof of G15.** Use [TANGENT §3 (8)](../cycles/TANGENT.md).
In the classical version use the unconditional full-charge form
at the end of that section with S including infinity, two, three,
and the fixed prime set. In the conditional version take just
infinity, two and three. For any fixed number of nonzero summands
integral outside S with no vanishing nonempty subsum and heights
\(O(k)\), it gives the following estimate at each \(v\in S\),
\[
 \log_2\left(\frac{\max_i|y_i|_v}{|\sum_i y_i|_v}\right)
     \le \sum_i c_i+o(k).                                         \tag{6}
\]
Here \(c_i\) is the full outside log in base two in the classical
case, and in the other case the outside log with each prime order
capped at the number of summands minus one. The little-oh form
follows by taking the arbitrary height coefficient to zero.
One summand needs no theorem. To apply (6) to rational sums
here, multiply every term by the same product of the denominators
of the \(u_i\). This does not change the ratio. The resulting
terms are integral outside S with heights \(O(k)\). The added
outside charges are \(o(k)\) even for the capped version, by
subadditivity of the capped orders and fixed d. For the terms
in (4) the total charge is \(o(k)\). There are no vanishing
subsums by the distinct binary orders.

Apply (6) to \(S_j\) at infinity and three,
and also use the triangle inequalities there. We obtain
\[
     k^{-1}\log_2|S_j|\longrightarrow\Lambda_j,\qquad
                 k^{-1}v_3(S_j)\longrightarrow N_j .
\]
Thus \(q=b_*-v_3(S_j)\ge0\) for large k. Whenever
\(S_j\in\mathbb Z[1/3]\), the number \(u=3^{-v_3(S_j)}S_j\)
is an integer prime to six. The binary
precision of this pair is exactly \(m_{j+1}\) for \(j<d\)
and at least k for \(j=d\). The resulting parameters approach
(5), realizing every indicated triangle.

Conversely suppose actual \(q,u\) give a limiting triangle
\((Q,r,p)\) with \(r<p,\ |Q|<\infty\). Let j be the last index
with \(t_j<p\), and put \(y=3^{b_*-q}u\). The order of
\(S_j-y\) at two is at least \(pk-o(k)\), since the remaining
terms have \(t_i\ge p\). Its summands have heights \(O(k)\),
and the extra term after clearing denominators has outside charge
at most \(\log_2|u|+o(k)=rk+o(k)\).
If they had no vanishing subsum on an
infinite subsequence, (6) at two would give \(p\le r\).
A vanishing subsum has to include \(-y\).
Omitting any of \(y_1,\ldots,y_j\) from it would give
\(v_2(S_j-y)\le m_j\) by the distinct binary orders, impossible
since \(t_j<p\). Hence \(y=S_j\) for all sufficiently large k.
In particular \(S_j\in\mathbb Z[1/3]\).
The normalization at three determines q and u uniquely, proving
there are no further positive-height triangles.

## 3. An explicit individual profile

In particular for \(g3^q\equiv u\bmod2^k\) with
\((q-b_*)/k\to Q,\ k^{-1}\log_2|u|\to r\) and u prime to six
as in either version of G15, only \((Q,r,1)\) can occur.
For both weights in CROSSOVER the normalized limit is
\[
  1-\int_{\min(r,1)}^1 w(t)
              \Pr(Q-At<Z<Q+Bt-r/\gamma)\,dt .                    \tag{7}
\]
Indeed conditionally on Z, X follows Brownian motion at speed
one half up to the interval start, after which its absolute
first moment stays constant. Use (9) in CROSSOVER for the
second moment. If \(r\ge1\), both fluctuations in (1) have
independent standard Brownian limits.

In contrast, take \(g3^q\equiv u/v\bmod 2^k\) with the same q
condition, coprime u and \(v>1\), both prime to six and of log
size \(o(k)\). Then \(3^{b_*-q}u/v\notin\mathbb Z[1/3]\), hence
there are **no** limiting triangles by the classical version.
Both limits are independent standard Brownian motions. This
applies for example to \(1/5\) where replacing it by 1 gives
the full triangle in CROSSOVER.

All results concern random binary input and deterministic shifts
chosen before that input. The obstruction to a pointwise
ordinary-orbit conclusion in CROSSOVER remains.

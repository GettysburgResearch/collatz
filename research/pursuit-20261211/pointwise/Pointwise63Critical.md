# A single unweighted terminal bit on one interval of ratio three

**PROPOSED written equivalence.** Use \(T(2j)=j,\ T(2j+1)=3j+2\).
Take \(X_n=(2/\sqrt3)^n\), and count each integer **once**, with
\[
             U_n=\frac{\#\{X_n\le x<3X_n:T^n x\ \text{odd}\}}
                          {\#\{X_n\le x<3X_n\}}.
\]
We claim
\[
 \boxed{\begin{aligned}
  \text{Every start reaches 1} &\ \Longrightarrow\ U_n\to 1/2,\\
  \text{Some start avoids 1} &\ \Longrightarrow\ \liminf U_n>1/2 .
 \end{aligned}}                                                       \tag{1}
\]
Both statements hold more generally for
\(\ln X_n=cn+u\sqrt n+O(1)\) with any fixed \(u\ge0\), where
\[
       c=\ln(2/\sqrt3),\qquad d=\ln3,\qquad
       p=\Pr\{\mathcal N(0,1)>2u/d\},\qquad \alpha=\ln2/d .
\]
The first choice has \(p=1/2\). A proof of \(\liminf U_n\le1/2\)
would give the full conjecture. We have no such bound.

This uses the [harmonic test](../arithmetic/CRITICAL.md),
[component masses](../arithmetic/ONEBIT.md), [source residue
transfer](../symbolic/Symbolic63Transfer.md) and
[near-zero real windows for arrivals](../arithmetic/LOCAL.md),
with their external inputs. In particular the last input uses
[Wren, Paper 10/v3, §4](https://rstation.ai/problems/collatz/papers/10/v3).
The proof here separates two issues. Periodic components have uniform
angular limits. For escape, the least allowed odd frequency \(\alpha\)
gives **exact equality** in the naive worst-case conversion from
harmonic weights to counts. Two simultaneous families of ordinary
predecessors force a strict gain, as suggested in the critical-test
discussion in this pursuit.

## 1. The harmonic test on a union of components

Let \(a_n(x)=2(T^n x\bmod2)-1\). Let B be any union of components,
where two starts belong to the same component if their forward
paths meet, allowing different elapsed times. Write \(b=\mathbf1_B\),
so \(b(Tx)=b(x)\). By [ONEBIT, §§1–2](../arithmetic/ONEBIT.md) we have
\[
 \begin{split}
     e(y)&=\mathbf1_{y\equiv2\bmod3}\frac3{2y-1}-\frac1{2y},\\
     \sum_{y\in B}e(y)&=c h_B,\qquad h_B=\sum_{C\subset B}h_C,\qquad
             \sum_C h_C=1,\qquad h_C>0 .
 \end{split}                                                         \tag{2}
\]
Here \(h_B\) is logarithmic density and sums over integers use natural
order. We will also show the local density statement needed below.

The truncated tail identity used in the harmonic test extends to B.
In particular
\[
        \sup_n\left|\sum_{y\ge e^s} e(y)b(y)a_n(y)\right|
                         \ll_A(1+s)^{-A}\qquad (s\ge0).              \tag{3}
\]
For clarity we give the small-time detail. On an octave
\([2^m,2^{m+1})\) the discrepancy in \(e(y)\) is a bounded
mean-zero function of \(y\bmod3\) divided by y, up to \(O(y^{-2})\).
When \(n\ge m/100\), use the [short-prefix estimate,
(6)](Pointwise63Atoms.md) with \(t=\lfloor m/100\rfloor\).
At that time both \(b(y)\) and \(a_n(y)\) can be recovered from
the landing. When \(n<m/100\), split by the first \(n+1\)
parities. For each split the sign is fixed. Its inputs form one
progression of stride \(2^{n+1}\). Over a full octave its landings
after \(n+1\) steps form a progression of stride \(3^q\), with
\(q\le n+1\), in an interval of length \(3^q2^{m-n-1}\).
Prescribing \(y\bmod3\) refines that stride to \(3^{q+1}\).
For the invariant mark b apply [the specified-residue estimate,
(4)](../symbolic/Symbolic63Transfer.md) at both strides. The same
argument works on any subinterval of length at least \(2^{3m/4}\),
since \(q+1\le m/100+2\) lies within the allowed range for large m.
A shorter subinterval has negligible total mass. Integer rounding
costs \(O(2^{n+1})\) in the entire unweighted sum. Thus the
discrepancy on each subinterval is \(O_A(2^m m^{-A})\) before
division by y. Use partial summation and then sum over octaves
with two extra powers. This proves (3), including convergence.

To keep the prefixes finite, define
\[
    L_0^B=0,\quad L_{n+1}^B-L_n^B=\sum_y e(y)b(y)a_n(y),\qquad
    S_n^B(s)=L_n^B-\sum_{1\le x< e^s} b(x)a_n(x)/x.
\]
Then \(S_0^B\) is bounded, since the even terms doubled give the
harmonic mass of B below \(e^s/2\). By the same two inverse branches
as in [CRITICAL, (4)](../arithmetic/CRITICAL.md),
\[
 S_n^B(s)=\tfrac12 S_{n-1}^B(s-\ln2)
             +\tfrac12 S_{n-1}^B(s+\ln(3/2))+O_A((1+s)^{-A})
                  \quad (n\ge1,\ s\ge1).                          \tag{4}
\]
Indeed subtract the indicated two finite prefixes. The remaining
discrepancy is the tail in (3) starting at \(3e^s/2\), up to shifting
an endpoint by at most one. The first differences of \(L_n^B\) are
bounded by (3). As in [ONEBIT, §3](../arithmetic/ONEBIT.md), for
representatives \(z_C\) of the components,
\[
       L_n^B/n=c\sum_{C\subset B}h_C\,\frac1n
                         \sum_{j<n}a_j(z_C)+o(1).                  \tag{5}
\]
One first cuts the first differences at a fixed y bound by (3),
replaces the finitely many averages by those from representatives,
then removes the bound by the component tail estimate of ONEBIT.

Write \(s_n=\ln X_n\). For any bounded compactly supported
piecewise smooth test \(\psi\) of bounded variation put
\[
                   M_s(\psi,g)=\sum_{x\ge1}
                           \psi(\ln x-s)\,g(x)/x .
\]
Let \(I=\mathbf1_{[0,d)}\). By (4), the bounded initial tail and
bounded first differences, the [stopped walk and exchange identity
of CRITICAL, §§2–4](../arithmetic/CRITICAL.md) apply with \(S^B,L^B\).
They give, uniformly for bounded t,
\[
  \liminf_n M_{s_n+t}(I,b a_n)
                    \ \ge\ \frac{dp}{c}\liminf_j L_j^B/j,          \tag{6}
\]
and the analogous upper bound with limit superiors. In detail the
exchange identity uses \(r=\lceil n^{3/5}\rceil,\ N=n-r+1\),
a fair sign sum \(D_N\), and
\(J=\lfloor((dD_N/2-u\sqrt n)/c)_+\rfloor\).
The expression on the left before taking a limit equals
\(2\mathbb E[D_N L_J^B]/N+o(1)\). The indices with \(J>0\)
have \(D_N>0\), and \(2\mathbb E[D_N J]/N\to dp/c\).

On a periodic component C write \(\beta_C\) for the period average
of the signs. For \(B=C\), (5)–(6) give convergence to
\(dp h_C\beta_C\). On the escaping set E take
\(b=\mathbf1_E\). Every such path tends to infinity, since it has
distinct states. The identity
\[
    \ln T^j x=\ln x-j\ln2+d Q_j(x)
        +\sum_{\substack{i<j\\ T^i x\ {\rm odd}}}
                         \ln(1+1/(3T^i x))
\]
has last sum \(o(j)\) for each escaping x, so
\(\liminf Q_j(x)/j\ge\alpha\). Here \(Q_j\) counts odd departures.
By truncating the summable weights in (5) we obtain
\[
         \liminf_n M_{s_n}(I,\mathbf1_E a_n)
                        \ge dp h_E(2\alpha-1).                      \tag{7}
\]

## 2. Transfer for bounded local tests

We record explicitly which observables can be moved. If
\(g(x)=G(T^t x)\), \(|G|\le1\), then for \(s\ge1\)
\[
 M_s(\psi,g\circ T)
   =\tfrac12 M_{s-\ln2}(\psi,g)+\tfrac12 M_{s+\ln(3/2)}(\psi,g)
       +O_{\psi,A}\bigl((1+\min(s,t))^{-A}\bigr).                    \tag{8}
\]
For the odd inputs take their images on residue two modulo three.
The weights change to \(3/(2y-1)\). Replacing \(2y-1\) by \(2y\)
there and in the argument of \(\psi\) costs \(O_\psi(e^{-s})\)
by bounded variation on the fixed range of angles. For the discrepancy
on the images use [the specified-residue
estimate](../symbolic/Symbolic63Transfer.md) on blocks of
\(2^{\lfloor s/(2\ln2)\rfloor}\) consecutive integers, at time
\(\min(t,\lfloor s/(4\ln2)\rfloor)\), continuing deterministically
to t. For bounded time or bounded s the trivial estimate suffices.
Partial blocks are negligible, and partial summation handles the
weights. This proves (8). In particular a test using all future
times from a specified moment can be carried to that moment.

An invariant mark b satisfies
\[
                    M_s(\psi,b)\longrightarrow h_B\int\psi
                                \qquad(s\to\infty).                 \tag{9}
\]
To see this, any sequence \(s\to\infty\) has a subsequence along
which the translated harmonic measures of B converge locally weakly
to a measure dominated by Lebesgue measure, by comparison with all
integers. For each continuous compactly supported piecewise smooth
test, its translates against the limit give a bounded continuous
function F with
\[
        F(v)=\tfrac12 F(v-\ln2)+\tfrac12 F(v+\ln(3/2))
\]
by (8), since b is a test at every time. Iterating j times shows
\(|F(v+d)-F(v)|\ll\|F\|_\infty/\sqrt j\) by the sum of absolute
first differences of the binomial probabilities. Thus d is a
period, and so is \(\ln2\). Irrationality of \(\ln2/d\) makes F
constant. The limit measure is translation invariant, say of
density h. To identify h, use (2) and the inverse branch identity
\[
 \sum_{y\in B,\,y\le Z}e(y)
       =\tfrac12\sum_{\substack{Z/3<x\le2Z/3\\ x\in B}}1/x
        -\tfrac12\sum_{\substack{2Z/3<x\le Z\\ x\in B}}1/x+O(1/Z).
\]
Taking \(Z=e^s\) on the subsequence gives \(ch_B=ch\).
All limit measures therefore agree, and endpoints have zero
limiting mass. This proves (9), also for the interval tests.
For every fixed l it follows that
\[
                         M_s(\psi,b a_l)\to0.                     \tag{10}
\]
Indeed split by the \(2^{l+1}\) initial words and use the
specified-progression estimate for b on each image as in §1.
The b density is the same on every initial word in each fixed
relative interval by (9), and half the words have either sign.

Here are two uses of (8). Write \(s_i\) temporarily for a walk
starting at s with independent steps \(-\ln2,\ln(3/2)\) equally
likely, of mean \(-c\). In \(M_s(\psi,G\circ T^m)\) one may iterate
(8) to any stopping time \(\sigma\) no later than the first time
\(s_i\le L\) or \(m-i\le L\), for \(L\ge2\). This gives
\[
       \mathbb E M_{s_\sigma}(\psi,G\circ T^{m-\sigma})
                  + O_{\psi,A}(L^{-A})                              \tag{11}
\]
by using two extra powers in (8). For the spatial error each unit
strip has bounded expected occupation as in CRITICAL §2. For the
remaining-time error the integer decreases by one per step. The
bound is uniform in \(G\) with \(|G|\le1\).

Consider \(m\to\infty\) and starting scales s tending to infinity.

* If \((s-cm)/\sqrt m\to+\infty\), then
  \(M_s(\psi,b a_m)\to0\). Stop in (11) with L fixed. The walk
  reaches remaining time L still at a scale tending to infinity
  in probability, without approaching the lower cutoff. This
  follows from the maximal inequality for the centered walk of
  variance \(O(m)\). Apply (10), boundedness of the local sums
  and finally let L grow.
* For a periodic component C of period l, if
  \((cm-s)/\sqrt m\to+\infty\), then
  \(M_s(\psi,\mathbf1_C(a_{m+l}-a_m))\to0\).
  Now the walk hits the spatial cutoff with remaining time tending
  to infinity in probability. Indeed for every fixed K it is below
  L at time \(m-K\) with probability tending to one, in the
  unrestricted walk. For fixed L the inputs at the stopping scale
  lie in a bounded set. On C they all reach the cycle in bounded
  time, so the difference vanishes. Again use (11), with a factor
  two allowed, and then let L increase.

## 3. The two parts of the critical window

From now on \(s_n=\ln X_n\) again, and take
\(r=\lceil n^{3/5}\rceil,\ k=n-r,\ Q\sim\operatorname{Bin}(k,1/2)\).
Put
\[
             v_Q=s_n-k\ln2+dQ=cr+u\sqrt n+d(Q-k/2)+O(1).
\]
For each test of the form \(G_n\circ T^m\) with \(|G_n|\le1\) and
\(m\ge k+r/2\), (11) gives
\[
       M_{s_n}(\psi,G_n\circ T^m)
         =\mathbb E M_{v_Q}(\psi,G_n\circ T^{m-k})+o(1).              \tag{12}
\]
Use cutoff \(cr/2\) rounded down, and stop no later than k. The
probability of hitting the spatial cutoff by k tends to zero by
the maximal inequality since \(r/\sqrt n\to\infty\). The local sums
are uniformly bounded. This argument permits bounded shifts of
\(s_n\) and bounded terminal tests \(G_n\) varying with n.

For small fixed \(\varepsilon>0\) call \(v_Q-cr>\varepsilon\sqrt n\)
high, and \(v_Q-cr<-\varepsilon\sqrt n\) low. The middle has
limiting probability \(O(\varepsilon)\) by the central limit
theorem. The limiting probability of low tends to p as
\(\varepsilon\downarrow0\). Also \(v_Q\ge cr/2\) with probability
tending to one. In (12) the high part of \(M_{v_Q}(\psi,b a_r)\)
tends to zero by §2, since \(\sqrt n/\sqrt r\to\infty\).
On the low part (9) bounds its absolute value by
\(h_B\int|\psi|+o(1)\). All limits uniform in these ranges follow
by taking arbitrary sequences of scales satisfying the indicated
inequalities.

For a periodic component C of period l the two conclusions of §2
on high and low respectively give
\[
               M_{s_n+t}(\psi,\mathbf1_C(a_{n+l}-a_n))\to0          \tag{13}
\]
for each fixed t, after letting \(\varepsilon\downarrow0\).
Write \(F_n(t)=M_{s_n+t}(\psi,\mathbf1_C a_n)\). Then
\(F_n(t+d)-F_n(t)\to0\) by (12), since changing \(v_Q\) by d
changes Q by one, and the binomial total variation for this change
tends to zero. Also \(F_n(t-l\ln2)-F_n(t)\to0\) by (13) and l
steps of (8), using the first approximate period. For
\(\psi(v)=e^v I(v)\), the functions are bounded and on compact
sets satisfy
\[
            |F_n(t')-F_n(t)|\ll |t'-t|+O(e^{-s_n})
\]
by counting the changed endpoints. Every subsequence has a
further subsequence converging locally uniformly to a continuous
function, by a diagonal extraction on a dense set. Its two
incommensurable periods make it constant. Finally
\[
          \int_0^d F_n(t)\,dt
            =\int_0^d e^v M_{s_n+v}(I,\mathbf1_C a_n)\,dv
            \longrightarrow 2dp h_C\beta_C                         \tag{14}
\]
by §1. The identity follows by integrating the interval indicators,
or by commuting the two convolutions. We conclude that
\[
        X_n^{-1}\sum_{X_n\le x<3X_n,\ x\in C}a_n(x)
                              \longrightarrow 2p h_C\beta_C .         \tag{15}
\]
For the component of 1 this is zero. For every other periodic
component the odd states are at least three, so each odd step
satisfies \(3x+1\le (10/3)x\). Multiplying around the cycle gives
odd fraction at least \(\ln2/\ln(10/3)>1/2\), hence
\(\beta_C>0\). We may sum (15) over all periodic components by
first taking finitely many. The remaining union has arbitrarily
small density by (2), and (9) controls its whole contribution.

## 4. The sharp weight inequality for escape

Keep \(b=\mathbf1_E\) and set \(w(t)=(e^t-2)I(t)\).
For fixed positive integer z use the cutoff mark
\[
   l_n=\lceil 9\sqrt n/8\rceil,\qquad
   D_n(x)=\mathbf1_{\{T^{n-l_n}x\le z\,2^{\sqrt n/8+2}\}} .
\]
Define the nonnegative excess by
\[
   B_n^*=\sum_{x\ge1}\frac{|w(\ln x-s_n)|}{x}\,b(x)D_n(x)
                       \mathbf1_{\{w(\ln x-s_n)a_n(x)>0\}}.
\]
We claim
\[
     \liminf_n\bigl(M_{s_n}(w,b a_n)-2B_n^*\bigr)
                         \ge -p h_E\int |w|.                      \tag{16}
\]

Both terms admit (12). For the excess split w into positive and
negative parts, and test with \(bD_n\mathbf1_{\{a_n=1\}}\)
and \(bD_n\mathbf1_{\{a_n=-1\}}\), respectively. Both tests are
known at time \(n-l_n\), as \(b\) is invariant. After k steps the
corresponding cutoff is at time \(r-l_n\) with unchanged threshold.
On the low part use the pointwise inequality
\[
       wa-2|w|D\mathbf1_{\{wa>0\}}\ge-|w|
                    \quad(a=\pm1,\ D\in\{0,1\})
\]
and (9). The middle contributes \(O(\varepsilon)\).
The signed term on the high part vanishes by §3. Crucially, the
**cutoff term also vanishes there**. Apply (11) from \(v_Q\) to
time \(r-l_n\) with the bounded terminal test
\(\mathbf1_{\{y\le z\,2^{\sqrt n/8+2}\}}\) and fixed remaining
time L. At time \(r-l_n-L\) the mean logarithmic scale is
\[
       v_Q-c(r-l_n-L)\ \ge\ (9c/8+\varepsilon)\sqrt n .
\]
Here \(9c/8>(\ln2)/8\), and the centered walk maximum is
\(o(\sqrt n)\) in probability since \(r=o(n)\). Hence with
probability tending to one the spatial cutoff was never reached
and all starts in the terminal test interval exceed
\(2^L z\,2^{\sqrt n/8+2}\). None can pass the cutoff mark by L
further steps, since each step retains at least half the input.
Let L grow to remove the error. This proves (16) on letting
\(\varepsilon\downarrow0\).

Now \(\int|w|=4\ln2-2d=2d(2\alpha-1)\). Adding twice (7) to
(16) gives the exact cancellation
\[
  \liminf_n\left(X_n^{-1}\sum_{X_n\le x<3X_n,\ x\in E}a_n(x)
                                           -2B_n^*\right)\ge0.      \tag{17}
\]
To prove (1) it remains to force a positive excess if E is nonempty.

## 5. Opposite sides of the midpoint with the same terminal bit

Choose an escaping odd z coprime to three, with \(z\ge5\). Such
states occur arbitrarily far along any escaping orbit by taking
odd parts after odd departures. Choose \(e\ge4\) with
\(2^e z\equiv4\bmod9\) and put
\[
       \delta=2^{-e},\qquad y=(2^e z-1)/3 .
\]
Existence follows since two generates the units modulo nine.
Then y is positive, odd and prime to three, with \(T^e y=z\)
and one odd departure. Fix \(0<\eta<\delta/10\).

For integer \(\tau\in[n-(17/16)\sqrt n,n-\sqrt n]\) choose
an integer q, if possible, for which \(Y=2^\tau/3^q\) obeys
\[
               \frac{2}{z-\delta/3}<\frac Y{X_n}<
                                 \frac{2}{z-2\delta/3}.             \tag{18}
\]
There are \(\gg_z\sqrt n\) such dates with e fixed in terms of z.
Indeed \((\tau\ln2-s_n)/d\bmod1\) runs through a block of an
irrational rotation of length tending to infinity. Equidistribution
in a fixed arc is uniform in the initial phase, by the geometric
sum for each nonconstant Fourier mode and continuous approximation
from above and below. The logarithms of (18) divided by d give
such an arc. Every selected q satisfies
\(\tau-2q=O_{z,u}(\sqrt n)\), in particular \(q\sim n/2\).
The clocks \(\tau-e,q-1\) also satisfy the central condition.

Apply [LOCAL, (3)–(4)](../arithmetic/LOCAL.md) twice, without the
optional residue condition. For each selected date we obtain two
groups of starts with the clocks and ranges below.

\[
\begin{array}{c|c|c|c}
   \text{range}&\text{arrival time}&\text{target}&\text{odd count}\\ \hline
   Y(z-\eta)<x<Yz&\tau&z&q\\
   3\delta Y(y-\eta)<x<3\delta Yy&\tau-e&y&q-1 .
\end{array}
\]
Each group contains \(\gg_{z,e,\eta,u}X_n/\sqrt n\) starts by
(18), since the scale in the second application is \(3\delta Y\).
All of them reach z at time \(\tau\), hence belong to E and have
the same terminal sign \(a_{n-\tau}(z)\). All satisfy the cutoff
mark since \(0\le \tau-(n-l_n)\le\sqrt n/8+1\) and the state
that many steps before z is at most \(2^{\sqrt n/8+1}z\).

The first range lies strictly above \(2X_n\) and the second
strictly below it. Both are inside \([X_n,3X_n)\), and their
normalized distances from \(2X_n\) are bounded below by a positive
constant depending on z and e. Indeed
\[
       z-2\delta/3 < 2X_n/Y < z-\delta/3,\qquad
       3\delta y=z-\delta .
\]
Thus one entire group has \(w(\ln x-s_n)a_n(x)>0\).
The groups at different dates are disjoint, since z cannot be
visited twice on an escaping path. Each date contributes
\(\gg_{z,e,\eta,u}1/\sqrt n\) to \(B_n^*\), and so
\(\liminf B_n^*>0\). This completes the escape case by (17).
Combine with (15) and divide by the interval count \(2X_n+O(1)\)
to obtain (1).

## Verification boundary

[Pointwise63Critical.lean](Pointwise63Critical.lean) verifies the
cutoff implication, same terminal bit, unique date, separation after
clearing denominators, and the finite excess inequalities. It uses
Lean 4.36.0 and Std. The density, transfer, clock estimates,
asymptotic inequalities and the imported local counts are written
mathematics. No upper bound excluding a counterexample is proved.

# An exponential lower scale for typical late displacements

**PROPOSED written theorem.** This strengthens the fixed-width
exclusion of [RAJCHMAN §1](RAJCHMAN.md) when the real
correction has sufficiently large entropy dimension.
It uses [CORRECTION](CORRECTION.md) but needs neither
the Fourier argument nor the inverse multiplicity estimates
of [WIDTH](WIDTH.md). It concerns sampling many dates on
a single trajectory, with the date limit taken first.

## 1. Statement

Suppose the ordinary shortcut trajectory \(x_i=T^i x\)
has limiting frequencies of every finite parity word,
described by a stationary ergodic law of entropy rate h
and odd frequency \(p>\alpha=\log_3 2\). Use natural
logs and put
\[
 d=p\log3-\log2,\qquad \Delta=\min(1,h/d),\qquad
 H(u)=-u\log u-(1-u)\log(1-u).
\]
For some \(1/2<u<\alpha\) suppose
\[
 \boxed{\displaystyle
 0<\gamma<
        \min\left\{\frac{\Delta\log2-H(u)}p,\quad
                       \frac{\log2-u\log3}{p-u}\right\}.}       \tag{1}
\]
Such a positive choice exists precisely for
\(\Delta>H(\alpha)/\log2\). For a positive integer a set
\(k=\log_3 a\), which need not be integral. Write
\(D(y)=\xi(y)-y\) at each positive nonrepeating ordinary
start y, with the corrected height of MINIMA. Then
\[
 \boxed{\displaystyle
 \lim_{a\to\infty}\limsup_{N\to\infty}\frac1N
  \#\left\{i<N:
      \begin{array}{l}
       \exists y\in\mathbb N_{>0}\text{ nonrepeating},\\
                \xi(y)=a\,\xi(x_i),\quad D(y)\le e^{\gamma k}
      \end{array}\right\}=0 .}                                 \tag{2}
\]
In particular this covers every high enough grade \(a=3^k\)
in the sense of the displayed order of limits. For example
at \(p=3/4,\ h\ge d\), one may take \(u=0.626\) and
\(\gamma=0.042\). No synchronization of y with x is
required.

For fixed x the limiting frequencies are an assumption;
we have no example of an ordinary trajectory satisfying
them in this regime. Unlike WIDTH, p in this note is the
frequency of the actual trajectory, and no minimum-row
clock enters. We do not bound the smallest displacement
at a single fixed date as a tends to infinity.

## 2. Conditional probabilities of small real intervals

In the stationary process of the hypothesis use the bit
past \(\Pi=\mathcal P_0\) and the real random variable \(D_0\)
of CORRECTION (1). At the realized m-bit value
\(U_m=\lfloor2^m\{D_0\}\rfloor\), we have, in probability,
\[
                -\log\Pr(U_m\mid\Pi)
                           \ \ge\ \Delta m\log2-o_{\Pr}(m).      \tag{3}
\]
Here and below a probability of a discrete variable in a
log is evaluated at its actual outcome. The inequality
means that for each fixed positive \(\epsilon\) the
probability of falling below the leading term minus
\(\epsilon m\) tends to zero.

We include the inference from the entropy calculation,
since an average entropy alone at dimension below one
would not suffice for (2). Use \(W,\mathcal C,c\) of
CORRECTION §2 for n bits. By the chain rule, stationarity
and the ergodic theorem,
\[
 \begin{split}
             -\log\Pr(W\mid\Pi)&=nh+o_{\Pr}(n),\\
             -\log\Pr(W\mid\Pi,D_0)&=nc+o_{\Pr}(n).
 \end{split}
\]
Indeed these are sums of n shifts of the corresponding
one-bit information functions, using the affine update
of \(D_i\) in the second line.

We have \(H(\mathcal C\mid D_0)=o(n)\) and
\(H(W\mid\mathcal C)=nc+o(n)\) by CORRECTION §2. Hence
the cost in conditional entropy on W of refining
\((\Pi,\mathcal C)\) by \(D_0\) is \(o(n)\), since
\(H(W\mid\Pi,D_0)=nc\). The log ratio of the refined
to the coarser conditional probability of W is therefore
\(o_{\Pr}(n)\). Indeed its expectation is this cost,
and its negative part has expectation at most one,
because the expected reciprocal likelihood ratio is
at most one. Since \(\mathcal C\) is determined by W,
conditioning also on it can only increase the actual
probability of W given \(\Pi,D_0\). We conclude
\[
 \begin{split}
      -\log\Pr(W\mid\Pi,\mathcal C)&\le nc+o_{\Pr}(n),\\
      -\log\Pr(\mathcal C\mid\Pi)&\ge n(h-c)-o_{\Pr}(n).
 \end{split}
\]
For \(m=\lfloor dn/\log2\rfloor\), the first mesh
comparison of CORRECTION §3 gives
\(H(\mathcal C\mid U_m)=o(n)\). Subtracting the
realized information of \(\mathcal C\) given \(U_m,\Pi\)
from that of \(\mathcal C\) given \(\Pi\) is a lower
bound for the information of \(U_m\) given \(\Pi\).
The subtracted term is \(o_{\Pr}(n)\) by Markov.
Since \(h-c=d\Delta\), this proves (3) at the
indicated levels. All levels follow by the bounded
increments and the nesting of binary prefixes.

## 3. A test for an entire interval of possible starts

Take any sequence of nonnegative integers j,q, allowed
to vary with k, with \(j,q=O(k)\) and
\[
                 K=k+q-pj\ge\kappa k,\qquad
                            m=\lfloor K/p\rfloor,               \tag{4}
\]
where \(\kappa>0\) is fixed. For each ordinary date i
use the real center
\[
                      C_i=a3^q 2^{-j}\xi(x_i).
\]
Let \(\mathcal L\) be any set of residues modulo \(2^m\)
of cardinality at most \(\exp((\Delta\log2-\epsilon)m)\)
for fixed \(\epsilon>0\). It can depend on all the
parameters other than i. We claim that
\[
            \limsup_{N\to\infty}\frac1N
                  \#\{i<N:\lfloor C_i\rfloor\bmod2^m
                                      \in\mathcal L\}
                            \longrightarrow0\quad(a\to\infty).  \tag{5}
\]
Here and in the proof the constants in (4) can be
arbitrary fixed ones. The claim is uniform over
admissible choices, by the arbitrary-sequence form.

At each fixed a pass to the stationary limit of the
next \(n=j+m\) parity bits and the displacement, as
in CORRECTION §6. The state residue modulo \(2^n\)
is already known from these bits. It suffices in
computing the floor modulo \(2^m\), since \(a3^q\)
is an integer. Floor boundaries have zero probability
because \(D_0\) is nonatomic. Now condition on the
entire past \(\mathcal P_n\) up to n. By the real
affine recursion this floor is
\[
                \lfloor v+wD_n\rfloor\bmod2^m,\qquad
          w=2^m3^{k+q-Q_n},
\]
with v and w known under the conditioning.
By (4), \(k+q-Q_n=o_{\Pr}(k)\). For any fixed
small \(\delta>0\), except on a set of probability
tending to zero we have \(2^m e^{-\delta k}\le
w\le 2^m e^{\delta k}\).

Restrict to \(D_n\le T\) for any fixed large T.
A prescribed output residue then permits at most
\(2+T e^{\delta k}\) floor values before reduction,
each giving an interval meeting at most \(2+e^{\delta k}\)
bins of the mesh \(2^{-m}\). The possible fractional
m-bit values therefore number at most
\(|\mathcal L|\exp(2\delta k+O_T(1))\).
Use (3) at the shifted state, with \(\mathcal P_n\)
as past. On the event of actual conditional atom
probability at most
\(\exp(-(\Delta\log2-\epsilon/2)m)\), the probability
of membership in this past-dependent list tends to
zero if \(\delta\) is sufficiently small compared with
\(\epsilon\kappa\). Its complement has probability
tending to zero. Let T tend to infinity. This proves (5).

## 4. A uniform forward test from any intermediate state

Fix u and \(\gamma\) as in (1), a small \(\kappa>0\),
and a fixed \(C>0\). At a date i consider a possible
nonrepeating y with \(\xi(y)=a\,\xi(x_i)\). Put
\[
    y_j=T^j y,\quad q_j=Q_j(y),\quad
      K_j=k+q_j-pj,\quad m_j=\lfloor K_j/p\rfloor .
\]
We use \(m_j\) only for \(K_j\ge\kappa k\). The heights
are exact:
\[
                  \xi(y_j)=a3^{q_j}2^{-j}\xi(x_i).
\]
Call i exceptional if for **some** such y and some
\(0\le j\le Ck\),
\[
       K_j\ge\kappa k,\qquad D(y_j)\le e^{\gamma K_j},
            \qquad Q_{m_j}(y_j)>u m_j.                         \tag{6}
\]
Its upper fraction over dates tends to zero. We give
the rounding argument, since summing (5) over a number
of tests growing with k would require a missing rate.

Take a fixed small \(\eta>0\), let \(b=\lceil\eta k\rceil\),
and round j down to a multiple \(j'\) of b. Round
\(q_{j'}\) down to a multiple \(q'\) of b. There are
only \(O_{C,\eta}(1)\) possible pairs. Write
\(K'=k+q'-pj'\), \(m'=\lfloor K'/p\rfloor\).
Then \(|K'-K_j|\le3b\) and \(K'\ge\kappa k/2\)
for small enough \(\eta\) and large k. We also have
\[
 \begin{split}
      D(y_{j'})&\le \exp(\gamma K'+O(b)),\\
      Q_{m'}(y_{j'})&\ge u m'-O(b).
 \end{split}                                                     \tag{7}
\]
The second inequality changes the endpoints of
the parity interval by \(O(b)\). For the first
use \(D(y)>1\) on every such trajectory, by
[TRANSFER §1](TRANSFER.md), and the backward
one-step formula \(D(y)=(2D(Ty)+e)/3^e\),
which costs at most a factor two per step.

For this rounded pair form \(C_i=a3^{q'}2^{-j'}\xi(x_i)\)
as in §3. The actual height at \(j'\) is \(3^r C_i\)
for an integer \(0\le r<b\). Hence
\[
                  \lfloor3^r C_i\rfloor
                     =3^r\lfloor C_i\rfloor+l,\qquad
                                 0\le l<3^r.
\]
At modulus \(2^{m'}\) multiplication by \(3^r\)
is bijective. The second bound of (7) restricts
\(y_{j'}\) to at most
\(\exp(m'H(u)+O(b)+O(\log k))\) residues there,
by the shortcut parity bijection and the elementary
binomial bound. Use \(u>1/2\) and \(\eta\) sufficiently
small that the shifted threshold still exceeds one
half. The first bound of (7) accounts for the difference
\(\lfloor3^rC_i\rfloor-y_{j'}\). Including the choices
of r and l, we have restricted \(\lfloor C_i\rfloor\)
to a list of at most
\[
       \exp\big(m'H(u)+\gamma K'+O(b)+O(\log k)\big)
\]
residues. All implied constants can be fixed independently
of small \(\eta\). By \(H(u)+p\gamma<\Delta\log2\)
the saving in (5) persists after this rounding if
\(\eta\) is sufficiently small. Summing (5) over the
fixed number of pairs proves the assertion about (6).

## 5. Iterating the forward test

Set
\[
                c=\log2-u\log3-\gamma(p-u)>0.
\]
Take \(C=2/(p-u)\) and choose \(\kappa>0\) so small
that \(\gamma\kappa<c(1-\kappa)/p\).
Off the exceptional dates of §4, suppose a y as in
(2) exists. Start at \(j=0\), with
\(\log D(y_j)\le\gamma K_j\). While \(K_j\ge\kappa k\),
take \(m=m_j\) steps. The intervening odd count
\(q=Q_m(y_j)\) is at most \(u m\) by (6), and
\[
 \begin{split}
     K_{j+m}&=K_j-pm+q\ \in [0,K_j-(p-u)m],\\
     \log D(y_{j+m})-\gamma K_{j+m}
       &\le\log D(y_j)-\gamma K_j-cm .
 \end{split}
\]
For the second inequality iterate
\(D(Tz)\le3^{z\bmod2}D(z)/2\) and use
\(\gamma<\log3\), which follows from (1).
These steps preserve the displacement hypothesis.
The cumulative time is at most \(k/(p-u)\), so
the test is always available. Each step decreases
\(K_j\) by a positive amount for k large, so we
arrive at \(0\le K_j<\kappa k\).
At that date \(j\ge(1-\kappa)k/p\) and hence
\[
        \log D(y_j)\le\gamma\kappa k-c(1-\kappa)k/p<0.
\]
This contradicts \(D(y_j)>1\). Thus every date in
(2) is exceptional and the claim follows.

## 6. Finite verification

[ThinWidth.lean](ThinWidth.lean) verifies the deterministic
implication from the initial displacement bound and the
interval growth inequalities to a witness for (6). Its
theorem ordinary uses the actual shortcut odd counts and
an abstract nonnegative log displacement satisfying the
displayed interval bounds. The arithmetic constants A, B
stand for \(\log 2,\log3\). It permits any positive tested
length on the active part of the trajectory. For the
probabilistic bounds and the hypotheses on the displacement
we use the written proofs. See [README](README.md) for
the build order.

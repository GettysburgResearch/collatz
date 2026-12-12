# Excess parity after the last free bit

**Proposed written theorem.** Use the shortcut map, with \(Q_k(x)\)
the number of odd inputs before time k. Throughout this note a rational
with odd denominator uses parity modulo two. Fix any constant C. Take
\[
  |j-N/2|\le C\sqrt N,\qquad 1\ll m=o(\sqrt N),\quad m\to\infty,
  \qquad p_N(j)=2^{-N}\binom Nj.
\]
Define a finite average on ordinary positive numerators
\[
  B(N,j,m)=2^{-N}\sum_{p=1}^{2^N}
                 \big(2Q_{N+m}(p/3^j)-N-m\big).
\]
One can keep the denominator fixed and use the numerator update
\(p/2\) for even p and \((3p+3^j)/2\) for odd p. The first N
decisions are exactly independent fair bits. We propose
\[
 \boxed{\begin{aligned}
  \text{All positive integers visit 1}\ &\implies\
          B(N,j,m)=o(m^2/\sqrt N),\\
  \text{One positive integer misses 1}\ &\implies\
          B(N,j,m)\asymp_C m^2/\sqrt N .
 \end{aligned}}                                                    \tag{1}
\]
The positive lower constant in the second case can depend on the
counterexample. In both cases, the absolute upper bound holds.
In particular take \(N=2l^4,\ j=l^4,\ m=l\). A subsequence on
which this *unnormalized excess in the mean number of bits* has
upper limit at most zero would suffice. Taking instead \(N=2l^3\),
\(j=l^3,\ m=l\), even a bounded upper subsequence would suffice.
Neither estimate is proved.

The main result is the following finite approximation to the
[one-sided Fourier profile](../symbolic/Symbolic63Profile.md).
It includes the case of arbitrarily slowly growing m. In the
notation of that note and [Meshes §4](../symbolic/Symbolic63Meshes.md),
\[
 \frac{B(N,j,m)}{p_N(j)}
   =-C_m^++o(m^2)
   =\sum_{C'\in\mathcal C_+}(\theta h_{C'}+\alpha_{C'})
                 \sum_{i<m}(2Q_i(z_{C'})-i)+o(m^2),                 \tag{2}
\]
where \(\theta=\log_3 2-1/2\), \(h_{C'}\) is logarithmic density,
\(z_{C'}\) is any fixed representative of the component, and
\(\alpha_{C'}\) is the sum of the stationary real density f at
its positive odd integers. We use the written results of those
two notes, including the marked-pair estimate of Profile (11),
the [real density bounds](../arithmetic/DENSITY.md) and their
external inputs. In particular the second equality in (2) is
Meshes (17). The passage to (1) uses \(p_N(j)\asymp_C N^{-1/2}\),
\(\sum h_{C'}=1,\ \sum\alpha_{C'}=1/2\) and
\(\alpha_{C'}>0\). On the component of 1 the inner sum is
\(O_{z_{C'}}(m)\). On any other component its lower limit divided
by \(m^2\) is at least \(1/14\), by the
[all-prefix bound](../arithmetic/OneBit.lean). Truncate the
summable weights and then remove the truncation.

## 1. An exact lift at time N

Pair starts p and \(p+2^n\). The first n bits agree and the next
bit flips. Induction gives uniform words of length N, including
the endpoint \(p=2^N\) for the all-even word. In particular the
first N signs have mean sum zero. The [Lean proof](MeshClock.lean)
checks these facts and the lift below, including the open lower
edge. Neither coprimality of p with three nor reduction of the
denominator is required.

Read those N fair bits from **last to first** and append independent
fair bits. This defines the stationary real and ternary pair
\((R,Z)\) of Profile, with \(R_N\) the real offset from those
first N bits of the series and \(q=Q_N(p/3^j)\) their total.
Put \(b=q-j\). Then
\[
              Y=T^N(p/3^j)=R_N+3^b p/2^N .
\]
For \(b\ge0\), Y is the unique integer congruent to Z modulo
\(3^b\) in \((R_N,R_N+3^b]\). The trits through b agree since the
unseen tail is multiplied by \(3^q/2^N\). For \(b=-r<0\), Y is
the unique multiple of \(3^{-r}\) in \((R_N,R_N+3^{-r}]\).
Write \(y_b\) for the corresponding upper lift using R in place
of \(R_N\), namely \(y_b^+\) of Profile.
Let \(F_m(y)=2Q_m(y)-m\). By Profile (8),
\[
                    -C_m^+=\sum_{b\in\mathbb Z}\mathbb E F_m(y_b).
                                                                    \tag{3}
\]
Our exact average uses a different level at each observed count q.
In particular the observation of q cannot simply be discarded.

## 2. The middle levels

Take \(H=\lceil N^{1/20}+(2m)^{6/5}\rceil\), so \(H=O(N^{3/5})\).
The binomial tail for \(|b|>N^{2/3}\) is superpolynomially small.
For all the remaining b the replacement \(Y\mapsto y_b\) on the
corresponding event costs a superpolynomially small total error.
Indeed
\(R-R_N=3^q2^{-N}R'\) with an independent stationary tail,
and \(\mathbb E(3^{q/2}2^{-N/2})=((1+\sqrt3)/(2\sqrt2))^N\).
Use the finite half moment of R. Except at exponentially small
cost the change is at most \(2^{-cN}\) for some \(c>0\).
A changed lift would put R this close to a point of
\(3^{-\lceil N^{2/3}\rceil}\mathbb Z\).
Use bounded density on \([0,2^{cN/3}]\) and the half moment beyond.

For \(|b|\le H\) replace \(y_b\) by the analogous lift using only
the first \(L=\lceil C_0 H\rceil\) outer bits, with \(C_0\) large.
There are at least H ones except at exponentially small cost in H,
so the trits are fixed. The same grid argument gives an exponentially
small error by taking \(C_0\) large relative to \(\log_2 3\).
Call the resulting observable \(G_b\), with any bounded-by-m choice
on failure of the count condition. If U counts the L ones, then
\[
 \mathbb E[{\bf1}_{q=j+b}G_b]=\mathbb E[p_{N-L}(j+b-U)G_b].
\]
The binomial mass function of length \(N-L\) is \(O(N^{-1/2})\)
and its adjacent differences are \(O(1/N)\), by Fourier inversion
integrating \(|1-e^{it}|\,|\cos(t/2)|^{N-L}\) on \([-\pi,\pi]\).
Using a fresh copy of U gives a replacement by \(p_N(j+b)\)
inside the expectation at cost \(O(m\sqrt L/N)\).
Consequently
\[
 \frac{1}{p_N(j)}\sum_{|b|\le H}
     \mathbb E[{\bf1}_{q=j+b}F_m(y_b)]
    =\sum_{|b|\le H}\frac{p_N(j+b)}{p_N(j)}\mathbb E F_m(y_b)
           +o(m^2).                                                \tag{4}
\]
Indeed \(H^{3/2}/(m\sqrt N)=o(1)\).

On \(|b|\le 3m\) the binomial ratio is \(1+O_C(m/\sqrt N)\).
For \(b>3m\) we have \(|\mathbb E F_m(y_b)|\ll_A m b^{-A}\)
by the trit lift in Profile (9), since the random uniform lift
has \(3^{b-\lfloor b/2\rfloor}\) points at odd spacing.
For \(b=-r<-3m\) the analogous bound follows from the translation
modulus \(\|f(\cdot+h)-f\|_1\ll_A(1+|\log h|)^{-A}\) for
\(0<h<1/2\) in [Octave](../arithmetic/OCTAVE.md).
In fact \(F_m((\lfloor3^r x\rfloor+1)/3^r)\) has mean zero over
each period of length \(2^m3^{-r}\), by the parity bijection.
Average translations of f over that period.
This removes the weight in (4) and extends its right side to (3).

## 3. The far levels with the count retained

It remains to bound \(\mathbb E[{\bf1}_{q=j+b}F_m(y_b)]\)
for \(H<|b|\le N^{2/3}\). We show it is \(O_A(m |b|^{-A})\)
for every A. Since \(N\le |b|^{20}\), this is sufficient after
division by \(p_N(j)\) and summation.

For \(b>H\), retain the time \(S_b\) of the b-th outer one.
Apply the ordinary joint smoothing of
[Horizon, Inputs](../symbolic/Symbolic63Horizon.md) for this
time and \(Z\bmod3^b\), lifting from depth \(\lfloor b/2\rfloor\).
The test of q gives a weight \(p_{N-S_b}(j)\) for \(S_b\le N\)
and zero otherwise. This depends just on the retained time.
As in Profile (9), \(y_b\) may first be replaced by the least
nonnegative representative of Z, at negligible cost even without
the count restriction. The high uniform trits now give the same
period estimate as in §2.

For \(b=-r<-H\) we need the binary digit estimate of Profile (10)
with the event \(q=j-r\) retained. Here are details of the extra
conditioning. Put \(K=\lfloor2^{r^{17/20}}\rfloor\),
\(m\le r^{5/6}\). At frequencies \(1\le k\le K\) consider
\[
          \mathbb E[{\bf1}_{q=j-r} e(k3^r R/2^m)] ,
          \qquad e(u)=\exp(2\pi i u).
\]
Use precisely the common cut of Profile §4 with binary depth m.
On its good event the last retained mark is \((a,l)\),
with \(2a\) ones and l bits, \(a,l\ll r,\ l<N\).
The event and mark depend just on the revealed pair totals.
The prefix factor at each such site is \(O_D(r^{-D})\)
by Profile (11). The tail factor is now
\[
        \mathbb E[{\bf1}_{Q'=j-r-2a}\,e(kM R')],\qquad
        M=3^{r+2a}2^{-l-m}\ge1,
\]
where \(Q'\) counts the first \(N-l\) fresh bits.
This is the Fourier transform of a subprobability on the circle
dominated by the projection of \(MR'\). The latter density is
bounded uniformly by summing \(M^{-1} f((u+i)/M)\) over
\(i\ge0\), since \(f(x)\ll(1+x)^{-2}\). Parseval bounds the
Euclidean norm of the tail vector by an absolute constant.
Sum over the \(O(r^2)\) sites. The bad-event cost in that norm
is \(O(\sqrt K\exp(-c r^{9/10}))\) as in Profile.
Thus the norm is smaller than every fixed inverse power of r.

Convolving with the Fejér kernel of order K gives the same
sum-norm conclusion on the \(2^m\) bins as in Profile (10),
with uniform mass \(2^{-m}p_N(j-r)\) per bin. Indeed a shift
larger than \(w=2^{-m} r^{-A-1}\) has probability \(O(1/(Kw))\).
A shorter shift changing a bin puts the smoothed point in a
boundary set of length \(O(2^m w)\). This proves the required
estimate since \(F_m\) is a bounded-by-m test of those bins with
zero uniform mean. Combining the three ranges proves (2).

## The open inequality

The upper estimate \(B=O(m^2/\sqrt N)\) permits precisely the
effect of a single missing component. One needs to gain a
vanishing factor on a subsequence, or give an independent upper
bound of zero for the scaled lower limit. No assumption about
independent steps beyond the first N bits would be justified.

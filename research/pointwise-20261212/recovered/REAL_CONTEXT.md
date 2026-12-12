# The real Fourier sum at typical clocks

**Proposed written result.** Take iid finite clocks on the
alphabet of [REAL_RELATIVE](REAL_RELATIVE.md). Write
\[
          b=\mathbb E\log(M/Q_i)>0,\qquad
           h_0=\mathbb E\log|D_i|>b ,
\]
with \(D_i\) the prescribed finite integer list distinct
modulo M. Digits are conditionally independent and uniform.
Use \(P_j=\prod_{i<j} Q_i\), \(S_j=\log(M^j/P_j)\).
Here \(S_j\) denotes the original log growth, without
normalization. For a real initial frequency u put
\[
 u_i=e^{S_i}u=N_i+x_i,\quad N_i=\lfloor u_i+1/2\rfloor,\quad
 a_i=M N_i-Q_i N_{i+1}=Q_i x_{i+1}-M x_i .
\]
For the step weight and a slightly larger weight use
\[
 f_i(N,x)=
     \left|\frac1{|D_i|}\sum_{z\in D_i}
                       e^{2\pi i z (N+x)/Q_i}\right|^2,
        \qquad w_i=f_i^{1-1/k} ,
\]
where k is a fixed integer so large that
\((1-1/k)h_0>b\). The weights need only \(N\bmod Q_i\).

For a fixed clock word define
\[
   A_n=\sup_{N\in\mathbb Z}
       \sum_{a_{[0,n)}}\sup_{u:\ N_0=N,\ a_{[0,n)}(u)=a_{[0,n)}}
                        \prod_{i<n} w_i(N_i,x_i)
\]
over feasible words. Then
\[
                         0\le\mathbb E\log A_n=o(n).            \tag{1}
\]
The inner sum depends on N only modulo \(P_n\), since
adding a multiple of \(P_n\) to u preserves all phases
and labels and the weight arguments modulo one.
Compare [real/FINITE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/real/FINITE.md) for fixed clocks.

## 1. Maximum counts in short real intervals

We first use the forward order for composing the random
maps, the first digit outermost. Set
\[
                   Y^{(n)}=\sum_{i<n}e^{-S_i}d_i/M .
\]
For every stationary ergodic finite clock law with
the two displayed strict inequalities, and any fixed
\(C>0\), almost surely
\[
    \sup_{I:\ |I|=C e^{-S_n}}
          \Pr(Y^{(n)}\in I\mid\mathcal E)
                                  \le \exp(-nb+o(n)).           \tag{2}
\]
This assertion includes clock symbols that record which
digits, if any, have been fixed to zero in advance.

Take a typical two-sided clock sequence, choose maximizing
intervals, and sample uniformly from words hitting the
interval. Let the exponential rate of their counts tend
to a subsequential limit s. Average the sample laws over
the n shifts to each date, padding the digit sequence by
arbitrary legal digits. A weak subsequential limit of the
shifted laws on the finite alphabet is stationary with the
specified ergodic clock marginal. On this limit the future
series \(Y_0\) exists. We claim
\[
                     s\le H(d_0\mid A_0,Y_0),                  \tag{3}
\]
using the full clocks and strict digit past in \(A_0\).

Here are the details for the unbounded original coordinates.
Write \(Y_i^{(n)}\) for the series restarted at i, truncated
at n. For any fixed \(0<d<b\) use the finite almost-sure
variable \(U_i\) of REAL_RELATIVE §1 at the given clocks.
For any legal continuation the tail after j digits from
that date has size at most \(C_0 e^{U_i-d j}\), since
each partial log growth is at least \(dj-U_i\). The time
fraction with \(U_i>K\) tends to its probability for
all integer K by the ergodic theorem. Thus the shifted
joint laws including \(Y_i^{(n)}\) converge to the limit
with the true coordinate, by first truncating at a
fixed large length. This also controls their mass near
any fixed finite set of continuity points of the limiting
coordinate law.

Condition the present digit on a fixed finite past and
clock window and the bin containing the restarted value in
a finite interval partition with null boundaries. Its
entropy under the shifted law is at least the log count
divided by n up to \(o(1)\). Indeed reveal also the date
and all preceding sampled digits. Given these, the possible
restarted values have diameter at most
\[
            C e^{S_i-S_n}\le C e^{U_i-d(n-i)} .
\]
This tends to zero in time frequency. Hence the bin can
be given at average cost \(o(1)\): unless the width exceeds
a chosen tolerance or a value is within that tolerance of
a boundary, the bin is fixed. Use the bounded bin alphabet,
then shrink the tolerance. Without the bin, the average
entropy given date and prefix is precisely the log count
divided by n by the chain rule. This proves the assertion
and allows passage to the limit. Refine partitions and
windows to get (3).

In the ergodic decomposition the clock marginal agrees
almost surely with the specified one, and the component
is measurable from the past by backward averages of finite
tests. Apply REAL_RELATIVE (1) on each component, with
\(H(d_0\mid A_0)\le h_0\). Then (3) gives
\(s\le h_0-b\). The total number of legal words has log
\(nh_0+o(n)\), proving (2).

## 2. Products with a periodic omission

Omit one fixed congruence class of steps modulo k in the
product of the f's at the rounded paths. Equivalently
on those steps use only digit zero. In forward series
order (2) applies almost surely for every phase of the
omission pattern. Indeed the extended clock law is the
iid shift with an independent uniform choice of the phase
in a k-cycle. It is ergodic since the kth power of the
iid shift is ergodic, and has mean log list size
\((1-1/k)h_0>b\). There are only k choices of phase.

For a clock word and one omitted class call the real
product \(P(u)\). It has the form
\[
              P(u)=|\mathbb E\exp(2\pi i e^{S_n}u V)|^2 ,
\]
where V has the series law \(Y^{(n)}\) in **reversed**
clock order, omitting the corresponding class.
The coefficient of the digit with original index i is
\(e^{S_i}/Q_i\), as required. By (2), in probability
over the clocks,
\[
       \sup_z\int_z^{z+1} P(u)\,du\le \exp(-nb+o(n)).             \tag{4}
\]
For detail majorize a unit interval by a fixed multiple
of a translated squared sinc whose Fourier transform
is bounded with compact support. Expanding and taking
absolute values gives at most a fixed constant times
\(\Pr(|V-V'|\le C e^{-S_n})\) for an independent copy,
at the given clocks. The reversed word has iid law
and (2) bounds that small-ball probability.

The frequencies of P are bounded in absolute value by
\(H=C_1 n \exp(\max_{0\le i\le n}S_i)\), with
\(\log H=nb+o(n)\) in probability, by the strong law.
Divide any unit cell for \(N_0=N\) into intervals I of
length \(H^{-1}\), shortening the last if necessary.
A Schwartz kernel K with Fourier transform one on
\([-1,1]\) gives \(P=P*(H K(H\cdot))\). Therefore
\[
  \sum_I\sup_I P\ll H\int P(y)(1+|y-N|)^{-2}\,dy
                                       \le e^{o(n)}
\]
in probability uniformly in N, by (4). The first bound
uses the summable fourth-power decay of K in mesh units,
as in real/FINITE §2. On each interval there are at most
\(2n+3\) rounded words, by splitting at the rounding
boundaries through date n. Indeed every unrounded image
has length at most one. Thus the analogous bound holds
for the sum over words of suprema of P.

The product of the w's is the geometric mean of these k
omission products. Apply Hölder on the word sum. This proves
\(\log A_n=o(n)\) in probability, and a deterministic
linear upper bound follows from the finite label alphabet.
The value at u zero gives a lower bound one, proving (1).

## 3. Stationary consequence

Let a stationary probability on two-sided paths
\((t_i,N_i,x_i,a_i)\), \(N_i\in\mathbb Z_3\), have iid
clock marginal and be supported on local limits of the
rounded paths at those clocks, in the sense of
real/FINITE §3. Then
\[
          H(a_0\mid a_{i<0},N_0,\mathcal E)
                          +\int\log w_0(N_0,x_0)\le0 .          \tag{5}
\]
Given the specified data, the k-step chain rule applies
with the same one-letter entropy, since each successive
integer coordinate is determined from the preceding one
and the labels and clocks and conversely. For a length n
window use the entropy variational bound by \(\log A_n\)
at the given initial residue. The local limit condition
suffices since feasible weights are bounded by their suprema
also on the closure. Average, divide by n and apply (1).

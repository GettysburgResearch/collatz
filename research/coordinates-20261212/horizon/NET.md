# Additive information from one late interval

**PROPOSED elementary result.** Continue the notation of
[SAMPLES](SAMPLES.md), with base-two logs and \(C=2^{20}\).
Take \(N\ge2^{120}\), \(\log(x+1)\le N/C\) and
\(s=\lfloor N/C\rfloor\). Use the set S of actual even departure
dates in \([s,N)\), and put \(k=|S|\).

* For every **real** period L with
  \[
                  512(k+\log N)\le L\le N/C
  \]
  and every phase \(\theta\in\mathbb R\), some \(t\in S\)
  satisfies \(\|t/L-\theta\|>1/64\), where the norm denotes
  distance to the nearest integer.
* Every real \(y\in[-N,N]\) differs by \(O(k+\log N)\)
  from a sum of \(O((\log N)^2)\) members of \(S-S\).
  Repetitions and the empty sum are allowed. The constants are
  absolute.

The first assertion is automatic as a quantified statement if
the lower limit on L exceeds the upper one. The second is then
trivial. Both are useful when there are few even steps. They
apply to one interval away from the start. Allowing all earlier
even dates as summands would permit a simple greedy argument
from upper bounds on lengths of odd runs.

For the labels of nearest powers in [LOG_DECAY](LOG_DECAY.md)
the same assertions hold with \(k+\log N\) replaced everywhere
by \(\log N\), at \(\beta=3/2\). The set S in that assertion
consists of the dates in \([s,N)\) with
\(2z_{i+1}-3z_i\ne0\).

## 1. Real periods with a bounded rounding error

Suppose all dates in S satisfy
\(\|t/L-\theta\|\le1/64\). Write
\[
  H=\lfloor L\rfloor,\quad h=\lceil H/32\rceil,\quad
  g=H-2h-8,\quad w=H+1-g .
\]
Choose an integer b in \([L,2L+1]\) with
\(s+b+h\) within one of a center \((n+\theta)L\) for
some integer n. This is possible by rounding up a real
offset in \([L,2L]\). Put
\[
     t_i=\lfloor iL\rfloor,\quad
     J=\lfloor(N-s-b)/L\rfloor,\quad
     p_{ij}=b+t_i+t_j\qquad(i,j\ge0,\ i+j\le J).
\]
Thus \(s+p_{ij}\) differs by less than three from
\((n+i+j+\theta)L-h\). Its preceding g positions
all lie in \([s,N)\) at distance greater than \(L/64\)
from the centers. Indeed the distances to the bracketing
centers are at least \(h-3\) and \(L-h-g-3\).
So those positions are clean. The step from \(p_{ij}\)
to \(p_{i,j+1}\) has length
\(\Delta_j=t_{j+1}-t_j\in\{H,H+1\}\), **independent of i**.
Only its first w positions can be exceptional, since the
last g positions are clean. The same holds with indices
exchanged.

Use \(Z_t=3^{D_t}(1+T^{s+t}x)\) from SAMPLES §4.
The samples \(Y_{ij}=Z_{p_{ij}}/3^g\) are positive integers.
The unrolled recurrence gives
\[
       |2^{\Delta_j}Y_{i,j+1}-3^{\Delta_j}Y_{ij}|
                   \le M=3^{w+k+1}\le 2^{H/6} .                \tag{1}
\]
The last inequality follows from \(w\le H/16+11\),
\(k\le(H+1)/512\) and \(H\ge60000\).
For nearest powers use \(Z_t=z_{s+t}\), with
\(M=2\cdot3^w\), obtaining exactly the same test.
In both cases the symmetric array satisfies
\[
  J L\ge (1-5/C)N,\qquad J\ge C-5,\qquad \log J\le H/100,
       \qquad\log Y_{00}\le5N/C .
\]
For the last estimate on the physical orbit use
\(\log(x+1)+s+b+k\log3\).

## 2. A single short relation across the array

Put \(d=\lfloor J/8\rfloor,\ m=J-d,\ R=2^{\lfloor3H/4\rfloor}\).
As in SAMPLES §2, summing the geometric errors from (1)
gives
\[
  \tfrac12(3/2)^{t_i}\le Y_{i0}
          \le (Y_{00}+1)(3/2)^{t_i}.
\]
In fact division by the successive growth factors bounds
the total error by \(M/(3^H-2^H)<1/2\).
For \(Y=\max_{0\le i<d}Y_{i0}\) we get
\[
 \log(2d R Y+1)
 \le 3+\log J+3H/4+5N/C+(3/5)d(H+1)
       <0.63dH<d\log R
\]
using \(J<9d\). Also \(dRM<2^H\).
Pigeonhole gives integers \(|c_i|<R\), not all zero, with
\(\sum_{i<d}c_iY_{i0}=0\). For \(V_j=\sum_{i<d}c_iY_{ij}\),
\[
             |2^{\Delta_j}V_{j+1}-3^{\Delta_j}V_j|
                    \le d R M<2^{\Delta_j}.
\]
Thus \(V_j=0\) through j equal to m.

Across the last row, put \(u=t_{d-1}\) and
\(P=\sum_{i<d}c_i3^{t_i}2^{u-t_i}\).
Then \(P\ne0\), since after removing the common power of
two up to the last nonzero coefficient, the earlier terms
are divisible by \(2^H\) while that coefficient is nonzero
of absolute value less than \(2^H\).
By (1) with swapped indices,
\[
             |2^{t_i}Y_{im}-3^{t_i}Y_{0m}|
                     \le i M 3^{t_i}.
\]
This follows by induction, adding at most \(2^{t_i}M\)
to \(3^{\Delta_i}\) times the previous error in advancing
to \(i+1\). Hence \(V_m=0\) gives
\[
                 |P|Y_{0m}\le d^2 R M 3^u.
\]
The right side has log at most \((1+1.6d)H\).
But \(\log Y_{0m}\ge mH/2-1\) and \(m\ge7d\),
a contradiction. This proves the assertion on real periods.

## 3. From characters to sums of dates

Set \(Q=k+\log N\) in the physical case, \(Q=\log N\)
in the nearest-power case. We may assume \(512Q\le N/C\).
Let \(D=S-S\), \(P=\max D\). The first assertion at
\(L=N/C\), using \(\theta=\min S/L\), gives
\(P>N/(64C)\). Put
\[
 B=\lceil C P/N\rceil,\qquad
 A=\lfloor P/(512 B Q)\rfloor,\qquad
 \delta=1/(128 C).
\]
If \(A<256\) the empty sum suffices since then \(N=O(Q)\).
For each \(1\le a\le A\) the period \(L=P/(aB)\)
is allowed. With the same choice of phase we obtain
\[
                      \max_{u\in D}\|a u/P\|>2\delta           \tag{2}
\]
since \(B\le C\) and \(\|Bz\|\le B\|z\|\).

On the circle \(\mathbb R/\mathbb Z\), use normalized length.
Let \(U_r\) be the set of sums of r elements of \(D/P\)
thickened by the interval \([-A^{-2},A^{-2}]\). These
sets increase since \(0\in D\). There exists \(r=O(\log A)\)
with
\[
                        |U_{r+1}|\le(1+\delta)|U_r| ,
\]
since \(|U_0|=2/A^2\) and all lengths are at most one.
The implied constant can depend on the absolute \(\delta\).
Write \(\mu\) for normalized length on \(U_r\).
Translation by \(u/P\), \(u\in D\), moves \(U_r\)
within \(U_{r+1}\), giving symmetric difference at most
\(2\delta|U_r|\). Consequently
\[
         |1-e^{2\pi i a u/P}|\,|\widehat\mu(a)|\le2\delta.
\]
By (2) and \(|1-e^{2\pi i z}|\ge4\|z\|\),
\(|\widehat\mu(a)|\le1/2\) for \(1\le |a|\le A\).
Take the convolution of \(q=\lceil 6\log A\rceil\) copies of
\(\mu\), denoted by \(\nu\). Those coefficients of \(\nu\)
have modulus at most \(A^{-6}\).

For completeness, every open arc of radius \(1/A\) has
positive \(\nu\)-mass. Set \(v_j=\sin(\pi j/(A+1))\),
\(1\le j\le A\), and use the trigonometric polynomials
\[
  K(z)=\frac{|\sum_{j=1}^A v_j e^{2\pi i j z}|^2}
                 {\sum_{j=1}^A v_j^2},
       \qquad
  F(z)=(\cos(2\pi z)-\cos(2\pi/A)) K(z).
\]
The polynomial K has mean one. Its first coefficient is
\(\cos(\pi/(A+1))\), by multiplying
\(v_{j-1}+v_{j+1}=2v_j\cos(\pi/(A+1))\) by \(v_j\)
and summing with \(v_0=v_{A+1}=0\). Thus F has mean
at least \((8-\pi^2/2)/A^2\), using
\(\sin(\pi/A)\ge2/A\). Each coefficient of F has
modulus at most two. The degree is at most A. Therefore
the integral of any translate of F against \(\nu\)
is positive, the total error being at most \(4A^{-5}\).
Since F is nonpositive outside the indicated arc about zero,
the claim follows.

Apply the claim at \(y/P\). Removing the thickening costs
at most \(q/A^2\le1/A\). Hence y is within
\(2P/A\le2048 B Q\) of a sum of \(rq\) elements of D
plus an integer multiple of P. That integer has absolute
value at most \(N/P+rq+1\). As both \(P\) and \(-P\)
are in D, this proves the second assertion.

For example, the sumset just obtained has
\(\gg N/(k+\log N)\) distinct elements in the physical case,
and \(\gg N/\log N\) in the nearest-power case.
These estimates do not give a positive proportion of
even departures or a power bound on the Fourier transform
of the Bernoulli convolution.

## 4. Formal scope

[Rectangle.lean](Rectangle.lean) checks the finite array
obstruction behind §2 for arbitrary common rational transfers
between rows and separate rational transfers across the last
row. The first coordinate of the Lean array indexes rows.
The denominators along the last row must be coprime to the
respective products of numerators through their positions.
The final bound includes one extra factor \(a_{d-1}\)
compared with the product of the actual numerators of the
last row. One may take \(a_{d-1}=b_{d-1}=R\), which
does not change the comparison for the parameters here.
The choices of real dates, the bounds on heights and the
additive argument are written proofs.

After building Samples.olean in
[SAMPLES §5](SAMPLES.md#5-verified-lean-statement), run

    lean -DwarningAsError=true -o Rectangle.olean Rectangle.lean

Horizon.Rectangle.obstruction uses only propext, Classical.choice
and Quot.sound as axioms.

# A bound at every count, including exact resonance

**PROPOSED written result.** The local coding method of
[Lags](LAGS.md) can be made to work even when the shift
preserves the phase exactly. The extra ingredient is the use
of a difference at its **own** size, as in
[Eight shifts §1][eight]. The difference here may have a huge
denominator at intermediate dates.

Keep the hypotheses and binary logarithms of Lags. Use either
one of the following lists.

* On the odd clock use period \(M=p\), states \(u_i=x_i\)
  and counts \(C_{i,h}=A_{i,h}\).
* On the shortcut clock use period \(M=A\), states \(u_i=y_i\)
  and counts \(C_{i,h}=n_{i,h}\) of odd departures.

Choose any \(0<h<M\) and integer b. Write
\[
   N=\#\{i:C_{i,h}\ne b\},\qquad
   P=\frac1M\#\{i:u_i\le 2^B s\},\qquad B\ge0.
\]
Then uniformly
\[
   \boxed{\quad
         \frac NM\gg
              \frac{P}{1+B+\log c+\log(1/P)} .
   \quad}                                                       \tag{1}
\]
Only the elementary two-logarithm estimate of Lags is used.
For the ordinary map a positive fraction in any fixed multiple
of the bottom scale suffices to separate **every** count from
full density by a constant. This includes periods where the two
clocks share a factor and the chosen lag has integral mean count.
The other states may have arbitrarily large heights.

Lags (2) is stronger for many growing height bounds B.
Formula (1) does not give a uniform Hamming distance between
valuation words. Two adjacent windows can both fail to equal b
without differing from each other.

## 1. Fold the difference into a bounded recurrence

Write \(k_i=C_{i,h}-b\). We construct a nonzero rational
difference \(D_i\) on the period with two properties.

* Over any \(1\le t\le M\),
  \[
     D_{i+t}=m_{i,t}D_i+O(ct),\qquad
     m_{i,t}=3^a2^{-d}\asymp1,\qquad
           a,d\le 2t+1,\quad d\ge t                           \tag{2}
  \]
  for nonnegative integers a,d.
* At any date with \(k_i=0\),
  \[
       D_i=\lambda^{g_i} (u_{i+h}-u_i),\qquad
       g_i\in\mathbb Z,\qquad
       -B-3\le g_i\le 3\quad\text{if }u_i\le 2^B s,             \tag{3}
  \]
  where \(\lambda=2\) or 3. Also at such a low matched date
  \(u_{i+h}\le 2^{B+2}s\).

We may replace \((h,b)\) by \((M-h,C_{0,M}-b)\).
This preserves N by a shift and negation of the differences.

**Odd clock.** Orient the pair so that \(d_0=h\rho-b\le0\).
Start numbering at a minimum. Extend
\[
    g_i=A_{0,i}-\lfloor i\rho\rfloor,\qquad
    v_i=\lfloor(i+1)\rho\rfloor-\lfloor i\rho\rfloor
\]
periodically. By Lags (4), for \(0\le i\le p\),
\(\log(x_i/s)=i\rho-A_{0,i}+O(\epsilon)\), with the error
at most \(\epsilon\) in absolute value. Thus \(g_i\le 2\),
and
\[
     g_i+k_i=g_{i+h}+
                \lfloor(i+h)\rho\rfloor-\lfloor i\rho\rfloor-b
                  \le 3.
\]
Use
\[
  D_i=2^{g_i}(2^{k_i}x_{i+h}-x_i),\qquad
  2^{v_i}D_{i+1}=3D_i+c\,2^{g_i}(2^{k_i}-1).
\]
The recurrence follows from \(k_{i+1}-k_i=a_{i+h}-a_i\).
Oddness and distinctness show \(D_i\ne0\). Its additive
input is bounded by \(8c\), and products of multipliers on
t consecutive steps are \(3^t2^{-t\rho+O(1)}\asymp1\)
since \(p(\rho-\gamma)=\epsilon=o(1)\). This gives (2).
Now (3) and the low partner bound follow at once, using
\(\log(x_{i+h}/x_i)=d_0-k_i+O(\epsilon)\).

**Shortcut clock.** Put \(\sigma=p/A\) and orient so
\(b-h\sigma\le0\). Again number from a minimum. Set
\[
    g_i=\lfloor i\sigma\rfloor-n_{0,i},\qquad
    v_i=\lfloor(i+1)\sigma\rfloor-\lfloor i\sigma\rfloor .
\]
These are periodic and
\(\log(y_i/s)=\gamma(n_{0,i}-i\sigma)+O(\epsilon)\).
Thus \(g_i\le1\), and
\[
       g_i-k_i
          =g_{i+h}+b+\lfloor i\sigma\rfloor
                        -\lfloor(i+h)\sigma\rfloor\le2 .
\]
With \(e_i=y_i\bmod2\), use
\[
  D_i=3^{g_i}(3^{-k_i}y_{i+h}-y_i),\qquad
  2D_{i+1}=3^{v_i}D_i+
       c\,3^{g_{i+1}}(3^{-k_{i+1}}e_{i+h}-e_i).
\]
Every shortcut state is prime to three if c is prime to
three. More generally divide all states and c by
\(3^{v_3(c)}\) for this nonvanishing argument. The division
is integral since each odd departure increases the 3-order
of a state of order below \(v_3(c)\), and no step can cross
below that threshold. In the divided cycle every state is a
3-unit, by considering the last odd departure. Thus \(D_i\ne0\)
also here. The input is bounded by \(18c\), and the products are
\(3^{t\sigma+O(1)}2^{-t}\asymp1\) by
\(A(1-\sigma\gamma)=\epsilon\). This proves (2).
Use \(\log(y_{i+h}/y_i)=\gamma(b-h\sigma+k_i)+O(\epsilon)\)
to finish (3) and the low partner bound.

## 2. Distinct values and a short description

Let \(L\) be a sufficiently large integer. Any two dates with
\(|D_i|\ge c2^L\) and positive forward separation
\(t\le\min(M,2^{L/60})\) have different D values. Indeed
\[
                    |3^a2^{-d}-1|\gg t^{-52}
\]
in (2), by [Log][log] when \(a\le d\le 2a\), and otherwise
by the elementary separation. Thus equality would require
\(2^L\ll t^{53}\). In particular a date of such magnitude
implies \(M>2^{L/60}\), by taking one lap if necessary.

Now count low matched dates with
\[
  c2^L\le |D_i|<c2^{L+1},\qquad
  L\ge B+\log c+10,\qquad n=\lceil 6L\rceil.
\]
Call such a date sparse if there are at most \(\eta n\) nonzero
\(k_{i+t}\) for \(0\le t\le n\), for a small absolute \(\eta>0\).
The number of possible D values at sparse dates is at most
\(2^{L/120}\), uniformly in the cycle and b.

To see this, first specify the integer \(g_i\) in (3). The
nonzero signed integer \(z_i=u_{i+h}-u_i\) has absolute value
at most \(c2^{L+1}3^{B+3}<2^{n-1}\). On the odd clock the
difference of the normalized recurrences gives
\[
  z_i\equiv -c\sum_{t<n}3^{-t-1}
          (2^{A_{i+h,t}}-2^{A_{i,t}})\pmod {2^n}.
\]
A summand is zero unless \(k_{i+t}\ne0\). The two prefix
exponents are at most \(2n+B+4\) by the two low launch bounds
and the global minimum. Record the dates and these two exponents
as three increasing lists. On the shortcut clock the corresponding
sum uses the difference of the terms
\(e_{j+t}2^t3^{-n_{j,t+1}}\) for \(j=i+h,i\).
A summand is zero if \(k_{i+t}=k_{i+t+1}=0\).
Record the odd times and their prefix counts at the remaining
dates on both paths, as in Lags §5. On either clock these data
determine \(z_i\) uniquely by size. There are boundedly many
increasing lists, each of length at most \(2\eta n\), in an
interval of size \(O(n)\). Thus the log count, including the
choice of \(g_i\), is
\(O(\log L+\eta L\log(2/\eta))\). This proves the claimed
bound by choosing \(\eta\) small and L large. No bound on the
intermediate heights or the other denominators is required.

By the separation of equal D values the sparse dates of this
scale consequently number at most \(O(M2^{-L/120})\).

## 3. Charging the other dates

Choose a sufficiently large absolute K and put
\[
            L_0=\lceil K(1+B+\log c+\log(1/P))\rceil.
\]
The sum of the sparse-date bounds over \(L\ge L_0\) is at
most \(MP/2\). Each nonsparse date there starts an interval
of length \(n+1\) with discrepancy density at least \(\eta/2\).
All such starts together number \(O(N)\), with no charge for
the number of scales. Indeed the interval lengths are at most
M by §2. Greedily select disjoint intervals in order of
nonincreasing length. Each unselected interval meets a selected
one at least as long, so the threefold enlargements of the
selected intervals cover all starts. Their total length before
enlargement is at most \(2N/\eta\).

Each remaining low matched date has \(|D_i|<c2^{L_0}\), so
\(0<|z_i|<2^{6L_0}\). If \(k_{i+t}=0\) for \(0\le t\le6L_0\),
the same prefix congruence forces \(2^{6L_0}\mid z_i\),
impossible. Hence these dates number at most \((6L_0+1)N\).
There are at most N unmatched dates. These estimates give
\(MP/2\ll L_0 N\) and prove (1).

[eight]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/EightShifts.md
[log]: https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sorted/LOG.md

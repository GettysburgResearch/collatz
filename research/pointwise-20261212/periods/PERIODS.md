# How much of a positive path can follow short periodic words?

**Proposed written theorem.** We use the quantitative Subspace Theorem to bound a set of exceptional **lengths**, simultaneously for all allowed starts and all the short periods. There are no distribution assumptions on the orbit. Write
\[
          \gamma=\log_2 3,\quad \alpha=1/\gamma,\quad
          T(x)=(3^{x\bmod2}x+(x\bmod2))/2 .
\]
Logarithms in the proof are binary. The observed word is the actual parity sequence \(w_t=T^t(x)\bmod 2\) of a positive integer. An interval of length m has period p if its letters at distance p agree wherever both are in the interval. We do not require \(p\mid m\).

## 1. Results

Fix \(0<\delta<1/4\) and an integer \(K\ge2\). Apart from at most
\[
                               \exp(C_\delta K)                     \tag{1}
\]
dyadic integers \(N=2^j\), the following holds **simultaneously**.

* Start at **any** positive integer x with \(\log(x+1)\le N\), whose states through time N are all distinct.
* Choose any disjoint half-open intervals in \([0,N)\) with integer endpoints, each of length at least \(N/K\), each with a possibly different period
  \[
                              p\le\frac{\delta N}{1000K^2}.
  \]
  Let G denote their total length. Then
  \[
              \boxed{\gamma G\le(\gamma-1)N+\log(x+1)+\delta N.}   \tag{2}
  \]

For example, at fixed x and small \(\delta\), short periods cover at most a little more than **36.9%** of the dates under these conditions. The estimate excludes some dyadic lengths, and it demands long intervals. An empty collection always satisfies (2).

**Autocorrelation on an individual path.** For all sufficiently large T and every \(x\) with \(\log(x+1)\le T^{1/3}\) and distinct states through T, there are \(\gg(\log T)\log\log T\) disjoint subintervals of \([0,T)\) such that on **each** of them every shift \(1\le p\le T^{1/3}\) has a mismatch at two dates of distance p within that interval. These pairs for different p need not use the same dates. For a fixed p one can take the selected pairs in different intervals to be separated by \(\gg\sqrt T/\log\log T\).

Indeed take \(\delta=1/32\), K a power of two of size \(c\log\log T\) with c sufficiently small, and consider the \(\gg\log T\) dyadic N between \(\sqrt T\) and T. By (1) at least a fixed fraction of them are good. Partition \([0,N)\) into K equal blocks. For large T the allowed period ceiling exceeds \(T^{1/3}\), and (2) bounds the number of blocks with **any** such period by \(0.41K\). At least \(0.09K\) blocks in the last half have none. The final halves are disjoint. Keep every second selected block in chronological order for the separation assertion.

In particular the number of switches, hence also the numbers of even departures and of odd departures, on the first T dates of any escape are \(\gg\log T\log\log T\). The direct multiplicative identity then gives
\[
   T_{\rm map}^{\,t}(x)+1\le (x+1)(3/2)^t
                           \exp(-c'(\log t)\log\log t)
\]
for all sufficiently large t on that path. Here an odd departure multiplies \(x+1\) by \(3/2\), and an even one multiplies it by at most one. The bound still permits exponential growth. Taking T one less than a primitive cycle length gives the same switch obstruction on a simple arc when the starting height condition holds.

**Prior work.** The use of a quantitative bound on exceptional subspaces, followed by counting the dyadic scales per subspace using valuation separation, is from [PR 230, LOGCAPACITY §§3–4](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/LOGCAPACITY.md) and [CARRIES](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/CARRIES.md). The latter counts nonzero carries in a different recurrence. We use orbit-specific rational periodic points, allowing arbitrary gaps, unequal varying periods, and either sign of their drifts. The resulting coordinates have simultaneous valuation separation because a periodic continuation can only agree for a short time with a *different* periodic word.

**Related work identified after drafting.** The [signed sum estimate](https://github.com/GettysburgResearch/collatz/blob/5ecc12abf0fbe028b797d797afdc73c4402c9142/research/coordinates-20261212/section/SPANS.md) on the parallel coordinates branch predates this note. Its [application to interruptions and varying periods](https://github.com/GettysburgResearch/collatz/blob/5ecc12abf0fbe028b797d797afdc73c4402c9142/research/coordinates-20261212/section/RUNS.md) already gives the order \(\log T\log\log T\) and an explicit scale count. Our focus here is the fraction of dates in a **partial** cover, the charge from the actual intervening gaps in §5 and the simultaneous tests on the same subintervals. We do not claim priority for the order of the interruption bound.

## 2. A height saving from a hypothetical cover

Suppose (2) fails. Write the chosen intervals in order as \([a_i,b_i)\), \(1\le i\le k\le K\), with periods \(p_i\), and put \(P=\delta N/(1000K^2)\). There is at least one interval so \(P\ge1\). Write \(y_j=T^j x\), \(a=a_1,\ b=b_k,\ n=b-a,\ g_i=a_{i+1}-b_i\) for \(i<k\). Thus \(G+\sum g_i=n\). Let \(Q(s,t)\) count the odd ticks on \([s,t)\), and put \(Q=Q(a,b)\). Unrolling a word of length h with q ones gives
\[
                  2^h y_{j+h}=3^q y_j+C,\qquad 0\le C<3^h
\]
by comparison with the all-odd word. This formula holds also on rationals with odd denominator, with parity read modulo two. On that domain two points agree in their first h parities exactly when their difference has 2-adic valuation at least h. In fact while their parities agree the valuation of their difference drops by one per step.

For each interval, repeat its first \(p_i\) bits forever. There is a unique periodic rational starting point \(u_i\) for this infinite word, obtained by solving the affine return equation
\[
                          u_i=C/(2^{p_i}-3^q).
\]
The denominator is odd and nonzero, including for the all-even case. The equation modulo \(2^{p_i}\) specifies the right parity prefix by the odd leading multiplier and the finite parity bijection. The endpoint \(v_i=T^{b_i-a_i}u_i\) lies on the same cycle. Each has absolute value at most \(3^{p_i}\), by applying the same formula to a cyclic shift. Their denominators divide the same positive odd integer \(|2^{p_i}-3^q|\). Take D the product of these k positive denominators before reduction, so \(\log D\le2KP\).

Set \(t_i=b_i-a,\ q_i=Q(a_{i+1},b)\) for \(i<k\). For the word in the gap \([b_i,a_{i+1})\), use its count \(h_i\) and carry \(C_i\), including zero for an empty gap. Put
\[
       B_i=3^{h_i}v_i+C_i-2^{g_i}u_{i+1}.
\]
Subtract the periodic trajectories on their intervals, propagate across the gaps, and telescope. The resulting **integer** relation is
\[
 \begin{split}
  X_*&=X_0+\sum_{i<k} X_i,\\
  X_0&=D3^Q(y_a-u_1),\\
  X_i&=D2^{t_i}3^{q_i} B_i,\qquad
  X_*=D2^n(y_b-v_k).                                               \tag{3}
 \end{split}
\]
Both ends are nonzero. If the final point coincided with \(v_k\), equality would propagate backwards on that word by the nonzero slope. Either endpoint coincidence would give a repeat within one of the selected intervals. Each interval is longer than its period. Discard zero \(X_i\)'s, with the other internal terms kept in order.

For a nonzero internal term,
\[
             t_i\le v_2(X_i)\le t_i+g_i+4P,                         \tag{4}
\]
with the harmless constant 4 chosen for convenience. Indeed, if \(v_2(B_i)<g_i\) this is immediate. Otherwise the gap applied to \(v_i\) follows its true trajectory, since \(3^{h_i}v_i+C_i\equiv0\pmod{2^{g_i}}\). Hence \(2^{-g_i}B_i\) is a nonzero difference of two periodic rationals. Cross multiplying with their denominators gives a nonzero integer of size at most \(2\cdot 3^{p_i+p_{i+1}}\), so the remaining valuation is at most \(1+2\gamma P\). For integral periods this is at most \(4P\) when \(P\ge2\), and for \(1\le P<2\) both periods are one, with points 0 or \(-1\). Thus, on the ordered list of retained internal terms followed by \(X_*\), successive 2-adic valuations are separated by at least \(N/(2K)\). All are in \([0,5N]\) since the endpoint is nonzero, \(y_b+1\le(x+1)(3/2)^b\), and the denominators are bounded above.

## 3. Product estimate

Use the vector of d coordinates consisting of \(X_0\) and the nonzero internal terms, so \(1\le d\le K\). Take coordinate forms at infinity and three. At two replace the first coordinate by the sum of the coordinates, so its value is \(X_*\). For each form the following lists are upper bounds on the logarithms of the absolute values at the indicated places. Write \(A=\log D+2P+2\).

| Coordinate | Infinity | Two | Three |
| --- | --- | --- | --- |
| 0 | \(\gamma Q+\log(x+1)+(\gamma-1)a+A\) | \(-n\) | \(-\gamma Q\) |
| i | \(t_i+\gamma q_i+\gamma g_i+A\) | \(-t_i\) | \(-\gamma q_i\) |

Here \(|B_i|\le 3^{g_i+P+1}\), and at three the factor D clears all rational denominators before counting the explicit power of three. The first entry at two is the valuation bound on the sum. Adding the bounds and including even the omitted nonnegative gap costs gives the upper bound
\[
 \log(x+1)+(\gamma-1)a-n+\gamma\sum g_i+dA
   =\log(x+1)+(\gamma-1)b-\gamma G+dA < -\delta N/2,                 \tag{5}
\]
since \(P\ge1\) and \(dA\le K(2KP+2P+2)\le\delta N/2\). In dimension one this contradicts the ordinary integer product formula directly. Hence \(d\ge2\).

## 4. Counting scales

Use [Evertse and Ferretti, *A further improvement of the Quantitative Subspace Theorem*, Theorem 2.1, (2.4)–(2.18)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=10) over \(\mathbb Q\). We detail the normalization to avoid a parameter hidden in the dimension.

Divide each upper bound in the table by N and round it **up** to a multiple of \(\delta/(100d)\). Call the rounded bounds \(r_{iv}\). Their sum is at most \(-\delta/3\), and their absolute values are at most 6. For fixed d there are at most \(\exp(O_\delta(d))\) possible tables. Indeed each of the two finite-place internal lists is monotone, taking values on a grid with \(O_\delta(d)\) possible entries. The real internal list has total variation bounded by an absolute constant, since \(t_i/N\) and \(q_i/N\) are monotone, \(\sum g_i/N\le1\), and rounding adds \(O(1)\) variation. Its integer grid increments thus have total absolute value \(O_\delta(d)\), and the count follows from stars and bars and the choices of signs. The first entries contribute only polynomial factors.

At \(v\in\{\infty,2,3\}\), set
\[
    \bar r_v=d^{-1}\sum_i r_{iv},\qquad
    c_{iv}=(r_{iv}-\bar r_v)/64,\qquad Q'=2^{64N}.
\]
Use coordinate forms and zero weights at all other places. The weights sum to zero at each place and the sum of the local maximum weights is at most \(36/64\). The list of distinct forms has size \(d+1\), and the determinant quantities \(\Delta_{\mathcal L}\) and \(H_{\mathcal L}\) equal one since all nonzero maximal minors are \(\pm1\). The twisted height is at most
\[
                \prod_v 2^{N\bar r_v}\le 2^{-\delta N/(3d)}
                             \le (Q')^{-\delta/(200d)} .
\]
The displayed product uses only the three indicated places. The omitted factors are at most one by integrality. In the cited theorem take \(R=d+1\) and the small parameter \(\delta/(200d)\). Its threshold \(Q'>d^{200d/\delta}\) holds because \(N\ge1000 K^2/\delta\). Formula (2.17) bounds the number of proper subspaces by \(\exp(O_\delta(d))\). Thus over all dimensions and tables the number is at most \(\exp(O_\delta(K))\).

For any one of these subspaces change coordinates by replacing \(X_0\) with \(X_*\) and putting it last. This fixed invertible transformation gives the separated list of (4). Take a fixed nonzero rational equation vanishing on the transformed subspace, with coefficients \(c_j\). In a zero sum of nonzero terms the smallest 2-adic valuation occurs at least twice. By (4), for some pair of nonzero coefficients,
\[
              N/(2K)\le |v_2(c_j)-v_2(c_l)|\le5N .
\]
A fixed pair allows \(O(\log(2K))\) dyadic N, independent of the sizes of its coefficients. There are at most \(K^2\) pairs. Multiplying by the bound on the number of subspaces proves (1). This controls the **number** of exceptional scales, without locating the last exceptional scale.

## 5. Stronger charge using only the actual gaps

We can use the same exceptional-scale bound and improve (2). For each internal gap put
\[
     F_i=\max_{b_i\le s\le a_{i+1}}
           \{\gamma Q(s,a_{i+1})-(a_{i+1}-s)\}\ge0 .
\]
Then outside a set of at most \(\exp(O_\delta(K))\) dyadic scales,
\[
 \boxed{\displaystyle
    G\le \log(y_a+1)+\sum_i F_i+\delta N
     \le \log(x+1)+(\gamma-1)\,\#\{\text{odd ticks outside the intervals}\}
                 +\delta N .}                                      \tag{6}
\]
The second inequality holds because \(F_i\le(\gamma-1)h_i\), and on an even tick \(y+1\) does not increase. Also \(F_i\) is at most the logarithm of the actual height at the end of the gap divided by the minimum height within it, including both endpoints. If all covered intervals consist of ones, the first bound (2) thus improves by replacing N **in the term \((\gamma-1)N\)** by the actual number of ones in the entire word.

To verify the first inequality it suffices to discard additionally \(N<(1000K/\delta)^2\), which uses \(O_\delta(1+\log K)\) dyadic scales. In the table replace \(\log(x+1)+(\gamma-1)a\) with \(\log(y_a+1)\). In an internal row replace \(\gamma g_i\) with \(g_i+F_i+\log(N+1)\). Indeed \(3^{h_i}\le 2^{g_i+F_i}\), and each summand of the affine numerator \(C_i\) is at most \(2^{g_i+F_i}\) by taking the suffix following its odd tick. There are at most N summands. The new total upper bound is
\[
       \log(y_a+1)-G+\sum_i F_i+d(A+\log(N+1)).
\]
The overhead is below \(\delta N/2\), using \(\log(N+1)\le2\sqrt N\). The normalized lists still have bounded total variation because \(\sum F_i\le N\). Thus the identical scale argument applies. The sharper use of counts outside the intervals was suggested during independent review of §§1–4.

## Lean evidence

[PeriodScales.lean](PeriodScales.lean) proves the bound per fixed equation. With H a positive integer and \(2^H>10K\), each equation supported on d indices allows at most \(d^2 H\) distinct dyadic exponents under the stated valuation bounds. The proof selects a tied minimum valuation and records the exponent modulo H. All input scales with a given ordered pair and residue coincide. The file takes the cleared equation with its power-of-two factors and the separation as inputs. The quantitative Subspace Theorem, periodic rational comparison, and their application above remain written mathematics.

## Scope

The arithmetic proof is uniform in all choices allowed at one scale. It applies even to families of unrelated paths selected at the different lengths. It still permits an orbit whose parity has a positive excess of odd departures, or one whose growth is slow and irregular. It does not exclude a cycle or an escape.

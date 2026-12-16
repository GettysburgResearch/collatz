# Simultaneous real, binary and prime restrictions in one character estimate

**PROPOSED.** We use the upper-half character method of [gaylord, Chadwick and Claude, rStation 336, §§1–3](https://rstation.ai/problems/collatz/papers/336). Their Corollary 4 already gives exponential Dirichlet cancellation for the tilt studied here. The point of this variant is to keep **nonseparable restrictions across the split**, with no cost depending on the moduli, real thresholds or depths of the binary cylinders. The proof uses [Pressure](PRESSURE.md), finite Fourier interpolation and a rectangular decomposition. There is an important absolute-versus-conditional limitation in §5.

## 1. Statement

Use q odd departures in forward order, with arbitrary positive halving counts $w=(a_1,\ldots,a_q)$. Each affine step is $x\mapsto(3x+1)/2^{a_i}$. Write
$$
 n_w=\sum a_i,\qquad F_w(y)=\frac{3^q y+B_w}{2^{n_w}}
       =g_w(y+R_w),\qquad X_w=F_w(0),\qquad P(w)=3^q4^{-n_w}.
$$
The probability weights are independent geometric gaps. The law of $X_w\bmod 3^q$ is $\sigma_2$ at depth q. For any primitive Dirichlet character $\chi$ modulo $3^q$, $k\in\mathbb Z$, and $e(t)=\exp(2\pi i t)$, consider
$$
  \sum_{w} P(w) W(w)\,\chi(X_w)\,e\big(k[X_w]_{3^q}/3^q\big),       \tag{1}
$$
where $[\,]_{3^q}$ denotes reduction of a dyadic rational. Split $w=vu$ after $\ell=\lfloor q/2\rfloor$ gaps and let $m=q-\ell$. Take $q\ge2$.

Fix $1<p<2$. For any fixed number d of inequalities of the form
$$
                         f_i(v)\le f'_i(u)
$$
in arbitrary total orders, let W be their simultaneous indicator times an arbitrary pair of complex weights $W_v(v)W_u(u)$ of absolute value at most one. Strict inequalities are equally allowed. Then the modulus of (1) is at most
$$
   C_{p,d}\exp(-\gamma_p q),\qquad
   \gamma_p=\frac{2\log(4^p-1)-(3p-1)\log 3}{2p}.                 \tag{2}
$$
For instance $p=5/4$ gives $\gamma_p>0.02219$. The estimate is uniform in all the functions and orders. Any finite collection of simultaneous equality tests can be coded as just two comparisons of tuples. A bounded number of intervals with endpoints depending on the opposite half is allowed by taking differences or intersections.

## 2. Where the rank comes from

Put $L=3^\ell$. As $2m\ge q$, multiplication in $1+3^m\mathbb Z$ modulo $3^q$ is addition on its last $\ell$ digits. Primitivity gives a unit c modulo L with
$\chi(1+3^m t)=e(ct/L)$ for integral t, also for dyadic residues. Since
$$
              X_w=X_u+3^m2^{-n_u}X_v,
$$
the entire phase in (1) is a unit factor depending only on u times
$$
 e(s(u)t(v)/L),\qquad
 s(u)=c/B_u+k2^{-n_u}\pmod L,\qquad t(v)=X_v\bmod L.              \tag{3}
$$
The factor before this Fourier matrix can be included in $W_u$. The matrix on the two residue labels is the finite Fourier transform. Each half of the clock feeds a different label.

Write $\alpha_s,\beta_t$ for the probability masses of the two labels. We have
$$
             \|\alpha\|_p^p,\ \|\beta\|_p^p
                      \ll_p \left(\frac{3^p}{4^p-1}\right)^\ell. \tag{4}
$$
For $\beta$ this is [Pressure (1)](PRESSURE.md). For $\alpha$, fix the label and $n_u$. Since c is a unit the label fixes $B_u\bmod L$. In a group $A\le 1+R_u<2A$ this allows at most $7A$ intercepts as $3^m\le3L$. Each intercept at that fixed length determines the entire word. Equal-length weights coincide and successive available lengths lower them at least fourfold. The decreasing-block estimate of Pressure §1 applies verbatim with $7A$ positions per block. Under normalized p-th powers of the words, the real correction has uniformly bounded p-th moment as proved there. Summing the group norms gives (4). This works even when the additive coefficient k varies with q.

## 3. Ordered restrictions do not cost a scale factor

Give the u and v spaces the finite measures
$$
 a(u)=P(u)\alpha_{s(u)}^{p-1},\qquad b(v)=P(v)\beta_{t(v)}^{p-1}.
$$
For any rectangle $U\times V$ the sum over it is bounded by
$$
                  L^{1-1/p} a(U)^{1/p} b(V)^{1/p}.              \tag{5}
$$
Indeed aggregate the restricted weighted rows by s. Each aggregated value has magnitude at most its label mass, so the sum of their p-th powers is at most $a(U)$. The column estimate is identical. Apply Hölder and the finite Hausdorff–Young inequality for the unnormalized Fourier matrix, whose $\ell^p\to\ell^{p/(p-1)}$ norm is at most $L^{1-1/p}$ by interpolation of the triangle inequality and Parseval.

We prove that inserting one comparison in any rectangle with a bound of the form (5) costs a constant depending only on p. Work first with finite sets. Cut U at a weighted median of $f'(u)$ for measure a, leaving two strict sides of at most half the mass and a middle level. Partition V into the same three parts by $f(v)$. Of the nine rectangles, every one except the two matching strict-side rectangles either survives entirely or is deleted. This includes the middle square, determined by strictness. Keep whole rectangles and recurse on those two.

At generation j the active U pieces and the active V pieces are each pairwise disjoint, and each U piece has mass at most $2^{-j}a(U)$. Thus the sum of $a(U_i)^{1/p}b(V_i)^{1/p}$ over active pairs is at most
$$
        2^{-j(2/p-1)}a(U)^{1/p} b(V)^{1/p}.
$$
To see this, remove the largest possible $a(U_i)^{2/p-1}$ factor and apply Hölder to $a(U_i)^{1-1/p}b(V_i)^{1/p}$. The bounded number of whole subrectangles per active pair costs only a constant, and the series converges because $p<2$. Null pieces can be discarded. This proves the same rectangle bound up to a constant with one test in place. Repeat the argument d times, each time applying the preceding rectangle bound to a sum already carrying all earlier tests. Infinite supports follow by absolute convergence using the original label masses. Finally (4) in (5) gives (2), with the bounded rounding cost absorbed.

## 4. Arithmetic specializations

The following tests may all be used **simultaneously**, with the indicated limits on the number of comparisons. Write $Z=F_w(y)$ for a fixed odd positive launch y.

* **Real growth and clock.** Arbitrary intervals for $n_w=n_v+n_u$ are two comparisons. The same holds for $R_w=R_v+R_u/g_v$, since $R_w\le A$ is $g_v(A-R_v)\ge R_u$. An interval for Z is an interval for $F_v(y)$ whose endpoints depend on u. Even a collection of real intervals for the intermediate odd states uses just one interval on the second half, by taking the intersection of their increasing affine pullbacks. The earlier tests depend on v alone.
* **Binary observations.** A specified initial string of shortcut parities represented by the clock is a congruence on the launch. More specifically, for the given y require v to be its exact first $\ell$ odd steps, a condition on v alone. Put $Y=F_v(y)$. The rest of the trajectory is legal with terminal odd value in a prescribed odd class $r\bmod 2^b$, $b\ge1$, exactly when
$$
                Y\equiv 3^{-m}(2^{n_u}r-B_u)\pmod{2^{n_u+b}} .
$$
  Integrality at the end forces all intermediate odd departures and exact division counts by going backwards. All strings of b future shortcut parities from this odd endpoint correspond to such classes. Order the positive Y by reading their binary digits from least significant first, padded by zeros. Each prescribed low-bit cylinder is an interval in this order, even with a different length for each u. Thus the whole binary condition takes two comparisons. In particular $b=1$ just asks for legality of the given clock.
* **Auxiliary primes and ternary congruences.** For any odd modulus M, even if divisible by three, the test $Z\equiv r\bmod M$ reads $3^m Y\equiv 2^{n_u}r-B_u\bmod M$. For prescribed odd moduli and residues at any collection of intermediate odd dates in u, use the corresponding prefix formulas and compare the entire tuple at once. This includes divisibility requirements at arbitrary auxiliary prime powers and an arbitrary fixed CRT class. The moduli and targeted dates are fixed before summation. This does not allow free selection of each test after seeing the full word.
* **Real logarithmic phase.** Multiplication by $\exp(i\tau\log Z)$ costs at most a factor $O_p(1+|\tau|)$ beyond the indicated comparison constants, independent of the real height range. In fact $Z=g_u(Y+R_u)$. Split into $Y\ge R_u$ and its complement. On each part the phase of the larger summand and $g_u$ separates into single-leg factors. The remaining phase is $(1+t)^{i\tau}$ with t the smaller-to-larger ratio in $[0,1]$. Its total variation is at most $|\tau|\log2$, and each threshold in t is a comparison. Integrate the threshold bounds. Taking $\tau=2\pi k'/\log2$ or $2\pi k'/\log3$ gives the two logarithmic angular tests. This also works without the binary and congruence tests for any fixed real $y>0$.

The rotation, real correction and clock tests retain many histories if used without a fixed ordinary launch constraint. For example a fixed compact central clock window with positive limiting probability incurs no loss from normalization beyond a constant. The result does not make a general independence claim.

## 5. The absolute error is too large for one ordinary launch

With the entire binary legality test for fixed y, there is **exactly one** word of depth q. Its weight is $3^q4^{-n_w}\le(3/4)^q$. This is exponentially smaller than the absolute upper bound at $p=5/4$. The projection therefore imposes no new prohibition on that single path. In particular one must not divide the estimate by the probability of the selected path and claim decay.

More generally, fixing both legs to one word each in (5) exposes the cost of using only the matrix norm. Even if the label distributions were recomputed solely on that singleton, the right side would still be its weight times $L^{1-1/p}$. The exponent cannot be pushed through this barrier just by refining the list of tests. A contradiction would need a lower bound linking a single surviving launch to much more weight, or a cancellation estimate specifically at the signed positive representative. Neither follows from (2).

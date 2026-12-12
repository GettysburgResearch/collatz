# Arbitrary multiplicative groups along an ordinary path

**Proposed written theorem.** The multiplicative groups, their generators and their cosets can all be chosen **after** seeing the path. No bound on their heights is needed. There is no comparison between the sizes of the observed integers and the number of observations. The number of summands can grow.

This strengthens the arithmetic sparsity assertion of [Sparse states](SPARSE_STATES.md) by a different method. That argument removes a literal sublist and retains an integer trajectory. Here one deletes a coordinate using a rational linear equation. The remaining rational trajectory can disobey the parity rule. Keeping the entire word of forcing bits fixed resolves this problem.

## 1. The bound

Take a binary word \(e_0,\ldots,e_{N-1}\) of length \(N\ge2\) and **any** rational sequence satisfying
\[
                  2X_{i+1}=3^{e_i}X_i+e_i.                          \tag{1}
\]
This includes any positive or signed shortcut trajectory, with \(e_i=X_i\bmod2\). In the general statement the bits are prescribed, including when \(X_i\) is a noninteger.

Given \(k\ge1,\ r\ge0\) integers and \(0<\theta<1\), put
\[
         R=r+2,\qquad a=\theta/(16kR),\qquad b=a^k,\qquad
                  L=N^{b/3},\qquad \epsilon=\theta b/4.
\]
Let E be the set of dates \(0\le i<N\) **outside** every interval of m consecutive bits with
\[
                            m\ge L,\qquad p\le m^\theta              \tag{2}
\]
for some period \(p\ge1\). As usual a period need not divide m.

Choose any M cosets \(c_l\Gamma_l\subset\mathbb Q^*\) of multiplicative groups of rank at most r. All ranks here are torsion-free ranks. Let A be their union and \(A_{\le k}\) the set of sums of at most k elements of A, including the empty sum. Then
\[
 \boxed{\displaystyle
       \#\{i\in E:X_i\in A_{\le k}\}
               \le C(k,r)(1+M)^k N^{1-\epsilon}.}                  \tag{3}
\]
The following large but explicit constants suffice:
\[
\begin{split}
 F &=4(k+1)\exp((4(k+1))^{3(k+1)}),\\
 J &=\left\lceil\exp((5(k+1))^{3(k+1)}(k(R+1)+2))\right\rceil,\\
 C(k,r)&=100(k+1)(2J)^k(20F)^{k(R+1)} .
\end{split}                                                        \tag{4}
\]
All logarithms except in the discussion of varying parameters are binary. The exponential in (4) is natural. The powers of two and three used in normalizing the trajectory account for the enlargement to R.

For example a coset can be
\[
       \{c\,u_1^{n_1}\cdots u_r^{n_r}: n_j\in\mathbb Z\}.
\]
All parameters can be rational, arbitrarily large or small, and different for each coset. With \(u_1=2,u_2=3\) we can include any M templates scaled by arbitrary powers of these two numbers. With the same allowance we may choose a different prime or pair of primes per template. Negative exponents, signed terms and cancellation are allowed.

## 2. Consequences for actual positive orbits

Put \(\gamma=\log_2 3\). There are absolute \(B\ge1,c>0\) with
\[
             |q\gamma-p|\ge c p^{-B}\qquad(0\le q\le p,\ p\ge1).
\]
This is the finite-type input in [Rotation §1](../rotation/ROTATION.md), from Baker and Wüstholz. Fix \(0<\theta<1/(2(B+1))\). If (2) holds, the initial \(\lfloor m/p\rfloor\) complete copies have clock discrepancy
\[
           \left|\gamma\,\#\{\text{ones}\}-\#\{\text{bits}\}\right|
                         \gg m p^{-B-1}\ge m^{1/2}\ge N^{b/6}.        \tag{5}
\]
In particular E is the full word whenever all interval discrepancies are \(o(N^{b/6})\). This includes any family of simple N-step positive segments with
\[
                \max_{0\le i\le N}\log X_i-\min_{0\le i\le N}\log X_i
                        =o(N^{b/6}),\qquad \log N=o(N^{b/6}).
\]
The logarithmic correction is \(O(\log N)\) since the departing states are distinct. Without simplicity the same conclusion holds if every state is at least N. A positive segment of bounded height ratio with distinct departures is a particularly simple example.

* For fixed k and r the estimate gives a power saving even if \(M\le N^{\epsilon/(2k)}\). In particular, a set of dates of positive relative size on such a segment cannot be covered by sums of k entries from an arbitrary small list of geometric progressions.
* With fixed r one can allow, using natural logs here,
  \[
                 k=\left\lfloor\frac{\log\log N}
                                     {20\log\log\log N}\right\rfloor,
                  \qquad M\le\exp((\log N)^{1/2}).
  \]
  For sufficiently large N at most \(N\exp(-(\log N)^{4/5})\) dates in E are covered. Indeed \(b=(\log N)^{-1/20+o(1)}\), \(\log C(k,r)\le(\log N)^{3/20+o(1)}\), and \(k\log(1+M)\le(\log N)^{1/2+o(1)}\). In particular, for all but that many dates in a bounded-ratio simple segment, the state cannot be a sum of k signed products of arbitrary powers of two and three. The templates in this assertion are common throughout the count. One cannot take the union of the exceptional dates for all possible choices of templates.

The period alternative matters. The all-odd trajectory \(3^i2^{m-i}-1\) for \(0\le i<m\) needs just two terms in the same rank-two group at every date, if the group includes the sign. General escapes need not have nearly balanced odd counts. The result does not establish descent.

## 3. Counting visits to one rational value

For any interval of at most D dates with \(D^{1/2}\ge L\), any one rational value occurs at most \(4D^{1-\theta/2}\) times on dates in E.

Indeed, if the first and last occurrences are separated by \(m>0\), (1) gives
\[
                      (2^m-3^q)X=C
\]
for some integer C, where q counts ones. The reduced denominator of X is odd. All states through this loop have odd denominator. In fact once a denominator is even, (1) increases its two-adic valuation by one at each step in lowest terms. On rationals of odd denominator, exactly one choice of the next bit preserves this property, namely the parity of the numerator. Thus this whole loop follows a deterministic rule. This argument applies inside every node below, even if other parts of its path are not ordinary orbits.

If \(m<D^{1/2}\) there are at most \(D^{1/2}+1\) visits. Otherwise use the shortest positive return p to that first state within the loop. The m letters are periodic with period p by determinism, and successive visits to the state are p apart. For \(p\le m^\theta\), only the very last occurrence could belong to E. For larger p the number of visits is at most \(1+D/D^{\theta/2}\). A single visit needs no argument.

## 4. One elimination on a short interval

Fix a list of d cosets, \(1\le d\le k\), one for each summand, allowing repetitions. On any interval of at most H dates, write \(x=X_0\) after relabeling the interval. Put
\[
 Q_t=\sum_{j<t}e_j,\qquad g_t=2^t3^{-Q_t},\qquad
                 g_tX_t=x+V_t,\qquad
 V_t=\sum_{\substack{j<t\\e_j=1}}2^j3^{-Q_{j+1}} .
\]
Here \(h(V_t)\le2H\) for the binary logarithmic height \(h(u/v)=\log\max(|u|,|v|)\) in lowest terms. Indeed the common numerator is the usual affine carry \(<3^t\). The dates with \(V_t=0\) lie in the initial zero run plus possibly the first one. At most \(L+1\) of these dates belong to E.

On the remaining marked dates, choose one expression \(X_t=\sum_{j=1}^d c_j u_{jt}\) with \(u_{jt}\in\Gamma_j\). Form the vector of nonzero rationals
\[
             w_t=(g_t c_1u_{1t},\ldots,g_t c_d u_{dt},-x),
\]
omitting the last entry when x is zero. Its entries sum to \(V_t\). Its dimension n is d or \(d+1\), and it lies in a multiplicative subgroup of \((\mathbb Q^*)^n\) of rank at most \(d(R+1)+1\), by adjoining 2, 3 and the scalar to each group, and using one more generator for the last entry when needed.

Use the absolute logarithmic vector height of Evertse, Schlickewei and Schmidt, rescaled to binary logs. Over the rationals it is the logarithm of the largest absolute entry after writing the vector with a common minimum positive denominator and adjoining that denominator as another entry. In particular it dominates each coordinate height, and the height of the vector with all entries \(1/V_t\) is \(h(V_t)\).

**Small vectors.** If \(h(w_t)\le FH\), each original term \(c_j u_{jt}\) has height at most \((F+2)H\), by division by \(g_t\). In a fixed coset of rank at most r, the number of rationals of height at most Z is at most \(2(2\lfloor Z\rfloor+1)^r\). Indeed valuation vectors span, on taking differences, a rational subspace of dimension at most r. Choose at most r prime coordinates separating its elements by an invertible minor. Each coordinate is an integer of absolute value at most Z, and the sign accounts for the factor two. Neither small primes nor small generators are needed. Thus all such dates in all intervals with the same cosets and H have their **unscaled** \(X_t\) among at most
\[
                       (20F)^{k(R+1)} H^{kR}                         \tag{6}
\]
different rationals. This list is independent of the starting state of each interval.

**Large vectors.** If \(h(w_t)>FH\), then \(n\ge2\), since a single coordinate would be \(V_t\). Apply [Evertse, Schlickewei and Schmidt, *Linear equations in variables which lie in a multiplicative group*, Theorem 2.1, (2.6), (2.10) and (2.11)](https://arxiv.org/pdf/math/0409604#page=9) to
\[
                       y_t=w_t*(1/V_t,\ldots,1/V_t).
\]
The operation is coordinatewise multiplication and the sum of the new entries is one. The logarithmic height of the second factor is at most \(2H\), less than
\[
                         n^{-1}\exp(-(4n)^{3n}) h(w_t).
\]
This stricter homogeneous inequality implies their condition also in natural logs. The theorem places all \(y_t\), hence all \(w_t\), in at most J proper linear subspaces. Each nonempty class of rational vectors therefore satisfies a fixed nonzero **rational** equation, by taking its rational span. There is no nondegeneracy condition on subsums in Theorem 2.1.

On one class this equation has the form
\[
                  \sum_{j=1}^d a_jg_tc_j u_{jt}=a_* x ,
\]
with at least one \(a_j\ne0\). When \(x=0\) use \(a_*=0\). If \(x\ne0\) the last coordinate alone cannot support an equation. Choose \(a_i\ne0\). Define **throughout the interval**, with no restriction to marked dates,
\[
                     X'_t=X_t-\frac{a_*}{a_i}x/g_t .                \tag{7}
\]
Then \(2X'_{t+1}=3^{e_t}X'_t+e_t\) since \(1/g_t\) solves the homogeneous recurrence. On every date of the class,
\[
                      X'_t=\sum_{j\ne i}(1-a_j/a_i)c_j u_{jt}.       \tag{8}
\]
Discard zero coefficients. These are at most \(d-1\) fixed new cosets of groups of the same rank bounds. No control on the sizes of their coefficients is needed. In particular the theorem applies recursively to the new **rational** states and the **original** bits.

## 5. Counting and the losses in (4)

It suffices to treat any fixed list of at most k cosets. There are at most \((1+M)^k\) lists to consider, by allowing unused positions. Set \(D_i=\lceil N^{a^i}\rceil\). At generation i consider a node with at most \(D_i\) dates, a forced rational trajectory as in (1) on those dates, and a fixed list of at most \(k-i\) cosets. Each mark belongs to E and has one selected summand from each listed coset. Unused slots are chosen only at the root. At a child we delete exactly the slots whose coefficients in (8) vanish identically on its class. Start with the given trajectory and all qualifying dates. The set E always refers to the **original** word.

If the list is empty use §3 for the value zero, paying at most \(4D_i^{1-\theta/2}\) for all marks. This applies in particular at generation k. Otherwise, split the node into intervals of at most \(H=D_{i+1}\) dates, all but the last of length H. Use §4 on each.

* There are at most \(2D_i/H\) intervals. Dropping the initial zero stretches and first ones costs at most \(2D_i(L+1)/H\) marks.
* Apply (6) once for the **entire parent node**, and §3 at length \(D_i\) to each value counted there. This costs at most
  \[
            4(20F)^{k(R+1)} H^{kR}D_i^{1-\theta/2}
                   \le 4(40F)^{k(R+1)}D_i^{1-7\theta/16}.
  \]
  In using (4), one may keep the smaller constant directly. In fact the per-term count \(2(2\lfloor (F+2)H\rfloor+1)^r\) is at most \(2(12F D_i^a)^r\) since \(H\le2D_i^a\), so the right side with \(20F\) in place of \(40F\) suffices.
* For each large-vector class in each interval pass just those marks to a child given by (7) and (8). Children over one interval may overlap in their date sets but we only need the bound on the number of children. Assign each mark to just one class when there is a choice.

The number of nodes at generation i is at most \((2J)^i N/D_i\) by induction. Since \(D_i\ge N^b\), we have \((L+1)/H\le2N^{-2b/3}\) when H occurs, and \(D_i^{-7\theta/16}\le N^{-7\theta b/16}\). Summing the costs over the \(k+1\) generations gives (3) with (4).

## Limits of the method

The conclusion on E is fully uniform, including for rational starting values far larger than any function of N. To get a bound on **all** dates one still needs to exclude or control the long periodic intervals, as (5) does in a near-critical window. In the general problem the state descriptions themselves can require many summands. Neither a universal sparse representation nor a contradiction for dense representations is known here.

## Lean scope

[ForcedWords.lean](ForcedWords.lean) verifies the two steps that allow the estimate to recur on rational trajectories. Theorem `ForcedWords.period` shows that if the states at 0, p and m agree, with (0<p<m), the first m bits have period p. It assumes just the forced recurrence and the indicated coincidences, without any input about denominators or the parities themselves. Theorem `ForcedWords.eliminate` takes the rational relation after multiplication by (1/g_t) and supplies a trajectory with the same forcing bits and one fewer coordinate on every selected date. The number-theoretic inputs, the height accounting and the multiscale argument are written.

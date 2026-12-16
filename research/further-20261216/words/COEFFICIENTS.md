# Three offsets with arbitrary exponents

**Proposed written theorem.** Assume the same inputs as [Triples](../offsets/TRIPLES.md), including its rational-point form of Vojta's inequality. We use the notation there. All logs are binary. For each fixed positive odd launch X there is a constant \(\delta_X>0\) with the following property. Choose at most three distinct positive dates in I with \(N=\max I\) sufficiently large. For every integer \(k\ge2\) and every list of integer coefficients with \(k\nmid B_N\),
\[
    \boxed{\displaystyle
       \sum_{q\ {\rm prime}:\ k\nmid\sum_{u\in I} B_u v_q(C_u)}
                 \log q\ \ge\ \delta_X N .}                     \tag{1}
\]
The coefficients and modulus can vary arbitrarily with the dates. Thus any three sufficiently late offsets are multiplicatively independent modulo all kth powers simultaneously. A violation of the resulting independence could only occur with a nonzero coefficient on some date, so one uses the last such date as N. This also implies ordinary multiplicative independence. The argument concerns prefix offsets and does not rule out a divergent trajectory.

## 1. Reduction to polynomials

Suppose the left side is \(o(N)\) on a sequence. For an eventually periodic path [Private §2](../offsets/PRIVATE.md) is enough. Hence the odd states are distinct, and we use (2) of Triples for
\[
                   z_u=X+C_u/3^u .
\]
Pass to a subsequence on which the date ratios to N have limits, and discard dates \(o(N)\). Their primes have total log weight \(o(N)\). Divide the remaining coefficients and modulus by their joint gcd and reduce modulo a prime p dividing the new modulus. At least one coefficient survives. The primes witnessing failure of divisibility by p for this new list also witnessed it for the original modulus after discarding the short dates. Remove the zero coefficients modulo p. With N now denoting the largest surviving date, the bound remains \(o(N)\) since all surviving dates are comparable to the previous N.

The case \(p=2\) follows from Triples, and a single date from [Classes](../offsets/CLASSES.md). We may therefore take \(p\ge3\) and either two or three dates, all coefficients nonzero in \(\mathbb F_p\). Use the minimal algebraic locus as in Triples §1. If the last pair \(j,N\) is generic in the plane, (4) there shows that the primes occurring exactly once in \(C_j C_N\) have log weight at least
\[
                  \gamma j+(2-\gamma)N-o(N),\qquad \gamma=\log 3 .
\]
Deleting primes of a possible earlier factor \(C_i\) costs at most \(\gamma i+o(N)\). This contradicts the proposed failure regardless of the coefficients.

If the last pair lies on a curve, use Triples §§3–4. Either the entire list is parametrized on a curve by
\[
                 z_u=P_u(t),\qquad P_u(0)=0,
                \qquad P_u\in\mathbb Q[T],                     \tag{2}
\]
or the last two have this parametrization with \((t,y)\), \(y=z_i\), generic on the product of two lines. Write \(e=0\) in the former case and \(e=1\) in the latter, and J for the parametrized dates. The rational parameter t is integral outside a fixed finite set of places S. Set
\[
                 M_u(T)=1-P_u(T)/X .
\]
Form the squarefree polynomial F by taking once each monic irreducible factor f of the \(M_u\) for which
\[
                    \sum_{u\in J} B_u\operatorname{ord}_f M_u
                           \ne0\quad\text{in }\mathbb F_p .      \tag{3}
\]
There are finitely many choices, even when p varies. Pass to one fixed F and put \(d=\deg F\). Outside a fixed enlargement of S including primes of bad resultants and primes dividing \(6X\), every prime of order exactly one on
\[
                           F(t)(y-X)^e
\]
witnesses the failure of divisibility counted in (1) with modulus p. Indeed distinct irreducible factors of the fixed polynomials cannot have a common prime of evaluation there, and the omitted factors have zero coefficient modulo p. Thus the total truncated count for these contacts is at most \((dH+e\,h(y))/2+o(N)\), where \(H=h(t)\). This follows by bounding the sum with multiplicity by the usual heights, and allowing \(o(N)\) for primes of order one.

Apply (3) of Triples with the boundary at \(0,\infty\) and the zeros of F on the parameter line, and also \(0,\infty,X\) on the y-line when present. The t-zero costs at most \(H-N/b+O(1)\), where \(b=\deg P_N\) and \(H=\gamma N/b+o(N)\). The y-zero costs at most \(h(y)-i+O(1)\). Infinity has no count outside S. As in (7) there, this gives
\[
        \tfrac12(dH+e\,h(y))\le (\gamma-1)(N/b+ei)+o(N).
\]
When \(d\ge1\) this is impossible since \(\gamma/2>\gamma-1\). If \(d=0,e=1\), all parametrized factors contribute zero modulo p away from S, contradicting the one-date case at i.

We have reduced to a single curve with \(e=d=0\). Hence, on this curve, **at every geometric root of the polynomials \(M_u\)**,
\[
             \sum_u B_u\operatorname{ord}_{\alpha}M_u
                        =0\quad\text{in }\mathbb F_p .           \tag{4}
\]
All roots below are counted over the algebraic closure in characteristic zero. We will exclude (4) by order and degree estimates.

## 2. A restriction from two and infinity

Write \(d_u=\deg P_u\) and \(m_u=\operatorname{ord}_0 P_u\), both positive. As in Triples §3, \(v_2(t)\to\infty\). Since \(h(P_u(t))=d_u H+O(1)\) and \(A_u=m_u v_2(t)+O(1)\),
\[
  \frac{bu}N\longrightarrow d_u,\qquad
  \frac{b v_2(t)}N\longrightarrow\theta\in[1,\gamma],\qquad
  \frac{bA_u}N\longrightarrow\theta m_u\ge d_u,                 \tag{5}
\]
after a subsequence. In particular both degrees and orders are nondecreasing with the dates.

For every pair \(u<v\) in the parametrization,
\[
 \boxed{\quad
 (\gamma-1)(d_v-d_u)
       \ge \theta(d_v-m_v)+(\gamma-\theta)m_u .
 \quad}                                                         \tag{6}
\]
Indeed the offset bound in Triples §2 gives
\[
            \log|z_v-z_u|\le A_v-v-(\gamma-1)u .
\]
If \(D=(\gamma-1)d_u+d_v-\theta m_v\le0\), then
\(D\le(\gamma-\theta)(d_v-m_u)\), which rearranges to (6). Otherwise the difference tends exponentially to zero. The nonzero polynomial \(P_v-P_u\) has degree at most \(d_v\) and vanishes at zero to order at least \(m_u\). The real parameters are bounded by this polynomial's small values. On a subsequence they approach a real algebraic root \(\alpha\ne0\), as \(P_u(t)>X\). Its multiplicity s is at most \(d_v-m_u\).

On the parameter line take the reduced divisor at zero, infinity, and all conjugates of \(\alpha\). If the conjugate set has size r, the height of the log canonical divisor is \(r H+O(1)\). The count at zero is at most \(H-v_2(t)+O(1)\), and that of the conjugates is at most \(rH-\log(1/|t-\alpha|)+O(1)\), by dropping the real proximity term. As before, infinity has no count outside S. Thus Vojta gives
\[
            v_2(t)+\log(1/|t-\alpha|)\le H+o(N).
\]
Using \(\log|z_v-z_u|=s\log|t-\alpha|+O(1)\) yields
\(D\le s(\gamma-\theta)\le(d_v-m_u)(\gamma-\theta)\). This proves (6).

The orders are strictly increasing. In fact, if \(m_u=m_v\) then the right side of (6) is at least \(d_v-d_u\). Consequently \(d_v=d_u=m_v=m_u\), and the two polynomials are proportional monomials. This makes \(z_v/z_u\) a constant greater than one. Its order at three is \(u-v\), so the gap is fixed. But then \(z_v/z_u\to1\) by distinctness of the positive states and the finite product of step ratios. This is a contradiction.

Since the right side of (6) is linear in \(\theta\), at least one endpoint \(1,\gamma\) gives a valid inequality. As \(\gamma<8/5\), at least one of
\[
 \begin{array}{ll}
  5m_v\ge2d_v+3d_u+3m_u, &\text{bit }0,\\
  8m_v\ge5d_v+3d_u, &\text{bit }1
 \end{array}                                                    \tag{7}
\]
holds. For bit 0 use \(d_v-m_v\le(\gamma-1)(d_v-d_u-m_u)\), whose parenthesis must be nonnegative. For bit 1 use \(d_v-m_v\le(1-1/\gamma)(d_v-d_u)\).

## 3. Restrictions on the roots

Relabel the three dates by \(0,1,2\) in increasing order in this section and the next. For a pair use labels \(1,2\), add a dummy constant \(M_0=1\), put \(d_0=m_0=0\), and take \(B_0=B_2\ne0\). The transition from 0 to 1 in (7) then holds with bit 1 by (5). In all cases \(m_1<m_2\).

At a root of the union let \((a,b,c)\) denote the orders in \(M_0,M_1,M_2\) respectively, reusing b locally. Put
\[
         R_1=\sum {\bf1}_{b>0},\quad R_2=\sum {\bf1}_{c>0},
               \quad L=\sum {\bf1}_{b\ne c}.
\]
Here and below the sums are over distinct roots of the union. Then
\[
                    m_1\le R_1,\qquad m_2\le R_2,\qquad m_1\le L .       \tag{8}
\]
Indeed the logarithmic derivative of \(M_u\) has a zero of order \(m_u-1\) at zero and is a sum of simple fractions over its distinct roots. Its numerator has degree at most the number of roots minus one. For the third inequality use the logarithmic derivative of \(M_2/M_1\), with simple poles exactly where \(b\ne c\) and order \(m_1-1\) at zero.

Each root triple satisfies \(B_0 a+B_1 b+B_2 c=0\) modulo p. We use the following necessary conditions.

* **I.** If \(B_1+B_2\ne0\), then \(a+b+c\ge3\) or \(a=1,b+c=1\). A single order 1 or 2 is impossible since \(p\ge3\).
* **II.** If \(B_1+B_2=0\) and \(B_0+B_2\ne0\), put \(v=c-b\). For \(a=0\) we have \(|v|\notin\{1,2\}\). For \(a=1\) we have \(v\notin\{0,1\}\). For \(a=2\) we have \(v\ne0\). All follow from \(B_0 a+B_2v=0\).
* **III and IV.** Otherwise \(B_0=B_1=-B_2\), so \(|c-a-b|\notin\{1,2\}\). These cases arise only for three dates. The rational function \(M_2/(M_0 M_1)\) is a pth power over the algebraic closure, since every finite order is a multiple of p. Its value at zero is 1, and it differs from 1 to order exactly \(m_0\), by strict increase of the orders. Choose a pth root with value 1 there. It too differs from 1 to order \(m_0\). Thus either the degree of its reduced numerator or that of its reduced denominator is at least \(m_0\), by subtracting the denominator from the numerator. Counting finite zeros or finite poles gives respectively
\[
                3m_0\le\sum r,\qquad
       r=\begin{cases}(c-a-b)_+ &\text{III},\\
                       (a+b-c)_+ &\text{IV}.
         \end{cases}                                             \tag{9}
\]

## 4. A finite certificate

Choose bits x and y in (7) for the transitions from 0 to 1 and from 1 to 2. Each of the following eight expressions is nonpositive, using (5), (7), (8) and (9).
\[
 \begin{array}{l}
   5d_0-8m_0,\quad 5d_2-8m_2,\quad m_1-R_1,\quad m_2-R_2,\quad m_1-L,\\
   3d_0+(2+3x)d_1+3(1-x)m_0-(5+3x)m_1,\\
   3d_1+(2+3y)d_2+3(1-y)m_1-(5+3y)m_2,\\
   3m_0-\sum r\quad\text{in III or IV, and zero in I or II.}
 \end{array}
\]
For each row of the following table multiply these expressions in order by the listed weights and add. The rows are grouped by case and by the two bits. The resulting sum is at least \(R_2>0\), a contradiction.

| Case | 00 | 01 | 10 | 11 |
| --- | --- | --- | --- | --- |
| I | 0 0 9 10 0 3 2 0 | 0 0 14 16 1 3 2 0 | 0 0 17 10 1 3 2 0 | 0 0 22 16 2 3 2 0 |
| II | 0 0 3 10 1 2 2 0 | 0 0 5 16 10 3 2 0 | 0 0 9 10 1 2 2 0 | 0 0 13 16 11 3 2 0 |
| III | 1 0 4 15 2 3 3 0 | 3 0 0 32 5 1 4 7 | 1 0 42 50 0 9 10 3 | 4 0 4 48 4 1 6 11 |
| IV | 1 0 0 10 0 1 2 2 | 1 0 1 8 4 1 1 2 | 1 0 1 10 1 1 2 3 | 1 0 4 8 4 1 1 3 |

Here are details for verifying the table. The coefficients of \(m_0,m_1,m_2\) in every sum are nonnegative. Substitute \(d_0=\sum a,\ d_1=\sum b,\ d_2=\sum c\). For each root the remaining contribution, with row \((f,g,h,i,j,k,l,m)\), is
\[
 (5f+3k)a+((2+3x)k+3l)b+(5g+(2+3y)l)c
    -h{\bf1}_{b>0}-i{\bf1}_{c>0}-j{\bf1}_{b\ne c}-mr .
\]
In I and II take \(mr=0\). With the three indicators held fixed this contribution is nondecreasing in each of \(a,b,c\), even after the positive-part subtraction. For example in III the slope of the c term before subtraction is at least m. In IV the corresponding slopes for a and b are at least m.

It suffices to check that the contribution is at least \({\bf1}_{c>0}\) on triples from \(\{0,1,2,3,4\}^3\) satisfying the indicated necessary conditions. In fact every admissible triple can be decreased coordinatewise into this box while preserving the indicators and the conditions.

* In I truncate all entries at 3, retaining the larger of b and c at 4 if an inequality would be lost.
* In II cap a at 3, \(\min(b,c)\) at 1 and \(|b-c|\) at 3, keeping the orientation.
* In III and IV, if \(b=c\), set both to their common positivity indicator and cap a at 3. If \(c>b\), set \(b'={\bf1}_{b>0}\). For \(a>0\) use \(a'=1,c'=b'+1\). For \(a=0\) use \(a'=0,c'=b'+3\). If \(b>c\), put \(s=\min(3,b-c)\), \(c'={\bf1}_{c>0}, b'=c'+s,a'=3-s\). Here \(a+b-c\ge3\) ensures \(a'\le a\).

[check_coefficients.py](check_coefficients.py) checks the weights, order coefficients, slopes and all 1,432 bounded root inequalities using only integer arithmetic. This finishes the contradiction to (4), hence also to the failure of (1).

**Lean check.** [Roots.lean](Roots.lean) also proves the impossibility result for all finite lists of roots directly, with unbounded nonnegative integer root orders. It uses the eight constraints and four cases above, checking the per-root inequalities by integer arithmetic and summing them by induction. This avoids any dependence on the reduction to the box. The coefficient reduction and the steps producing these constraints are written arguments. Run with Lean 4.26.0 and Std.

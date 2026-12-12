# A repeated shadow pair is impossible in the fourfold cubic case

**PROPOSED unconditional obstruction.** This note uses the tangency
identities of SHADOWS.md as hypotheses. No height inequality is needed
to prove the obstruction. The last inequalities have a Lean proof.
The argument concerns positive words, while the two rational solutions
attached to a tangency may have either sign.

## 1. Statement

Let \(a_i\ge1\) be integers, \(A_i=\sum_{k<i}a_k\),
\(M_i=3^i/2^{A_i}\), and put \(L_i=1/M_i\).
Write \(F_{ij}(x)=z_{ij}x+w_{ij}\) for composition of the maps
\(x\mapsto (3x+1)/2^{a_k}\) over \([i,j)\), with
\(z_{ij}=M_j/M_i\) and \(w_{ij}=M_j\sum_{i\le k<j}L_k/3\).

The following data cannot exist on a sequence with \(n=j-i\to\infty\).

* The multipliers over \([i,j]\) satisfy
  \(\max M_k/\min M_k\le4+o(1)\).
* Choose \(u\in\{1,2\}\), put \(v=3-u,\ \alpha=u/v\).
  There are positive gaps \(p=o(n),\ q=\alpha p\) with
  \(A_j-A_{j-q}=\alpha(A_{i+p}-A_i)\).
* There are rational numbers x,y of 2-adic valuation zero with
  \(F_{i,i+p}(x)=x,\ F_{j-q,j}(y)=y\).
* The defect \(G=F_{ij}(x)-y\) satisfies
  \[
                     G^3=(-1)^v\frac{27}4(z_{ij}x)^u y^v .         \tag{1}
  \]

In SHADOWS.md these are exactly the properties of a repeated pair
of shadow values at two nested cubic tangencies with a single
internal term, once the clock identities hold. Indeed (1) follows
by cubing the multiple-root equations (4) there. It also applies
when all exponents of the polynomial have been divided by a common
factor to give degree three.

## 2. Means on long intervals

We may multiply every \(L_k\) by the same constant and every
\(M_k\) by its reciprocal. Normalize the minimum L on \([i,j]\)
to one. Thus \(1\le L_k\le4+o(1)\).
On every subinterval whose length tends to infinity we have
\[
                     a-o(1)\le\overline L\le 2a+o(1),
                     \qquad a=1/\log 2,                           \tag{2}
\]
where logs in this note are natural. In fact the fractional parts
of \(\log_2 L_k\) form a translate of an irrational rotation by
\(-\log_2 3\), uniformly distributed on any such interval, uniformly
in the translate. For fractional part r, the possible values are
\(2^r\) or \(2^{1+r}\), apart from a vanishing fraction with r
in an interval of length \(o(1)\) at zero. Integrating gives (2).

Pass to a subsequence fixing u. Write
\(R=M_{i+p}/M_i\), so \(M_j/M_{j-q}=R^\alpha\), and put
\(X=x/M_i,\ Y=y/M_j\). The two short returns give
\[
       X=-\frac{p R}{3(R-1)}\,\overline L_{[i,i+p)},\qquad
       Y=-\frac q{3(R^\alpha-1)}\,\overline L_{[j-q,j)} .           \tag{3}
\]
We have \(R\ne1\) by unique factorization. In particular X,Y have
the same sign. Set \(C=(27/4)^{1/3}\). By (1),
\[
 \frac13\sum_{k=i}^{j-1}L_k=Y-X+g,\qquad
 g=G/M_j,\qquad g^3=(-1)^v(27/4)X^uY^v.                           \tag{4}
\]
One of \(|X|,|Y|\) is at least a constant times n. By (3), \(R\to1\),
since p and q are \(o(n)\). Thus \(p,q\to\infty\), again by unique
factorization. Put \(h=(\log R)/p\), and pass to limits
\[
        3|h||X|/a\to X_0,\qquad 3|h||Y|/a\to Y_0 .
\]
By (2) and (3) these both belong to \([1,2]\).

If \(u=2\), X,Y must be negative for large n. Otherwise (4),
multiplied by \(3|h|/a\), has limiting right side
\(Y_0-X_0-CX_0^{2/3}Y_0^{1/3}\le1-C<0\).
If \(u=1\), X,Y must be positive, by the same argument with limiting
right side \(X_0-Y_0-CX_0^{1/3}Y_0^{2/3}\) in the excluded case.
Consequently \(h>0\) for \(u=2\) and \(h<0\) for \(u=1\).

## 3. The prescribed word repeats at its left end

Let \(A=A_j-A_i\). By (1),
\[
              \operatorname{ord}_2(G)=-(u A+2)/3=:-b.
\]
Thus b is a positive integer and \(F_{ij}(x)=G+y\) also has
valuation \(-b\). For any cut \(k<j\) with \(A_j-A_k>b\),
the value \(F_{ik}(x)\) is a 2-adic unit. Indeed its expression
backwards from the terminal is
\[
      (2^{A_j-A_k}F_{ij}(x)-C_{k,j})/3^{j-k},
\]
and \(C_{k,j}\) is odd. Since every clock difference differs
from \((\log_2 3)\) times its length by \(O(1)\), this proves
the unit assertion throughout a prefix of length
\(m=vn/3+O(1)\).

On 2-adic units the digit of a transition to another 2-adic unit
is forced, namely \(\operatorname{ord}_2(3x+1)\). The equality
\(F_{i,i+p}(x)=x\), with \(p=o(n)\), now forces the actual word
on this entire prefix to repeat the first p letters. Consequently
each complete p-block of L values is the first block multiplied
by \(R^{-l}\), where l counts preceding blocks.

By bounded discrepancy \(hm\) is bounded. Take a limit
\(t=\lim\exp(|h|m)\ge1\). The mean on the last complete p-block
in this prefix, divided by a, tends to \(X_0/t\) if \(u=2\)
and to \(X_0 t\) if \(u=1\). This follows from (3) and
\(|h|p\to0\). Hence (2) gives
\[
         u=2:\quad X_0\ge t,\qquad
         u=1:\quad X_0 t\le2,\qquad 1\le t\le2
\]
in the respective cases. Summing the geometric series on the
prefix also gives
\[
    \lim\frac{|h|}{a}\sum_{k=i}^{i+m-1}L_k
     =\begin{cases}X_0(1-1/t)&u=2,\\ X_0(t-1)&u=1.\end{cases}
\]
The incomplete block contributes \(O(|h|p)=o(1)\).
On the remainder of length \(\alpha m+O(1)\), (2) bounds
the corresponding upper limit by \(2\alpha\log t\).

## 4. Strict inequalities

Subtract the prefix from (4), after multiplying by \(3|h|/a\).
For \(u=1\) this yields
\[
             \log t\ge Y_0-X_0t+C X_0^{1/3}Y_0^{2/3}
                            \ge C-1 > \log 2 .
\]
For \(u=2\) it yields
\[
             4\log t\ge X_0/t-Y_0+C X_0^{2/3}Y_0^{1/3}
                            \ge 1-Y_0+C t^{2/3}Y_0^{1/3}.         \tag{5}
\]
Here the strict reverse holds on \(1\le t,Y_0\le2\).
Indeed \(4\log t<2t-1.224\) by the tangent line at 2 and
\(\log 2<0.694\). Writing \(y=Y_0\), we have
\[
             (2t+y-2.224)^3 < (27/4)t^2y .
\]
If \(t\le y\) the base on the left is at most \(1.888t\).
If \(y\le t\) it is at most \(0.944(t+y)\), and
\[
       8t^2y-(t+y)^3=(t-y)(y^2+4yt-t^2)\ge0
\]
since \(t\le2y\). Both decimal bounds give strict cubic inequalities
by rational arithmetic. This contradicts (5) and finishes the proof.

Run
~~~sh
lean -DwarningAsError=true CubicBand.lean
~~~
with Lean 4.36.0. The file checks both terminal contradictions in
real variables. The recurrence and limiting arguments are written.

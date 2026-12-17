# How often can the affine offset return to one power class?

**PROPOSED, using rational abc.** This tests every sufficiently long prefix from one positive odd integer, including any prefix of an escape or a repeated cycle. There is no bound on the entries of the valuation word. In particular the test does not assume a recurrent pattern, a polynomial upper bound on the orbit or a bounded spread.

Use binary logarithms throughout. Put
\[
 2^{a_j} x_{j+1}=3x_j+1,\quad A_j=\sum_{i<j}a_i,\quad
 C_j=\sum_{i<j}2^{A_i}3^{j-i-1},\quad X=x_0.
\]
The states are positive odd integers and \(a_j\ge1\). Thus
\(2^{A_j}x_j=3^jX+C_j\). For \(k\ge2\) let \(D_k(n)\) be the unique positive representative of the class of \(n\) modulo rational kth powers with each prime exponent between zero and \(k-1\).

## Statement

Let \(K\ge1\) be any valid abc constant at exponent \(1+10^{-4}\). Consider all dates with
\[
                A_j\ge 10^4\log(6K(X+1)).                         \tag{1}
\]
On those dates the following bounds hold simultaneously.

* For each integer \(k\ge3\), **the classes \(D_k(C_j)\) are pairwise distinct**.
* Each square class occurs **at most twice**. If it occurs at \(j<l\), then \(l-j\) is even, \(A_j<0.586 A_l\), and \(\log x_l>0.386 A_l\). Consequently the square classes are distinct on the entire part with \(x_j\le 2^{0.386 A_j}\).
* In all cases \(\log D_2(C_j)\ge0.414 A_j\). A single coefficient with a smaller squarefree part precludes the proposed small launch in (1).

The result can be restarted at any odd date using the new launch in (1). For instance, any fixed positive orbit with \(\limsup (\log x_j)/j<0.44\) has pairwise distinct late square classes. On any finite cycle, traversed as often as needed, this applies too. The offsets change each lap even though the states repeat. Thus a successful application to rule out a cycle would need an additional reason for a collision.

The only external input is the [classical statement of abc](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/AbcConjecture.lean), listed in [Sutherland's verification of the further theorems](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html). To use a specified \(K\), [AbcInequalityRationals](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/AbcInequalityRationals.lean) gives \(K=2^{2^{2^{120078}}}\) at \(n=9999\). This is an asymptotic application. Such a cutoff is far beyond either numerical verification or any practical search. The arithmetic deduction below is separate from the external Lean checks.

## 1. Recovering the clock from the radical

Write \(g=1.585>\log 3\), \(s=A_j\), \(c=\log C_j\). The first and last terms show \(\gcd(C_j,6)=1\) for \(j\ge1\). Since \(A_i\le s-(j-i)\),
\[
  0<C_j\le 2^{s-j}(3^j-2^j)< 3^s,\qquad
  x_j+1\le (3/2)^j(X+1).
\]
Let \(G=\gcd(3^jX,C_j)\). Then \(G\mid X\) and \(G\mid x_j\). Apply abc after dividing all three terms by \(G\). With \(\epsilon=10^{-4}\) this gives
\[
 s+\log(x_j/G)\le\log K+
 (1+\epsilon)\big(\log(6X)+\log(x_j/G)+\log\operatorname{rad}(C_j)\big).
\]
The bound follows since every prime in the primitive triple divides \(6X(x_j/G)C_j\). We obtain
\[
            \log\operatorname{rad}(C_j)\ge 0.9995s .            \tag{2}
\]
Indeed the loss from \(s\) is at most \(\log(6KX)+\epsilon(\log(6X)+\log x_j+c)\), which is less than \(0.0005s\) by (1).

Write \(C_j=D u^k\), \(d=\log D\), for \(D=D_k(C_j)\). Then
\[
 0.9995s\le d+\log u = ((k-1)d+c)/k,
 \qquad
 d\ge\frac{0.9995k-g}{k-1}s .                                   \tag{3}
\]
For squares this gives \(d\ge0.414s\), and for all higher powers \(d\ge0.706s\).

## 2. Why cubes and higher powers cannot repeat

Suppose \(C_l=D v^k\), \(l>j\), \(t=A_l\), and \(k\ge3\). By affine composition,
\[
          C_l=3^{l-j}C_j+2^s C_{j,l},
 \quad C_{j,l}=\sum_{j\le i<l}2^{A_i-A_j}3^{l-1-i}.
\]
Cancel \(D\gcd(u,v)^k\). This divides \(C_{j,l}\), since it is odd. We have a primitive positive equation
\[
       3^{l-j}u_0^k+2^s B=v_0^k,\quad
       u_0=u/\gcd(u,v),\quad v_0=v/\gcd(u,v).
\]
In fact the outside terms are coprime since \(3\nmid v\). As \(B<v_0^k/2^s\), a second abc application gives
\[
 s\le\log u+\log v+0.001t
     \le \frac{g(s+t)-2d}{3}+0.001t .                             \tag{4}
\]
For the first inequality, bound the radical by \(6u_0v_0B\) and the extra loss by \(\log(6K)+\epsilon\log(6u_0v_0 B)\). Use \(\log B\le gt\), \(\log u,\log v\le gt/3\), and (1). For the second, use \(k\ge3\) and nonnegativity of the numerator. Yet \(d\ge0.706t\) and \(gs\ge d\), whereas (4) forces \(1.415s\le0.176t\). This is impossible.

## 3. The square case uses the sign at two

Now \(C_j=D u^2\), \(C_l=D v^2\). The congruence
\(v^2\equiv3^{l-j}u^2\pmod {2^s}\) forces \(l-j\) even by reduction modulo four. Put \(w=3^{(l-j)/2}u\). We have \(0<w<v\) and \(2^s\mid(v-w)(v+w)\). Exactly one of those even factors has valuation one since the two odd inputs differ by either zero or two modulo four. Hence \(2^{s-1}\le v+w<2v\), and
\[
                     2s+d<\log C_l+4\le gt+4.                   \tag{5}
\]
In particular \(s<0.586t\) by (3) and \(t\ge10^4\).

If there were three occurrences with clocks \(s<t<r\), all would have the same \(d\). Since \(d\le gs\), applying (5) twice gives
\[
   gr> (1+2/g+4/g^2)d-4-8/g,\qquad d\ge0.414r .
\]
This is impossible for \(r\ge10^4\), because \(0.414(1+2/g+4/g^2)>1.595\). This strict inequality uses the actual size of the multiplier 3.

Finally put \(b=1+2/g\). Combining (5), \(s\ge d/g\) and \(C_l<2^t x_l\) gives \(bd<t+\log x_l+4\). By (2),
\[
                 1.999t\le d+\log C_l<d+t+\log x_l.
\]
It follows that
\[
       (b+1)\log x_l>(0.999 b-1)t-4,
       \qquad \log x_l>0.386t.
\]
Since \(t+\log x_l> l\log 3\) and \(\log 3>1.584\), this implies \(\log x_l>0.44l\) as well.

## 4. A bounded observation using no abc assumption

The proof through (5) for squares used abc only for the individual inequalities (2). Thus an observed triple of same-class offsets with clocks at least \(10^4\) and satisfying (2) is excluded by elementary arithmetic alone. For a pair, (5) holds at any first clock \(s\ge2\). The small example \(X=1\), with \(a_i=2\), has offsets \(C_j=4^j-3^j\). They grow even though the odd state is fixed. A test on the state itself cannot be substituted for a test on the offset.

One way to pursue descent from here is to compare the *same* prefix offset with different endpoints of the inverse tree. A freely chosen extension of its word changes the tested positive launch unless the original congruence continues to hold. No forcing of the required repeated classes on a fixed escaping launch is proved here.

## Checkable final inequalities

[Bounds.lean](Bounds.lean) checks the four final linear arithmetic implications using Lean 4.26.0 and Std. Use the integer floor of \(1000d\) and the ceiling of \(1000\log x_l\), allowing one extra unit in the radical inequality. Run `lean -DwarningAsError=true Bounds.lean` here. The Lean file assumes the displayed bounds. It does not verify the application of abc or the factorization argument.

## Lean verification of the deduction

[Conclusion.lean](Conclusion.lean) proves `PrefixPower.eventual` from the rational abc proposition and the odd path equations. It gives one cutoff date per path for all exponents at once. [Clock](Clock.lean) reduces the nonprimitive equations and proves the logarithmic inequality. [Orbit](Orbit.lean) supplies the identities and bounds. [Power](Power.lean) proves (2) and the exclusion for all higher powers. [Squares](Squares.lean) proves the factorization argument, the two quantitative bounds in terms of the clock, and exclusion of triples. The common-class hypotheses are written as simultaneous factorizations with one positive integer D. They require no separate proof that D is power-free. The identification with classes by unique prime factorization, the comparison of (1) with `Late`, and the stated corollary in terms of the date are written arguments.

For a local build use Lean 4.26.0 with mathlib at `2df2f0150c275ad53cb3c90f7c98ec15a56a1a67`. From a matching mathlib checkout run `lake env sh /absolute/path/to/offsets/check.sh`. The script builds into an empty temporary directory. The axiom report for `eventual` lists only propositional extensionality, classical choice and quotient soundness. The abc input is a hypothesis of the theorem. The build does not import the external proof.

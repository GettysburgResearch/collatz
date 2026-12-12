# A smooth source with exact flux on each rational lattice

**PROPOSED written results, conditional only on (S) in
[DENOMINATORS §1](DENOMINATORS.md).** Use
\(Y_q=\{m/q:m\ge1\}\) for positive q coprime to six, allowing
unreduced fractions. Here we use **all** numerators. Set
\(T(x)=x/2\) at even m and \(T(x)=(3x+1)/2\) at odd m.
Write \(\nu=\log2-(\log3)/2\).

On the product of the real and ternary coordinates use
\[
       P u(v,z)=u(2v,2z)+
          1_{z\equiv2\bmod3}\ u((2v-1)/3,(2z-1)/3).
\]
The second term is zero without evaluating u when illegal.
A function supported at positive v is extended by zero to the left.
At a point of \(Y_q\) we abbreviate \(u(x,x)\) by \(u(x)\).
Then \(Pu(y)=\sum_{x\in Y_q:Tx=y}u(x)\).

We construct a nonnegative function M, zero on \(v\le1000\),
such that
\[
\begin{split}
             r&=PM-M\ge0,\qquad M(v,z)\ll v^{-1/200}
                                            &&(v\ge1000),\\
         r(v,z)&\gg\frac{1_{z\ {\rm unit}}}{v(1+\log v)^2}
                                            &&(v\ge1000),\\
 \int r(v,z)\,dv\,dz&=\nu,\qquad
                    \sum_{x\in Y_q} r(x)=q\nu &&\text{for every q}.
\end{split}                                                       \tag{1}
\]
Here dz is additive Haar probability. On every compact v interval
both r and M use only finitely many trits of z, and are continuously
differentiable in v. One can use a smooth kernel flat at zero in
the construction to get derivatives of all orders.

An application is an exact source for **first entrance** below
1000, including the missing probability at infinite time. On
integers its missing probability vanishes exactly when every
positive start reaches 1. See §5 for this point and the reason
(1) alone does not decide it.

## 1. Surviving above a variable score

Use the bit words of DENOMINATORS. Recall that the leftmost bit
is outermost and
\[
 F_w(v)=\beta_w+A_wv,\quad t=|w|,\quad d=\#1(w),\quad
 A_w=3^d2^{-t},\quad D_w=22t-35d.
\]
Legality requires \(z_w=(z-\beta_w)/A_w\in\mathbb Z_3\).
Put \(\mathcal N\) equal to the words with final D a weak minimum,
including the empty word.

For a real s put \(H_{s,j}=0\) when \(s\le0\).
Otherwise sum \(A_w\) over words legal at z stopped at their
j-th one, for which \(s+D>0\) at every prefix. At grade zero use
only the empty word. We claim uniform convergence in z for every
s to a continuous function \(H_s\), given for \(s>0\) by
\[
 H_s(z)=\sum_{\substack{w\in\mathcal N,\ D_w>-s\\
                          w\ {\rm legal\ at}\ z}}
                            A_w\Lambda(z_w).                       \tag{2}
\]
In particular \(H_s\ge c_0\) at units for every \(s>0\).
All these functions vanish at nonunits in the limit, since a
prefix through the first one forces a unit. They increase weakly
with s. Moreover
\[
  \sup_z H_s(z)\ll (1+s)^C e^{\kappa s},\qquad
            \kappa=\log(3/2)/13,\qquad s>0.                       \tag{3}
\]

To verify these claims, cut at the last minimum of D as in
DENOMINATORS. This gives (2) with \(d\le j\) and with
\(\Lambda\) replaced by the mass of the strict column of grade
\(j-d\), uniformly bounded by (S). It suffices to give a summable
bound on each grade of (2) before the bounded mass factor.

Set \(\lambda=\log2/22,\ \gamma=35\lambda-\log3>0\). Along
the prefixes of a retained word, at any grade i the slope satisfies
\[
          A\le\min\{(3/2)^i,e^{\lambda s-\gamma i}\}
                 \le e^{\kappa s}.
\]
The crossing of the two exponents occurs at \(i=s/13\).
Since each one adds a third of the slope just after that bit to
the mark, \(\beta_w\le B=C_1(1+s)e^{\kappa s}\), with
\(C_1\ge1\) absolute. For fixed d and t the marks of distinct
legal words at z are spaced by at least \(A=3^d2^{-t}\).
Indeed \(2^t\beta_w\) is fixed modulo \(3^d\) and determines
the word at fixed d,t by successive extraction of its lowest
binary powers. Thus each cell d,t costs \(O(B)\).

For the improved bound take a positive integer y in the indicated
trit class modulo \(3^d\) above B. The numbers
\(x=(y-\beta_w)/A\) are distinct positive integers in an interval
of length \(B/A\). The physical parity bits starting at x are
the reversal of w. This follows by decoding the even and odd
inverse branches using legality. Since w belongs to
\(\mathcal N\), the first m such bits contain at least
\(22m/35\) ones for all \(m\le t\). At
\(m=\min(t,\lfloor\log_2(B/A)\rfloor)\) their admissible
residues modulo \(2^m\) therefore number
\(O(2^m e^{-c m})\), by the binomial upper tail and the parity
bijection. The bijection follows inductively by appending one
bit, since starts differing by \(2^i\) have their i-th iterates
differing by an odd integer. Each class contributes
\(O((B/A)2^{-m})\) integers in the interval. This gives the
improved cell bound \(O(B e^{-c m})\).
For \(d\ge C_2(1+s)\) with \(C_2\) sufficiently large,
\(A\le e^{-\gamma d/2}\), hence \(m\gg d\).
Sum over at most \(1+35d/22\) choices of t and then over d.
This proves (2), (3) and uniform convergence, and continuity
follows from the finite trit dependence at each finite grade.

Splitting off the first bit now gives the exact equation for
\(s>0\)
\[
 H_s(z)=\tfrac12 H_{s+22}(2z)+
       \tfrac32 1_{z\equiv2\bmod3}H_{s-13}((2z-1)/3).             \tag{4}
\]
At finite positive grade the zero branch keeps that grade and
the one branch decreases it by one. The equation follows by
taking their separate limits. Also
\(\lim_{s\to\infty}\int H_s\,dz=1\). For one proof integrate
(2) and use the full mass of the last-minimum decomposition
in DENOMINATORS §1.

## 2. Turning the score into a real barrier

Take \(H=1000,\ a=127/4,\ U(v)=a\log(v/H)\) for \(v>0\).
The two inequalities for \(v\ge H\) are
\[
        U(2v)\ge U(v)+22+\delta,\qquad
        U((2v-1)/3)\ge U(v)-13+\delta
                          \quad\text{with }\delta=1/200.          \tag{5}
\]
Indeed \(a\log2>22.007\),
\(a\log(3/2)<12.874\) and
\(a\log(1-1/2000)>-0.016\).
Crucially \(a\kappa<0.991\).

Let w be a nonnegative probability density supported on
\([0,\infty)\), continuous on the line, positive on
\((0,\infty)\), and comparable to \((1+s)^{-2}\) for
\(s\ge1\). Examples are \(2s/(1+s)^3\) on the positive axis,
or a normalized multiple of \(e^{-1/s}(1+s)^{-2}\) there
for a smooth choice. First put
\[
              h(v,z)=\int_0^\infty w(s)H_{U(v)-s}(z)\,ds.
\]
This is zero for \(v\le H\). At \(v\ge H\), (4), (5) and
monotonicity give
\[
\begin{split}
 &\tfrac12 h(2v,2z)+
       \tfrac32 1_{z\equiv2\bmod3}h((2v-1)/3,(2z-1)/3)-h(v,z)\\
 &\quad\ge \int_0^\infty w(s)
                 (H_{U(v)+\delta-s}(z)-H_{U(v)-s}(z))\,ds\\
 &\quad\gg 1_{z\ {\rm unit}}(1+U(v))^{-2}.                      \tag{6}
\end{split}
\]
When the shifted score is nonpositive, use nonnegativity in
place of (4). The last bound follows from just the interval
\(U(v)<s<U(v)+\delta\) and the uniform lower bound in (2).

## 3. Finite dependence on each compact

The function \(H_b\) is constant on each score interval
\(m<b\le m+1\) with m a nonnegative integer. For each such m
replace its value by a finite-cylinder function on the trits
with uniform error at most \(\epsilon(1+m)^{-3}\).
Use conditional averages at sufficiently large finite depths
at least one, preserving nonnegativity and the zero values on
nonunits. Write \(\widetilde h\) for the resulting convolution.
It is a locally finite sum of cylinder functions times differences
of translates of the distribution function of w evaluated at U.
In particular it has the asserted real and trit regularity.
For \(v\ge H\),
\[
      |\widetilde h-h|(v,z)\ll\epsilon(1+U(v))^{-2}.              \tag{7}
\]
This follows by splitting the convolution at \(s=U(v)/2\),
using summability in m on the upper part. Both functions vanish
below H. The bound (7) also applies at the two arguments
in (6) with a change in the constant, since the shifts in U are
bounded. At nonunits the whole expression in (6) stays zero.
Thus for a sufficiently small fixed \(\epsilon>0\) the lower
bound survives.

Set \(M(v,z)=\widetilde h(v,z)/v\) at \(v>0\) and zero
otherwise. By (3), \(a\kappa<0.991\) gives the uniform decay in
(1), absorbing the logarithmic factors. In \(v PM(v,z)\)
the multiplier of the second term is
\((3/2)(1-1/(2v))^{-1}\ge3/2\) for \(v\ge H\).
Thus (6) gives both inequalities for r in (1). At \(v<H\)
use nonnegativity directly.

## 4. Exact boundary flux

For fixed \(b\ge1,\ (b,3)=1,\ l\bmod b,\ L>1\), we claim
\[
 \lim_{X\to\infty}\,
 \sum_{\substack{X\le m/q<LX\\m\equiv l\bmod b}}
                      M(m/q)=\frac q b\log L.                   \tag{8}
\]
By (7) it suffices to use \(h(v,z)/v\). Expand h by (2).
A fixed word w contributes on its legal cylinder with
multiplier
\[
      \frac{A_w\Lambda(z_w)}v\int_0^{U(v)+D_w}w_0(s)\,ds ,
\]
where \(w_0\) denotes the density called w in §2 and the integral
is zero at a nonpositive upper endpoint. That integral tends
uniformly to one on the shell. The trit function, extended by
zero on the illegal classes, is continuous. Finite-cylinder
approximation and coprimality with three give its Haar mean times
\(q(\log L)/b\). Over all words the means sum to one.

Here is domination for the infinite sum. On the shell only words
with \(D_w>-a\log(LX/H)\) can contribute. Their marks are at
most \(O_L((1+\log X) X^{a\kappa})<X/2\) for all large X by
§1. Thus
\[
     x=(y-\beta_w)/A_w,\qquad y=m/q\in[X,LX)
\]
is positive, belongs to \(Y_q\) by legality and has the first
t parity bits specified in physical order by the reversed word.
Both x and y determine the same denominator convention q.
We have \(A_w/y\le 1/x\). The possible x at grade d lie between
\(X(2/3)^d/2\) and \(LX e^{\gamma d}\), using
\(t\le35d/22\). Thus there are \(O_L(1+d)\) relevant octaves.
Moreover
\[
 x\gg_L\max\{X^{1-a\kappa},
                    X^{1-\lambda a} e^{\gamma d}\}
          \gg_L X^\eta e^{\eta d}
\]
for some \(\eta>0\), by a geometric interpolation with a
sufficiently small positive exponent on the second term.

For fixed d,t each x has at most one contribution and must pass
the upper-tail bit test of §1. In an octave \([R,2R)\) its
total reciprocal mass is \(O_q(e^{-c d}+R^{-c})\). Use
\(\min(d,\lfloor\log_2 R\rfloor)\) bits and the same parity
bijection on numerators, which holds since q is odd. We may
ignore the restriction on the output class in this upper bound.
The octave and length factors cost only \(O_L((1+d)^2)\),
and the lower bound for x leaves a summable majorant
independent of large X. This proves (8).

Sum \(r=PM-M\) over \(y\in Y_q\) through a height X.
Even input numerators in \((X,2X]\) in real height contribute
positively and odd inputs in \(((2X-1)/3,X]\) negatively.
Equation (8) with \(b=2\) gives \(q\nu\). Changes of the two
endpoints by bounded amounts cost \(o(1)\) by uniform decay.
For the continuum integral use
\(\int\widetilde h(v,z)\,dz\to1\), by §§1–3 and dominated
convergence in the score convolution. Change variables in the
two branches of P, each with factor \(1/2\) after both real and
trit Jacobians. The same two shell integrals then give \(\nu\).
Nonnegativity justifies both increasing limits.

## 5. What the source detects

For integers \(r/\nu\) is a probability on starts. Put
\(E=\{x>0:\ T^i x>1000\text{ for all } i\ge0\}\) on this
lattice. Then
\[
         \sum_{x\in E}r(x)=0
                 \quad\Longleftrightarrow\quad
              \text{every positive start reaches 1}.             \tag{9}
\]
The finite check below shows that every integer through 1000
reaches 1. A trajectory avoiding 1 therefore stays above the
cutoff. After the first odd departure the numerator is prime
to three and remains so, hence one point of E has strictly
positive weight by (1).

~~~python
for x in range(1, 1001):
    u = x
    for _ in range(1024):
        if u == 1:
            break
        u = u//2 if u%2 == 0 else (3*u+1)//2
    if u != 1:
        raise ArithmeticError(x)
~~~

For comparison on the continuum start from \(r\,dv\,dz/\nu\).
After each step independently use \(F_0\) or \(F_1\) with equal
probabilities on both coordinates. The density evolves by P.
Entrance below the cutoff has probability one. Indeed, from
every \(v>H\) the expected next square root is at most
\((1+\sqrt{3+1/H})\sqrt v/(2\sqrt2)\), with coefficient
strictly less than one. Iterating this bound while killing on
entrance proves almost sure entrance from every fixed v.

On each space the source can be iterated by exactly the same
positive operator \(u\mapsto1_{v>H}Pu\) after the initial
restriction. The continuum mass tends to zero. The missing
step is to prove the same conclusion for the integer sum.
For a fixed number of steps, restriction to bounded initial
height uses only finitely many trits in the density. There
is no uniform estimate here in the number of steps. In
particular the upper decay of M does not extend automatically
to its positive iterates under P.

## 6. Signs on a component and a potential for escape

Return to \(Y_1\). A component C is the set of all starts whose
orbits eventually meet a given orbit. It is invariant under T
and all its inverse branches. Restrict the finite sum from §4 to C
to obtain
\[
 \sum_{x\in C} r(x)=\lim_{X\to\infty}
   \left(\sum_{\substack{x\in C\\ x>X,\ Tx\le X}} M(x)
        -\sum_{\substack{x\in C\\ x\le X,\ Tx>X}} M(x)\right).
\]
The net current of M is **inward**. Even the component of 1 has
positive current, since it contains arbitrarily large powers of
two. It need not have an escaping path.

On a simple forward ray \(y_i=T^i y_0\), put
\(s_i=\sum_{x\ne y_{i-1}:Tx=y_i}M(x)\) for \(i\ge1\).
Then
\[
 r(y_i)=M(y_{i-1})-M(y_i)+s_i,\qquad
 \sum_{i\ge n} r(y_i)=M(y_{n-1})+\sum_{i\ge n}s_i
                                         \quad(n\ge1).           \tag{10}
\]
The last equality uses distinctness, uniform decay of M and
summability of r. On a cycle, index the predecessors cyclically.
The sum of r on the lap is exactly the sum of the sibling
weights. Neither cancellation alone forces a contradiction.

For a nonperiodic x put
\[
          B(x)=M(x)+\sum_{z:\exists i\ge0,\ T^i z=x}r(z).
\]
All the terms are finite. By partitioning the proper ancestors
among the immediate predecessors and using (1),
\[
            B(x)=\sum_{Ty=x}B(y)=\lim_{j\to\infty}P^j M(x).
\]
Indeed \(P^j M=M+\sum_{i<j}P^i r\), and each ancestor of a
nonperiodic target enters at just one time. On an escaping ray
\(B(y_i)\to\sum_{x\in C}r(x)>0\), since the ancestor sets
increase to C. Conversely, in the absence of escape B tends
to zero as x tends to infinity through all nonperiodic states.
To see this, put all but an arbitrarily small r mass on a finite
set of starts and observe that their forward orbits have finite
union in that case. This gives an equivalent question about
uniform decay after taking the monotone limit. It concerns
escape only, without excluding other cycles.

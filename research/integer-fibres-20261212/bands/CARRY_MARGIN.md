# How adjacent carries improve the barrier exponent

**PROPOSED written theorem with a Lean-checked polynomial estimate.**
In [KERNEL.md](KERNEL.md), one can take
$$
                      g=0.06412
$$
in (1) and in both the translated orbit and finite barrier bounds.
Thus any interval of length $H\ge1$ meets an individual positive
forward trajectory in $O(H^{0.93588})$ distinct states. With the
external input used in §5 there, the number of $x\le X$ whose
entire forward trajectories stay strictly above R is
$$
                      O(X R^{-0.06411}),\qquad X,R\ge1.
$$
The constants are ineffective. We retain the arithmetic proof of
[KERNEL](KERNEL.md), replacing its matrix estimate and numerical
constants. The change uses a dependence between successive carries
which would be absent for arbitrary independent choices of the
orientations at every node.

## 1. Bound for a weighted sum

Put
$$
 \beta=.159,\qquad d=(1+\beta)/(1-\beta),\qquad
 \lambda=7/8,\qquad p=1/\lambda=1+\kappa=8/7,\qquad
 \Lambda=2^{2-2\lambda}/(1-\beta).
$$
Here p is a real norm exponent, unrelated to the cut in KERNEL.
All decimals denote exact rationals. Let $A,B$ be v-bit integers.
Form $Z=A+B+K\bmod 2^v$ for a fixed K, and set
$W_t=Z_t+g_t(Z_0,\ldots,Z_{t-1})$ modulo two for $0\le t<v$,
with any Boolean functions $g_t$. Read low bits first. For subsets
$\mathcal A,\mathcal B$ we have
$$
  \sum_{A\in\mathcal A,\ B\in\mathcal B}d^{|W|_1}
    \le 2\,\Lambda^v|\mathcal A|^\lambda|\mathcal B|^\lambda .      \tag{1}
$$

In fact take nonnegative functions f and h of uniform v-bit inputs.
For independent uniform $A,B$ we will prove
$$
 \mathbb E f(A)h(B)\prod_{t<v}(1+\beta(2W_t-1))
                         \le 2\|f\|_p\|h\|_p .                      \tag{2}
$$
Indicators imply (1) by clearing the factors of 2 and $1-\beta$.
For $v=0$ this is immediate.

At a pair of prefixes of length t, write the new bits as signs
$i,j\in\{1,-1\}$, with 1 denoting a zero bit. For some
$\sigma=\pm1$ depending on the prefixes, $2W_t-1=\sigma ij$.
Let $\tau_{ij}$ denote the orientation at the child pair, for
$t+1<v$. The essential extra fact is
$$
                         \prod_{i,j}\tau_{ij}=-1 .                 \tag{3}
$$
To see it, include K and the lower bits in a common offset.
At the next bit the carry contribution, up to a fixed bit, is
$\lfloor(b+b'+e)/2\rfloor$ with $b,b'$ the current input bits
and $e\in\{0,1\}$ fixed. This is odd in one or three of the four
cases. The $g_{t+1}$ term sees the same earlier bits and two of
each value of $Z_t$, so contributes even parity.

## 2. Local norms and an extra term

For a prefix a of length t let $F(a)$ be the p-norm of f on its
uniform continuations. Similarly write $G(b)$ for h. Write
$$
 S(x)=\left(\frac{(1+x)^p+(1-x)^p}{2}\right)^{-1/p},
 \qquad U(x)=x S(x),\qquad
 E(x)=1-S(x)^2-\kappa U(x)^2
$$
for $-1\le x\le1$. At any nonterminal a,
$$
             F(ai)=F(a)\,S(X)(1+iX)
$$
for some $|X|\le1$, by taking X to be the difference over the sum
of the two child norms. Use $X=0$ if the sum vanishes. Likewise
$G(bj)=G(b)S(Y)(1+jY)$.

We need $0<S\le1$ and, putting $P(u)=.023u^2+.008u^3$,
$$
       S(x)^{-2}\ge 1+\kappa x^2+P(x^2),\quad
       E(x)\ge S(x)^2 P(x^2),\quad E(x)\ge P(x^2)/1.18 .           \tag{4}
$$
For the first inequality put
$1+z=((1+x)^p+(1-x)^p)/2\le2^{1/7}\le6/5$ by convexity.
The even binomial coefficients from degree two on are positive,
so
$$
    z\ge 4x^2/49+26x^4/2401+468x^6/117649 .
$$
One may first use the binomial series on $|x|<1$ and then
continuity. Also $(1+z)^{7/4}\ge1+7z/4+5z^2/8$ since its
second derivative is at least $5/4$ on $0\le z\le1/5$.
Substitution proves the first inequality of (4). The second
follows by multiplication. For the third,
$E\ge P(x^2)/(1+\kappa x^2+P(x^2))$ and the denominator is
less than 1.18.

For the prefix pair write its weight
$$
  M(a,b)=4^{-t} F(a)G(b)\prod_{s<t}(1+\beta(2W_s-1)).
$$
Then $M(ai,bj)=M(a,b)S(X)S(Y) w_{ij}$ where
$$
    w_{ij}=(1+iX)(1+jY)(1+\beta\sigma ij)/4,\qquad
    T=\sum_{ij}w_{ij}=1+\beta\sigma XY .
$$
Write $M_t$ for the sum of weights at level t. Define $R_t$
for $0\le t<v$ by summing $M(a,b)(E(X)+E(Y))/4$ there.

At a single pair with biases x,y and orientation $\tau$, the
change to the sum of its children's weights, divided by its own
weight, equals
$$
                S(x)S(y)+\beta\tau U(x)U(y)-1 .
$$
The same relation holds after multiplication even at zero weight.
Adding $(E(x)+E(y))/4$ makes this at most
$$
     -\frac{\kappa}{2}\big(U(x)^2+U(y)^2\big)
          -\frac{E(x)+E(y)}4+\beta\tau U(x)U(y)                     \tag{5}
$$
by $2S(x)S(y)\le S(x)^2+S(y)^2$.

## 3. The signed matrix

Fix $t+1<v$ and a parent pair at level t with biases X,Y.
Let $x_i,y_j$ denote the biases one level down. For arbitrary
real $u_i,v_j$ we have
$$
 \sum w_{ij}\tau_{ij}u_i v_j
           \le \frac c2\sum w_{ij}(u_i^2+v_j^2),
 \qquad
 2c^2=1+\beta^2 R+\sqrt{(1-R)(1-\beta^4R)},                        \tag{6}
$$
where $c\ge0$ and
$$
 R=\frac{(1-X^2)(1-Y^2)}
             {(1-\beta^2X^2)(1-\beta^2Y^2)}\in[0,1] .
$$
For $|X|,|Y|<1$, normalize each entry by dividing by the square
root of its row sum times its column sum, using the unsigned
sums. The unsigned normalized matrix has top singular value one,
by Cauchy–Schwarz with equality for constant tests before the
normalization. Its determinant has absolute value $\beta\sqrt R$,
by the formulas for the weights. Thus the sum of squared entries
is $1+\beta^2 R$. Signs preserve this sum. By (3) the signed
determinant now has absolute value $(1+\beta^2)\sqrt R/2$,
since the two determinant products have opposite signs before
subtraction. Solving for the larger squared singular value gives
(6), with the final arithmetic-geometric mean inequality.
Continuity covers all endpoints.

Here is the scalar estimate used below, proved also in
[CarryMargin.lean](CarryMargin.lean). For every $r\ge0$ and
$x=X^2,y=Y^2$,
$$
       (\beta c-\kappa)r
              \le P(r)/2+.182\big(P(x)+P(y)\big).                 \tag{7}
$$
First $1-R\le D=x+y-xy$. Using $\sqrt z\le17/40+(10/17)z$
for $z\ge0$ in (6) gives
$$
 2c^2\le 1+\beta^2+17/40+(10/17-\beta^2)D,\qquad
              \beta c-\kappa\le .023D-.0062 .
$$
For the last inequality square against the positive right side
after adding $\kappa$. The difference between its square and
$\beta^2/2$ times the displayed upper bound on $2c^2$ is at
least $.023^2(D-.8)^2$ for $D\ge0$ by expansion.

It remains to show nonnegativity of
$$
\begin{split}
 4186(x^2+y^2)+1456(x^3+y^3)+11500r^2+4000r^3
               -23000(x+y-xy)r+6200r .
\end{split}
$$
At fixed $x+y$ this is affine in $(x-y)^2$, so it suffices
to take $(x,y)=(u,0)$ or $(u,u)$ for $u\ge0$. With $k=1,2$
respectively it becomes $6200r+B+C$ where
$$
  B=4186ku^2-23000kur+11500r^2,\quad
  C=1456ku^3+23000(k-1)u^2r+4000r^3 .
$$
If $B<0$, then $r>0$ and $r/4\le u\le6r$. There
$24800r C-B^2\ge0$. Indeed on each of the three intervals
$i r/4\le u\le j r/4$ with $(i,j)=(1,4),(4,8),(8,24)$, put
$u=i a+j b,\ r=4(a+b)$ for $a,b\ge0$. All coefficients of
the resulting quartic are nonnegative, as verified by expansion
in the Lean file. Adding $(12400r+B)^2$ proves the claim. This
establishes (7).

## 4. Summing the changes

Average (5) over the four child pairs with weights $w_{ij}$.
Use (6) with $u_i=U(x_i), v_j=U(y_j)$. The result is at most
$$
 \frac12 \sum_{ij}w_{ij}
       \left[\left((\beta c-\kappa)U(x_i)^2-E(x_i)/2\right)
             +\left((\beta c-\kappa)U(y_j)^2-E(y_j)/2\right)\right].
$$
For each child bias z the corresponding parenthesis is at most
$.182(P(X^2)+P(Y^2))$ by (7) with $r=z^2$, multiplication by
$S(z)^2\le1$ and (4). Multiply by $S(X)S(Y)$ to account for
the rest of the ratio of weights. Since $T\le1+\beta$ and
$.182(1+\beta)<1/(4\cdot1.18)$, the total is at most
$(E(X)+E(Y))/4$ by (4). Summing with the parent weights gives
$$
               M_{t+2}-M_{t+1}+R_{t+1}\le R_t .
$$
The first step satisfies $M_1+R_0\le (1+\beta+1/2) M_0$
because $S\le1$ and $0\le E\le1$. Telescoping and $R_{v-1}\ge0$
prove $M_v\le2M_0$, which is (2).

## 5. Substitution into the barrier argument

Use [KERNEL](KERNEL.md) §§1–2 unchanged. Its parity word in (4)
is a function of $Z=A+B+K\bmod 2^v$ with exactly the
lower-bit dependence of §1, by the usual binary lift. Thus
(1) here applies to the full product of the two sets. In
KERNEL §4 use
$$
        z_1=6519350/10^7,\qquad z_2=6219124/10^7
$$
and $\lambda,d,\Lambda$ as in §1 here. The additional factor
2 costs a single bit. With the notation of that evaluation,
the rational enclosures in [check_margin.py](check_margin.py)
give
$$
      10^9 C_L\le935873943,\qquad
      10^9 C_p\le-251,\qquad 10^9 C_v\le-229 .
$$
The strict slack at $1-g=.93588$ absorbs all remaining $o(L)$
terms. The conclusions now follow exactly as in KERNEL §5,
including its use of the external transfer theorem for the
last assertion.

## Verification scope

Run `lean -DwarningAsError=true CarryMargin.lean` with Mathlib
4.36 and `python -OB check_margin.py` alongside
[check_kernel.py](check_kernel.py).
The Lean result `norm_margin` gives (7) from the displayed
algebraic relation (6) and the bounds on R. The script checks
rational constants and tests (3) on 65,535 prefix pairs with
offsets. The analytic estimates, the matrix calculation,
the weighted iteration and the arithmetic application are
written proofs.

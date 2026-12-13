# Comparing the time pole with the size pole at first arrival

**PROPOSED written theorems.** Use the shortcut
$T(2v)=v$, $T(2v+1)=3v+2$. Let H be the set of positive
integers reaching 1 and $t(x)$ the **first** time to 1 on H.
Write $p$ for its logarithmic density, and
$\nu=\log2-\tfrac12\log3$. Use natural logs. We make
no assumption on the rate of arrival or that $p=1$.

One series has a pole factor depending simultaneously on
two variables, one marking size and one marking time. Removing
that factor gives a function smooth in the size variable up
to its boundary. In the time variable, already a finite
constant term after pole removal requires a moment of the
delay on a sparse set. The reciprocal mass arriving at time n
has **summable positive excess** over its exact limit. The
opposite deviations have a precise criterion for summability.
These last statements strengthen the unweighted bounded
variation conclusions of [harmonic FIRST](../harmonic/FIRST.md)
and the related odd-clock estimates of
[trace FIRST](../trace/FIRST.md).

The input is [TAO (1)](../harmonic/TAO.md) and its strict
cone consequences in [VARIATION §2](../harmonic/VARIATION.md),
including the dependence there on Tao's Proposition 7.3.
We use no pressure theorem or delay record.

## 1. The common factor

For $\Re s>0$, $|Z|\le1$, or $\Re s\ge0$, $|Z|<1$, put
$$
 \begin{split}
  F(s,Z)&=\sum_{x\in H} x^{-1-s} Z^{t(x)},\\
  b(s)&=2^{-1-s}(1+3^s),\qquad
  A(s,Z)=(1-Z b(s))F(s,Z).
 \end{split}
$$
Absolute convergence follows from $t(x)\ge\log_2 x$.
The function A and **all** its s derivatives extend
continuously to $\Re s\ge0$, $|Z|\le1$. The extension has
an absolutely convergent power series in Z, with coefficient
sum norm locally bounded in s, also for every s derivative.
At the common corner,
$$
      \boxed{\displaystyle
         A(0,1)=\nu p,\qquad
         F(s,Z)=\frac{\nu p+o(1)}{1-Z b(s)} .}                    \tag{1}
$$
The second formula concerns approach to $(0,1)$ in the
stated convergence region where the denominator is nonzero.
The size pole alone has expansions to every order, so
$F(s,1)-p/s$ has all s derivatives continuous at $s=0$
from the right half-plane. We give the analogous time
criterion in §3.

Here is a direct derivation. Prepending one step to x gives
$2x$, and also $(2x-1)/3$ when $x\equiv2\bmod3$.
The latter fails to give a first arrival precisely for $x=2$.
Writing $I_x=\mathbf1_{x\equiv2\bmod3}$ gives exactly
$$
 \begin{split}
 A(s,Z)=1-Z^2+2^{-1-s}3^s Z
   \sum_{x\in H} x^{-1-s} Z^{t(x)}
       \big[3I_x(1-1/(2x))^{-1-s}-1\big].                         \tag{2}
 \end{split}
$$
The part from replacing $(1-1/(2x))^{-1-s}$ by 1 is an
absolutely summable difference also after any fixed number
of s derivatives, locally uniformly for $\Re s\ge0$.
For the remaining part group x by $2^m\le x<2^{m+1}$.
For sufficiently large m all arrivals occur after
$j=\lfloor m/2\rfloor$. Any assignment of bounded marks
to their exact arrival times, with zero mark off H, is
therefore a bounded function of $T^j x$ on this octave.
For every subinterval of the octave the sum of these
marks times $3I_x-1$ is $O_B(2^m(1+m)^{-B})$ for every B
by TAO (1), using the trivial bound for lengths below
$2^{m/2}$. Partial summation handles $x^{-1-s}$ and its
derivatives, losing only powers of $1+m$ after division
by $2^m$. By taking the marks as arbitrary signs or
unit phases, this bounds the sum norm over time coefficients.
The octaves are summable, proving the extension of A.

At $Z=1$, $(1-b(s))/s\to\nu$. The Abelian limit
$sF(s,1)\to p$ as real $s\downarrow0$ gives (1). Conversely
the existence of this Abelian limit with nonnegative
coefficients yields the logarithmic density by Karamata's
Tauberian theorem. One may instead take its existence
directly from harmonic FIRST.

## 2. Other points where the factor vanishes

On $\Re s=0$, $|Z|=1$, the complete list is
$$
       s=i u_k,\qquad u_k=\frac{2\pi k}{\log3},\qquad
       Z=Z_k=e^{i u_k\log2},\qquad k\in\mathbb Z .
$$
Indeed equality in $|b(iu)|\le1$ requires $3^{iu}=1$.
These Z are dense on the circle. The numerator there
is the Fourier transform of a **single** arrival measure.
With $q(x)$ the odd count to arrival put
$$
  L(x)=t(x)\log2-q(x)\log3-\log x,\qquad
  J_n=\sum_{x\in H,\ t(x)=n}\frac1x .
$$
The simple-path correction bound gives $0\le L(x)\le1000$
by [RADIUS §2](RADIUS.md). The normalized measures
$\nu(\log X)^{-1}\sum_{x\le X,\ x\in H}x^{-1}\delta_{L(x)}$
converge weakly to a measure M of mass $\nu p$, by
[trace FIRST (2)](../trace/FIRST.md) with $y=1$ and
$V=e^{-L}$. Then
$$
 \boxed{\displaystyle
 A(iu_k,Z_k)=\int e^{iu_k v}\,dM(v)
       =\lim_{n\to\infty}
          \sum_{t(x)=n}\frac{e^{iu_k L(x)}}x .}                   \tag{3}
$$
For the first equality use
$x^{-iu_k}Z_k^{t(x)}=e^{iu_k L(x)}$, then take
$s\downarrow0$ in $(1-b(s))F(s+iu_k,Z_k)$ by the same
Abelian argument. For the second, $(1-Z)F(iu_k,ZZ_k)$
has absolutely summable coefficients by §1. They are
the successive differences of the sums on the right.
In particular $J_n\to\nu p$ with bounded variation.

If one also takes the finite input of
[CEILING](CEILING.md), the first nonzero harmonics at
$k=\pm1$ have magnitude at least
$\nu p\cos(0.284\pi/\log3)>0$, by centering the phases
on the interval $[0,0.284]$. The rest of this note does
not use the finite input. Equation (3) involves different
size parameters and cannot by itself supply a natural
boundary for the series at a single fixed s.

## 3. The time pole

Define the sparse set of terminal odd predecessors
$$
                  Y=\{(4^j-1)/3:j\ge2\}.
$$
Each $x\in H$ other than powers of two reaches exactly
one of these y exactly once. It is the last odd departure
before an all-even segment to 1. Denote by $m(x)$ the
first time to Y. Let $\mathcal R$ consist of those
$x\in H$ other than powers of two with
$$
             11i-20q_i(x)\le0\qquad(0\le i\le m(x)),
$$
where $q_i$ counts odd departures. We include $m=0$.
For integers $d\ge0$ put
$$
                  M_d=\sum_{z\in\mathcal R}
                                \frac{(1+t(z))^d}{z}.
$$
Then $M_0<\infty$, and in fact $\sum_{z\in\mathcal R}z^{-1+\delta}$
is finite for some $\delta>0$. We claim
$$
    \boxed{\begin{aligned}
       &\sum_{n\ge0}(J_n-\nu p)_+<\infty,\\
       &\sum_{n\ge0}(1+n)^{d-1}|J_n-\nu p|<\infty
                          \quad\Longleftrightarrow\quad M_d<\infty
                              &&(d\ge1).
    \end{aligned}}                                                \tag{4}
$$
Equivalently the derivatives through order $d-1$ of
$$
                 F(0,Z)-\frac{\nu p}{1-Z}
$$
extend continuously to the closed disk exactly when
$M_d<\infty$. At the first failing order even the radial
derivative along the real interval tends to $-\infty$.
For $d=1$ this means the pole-subtracted function itself.
For example any subpolynomial bound
$t(x)=O_\epsilon(x^\epsilon)$ on H for all $\epsilon>0$
would suffice for all orders. We have no such bound.

Here is sparsity of $\mathcal R$. On $[X,2X)$ take
$l=\lfloor\frac12\log_2 X\rfloor$. If $m(x)\ge l$, the
first l bits have odd fraction at least $11/20$. The
binary parity bijection and fair entropy estimate give
$O(X 2^{-(1-H_2(11/20))l})$ possibilities. If $m(x)<l$,
the endpoint in Y is at most $2X\cdot2^l$ since $Tu\le2u$.
There are $O(1+\log X)$ choices of endpoint, each with
at most $\sum_{j<l}2^j$ preimages at these times.
This proves the claimed positive power saving.

## 4. The second expansion

For $z\in\mathcal R$ write $C_a(z)$ for the starts reaching
z in a steps by a strict word, meaning that every nonempty
suffix has strictly positive score $11i-20q_i$. Include
$C_0(z)=\{z\}$. Use
$$
                  h_a(z)=\sum_{x\in C_a(z)} \frac z x .
$$
For every B the strict cone estimates give
$$
      h_a(z)=c_z+O_B((1+a)^{-B}),\qquad
          c_z\asymp1\ \ (3\nmid z),\qquad
          c_z=0\ \ (3\mid z),                                    \tag{5}
$$
uniformly in z. To see this, fix the grade k of a strict
word and put $R=2^a3^{-k}\ge(2/3^{.55})^a$. Then
$z-C\le x/R\le z$ by the strict suffix bound, and
$x/R\ge e^{-1000}z$ by simplicity of the path to z.
All these words end at nonperiodic z, so no such path
can have repetitions. Relative to the weights $1/R$ in
VARIATION §2 the multiplier $Rz/x$ lies in $[1,e^{1000}]$
and is monotone within the grade. Hence the signed estimate
$$
       \sum_{x\in C_a(z)} (3I_x-1)z/x
                         \ll_B (1+a)^{-B}                         \tag{6}
$$
follows by partial summation from the interval estimate
[INTERVALS (3)](../renewal/INTERVALS.md), with
$\beta=.55$ in that strict-cell proof. More explicitly,
that estimate uses only $\beta>1/2$ and
$\log2-\beta\log3>0$ in its proof through (3). Divide the
interval of length C in $x/R$ into boundedly many intervals
of length at most one. The number of grades is at most $a+1$.

Prepend one more bit. The even predecessor gives $z/(2x)$,
and the odd predecessor when available gives $3z/(2x-1)$.
Replacing its denominator by $2x$ costs exponentially
little in a by the lower bound on x and the bounded
strict rows of VARIATION (6). The deletion for a nonpositive
new score is also exponentially small, since the old score
is then at most nine, as in VARIATION (5). Together with
(6) this gives $h_{a+1}(z)-h_a(z)\ll_B(1+a)^{-B}$.
The positive lower bound on unit rows follows from
VARIATION (6) and $Rz/x\ge1$. At nonunits $h_a(z)=2^{-a}$.
This proves (5).

Cut the path to Y at the **first** maximum of the integer
score $11i-20q_i$ on $0\le i\le m(x)$. The prefix belongs
to $C_a(z)$ and the suffix starts at $z\in\mathcal R$.
Conversely every such pair gives that cut, since no path
to z can already have passed Y. In particular the choice
of Y avoids any need to delete earlier laps in (5).
The second expansion is therefore
$$
   \begin{split}
    J_n
       &=2^{-n}+\sum_{z\in\mathcal R:\ t(z)\le n}
                              \frac{h_{n-t(z)}(z)}z,\\
    F(0,Z)
       &=\frac{1}{1-Z/2}
           +\sum_{z\in\mathcal R}\frac{Z^{t(z)}}z
                \left(\frac{c_z}{1-Z}+E_z(Z)\right),
   \end{split}                                                     \tag{7}
$$
where $E_z(Z)=\sum_{a\ge0}(h_a(z)-c_z)Z^a$ has uniformly
rapidly decreasing coefficients. In particular
$\nu p=\sum_{z\in\mathcal R}c_z/z$ by dominated convergence.

## 5. Not losing nonunit delays

Write $M_d^*$ for $M_d$ restricted to $3\nmid z$.
For every d we have $M_d\ll_d1+M_d^*$. Indeed terminal
$z\in Y$ have summable moments because $t(z)=2j$ there.
For any other nonunit root z, the first departure is odd
since its score must be nonpositive. Thus $u=Tz$ is a
ternary unit. Cut its path to Y as before, taking a strict
prefix of length a to a root v, necessarily a unit.
The score at that cut from u is at most nine because the
first departure from z had score $-9$. By the low-score
estimate used in §4, the sum of $v/u$ for fixed v and a
over these strict paths is $O(e^{-c a})$, including $a=0$.
Each u fixes z, $u\le2z$ and $t(z)=1+a+t(v)$.
Summation over a and v proves the assertion.

Now put $B_n=\sum_{z\in\mathcal R:\ t(z)>n} c_z/z$.
Formula (7) says
$$
   J_n-\nu p=-B_n+D_n,\qquad
   \sum_{n\ge0}(1+n)^j |D_n|\ll_j 1+M_j \quad (j\ge0),             \tag{8}
$$
by (5) and convolution. This proves the first assertion
of (4). Moreover $\sum_n (1+n)^{d-1}B_n<\infty$ exactly
when $M_d^*<\infty$, hence exactly when $M_d<\infty$.
If $M_{d-1}$ is finite, (8) proves the second assertion
directly and gives divergence to $-\infty$ of the radial
derivative of order $d-1$ when $M_d$ is infinite, by
nonnegative summation on $B_n$. Start at $d=1$ and use
induction. Failure at a lower order already precludes
finiteness at a higher order. This completes (4).

The unknown terms in (7) include the possibility of very
late **successful** starts. A bound on those terms alone
would leave the value of p undecided.

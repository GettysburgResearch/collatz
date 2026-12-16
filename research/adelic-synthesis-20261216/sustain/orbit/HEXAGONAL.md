# A stronger power from the hexagon area inequality

**Proposed consequence of [Hexagon](../dual/HEXAGON.md) and
[Triangles](TRIANGLES.md).** Write $d=\log_2 3$, $\delta=2-d$, and
let $\beta_*$ be the smaller real solution of
$$
         \beta_*=\frac{d-3/2}{2}+\frac{\delta}{4(1-\beta_*)}.
                                                                    \tag{1}
$$
Equivalently, using $a=(d-3/2)/2$,
$$
            \beta_*=\frac{1+a-\sqrt{(1-a)^2-\delta}}{2}
                        =0.1670497668\ldots .
$$
In particular $1/6<\beta_*<1/4$. In the binary Haar experiment with
$D\in\mathbb Z[1/3]\setminus\{0\}$ of reduced denominator $3^P$ we
obtain
$$
 \boxed{\qquad
    K(D)=\lim_{t\to\infty}\mathbb E|p_t(X+D)-p_t(X)|
                     \gg (P+\log(2+|D|))^{\beta_*}.
 \qquad}                                                         \tag{2}
$$
The upper bound on the probability of few excursions from
[Branching](BRANCHING.md) remains a separate assertion at a smaller
threshold. Equation (2) is a lower bound on an expectation.

## 1. The modified estimate

The only geometric input needed here is the following strengthening
of [Triangles (2)](TRIANGLES.md), in precisely its notation:
$$
                  F(z)\gg M W^{d-1}z^{2-d}
                  \qquad (2d\le z\le W).
$$
This is the variable-shortening estimate of [Hexagon](../dual/HEXAGON.md).
Sample the same rows after a hold of $H$ steps with entering
difference $2^H m$ for any odd binary unit $m$. Use
$M=\lfloor\sqrt H\rfloor$, $W=\max(1,\lfloor M/8\rfloor)$,
$B=\lceil20\log_2(2+W)\rceil$. Through the first $W$ steps following
the hold write $J_W$ for the number of departures from a count tie,
and $Q(z)$ for the sum of probabilities of activity in the test
windows $[j-B,j+z+1)$, $B+1\le j\le W-z-1$. The row probability
argument of Triangles §3 gives, for integers $B\le z\le W/2$,
$$
                        W^{d-1}z^\delta \ll Q(z)+z .
$$
At the inductive step assume $\mathbb E J_{w(h)}\ge a_0 h^{\beta_*}$
after every shorter hold $h<H$, with $w(h)$ defined as $W$ at
argument $h$. For any $0<a_0\le1$, the counting argument of Triangles
(8)–(9) now gives
$$
   W^{d-1}z^\delta
          \le C\left[z+
            \big(\sqrt W+a_0^{-1}z^{1-\beta_*}\big)
                              \mathbb E J_W\right].              \tag{3}
$$
The argument uses disjoint test windows at each dyadic hold length.
The sum over lengths up to $z$ is geometric for every exponent in
$(0,1)$. The constant in (3) is independent of $a_0$.

## 2. Closing the induction at the stated exponent

The first post-hold step is a departure, so assume
$a_0 H^{\beta_*}>1$. Use
$$
                  z=\left\lfloor (a_0\sqrt W)^{1/(1-\beta_*)}
                            \right\rfloor .
$$
Since $a_0\sqrt W\gg H^{1/4-\beta_*}$ and $\beta_*<1/4$,
we have $B\le z=o(W)$ uniformly in this range for large $H$.
The first term on the right of (3) is absorbed because
$z/(W^{d-1}z^\delta)=(z/W)^{d-1}$. Consequently
$$
  \mathbb E J_W
      \gg W^{d-3/2}z^\delta
      \gg a_0^{\delta/(1-\beta_*)}
          H^{(d-3/2)/2+\delta/(4(1-\beta_*))}
       = a_0^{\delta/(1-\beta_*)}H^{\beta_*}.
$$
The exponent of $a_0$ is less than one. Choose $a_0$ small enough
to imply $\mathbb E J_W\ge a_0 H^{\beta_*}$ and to cover the bounded
initial range by the first departure. Strong induction proves this
uniformly after every hold. The final summation in Triangles §5 now
proves (2), since $\beta_*<1/2$.

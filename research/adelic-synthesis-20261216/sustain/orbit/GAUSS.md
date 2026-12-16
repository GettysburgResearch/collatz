# Almost every temporal frequency survives at every unit

**Proposed theorem.** Let $e_q(z,k)$ be the integer row of
[Reciprocity](../dual/RECIPROCITY.md), of period $m_q=2\cdot3^{q-1}$.
For every fixed integer $d\ge0$, at all sufficiently large s, the
row at depth $q=s+d$ contains **every** temporal frequency of orders
$3^{s-1}$ and $2\cdot3^{s-1}$, for **every** unit endpoint z. Hence
$$
 \boxed{\qquad
   \min_{3\nmid z}\operatorname{rank}_{\mathbb Q}
        \big(e_q(z,i+j)\big)_{i,j\bmod m_q}
                        =(1-o(1))m_q .
 \qquad}                                                        \tag{1}
$$
The same asymptotic holds for the slice rank of $e_q(z,i+j+k)$.
Indeed the families with $0\le d<D$ have total size
$(1-3^{-D})m_q$ for any fixed D, and one can diagonalize over
a splitting field as in [Poles §2](../dual/POLES.md).
The assertion includes the actual moving endpoints $S^q y$ of a fixed
positive odd launch. The two modes $1,-1$ are eventually absent at
those endpoints by [Mellin §1](MELLIN.md).

We use [Time §2](../dual/TIME.md) for $d=0$.
[Inherit](INHERIT.md) gives the explicit threshold $s\ge3$ for
$d=1$. Here the number of additional trits is arbitrary but fixed.
The main steps are exact cancellation of the intermediate Gauss sums
and a short-interval estimate for the remaining coefficients.

## 1. The coefficients after d trits

Write $G_n=(\mathbb Z/3^n)^\times$, $\mathrm e(x)=\exp(2\pi i x)$,
and $\mathrm e_n(x)=\mathrm e([x]_{3^n}/3^n)$ for ternary integers x.
Use the characters $\chi_{n,a}$ of $G_n$ given by
$\chi_{n,a}(2)=\mathrm e(a/m_n)$. For $n\ge2$ the primitive indices
are those with $3\nmid a$. Use representatives
$$
      I_n=\{a\in\mathbb Z:-m_n/2<a\le m_n/2,\quad 3\nmid a\}.
$$
For all indices define
$$
 \tau_n(a)=\sum_{x\in G_n}\chi_{n,a}(x)\mathrm e_n(x),
 \qquad \Gamma_n(a)=3^{-n/2}\tau_n(a).
$$
For $n\ge2$ we have $|\Gamma_n(a)|=1$ for primitive indices and zero otherwise.
Indeed in the absolute square of $\tau_n(a)$ substitute $x=uy$.
The sum of $\mathrm e_n((u-1)y)$ over units is $m_n$ for $u=1$,
$-3^{n-1}$ for $u\ne1$ congruent to 1 modulo $3^{n-1}$, and zero
otherwise. Summing the character on this triple gives the assertion.

Take $s\ge5$, $c\in I_s$ and $\xi=\mathrm e(-c/m_s)$. For $n\ge s$
put
$$
              F_n(z)=\frac1{m_n}\sum_{k\bmod m_n}\xi^k e_n(z,k).
$$
Here $e_n(z,k)$ without the upright font and with two arguments is
the centered count. By [Time](../dual/TIME.md) and the recurrence
in [Mellin (3)](MELLIN.md),
$$
    F_s(z)=F_s(1)\chi_{s,c}(z),\quad F_s(1)\ne0,\qquad
       (1-\xi U)F_n=JF_{n-1}\quad(n>s).                          \tag{2}
$$
As there, $Uf(z)=f(2z)$ and
$Jf(z)={\bf1}_{2z\equiv1\bmod3} f((2z-1)/3)$. All the $F_n$
have zero sums over the three lifts from depth $n-1$. Hence only
primitive spatial characters occur.

For primitive A at depth $n-1$ and B at depth n, the coefficient
of $\chi_{n,B}$ in $J\chi_{n-1,A}$ is
$$
 \begin{aligned}
   &\frac{\mathrm e(B/m_n)}{m_n}
      \sum_{x\in G_{n-1}}\chi_{n-1,A}(x)\overline{\chi_{n,B}(1+3x)}
   \\
   &\hspace{17mm}=
     \frac{\mathrm e(B/m_n)}{m_n}
          \frac{\tau_{n-1}(A)\tau_n(B-3A)}{\tau_n(B)} .          \tag{3}
 \end{aligned}
$$
For the equality, expand the product of Gauss sums in the numerator.
For each unit y in the second sum use $xy$ as variable in the
first. The combined additive argument at depth n is $y(1+3x)$
and the character of y is $\chi_{n,B}$, which proves the formula.

At step $j=n-s$ use $B=3^j c+a$ and $A=3^{j-1}c+b$. Thus
$B-3A=a-3b$ is independent of c. Start with $W_0(0)=1$ on the
singleton $I_s^*=\{0\}$. For $j\ge1$ use $I_{s+j}^*=I_{s+j}$,
and define
$$
 \begin{aligned}
     u_n(a)&=\frac{\mathrm e(a/m_n)}{m_n(1-\mathrm e(a/m_n))},\\
     W_j(a)&=u_n(a)\sum_{b\in I_{n-1}^*}
                        \Gamma_n(a-3b)W_{j-1}(b),
                 \qquad a\in I_n,\quad n=s+j .
 \end{aligned}                                                  \tag{4}
$$
The scalar $1-\mathrm e(a/m_n)$ is the multiplier of $1-\xi U$.
In (3) the successive factors $\tau_{n-1}(A)/\tau_n(B)$ telescope
along each path. Consequently for $d\ge1$, $q=s+d$, on units z,
$$
 F_q(z)=C_{s,d,c}\,\chi_{s,c}(z)
         \sum_{a\in I_q} W_d(a)\chi_{q,a}(z)
                         \overline{\Gamma_q(3^d c+a)},             \tag{5}
$$
where
$$
 C_{s,d,c}=F_s(1)\mathrm e(dc/m_s)\Gamma_s(c)
                              \prod_{n=s+1}^{q}3^{(n-1)/2}\ne0 .
$$
In particular the $W_j$ are independent of both c and z. We will use
$$
  \frac1{2\pi |a|}\le |u_n(a)|\le\frac1{4|a|},
  \qquad \sum_a |W_j(a)|\le(Cn)^j,
  \quad |W_j(a)|\le\frac{(Cn)^{j-1}}{4|a|},\quad n=s+j.          \tag{6}
$$
These follow from the chord length estimates and the harmonic sum
in (4).

## 2. What vanishing at one unit would force

Fix one parity of c within $I_s$. Each parity gives one full
Galois orbit of roots $\xi$, since the orders are $3^{s-1}$
and $2\cdot3^{s-1}$. If one $F_q(z)$ for this parity vanishes,
they all do, by rationality of the row. For any $b\in I_q$
multiply the vanishing sum of (5) by $\Gamma_q(3^d c+b)$ and
average over these c.

For $a=b$ the averaged product of Gauss factors is 1. We claim
that for $a\not\equiv b\pmod{3^{s-1}}$ the average has modulus at
most $3^{d+1-q/2}$. Indeed expand it as
$$
 3^{-q}\sum_{v\in G_q}\chi_{q,b}(v)
    \mathbb E_c\chi_{s,c}(v)
          \sum_{x\in G_q}\chi_{q,b-a}(x)\mathrm e_q((v-1)x).
                                                                    \tag{7}
$$
The average inside is zero unless $v\equiv\pm1\pmod{3^{s-1}}$.
To see this, write $v=\pm4^h$ modulo $3^s$. The sign factor is
fixed by parity, and the c's reduce bijectively to the units modulo
$3^{s-1}$. Summing the additive character on those units gives
zero unless $3^{s-2}\mid h$.

When $v\equiv1\pmod{3^{s-1}}$, the additive phase in the x sum
only depends on x modulo $3^{d+1}$. The character in that sum
does not factor through this modulus by the hypothesis on $b-a$.
So the sum vanishes. For the other sign $v-1$ is a unit and the
x sum has modulus at most $3^{q/2}$. There are $3^{d+1}$ such v,
which proves the claim.

For $|b|\le 3^{s-1}/2$ use the trivial bound one in the exceptional
class $a\equiv b\pmod{3^{s-1}}$. Except at $a=b$ the sum of
$1/|a|$ on this class is $O(q3^{1-s})$. Thus (6) and (7) imply
that a missing frequency would force
$$
        |W_d(b)|\le (Cq)^{d+1}
              \big(3^{1-s}+3^{d+1-q/2}\big)
              \qquad (b\in I_q,\ |b|\le3^{s-1}/2).               \tag{8}
$$

## 3. Correlation of two Gauss factors on a short interval

We give the local estimate needed for the reverse bound. For
$0<\lambda<1/4$ put
$$
             A_n=\{1\le a\le3^{\lambda n}:3\nmid a\}.
$$
There is $\delta=\delta(\lambda)>0$ such that for all sufficiently
large n and any integers $b,b'$ with $v_3(b-b')\le n/4$,
$$
  \left|\frac1{|A_n|}\sum_{a\in A_n}
       \Gamma_n(a-3b)\overline{\Gamma_n(a-3b')}\right|
                                             \le 3^{-\delta n}.   \tag{9}
$$

### 3.1. Explicit phase

For a ternary unit x let $\sigma(x)\in\{1,-1\}$ be its residue
modulo three, and $\langle x\rangle=\sigma(x)x$. Write $\log_3^*$ for
the convergent ternary logarithm on $1+3\mathbb Z_3$ and put
$\alpha=3/\log_3^*4$, a ternary unit. For any primitive index a,
$$
      \chi_{n,a}(x)=\sigma(x)^a\,
             \mathrm e_n\big(\alpha a\log_3^*\langle x\rangle\big),
$$
as seen at $x=-1,4$. For $n\ge5$ we have
$$
 \Gamma_n(a)=\zeta_n(a\bmod6)\mathrm e_n(\Phi(a)),\qquad
 \Phi(a)=\alpha a\big(\log_3^*\langle-\alpha a\rangle-1\big),
                                                                    \tag{10}
$$
with constants $\zeta_n$ of modulus one.

In the Gauss sum substitute $x=-\alpha a y$ and factor out
$\sigma(-\alpha a)^a\mathrm e_n(\Phi(a))$. The remaining phase
argument is $\alpha a(\log_3^*\langle y\rangle-(y-1))$, with sign
$\sigma(y)^a$. Put $h=\lfloor n/2\rfloor$. Group y first modulo
$3^{n-h}$. Adding $3^{n-h}t$ changes the argument modulo $3^n$
by $\alpha a(1/y-1)3^{n-h}t$, by the logarithm series.
Only $y\equiv1\pmod{3^h}$ therefore contributes. Write $y=1+3^h t$.
For $n=2h$ the remaining sum is $3^h$. For $n=2h+1$ it is
$$
                   3^h\sum_{t\bmod3}\mathrm e_1(-\alpha a t^2/2).
$$
Indeed the terms of degree at least three in the series vanish
modulo $3^{2h+1}$ since $h\ge2$. Dividing by $3^{n/2}$ proves
(10), using the known modulus of $\Gamma_n(a)$.

### 3.2. Finite differences

Fix an integer $D\ge 8/\lambda$. Write
$$
       v=1+v_3(b-b'),\qquad K=\left\lfloor
                      \frac{n-v}{D+1/2}\right\rfloor .
$$
For large n, $K\asymp_D n$ and $K\le\lambda n/8$. Partition
$A_n$ into progressions $a=a_0+2\cdot3^K t$. On each progression
the factors $\zeta_n$ in (10) are constant. The coefficient of
$y^j$ for $j\ge2$ in
$\Phi(a_0-3b+y)-\Phi(a_0-3b'+y)$ is
$$
       \frac{\alpha(-1)^j}{j(j-1)}(B^{1-j}-{B'}^{1-j}),
                      \quad B=a_0-3b,\quad B'=a_0-3b' .
$$
It has ternary order $v-v_3(j)$, since $B/B'\equiv1\bmod3$
and powering by $j-1$ adds $v_3(j-1)$ to the order of
$B/B'-1$. This last fact follows by cubing and by the geometric
sum for powers prime to three.

After $y=2\cdot3^K t$, every term with $j>D$ vanishes modulo
$3^n$ for sufficiently large n. Indeed its order is
at least $v+jK-\log_3 j$, increasing in $j>D$, and
$n-v=(D+1/2)K+O_D(1)$.
The phase on the progression is thus $\mathrm e(P(t))$ for a
rational polynomial of degree D whose leading coefficient has
reduced denominator $3^w$, with
$$
                  w=n-v-DK+v_3(D)=K/2+O_D(1).
$$
The t interval has length $L\asymp 3^{\lambda n-K}$, in particular
$3^w/L$ is exponentially small in n.

For completeness, $D-1$ finite differences bound the
$2^{D-1}$-st power of the normalized sum by
$$
 C_D L^{1-D}\!
    \sum_{|h_1|,\ldots,|h_{D-1}|<L}
     \frac1L\left|\sum_{t\in I_h}
            \mathrm e(\Delta_{h_1}\cdots\Delta_{h_{D-1}}P(t))\right|,
$$
where $I_h$ is the intersection of the shifted intervals and
$\Delta_h P(t)=P(t+h)-P(t)$. This follows by expanding a squared
sum by shifts, then using Cauchy–Schwarz on the shifts before each
further expansion. The last phase is linear with slope
$D!h_1\cdots h_{D-1}$ times the leading coefficient. Unless
$3^w\mid D!h_1\cdots h_{D-1}$, the geometric sum has modulus at
most $3^w$. In the exceptional case at least one $h_i$ is divisible
by $3^{\lceil(w-v_3(D!))/(D-1)\rceil}$. The proportion of such
tuples is exponentially small in n for fixed D, counting zero
shifts too. Thus every progression has the desired exponential
saving, proving (9).

## 4. A coefficient too large for (8)

For every fixed $j\ge0$ and every $0<\epsilon<1/4$, for all
sufficiently large s there exists $a\in I_{s+j}^*$ with
$$
                   |a|\le3^{\epsilon s},\qquad
                 |W_j(a)|\ge3^{-\epsilon s}.                    \tag{11}
$$
This is immediate at $j=0$. Assume it at $j-1$, put $n=s+j$
and use (9) with $\lambda=\epsilon/3$. Choose a witness $b'$
for $j-1$ with exponent $\epsilon'<\min(\epsilon/3,\delta/3)$.
Average
$$
             \frac{W_j(a)}{u_n(a)}
                     \overline{\Gamma_n(a-3b')}
$$
over $A_n$, a subset of $I_n$ for large n. Formula (4) gives a
term $W_{j-1}(b')$ from $b=b'$. All terms with $v_3(b-b')\le n/4$
contribute at most $(Cn)^j 3^{-\delta n}$ in total, by (6)
and (9). For the remaining $b\ne b'$ use the bound one on
correlations. Since $|b'|\le3^{\epsilon' s}$, the sum of $1/|b|$
over these indices is $O(n3^{-n/4})$ by their spacing. Hence
their contribution too is $o(3^{-\epsilon' s})$, using (6) when
$j\ge2$. At $j=1$ there are no other indices.

The average has modulus at least $3^{-\epsilon' s}/2$. For some
$a\in A_n$ the same lower bound therefore holds for
$|W_j(a)/u_n(a)|$. The lower bound on $|u_n(a)|$ in (6) now
gives (11), since $\epsilon'+\lambda<\epsilon$ and j is fixed.

Use (11) with $j=d$ and $\epsilon=1/10$. It contradicts (8)
for all sufficiently large s, proving (1). No information about
an individual z was lost by averaging over c, since rationality
made the entire Galois orbit vanish at that same z under the
contrary hypothesis.

The estimates deteriorate with d. No bounded number of missing
modes is asserted. The time rank concerns the full period and
is compatible with the common negative-time gaps of ordinary
positive endpoints.

## 5. Finite controls

[check_gauss.py](check_gauss.py) with `--depth 7` uses exact
arithmetic in $\mathbb F_{17497}$ with a root of order $4374$.
It checks (10) for every primitive index at levels five through
seven, evaluating the quadratic sum explicitly, and checks 490
instances of (5) against the directly counted periods. The tests
of (5) use raw Gauss sums so that the square-root factors cancel
before reduction. They also include smaller starting depths.
These controls check the identities, with no assumption about
the asymptotic thresholds in (9) or (11).

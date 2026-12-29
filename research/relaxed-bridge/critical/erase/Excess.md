# Isolating the entire excess in the distinct count

**Explore · PROPOSED, source-qualified.** This uses
[Exceptional](../Exceptional.md), [Envelope](../Envelope.md)
and their inputs, as well as the cumulative interval estimate
of [Octaves §1][oct]. A large family of exceptional terminal
intervals contributes **on top of** the ordinary limiting law,
even if it moves over gap space with the date. We give the
full excess as one finite union. The formula tests a remaining
pointwise question. It does not give the required decay of the
exceptional contribution.

## 1. Formula

Use $K_m^b,S_m(g,\psi),S(g,\psi)$ as in Exceptional §1 and
write $S_m=S_m(1,1)$, $S=S(1,1)$. Here
$K_m^b(t)$ counts explanations of a real gap $0<t<b$ by
first visits to the fixed positive integer $b$ at shortcut
date $m$. A launch $x$ with $\tau_b(x)=m$ and grade $j$
explains the interval
$$
            [3^j2^{-m}(x-1),3^j2^{-m}x).
$$
Thus $S_m=\sqrt m\,|\{K_m^b>0\}|$, where bars denote Lebesgue
length. Endpoints can be ignored.

Take the same cutoff $L$ and set $\mathcal Y$ of last strict
record terminals with finite visits as there. Write
$l_y=\tau_b(y)$, $A_y=3^{Q_{l_y}(y)}2^{-l_y}$, and
$\mathcal S_{h,y}$ for the union of explanations from
[Envelope §1](../Envelope.md) by strict records ending at
$y$ at date $h$, including the empty record at zero.
Set
$$
      E_m=\bigcup_{\substack{y\in\mathcal Y\\m/2<l_y\le m}}
                       A_y\mathcal S_{m-l_y,y}.
$$
Our first claim is
$$
         \boxed{\qquad S_m=S+\sqrt m\,|E_m|+o(1).\qquad}         \tag{1}
$$

In particular the remainder is absolute, even on dates with
large excess. For bounded continuous $g$ and bounded Lipschitz
$\psi$ the same assertion is
$$
   S_m(g,\psi)= S(g,\psi)
          +\psi(0)\sqrt m\int_{E_m}g(t)\,dt+o(1).                \tag{2}
$$
Both formulas also hold with $g(t)=1/t$. The correction in
(1) can be computed up to $o(1)$ by a deterministic algorithm
taking $2^{o(m)}$ bit operations, with no rate assumed on the
finite first-visit times. A lower bound in §5 detects whole
octaves of delayed launches at once.

## 2. Split the explanations

Let $K_{\rm early},K_{\rm late}$ split $K_m^b$ by
$l_y\le m/2$ and $l_y>m/2$. Ignore the finitely many dates
arising from initial $x\le L$. By Exceptional (4) the late
support is exactly $E_m$. Put
$P_m=\{K_{\rm early}>0\}$. All gaps are bounded away from
zero uniformly at large dates by the simple path estimate
in [Support §1](../Support.md). In particular
$A_y\asymp_b1/y$, and all gaps from a particular $y$ are in
$$
                    I_y=A_y[y-C,y]                               \tag{3}
$$
for an absolute $C$, by the strict suffix bound in Envelope.
We use
$$
        \sum_{\substack{y\in\mathcal Y\\y>Y}}1/y
                         \ll Y^{-\eta}
$$
for a fixed $\eta>0$ by [Flux §4][flux], including nonunits.
Also
$$
                \int K_{\rm late}(t)\,dt=o(1) .                  \tag{4}
$$
Indeed for each such $y$ one record prefix date $m-l_y$ is
specified, and at that date the sum of $1/x$ is $O(1/y)$ by
Flux. Each explanation contributes length at most $b/x$.
Each fixed $y$ eventually leaves this sum.

The early count alone has the full limit
$$
  \sqrt m\int_{P_m}g(t)\psi(K_{\rm early}(t)/\sqrt m)\,dt
                             \longrightarrow S(g,\psi).           \tag{5}
$$
This follows by the proof of Exceptional §3, which we specify
for this cutoff. Tests vanishing near zero first follow by
[Dates (1)](../Dates.md), using (4) for Lipschitz tests.
The scaled length contributed by each early terminal $y$
is $O(1/y)$ by Envelope (1) and $m-l_y\ge m/2$.
Thus one can retain just finitely many terminals for upper
estimates on support. For each fixed terminal, the scaled
length of gaps with its multiplicity positive but at most
$\epsilon\sqrt m$ tends to zero as $m\to\infty$ and then
$\epsilon\downarrow0$ by Envelope §§5–6. Summing over the
fixed list bounds the small positive multiplicities in the
total count as well. This proves (5) by cutting off near
zero. The unbounded weight $1/t$ is harmless on this support.

## 3. Bounding overlap for many intervals at once

The crucial claim is
$$
                       \sqrt m\,|P_m\cap E_m|=o(1).               \tag{6}
$$
We give the scale argument since a nonatomic limiting measure
alone need not control a growing list of intervals. Use the
same finite-terminal and small-multiplicity truncations as in
§2. For each **fixed** early terminal $w$, put $d=m-l_w$
and let $K_w$ count its explanations at date $m$. It suffices
to show for the truncated union $E'_m$ specified below
$$
                             \int_{E'_m} K_w=o(1).                  \tag{7}
$$
Indeed the scaled length on $K_w>\epsilon\sqrt m$ in that
set is at most the integral divided by $\epsilon$. We can
also discard parts of $E_m$ of scaled length $o(1)$ already
in proving (6).

Choose a fixed integer $C_0$ with $C_0\eta>1/2$. Remove all
late intervals with $y>m^{C_0}$ by taking the union just
over $y\le m^{C_0}$. The part lost has scaled length at most
$O_b(\sqrt m\,m^{-C_0\eta})=o(1)$ by (3). Denote the smaller
union by $E'_m$.

### The incoming distribution on the early terminal

Use the notation of Octaves §1. At a strict record from $x$
ending at $w$ after $d$ steps of grade $j$, write
$$
        \lambda=3^j2^{-d},\qquad
        r=\log_2(\lambda x/w)\in[-C_1,0].
$$
Let $\nu_d$ be the measure at this fixed $w$ putting mass
$w/x$ at $r$ for every such launch, summed over grades. For
$1\le h\le d$ we have
$$
            \sup_s|(\nu_d-\nu_h)((-\infty,s])|
                                  \ll_A h^{-A}                    \tag{8}
$$
for any $A$. Indeed sum Octaves (2) over all grades and
telescope the resulting consecutive-date estimate, increasing
the input exponent.

For a union $U$ of at most $J$ intervals in $[-C_1,0]$ this
implies
$$
\nu_d(U)\ll_{w,A}
     (1+h)(|U|+J\,2^{-c_2 h})+J h^{-A},
      \qquad c_2=1-.55\log_2 3>0.                               \tag{9}
$$
To see this, (8) costs $O_A(J h^{-A})$ on disjoint intervals,
with either endpoint convention by taking limits. At date
$h$ and fixed grade the points $\lambda x$ are in a grid of
spacing $\lambda\le2^{-c_2 h}$. The corresponding weights
$w/x$ are $O(\lambda)$ on this compact log range.

Mapping $r$ to $w2^r$ costs a bounded factor at fixed $w$.
Counting grid points, followed by summing over the at most
$1+h$ grades, proves (9).

### Charge one octave of late integers

Write $Y=2^k$ and take all retained late $y\in[Y,2Y)$.
Cover their sets by (3), using at most $Y$ intervals of
total length $O_b(Y^{-\eta})$. Every early explanation from
$w$ meeting this cover has its upper endpoint
$A_w\lambda x=A_w w2^r$ within $O_w(2^{-c_2d})$ of the
cover. Its length $A_w\lambda$ is bounded by $A_w w/x$.
Pull the enlarged cover back to $[-C_1,0]$ in the $r$
coordinate. This gives at most $Y$ intervals of total length
$$
                    O_{w,b}(Y^{-\eta}+Y2^{-c_2 d}).
$$
The integral of $K_w$ over this octave's cover in gap space
is therefore at most $A_w$ times the $\nu_d$ mass of those
intervals.

Take $0<\zeta<\min(\eta,1/C_0)$ and $h=\lfloor Y^\zeta\rfloor$.
This is at most $d$ for large $m$ because $Y\le m^{C_0}$
and $w$ is fixed. Use (9) with $J=Y$ and $A>2/\zeta$.
The resulting integral is
$$
                            O_{w,b}(Y^{-c_3})                    \tag{10}
$$
for some $c_3>0$. The dyadic bound is summable and every
fixed octave eventually contains no late terminal. Thus
$\int_{E'_m} K_w=o(1)$ as required. Choosing the finite
early list first, then truncating its small multiplicities
with the stated iterated limits, proves (6).

Now the support of the full count has scaled length
$\sqrt m (|P_m|+|E_m|-|P_m\cap E_m|)$. Equations (5)–(6)
give (1).

For (2) pay (6) on the overlap. On the part of $E_m$
outside $P_m$, replacing $\psi(K_m^b/\sqrt m)$ by
$\psi(0)$ costs at most a constant times (4). This proves
(2), including the absolute error assertion.

## 4. A subexponential algorithm for the excess

Define a computable rational number
$$
       B_m=\sum_{\substack{y\in\mathcal Y,\ y\le m^{C_0}\\
                               m/2<l_y\le m}}\frac1y .
$$
It tends to zero by summability. It is enough to use the
following finite procedure with no oracle for membership in
$\mathcal Y$.

1. Scan the positive integers $L<y\le m^{C_0}$ through date
   $m$, stopping early at $b$. Keep those hitting at a date
   $l_y>m/2$ with no later strict record above $L$ after
   date zero through that hit. Any strict record above $L$
   after the hit is impossible, so this is exactly the list
   in $B_m$.
2. If the list is empty output zero. Otherwise keep only
   entries with $h=m-l_y\le m B_m$.
3. For each retained entry enumerate the inverse paths of
   length $h$ from $y$. Keep every integral strict record
   prefix, meaning that its **endpoint** is a strict record
   when read forward. Form the original launch intervals
   in §1 with the total grade including the suffix to $b$.
   Return $\sqrt m$ times their union length.

Step 1 and even exact rational summation take polynomial
bit cost in $m$ at this fixed $C_0$. Step 3 explores at
most $O(m^{C_0}2^{m B_m})$ tree nodes up to a constant,
with the empty record included. The intermediate states
have $O_b(m+\log m)$ bits. Sorting the interval endpoints
and taking their union adds only polynomial factors. All
endpoints have denominator dividing $2^m$ and the output
can retain the symbolic factor $\sqrt m$.

By Envelope (1) and Exceptional (4), step 2 loses at most
$$
              O\left(\sum_{y\text{ discarded}}
                        \frac1y\sqrt{\frac{m}{1+m-l_y}}\right)
               =O(\sqrt{B_m})
$$
in scaled length. The earlier polynomial size cutoff cost
$o(1)$ as shown in §3. Thus the output differs from $S_m-S$
by $o(1)$ in total, in $2^{o(m)}$ bit operations. The
claim is about approximating the **excess**. It gives no
effective rate and does not compute the limiting constant
$S$. In particular convergence of the outputs to zero is
equivalent to every-date convergence of the unweighted
distinct count. The same equivalence holds in each strong
$L^q$ mode on the dyadic date blocks of Exceptional.

## 5. Many terminals at one late date

For an integer $l\ge1$ define
$$
         D_l=\sup_{k\ge0}
           \sum_{\substack{2^k\le y<2^{k+1},\ y\in\mathcal Y\\
                                   3\nmid y,\ l_y=l}}\frac1y .
$$
There is a constant $c_b>0$ such that
$$
      S_{l+h}-S\ \ge\
                c_b\sqrt{\frac{l+h}{1+h}}\,D_l-o(1)
                   \qquad(0\le h<l),                             \tag{11}
$$
with the error tending to zero uniformly as $l\to\infty$.
For a fixed octave and $l$, $A_y\asymp_b 2^{-k}$ there.
Only boundedly many different slopes $A_y=3^j2^{-l}$
are possible. At each such slope the intervals $I_y$
of (3) overlap at most $O(1)$ times because $y$ is integral.
Hence the scaled union length from these terminals alone
is bounded below by a constant times the sum of their
scaled lengths. Each individual length has the lower
bound in (11) with $D_l$ replaced by $1/y$, by Envelope
(5) and Exceptional (4), using the unit condition. Apply
(1) and take the supremum over octaves.

In particular every-date convergence forces
$\sqrt l D_l\to0$. At $h=0$ the same conclusion holds
without the unit restriction since each empty record has
length one before multiplication by $A_y$. This is a
constraint on the combined reciprocal mass of all late
terminals in an octave. The use of a full octave is
independent of how many points in it satisfy the test.

## 6. Arithmetic checks

Run [check_excess.py](check_excess.py) with Python and assertions
enabled. At $b=1,L=256$ it compares full inverse rows with the
separate terminal scan through 4,096, at dates $24,30,36,39$.
The scan recovers all 8,271 late explanations from launches above
the cutoff across those four rows. At date 39 exact early and
late interval overlap is $1,270,302,912/2^{39}$. The script also
checks containment after the short-prefix restriction. These are
finite tests with a smaller scan bound. Neither the asymptotic
overlap estimate nor an error rate follows from the examples.

[flux]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/OCTAVES.md

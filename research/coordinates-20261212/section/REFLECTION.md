# Reading the inverse tree at an odd run in a reflected map

For any signed odd a write
$$
    T_a(x)=\begin{cases}
                x/2,&x\ {\rm even},\\
                (3x+a)/2,&x\ {\rm odd}.
            \end{cases}
$$
Write $E_n^a$ for the number of **even** departures up to time n,
excluding the arrival date. In this note $T=T_1$ and $U=T_{-1}$.
The results in §1 are finite theorems checked in
[Reflection.lean](Reflection.lean). Section 2 is a **proposed
written application** to the minimum-height coordinates of
[MINIMA](../horizon/MINIMA.md). No pressure estimate is required
for the application.

## 1. All inputs landing at the end of an odd run

Fix $a>0$ odd and $x=2^n b-a>0$. All n departures from x
are odd and $T_a^n x=3^n b-a$. For every $0\le k\le n$
there is a bijection
$$
 \boxed{\quad
 \{u:T_{-a}^n u=a,\ E_n^{-a}(u)=k\}
  \ \longrightarrow\
 \{y:T_a^n y=T_a^n x,\ E_n^a(y)=k\},
 \qquad u\longmapsto 3^k(x+a)-u .
 \quad}                                                        \tag{1}
$$
This holds on signed integers, and both sets are positive
automatically. In fact $a\le u\le2^ka$. To see the upper
bound, every predecessor of $z\ge a$ is at least a. An odd
predecessor is at most z and an even predecessor is $2z$.
Thus the image of (1) is positive as well.

More generally for $B,u\in\mathbb Z$ the two starts
$2^n B-u$ under $T_a$ and u under $T_{-a}$ have the **same**
departure parities through n, and
$$
             T_a^n(2^n B-u)=3^{n-E_n^{-a}(u)} B-T_{-a}^n u.      \tag{2}
$$
Each step preserves the reflected form, multiplying B by
three at odd departures and retaining it at even ones.
Use $B=3^k b$ to get (1), including its inverse by the same
subtraction. The initial odd run also follows from (2) at
$u=a$ with $B=b$ since $T_{-a}(a)=a$.

For $a=1$ define $\mathcal A_k$ as the set of positive integers
first reaching 1 under U after exactly k even departures.
Then $\mathcal A_0=\{1\}$. Every such first arrival is within
$4k$ steps, so the left set in (1) is already $\mathcal A_k$
for **all** $n\ge4k$. Indeed while u is positive and not yet
one, an odd step has $Uu\ge4u/3$ and hence $(Uu)^3\ge2u^3$.
An even step divides the cube by eight. Thus at first arrival j
we have $2^j u^3\le16^k$. A version for every signed u with
$U^n u\ne1$ is
$$
                 2^n |u|^3\le16^{E_n^{-1}(u)}|U^n u|^3.         \tag{3}
$$
In particular, whenever
$$
     n\ge12k+12,\qquad E_n^{-1}(u)\le k,\qquad |U^n u|\le4\cdot3^k
$$
one must have $U^n u=1$. The origin would use n even departures.
Every other nonhit contradicts (3). This last implication is
the Lean theorem **capture**.

The [finite check](test_reflection.py) constructs the two entire
inverse layers independently for five positive odd values of a.
It also computes the first-arrival sequence for $a=1$. To obtain
$\mathcal A_{k+1}$ from $\mathcal A_k$, take every $2u$ for
$u\in\mathcal A_k$ and all its successive legal odd predecessors
$v\mapsto(2v+1)/3$. These strictly decrease above one.
The deterministic forward path recovers the decomposition at its
first even departure.

## 2. A convolution at the fastest possible minimum growth

Suppose there is a nonrepeating ordinary positive trajectory.
Use the rows $R_t$, corrected heights $\xi$, row minima $H_t$ and
counts $N_t(k)$ of MINIMA. In particular row membership means
meeting the reference orbit at equal future dates after the
indicated time shift. A member of grade k in row t has
$\xi(y)=3^k H_t$. The next minimum is either $3H_t/2$ (a rise)
or $H_t/2$ (a fall). Let K be any nonnegative integer,
$n=12K+12$. Suppose

* the n moves of the minimum starting at t are all rises,
* among the first i moves starting at $t+n$, for every $i\ge1$,
  at most $i/8$ are falls.

There is a unique minimum representative m at t. Define a
sequence of zeros and ones indexed by $0\le r\le K$:
$$
            B_t(r)=1_{\{3^r(m+1)-1\in R_t\}} .
$$
Then for all $0\le k\le K$,
$$
 \boxed{\quad
     N_t(k)=\sum_{e=0}^k |\mathcal A_e|\, B_t(k-e) .\quad}        \tag{4}
$$
In fact the grade-k starts themselves are exactly
$$
             3^k(m+1)-u,\quad
           u\in\mathcal A_e,\quad e\le k,\quad B_t(k-e)=1.       \tag{5}
$$
Here $B_t(0)=1$. Membership at the higher vertical translates
is a separate condition. In contrast to the finite target in
(1), the eventual meeting time has **no** bound in the definition
of the rows.

**Proof.** Take any minimum representative m. By the exact height
updates it makes n odd moves, each time to another minimum. Thus
$m+1=2^n b$ with b integral, and $m'=T^n m=3^n b-1$.
At $t+n$, a representative z of grade l satisfies
$$
      0\le\xi(z)-z
       =\tfrac13\sum_{i\ge0:\ T^i z\ {\rm odd}}
                 \frac{\xi(z)}{\xi(T^i z)}
       \le \frac{3^l}{3}\sum_{i\ge0}(2/3^{7/8})^i
       <2\cdot 3^l .                                             \tag{6}
$$
The identity is the telescoping one in MINIMA (9).
The denominator is at least the minimum at that date, which
has risen at least $7i/8$ times. In particular
$0\le H_{t+n}-m'<2$.

Take a grade-k start y at t and let e be the number of even
departures through n. Its grade at $t+n$ is $l=k-e\ge0$.
Put $u=3^k(m+1)-y$, initially a signed integer. By (2),
$$
        E_n^{-1}(u)=e,\qquad
        U^n u=3^l(m'+1)-T^n y .
$$
Apply (6) to $m'$ and to $T^n y$. The last expression has
absolute value at most $3\cdot 3^l$, so capture forces
$U^n u=1$. Thus $u\in\mathcal A_e$ as one is fixed and odd.
At $k=0$ this proves uniqueness of m.

Conversely for $u\in\mathcal A_e$, $0\le e\le k$, the start
in (5) is positive, and $U^n u=1$ by the deadline. Its ordinary
image at n is exactly $3^{k-e}(m'+1)-1$. This is also the
n-step image of $3^{k-e}(m+1)-1$ by (2) at 1.
Hence that bit $B_t(k-e)$ tests precisely the required row.
To check the grade, if $3^r(m+1)-1$ is in the row its
height relative to m is an integral power of three. It makes n
odd moves, so the ratio is unchanged at $t+n$. We must identify
the exponent, since membership alone does not formally prescribe it.

Write $j\ge0$ for that exponent. At $t+n$ apply (6) to the
image of the translate. This gives
$$
      3^j(m'-2)<3^r(m'+1)-1\le3^j(m'+2).
$$
Since $m'\ge3^n-1>10$, this forces $j=r$.
The actual start in (5) therefore has grade $r+e=k$.
Distinct choices of u give distinct starts, and the sets
$\mathcal A_e$ are disjoint. This proves (4).

### Frequency of the hypothesis

If the minimum clock has asymptotic rise frequency one,
then for each fixed K these conclusions hold at a set of dates
of natural density one. A fixed run of length n contains a fall
at only a density-zero set of starting dates. For the second
condition, up to M the number of bad starting dates is
$o(M)$ as well. For M large, an interval starting before M
and witnessing more than one fall in eight must end before
$2M$, by zero density of falls. Select the earliest bad date,
take its witnessing interval, then the next uncovered bad date
and repeat. The intervals are disjoint and cover the bad dates,
and their total length is at most eight times the number of
falls before $2M$. Shifting the starting dates by n does not
affect the conclusion.

Thus (4) describes every fixed initial group of grades at almost
all dates in that regime. It does not identify the entire sequence
$B_t$ or rule out that growth regime. It assumes a statement about
the minima, which cannot be replaced here by a frequency assumption
on the reference trajectory alone.

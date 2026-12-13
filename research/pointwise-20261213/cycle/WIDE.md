# Odd visits above five times the minimum

**PROPOSED written proof with integer replay.** Let $s$ be the minimum
and $p$ the number of distinct odd states in a primitive positive odd
cycle, as in [FINITE](FINITE.md). For $z=\log_2s$ we obtain

| Range of $z$ | States counted | Lower bound |
|---|---|---|
| $768\le z\le8192$ | $x_i>128s/27$ | $>p/4096$ |
| $2048\le z\le4096$ | $x_i>5s$ | $>p/32768$ |
| $4096\le z\le65536$ | $x_i>81s/16$ | $>p/131072$ |

The counted visits may have arbitrary height. These ranges join
[the large-height argument](../energy/README.md) and
[its mixed-group extension](../energy/EXTEND.md). We specify an initial
phase and count the two end segments directly modulo different powers.
The middle segments use exact integer sums followed by lattice bounds.

Fix a row. Call a date marked when $x_i$ exceeds its threshold. Write
$p/D_0$ for the claimed bound and assume failure on $2^a\le s\le 2^b$.
Use the physical angles, folded
labels and discrepancy $\eta=10^{-8}$ of FINITE. Its **upper** drift
bound $0<A/p-\gamma<7/(20s)$ uses only $c_i\le4$, so still holds.
Start with $H_a=2^a$. If $p^2<2^a$, Legendre's criterion makes
$A/p$ in reduced form an upper convergent $h/q$. The checker takes
the minimum of $H_a$ and all $q^2<2^a$ with
$20\cdot 2^a(hy-qX)\le7qy$ for upper convergents. Hence $p^2\ge H_a$.
Here $x/y\le\gamma\le X/y$ are the adjacent dyadics of
[clock_bound.py](../energy/clock_bound.py). Euclidean division on
both endpoints checks common quotients through the denominator
cutoff. On the upper steps the second remainder is exactly $hy-qX$.

## Launch arc

Choose $P/Q=1054/665$ or $50508/31867$, $t\in\{0,21,68,45\}$.
Start in the phase interval of width $w$ immediately to the right of
$2-\gamma+(t+e)/Q$, with $e=0.09$ in row two and zero elsewhere.
Through $n+1$ steps the cumulative floors are
$$
 B_i=2+\lfloor((i-1)P+t)/Q\rfloor .
$$
Indeed $B_0=0$, $P/Q<\gamma$, and for $i\ge1$ the extra displacement
is nonnegative and less than $1/Q$. The script checks
$e+Qw+n(Q(G+2)/S-P)<1$ with $G,S$ from FINITE. The spare $1/S$
per step covers all $n+1$ positive corrections. The script checks
that $n$ complete departures consist of groups $21212$ and $2121212$,
with winding two also at $n$. Use level two of [BLOCKS](../energy/BLOCKS.md)
on each group, allowing tag one only at its first two ones.
This follows directly from the preceding $1212$ at the third one.
The endpoint has even tag when unmarked.

In the first two rows $Q=665$. For the second one of a group beginning
at $u$, the actual phase is at least
$$
  \big( ((u+2)P+t)\bmod Q\big)/Q+e/Q ,
$$
where the remainder is taken before adding $e$. Omit tag one there
when the remainder reaches 163 or 214 in rows one and two respectively.
Indeed $\log_2(32/27)=5-3\gamma<163/665$ and
$\log_2(5/4)<214.09/665$ by the integer power test. This direct
phase test handles the full threshold without subtracting a constant.

A marked date spoils at most $m$ candidate launches in the arc,
counting offsets $0,\ldots,n$. For $Q=665$ use
$m=1+\lfloor n/665\rfloor$. Here $w\le0.962/665$ and any 665
successive phases are more widely separated. For $Q=31867$ use
$w=10^{-5}$ and $m=1$, checking separation through 56000 offsets.
Both tests compare $\|iG/S\|-2i/S$ with the width bound.

Require unmarked endpoints and at most $J$ marked dates per launch.
Give each marked endpoint incidence weight $J+1$, and each interior
incidence weight one. Each rejected candidate has weight at least
$J+1$, while each mark costs at most $m+2J$. Thus at least
$p(w-\eta-(m+2J)/(D_0(J+1)))$ launches remain. Group these by the
positions and original grades of marks. As in [BLOCKS §3](../energy/BLOCKS.md),
each marked run of length $j$ costs at most $4^j$ grade lists.
Replace marked tags by two. The allowed transitions persist, and
subtracting two recurrences within one group cancels all replacements.
Some group therefore contains at least $pC$ launches with
$$
 C=\frac{w-\eta-(m+2J)/(D_0(J+1))}
            {\sum_{j=0}^{J}\binom nj4^j}.
$$
Their initial labels lie in an interval of diameter at most
$$
 d=\frac{16\cdot0.694\cdot 2^b w}{3(1-0.694(t+1)/Q)}
$$
by the derivative of $4s2^\theta$, $e+Qw<1$ and $e^u\le1/(1-u)$.

## Four segments

Use the disjoint tent estimate of FINITE with $K=B_n+1$,
$R=\lfloor kd/2\rfloor$, $k>1$. The checker verifies $2R+2<2^K$.
Within this group all launch residues share a translation by the
replacement argument of [the large-height proof](../energy/README.md).
A word fixes at most one launch. The upper bound on launches is
$k(\prod_i E_i)^{1/4}/(k-1)$, where segment $[u,v)$ counts signed
quadruples satisfying
$$
 D+3^v y'\equiv0\pmod{2^{K-B_u}},\qquad
 |y'|\le\lfloor R/2^{B_u}\rfloor .
$$
On the first segment $|D|\le4v3^v$ by the digit bound in the
large-height argument, and $(R+4v)3^v<2^K$. Hence $3^v\mid D$.
On the last segment the script requires $y'=0$, so
$2^{B_v-B_u}\mid D$. On each middle segment multiply the maximum
exact multiplicity by a lattice bound. Use the scaled rectangle
of FINITE with exact diameter from concatenating twice the maximum
digit differences of the groups. The two columns from
[descend](../energy/lists.py) have determinant $\pm1$.
Applying $(q,a')\mapsto (R'(qr-Ma'),D_*q)$ to them gives a basis
in scaled coordinates, where $R'=\lfloor R/2^{B_u}\rfloor>0$,
$M=2^{K-B_u}$, $r=3^v\bmod M$ and $D_*=\max |D|$.
Count the entire coefficient rectangle by the inverse matrix as in FINITE.

For clarity, use $h_W=2^{\sum b_i}$ and $m_W=3^{|W|}$ from BLOCKS.
Its recurrence for $H_W(j)=\#\{D_W=h_W j\}$ also works for
$D_W\equiv h_W j\pmod{m_W}$, with empty count one at every index.
Indeed appending $V$ forces $D_V=h_Vj-m_Vt'$ and the old congruence
at $t'$. For residues modulo $h_W$ reverse the group order and swap
$h,m$, by $D_{VU}=m_U D_V+h_V D_U$. All three count functions are
even and maximal at zero by autocorrelation. For $|t'|\ge24$ the
transfer therefore uses the bound at zero. The script multiplies
these nonnegative matrices in batches and rounds each entry upward
after rescaling by powers of two. Finally it checks
$k^4\prod E_i<(k-1)^4C^4H_a^2$ on contiguous slabs, a contradiction.

Run `python -B check_wide.py` with Python 3.10+, gmpy2 2.3.x and
python-flint 0.9.x. No large-height lattice receipts are needed.

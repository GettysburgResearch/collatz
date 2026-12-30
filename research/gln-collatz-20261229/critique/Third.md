# One fixed real band detects periodic integer addresses

**Explore · PROPOSED.** This strengthens [Threshold](Threshold.md).
For the shortcut $T(2x)=x$, $T(2x+1)=3x+2$, we obtain the
following effective inequality on ordinary simple paths.
$$
 \boxed{
     \prod_{i<t,\ x_i\text{ odd}}\frac{3x_i}{3x_i+1}>.6676>2/3
       \qquad (x_i\ge2,\ x_{i+1}=Tx_i).}                        \tag{C60}
$$
Here all vertices through $x_t$ are distinct. The product is
the nominal linear endpoint $x_0 3^{Q_t}/2^t$ divided by the
true endpoint $x_t$, with $Q_t$ odd departures. For first
arrival at 1 from above the same bound holds, since the last
step from 2 is even.

The proof of (C60) depends only on [Packing](Packing.md)
and two finite checks below. A source-qualified consequence
for the trit fibres of [PR 246, Diagonal][diag] is
$$
 \boxed{\quad y\text{ periodic}\quad\Longleftrightarrow\quad
           \mathcal F^y([y/3,y/2])>0.\quad}                      \tag{C61}
$$
For the standard cycle the reciprocal mass in this single
band gives the density of convergence exactly. No lower
bound proving that density equals one has been obtained.

## 1. Three height ranges

For a path consisting of sites $x\ge2^{34}$ improve (C51)
to $.17819$ for the log correction, and retain the assertion
for unions of disjoint high cycles. Use the very same
calculation (C53)–(C56) with the following changes.

* For $H\ge30$ take $[15\cdot2^H,30\cdot2^H)$ as the
  successive octaves, using only the sites above the floor.
  Thus the harmonic weight in each residue after excluding
  multiples of three is bounded by $2^{-H}$ times
  $\max_d\sum_{15\le r<30,\ r\not\equiv d\ (3)}1/r
     =1094393/2257200$. In the terminal error, a date with
  $s<H$ remaining steps now has
  $u_t\le \min(2^{-34},2^{-s-4})$. Its sum over all $s$
  is still at most $36\cdot2^{-34}$.
* In the integration check take the finer grid $q=1024$.
  The same argument and 150 dates give
  $\sum_{x\text{ odd}}1/(3x)<178188822/10^9$,
  including the first and terminal allowances.

Apply this to the **initial segment of sources** before
reaching below $2^{34}$. It includes any last high departure.
The remaining argument only needs to treat a path starting
below $2^{34}$.

For each $2^{24}\le x<2^{34}$, the second check below finds
a drop to at most $x/2$ within $31\cdot18$ steps. Repeat from
that first halving in size until the path ends or the new
start falls below $2^{24}$. In a block with initial value
$x$, the sources before the drop are all above $x/2$.
They can go above $2^{34}$ without affecting this estimate.
The successive block starts decrease by a factor at least
two. Thus the middle log correction is at most
$$
          \frac{4\cdot31\cdot18}{3\cdot2^{24}}
                           =\frac{93}{2097152}.
$$
This works for a last incomplete block as well.

Below $2^{24}$ the finite computation gives product
greater than $.7979$ through the first visit to 2.
Any earlier stopping date has at least this product, and
the path cannot continue beyond that visit while avoiding
1. Multiplying by the exponential of the negative upper
bounds for the two preceding segments gives (C60).

## 2. Reproduction and scope of the checks

Run from this directory with assertions enabled in Python.
The C++ executable may instead be built in a temporary directory.

```sh
python3 -B check_third.py
c++ -std=c++17 -O3 half.cpp -o half
./half
```

[check_third.py](check_third.py) uses exact integer and rational
arithmetic, [check_packing.py](check_packing.py), and a cubic
Taylor lower on the exponential for the two costs combined.
It gives the high and middle bounds in §1 and final product
above $667608281/10^9$ using the input $.7979$ and 31 blocks.
The independent [half.cpp](half.cpp) run must establish both
those inputs.

The low part of the C++ check tabulates a lower numerator
with denominator $2^{32}$. Initialize $m(2)=2^{32}$. For each
$i=3,\ldots,2^{24}-1$ run to a smaller positive $x$. Update
a numerator $w$ initialized at $2^{32}$ on each odd source
$v$ by subtracting $\lceil w/(3v+1)\rceil$. This rounds the
multiplication by $3v/(3v+1)$ downward. Take
$m(i)=\lfloor w m(x)/2^{32}\rfloor$. The case of $w=2^{32}$
is handled separately to avoid overflow. The check returns
failure on a missing strict descent in 1,024 steps, any
unsupported arithmetic or a lower bound too small. The
minimum numerator found was 3,427,358,415.

The high part uses the block principle of
[the earlier floor check](../counts/floor.cpp), now
with a stronger drop. With $Q=2^{18}$ the first 18 parities
are determined by $r=x\bmod Q$. Thus
$$
        T^{18}(Qj+r)=s_r j+b_r
$$
where $s_r=3^{Q_{18}(r)}$ and $b_r=T^{18}r$.
The table can be built without overflow since these paths
start below $2^{18}$ and have at most 18 shortcut steps.
Even launches already halve. For each odd residue evaluate
each prefix at the **smallest** launch $2^{24}+r$. If the
result is at most half this launch and the slope with
respect to $j$ is at most $Q/2$, every larger launch in
that class also halves by then. The prefix slope starts at
$Q$ and is updated by multiplying by $3^e/2$ at each step,
an integer through the 18 steps. For every remaining launch
the code uses the exact 18-step tables, checking the
multiplication and addition before each update. It returns
failure on overflow or a missing halving in the search limit.
The run retained 19,308 residues, checked 1,264,133,376
launches in those classes and used at most 31 blocks.
The **observed maximum** matters to §1 in addition to the
exit code.

## 3. A band and a geometric rate in the moment order

For a positive integer $y$ let $\mathcal F^y$ be the weak
limit of the finite trit fibres $M_n^y$ in Threshold §2.
Use the results and notation of Diagonal §§2–4.
Each finite-path term has additive coordinate $Z$ and
residual $r=1-Z/y$ equal to the correction product along its
path. For a nonperiodic $y$ every arrival is simple, so
(C60) puts all the mass at $r\ge.6676$. For a periodic $y$
the same support holds for the **first-entry** measure
$E_y$ of Diagonal (11), by simple paths through their
first arrival. Therefore the band in (C61), corresponding
to $1/2\le r\le2/3$, sees no nonperiodic address.

Suppose now $y$ lies on a cycle with $p$ steps, $q$ odd
departures and $P=p\log 2-q\log3$. Put $a=e^{-P}$, the lap
multiplier. For the standard cycle $a=3/4$. For any other
cycle the height check of §2 forces all its vertices to be
at least $2^{34}$, so $P<.17819$ by §1 and
$3/4<a<1$. Write $d_C$ for the positive natural density of
its basin and $\nu=\log2-(\log3)/2$. Diagonal (11)–(12)
give
$$
 \int \frac{dE_y(Z)}{y-Z}=\nu d_C,\qquad
 \int f(r)\frac{d\mathcal F^y(Z)}{y-Z}
       =\int\sum_{j\ge0}f(a^j r)\frac{dE_y(Z)}{y-Z}              \tag{C62}
$$
for nonnegative tests on the residual, using $r=1-Z/y$
inside the respective integrals. Iterating the one-lap
identity gives this formula since the lap scales both
the residual and the measure by $a$. These measures have
no atoms by Diagonal §2.

Every $r\ge.6676$ enters the interval $(1/2,2/3]$ under
successive multiplications by $a\ge3/4$. The number of
entries is between $\lfloor\log(4/3)/P\rfloor$ and
$\lceil\log(4/3)/P\rceil$, by taking logarithms, and
is exactly one when $a=3/4$. Thus (C61) follows, with
the quantitative estimate
$$
 \left\lfloor\frac{\log(4/3)}P\right\rfloor\nu d_C
  \le \int_{[y/3,y/2]}\frac{d\mathcal F^y(Z)}{y-Z}
  \le \left\lceil\frac{\log(4/3)}P\right\rceil\nu d_C.          \tag{C63}
$$
The band is fixed in the relative coordinate even when
one does not know the cycle.

For $y=1,2$ this gives the successive lower bounds
$$
 b'_l=\frac{3}{2\nu y}\sum_{j=0}^l
     \int_{[y/3,y/2]}\left(\frac{3Z/y-1}2\right)^j
                                     \,d\mathcal F^y(Z),\qquad
             b'_l\le d_1\le\frac{b'_l}{1-4^{-l-1}} .             \tag{C64}
$$
Indeed $0\le (3Z/y-1)/2\le1/4$ on this band. There is
no reciprocal singularity in the test. Each fixed moment
is a limit on the finite trit fibres since the endpoints
have zero limiting mass. As in Threshold this supplies
$(2b'_l-1)_+$ as a lower bound on [Components (2)](../cutoff/Components.md)
at $t=2$. The geometric rate here concerns $l$ only.
There is no bound close to one for these limiting moments,
nor is a finite sample being substituted for their limit.

For comparison, in Threshold (C58) one may replace $.48$
by $1/3$ directly from (C60). Also the successive standard
cycle first-entry layers have no overlaps beyond adjacent
ones since $(3/4)^2<.6676$. By contrast the nonstandard
lap can be arbitrarily close to one as far as the proved
inequalities go.

## 4. Comparison with the larger floor in PR 237

[PR 237, Ceiling][ceil] has a related correction argument.
There the large height is $4374\cdot2^{53}>2^{65}$ and the
high log bound is $.058$. Its extension below that floor
to give a total below $.284$ assumes an **external bound on
unshortened delay**. Neither that input nor the existence of
a verified floor far above $2^{34}$ is needed for (C60)–(C64).

For direct comparison, the same elementary integration here
gives a high log correction
$$
                    <.039774\qquad (x\ge2^{65}) .
$$
Use the octaves of §1 from $H=61$ onwards and $B=2^{65}$
in (C55). A terminal omission with $s$ remaining steps
has weight $u\le\min(2^{-65},2^{-s-4})$. The first and
terminal allowances together fit inside $8\cdot80/2^{65}$.
The extra calculation in `check_third.py` uses the same
$q=1024$ grid and 150 dates. This bound on a simple segment
or a union of disjoint high cycles has no external assumption.

**Conditionally**, if every start below $2^{65}$ reaches 1
in at most 2480 unshortened steps, then every first arrival
at 1 from above has total log correction less than $.266$.
After first entry below $2^{65}$ there are at most 2480
shortcut steps. Those until first falling below $2^{24}$
cost at most $2480/(3\cdot2^{24})$. Then use the $.7979$
low product from §2. To compare to $e^{-.266}$ the checker
uses a cubic lower for the exponential at the positive
remaining gap. The assumption follows from the delay input
used in Ceiling but is **not checked here**. In particular
the conclusions of §§1–3 do not claim the stronger global
separation $U>3/4$ of this conditional calculation.

[ceil]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/CEILING.md
[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md

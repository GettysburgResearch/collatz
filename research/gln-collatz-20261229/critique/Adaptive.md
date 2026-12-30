# A high correction budget from six trits of local data

**Explore · PROPOSED · elementary with a finite certificate.**
Use $T(x)=(3^e x+e)/2$ where $e=x\bmod2$. Put
$$
              B=3645\cdot2^{35}=125241246351360 .
$$
On any finite or infinite simple segment of positive
**sources** at least B, all prime to three,
$$
   \boxed{\displaystyle
      \sum_{x\ {\rm odd}}\log(1+1/(3x))
       \le \sum_{x\ {\rm odd}}\frac1{3x}<.060426.}               \tag{C75}
$$
This applies to a segment just before the first drop below
B, including the departure causing that drop. It also applies
to a union of pairwise disjoint cycles and infinite simple
rays above B whose vertices are prime to three. The proof
has no computational input below B.

The threshold is adapted to the current trits. The general
approach of [Packing](Packing.md) still gives a short
certificate. The trit adaptation makes the height where the
estimate is useful considerably smaller. [PR 237, Ceiling][ceil]
also uses trits, there for a backward comparison followed by
a separate calendar test at a much larger height.

## 1. Adaptive charging

Take the units $y$ modulo $M=3^6=729$. Use the integer table
in [adaptive.cpp](adaptive.cpp), in increasing order of y,
to set $c(y)=\texttt{table}[\text{index of }y]/1024$. The
only size conditions needed are $2<c(y)<64$.

For a source $x_t$ write $u_t=1/x_t$, $e_t=x_t\bmod2$,
$y_t=x_t\bmod M$ and $c_t=c(y_t)$. As in (C53), set
$$
 v_t=\sup_{j\ge t}\left(c_j u_j-\sum_{i=t}^{j-1}e_i u_i\right),
 \qquad
 d_t=v_t-v_{t+1}+e_tu_t=((c_t+e_t)u_t-v_{t+1})_+ .
$$
Use the available dates in the supremum, with zero after
the terminal date, and repeat a cycle for this definition.
The sum of charges $d_t$ bounds $\sum_t e_tu_t$ by telescoping.
On infinite simple rays the endpoint term vanishes. On a
cycle the potential is periodic.

For at least H further steps, $H\ge1$, put $r_i=u_{t+i}/u_t$.
The normalized charge is at most
$$
     \left(\min_{1\le j\le H}
       \left(c_t+\sum_{0\le i<j}e_{t+i}r_i-c_{t+j}r_j\right)
     \right)_+\le c_t .                                           \tag{C76}
$$
The last inequality already follows at $j=1$ using
$c_{t+1}>2$, $r_1\ge2/(3+1/B)$. To test whether this bound
is above $a\in[0,c_t]$, start $z=c_t-a$, $y=y_t$. Evolve
the pair by each bit e using
$$
   y'=(3^e y+e)/2\bmod M,\qquad
   z'=\begin{cases} z/2 & e=0,\\
                    (3+1/B)(z+1)/2 & e=1 .
       \end{cases}
$$
Require $z'>c(y')$ after each step. Indeed if (C76) is above
a, the exact process with $3+u_{t+i}$ at the odd steps has
value $(c_t-a+\sum_{i<j}e_{t+i}r_i)/r_j>c_{t+j}$ at each
date j. The displayed update dominates it by monotonicity.

For initial unit y integrate the probability of survival
through H fair independent bits over $z\in[0,c(y)]$.
Denote the **average** of these integrals over y by $Z_H$.
The integral of the survival indicator on the particular
word from $x_t$ bounds $d_t/u_t$.

## 2. The harmonic weight and terminal dates

Use the octaves
$$
     [5M\cdot2^H,10M\cdot2^H),\qquad H\ge35.
$$
At fixed H and fixed parity word, x has one specified residue
modulo $2^H$ by the parity bijection. Fixing also y modulo M
gives one residue modulo $M2^H$. Thus the total reciprocal
weight of all such starts in this octave is at most
$$
             \frac{1}{M2^H}\sum_{i=5}^9\frac1i
                =\frac{1879}{2520M2^H}.
$$
The same bound holds for the union assertion since no source
is repeated. Summing (C76) via its survival integral, over the
486 trit units and all parity words, gives a charge bound
$(2/3)(1879/2520)Z_H$ on dates covered by that test.

At an omitted date with only s remaining steps one has
$H>s$ and $u_t\le \min(B^{-1},2^{34-s}/B)$. Summing this
over $s\ge0$ costs less than $50/B$ and $d_t/u_t<65$.
No date is omitted in the disjoint union assertion. It
suffices therefore to check
$$
          \frac{2}{9}\frac{1879}{2520}\sum_{H\ge35}Z_H
                     +\frac{65\cdot50}{3B}<.060426 .             \tag{C77}
$$

## 3. Finite upper integration

Run with a C++17 compiler providing unsigned 128-bit arithmetic
and the count-leading-zeros builtin, for example GCC.

```sh
c++ -std=c++17 -O3 adaptive.cpp -o adaptive
./adaptive
```

The checker uses only integer arithmetic. It reported

```text
integrated bound 199545254377871152 / 547187354725515264, tail units 60805176236
PASS high log correction < 60426/10^6
```

Here is how to verify the bound. Put $q=1024$, measure z
in units $1/q$ and split each initial interval into cells
of width $1/q$. Use right endpoints, rounding up to the
next grid site on initialization and after each update.
Grid indices below $2q$ represent themselves. For
$i=(h+1)q+j$, $0\le j<q$, $h\ge1$, the represented value
is $(q+j)2^h$ in grid units. These values stop just below
$q2^{31}$. The function `encode` rounds up to this grid,
permitting an index outside if needed. The even and odd
updates at an integer grid value r first take the integer
uppers
$$
            \left\lfloor\frac{r+1}2\right\rfloor,\qquad
            \left\lfloor\frac{3(r+q)+2}2\right\rfloor.
$$
The odd upper works since $(r+q)/B<1$. On-grid transitions
at or below the next threshold are killed. Off-grid high
transitions pay the uniform tail below.

Each initial cell receives $2^{40}$ units of mass. The
checker sends half the mass, rounded up, to each successor.
All this can only increase the survival totals. It counts
dates 35 through 320, plus the two kinds of tails in §4,
with common denominator $486q2^{40}$. The destination indices
fit in 32 bits, the initialization is bounded by $64q2^{40}$
per site, and the remaining 64-bit additions of masses are
checked. Even packing all sites at maximum 64-bit mass on
every date gives less than $2^{110}$ in the 128-bit accumulators
after the tail allowance. The final cap in the code ensures
the integer cross products fit, and reserves $10^{-7}$ of
(C77) for the terminal allowance.

For reproducibility the table itself is the certificate.
It was found by approximate minimization of the accumulated
survival. One can propagate the cumulative mass below level
z by evaluating the previous functions at $2z$ and $2z/3-1$
on the appropriate trit rows, averaging and subtracting the
mass at the killing threshold on each new row. We interpolated
those functions and differentiated this finite recursion to
choose trial thresholds. No correctness, convergence or
optimality of the numerical search is needed.

## 4. Tail bound

In the unrounded upper process at $z>7$ the expected change
of $\log_2 z$ is at most
$$
         -1+\tfrac12\log_2((3+1/B)(8/7))<-1/10.
$$
Hence the expected time to $z\le7$, ignoring killing, is
at most $10\log_2(2z/7)$ by the stopped drift proof of
Packing §3. From $z\le7$, two consecutive even bits kill
the process since $7/4<2$. Otherwise after two bits the
value is below 20, and return to $z\le7$ costs at most
30 further steps in expectation. Repeat these attempts
on every surviving return. The probability of needing
the next attempt is at most $3/4$ conditionally, so the
total expected time to killing from $z\le7$ is at most
$4(2+30)=128$.

The actual next value from any rounded site below $2^{31}$
is below $2^{32}$. The expected number of surviving dates
from there, **including the current date**, is less than
$1+320+128<512$. This bounds all future charges at the
first off-grid high transition, and also suffices from any
survivor at date 320. The latter date is already counted
in the main sum. The checker multiplies the combined mass
of these two tails by 512. Thus the tail argument requires
no negative drift assertion about rounded paths.

[ceil]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/CEILING.md

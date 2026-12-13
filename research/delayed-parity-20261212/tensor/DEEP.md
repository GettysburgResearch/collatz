# A deeper binary difference calculation

**PROPOSED improvement with an integer certificate.** In
[GAPS (1)](GAPS.md) one can use
$$
               C=100,\qquad g=0.08911
$$
with the same $\epsilon=10^{-7}$. In particular the results
of [FLOOR (1)–(2)](../slopes/FLOOR.md) hold with
$\eta=0.08911$ by using this barrier in its §1. The same
argument there only needs n a fixed multiple of the binary
length and the indicated positive slack. For example
$$
  \#\{1\le x\le X:\ \min_{j\ge0}T^jx\ge m\}
                                  \ll X m^{-0.08911},
$$
and any simple trajectory has $O(Y^{0.91089})$ states in
any interval of length Y. Use the shortcut map and the
same assumptions, including the classical Subspace Theorem
in the separation step and Tao's Proposition 7.3 in the
transfer to minima. This calculation improves the cost of
a collision. It does not overcome the obstruction for that
method in [CEILING](CEILING.md).

## Parameters

Retain $k=9$ and $\rho=9/5$ in GAPS. Use binary
$p=622/1000$, $r=24$ in [SORTED (2)](SORTED.md) and
$\lambda=1.00365$. The certificate gives
$$
 C_{24,9} \le 0.003938889 < 0.00395
              <(\lambda-1)\lambda^{23}.
$$
In particular SORTED (3) gives SORTED (1) for these
parameters. With binary logs, set
$$
 d=\log_3(p/(1-p)),\qquad B=-\log_2(1-p)+\log_2(\lambda)/18-d.
$$
Then $d<1$, $d(1-\rho/100)>4/9$ and
$\rho(1-B)-2\cdot10^{-7}>0.08911246$. These are the
three inequalities of GAPS (2). No different selection
of pieces or change to the separation bound is needed.

## Arithmetic checks

From this directory run

~~~sh
python3 -B check_deep.py
~~~

The [wrapper](check_deep.py) builds [the same program](check_sorted.cpp)
as SORTED with the flag $\,\texttt{-DDEEP\_MOMENT}$.
There are $2^{23}$ pairs of upper entries, grouped by
equal values. The integer calculation of the numerator of
SORTED (2) uses denominator $2^{24}10^{45}$. The comparison
of the coefficient with $0.00395$ and the comparison of
the saving with $0.08911$ are enforced. The more precise
bounds above use the upward and downward rounded billionths
printed by the wrapper.

Here are the changes to the error argument in SORTED §3.
Use $M=2^{24},\ S=2^{45}$ and seed scale $B_0=2^{61}$,
so the right shift to the seed angle is 18. Taylor remainders
are below $1/B_0$ and the same error bound $18/B_0$ per
iteration applies. The division by $6B_0$ uses a 128-bit
denominator. During root generation all factors in the
recurrence have magnitude at most $2B_0$, so even the sum
of the two products has magnitude at most $2^{125}$.
The other integer bounds in SORTED are unchanged.

With $u=132/10^{12}$ we have
$18M/B_0+2/S<u$ and $v=24(2u+4/S)<64/10^{10}$.
Parseval gives $(1+0.244^2)^{24}<5$ and $\sqrt{5M}<9300$.
Thus the final absolute error per entry is at most
$$
 (2v\cdot9300+M(v^2+3/S))(1+u)^{24}+5((1+u)^{24}-1)
                  <17\cdot10^{-5}.
$$
Adding 18 units of $10^{-5}$ after integer truncation of
each absolute half-sum and half-difference therefore gives
upper bounds. The default compilation still uses the shorter
table in SORTED, independently replayable by its own wrapper.

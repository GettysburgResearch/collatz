# Transferring an entire ordinary future from additive character tests

**Explore · PROPOSED · source-qualified.** We use the
binary projection theorem [Sparse (F1)](../analytic/Sparse.md)
and its counted-merger input. This is about ordinary positive
integers. It is useful even for a sampled law of exponentially
small support relative to the interval. Compare
[PR 237, Multiscale][old], which gives a sharper Fourier
list at fixed squared error on a full interval. Such an
error alone would not transfer to our sampling laws.

## 1. Statement

Use $T(x)=(3^e x+e)/2$ with $e=x\bmod2$, and $Q_t$
counting odd departures in t steps. Take any interval of N
consecutive positive integers $x=A+v$, $0\le v<N$.
Put $d=\log_2 N$, $\gamma=\log_2 3$, $\lambda=1-\gamma/2$.
Fix $0<\kappa<1/10$. Let $\nu$ be uniform on the interval
and $\mu$ any probability on it satisfying
$$
 \max_{0<k<N}\left|\mathbb E_\mu e(kv/N)\right|\le2^{-\kappa d},
             \qquad e(z)=\exp(2\pi i z).                         \tag{O1}
$$
Then at the deterministic time
$$
                t_*=\left\lfloor\frac{(1-\kappa/10)d}{\lambda}
                    \right\rfloor ,
$$
the joint laws under $\mu,\nu$ satisfy
$$
  \boxed{\quad
  \|\mathcal L_\mu(Q_{t_*},T^{t_*}x)
           -\mathcal L_\nu(Q_{t_*},T^{t_*}x)\|_1
                     \ll_\kappa\exp(-c_\kappa d^{1/25}).\quad}   \tag{O2}
$$
In fact the same error holds when retaining all the intermediate
cut data described below. The constants are uniform in the left
endpoint A, with **no** bound on its magnitude. One can read any
later trajectory, any mark invariant under T, or any later
odd count, retaining exact integer values. One can also test
whether a particular target is ever visited if that target
is below $N^{\kappa/20}$, up to the same order of error.
The latter claim uses a small extra truncation in §5.

## 2. Real integer parts

Take $L=\lfloor\kappa d/1000\rfloor$ and divide the horizon
into $K=\lceil t_*/L\rceil=O_\kappa(1)$ blocks with lengths
n differing by at most one. The initial cut is at time zero.
At a cut with time t and prescribed grade g write
$$
        a=3^g 2^{-t},\qquad T^t x=\lfloor ax\rfloor+z ,
$$
where $z\ge0$ is integral for the actual state. Prescribe
grades and offsets at all cuts, starting at $(0,0)$.
Retain sequences whose grade increments q in each block
of length n satisfy
$$
                    |q-n/2|\le\kappa n/1000 .                   \tag{O3}
$$
At every cut with $t>0$, the resulting slope satisfies
$$
  a\le 2^{-.20t},\qquad
  N a\ge N^{.08\kappa},\qquad
  N a_*\le N^{.12\kappa},                                       \tag{O4}
$$
where $a_*$ is the final slope. These inequalities follow
by summing (O3), using $t_*\le5d$ and rounding for large d.

Two elementary estimates under $\nu$ will be used without
conditioning. Use $T(0)=0$ for off-path tests. At any such specified state let
$X=\lfloor ax\rfloor+z$.

* The binary class of X modulo $2^{n+1}$ is uniform up to
  sum-norm error $e^{-\Omega_\kappa(d)}$. For $t=0$ this
  follows by counting. For $t>0$ each integer under the
  floor map, apart from the two ends, has $1/a+O(1)$
  preimages. The error from comparison with the uniform
  law on this image interval, then reduction, is
  $O(a+2^{n+1}/(N a))$.
* At any positive cut,
  $\Pr_\nu(\{ax\}\le\epsilon)\ll
  \epsilon+a+1/(Na)$ by the same count, where braces
  denote fractional part.

Set $M_i=\exp(8^i d^{1/25})$ at cut i and demand
$z_i\le M_i$. With probability $1-O_\kappa(e^{-c d^{1/25}})$
under $\nu$, the actual path satisfies these caps and (O3).
Indeed at each possible specified state the parity list of X
is fair up to the preceding binary error, so grade failure has
exponentially small probability in d. On the tested grade write
$$
       T^n X=3^q2^{-n}X+B,\qquad a'=3^q2^{-n}a .
$$
Then the exact new offset is
$$
         z'=\left\lceil B+3^q2^{-n}(z-\{ax\})\right\rceil .       \tag{O5}
$$
This holds because the true output is an integer and we
subtract $\lfloor a'x\rfloor$. An upper bound is one plus
the result of running the same real branches from z. Under
fair bits that result has square-root moment at most
$C+\sqrt z$, by the contraction of the expected square root
with factor $(1+\sqrt3)/(2\sqrt2)$. Hence failure of the next
cap from cut i costs at most
$O((1+\sqrt{M_i})/\sqrt{M_{i+1}})+e^{-\Omega_\kappa(d)}$
per prescribed state. Union over only $O_\kappa(d M_i)$
states and then over the bounded number of cuts. This
argument uses the law of the **whole input interval**
at a prescribed cut. No Markov property is assumed.

## 3. Fourier costs and one block

All norms $\|\widehat f\|_1$ here use the sum of absolute
normalized Fourier coefficients on $v\bmod N$. For any t
as above, a bounded binary character of
$\lfloor ax\rfloor+z\bmod 2^l$ with $l\le n+1$ costs
$O((1+d)^2)$ in this norm. First regard the character as
a function of $[3^g x]_{2^{t+l}}$ by grouping intervals
of length $2^t$ according to their floor. On this cyclic
group its Fourier coefficients vanish except in the
class of the character index modulo $2^l$. In that class
each absolute value is bounded by
$\min(1,1/(2^{t+1}\|j/2^{t+l}\|))$ at index j by the
geometric sum, using one at zero. Summing costs $O(1+t)$.
Each resulting exponential restricted to the v interval
costs $O(1+d)$ by the same geometric sum at arbitrary
real frequency. The translation by A costs nothing.
An interval condition on $\{ax\}$ likewise costs
$O((1+d)^2)$ by interval Fourier inversion at modulus
$2^t$. Thus the two estimates of §2 hold also under $\mu$,
including either endpoint neighborhood of the fractional
part, since summing the errors on $2^{n+1}$ binary values
still costs exponentially little by (O1).

Fix a retained sequence. Let $f_i$ be the exact indicator
on x that at the specified input state the grade increment
and next offset in block i agree with their prescribed
values. Their product is the indicator of this sequence.
For $u=\lfloor d^{1/4}\rfloor$ use instead the pair
$$
              Q_{n-u}(X),\qquad T^{n-u}X\bmod 2^u .
$$
It gives the exact grade and the final u bits of the
parity list. Replace (O5) by the ceiling of the real
intercept of just these last u branches.

As in [Products §3](../analytic/Products.md), the difference
inside the ceiling exceeds $e^{-c u}$ in absolute value
with probability $O(e^{-c u})$ under either law, for small
fixed c. Indeed start the real branches at $z-\{ax\}$.
Up to the last u branches its absolute value is dominated
by the real branches started at $z+1$, of square-root
moment $O(1+\sqrt{z+1})$ under a fair bit list. The
remaining multiplier has independent square-root moment
$((1+\sqrt3)/(2\sqrt2))^u$. The upper estimate uses only
the bits and the prescribed z, so transfers as above,
with $\log(1+z)=O_\kappa(d^{1/25})$. A ceiling change on
the tested grade requires a fractional part within that
error of zero or one for the exact expression, which is
an integer minus $a'x$. Apply the fractional-part estimate
at the next cut, again without conditioning on the grade.

Thus $f_i$ is approximated by a bounded binary table.
Take [Sparse (F1)](../analytic/Sparse.md) at horizon
$n-u$, precision u, with fixed $\rho=\kappa/100$ and
$r_i=\lfloor d^{\xi_i}\rfloor$ where
$$
             1/13<\xi_1<\cdots<\xi_K<1/7 .
$$
Use equal spacing inside these limits. The number of
blocks is bounded in terms of $\kappa$. Pull back the
polynomial to v via X and denote it by $P_i$. Then
$$
 \begin{split}
   \mathbb E|P_i-f_i|&\ll_\kappa e^{-c_\kappa r_i},\\
   \log(1+\|P_i\|_\infty)&\ll r_i\log d,\\
   \log_2(1+\|\widehat P_i\|_1)&\le \rho n+O_\kappa(d^{1/4}
                                                        +r_i\log d).
 \end{split}                                                     \tag{O6}
$$
Indeed the supremum estimate on the original binary group
transfers the squared error there to our nearly uniform
binary input under either law. The last bound uses
Cauchy–Schwarz on the original list and the one-character
cost above.

## 4. Comparing terminal states

For the fixed sequence insert any test $|w|\le1$ on the
final count and integer endpoint. As a function of v this
is a table on $\lfloor a_* x\rfloor+z_K$, with the final
count already fixed. There are at most $2+N^{.12\kappa}$
values by (O4), each on one interval. Its Fourier cost
is $O((1+d)N^{.12\kappa})$. Multiplying this test by the
polynomials costs at most $N^{\kappa/2}$ for large N
by (O6), since $\sum n=t_*\le5d$. Thus the difference
of expectations of that product costs at most
$N^{-\kappa/2}$ by (O1).

Replacing the exact factors in index order as in Products
§4 costs $O_\kappa(e^{-c_\kappa d^{1/13}})$ in each
expectation by (O6), since
$\sum_{j<i}r_j\log d=o(r_i)$. There are at most
$\exp(O_\kappa(d^{1/25}))$ retained sequences. Use a
separate test on each and sum. This gives the comparison
on retained paths, including their total mass, so the
discarded mass under $\mu$ satisfies the same order of
bound as under $\nu$. This proves (O2).

## 5. Early visits

For $v\ge N^{1-.01\kappa}$ every retained path stays
above $N^{\kappa/20}$ up to and including $t_*$. At the
cuts use (O4) and positivity of all intercepts. Between
cuts at most $L$ losses by a factor two are possible.
The excluded short interval of v costs $O(N^{-.01\kappa})$
under either law by (O1) and the Fourier bound for an
interval. Thus all queries about visits to the initial
segment below $N^{\kappa/20}$ can be answered from the
later states at the stated error, even jointly for all
those targets. No estimate of the common convergence
density has been assumed.

[old]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/MULTISCALE.md

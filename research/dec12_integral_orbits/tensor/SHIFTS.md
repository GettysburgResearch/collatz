# Arbitrary shifts of the even departures

**Proposed elementary theorem.** Use the shortcut map
$T(2a)=a,\ T(2a+1)=3a+2$ on positive integers.
The bound below constrains *where* the even departures occur.
It applies to any finite family of translations of that set,
including ones chosen after seeing the orbit. A useful feature
is that the thresholds can be different at each translate.
I have no proof that the bound forces positive density.

For context, the previous logarithm-squared bound in
[Samples](https://github.com/GettysburgResearch/collatz/blob/52975dae/research/coordinates-20261212/horizon/SAMPLES.md)
uses simultaneous approximation by a single period.
Here the arithmetic step is a determinant, with independent
assignments for the two finite places. All logarithms in the
bound are to base three. Put
$$
  \beta=3/2,\qquad \rho=\log_3\beta=0.36907\ldots.
$$

## An assignment bound

Take $x\ge1$, $N\ge1$ and
$$
  E=\{0\le i<N:T^i x\text{ even}\},\quad
  D_t=|E\cap[0,t)|,\quad k=D_N .
$$
For $0\le t\le N$ put
$$
 Z_t=3^{D_t}(1+T^t x),\qquad L_t=\beta^{-t} Z_t.
$$
Write $f(t)=\min((E\cap[t,N))\cup\{N\})$,
$g(t)=\max((E\cap[0,t))\cup\{0\})$.

Given an arbitrary $r\times r$ array of observation times $t_{ij}$
put
$$
  M=(L_{t_{ij}})_{ij},\quad
  F=\min_{\pi}\sum_i f(t_{i,\pi(i)}),\quad
  G=\max_{\pi}\sum_i g(t_{i,\pi(i)}),\quad
  B=\max_{ij} f(t_{ij})
$$
with both assignments over permutations. Then
$$
 \det M\ne0\quad\Longrightarrow\quad
 F-G\le \rho B+r(k+1)+\log_3\big((r+1)!(x+1)\big).               \tag{1}
$$

Indeed, the shortcut map gives exactly
$$
 2 Z_{i+1}=3Z_i+3^{D_i+1}1_E(i),\qquad
 L_t=x+1+\sum_{e\in E,\ e<t}3^{D_e}\beta^{-e}.
$$
Thus $L_t=L_{f(t)}$ has numerator divisible by $2^{f(t)}$
and denominator dividing $3^{g(t)}$. It follows that
$3^G\det M$ is an integer divisible by $2^F$. In particular
a nonzero determinant has size at least $2^F3^{-G}$.
On the other hand
$$
 |L_t-L_N|\le 3^{k+1}\beta^{-f(t)},\qquad
 |L_N|\le (x+1)3^{k+1}.
$$
Write each column as a constant column $L_N\mathbf1$ plus
the error. Multilinearity and alternation retain at most
$r+1$ choices of columns, since two constant columns give
zero. In a permutation product of one such choice the sum of
the exponents $f$ on error entries is at least $F-B$.
Consequently
$$
 |\det M|\le(r+1)!\,3^{r(k+1)}(x+1)\beta^{B-F}.
$$
Comparing proves (1).

## Weighted row ranks

Let $b_1,\ldots,b_d$ be distinct nonnegative integer shifts,
$A=N-\max_j b_j>0$. Cut $[0,A]$ at every translated departure
$e-b_j$ in its interior, counting coincidences only once.
For each resulting interval $[a,a+w]$, give weight $w$ to
the row
$$
         (L_{a+1+b_1},\ldots,L_{a+1+b_d}).
$$
Let $R(u)$ be the rational row rank from all intervals with
$w\ge u$. Then
$$
  \boxed{\displaystyle
  \sum_{u=1}^A R(u)
    \le \rho N+d(k+1)+\log_3\big((d+1)!(x+1)\big).}             \tag{2}
$$
Sort the rows by decreasing weight and retain a row just
when independent of the rows already retained. The retained
rows of weight at least $u$ span all rows of weight at least
$u$, hence have cardinality $R(u)$. Their total weight over
all retained rows is $\sum_u R(u)$. Choose columns giving a
nonsingular square submatrix on those rows.
For each cell in it,
$$
 g(t_{ij})\le a_i+b_j,\qquad f(t_{ij})\ge a_i+w_i+b_j.
$$
The sum of the $a_i+b_{\pi(i)}$ is independent of the
permutation. Thus $F-G\ge\sum_i w_i$. Apply (1) and the
monotonicity of the displayed bound in $r\le d$.

For a consequence depending only on the set E, call an interior cut
unique if exactly one pair $(e,j)$ makes it. Let $h_j$ be the
maximum over unique cuts of label $j$ of the smaller of the
two incident interval lengths, taking zero if there is none.
Then
$$
  \sum_{j=1}^d h_j
      \le \rho N+d(k+1)+\log_3\big((d+1)!(x+1)\big).           \tag{3}
$$
In fact, subtracting the two incident rows at a unique cut
of label $j$ gives a nonzero multiple of the $j$-th coordinate
vector. Both rows occur at every threshold $u\le h_j$ for
a maximizing cut. This proves $R(u)\ge\#\{j:h_j\ge u\}$.

For instance if $d(k+1+\log(d+1))+\log(x+1)=o(N)$, no
choice of shifts can isolate *one departure per shift*
with two-sided clearances summing to $(\rho+\epsilon)N$
for fixed $\epsilon>0$. Different shifts may use different
departures. Many overlapping translated cuts can keep the
left sides small. An argument deriving a large lower bound
for those sides under trajectories of general interest is
missing.

# Sorting two arrays to control high moments of binary differences

**PROPOSED written theorem with finite certificate.** We extend
the binary calculation of [SIXTH §1](SIXTH.md) and
[TEN §1](TEN.md). With r fixed, sorting two arrays at depth r
gives useful bounds even for powers up to 32. These estimates
enter the translated interval counts in [BALANCE](BALANCE.md) and [GAPS](GAPS.md).

Use the binary laws of [MOMENTS](MOMENTS.md). Thus $\mu_n$
on $\mathbb Z/2^n$ is the starting residue for n independent
parity bits of bias p, and $F_n(t)=\mathbb E e(tX/2^n)$
for $X\sim\mu_n$ and $e(x)=\exp(2\pi i x)$.
Set $Q_n=\mu_n*\check\mu_n$, the difference law. We claim
$$
         \sum_x Q_n(x)^k \ll 2^{-(k-1)n}\lambda^n             \tag{1}
$$
for the following choices. The column C records an upper
bound on a coefficient in the proof.

| p | k | $\lambda$ | C |
|---|---|---|---|
| .55 | 32 | 1.00020 | .000166523 |
| .57 | 24 | 1.00241 | .002514493 |
| .58 | 20 | 1.00505 | .005549300 |
| .60 | 12 | 1.00260 | .002718991 |
| .621 | 9 | 1.00556 | .006164330 |
| .645 | 6 | 1.00331 | .003520737 |

## 1. Sorting after orthogonality

Take $1\le r\le n$. Put $A_j(x)=2^j Q_j(x)$ and use
periodic extensions to longer groups. On $\mathbb Z/2^r$ take
$$
                   H=A_{r-1},\qquad D=A_r-H .
$$
The sums of $|F_r(t)|^2 e(tx/2^r)$ over even and over
odd frequencies are respectively H and D by inversion,
symmetry and consistency under reduction. Write $b_i$
for the sorted values of H and $a_i$ for the sorted
values of $|D|$, both in increasing order with repetitions.
Set
$$
       C_{r,k}=2^{-r}\sum_{i=1}^{2^r}
             \frac{(b_i+a_i)^k+(b_i-a_i)^k-2 b_i^k}{2}.         \tag{2}
$$
Each summand is a polynomial with nonnegative coefficients.
We prove, for $B_{j,k}=2^{-j}\sum_x A_j(x)^k$,
$$
          B_{n,k}-B_{n-1,k}\le C_{r,k}\,B_{n-r,k}.             \tag{3}
$$

The left side sums $\prod_j |F_n(t_j)|^2$ over tuples of
k frequencies with sum zero and at least one odd entry.
An even number of entries must be odd. Fix exactly which
entries are odd, say h of them. Use
[MOMENTS (1)](MOMENTS.md) to expose the initial $n-r$
bits of each of the $2k$ independent words. Write
$t_j=u_j+2^r v_j$. Then $\sum u_j=0\bmod 2^r$ and
$\sum v_j$ is fixed modulo $2^{n-r}$. The sum over the
$v_j$ forces all k exposed pair differences to agree modulo
$2^{n-r}$ and contributes $2^{(k-1)(n-r)}$ times a phase
on agreement. Multiplying this magnitude by the probability
of agreement gives $B_{n-r,k}$, exactly as in SIXTH.

After taking absolute values the remaining sum is bounded
using the unit multipliers U,V of the fresh words. Namely,
write
$$
     S(U,V)=\sum_{\mathbf u}
             \prod_{j=1}^k |F_r(U_j u_j)F_r(V_j u_j)| ,
$$
where the sum still has its full relation $\sum u_j=0\bmod 2^r$
and prescribed parities. Cauchy–Schwarz on the entire tuple gives
$S(U,V)\le\sqrt{S(U,U)S(V,V)}$. Orthogonality gives
$$
 S(U,U)=2^{-r}\sum_x
       \prod_{j:\,u_j\ {\rm even}} H(U_j^{-1}x)
       \prod_{j:\,u_j\ {\rm odd}} D(U_j^{-1}x).
$$
Taking absolute values, this is bounded by
$2^{-r}\sum_i b_i^{k-h}a_i^h$. Indeed each multiplier
permutes the group. For nonnegative arrays the product sum
is largest under common increasing order. To see this, write
each entry as the integral of indicators that it exceeds a
threshold. Each intersection has at most the size of the
smallest participating set, and increasing order attains
that bound. The same argument works for V. Summing over
the $\binom{k}{h}$ patterns for even $h\ge2$ gives (2)–(3).

Take $r=20$. The computation below gives
$C_{20,k}\le C<(\lambda-1)\lambda^{19}$ in each row.
Thus $B_{n,k}\ll\lambda^n$ by induction from $n<20$,
proving (1).

## 2. Computing the arrays

Use the [integer program](./check_sorted.cpp) and
[exact wrapper](check_sorted.py). The command here requires
Python 3.11+ and a C++17 compiler supporting 128-bit integers.

~~~sh
python3 -B check_sorted.py
~~~

To inspect the raw histogram rows separately, run

~~~sh
c++ -std=c++17 -O3 check_sorted.cpp -o /tmp/collatz-sorted
/tmp/collatz-sorted
~~~

The effective modulus is $M=2^{20}$. First compute $F_{20}$
by [MOMENTS (4)](MOMENTS.md). Then apply an unnormalized
positive-sign transform to $|F_{20}|^2$ to get $A_{20}$.
This transform uses bit reversal followed by the usual
radix-two butterflies. To check its convention, if the even
and odd subsequences have transforms U and V at half the
length m, the full transform at j and $j+m$ has values
$U(j)\pm e(j/(2m))V(j)$. Recursively splitting by even and
odd indices gives bit reversal. Recombining in order of
increasing length gives the stated transform.

At x and $x+M/2$ the values of H agree and those of D
are opposites, by their frequency parities. Their values
at x are the half-sum and half-difference of the two
$A_{20}$ entries. Hence each sorted array can be formed
on half the indices with the same average in (2).

## 3. Error bounds

Both transforms use complex entries represented by signed
integer pairs at scale $S=2^{45}$, truncating towards zero
at multiplications and weighted averages.

**Roots.** Use the seed calculation of [MOMENTS §3](MOMENTS.md)
with $B=2^{60}$ and angle $2\pi/M$ at scale B. The constant
for $\lfloor2^{55}2\pi\rfloor$ is checked again by Machin's
formula. Right shift by 15 gives the required truncated
angle. The same seed bound $8/B$ holds since the angle is
below $10^{-5}$ and both Taylor remainders are below $1/B$.
In forming all M roots by successive multiplications,
the error increase per step is at most $18/B$ as long
as the previous error is at most one. After conversion to
scale S, the common bound is
$$
                    18M/B+2/S < u=2\cdot10^{-11}.
$$

**First transform.** With previous entries of magnitude at
most two, each step of the binary recurrence adds at most
$2u+4/S$ to the maximum error. Thus the final error per
entry is at most $v=20(2u+4/S)<10^{-9}$. By Parseval
as in [SIXTH (2)](SIXTH.md),
$$
        \sum_t |F_{20}(t)|^2=[1+(2p-1)^2]^{20}<6 .
$$
Consequently the sum of absolute errors after forming
the squared magnitudes is at most
$$
             E=2v\cdot2510+M(v^2+1/S)<5\cdot10^{-6},
$$
using $\sqrt{6M}<2510$.

**Second transform.** For one output of the radix-two
transform every input contributes along one path of
length 20 with multiplier of magnitude at most
$(1+u)^{20}$ and multiplier error at most $(1+u)^{20}-1$.
There are fewer than M product truncations in this output's
dependency tree, each costing at most $2/S$ before later
magnification. Hence each final error is at most
$$
              (E+2M/S)(1+u)^{20}+6((1+u)^{20}-1)
                      <10^{-5}.
$$

**Integer sizes.** At scale B the seed products and
iterates use signed 128-bit integers with factors at most
$2B$ in magnitude, dividing the quadratic term before
the cubic multiplication. At scale S the code checks
that stored coordinates have magnitude at most $64S$.
Thus the complex products and squared magnitudes fit in
signed 128-bit integers, and the weighted sums with
denominator 1000 fit in signed 64-bit integers.
The estimation of histogram bins also uses 128-bit
multiplication.

**Histograms.** Round each absolute half-sum and absolute
half-difference upwards after adding $10^{-5}$, reporting
in units of $10^{-5}$. Sorting preserves coordinatewise
upper bounds. The program emits rows giving p in per mille,
the two sorted upper entries and their common multiplicity
in that run. The wrapper uses integer powers in (2) and
compares the resulting rational coefficient with
$(\lambda-1)\lambda^{19}$. It also checks the scalar
prices in [BALANCE](BALANCE.md) and [GAPS](GAPS.md).

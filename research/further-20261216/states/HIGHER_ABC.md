# The many-term abc input for power classes

**Source-qualified written specialization.** [PC6](HIGH_POWERS.md) needs only the rational case of the further theorem [ManyTermAbc.lean at 91ea0fd9](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/ManyTermAbc.lean). The [verification record](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/VERIFICATION.md#the-further-theorems) lists the external checks. We inspected the statement and did not rerun that project.

## Exact specialization

Fix $m\ge3$ and put $B_m=\binom{m-1}{2}$. Suppose $z_1,\ldots,z_m$ are nonzero integers with gcd one, $\sum_i z_i=0$, and no nonempty proper subsum zero. For each $t\ge0$ the source gives
$$
     \log\max_i|z_i|\le
          \left(B_m+\frac1{t+1}\right)\log\operatorname{rad}(|\prod_i z_i|)
                          +A(m-1,1,t).                           \tag{1}
$$
All logarithms are natural. Here $t$ is an integer. The external statement supplies a computable function $A$.

Indeed use ManyTermAbcBound with $n=m-1$, $K=\mathbb Q$, $d=1$. Its NoVanishingSubsum condition is the stated proper-subsum condition. Every finite-place maximum of the absolute values is one by primitivity, and the sole archimedean maximum is $\max_i|z_i|$. Thus affineHeight is the left side of (1). The absolute values at $p$ differ among the entries precisely when $p$ divides their product. The norm of the corresponding prime ideal is $p$, so logRadical is the log of the radical in (1). The field discriminant has absolute value one.

## Finite ratios

For each $m$, uniformly over **all** $k>mB_m$, a minimal zero sum of $m$ signed $k$th powers of positive rationals has only finitely many possible ratios of bases.

To prove this, clear denominators and divide the bases by their gcd, giving positive coprime-as-a-tuple integers $u_i$. Set $z_i=\pm u_i^k$. Then $\log\operatorname{rad}(|\prod_i z_i|)\le(m/k)\log\max|z_i|$. Take $t=2m-1$ in (1). Since $k\ge mB_m+1$,
$$
      \log \max_i |z_i|
              \le 2(mB_m+1)A(m-1,1,2m-1).
$$
Thus the $u_i$ belong to a fixed finite set. For $m=2$ a cancellation has ratio one directly. Taking the union for $2\le m\le2r$ gives the finite set in PC6 since $(2r)B_{2r}=r(2r-1)(2r-2)$.

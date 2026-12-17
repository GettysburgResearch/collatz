# A cubed energy bound for the sixth moment

**Lean-checked finite estimate.** Let $v_{h,r}$ be real rows
of finite support on the integers r, with time $h\ge H$.
Use zeros outside the recorded support. Write
$$
 E_h=\sum_r v_{h,r}^2,\qquad
 G_h=\sum_r (v_{h,r}-v_{h,r-1})^2,\qquad
 V_h=\sum_r v_{h,r}^6.
$$
Suppose $I_{h+1}\ge0$ pays for the exceptions to one step of
binomial averaging in the following precise sense:
$$
        E_{h+1}\le \sum_r
           \left(\frac{2v_{h,r}+v_{h,r-1}}{3}\right)^2+I_{h+1}.
$$
For instance one can overwrite arbitrary entries, paying
the sum of the squares of the replacement values.

Then
$$
   \boxed{\displaystyle
        \sum_{h\ge H} V_h
           \le\frac32\left(E_H+\sum_{h>H}I_h\right)^3.}           \tag{1}
$$
In particular H itself is counted on the left, and its
injection is already included in $E_H$ on the right.
The bound does not charge for the accumulated first powers
of the incoming terms. A square-summable input suffices.

## Proof

Fix one row and suppress its index. Telescoping from both
ends to position j gives
$$
    2v_j^2\le\sum_i |v_i^2-v_{i-1}^2|
        \le G^{1/2}(4E-G)^{1/2}
$$
by Cauchy–Schwarz and expansion of the squares. Hence
$$
          V\le E G(E-G/4),\qquad 0\le G\le4E.                   \tag{2}
$$
The averaging operation has squared norm $E-2G/9$ by direct
expansion. Write $R_h=E_h+B_h$ with $B_h\ge0$ and
$I_{h+1}+B_{h+1}\le B_h$. Thus $0\le R_{h+1}\le R_h-2G_h/9$.
Replacing E by R on the right of (2) increases that bound.
The exact identity
$$
  \frac32[R^3-(R-2G/9)^3]-RG(R-G/4)
             =\frac{G^2 R}{36}+\frac{4G^3}{243}\ge0
$$
gives the telescoping bound
$V_h\le(3/2)(R_h^3-R_{h+1}^3)$. Take $B_h=\sum_{j>h}I_j$
when finite and sum. If the sum of injections diverges the
bound is vacuous.

## Certificate and indexing

[Heat.lean](Heat.lean) proves the finite theorem
**Collatz.Heat.tail** at every horizon L and width N. Shift
the starting date to zero and extend each row to have zeros
at positions 0 and N. Increase N to accommodate the finitely
many rows of the chosen horizon, including the row after its
last counted date. The input I at t in Lean is $I_{H+t+1}$
in (1). Both sums of squares use the whole row since its
two endpoints are zero. The averaging output includes the
new value immediately after the old support.

For a wedge with $r\ge0$, $v_{h,0}=C_h$, and an injection
$D_r$ at $h=\lceil r\log_2 3\rceil$ for $r\ge1$, one may take
$$
             I_h=C_h^2+\sum_{r\ge1:\ \lceil r\log_2 3\rceil=h}
                                  D_r^2 .
$$
Indeed zeroing entries outside the wedge causes no increase
in energy. A separate row at the floor of $r\log_2 3$ that
does not enter the recursion must be counted separately.
The identification of a Fourier estimate with this recursion
and any numerical bounds on the input values are outside the
Lean theorem.

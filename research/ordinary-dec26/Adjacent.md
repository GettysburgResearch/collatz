# P-completeness of inverting three ordinary launch terms

**Explore · PROPOSED.** Use the ordinary shortcut $T(2x)=x$,
$T(2x+1)=3x+2$. All parity strings below are chronological, starting
at date zero. We give a logspace computable permutation on $n$ bits.
Its inverse **last bit** is P-complete under deterministic logspace
many-one reductions. The permutation uses the ordinary inverse
parity formula three times, a common prefix, a fixed permutation of
bit positions, and one sum and difference. It has no auxiliary tag.
Using just the first term instead gives the ordinary parity prediction
question. Whether the last bit for the three terms reduces back to
that one term is **OPEN**.

## Definition

For a word $v$ write $E(v)$ for the unique residue modulo $2^{|v|}$
whose first $|v|$ ordinary departures have parities $v$.
It can be lifted to a positive ordinary integer by adding $2^{|v|}$.
For the one positions $i_1<\cdots<i_q$ indexed from position zero,
$$
 E(v)=-\sum_{h=1}^q 2^{i_h}3^{-h} \pmod {2^{|v|}}.
$$
This follows from the two inverse branches $z\mapsto2z$ and
$z\mapsto(2z-1)/3$, which also prove uniqueness. We use arithmetic
with odd denominators in the binary residue ring. In particular
$E$ preserves the length of the longest common prefix as the number
of agreeing low bits, capped at the word length.

At lengths $n=9W(W+1)/2$ for odd $W\ge3$, let $S$ swap positions
4 and 5 in **every** block of nine, leaving all other positions
untouched. Put $u=1^{3W-6}0^{6W+3}$. Define
$$
   \Psi(v)=E(v)+E(uv)-E(uSv)\pmod {2^n}.
$$
Output the $n$ residue bits in order from the least significant, with
zero padding. At all other lengths put $\Psi(v)=E(v)$.

Set $r=2^{9W-3}3^{6-3W}$. Concatenating the inverse branches gives
$$
        \Psi(v)=E(v)+r(E(v)-E(Sv)).
$$
If $v,v'$ first differ at $i$, $Sv,Sv'$ agree in at least $i-1$
initial positions (or zero for $i=0$). Since $2^2$ divides $r$,
the correction agrees modulo $2^{i+1}$. Therefore $\Psi(v)$ and
$\Psi(v')$ first differ at bit $i$. This proves permutation and
polynomial time inversion by recovering bits from low to high.
The forward formula is in deterministic logspace by
[uniform arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9).
For example $a^{-1}$ for odd $a$ is the sum of $(1-a)^j$ for
$0\le j<n$ modulo $2^n$. All counts, exponents and unreduced bit
lengths used by these arithmetic formulas are polynomially bounded.

## The two exchanged departures

Start with a [Rule 110 unary-time prediction](https://mural.maynoothuniversity.ie/id/eprint/15737/)
cone of width $W=2t+1$, $t\ge1$. As in
[PR 254](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/STREAM.md),
form a stream beginning with those $W$ bits, $w_{-2}=w_{-1}=0$,
and $w_{i+W}=R(w_{i-2},w_{i-1},w_i)$ for $i\ge0$. Here $R(a,b,c)$
is bit $4a+2b+c$ of 110 with the low bit numbered zero. For $2h\le j<W$
the entry at $hW+j$ is the answer after $h$ steps at initial offset
$j-h$ from the left, by induction. The target is
$w_J$, $J=(t+1)W-1=n/9-1$.

Put $s=b(1+a)$, $s'=c(1+b)$ for the preceding bits $a,b$ and
current bit $c$. Let
$$
 p=(0,-2,-3),\qquad A=(358,304),\qquad B=512,\quad \rho=512/27.
$$
The following six rows use only ordinary $T$. Bold marks the pair
that $S$ exchanges.

| $c$ | $s$ | $A_c+p_s$ | Departures | End | $R$ |
|---|---|---|---|---|---|
| 0 | 0 | 358 | 0110**01**000 | 19 | 0 |
| 0 | 1 | 356 | 0010**11**000 | 19 | 1 |
| 0 | 2 | 355 | 1100**00**010 | 19 | 1 |
| 1 | 0 | 304 | 0000**11**001 | 17 | 1 |
| 1 | 1 | 302 | 0111**00**000 | 16 | 1 |
| 1 | 2 | 301 | 1001**01**000 | 16 | 0 |

Direct iteration verifies three odd departures in each row and
$$
 T^9(A_c+p_s+Bz)=19+p_{s'}+27z.
$$
The exchanged positions differ exactly when the output is zero.
In both such rows the third one moves from position 5 to 4, increasing
the inverse sum $E$ by $16/27$ locally. All subsequent ranks are
unchanged. Crucially,
$$
             r(16/27)=54\rho^W=(A_0-A_1)\rho^W.
$$

## Reduction and last bit

For bits $b_0,\ldots,b_J$ define
$$
 D(b)=\sum_{i<J}\rho^i(A_{b_i}-19\rho)
      +\rho^J(138+54(1-b_J))\pmod {2^n}.
$$
The reduction supplies the $n$ bits of $D(f)$ where $f$ is the
input row followed by ones. This takes deterministic logspace by
the same uniform arithmetic. **No computed stream bits are needed.**

For the proof only, let $v$ be the $n$ ordinary departures from a
positive lift of $D(w)$. At entrance $i<J$ the state is the remaining
sum with powers shifted down by $i$, plus $p_s$, modulo
$2^{n-9i}$. This follows by the nine-step identity, since the term
$-19\rho$ cancels the endpoint 19 and the tail divides by $\rho$.
At the terminal entrance the residue modulo 512 is
$138+54(1-w_J)+p_s$. Directly iterating eight times from each of
these six residues gives parity $w_J$. Thus $v_{n-1}=w_J$.

By the rank calculation, the contribution of block $i<J$ to
$E(Sv)-E(v)$ is $\rho^i(16/27)(1-w_{i+W})$.
The terminal exchange, regardless of its effect, vanishes after
multiplication by $r$ since $9W-3\ge9$. Therefore
$$
 \Psi(v)=D(w)-54\sum_{i=0}^{J-W}\rho^{i+W}(1-w_{i+W})=D(f).
$$
Uniqueness now proves the P-hardness of the final inverse bit.
Together with inversion in polynomial time this gives P-completeness.

## Interpretation and boundary

With $E$ alone, the final inverse bit is ordinary departure
$n-1$ on any positive lift of the residue. This is equivalent to
predicting $T^{\ell(X)}(X)\bmod2$ on positive binary $X$ by
[PR 262, Neighbor §1](https://github.com/GettysburgResearch/collatz/blob/f0bcae4e0281b881a22882d7c38528a6263d797c/research/ordinary-p-20261226/Neighbor.md)
in one direction and writing $X$ at length $\ell(X)+1$ in the other.

[PR 262, Permutation](https://github.com/GettysburgResearch/collatz/blob/f0bcae4e0281b881a22882d7c38528a6263d797c/research/ordinary-p-20261226/Permutation.md)
obtains a P-complete inverse tag by adding a weighted sum of
selected ordinary observations to a launch. Here the incoming
variable is the parity string itself, the forward function uses
only logspace arithmetic, and the inverse reads its very last
position. Compared with
[PR 262, SingleTap](https://github.com/GettysburgResearch/collatz/blob/f0bcae4e0281b881a22882d7c38528a6263d797c/research/ordinary-p-20261226/SingleTap.md),
no step of $T$ is changed. The extra operation is on the ordinary
**launch formulas**, through the difference of two prefixed terms.
Each term can refer to a separate ordinary trajectory.
In fact $D(f)$ has last ordinary departure 1 on all these instances,
by the terminal calculation applied to the default stream.
The added difference cannot just be dropped. A reduction that realizes
its inverse effect by an ordinary parity query is missing.

The finite checks in [check_adjacent.py](check_adjacent.py)
verify the table, terminal and bounded families of complete reductions
and permutation round trips. The proof for all lengths is algebraic.

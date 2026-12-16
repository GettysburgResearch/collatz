# The exact loss in temporal rank at the shifted trit

**PROPOSED.** Use the quotient history series $\mathcal L_q$ of
[Tower](TOWER.md). For each fixed positive launch the reduced
denominator over $\mathbb F_3$ has an exact degree at its moving
endpoints. The fraction of the available temporal roots that can
cancel over the rationals is $O(2^{-q})$. This is a statement
about the uncentered series. Subtracting a row at a lesser depth
can affect the older roots differently.

## 1. Two targets and the rank

For $q\ge1$ put $N=3^q$, $u=(3v+1)/2$, $w=3v+2$ and
$h=\min(q,v_3(2v+1))$. Both $u,w$ are units. With $R_j$ as in
[Time](../dual/TIME.md), by Tower (5),
$$
 Y_q(v,t):=(1-t)^{q-1}(1-t^{2N})\mathcal L_q(v,t)
             =R_{q+1}(u,t)+t R_{q+1}(w,t).                      \tag{1}
$$
This is an integer polynomial of degree below $2N$. Indeed
at arguments congruent to two, the highest possible coefficient
in $R_{q+1}$ vanishes by [Reciprocity (2)](../dual/RECIPROCITY.md),
since the first reverse gap cannot have cost zero there.
We have $Y_q(v,1)=2$. Modulo three the full order at $-1$ is
$$
 \boxed{\quad
  \operatorname{ord}_{t=-1}Y_q(v,t)=
  \begin{cases}
         3^h & h<q,\\
         3 & h=q=1,\\
         10 & h=q=2,\\
         2\cdot3^{q-1}+3 & h=q\ge3.
  \end{cases} \quad}                                           \tag{2}
$$
Consequently the reduced denominator degree in characteristic
three is
$$
             2N+q-1-\min(N,\operatorname{ord}_{t=-1}Y_q).
$$
This equals the Hankel rank of the coefficient sequence over
$\mathbb F_3$. The leading square minor of this size is a unit
there, by the recurrence argument in Time §1. Over the rationals
the degree can only be larger, since any canceled monic integer
factor survives reduction in degree.

In particular take $v=F^q x$ with $x\in\mathcal A$ fixed. Then
$v+1\le(3/2)^q(x+1)$ by $F\le S$. Thus $h<q$ for all large q,
and at most $3^h\le2v+1$ of the $2N$ roots of $1-t^{2N}$ can
cancel over the rationals. This gives the claimed relative loss
and does not require x to escape.

## 2. Proof in characteristic three

Work in $\mathbb F_3((s))$ with $s=t+1$. Put
$H(v)=A_{q+1}((3v+1)/2,t)$ in this section only. Then
$$
  H(v)-t^2 H(Pv)=A_q(v,t),\qquad
              \mathcal L_q(v,t)=(1-t)\big(H(v)+t H(Qv)\big).
$$
By Time (1), H has order $-N$ everywhere and $A_q$ has order
at least $-N/3$. Since $P$ is one cycle modulo N, choose
$0\le j<N$ with $P^j v\equiv Qv\pmod N$. This gives
$$
 H(v)+t H(Qv)=
   (1+t^{1-2j})H(v)
      -t^{1-2j}\sum_{k=0}^{j-1}t^{2k} A_q(P^k v,t).              \tag{3}
$$
We have $4^j(3v+1)\equiv 6v+4\pmod{3N}$. Comparing with
$-2(3v+1)$ shows
$$
           \min(q,v_3(2j-1))=h
$$
since $v_3(2^{2j-1}+1)=1+v_3(2j-1)$ for this odd exponent,
including $-1$. The order in s of $1+t^{1-2j}$ is
$3^{v_3(2j-1)}$ by Frobenius. When $h<q$ the first term in (3)
has order at most $-2N/3$ and dominates the sum. Clearing the
denominator in (1) adds N, proving the first case.

For $h=q$ take $v=-1/2$ and $j=(N+1)/2$, so the first term
has order zero. Suppose $q\ge3$ and put $M=N/3$. Divide
the sum in (3) by $A_q(1,t)$ of order $-M$. For any unit z,
choose $r$ with $2^r\equiv z\bmod3^q$. Then
$$
             A_q(z,t)/A_q(1,t)\equiv t^{-r}\pmod{s^{2M/3}} .
$$
Indeed $A_q(z,t)-tA_q(2z,t)$ has order at least $-M/3$ by
the one-step equation. We need the normalized sum just modulo
$s^4$, valid since $2M/3\ge6$. Modulo $s^4$, powers of t have
period 18. Thus only $z\bmod27$ and $r\bmod18$ are required.

Here is the finite expansion. Put $z_k=P^k(-1/2)\bmod27$.
Use zero at nonunits and $t^{2k-r_k}$ at units with
$2^{r_k}=z_k\bmod27$. The list repeats every 27 positions.
The coefficients through $s^3$ in the sum over a full list
are $(0,0,0,0)$, and through the first 14 positions they are
$(0,0,0,2)$. For example the latter uses the following exponents
modulo 18, dropping nonunits in their original positions,
$$
       10,\ 11,\ 2,\ 13,\ 0,\ 3,\ 4,\ 17,\ 14,\ 1.
$$
These checks use the coefficients
$(-1)^{r-l}\binom rl$ for exponent r and $0\le l\le3$.
Since $j\equiv14\pmod{27}$, the sum in (3) has order $3-M<0$.
This proves the last case of (2). In the two small cases the
exceptional polynomials are respectively
$t+t^4$ and $t^{14}-t^{11}+t^{10}+t^5-t^2+t$, giving the
other two orders.

## 3. Rational cancellation and new primes

Over the rationals $1+t$ always cancels. To prove this put
$U_j(z)=R_j(z,-1)$. On all residues, extending by zero outside
units,
$$
             U_j(z)+U_j(2z)=6(J U_{j-1})(z)\qquad(j\ge2)
$$
by the branch recurrence of Time. With $j=q+1$ let
$V_q(v)=U_{q+1}((3v+1)/2)$. Then
$V_q(v)-V_q(Pv)=6 U_q(v)$. We claim $V_q$ depends only on
$\min(q,v_3(v+1))$. This holds at $q=0$. Given the preceding
claim, define a function $C_q$ by zero for $3\nmid v+1$
and $6V_{q-1}((2v-1)/3)$ otherwise. It has the desired dependence.
Since $Pv+1=2(2v+1)$,
$C_q(v)-C_q(Pv)=6U_q(v)$ on each of the three residues.
Here we use $U_q(v)=-U_q(2v)$ at $v\equiv1\bmod3$, including
$q=1$ directly. The difference $V_q-C_q$ is constant by the
single cycle. This proves the claim. Thus $V_q(Qv)=V_q(v)$,
giving the cancellation in (1). When $h=0$ this is the only
rational cancellation by (2).

At each new root of exact order $N$ or $2N$ the values of
$R_{q+1}(z,t)$ are all nonzero on units, with
$R_{q+1}(2z,t)=t^{-1}R_{q+1}(z,t)$ by the branch recurrence.
Write $w=2^r u\bmod 3N$ for some integer r. Then (1) vanishes
exactly if $t^{1-r}=-1$. This is impossible at order N. At
order $2N$ it requires $r\equiv1-N\pmod{2N}$, equivalently
$w\equiv-2u\bmod 3N$ or $h=q$. Thus exactly **one** ternary
row loses the whole new family of order $2N$.

Finally let $D_j$ be the least common denominator of $h_j$ in
[Poles](../dual/POLES.md). The corresponding least common
denominator of $\bar h_q$ in Tower is
$$
                             D_{q+1}/5.                          \tag{4}
$$
Indeed $\bar h_q(v)=(h_{q+1}(u)+h_{q+1}(w)/4)/3$. The old
denominators are odd and prime to three and (5) of Tower, or
the above formula with $3\mid h_{q+1}$ in $\mathbb Z_3$, shows
that none is added. The factor five always cancels. Apply the
preceding argument for $V_q$ to $U_j=5h_j\bmod5$ with constant
$-9$ in place of 6, using $4=-1\bmod5$. The recurrence and
the depth-one antisymmetry hold by Poles §1. The power of five
in $D_{q+1}$ is exactly one.

If $p^a\parallel D_{q+1}/D_q$, then $p\ne2,3,5$ and the same
rank-one comparison as in Poles §3 holds modulo $p^a$ after
clearing $D_{q+1}$. The cleared values on units are units at p
since they are related by multiplication by 4 modulo $p^a$.
The order of 4 modulo p is N or $2N$, and stays the same
modulo $p^a$ since $p^a\mid4^{2N}-1$ and $p\nmid 2N$. Thus
every v retains this full prime power, except when the order
is $2N$ and $h=q$, in which case it cancels completely. This
proves that all new factors occur. They persist at every later
depth since the sum of $\bar h$ on each triple is three times
the previous value by Tower (5). Starting at $\bar h_0=1$
proves (4).

[check_tower.py](check_tower.py) verifies the small expansions,
the two-target identity and the finite versions of these rank
statements.

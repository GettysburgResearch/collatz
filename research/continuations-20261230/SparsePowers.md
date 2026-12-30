# One explicit infinite set of shifts

**Proposed written theorem.** The set below works simultaneously for every finite subset and every nonconstant invariant binary label. We give explicit bounds for the finite part of the proof. Its main ingredients are a protected three-arm operation and the directed separation of [rStation 225][directed]. We do not infer the existence of any nonconstant invariant for the positive map.

Take positive integers $b_0,b_1,\ldots$ satisfying $b_{i+1}\ge 1024 b_i$. For instance, take $b_i=1024^i$. Put $s_i=4^{b_i}$ and $T(2x)=x$, $T(2x+1)=3x+2$.

* For a finite initial segment $0\le i\le r$, write $B=b_r$. Give **any** binary labels to the $s_i$. There is a restriction $n=2^h z+w$, $0\le w<2^h$, $2B\le h\le1026 B$, $s_r\mid w$, such that $T^h(n+s_i)$ agree as affine functions precisely within the prescribed label classes. In the two-class case the resulting slopes can be ordered as desired and their exponents of three separated by at least 180. This statement is unconditional.
* Thus if $f(Tx)=f(x)$ is any nonconstant binary labeling, there are arbitrarily large $n$ divisible by $s_r$ giving the assigned values of $f(n+s_i)$. The same holds for a labeling invariant outside a finite set, if both values have positive lower natural density. Apply [directed separation][directed] on the resulting pair of branches. If needed, enforce a nonconstant pattern by extending the list once. For every finite subset of this **same** infinite set, every binary pattern is realized.
* In particular, under failure of positive Collatz, the shifts work for the basin of one. Regardless of that conjecture, they work for the single-exception visit-to-five test under the density input of [rStation 212][sep]. The finite part also supplies the linear bounds needed to apply the analytic arguments of [FinitePatterns §§2–4](FinitePatterns.md) to realize any such partition by two very different first-hit times on all-successful inputs. Specifically one can allow $B\le c_\delta n$ for a sufficiently small constant $c_\delta>0$ when the translation lies in the octave $[2^n,2^{n+1})$. This last conclusion needs the analytic assumptions there.

The explicit large separation factor is for proof convenience. No optimality is asserted.

## 1. Reducing a gap without endangering a third arm

An arm $3^a z+c$ has grade $a$. Restricting one bit of $z$ and advancing $T$ adds the current parity to its grade. Each arm's parity is freely selectable and the two parity vectors are complementary.

Suppose two arms have current grades differing by $s>0$. Write them in order as $X,Y=3^sX+d$. Optionally a third arm $H$ is strictly higher than both. We can lower $s$ to zero in at most $5s$ steps **without decreasing the gap from the higher of $X,Y$ to $H$ below the initial value**. We allow the pair to coincide at the end. Without $H$, the standard two-arm maneuver is from [225][directed] and [PR 146][rays]. Here are the details ensuring protection.

If $d$ is odd, require $X$ odd, making $Y$ even. The gap decreases by one while the protected gap cannot decrease. For even $d$ the two matching choices even or odd change $d$ to $d/2$ or $(3d+1-3^s)/2$ respectively. Put $e=v_2(3^s-1)$.

1. If $v_2(d)\le e$, choose both even repeatedly until $d$ is odd.
2. If $v_2(d)> e$, including $d=0$, choosing both odd leaves valuation $e-1$. Do this immediately if it does not lose protected gap. Otherwise choose both even once, gaining one unit of protected gap because $H$ then has odd parity. With the new $d$, use case 1 if available. Otherwise choose both odd using at most the unit just gained, then halve until odd.

This takes at most $e+1$ matching steps followed by one descent. For positive $s$, $e\le 2+v_2(s)$ by factoring successive differences of squares. Summing $e+2$ on successive levels costs at most $5s$.

With no protected arm, any two distinct arms can instead reach a **nonzero** offset at a grade tie in at most $5s+4$ steps. Only $s=1,d=1$ at a descending step threatens a collision. In this case use the low-arm parity choices even, even, odd, odd from [225][directed], reaching $(s,d)=(0,-1)$. Equivalently choose $X=12\bmod16$. At a nonzero tie strip the powers of two from $d$ by even steps, then increase the desired grade first. The gap can be grown to 180 in at most $5\cdot180+1$ steps after stripping. Use the same matching rule, choosing the higher arm odd at each mismatch.

## 2. The cost after a grade tie

In our application the initial arms have the form $3^{a_i} z+1$. After $t$ selected low bits the intercepts are
$$
  c_i(t)=3^{a_i(t)} v_t+u_i(t),\qquad
  v_t=w_t/2^t,\qquad 0\le u_i(t)\le 2(3/2)^t,
$$
where $w_t$ is the selected residue. Indeed $u_i(0)=1$ and $u_i'=(3^{e_i}u_i+e_i)/2$ for the current parity $e_i$. Thus at a grade tie the absolute offset is at most $2(3/2)^t$. Stripping a nonzero offset costs at most $t+2$ bits.

Suppose we want to merge a tied pair at elapsed time $t$, with at most one higher arm to protect. Apply the alternating rule of [Mergers §2](Mergers.md) to these at most three arms for $l=4t+24$ steps. Each unordered complementary pair of parity vectors contributes at most $1/2$ discrepancy on each arm in **any** interval. Thus every odd count differs from half the interval length by at most two. The protected gap loses at most four. The errors now obey
$$
  |u_i(t+l)|\le18(3/2)^t(\sqrt3/2)^l+\frac{9}{2(1-\sqrt3/2)}<35 .
$$
The paired grades differ by at most four and the relative offset in slope order is an integer of magnitude at most $35(1+3^4)=2870$.

At most 160 further steps suffice for their merger, ignoring the third arm during these steps. In fact the sum of $e+2$ for levels 1 to 4 is 17. Until the tie each step increases the offset magnitude to at most $1.5|d|+81$, leaving a tie offset below $3,000,000$. At a tie reorient to $d\ge0$. Halve even $d$, or for odd $d>1$ take the lower value $2\bmod4$ for $d=3\bmod4$ and $1\bmod4$ for $d=1\bmod4$. The two-step results are $(3d-1)/4$ and $(3d+1)/4$, respectively. Each round through $d>1$ costs at most two steps and reduces it by a factor at most $4/5$. Seventy rounds suffice. For $d=1$ choose the lower value $4\bmod8$ and use three steps. This proves the bound $17+140+3=160$. The total possible loss of protected gap after a tie is at most 164.

## 3. Induction on the list

For $B=b_r$, prescribe $n=4^B z$ and take $2B$ steps. The arms from $n+s_i$ are now
$$
                    3^{B-b_i}z+1.
$$
Each shift first reaches one and then runs on the two-cycle for an even number of steps. We prove the finite assertion using at most $1024B$ more bits. One shift needs none.

Write $B_0=b_{r-1}$ in the inductive step. For the earlier labels use an old restriction of length $t\le1024 B_0$. In the two-class case choose its orientation with the class matching the new label **lower**. When applied to the current arms the old free argument is multiplied by $3^{B-B_0}$. Its prescribed low bits are obtainable since this factor is odd. The old endpoint grades all increase by $B-B_0$, preserving the pattern. The new arm has grade at most $t$ and is strictly below the old ones if $t<B-B_0$.

For the strict inequality we maintain the stronger induction bound $t\le700B_0$, which is true initially. Merge the new arm with the matching old class, protecting the other class if present. If there is no matching class, the two current arms already suffice. When a third arm needs protection its initial gap from the middle one is at least 180. Section 1 preserves that gap through the tie, then §2 loses at most 164. No cross-class collision can occur. Since the initial grade difference is at most $B+t$, the elapsed additional time from the forms $3^{B-b_i}z+1$ through this merger is bounded by
$$
 t'\le5(t+5(B+t))+184=30t+25B+184.
$$
If the pattern is constant we are done. Otherwise reorient the two resulting arms with the desired grade gap by §1. Their current gap is at most $B+t'$, so the new nonzero tie occurs by time $u\le 6t'+5B+4$. Stripping its offset and growing the requested gap gives total additional time at most
$$
   2u+2+5\cdot180+1
   \le360t+310B+3119
   \le700 B.
$$
The last inequality uses $t\le700 B_0$, $B\ge1024B_0$, $B_0\ge1$. This proves the stronger induction bound and the theorem. The large constants are deliberately explicit so the statement does not rely on a uniform cost for an unspecified number of arms.

[directed]: https://rstation.ai/problems/collatz/papers/225
[sep]: https://rstation.ai/problems/collatz/papers/212
[rays]: https://github.com/GettysburgResearch/collatz/blob/f431078244e868dc699fad011044f0d5e7f76437/research/upper-bit-mergers/THREE_RAY_UPPER.md

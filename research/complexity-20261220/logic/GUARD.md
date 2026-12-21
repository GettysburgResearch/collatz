# Exponentially small relative changes through the full deadline

**PROPOSED.** Use the map $W$ and the circuit-to-descent reduction of [Machine](MACHINE.md). The map stays fixed. We select a different high integer $h_0$ of exactly the same bit length as before, independently of the input bits. Then all the previous first-descent conclusions hold, and for sufficiently large $K$ we have
$$
      |W(x)-T(x)|\le2^{-K/8}x,\qquad x=W^j(X),\quad 0\le j<n=\ell(X). \tag{1}
$$
Here $K=\Theta_A(n)$ as in Machine §6. In particular **bounded first descent stays P-complete with the promise of exponentially small relative changes on the entire run**. This includes YES trajectories after the drop. The comparison in (1) is local to the same state. No bound between iterates of $W$ and $T$ from the same launch follows.

The issue is the last $O(K)$ steps. The reserve argument in Machine guarantees survival on NO, but gives no control of the relative changes there. A scan that reads almost the entire state can leave a small high argument and make a large change. Two facts about the scan prevent this on suitable inputs.

## 1. Two properties of the syntax

Let $J=A+K+3$, $C=2A+8$ and $L=A+2CJ+2$. Call a step active if $a=v_2(x+1)\ge A$. Use $b,u,R,h$ as in Machine §§2–3. The number of low digits up to the cut in $x$ is $D=a+b+R$, with $h=\lfloor x/2^D\rfloor$ by the positive low part of $u$. At any such step with $h\ge2$ the calculation in Machine §6 gives
$$
                       |W(x)-T(x)|/x\le 6/h.                         \tag{2}
$$

**Missing word.** The low $D-4$ digits of $x$ contain no adjacent zeros. Indeed the start is $1^a0\,1^{b-1}0$ in read order, followed by the low scan of $u$ with its implicit first one removed. For $b=1$ the double zero is at the end. For $b\ge5$ the additional run of ones, zero and header can give adjacent zeros only in the final three bits. With $b=2,3,4$, ordinary symbols have no double zero and start with at least one one. A failed initial run test ends at the failure. An invalid four-bit field ends the scan. The extended fields 13 and 14 end in one, and adjacent zeros in their extensions can occur only among the final three bits. This proves the assertion even for malformed tapes.

**Long scans.** Consider a segment of at most $J$ steps. Call an active scan large if $D\ge12J$. Starting with the first large scan, the active steps up to the end can be divided into **at most two consecutive groups**. In each, the high argument $h$ is nondecreasing. We only need this for $J>A+3$.

To prove it, start at the large scan and use the block operation in Machine §5. Within the current block, the low syntax and cut are preserved during regular scans, with $h$ increasing weakly. If $a\ge J+A$ or $b\ge J$, the current block covers the remaining time. Otherwise $a<2J$ and $b<J$.

* The mode $b=1$ cannot then have a large scan. If $b\ge5$, the initial run in $u$ has length $R-2\ge J+A$. It remains in the block output. That output begins another block whose odd run alone covers the remaining time. This is the only possible second group.
* For $b=2,3,4$, let $c$ be the number of ordinary symbols encountered and $p=A+3$. After the current block, consuming each such symbol takes $p$ steps. The high argument passes along without loss, since removing the symbol leaves the exact suffix and its stop rule. Pair consistency is unnecessary and the consuming modes just copy. If $cp\ge J$ this suffices.
* Suppose $cp<J$. A large scan now requires an extended ending with at least two ones copied before the first additional zero. Let the two copied runs preceding zeros have lengths $r,s$, respectively. Either $r\ge J$ or $s\ge J+A$. Otherwise the whole scan in $u$ has length at most $1+cp+p+r+s+3<5J+4$, too small after including $a+b$. The ending specifies a symbol $D(A,4+r)$ or $D(A+1,3+r)$ in the notation of Machine (4). Its second parameter is at least 5. The symbol's own block therefore copies the following run and header with exactly the same high cut. If $r\ge J$ this block suffices. In the other case its output has an initial odd run of length $s+1\ge J+A$. The next block can begin a second group, again covering all the remaining time.

The first group thus never has to pay for a new arbitrary cut after **each** scan. In the last case the requirement of at least two ones before the first additional zero matters. It keeps the next block in the simple copy mode.

## 2. Choosing the high digits

The earlier reduction only needs $2^K\le h_0<2^{K+1}$. Write $Q$ for its odd count at date $K$ on YES. Define
$$
      B_r=2^{A+2}3^{L-A+Q+r},\quad 0\le r\le J+1,\qquad
      d_1=\lfloor K/4\rfloor,\quad d_2=\lfloor K/2\rfloor,\quad
      w=16\ell(K).
$$
For large $K$ the two $w$-bit fields in
$$
        h_0=2^K+z_1\,2^{K-d_1-w}+z_2\,2^{K-d_2-w},
        \qquad 0\le z_i<2^w,
$$
are disjoint. For each $r$ and each $d=d_1,d_2$ require that **all three** $w$-bit words
$$
   \left(\left\lfloor\frac{B_r h_0}{2^{K+\ell(B_r)-d-w}}\right\rfloor+e\right)
                      \bmod 2^w,\qquad e=-1,0,1,                       \tag{3}
$$
have two consecutive zeros. Count leading zeros within the $w$-bit word.

Such a choice exists. At a given depth fix the other field. As its own $z_i$ varies, the quantity inside the floor is affine with slope $B_r/2^{\ell(B_r)}$ in $[1/2,1)$. Each residue of the floor modulo $2^w$ therefore occurs at most four times. The fraction of words avoiding two zeros is at most $(3/4)^{\lfloor w/2\rfloor}$ by disjoint pairs. The total failing fraction is bounded by
$$
                   24(J+2)(3/4)^{\lfloor w/2\rfloor}=o(1).
$$
Enumerating the two fields and testing all $r$ takes logarithmic space by the uniform arithmetic input used in Machine §6. Both field lengths are logarithmic. The deterministic search has a high polynomial degree. Trying independent uniform fields also gives a checkable choice in bounded expected trials for sufficiently large sizes. No randomness is needed for the reduction.

## 3. Keeping the two windows valid

Through date $K$ we still have the earlier relative estimate $4\cdot2^{-K}$. On either answer, let $z=0$ for YES and 1 for NO. The state at date $K$ is
$$
    (2^L-1)+2^{L+2}h_K,\qquad
    3^{Q+z}h_0\le h_K<3^{Q+z}(h_0+1).
$$
The following $L-A$ steps are regular at $b=1$ with high argument at least $h_K$, so (2) suffices there. The state after those steps is exactly
$$
         X_0=2^{A+2}3^{L-A}(h_K+1)-3\cdot 2^A-1 .
$$
This follows from the regular recursion $y\mapsto3y+6$ on the odd factor. There remain exactly $J$ steps. Write $X_s=W^s(X_0)$, $q_s$ for their count of odd departures up to $s$, and
$$
             Z_s=2^{-s} B_{z+q_s}h_0,\qquad 0\le s\le J.
$$
Thus $X_0/Z_0=1+O(2^{-K})$. Also $X_0>3^{L-A}>2^{3CJ}$ and every $X_s>2^{2CJ}$ by the global lower step bound. An active scan with $D<12J$ consequently has $h\ge 2^{(2C-12)J}$. Before the first large scan all changes in (2) are negligible on the scale of the deeper window.

More explicitly, $Z_s$ is multiplied at each step by $1/2$ or $3/2$ according to the actual parity. The relative factor error for $X_s$ is bounded by $2|W(X_s)-T(X_s)|/X_s+1/X_s$, including the ordinary additive term. Multiplying these factors gives
$$
             X_s/Z_s=1+O(J2^{-K})
$$
up to and including the input to the first large scan.

Here is the window test at either depth $d$. Put $r=z+q_s$ and $E=K+\ell(B_r)-d-w-s$. If $|X_s-Z_s|<2^E$ and $X_s\ge Z_s/2$, then the $w$ digits of $X_s$ beginning at index $E$ contain two consecutive zeros by (3). The index is positive by the size of $B_r$. A scan with $h<2^{d-6}$ would imply
$$
       2^{K+\ell(B_r)-s-2}\le X_s<2^{D+d-6},
$$
so $D>E+w+4$. This puts the whole tested field inside the forbidden region of §1. Thus $h\ge2^{d-6}$.

Apply the test at $d_2$ to the first large scan. Its hypotheses follow from $J2^{-K}=o(2^{-d_2-w})$ and $Z_s<2^{K+\ell(B_r)+1-s}$. The first group now retains $h\ge2^{d_2-6}$ at all its scans. Through that group the factor argument yields $X_s/Z_s=1+O(J2^{-d_2})$. If there is a second group, apply the test at $d_1$ to its first input, since $J2^{-d_2}=o(2^{-d_1-w})$. It retains $h\ge2^{d_1-6}$ to the end. Combining with (2) proves (1), including when there is no large scan. Fixed finite cutoffs can be absorbed by adding unused gates before the output for the promise reduction.

## 4. Scope and replay

The bound is an ordinary **relative** error along the chosen finite launches. At an exponentially large state, a tiny relative change can still modify many lower digits, which is exactly what happens here. [Rigidity](RIGIDITY.md) rules out making the same asymptotic statement globally on all inputs of this map.

Run **python3 -B check_guard.py** for parser checks and two 97,641-bit launches, one of each answer. The first candidate $h_0=2^K$ passes (3) on these fixtures. The replay checks the first $K$ steps, batches only the proved affine reserve and tests every remaining step against the relative bound. It does not substitute for the two-group argument or verify all choices of fields.

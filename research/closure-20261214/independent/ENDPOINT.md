# Excluding the critical power at every fixed lattice spacing

This note strengthens the all-valuations case of [HEIGHT](HEIGHT.md) at the endpoint $\sigma=\log_3 2$. Write $\gamma=\log_2 3=1/\sigma$. Suppose $H$ is positive on sufficiently large positive odd values and
$$
                  H(Sx)\le(3/2^a)H(x)
$$
whenever both ends are in this range, with $a=v_2(3x+1)$. For each fixed integer $m\ge1$,
$$
 \boxed{\displaystyle
  \limsup_{\substack{x\to\infty\\x\ {\rm odd}}}
     \frac{x^\sigma}{(\log x)^{1-\sigma}}
       \big(\log H(x)-\log H(x+2m)\big)>0 .}                         \tag{1}
$$
In particular even an $O(x^{-\sigma})$ upper bound on the downward jumps is impossible. This uses actual finite paths with a logarithmic gain over $x^\gamma$. It does not increase the known elementary power $\gamma$ and makes no claim of priority for the excursion construction.

## One extra valuation

Use the integer coordinate $u=(x+1)/2$ of HEIGHT. For each $k\ge2$ choose an even $n$ with
$$
       2^k\le n<2^{k+1},\qquad 21\cdot3^{n+1}\equiv-1\bmod2^{k+2}.
$$
Indeed the powers of three modulo $2^{k+2}$ have order $2^k$ by $v_2(3^{2^j}-1)=j+2$ for $j\ge1$, proved by squaring. They are precisely the residues one or three modulo eight. The target $-1/21$ is three modulo eight.

Put $u=21\cdot2^n$. The represented input $x=2u-1$ is prime to three. Take $n$ moves of valuation one, one move of valuation two and $k$ further moves of valuation one. All are ordinary since the successive stages of the $u$ coordinate are
$$
         21\cdot2^n,\quad 21\cdot3^n,\quad
           \frac{21\cdot3^{n+1}+1}{4},\quad
           w=(3/2)^k\frac{21\cdot3^{n+1}+1}{4}.
$$
Thus $y=2w-1$ is prime to three and satisfies
$$
                       y\asymp x^\gamma(\log x)^{\gamma-1}.          \tag{2}
$$
The minimum on the path tends to infinity, independently of what happens after this segment.

## Transfer to local jumps

Suppose (1) fails. Put $\psi(t)=t^{-\sigma}(\log t)^{1-\sigma}$. Then the positive parts of the jumps in (1) are $o(\psi(x))$. We spell out how the comparison of [SUMMABLE](SUMMABLE.md) adapts to this pointwise bound.

For the two endpoint classes in (2) of that note the same inequality (10) holds with $a(w)=o(\psi(w))$ and $b(v)=o(\psi(v))$. Indeed the preliminary comparison (8) applies since the decreasing tail majorant of the jumps is $o(\psi)$ and is summable over dyadic scales. Along each of the increasing sequences in (3), the values at date $i$ lie between fixed positive multiples of $c^i$ times the starting value for $c=3/2$ or $4/3$. Therefore each expected cost in (7) is bounded by a fixed sum of jumps at that scale. The claimed little-oh follows from $\sum_{i\ge0}\psi(c^it)=O(\psi(t))$ by geometric summation. The two residue transfers after (10) use only bounded shifts and fixed affine maps of positive slope, preserving the estimate. The argument only needs high edges. Hence after scaling $H$ by a positive constant we have
$$
       \log(H(z)/z)=o(\psi(z))\qquad (z\to\infty,\ (z,6)=1).
$$
At every sufficiently high unit the left side is nonpositive, since the unit has arbitrarily high unit predecessors, as in SUMMABLE. But applying the height inequality to the actual segment above yields
$$
       \log(H(y)/y)\le -\log(1+1/(3x)).
$$
This contradicts $\psi(y)\asymp1/x$ from (2), proving (1).

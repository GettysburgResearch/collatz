# The joint fair series decodes its entire tape

**PROPOSED.** The affine series is the joint one in [PR 246, Diagonal][diag]. The decoding proof uses no information on ordinary Collatz trajectories. For separation under affine changes of coordinates we use the binary pair estimate [PR 248, Pair (P)][pair]. [Collisions](COLLISIONS.md) gives a quantitative version for densities. These are written arguments.

## 1. Experiment

On $L=\mathbb R\times\mathbb Z_3$ use the same fair bit for both coordinates of
$$
       F_e(z)=(3^e z+e)/2,\qquad e=0,1.
$$
An integer added to a pair is always added in both coordinates. For an infinite iid tape $E_1,E_2,\ldots$, take the limit
$$
       Z=\lim_m F_{E_1}\cdots F_{E_m}(0),\qquad \mu=\mathcal L(Z).
$$
The multipliers decay exponentially almost surely in each coordinate, by the strong law. In the real coordinate the square root moment is finite by subadditivity and $(1+\sqrt3)/(2\sqrt2)<1$. This is the gap series of Diagonal with the gaps between ones read from the left. Let $\pi:L\to S=L/\mathbb Z$ be the projection by simultaneous integer translation. The group $S$ is compact with fundamental region $[0,1)\times\mathbb Z_3$. Multiplication by three is an automorphism, since a unique choice of a digit to add makes the trit coordinate divisible by three. Write $\sigma=\pi_*\mu$.

There is a Borel set $W$ of full $\mu$-measure with the following properties.

1. On a conull set of tapes **the projected value alone** determines the tape, including the first bit.
2. If $u,v\in W$ and $\pi u=3^d\pi v$ for any integer $d$, then $d=0$ and $u=v$. In particular the projected laws $[3^d]_*\sigma$ are mutually singular for distinct $d$.
3. For a random projected point $z=\pi Z$, the equation
   $2^m z=3^q z'$ with $z'\in\pi W$ has exactly one solution $(q,z')\in\mathbb Z\times\pi W$ simultaneously for every $m\ge0$. It reads off the number of ones among the first $m$ symbols and the projected tail.

This separates a random tape from an integer orbit. Every simultaneous integer point projects to zero. It is essential that the set in these statements is conull for the fair series.

## 2. Decoding upstairs

Write a word map as $z\mapsto(3^q z+C)/2^m$. Here $C$ is the intercept numerator in **forward** order, so the innermost letter acts first. At fixed $m,q$ its residue modulo $2^m$ specifies the word. In fact the starting binary residue is $-3^{-q}C\bmod 2^m$, and the shortcut parities determine each of the successive bits of that residue. The last assertion follows by induction since at each departure the unread coefficient is odd after the step removes the exposed bit.

Given $Z$, the grade $q$ and the integer part $a$ of the real tail after $m$ symbols, there is at most one possible $C$. The real coordinate confines it to a half-open interval of length $3^q$, and the ternary coordinate specifies its residue modulo $3^q$. Thus in bits
$$
       H(E_1,\ldots,E_m\mid Z)
                \le \log_2(m+1)+ H(\lfloor Z_{\mathbb R}\rfloor).
$$
The last entropy is finite, for example by comparison to probabilities proportional to $(1+a)^{-2}$ and the square root moment.

On the other hand the chain rule gives exactly $mH(E_1\mid Z)$. After revealing a prefix the observation is equivalent to its tail value by an invertible affine change on the image, and the tail experiment is independent of the prefix. Hence $H(E_1\mid Z)=0$. Iterating the resulting measurable decision gives the entire tape. Restrict to a Borel set of tapes where this decoder works also on every shift and after prepending every finite word. This is still conull because each finite prefix has positive probability. Take $W$ to be its image, using the decoder to recognize the image. In particular every finite word map takes $W$ into $W$.

## 3. Separation under translation and dilation

Suppose $u=3^d v+c$ in $L$ with $u,v\in W$, $d\ge0$ and $c\in\mathbb Z$. Drive two shortcut inputs $3^d X+c$ and $X$ with $X$ uniform on the binary integers. By [Pair (P)][pair], with probability one there is a finite date when the two states agree and the grades satisfy
$$
           d+Q_m(3^d X+c)=Q_m(X).
$$
Only existence of one such prefix is needed. Call the two forward word maps $A,B$ respectively. Their slopes and intercepts give the exact identity
$$
                      A(3^d t+c)=B(t).
$$
Indeed equality of slopes is the grade condition, and evaluating at $X$ in the binary field proves equality of the constant terms. In particular $A(u)=B(v)$. Both codes are in the decoding set, so their prepended words must be identical. This forces $d=0$, then $c=0$. Swapping the points handles negative $d$. This gives the first two assertions. Finally
$$
       2^m\pi Z=3^{E_1+\cdots+E_m}\pi Z_{\rm tail}
$$
gives existence in the third, and separation gives uniqueness.

In particular $[2^m]_*\sigma$ is exactly a mixture of disjoint measures with binomial weights. Under Haar probability on $S$ the set $\pi W$ has measure zero since its translates under the automorphism $[3]$ are disjoint. Thus the projected law and the joint law are singular. At the same time
$$
 \|[2^m]_*\sigma-[3\cdot 2^m]_*\sigma\|_{\rm TV}
        = 2^{-m}\binom m{\lfloor m/2\rfloor}.
$$
Here TV is the supremum over events. This follows by shifting the binomial weights one place and using their unimodality. Singularity of the individual measures coexists with a sharp mixing rate under doubling.

[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/logspace_audit/PAIR.md

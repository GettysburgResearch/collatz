# Simultaneous steering on the square-root scale

**PROPOSED.** This strengthens the support bound in Lemma 1 of the [19 December logspace draft posted by Tristan Stérin](https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf). The use of coalescence to concentrate parity frequencies, multiplication by powers of three and randomization of count gaps comes from that draft. The proof below uses disjoint restrictions of the spectra and stops a martingale to avoid a loss in the number of labels. It is independent of the draft's verification status. The only Collatz input is proved in [PAIR.md](PAIR.md).

## Statement

Let $T(x)=(3^e x+e)/2$ with $e=x\bmod2$. For $m\le w$ consider
$$
 X_i=b_i+3^{a_i}H,\qquad b_i\in\mathbb Z_2,\quad a_i\in\mathbb Z,
$$
where the input $H$ is shared. Write $u_i(j)$ for the number of odd departures among the first $j$ steps of arm $i$. Set $\Delta_i=u_i(k)-k/2$. The vector $\Delta$ depends only on $H\bmod2^k$.

There is an absolute integer $B_0$ with the following property. Fix $C\ge B_0$ and take the integer $w$ sufficiently large depending on $C$. Suppose
$$
 w^{B_0}\le k\le w^C,\quad |a_i|\le w^C,\qquad
 |a_i-a_j|\ge 8\sqrt{k\log w}\quad(i\ne j), \tag{1}
$$
where $\log$ without subscript is natural. Then for **every** real Euclidean unit vector $\theta$ there is a choice of $H\bmod2^k$ such that
$$
 \theta\cdot\Delta\ge\sqrt{k}/16,\qquad
 \max_i|\Delta_i|\le 3\sqrt{k\log w}. \tag{2}
$$
In fact the fraction of choices giving (2) is at least $1/(2000w)$ for all sufficiently large $w$. By separation, the convex hull of the vectors subject to the coordinate bound contains the closed Euclidean ball of radius $\sqrt{k}/16$. No choice works for every direction simultaneously. The statement is uniform in the offsets.

## 1. Frequencies for a short future window

Write $t=\lceil K\log_2 w\rceil$, for an absolute integer $K$ to be fixed, $N=2^{t+1}$, $G=2^{t-1}$. On $\mathbb Z/N$ take $f(x)=(-1)^{T^t(x)}$ with normalized Fourier coefficients $\widehat f(h)=\mathbb E_x f(x)\exp(-2\pi ihx/N)$. Toggling bit $t$ preserves the first $t$ parities and adds an odd number to the final state. Consequently $f(x+N/2)=-f(x)$ and the Fourier support is odd. Its squared mass is one.

Let $\mathcal B$ be the odd frequencies of least absolute residue at most $N/w^{16}$. For $1\le c\le w^{18}$, (P) of [PAIR.md](PAIR.md) bounds the probability that $x,x+c$ give different signs. By Parseval,
$$
 \sum_h |\widehat f(h)|^2(1-\cos(2\pi hc/N))
 =2\Pr(f(x)\ne f(x+c))
 \ll\sqrt{\frac{1+\log(1+w^{18})}{t}}.
$$
For any odd $h\notin\mathcal B$, the average cosine over these $c$ has absolute value at most $w^{16}/(2w^{18})$ by the geometric sum. Thus choosing $K$ sufficiently large once and for all gives
$$
 \sum_{h\in\mathcal B}|\widehat f(h)|^2\ge0.99 . \tag{3}
$$

Call an exponent difference $d$ bad if
$$
 \sum_{h:\ 3^d h\in\mathcal B}|\widehat f(h)|^2>w^{-6}.
$$
Powers act modulo $N$, with inverses for negative exponents. The order of $3$ modulo $2^{t+1}$ is $G$ by $v_2(3^r-1)=2+v_2(r)$ for even positive $r$ and valuation one for odd $r$. For any odd $h$ the $G$ images of $h$ are distinct. Averaging over $d\bmod G$ therefore gives mean at most $|\mathcal B|/G=O(w^{-16})$ for the displayed sum. The fraction of bad residues is $O(w^{-10})$.

Suppose the current collection of exponents is $p_i$ and **every ordered difference** $p_j-p_i$ for distinct indices avoids this bad set. For arbitrary offsets $c_i$, let $F_i(z)=f(c_i+3^{p_i}z)$, using residues modulo $N$. Let $S_i=3^{p_i}\mathcal B$ and $U_i=S_i\setminus\bigcup_{j\ne i}S_j$. Translation changes Fourier phases only, so
$$
 \|\widehat F_i|_{S_i}\|_2^2\ge0.99,\quad
 \|\widehat F_i|_{S_j}\|_2^2\le w^{-6}\quad(j\ne i).
$$
Here and below a restriction denotes setting all other coordinates to zero. On the disjoint $U_i$, keep the term from each label on its own set. The corresponding sum has norm at least $\sqrt{0.99-w^{-5}}$ for any unit coefficient vector. The other terms on $\bigcup_i U_i$ have total norm at most $\sum_i|\theta_i|\sqrt{w\,w^{-6}}\le w^{-2}$. Restricting to the union and subtracting this error yields
$$
 \mathbb E_z\left|\sum_i\theta_i F_i(z)\right|^2\ge0.90 . \tag{4}
$$
The disjoint restrictions are essential. Merely bounding every inner product by a fixed small constant would lose a dimension factor.

## 2. Few bad dates on average

Take the low bits of $H$ fair and let $\mathcal F_s$ reveal its first $s$ bits. With those bits fixed, put $Z$ equal to the unread input. Directly iterating the affine branches gives
$$
 T^s(X_i)=c_{i,s}+3^{p_i(s)}Z,\quad
 p_i(s)=a_i+u_i(s).
$$
The intercepts are 2-adic integers. At every date the next parity of each arm is fair conditional on $\mathcal F_s$. For an ordered pair the difference $d_s=p_j(s)-p_i(s)$ is a martingale with increments of size at most one. Whether the two parities agree is determined before the next bit. At each change the sign is fair.

Put $M=4\sqrt{k\log w}$. By maximal Azuma,
$$
 \Pr\{\max_{s\le k}|d_s-d_0|>M\}\le2w^{-8}.
$$
By (1), zero is outside the band $[d_0-M,d_0+M]$. Stop at its first exit. Inside the band the expected length of a visit to any value $d$ before a change, counting the date of arrival, is at most $v_2(3^{|d|}-1)+2=O_C(\log w)$. Indeed equality of the next $l$ parities requires congruence of the two states modulo $2^l$. The difference is affine in $Z$ with slope of exactly that valuation. This bound is conditional on the arrival history.

The sequence of changes until exit follows simple symmetric random walk. One can extend the bit stream to define the next change and append independent fair signs after exit. The event of a change is known before its sign bit, and each nonzero difference changes eventually almost surely. Up to $k$ moves the expected number of visits to any one value is $O(\sqrt k)$ by summing the maximal point probabilities $O((j+1)^{-1/2})$ of the $j$-step binomial laws. Hence the expected number of physical dates through time $k-1$ spent at that value before exit is $O_C(\sqrt k\log w)$. Conditioning at the start of each visit suffices even when its length and the subsequent path are dependent.

The band contains $O(Mw^{-10}+G)$ bad integers. Thus the expected fraction of bad dates for this pair, including all dates after an exit as a loss, is at most
$$
 2w^{-8}+O_C\left((M w^{-10}+G)\frac{\log w}{\sqrt k}\right).
$$
Choose $B_0=2K+20$, so $G\le w^K$ and $G/\sqrt k\le w^{-10}$. Summing over ordered pairs proves
$$
 \sum_{s=0}^{k-t-1}\Pr(\mathcal G_s^c)=o(k), \tag{5}
$$
where $\mathcal G_s\in\mathcal F_s$ means that every ordered difference is good. This is a bound on occupation at a random date. All offsets may depend on the previously revealed bits.

## 3. From variance to directional steering

Let $M_j=\sum_i\theta_i(u_i(j)-j/2)$ and $\delta_j=M_{j+1}-M_j$. This martingale has $|\delta_j|\le\sqrt w/2$. By (4), on $\mathcal G_s$,
$$
 \mathbb E(\delta_{s+t}^2\mid\mathcal F_s)\ge 0.90/4 . \tag{6}
$$
Indeed $-2\delta_{s+t}$ is the sum of the future signs with weights $\theta_i$, and $t+1$ unread bits suffice.

Stop at the first $j\le k$ with $|M_j|\ge\sqrt k/4$, setting $\tau=k+1$ if no such date occurs. Put $p=\Pr(\tau\le k)$. By orthogonality of stopped increments,
$$
 (\sqrt k/4+\sqrt w/2)^2
 \ \ge\ \mathbb E M_{\tau\wedge k}^2
 =\sum_{j<k}\mathbb E[1_{\{\tau>j\}}\delta_j^2].
$$
Retain $j=s+t$ for $0\le s<k-t$. Replacing $\tau>s+t$ by $\tau>s$ increases this sum by at most $wt/4$, since each realized crossing straddles at most $t$ such windows. The enlarged indicator is $\mathcal F_s$-measurable. Equations (5) and (6) give
$$
 (\sqrt k/4+\sqrt w/2)^2
 \ \ge\ (0.90/4)\big((k-t)(1-p)-o(k)\big)-wt/4 .
$$
Thus $p\ge0.70$ for large $w$. The stopped absolute value has expectation at least $p\sqrt k/4$, and conditional Jensen yields $\mathbb E|M_k|\ge p\sqrt k/4$. Since $\mathbb E M_k=0$,
$$
 \mathbb E(M_k)_+\ge0.0875\sqrt k .
$$

Each individual odd count has the binomial $(k,1/2)$ law. Hoeffding and a union bound make the probability of violating the coordinate restriction in (2) at most $2w^{-17}$. By Cauchy–Schwarz and $\mathbb E M_k^2\le wk/4$, that event contributes $o(\sqrt k)$ to the positive expectation. Even after discarding outcomes with $M_k<\sqrt k/16$, at least $0.02\sqrt k$ remains for all sufficiently large $w$. Applying Cauchy–Schwarz again proves probability at least $1/(2000w)$ for (2).

## Interpretation

The conclusion requires choosing fresh digits. The coordinates remain close to half-density, even though the direction can be prescribed. In particular it cannot be used to assign the actual initial trajectory of a least nonconvergent positive integer, whose odd density must exceed $3/5$ on every prefix. The constant $K$ above may be very large. The argument gives polynomial lengths, not a practical circuit construction with small parameters.

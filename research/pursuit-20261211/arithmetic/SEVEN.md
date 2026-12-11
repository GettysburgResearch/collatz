# Occupation below the cube-root exponent without 7 modulo 8

**PROPOSED written theorem.** Use \(T(x)=x/2\) for even x and \((3x+1)/2\) for odd x. For every finite simple positive trajectory with no term congruent to 7 modulo 8, and every \(X\ge1\),
\[
                  \#\{i:x_i\le X\}\ \le C X^{3/10}.                  \tag{1}
\]
The constant is absolute and ineffective. The trajectory can be as long as desired. Counting one least period is allowed. Thus a cycle avoiding the class, with p odd departures and greatest odd state M, would satisfy
\(M\gg p^{10/3}\). On an escape that eventually avoids the class, the maximum among the first n states after the last hit is \(\gg n^{10/3}\). This concerns maxima, not a lower bound of this size at every date. Neither rapid escape nor very high cycles are excluded.

The proof combines the arithmetic separation and Fourier method of [Weaver, Paper 28, §§7–8](https://rstation.ai/problems/collatz/papers/28/v3) and [Paper 92, §§2–6](https://rstation.ai/problems/collatz/papers/92) with a four-copy estimate for an automaton forbidding 111. We give the arithmetic separation below so that only the classical p-adic Subspace Theorem is needed for it. The target **also contributes a fourth moment**. The saving below \(1/3\) here does not follow from the unrestricted exponent. Relevant earlier work includes [Paper 186](https://rstation.ai/problems/collatz/papers/186) on first-event counts and [Paper 188](https://rstation.ai/problems/collatz/papers/188) on occupation with additional restrictions near the negative cycle through −5. We impose no restriction there.

## A weighted four-word calculation

Write \(\theta=\log_3 2,\ \gamma=1/\theta\). Call a binary word legal if it contains no 111. This is the restriction on the parity bits of the given trajectory. Three consecutive odd inputs start exactly at 7 modulo 8, by applying the odd branch twice.

Give a word w weight \(19^{q(w)}\), with \(q(w)\) its number of ones. The total weight on legal words of length t is at most \(C_0(8.392)^t\). For \(t\ge3\), split off the initial 0, 10 or 110, obtaining the recurrence with coefficients \(1,19,19^2\) at distances 1, 2, 3. The claimed bound follows by induction since \(u^3\ge u^2+19u+19^2\) at \(u=8.392\).

Take four simultaneous legal words of length t. At each step prescribe the XOR of their next four bits, in any way depending on all previously chosen bits. This includes a fixed prescription per history, even an adversarial one. The sum of the products of their weights is at most
\[
                              C_1\,3086^t .                         \tag{2}
\]
Here and below constants are independent of all word lengths and prescriptions.

The automaton state for one word is its trailing ones count, in \(\{0,1,2\}\). Write \(i,j\) for the number of words in states 0 and 1, so \(4-i-j\) are in state 2. In each tuple, u words in state 0 and v in state 1 take bit 1. With the given XOR e the potential \(F_{ij}\) satisfies
\[
 \sum_{\substack{0\le u\le i,\ 0\le v\le j\\u+v\equiv e\bmod2}}
 \binom iu\binom jv\,19^{u+v} F_{4-u-v,u}
                 \le3086 F_{ij}, \qquad e=0,1.                      \tag{3}
\]
For \(j=0,1,2,3,4\), use the following rows, starting at \(i=0\).

```
3240941108 15617719422 114947319378 820830112174 10000000000001
5054497863 33608915163 259559830291 2536254776983
16689544562 100438039372 954771904832
49881082384 348173801485
220817820922
```

All entries are positive. Induct on the remaining steps using (3), starting the four words at state zero. This proves (2). See [the Lean calculation](Seven.lean) for the integer certificate.

## Counting original starts

For an integer \(N\to\infty\) fix
\[
         K=50N,\quad p=17N,\quad L=16N,\quad s=2N,\quad K=s+3L .
\]
Count original inputs \(1\le x\le 2^K\) such that the word through \(K+p\) shortcut steps is legal and
\[
             Q_{18N}\ge \theta(18N)-40,\qquad
             Q_{67N}\ge \theta(67N)-40,                             \tag{4}
\]
where \(Q_i\) counts ones in the first i bits. We show the count is \(O(2^{15N})\).

For any word w of length l use its carry
\[
 C(w)=\sum_{a:w_a=1}2^a3^{\#\{b>a:w_b=1\}},\qquad
 2^l T^l x=3^{q(w)}x+C(w)
\]
when x produces w. In particular \(C(w)<2^l3^{q(w)}\). For a legal length-L chunk,
\[
                      C(w)\le C_2 L\,2^{(2\gamma/3)L}.             \tag{5}
\]
Indeed a suffix of length d has at most \(2d/3+1\) ones. Each summand is at most \(3\cdot2^{a+(2\gamma/3)(L-a)}\). The exponent \((2\gamma/3)L\) is less than \(16.92N\), so there is a fixed positive exponential margin to p bits.

Fix the prefix of length s and the number of ones of each of the three length-L chunks. Write \(Q=Q_K\). A chunk starting at j and ending at \(j+L\) has parameters
\[
          m=K-j,\qquad n=Q_{j+L},\qquad W=[2^{-m}C(w)]_{3^n}.
\]
Brackets denote the least nonnegative residue. In particular \(n\ge Q_{18N}\). Put \(Z=(2^m W-C(w))/3^n\), an integer. Take the residue modulo one to be zero. The prefix has an analogous contribution with \(m=K,n=Q_s\). In the group modulo \(3^Q\), the actual first endpoint \(y=T^Kx\) equals the sum of the four contributions \(3^{Q-n}W\), by the affine identity. Each is in \([0,3^Q)\), and \(0<y<2\cdot3^Q\). Therefore, as an integer, y is that sum plus \(a3^Q\) for one of a bounded number of integers a. This is an upper counting argument, so we can try all these a.

Reduce this last identity modulo \(2^p\). Every length-p continuation z of y prescribes the single residue
\[
                           R(z)=[-3^{-q(z)}C(z)]_{2^p}.
\]
The choice of the first K bits determines at most one original x in the stated interval by the same formula modulo \(2^K\). Thus it suffices to count triples of chunks and legal tails z obeying the one modular equation between \(R(z)\) and the sum of the three chunk outputs, plus a fixed translation. Ignoring cross-boundary restrictions in the four words only increases the count.

## Why fourth moments are controlled

For each chunk law put the **unnormalized** weight \(19^{q(w)}\) at its output \(3^{Q-n} W\bmod 2^p\), summing multiplicities. For the tail law put \(19^{q(z)}\) at \(R(z)\). For an integer-valued finite group output, the fourth power of the Fourier norm with normalized counting measure on the dual is the weighted number of quadruples with output sum of copies 1 and 2 equal to that of copies 3 and 4. This follows by expanding and summing characters. The Fourier transform here sums over the original group without a normalizing factor.

**Chunk separation.** All four chunks in a single moment have the same m,n and total number of ones. Denote the signed combination of their carries by D, with signs \(+,+,-,-\). Their signed W sum is a multiple of \(2^p\), since \(3^{Q-n}\) is odd. Hence
\[
        D=U-V,\qquad U=2^{m+p}a',\qquad V=3^n b'
\]
for integers \(a',b'\), with \(|U|,|V|\ll2^m3^n\). These bounds use \(W<3^n\) and \(C<2^L3^{q(w)}\), where \(L\le m\) and \(q(w)\le n\). By (5), \(|D|\le 2^{p-\epsilon N}\) for some fixed \(\epsilon>0\) and sufficiently large N.

For all sufficiently large N, necessarily \(D=0\). Otherwise U and V are both nonzero since \(m+p\ge p\) and \(\gamma n\ge18N-40\gamma\). At infinity use the forms \(U,U-V\), and at two and three the two coordinate forms. The product of absolute values is
\[
            \ll 2^m 3^n\,2^{p-\epsilon N}\,2^{-m-p}3^{-n}
                            =2^{-\epsilon N}.
\]
Make the integer pair primitive, which cannot increase this product. Its maximum coordinate is at most \(2^{O(N)}\). By [the p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1) all exceptions are in a finite union of rational lines. On any line with \(D\ne0\) and \(U\ne0\), \(|D|/|U|\) is a fixed positive constant. That contradicts the bounds since \(|U|\ge2^{m+p}\). This argument is uniform in all the integer parameters.

**Triangular bits.** For a fixed total \(q(w)=h\),
\[
         C(w)=3^h\sum_{i:w_i=1}2^i3^{-q_{i+1}(w)}.
\]
At bit i modulo \(2^{i+1}\) the contributions of earlier bits are fixed by their prefixes and h, later bits do not matter, and changing bit i adds an odd multiple of \(2^i\). Thus a signed carry sum equal to zero determines the XOR of the four next bits given all earlier bits. The signs agree modulo two. The identical argument with the outside factor \(3^h\) removed applies to the signed sum of the tail residues \(R(z)\), where the tail weights need not coincide. Consequently (2) bounds the fourth powers of the three chunk norms by \(C_1 3086^L\) each, and the fourth power for the tail by \(C_1 3086^p\).

## Exponent and induction

Fourier inversion and Hölder on the four factors bound the weighted count by \(C_1\,3086^{(3L+p)/4}\) for the fixed prefix, chunk counts and translation. Summing the prefix weights, the bounded translations and the polynomially many totals, then removing the weight using (4), gives the upper bound
\[
              O\left((L+1)^3\,8.392^{2N}
                        3086^{65N/4}\,19^{-67\theta N+40}\right).
\]
Indeed every actual tuple, with its prefix, has weight at least \(19^{67\theta N-40}\). The base-two exponent per N, excluding the polynomial and fixed factors, is bounded above by
\[
       2(3.070)+\tfrac{65}{4}(11.592)-67(0.6309)(4.2479)<14.951 .
\]
The elementary inequalities are included in the integer certificate. This proves the desired \(O(2^{15N})\) bound.

Now let \(F_N\) be the maximum number of states at most \(2^{50N}\) in any finite simple avoiding path. Ignore its final \(67N\) terms. Among the other selected starts, those failing the first inequality in (4) map at time \(18N\) to distinct states at most \(2^{50(N-1)}\). The starts failing the second have the same property at time \(67N\). In fact, at either low-count time t,
\[
    T^t x\le 2^{-\gamma40} 2^{50N}+(3/2)^t\le2^{50(N-1)}
\]
for large N, by \(C(w)\le3^t\), \(40\gamma>50\) and \(67(\gamma-1)<50\). The endpoints are states of the very same simple path. It follows that
\[
                   F_N\le 2F_{N-1}+67N+C_3\,2^{15N}.
\]
Induction gives \(F_N=O(2^{15N})\), and rounding up the scale proves (1).

## Status

The finite potential and numerical tests are separate from the written proof. In particular the arithmetic separation, Fourier argument and asymptotic induction require review. No numerical period cutoff or bound on the waiting time from a given positive integer to 7 modulo 8 follows.

# A covering inequality at every modulus

**Finite observation.** Work with consecutive distinct positive shortcut states $x_i$, $0\le i<K$, in $[2^{N-o(N)},2^{N+o(N)}]$, with $\log_2 K=(\delta+o(1))N$, $\delta>0$. Put $X=x_I$ for a uniform date, cyclically read for sampling only, and let $H_m$ denote the Shannon entropy in bits of the first $m$ parity letters at that date.

Take positive lengths $l_1,\ldots,l_d=O(N)$ with $d$ fixed. Attach **any positive integer moduli** $q_0,\ldots,q_d$ to the cut dates $0,l_1,l_1+l_2,\ldots,\sum_i l_i$. If
$$
                   \log_2\gcd(q_{i-1},q_i)\ge l_i-o(N)
                        \qquad (1\le i\le d),
$$
then
$$
                 \sum_{j=0}^{d} H(X\bmod q_j)
                               \ge H_{\sum_i l_i}-o(N).          \tag{1}
$$
In particular for any $q$ with $\log_2 q\ge N/d-o(N)$,
$$
                        H(X\bmod q)\ge \frac{\delta N}{d+1}-o(N).
$$
No coprimality condition at two or three is needed.

Indeed on a block of length $l=O(N)$ with $r$ odd departures, the two endpoint residues and $r$ determine the integer offset $C=2^l x_{i+l}-3^r x_i$ modulo the adjacent gcd. The height strip implies $\gamma J_j-j=o(N)$ for every internal prefix and suffix by log telescoping. Hence $0\le C\le 2^{l+o(N)}$ by the explicit weighted sum of the odd letters. This leaves at most $2^{o(N)}$ lifts. Once $C$ is fixed, the starting residue modulo $2^l$ is fixed by inverting $3^r$. This recovers the whole parity word on that block. The $d$ odd counts cost $O_d(\log N)$ bits and exceptions wrapping around the end cost $o(1)$ bits by sending the date directly. Subadditivity of entropy gives (1). The second display follows by using equal lengths $\lceil N/d\rceil$, since the first $N+o(N)$ parity letters identify the state, and changing a length by $o(N)$ changes the word entropy by at most $o(N)$.

The estimate also holds outside this strip if the gcd requirement is raised to $\gamma l_i-o(N)$ and the upper scale bound is retained for the consequence. Indeed every offset satisfies $C\le\sum_{j<l}2^j3^{l-1-j}=3^l-2^l$. The strip is what permits the sharper local cost.

A limitation is the repeated payment for endpoint readings. With $d=1$ this only gives half the word entropy. Merely placing the same modulus on many dates cannot recover more than the total entropy of the start. One can pass to the conditional form of (1) by conditioning on any common label, keeping the $d+1$ corresponding conditional reading entropies individually. They need not be equal after conditioning.

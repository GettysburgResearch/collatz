# Locating a batch from its last carry

Use [ASSEMBLY](ASSEMBLY.md) on a tail of physical length N
numbered from 0, with
\[
 X=S_{0:N}+2^{-T_{0:N}}\xi,\qquad
 J=\lfloor T_{0:N}\rfloor,\qquad
 a_l=W_0+A_{0:l},\quad R_l=2^{-a_l}x_l,\quad z_l=-\log_2|R_l|.
\]
Assume the obstruction of [CAUSAL](CAUSAL.md) with
\[
 B_i=-\log_2|x_{i+1}|,\qquad
               \int_{e_0\ne0}\log_2(1+B_0)\,d\nu<\infty .         \tag{1}
\]
Write \(Z_i,N_i(h)\) as in [OCCUPATION](OCCUPATION.md)
for a site i of nonzero carry. In particular \(Z_i\) is
integrable there. Define an integrable cost per nonzero carry
\[
                      C_i=1+Z_i+\log_2(1+B_i).
\]

Suppose the prefix before site b is known, with contribution
\(s=S_{0:b}\). At an observation depth \(j\le J\), use
the midpoint \(\widehat X_j\) of the observed dyadic cell.
For a trigger \(|\widehat X_j-s|>16\cdot2^{-j}\) put
\[
                  H=\lceil-\log_2|\widehat X_j-s|\rceil+2 .
\]
Then \(H\le J\), and \(z_b<H\) since
\(X-s=R_b+2^{-T_{0:N}}(\xi-\widetilde x_N)\).
Also \(z_N\ge T_{0:N}\), and \(R_l=R_{l+1}\) at zero carries.
Hence one can take t to be the first site at or after b with
\(e_t\ne0,\ z_{t+1}\ge H\). The batch through t has
\(z_l<H\) at every \(b\le l\le t\), and includes a first
nonzero carry i.

**Claim.** The whole word from b through t has a prefix code,
given the environment and H, costing at most
\[
                       O\left(\sum_{b\le l\le t:e_l\ne0} C_l\right).
                                                                    \tag{2}
\]
The implied constant is independent of lengths, positions and
the distribution. In particular there is **no charge for the
size of the initial input depth** \(-\log_2|x_i|\).

## 1. The last site

First send \(h=\lceil B_t\rceil\). Use the chronological list
of sites \(b\le l<N\) satisfying
\[
                           a_{l+1}\ge H-h .
\]
It contains t by the exit condition. For each candidate
\(l<t\), \(z_{l+1}<H\) implies
\(\log_2|x_{l+1}|\ge-h\). Split these sites \(l+1\)
into runs ending at their next nonzero carry p, allowing
\(p=l+1\). These p are among the batch pulses. By OCCUPATION,
the rank of t starting at one is bounded by
\[
         1+\sum_{b\le p\le t:e_p\ne0} N_p(h)
           \le 1+h^6\sum_{b\le p\le t:e_p\ne0}2^{Z_p}.
\]
Use ordinary prefix codes of length \(O(1+\log_2 n)\) for
positive integers n to send h and the rank, then send the
bounded symbol \(e_t\). Taking logarithms in this display
bounds the cost by (2), since the logarithm of the sum is
at most the logarithm of the number of pulses plus the largest
\(Z_p\).

## 2. The earlier sites

Suppose the suffix from a nonzero site q through t is known.
Send a bit to indicate whether there is any earlier pulse
in the batch. If so denote the previous one by p. From the
known suffix compute
\[
        R'_q=-\sum_{q\le l\le t}2^{-a_l}e_l/P,\qquad
        v=\max(2^{-H},|R'_q|).
\]
The omitted term is \(R_{t+1}\), of absolute value at most
\(2^{-H}\). Since \(|R_q|>2^{-H}\),
\[
                   \tfrac12 |R_q|\le v\le2|R_q| .
\]
There is no need for a margin in the first-exit test.

Send \(h=\lceil B_p\rceil+2\). Among \(b\le l<q\) use
the list in **decreasing** order satisfying
\[
                         a_{l+1}+\log_2 v\ge-h .
\]
It contains p, since \(R_{p+1}=R_q\). For every such candidate
with \(l\ge p\), all its intervening carries between \(l+1\)
and q exclusive are zero. Thus \(R_{l+1}=R_q\), giving
\(\log_2|x_{l+1}|\ge-h-1\).
The rank is at most \(N_q(h+1)\). Sending h, the rank and
the symbol costs \(O(1+\log_2(1+B_p)+Z_q)\). Repeat from p,
ending when no earlier pulse remains. Every term is charged
a bounded number of times, proving (2).

In particular, when such batches are disjoint and every pulse
they contain belongs to a translated event with vanishing
\(\nu\)-mass at a nonzero carry, stationarity and integrability
make their combined weighted cost \(o(1)N\) as the event shrinks.
This last conclusion does not require integrability of any
environmental radius.

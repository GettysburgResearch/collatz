# A near-uniform lower layer from two separate contributions

**Proposed written theorem with the inputs of [TRANSFERS](TRANSFERS.md).**
The functions of the two pieces in TRANSFERS satisfy an
additional entropy constraint. Each one is itself a sum
of two shorter contributions. For the Bernoulli reference
law their sum is nearly uniform in collision entropy on
a lower layer. We prove this without an equidistribution
assumption on the original words.

All logs in this note are binary except \(\ln\).
With \(\alpha=1/\log 3\), \(\gamma=1/\alpha\) and h binary
entropy in bits, the conclusions are as follows.

* For intervals of length \(2^L e^{o(L)}\) with critical
  flat clocks \(Q_i=\alpha i+o(L)\) through \(3L/2\),
  the upper limiting exponent in L is at most
  \(0.93331323\).
* In the one-sided translated interval bound
  [TRANSFERS (1)](TRANSFERS.md), use the same barrier
  \(\varepsilon=10^{-7}\) through \(\lceil1.8L\rceil\).
  The exponent can be taken to be
  \[
                           \eta=0.065052 .
  \]
  This also applies to the consequences of that estimate
  under the transfer in
  [FLOOR](https://github.com/GettysburgResearch/collatz/blob/88e89e1291d5dfb5d6bf8dc8f60e327bd98e9431/research/delayed-parity-20261212/slopes/FLOOR.md)
  and the inputs cited there, as explained in TRANSFERS.

The result uses the Subspace Theorem as in TRANSFERS §1 and
the signed matrix estimate of BIAS and CARRY_MARGIN as in
TRANSFERS §2.

## 1. Carrying differences through the same formula

Take a word of length L partitioned into a fixed number
of pieces of prescribed grades. For one piece W at
position s, write \(r\) for the grade through its end,
and use the function \(A_W\) of TRANSFERS (2). Choose a
depth \(\ell\asymp L\) and suppose
\[
               D_W\le \min(3^r,2^\ell)2^{e+o(L)},\qquad e\ge0 .
\]
For one residue of \(A_W-A_{\widetilde W}\) modulo
\(2^\ell\) there are at most \(2^{e+o(L)}\) different
integer values of \(D_W-D_{\widetilde W}\), uniformly for
pairs of allowed words with the same fixed grades.

Indeed compare two pairs. In the proof of TRANSFERS (4)
replace the differences of V and D by differences of
**pair differences**. The V difference now has magnitude
at most \(2\cdot2^{L-s}\); the constant factor makes no
difference in the Subspace Theorem argument. The proof
excludes distinct values of the D difference in intervals
of length \(\min(3^r,2^\ell)2^{-\delta L}\) for every fixed
\(\delta>0\), proving the assertion.

## 2. Collision entropy for a reference law

For finite nonnegative measures write
\(E(\mu)=\sum_x\mu(x)^2\), in either the integers or the
indicated cyclic group. Let
\[
                           \chi=1-\log(1+(2\alpha-1)^4).
\]
On words W of length n use the product Bernoulli-\(\alpha\)
law restricted to any allowed class of one fixed grade,
**without renormalizing**. Push this measure forward by D
and call the result \(\pi\). Then for the reflected
measure \(\check\pi(x)=\pi(-x)\),
\[
                    E(\pi*\check\pi)\le 2^{-\chi n}.            \tag{1}
\]
To see this, first extend D modulo \(2^n\) to all words
by keeping the designated total grade in its formula
regardless of the grade of the word. Use inverses of
three for any negative powers. This is still triangular
with unit diagonal in the bits. Before restriction, take
two independent words. The next binary digit of the
difference of the two images modulo \(2^n\), given both
individual lower words, is an XOR up to a known flip.
Hence the conditional sign bias in absolute value is
\((2\alpha-1)^2\). Given just the lower digits of the
difference it is at most this much. When a bit is revealed
the sum of squared probabilities can therefore grow by
a factor at most \((1+(2\alpha-1)^4)/2\) per bit,
starting from one. Restriction only reduces masses and
lifting from residues to integer differences can only
reduce the sum of squares. This proves (1).

For the restricted product law pushed forward instead by
\(A_W\bmod 2^\ell\), call the measure \(\sigma\). By §1,
\[
             E(\sigma*\check\sigma)\le 2^{e-\chi n+o(L)}.       \tag{2}
\]
Indeed in each residue bin use Cauchy–Schwarz on the
at most \(2^{e+o(L)}\) possible D differences, then sum
over bins, using that splitting a D difference among
several bins never increases its squared-mass total.

Now take any two successive pieces \(W_1,W_2\), individually
restricted as above with lengths \(n_1,n_2\), losses
\(e_1,e_2\), and **independent** under the reference.
Their sum of contributions modulo \(2^\ell\) has measure
\(\sigma_1*\sigma_2\). Pairing equal sums as equal
differences and applying Cauchy–Schwarz gives
\[
 E(\sigma_1*\sigma_2)
   \le\sqrt{E(\sigma_1*\check\sigma_1) E(\sigma_2*\check\sigma_2)}
   \le 2^{(e_1+e_2-\chi(n_1+n_2))/2+o(L)}.                       \tag{3}
\]
There is no loss in using a **single** contribution for the
joined word instead of the two terms in (3), up to a constant
factor in this bound. In fact the two lifts \(2^{s_i}V_i\)
add to the lift of the joined word modulo \(2^L\), and
the difference is either zero or \(2^L\). The corresponding
contributions differ by zero or \(3^{q_{\rm total}}\).
The joined-word measure is consequently bounded by a sum
of two translates of the convolution.

## 3. Actual laws and two price levels

Write J for the joined word and R for its single contribution
on the lower \(\ell\) bits. Allow **any** actual law on J
supported on the prescribed classes of the pieces. If \(T_J\)
is the expected negative log mass of the product reference
on J, then
\[
       H(R)\ge\frac{\chi |J|-e_1-e_2}{2}
                        -2\,[T_J-H(J)]-o(L).                    \tag{4}
\]
Indeed for a probability P and a nonnegative reference Q
on the same support, \(H(P)\ge-\log E(Q)-2D(P\|Q)\).
This follows from nonnegativity of the relative entropy
of P against \(Q^2/E(Q)\), with the square taken pointwise.
Here \(D(P\|Q)=\sum P\log(P/Q)\) even for a subprobability
Q. Apply it after projection to R, use (3) and the
log-sum inequality under projection. All assertions also
hold conditionally on fixed auxiliary data by averaging.

Split the first L bits into two long words J and J'.
Take the low \(\ell=\lfloor m/2\rfloor\) digits and then
the higher \(m-\ell\) digits of their contributions of
full depth m. Use (6) of TRANSFERS on each level separately,
on the high part conditioning on **both** individual low
parts. Given those two parts, high addition is the sum
of the high inputs with a known offset. The higher
parity bits are again triangular in the digits of this sum,
since all low bits are then fixed. This is exactly the
hypothesis used in the signed estimate. The chain rule,
followed by dropping the other input's low part in each
individual entropy on the right, gives the following.

Use the signed parameters
\((\rho_2,\lambda_2)=(.18795,.85745)\) on the high part.
On the lower part use the first bound of TRANSFERS §2
with \(\rho_1>\rho_2\), \(\lambda_1=1/(1+\rho_1)<\lambda_2\).
For \(i=1,2\) let
\[
  d_i=\frac{1+\rho_i}{1-\rho_i},\quad D_i=\alpha\log d_i,\quad
  K_i=2-2\lambda_i-\log(1-\rho_i)-D_i .
\]
Use \(R,R'\) for the low parts of the two contributions.
Let \(E_1,E_2\) bound the log multiplicities of the two
long words at **full** depth m, as in TRANSFERS (4).
For B the following m parity bits, split at \(\ell\)
into \(B_1,B_2\), put
\[
       P_i= (K_i+D_i)|B_i|-\mathbb E(q_{B_i})\log d_i .
\]
After fixing the grades and correction k as in TRANSFERS,
\[
 \begin{split}
 H(J,J')\le{}&
 \lambda_2[H(J)+H(J')]+(1-\lambda_2)(E_1+E_2)\\
 &-(\lambda_2-\lambda_1)[H(R)+H(R')]
                       +P_1+P_2+o(L).                            \tag{5}
 \end{split}
\]
For the conversion from the full contributions back to
the long words, charge the remaining joint uncertainty by
the sum of the two individual uncertainties, as in
TRANSFERS (7). It is essential here that (4) is a **lower**
bound for the low entropy.

For the critical flat case take \(m=L/2\) and both long
words of length m, each split in half, up to rounding.
All multiplicity losses are \(o(L)\) and the total
reference price is \(L h(\alpha)+o(L)\). Apply (4) on
each side of (5). The coefficient of \(H(J)+H(J')\)
is now \(2\lambda_1-\lambda_2>0\), so we can bound that
sum by \(L h(\alpha)+o(L)\). The limiting rate is at most
\[
 \lambda_2 h(\alpha)
       -(\lambda_2-\lambda_1)\chi/2+(K_1+K_2)/4 .                 \tag{6}
\]
At \(\rho_1=.256\) this is below .93331323.

## 4. The one-sided test

Use the profile and cut of TRANSFERS §3, writing
\(\Delta(t)=\gamma q(t)-t,\ r(t)=q'(t)\). The limiting
lengths of J and J' relative to L are s and \(1-s\).
Use \(m/L\to m_*\) from TRANSFERS (9). Each long word
is split in half to apply (4). We fix the grades of
all pieces used and the correction k at a logarithmic
cost. All bounds below allow \(o(L)\) errors.

The full multiplicities give
\((E_1+E_2)/L\le\varepsilon+o(1)\).
For the lower layers denote the four losses in §1 by
\(e_i\). We claim, with \(\bar r\) the mean of r separately
on each of the two long words,
\[
       \limsup\sum_{i=1}^4 e_i/L
           \le(\gamma/2)\int_0^1 |r-\bar r| +4\varepsilon.       \tag{7}
\]
For a long word occupying the interval I, write \(l=|I|\).
We have
\[
     m_*-l\ge-\varepsilon,\qquad
     \int_I(\gamma r-1)\le m_*-l
\]
by the cut in TRANSFERS. For either half H of I, the log
numerator per L is bounded by
\[
 \frac l2+\max_{S\ {\rm suffix\ of}\ H}\int_S(\gamma r-1)
 \ \le\ \frac l2+\frac{\max(0,m_*-l)}2+
                            \gamma\int_H(r-\bar r)_+ .
\]
Its excess over \(m_*/2\) is at most
\(\varepsilon/2+\gamma\int_H(r-\bar r)_+\).
The comparison with the log power of three through the
piece needs loss at most \(\varepsilon\), by the global
barrier. Use the larger of the two losses, and sum.
The integral of the positive part on each long word
is half the absolute deviation, proving (7).

For (5) take \(\rho_1=.2246\). Average this inequality with
the original full-depth signed bound, giving (5) weight
\(w=1/8\). Equivalently use
\[
 \lambda=\lambda_2,\qquad \delta=w(\lambda_2-\lambda_1),
 \qquad K=K_2+w(K_1-K_2)/2,\qquad D=D_2+w(D_1-D_2).
\]
Since \(d_1>d_2\), the barrier at the ends of \(B_1\)
and B gives for the averaged price per L at most
\(Km_*+D(\Delta(1)+\varepsilon)\).
Use (4), (7), and
\[
       (T_J+T_{J'})/L=h(\alpha)-\alpha b_\alpha\Delta(1)+o(1),
            \qquad b_z=\log(z/(1-z)).
\]
The remaining coefficient of the two long word entropies
is \(T=\lambda-2\delta>0\). Their sum divided by L is
bounded by \(\int_0^1 h(r)\) via the limiting profile
partitions used in RECORDS §2. We get the rate bound
\[
 \begin{split}
  &T\int_0^1 h(r)
     +2\delta[h(\alpha)-\alpha b_\alpha\Delta(1)]
     -\delta\chi/2+(\delta\gamma/4)\int_0^1 |r-\bar r|\\
  &\hspace{12mm}
     +K m_*+D\Delta(1)+(1-\lambda+D+2\delta)\varepsilon.          \tag{8}
 \end{split}
\]

## 5. Closing the scalar comparison

Retain the three intervals of TRANSFERS §3, of lengths
\(s,1-s-j,j\). Let x take the respective values
\[
           x_1=.6485,\qquad x_2=.6116,\qquad x_3=.64842 .
\]
Write \(J_*=\int_0^1(r-x)^2\). We have
\[
 \int_0^1 |r-\bar r|
        \le\sqrt{J_*}+2j|x_3-x_2|.
\]
Indeed subtract each long-word mean from \(r-x\), which
cannot increase its \(L^2\) norm. The absolute deviation
of x from its respective means contributes at most the
second term. The tangent bound for h includes the extra
loss \(2(r-x)^2/\ln2\) from its second derivative.
Optimizing
\((\delta\gamma/4)\sqrt{J_*}-2T J_*/\ln2\)
therefore costs at most \(R=(\delta\gamma/4)^2\ln2/(8T)\).

For \(1\le i\le3\) put
\[
  l_i=T[-\log(1-x_i)-\alpha b_{x_i}]
                    +2\delta h(\alpha)-\delta\chi/2,\qquad
  b_i=T b_{x_i}+2\delta b_\alpha,\qquad J=l_1-l_2 .
\]
Use \(u=\Delta(t)\), \(y=\Delta(s)-u\), \(z=\Delta(1)-u\)
where t minimizes \(\Delta\) on the second long word. As in
TRANSFERS, \(s=(1+z-u-y)/2,\ m_*=(1+z+u+y)/2\).
Substituting in (8) gives
\[
       C_0+C_j j+C_y y+C_u u+C_z z
                         +(1-\lambda+D+2\delta)\varepsilon
\]
with
\[
 \begin{array}{ll}
 C_0=(l_1+l_2+K)/2+R,&C_j=l_3-l_2+(\delta\gamma/2)|x_3-x_2|,\\
 C_y=(K-J)/2-\alpha(b_1-b_2),&
 C_u=(K-J)/2-\alpha b_1+D,\\
 C_z=(K+J)/2-\alpha b_3+D .&
 \end{array}
\]
All four variable coefficients are strictly negative.
Since \(j,y,z\ge0,\ u\ge-\varepsilon\), this is at most
\[
        C_0+(1-\lambda+D+2\delta-C_u)\varepsilon < .934948 .
\]
The strict slack absorbs the sublinear losses. The estimates
are uniform in translation by the same subsequence argument
as in TRANSFERS. [check_smoothing.py](check_smoothing.py)
checks the scalar comparisons with rational intervals and
tests the collision calculation on small binary words.
The interval result leaves open the case of individual
exceptional starts.

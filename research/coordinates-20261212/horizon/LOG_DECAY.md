# A real Fourier upper bound from the sampling argument

**PROPOSED elementary corollary of [SAMPLES](SAMPLES.md).**
Take the real Bernoulli convolution of [ENDPOINT](ENDPOINT.md),
allowing any fixed bit bias \(0<p<1\),
\[
           \nu_p=\mathcal L\left(\sum_{j\ge0}(2/3)^j B_j\right).
\]
With natural logs here, there exists \(c_p>0\) such that
\[
               |\widehat\nu_p(u)|
                \le\exp(-c_p(\log\log |u|)^2)                 \tag{1}
\]
for all large real \(|u|\), using the character
\(\exp(2\pi i u x)\). This falls short of the power estimate
that would turn ENDPOINT into a square-root lower bound on
even departures.

Let \(1\le t<3/2,\ \theta_i=t(3/2)^i\), and let \(z_i\)
be a nearest integer to \(\theta_i\). We first claim
\[
        \#\{0\le i\le n:\|\theta_i\|\ge1/6\}\gg(\log n)^2       \tag{2}
\]
uniformly in t. Here the norm is distance to the nearest
integer. Write \(a_i=2z_{i+1}-3z_i\), an integer of
magnitude at most two. Unless at least one incident phase
has distance at least \(1/6\), the triangle inequality gives
\(|a_i|<1\), so \(a_i=0\).

Count the dates with \(a_i\ne0\) on the interval
\([s,N)\) from SAMPLES (2), \(s=\lfloor N/2^{20}\rfloor\).
If there are at most \((\log_2 N)/64\) of them, choose the
sampling parameters of SAMPLES §3 with these dates.
Every \(z_{s+b_j}\) is divisible by \(3^{L-w}\), by the
preceding zero labels. The sampled positive integers
\(y_j=z_{s+b_j}/3^{L-w}\) satisfy
\[
            |2^L y_{j+1}-3^L y_j|\le2(3^w-2^w)\le2^{L/6},
\]
and \(y_0\le 2^{s+b_0+2}\le 2^{lL/1000}\). This contradicts
SAMPLES (5), whose proof allows signed errors. Summing the
resulting lower bounds over disjoint geometric intervals and
charging at most two incident dates per phase proves (2).

Finally write \(|u|=t(3/2)^n\) with t in the given range.
The first \(n+1\) factors of the Fourier product, in reverse
order, have squared moduli
\[
                  1-4p(1-p)\sin^2(\pi\theta_i).
\]
Each date of (2) therefore gives a factor of modulus at most
\(\sqrt{1-p(1-p)}<1\). The rest have modulus at most one.
This proves (1).

## Extension to rational powers

In fact (2) holds with \(3/2\) replaced by
\(\beta=a/b\), where a and b are coprime positive integers
with \(b<a<b^2\). Replace \(1/6\) by \(1/(a+b)\) and take
\(1\le t<\beta\). Thus (1) holds for every rational Bernoulli
parameter \(1/2<\lambda<1\) by taking \(\beta=1/\lambda\).
All constants in this extension may depend on a and b.

Here are the choices for that claim. Put
\[
  \rho=\log\beta,\quad \sigma=\log b,\quad
  \eta=(\sigma-\rho)/8>0 .
\]
Choose \(0<\tau<1/4\) with
\(\tau(\rho+\log a)<\rho/3\). Choose an integer \(Q\ge64\)
so large that \(5\log a/Q<\eta\), and an integer \(C>10\)
so large that \(2\rho/C<\tau\eta/2\).

On \([s,N)\) with \(s=\lfloor N/C\rfloor\), suppose the
number k of nonzero integer labels \(b z_{i+1}-a z_i\)
is at most \((\log N)/(10\log Q)\). As in SAMPLES §3
apply simultaneous approximation to their dates with Q bins
and a multiplier up to \(Q^k\). Take
\(L=\lfloor N/(rC\log N)\rfloor\) with \(1\le r\le Q^k\),
using \(C\log N\) in place of C **only** in the numbers
approximated and the definition of L. Since
\(N/L^2=o(1)\), all dates relative to s have distance
at most \(2/Q\) from multiples of L after division by L.
Put \(h=\lceil 2L/Q\rceil,\ w=2h+1\) and take
the same \(b_j,l\) as in SAMPLES §3. Then
\[
         L\gg N^{9/10}/\log N,\qquad
         lL=(1-1/C+o(1))N,\qquad l\longrightarrow\infty .
\]
All estimates are uniform in t.

Each \(y_j=z_{s+b_j}/a^{L-w}\) is an integer.
The labels have absolute value at most \((a+b)/2\),
so
\[
 |b^L y_{j+1}-a^L y_j|
 \le (a+b)\frac{a^w-b^w}{2(a-b)}
 \le M=\lfloor\exp(\eta L)\rfloor
\]
for large N. Apply SAMPLES §1 with \(A=a^L,B=b^L\),
\(d=\lfloor\tau l\rfloor,\ m=l-d\) and
\(R=\lfloor\exp((\sigma-2\eta)L)\rfloor\).
We have \(dRM<B\), since \(\log d=o(L)\).
Moreover \(Y=\max_{0\le j<d}y_j\) satisfies
\[
 \log(2dRY+1)\le \rho N/C+\rho dL+o(N)
               <(\rho+2\eta)dL<d\log R.
\]
Here \(\rho N/C<\eta dL\) for large N by the choice
of C. On the other hand,
\[
 \log y_m\ge \rho(l-d)L-O(L)
      > dL\log a+o(N)=\log(d^2RM A^d),
\]
with a strict margin proportional to N by the choice
of \(\tau\). This is the required contradiction.
Summing on geometric intervals again gives (2).
The factor bound is now
\(\sqrt{1-4p(1-p)\sin^2(\pi/(a+b))}\).
The condition \(a<b^2\) was used in choosing the coefficient
range R strictly between \(\beta^L\) and \(b^L\) on a log scale.

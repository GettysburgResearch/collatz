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

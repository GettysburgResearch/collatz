# Conditional entropy of an integer stencil row

Let \(Y\) be integer valued and let \(D\) be an auxiliary discrete parameter. If
\(\mathbb E_D\operatorname{Var}(Y\mid D)\le2021/1000\), then
\[
                         H_2(Y\mid D)<639/250.
\]
Here \(H_2\) denotes Shannon entropy in bits. This applies separately at each date. The mean and variance of the integer row may depend on the date and on the dilation.

For an individual conditional law of mean \(m\) and variance \(v\), nonnegativity of relative entropy against the probability weights proportional to \(e^{-(j-m)^2/4}\) gives
\[
  H_2(Y\mid D=d)\ln 2\le \ln Z(m)+v/4,\qquad
  Z(m)=\sum_{j\in\mathbb Z}e^{-(j-m)^2/4}.
\]
The Fourier series of the periodized Gaussian (or Poisson summation) gives
\[
  Z(m)=2\sqrt\pi\left(1+2\sum_{j\ge1} e^{-4\pi^2j^2}\cos(2\pi jm)\right)
     <2\sqrt{22/7}\left(1+\frac2{2^{36}-1}\right)<\frac{1773}{500}.
\]
We used \(3<\pi<22/7\), \(e>2\), and \(j^2\ge j\). Averaging over \(D\) and exponentiating now yields \(2^{H_2(Y\mid D)}<(1773/500)e^{2021/4000}\). At \(x=2021/4000\),
\[
  e^x\le \sum_{j=0}^6 \frac{x^j}{j!}+\frac{x^7}{7!(1-x/8)}<\frac{829}{500}.
\]
Finally \((1773\cdot829)^{250}<250000^{250}\,2^{639}\). The [exact replay](check_integer_row_entropy.py) verifies these rational comparisons.

For a common finite calendar let \(J\) be a deterministic set of possible active dates. If every row outside \(J\) is deterministic given \(D\), then the chain rule gives
\[
      H_2((Y_t)_{t}\mid D)\le\sum_{t\in J}H_2(Y_t\mid D)<(639/250)|J|
\]
when \(J\) is nonempty and the average variance bound holds at each of its dates.

A common decoding length also works when the diameter of the encoded integer \(X\) depends on \(D\). Suppose the common row word determines \(X\bmod 2^B\) and, given \(D=d\), the integer lies in an interval of length \(W(d)\). Then
\[
 H_2(X\mid D)\le H_2((Y_t)_t\mid D)+\mathbb E_D\log_2(1+W(D)/2^B).
\]
Indeed the word and \(d\) leave at most \(1+\lfloor W(d)/2^B\rfloor\) candidates for \(X\). This pays the mean logarithmic cost of the diameter at one fixed time horizon.

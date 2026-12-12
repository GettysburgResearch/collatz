# Sparse forcing and effective bounds

All files here are proposed written mathematics. The shortcut is
$T(2u)=u$, $T(2u+1)=3u+2$. Universal convergence is open.

* [Actual endpoints](ENDPOINTS.md) gives the applications. For
  example, take a prefix with b odd departures, a bounded number
  of repeated words of total underlying length $o(b)$, and an
  initial value with $O(b)$ bits. Either a word gives a loop
  on its first copy or the endpoint is at least $3^{b-o(b)}$.
  This asymptotic uses the classical Subspace Theorem.
* [Sparse carries](CARRIES.md) gives the more general recurrence
  result. The binary exponents on the forcing terms can be
  arbitrarily large, even relative to the window length.
* [Parity periods](PERIODS.md) treats a computable last possible
  exception, including starts whose outside radical is small.
  All effectivity assertions here assume the indicated external
  input. We give no practical numerical cutoff.
* [Joint cancellation](PLACES.md) is the arithmetic tool. Its
  last section gives a classical proof with outside prime
  multiplicities charged in full and ineffective constants.
* [One free summand](ONE_FREE.md) supplies the method for the
  stronger radical and computability assertions, conditional
  on Theorem A in the cited OpenAI preprint. We have not
  independently verified that preprint or its tensor comparison.

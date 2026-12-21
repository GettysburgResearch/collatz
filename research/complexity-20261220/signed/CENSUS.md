# The first overshoot of the balanced sum

**Finite computation.** Use the balanced coefficient $B_m^*$ in [Bridge (1)](BRIDGE.md) and the reference value $c=\log(2/\sqrt3)$. The table gives **a weighted sum divided by c**. Its values can exceed one. They do not estimate a certified fraction of starts that converge.

| m | First arrivals at $2m$ with m odd departures | $B_m^*$ | $B_m^*/c$ |
|---:|---:|---:|---:|
| 18 | 1 | 0.0476244 | 0.3311 |
| 35 | 172 | 0.0899106 | 0.6251 |
| 70 | 4,560,399 | 0.1421686 | 0.9884 |
| 77 | 32,945,406 | 0.1437358 | 0.9993 |
| 78 | 43,695,240 | 0.1438948 | 1.0004 |
| 79 | 57,946,456 | 0.1440272 | 1.0013 |
| 80 | 76,849,892 | 0.1441565 | 1.0022 |

The [full output](bridge.csv) first exceeds c at 78. Therefore neither monotone increase to the claimed limit nor the bound $B_m^*\le p c$ for every m can be used. [Rate](RATE.md) allows an unknown constant times $1/m$ above the limit. Even an exact finite overshoot leaves open a later drop to a limit strictly below c.

## Census and replay

Compile [bridge.cpp](bridge.cpp) with a compiler supporting unsigned 128-bit integers. From this directory run

~~~sh
g++ -std=c++17 -O3 -Wall -Wextra bridge.cpp -o /tmp/bridge80
/tmp/bridge80 > /tmp/bridge80.csv
diff <(cut -d, -f1-3 bridge.csv) <(cut -d, -f1-3 /tmp/bridge80.csv)
python3 -B check_bridge.py
~~~

Use Bash for the comparison. Only the first three columns matter. For a contributing launch $x=2^e z$ with z odd, the affine identity gives $x\le (4/3)^m$ and $z>1$. For each odd z from 3 through $\lfloor(4/3)^{80}\rfloor=9,887,783,044$, let t be its first arrival at 1 and q its odd count then. The only possible contribution is to $m=q$ with $e=2q-t\ge0$. Conversely this padding always gives a contribution when $q\le80$ and $t\le2q$. All paths can therefore stop after 160 steps or when q exceeds 80. No later arrival can add a contribution.

For a state $2^{16}a+r\ge 2^{16}$ one can take 16 steps at once, obtaining $3^{Q_{16}(r)}a+T^{16}(r)$, since the low bits determine these 16 parities. The state cannot reach 1 in fewer steps. At smaller states the table records the first arrival, with a sentinel for a failed cutoff. The entries for 0 and 1 used at batch boundaries have zero additive part and zero remaining time, respectively. In particular no launch that hits 1 exactly on a boundary continues around its cycle. The state plus one is bounded by $(z+1)(3/2)^q$, even allowing a batch to finish at $q\le96$, so the state arithmetic fits. The 16-step table takes the same precaution and checks its stored states fit in 32 bits.

For each m the integer A in column three sums $\lfloor 2^{96}/x\rfloor$. Even $2^{96}(1+\log(9,887,783,044))$ fits within 128 bits. If k is the match count, the exact coefficient lies between A and $A+k$ multiplied by $4^m/(2^{96}\binom{2m}m)$. [The Python replay](check_bridge.py) compares these intervals against the first 18 terms of the series for $\operatorname{atanh}(1/7)=c$ with a geometric bound for the tail. It verifies the sign for every row conditional on the integer columns. It independently enumerates direct starts and inverse paths through 35 and also checks all balanced words through 11 and split words at 11, 18 and 20. The full C++ enumeration is separate from the default replay.

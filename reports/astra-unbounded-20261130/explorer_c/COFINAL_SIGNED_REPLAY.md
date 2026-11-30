# Cofinal signed product landing replay

The exact signed and positive rational simulation was run under ordinary Python and under optimization. The outputs matched byte for byte. The finite random sample uses a fixed seed.

```text
10235 exhaustive prefix/target completions through 10 bits.
2047 further completions to target 27 at one common raw date per horizon.
horizon  32: target 27 on 200 sampled prefixes, extra raw ticks p50=19, p90=26, max=40
horizon  64: target 27 on 200 sampled prefixes, extra raw ticks p50=21, p90=30, max=43
horizon 128: target 27 on 200 sampled prefixes, extra raw ticks p50=22, p90=37, max=64
horizon 256: target 27 on 200 sampled prefixes, extra raw ticks p50=28, p90=51, max=73
horizon 512: target 27 on 200 sampled prefixes, extra raw ticks p50=33, p90=66, max=119
```

The controlled grade-equalization policy was replayed separately with `--method steer` in ordinary and optimized Python. Both outputs were identical.

```text
10235 exhaustive prefix/target completions through 10 bits.
2047 further completions to target 27 at one common raw date per horizon.
horizon  32: target 27 on 200 sampled prefixes, extra raw ticks p50=20, p90=29, max=35
horizon  64: target 27 on 200 sampled prefixes, extra raw ticks p50=22, p90=34, max=50
horizon 128: target 27 on 200 sampled prefixes, extra raw ticks p50=23, p90=42, max=68
horizon 256: target 27 on 200 sampled prefixes, extra raw ticks p50=30, p90=53, max=85
horizon 512: target 27 on 200 sampled prefixes, extra raw ticks p50=36, p90=71, max=116
```

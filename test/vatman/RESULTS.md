# What Vatman could gain: measured

`python test/vatman/bench.py` on Intel64 Family 6 Model 140 Stepping 2, GenuineIntel, 8 threads, 11 October 2026. Each number is the best of several runs; they are this
machine's and this run's, taken under Windows with other programs open - a measure, not a promise.

**a row of 16 KB (fits the first cache)**

| how | GB a second | against the plain loop |
|---|---|---|
| as Vatman's row loop is written now | 9.0 | 0.4 times |
| a plain loop, a word at a time | 23.4 | 1.0 times |
| wide instructions (256 bits) | 65.3 | 2.8 times |
| wide instructions on 2 threads | 78.9 | 3.4 times |
| wide instructions on 4 threads | 99.3 | 4.2 times |
| wide instructions on 8 threads | 75.7 | 3.2 times |

**a row of 1 MB (fits the last cache)**

| how | GB a second | against the plain loop |
|---|---|---|
| as Vatman's row loop is written now | 9.0 | 0.6 times |
| a plain loop, a word at a time | 16.3 | 1.0 times |
| wide instructions (256 bits) | 18.1 | 1.1 times |
| wide instructions on 2 threads | 34.3 | 2.1 times |
| wide instructions on 4 threads | 72.6 | 4.5 times |
| wide instructions on 8 threads | 68.9 | 4.2 times |

**a row of 256 MB (far larger than any cache)**

| how | GB a second | against the plain loop |
|---|---|---|
| as Vatman's row loop is written now | 4.1 | 1.0 times |
| a plain loop, a word at a time | 4.2 | 1.0 times |
| wide instructions (256 bits) | 4.3 | 1.0 times |
| wide instructions on 2 threads | 4.4 | 1.0 times |
| wide instructions on 4 threads | 4.3 | 1.0 times |
| wide instructions on 8 threads | 4.2 | 1.0 times |

**a circuit: the full adder of five gates, 20 million ticks**

| how | million ticks a second | billionths of a second for an element |
|---|---|---|
| element by element, as Vatman drives it now | 87 | 2.31 |
| the same circuit as straight machine code | 1117 | 0.18 |

The circuit as code is 12.9 times faster than driven element by element.

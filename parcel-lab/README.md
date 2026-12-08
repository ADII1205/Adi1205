# Parcel Lab — polyglot logistics experiments

A collection of small, independent tools for learning different languages through realistic courier and ecommerce problems. These are educational prototypes, not production carrier integrations. All sample data is synthetic.

| Tool | Language | Purpose |
| --- | --- | --- |
| margin.rs | Rust | Realized margin using integer minor units |
| break_even.cpp | C++ | Expected selling price under a configurable RTO rate |
| ParcelWeight.java | Java | Billable weight with configurable volumetric divisor and half-kg rounding |
| DispatchSummary.kt | Kotlin | Count normalized dispatch statuses from standard input |
| tracking.ts | TypeScript | Validate tracking event order and status transitions |
| dispatch.sql | SQL (SQLite) | Summarize parcel counts, collected COD and shipping costs |
| check.sh | Bash | Compile and smoke-test tools when their runtimes are available |

## Try locally

From this directory, use the relevant installed compiler/runtime:

```sh
rustc margin.rs -o /tmp/margin
/tmp/margin 130000 80000 13000 7000
g++ -std=c++17 break_even.cpp -o /tmp/break_even
/tmp/break_even 800 130 70 0.2 50
javac -d /tmp ParcelWeight.java
java -cp /tmp ParcelWeight 30 20 10 0.8 5000
kotlinc DispatchSummary.kt -include-runtime -d /tmp/dispatch.jar
printf 'delivered\nreturned\ndelivered\n' | java -jar /tmp/dispatch.jar
tsc --strict --target ES2020 --module commonjs --outDir /tmp/parcel-ts tracking.ts
sqlite3 :memory: < dispatch.sql
bash check.sh
```

Margin inputs use minor currency units (e.g. paise). Break-even inputs use a consistent major currency unit, and the RTO rate is a fraction from 0 inclusive to 1 exclusive. Its simplified model assumes returned inventory is recoverable and excludes taxes and other fees. The weight tool uses centimeters, kilograms, and a user-supplied divisor; its rounding policy is illustrative, not a universal carrier tariff.

## Tests

The smoke-test script checks representative cases and explicitly reports skipped runtimes. Rust also contains two unit tests. These experiments were generated with AI assistance for learning and review; no claim of proficiency or production readiness is made.

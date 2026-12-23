# leetcode-cpp

Requires Bash, CMake 3.20+, GCC and G++.

New problem: `./new.sh 1 two-sum` (C: `./new.sh 1 two-sum c`)


Build and test:

```sh
cmake -B build -DCMAKE_BUILD_TYPE=Debug
cmake --build build
ctest --test-dir build --output-on-failure
```

Run one: `ctest --test-dir build -R p0001`

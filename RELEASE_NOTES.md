# CistMiner 1.0.0

Pearl (PRL) mining for NVIDIA RTX 50 Series GPUs on Linux x86-64. No overclocking required.

- On one RTX 5060 Ti, CistMiner reached **106.527 TH/s equivalent at 2,467 MHz**, up 18.66% over the same-clock Tensor-only reference.
- At a similar rate, CistMiner drew **14 W less** than the 2,932 MHz reference.
- Includes multi-GPU selection, pool failover, a local dashboard and offline diagnostics.

All benchmarks were run on my own PC with a +270 MHz V/F curve offset for undervolting, 810 MHz memory and a 180 W limit. Pool results vary.

**Requirements** · SM 12.0, glibc 2.34+ and an NVIDIA Linux driver with CUDA and NVML. Developer fee of 1% of completed mining work.

[Quick start](./README.md#quick-start) · [Verify your download](./SECURITY.md) · [License](./EULA.md)

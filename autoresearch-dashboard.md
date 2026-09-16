# Autoresearch Dashboard: html_of_jsx-render-perf

**Batches:** 2 (+ segment 1 baseline) | **Runs:** 9 | **Kept:** 5 | **Runner-ups:** 4 | **Discarded:** 0 | **Failed:** 0
**Segment 0 baseline:** total_us: 833.1us (#1)
**Segment 0 best:** total_us: 470.4us (#8, -43.5% vs baseline; -7.3% vs #7 in alternating runs)
**Segment 0 confidence:** 3.8x (best improvement 362.7us / MAD 96.5us over the 8 segment-0 values; advisory)
**Segment 1 baseline:** total_us (9 scenarios + mixed): 654.5us (#9, 4775dea)
**Stop:** 9/30 experiments | 0/3 plateau batches | 57/120 minutes

| # | seg | batch | hypothesis | candidate ref | total_us | status |
|---|-----|-------|------------|---------------|----------|--------|
| 1 | 0 | 0 | baseline | baseline | 833.1us | keep (c2de07e) |
| 2 | 0 | 1 | coalesce-static-fragments | sha256:36db772b… | 790.4us (-5.1%) | runner_up |
| 3 | 0 | 1 | write-int-digits | sha256:aa686e99… | 788.1us (-5.4%) | runner_up |
| 4 | 0 | 1 | writer-closures | sha256:8ff427ea… | 661.2us (-20.6%) | keep (aac5bd8) |
| 5 | 0 | 2 | coalesce-static-fragments-rebased | sha256:86ff98ea… | 607.7us (-8.1% vs #4) | runner_up |
| 6 | 0 | 2 | write-int-digits-rebased | sha256:b446876c… | 623.3us (-5.7% vs #4) | runner_up |
| 7 | 0 | 2 | adaptive-render-capacity | sha256:3c715d91… | 499.8us (-24.4% vs #4) | keep (62e75c7) |
| 8 | 0 | 2 | combo capacity + coalesce | sha256:86ff98ea… | 470.4us (-7.3% vs #7) | keep (8899e5f) |
| 9 | 1 | 0 | baseline-segment1 | baseline | 654.5us | keep (4775dea) |

Secondary at #8: minor_words 109k (baseline 303k), major_words 122k (416k),
table_prebuilt_us 71 (baseline 0.002: writes deferred to render),
mixed_us 170 (160 without the capacity hint).

Noise: the host is shared (loadavg 120-150 on 512 cores). Absolute values
drift between minutes; decisions use alternating candidate/best runs on the
same core in the same window.

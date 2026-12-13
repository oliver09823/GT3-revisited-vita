// Vita (newlib) compatibility shims, force-included into every C++ file
// by the Vita build (-include). Keep this file small.
#pragma once
#ifdef __vita__
#include <fcntl.h>
#include <stdint.h>
#include <time.h>

#ifndef O_CLOEXEC
#define O_CLOEXEC 0  // no exec() on Vita, so the flag has no meaning
#endif

// newlib has no timegm(): UTC struct tm -> time_t (days-from-civil algorithm).
static inline time_t timegm(struct tm* t) {
    int64_t y = int64_t(t->tm_year) + 1900 + t->tm_mon / 12;
    int64_t mon = t->tm_mon % 12;
    if (mon < 0) { mon += 12; --y; }
    const int64_t m = mon + 1;
    if (m <= 2) --y;
    const int64_t era = (y >= 0 ? y : y - 399) / 400;
    const int64_t yoe = y - era * 400;
    const int64_t doy = (153 * (m + (m > 2 ? -3 : 9)) + 2) / 5 + t->tm_mday - 1;
    const int64_t doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    const int64_t days = era * 146097 + doe - 719468;
    return time_t(days * 86400 + int64_t(t->tm_hour) * 3600 + int64_t(t->tm_min) * 60 + t->tm_sec);
}
#endif

#ifdef __vita__
#include <string_view>
// Vita device paths ("ux0:/data/...", "uma0:/...", "app0:/...") are absolute, though they do not
// start with '/' or a one-letter drive: 2-6 letters/digits, then ":/".
static inline bool gt3r_is_vita_device_path(std::string_view p) {
    const size_t colon = p.find(':');
    if (colon < 2 || colon > 6 || colon + 1 >= p.size() || p[colon + 1] != '/') return false;
    for (size_t i = 0; i < colon; ++i) {
        const char c = p[i];
        if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9'))) return false;
    }
    return true;
}
#endif

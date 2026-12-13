// Vita runtime configuration (newlib heap size). Only compiled for the Vita.
#ifdef __vita__
extern "C" {
// Starting guess; raise or lower once we see real memory use on hardware.
int _newlib_heap_size_user = 64 * 1024 * 1024;
}
#endif

#ifndef RUST_CORE_DEF_H
#define RUST_CORE_DEF_H
#include <stdint.h>

#ifdef __cplusplus
extern "c" {
#endif

uint64_t ext_add(uint64_t lhs, uint64_t rhs);
const char* ext_hello_world(const char* s); // Must be freed
const char* ext_test_passwords(const char* s); // Must be freed
void free_strings(const char* s); // Frees the strings

#ifdef __cplusplus
}
#endif

#endif
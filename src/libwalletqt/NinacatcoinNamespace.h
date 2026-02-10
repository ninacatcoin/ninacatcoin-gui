// Compatibility shim to ensure the GUI has access to the expected `Ninacatcoin` namespace.
#pragma once

#include <wallet/api/wallet2_api.h>

// Provide compatibility aliases: some GUI code expects the capitalized
// `Ninacatcoin` namespace and `NINACATCOIN_VERSION_FULL` macro/identifier.
namespace Ninacatcoin = ninacatcoin;

// Map the GUI-facing macro to the core symbol (the core defines
// `ninacatcoin_VERSION_FULL` as an extern const char*). Expanding the
// macro to the symbol name allows existing GUI code to compile.
#ifndef NINACATCOIN_VERSION_FULL
#define NINACATCOIN_VERSION_FULL ninacatcoin_VERSION_FULL
#endif

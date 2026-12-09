#ifndef ASCENSION_ITEM_DESCRIPTION_H
#define ASCENSION_ITEM_DESCRIPTION_H

#include <cstdint>
#include <string>

namespace AscensionItemDescription
{
inline void (*Append)(std::uint32_t, std::string&) = nullptr;
}

#endif

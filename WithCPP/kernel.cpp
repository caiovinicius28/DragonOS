using byte = unsigned char;
using u32 = unsigned int;
using word = unsigned short;

namespace Screen {
    constexpr word VideoMemory = 0xB800;
    constexpr byte TextColor = 0x0F;

    volatile word* buffer()
    {
        return reinterpret_cast<volatile word*>(0xB8000);
    }

    void clear()
    {
        for (u32 i = 0; i < 80 * 25; ++i) {
            buffer()[i] = static_cast<word>(' ') | static_cast<word>(TextColor << 8);
        }
    }

    void print(const char* text, u32 row, u32 col)
    {
        u32 index = row * 80 + col;
        while (*text != '\0') {
            buffer()[index++] = static_cast<word>(*text++) | static_cast<word>(TextColor << 8);
        }
    }
}

extern "C" void main()
{
    Screen::clear();
    Screen::print("DragonOS C++ edition", 0, 0);
    for (;;) {
    }
}

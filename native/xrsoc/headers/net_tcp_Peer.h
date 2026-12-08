// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace net_tcp {
class Peer {
public:
    auto Close();
    Peer(int);
    auto ReadAll(void*, unsigned int, int);
    auto ReadFrame(std::__ndk1::vector<unsigned char, std::__ndk1::allocator<unsigned char> >&, int);
    auto ReaderLoop();
    auto Send(void const*, unsigned int);
    auto Start(std::__ndk1::function<void (std::__ndk1::vector<unsigned char, std::__ndk1::allocator<unsigned char> >&)>, std::__ndk1::function<void ()>);
    auto TakeStats();
    auto WaitReadable(int);
    auto WriteAll(void const*, unsigned long);
    auto WriteFrame(void const*, unsigned int);
    auto WriterLoop();
    ~Peer();
};
} // namespace net_tcp

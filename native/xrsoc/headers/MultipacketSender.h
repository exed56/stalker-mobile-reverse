// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class MultipacketSender {
public:
    auto FlushSendBuffer(unsigned int);
    MultipacketSender();
    auto SendPacket(void const*, unsigned int, unsigned int, unsigned int);
    auto _FlushSendBuffer(unsigned int, MultipacketSender::Buffer*);
    ~MultipacketSender();
};

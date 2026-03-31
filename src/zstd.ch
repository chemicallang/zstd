public namespace zstd {

public struct ffi {
    @extern
    func ZSTD_compress(dst : *mut void, dstCapacity : usize, src : *void, srcSize : usize, compressionLevel : int) : usize;

    @extern
    func ZSTD_decompress(dst : *mut void, dstCapacity : usize, src : *void, compressedSize : usize) : usize;

    @extern
    func ZSTD_getFrameContentSize(src : *void, srcSize : usize) : u64;

    @extern
    func ZSTD_compressBound(srcSize : usize) : usize;

    @extern
    func ZSTD_isError(code : usize) : uint;

    @extern
    func ZSTD_getErrorName(code : usize) : *char;
}

}

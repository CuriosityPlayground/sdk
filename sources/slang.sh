# Slang, the compiler of the shading language the renderer's shaders are written in, built
# from the sources of the fork github.com/CuriosityPlayground/slang (branch metal): Slang's
# release v2026.23.1 with the commits of ours that make its Metal what Metal's compiler is
# best given, each with its test under tests/metal. Not Apple's, and not a release of Slang's
# own: built here, with cmake and ninja (c installs both) and the compiler on PATH.
#
# The part has what a program that compiles shaders with Slang needs: the compiler library
# (lib/libslang-compiler.dylib) and its headers (include/), and slangc, Slang's command line,
# to look at a shader's output by hand. arm64 only.
NAME=slang
VERSION=2026.23.1-metal1
KIND=build
REPOSITORY=https://github.com/CuriosityPlayground/slang.git
COMMIT=d5e6c310c1167dad5abbe1bfdb9471b0afe4f3ab
# Of Slang's submodules, those its compiler is built of.
SUBMODULES="external/unordered_dense external/miniz external/lz4 external/cmark external/vulkan external/fast_float external/spirv-headers external/lua"
RULES=parts/slang.txt

build_tree() {
    local source="$1" tree="$2" build="$1/build-sdk"
    cmake -S "$source" -B "$build" -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_ARCHITECTURES=arm64 \
        -DSLANG_ENABLE_TESTS=OFF -DSLANG_ENABLE_EXAMPLES=OFF -DSLANG_ENABLE_GFX=OFF \
        -DSLANG_ENABLE_SLANG_RHI=OFF -DSLANG_ENABLE_SLANGD=OFF -DSLANG_ENABLE_SLANGI=OFF \
        -DSLANG_ENABLE_SLANGRT=OFF -DSLANG_ENABLE_SLANG_GLSLANG=OFF -DSLANG_ENABLE_REPLAYER=OFF \
        -DSLANG_ENABLE_RECORD_REPLAY=OFF -DSLANG_ENABLE_DXIL=OFF -DSLANG_SLANG_LLVM_FLAVOR=DISABLE \
        -DSLANG_ENABLE_CUDA=OFF -DSLANG_ENABLE_OPTIX=OFF -DSLANG_ENABLE_NVAPI=OFF \
        -DSLANG_ENABLE_AFTERMATH=OFF -DSLANG_EXCLUDE_TINT=ON -DSLANG_INSTALL_USER_SKILLS=OFF \
        -DSLANG_ENABLE_RELEASE_DEBUG_INFO=OFF -DSLANG_ENABLE_SPLIT_DEBUG_INFO=OFF -DSLANG_ENABLE_SLANG_PROXY=OFF >&2
    cmake --build "$build" --target slangc >&2
    mkdir -p "$tree/bin" "$tree/lib" "$tree/include"
    cp "$build/Release/bin/slangc" "$tree/bin/"
    cp -a "$build"/Release/lib/libslang-compiler*.dylib "$build"/Release/lib/libslang-glsl-module*.dylib "$tree/lib/"
    cp "$source"/include/*.h "$tree/include/"
    cp "$source/LICENSE" "$tree/"
}

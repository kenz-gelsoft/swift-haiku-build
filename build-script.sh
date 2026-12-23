#         -DSWIFT_ENABLE_EXPERIMENTAL_CONCURRENCY=OFF,\
#        -DSWIFT_IMPLICIT_CONCURRENCY_IMPORT=OFF,\
#        -DSWIFT_ENABLE_DISPATCH=OFF,\

python3.12 ./swift/utils/build-script \
    -R \
    --bootstrapping=bootstrapping \
    --llvm-targets-to-build=X86 \
    --skip-early-swiftsyntax \
    --skip-build-clang-tools-extra \
    --skip-build-compiler-rt \
    --foundation true \
    --llvm-cmake-options="\
        -DLLVM_ENABLE_ASSERTIONS=TRUE,\
        -DCMAKE_SKIP_RPATH=FALSE,\
        -DLLVM_ENABLE_RTTI=ON,\
        -DLLVM_ENABLE_THREADS=ON,\
        -DCMAKE_C_FLAGS=-fPIC,\
        -DCMAKE_CXX_FLAGS='-fPIC -Wno-c++98-compat-extra-semi',\
        -DCMAKE_SHARED_LINKER_FLAGS='-lnetwork -Wl,--undefined-version',\
        -DENABLE_TESTING=OFF,\
        -DCMAKE_EXE_LINKER_FLAGS='-lnetwork'" \
    --extra-cmake-options="\
        -DSWIFT_BUILD_SOURCEKIT=OFF,\
        -DSWIFT_ENABLE_EXPERIMENTAL_CXX_INTEROP=ON,\
        -DSWIFT_ENABLE_EXPERIMENTAL_DISTRIBUTED=OFF,\
        -DSWIFT_ENABLE_EXPERIMENTAL_DIFFERENTIABLE_PROGRAMMING=OFF,\
        -DSWIFT_ENABLE_EXPERIMENTAL_OBSERVATION=OFF,\
        -DSWIFT_ENABLE_SWIFT_IN_SWIFT=OFF,\
        -DSWIFT_SDK_HAIKU_CXX_OVERLAY_SWIFT_COMPILE_FLAGS=,\
        -DSWIFT_USE_LINKER=lld,\
        -DBUILD_TESTING=OFF,\
        -DLLVM_USE_LINKER=lld" \
    --stdlib-deployment-targets=haiku-x86_64 $@

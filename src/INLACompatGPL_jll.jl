# The JLL of libinlacompatgpl, written as BinaryBuilder writes JLL packages
# (jll/build_tarballs.jl in INLACompatGPL's repository generates the same
# with --deploy=local); its artifacts are this repository's release assets.
# Use baremodule to shave off a few KB from the serialized `.ji` file
baremodule INLACompatGPL_jll
using Base
using Base: UUID
import JLLWrappers

JLLWrappers.@generate_main_file_header("INLACompatGPL")
JLLWrappers.@generate_main_file("INLACompatGPL", UUID("dacdcc64-5fb9-5890-bdff-23c6c1767f50"))
end  # module INLACompatGPL_jll

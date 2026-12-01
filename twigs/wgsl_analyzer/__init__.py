"""A language server implementation for WGSL and WESL.
"""

from .. import rust


main = rust.crate(
    name='wgsl-analyzer',
    from_repository='https://github.com/wgsl-analyzer/wgsl-analyzer',
    tag=str)

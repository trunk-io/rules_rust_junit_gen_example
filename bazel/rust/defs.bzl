"""Rust test rules to generate junit"""

load("@rules_rust//rust:defs.bzl", _rust_test = "rust_test")
load("@rules_shell//shell:sh_test.bzl", "sh_test")

def rust_test(name, tags = [], **kwargs):
    actual_test_name = name + "_bin"

    _rust_test(
        name = actual_test_name,
        tags = tags + ["manual"],
        **kwargs
    )

    sh_test(
        name = name,
        srcs = ["@//bazel/rust:test_runner.sh"],
        args = ["$(rootpath :%s)" % actual_test_name],
        data = [":" + actual_test_name],
        env = {"RUSTC_BOOTSTRAP": "1"},
        tags = tags,
        visibility = kwargs.get("visibility"),
    )

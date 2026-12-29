"Test for the sources that jest_test reports as instrumented"

load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")

def _coverage_manifest_test_impl(ctx):
    env = analysistest.begin(ctx)
    info = analysistest.target_under_test(env)[InstrumentedFilesInfo]
    asserts.true(
        env,
        ctx.file.source in info.instrumented_files.to_list(),
        "expected {} in {}".format(ctx.file.source, info.instrumented_files),
    )
    return analysistest.end(env)

coverage_manifest_test = analysistest.make(
    _coverage_manifest_test_impl,
    attrs = {
        "source": attr.label(allow_single_file = True, mandatory = True),
    },
    config_settings = {
        "//command_line_option:collect_code_coverage": True,
        "//command_line_option:instrumentation_filter": "//jest/tests[/:]",
    },
)

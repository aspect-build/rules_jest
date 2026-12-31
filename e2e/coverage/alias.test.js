const { foobar } = require("@/bar");

test("foobar", () => {
  expect(foobar()).toBe("foobar");
});

test("an alias and a relative path import the same module", () => {
  expect(require("./bar").foobar).toBe(foobar);
});

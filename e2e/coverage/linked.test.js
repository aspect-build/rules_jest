const { linked } = require("@e2e/linked");

test("linked", () => {
  expect(linked()).toBe("linked");
});

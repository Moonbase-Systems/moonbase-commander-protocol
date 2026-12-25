import { expect, test } from "@playwright/test";

test.beforeEach(async ({ page }) => {
  await page.goto("/");
  await page.getByTestId("connect-virtual").click();
  await expect(page.getByTestId("link-status")).toHaveText("Połączono: Commander");
});

test("a host reads the set, maps a key, saves the profile and sends a key file", async ({ page }) => {
  await expect(page.getByTestId("inventory").getByRole("listitem")).toHaveCount(9);
  await expect(page.getByTestId("profile-name")).toHaveText("Fabryczny, wersja 1");

  await page.getByTestId("read-profile").click();
  await expect(page.getByTestId("mappings")).toHaveText("8");
  await page.getByTestId("map-key").click();
  await expect(page.getByTestId("mappings")).toHaveText("9");
  await expect(page.getByTestId("profile-name")).toHaveText("Fabryczny, wersja 2");

  await page.getByTestId("key-file").setInputFiles({ name: "logo.gif", mimeType: "image/gif", buffer: Buffer.alloc(300_000, 5) });
  await expect(page.getByTestId("files")).toHaveText("1, wolne 10054688 B");
  await expect(page.getByTestId("file-progress")).toHaveText("100%");
});

test("controls of the device reach the host", async ({ page }) => {
  await page.getByTestId("DECK-1-key-0").click();
  await expect(page.getByTestId("log")).toContainText("keyEvent");
  await expect(page.getByTestId("midi-line")).toHaveText("Note 36");
  await page.getByTestId("CORE-0-key-6").click();
  await expect(page.getByTestId("midi-line")).toHaveText("Note 51");
  await page.getByTestId("CORE-0-key-7").click(); // another view of its own screen
  await expect(page.getByTestId("midi-line")).toHaveText("Ten klawisz nie idzie przez MIDI.");
  await page.getByTestId("STRIP_MASTER-1-encoder-0").click();
  await expect(page.getByTestId("log")).toContainText("encoderEvent");
  await expect(page.getByTestId("midi-line")).toHaveText("CC 20");
  await page.getByTestId("STRIP_CHANNEL-2-fader-0").fill("16383");
  await expect(page.getByTestId("log")).toContainText("faderEvent");
  await expect(page.getByTestId("midi-line")).toHaveText("CC 33 = 127");
});

test("modules go out and come back", async ({ page }) => {
  const items = page.getByTestId("inventory").getByRole("listitem");
  await page.getByTestId("BAY-1-detach").click();
  await expect(items).toHaveCount(6);
  await page.getByTestId("attach-all").click();
  await expect(items).toHaveCount(9);
});

test("four power verdicts reach the host and a damaged frame does not", async ({ page }) => {
  const label = page.getByTestId("power-label");
  for (const [id, text] of [
    ["power-limited", "Moc z ograniczeniem"],
    ["power-pd", "Wymagany zasilacz PD"],
    ["power-weak", "Za słaby kontrakt PD"],
    ["power-full", "Pełna moc"],
  ] as const) {
    await page.getByTestId(id).click();
    await expect(label).toHaveText(text);
  }
  const lines = async () => ((await page.getByTestId("log").textContent()) ?? "").split("powerStatus").length;
  const before = await lines();
  await page.getByTestId("bad-frame").click();
  await page.getByTestId("power-limited").click();
  await expect(label).toHaveText("Moc z ograniczeniem");
  expect(await lines()).toBe(before + 1);
});

test("a pulled cable leaves no device", async ({ page }) => {
  await page.getByTestId("disconnect").click();
  await expect(page.getByTestId("link-status")).toHaveText("Brak urządzenia.");
  await expect(page.getByTestId("inventory").getByRole("listitem")).toHaveCount(0);
});

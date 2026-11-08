import { expect, test } from "@playwright/test";

test("key press returns a face", async ({ page }) => {
  await page.goto("/");
  await page.getByTestId("key-1").click();
  await expect(page.getByTestId("key-face-1")).toHaveText("Scena");
  await expect(page.getByTestId("log")).toContainText("keyEvent");
  await expect(page.getByTestId("log")).toContainText("keyFace");
});

test("profile store shows the saved name", async ({ page }) => {
  await page.goto("/");
  await page.getByTestId("scenario-profile").click();
  await expect(page.getByTestId("profile-name")).toHaveText("Nagranie");
  await expect(page.getByTestId("log")).toContainText("profileStore");
});

test("four power verdicts reach the screen", async ({ page }) => {
  await page.goto("/");
  const cases = [
    ["power-full", "Pełna moc"],
    ["power-limited", "Moc z ograniczeniem"],
    ["power-pd", "Wymagany zasilacz PD"],
    ["power-weak", "Za słaby kontrakt PD"],
  ] as const;
  for (const [id, label] of cases) {
    await page.getByTestId(id).click();
    await expect(page.getByTestId("power-label")).toHaveText(label);
  }
  await expect(page.getByTestId("log")).toContainText("powerVerdict");
});

test("a bad frame is rejected", async ({ page }) => {
  await page.goto("/");
  await page.getByTestId("bad-frame").click();
  await expect(page.getByTestId("error-label")).toHaveText("Odrzucono: złe CRC i ucięta ramka.");
});

test("MIDI projection names the note and refuses the icon", async ({ page }) => {
  await page.goto("/");
  await page.getByTestId("midi-toggle").click();
  await page.getByTestId("key-0").click();
  await expect(page.getByTestId("midi-line")).toContainText("Note 36");
  await expect(page.getByTestId("midi-line")).toContainText("Ikona nie idzie przez MIDI.");
});

test("desktop widgets update the scene", async ({ page }) => {
  await page.goto("/");
  await page.getByTestId("scenario-widgets").click();
  await expect(page.getByTestId("scene-name")).toHaveText("Wywiad");
  await expect(page.getByTestId("log")).toContainText("screenWidgets");
});

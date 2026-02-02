import { test, expect } from '@playwright/test';

test('page title should be Magazine Subscription', async ({ page }) => {
  await page.goto('https://www.magupdate.co.uk/magazine-subscription/phrr');
  await expect(page).toHaveTitle('Magazine Subscription');
});

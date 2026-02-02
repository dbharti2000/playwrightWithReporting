# Playwright UI tests with Allure reporting

Setup and run locally:

1. Install dependencies:

```bash
npm install
npx playwright install --with-deps
```

2. Run tests and generate Allure report:

```bash
npm test
npx allure generate allure-results -o allure-report --clean
npx allure open allure-report
```

3. To run inside Docker (build and run):

```bash
docker build -t pw-allure .
docker run --rm -v "$PWD/allure-report":/workspace/allure-report pw-allure
```

Test: `tests/title.spec.ts` validates the page title for https://www.magupdate.co.uk/magazine-subscription/phrr

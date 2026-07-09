# L&D SQE Home Task - Automation Tests

Test automation project built with [VIVIDUS](https://docs.vividus.dev), covering:

- **Task 1** - UI tests for [epam.com](https://www.epam.com)
- **Task 2** - UI tests for the [Demo Web Shop](https://demowebshop.tricentis.com)
- **Task 3** - API tests for the [Swagger Petstore](https://petstore.swagger.io)

## Project structure

```
src/main/resources/
├── properties/
│   ├── configuration.properties        # configuration sets: web-app, rest-api
│   ├── suite/
│   │   ├── web_app/suite.properties     # Chrome profile, story location, composite steps
│   │   └── rest_api/suite.properties    # REST API story location
│   └── overriding.properties            # local overrides (not committed with real secrets)
├── steps/web_app/ui.steps               # reusable composite step(s)
└── story/
    ├── web_app/
    │   ├── epam/EPAM website.story           # Task 1 (TC-1..TC-9)
    │   └── demowebshop/Demo Web Shop.story   # Task 2 (TC-10..TC-18)
    └── rest_api/petstore/Petstore API.story  # Task 3 (TC-19..TC-26)
```

## Prerequisites

- Java 21 ([Adoptium Temurin](https://adoptium.net/temurin/releases/?version=21))
- Git
- Google Chrome (latest version) for the UI suites

## Setup

```shell
git clone --recursive <this-repo-url>
cd vividus-tests
./gradlew build
```

`--recursive` is required because the build tooling lives in the `vividus-build-system` git
submodule (standard VIVIDUS project layout, same as
[vividus-starter](https://github.com/vividus-framework/vividus-starter)).

## Running the tests

```shell
# Task 1 + Task 2 (UI, Chrome)
./gradlew runStories -Pconfiguration-set=web-app

# Task 3 (API)
./gradlew runStories -Pconfiguration-set=rest-api
```

After a run, the console prints a link to the generated Allure report
(`.out/<suite>/reports/allure/index.html`).

## Acceptance criteria mapping

| Acceptance criterion | Status |
|---|---|
| All tasks must be completed | All 26 test cases from the home task have a corresponding scenario (`@testCaseId TC-1` .. `TC-26`) |
| All test cases must be covered by automated tests using Vividus | Done via `.story` files under `src/main/resources/story` |
| The project must be uploaded to GitHub | Not done by the assistant - see "Publishing to GitHub" below |

## Known gaps and assumptions

This project was authored without access to a live VIVIDUS step-catalog validator or a real
Chrome test run, so a handful of items are flagged inline in the `.story` files with
`!-- [ASSUMPTION]` or `!-- [MISSING STEP]` comments and should be reviewed before the first run:

- **EPAM website, theme/language switch (TC-2, TC-3):** the Dark/Light Mode controls and the
  "Україна" language link were confirmed to exist, but the exact effect of clicking them (attribute
  change vs. needing a menu opened first) wasn't verified against a live run.
- **EPAM website, search and report download (TC-6, TC-9):** the search input's locator wasn't
  inspected live; the "EPAM Corporate Overview 2023" report referenced in the original test case
  could not be found on the current (2026) About page - the section appears to have been redesigned.
- **Demo Web Shop, cart/checkout (TC-17, TC-18):** remove-from-cart and checkout locators follow
  standard nopCommerce conventions but weren't verified against a populated cart.
- **Petstore, image upload (TC-24):** `/pet/{petId}/uploadImage` is a multipart file-upload endpoint;
  the story shows the request shape but should be replaced with VIVIDUS's multipart-upload step and
  a real file once available.
- All step phrasing (e.g. `page title is equal to`, `I select ... in dropdown located by ...`) follows
  documented VIVIDUS conventions and the official
  [vividus-sample-tests](https://github.com/vividus-framework/vividus-sample-tests) examples, but
  wasn't cross-checked against a live VIVIDUS MCP/step catalog. Run `./gradlew build` and address any
  "step not found" errors before treating this as final.

## Publishing to GitHub

1. Create an empty repository on GitHub (no README/license, to avoid merge conflicts).
2. From this folder:
   ```shell
   git remote add origin <your-repo-url>
   git push -u origin main
   ```
3. Share the repository link with your mentor for review.

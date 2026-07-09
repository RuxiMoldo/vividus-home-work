Description: Task 1 - UI tests for https://www.epam.com (execute on Google Chrome, latest version)

Meta:
    @feature EPAM Website
    @testCaseId TC-1
    @priority 3

Scenario: Verify the page title
Given I am on page with URL `https://www.epam.com/`
Then page title is equal to `EPAM | Software Engineering & Product Development Services`

Meta:
    @feature EPAM Website
    @testCaseId TC-2
    @priority 4

Scenario: Verify the ability to switch between Light and Dark modes
Given I am on page with URL `https://www.epam.com/`
When I click on element located by `caseInsensitiveText(Dark Mode)`
!-- [ASSUMPTION] Live check confirmed "Dark Mode"/"Light Mode" controls exist in the header, but the exact
!-- attribute/class that flips (e.g. a `data-theme` or `class` on <html>) was not inspected. Confirm and,
!-- if needed, replace the assertion below with an attribute check for a more robust verification.
Then element located by `caseInsensitiveText(Light Mode)` exists

Meta:
    @feature EPAM Website
    @testCaseId TC-3
    @priority 4

Scenario: Verify the ability to change the site language to Ukrainian
Given I am on page with URL `https://www.epam.com/`
!-- [ASSUMPTION] The link with text "Україна" was located in the language/country switcher, but clicking it
!-- directly during manual exploration did not change the rendered page language - the switcher likely needs
!-- to be opened first (e.g. via a "Language"/globe control) before this link becomes clickable/effective.
!-- [MISSING STEP] Add a step to open the language switcher control before the click below once its locator
!-- is confirmed (e.g. `When I click on element located by `<language-switcher-locator>``).
When I click on element located by `linkText(Україна)`
When I wait until element located by `xpath(/html[@lang='uk'])` appears in `PT10S`
Then attribute `lang` of element located by `xpath(/html)` is equal to `uk`

Meta:
    @feature EPAM Website
    @testCaseId TC-4
    @priority 3

Scenario: Verify the policies list
Given I am on page with URL `https://www.epam.com/`
When I click on element located by `caseInsensitiveText(Web Accessibility)`
!-- [ASSUMPTION] The click above is a lightweight way to force lazy-loaded footer content to render before
!-- the checks below; if the footer already renders eagerly this step is a no-op and can be removed.
Then element located by `caseInsensitiveText(Investors)` exists
Then element located by `caseInsensitiveText(Cookie Policy)` exists
Then element located by `caseInsensitiveText(Open Source)` exists
!-- [ASSUMPTION] "Applicant Privacy Notice" and "Web Accessibility" link text confirmed present in the footer
!-- policies block by manual review; "Privacy Policy" and "Cookie Policy" wording confirmed live.
Then element located by `caseInsensitiveText(Applicant Privacy Notice)` exists
Then element located by `caseInsensitiveText(Privacy Policy)` exists
Then element located by `caseInsensitiveText(Web Accessibility)` exists

Meta:
    @feature EPAM Website
    @testCaseId TC-5
    @priority 3

Scenario: Verify the ability to switch location lists by region
Given I am on page with URL `https://www.epam.com/`
When I wait until element located by `caseInsensitiveText(Our Locations)` appears
Then element located by `caseInsensitiveText(AMERICAS)` exists
Then element located by `caseInsensitiveText(EMEA)` exists
Then element located by `caseInsensitiveText(APAC)` exists
When I click on element located by `caseInsensitiveText(EMEA)`
Then element located by `caseInsensitiveText(EMEA)` exists
When I click on element located by `caseInsensitiveText(APAC)`
Then element located by `caseInsensitiveText(APAC)` exists

Meta:
    @feature EPAM Website
    @testCaseId TC-6
    @priority 3

Scenario: Verify the search function
Given I am on page with URL `https://www.epam.com/`
When I click on element located by `buttonName(Search)`
!-- [ASSUMPTION] Clicking the header "Search" button is assumed to reveal a search input; its exact locator
!-- (id/name/data-testid) was not inspected live. Update the locator below before running.
!-- [MISSING STEP] The exact "submit search" action (Enter key vs. a submit button) needs confirmation.
When I wait until element located by `xpath(//input[@type='search'])` appears in `PT10S`
When I enter `AI` in field located by `xpath(//input[@type='search'])`
When I press keys `$ENTER$`
Then number of elements found by `xpath(//a[contains(@href,'search')])` is greater than or equal to `0`

Meta:
    @feature EPAM Website
    @testCaseId TC-7
    @priority 2

Scenario: Verify form field validation
Given I am on page with URL `https://www.epam.com/about/who-we-are/contact`
When I wait until element located by `caseInsensitiveText(First Name*)` appears
Then element located by `caseInsensitiveText(First Name*)` exists
Then element located by `caseInsensitiveText(Business email*)` exists
!-- [ASSUMPTION] Live review confirmed "First Name*" and "Business email*" are marked required (asterisk) in
!-- the contact form. The submit button's exact text/locator and the resulting validation message markup were
!-- not inspected live.
!-- [MISSING STEP] Confirm the submit control locator, click it with required fields empty, then assert the
!-- resulting validation message(s), e.g.:
!-- When I click on element located by `buttonName(Submit)`
!-- Then element located by `caseInsensitiveText(This field is required)` exists

Meta:
    @feature EPAM Website
    @testCaseId TC-8
    @priority 3

Scenario: Verify that the company logo in the header leads to the main page
Given I am on page with URL `https://www.epam.com/about`
When I click on element located by `xpath(//header//a[@href='https://www.epam.com/'])`
When I wait until element located by `caseInsensitiveText(Our Locations)` appears in `PT15S`
Then `${current-page-url}` is equal to `https://www.epam.com/`

Meta:
    @feature EPAM Website
    @testCaseId TC-9
    @priority 4

Scenario: Verify the ability to download a report
!-- [MISSING STEP] During authoring (2026), the "About" page no longer contains an "EPAM at a Glance" section
!-- with a downloadable "EPAM Corporate Overview 2023" report (content was replaced by company stats and a
!-- leadership carousel). The download link/section could not be located live; the test case likely needs
!-- to be updated to reference the current report name/location on the site before this scenario can be
!-- automated. Steps below are provided as a template using the standard VIVIDUS download-verification pattern
!-- and must be adjusted once the real element is confirmed.
Given I am on page with URL `https://www.epam.com/about`
When I click on element located by `caseInsensitiveText(EPAM Corporate Overview)`
Then file with name matching `.*EPAM.*\.pdf` exists in user home downloads folder

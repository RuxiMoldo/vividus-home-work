Description: Task 2 - UI tests for https://demowebshop.tricentis.com (execute on Google Chrome, latest version)

Meta:
    @feature Demo Web Shop
    @testCaseId TC-10
    @priority 2

Scenario: Verify user registration is possible
Given I initialize scenario variable `firstName` with value `#{generate(Name.firstName)}`
Given I initialize scenario variable `lastName` with value `#{generate(Name.lastName)}`
Given I initialize scenario variable `email` with value `#{generate(Internet.emailAddress)}`
Given I initialize scenario variable `password` with value `#{generate(Internet.password)}`
Given I am on page with URL `https://demowebshop.tricentis.com/register`
When I wait until element located by `id(FirstName)` appears
When I enter `${firstName}` in field located by `id(FirstName)`
When I enter `${lastName}` in field located by `id(LastName)`
When I enter `${email}` in field located by `id(Email)`
When I enter `${password}` in field located by `id(Password)`
When I enter `${password}` in field located by `id(ConfirmPassword)`
When I click on element located by `buttonName(Register)`
When I wait until element located by `caseInsensitiveText(Your registration completed)` appears in `PT10S`
Then text `Your registration completed` exists

Meta:
    @feature Demo Web Shop
    @testCaseId TC-11
    @priority 1

Scenario: Verify user login is possible
!-- [MISSING STEP] Requires a pre-existing account. Either register a user first in this scenario (as in
!-- TC-10) or provide known valid credentials via a property, e.g. `${credentials.email}` / `${credentials.password}`.
Given I initialize scenario variable `email` with value `#{generate(Internet.emailAddress)}`
Given I initialize scenario variable `password` with value `#{generate(Internet.password)}`
Given I am on page with URL `https://demowebshop.tricentis.com/register`
When I wait until element located by `id(FirstName)` appears
When I enter `#{generate(Name.firstName)}` in field located by `id(FirstName)`
When I enter `#{generate(Name.lastName)}` in field located by `id(LastName)`
When I enter `${email}` in field located by `id(Email)`
When I enter `${password}` in field located by `id(Password)`
When I enter `${password}` in field located by `id(ConfirmPassword)`
When I click on element located by `buttonName(Register)`
When I wait until element located by `caseInsensitiveText(Your registration completed)` appears in `PT10S`
When I click on element located by `linkText(Log out)`
Given I am on page with URL `https://demowebshop.tricentis.com/login`
When I log in to Demo Web Shop with email `${email}` and password `${password}`
When I wait until element located by `linkText(Log out)` appears in `PT10S`
Then element located by `linkText(Log out)` exists

Meta:
    @feature Demo Web Shop
    @testCaseId TC-12
    @priority 3

Scenario: Verify the Computers category contains three sub-categories with correct names
Given I am on page with URL `https://demowebshop.tricentis.com/computers`
Then number of elements found by `xpath(//div[@class='sub-category-item'])` is equal to `3`
Then element located by `linkText(Desktops)` exists
Then element located by `linkText(Notebooks)` exists
Then element located by `linkText(Accessories)` exists

Meta:
    @feature Demo Web Shop
    @testCaseId TC-13
    @priority 3

Scenario: Verify items can be sorted using different options
Given I am on page with URL `https://demowebshop.tricentis.com/desktops`
When I wait until element located by `id(products-orderby)` appears
When I select `Name: A to Z` in dropdown located by `id(products-orderby)`
When I wait until page is loaded
Then number of elements found by `xpath(//div[@class='product-item'])` is greater than or equal to `1`
When I select `Price: Low to High` in dropdown located by `id(products-orderby)`
When I wait until page is loaded
Then number of elements found by `xpath(//div[@class='product-item'])` is greater than or equal to `1`

Meta:
    @feature Demo Web Shop
    @testCaseId TC-14
    @priority 4

Scenario: Verify the number of items displayed per page can be changed
Given I am on page with URL `https://demowebshop.tricentis.com/desktops`
When I wait until element located by `id(products-pagesize)` appears
When I select `4` in dropdown located by `id(products-pagesize)`
When I wait until page is loaded
Then number of elements found by `xpath(//div[@class='product-item'])` is less than or equal to `4`

Meta:
    @feature Demo Web Shop
    @testCaseId TC-15
    @priority 3

Scenario: Verify an item can be added to the Wishlist
Given I am on page with URL `https://demowebshop.tricentis.com/build-your-own-computer`
When I click on element located by `linkText((Add to wishlist))`
When I wait until element located by `caseInsensitiveText(The product has been added to your Wishlist)` appears in `PT10S`
Given I am on page with URL `https://demowebshop.tricentis.com/wishlist`
Then text `Build your own computer` exists

Meta:
    @feature Demo Web Shop
    @testCaseId TC-16
    @priority 1

Scenario: Verify an item can be added to the cart
Given I am on page with URL `https://demowebshop.tricentis.com/build-your-own-computer`
When I click on element located by `buttonName(Add to cart)`
When I wait until element located by `caseInsensitiveText(The product has been added to your shopping cart)` appears in `PT10S`
Given I am on page with URL `https://demowebshop.tricentis.com/cart`
Then text `Build your own computer` exists

Meta:
    @feature Demo Web Shop
    @testCaseId TC-17
    @priority 1

Scenario: Verify an item can be removed from the cart
!-- [ASSUMPTION] The shopping cart page (nopCommerce) is expected to render one "Remove from cart" checkbox
!-- per line item plus an "Update cart" button. This was not verified against a populated cart during
!-- authoring; confirm exact locators before running.
Given I am on page with URL `https://demowebshop.tricentis.com/build-your-own-computer`
When I click on element located by `buttonName(Add to cart)`
When I wait until element located by `caseInsensitiveText(The product has been added to your shopping cart)` appears in `PT10S`
Given I am on page with URL `https://demowebshop.tricentis.com/cart`
When I wait until element located by `xpath(//input[contains(@name,'removefromcart')])` appears
When I click on element located by `xpath(//input[contains(@name,'removefromcart')])`
When I click on element located by `buttonName(Update cart)`
When I wait until page is loaded
Then text `Your Shopping Cart is empty!` exists

Meta:
    @feature Demo Web Shop
    @testCaseId TC-18
    @priority 1

Scenario: Verify checkout is possible for an item
!-- [ASSUMPTION] Checkout flow for a guest/new user typically requires accepting Terms of Service and then
!-- proceeding through Address / Shipping / Payment / Confirm steps. Exact field names on each checkout step
!-- were not inspected live; this scenario covers up to initiating checkout and must be extended once the
!-- full multi-step checkout form fields are confirmed.
!-- [MISSING STEP] Add steps for Address, Shipping Method, Payment Method and Confirm pages once their field
!-- locators are confirmed.
Given I am on page with URL `https://demowebshop.tricentis.com/build-your-own-computer`
When I click on element located by `buttonName(Add to cart)`
When I wait until element located by `caseInsensitiveText(The product has been added to your shopping cart)` appears in `PT10S`
Given I am on page with URL `https://demowebshop.tricentis.com/cart`
When I click on element located by `id(termsofservice)`
When I click on element located by `buttonName(Checkout)`
When I wait until element located by `caseInsensitiveText(Billing Address)` appears in `PT10S`
Then element located by `caseInsensitiveText(Billing Address)` exists

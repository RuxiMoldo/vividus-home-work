Description: Task 3 - API tests for the public Swagger Petstore (https://petstore.swagger.io/v2)

Meta:
    @feature Petstore API
    @testCaseId TC-19
    @priority 2

Scenario: Verify a user can be created
Given I initialize scenario variable `username` with value `#{generate(Name.username)}`
When I set request headers:
|name        |value           |
|Content-Type|application/json|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/user` and content `{"id": #{randomInt(10000, 99999)}, "username": "${username}", "firstName": "#{generate(Name.firstName)}", "lastName": "#{generate(Name.lastName)}", "email": "#{generate(Internet.emailAddress)}", "password": "#{generate(Internet.password)}", "phone": "1234567890", "userStatus": 0}`
Then `${responseCode}` is equal to `200`
Then JSON element value from `${response}` by JSON path `$.message` is not equal to `null`

Meta:
    @feature Petstore API
    @testCaseId TC-20
    @priority 1

Scenario: Verify a user can log in
Given I initialize scenario variable `username` with value `#{generate(Name.username)}`
Given I initialize scenario variable `password` with value `#{generate(Internet.password)}`
When I set request headers:
|name        |value           |
|Content-Type|application/json|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/user` and content `{"id": #{randomInt(10000, 99999)}, "username": "${username}", "firstName": "#{generate(Name.firstName)}", "lastName": "#{generate(Name.lastName)}", "email": "#{generate(Internet.emailAddress)}", "password": "${password}", "phone": "1234567890", "userStatus": 0}`
Then `${responseCode}` is equal to `200`
When I execute HTTP GET request for resource with URL `https://petstore.swagger.io/v2/user/login?username=${username}&password=${password}`
Then `${responseCode}` is equal to `200`
Then JSON element value from `${response}` by JSON path `$.message` contains `logged in user session`

Meta:
    @feature Petstore API
    @testCaseId TC-21
    @priority 3

Scenario: Verify a list of users can be created
When I set request headers:
|name        |value           |
|Content-Type|application/json|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/user/createWithList` and content `[{"id": #{randomInt(10000, 99999)}, "username": "#{generate(Name.username)}", "firstName": "#{generate(Name.firstName)}", "lastName": "#{generate(Name.lastName)}", "email": "#{generate(Internet.emailAddress)}", "password": "#{generate(Internet.password)}", "phone": "1234567890", "userStatus": 0}, {"id": #{randomInt(10000, 99999)}, "username": "#{generate(Name.username)}", "firstName": "#{generate(Name.firstName)}", "lastName": "#{generate(Name.lastName)}", "email": "#{generate(Internet.emailAddress)}", "password": "#{generate(Internet.password)}", "phone": "1234567890", "userStatus": 0}]`
Then `${responseCode}` is equal to `200`

Meta:
    @feature Petstore API
    @testCaseId TC-22
    @priority 3

Scenario: Verify a user can log out
Given I initialize scenario variable `username` with value `#{generate(Name.username)}`
Given I initialize scenario variable `password` with value `#{generate(Internet.password)}`
When I set request headers:
|name        |value           |
|Content-Type|application/json|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/user` and content `{"id": #{randomInt(10000, 99999)}, "username": "${username}", "firstName": "#{generate(Name.firstName)}", "lastName": "#{generate(Name.lastName)}", "email": "#{generate(Internet.emailAddress)}", "password": "${password}", "phone": "1234567890", "userStatus": 0}`
When I execute HTTP GET request for resource with URL `https://petstore.swagger.io/v2/user/login?username=${username}&password=${password}`
Then `${responseCode}` is equal to `200`
When I execute HTTP GET request for resource with URL `https://petstore.swagger.io/v2/user/logout`
Then `${responseCode}` is equal to `200`

Meta:
    @feature Petstore API
    @testCaseId TC-23
    @priority 1

Scenario: Verify a new pet can be added
Given I initialize scenario variable `petId` with value `#{randomInt(100000, 999999)}`
When I set request headers:
|name        |value           |
|Content-Type|application/json|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/pet` and content `{"id": ${petId}, "name": "doggie", "category": {"id": 1, "name": "dogs"}, "photoUrls": ["https://example.com/dog.jpg"], "tags": [{"id": 1, "name": "friendly"}], "status": "available"}`
Then `${responseCode}` is equal to `200`
Then JSON element value from `${response}` by JSON path `$.id` is equal to `${petId}`
Then JSON element value from `${response}` by JSON path `$.name` is equal to `doggie`
When I execute HTTP GET request for resource with URL `https://petstore.swagger.io/v2/pet/${petId}`
Then `${responseCode}` is equal to `200`

Meta:
    @feature Petstore API
    @testCaseId TC-24
    @priority 3

Scenario: Verify a pet's image can be updated
Given I initialize scenario variable `petId` with value `#{randomInt(100000, 999999)}`
When I set request headers:
|name        |value           |
|Content-Type|application/json|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/pet` and content `{"id": ${petId}, "name": "doggie", "photoUrls": ["https://example.com/dog.jpg"], "status": "available"}`
Then `${responseCode}` is equal to `200`
!-- [ASSUMPTION] The `/pet/{petId}/uploadImage` endpoint expects a multipart/form-data file upload rather
!-- than a JSON body. This scenario demonstrates the request shape only; a real run needs a binary file
!-- attached via VIVIDUS multipart request steps (e.g. "When I execute HTTP POST request with multipart request
!-- content" from the plugin-rest-api documentation) instead of the JSON content below.
!-- [MISSING STEP] Replace the request below with the project's multipart upload step and a real file path.
When I set request headers:
|name        |value                |
|Content-Type|application/x-www-form-urlencoded|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/pet/${petId}/uploadImage` and content `additionalMetadata=updated-photo`
Then `${responseCode}` is equal to `200`

Meta:
    @feature Petstore API
    @testCaseId TC-25
    @priority 2

Scenario: Verify a pet's name and status can be updated
Given I initialize scenario variable `petId` with value `#{randomInt(100000, 999999)}`
When I set request headers:
|name        |value           |
|Content-Type|application/json|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/pet` and content `{"id": ${petId}, "name": "doggie", "photoUrls": ["https://example.com/dog.jpg"], "status": "available"}`
Then `${responseCode}` is equal to `200`
When I execute HTTP PUT request for resource with URL `https://petstore.swagger.io/v2/pet` and content `{"id": ${petId}, "name": "doggie-updated", "photoUrls": ["https://example.com/dog.jpg"], "status": "sold"}`
Then `${responseCode}` is equal to `200`
When I execute HTTP GET request for resource with URL `https://petstore.swagger.io/v2/pet/${petId}`
Then `${responseCode}` is equal to `200`
Then JSON element value from `${response}` by JSON path `$.name` is equal to `doggie-updated`
Then JSON element value from `${response}` by JSON path `$.status` is equal to `sold`

Meta:
    @feature Petstore API
    @testCaseId TC-26
    @priority 1

Scenario: Verify a pet can be deleted
Given I initialize scenario variable `petId` with value `#{randomInt(100000, 999999)}`
When I set request headers:
|name        |value           |
|Content-Type|application/json|
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/pet` and content `{"id": ${petId}, "name": "doggie", "photoUrls": ["https://example.com/dog.jpg"], "status": "available"}`
Then `${responseCode}` is equal to `200`
When I execute HTTP DELETE request for resource with URL `https://petstore.swagger.io/v2/pet/${petId}`
Then `${responseCode}` is equal to `200`
When I execute HTTP GET request for resource with URL `https://petstore.swagger.io/v2/pet/${petId}`
Then `${responseCode}` is equal to `404`

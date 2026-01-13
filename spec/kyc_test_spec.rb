require_relative '../scripts/browserstack.rb' # Points to your browserstack.rb file

describe "Finstack KYC Test" do
  it "performs a KYC check with media injection" do
    # --- Step 1: Navigate to the home page ---
    puts "Navigating to https://finstack-alpha.vercel.app/"
    @driver.get "https://finstack-alpha.vercel.app/"

    begin
      puts "Attempting to maximize browser window..."
      @driver.manage.window.maximize
      puts "Browser window maximized successfully."
    rescue Selenium::WebDriver::Error::UnsupportedOperationError
      # This catches errors on mobile platforms like Android/iOS
      puts "Skipping maximize command: Command unsupported by the platform."
    end

    sleep 2

    # --- Step 2: Set BrowserStack Custom Tag ---
    # In Ruby, we use execute_script to communicate with BrowserStack's executor
    @driver.execute_script('browserstack_executor: {"action": "setSessionName", "arguments": {"name": "KYC Check Test"}}')
    @driver.execute_script('browserstack_executor: {"action": "annotate", "arguments": {"data": "TC-1294020", "level": "info"}}')

    # --- Step 3: Click "Create account" link ---
    puts "Clicking 'Create account' link."
    create_account_xpath = "//a[text()='Create account']"
    @driver.find_element(xpath: create_account_xpath).click
    sleep 2

    # --- Step 4: Fill out the registration form ---
    puts "Filling out the registration form."
    @driver.find_element(xpath: "//input[@id='firstName']").send_keys "Sam"
    @driver.find_element(xpath: "//input[@id='lastName']").send_keys "Smith"
    
    # Generating a dynamic email
    random_email = "sam.smith+#{Time.now.to_i}@example.com"
    puts "Using email: #{random_email}"
    @driver.find_element(xpath: "//input[@id='email']").send_keys random_email
    
    @driver.find_element(xpath: "//input[@id='password']").send_keys "SamplePass123!"
    @driver.find_element(xpath: "//input[@id='confirmPassword']").send_keys "SamplePass123!"

    # --- Step 5: Click the "I agree to terms" checkbox ---
    puts "Clicking 'I agree to terms' checkbox."
    @driver.find_element(xpath: "//button[@id='agreeToTerms']").click
    sleep 1

    # --- Step 6: Click "Create Account" button ---
    puts "Clicking 'Create Account' button."
    @driver.find_element(xpath: "//button[text()='Create Account']").click
    
    # Wait for the KYC screen to load (replacing Thread.sleep with a longer sleep as per your Java code)
    sleep 10

    # --- Step 7: Trigger Camera / Capture Image ---

    puts "Clicking 'Capture Image' button."
    @driver.find_element(xpath: "//button[normalize-space()='Capture Image']").click
    sleep 2

    # --- Step 8: Click "Complete Verification" Button ---
    puts "Clicking 'Complete Verification' button."
    @driver.find_element(xpath: "//button[normalize-space()='Complete Verification']").click
    
    # Optional: Add an assertion to check if verification was successful
    # expect(@driver.page_source).to include("Success")
  end
end
# BrowserStack KYC Automation (Ruby + RSpec)

[RSpec](http://rspec.info/) Integration for BrowserStack Camera Injection.

![BrowserStack Logo](https://d98b8t1nnulk5.cloudfront.net/production/images/layout/logo-header.png?1469004780)

---

## 🛠 Setup
* **Clone the repo** to your local machine.
* **Install dependencies** by running:
  ```bash
  bundle install

Update Credentials in browserstack.rb:

CONFIG['user'] = 'YOUR_USERNAME'
CONFIG['key'] = 'YOUR_ACCESS_KEY'

Configuration
Browser Details: Edit config/single.config.yml to change OS or Browser versions.

Media Injection: Ensure your media:// ID is set correctly in browserstack.rb.

To run your test suite against the single configuration:
bundle exec rspec spec/kyc_test_spec.rb
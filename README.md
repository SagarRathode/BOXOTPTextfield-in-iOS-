# BOXOTPTextfield-in-iOS-
Custom iOS OTP TextField component with box-style UI, auto-focus, 
backspace navigation, secure OTP entry, and reusable UIView support. 
Built in Objective-C for easy integration into verification and authentication flows.

> **Custom Objective-C OTP TextField with box-style UI, auto-focus, backspace navigation, and secure OTP entry. Simply add 2 files to your project and assign the UITextField class to MobileOTPTextField.**

## How to Use

1. Add `MobileOTPTextField.h` and `MobileOTPTextField.m` to your project.
2. Drag a `UITextField` into your storyboard or create it programmatically.
3. Set the text field's class to `MobileOTPTextField`.
4. Configure the OTP length and appearance as needed.
5. Run the application and start receiving OTP input automatically.

### Example

```objc
#import "MobileOTPTextField.h"

@property (weak, nonatomic) IBOutlet MobileOTPTextField *otpTextField;

- (void)viewDidLoad {
    [super viewDidLoad];

    self.otpTextField.count = 4;
}


### Storyboard

1.Add a UITextField.
2.Open Identity Inspector.
3.Set Class to MobileOTPTextField.
That's it! Your OTP field will display box-style input with automatic focus and backspace handling.






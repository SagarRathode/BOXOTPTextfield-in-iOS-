//
//  MobileOTPTextField.h
//  MobileOTPTextField
//
//  Created by Sagar Rathode on 01/06/26.
//  Copyright © 2026 . All rights reserved.
//

#import "MobileOTPTextField.h"

@interface MobileOTPTextField ()<UITextFieldDelegate>

@property (nonatomic,strong) NSMutableArray<UILabel *> *otpBoxes;

@end

@implementation MobileOTPTextField
{
    UIColor *__textColor;
}

#pragma mark - Init

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];

    if (self)
    {
        [self customInit];
    }

    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super initWithCoder:coder];

    if (self)
    {
        [self customInit];
    }

    return self;
}

#pragma mark - Setup

- (void)customInit
{
    self.delegate = self;

    self.count = 4;

    self.keyboardType = UIKeyboardTypeNumberPad;

    self.textAlignment = NSTextAlignmentCenter;

    self.enabled = YES;

    self.userInteractionEnabled = YES;

    if (@available(iOS 12.0, *))
    {
        self.textContentType = UITextContentTypeOneTimeCode;
    }

    __textColor = [UIColor blackColor];

    self.otpBoxes = [[NSMutableArray alloc] init];

    for (NSInteger i = 0; i < self.count; i++)
    {
        UILabel *box = [[UILabel alloc] init];

        box.textAlignment = NSTextAlignmentCenter;

        box.font = [UIFont boldSystemFontOfSize:24];

        box.textColor = __textColor;

        box.layer.cornerRadius = 10.0;

        box.layer.borderWidth = 1.5;

        box.layer.borderColor = [UIColor lightGrayColor].CGColor;

        box.backgroundColor = [UIColor whiteColor];

        box.clipsToBounds = YES;

        // IMPORTANT
        box.userInteractionEnabled = NO;

        [self addSubview:box];

        [self.otpBoxes addObject:box];
    }

    // Hide actual textfield text
    [super setTextColor:[UIColor clearColor]];

    self.tintColor = [UIColor clearColor];

    [[NSNotificationCenter defaultCenter]
     addObserver:self
     selector:@selector(textEditingChanged)
     name:UITextFieldTextDidChangeNotification
     object:self];

    [self updateText];
}

#pragma mark - First Responder

- (BOOL)canBecomeFirstResponder
{
    return YES;
}

- (BOOL)becomeFirstResponder
{
    return [super becomeFirstResponder];
}

#pragma mark - Layout

- (void)layoutSubviews
{
    [super layoutSubviews];

    CGFloat boxWidth = 55.0;

    CGFloat boxHeight = 55.0;

    CGFloat spacing = 12.0;

    CGFloat totalWidth =
    (boxWidth * self.count) +
    ((self.count - 1) * spacing);

    CGFloat startX =
    (self.bounds.size.width - totalWidth) / 2.0;

    CGFloat startY =
    (self.bounds.size.height - boxHeight) / 2.0;

    for (NSInteger i = 0; i < self.otpBoxes.count; i++)
    {
        UILabel *box = self.otpBoxes[i];

        box.frame = CGRectMake(startX + (i * (boxWidth + spacing)),
                               startY,
                               boxWidth,
                               boxHeight);
    }

    [self updateText];
}

#pragma mark - Touch

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event
{
    return YES;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches
           withEvent:(UIEvent *)event
{
    [self becomeFirstResponder];
}

#pragma mark - Text Changed

- (void)textEditingChanged
{
    [self updateText];

    if ([self.mobileotpDelegate respondsToSelector:@selector(mobileotpTextField:didChange:)])
    {
        [self.mobileotpDelegate mobileotpTextField:self
                                         didChange:self.text];
    }
}

#pragma mark - Update Boxes

- (void)updateText
{
    for (NSInteger i = 0; i < self.otpBoxes.count; i++)
    {
        UILabel *box = self.otpBoxes[i];

        if (i < self.text.length)
        {
            NSString *digit =
            [self.text substringWithRange:NSMakeRange(i, 1)];

            box.text = digit;

            box.layer.borderColor =
            [UIColor systemBlueColor].CGColor;

            box.layer.borderWidth = 2.0;
        }
        else
        {
            box.text = @"";

            box.layer.borderColor =
            [UIColor lightGrayColor].CGColor;

            box.layer.borderWidth = 1.5;
        }
    }

    NSInteger activeIndex = self.text.length;

    if (activeIndex < self.otpBoxes.count)
    {
        UILabel *activeBox = self.otpBoxes[activeIndex];

        activeBox.layer.borderColor =
        [UIColor systemBlueColor].CGColor;

        activeBox.layer.borderWidth = 2.0;
    }
}

#pragma mark - UITextField Delegate

- (BOOL)textField:(UITextField *)textField
shouldChangeCharactersInRange:(NSRange)range
replacementString:(NSString *)string
{
    if (string.length == 0)
    {
        return YES;
    }

    if (self.text.length >= self.count)
    {
        return NO;
    }

    NSCharacterSet *nonNumbers =
    [[NSCharacterSet decimalDigitCharacterSet] invertedSet];

    if ([string rangeOfCharacterFromSet:nonNumbers].location != NSNotFound)
    {
        return NO;
    }

    return YES;
}

#pragma mark - Appearance

- (void)setTextColor:(UIColor *)textColor
{
    __textColor = textColor;

    for (UILabel *box in self.otpBoxes)
    {
        box.textColor = textColor;
    }

    [super setTextColor:[UIColor clearColor]];
}

- (void)setFont:(UIFont *)font
{
    [super setFont:font];

    for (UILabel *box in self.otpBoxes)
    {
        box.font = font;
    }
}

- (void)setTintColor:(UIColor *)tintColor
{
    [super setTintColor:[UIColor clearColor]];
}

#pragma mark - Dealloc

- (void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end

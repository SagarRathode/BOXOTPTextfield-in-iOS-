//
//  MobileOTPTextField.h
//  MobileOTPTextField
//
//  Created by Sagar Rathode on 01/06/26.
//  Copyright © 2026  All rights reserved.
//

#import <UIKit/UIKit.h>

@class MobileOTPTextField;

@protocol MobileOTPTextFieldDelegate <NSObject>

- (void)mobileotpTextField:(MobileOTPTextField* _Nonnull)textField didChange:(NSString* _Nonnull)otpCode;

@end

IB_DESIGNABLE

@interface MobileOTPTextField : UITextField

/*
    @abstract Placeholder separator. Default '-'.
 */
@property (nonatomic) IBInspectable NSString * placeholderSeparator;

/*
    @abstract Placeholder color. Default gray.
 */
@property (nonatomic) IBInspectable UIColor * placeholderColor;

/*
    @abstract Letter spacing. Default 30.
 */
@property (nonatomic) IBInspectable CGFloat spacing;

/*
    @abstract Length of code. Default 4.
 */
@property (nonatomic) IBInspectable int count;


@property (nonatomic, weak, nullable) id<MobileOTPTextFieldDelegate> mobileotpDelegate;

@end

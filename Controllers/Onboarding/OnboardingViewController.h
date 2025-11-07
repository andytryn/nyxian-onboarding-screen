//
// OnboardingViewController.h
// OnBoarding
//
// Created on 06.11.25.
//

#import <UIKit/UIKit.h>

#ifndef ONBOARDINGVIEWCONTROLLER_H
#define ONBOARDINGVIEWCONTROLLER_H

@protocol OnboardingViewControllerDelegate <NSObject>
- (void)onboardingDidComplete;
@end

@interface OnboardingViewController : UIViewController

@property (weak, nonatomic) id<OnboardingViewControllerDelegate> delegate;

@end

#endif /* ONBOARDINGVIEWCONTROLLER_H */


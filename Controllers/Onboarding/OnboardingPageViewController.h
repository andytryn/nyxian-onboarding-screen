//
// OnboardingPageViewController.h
// OnBoarding
//
// Created on 06.11.25.
//

#import <UIKit/UIKit.h>

#ifndef ONBOARDINGPAGEVIEWCONTROLLER_H
#define ONBOARDINGPAGEVIEWCONTROLLER_H

@interface OnboardingPageViewController : UIViewController

@property (strong, nonatomic) NSString *pageTitle;
@property (strong, nonatomic) NSString *pageDescription;
@property (strong, nonatomic) NSString *iconName;
@property (assign, nonatomic) NSInteger pageIndex;

- (instancetype)initWithTitle:(NSString *)title 
                  description:(NSString *)description 
                     iconName:(NSString *)iconName 
                    pageIndex:(NSInteger)pageIndex;

@end

#endif /* ONBOARDINGPAGEVIEWCONTROLLER_H */


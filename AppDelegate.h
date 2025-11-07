//
// AppDelegate.h
// OnBoarding
//
// Created by Anonym on 06.11.25.
//

#import <UIKit/UIKit.h>
#import "Controllers/Onboarding/OnboardingViewController.h"

#ifndef APPDELEGATE_H
#define APPDELEGATE_H

@interface AppDelegate : UIResponder <UIApplicationDelegate, OnboardingViewControllerDelegate>

@property (strong, nonatomic) UIWindow *window;

@end

#endif /* APPDELEGATE_H */

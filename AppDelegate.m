//
// AppDelegate.m
// OnBoarding
//
// Created by Anonym on 06.11.25.
//

#import "AppDelegate.h"
#import "Controllers/Onboarding/OnboardingViewController.h"
#import "Controllers/Home/HomeViewController.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
	self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

	BOOL onboardingCompleted = [[NSUserDefaults standardUserDefaults] boolForKey:@"OnboardingCompleted"];
	
	if (onboardingCompleted) {
		HomeViewController *homeVC = [[HomeViewController alloc] init];
		UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:homeVC];
		self.window.rootViewController = navController;
	} else {
		OnboardingViewController *onboardingVC = [[OnboardingViewController alloc] init];
		onboardingVC.delegate = self;
		self.window.rootViewController = onboardingVC;
	}
	
	[self.window makeKeyAndVisible];

	return YES;
}

- (void)onboardingDidComplete {
	HomeViewController *homeVC = [[HomeViewController alloc] init];
	UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:homeVC];
	
	[UIView transitionWithView:self.window
					  duration:0.3
					   options:UIViewAnimationOptionTransitionCrossDissolve
					animations:^{
		self.window.rootViewController = navController;
	}
					completion:nil];
}

@end

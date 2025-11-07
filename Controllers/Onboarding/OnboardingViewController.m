//
// OnboardingViewController.m
// OnBoarding
//
// Created on 06.11.25.
//

#import "OnboardingViewController.h"
#import "OnboardingPageViewController.h"

@interface OnboardingViewController () <UIPageViewControllerDataSource, UIPageViewControllerDelegate>

@property (strong, nonatomic) UIPageViewController *pageViewController;
@property (strong, nonatomic) NSArray<OnboardingPageViewController *> *pages;
@property (strong, nonatomic) UIPageControl *pageControl;
@property (strong, nonatomic) UIButton *skipButton;
@property (strong, nonatomic) UIButton *nextButton;
@property (strong, nonatomic) UIButton *getStartedButton;
@property (assign, nonatomic) NSInteger currentPageIndex;

@end

@implementation OnboardingViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupPages];
    [self setupUI];
    [self setupPageViewController];
}

- (void)setupPages {
    OnboardingPageViewController *page1 = [[OnboardingPageViewController alloc] 
        initWithTitle:@"Welcome" 
        description:@"Discover amazing features and get started with your journey. We're here to make your experience better."
        iconName:@"star.fill"
        pageIndex:0];
    
    OnboardingPageViewController *page2 = [[OnboardingPageViewController alloc] 
        initWithTitle:@"Stay Connected" 
        description:@"Keep in touch with what matters most. Stay updated with real-time notifications and updates."
        iconName:@"bell.fill"
        pageIndex:1];
    
    OnboardingPageViewController *page3 = [[OnboardingPageViewController alloc] 
        initWithTitle:@"Ready to Go" 
        description:@"You're all set! Start exploring and make the most out of your experience. Let's begin your journey."
        iconName:@"checkmark.circle.fill"
        pageIndex:2];
    
    self.pages = @[page1, page2, page3];
    self.currentPageIndex = 0;
}

- (void)setupUI {
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    
    // Skip Button
    self.skipButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.skipButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.skipButton setTitle:@"Skip" forState:UIControlStateNormal];
    [self.skipButton setTitleColor:[UIColor secondaryLabelColor] forState:UIControlStateNormal];
    self.skipButton.titleLabel.font = [UIFont systemFontOfSize:17];
    [self.skipButton addTarget:self action:@selector(skipButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.skipButton];
    
    // Page Control
    self.pageControl = [[UIPageControl alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
    self.pageControl.translatesAutoresizingMaskIntoConstraints = NO;
    self.pageControl.numberOfPages = self.pages.count;
    self.pageControl.currentPage = 0;
    self.pageControl.currentPageIndicatorTintColor = [UIColor systemBlueColor];
    self.pageControl.pageIndicatorTintColor = [UIColor systemGrayColor];
    [self.view addSubview:self.pageControl];
    
    // Next/Get Started Button
    self.nextButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.nextButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.nextButton setTitle:@"Next" forState:UIControlStateNormal];
    [self.nextButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.nextButton.titleLabel.font = [UIFont boldSystemFontOfSize:17];
    self.nextButton.backgroundColor = [UIColor systemBlueColor];
    self.nextButton.layer.cornerRadius = 12;
    self.nextButton.contentEdgeInsets = UIEdgeInsetsMake(14, 32, 14, 32);
    [self.nextButton addTarget:self action:@selector(nextButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.nextButton];
    
    // Get Started Button (hidden initially)
    self.getStartedButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.getStartedButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.getStartedButton setTitle:@"Get Started" forState:UIControlStateNormal];
    [self.getStartedButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.getStartedButton.titleLabel.font = [UIFont boldSystemFontOfSize:17];
    self.getStartedButton.backgroundColor = [UIColor systemBlueColor];
    self.getStartedButton.layer.cornerRadius = 12;
    self.getStartedButton.contentEdgeInsets = UIEdgeInsetsMake(14, 32, 14, 32);
    self.getStartedButton.hidden = YES;
    [self.getStartedButton addTarget:self action:@selector(getStartedButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.getStartedButton];
    
    // Layout Constraints
    UILayoutGuide *safeArea = self.view.safeAreaLayoutGuide;
    
    [NSLayoutConstraint activateConstraints:@[
        // Skip Button
        [self.skipButton.topAnchor constraintEqualToAnchor:safeArea.topAnchor constant:16],
        [self.skipButton.trailingAnchor constraintEqualToAnchor:safeArea.trailingAnchor constant:-20],
        
        // Page Control
        [self.pageControl.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.pageControl.bottomAnchor constraintEqualToAnchor:safeArea.bottomAnchor constant:-100],
        
        // Next Button
        [self.nextButton.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.nextButton.bottomAnchor constraintEqualToAnchor:safeArea.bottomAnchor constant:-40],
        [self.nextButton.heightAnchor constraintEqualToConstant:50],
        
        // Get Started Button
        [self.getStartedButton.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.getStartedButton.bottomAnchor constraintEqualToAnchor:safeArea.bottomAnchor constant:-40],
        [self.getStartedButton.heightAnchor constraintEqualToConstant:50]
    ]];
}

- (void)setupPageViewController {
    self.pageViewController = [[UIPageViewController alloc] 
        initWithTransitionStyle:UIPageViewControllerTransitionStyleScroll 
        navigationOrientation:UIPageViewControllerNavigationOrientationHorizontal 
        options:nil];
    
    self.pageViewController.dataSource = self;
    self.pageViewController.delegate = self;
    
    [self.pageViewController setViewControllers:@[self.pages[0]] 
                                      direction:UIPageViewControllerNavigationDirectionForward 
                                       animated:NO 
                                     completion:nil];
    
    [self addChildViewController:self.pageViewController];
    [self.view addSubview:self.pageViewController.view];
    [self.pageViewController didMoveToParentViewController:self];
    
    self.pageViewController.view.translatesAutoresizingMaskIntoConstraints = NO;
    UILayoutGuide *safeArea = self.view.safeAreaLayoutGuide;
    
    [NSLayoutConstraint activateConstraints:@[
        [self.pageViewController.view.topAnchor constraintEqualToAnchor:safeArea.topAnchor],
        [self.pageViewController.view.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.pageViewController.view.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.pageViewController.view.bottomAnchor constraintEqualToAnchor:self.pageControl.topAnchor constant:-20]
    ]];
}

#pragma mark - UIPageViewControllerDataSource

- (UIViewController *)pageViewController:(UIPageViewController *)pageViewController 
      viewControllerBeforeViewController:(UIViewController *)viewController {
    NSInteger index = [(OnboardingPageViewController *)viewController pageIndex];
    if (index == 0) {
        return nil;
    }
    index--;
    return self.pages[index];
}

- (UIViewController *)pageViewController:(UIPageViewController *)pageViewController 
       viewControllerAfterViewController:(UIViewController *)viewController {
    NSInteger index = [(OnboardingPageViewController *)viewController pageIndex];
    if (index == self.pages.count - 1) {
        return nil;
    }
    index++;
    return self.pages[index];
}

#pragma mark - UIPageViewControllerDelegate

- (void)pageViewController:(UIPageViewController *)pageViewController 
        didFinishAnimating:(BOOL)finished 
   previousViewControllers:(NSArray<UIViewController *> *)previousViewControllers 
       transitionCompleted:(BOOL)completed {
    if (completed) {
        OnboardingPageViewController *currentVC = (OnboardingPageViewController *)pageViewController.viewControllers.firstObject;
        self.currentPageIndex = currentVC.pageIndex;
        [self updateUIForCurrentPage];
    }
}

#pragma mark - Actions

- (void)skipButtonTapped:(UIButton *)sender {
    [self completeOnboarding];
}

- (void)nextButtonTapped:(UIButton *)sender {
    if (self.currentPageIndex < self.pages.count - 1) {
        self.currentPageIndex++;
        OnboardingPageViewController *nextPage = self.pages[self.currentPageIndex];
        [self.pageViewController setViewControllers:@[nextPage] 
                                          direction:UIPageViewControllerNavigationDirectionForward 
                                           animated:YES 
                                         completion:nil];
        [self updateUIForCurrentPage];
    }
}

- (void)getStartedButtonTapped:(UIButton *)sender {
    [self completeOnboarding];
}

- (void)updateUIForCurrentPage {
    self.pageControl.currentPage = self.currentPageIndex;
    
    if (self.currentPageIndex == self.pages.count - 1) {
        self.nextButton.hidden = YES;
        self.getStartedButton.hidden = NO;
    } else {
        self.nextButton.hidden = NO;
        self.getStartedButton.hidden = YES;
    }
}

- (void)completeOnboarding {
    [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"OnboardingCompleted"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(onboardingDidComplete)]) {
        [self.delegate onboardingDidComplete];
    }
}

@end


//
// OnboardingPageViewController.m
// OnBoarding
//
// Created on 06.11.25.
//

#import "OnboardingPageViewController.h"

@interface OnboardingPageViewController ()

@property (strong, nonatomic) UIImageView *iconImageView;
@property (strong, nonatomic) UILabel *titleLabel;
@property (strong, nonatomic) UILabel *descriptionLabel;

@end

@implementation OnboardingPageViewController

- (instancetype)initWithTitle:(NSString *)title 
                  description:(NSString *)description 
                     iconName:(NSString *)iconName 
                    pageIndex:(NSInteger)pageIndex {
    self = [super init];
    if (self) {
        _pageTitle = title;
        _pageDescription = description;
        _iconName = iconName;
        _pageIndex = pageIndex;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
}

- (void)setupUI {
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    
    // Icon Image View
    self.iconImageView = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
    self.iconImageView.translatesAutoresizingMaskIntoConstraints = NO;
    self.iconImageView.contentMode = UIViewContentModeScaleAspectFit;
    self.iconImageView.tintColor = [UIColor systemBlueColor];
    
    UIImage *iconImage = [UIImage systemImageNamed:self.iconName];
    if (iconImage) {
        self.iconImageView.image = iconImage;
    }
    
    [self.view addSubview:self.iconImageView];
    
    // Title Label
    self.titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.text = self.pageTitle;
    self.titleLabel.font = [UIFont boldSystemFontOfSize:28];
    self.titleLabel.textColor = [UIColor labelColor];
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    self.titleLabel.numberOfLines = 0;
    [self.view addSubview:self.titleLabel];
    
    // Description Label
    self.descriptionLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
    self.descriptionLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.descriptionLabel.text = self.pageDescription;
    self.descriptionLabel.font = [UIFont systemFontOfSize:17];
    self.descriptionLabel.textColor = [UIColor secondaryLabelColor];
    self.descriptionLabel.textAlignment = NSTextAlignmentCenter;
    self.descriptionLabel.numberOfLines = 0;
    [self.view addSubview:self.descriptionLabel];
    
    // Layout Constraints
    UILayoutGuide *safeArea = self.view.safeAreaLayoutGuide;
    
    [NSLayoutConstraint activateConstraints:@[
        // Icon constraints
        [self.iconImageView.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.iconImageView.topAnchor constraintEqualToAnchor:safeArea.topAnchor constant:80],
        [self.iconImageView.widthAnchor constraintEqualToConstant:120],
        [self.iconImageView.heightAnchor constraintEqualToConstant:120],
        
        // Title constraints
        [self.titleLabel.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.titleLabel.topAnchor constraintEqualToAnchor:self.iconImageView.bottomAnchor constant:40],
        [self.titleLabel.leadingAnchor constraintEqualToAnchor:safeArea.leadingAnchor constant:32],
        [self.titleLabel.trailingAnchor constraintEqualToAnchor:safeArea.trailingAnchor constant:-32],
        
        // Description constraints
        [self.descriptionLabel.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.descriptionLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:20],
        [self.descriptionLabel.leadingAnchor constraintEqualToAnchor:safeArea.leadingAnchor constant:32],
        [self.descriptionLabel.trailingAnchor constraintEqualToAnchor:safeArea.trailingAnchor constant:-32]
    ]];
}

@end


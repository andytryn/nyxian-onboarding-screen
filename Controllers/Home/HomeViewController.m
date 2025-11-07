//
// HomeViewController.m
// OnBoarding
//
// Created on 06.11.25.
//

#import "HomeViewController.h"

@interface HomeViewController ()

@property (strong, nonatomic) UILabel *welcomeLabel;
@property (strong, nonatomic) UILabel *descriptionLabel;
@property (strong, nonatomic) UIImageView *iconImageView;

@end

@implementation HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
}

- (void)setupUI {
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    self.navigationItem.title = @"Home";
    
    // Icon Image View
    self.iconImageView = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
    self.iconImageView.translatesAutoresizingMaskIntoConstraints = NO;
    self.iconImageView.contentMode = UIViewContentModeScaleAspectFit;
    self.iconImageView.tintColor = [UIColor systemBlueColor];
    
    UIImage *iconImage = [UIImage systemImageNamed:@"house.fill"];
    if (iconImage) {
        self.iconImageView.image = iconImage;
    }
    
    [self.view addSubview:self.iconImageView];
    
    // Welcome Label
    self.welcomeLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
    self.welcomeLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.welcomeLabel.text = @"Welcome!";
    self.welcomeLabel.font = [UIFont boldSystemFontOfSize:32];
    self.welcomeLabel.textColor = [UIColor labelColor];
    self.welcomeLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:self.welcomeLabel];
    
    // Description Label
    self.descriptionLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
    self.descriptionLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.descriptionLabel.text = @"You have successfully completed the onboarding. Start exploring the app!";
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
        [self.iconImageView.centerYAnchor constraintEqualToAnchor:safeArea.centerYAnchor constant:-80],
        [self.iconImageView.widthAnchor constraintEqualToConstant:100],
        [self.iconImageView.heightAnchor constraintEqualToConstant:100],
        
        // Welcome Label
        [self.welcomeLabel.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.welcomeLabel.topAnchor constraintEqualToAnchor:self.iconImageView.bottomAnchor constant:30],
        [self.welcomeLabel.leadingAnchor constraintEqualToAnchor:safeArea.leadingAnchor constant:32],
        [self.welcomeLabel.trailingAnchor constraintEqualToAnchor:safeArea.trailingAnchor constant:-32],
        
        // Description Label
        [self.descriptionLabel.centerXAnchor constraintEqualToAnchor:safeArea.centerXAnchor],
        [self.descriptionLabel.topAnchor constraintEqualToAnchor:self.welcomeLabel.bottomAnchor constant:20],
        [self.descriptionLabel.leadingAnchor constraintEqualToAnchor:safeArea.leadingAnchor constant:32],
        [self.descriptionLabel.trailingAnchor constraintEqualToAnchor:safeArea.trailingAnchor constant:-32]
    ]];
}

@end


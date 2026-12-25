//
//  TADAppDelegate.m
//  TESTanadig
//
//  Created by Stephen M Moraco on 12/21/13.
//  Copyright (c) 2013 Iron Sheep Productions, LLC. All rights reserved.
//

#import "TADAppDelegate.h"
#import "TADSceneDelegate.h"

@implementation TADAppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    // Override point for customization after application launch.
    return YES;
}

// Active/background transitions are now delivered to TADSceneDelegate, not here.
- (UISceneConfiguration *)application:(UIApplication *)application configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession options:(UISceneConnectionOptions *)options
{
    BOOL bIsPad = (UIDevice.currentDevice.userInterfaceIdiom == UIUserInterfaceIdiomPad);

    UISceneConfiguration *configuration = [[UISceneConfiguration alloc] initWithName:nil sessionRole:connectingSceneSession.role];
    configuration.delegateClass = [TADSceneDelegate class];
    configuration.storyboard = [UIStoryboard storyboardWithName:(bIsPad ? @"Main_iPad" : @"Main_iPhone") bundle:nil];
    return configuration;
}

- (void)applicationWillTerminate:(UIApplication *)application
{
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
}

@end

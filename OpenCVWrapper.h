//
//  OpenCVWrapper.h
//  HandGestureTest
//
//  Created by 陳秉仁 on 2021/4/21.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

//NS_ASSUME_NONNULL_BEGIN

@interface OpenCVWrapper : NSObject
+(NSString *) openCVVersionstring;

+(UIImage *) makeGray:(UIImage *)image;
@end

//NS_ASSUME_NONNULL_END

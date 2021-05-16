//
//  OpenCVWrapper.m
//  HandGestureTest
//
//  Created by 陳秉仁 on 2021/4/21.
//

#import "OpenCVWrapper.h"
#import <opencv2/opencv2-Swift.h>
//#import <opencv2/opencv2.h>
#import <opencv2/imgcodecs/ios.h>
#import <opencv2/Videoio.h>
#import <opencv2/highgui/highgui_c.h>
//#import <opencv2/opencv.hpp>

@implementation OpenCVWrapper
+(NSString *) openCVVersionstring
{
    return [NSString stringWithFormat:@"OpenCV Version %s",CV_VERSION];
}
+(UIImage *) makeGray:(UIImage *) image
{
//    cv::VideoCapture(0);
 //   cv::VideoCapture cap;
    int deviceID = 0;
    int apiID = cv::CAP_ANY;
    cv::Mat imageMat;
    UIImageToMat(image, imageMat);
    if (imageMat.channels()==1) return image;
    cv::Mat grayMat;
    cv::Mat thresholdMat;
    cv::cvtColor(imageMat, grayMat, COLOR_BGR2GRAY);
    cv::threshold(grayMat, thresholdMat, 125, 255, 1);
    
    return MatToUIImage(thresholdMat);
    
}

@end

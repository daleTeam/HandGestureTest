//
//  ViewController.swift
//  HandGestureTest
//
//  Created by 陳秉仁 on 2021/4/15.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var OpenCVVersionLabel: UILabel!
    @IBOutlet weak var testImageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
//        OpenCVVersionLabel.text = OpenCVWrapper.openCVVersionstring()
        print(OpenCVWrapper.openCVVersionstring())
    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    @IBAction func GrayScaleButtonTouch(_ sender: UIButton) {
        testImageView.image = OpenCVWrapper.makeGray(testImageView.image)
    }
    
    
}


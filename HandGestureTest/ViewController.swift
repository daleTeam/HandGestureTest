//
//  ViewController.swift
//  HandGestureTest
//
//  Created by 陳秉仁 on 2021/4/15.
//

import UIKit
import ARKit
import AVKit
import AVFoundation
import Photos

class ViewController: UIViewController {
    let captureSession = AVCaptureSession()
    var camera = AVCaptureDevice?.self
    
   
    @IBOutlet var sceneView: ARSCNView!
    @IBOutlet var depthMapView: ARSCNView!
    @IBOutlet weak var testImageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        /* Select a depth-capable capture device. */
        
        guard let videoDevice = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .unspecified)
            else { fatalError("No dual camera.") }
        guard let videoDeviceInput = try? AVCaptureDeviceInput(device: videoDevice), self.captureSession.canAddInput(videoDeviceInput)
            else { fatalError("Can't add video input.") }
        self.captureSession.beginConfiguration()
        self.captureSession.addInput(videoDeviceInput)
        
        let photoOutput = AVCapturePhotoOutput()
        photoOutput.isDepthDataDeliveryEnabled = photoOutput.isDepthDataDeliverySupported
        guard self.captureSession.canAddOutput(photoOutput) else {
            fatalError("can't add photo output.")
        }
        self.captureSession.addOutput(photoOutput)
        self.captureSession.sessionPreset = .photo
        self.captureSession.commitConfiguration()
        
//        let photoSettings = AVCapturePhotoSettings(format: [AVVideoCodecKey: AVVideoCodecType.hevc])
//        photoSettings.isDepthDataDeliveryEnabled = photoOutput.isDepthDataDeliverySupported
        // Shoot the photo, using a custom class to handle capture delegate callbacks.
//       let captureProcessor = PhotoCaptureProcessor
//        photoOutput.capturePhoto(with: photoSettings, delegate: captureProcessor)
        /* Select a depth-capable capture device */
        guard ARFaceTrackingConfiguration.isSupported else {
            fatalError("Face tracking is not support on this device")
        }
        sceneView.delegate = self
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let configuration = ARFaceTrackingConfiguration()
        sceneView.session.run(configuration)
     
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        sceneView.session.pause()
    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    @IBAction func GrayScaleButtonTouch(_ sender: UIButton) {
        testImageView.image = OpenCVWrapper.makeGray(testImageView.image)
    }
    
    
}

extension ViewController: ARSCNViewDelegate{
    func renderer(_ renderer: SCNSceneRenderer, nodeFor anchor: ARAnchor) -> SCNNode? {
        
        var device: MTLDevice!
        device = MTLCreateSystemDefaultDevice()
        let faceGeometry = ARSCNFaceGeometry(device: device)
        let node = SCNNode(geometry: faceGeometry)
        node.geometry?.firstMaterial?.fillMode = .lines
        
        return node
    }
    func renderer(_ renderer: SCNSceneRenderer, didUpdate node: SCNNode, for anchor: ARAnchor) {
        guard let faceAnchor = anchor as? ARFaceAnchor,
              let faceGeometry = node.geometry as? ARSCNFaceGeometry else{
            return
        }
        faceGeometry.update(from: faceAnchor.geometry)
    }
}
/* extension a depthmap delegate */


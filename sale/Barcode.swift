import Foundation
import SwiftUI
import AVFoundation

// 商品情報を保持する構造体
struct RakutenProduct: Codable {
    let name: String
    let price: Int
    let description: String?
    
    init(name: String, price: Int, description: String?) {
        self.name = name
        self.price = price
        self.description = description
    }
}

// 楽天APIのレスポンス構造体
struct RakutenAPIResponse: Codable {
    let Items: [ItemContainer]
    
    struct ItemContainer: Codable {
        let Item: ItemDetails
    }
    
    struct ItemDetails: Codable {
        let itemName: String
        let itemPrice: Int
        let itemCaption: String?
    }
}

// 楽天API呼び出しを行うサービスクラス
class RakutenAPIService {
    static let shared = RakutenAPIService()
    private let applicationId = "1022647785324135324"
    
    func searchByJAN(janCode: String) async throws -> RakutenProduct? {
        // keywordパラメータにJANコードを設定
        let urlString = "https://app.rakuten.co.jp/services/api/IchibaItem/Search/20220601?format=json&applicationId=\(applicationId)&keyword=\(janCode)"
        
        print("リクエストURL: \(urlString)")
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        print("APIレスポンス: \(String(data: data, encoding: .utf8) ?? "データなし")")
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        let decoder = JSONDecoder()
        let result = try decoder.decode(RakutenAPIResponse.self, from: data)
        
        if let firstItem = result.Items.first?.Item {
            return RakutenProduct(
                name: firstItem.itemName,
                price: firstItem.itemPrice,
                description: firstItem.itemCaption
            )
        }
        
        return nil
    }
}

// バーコードスキャナービュー
struct BarcodeScannerView: UIViewControllerRepresentable {
    let onBarcodeDetected: (String) -> Void
    @Environment(\.presentationMode) var presentationMode
    
    func makeUIViewController(context: Context) -> UIViewController {
        let viewController = BarcodeScannerViewController()
        viewController.delegate = context.coordinator
        return viewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, BarcodeScannerViewControllerDelegate {
        let parent: BarcodeScannerView
        
        init(_ parent: BarcodeScannerView) {
            self.parent = parent
        }
        
        func barcodeScannerViewController(_ viewController: BarcodeScannerViewController, didScanBarcode barcode: String) {
            parent.onBarcodeDetected(barcode)
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

protocol BarcodeScannerViewControllerDelegate: AnyObject {
    func barcodeScannerViewController(_ viewController: BarcodeScannerViewController, didScanBarcode barcode: String)
}

class BarcodeScannerViewController: UIViewController, AVCaptureMetadataOutputObjectsDelegate {
    weak var delegate: BarcodeScannerViewControllerDelegate?
    private var captureSession: AVCaptureSession?
    private let previewLayer = AVCaptureVideoPreviewLayer()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCamera()
    }
    
    private func setupCamera() {
        let captureSession = AVCaptureSession()
        
        guard let videoCaptureDevice = AVCaptureDevice.default(for: .video),
              let videoInput = try? AVCaptureDeviceInput(device: videoCaptureDevice) else {
            return
        }
        
        if captureSession.canAddInput(videoInput) {
            captureSession.addInput(videoInput)
        } else {
            return
        }
        
        let metadataOutput = AVCaptureMetadataOutput()
        
        if captureSession.canAddOutput(metadataOutput) {
            captureSession.addOutput(metadataOutput)
            
            metadataOutput.setMetadataObjectsDelegate(self, queue: DispatchQueue.main)
            metadataOutput.metadataObjectTypes = [.ean13, .ean8]
            
            previewLayer.session = captureSession
            previewLayer.videoGravity = .resizeAspectFill
            view.layer.addSublayer(previewLayer)
            
            self.captureSession = captureSession
            DispatchQueue.global(qos: .background).async {
                captureSession.startRunning()
            }
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        previewLayer.frame = view.bounds
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        captureSession?.stopRunning()
    }
    
    func metadataOutput(_ output: AVCaptureMetadataOutput, didOutput metadataObjects: [AVMetadataObject], from connection: AVCaptureConnection) {
        if let metadataObject = metadataObjects.first,
           let readableObject = metadataObject as? AVMetadataMachineReadableCodeObject,
           let stringValue = readableObject.stringValue {
            
            delegate?.barcodeScannerViewController(self, didScanBarcode: stringValue)
        }
    }
}

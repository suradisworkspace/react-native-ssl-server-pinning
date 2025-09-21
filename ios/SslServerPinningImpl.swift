//
//  SslServerPinningImpl.swift
//  SslServerPinning
//
//  Created by BL4DEoFSouL on 17/9/2568 BE.
//

import WultraSSLPinning
import Alamofire

@objc public class SslServerPinningImpl: NSObject {
  var afPinned = Session()
  var certStore: CertStore? = nil
  
  @objc public func fetchCert(completion: @escaping (Bool) -> Void, options: NSDictionary) {
    Task { @MainActor in
      let configs = CertStoreConfiguration(
        serviceUrl: URL(string: "")!,
        publicKey: "",
        useChallenge: false
      )
      self.certStore = CertStore(configuration: configs)
      self.certStore?.update{ result, error in
        print("result update: \(result)");
        if result == .ok {
          let delegate = WultraPinningDelegate(certStore: self.certStore!)
          let configuration = URLSessionConfiguration.af.default
          self.afPinned = Session(configuration: configuration, delegate: delegate)
          self.afPinned.request("https://localhost:3000/helloworld").validate().response{ response in
            switch response.result {
            case .success(let value):
              print("Success: \(String(describing: value))")
            case .failure(let error):
              print("Error: \(error)")
            }
          }
          completion(true)
        } else {
          completion(false)
        }
      }
    }
  }
  
  @objc public func fetch(completion: @escaping (NSDictionary? , NSError?) -> Void, withUrl url: String, withConfigs configs: NSDictionary?) {
    let method = configs?["method"] as? HTTPMethod ?? .get
    let parameters = configs?["parameters"] as? [String: Any] ?? nil
    let headers = configs?["headers"] as? HTTPHeaders ?? nil
    
    afPinned.request(url, method: method, parameters: parameters, headers: headers).validate().responseString { response in
      switch response.result {
      case .success (let responseString):
        var dict: [String: Any] = [:]
        if let httpResponse = response.response {
          dict["statusCode"] = httpResponse.statusCode
          dict["headers"] = httpResponse.allHeaderFields
          dict["url"] = httpResponse.url?.absoluteString
        }
        
        dict["dataString"] = responseString
        
        if let data = responseString.data(using: .utf8) {
          if let value = try? JSONSerialization.jsonObject(with: data, options: [.fragmentsAllowed]) {
            dict["data"] = value
          } else {
            dict["data"] = responseString
          }
        }
        completion(dict as NSDictionary?, nil)
      case .failure(let error):
        print("error \(error)")
        let userInfo: [String: Any] = [
          NSLocalizedDescriptionKey: error.localizedDescription,
          NSDebugDescriptionErrorKey: String(describing: error),
        ]
        let convertedError = NSError(domain: "AFBridgeError", code: (response.response?.statusCode ?? -1), userInfo: userInfo)
        completion(nil, convertedError)
      }
    }
  }
}

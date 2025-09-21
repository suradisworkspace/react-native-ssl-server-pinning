//
//  WultraPinningDelegate.swift
//  SslServerPinning
//
//  Created by BL4DEoFSouL on 18/9/2568 BE.
//

import Alamofire
import WultraSSLPinning

final class WultraPinningDelegate: SessionDelegate, @unchecked Sendable {
  private let certStore: CertStore
  
  init(certStore: CertStore) {
    self.certStore = certStore
    super.init()
  }
  
  override func urlSession(_ session: URLSession,
                           task: URLSessionTask,
                           didReceive challenge: URLAuthenticationChallenge,
                           completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
    
    let result = certStore.validate(challenge: challenge)
    print("result: \(result)")
    switch result {
    case .trusted:
      completionHandler(.performDefaultHandling, nil)   // proceed normally
    case .untrusted, .empty:
      completionHandler(.cancelAuthenticationChallenge, nil)  // reject
    }
  }
}

require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "SslServerPinning"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  s.platforms    = { :ios => min_ios_version_supported }
  s.source       = { :git => "https://github.com/suradisworkspace/react-native-ssl-server-pinning.git", :tag => "#{s.version}" }

  s.dependency "WultraSSLPinning", "~> 1.8.0"
  s.dependency "Alamofire", "~> 5.10.2"
  s.source_files = "ios/**/*.{h,m,mm,cpp,swift}"
  s.private_header_files = "ios/**/*.h"


  install_modules_dependencies(s)
end

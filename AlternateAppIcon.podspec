require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "AlternateAppIcon"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  s.platforms    = { :ios => min_ios_version_supported, :visionos => 1.0 }
  s.source       = { :git => "https://github.com/rutvik24/react-native-alternate-app-icon.git", :tag => "#{s.version}" }

  s.source_files = [
    # Implementation (Swift)
    "ios/**/*.{swift}",
    # Autolinking/Registration (Objective-C++)
    "ios/**/*.{m,mm}",
    # Implementation (C++ objects)
    "cpp/**/*.{hpp,cpp}",
  ]

  load 'nitrogen/generated/ios/AlternateAppIcon+autolinking.rb'
  add_nitrogen_files(s)

  s.dependency 'React-jsi'
  s.dependency 'React-callinvoker'
  install_modules_dependencies(s)

  # RN 0.87 + Xcode 26 builds this pod as a framework with library evolution
  # enabled. SwiftVerifyEmittedModuleInterface then recompiles NitroModules
  # from its installed public headers. ArrayBuffer.hpp includes
  # BorrowingReference.hpp, which Nitro does not export publicly, so
  # verification fails with "'BorrowingReference.hpp' file not found".
  current_xcconfig = s.attributes_hash['pod_target_xcconfig'] || {}
  s.pod_target_xcconfig = current_xcconfig.merge({
    "BUILD_LIBRARY_FOR_DISTRIBUTION" => "NO",
    "SWIFT_EMIT_MODULE_INTERFACE" => "NO",
    "OTHER_SWIFT_FLAGS" => "$(inherited) -no-verify-emitted-module-interface",
  })
end

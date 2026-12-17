require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))
folly_compiler_flags = '-DFOLLY_NO_CONFIG -DFOLLY_MOBILE=1 -DFOLLY_USE_LIBCPP=1 -Wno-comma -Wno-shorten-64-to-32'

Pod::Spec.new do |s|
  s.name         = "face-liveness-sdk"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  s.platforms    = { :ios => min_ios_version_supported }
  s.source       = { :git => "https://github.com/Faceplugin-ltd/FaceLivenessDetection-React-Native.git", :tag => "#{s.version}" }

  # The bridge (FaceLivenessSdk.swift + the ObjC shim) and the vendored native liveness sources.
  s.source_files  = "ios/**/*.{h,m,mm,swift}"
  s.swift_version = "5.0"

  # One engine: facerecognitionsdk.xcframework.
  xc = File.join(__dir__, "ios/Frameworks/facerecognitionsdk.xcframework")
  unless File.directory?(xc)
    raise Pod::Informative, <<~MSG
      face-liveness-sdk: missing ios/Frameworks/facerecognitionsdk.xcframework.

      Get facerecognitionsdk.xcframework from the
      FaceRecognition-LivenessDetection-iOS release and drop it in
      ios/Frameworks/, then run `pod install` again.
    MSG
  end
  s.vendored_frameworks = "ios/Frameworks/facerecognitionsdk.xcframework"

  if respond_to?(:install_modules_dependencies, true)
    install_modules_dependencies(s)
  else
    s.dependency "React-Core"

    if ENV['RCT_NEW_ARCH_ENABLED'] == '1' then
      s.compiler_flags = folly_compiler_flags + " -DRCT_NEW_ARCH_ENABLED=1"
      s.pod_target_xcconfig    = {
          "HEADER_SEARCH_PATHS" => "\"$(PODS_ROOT)/boost\"",
          "OTHER_CPLUSPLUSFLAGS" => "-DFOLLY_NO_CONFIG -DFOLLY_MOBILE=1 -DFOLLY_USE_LIBCPP=1",
          "CLANG_CXX_LANGUAGE_STANDARD" => "c++17"
      }
      s.dependency "React-Codegen"
      s.dependency "RCT-Folly"
      s.dependency "RCTRequired"
      s.dependency "RCTTypeSafety"
      s.dependency "ReactCommon/turbomodule/core"
    end
  end
end

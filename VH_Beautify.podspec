Pod::Spec.new do |s|
  s.name          = "VH_Beautify"
  s.version       = "1.4.5"
  s.summary       = "VHall iOS SDK #{s.name.to_s}"
  s.homepage     = 'https://www.vhall.com'
  s.author       = { "yu.qiu" => "415657636@qq.com" }
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.source          = { :git => "https://github.com/vhall/VH_SDK_Beautify.git", :tag => s.version.to_s}
  s.requires_arc    = true
  s.platform        = :ios, '15.0'
  s.module_name     = "#{s.name.to_s}"
  s.vendored_frameworks = 'VHYunFrameworks/VHBeautifyKit.framework','VHYunFrameworks/VHBFURender.framework'
  s.dependency 'FURenderKit_name','8.13.0'
end
Pod::Spec.new do |s|
  s.name = 'SevenSilikonSDK'
  s.ios.deployment_target = '11.0'
  s.osx.deployment_target = '10.13'
  s.tvos.deployment_target = '11.0'
  s.watchos.deployment_target = '4.0'
  s.version = '1.0.0'
  s.source = { :git => 'git@github.com:OpenAPITools/openapi-generator.git', :tag => 'v1.0.0' }
  s.authors = '7Silikon'
  s.license = 'Proprietary'
  s.homepage = 'https://docs.7silikon.com/apis/'
  s.summary = 'Official auto-generated Swift SDK for the 7Silikon AI Calling, Speech &amp; Telephony API.'
  s.source_files = 'SevenSilikonSDK/Classes/**/*.swift'
  s.dependency 'AnyCodable-FlightSchool', '~> 0.6'
end

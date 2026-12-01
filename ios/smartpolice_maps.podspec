Pod::Spec.new do |s|
  s.name             = 'smartpolice_maps'
  s.version          = '1.0.2'
  s.summary          = 'SmartPolice Maps SDK for Flutter'
  s.description      = <<-DESC
  A Flutter plugin that provides a MFMapView widget.
                       DESC
  s.homepage         = 'https://map4d.vn'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'IOTLink' => 'admin@iotlink.com.vn' }
  s.source           = { :path => 'https://github.com/map4d/map4d-map-flutter' }

  s.static_framework = true
  s.platform         = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }

  s.source_files        = 'map4d_map/Sources/map4d_map/**/*.{h,m}'
  s.public_header_files = 'map4d_map/Sources/map4d_map/include/**/*.h'

  s.dependency 'Flutter'
  s.dependency 'SmartpoliceMaps', '~> 1.0'
end

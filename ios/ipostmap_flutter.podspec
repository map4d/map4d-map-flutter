Pod::Spec.new do |s|
  s.name             = 'ipostmap_flutter'
  s.version          = '3.0.0'
  s.summary          = 'iPostMap SDK for Flutter'
  s.description      = <<-DESC
  A Flutter plugin that provides a MFMapView widget.
                       DESC
  s.homepage         = 'https://ipostmap.vn'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'VNPOST' => 'cskh@vnpost.vn' }
  s.source           = { :path => 'https://github.com/ipostmap/ipostmap-flutter' }

  s.static_framework = true
  s.platform         = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }

  s.source_files        = 'map4d_map/Sources/map4d_map/**/*.{h,m}'
  s.public_header_files = 'map4d_map/Sources/map4d_map/include/**/*.h'

  s.dependency 'Flutter'
  s.dependency 'iPostMap', '~> 3.0'
end

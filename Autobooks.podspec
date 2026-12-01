Pod::Spec.new do |s|
  s.name = 'Autobooks'
  s.version = '2.4.1'
  s.license = 'Apache2'
  s.summary = 'Autobooks SDK for iOS. Deprecated on CocoaPods: 2.4.1 is the last pod; install with Swift Package Manager.'
  s.description = <<-DESC
    2.4.1 is the last version published to CocoaPods. Every 2.x version and all future versions are available through Swift Package Manager: https://github.com/autobooks/autobooks-ios.
  DESC
  # The pod is deprecated: `pod install` / `pod update` print, for every consumer that resolves to 2.4.1,
  #   [!] Autobooks has been deprecated in favor of <the text below>
  # Nothing fails and nothing shows in Xcode; trunk accepts no new versions after 2026-12-02, so this
  # line is the only notice a CocoaPods consumer ever gets from us.
  s.deprecated = true
  s.deprecated_in_favor_of = 'Swift Package Manager (https://github.com/autobooks/autobooks-ios)'

  # 2.4.1 ships the 2.4.0 frameworks unchanged (their Info.plist still says 2.4.0); only this spec is new.
  s.homepage = 'https://github.com/autobooks/autobooks-ios'
  s.authors = { 'Autobooks' => 'developer@autobooks.co' }
  s.source = { :git => 'https://github.com/autobooks/autobooks-ios.git', :tag => s.version }
  s.documentation_url = 'https://github.com/autobooks/autobooks-ios'

  s.ios.deployment_target = '16.0'

  s.swift_versions = ['5']

  s.vendored_frameworks = ['Frameworks/Autobooks.xcframework', 'Frameworks/triPOSMobileSDK.xcframework']

  # No EXCLUDED_ARCHS: as of 2.4.0 every vendored slice (Autobooks, triPOS, Kount) ships a
  # native arm64 iOS Simulator slice, matching the project (which removed EXCLUDED_ARCHS in 2.3.6).
  # Excluding arm64 here would needlessly force Apple-silicon consumers into x86_64/Rosetta builds.
end

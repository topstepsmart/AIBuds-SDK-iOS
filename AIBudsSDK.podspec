Pod::Spec.new do |s|
  # ==================== Basic Information ====================
  # SDK name and version
  s.name         = "AIBudsSDK"
  s.version      = "1.0.1-beta.39"
  s.summary      = "AIBuds SDK - An iOS framework for connecting AI devices"
  s.description  = <<-DESC
                    AIBuds SDK is a versatile framework for connecting iOS apps to AI devices. It provides modular components including core connectivity, Bluetooth management, voice assistant, AI capabilities, logging utilities, and foundation services.

                    The SDK supports seamless communication with AIBuds devices, enabling developers to build intelligent audio experiences with features like real-time audio streaming, voice recognition, and smart device management. With its flexible subspec architecture, developers can easily include only the components they need, from basic logging to full AI integration.
                   DESC
  
  # Metadata
  s.homepage     = "https://github.com/topstepsmart/AIBuds-SDK-iOS"
  s.license      = { :type => "Proprietary", :file => "LICENSE" }
  s.author       = { "pcjbird" => "pcjbird@hotmail.com" }
  s.platform     = :ios, "15.0"
  s.source       = { :git => "https://github.com/topstepsmart/AIBuds-SDK-iOS.git", :tag => s.version.to_s }
  
  # Default subspec - Core module will be installed by default
  s.default_subspec = 'Core'

  # Logging module - Provides logging capabilities
  s.subspec 'Log' do |log|
    log.subspec 'Core' do |log_core|
      log_core.vendored_frameworks = 'AIBudsSDK/Log/Core/AIBudsLog.xcframework'
      log_core.dependency 'AIBudsSDK/ThirdParty/ZipZap'
      log_core.frameworks = 'Foundation'
    end

    # XLFacility subspec - Extended logging with browser support
    log.subspec 'XLFacility' do |xlfacility|
      xlfacility.vendored_frameworks = 'AIBudsSDK/Log/XLFacility/AIBudsXLFacility.xcframework'
      xlfacility.dependency 'iOSLogBrowserSDK'
      xlfacility.dependency 'AIBudsSDK/Log/Core'
    end
  end

  # Foundation module - Base utilities, depends on Log
  s.subspec 'Foundation' do |foundation|
    foundation.vendored_frameworks = 'AIBudsSDK/Foundation/AIBudsFoundation.xcframework'
    foundation.dependency 'AIBudsSDK/Log/Core'
    foundation.frameworks = 'Foundation', 'CoreGraphics'
  end

  # Core module - Main SDK functionality, depends on Foundation and Log
  s.subspec 'Core' do |core|
    core.vendored_frameworks = 'AIBudsSDK/Core/AIBuds.xcframework'
    core.dependency 'AIBudsSDK/Log/Core'
    core.dependency 'AIBudsSDK/Foundation'
    core.frameworks = 'Foundation', 'CoreBluetooth', 'CoreGraphics'
  end

  # ABMate module - Device connectivity and management, required when the device uses the ABMate BLE protocol
  s.subspec 'ABMate' do |abmate|
    abmate.vendored_frameworks = 'AIBudsSDK/ABMate/ABMate.xcframework'
    abmate.dependency 'AIBudsSDK/Core'
    abmate.dependency 'AIBudsSDK/ThirdParty/GCDWebServer'
    abmate.dependency 'libopus', '1.1'
  end

  # Optional FitCloud Pro OTA protocol plugin
  s.subspec 'FitCloudProOTA' do |fitcloud_pro_ota|
    fitcloud_pro_ota.vendored_frameworks = 'AIBudsSDK/OTA/FitCloudPro/AIBudsFitCloudProOTA.xcframework'
    fitcloud_pro_ota.dependency 'AIBudsSDK/Core'
    fitcloud_pro_ota.frameworks = 'Foundation', 'CoreBluetooth'
  end

  # Optional Jieli single-bank OTA protocol plugin
  s.subspec 'JieliOTA' do |jieli_ota|
    jieli_ota.vendored_frameworks = 'AIBudsSDK/OTA/Jieli/AIBudsJieliOTA.xcframework'
    jieli_ota.dependency 'AIBudsSDK/Core'
    jieli_ota.dependency 'AIBudsSDK/ThirdParty/JieliOTA'
    jieli_ota.frameworks = 'Foundation', 'CoreBluetooth'
  end

  # Third-party libraries collection
  s.subspec 'ThirdParty' do |thirdparty|
    # ZipZap - ZIP archive support maintained as an AIBuds binary dependency
    thirdparty.subspec 'ZipZap' do |zipzap|
      zipzap.vendored_frameworks = 'AIBudsSDK/ThirdParty/ZipZap/ZipZap.xcframework'
      zipzap.frameworks = 'Foundation', 'ImageIO'
      zipzap.libraries = 'z'
    end

    # LAME - MP3 encoding library
    thirdparty.subspec 'Lame' do |lame|
      lame.vendored_frameworks = 'AIBudsSDK/ThirdParty/LAME/LAME.xcframework'
    end
    
    # tenVad - Voice Activity Detection library
    thirdparty.subspec 'tenVad' do |ten_vad|
      ten_vad.vendored_frameworks = 'AIBudsSDK/ThirdParty/TenVad/ten_vad.framework'
    end
    
    # StarburstSdk - Starburst AI service SDK
    thirdparty.subspec 'StarburstSdk' do |starburst_sdk|
      starburst_sdk.vendored_frameworks = 'AIBudsSDK/ThirdParty/StarBurst/StarburstSdk.framework'
      starburst_sdk.resource = 'AIBudsSDK/ThirdParty/StarBurst/StarburstVadAssets.bundle'
      starburst_sdk.dependency 'SocketRocket'
      starburst_sdk.dependency 'AFNetworking', '~> 4.0'
    end

    # MicrosoftCognitiveServicesSpeech - Microsoft Cognitive Services Speech SDK
    thirdparty.subspec 'MicrosoftCognitiveServicesSpeech' do |microsoftCognitiveServicesSpeech|
      microsoftCognitiveServicesSpeech.vendored_frameworks = 'AIBudsSDK/ThirdParty/Microsoft/MicrosoftCognitiveServicesSpeech.xcframework'
    end
    
    # MagicHelper - Magic Cloud AI service SDK
    thirdparty.subspec 'MagicHelper' do |magic_helper|
      magic_helper.vendored_frameworks = 'AIBudsSDK/ThirdParty/MltCloud/MagicHelper.framework', 'AIBudsSDK/ThirdParty/MltCloud/DscrowSdk.framework'
      magic_helper.vendored_libraries = 'AIBudsSDK/ThirdParty/MltCloud/libQPlayAutoSDK.a'
      magic_helper.resource = 'AIBudsSDK/ThirdParty/MltCloud/MGBundle.bundle'
      magic_helper.dependency 'AIBudsSDK/ThirdParty/MicrosoftCognitiveServicesSpeech'
      magic_helper.dependency 'SocketRocket'
      magic_helper.dependency 'onnxruntime-objc', '1.18.0'
      magic_helper.dependency 'AFNetworking', '~> 4.0'
    end
    
    # OpenSSL - Cryptography library
    thirdparty.subspec 'openssl' do |openssl|
      openssl.vendored_frameworks = 'AIBudsSDK/ThirdParty/openssl/openssl.framework'
    end
    
    # MZEncryptSDK - On-device voice assistant service SDK, depends on OpenSSL
    thirdparty.subspec 'MZEncryptSDK' do |mzEncryptSDK|
      mzEncryptSDK.vendored_frameworks = 'AIBudsSDK/ThirdParty/MltCloud/MZEncryptSDK.framework'
      mzEncryptSDK.dependency 'AIBudsSDK/ThirdParty/openssl'
    end

    # FFMpeg
    thirdparty.subspec 'ffmpeg' do |ffmpeg|
      ffmpeg.vendored_frameworks = 'AIBudsSDK/ThirdParty/ffmpeg/libavcodec.xcframework', 'AIBudsSDK/ThirdParty/ffmpeg/libavformat.xcframework', 'AIBudsSDK/ThirdParty/ffmpeg/libavutil.xcframework', 'AIBudsSDK/ThirdParty/ffmpeg/libswscale.xcframework', 'AIBudsSDK/ThirdParty/ffmpeg/libswresample.xcframework', 'AIBudsSDK/ThirdParty/ffmpeg/libavdevice.xcframework', 'AIBudsSDK/ThirdParty/ffmpeg/libavfilter.xcframework'
      ffmpeg.pod_target_xcconfig = {
        'OTHER_LDFLAGS' => '-lz',
        'ENABLE_BITCODE' => 'NO',
        'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
      }
      
      ffmpeg.user_target_xcconfig = {
        'OTHER_LDFLAGS' => '-lz'
      }
    end

    # GCDWebServer
    thirdparty.subspec 'GCDWebServer' do |gcd_web_server|
      gcd_web_server.vendored_frameworks = 'AIBudsSDK/ThirdParty/GCDWebServer/GCDWebServer.xcframework'
      gcd_web_server.libraries = 'xml2'
      gcd_web_server.pod_target_xcconfig = {
        'HEADER_SEARCH_PATHS' => '$(SDKROOT)/usr/include/libxml2'
      }
    end

    # AWEISIMG - Private implementation used by the optional video stabilization plugin
    thirdparty.subspec 'AWEISIMG' do |aweisimg|
      aweisimg.vendored_frameworks = 'AIBudsSDK/ThirdParty/AWEISIMG/AWEISIMG_SDK.xcframework'
    end


    # Jieli OTA SDK 2.5.0 - manually updated together as one release bundle
    thirdparty.subspec 'JieliOTA' do |jieli_ota|
      jieli_ota.vendored_frameworks = 'AIBudsSDK/ThirdParty/Jieli/JL_OTALib.xcframework',
                                       'AIBudsSDK/ThirdParty/Jieli/JL_AdvParse.xcframework',
                                       'AIBudsSDK/ThirdParty/Jieli/JL_HashPair.xcframework',
                                       'AIBudsSDK/ThirdParty/Jieli/JLLogHelper.xcframework'
      jieli_ota.frameworks = 'Foundation', 'CoreBluetooth'
    end
  end

  # Optional automatic post-processing for imported six-axis video recordings
  s.subspec 'VideoStabilization' do |video_stabilization|
    video_stabilization.vendored_frameworks = 'AIBudsSDK/VideoStabilization/AIBudsVideoStabilization.xcframework'
    video_stabilization.resource = 'AIBudsSDK/VideoStabilization/AIBudsVideoStabilization.bundle'
    video_stabilization.dependency 'AIBudsSDK/Core'
    video_stabilization.dependency 'AIBudsSDK/ThirdParty/AWEISIMG'
    video_stabilization.dependency 'OpenCV', '3.4.6'
    video_stabilization.frameworks = 'Foundation', 'AVFoundation', 'CoreMedia', 'CoreVideo', 'VideoToolbox', 'Metal', 'CoreGraphics'
    video_stabilization.pod_target_xcconfig = {
      'OTHER_LDFLAGS' => '$(inherited) -ObjC'
    }
    video_stabilization.user_target_xcconfig = {
      'OTHER_LDFLAGS' => '$(inherited) -ObjC'
    }
  end

  # Audio module - Audio processing capabilities
  s.subspec 'Audio' do |audio|
    audio.vendored_frameworks = 'AIBudsSDK/Audio/AIBudsAudio.xcframework'
    audio.resource = 'AIBudsSDK/Audio/AIBudsAudio.bundle'
    audio.dependency 'AIBudsSDK/Core'
    audio.dependency 'AIBudsSDK/ThirdParty/tenVad'
    audio.frameworks = 'Foundation', 'CoreAudio', 'CoreMedia', 'AVFoundation'
  end

  # AI module collection - Artificial intelligence features
  s.subspec 'AI' do |ai|
    # AI Foundation - Base AI utilities
    ai.subspec 'Foundation' do |ai_foundation|
      ai_foundation.vendored_frameworks = 'AIBudsSDK/AI/Foundation/AIBudsAIFoundation.xcframework'
      ai_foundation.dependency 'AIBudsSDK/Core'
    end

    # AI Core - Core AI functionality with database support
    ai.subspec 'Core' do |ai_core|
      ai_core.vendored_frameworks = 'AIBudsSDK/AI/Core/AIBudsAI.xcframework'
      ai_core.dependency 'AIBudsSDK/Core'
      ai_core.dependency 'AIBudsSDK/AI/Foundation'
      ai_core.dependency 'WCDB.swift', '2.1.16'
    end
    
    # StarBurst - Starburst AI integration
    ai.subspec 'StarBurst' do |starburst|
      starburst.vendored_frameworks = 'AIBudsSDK/AI/StarBurst/AIBudsStarBurst.xcframework'
      starburst.dependency 'AIBudsSDK/Audio'
      starburst.dependency 'AIBudsSDK/ThirdParty/Lame'
      starburst.dependency 'AIBudsSDK/ThirdParty/StarburstSdk'
      starburst.dependency 'AIBudsSDK/AI/Core'
      starburst.dependency 'libopus', '1.1'
      starburst.dependency 'libogg', '1.3.5'
    end

    # MltCloud - Magic Cloud AI integration
    ai.subspec 'MltCloud' do |mltcloud|
      mltcloud.vendored_frameworks = 'AIBudsSDK/AI/MltCloud/AIBudsMagicHelper.xcframework'
      mltcloud.dependency 'AIBudsSDK/Audio'
      mltcloud.dependency 'AIBudsSDK/ThirdParty/Lame'
      mltcloud.dependency 'AIBudsSDK/ThirdParty/MagicHelper'
      mltcloud.dependency 'AIBudsSDK/AI/Core'
      mltcloud.dependency 'libopus', '1.1'
      mltcloud.dependency 'libogg', '1.3.5'
    end

    # Dashboard - AI management dashboard
    ai.subspec 'Dashboard' do |ai_dashboard|
      ai_dashboard.vendored_frameworks = 'AIBudsSDK/AI/Dashboard/AIBudsAIDashboard.xcframework'
      ai_dashboard.resource = 'AIBudsSDK/AI/Dashboard/AIBudsAIDashboard.bundle'
      ai_dashboard.dependency 'AIBudsSDK/AI/Core'
      ai_dashboard.dependency 'WCDB.swift', '2.1.16'
      ai_dashboard.dependency 'AIBudsSDK/ThirdParty/GCDWebServer'
      ai_dashboard.dependency 'YYWebImage'
      ai_dashboard.dependency 'iOSLogBrowserSDK'
    end
  end

  # VoiceAssistant module - Voice assistant functionality
  s.subspec 'VoiceAssistant' do |voice_assistant|
    voice_assistant.vendored_frameworks = 'AIBudsSDK/VoiceAssistant/AIBudsVoiceAssistant.xcframework'
    voice_assistant.dependency 'AIBudsSDK/Core'
    voice_assistant.dependency 'AIBudsSDK/ThirdParty/MZEncryptSDK'
  end

  # CrashReporter module
  s.subspec 'CrashReporter' do |crash_reporter|
    crash_reporter.vendored_frameworks = 'AIBudsSDK/CrashReporter/AIBudsCrashReporter.xcframework'
  end

  # LiveStream module
  s.subspec 'LiveStream' do |live_stream|
    live_stream.vendored_frameworks = 'AIBudsSDK/LiveStream/AIBudsLiveStream.xcframework'
    live_stream.resource = 'AIBudsSDK/LiveStream/AIBudsLiveStream.bundle'
    live_stream.dependency 'AIBudsSDK/Log'
    live_stream.dependency 'AIBudsSDK/ThirdParty/ffmpeg'
    live_stream.frameworks = 'Foundation', 'CoreAudio', 'CoreMedia', 'AVFoundation', 'UIKit', 'QuartzCore', 'Metal', 'CoreVideo', 'CoreGraphics', 'CoreMotion', 'Accelerate', 'VideoToolbox'
  end

  # AllInOne module - Includes all features for convenience
  s.subspec 'AllInOne' do |all_in_one|
    all_in_one.vendored_frameworks = 'AIBudsSDK/AllInOne/AIBudsAllInOne.xcframework'
    all_in_one.dependency 'AIBudsSDK/Log'
    all_in_one.dependency 'AIBudsSDK/ABMate'
    all_in_one.dependency 'AIBudsSDK/FitCloudProOTA'
    all_in_one.dependency 'AIBudsSDK/JieliOTA'
    all_in_one.dependency 'AIBudsSDK/AI'
    all_in_one.dependency 'AIBudsSDK/VoiceAssistant'
    all_in_one.dependency 'AIBudsSDK/CrashReporter'
    all_in_one.dependency 'AIBudsSDK/LiveStream'
    all_in_one.dependency 'AIBudsSDK/VideoStabilization'
  end

end

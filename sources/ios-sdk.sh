# The iOS 27.2 SDK, of Xcode 27.2 (27B52). The command line tools have only the macOS SDK, and
# Apple has Xcode behind a sign-in, with no address a script can download it from: it is taken out
# of an Xcode of that build that is installed (XCODE=PATH where that is not /Applications/Xcode.app).
# clang's own runtime for iOS is the part runtimes-ios of command-line-tools.
NAME=ios-sdk
VERSION=27.2
KIND=xcode
BUILD=27B52
TAKE=Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk
RULES=parts/ios-sdk.txt

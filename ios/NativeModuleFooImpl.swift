import Foundation

@objc
public class NativeModuleFooImpl: NSObject {
    private weak var bridge: NativeModuleFoo?

    @objc public init(bridge: NativeModuleFoo) {
      self.bridge=bridge
      super.init()
    }
  
    @objc public func foo(_ str: String) -> String {
      return str
    }
}

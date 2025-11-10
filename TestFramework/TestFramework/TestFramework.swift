//
//  TestFramework.swift
//  TestFramework
//
//  Created by Kai Lee on 11/10/25.
//

import Foundation

struct InternalStruct {
    init() {
        print("InternalStruct is initialized")
    }
}

package struct PackageStruct {
    package init() {
        print("PackageStruct is initialized")
    }
}

public struct PublicStruct {
    public init() {
        print("PublicStruct is initialized")
    }
}

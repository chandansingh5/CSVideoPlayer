//
//  CommonMethods.swift
//  DemoPlayer
//
//  Created by Chandan Singh on 10/11/16.
//  Copyright © 2016 Chandan Singh. All rights reserved.
//

import Foundation


class CommonMethods {
    
    class func separatedByString(_ separator: String, fulname: String) -> (String, String) {
        let components = fulname.components(separatedBy: separator)
        guard components.count >= 2 else {
            return ("", "")
        }
        return (components[0], components[1])
    }
}

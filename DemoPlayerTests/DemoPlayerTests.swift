//
//  DemoPlayerTests.swift
//  DemoPlayerTests
//
//  Created by Chandan Singh on 10/6/16.
//  Copyright © 2016 Chandan Singh. All rights reserved.
//

import XCTest
@testable import DemoPlayer

class DemoPlayerTests: XCTestCase {
    
    override func setUp() {
        super.setUp()
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    override func tearDown() {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        super.tearDown()
    }
    
    func testExample() {
        let (name, type) = CommonMethods.separatedByString(".", fulname: "trailer_720p.mov")
        XCTAssertEqual(name, "trailer_720p")
        XCTAssertEqual(type, "mov")
    }
    
    func testPerformanceExample() {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }
    
}

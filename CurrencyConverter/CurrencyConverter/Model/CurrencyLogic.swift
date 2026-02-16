//
//  CurrencyLogic.swift
//  CurrencyConverter
//
//  Created by Chester Davidson on 2/15/26.
//

import Foundation


struct CurrencyLogic {
    var britishPoundsSwitch = true
    var euroSwitch = true
    var pesoSwitch = true
    var yenSwitch = true
    
    mutating func setBritishPoundsSwitch(_ switchValue: Bool) {
        britishPoundsSwitch = switchValue
    }
    
    mutating func setEuroSwitch (_ switchValue: Bool) {
        euroSwitch = switchValue
    }

    mutating func setPesoSwitch (_ switchValue: Bool) {
        pesoSwitch = switchValue
    }
    mutating func setYenSwitch (_ switchValue: Bool) {
        yenSwitch = switchValue
    }

   
    func getBritishPounds(_ dollars: Double) -> Double {
        let rate = 0.79
        return dollars * rate
    }

    func getEuros(_ dollars: Double) -> Double {
        let rate = 0.85
        return dollars * rate
    }

    func getPesos(_ dollars: Double) -> Double {
        let rate = 17.9
        return dollars * rate
    }
    
    func getYen(_ dollars: Double) -> Double {
        let rate = 148.0
        return dollars * rate
    }
    
}

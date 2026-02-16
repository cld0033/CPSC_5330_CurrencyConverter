//
//  CurrencyConverterView.swift
//  CurrencyConverter
//
//  Created by Chester Davidson on 2/15/26.
//

import UIKit

class CurrencyConverterView: UIViewController {

    var currencyLogic: CurrencyLogic!
    
    var dollars: Double = 0
    var pounds: Double = 0
    var euros: Double = 0
    var pesos: Double = 0
    var yen: Double = 0
    
    var showPounds = false
    var showEuros  = false
    var showPesos  = false
    var showYen = false


    @IBOutlet weak var poundsStack: UIStackView!
    
    @IBOutlet weak var eurosStack: UIStackView!
    
    @IBOutlet weak var pesosStack: UIStackView!
    
    @IBOutlet weak var yenStack: UIStackView!
    
    @IBOutlet weak var dollarsLabel: UILabel!
    @IBOutlet weak var convertedPoundsLabel: UILabel!
    
    @IBOutlet weak var convertedEurosLabel: UILabel!
    
    @IBOutlet weak var convertedPesosLabel: UILabel!
    
    @IBOutlet weak var convertedYenLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        dollarsLabel.text = String(format: "$%.2f", dollars)
        
        if currencyLogic.britishPoundsSwitch {
            let pounds = currencyLogic.getBritishPounds(dollars)
            convertedPoundsLabel.text = String(format: "£%.2f", pounds)
            poundsStack.isHidden = false
        } else {
            poundsStack.isHidden = true
        }
        
        if currencyLogic.euroSwitch {
            let euros = currencyLogic.getEuros(dollars)
            convertedEurosLabel.text = String(format: "€%.2f", euros)
            eurosStack.isHidden = false
        } else {
            eurosStack.isHidden = true
        }
        
        if currencyLogic.pesoSwitch {
            let pesos = currencyLogic.getPesos(dollars)
            convertedPesosLabel.text = String(format: "$%.2f", pesos)
            pesosStack.isHidden = false
        } else {
            pesosStack.isHidden = true
        }
        
        if currencyLogic.yenSwitch {
            let yen = currencyLogic.getYen(dollars)
            convertedYenLabel.text = String(format: "¥%.2f", yen)
            yenStack.isHidden = false
        } else {
            yenStack.isHidden = true
        }

    }
    
    @IBAction func backPressed(_ sender: UIButton) {
        dismiss(animated: true)
    }
    


}

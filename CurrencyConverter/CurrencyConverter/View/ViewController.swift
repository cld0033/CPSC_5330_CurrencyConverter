//
//  ViewController.swift
//  CurrencyConverter
//
//  Created by Chester Davidson on 2/15/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var dollarAmountTextField: UITextField!
    
    
    var currencyLogic = CurrencyLogic()
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func britishPoundsSwitch(_ sender: UISwitch) {
        currencyLogic.setBritishPoundsSwitch(sender.isOn)
    }
    
    @IBAction func euroSwitch(_ sender: UISwitch) {
        currencyLogic.setEuroSwitch(sender.isOn)
    }
    
    @IBAction func pesoSwitch(_ sender: UISwitch) {
        currencyLogic.setPesoSwitch(sender.isOn)
    }
    
    @IBAction func yenSwitch(_ sender: UISwitch) {
    }
    @IBAction func convertCurrency(_ sender: UIButton) {
        
        self.performSegue(withIdentifier: "toConvertedCurrency", sender: self)
    }
    
    
    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {

        if segue.identifier == "toConvertedCurrency" {

            let destination = segue.destination as! CurrencyConverterView
            
            destination.currencyLogic = self.currencyLogic
            destination.dollars = Double(dollarAmountTextField.text ?? "") ?? 0.0
        }
    }
}


//
//  ViewController.swift
//  Counter
//
//  Created by Виктория Юношева on 17.03.2026.
//

import UIKit

public enum ActionCounter {
    case plusAction
    case minusAction
    case resetAction
    case guardMinusAction
}

final class ViewController: UIViewController {
    
    @IBOutlet weak var labelView: UILabel!
    @IBOutlet weak var textView: UITextView!
    @IBOutlet weak var plusButtonView: UIButton!
    @IBOutlet weak var minusButtonView: UIButton!
    @IBOutlet weak var restartButtonView: UIButton!
    
    private var counter = 0 {
        didSet {
            labelView.text = Const.counterTextLabel + " \(counter)"
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
    }
    
    private func setupUI() {
        labelView.text = Const.counterTextLabel + " \(counter)"
        textView.text = Const.counterTextView
        textView.isEditable = false
        textView.isScrollEnabled = true
        restartButtonView.setImage(UIImage(systemName: "arrow.counterclockwise"), for: .normal)
        plusButtonView.setImage(UIImage(systemName: "plus"), for: .normal)
        minusButtonView.setImage(UIImage(systemName: "minus"), for: .normal)
    }
    
    @IBAction func plusButtonAction(_ sender: UIButton) {
        counter += 1
        updateCounterHistory(action: .plusAction)
    }
    
    @IBAction func minusButtonAction(_ sender: UIButton) {
        guard counter > 0 else { return updateCounterHistory(action: .guardMinusAction) }
        counter -= 1
        updateCounterHistory(action: .minusAction)
    }
    
    @IBAction func restartButtonAction(_ sender: UIButton) {
        counter = 0
        updateCounterHistory(action: .resetAction)
    }
    
    private func updateCounterHistory(action: ActionCounter) {
        switch action {
            case .minusAction:
            textView.text += PrintFuncButton.minusButtonAction
            case .plusAction:
                textView.text += PrintFuncButton.plusButtonTitle
            case .resetAction:
                textView.text += PrintFuncButton.restartButtonAction
            case .guardMinusAction:
                textView.text += PrintFuncButton.minusButtonActionGuard
        }
    }
}
   
    
private extension ViewController {
    enum Const {
        static let counterTextLabel: String = "Значение счетчика:"
        static let counterTextView: String = "История изменений:"
        static let valueChanged: String = "Значение изменено"
    }
    enum PrintFuncButton {
        static let plusButtonTitle: String = "\n\(Date().normalDate) \(Const.valueChanged) на +1"
        static let minusButtonAction: String = "\n\(Date().normalDate) \(Const.valueChanged) на -1"
        static let minusButtonActionGuard: String = "\n\(Date().normalDate) Попытка уменьшить значение счётчика ниже 0"
        static let restartButtonAction: String = "\n\(Date().normalDate) Значение сброшено"
    }
}

private extension Date {
    var normalDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
        let normalDate = formatter.string(from: Date())
        return normalDate
    }
}



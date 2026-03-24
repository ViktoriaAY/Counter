//
//  ViewController.swift
//  Counter
//
//  Created by Виктория Юношева on 17.03.2026.
//

import UIKit

private enum ActionCounter {
    case plusAction
    case minusAction
    case resetAction
    case guardMinusAction
}

final class CounterViewController: UIViewController {
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var textComponent: UITextView!
    @IBOutlet weak var plusButtonComponent: UIButton!
    @IBOutlet weak var minusButtonComponent: UIButton!
    @IBOutlet weak var restartButtonComponent: UIButton!

    private var counter = 0 {
        didSet {
            label.text = Const.counterTextLabel + " \(counter)"
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        graphicalParametersComponents()
    }
    
    private func setupUI() {
        label.text = Const.counterTextLabel + " \(counter)"
        textComponent.text = Const.counterTextView
        textComponent.isEditable = false
        textComponent.isScrollEnabled = true
    }
    
    private func graphicalParametersComponents () {
        restartButtonComponent.setImage(UIImage(systemName: Const.arrowIcon), for: .normal)
        plusButtonComponent.setImage(UIImage(systemName: Const.plusIcon), for: .normal)
        minusButtonComponent.setImage(UIImage(systemName: Const.minusIcon), for: .normal)
    }
    
    @IBAction private func plusButtonAction(_ sender: UIButton) {
        counter += 1
        updateCounterHistory(action: .plusAction)
    }

    
    @IBAction private func minusButtonAction(_ sender: UIButton) {
        guard counter > 0 else { return updateCounterHistory(action: .guardMinusAction) }
        counter -= 1
        updateCounterHistory(action: .minusAction)
    }
    
    @IBAction private func restartButtonAction(_ sender: UIButton) {
        counter = 0
        updateCounterHistory(action: .resetAction)
    }
    
    private func updateCounterHistory(action: ActionCounter) {
        switch action {
            case .minusAction:
            textComponent.text += PrintFuncButton.minusButtonAction
            case .plusAction:
            textComponent.text += PrintFuncButton.plusButtonTitle
            case .resetAction:
            textComponent.text += PrintFuncButton.restartButtonAction
            case .guardMinusAction:
                textComponent.text += PrintFuncButton.minusButtonActionGuard
        }
    }
}
   
    
private extension CounterViewController {
    enum Const {
        static let counterTextLabel: String = "Значение счетчика:"
        static let counterTextView: String = "История изменений:"
        static let valueChanged: String = "Значение изменено"
        static let plusIcon: String = "plus"
        static let arrowIcon: String = "arrow.counterclockwise"
        static let minusIcon: String = "minus"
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



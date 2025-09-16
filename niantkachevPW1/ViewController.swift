//
//  ViewController.swift
//  niantkachevPW1
//
//  Created by Николай Ткачев on 17/09/2025.
//

import UIKit

class ViewController: UIViewController {
    
    // MARK: Outlets
    
    @IBOutlet weak var view1: UIView!
    @IBOutlet weak var view2: UIView!
    @IBOutlet weak var view3: UIView!
    @IBOutlet weak var view4: UIView!
    @IBOutlet weak var view5: UIView!
    @IBOutlet weak var changeButton: UIButton!
    
    // MARK: Constants
    
    private let animationDuration: TimeInterval = 0.8
    private let maxCornerRadius: CGFloat = 25.0
    private let minCornerRadius: CGFloat = 0.0
    
    // MARK: Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupInitialAppearance()
    }
    
    // MARK: Actions
    
    @IBAction func buttonWasPressed(_ sender: UIButton) {
        animateViewsChange()
    }
    
    // MARK: Private Methods
    
    private func setupInitialAppearance() {
        let views = [view1, view2, view3, view4, view5]
        for view in views {
            view?.backgroundColor = UIColor.randomHexColor()
            view?.layer.cornerRadius = CGFloat.random(in: minCornerRadius...maxCornerRadius)
        }
    }
    
    private func generateUniqueColors(count: Int) -> [UIColor] {
        var colorSet = Set<UIColor>()
        
        while colorSet.count < count {
            colorSet.insert(UIColor.randomHexColor())
        }
        
        return Array(colorSet)
    }
    
    private func animateViewsChange() {
        changeButton.isEnabled = false
        
        let views = [view1, view2, view3, view4, view5].compactMap { $0 }
        let uniqueColors = generateUniqueColors(count: views.count)
        
        UIView.animate(
            withDuration: animationDuration,
            animations: {
                for (index, view) in views.enumerated() {
                    view.backgroundColor = uniqueColors[index]
                    view.layer.cornerRadius = CGFloat.random(in: self.minCornerRadius...self.maxCornerRadius)
                }
            },
            completion: { [weak self] _ in
                self?.changeButton.isEnabled = true
            }
        )
    }
}

// MARK: Extensions

extension UIColor {
    static func randomHexColor() -> UIColor {
        let red = CGFloat.random(in: 0...1)
        let green = CGFloat.random(in: 0...1)
        let blue = CGFloat.random(in: 0...1)
        return UIColor(red: red, green: green, blue: blue, alpha: 1.0)
    }
}

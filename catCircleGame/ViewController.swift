

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var circleButton: UIButton!
    
    let circleHeight : Double = 80
    let circleWidth : Double = 80
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let xCircle = Double.random(in: 0...Double(self.view.frame.width) - self.circleHeight)
        let yCircle = Double.random(in: 0...Double(self.view.frame.height) - self.circleWidth)
        
        createCircle(x: xCircle, y: yCircle, height: self.circleHeight, width: self.circleWidth)
        
        self.addChengesTestFunc()
    }

    @IBAction func circleButtonPressed(_ sender: UIButton) {
        let xCircle = Double.random(in: 0...Double(self.view.frame.width) - self.circleHeight)
        let yCircle = Double.random(in: 0...Double(self.view.frame.height) - self.circleWidth)
        
        self.createCircle(x: xCircle, y: yCircle, height: self.circleHeight, width: self.circleWidth)
    }
    
    func createCircle(x : Double, y : Double, height : Double, width : Double ) {
        self.circleButton.frame = CGRect(x: x, y: y, width: width, height: height)
        self.circleButton.layer.cornerRadius = self.circleButton.frame.height / 2
        
        let randomColor = CGColor(
            red: CGFloat.random(in: 0...1),
            green: CGFloat.random(in: 0...1),
            blue: CGFloat.random(in: 0...1),
            alpha: 1.0 )
           
        self.circleButton.layer.backgroundColor = randomColor
    }
    
    func addChengesTestFunc() {
        print("Changes added")
    }
    
}


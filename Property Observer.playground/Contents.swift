
import Foundation


"""
請你用 Swift 寫出一個 Rectangle 結構，具備以下特性：
    1.    有兩個儲存屬性 width 和 height（單位為公分）。
    2.    有一個計算屬性 area，能自動計算並回傳長方形的面積（單位為平方公分）。
    3.    當你設定 area 時，它會根據新的面積自動調整 height，並保留原本的 width 不變。

"""

struct Rectangle {
    var width: Int
    var height: Int
    var area : Int {
        get {
            width * height
        }
        set {
            height = newValue / width
        }
    }
}

print(Rectangle(width: 10, height: 10))
var area = Rectangle(width: 10, height: 10)
print(area.area)   // 100
print(area.height) // 10



struct Temperature {
    var celsius: Double
    var fahrenheit: Double {
        get {
            // 回傳的數值
            celsius * 9.0 / 5.0 + 32.0
        }
        
        set {
            // 調整成當取celsius時，回傳新的數值
            celsius = ( newValue - 32 ) / 5.0 * 9.0
        }
    }
}


var temp = Temperature(celsius: 0)
print(temp.fahrenheit) // 32.0

temp.fahrenheit = 212
print(temp.celsius)    // 100.0


// BMI 計算
struct Person {
    var height: Double
    var weight: Double
    var bmi: Double {
        get { weight / ( height * height ) }
        set {
            weight = newValue * height * height
            // 或者用 pow(height, 2)
            // weight = newValue * pow(height, 2)
        }
    }
}

var p = Person(height: 1.75, weight: 70)
print(p.bmi) // 22.86 左右

p.bmi = 25.0
print(p.weight) // 76.56 左右（因為 25 × 1.75²）



/*
 BankAccount
 請你建立一個 BankAccount 結構，具備以下功能：

🔧 屬性：
     • balance: Double → 帳戶總餘額
     • hold: Double → 被凍結、暫時不能用的金額
     • availableBalance: Double → 可用餘額（balance - hold） 是一個 get / set 計算屬性
 */

//struct BankAccount {
//    var balance: Double
//    var hold: Double
//    var availableBalance: Double {
//        get { balance - hold }
//        set { balance = newValue + hold }
//    }
//}

// 試著加入 didSet
struct BankAccount {
    var balance: Double
    var hold: Double {
        didSet
        {
            if hold > balance { print("⚠️ hold 不能超過 balance，已自動調整為 balance。") }
            hold = balance
        }
    }
}

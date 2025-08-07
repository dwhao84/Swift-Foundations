import Foundation

//@propertyWrapper
//struct Validation {
//    private var text: String
//    
//    var wrappedValue: String {
//        get {
//            text.isEmpty ? " " : text
//        }
//        
//        set {
//            text = newValue
//        }
//    }
//    // 初始化
//    init(wrappedValue: String) {
//        text = wrappedValue.isEmpty ? "" : wrappedValue
//    }
//}
//
//struct User {
//    @Validation var name: String
//}

//var user = User(name: "David")
//print(user.name)
//
//user.name = "Jane"
//print(user.name)


@propertyWrapper
struct Clamped {
    private var value: Int
    private let range: ClosedRange<Int>

    var wrappedValue: Int {
        get { value }
        set { value = min(max(newValue, range.lowerBound), range.upperBound) }
    }

    init(wrappedValue: Int, _ range: ClosedRange<Int>) {
        self.range = range
        self.value = min(max(wrappedValue, range.lowerBound), range.upperBound)
    }
}

struct VolumeControl {
    @Clamped(0...100) var volume: Int = 50
}

var vc = VolumeControl()
vc.volume = 120
print(vc.volume) // 會印出 100

vc.volume = -20
print(vc.volume) // 會印出 0



@propertyWrapper
struct NonEmpty {
    private var value: String
    private var defaultValue: String
    
    var wrappedValue: String {
        get { value }
        set {
            if newValue.isEmpty { print("⚠️ 不可設定為空字串，已自動套用預設值。")
                value = defaultValue
            } else {
                value = defaultValue
            }
        }
    }
    
    init(value: String, defaultValue: String) {
        self.value = value
        self.defaultValue = defaultValue
    }
}

struct User {
    @NonEmpty(value: <#String#>, defaultValue: "John Doe") var name: String
}

var user = User()
print(user.name) // 👉 "John Doe"

user.name = ""
print(user.name) // 👉 "John Doe"，並印出警告訊息

user.name = "Alice"
print(user.name) // 👉 "Alice"

/*
 Property Wrapper 的用途是什麼？
 Property Wrapper 對屬性的唯一要求是什麼？
 透過 Property Wrapper 產生的底線和＄版本屬性是什麼？
 */

/*
1. Property Wrapper 的用途是什麼？
   👉 用來封裝屬性讀寫邏輯，使程式碼更簡潔、模組化，可避免重複程式碼。

2. Property Wrapper 對屬性的唯一要求是什麼？
   👉 被套用的屬性必須是 `var`（可變），不能是 `let`。

3. 透過 Property Wrapper 產生的底線和＄版本屬性是什麼？
   👉 _propertyName：代表 wrapper 實體本身。
      $propertyName：代表 wrapper 中定義的 projectedValue，提供額外功能（如雙向綁定）。
 */

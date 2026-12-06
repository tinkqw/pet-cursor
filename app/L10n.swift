// 界面语言跟随系统：系统语言是中文就显示中文，其他语言一律显示英文。
// 语言取 Bundle 匹配后的结果，不直接读系统语言列表：这样 App 自己的文字和系统弹窗上的按钮（好 / 取消 / 打开）是同一种语言。
// 自检时加启动参数 -AppleLanguages "(en)" 可以临时切到英文。
import Foundation

enum L10n {
    static let chinese = (Bundle.main.preferredLocalizations.first ?? "en").hasPrefix("zh")
}

/// 中英文写在同一处，改一句时另一种语言就在旁边
func L(_ zh: String, _ en: String) -> String { L10n.chinese ? zh : en }

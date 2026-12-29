# Radinus — 核心消息（Fluent），简体中文。
#
# 占位符（{ $… }）和分支名称（[…]）不可翻译。
# “Date”“Libelle”“Montant”是导入菜单中固定的字段名，保持原样。

language-name = 简体中文

nomenclature-unspecified = 未指定
nomenclature-delete-confirm = 有些交易（银行流水）使用了“{ $label }”这一属性。确定要清空这些交易的该属性吗？
nomenclature-delete-plain = 确定要删除“{ $label }”吗？
nomenclature-delete-form-open = “{ $label }”的编辑窗口已打开。请先关闭再删除。
nomenclature-duplicate = 已存在同名的{ $element }：“{ $label }”。

ui-loading = 正在加载…
ui-editing = 正在编辑。
ui-viewing = 正在查看。
ui-modified-suffix = — 已修改
ui-label-required = 必须填写名称。
ui-discard-question = 放弃所做的修改吗？
ui-yes = 是
ui-no = 否
ui-select-record = 请选择一条记录
ui-key-multiselect = CTRL
ui-multiselect-help = 提示：在表格中按住 [{ $modifier }] 并单击鼠标，可选择多项
ui-no-match = 没有名称符合筛选条件。
ui-filter-placeholder = 筛选名称…
ui-column-label = 名称
ui-field-label = 名称
ui-field-budget-line = 预算科目
ui-identifier = 编号
ui-deletion-abandoned = 已取消删除：未做任何更改。
ui-unknown-nomenclature = 未知的分类项目：
ui-title-filter = 筛选
ui-title-create = 新建
ui-title-update = 编辑所选项
ui-title-delete = 删除所选项
ui-title-read = 查看所选项
ui-title-close = 关闭
ui-title-save = 保存
ui-title-add = 添加
ui-title-modify = 编辑
ui-load-failed = 无法加载：
ui-save-failed = 无法保存：
ui-read-failed = 无法读取：
ui-delete-failed = 无法删除：
ui-open-failed = 无法打开：
ui-close-failed = 无法关闭：

nomenclature-identifier = { $kind ->
    [category] 类别编号
    [assignment] 归属编号
    [payment-mode] 支付方式编号
    [payee] 收付款方编号
    [project] 项目编号
    [budget-line] 预算科目编号
   *[bank] 银行编号
}
nomenclature-none = { $kind ->
    [category] 没有类别。
    [assignment] 没有归属。
    [payment-mode] 没有支付方式。
    [payee] 没有收付款方。
    [project] 没有项目。
    [budget-line] 没有预算科目。
   *[bank] 没有银行。
}
nomenclature-nothing-to-show = { $kind ->
    [category] 没有可显示的类别。
    [assignment] 没有可显示的归属。
    [payment-mode] 没有可显示的支付方式。
    [payee] 没有可显示的收付款方。
    [project] 没有可显示的项目。
    [budget-line] 没有可显示的预算科目。
   *[bank] 没有可显示的银行。
}
nomenclature-gone = { $kind ->
    [category] 该类别已不存在。
    [assignment] 该归属已不存在。
    [payment-mode] 该支付方式已不存在。
    [payee] 该收付款方已不存在。
    [project] 该项目已不存在。
    [budget-line] 该预算科目已不存在。
   *[bank] 该银行已不存在。
}
nomenclature-fresh = { $kind ->
    [category] 新类别。
    [assignment] 新归属。
    [payment-mode] 新支付方式。
    [payee] 新收付款方。
    [project] 新项目。
    [budget-line] 新预算科目。
   *[bank] 新银行。
}
nomenclature-created = { $kind ->
    [category] 已添加类别。
    [assignment] 已添加归属。
    [payment-mode] 已添加支付方式。
    [payee] 已添加收付款方。
    [project] 已添加项目。
    [budget-line] 已添加预算科目。
   *[bank] 已添加银行。
}
nomenclature-updated = { $kind ->
    [category] 已修改类别。
    [assignment] 已修改归属。
    [payment-mode] 已修改支付方式。
    [payee] 已修改收付款方。
    [project] 已修改项目。
    [budget-line] 已修改预算科目。
   *[bank] 已修改银行。
}
nomenclature-deleted = { $kind ->
    [category] 已删除 { $count } 个类别。
    [assignment] 已删除 { $count } 个归属。
    [payment-mode] 已删除 { $count } 种支付方式。
    [payee] 已删除 { $count } 个收付款方。
    [project] 已删除 { $count } 个项目。
    [budget-line] 已删除 { $count } 个预算科目。
   *[bank] 已删除 { $count } 家银行。
}
nomenclature-duplicate-name = { $kind ->
    [category] 已存在同名类别：“{ $label }”。
    [assignment] 已存在同名归属：“{ $label }”。
    [payment-mode] 已存在同名支付方式：“{ $label }”。
    [payee] 已存在同名收付款方：“{ $label }”。
    [project] 已存在同名项目：“{ $label }”。
    [budget-line] 已存在同名预算科目：“{ $label }”。
   *[bank] 已存在同名银行：“{ $label }”。
}

window-list-title = { $kind ->
    [category] 类别
    [assignment] 归属
    [payment-mode] 支付方式
    [payee] 收付款方和商家
    [project] 项目
    [budget-line] 预算科目
   *[bank] 银行
}
window-form-title = { $kind ->
    [category] 类别
    [assignment] 归属
    [payment-mode] 支付方式
    [payee] 收付款方
    [project] 项目
    [budget-line] 预算科目
   *[bank] 银行
}

menu-file = 文件
menu-file-import-statements = 导入银行对账单（OFX、CSV、QIF）
menu-file-import-excel = 导入 Excel 文件
menu-file-import-structured = 导入 JSON / XML 文件
menu-file-backup = 备份
menu-file-restore = 恢复
menu-file-repair = 修复并优化数据库
menu-file-log = 显示日志
menu-tools-password = 用密码保护数据库
menu-file-disconnect = 断开当前数据库
menu-file-quit = 退出
menu-accounts = 账户
menu-accounts-manage = 管理银行账户
menu-accounts-balances = 查看账户余额
menu-accounts-operations = 管理账户交易
menu-accounts-quick-classify = 交易快速分类
menu-accounts-duplicates = 重复交易查找助手
menu-accounts-recurring = 管理定期交易
menu-accounts-transfer = 在两个账户之间转账
menu-accounts-checkbooks = 管理支票簿
menu-statistics = 统计
menu-statistics-balance-chart = 余额走势图
menu-statistics-balance-analysis = 余额走势分析
menu-statistics-by-category = 按类别统计
menu-statistics-by-assignment = 按归属统计
menu-statistics-by-budget-line = 按预算科目统计
menu-statistics-by-payment-mode = 按支付方式统计
menu-statistics-by-payee = 按收付款方和商家统计
menu-statistics-by-project = 按项目统计
menu-statistics-by-verification = 按核实状态统计
menu-statistics-dashboard = 交易仪表盘
menu-statistics-crossed-balance = 交叉汇总表
menu-budget = 预算
menu-budget-entry = 编制预算
menu-budget-control = 预算执行情况
menu-nomenclatures = 分类管理
menu-nomenclature = { $kind ->
    [category] 类别
    [assignment] 归属
    [payment-mode] 支付方式
    [payee] 收付款方和商家
    [project] 项目
    [budget-line] 预算科目
   *[bank] 银行
}
menu-nomenclatures-templates = 交易模板
menu-tools = 工具
menu-settings = 设置
menu-settings-about-author = 关于作者
menu-settings-about-radinus = 关于 Radinus
menu-settings-licence = 许可证
menu-misc = 其他
menu-misc-calculator = 计算器
menu-misc-website = 访问 Radinus 网站
menu-misc-updates = 检查更新
menu-misc-database-folder = 打开数据库文件夹

database-folder-warning-title = 打开数据库文件夹
database-folder-warning =
    此文件夹存放着您的全部数据。重命名、移动或删除其中的文件，可能导致账户数据丢失或损坏，或使 Radinus 无法运行。
    确定要打开它吗？

menu-misc-application-folder = 打开程序文件夹
menu-misc-attachments-folder = 打开附件文件夹
menu-settings-attachments = 管理附件

window-attachments-manager-title = 管理附件

attachments-column-document = 文档
attachments-column-size = 大小
attachments-column-added = 添加日期
attachments-column-state = 状态
attachments-state-intact = 完好
attachments-state-altered = 之后有改动
attachments-state-missing = 文件缺失
attachments-state-unknown = 无法检查
attachments-state-orphan = 无归属
attachments-no-operation = 无关联交易
attachments-orphan-remove-question = 此文件未关联任何交易。要将它移到回收站吗？
attachments-manager-help = 双击某一行可打开文档。
attachments-show-operation = 显示交易
attachments-reveal = 在文件管理器中显示
attachments-manager-summary = 共 { $count } 个附件，总大小 { $size }。
attachments-disk-name = 磁盘上的文件名：{ $name }
attachments-folder-warning-title = 打开附件文件夹
attachments-folder-warning =
    此文件夹存放着您附加到交易的文件。Radinus 以自己选定的名称保存它们：重命名、移动或删除文件并不会解除关联，交易仍会显示该附件，但将无法打开。
    确定要打开它吗？

window-accounts-title = 银行账户
window-accounts-select-title = 账户
window-balances-title = 您的账户余额
window-account-title = 账户

accounts-none = 没有账户。
accounts-nothing-to-show = 没有可显示的账户。
accounts-gone = 该账户已不存在。
accounts-fresh = 新账户。
accounts-created = 已添加账户。
accounts-updated = 已修改账户。
accounts-deleted = 已删除 { $count } 个账户。
accounts-duplicate-name = 已存在同名账户：“{ $label }”。
accounts-multiselect-help = 提示：在表格中按住 [{ $modifier }] 并单击鼠标，可选择多个账户
accounts-select-question = 要统计哪些银行账户？
accounts-column-label = 名称
accounts-column-bank = 银行
accounts-column-type = 账户类型
accounts-column-number = 账号
accounts-column-account = 账户
accounts-column-bank-balance = 银行余额
accounts-column-real-balance = 实际余额
accounts-column-final-balance = 最终余额
accounts-total = 合计
accounts-delete-plain = 确定要删除账户“{ $label }”吗？
accounts-delete-with-operations = 账户“{ $label }”包含 { $count } 笔交易，这些交易将一并删除。确定要删除吗？
accounts-delete-form-open = 账户“{ $label }”的编辑窗口已打开。请先关闭再删除。

account-group-bank = 账户与银行
account-group-holder = 户主
account-group-rib = 银行账户信息
account-group-activity = 使用期间
account-group-balances = 余额
account-field-label = 账户名称
account-field-bank = 银行
account-field-type = 账户类型
account-field-branch-address = 分行地址
account-field-holder-name = 姓名
account-field-holder-address = 地址
account-field-rib-bank = 银行代码
account-field-rib-branch = 分行代码
account-field-rib-number = 账号
account-field-rib-key = 校验码
account-field-bic = BIC（银行识别代码）
account-field-iban = IBAN（国际银行账号）
account-field-opening-date = 开户日期
account-field-closing-date = 销户日期
account-field-closed = 已销户
account-field-opening-pointed = 期初已对账余额
account-field-opening-committed = 期初待入账余额
account-field-opening-planned = 期初计划余额
account-label-required = 必须填写账户名称。
account-iban-invalid = 此 IBAN 无效：请检查其校验码。
account-control-line = 期初已对账余额（{ $opening }）+ 交易合计（{ $operations }）= 当前银行余额：{ $balance }。

amount-not-readable = “{ $field }”中的金额无效。

ui-thousands-separator = ,
ui-decimal-separator = .

window-operations-title = 账户交易：{ $account }

operations-none = 此期间没有交易。
operations-bad-period = 期间的起止日期无效。
operations-from = 从
operations-to = 至
operations-delete-confirm = 确定要删除这 { $count } 行吗？所选交易的子交易也会一并删除。
operations-deleted = 已删除 { $count } 笔交易。
operations-selection-total = 所选交易合计：{ $amount }
operations-column-date = 日期
operations-column-clearing-date = 对账日期
operations-column-status = 交易状态

operation-status-pointed = 已对账
operation-status-committed = 待入账
operation-status-planned = 计划中

operations-column-verification = 核实

operation-verification-to-verify = 待核实
operation-verification-verified = 已核实
operation-verification-doubtful = 存疑
operation-verification-disputed = 有争议

operations-column-label = 摘要
operations-column-reference = 付款参考号
operations-column-category = 类别
operations-column-assignment = 归属
operations-column-payment-mode = 方式
operations-column-payee = 收付款方
operations-column-project = 项目
operations-column-month = 月份
operations-column-debit = 支出
operations-column-credit = 收入
operations-column-balance = 余额
operations-column-comments = 备注
operations-column-attachments = 附件
operations-column-check = 支票号
operations-foot-debit = 支出：
operations-foot-credit = 收入：
operations-foot-total = 合计：
operations-foot-bank = 银行：
operations-foot-real = 实际：
operations-foot-final = 最终：
operations-menu-export = 导出
operations-menu-print = 打印
operations-menu-filter = 筛选
operations-menu-period = 期间
operations-menu-misc = 更多
operations-title-point = 将所选项标为已对账
operations-title-sub = 添加子交易
operations-title-duplicate = 复制所选项
operations-not-yet = 此窗口尚未实现：将在后续版本中提供。

accounts-choose-question = 要处理哪个账户？

ui-title-select = 选定所选项

month-january = 1月
month-february = 2月
month-march = 3月
month-april = 4月
month-may = 5月
month-june = 6月
month-july = 7月
month-august = 8月
month-september = 9月
month-october = 10月
month-november = 11月
month-december = 12月

operations-period-year = 今年

period-all = 全部
period-last-year = 去年
period-this-year = 今年
period-whole-year = 全年
period-last-month = 上月
period-this-month = 本月
period-last-week = 上周
period-this-week = 本周
period-yesterday = 昨天
period-today = 今天

filter-all = 所有交易
filter-pointed = 仅已对账的交易
filter-committed = 仅待入账的交易
filter-planned = 仅计划中的交易
filter-by-status = 按状态筛选
filter-by-verification = 按核实状态筛选
filter-show-all = 全部显示

window-operation-title = 账户交易：{ $account }

operation-menu-identification = 标识
operation-menu-options = 选项
operation-fitid-edit = 编辑 FITID…
operation-fitid-delete = 删除 FITID
operation-fitid-question = 此交易的 FITID：
operation-fitid-delete-question = 删除此交易的 FITID 吗？
operation-fitid-written = 已保存 FITID。
operation-fitid-removed = 已删除 FITID。
operation-group-identification = 交易标识
operation-group-amount = 交易金额
operation-group-status = 交易状态
operation-group-classification = 用于统计的交易分类
operation-group-check = 关联的支票
operation-group-comment = 备注
operation-field-label = 摘要
operation-field-reference = 付款参考号
operation-field-date = 日期
operation-field-direction = 交易类型：
operation-field-amount = 金额
operation-field-status = 交易状态
operation-field-clearing-date = 对账日期
operation-field-verification = 核实
operation-field-category = 类别
operation-field-assignment = 归属
operation-field-payment-mode = 方式
operation-field-payee = 收付款方
operation-field-project = 项目
operation-field-check = 关联的支票
operation-direction-debit = 支出
operation-direction-credit = 收入
operation-check-info = 信息
operation-check-link = 关联
operation-check-unlink = 取消关联
operation-fresh = 新交易。
operation-created = 已添加交易。
operation-updated = 已修改交易。
operation-gone = 该交易已不存在。
operation-nothing-to-show = 没有可显示的交易。
operation-label-required = 必须填写交易摘要。
operation-date-required = 必须填写交易日期。
operation-clearing-date-invalid = 对账日期无效。
operation-clearing-date-required = 已对账的交易必须有对账日期。
operation-clearing-date-question =
    已对账的交易必须有对账日期。
    要用交易本身的日期 { $date } 保存吗？
operation-is-a-sub = 此行是子交易：请在它自己的窗口中修改。
operation-delete-form-open = “{ $label }”的编辑窗口已打开。请先关闭再删除。
operation-attachments = { $count ->
    [0] 没有附件
   *[other] { $count } 个附件
}
operation-title-comment = 交易备注
operation-title-sub = 新建子交易
operation-title-template = 交易模板
operation-title-attachment = 附件

window-sub-operation-title = 子交易

sub-operation-group-amount = 子交易金额
sub-operation-field-label = 名称
sub-operation-fresh = 新子交易。
sub-operation-created = 已添加子交易。
sub-operation-updated = 已修改子交易。
sub-operation-gone = 该子交易已不存在。
sub-operation-nothing-to-show = 没有可显示的子交易。
sub-operation-label-required = 必须填写子交易名称。
sub-operation-parent-gone = 要拆分的交易已不存在。
sub-operation-is-the-complement = 这是“余额项”：即尚待拆分的部分。重命名或更改其金额后，它将变成普通的子交易。
sub-operation-of = 拆分“{ $label }”（{ $amount }）

operations-pointed = { $count ->
    [0] 没有需要对账的交易：所选交易均已对账。
   *[other] 已将 { $count } 笔交易标为已对账。
}
operations-select-one = 请只选择一笔交易。

operation-copy = 待保存的副本：尚未创建任何交易。

operations-show-children = 显示所有子交易
operations-hide-children = 隐藏所有子交易
operations-view-by-group = 按排序方式分组显示
operations-view-group-on = 启用
operations-view-group-off = 停用
operations-view-group-fold-all = 全部折叠
operations-view-group-unfold-all = 全部展开
operations-view-group-unavailable = （分组视图中不可用）
operations-view-group-active = 分组视图：此模式下不显示子交易。
operations-view-group-pick-column = 单击可分组的列标题（日期、类别、收付款方等）即可分组。
operations-group-empty = （空）
operations-group-total = 合计
operations-recurring-from = 根据此交易创建定期交易

accounts-delete-second-question = 此删除操作不可撤销，账户的全部历史记录将一并删除。请输入“{ $word }”以确认。

window-statistics-title = { $kind ->
    [assignment] 按归属统计
    [budget-line] 按预算科目统计
    [payment-mode] 按支付方式统计
    [payee] 按收付款方统计
    [project] 按项目统计
    [verification] 按核实状态统计
   *[category] 按类别统计
}

statistics-axis-column = { $kind ->
    [assignment] 归属
    [budget-line] 预算科目
    [payment-mode] 支付方式
    [payee] 收付款方
    [project] 项目
    [verification] 核实
   *[category] 类别
}
statistics-unclassified = { $kind ->
    [assignment] 无归属
    [budget-line] 无预算科目
    [payment-mode] 无支付方式
    [payee] 无收付款方
    [project] 无项目
    [verification] 待核实
   *[category] 无类别
}
statistics-total = 合计
statistics-sum = 总和
statistics-cumulative = 累计
statistics-switch-pointed = 已对账的交易：{ $state }
statistics-switch-committed = 待入账的交易：{ $state }
statistics-switch-planned = 计划中的交易：{ $state }
statistics-switch-debits = 支出金额：{ $state }
statistics-switch-credits = 收入金额：{ $state }
statistics-switch-on = 开
statistics-switch-off = 关
statistics-no-account = 未选择账户：没有可统计的内容。
statistics-no-data = 所选账户在本年度没有交易。
statistics-detail-empty = 单击某个数字可查看其对应的交易。
statistics-detail-none = 此单元格没有对应的交易。
statistics-accounts = { $count } 个账户
statistics-year-next = 下一年
statistics-year-previous = 上一年
statistics-column-date = 日期
statistics-column-clearing-date = 对账日期
statistics-column-label = 摘要
statistics-column-amount = 金额
statistics-column-comments = 备注

accounts-stats-multiselect-help = 提示：在表格中按住 [{ $modifier }] 并单击鼠标，可选择多个账户

statistics-year-question = 要处理哪一年？Radinus 支持 { $first } 年至 { $last } 年。
statistics-year-choose = 选择年份

window-crossed-balance-title = 交叉汇总表

crossed-balance-window-name = 交叉汇总表
crossed-balance-column = 类别
crossed-balance-no-data = 所选账户在本月没有交易。
crossed-balance-month-question = 要处理哪个月？请输入 { $first } 到 { $last } 之间的数字。
crossed-balance-month-choose = 选择月份
crossed-balance-next = 下个月
crossed-balance-previous = 上个月

export-to-excel = 导出为 Excel (.xlsx)
export-to-word = 导出为 Word (.docx)
export-to-tsv = 导出为 TSV (.tsv)
export-to-ini = 导出为 INI (.ini)
export-to-toml = 导出为 TOML (.toml)
export-to-yaml = 导出为 YAML (.yaml)
export-to-ofx = 导出为 OFX (.ofx)
export-to-qif = 导出为 QIF (.qif)
export-to-ods = 导出为 LibreOffice Calc (.ods)
export-to-csv = 导出为 CSV (.csv)
export-to-xml = 导出为 XML (.xml)
export-menu = 导出
export-to = 导出为

copy-cell = 复制单元格
copy-rows = 复制所选行
copy-failed = 复制到剪贴板失败。

export-all-years-excel = 将所有年份导出为 Excel
export-all-years-ods = 将所有年份导出为 LibreOffice Calc
export-all-months-excel = 将所示年份的所有月份导出为 Excel
export-all-months-ods = 将所示年份的所有月份导出为 LibreOffice Calc
export-no-year = 任何年份都没有交易：没有可导出的内容。
export-years-done = 已将 { $years } 个年份导出到“{ $file }”。
export-to-json = 导出为 JSON (.json)
export-done = 已导出到“{ $file }”。
export-failed = 导出失败：{ $reason }
export-nothing = 没有可导出的内容。
export-context = { $window } — { $detail }

statistics-window-name = { $kind ->
    [assignment] 按归属统计
    [budget-line] 按预算科目统计
    [payment-mode] 按支付方式统计
    [payee] 按收付款方统计
    [project] 按项目统计
    [verification] 按核实状态统计
   *[category] 按类别统计
}
statistics-detail-name = 统计明细

window-dashboard-title = 仪表盘

dashboard-menu-period = 期间
dashboard-menu-misc = 其他
dashboard-from = 从：
dashboard-to = 至：
dashboard-switch-pointed = 包含已对账的交易
dashboard-switch-committed = 包含待入账的交易
dashboard-switch-planned = 包含计划中的交易
dashboard-spending = 支出
dashboard-earning = 收入
dashboard-debits = 支出交易合计
dashboard-credits = 收入交易合计
dashboard-balance = 收支差额
dashboard-unclassified = 无预算科目
dashboard-nothing = 此期间没有交易。
dashboard-no-account = 未选择账户：仪表盘没有可显示的内容。
dashboard-enlarge = 放大显示

window-curve-title = 余额走势

curve-heading = 每日余额走势
curve-menu-period = 期间
curve-total = 合计
curve-from = 从：
curve-to = 至：
curve-axis-balance = 余额
curve-nothing = 未选择账户：没有可绘制的曲线。
curve-empty = 此期间没有交易。

window-analysis-title = 余额走势分析

analysis-heading = 余额走势分析
analysis-hint = 按住鼠标左键在图表上拖动，即可查看该时段的交易。
analysis-zone = 区段：
analysis-opening = 起始余额：
analysis-closing = 结束余额：
analysis-variation = 变动：
analysis-detail-name = 余额分析
analysis-detail-none = 此区段没有交易。

window-quick-classification-title = 交易快速分类：{ $account }
window-duplicates-title-1 = 重复交易查找助手：{ $account }（第 1/2 步）
window-duplicates-title-2 = 重复交易查找助手：{ $account }（第 2/2 步）

quick-dates-title = 列表的起止日期。
quick-from = 从
quick-to = 至
quick-menu-period = 期间
quick-change-title = 将所选交易的属性改为：
quick-check-category = 类别
quick-check-assignment = 归属
quick-check-payment-mode = 方式
quick-check-payee = 收付款方
quick-check-project = 项目
quick-check-status = 状态
quick-check-verification = 核实
quick-column-date = 日期
quick-column-label = 摘要
quick-column-amount = 金额
quick-column-category = 类别
quick-column-assignment = 归属
quick-column-payment-mode = 支付方式
quick-column-payee = 收付款方
quick-column-project = 项目
quick-column-status = 状态
quick-column-verification = 核实
quick-multiselect-help = 提示：在表格中按住 [{ $modifier }] 并单击鼠标，可选择多行
quick-none = 此期间没有交易。
quick-select-lines = 请至少选择一行，并至少勾选一项属性。
quick-applied = { $count ->
    [0] 没有更改：这些行已经是该分类。
   *[other] 已分类 { $count } 行。尚未保存。
}
quick-pending = { $count ->
    [0] 没有待保存的更改。
   *[other] { $count } 行已更改，尚未保存。
}
quick-save-question = 保存 { $count } 项待保存的更改吗？
quick-saved = { $count ->
    [0] 没有需要保存的内容。
   *[other] 已保存 { $count } 行。
}
quick-nothing-to-save = 没有待保存的更改。
quick-leave-question = 有些更改尚未保存。要如何处理？
quick-leave-save = 保存并离开
quick-leave-discard = 放弃并离开
quick-leave-stay = 留在此处
quick-title-apply = 应用到所选行（仅在内存中）
quick-title-save = 保存到磁盘

window-statement-import-title = 导入银行对账单：{ $account }
window-statement-form-title = 对账单条目入账（将交易添加到账户历史记录）

statement-menu-filter = 筛选
statement-filter-all = 所有行
statement-filter-pending = 待添加
statement-filter-known = 已添加
statement-column-id = 编号
statement-column-reconciled = 已添加
statement-column-fitid = FITID
statement-column-date = 日期
statement-column-label = 摘要
statement-column-reference = 付款参考号
statement-column-debit = 支出
statement-column-credit = 收入
statement-account = 账户
statement-file = 文件
statement-difference = 差额
statement-none = 尚未打开对账单：请单击黄色文件夹选择文件（OFX、CSV、QIF）。
statement-empty = 此对账单不含任何交易。
statement-no-match = 没有符合筛选条件的行。
statement-help = 提示：在表格中按住 [{ $modifier }] 并单击鼠标，可选择多行
statement-choose-account = 此文件包含多个账户。要导入哪一个？
statement-select-line = 请至少选择对账单中的一行。
statement-title-open = 打开对账单文件（OFX、QIF、CSV）
statement-title-info = 当前文件信息
statement-title-integrate = 将所选行添加到账户
statement-title-validate = 将此交易添加到账户
statement-duplicate = 重复提醒：此交易似乎已在您的账户中（其金融机构交易标识 FITID 已存在）
statement-no-fitid = 注意：文件中此行没有标识（FITID），因此无法检测是否重复。
statement-loaded = { $count ->
    [0] 此文件不含该账户的交易。
   *[other] 已读取 { $count } 行，其中 { $known } 行已在您的账户中。
}
statement-loaded-unidentified = { $alike ->
    [0] 已读取 { $count } 行；没有与账户中已有交易相似的行。
   *[other] 已读取 { $count } 行，其中 { $alike } 行与账户中已有的交易相似（日期、摘要和金额相同）。
}
statement-loaded-also-alike = 另有 { $alike } 行与已有的交易相似（日期、摘要和金额相同）。
statement-integrated = { $count ->
    [0] 未添加任何内容：这些行已在您的账户中。
   *[other] 已添加 { $count } 笔交易。
}
statement-mass-question =
    确定要一次性将多笔交易添加到账户吗？
    之后您需要为它们设置分类和属性，统计结果才会准确。
    OFX 文件：如发现重复，程序会询问您如何处理。
    其他类型的文件：请自行留意重复交易。
statement-duplicate-question =
    此交易：{ $date } { $label }：{ $amount }
    似乎已在您账户的历史记录中。
    确定要添加它吗？
statement-already-reconciled = 您已添加过此交易：它已在账户的历史记录中
statement-integration-report =
    导入完成。
    已添加的记录：{ $added }
    已跳过的记录：{ $ignored }
statement-integration-abandoned =
    导入已取消！
    已添加的记录：{ $added }
    已跳过的记录：{ $ignored }
statement-yes = 是
statement-no = 否
statement-cancel = 取消
statement-file-info =
    文件中的账户：{ $account }
    期间：{ $from } 至 { $to }
    银行提供的余额：{ $balance }
statement-qif-question = 文件中没有说明日期“{ $date }”是日/月还是月/日格式。它表示：
statement-qif-day-month = { $month } 月 { $day } 日（日/月）
statement-qif-month-day = { $month } 月 { $day } 日（月/日）
statement-qif-dates-mixed = 此文件使用了两种日期写法：“{ $first }”为日/月，“{ $second }”为月/日。为避免日期出错，未导入该文件。
statement-qif-amounts-mixed = 此文件使用了两种金额写法：“{ $first }”用句点，“{ $second }”用逗号。为避免金额出错，未导入该文件。
statement-qif-opening = 期初余额 { $amount }（{ $date }）：它不是交易，因此未导入。
statement-qif-opening-undated = 期初余额 { $amount }：它不是交易，因此未导入。
statement-qif-suspect = 第 { $rank } 行“{ $label }”（{ $amount }）看起来像是期初余额：添加前请核对。
statement-qif-rejected = 有 { $count } 行无法读取，未导入：{ $lines }。
statement-qif-reason-date = 日期
statement-qif-reason-amount = 金额
statement-qif-reason-differ = 金额矛盾
statement-qif-no-account = 该账户已不在文件中：请重新打开文件。
statement-balance-unknown = 文件中未提供
statement-group-identification = 交易标识
statement-group-amount = 交易金额
statement-group-classification = 用于统计的分类
statement-group-status = 交易状态
statement-field-date = 日期
statement-field-label = 摘要
statement-field-reference = 付款参考号
statement-field-type = 交易类型
statement-field-amount = 金额
statement-field-mode = 支付方式
statement-field-category = 类别
statement-field-assignment = 归属
statement-field-payee = 收付款方
statement-field-project = 项目
statement-field-status = 状态
statement-field-clearing = 对账日期

window-csv-statement-title = 从 CSV 文件导入数据

csv-preview-title = 文件原始内容：
csv-settings-title = 如何将文件拆分为字段：
csv-extraction-title = 按这些设置得到的结果（请检查数据是否合理）：
csv-column-line = 行号
csv-column-content = 内容
csv-header-lines = 要跳过的标题行数
csv-separator = 列分隔符：
csv-date-at = 日期字段位置
csv-label-at = 摘要字段位置
csv-debit-at = 支出金额位置
csv-credit-at = 收入金额位置
csv-test = 测试设置
csv-separator-semicolon = 分号   ;
csv-separator-comma = 逗号   ,
csv-separator-tab = 制表符
csv-separator-pipe = 竖线   |
csv-separator-space = 空格
csv-help = 先设置、再测试、后查看：只有日期和金额可读的行才会导入。
csv-none = 文件为空。
csv-not-tested = 单击“测试设置”查看拆分结果。
csv-extraction = { $count ->
    [0] 按这些设置得不到任何行：请检查标题行数和分隔符。
   *[other] 共拆分 { $count } 行：{ $valid } 行将导入，{ $dropped } 行因日期或金额不可读而略过。
}
csv-nothing-valid = 没有任何一行同时具有可读的日期和金额：没有可导入的内容。请检查标题行数、分隔符和字段位置。
csv-title-validate = 将有效行发送到导入窗口

window-chequebooks-title = 支票簿
window-chequebook-title = 支票簿设置
window-cheques-title = 支票簿内容：支票列表。
window-cheque-title = 支票
window-cheque-operations-title = 交易。

chequebooks-column-reference = 编号
chequebooks-column-date = 日期
chequebooks-column-account = 账户
chequebooks-column-account-number = 账号
chequebooks-column-comments = 备注
chequebooks-none = 尚未登记支票簿。
chequebooks-nothing-to-show = 没有符合条件的支票簿。
chequebooks-title-composition = 显示支票簿内容
chequebooks-delete-question = 发现有交易（银行流水）与此支票簿关联。确定要删除此支票簿吗？
chequebooks-deleted = 已删除 { $count } 本支票簿。
chequebooks-gone = 该支票簿已不存在。
chequebooks-created = 已保存支票簿及其全部支票。
chequebooks-updated = 已更新支票簿。

chequebook-refusal-duplicate = 已存在相同编号的支票簿
chequebook-refusal-reference-required = 必须填写编号
chequebook-refusal-number-too-big = 首张或末张支票号过大（最大值为 999 999 999）
chequebook-refusal-date = 请输入有效的领取日期
chequebook-refusal-numbers-required = 请填写首张和末张支票号
chequebook-refusal-order = 首张支票号必须小于末张支票号
chequebook-refusal-account = 必须选择此支票簿所属的银行账户
chequebook-refusal-too-many = 每本支票簿最多 1000 张支票，已达上限
chequebook-creation-question =
    将按以下信息创建支票簿：
    - 要生成的支票数量：{ $count }
    - 支票号从 { $first } 到 { $last }
    注意：创建后这些数据将无法更改！
chequebook-field-id = 支票簿编号
chequebook-field-reference = 参考编号
chequebook-field-received = 制作或领取日期
chequebook-field-first = 首张支票号
chequebook-field-last = 末张支票号
chequebook-field-quantity = 支票数量
chequebook-field-account = 关联银行账户：
chequebook-field-comments = 备注
chequebook-locked = 此支票簿的支票已生成：编号无法再更改。
chequebook-account-missing = 此支票簿关联的银行账户不存在或已被删除！

cheques-column-number = 支票号
cheques-column-date = 日期
cheques-column-place = 地点
cheques-column-payee = 收款人
cheques-column-amount = 金额
cheques-column-status = 状态
cheques-column-comments = 备注
cheques-column-operations = 关联交易
cheques-none = 此支票簿中没有支票。
cheques-nothing-to-show = 没有符合条件的支票。
cheques-help = 单击“状态”单元格可更改状态；放大镜显示关联交易，链环用于关联一笔交易。
cheques-title-linked = 显示已关联到此支票的交易
cheques-title-link = 将一笔交易关联到此支票
cheques-status-changed = 已更改支票状态。

cheque-field-id = 支票编号
cheque-field-number = 支票号
cheque-field-issued = 签发日期
cheque-field-place = 签发地点
cheque-field-payee = 收款人
cheque-field-amount = 金额
cheque-field-comments = 备注
cheque-field-status = 支票状态
cheque-gone = 该支票已不存在。
cheque-updated = 已更新支票。
cheque-operations-linked-title = 已关联到此支票的交易。
cheque-operations-choose-title = 选择要关联到支票的交易
cheque-operations-column-account = 账户
cheque-operations-column-label = 名称
cheque-operations-column-date = 日期
cheque-operations-column-clearing = 对账日期
cheque-operations-column-amount = 金额
cheque-operations-column-cheque = 关联支票
cheque-operations-none-linked = 此支票没有关联任何交易。
cheque-operations-none = 此账户没有交易。
cheque-operations-nothing-to-show = 没有符合条件的交易。
cheque-operations-help = 粗体显示的交易已关联支票。
cheque-operations-linked-help = 红色叉号会解除支票与交易的关联：不会删除任何内容。
cheque-operations-linked = 已将交易关联到支票。
cheque-operations-dissociated = 已解除支票与交易的关联。
cheque-operations-menu-filter = 筛选
cheque-title-associate = 将此交易关联到支票
cheque-title-dissociate = 解除支票与此交易的关联

chequebooks-select-question = 选择支票簿

cheques-select-question = 选择要关联到交易的支票

operation-check-save-first = 请先保存交易：支票只能关联到已存在的交易。
operation-check-none = 此交易没有关联支票。

window-operation-templates-title = 交易模板
window-operation-template-title = 交易模板

operation-templates-none = 尚未保存交易模板。
operation-templates-nothing-to-show = 没有符合条件的模板。
operation-templates-select-question = 选择要应用的模板
operation-templates-delete-question = 确定要删除所选模板吗？
operation-templates-deleted = 已删除 { $count } 个模板。
operation-template-gone = 该模板已不存在。
operation-template-fresh = 新模板。
operation-template-created = 已保存模板。
operation-template-updated = 已更新模板。
operation-template-label-required = 必须填写名称
operation-template-duplicate = 已存在同名模板
operation-template-field-id = 模板编号
operation-template-group-name = 应用模板后交易的默认名称
operation-template-field-label = 名称
operation-template-group-amount = 此模板预设的交易默认金额
operation-template-field-direction = 交易类型
operation-template-field-amount = 金额
operation-template-group-status = 此模板的交易默认状态
operation-template-field-status = 交易状态
operation-template-group-classification = 用于统计分类的模板信息
operation-template-field-category = 类别
operation-template-field-assignment = 归属
operation-template-field-mode = 方式
operation-template-field-payee = 收付款方
operation-template-field-project = 项目
operation-template-question = 要如何使用交易模板？
operation-template-apply = 应用模板
operation-template-save-as = 另存为模板
operation-template-applied = 已应用模板。请保存以生效。
operation-template-saved-as = 已将交易保存为模板。
operation-template-needs-label = 请先为交易命名，再将其保存为模板。

window-budget-entry-title = 编制预算：全年计划支出 (-) 与收入 (+)
window-budget-control-title = 预算执行情况

budget-column-line = 预算科目
budget-none = 尚未登记预算科目：预算按科目编制。
budget-planned = 计划
budget-actual = 实际
budget-sum = 总和
budget-cumulative = 累计
budget-total = 合计
budget-sign-warning = 支出必须以负数输入，计划收入以正数输入
budget-entry-help = 在单元格中输入金额，然后保存。
budget-saved = 已保存预算。
budget-nothing-changed = 没有需要保存的内容。
budget-discard-question = 放弃对预算的修改吗？
budget-menu-display = 显示
budget-display-money = 金额
budget-display-percent = 百分比
budget-control-help = 绿色：达到或优于计划。红色：未达计划。

window-transfer-title = 在两个账户之间转账

transfer-group-source = 从此转出账户扣除金额
transfer-group-target = 将金额存入此转入账户
transfer-group-description = 交易说明
transfer-group-nomenclature = 分类
transfer-group-amount = 转账金额
transfer-field-source = 转出账户
transfer-field-target = 转入账户
transfer-field-label = 摘要
transfer-field-reference = 付款参考号
transfer-field-date = 日期
transfer-field-status = 交易状态
transfer-field-clearing = 对账日期
transfer-field-category = 类别
transfer-field-mode = 支付方式
transfer-field-assignment = 归属
transfer-field-payee = 收付款方 / 商家
transfer-field-project = 项目
transfer-field-amount = 金额

ui-ok = 确定

transfer-help = 请选择两个账户：其余额将显示在此处。
transfer-title-validate = 执行转账
transfer-balances = { $account } — 银行：{ $bank } · 实际：{ $real } · 最终：{ $final }
transfer-done = 转账完成。{ $date } 从账户 { $source } 向账户 { $target } 转账 { $amount }。
transfer-refusal-accounts-required = 请选择转出账户和转入账户
transfer-refusal-same-account = 转出账户和转入账户不能相同：转账必须在两个不同的账户之间进行
transfer-refusal-account-gone = 两个账户中有一个已不存在
transfer-refusal-label-required = 必须填写摘要
transfer-refusal-date-required = 必须填写日期
transfer-refusal-amount = 转账金额必须大于零

window-excel-import-title = 导入 Excel 工作表 [ 第 1/3 步 ]：设定读取区域
window-excel-fields-title = 导入 Excel 工作表 [ 第 2/3 步 ]：字段对应
window-excel-association-title = 导入 Excel 工作表：数据对应
window-structured-import-title = 导入 JSON / XML 文件 [ 第 1/3 步 ]：读取文件
window-structured-fields-title = 导入 JSON / XML 文件 [ 第 2/3 步 ]：字段对应
window-structured-association-title = 导入 JSON / XML 文件：数据对应

excel-backup-question = Excel 工作表由人工编制：其中可能有格式正确但内容错误的日期，或格式正确但正负号错误的金额，任何检查都无法发现。导入会将这些行写入您的账户。要在开始前备份数据吗？

structured-backup-question = JSON 或 XML 文件来自其他程序：其日期和金额的写法可能与您预期的不同。导入会将这些行写入您的账户。要在开始前备份数据吗？
structured-group-file = 1 - 选择要导入的 JSON 或 XML 文件
structured-pick = 选择 JSON 或 XML 文件
structured-list = 要导入的列表：
structured-group-dates = 2 - 设定：文件中日期的写法
structured-date-format = 日期格式：
structured-group-amounts = 3 - 设定：文件中金额的写法
structured-amount-format = 金额格式：
structured-group-test = 4 - 测试预览：查看按您的设置得到的表格
structured-test = 测试第 2 步和第 3 步中的设置。
structured-test-note = 提示：列表中的每个元素成为一行，每个字段成为一列。请将下方的日期和金额与两个菜单中的示例进行比较。
structured-help = 选择文件、选取列表、指定格式，然后测试：查看得到的表格后才能进入第 2 步。
structured-no-file = 请先选择要导入的 JSON 或 XML 文件。
structured-test-first = 进入第 2 步之前，请先运行第 4 组的测试预览，检查得到的表格。
structured-no-list = 此文件不含可导入的列表。
structured-empty = 所选列表没有任何行。
structured-list-entry = { $path } — 元素数：{ $count }
structured-tested = 已读取列表：{ $rows } 行，{ $columns } 列；预览显示 { $shown } 行。请检查下方表格是否与您的文件一致。
structured-skipped = 以下内容是嵌套列表，因此未导入：{ $columns }。
structured-unreadable = 无法读取文件：{ $detail }
structured-not-json = 此文件不是可读取的 JSON：{ $detail }
structured-not-xml = 此文件不是可读取的 XML：{ $detail }
structured-not-utf8 = 此文件不是 { $detail } 编码。
structured-encoding = 不支持“{ $detail }”编码：仅能读取 UTF-8 和 ISO-8859-1。
structured-column-file = 文件表头
structured-column-item = 元素
structured-nothing-refused = 文件中的所有元素均已导入：没有被拒绝的内容。
structured-links-help = 请为文件的每一列指定它对应的 Radinus 字段。保留为 [IGNORE] 的列不会导入。
structured-refusal-required = Date、Libelle 和 Montant 字段必须对应到文件中的列
structured-refusal-column-twice = 不同的 Radinus 字段对应了文件中的同一列：一列只能对应一个字段
structured-refusal-field-twice = 同一个 Radinus 字段对应了文件中的两列：它只能对应一列
structured-column-data = 文件数据
structured-association-help = 请为文件中的每个值选择它在 Radinus 中应归入的项目。留空的行将保持未分类。
structured-association-none = 没有未知的值：文件中的所有内容在 Radinus 中均已存在。
structured-format-iso = { $example }（年-月-日）
structured-format-iso-time = { $example }（含时间）
structured-format-day-month-slash = { $example }（日/月/年）
structured-format-month-day-slash = { $example }（月/日/年）
structured-format-day-month-dot = { $example }（日.月.年）
structured-format-day-month-dash = { $example }（日-月-年）
structured-format-year-month-slash = { $example }（年/月/日）
structured-format-unix-seconds = { $example }（自 1970 年起的秒数）
structured-format-unix-millis = { $example }（自 1970 年起的毫秒数）
structured-format-point = { $example }（小数点为句点）
structured-format-comma = { $example }（小数点为逗号）
structured-format-dot-thousands = { $example }（千位用句点，小数用逗号）
structured-format-comma-thousands = { $example }（千位用逗号，小数用句点）
structured-format-cents = { $example }（以分为单位）
structured-format-thousandths = { $example }（以千分之一为单位）

mny-transfer-to = 转账至 { $account }
mny-transfer-from = 来自 { $account } 的转账
mny-payment-mode = Money 支付方式第 { $code } 号
mny-no-label = Money 交易

menu-file-import-mny = 导入 Money 文件（MNY）

window-mny-import-title-1 = Money 导入助手：{ $account }（第 1/4 步）
window-mny-import-title-2 = Money 导入助手：{ $account }（第 2/4 步）
window-mny-import-title-3 = Money 导入助手：{ $account }（第 3/4 步）
window-mny-import-title-4 = Money 导入助手：{ $account }（第 4/4 步）

mny-field-file = Money 文件：
mny-pick = 选择文件…
mny-field-password = 密码：
mny-unlock = 打开
mny-field-account = Money 账户：
mny-field-label = 交易的摘要应采用什么内容？
mny-field-cleared = 在 Money 中已对账的交易如何处理？
mny-field-not-cleared = 未对账的交易如何处理？
mny-field-scheduled = 即将到期的计划付款如何处理？
mny-recap-title = 导入将执行的操作
mny-close = 关闭助手
mny-close-question = 要关闭助手吗？已读取的文件和您的选择将丢失；尚未导入任何内容。
mny-help-1 = 请选择 Money 文件，再选择要导入的账户：预览会显示其交易。
mny-help-2 = 请检查 Radinus 如何存放每项 Money 数据，并回答问题：预览会随每次更改而更新。
mny-help-3 = 请为每个 Money 值选择接收它的 Radinus 项目，或保留“新建”。
mny-help-4 = 请检查导入将执行的操作，然后单击软盘图标保存。
mny-need-account = 请先选择 Money 文件及其中一个账户。
mny-empty-no-file = 尚未选择 Money 文件。
mny-empty = 此 Money 账户没有可导入的交易。
mny-values-empty = 没有需要对应的值。
mny-column-others = 其他
mny-column-destination = Radinus 字段
mny-column-value = Money 值
mny-column-uses = 行数
mny-column-choice = 在 Radinus 中
mny-choice-create = 新建
mny-choice-unspecified = 未指定
mny-source-category = 类别
mny-source-sub-category = 子类别
mny-source-payee = 收付款方
mny-source-payment-mode = 支付方式
mny-source-classification-1 = 分类 1
mny-source-classification-2 = 分类 2
mny-source-reference = 支票号 / 参考号
mny-source-memo = 备忘
mny-destination-ignore = 不导入
mny-destination-budget-line = 预算科目
mny-destination-category = 类别
mny-destination-payee = 收付款方
mny-destination-payment-mode = 支付方式
mny-destination-assignment = 归属
mny-destination-project = 项目
mny-destination-reference = 付款参考号
mny-destination-comment = 备注
mny-label-payee = 收付款方
mny-label-memo = 备忘
mny-label-payee-and-memo = 收付款方加备忘
mny-status-pointed = 已对账
mny-status-committed = 待入账
mny-status-planned = 计划中
mny-scheduled-skip = 不导入
mny-scheduled-planned = 以“计划中”导入
mny-payees-none = 否，不创建收付款方
mny-payees-frequent = 仅经常出现的收付款方（至少 3 笔交易）
mny-payees-all = 是，为每一个都创建收付款方
mny-payee-hint = 它也用作交易摘要（见下文）。
mny-routes-intro = 左侧是 Money 文件中的内容及示例，右侧是 Radinus 存放它的位置。系统已为您选好；仅在需要时更改。
mny-column-money = Money 文件中
mny-column-example = 文件中的示例
mny-settings-title = 如何导入交易
mny-sample-value = { $value }（{ $count } 行）
mny-sample-absent = 此文件中没有
mny-sample-payees = 不同的收付款方：{ $count } 个，其中 { $frequent } 个至少出现 { $min } 次
mny-sample-operations = { $count } 笔交易
mny-account-detail = 期初余额：{ $opening } — { $count } 笔交易
mny-problem-password = 此 Money 文件受密码保护：请输入密码，然后单击“打开”。
mny-problem-wrong-password = 此密码无法打开该 Money 文件。
mny-problem-not-money = 此文件不是 Microsoft Money 文件。
mny-problem-unreadable = 无法读取 Money 文件：{ $detail }
mny-refusal-same = “{ $first }”和“{ $second }”都对应到“{ $destination }”：一个 Radinus 字段只能接收一项数据。
mny-refusal-not-offered = “{ $source }”不能对应到“{ $destination }”。
mny-refusal-budget-line = 预算科目需要有类别：在 Radinus 中，交易的预算科目由其类别决定。
mny-note-split = 拆分（{ $count }）
mny-note-transfer = 转账
mny-preview-summary = 将导入 { $count } 笔交易，合计 { $sum }
mny-preview-limited = 预览仅显示前 { $shown } 笔
mny-preview-scheduled = 已略过 { $count } 笔计划付款
mny-recap-operations = 将导入 { $count } 笔交易，合计 { $sum }{ $splits ->
    [0] {""}
   *[other] ，其中 { $splits } 笔为拆分交易
}。
mny-recap-balance = 账户最终余额：导入前 { $before }，导入后 { $after }。
mny-recap-created = { $destination }：将新建 { $count } 项。
mny-recap-overlap = 注意：在 { $from } 至 { $to } 之间，此账户已有 { $count } 笔交易。可能出现重复。
mny-recap-opening = 将 Money 期初余额（{ $amount }）作为账户的期初已对账余额
mny-save = 保存导入
mny-save-question = 要将这些交易导入账户吗？标为“新建”的项目将被创建。
mny-done = 已将 { $count } 笔交易导入“{ $account }”，合计 { $sum }。
mny-done-created = { $destination }：已新建 { $count } 项。

journal-step-mny-begin = 开始导入 Money
journal-step-mny-create = 新建项目
journal-step-mny-end = Money 导入结束

mny-journal-created = { $destination }：{ $label }

excel-group-file = 1 - 选择要导入的 Excel 文件
excel-pick = 选择 Excel 文件
excel-sheet = 工作表：
excel-group-header = 2 - 设定：列名所在标题行的单元格位置。
excel-header-row = 列名所在首行的行号
excel-first-column = 标题起始列（最左侧的列）：
excel-column-count = 表格的列数
excel-group-rows = 3 - 设定：表格数据的首行和末行行号（在标题行之下，不含标题行）
excel-first-data-row = 数据首行
excel-last-data-row = 数据末行：
excel-group-shape = 4 - 设定：文件中金额的写法
excel-shape-single = 只有一列带正负号的金额（支出为负数）
excel-shape-debit-credit = 分为两列：支出列和收入列
excel-shape-note = 在两列模式下，支出列中的正负号会被忽略：无论写作“-50”还是“50”，支出总是减少账户余额。
excel-group-test = 5 - 测试预览：查看按您的设置读取到的内容
excel-test = 测试第 2、3、4 步中的设置。
excel-test-note = 注意：下方的列名和表格内容必须与您的 Excel 表格一致。读取区域不得超出表格范围。
excel-help = 请依次完成五组设置，然后测试：查看读取到的内容后才能进入第 2 步。
excel-no-file = 请先选择要导入的 Excel 文件。
excel-not-tested = 自上次测试预览后设置已更改：请重新测试后再确认。
excel-test-first = 进入第 2 步之前，请先运行第 5 组的测试预览，检查读取到的内容。
excel-tested = 已读取区域：{ $rows } 行，{ $columns } 列。请检查下方表格是否与您的工作表一致。
excel-empty-capture = 您设定的区域没有读取到任何行：请检查行号和列号。
excel-title-next = 进入下一步
excel-into-account = 导入到账户 { $account }。
excel-tab-links = 字段对应
excel-tab-settings = 导入设置
excel-column-excel = Excel 表头
excel-column-radinus = Radinus 字段
excel-links-help = 请为工作表的每一列指定它对应的 Radinus 字段。保留为 [IGNORE] 的列不会导入。
excel-group-category = 没有对应项的类别
excel-group-payment-mode = 没有对应项的支付方式
excel-group-assignment = 没有对应项的归属
excel-policy-create = { $kind ->
    [payment-mode] 自动创建缺少的支付方式
    [assignment] 自动创建缺少的归属
   *[category] 自动创建缺少的类别
}
excel-policy-ask = { $kind ->
    [payment-mode] 对每个缺少的支付方式，询问数据应移到何处
    [assignment] 对每个缺少的归属，询问数据应移到何处
   *[category] 对每个缺少的类别，询问数据应移到何处
}
excel-policy-blank = { $kind ->
    [payment-mode] 将支付方式留空
    [assignment] 将归属留空
   *[category] 将类别留空
}
excel-policy-default = { $kind ->
    [payment-mode] 将缺少的支付方式移到默认支付方式
    [assignment] 将缺少的归属移到默认归属
   *[category] 将缺少的类别移到默认类别
}
excel-define-destination = 设定去向
excel-not-linked = { $kind ->
    [payment-mode] 没有列对应到支付方式：此设置不适用。
    [assignment] 没有列对应到归属：此设置不适用。
   *[category] 没有列对应到类别：此设置不适用。
}
excel-fields-help = 请先设定字段对应，再设定三项处理规则，然后开始导入。
excel-title-import = 开始导入
excel-refusal-required = Date、Libelle 和 Montant 字段必须对应到 Excel 列
excel-refusal-column-twice = 不同的 Radinus 字段对应了同一个 Excel 列：一列只能对应一个字段
excel-refusal-field-twice = 同一个 Radinus 字段对应了两个 Excel 列：它只能对应一列
excel-refusal-ask-unset = { $kind ->
    [payment-mode] 您选择了询问未知支付方式的去向：开始导入前请单击“设定去向”。
    [assignment] 您选择了询问未知归属的去向：开始导入前请单击“设定去向”。
   *[category] 您选择了询问未知类别的去向：开始导入前请单击“设定去向”。
}
excel-column-data = Excel 数据
excel-column-destination = { $kind ->
    [payment-mode] Radinus 支付方式
    [assignment] Radinus 归属
   *[category] Radinus 类别
}
excel-association-help = 请为工作表中的每个值选择它在 Radinus 中应归入的项目。留空的行将保持未分类。
excel-association-none = 没有未知的值：工作表中的所有内容在 Radinus 中均已存在。
excel-imported = 导入完成：写入 { $count } 笔交易，拒绝 { $refused } 行，新建 { $created } 个分类项目。
excel-report-title = 导入报告
excel-column-row = Excel 行号
excel-column-content = 内容
excel-column-reason = 拒绝原因
excel-nothing-refused = 工作表的所有行均已导入：没有被拒绝的行。
excel-refused-date = 日期缺失或无法读取
excel-refused-amount = 金额缺失或无法读取
excel-refused-amount-both = 支出列和收入列都有金额：无法判断应取哪一个
excel-refused-amount-missing = 此行既无支出也无收入

window-recurring-list-title = 定期交易列表
window-recurring-form-title = 定期交易生成规则
window-recurring-calendar-title = 拟添加到账户的交易日程

recurring-column-label = 名称
recurring-none = 尚未保存定期规则。
recurring-help = 选择一条规则，然后单击日历查看它建议的各期交易。
recurring-title-calendar = 生成各期交易日程
recurring-deleted = { $count ->
    [0] 未删除任何规则。
   *[other] 已删除 { $count } 条规则。它们生成的交易仍保留在账户中。
}
recurring-gone = 该规则已不存在。
recurring-delete-question = 要删除所选规则吗？它们已生成的交易将保留在您的账户中。
recurring-group-identity = 标识与相关账户
recurring-group-nomenclature = 分类
recurring-group-amount = 交易金额
recurring-group-period = 周期
recurring-group-ending = 周期的结束方式
recurring-group-produced = 已生成的交易（仅供查看）
recurring-field-id = 交易编号
recurring-field-account = 目标账户
recurring-field-label = 摘要
recurring-field-category = 类别
recurring-field-mode = 支付方式
recurring-field-assignment = 归属
recurring-field-payee = 收付款方 / 商家
recurring-field-project = 项目
recurring-field-direction = 交易类型
recurring-field-amount = 金额
recurring-field-next = 下次交易日期
recurring-field-every = 之后每隔
recurring-field-end-date = 结束日期
recurring-field-repeat = 重复次数
recurring-field-guid = 交易 GUID
recurring-field-produced-count = 已生成的交易数
recurring-field-produced-last = 最近一次生成的日期
recurring-field-produced-total = 已生成的总金额
recurring-unit-day = 天
recurring-unit-week = 周
recurring-unit-month = 月
recurring-unit-quarter = 季度
recurring-unit-year = 年
recurring-ending-no-limit = 无限期
recurring-ending-until-date = 指定结束日期
recurring-ending-repeat-count = 重复次数
recurring-title-erase = 删除此规则已生成的交易
recurring-erase-question = 此规则已在您的账户中生成 { $count } 笔交易。要全部删除吗？余额将重新计算，但规则不会回退。
recurring-erase-none = 此规则尚未生成任何交易。
recurring-erased = { $count ->
    [0] 未删除任何交易。
   *[other] 已删除 { $count } 笔交易，余额已重新计算。
}
recurring-calendar-help = 用回收站图标移除不需要的各期交易，然后确认添加。
recurring-calendar-none = 没有可建议的交易：请检查规则的下次交易日期和账户。
recurring-calendar-column-account = 账户
recurring-calendar-column-date = 日期
recurring-calendar-column-label = 摘要
recurring-calendar-column-amount = 金额
recurring-calendar-column-category = 类别
recurring-calendar-column-assignment = 归属
recurring-calendar-column-mode = 支付方式
recurring-calendar-column-payee = 收付款方
recurring-calendar-column-project = 项目
recurring-calendar-removed = 已从建议中移除 { $count } 期。
recurring-title-insert = 将保留的各期交易添加到账户
recurring-nothing = 没有需要添加的交易。
recurring-insert-question = 要将这 { $count } 期交易添加到您的账户吗？将创建相应数量的交易并重新计算余额。
recurring-inserted = 已添加 { $count } 笔交易。规则将从最后添加的一期之后继续。
recurring-refusal-label-required = 必须填写摘要
recurring-refusal-date-required = 必须填写下次交易日期
recurring-refusal-date-too-old = 下次交易日期不得早于 2000 年
recurring-refusal-account-gone = 找不到指定的账户；请选择其他账户以便规则生效
recurring-refusal-end-required = 选择指定结束日期时，必须填写该日期
recurring-refusal-end-before-start = 结束日期不得早于下次交易日期
recurring-refusal-end-too-far = 下次交易日期与结束日期之间不得超过 10,000 天

print-operations-title = 银行交易及子交易列表
print-menu-operations-pdf = 打印为 PDF 文件
print-recap-title = 按类别汇总
print-recap-count = 行数
print-row-count = 行数：
print-total-debit = 支出合计：
print-total-credit = 收入合计：
print-final-balance = 期末余额：
print-licence = Radinus 是自由软件，依据 GNU GPL v3 或更高版本发布
print-nothing = 没有可打印的内容。
print-done = 报表已打印并打开：“{ $file }”。
print-failed = 打印失败：{ $reason }
print-not-opened = 报表已写入“{ $file }”，但系统无法自动打开它。

rib-title = 银行账户信息
rib-bank = 银行：
rib-national = RIB - 国内账户标识
rib-establishment = 银行代码
rib-branch = 分行代码
rib-number = 账号
rib-key = RIB 校验码
rib-domiciliation = 开户行
rib-iban = IBAN - 国际账户标识
rib-bic = BIC - 国际银行标识
rib-holder = 户主

window-rib-title = 银行账户信息（RIB）

rib-group-bank = 银行
rib-group-holder = 户主
rib-group-details = 银行账户信息
rib-field-bank = 银行名称
rib-field-domiciliation = 开户行
rib-field-holder = 户主姓名
rib-field-address = 地址
rib-field-establishment = 银行代码
rib-field-branch = 分行代码
rib-field-number = 账号
rib-field-key = RIB 校验码
rib-field-bic = BIC（银行识别代码）
rib-field-iban = IBAN（国际银行账号）
rib-conditions = 打印前必须满足的重要条件
rib-declaration = 本人作为本软件的使用者，郑重声明：
rib-declaration-first = - 本人已与银行核实，此窗口中显示的信息准确无误且符合本人意愿。本人也承诺核对打印件上的信息准确无误且符合本人意愿。打印和使用这些信息的责任完全由本人承担。
rib-declaration-second = - 本人是所打印账户的户主，且不会将本软件用于任何非法目的。
rib-title-print = 用打印机打印
rib-title-pdf = 打印为 PDF 文件
rib-declaration-required = 打印前请勾选声明。
rib-help = 请核对信息，勾选声明，然后打印。
rib-account-gone = 该银行账户已不存在。
rib-fields-read-only = 这些信息来自账户资料：请在账户资料中修改。
rib-printed = 账户信息已发送到默认打印机。
rib-print-failed = 打印失败：{ $reason }
rib-pdf-done = 账户信息已打印并打开：“{ $file }”。
rib-pdf-not-opened = 账户信息已写入“{ $file }”，但系统无法自动打开它。

menu-accounts-bank-details = 打印银行账户信息

print-choose-printer = 用哪台打印机打印？
print-do-print = 打印

rib-printed-on = 账户信息已发送到打印机“{ $printer }”。

ui-cancel = 取消

print-printers-unknown = 系统未能列出任何打印机：文档已发送到默认打印机。
print-menu-operations-printer = 用打印机打印
print-sent-on = 报表已发送到打印机“{ $printer }”。
print-sent-default = 报表已发送到默认打印机。

backup-archive = Radinus 备份文件
backup-no-database = 没有打开的数据库。
backup-done = 数据库“{ $base }”已备份到“{ $file }”。其他数据库不受影响。
backup-failed = 备份失败：{ $reason }
backup-not-started = 无法启动备份：

restore-unreadable = 此文件不是可读取的 Radinus 备份文件：{ $reason }
restore-question = 要将“{ $file }”恢复到数据库“{ $base }”吗？该数据库当前的全部内容将被清除并替换，原有数据将丢失。其他数据库不受影响。
restore-done = 数据库“{ $base }”已恢复：{ $accounts } 个账户，{ $operations } 笔交易。其他数据库不受影响。
restore-failed = 恢复失败：{ $reason }
restore-empty-fields = 按默认值读取的空字段：{ $count } 个。

journal-status-success = 成功
journal-status-failure = 失败
journal-status-repaired = 已修复
journal-step-reindex = 修复数据库表
journal-step-refill = 系统列表为空：已恢复默认值
journal-step-table-created = 数据库中缺少表：已重新创建空表
journal-step-column-added = 表中缺少列：已按默认值添加

password-protect = 密码保护

window-password-form-title = 密码保护

password-ask = 此数据库受密码保护。请输入密码。
password-group-database = 相关数据库
password-group-password = 密码
password-group-warning = 确认之前
password-field-old = 旧密码
password-field-new = 新密码
password-field-repeat = 重复新密码
password-hint = 如果数据库尚未受保护，请将旧密码留空。将两个新密码都留空可取消保护。
password-lost-warning = 丢失密码等于丢失数据库：无法找回。但备份文件不加密。
password-show = 显示密码
password-remove-question = 要取消此数据库的保护吗？
password-mismatch = 两次输入的新密码不一致
password-wrong = 密码不正确

database-too-recent = 此数据库由更新版本的 Radinus 保存（数据库版本 { $found }；当前版本最高支持 { $supported }）。请更新 Radinus 后再打开。
database-not-radinus = 此文件不是 Radinus 数据库。
database-unreadable = 无法读取数据库：{ $reason }

password-close-first = 更改密码前请先关闭此数据库
password-now-protected = 数据库现已受密码保护
password-now-clear = 数据库已不再受保护

journal-step-date-fixed = 修正没有日期的交易
journal-step-circular = 删除不一致的交易：循环引用
journal-step-flag-parent-true = 顶层交易的 EstParent=False 标记有误
journal-step-flag-parent-false = 顶层交易的 EstParent=True 标记有误
journal-step-flag-child = 子交易的 EstParent=True 标记有误
journal-step-orphan = 删除没有主交易的子交易
journal-step-third-level = 删除附属于另一子交易的子交易
journal-step-coherence = 全面重新计算子交易的一致性
journal-step-balances = 重新计算所有账户的所有余额
journal-step-vacuum = 压缩数据库文件
journal-step-analyze = 更新搜索统计信息
journal-step-backup-begin = 开始备份
journal-step-backup-end = 备份结束
journal-step-restore-begin = 开始从备份恢复
journal-step-restore-end = 从备份恢复结束
journal-step-restore-read = 读取备份文件

window-journal-title = 最近一次技术操作日志

journal-column-step = 步骤
journal-column-file = 文件
journal-column-table = 表
journal-column-status = 状态
journal-column-error = 错误
journal-column-comments = 备注
journal-empty = 软件启动后尚未执行任何技术操作。
journal-help = 日志仅保留最近一次技术操作：备份、恢复、修复、清除或打开数据库。

menu-file-repair-running = 正在修复和优化…

repair-done = { $anomalies ->
    [0] 数据库“{ $base }”修复完成：未发现异常。已记录 { $lines } 个步骤。其他数据库不受影响。
   *[other] 数据库“{ $base }”修复完成：已修复 { $anomalies } 处异常。已记录 { $lines } 个步骤。其他数据库不受影响。
}
repair-failed = 修复失败：{ $reason }

journal-status-started = 进行中
journal-status-finished = 已完成
journal-step-backup-table = 将表写入备份文件
journal-step-backup-write = 写入备份文件
journal-step-backup-verified = 检查刚写入的备份文件：已重读/应有的文件数，已重读/已写入的行数
journal-step-backup-total = 备份总计：行数、数据量、文件大小
journal-step-restore-table = 从备份文件读取表
journal-step-restore-missing = 备份文件中缺少该文件：此表将不会恢复
journal-step-restore-wipe = 恢复前清除数据库的全部内容
journal-step-restore-write = 写入数据库
journal-step-restore-total = 恢复总计：账户、交易
journal-step-restore-empty-fields = 读取时已填补的空字段

backup-verify-mismatch = 刚写入的备份文件重读后与写入内容不一致：请不要依赖它，请重新备份。

window-attachments-title = 交易附件

attachment-filter = 支持的文档
attachment-none = 此交易没有附件。
attachment-title-add = 为此交易添加文档
attachment-title-open = 打开附件
attachment-title-remove = 移除附件并将其文件移到回收站
attachment-state-ok = 完好
attachment-state-changed = 已改动
attachment-state-missing = 文件缺失
attachment-state-unknown = 无法检查
attachment-added = 已将“{ $name }”附加到交易。
attachment-removed = 已移除附件，其文件已在回收站中。
attachment-removed-kept = 已移除附件，但其文件无法移到回收站。
attachment-remove-question = 要从此交易中移除“{ $name }”吗？其文件将移到回收站。
attachment-opened = 已打开“{ $name }”。
attachment-opened-changed = 已打开“{ $name }”，但其内容在添加后有过改动。
attachment-gone = 该附件已不存在。
attachment-file-missing = 磁盘上找不到“{ $name }”的文件。
attachment-failed = 操作失败：{ $reason }
attachment-save-first = 请先保存交易：附件必须属于已存在的交易。
attachment-refusal-missing = 该文件不存在。
attachment-refusal-extension = 不支持此类文件。支持的类型：pdf、jpeg、jpg、png、bmp、tiff、gif、webp、xls、xlsx、doc、docx、odt、rtf、txt、json、xml。
attachment-refusal-operation = 要附加此文档的交易不存在。

journal-step-backup-attachments = 已添加到备份文件的附件
journal-step-backup-attachment-missing = 磁盘上缺少附件：它不会包含在备份文件中
journal-step-restore-attachments = 已从备份文件取出的附件

attachment-title-replace = 替换此附件的文档
attachment-replaced = 文档已替换为“{ $name }”。

account-tools = 工具
account-tools-initial-balance = 设定期初已对账余额
account-tools-statistics = 账户统计
account-tools-delete-operations = 删除此账户的所有交易
account-initial-balance-question =
    为了根据账户中已有的交易计算期初已对账余额，请输入银行显示的当前余额
    期初已对账余额的计算方式为：
    { "[" }当前银行余额] - [已对账交易合计（{ $total }）]。
    { "" }
    为避免以后再次输入此数字，此账户的银行交易必须已全部录入至最新。
account-statistics-none = 没有交易
account-statistics =
    此账户的交易总数：{ $count }
    { "" }
    已对账的交易数：{ $pointed }
    已对账支出：{ $pointedDebits }
    已对账收入：{ $pointedCredits }
    已对账收支差额：{ $pointedDifference }
    { "" }
    待入账的交易数：{ $committed }
    待入账支出：{ $committedDebits }
    待入账收入：{ $committedCredits }
    待入账收支差额：{ $committedDifference }
    { "" }
    计划中的交易数：{ $planned }
    计划支出：{ $plannedDebits }
    计划收入：{ $plannedCredits }
    计划收支差额：{ $plannedDifference }
    { "" }
    最早的交易：{ $first }
    最近的交易：{ $last }
account-delete-operations-question =
    确定要删除此银行账户的所有交易吗？
    如要确认，请在下方输入 { $word } 并确定
account-delete-operations-done =
    { $count ->
        [0] 未删除任何交易。
       *[other] 已删除 { $count } 笔交易。
    }

window-database-selector-title = 数据库
window-database-form-title = 新建数据库

database-group-identity = 数据库标识
database-group-restore = 用备份内容初始化数据库
database-choose-backup = 选择备份文件
database-no-backup = 未选择备份：将创建空数据库。

databases-column-label = 数据库
databases-column-comment = 备注
databases-column-folder = 文件夹
databases-column-created = 创建日期
databases-none = 还没有数据库：请新建一个。
databases-help = 请选择要打开的数据库，或新建一个。
databases-select = 请先从列表中选择数据库。
databases-tools = 工具
databases-title-open = 打开此数据库

database-created = 已创建数据库“{ $label }”。
database-field-label = 数据库名称
database-field-comment = 备注
database-label-required = 请为此数据库命名：名称用于与其他数据库区分。
database-gone = 该数据库已不存在：在此窗口打开后，它已被移动或删除。

databases-title-delete = 删除此数据库

database-delete-question =
    确定要删除数据库“{ $label }”吗？
    { "" }
    其整个文件夹将移到回收站：包括交易、账户和附件。
    如要确认，请在下方输入 { $word } 并确定。
database-in-use = 此数据库正在使用：Radinus 无法删除它。请先打开另一个数据库。
database-deleted = 数据库“{ $label }”已在回收站中。

# **Only in the snap** (29/12/2026, P-95): a database is erased for good there,
# and the question says so.
database-delete-question-forever =
    确定要删除数据库“{ $label }”吗？
    { "" }
    其整个文件夹将被永久删除，不经过回收站：包括交易、账户和附件。删除后无法恢复。
    如要确认，请在下方输入 { $word } 并确定。
database-deleted-forever = 数据库“{ $label }”已永久删除。
database-quit-first = 要打开此数据库，请退出 Radinus 再重新启动：启动时可在选择窗口中选择它。

window-main-title = Radinus

welcome-month = { $year }年{ $month }
welcome-accounts-count = { $count ->
    [0] 没有使用中的账户
   *[other] { $count } 个使用中的账户
}
welcome-total-bank = 银行余额
welcome-total-real = 实际余额
welcome-total-final = 最终余额
welcome-total-real-detail = 已对账 + 待入账
welcome-total-final-detail = 已对账 + 待入账 + 计划中
welcome-accounts = 您的账户
welcome-accounts-counted = 计入合计的账户：{ $count } / { $total }
welcome-tile-counted = 将此账户计入合计
welcome-tile-bank = 银行
welcome-tile-real = 实际
welcome-tile-final = 最终
welcome-spending = 支出 — { $month }
welcome-earning = 收入 — { $month }

ui-legend-budget-lines = 预算科目
ui-legend-categories = 类别

welcome-nothing = 本月没有交易。
welcome-open-account = 提示：单击账户可打开其交易。
welcome-no-account = 还没有银行账户。
welcome-no-account-create = 单击此处新建银行账户
welcome-previous-month = 上个月
welcome-next-month = 下个月
welcome-refresh = 重新读取全部数据

ui-money-sign-position = before

window-preferences-title = 首选项

menu-settings-preferences = 首选项…
menu-settings-show-main = 显示主窗口
menu-settings-folders = Radinus 文件夹

preferences-branch-display = 显示
preferences-leaf-language = 语言
preferences-leaf-currency = 货币
preferences-field-language = 软件语言：
preferences-field-currency = 显示的货币：
preferences-field-custom = 货币符号：
preferences-currency-system = 系统货币
preferences-currency-euro = 欧元
preferences-currency-dollar = 美元
preferences-currency-canadian = 加元
preferences-currency-cfa = 非洲法郎（CFA）
preferences-currency-cfp = 太平洋法郎（CFP）
preferences-currency-swiss = 瑞士法郎
preferences-currency-none = 无
preferences-currency-custom = 自定义
preferences-currency-system-is = 您的系统提供：
preferences-currency-system-silent = 您的系统未提供货币：金额将以欧元显示。
preferences-custom-required = 保存前请输入货币符号。
preferences-saved = 已保存首选项。
preferences-help = 在左侧选择一项设置，然后保存。
preferences-sign-too-long = 货币符号最多 8 个字符。
preferences-sign-not-a-number = 货币符号不能包含数字、运算符或分隔符：Radinus 读取金额时会去除货币符号，否则“120”会变成“12”。
preferences-leaf-zoom = 显示大小
preferences-field-zoom = 缩放比例：
preferences-zoom-reset = 默认值
preferences-zoom-hint = 文字、图标和列会一起缩放。低于 100% 时，屏幕可容纳更多内容。系统自带的菜单栏和对话框遵循计算机的设置，不受此影响。
preferences-leaf-appearance = 外观
preferences-field-appearance = 主题：
preferences-appearance-system = 跟随系统
preferences-appearance-light = 浅色
preferences-appearance-sepia = 米黄色
preferences-appearance-dark = 深色
preferences-appearance-hint = 保存后立即应用于所有窗口。“跟随系统”采用计算机的浅色或深色模式，并随之变化。打印件和 PDF 始终为浅色。
preferences-branch-import = 导入
preferences-leaf-verification = 核实
preferences-field-verification = 导入的交易：
preferences-verification-hint = “已核实”：您信任银行，导入的交易视为正确。“待核实”：每笔导入的交易都等待您检查，之后您可在交易列表中自行改为“已核实”。此设置仅适用于以后的导入。
preferences-leaf-ofx = OFX 对账单
preferences-field-ofx-label = 交易摘要：
preferences-field-ofx-reference = 付款参考号：
preferences-ofx-choice-name = 交易名称
preferences-ofx-choice-memo = 银行备忘
preferences-ofx-choice-name-and-memo = 名称加备忘
preferences-ofx-choice-empty = 无（留空）
preferences-ofx-label-help = 导入交易的摘要所采用的内容。名称是银行显示的名称，例如“PRLV SEPA”；有些银行会附加详细备忘：扣款的收款方，或转账的收款人和用途。如果交易没有备忘，其摘要仍采用名称。
preferences-ofx-reference-help = 导入交易的付款参考号所采用的内容，您可以查看并据此筛选。如果交易没有备忘，选择“银行备忘”时参考号留空。如果备忘已包含名称，则不会重复写入。
preferences-ofx-hint = 这些设置适用于所有 OFX 对账单，无论打开的是哪个数据库。从下一次打开对账单时起生效。
preferences-leaf-qif = QIF 对账单
preferences-field-qif-order = 日和月的顺序：
preferences-qif-order-ask = 每次都询问我
preferences-qif-order-day-month = 始终为日/月（05/03 = 3 月 5 日）
preferences-qif-order-month-day = 始终为月/日（05/03 = 5 月 3 日）
preferences-qif-order-help = 仅在文件中没有日期能确定顺序时使用。只要有像 24/11 这样能确定顺序的日期，就以文件为准，不受此设置影响。
preferences-field-qif-label = 交易摘要：
preferences-qif-label-both = 收付款方 + 备忘
preferences-qif-label-payee = 仅收付款方
preferences-qif-label-memo = 仅备忘
preferences-qif-label-help = 适用于同时有收付款方和备忘的交易。如果只有其中一项，则采用该项，不受此设置影响。
preferences-qif-hint = 这些设置适用于所有 QIF 对账单，无论打开的是哪个数据库。“每次都询问我”最安全：日期不明确的文件绝不会靠猜测读取。
preferences-leaf-duplicates = 重复检测
preferences-field-duplicates-days = 最大日期间隔（天）：
preferences-duplicates-days-help = 仅当两笔金额相同的交易日期足够接近时才会比较。银行卡付款通常在消费后两三天才到达银行；设为 0 则只比较同一天的交易。
preferences-field-duplicates-likeness = 文字相似度：
preferences-duplicates-likeness-strict = 严格
preferences-duplicates-likeness-normal = 普通
preferences-duplicates-likeness-large = 宽松
preferences-duplicates-likeness-help = 两段文字需要多相似才视为相同。“严格”找到的较少，但很少出错；“宽松”找到的较多，需要仔细查看。文字中的日期和时间、大小写、重音符号和标点均不计入。
preferences-field-duplicates-texts = 比较的文字：
preferences-duplicates-text-label = 摘要
preferences-duplicates-text-reference = 付款参考号
preferences-duplicates-texts-help = 两项都勾选时，还会将一笔交易的摘要与另一笔的参考号比较：根据 OFX 对账单设置，同一段银行文字可能存放在其中任一处。参考号相同会提高等级；参考号不同则降为“待核实”。
preferences-field-duplicates-levels = 打开时显示的等级：

duplicates-level-identical = 相同
duplicates-level-probable = 很可能
duplicates-level-possible = 可能
duplicates-level-to-verify = 待核实

preferences-duplicates-levels-help = “相同”：金额、日期和文字均相同，或银行给出的标识相同。“待核实”：金额相同但相隔几天，且没有其他依据，或参考号或文字中的日期与之矛盾。
preferences-field-duplicates-ventilation = 被删除交易的拆分：
preferences-duplicates-ventilation-take = 移到保留的交易
preferences-duplicates-ventilation-warn = 仅提醒
preferences-duplicates-ventilation-help = 适用于被删除的交易有子交易而保留的交易没有的情况。两者金额相同，因此拆分完全吻合。如果两者都已拆分，则不会转移任何内容。
preferences-duplicates-defaults = 恢复默认值
preferences-duplicates-hint = 这些设置用于“账户”菜单中的“重复交易查找助手”窗口，无论打开的是哪个数据库。重复交易的金额始终完全相同，精确到分。
preferences-duplicates-no-level = 请至少勾选一个要显示的等级。

duplicates-levels = 等级：
duplicates-nature-double = 两笔重复
duplicates-nature-triple = 三笔重复
duplicates-nature-more = { $count } 笔重复
duplicates-group-title = { $level } — { $nature }
duplicates-empty = 没有疑似重复的交易。
duplicates-none = 按首选项中的设置，此期间没有疑似重复的交易。
duplicates-found = 疑似重复组：{ $groups } — 交易：{ $operations }。
duplicates-hidden = 因等级未勾选而隐藏的组：{ $count }。
duplicates-column-keep = 保留此笔
duplicates-state-kept = 保留
duplicates-state-doomed = 待删除
duplicates-total = 合计：
duplicates-after = 处理后：
duplicates-foot-groups = 已处理的组：
duplicates-foot-doomed = 待删除的交易：
duplicates-foot-amount = 待删除的金额：
duplicates-foot-before = 处理前
duplicates-foot-after = 处理后
duplicates-foot-gap = 差额
duplicates-next = 下一步
duplicates-previous = 上一步
duplicates-save = 保存
duplicates-close = 关闭助手
duplicates-close-question = 要关闭助手吗？标记将丢失；不会删除任何内容。
duplicates-column-state = 状态
duplicates-column-takes = 接收内容
duplicates-recap-title = 删除前汇总
duplicates-recap-help = 请核对将删除和将保留的内容。单击软盘图标执行这些选择；“上一步”箭头可返回重复交易表格，不会更改任何内容。
duplicates-confirm-takes = 接收：{ $what }
duplicates-confirm-warnings = 请注意：
duplicates-warning-several = “{ $label }”：保留了多行，不会转移任何内容。
duplicates-warning-both-ventilated = “{ $label }”：两行都已拆分，被删除行的拆分将一并删除。
duplicates-warning-ventilation-lost = “{ $label }”：其拆分将一并删除。
duplicates-confirm-question = 此操作无法撤销。确定要删除吗？
duplicates-nothing = 没有要删除的行：请在要保留的行上勾选“保留此笔”。
duplicates-stale = 查找之后交易已有变化：请重新查找后再确认。
duplicates-done = 已删除的交易：{ $count }。详情见日志。
duplicates-journal-total = 已删除的交易：{ $count } — 金额：{ $amount }
duplicates-journal-kept = 保留：{ $operation }

journal-step-duplicates-begin = 开始删除重复交易
journal-step-duplicates-delete = 删除一笔重复交易
journal-step-duplicates-end = 重复交易删除结束

duplicates-field-category = 类别
duplicates-field-assignment = 归属
duplicates-field-payment-mode = 方式
duplicates-field-payee = 收付款方
duplicates-field-project = 项目
duplicates-field-cheque = 支票
duplicates-field-reference = 付款参考号
duplicates-field-fitid = FitID
duplicates-field-statement = 对账单号
duplicates-field-comment = 备注
duplicates-field-attachments = 附件
duplicates-field-ventilation = 拆分

columns-reset = 恢复默认列
columns-show-hide = 显示/隐藏
columns-colour = 列颜色：
columns-colour-none = 无颜色
columns-colour-red = 红色
columns-colour-orange = 橙色
columns-colour-pink = 粉色
columns-colour-pastel-green = 浅绿色
columns-colour-green = 绿色
columns-colour-pastel-blue = 浅蓝色
columns-colour-blue = 蓝色
columns-colour-pastel-yellow = 浅黄色
columns-colour-yellow = 黄色

preferences-leaf-columns = 表格列
preferences-table-operations-list = 交易列表
preferences-columns-reset = 重置
preferences-columns-reset-all = 全部重置
preferences-columns-done = 各列已恢复原始布局。
preferences-columns-hint = 每个表格都会记住列的顺序、隐藏的列以及列宽。“重置”会立即恢复其原始布局。
preferences-branch-reset = 重置
preferences-leaf-comfort = 使用习惯设置
preferences-comfort-reset = 重置使用习惯设置
preferences-comfort-hint = 恢复所有表格的列、主窗口中账户的顺序和勾选、显示大小以及主题。不影响语言、货币和导入交易的核实设置。
preferences-comfort-question = 要重置使用习惯设置吗？表格列、主窗口、显示大小和主题将恢复到原始状态。
preferences-comfort-done = 已重置使用习惯设置。

ui-language-tag = zh-Hans

welcome-banner-title = Radinus
welcome-mascot-alt = Radinus — 身穿西装的松鼠吉祥物，周围是欧元符号、计算器和图表
welcome-slogan-one = 帮您少花钱、多攒钱的个人财务管理软件
welcome-slogan-two = 有了 Radinus，您会明白什么是积少成多。

about-author-name = 作者：Fabrice Garcia
about-author-place = 20290 Borgo，法国科西嘉岛

window-about-author-title = 关于作者

about-author-flag-alt = 科西嘉旗帜 — 摩尔人头像

window-about-radinus-title = 关于 Radinus

about-radinus-name = Radinus
about-radinus-version = 版本 { $version }
about-radinus-rust-alt = Rust 语言标志
about-radinus-tauri-alt = Tauri 标志
about-radinus-built = Radinus 用 Rust 编写，并借助 Tauri 构建。前者负责账务计算，后者将其变为桌面应用程序。
about-radinus-licence = 自由软件，采用 GNU GPL v3 许可证。

window-licence-title = 许可证

licence-heading = RADINUS 软件许可证
licence-logo-alt = GNU 通用公共许可证第 3 版标志
licence-name = GNU GPL v3 或更高版本
licence-intro = Radinus 是自由软件。
licence-freedoms-title = 其许可证赋予您四项自由：
licence-freedom-use = 以任何方式、为任何目的使用它。
licence-freedom-study = 研究其源代码，源代码向所有人开放。
licence-freedom-share = 复制它并分享给他人。
licence-freedom-improve = 修改它，并分享您的修改。
licence-read = 阅读许可证全文
licence-copyright = Copyright © 2026 Fabrice Garcia
licence-no-warranty = 在法律允许的范围内，本程序不提供任何担保。
licence-info = 官方文本将在浏览器中打开，位于 gnu.org。

menu-tools-loan-simulation = 贷款模拟

window-loan-title = 贷款模拟

loan-tab-credit = 贷款
loan-tab-afford = 我还得起吗？
loan-field-kind = 贷款类型
loan-kind-consumer = 消费贷款
loan-kind-mortgage = 住房贷款
loan-field-amount = 贷款金额
loan-field-payment = 月供
loan-field-months = 期限
loan-field-rate = 固定利率
loan-field-fees = 手续费
loan-field-insurance = 每月保险费
loan-unit-months = 个月
loan-unit-percent = %
loan-invalid-field = 此值不是数字：请更正后重新计算。
loan-report-button = PDF 报告
loan-monthly-table = 逐月明细表
loan-months-count = { $count } 个月
loan-percent = { $value }%
loan-notice-payment-too-low = 此月供不足以支付利息：贷款永远无法还清。期限保持为 600 个月。
loan-notice-too-long = 按此月供需要超过 600 个月：期限保持为 600 个月。
loan-figure-payment = 月供
loan-figure-payment-insured = 含保险的月供
loan-figure-taeg = 实际年利率
loan-figure-interest = 利息总额
loan-figure-insurance = 保险总额
loan-figure-cost = 贷款总成本
loan-figure-total-due = 应还总额
loan-figure-all-in = 含保险的还款总额
loan-part-capital = 贷款金额
loan-part-interest = 利息
loan-part-fees = 手续费
loan-part-insurance = 保险
loan-donut-cost-caption = 总计
loan-chart-cost = 此贷款的成本
loan-chart-capital = 剩余本金
loan-schedule-title = 还款计划表
loan-schedule-yearly = 逐年还款计划表
loan-column-number = 期数
loan-column-year = 年份
loan-column-date = 还款日
loan-column-payment = 月供
loan-column-payments = 还款额
loan-column-interest = 利息
loan-column-capital = 本金
loan-column-insurance = 保险
loan-column-remaining = 剩余本金
loan-history-label = 分析期间
loan-period-last-12 = 最近 12 个月
loan-accounts-title = 分析的账户
loan-period-title = 期间
loan-column-account = 账户
loan-column-bank = 银行
loan-column-balance = 实际余额
loan-unavailable-no-account = 请至少勾选一个账户以分析您的历史记录。
loan-unavailable-no-month = 此期间还没有完整的月份：请选择其他期间。
loan-verdict-title = 简要结论
loan-verdict-green = 可行
loan-verdict-orange = 偏紧
loan-verdict-red = 有风险
loan-verdict-no-income = 此期间没有收入：无法计算负债率。
loan-check-debt-green = 负债率 { $ratio }：低于此方法的界限 { $green }。
loan-check-debt-orange = 负债率 { $ratio }：介于 { $green } 与 { $red } 之间，接近上限。
loan-check-debt-red = 负债率 { $ratio }：高于 { $red }。
loan-check-effort = 月供 { $payment } 占您{ $kind ->
        [good] 较好月份
        [hard] 困难月份
       *[usual] 普通月份
    }结余（{ $margin }）的 { $share }。
loan-check-effort-none = { $kind ->
        [good] 较好的月份
        [hard] 困难的月份
       *[usual] 普通的月份
    }没有结余：月供 { $payment } 将动用您的储备。
loan-check-reserve-green = 直到贷款结束，您的余额始终为正。
loan-check-reserve-red = 由于此贷款，您的余额将在 { $month } 降到零以下。
loan-check-reserve-sooner = 您的余额将在 { $month } 降到零以下，比没有此贷款时提前 { $count } 个月。
loan-check-reserve-anyway = 即使没有此贷款，您的余额也会在 { $month } 前后降到零以下，此贷款影响不大。
loan-check-reserve-floor-green = 直到贷款结束，您的余额始终高于安全储备（{ $floor }）。
loan-check-reserve-floor-red = 由于此贷款，您的余额将在 { $month } 低于安全储备（{ $floor }）。
loan-check-reserve-floor-sooner = 您的余额将在 { $month } 低于安全储备（{ $floor }），比没有此贷款时提前 { $count } 个月。
loan-check-reserve-floor-anyway = 即使没有此贷款，您的余额也会在 { $month } 前后低于安全储备（{ $floor }），此贷款影响不大。
loan-warning-deficit = 注意：在此期间，即使没有任何贷款，您的支出平均每月已超出收入 { $amount }。
loan-figure-reference = { $kind ->
        [good] 较好月份
        [hard] 困难月份
       *[usual] 普通月份
    }的结余
loan-figure-tipped = 因贷款而入不敷出的月数
loan-gauge-caption = 负债率
loan-figure-income = 月均收入
loan-figure-spending = 月均支出
loan-figure-saving = 月均结余
loan-figure-running = 每月现有贷款
loan-figure-new = 新月供（含保险）
loan-figure-rest = 每月可支配余额
loan-figure-debt = 负债率
loan-red-months-value = { $count } / { $total }
loan-figure-balance-now = 今日实际余额
loan-figure-balance-end = 贷款结束时的预计余额
loan-chart-income = 平均收入的去向
loan-donut-income-caption = 平均收入
loan-part-spending = 日常支出
loan-part-running = 现有贷款
loan-part-new = 新贷款
loan-part-rest = 剩余
loan-part-missing = 缺口
loan-chart-history = 加入此贷款后的历史情况
loan-chart-history-hint = 支付月供后每月本应剩余的金额。鲜红色：因贷款而入不敷出的月份；浅红色：没有贷款也已入不敷出的月份。
loan-chart-projection = 您的预计余额
loan-mark-loan-end = 结束：{ $label }
loan-mark-negative = 入不敷出
loan-mark-floor = 低于储备
loan-mark-floor-line = 安全储备
loan-running-title = 已计入的现有贷款
loan-running-column-label = 定期交易
loan-running-column-monthly = 每月
loan-running-column-end = 最后一期
loan-no-running = 在您的定期交易中未识别到现有贷款。
loan-period-caption = { $from } 至 { $to }（{ $count } 个月）
loan-transfers = { $count ->
        [0] 未识别到所勾选账户之间的转账。
       *[other] 已识别并排除所勾选账户之间的 { $count } 笔转账。
    }
loan-method = 按期间内的完整月份计算平均值，包括已对账和待入账的交易，不含所勾选账户之间的转账。
loan-report-title = 贷款模拟
loan-report-made-on = 模拟日期：{ $date }
loan-disclaimer = 模拟结果仅供参考，不具合同效力。以银行的正式报价为准。
loan-tab-rules = 判断标准
loan-method-optimistic = 乐观
loan-method-neutral = 中性
loan-method-severe = 严格
loan-method-line = 判断方法：{ $method }
loan-method-verdict = { $method }：{ $verdict }
loan-rules-intro = 结论取决于三个问题，每种方法都有各自的要求。请选择适合您的方法：“我还得起吗？”选项卡中的结论将以此为准。最后一行假设您的支出每年按所给百分比增长；月供不变。
loan-rule-row-debt = 可接受的负债率
loan-rule-row-reference = 参考结余
loan-rule-row-share = 月供可占结余的比例
loan-rule-row-floor = 余额不得低于的水平
loan-rule-row-sooner = 即使没有贷款余额也会低于该水平时
loan-rule-row-growth = 支出的年增长率
loan-rule-limits = { $green } 以内为绿色，{ $red } 以内为橙色
loan-rule-reference = { $kind ->
        [good] 较好月份
        [hard] 困难月份
       *[usual] 普通月份
    }：{ $amount }
loan-rule-floor-zero = 零
loan-rule-floor-cushion = 一个月的支出：{ $amount }
loan-rule-sooner = 提前 { $orange } 为橙色，提前 { $red } 为红色
loan-unit-percent-year = % / 年
loan-method-optimistic-explain = 乐观方法以较好的月份为准，接受最高 40% 的负债率，不留储备：它说明一切顺利时有哪些可能。
loan-method-neutral-explain = 中性方法以普通月份为准，并遵循银行的惯例，即负债率 33% 至 35%：这是参考标准。
loan-method-severe-explain = 严格方法以困难的月份为准，并保留一个月的支出以备不时之需：它说明即使情况不佳也能承受的程度。

menu-tools-appliance-cost = 电器用电费用

window-appliance-title = 电器用电费用

appliance-device-title = 电器
appliance-on-title = 开启时
appliance-standby-title = 待机时
appliance-field-on-watts = 运行功率
appliance-field-on-hours = 每天运行时间
appliance-field-days = 每周使用天数
appliance-field-share = 谷时运行所占比例
appliance-field-standby-watts = 待机功率
appliance-field-standby-hours = 使用日每天待机时间
appliance-unit-watts = W
appliance-unit-hours = 小时
appliance-unit-days = 天 / 7 天
appliance-unit-percent = %
appliance-unit-price = { $sign }/kWh
appliance-standby-hint = 留空时，待机时间为一天中的其余时间。不使用的日子里电器仍插着电源：全部时间计为待机。如拔掉电源，待机功率为 0 W。
appliance-contract-title = 您的电费合同
appliance-field-option = 计价方式
appliance-option-base = 基本（单一电价）
appliance-option-off-peak = 峰谷电价
appliance-field-base = 每 kWh 电价
appliance-field-peak = 峰时每 kWh 电价
appliance-field-off-peak = 谷时每 kWh 电价
appliance-field-off-peak-hours = 每天谷时小时数
appliance-contract-hint = 这些电价仅用于本次计算。保存的电价在“设置 › 首选项 › 工具”中设定。
appliance-contract-reset = 重新使用保存的电价
appliance-period-day = 每天
appliance-period-month = 每月
appliance-period-year = 每年
appliance-energy = { $value } kWh
appliance-less-than = 不足 { $amount }
appliance-detail-title = 一年明细
appliance-column-part = 项目
appliance-column-energy = 用电量
appliance-column-cost = 费用
appliance-column-share = 占比
appliance-line-on = 开启时
appliance-line-standby = 待机时
appliance-line-on-peak = 开启时，峰时
appliance-line-on-off-peak = 开启时，谷时
appliance-line-standby-peak = 待机时，峰时
appliance-line-standby-off-peak = 待机时，谷时
appliance-line-total = 合计
appliance-chart-title = 钱花在哪里
appliance-chart-caption = 每年
appliance-standby-sentence = 仅待机每年就花费 { $amount }：占该电器费用的 { $share }。
appliance-note-plate = 电器或说明书上标注的功率是最大值：运行时大多数电器的实际用电更少。如需准确数值，请用插座式功率计测量并输入其读数。
appliance-note-subscription = 未计入基本电费：无论电器是否插电，您都要支付。
appliance-invalid-watts = 请输入 0 至 100,000 W 之间的功率。
appliance-invalid-hours = 请输入每天 0 至 24 小时之间的时间。
appliance-invalid-days = 请输入 0 至 7 之间的整数天数。
appliance-invalid-share = 请输入 0 至 100% 之间的比例。
appliance-invalid-day-overflow = 每天的运行时间与待机时间合计超过 24 小时。
appliance-invalid-price = 请输入 0 至 100 之间的每 kWh 电价。
appliance-invalid-off-peak-hours = 请输入 0 至 24 之间的整数谷时小时数。

preferences-branch-tools = 工具
preferences-leaf-electricity = 电价
preferences-electricity-blue = 恢复为 EDF Tarif Bleu
preferences-electricity-hint = 您合同中的电价，用于“电器用电费用”工具。默认值：法国 EDF 的 Tarif Bleu，2026 年 8 月 1 日，含税价，3 至 6 kVA 电表。这些电价常在 2 月和 8 月调整：请照抄您电费账单上的电价。

menu-tools-safety-cushion = 我的应急储备

window-cushion-title = 我的应急储备

cushion-question = 如果明天失去收入，您的储蓄能支撑几个月？
cushion-accounts-title = 您的账户
cushion-column-account = 账户
cushion-column-balance = 实际余额
cushion-column-savings = 储蓄
cushion-column-spending = 支出
cushion-accounts-hint = “储蓄”：遇到困难时可依靠的钱。“支出”：日常开销所用的账户。
cushion-history-label = 分析期间
cushion-backup-label = 每月保底收入
cushion-backup-hint = 仍会有的收入：失业金、配偶的工资等。留空：没有收入。
cushion-categories-title = 计入的支出
cushion-categories-hint = 取消勾选遇到困难时可以削减的支出。
cushion-categories-empty = 此期间没有支出。
cushion-verdict-title = 您的储备
cushion-targets-title = 安全界限
cushion-projection-title = 遇到困难时您的储蓄
cushion-projection-hint = 假设从今天起失去收入，每月还剩多少。
cushion-note = 根据您的历史记录估算：困难月份的支出可能与平均值不同。
cushion-invalid-backup = 无法读取此金额：请更正后重新计算。
cushion-no-spending-account = 请至少勾选一个“支出”账户。
cushion-no-month = 此期间还没有完整的月份。
cushion-months = { $value } 个月
cushion-per-month = 每月 { $amount }
cushion-figure-holds = 无限期
cushion-gauge-caption = 可支付的支出
cushion-verdict-short = 不足三个月：一次意外就会让您很快陷入困境。
cushion-verdict-fair = 三到六个月：储备尚可，有条件的话值得继续增加。
cushion-verdict-solid = 六个月或以上：您的储备很充足。
cushion-verdict-holds = 您的保底收入足以支付支出：储蓄不会减少。
cushion-verdict-nothing = 此期间没有计入任何支出：无需动用储备。
cushion-tile-savings = 可用储蓄
cushion-tile-spending = 计入的支出
cushion-tile-backup = 保底收入
cushion-tile-burn = 储蓄每月减少
cushion-tile-rhythm = 储蓄速度
cushion-burn-none = 不减少
cushion-target-title = { $months } 个月的支出：{ $amount }
cushion-target-reached = 已达到。
cushion-target-date = 还差 { $missing }。按您的储蓄速度，约在 { $month } 达到。
cushion-target-never = 还差 { $missing }。此期间您的储蓄没有增加：按此速度无法达到该界限。
cushion-mark-empty = 用尽：{ $month }
cushion-period = 按 { $count } 个完整月份平均，{ $from } 至 { $to }。{ $transfers ->
        [0] 您的账户之间没有转账。
       *[other] 您的账户之间有 { $transfers } 笔转账，未计为支出。
    }

menu-tools-savings-goal = 储蓄目标

window-goal-title = 储蓄目标

goal-accounts-title = 跟踪的账户
goal-column-account = 账户
goal-column-balance = 实际余额
goal-accounts-hint = 两个跟踪账户之间的转账相互抵消；转到未跟踪的账户则视为资金流出。
goal-period-label = 参考期间
goal-period-range = 年份范围…
goal-range-from = 从
goal-range-to = 至
goal-question-title = 您的问题
goal-question-when = 我何时能攒到这个金额？
goal-question-amount = 到这个日期我会有多少钱？
goal-question-effort = 要在这个日期攒到这个金额，需要存多少？
goal-field-target = 目标金额
goal-field-date = 目标日期
goal-field-rate = 储蓄年利率
goal-field-extra = 如果每月再多存
goal-options-hint = 留空：无利息，不多存。
goal-answer-title = 答案
goal-chart-title = 您的余额：过去与未来
goal-chart-hint = 实线：最近十二个月的实际余额；虚线：预测；阴影：随月份波动的范围。
goal-disclaimer = 这是根据您的历史记录所作的预测，并非承诺：一次意外就可能改变一切。
goal-no-account = 请至少勾选一个要跟踪的账户。
goal-no-month = 此期间还没有完整的月份。
goal-invalid-target = 请输入目标金额。
goal-invalid-date = 请选择未来五十年内的日期。
goal-invalid-rate = 请输入 0 至 100% 之间的利率。
goal-invalid-extra = 无法读取此金额：请更正后重新计算。
goal-per-month = 每月 { $amount }
goal-tile-balance = 今日余额
goal-tile-rhythm = 平均速度
goal-tile-target = 目标
goal-tile-reached = 预计达到
goal-tile-date = 目标日期
goal-tile-projected = 预计余额
goal-tile-saved = 届时存下
goal-tile-interest = 其中利息
goal-tile-needed = 需要存入
goal-when-already = 您已经有 { $amount }：跟踪账户合计 { $balance }。
goal-when-reached = 您将在 { $month } 前后攒到 { $amount }，即 { $months } 个月后。
goal-when-range = 视各月情况而定，在 { $early } 至 { $late } 之间。
goal-when-range-open = 最早在 { $early } 前后；如果都是较差的月份，则无法达到目标。
goal-when-never = 按此速度，您无法达到 { $amount }。
goal-zero = 您的余额将在 { $month } 前后降到零。
goal-amount = 到 { $month }，您大约会有 { $amount }。
goal-amount-range = 视各月情况而定，在 { $low } 至 { $high } 之间。
goal-effort-more = 要在 { $month } 攒到 { $amount }，平均每月需存 { $monthly }，比现在多 { $gap }。
goal-effort-less = 要在 { $month } 攒到 { $amount }，每月存 { $monthly } 就够了，比现在少 { $gap }：您已领先。
goal-effort-range = 视各月情况而定，与您当前速度的差距为每月 { $low } 至 { $high }。
goal-chart-target = 目标：{ $amount }
goal-chart-today = 今天
goal-note-seasons = 预测遵循季节变化：未来每个月采用期间内相同月份的平均值。
goal-note-range = 范围取自期间内较差和较好的月份：最低的四分之一和最高的四分之一。
goal-note-loan = 贷款“{ $label }”将在 { $month } 结束：之后每月多出 { $amount }。
goal-note-interest = 利息按年利率 { $rate }% 逐月计算：这是对储蓄账户半月计息规则的近似。
goal-period = 按 { $count } 个完整月份计算速度，{ $from } 至 { $to }。{ $transfers ->
        [0] 跟踪账户之间没有转账。
       *[other] 跟踪账户之间有 { $transfers } 笔转账，已相互抵消。
    }

menu-tools-spending-cut = 如果我节省开支…？

window-cut-title = 如果我节省开支…？

cut-axis-label = 分组方式
cut-axis-category = 类别
cut-axis-payee = 收付款方
cut-axis-budget-line = 预算科目
cut-table-title = 您的各项支出
cut-table-hint = 在想要削减的项目上输入削减量，以 % 或每月 { $sign } 表示。削减量不能超过支出本身。
cut-column-monthly = 每月
cut-column-cut = 削减
cut-column-after = 削减后
cut-column-yearly = 每年节省
cut-total = 合计
cut-horizon-label = 预测期限
cut-settings-title = 设置
cut-options-hint = 利率和目标金额可以不填。
cut-report-button = PDF 报告
cut-chart-title = 您的余额：削减与不削减
cut-chart-hint = 实线：最近十二个月的实际余额；灰色虚线：不削减时的预测；蓝色：削减后；绿色：节省的钱。
cut-donut-title = 削减后的每月支出
cut-donut-caption = 削减后
cut-donut-others = 其他项目
cut-donut-saved = 节省
cut-legend-with = 削减后
cut-legend-without = 不削减
cut-years = { $years } 年
cut-headline-none = 在表格中输入削减量即可查看效果。
cut-headline = 削减这 { $count } 个项目，您每月可多存 { $monthly }，每年 { $yearly }。
cut-tile-monthly = 每月节省
cut-tile-yearly = 每年节省
cut-tile-horizon = { $years } 年共节省
cut-tile-spending = 每月支出
cut-target-already = 您已经有 { $amount }。
cut-target-sooner = 您将在 { $with } 前后达到 { $amount }，而不是 { $without }：{ $months ->
        [0] 时间没有提前
       *[other] 提前 { $months } 个月
    }。
cut-target-only-with = 削减后，您将在 { $with } 前后达到 { $amount }；如果不削减，按目前的速度永远无法达到。
cut-target-never = 即使削减，按目前的速度您也无法达到 { $amount }。
cut-note-seasons = 每项削减都遵循该项目的季节变化：主要在夏季花费的项目，也主要在夏季节省。
cut-note-capped = 有一项削减量超过了支出：已将其调整为支出本身的金额。
cut-invalid-cut = 无法读取此削减量：请输入 0 至 100 的百分比，或每月金额。
cut-report-settings = 设置
cut-report-result = 结果
cut-report-accounts = 跟踪的账户

menu-tools-holiday = 规划假期

window-holiday-title = 规划假期

holiday-trip-title = 旅行
holiday-field-trip = 旅行类型
holiday-trip-stay = 度假
holiday-trip-cruise = 邮轮
holiday-field-adults = 成人
holiday-field-children = 儿童
holiday-field-nights = 住宿晚数
holiday-field-days = 天数
holiday-field-months = 距出发的月数
holiday-field-stops = 停靠港数量
holiday-saved-title = 已存金额
holiday-saved-hint = 勾选已存放度假资金的账户：其实际余额计为已存金额。
holiday-budget-title = 预算
holiday-budget-hint = 为每个项目填写金额、适用对象和时长。留空的项目不计入。
holiday-optional-title = 可选项目
holiday-result-title = 结果
holiday-donut-title = 旅行费用的去向
holiday-donut-caption = 旅行合计
holiday-child-label = 儿童价格
holiday-count-label = 舱房数
holiday-open = 打开方案…
holiday-save = 保存方案…
holiday-pdf = PDF 报告
holiday-excel = 导出为 Excel
holiday-file-filter = 假期方案
holiday-replace-question = 打开此方案将替换窗口中已输入的内容。要继续吗？
holiday-file-saved = 已保存方案：{ $file }
holiday-file-opened = 已打开方案：{ $file }
holiday-file-not-project = 此文件不是 Radinus 假期方案。
holiday-file-too-recent = 此方案来自更新版本的 Radinus：请更新 Radinus 后再打开。
holiday-file-failed = 无法读取或写入文件：{ $reason }
holiday-line-transport = 往返交通
holiday-line-lodging = 住宿
holiday-line-meals = 餐饮和日常开销
holiday-line-visits = 参观和娱乐
holiday-line-port = 前往港口
holiday-line-cabins = 舱房
holiday-line-service = 服务费（小费）
holiday-line-drinks = 饮料套餐
holiday-line-excursions = 岸上游览
holiday-line-port-taxes = 港口税
holiday-line-wifi = 船上 WiFi
holiday-line-onboard = 船上和岸上开销
holiday-line-other = 其他费用和意外支出
holiday-line-insurance = 取消行程保险
holiday-line-stay-tax = 旅游税
holiday-line-car = 当地用车、燃油和过路费
holiday-line-parking = 机场或车站停车
holiday-line-bank = 境外银行手续费
holiday-line-formalities = 手续（护照、签证、疫苗）
holiday-line-pets = 宠物寄养
holiday-span-trip = 全程
holiday-span-night = 每晚
holiday-span-day = 每天
holiday-span-stop = 每个停靠港
holiday-who-all = 所有人
holiday-who-person = 每人
holiday-who-adults = 每位成人
holiday-cabins-count = { $count } 间舱房
holiday-days = { $days } 天
holiday-invalid-count = 请输入整数。
holiday-invalid-amount = 无法读取此金额：请输入正数，或 0 至 100 的百分比。
holiday-headline-empty = 输入预算金额即可查看旅行费用。
holiday-headline-stay = 此次度假 { $people } 人、{ $nights } 晚，共需 { $total }。
holiday-headline-cruise = 此次邮轮旅行 { $people } 人、{ $nights } 晚，共需 { $total }。
holiday-tile-total = 总费用
holiday-tile-person = 每人
holiday-tile-person-day = 每人每天
holiday-tile-saved = 已存金额
holiday-tile-remaining = 尚需筹集
holiday-tile-monthly = 需要存入
holiday-remaining-none = 无：费用已备齐
holiday-monthly-none = 无需再存
holiday-monthly-now = 本月出发
holiday-note-days = 天数等于晚数加一：七晚即八天。
holiday-note-child = 按人计算时，如填写了儿童价格，儿童按该价格支付；留空则与成人相同。
holiday-note-percent = 保险百分比按旅行的主要项目计算；银行手续费百分比按当地开销计算。
holiday-sheet-budget = 预算
holiday-sheet-result = 结果
holiday-column-line = 项目
holiday-column-amount = 金额
holiday-column-child = 儿童价格
holiday-column-who = 适用对象
holiday-column-span = 时长
holiday-column-cost = 费用
holiday-disclaimer = 根据您输入的金额估算：实际价格可能不同。

cut-file-filter = 节省开支方案
cut-file-not-project = 此文件不是 Radinus 节省开支方案。
cut-file-too-recent = 此方案来自更新版本的 Radinus：请更新 Radinus 后再打开。
cut-sheet-items = 项目

menu-tools-car = 我的汽车日志

window-car-title = 我的汽车日志

car-unnamed = 我的汽车
car-sheet-title = 汽车
car-field-plate = 车牌号
car-field-make = 品牌
car-field-model = 型号
car-field-engine = 动力类型
car-field-first-hand = 首任车主
car-field-registered = 首次登记日期
car-field-acquired = 购入日期
car-field-acquired-km = 购入时里程
car-field-service = 保养间隔
car-field-service-or = 或每
car-unit-months-short = 个月
car-unit-km = 公里
car-tariff-title = 家庭充电电价
car-tariff-hint = 此电价保存在汽车日志中：不会更改首选项中的电价。
car-tariff-reset = 使用首选项中的电价
car-engine-petrol = 汽油
car-engine-diesel = 柴油
car-engine-lpg = 液化石油气
car-engine-e85 = E85（灵活燃料）
car-engine-hybrid = 混合动力
car-engine-plug-in = 插电式混合动力
car-engine-electric = 纯电动
car-engine-hydrogen = 氢能
car-energy-petrol = 汽油
car-energy-diesel = 柴油
car-energy-lpg = 液化石油气
car-energy-e85 = E85
car-energy-electricity = 电
car-energy-hydrogen = 氢气
car-unit-litre = 升
car-unit-kwh = kWh
car-unit-kg = 千克
car-rubric-energy = 能源
car-rubric-upkeep = 日常养护
car-rubric-service = 保养
car-rubric-wear = 易损件
car-rubric-tyres = 轮胎
car-rubric-breakdown = 故障维修
car-rubric-insurance = 保险
car-rubric-inspection = 年检
car-part-brake-pads = 刹车片
car-part-brake-discs = 刹车盘
car-part-timing-belt = 正时皮带
car-part-clutch = 离合器
car-part-battery-12v = 12 V 蓄电池
car-part-shock-absorbers = 减震器
car-part-wipers = 雨刮片
car-part-spark-plugs = 火花塞
car-part-glow-plugs = 预热塞
car-part-particulate-filter = 颗粒捕集器
car-part-catalytic-converter = 三元催化器
car-part-fuel-cell-filter = 燃料电池过滤器
car-part-exhaust = 排气管
car-part-other = 其他零件…
car-axle-all = 四个轮胎
car-axle-front = 前轮轮胎
car-axle-rear = 后轮轮胎
car-verdict-pass = 合格
car-verdict-counter = 需复检
car-charge-station = 在充电站
car-charge-home = 在家
car-slot-peak = 峰时
car-slot-off-peak = 谷时
car-entry-new = 新记录
car-entry-edit = 编辑记录
car-field-date = 日期
car-field-km = 里程表读数
car-field-rubric = 分类
car-field-amount = 金额
car-field-garage = 修理厂或加油站
car-field-note = 备注
car-field-energy = 能源
car-field-quantity = 数量
car-field-charge = 充电
car-field-slot = 充电时段
car-field-part = 零件
car-field-part-name = 零件名称
car-field-axle = 更换的轮胎
car-field-verdict = 结果
car-field-months = 覆盖月数
car-field-battery = 电池健康度
car-home-amount-hint = 家庭充电的金额按汽车日志中的电价计算。
car-entry-add = 添加到日志
car-entry-update = 保存记录
car-entry-cancel = 取消
car-entry-delete = 删除记录
car-delete-question = 要从日志中删除此记录吗？
car-from-operation = 从交易中选取…
car-pick-account = 这笔支出来自哪个账户？
car-pick-operation = 哪一笔交易？
car-pick-take = 选取
car-pick-none = 此账户没有支出。
car-pick-taken = 已选取交易：请填写里程表读数和分类，然后添加记录。
car-history-title = 历史记录
car-filter-all = 所有分类
car-history-empty = 还没有记录。
car-history-hint = 单击某条记录可进行编辑。
car-column-date = 日期
car-column-km = 公里
car-column-rubric = 分类
car-column-detail = 明细
car-column-amount = 金额
car-column-garage = 修理厂
car-column-note = 备注
car-column-share = 占比
car-column-per-km = 每公里
car-column-energy = 能源
car-column-quantity = 数量
car-column-price = 平均价格
car-column-consumption = 能耗
car-column-part = 零件
car-column-changes = 更换次数
car-column-last = 最近更换
car-column-life = 使用寿命
car-column-next = 下次更换
car-total = 合计
car-summary-title = 汽车的花费
car-headline-empty = 请填写汽车信息，然后添加第一条记录：加油、保养或修理账单等。
car-headline = 自 { $since } 以来，您的汽车已花费 { $total }。
car-headline-km = 自 { $since } 以来，您的汽车行驶 { $km }，已花费 { $total }：每公里 { $cost }。
car-tile-total = 总费用
car-tile-month = 每月
car-tile-km = 每公里
car-tile-driven = 行驶里程
car-tile-consumption = 能耗
car-tile-energy-km = 每公里能源费用
car-km = { $value } 公里
car-quantity = { $value } { $unit }
car-per-100 = { $value } { $unit } / 100 公里
car-per-unit = { $price } / { $unit }
car-months = { $months } 个月
car-detail-battery = 电池：{ $value } %
car-battery-line = { $when }：{ $value } %
car-rubrics-title = 按分类
car-energy-title = 能源
car-parts-title = 易损件
car-tyres-title = 轮胎
car-battery-title = 电池健康度
car-years-title = 汽车每年的花费
car-donut-title = 钱花在哪里
car-donut-caption = 总计
car-deadlines-title = 即将到期事项
car-deadlines-empty = 暂无到期事项：请记录一次保养、年检、保险费，或同一零件的两次更换。
car-deadline-service = 保养
car-deadline-inspection = 年检
car-deadline-counter = 年检复检
car-deadline-insurance = 保险续期
car-when-date = { $date }
car-when-km = 达到 { $km } 时
car-when-km-reached = 达到 { $km } 时，按您的用车速度约在 { $month }
car-when-date-km = { $date } 或达到 { $km } 时，以先到者为准
car-when-inspection-unknown = 请记录最近一次年检，以便得知下次日期。
car-tone-late = 已逾期
car-tone-soon = 即将到期
car-note-since = 一切从购入时算起：即汽车信息中填写的日期和里程。
car-note-consumption = 能耗按两次加满之间计算：请每次加满并记录里程表读数。
car-note-e85 = E85 汽车可使用不同燃料：每次加油后的行驶里程计入该燃料。
car-note-home = 家庭充电按记录当天汽车日志中的电价计算，之后费用保持不变。
car-note-inspection = 年检遵循法国规定：首次登记后四年内进行第一次，之后每两年一次；复检须在两个月内完成。
car-disclaimer = 到期日和使用寿命是根据日志作出的估计：以制造商的保养手册为准。
car-invalid-date = 请输入有效日期，且不得晚于今天。
car-invalid-acquired = 购入日期不得早于首次登记日期。
car-invalid-km = 请以整数公里输入里程表读数。
car-invalid-amount = 无法读取此金额。
car-invalid-quantity = 请输入数量：升、kWh 或千克。
car-invalid-part = 请选择更换的零件，或输入其名称。
car-invalid-rubric = 请选择分类。
car-invalid-months = 请输入整数月数。
car-invalid-battery = 请输入 0 至 100 % 之间的电池健康度。
car-open = 打开日志…
car-save = 保存日志…
car-report-button = PDF 文件
car-file-filter = 汽车日志
car-file-saved = 已保存日志：{ $file }
car-file-opened = 已打开日志：{ $file }
car-file-not-logbook = 此文件不是 Radinus 汽车日志。
car-file-too-recent = 此日志来自更新版本的 Radinus：请更新 Radinus 后再打开。
car-replace-question = 打开此日志将替换窗口中的日志。要继续吗？
car-sheet-history = 日志
car-sheet-summary = 汇总

analysis-history-hint = 历史记录越长，分析越准确：最好至少有一年的交易。

menu-tools-sharing = 分摊费用

window-sharing-title = 分摊费用

sharing-question = 谁付多少？
sharing-setup-title = 分摊方案
sharing-field-label = 名称
sharing-label-hint = 例如“10 月 12 日晚餐”或“2027 年布列塔尼之旅”：用于命名文件和报告。
sharing-field-total = 总额
sharing-total-hint = 留空时，总额为各项目与每人额外消费之和。
sharing-field-rule = 规则
sharing-field-rounding = 取整
sharing-field-people = 人数
sharing-mode-whole = 整笔费用采用同一规则
sharing-mode-item = 每个项目采用单独规则
sharing-rule-equal = 平均分摊
sharing-rule-parts = 按份数
sharing-rule-percent = 按百分比
sharing-rule-income = 按收入比例
sharing-rounding-cent = 精确到分
sharing-rounding-euro = 取整到个位
sharing-round-euro = 取整到个位
sharing-hide-incomes = 在报告和导出中隐藏收入
sharing-people-title = 参与者
sharing-people-hint = 每人一行，每个项目一列：勾选谁参与了哪些项目。其他内容均可不填。如有人退出并放弃定金：将其固定金额设为已付金额，且不勾选任何项目。
sharing-add-person = 添加人员
sharing-person-default = 人员 { $number }
sharing-items-title = 项目
sharing-items-hint = 只需列出并非所有人都参与的项目，例如酒水。总额的其余部分归入共同项目。
sharing-add-item = 添加项目
sharing-common = 共同
sharing-payments-title = 付款
sharing-payments-hint = 谁付了多少，何时付的。没有金额的行暂不计入。
sharing-payments-none = 还没有付款。
sharing-add-payment = 添加付款
sharing-result-title = 结果
sharing-balances-title = 付款情况
sharing-transfers-title = 建议的转账
sharing-delete = 删除
sharing-delete-person-question = 此人有付款记录：要连同此人一并删除吗？
sharing-disclaimer = Radinus 只是建议分摊方式：朋友之间可自行商定。
sharing-column-person = 人员
sharing-column-household = 家庭
sharing-column-income = 收入
sharing-column-parts = 份数
sharing-column-percent = %
sharing-column-floor = 最少
sharing-column-cap = 最多
sharing-column-fixed = 固定金额
sharing-column-alone = 个人额外消费
sharing-column-gift = 多付部分赠送
sharing-column-share = 占比
sharing-column-typed = 输入的 %
sharing-column-constraint = 适用的限制
sharing-column-due = 应付
sharing-column-item = 项目
sharing-column-amount = 金额
sharing-column-rule = 规则
sharing-column-participants = 参与者
sharing-column-unit = 家庭或个人
sharing-column-members = 成员
sharing-column-paid = 已付
sharing-column-balance = 差额
sharing-column-date = 日期
sharing-column-who = 付款人
sharing-column-label = 摘要
sharing-help-household = 同一家庭的成员一起结算：他们的付款和应付金额会合并，并共用一份结算单。例如：父母和孩子填写“王家”。
sharing-help-income = 仅用于“按收入比例”规则：收入越高，分摊越多。请输入月收入。
sharing-help-parts = 2 份的人支付的金额是 1 份的两倍。例如：成人 1，儿童 0.5。
sharing-help-percent = 此人支付的费用比例。所有百分比合计必须为 100 %。
sharing-help-floor = 即使计算出的份额较小，此人也至少支付这个金额。差额用于减轻其他人的负担。
sharing-help-cap = 此人支付的金额不会超过这个数。未支付的部分由其所参与项目的其他人分担。
sharing-help-fixed = 无论如何此人都支付这个金额，其余由其他人分摊。例如：有人退出并放弃定金。
sharing-help-alone = 此人单独消费的部分，如甜点或咖啡。除分摊份额外，由其全额支付。
sharing-help-gift = 如果此人多付了：勾选时，多付部分赠送给大家；不勾选时，退还给此人。
sharing-help-items = 勾选参与此项目的人。共同项目是从总额中扣除其他项目后的剩余部分。
sharing-help-due = 此人应付的全部金额：各项目的份额、个人额外消费和取整差额。
sharing-help-share = 其份额占分摊总额的百分比。
sharing-help-typed = 您输入的百分比。如果适用了最少、最多或固定金额，可能与实际占比不同。
sharing-help-constraint = 显示此人的份额是否因最少、最多、固定金额或多付赠送而改变。
sharing-help-item = 只列出并非所有人都参与的项目，例如酒水。总额的其余部分归入共同项目，由勾选该项目的人分摊。
sharing-help-rule = 此项目的分摊方式：平均、按份数、按百分比或按收入比例。
sharing-help-paid = 根据输入的付款，该家庭或个人已支付的金额。
sharing-help-balance = 尚需支付或已多付的金额。例如：“尚需支付：61.54 €”。
sharing-advice-equal = { $total } ÷ { $count } 人 = 每人 { $amount }。
sharing-advice-equal-varied = 由参与者平均分摊，并考虑各项限制和排除。
sharing-advice-parts = 共 { $parts } 份：每份 { $amount }。
sharing-advice-parts-varied = 每人按份数支付，并考虑各项限制和排除。留空计为 1 份。
sharing-advice-percent-rest = 距 100 % 还差 { $rest } %。
sharing-advice-percent-over = 百分比合计超出 100 % 达 { $over } %。
sharing-advice-percent-ok = 百分比合计为 100 %。
sharing-advice-percent-nobody = 百分比合计已达 100 %：{ $names } 将无需支付。
sharing-advice-income = 每人支付其收入的 { $rate } %。
sharing-advice-income-missing = 请输入每个人的收入，以便按收入比例分摊。
sharing-advice-income-varied = 每人支付收入的相同比例，并考虑各项限制和排除。
sharing-advice-empty = 请输入要分摊的金额。
sharing-apply-advice = 使用建议值
sharing-help-apply-advice = 用灰色数值填充空白格。已填写的格子不变。
sharing-from-incomes = 按收入计算百分比
sharing-help-from-incomes = 将百分比替换为每人收入占总收入的比例。合计为 100 %。
sharing-reset-percents = 重新平均分配
sharing-help-reset-percents = 清除百分比，并在所有人之间平均分配。添加人员后很有用。
sharing-reset-percents-question = 要清除所有百分比并重新平均分配吗？
sharing-open = 打开方案…
sharing-save = 保存方案…
sharing-pdf-distribution = 分摊方案（PDF）
sharing-pdf-payments = 付款情况（PDF）
sharing-pdf-statements = 个人结算单（PDF）…
sharing-statements-everyone = 所有人
sharing-excel = 导出为 Excel
sharing-file-filter = 分摊方案
sharing-replace-question = 打开此方案将替换窗口中已输入的内容。要继续吗？
sharing-file-saved = 已保存方案：{ $file }
sharing-file-opened = 已打开方案：{ $file }
sharing-file-not-project = 此文件不是 Radinus 分摊方案。
sharing-file-too-recent = 此方案来自更新版本的 Radinus：请更新 Radinus 后再打开。
sharing-file-failed = 无法读取或写入文件：{ $reason }
sharing-statements-replace-question = 此文件夹中已有 { $count } 份结算单。要替换吗？
sharing-statements-written = 已在“{ $folder }”中写入 { $count } 份结算单。
sharing-too-many-people = 一次分摊最多 40 人。
sharing-too-many-items = 一次分摊最多 20 个项目。
sharing-too-many-payments = 一次分摊最多 400 笔付款。
sharing-invalid-amount = 无法读取此金额：请输入正数。
sharing-invalid-number = 无法读取此数字：请输入正数。
sharing-invalid-percent = 百分比应在 0 至 100 之间。
sharing-invalid-date = 无法读取此日期。
sharing-name-missing = 每个人都必须有姓名。
sharing-name-duplicate = 已有“{ $name }”：请加以区分，例如加上姓氏。
sharing-floor-above-cap = 最少金额大于最多金额。
sharing-item-label-missing = 此项目没有名称。
sharing-items-above-total = 各项目与个人额外消费合计超出总额 { $amount }。
sharing-payment-person = 请选择付款人。
sharing-percent-total = 百分比合计为 { $sum } %：必须为 100 %。
sharing-percent-total-item = “{ $item }”：百分比合计为 { $sum } %：必须为 100 %。
sharing-item-nobody = 没有人参与“{ $item }”。
sharing-item-no-weight = “{ $item }”中没有人承担份额：所有参与者均为零。
sharing-income-missing = 缺少 { $name } 的收入。
sharing-fixed-above = 固定金额合计超出要分摊的总额 { $amount }。
sharing-floors-above = 最少金额合计超出要分摊的总额 { $amount }。
sharing-cap-alone = 只有 { $name } 参与“{ $item }”：无法遵守其最多金额。
sharing-caps-short = 最多金额合计不足以支付总额：还差 { $amount }。
sharing-impossible = 这些条件无法同时满足：请放宽某个最少或最多金额。
sharing-constraint-floor = 达到最少金额
sharing-constraint-cap = 达到最多金额
sharing-constraint-fixed = 固定金额
sharing-constraint-gift = 多付部分赠送
sharing-and = { $first }和{ $last }
sharing-outside = 所参与项目之外
sharing-alone = 个人额外消费
sharing-rounding = 取整差额
sharing-headline-empty = 请添加分摊费用的人员。
sharing-headline-no-amount = 请输入总额或要分摊的项目。
sharing-headline-equal = 共需分摊 { $total }：每人 { $amount }。
sharing-headline-range = 共需分摊 { $total }：每人 { $min } 至 { $max } 不等。
sharing-participants = { $count ->
        [0] 没有参与者
       *[other] { $count } 位参与者
    }
sharing-balance-due = 尚需支付：{ $amount }
sharing-balance-over = 已多付 { $amount }
sharing-balance-even = 已结清
sharing-summary-collected = 已付 { $collected }，共 { $total }。
sharing-summary-owing = { $count ->
        [0] 所有人均已结清。
       *[other] 还有 { $count } 方共欠 { $amount }。
    }
sharing-remaining-outside = 该费用尚需支付：{ $amount }
sharing-remaining-reimburse = 应退还 { $name }：{ $amount }
sharing-all-settled = 已全部结清：互不相欠。
sharing-transfer = { $from } 应付给 { $to } { $amount }
sharing-warning-over-paid = 付款合计超出费用 { $amount }：请检查金额。
sharing-note-income-zero = { $name } 对 { $items } 无需支付：其收入为 0。
sharing-note-excluded = { $name } 未参与“{ $item }”：其份额由其他人分担。
sharing-note-gift = { $giver } 赠送的多付部分减少了其他人的份额：{ $name } 现在已付金额超过其份额。
sharing-note-outside = { $name } 在所参与项目之外支付 { $amount }：该金额从其他人分摊的总额中扣除。
sharing-note-keeper = 取整到个位：零头由 { $name } 承担，使总额准确无误。
sharing-report-distribution = 分摊方案
sharing-report-sharing = 分摊
sharing-report-who-pays = 谁付多少
sharing-report-items = 各项目明细
sharing-report-payments = 付款情况
sharing-report-as-of = 截至 { $date }
sharing-report-balances = 份额、已付、差额
sharing-report-statement = 结算单 — { $name }
sharing-report-your-share = 您的份额
sharing-statement-total = 家庭合计：{ $amount }
sharing-statement-pay = 应付给 { $name }：{ $amount }
sharing-statement-receive = 应从 { $name } 收取：{ $amount }
sharing-sheet-people = 人员
sharing-sheet-items = 项目
sharing-sheet-result = 结果
sharing-sheet-payments = 付款
sharing-sheet-balances = 结算

window-database-export-title = 数据库“{ $base }”导出助手

menu-tools-export = 数据库导出助手…

base-export-only-this = 仅导出列表中选定的数据库“{ $base }”。其他数据库不受影响。
base-export-purpose = 此助手将数据库中的数据复制到其他软件可读取的文件中：电子表格、Access 等数据库，或其他个人财务软件。数据库本身不会更改。
base-export-step-format = 1. 格式
base-export-step-options = 2. 选项
base-export-step-place = 3. 位置
base-export-step-summary = 4. 汇总
base-export-format-xlsx = Excel (.xlsx)
base-export-format-xlsx-hint = 每个表一张工作表的工作簿，Excel 和大多数电子表格软件都能读取。
base-export-format-ods = Calc (.ods)
base-export-format-ods-hint = LibreOffice 和 OpenOffice 的开放格式，每个表一张工作表。
base-export-format-csv = CSV (.csv)
base-export-format-csv-hint = 每个表一个文本文件，值以分号分隔：几乎所有程序都能导入此格式，包括 Access。
base-export-format-json = JSON (.json)
base-export-format-json-hint = 适合程序员和应用程序：每个表列于其名称之下，并附有说明此次导出的文件头。
base-export-format-xml = XML (.xml)
base-export-format-xml-hint = 内容与 JSON 相同，以 XML 写成。
base-export-format-sql = SQL 脚本 (.sql)
base-export-format-sql-hint = 可在其他数据库（MySQL、PostgreSQL、SQLite 等）中重建各表及其数据的语句。
base-export-format-sqlite = SQLite 数据库 (.sqlite)
base-export-format-sqlite-hint = 没有密码的独立数据库，许多工具可直接打开。
base-export-format-qif = QIF，每个账户一个文件 (.qif)
base-export-format-qif-hint = 用于将账户转移到其他个人财务软件（Money、Quicken、GnuCash、Grisbi 等）。
base-export-format-ofx = OFX，每个账户一个文件 (.ofx)
base-export-format-ofx-hint = 银行对账单格式，大多数个人财务软件都能导入。
base-export-lossy = 注意：QIF 和 OFX 无法包含全部信息。只会转移账户的交易及其收付款方、类别和备注；转账在两边都变成普通交易，其余内容（预算、定期交易、项目、归属等）不会包含在内。如需保留全部内容，请选择其他格式。
base-export-planned-note = 计划中的交易和没有日期的交易不会导出：它们尚未到达银行。结束时会给出其数量。
base-export-dates-hint = 日期按年-月-日书写（2026-12-31），金额采用数据库的货币：任何程序都不会误读。
base-export-group-layout = 文件
base-export-layout-one = 全部放在一个文件中
base-export-layout-per-table = 每个表一个文件，放在同一文件夹中
base-export-group-decimal = 金额的小数分隔符
base-export-decimal-point = 句点（1234.56）
base-export-decimal-comma = 逗号（1234,56）
base-export-group-quotes = 引号
base-export-quotes-all = 所有值都加引号
base-export-quotes-none = 不加引号
base-export-csv-replacements-hint = 为确保每个文件都能正确读回，文字中的分号会变为感叹号，换行会变为空格；不加引号时，引号会变为撇号。结束时会给出替换次数。
base-export-group-qif-order = 日期顺序
base-export-qif-day-month = 日在月前（31/12/2026）
base-export-qif-month-day = 月在日前（12/31/2026）
base-export-qif-order-hint = 请选择读取文件的程序所要求的顺序：欧洲日在前，美国月在前。
base-export-no-option = 此格式没有选项。
base-export-choose-file = 选择文件…
base-export-choose-folder = 选择文件夹…
base-export-place-file = 导出内容将写入此文件：
base-export-place-folder = 导出内容将写入为其新建的文件夹：
base-export-place-none = 尚未选择位置。
base-export-place-needed = 请先选择导出位置。
base-export-folder-exists = 文件夹“{ $name }”已存在。其中的同名文件将被替换。要继续吗？
base-export-summary-base = 数据库
base-export-summary-format = 格式
base-export-summary-options = 选项
base-export-summary-place = 位置
base-export-unprotected = 此数据库受密码保护，但导出的文件不受保护：任何得到这些文件的人都能读取您的账目。请妥善保管。
base-export-previous = 上一步
base-export-next = 下一步
base-export-run = 导出
base-export-running = 正在导出…
base-export-done = 数据库“{ $base }”已导出：{ $tables } 个表，{ $rows } 行。
base-export-done-accounts = 数据库“{ $base }”已导出：{ $accounts } 个账户，{ $operations } 笔交易。
base-export-done-replacements = CSV 文件中已替换 { $count } 个字符。
base-export-done-controls = 有 { $count } 个此格式无法容纳的控制字符，已替换为“�”。
base-export-done-excel-cut = 有 { $count } 段文字超过 Excel 上限 32,767 个字符，在工作簿中已被截断。其他格式会完整保留。
base-export-done-anomalies = 有 { $count } 个无法读取的值已按原样复制。
base-export-done-planned = 已略过 { $count } 笔计划中的交易。
base-export-done-undated = 已略过 { $count } 笔没有日期的交易。
base-export-done-adjusted = 为适应该格式，已调整 { $count } 个值。
base-export-too-old = 此数据库来自旧版本的 Radinus。请先在 Radinus 中打开一次以更新它，然后再导出。
base-export-too-recent = 此数据库由更新版本的 Radinus 保存。请更新 Radinus 后再导出。
base-export-not-radinus = 此文件不是 Radinus 数据库。
base-export-failed = 无法导出：{ $reason }

databases-tools-selected = 所选数据库：“{ $base }”
databases-tools-none = 未选择数据库

menu-tools-backup = 备份数据库“{ $base }”…
menu-tools-backup-none = 备份所选数据库…
menu-tools-restore = 恢复数据库“{ $base }”…
menu-tools-restore-none = 恢复所选数据库…
menu-tools-repair = 修复并优化数据库“{ $base }”…
menu-tools-repair-none = 修复并优化所选数据库…

window-updates-title = 检查更新

updates-heading = Radinus 更新
updates-installed = 已安装的版本
updates-system = 您的系统
updates-published = radinus.fr 上发布的版本
updates-checking = 正在检查…
updates-newer = 有新版本的 Radinus 可用。
updates-current = Radinus 已是最新版本。
updates-no-build = 没有适用于您系统的版本。
updates-unknown-install = Radinus 无法确定哪个文件适合您。下载页面列出了所有文件。
updates-unavailable = 暂时无法检查更新。请稍后再试。
updates-unknown-service = 更新服务已变更。请查看下载页面。
updates-warning = 警告：不建议使用当前安装的版本。
updates-recommended = 推荐版本
updates-message-title = 来自 radinus.fr 的消息
updates-portable = Radinus 正以便携模式运行：请从下载页面更新。
updates-download = 下载
updates-open-page = 打开下载页面
updates-retry = 重新检查
updates-cancel = 取消
updates-backup-question = 安装新版本之前，请记得备份您的账目。现在下载吗？
updates-downloading = 正在下载…
updates-downloaded = 文件已下载并通过检查。开始安装前请先退出 Radinus。
updates-show-file = 显示文件
updates-download-failed = 下载失败。请稍后再试。
updates-corrupt = 收到的文件不正确，已将其删除。请稍后再试。
updates-cancelled = 已取消下载。
updates-disk = 无法将文件保存到“下载”文件夹。
updates-table-title = radinus.fr 上可用的版本
updates-column-system = 系统
updates-column-architecture = 架构
updates-column-version = 版本
updates-column-size = 大小
updates-column-date = 日期
updates-yours = 您的系统
updates-system-unknown = 未知
updates-privacy = 不会向 radinus.fr 发送任何信息：版本比较在您的计算机上进行。

menu-tools-tobacco = 烟草与电子烟

window-tobacco-title = 烟草与电子烟

tobacco-tab-tobacco = 烟草
tobacco-field-kind = 产品
tobacco-kind-cigarettes = 盒装香烟
tobacco-kind-rolling = 手卷烟丝
tobacco-field-price = 价格
tobacco-field-packaging = 对应
tobacco-packaging-pack = 一盒
tobacco-packaging-carton = 一条（10 盒）
tobacco-field-per-pack = 每盒支数
tobacco-field-extras = 每月卷纸、滤嘴和烟管
tobacco-today-title = 现在
tobacco-goal-title = 我的目标
tobacco-field-count = 用量
tobacco-unit-cigarettes-day = 支/天
tobacco-unit-packs-day = 盒/天
tobacco-unit-cigarettes-week = 支/周
tobacco-unit-packs-week = 盒/周
tobacco-field-lasts = 一袋可用
tobacco-unit-days = 天
tobacco-field-goal = 我想要
tobacco-goal-same = 保持不变
tobacco-goal-stop = 戒掉
tobacco-goal-pace = 改变用量
tobacco-add-line = 添加一行
tobacco-remove-line = 删除此行
tobacco-empty = 请输入您的用量和价格：这里将显示花费。
tobacco-saving = 节省
tobacco-extra-cost = 额外支出
tobacco-line-year = 每年 { $amount }
tobacco-note = 一年按 365 天计算，一个月为一年的十二分之一。卷纸、滤嘴和烟管随用量变化：烟草减半，卷纸也减半。
tobacco-invalid-price = 请输入大于零的价格。
tobacco-invalid-count = 请输入 0 至 1,000 之间的数量。
tobacco-invalid-per-pack = 请输入 1 至 1,000 之间的整数每盒支数。
tobacco-invalid-lasts = 请输入大于零且不超过 1,000 天的时长。
tobacco-invalid-extras = 请输入正数金额，或留空。
tobacco-tab-vaping = 电子烟
tobacco-kind-liquid = 烟油
tobacco-kind-coils = 雾化芯
tobacco-field-duration = 每次购买可用
tobacco-vaping-hint = 还没有使用电子烟？将“现在”留空，只填写您的目标。
tobacco-device-title = 初始购买
tobacco-device-hint = 指电子烟设备本身，如果您还需要购买。它只计算一次，且不包含在下方金额中。
tobacco-payback = 初始购买 { $amount }：节省的钱将在 { $date } 收回成本。
tobacco-payback-never = 初始购买 { $amount }：节省的钱在十年内无法收回成本。
tobacco-invalid-device = 初始购买请输入正数金额，或留空。
tobacco-household = 家庭
tobacco-person = 人员 { $rank }
tobacco-field-person = 人员
tobacco-add-person = 添加人员
tobacco-remove-person = 移除此人
tobacco-remove-person-question = 移除此人也会删除其所有行。要继续吗？
tobacco-scope-household = 整个家庭
tobacco-field-scope = 结果范围
tobacco-people-title = 每人一年的花费
tobacco-add-rise = 添加涨价
tobacco-field-from = 自
tobacco-field-new-price = 新价格
tobacco-remove-rise = 删除此次涨价
tobacco-spread-rise = 应用到其他行
tobacco-spread-rise-hint = 对该选项卡中的其他行，在同一日期应用相同的百分比。
tobacco-yearly-rise = 此后假定的每年涨幅
tobacco-rise-effect = 到 { $year } 年 12 月 31 日为 { $rest }，全年为 { $full }。
tobacco-rise-total = { $year } 年的全部涨价：到 12 月 31 日为 { $rest }，全年为 { $full }。
tobacco-same-budget = 要保持相同预算：{ $value } { $unit }。
tobacco-same-budget-lasts = 要保持相同预算，每次购买应使用 { $value } 天。
tobacco-invalid-rise = 请输入有效日期，且每天只能有一次涨价。
tobacco-invalid-yearly-rise = 请输入 0 至 100 之间的百分比。
tobacco-chart-title = 随时间累计的花费
tobacco-chart-hint = 支出从分析当天起累计，包括涨价和初始购买。
tobacco-field-start = 分析日期
tobacco-legend-today = 如果保持现状
tobacco-legend-goal = 按我的目标
tobacco-headline-saved = { $years }后，按您的目标：节省 { $amount }。
tobacco-headline-more = { $years }后，按您的目标：多花 { $amount }。
tobacco-headline-spent = { $years }后，如果保持不变：花费 { $amount }。
tobacco-since = 自 { $date } 起：如果您坚持目标，已节省 { $amount }。
tobacco-invalid-start = 分析日期请输入 2000 年至 2100 年之间的日期。
tobacco-open = 打开分析…
tobacco-save = 保存分析…
tobacco-file-filter = 烟草与电子烟分析
tobacco-replace-question = 打开此分析将替换窗口中已输入的内容。要继续吗？
tobacco-file-saved = 已保存分析：{ $file }
tobacco-file-opened = 已打开分析：{ $file }
tobacco-file-not-study = 此文件不是 Radinus“烟草与电子烟”分析。
tobacco-file-too-recent = 此分析来自更新版本的 Radinus：请更新 Radinus 后再打开。
tobacco-pace-lasts = 每 { $value } 天购买一次
tobacco-report-lines = 您的用量
tobacco-report-rises = 涨价
tobacco-report-note = 根据您的数字和价格计算得出，并非承诺。

menu-tools-regular = 我的固定支出

window-regular-title = 我的固定支出

regular-accounts-hint = 勾选要分析的账户。您自己账户之间的转账不是支出：不计入。
regular-history = 分析的历史记录
regular-months = { $months } 个月
regular-history-hint = 二十五个月足以看到每年一次的付款出现两次。
regular-short = 这些账户的历史记录不足一年：无法识别每年一次的支出。
regular-none = 未发现固定支出。请勾选其他账户，或自行添加支出。
regular-no-account = 请至少勾选一个账户。
regular-table-title = 自动流出的钱
regular-table-hint = 请为每项支出归类：只有您知道是否可以没有它。单击名称可查看其付款。
regular-column-name = 支出
regular-column-amount = 金额
regular-column-family = 归类
regular-column-choice = 我的选择
regular-rhythm-weekly = 每周
regular-rhythm-monthly = 每月
regular-rhythm-two-months = 每两个月
regular-rhythm-quarterly = 每季度
regular-rhythm-half-yearly = 每半年
regular-rhythm-yearly = 每年
regular-family-none = 待归类
regular-family-stop = 可以不要
regular-family-cheaper = 可以少付
regular-family-fixed = 暂时无法改变
regular-stop = 我要停止
regular-hoped = 期望价格
regular-variable = 平均
regular-next = 下次约在 { $date }
regular-stopped = 已停止？最后一次付款：{ $date }
regular-periodic = 已是定期交易
regular-hide = 从列表中移除
regular-hidden = 已移除的行：{ $count }
regular-restore-all = 全部恢复
regular-add = 添加支出
regular-manual = 由您添加
regular-manual-name = 支出名称
regular-total = 合计
regular-monthly = 每月 { $amount }
regular-invalid-amount = 请输入大于零的金额。
regular-headline = 按您的选择：每月节省 { $month }，每年 { $year }。
regular-headline-more = 按您的选择：每月多花 { $month }，每年 { $year }。
regular-headline-none = 请先归类您的支出，再指定要停止或少付的项目。
regular-chart-title = 过去一年与未来一年
regular-chart-hint = 左侧：逐日实际已付的金额。右侧：未来一年的花费，分别为不作选择和按您的选择。
regular-legend-past = 已付
regular-legend-goal = 按我的选择
regular-payments-title = “{ $name }”的付款
regular-show-study = 返回完整分析
regular-file-filter = 固定支出分析
regular-file-not-study = 此文件不是 Radinus“我的固定支出”分析。
regular-note = 一年的花费按最近一次付款金额计算；金额不固定时，按过去一年的付款计算。Radinus 不会更改任何交易。
regular-column-remove = 移除
regular-restore = 恢复
regular-bin-hint = 移除一行不会更改您的账户：它只是不再出现在此分析中。

quick-from-history = 根据历史记录推断
quick-history-question = 所选行中有些已经分类。“补全”只填充空白格。“替换”还会更改其他格，前提是历史记录中有答案。
quick-history-complete = 补全
quick-history-replace = 替换
quick-history-cell = 根据历史记录推断，尚未保存

preferences-leaf-history = 根据历史记录分类
preferences-field-history-scope = 查找范围：
preferences-history-scope-all = 所有账户
preferences-history-scope-open-first = 优先当前账户
preferences-history-scope-open-only = 仅当前账户
preferences-history-scope-help = “优先当前账户”：只有当前账户没有答案时，才查找其他账户。
preferences-field-history-doubt = 有疑问时：
preferences-history-doubt-frequent = 最常用的分类
preferences-history-doubt-recent = 最近的分类
preferences-history-doubt-nothing = 不作建议
preferences-history-doubt-help = 当同名交易曾有不同分类时如何处理。如果使用次数相同，则以最近的为准。
preferences-field-history-names = 名称相似度：
preferences-history-names-nearest = 名称相同，否则取最接近的
preferences-history-names-same = 仅名称相同
preferences-history-names-help = 比较名称时不考虑日期、数字和银行专用词语。
preferences-field-history-years = 追溯时间：
preferences-history-years-all = 全部历史记录
preferences-history-years-help = 期间以待分类交易的日期为中心，向前和向后计算，而不是从今天算起。
preferences-history-hint = 这些设置用于“交易快速分类”窗口中的“根据历史记录推断”，无论打开的是哪个数据库。
preferences-history-years-1 = 1 年
preferences-history-years-2 = 2 年
preferences-history-years-3 = 3 年
preferences-history-years-4 = 4 年
preferences-history-years-5 = 5 年

quick-deduced = 已根据历史记录分类 { $count } 笔交易。
quick-deduced-silent = { $count } 笔没有答案。
quick-deduced-nothing = 没有更改：这些行的分类已与历史记录一致。

operations-from-history = 根据历史记录推断分类
operations-history-question = 要根据历史记录对所选交易分类吗？分类将立即保存。
operations-history-many = 您选择了 { $count } 笔交易，数量较多。确定要更改它们的分类吗？更改将立即保存。

goal-hover-range = 视各月情况而定，在 { $low } 至 { $high } 之间
goal-hover-current = 按您目前的速度

charts-open = 显示图表
charts-share-spending = 钱花在哪里？
charts-share-earning = 钱从哪里来？
charts-ranking-title = 排名
charts-year-title = 全年走势
charts-show-all = 全部显示
charts-hint = 将鼠标移到图表上可读取数值。单击某个项目可在整个窗口中跟踪它。
charts-steps-title = { $kind ->
    [day] 逐日
    [week] 逐周
    [year] 逐年
   *[month] 逐月
}
charts-steps-of = { $kind ->
    [day] { $label }，逐日
    [week] { $label }，逐周
    [year] { $label }，逐年
   *[month] { $label }，逐月
}
charts-others = 其他（{ $count }）
charts-average = 平均：{ $amount }
charts-difference = 收支差额
charts-average-spending = { $kind ->
    [day] 日均支出
    [week] 周均支出
    [year] 年均支出
   *[month] 月均支出
}
charts-no-spending = 本年度没有支出。
charts-no-earning = 本年度没有收入。

window-charts-title = 图表 — { window-statistics-title }

charts-unclassified = 在图表中显示或隐藏这些交易

cube-open = 3D 视图
cube-all = 全部
cube-hint = 拖动可旋转立方体，滚动可缩放，双击可恢复初始视图。指向柱体可读取金额，单击可跟踪其所在行。
cube-nothing = 本年度没有可显示的内容。

window-cube-title = 3D 视图 — { window-statistics-title }

charts-period-title = 期间走势
charts-subject = 查看方式
charts-period-no-spending = 此期间没有支出。
charts-period-no-earning = 此期间没有收入。

window-period-charts-title = 图表 — { menu-statistics-balance-analysis }

cube-period-nothing = 此期间没有可显示的内容。

window-period-cube-title = 3D 视图 — { menu-statistics-balance-analysis }

initial-category-1 = 食品
initial-category-2 = 保险
initial-category-3 = 家居维修
initial-category-4 = 礼物
initial-category-5 = 理发
initial-category-6 = 网络费
initial-category-7 = 个人支出
initial-category-8 = 杂项
initial-category-9 = 捐赠
initial-category-10 = 日用品
initial-category-11 = 水费
initial-category-12 = 电费或燃气费
initial-category-13 = 贷款
initial-category-14 = 车辆保养
initial-category-15 = 储蓄
initial-category-16 = 燃油
initial-category-17 = 法律费用
initial-category-18 = 银行手续费
initial-category-19 = 邮费
initial-category-20 = 税款
initial-category-21 = 电脑数码
initial-category-22 = 利息
initial-category-23 = 园艺
initial-category-24 = 书籍报刊
initial-category-25 = 租车
initial-category-26 = 住房
initial-category-27 = 休闲娱乐
initial-category-28 = 家具
initial-category-29 = 医疗保险
initial-category-30 = 停车
initial-category-31 = 过路费
initial-category-32 = 抚养费
initial-category-33 = 伤残抚恤金
initial-category-34 = 退休金
initial-category-35 = 餐馆
initial-category-36 = 租金收入
initial-category-37 = 工资
initial-category-38 = 医疗
initial-category-39 = 运动
initial-category-40 = 电话费
initial-category-41 = 印花税
initial-category-42 = 交通
initial-category-43 = 度假
initial-category-44 = 宠物医疗
initial-category-45 = 服装
initial-budget-line-1 = 日常生活
initial-budget-line-2 = 保险
initial-budget-line-3 = 杂项
initial-budget-line-4 = 车辆
initial-budget-line-5 = 住房
initial-budget-line-6 = 金融
initial-budget-line-7 = 税费
initial-budget-line-8 = 休闲
initial-budget-line-9 = 收入
initial-budget-line-10 = 医疗健康
initial-payment-mode-1 = 银行卡
initial-payment-mode-2 = 支票
initial-payment-mode-3 = 现金
initial-payment-mode-4 = 自动扣款
initial-payment-mode-5 = 存款
initial-payment-mode-6 = 取现
initial-payment-mode-7 = 付款单
initial-payment-mode-8 = 转账
initial-assignment-1 = 先生
initial-assignment-2 = 太太
initial-assignment-3 = 孩子
initial-assignment-4 = 家庭
initial-assignment-5 = 房屋
initial-assignment-6 = 汽车
initial-assignment-7 = 宠物

cheque-status-1 = 尚未使用
cheque-status-2 = 已签发
cheque-status-3 = 已提交兑现
cheque-status-4 = 兑现中
cheque-status-5 = 已付款 / 已清算
cheque-status-6 = 被拒 / 未付款
cheque-status-7 = 已止付
cheque-status-8 = 已作废 / 已销毁
cheque-status-9 = 已过期
cheque-status-10 = 遗失 / 被盗
cheque-status-11 = 有争议
cheque-status-12 = 已补发
cheque-status-13 = 已退回
cheque-status-14 = 未知
cheque-status-15 = 其他

account-type-1 = 活期账户
account-type-6 = 储蓄账户
account-type-10 = 定期存款
account-type-11 = 其他

date-format = %Y-%m-%d
date-format-short = %m-%d

preferences-leaf-dates = 日期格式
preferences-field-dates = 日期：
preferences-dates-language = 按语言
preferences-dates-hint = 应用于屏幕、报告和导出的表格。您的数据库、备份和银行文件不会改变。选择 12/31/2026 时，导出的表格会写成 2026-12-31，以免混淆日和月。输入日期的字段遵循您计算机的设置。

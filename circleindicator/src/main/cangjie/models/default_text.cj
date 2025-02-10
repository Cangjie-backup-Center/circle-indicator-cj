/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*

@Component
public class DefaultText {
    var index: Int64 = 0
    @Link
    var itemIndex: Int64 = 0
    @State
    var model: MagicScrollTabsModel = MagicScrollTabsModel()

    func build() {
        Text(this.model.getTitles()[this.index]).fontSize(
            if (this.index == this.itemIndex) {
            if (this.model.getSelectedTextSize() != 0.0) {
                this.model.getSelectedTextSize()
            } else {
                this.model.getUnselectedTextSize()
            }
        } else {
            this.model.getUnselectedTextSize()
        }).fontColor(
            if (this.index == this.itemIndex) {
            this.model.getSelectedTextColor()
        } else {
            this.model.getUnselectedTextColor()
        })
    }
}

/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*

@Component
public class ColorFlipText {
    var index: Int64 = 0
    @Link
    var itemIndex: Int64 = 0
    @State
    var indicatorOffset: Float64 = 0.0
    @State
    var model: MagicScrollTabsModel = MagicScrollTabsModel()
    @State
    var method: ColorFlipTextMethod = ColorFlipTextMethod()

    func build() {
        Text(this.model.getTitles()[this.index]).fontSize(
            this.method.comFontSize(this.model, this.index, this.itemIndex, this.indicatorOffset)).fontColor(
            this.method.comFontColor(this.model, this.index, this.itemIndex, this.indicatorOffset))
    }
}

public class ColorFlipTextMethod {
    public func comFontColor(model: MagicScrollTabsModel, index: Int64, itemIndex: Int64, indicatorOffset: Float64): Color {
        let offset = indicatorOffset / model.getViewWidth()
        let textColor = model.getUnselectedTextColor()
        let selectedTextColor = model.getSelectedTextColor()
        let titles = model.getTitles()

        if (index == itemIndex
            && !((itemIndex > 0 && offset > 0.5)
            || (itemIndex < titles.size - 1 && offset < -0.5))) {
            return selectedTextColor
        } else if (itemIndex > 0 && index == itemIndex - 1 && offset > 0.5) {
            return selectedTextColor
        } else if (itemIndex < titles.size - 1 && index == itemIndex + 1 && offset < -0.5) {
            return selectedTextColor
        }
        return textColor
    }

    public func comFontSize(model: MagicScrollTabsModel, index: Int64, itemIndex: Int64, indicatorOffset: Float64): Float64 {
        let offset = indicatorOffset / model.getViewWidth()
        let textSize = model.getUnselectedTextSize()
        let selectedTextSize = model.getSelectedTextSize()
        let titles = model.getTitles()
        if (selectedTextSize != 0.0) {
            if (index == itemIndex
                && !((itemIndex > 0 && offset > 0.5)
                || (itemIndex < titles.size - 1 && offset < -0.5))) {
                return selectedTextSize
            } else if (itemIndex > 0 && index == itemIndex - 1 && offset > 0.5) {
                return selectedTextSize
            } else if (itemIndex < titles.size - 1 && index == itemIndex + 1 && offset < -0.5) {
                return selectedTextSize
            }
        }
        return textSize
    }
}

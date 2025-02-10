/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*

@Component
public class ColorGradientText {
    var index: Int64 = 0
    @State
    var indicatorOffset: Float64 = 0.0
    @Link
    var itemIndex: Int64
    @State
    var model: MagicScrollTabsModel = MagicScrollTabsModel()
    @State
    var method: ColorGradientTextMethod = ColorGradientTextMethod()

    func build() {
        Text(this.model.getTitles()[this.index]).fontSize(
            this.method.comFontSize(this.model, this.index, this.itemIndex, this.indicatorOffset)).fontColor(
            this.method.comFontColor(this.model, this.index, this.itemIndex, this.indicatorOffset))
    }
}

public class ColorGradientTextMethod {
    public func comFontColor(model: MagicScrollTabsModel, index: Int64, itemIndex: Int64, indicatorOffset: Float64): Color {
        let offset = indicatorOffset / model.getViewWidth()
        let textColor = model.getUnselectedTextColor()
        let selectedTextColor = model.getSelectedTextColor()
        let titles = model.getTitles()

        if (index == itemIndex) {
            if ((itemIndex > 0 && offset > 0.0) || (itemIndex < titles.size - 1 && offset < 0.0)) {
                return this.comHalfFontColor(textColor, selectedTextColor, abs(offset))
            }
            return selectedTextColor
        } else if (itemIndex > 0 && index == itemIndex - 1 && offset > 0.0) {
            return this.comHalfFontColor(textColor, selectedTextColor, 1.0 - abs(offset))
        } else if (itemIndex < titles.size - 1 && index == itemIndex + 1 && offset < 0.0) {
            return this.comHalfFontColor(textColor, selectedTextColor, 1.0 - abs(offset))
        }
        return textColor
    }

    public func comFontSize(model: MagicScrollTabsModel, index: Int64, itemIndex: Int64, indicatorOffset: Float64): Float64 {
        let offset = indicatorOffset / model.getViewWidth()
        let textSize = model.getUnselectedTextSize()
        let selectedTextSize = model.getSelectedTextSize()
        let titles = model.getTitles()
        if (selectedTextSize != 0.0) {
            if (index == itemIndex) {
                if ((itemIndex > 0 && offset > 0.0) || (itemIndex < titles.size - 1 && offset < 0.0)) {
                    return abs(offset) * textSize + (1.0 - abs(offset)) * selectedTextSize
                }
                return selectedTextSize
            } else if (itemIndex > 0 && index == itemIndex - 1 && offset > 0.0) {
                return abs(offset) * selectedTextSize + (1.0 - abs(offset)) * textSize
            } else if (itemIndex < titles.size - 1 && index == itemIndex + 1 && offset < 0.0) {
                return abs(offset) * selectedTextSize + (1.0 - abs(offset)) * textSize
            }
        }
        return textSize
    }

    public func comHalfFontColor(colorText: Color, selectedTextColor: Color, offset: Float64): Color {
        var textColorInt: UInt32 = colorText.toUInt32()
        var selectedTextColorInt: UInt32 = selectedTextColor.toUInt32()

        var halfFontColor: UInt32 = 0x0;

        for (i in 0..4) {
            let textComponent = (textColorInt >> (i * 8)) & 0xFF;
            let selectedComponent = (selectedTextColorInt >> (i * 8)) & 0xFF;
            let halfComponent = UInt32(floor(Float64(selectedComponent) * (1.0 - offset)) + floor(
                    Float64(textComponent) * offset));
            halfFontColor += (halfComponent << UInt32(i * 8))
        }

        return Color(halfFontColor)
    }
}

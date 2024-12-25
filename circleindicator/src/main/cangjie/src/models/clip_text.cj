/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*

@Component
public class ClipText {
    var index: Int64 = 0
    @Link
    @Watch[rectChange]
    var itemIndex: Int64 = 0
    @State
    @Watch[rectChange]
    var indicatorOffset: Float64 = 0.0
    @State
    @Watch[rectChange]
    var model: MagicScrollTabsModel = MagicScrollTabsModel()
    @State
    var method: ClipTextMethod = ClipTextMethod()
    @State
    var rect: RectShape = RectShape(
        width: 0.percent,
        height: 100.percent
    )

    func rectChange() {
        this.rect = RectShape(
            width: (this.method.clipFontWidth(this.model, this.index, this.itemIndex, false, this.indicatorOffset)).
                percent,
            height: 100.percent
        )
    }

    func build() {
        Stack() {
            Text(this.model.getTitles()[this.index]).fontSize(
                if (this.index == this.itemIndex) {
                if (this.model.getSelectedTextSize() != 0.0) {
                    this.model.getSelectedTextSize()
                } else {
                    this.model.getUnselectedTextSize()
                }
            } else {
                this.model.getUnselectedTextSize()
            }).fontColor(this.method.clipFontColor(this.model, this.index, this.itemIndex, true, this.indicatorOffset))
            Text(this.model.getTitles()[this.index]).fontSize(
                if (this.index == this.itemIndex) {
                if (this.model.getSelectedTextSize() != 0.0) {
                    this.model.getSelectedTextSize()
                } else {
                    this.model.getUnselectedTextSize()
                }
            } else {
                this.model.getUnselectedTextSize()
            }).fontColor(this.method.clipFontColor(this.model, this.index, this.itemIndex, true, this.indicatorOffset)).
                clip(this.rect)
        }
    }
}

public class ClipTextMethod {
    public func clipFontColor(model: MagicScrollTabsModel, index: Int64, itemIndex: Int64, isBack: Bool,
        indicatorOffset: Float64): Color {
        let offset = indicatorOffset
        let titles = model.getTitles()
        let textColor = model.getUnselectedTextColor()
        let selectedTextColor = model.getSelectedTextColor()

        if (index == itemIndex) {
            if (isBack) {
                if (itemIndex <= titles.size - 1 && offset <= 0.0) {
                    return selectedTextColor
                }
            } else {
                if (itemIndex <= titles.size - 1 && offset <= 0.0) {
                    return textColor
                }
                return selectedTextColor
            }
        } else if (itemIndex > 0 && index == itemIndex - 1 && offset > 0.0 && isBack) {
            return selectedTextColor
        } else if (itemIndex < titles.size - 1 && index == itemIndex + 1 && offset < 0.0 && !isBack) {
            return selectedTextColor
        }
        return textColor
    }

    public func clipFontWidth(model: MagicScrollTabsModel, index: Int64, itemIndex: Int64, isBack: Bool,
        indicatorOffset: Float64): Float64 {
        let offset = indicatorOffset / model.getViewWidth()
        let titles = model.getTitles()

        if (index == itemIndex && !isBack) {
            if (itemIndex < titles.size - 1 && offset < 0.0) {
                return -offset * 100.0
            } else if (itemIndex > 0 && offset > 0.0) {
                return (1.0 - offset) * 100.0
            }
        } else if (itemIndex > 0 && index == itemIndex - 1 && offset > 0.0 && !isBack) {
            if (itemIndex > 0 && offset > 0.0) {
                return (1.0 - offset) * 100.0
            }
        } else if (itemIndex < titles.size - 1 && index == itemIndex + 1 && offset < 0.0 && !isBack) {
            return -offset * 100.0
        }
        return 100.0
    }
}

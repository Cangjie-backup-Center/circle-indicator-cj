/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.magicscrolltabsindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class MagicSampleDefault5 {
  private var initData: Array<String>
    = ["CUPCAKE", "DONUT", "ECLAIR", "GINGERBREAD", "HONEYCOMB", "ICE_CREAM_SANDWICH", "JELLY_BEAN", "KITKAT", "LOLLIPOP", "M", "NOUGAT"]
  private var controller: TabsController = TabsController()
  @State var model: MagicScrollTabsModel = MagicScrollTabsModel().setController(this.controller)
  @State var index: Int64 = 0

  @Builder
   func SquareText(idx: Int64) {
       Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
          Text(this.initData[idx]).fontSize(20).textAlign(TextAlign.Center)
        }.height(100.percent).width(100.percent)
        .padding(15)
  }

  @Builder
    func TabContentSimple(idx: Int64) {
    TabContent() {
      this.SquareText(idx)
    }
  }

  protected override func aboutToAppear():Unit {

    this.model
      .setWidth(px2vp(lpx2px(720.lpx).getOrThrow().value.px).getOrThrow().value)
      .setTitles(this.initData)
      .setUnselectedTextSize(12.0)
      .setBackgroundColor(Color.WHITE)
      .setSelectedTextColor(Color(0xf57c00))
      .setUnselectedTextColor(Color(0x616161))
      .setSelectedTextSize(16.0)
      .setDividerWidthMode(DividerWidthMode.MODE_MATCH_EDGE)
      .setStrokeWidth(1.0)
      .setYOffset(-1.0)
      .setIndicatorColors(Color(0xf57c00))
      .setScrollPivotX(0.8)
      .setTitleMode(TitleMode.COLOR_GRADIENT)
      .setHorizontalPadding(10.0)
      .setCursorType(TabCursorType.LINE)
      .setFillColor(Color.WHITE)
  }

  func build() {
    Column(5) {
      MagicScrollTabsIndicator( index: this.index, model: this.model, titles: this.initData )
      Tabs( this.controller , Int32(this.index)) {
        this.TabContentSimple(0)
        this.TabContentSimple(1)
        this.TabContentSimple(2)
        this.TabContentSimple(3)
        this.TabContentSimple(4)
        this.TabContentSimple(5)
        this.TabContentSimple(6)
        this.TabContentSimple(7)
        this.TabContentSimple(8)
        this.TabContentSimple(9)
        this.TabContentSimple(10)
      }
      .width(100.percent)
      .height(80.percent)
      .onChange({index=>
        this.index = Int64(index)
      })
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, index)

      })
    }
    .width(100.percent)
    .height(100.percent)
    .backgroundColor(Color(0xeeeeee))
  }
}

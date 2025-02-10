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
public class MagicSampleDefault8 {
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
      .setUnselectedTextSize(14.0)
      .setSelectedTextSize(16.0)
      .setBackgroundColor(Color(0xfafafa))
      .setSelectedTextColor(Color.BLACK)
      .setUnselectedTextColor(Color(0x616161))
      .setTitleMode(TitleMode.COLOR_GRADIENT)
      .setMaxCircleRadius(6.0)
      .setMinCircleRadius(4.0)
      .setHorizontalPadding(10.0)
      .setCursorType(TabCursorType.BEZIER)
      .setIndicatorColors([Color(0xff4a42), Color(0xfcde64), Color(0x73e8f4), Color(0x76b0ff), Color(0xc683fe)])
      .setFillColor(Color(0xfafafa))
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

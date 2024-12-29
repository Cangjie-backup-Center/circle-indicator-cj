/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.springscrolltabsindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder
import std.sync.{Timer}
import std.time.*

@Entry
@Component
public class SpringSampleDefault {
  private var initData: Array<String> = ["1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16"]
  private var controller: TabsController = TabsController()
  @State var model: SpringScrollTabsModel = SpringScrollTabsModel().setController(this.controller)
  @State var itemIndex: Int64 = 2
  @State var isShow: Bool = false

  @Builder
  func SquareText(index: Int64) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
        Text("${this.initData[index]}界面加载完毕").fontSize(20).textAlign(TextAlign.Center)
    }.height(100.percent).width(100.percent)
    .padding(15)
  }

  @Builder
  func TabContentSimple(index: Int64) {
    TabContent() {
      this.SquareText(index)
    }
  }
protected override func aboutToAppear(): Unit {
    this.model
       .setHeight(50.0)
      .setUnselectTextSize(14.0)
      .setSelectedTextSize(20.0)
      .setUnselectTextColor(Color(0x000000))
      .setSelectedTextColor(Color(0xf8f8f8))
      .setMaxRadiusPercent(0.8)
      .setMinRadiusPercent(0.2)
  }

  func build() {
    Column( 5 ) {
      SpringScrollTabsIndicator( itemIndex: this.itemIndex, model: this.model, titles: this.initData )
      Tabs(this.controller, Int32(this.itemIndex) ) {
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
        this.TabContentSimple(11)
        this.TabContentSimple(12)
        this.TabContentSimple(13)
        this.TabContentSimple(14)
        this.TabContentSimple(15)
      }
      .width(100.percent)
      .height(60.percent)
      .onChange({index =>
        this.itemIndex = Int64(index)
      })
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, itemIndex)
      })
    }
    .width(100.percent)
    .height(100.percent)
    .backgroundColor(Color(0xeeeeee))
  }
}

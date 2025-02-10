/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.capsulefixtabsindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class CapsuleFixTabsIndicatorDefault {
  private var controller: TabsController =  TabsController()
  @State var model: CapsuleFixTabsModel = CapsuleFixTabsModel()
  @State var index: Int64 = 0

  protected override func aboutToAppear(): Unit {
    this.model
        .setController(this.controller)
        .setSelectedTextColor(Color(0xffffff))
        .setUnselectedTextColor(Color(0xd7674e))
        .setFillColor(Color(0xa7271c))
        .setWidth(250.0)
        .setUnselectedTextSize(17.0)
        .setSelectedTextSize(17.0)
        .setBackgroundColor(Color(0xdddddd))
  }

  func build() {
    Column() {
      CapsuleFixTabsIndicator( itemIndex: this.index, model: this.model, titles: ["KITKAT", "NOUGAT", "DONUT"] )

      Tabs(this.controller, Int32(this.index) ) {
        TabContent() {
          Image(@r(app.media.p1))
        }

        TabContent() {
          Image(@r(app.media.p2))
        }

        TabContent() {
          Image(@r(app.media.p3))
        }

      }
      .width(100.percent)
      .height(100.percent)
      .onChange({index =>
        this.index = Int64(index)
      })
      .barWidth(0)
      .barHeight(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
      .backgroundColor(Color(0xaaaaaa))
    }
    .width(100.percent)
    .height(100.percent)
  }
}


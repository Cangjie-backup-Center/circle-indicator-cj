/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.lineindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r

@Entry
@Component
class  LineIndicatorCustom {
  private var controller: TabsController =  TabsController()
  @State var model: LineModel =  LineModel(this.controller)
  @State var index: Int32 = 0

  protected override func aboutToAppear(): Unit {
    this.model
      .setSelectedColor(Color(0xf55e5b))
      .setUnselectedColor(Color(0x838383))
      .setMargin(8.0)
      .setStrokeWidth(5.0)
      .setHeight(40.0)
  }

  func build() {
    Column() {
      Tabs(this.controller, this.index) {
        TabContent() {
          Image(@r(app.media.p1))
        }

        TabContent() {
          Image(@r(app.media.p2))
        }

        TabContent() {
          Image(@r(app.media.p3))
        }

        TabContent() {
          Image(@r(app.media.p4))
        }

      }
      .width(100.percent)
      .height(95.percent)
      .onChange({index: Int32 =>
        this.index = index
      })
      .barWidth(0)
      .barHeight(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })

      LineIndicator( itemIndex: this.index, model: this.model, count: 4 )

    }
    .width(100.percent)
    .height(100.percent)
  }
}
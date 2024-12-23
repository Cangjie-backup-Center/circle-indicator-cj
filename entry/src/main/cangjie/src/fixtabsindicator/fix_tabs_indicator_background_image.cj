/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.fixtabsindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class FixTabsIndicatorBgImage {
  private var controller: TabsController = TabsController()
  @State var model: FixTabsModel = FixTabsModel().setController(this.controller)
  @State var index: Int64 = 0

  protected override func aboutToAppear(): Unit {
    this.model
      .setCursorType(CursorType.Block)
      .setCursorColor(Color(0x878787))
      .setCursorRadius(10.0)
      .setCursorImage(@r(app.media.slide))
      .setCursorText('Yeah!')
      .setBgHeightPercent(75.percent)
      .setChangeListener({index: Int64 =>
        Hilog.error(0,"","改变了 - ${index}")
      })
      .setClickListener({index: Int64 =>
        Hilog.error(0,"","改变了 - ${index}")
      })
  }

  func build() {
    Column() {
      FixTabsIndicator( itemIndex: this.index, model: this.model, titles: ['主页0', '主页1', '主页2', '主页3'] )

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

        TabContent() {
          Image(@r(app.media.p4))
        }

      }
      .width(100.percent)
      .height(100.percent)
      .onChange({index=>
        this.index = Int64(index)
      })
      .barWidth(0)
      .barHeight(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
    }
    .width(100.percent)
    .height(100.percent)
  }
}
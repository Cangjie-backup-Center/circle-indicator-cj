/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.bottomtabsindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r

@Entry
@Component
class BottomTabIndicatorDefault {
  private var controller: TabsController = TabsController()
  @State var model: BottomTabsModel = BottomTabsModel(this.controller)
  @State var index: Int64 = 0
  private var data: Array<TabIcon> = []

  protected override func aboutToAppear(): Unit {
    let data1: TabIcon = TabIcon(
      text: "NOUGAT",
      selectIcon: @r(app.media.icon),
      normalIcon: @r(app.media.icon)
    )

    let data2: TabIcon = TabIcon(
      text: "DONUT",
      selectIcon: @r(app.media.icon),
      normalIcon: @r(app.media.icon)
    );
    let data3: TabIcon = TabIcon(
      text: "ECLAIR",
      selectIcon: @r(app.media.icon),
      normalIcon: @r(app.media.icon)
    );
    let data4: TabIcon = TabIcon(
      text: "KITKAT",
      selectIcon: @r(app.media.icon),
      normalIcon: @r(app.media.icon)
    );
    this.data = [data1, data2, data3, data4]
    this.model
      .setIconsScale(true)
      .setBackgroundColor(Color.BLACK)
      .setSelectedTextColor(Color.WHITE)
      .setUnselectedTextColor(Color(0xcfcfcf))
      .setHeight(75.0)
    }

    func build() {
        Column() {
            Tabs(this.controller, Int32(this.index)) {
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
            .height(90.percent)
            .onChange({index =>
                this.index = Int64(index)
            })
            .barWidth(0)
            .barHeight(0)
            .onTouch({event: TouchEvent =>
                this.model.notifyTouch(event, this.index)
            })

            Stack() {
                BottomTabsIndicator( itemIndex: this.index, model: this.model, titles: this.data )
            }
            .width(100.percent)
            .backgroundColor(Color.BLACK)
        }
    .width(100.percent)
    .height(100.percent)
    }
}
/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.bottomtabsindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.hilog.Hilog

@Entry
@Component
class BottomTabIndicatorCenterView {
    private var controller: TabsController = TabsController()
    @State var model: BottomTabsModel = BottomTabsModel(this.controller)
    @State var index: Int64 = 0
    private var data: Array<TabIcon> = []

    protected override func aboutToAppear(): Unit {
        var colorG: ColorGradient = ColorGradient(Color.RED,Color.GREEN,100)

        let data1: TabIcon = TabIcon(
            text: '主页',
            selectIcon: @r(app.media.tabbar_home_selected),
            normalIcon: @r(app.media.tabbar_home)
          )

        let data2: TabIcon = TabIcon(
            text: '消息',
            selectIcon: @r(app.media.tabbar_message_center_selected),
            normalIcon: @r(app.media.tabbar_message_center)
          )
        let data3: TabIcon = TabIcon(
            text: '发现',
            selectIcon: @r(app.media.tabbar_discover_selected),
            normalIcon: @r(app.media.tabbar_discover)
          )
        let data4: TabIcon = TabIcon(
            text: '我',
            selectIcon: @r(app.media.tabbar_profile_selected),
            normalIcon: @r(app.media.tabbar_profile)
          )
        this.data = [data1, data2, data3, data4]

        this.model
          .setChangeListener({index: Int64 =>
            Hilog.error(0,"","改变了--- ${index}")
          })
          .setClickListener({index: Int64 =>
            Hilog.error(0,"","点击了--- ${index}")
          })
          .setCenterClickListener({ =>
            Hilog.error(0,"","点击了中间的图片");
          })
          .setCenterImage(@r(app.media.add), 50.0, 50.0)
          .setIconsScale(false)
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
            .onChange({index=>
                this.index = Int64(index)
            })
            .barWidth(0)
            .barHeight(0)
            .onTouch({event: TouchEvent =>
                this.model.notifyTouch(event, Int64(this.index))
            })

            BottomTabsIndicator( itemIndex: this.index, model: this.model, titles: this.data )

        }
        .width(100.percent)
        .height(100.percent)
    }
}
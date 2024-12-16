/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.bannerindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r

@Entry
@Component
class BannerSampleStyled {
    var swiperController: SwiperController = SwiperController()
    var model: BannerModel =  BannerModel(this.swiperController)
    @State
    var index: Int32 = 0
    @State
    var count: Int32 = 4
    protected override func aboutToAppear(): Unit {
        this.model
            .setColor(Color(0xFFCC0000))
            .setBackgroundColor(Color(0xFFCCCCCC))
            .setFadeDelay(1000)
            .setFadeLength(1000)
            .setHeight(4.0)
    }
    func build() {
    Flex(FlexParams (direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center) ) {
      Swiper(this.swiperController) {
        Image(@r(app.media.p1))
          .objectFit(ImageFit.Cover)
          .width(100.percent)
          .height(440.lpx)

        Image(@r(app.media.p2))
          .objectFit(ImageFit.Cover)
          .width(100.percent)
          .height(440.lpx)

        Image(@r(app.media.p3))
          .objectFit(ImageFit.Cover)
          .width(100.percent)
          .height(440.lpx)

        Image(@r(app.media.p4))
          .objectFit(ImageFit.Cover)
          .width(100.percent)
          .height(440.lpx)
      }
      .loop(true)
      .indicator(false)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
      .onChange({index: Int32 =>
        this.index = index
      })

      BannerIndicator(count: this.count, flingIndex: this.index, model: this.model )
    }
    .width(100.percent)
    .height(100.percent)
    }
}
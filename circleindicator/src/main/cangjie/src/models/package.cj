/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

internal import ohos.base.Length
internal import ohos.base.Color
internal import ohos.base.LengthType
internal import ohos.component.TouchEvent
internal import ohos.component.SwiperController
internal import ohos.component.TabsController
internal import ohos.component.px2vp

internal import ohos.hilog.Hilog
internal import ohos.display.getDefaultDisplaySync
internal import ohos.display.Display
internal import std.collection.ArrayList

internal import ohos.base.CJResource


extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}
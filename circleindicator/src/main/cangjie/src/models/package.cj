/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
internal import ohos.hilog.*
internal import ohos.display.*


extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}
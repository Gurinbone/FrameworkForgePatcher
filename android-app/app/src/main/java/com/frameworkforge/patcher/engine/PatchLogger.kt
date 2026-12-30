package com.frameworkforge.patcher.engine

interface PatchLogger {
    fun log(message: String)
    fun progress(percent: Int, stage: String)
}

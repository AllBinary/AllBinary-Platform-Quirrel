/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.renderer

::EmulatorCustomRenderer <- class(::JObject) {
    static jclassname = "EmulatorCustomRenderer";
    static jpackage = "org.allbinary.graphics.opengles.renderer";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    renderStrings = null;

    function initFields_EmulatorCustomRenderer() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.renderStrings = ::RendererStrings.getInstance_0();
    }

    function jinit_EmulatorCustomRenderer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmulatorCustomRenderer();
        return this;
    }
    

    function onSurfaceCreated_2(gl, eglConfig) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.renderStrings.ON_SURFACE_CREATED);
        local initEmulatorFactory = ::InitEmulatorFactory.getInstance_0();
        if (!initEmulatorFactory.isInitEmulator_0()) {
            try {
                local WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization";
                while (!initEmulatorFactory.isInitEmulator_0()) {
                    ::PreLogUtil.put_3(WAIT_FOR_EMULATOR, this, this.renderStrings.ON_SURFACE_CREATED);
                    ::Thread.sleep_1(180);
                }
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
                } else {
                    throw jcaught0;
                }
            }
        }
    }
}



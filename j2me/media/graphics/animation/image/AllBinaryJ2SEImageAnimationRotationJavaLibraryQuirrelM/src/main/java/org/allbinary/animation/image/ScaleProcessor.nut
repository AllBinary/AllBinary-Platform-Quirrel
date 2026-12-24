/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.animation.image

::ScaleProcessor <- class(::ScaleBaseProcessor) {
    static jclassname = "ScaleProcessor";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScaleProcessor"];
    logUtil = null;
    commonStrings = null;
    imageScaleUtil = null;

    function initFields_ScaleProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.imageScaleUtil = ::ImageScaleUtil.getInstance_0();
    }

    function jinit_ScaleProcessor_0() {
        if (::ScaleProcessor.jclinitstate[0] != 3) ::jclinit(::ScaleProcessor);
        ::ScaleBaseProcessor.jinit_ScaleBaseProcessor_0.call(this);
        this.initFields_ScaleProcessor();
        return this;
    }
    function staticGet_instanceC() {
        if (::ScaleProcessor.jclinitstate[0] != 3) {
            ::jclinit(::ScaleProcessor);
            if (!("ScaleProcessor.instanceC" in ::jstatic)) {
                ::jstatic["ScaleProcessor.instanceC"] <- null;
                ::jstatic["ScaleProcessor.instanceC"] <- ::ScaleProcessor().jinit_ScaleProcessor_0();
            }
        }
        return ::jstatic["ScaleProcessor.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::ScaleProcessor.jclinitstate[0] != 3) ::jclinit(::ScaleProcessor);
        ::jstatic["ScaleProcessor.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScaleProcessor, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::ScaleProcessor.staticGet_instanceC();
    }
    

    function update_8(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) {
        try {
            this.imageScaleUtil.scale2_8(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            } else {
                throw jcaught0;
            }
        }
    }
}



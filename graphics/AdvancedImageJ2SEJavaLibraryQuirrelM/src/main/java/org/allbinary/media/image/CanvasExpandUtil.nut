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
// package org.allbinary.media.image

::CanvasExpandUtil <- class(::JObject) {
    static jclassname = "CanvasExpandUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "CanvasExpandUtil"];
    logUtil = null;
    stringUtil = null;

    function initFields_CanvasExpandUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
    }

    function jinit_CanvasExpandUtil_0() {
        if (::CanvasExpandUtil.jclinitstate[0] != 3) ::jclinit(::CanvasExpandUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CanvasExpandUtil();
        return this;
    }
    function staticGet_instance() {
        if (::CanvasExpandUtil.jclinitstate[0] != 3) {
            ::jclinit(::CanvasExpandUtil);
            if (!("CanvasExpandUtil.instance" in ::jstatic)) {
                ::jstatic["CanvasExpandUtil.instance"] <- null;
                ::jstatic["CanvasExpandUtil.instance"] <- ::CanvasExpandUtil().jinit_CanvasExpandUtil_0();
            }
        }
        return ::jstatic["CanvasExpandUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::CanvasExpandUtil.jclinitstate[0] != 3) ::jclinit(::CanvasExpandUtil);
        ::jstatic["CanvasExpandUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CanvasExpandUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CanvasExpandUtil.staticGet_instance();
    }
    

    function process_4(imageProcessorInput, increaseX, increaseY, visitor) {
        local imageUtil = ::ImageUtil.getInstance_0();
        local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
        local subBufferedImageArray = ::jnewarray(bufferedImageArray.len(), null);
        local size = bufferedImageArray.len();
        local bufferedImage = null;
        for (local index = 0; (index < size); index++) {
            bufferedImage = bufferedImageArray[index];
            subBufferedImageArray[index] = imageUtil.createBufferedImage_4(bufferedImage, ::jint(bufferedImage.getWidth_0() + increaseX), ::jint(bufferedImage.getHeight_0() + increaseY), false);
            visitor.visit_3(subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index);
        }
    }
}



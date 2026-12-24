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

::CanvasTrimUtil <- class(::JObject) {
    static jclassname = "CanvasTrimUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "CanvasTrimUtil"];
    logUtil = null;
    stringUtil = null;

    function initFields_CanvasTrimUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
    }

    function jinit_CanvasTrimUtil_0() {
        if (::CanvasTrimUtil.jclinitstate[0] != 3) ::jclinit(::CanvasTrimUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CanvasTrimUtil();
        return this;
    }
    function staticGet_instance() {
        if (::CanvasTrimUtil.jclinitstate[0] != 3) {
            ::jclinit(::CanvasTrimUtil);
            if (!("CanvasTrimUtil.instance" in ::jstatic)) {
                ::jstatic["CanvasTrimUtil.instance"] <- null;
                ::jstatic["CanvasTrimUtil.instance"] <- ::CanvasTrimUtil().jinit_CanvasTrimUtil_0();
            }
        }
        return ::jstatic["CanvasTrimUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::CanvasTrimUtil.jclinitstate[0] != 3) ::jclinit(::CanvasTrimUtil);
        ::jstatic["CanvasTrimUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CanvasTrimUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CanvasTrimUtil.staticGet_instance();
    }
    

    function process_6(imageProcessorInput, cutCanvasFromLeftReduction, cutCanvasFromTopReduction, cutCanvasFromRightReduction, cutCanvasFromBottomReduction, visitor) {
        local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
        local subBufferedImageArray = ::jnewarray(bufferedImageArray.len(), null);
        local size = bufferedImageArray.len();
        local bufferedImage = null;
        for (local index = 0; (index < size); index++) {
            bufferedImage = bufferedImageArray[index];
            subBufferedImageArray[index] = bufferedImage.getSubimage_4(cutCanvasFromLeftReduction, cutCanvasFromTopReduction, ((bufferedImage.getWidth_0() - cutCanvasFromLeftReduction) - cutCanvasFromRightReduction), ((bufferedImage.getHeight_0() - cutCanvasFromTopReduction) - cutCanvasFromBottomReduction));
            visitor.visit_3(subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index);
        }
    }
}



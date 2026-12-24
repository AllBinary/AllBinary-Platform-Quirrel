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

::ImageArrayRotationUtil <- class(::JObject) {
    static jclassname = "ImageArrayRotationUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageArrayRotationUtil"];
    logUtil = null;
    commonStrings = null;
    TOTAL_ANGLE = null;

    function initFields_ImageArrayRotationUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.TOTAL_ANGLE = "totalAngle: ";
    }

    function jinit_ImageArrayRotationUtil_0() {
        if (::ImageArrayRotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageArrayRotationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageArrayRotationUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ImageArrayRotationUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageArrayRotationUtil);
            if (!("ImageArrayRotationUtil.instance" in ::jstatic)) {
                ::jstatic["ImageArrayRotationUtil.instance"] <- null;
                ::jstatic["ImageArrayRotationUtil.instance"] <- ::ImageArrayRotationUtil().jinit_ImageArrayRotationUtil_0();
            }
        }
        return ::jstatic["ImageArrayRotationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageArrayRotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageArrayRotationUtil);
        ::jstatic["ImageArrayRotationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageArrayRotationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageArrayRotationUtil.staticGet_instance();
    }
    

    function process_3(imageProcessorInput, input, visitor) {
        local totalAngle = null;
        if ((input == this.commonStrings.UP)) {
            totalAngle = ::Integer.valueOf_1(::jint(-90));
        } else if ((input == this.commonStrings.DOWN)) {
            totalAngle = ::Integer.valueOf_1(90);
        } else {
            totalAngle = ::Integer.valueOf_1(input);
        }
        local generatedBufferedImage = null;
        local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
        for (local index = 0; (index < bufferedImageArray.len()); index++) {
            this.logUtil.putF_3((this.TOTAL_ANGLE + ::jstr(totalAngle)), this, this.commonStrings.RUN);
            generatedBufferedImage = ::ImageJ2SERotationUtil.getInstance_0().getRotatedImage_2(bufferedImageArray[index], ::jcall(totalAngle, "intValue_0"));
            visitor.visit_3(generatedBufferedImage, input, index);
        }
    }
}



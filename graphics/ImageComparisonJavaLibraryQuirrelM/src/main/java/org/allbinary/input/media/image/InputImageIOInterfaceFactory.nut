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
// package org.allbinary.input.media.image

::InputImageIOInterfaceFactory <- class(::JObject) {
    static jclassname = "InputImageIOInterfaceFactory";
    static jpackage = "org.allbinary.input.media.image";
    static jinterfaces = " ";

    function initFields_InputImageIOInterfaceFactory() {
    }
    

    function jinit_InputImageIOInterfaceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputImageIOInterfaceFactory();
        return this;
    }
    

    function getInstance_1(imageType) {
        if ((imageType == ::InputImageType.staticGet_CAPTURE())) {
            return ::CapturedImageInputOutput().jinit_CapturedImageInputOutput_0();
        } else if ((imageType == ::InputImageType.staticGet_COMPARISON())) {
            return ::ComparisonImageInputOutput().jinit_ComparisonImageInputOutput_0();
        } else if ((imageType == ::InputImageType.staticGet_MOTION())) {
            return ::MotionRectanglesImageInputOutput().jinit_MotionRectanglesImageInputOutput_0();
        } else {
            throw ::Exception().jinit_Exception_1(("No ImageIOInterface for: " + ::jcall(imageType, "toString_0")));
        }
    }
}



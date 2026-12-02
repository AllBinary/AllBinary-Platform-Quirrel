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
// package org.allbinary.game.canvas

::ABToGBUtil <- class(::JObject) {
    static jclassname = "ABToGBUtil";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    abCanvas = null;
    allBinaryGameLayerManager = null;

    function initFields_ABToGBUtil() {
        this.abCanvas = ::NullCanvas.staticGet_NULL_CANVAS();
        this.allBinaryGameLayerManager = ::AllBinaryGameLayerManager.getNullInstance_0();
    }

    function jinit_ABToGBUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ABToGBUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("ABToGBUtil.instance" in ::jstatic)) {
            ::jstatic["ABToGBUtil.instance"] <- null;
            ::jstatic["ABToGBUtil.instance"] <- ::ABToGBUtil().jinit_ABToGBUtil_0();
        }
        return ::jstatic["ABToGBUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ABToGBUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ABToGBUtil.staticGet_instance();
    }
}



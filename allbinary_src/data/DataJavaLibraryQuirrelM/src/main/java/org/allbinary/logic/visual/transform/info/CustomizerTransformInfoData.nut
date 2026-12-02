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
// package org.allbinary.logic.visual.transform.info

::CustomizerTransformInfoData <- class(::JObject) {
    static jclassname = "CustomizerTransformInfoData";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";

    function initFields_CustomizerTransformInfoData() {
    }
    function staticGet_NAME() {
        if (!("CustomizerTransformInfoData.NAME" in ::jstatic)) {
            ::jstatic["CustomizerTransformInfoData.NAME"] <- null;
            ::jstatic["CustomizerTransformInfoData.NAME"] <- "CUSTOMIZER_TRANSFORM_INFO_NAME";
        }
        return ::jstatic["CustomizerTransformInfoData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["CustomizerTransformInfoData.NAME"] <- value;
        return value;
    };
    

    function jinit_CustomizerTransformInfoData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomizerTransformInfoData();
        return this;
    }
}



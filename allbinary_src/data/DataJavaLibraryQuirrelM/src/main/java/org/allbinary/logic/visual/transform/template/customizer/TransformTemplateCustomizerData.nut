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
// package org.allbinary.logic.visual.transform.template.customizer

::TransformTemplateCustomizerData <- class(::JObject) {
    static jclassname = "TransformTemplateCustomizerData";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer";
    static jinterfaces = " ";

    function initFields_TransformTemplateCustomizerData() {
    }
    function staticGet_NAME() {
        if (!("TransformTemplateCustomizerData.NAME" in ::jstatic)) {
            ::jstatic["TransformTemplateCustomizerData.NAME"] <- null;
            ::jstatic["TransformTemplateCustomizerData.NAME"] <- "TEMPLATE_CUSTOMIZER_NAME";
        }
        return ::jstatic["TransformTemplateCustomizerData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["TransformTemplateCustomizerData.NAME"] <- value;
        return value;
    };
    

    function jinit_TransformTemplateCustomizerData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformTemplateCustomizerData();
        return this;
    }
}



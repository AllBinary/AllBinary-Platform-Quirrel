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

::TransformTemplateCustomizersData <- class(::JObject) {
    static jclassname = "TransformTemplateCustomizersData";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer";
    static jinterfaces = " ";

    function initFields_TransformTemplateCustomizersData() {
    }
    function staticGet_NAME() {
        if (!("TransformTemplateCustomizersData.NAME" in ::jstatic)) {
            ::jstatic["TransformTemplateCustomizersData.NAME"] <- null;
            ::jstatic["TransformTemplateCustomizersData.NAME"] <- "TEMPLATE_CUSTOMIZERS_NAME";
        }
        return ::jstatic["TransformTemplateCustomizersData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["TransformTemplateCustomizersData.NAME"] <- value;
        return value;
    };
    

    function jinit_TransformTemplateCustomizersData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformTemplateCustomizersData();
        return this;
    }
}



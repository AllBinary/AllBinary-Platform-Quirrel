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
// package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

::HeadingData <- class(::JObject) {
    static jclassname = "HeadingData";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.hedges.heading";
    static jinterfaces = " ";

    function initFields_HeadingData() {
    }
    function staticGet_NAME() {
        if (!("HeadingData.NAME" in ::jstatic)) {
            ::jstatic["HeadingData.NAME"] <- null;
            ::jstatic["HeadingData.NAME"] <- "HEADER_NAME";
        }
        return ::jstatic["HeadingData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["HeadingData.NAME"] <- value;
        return value;
    };
    

    function jinit_HeadingData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HeadingData();
        return this;
    }
}



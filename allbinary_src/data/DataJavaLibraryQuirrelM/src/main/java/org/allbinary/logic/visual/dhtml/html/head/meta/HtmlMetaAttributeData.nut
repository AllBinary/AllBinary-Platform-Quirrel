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
// package org.allbinary.logic.visual.dhtml.html.head.meta

::HtmlMetaAttributeData <- class(::JObject) {
    static jclassname = "HtmlMetaAttributeData";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.head.meta";
    static jinterfaces = " ";
    id = 0;
    name = null;

    function initFields_HtmlMetaAttributeData() {
        ;
        ;
    }
    

    function jinit_HtmlMetaAttributeData_2(id, value) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlMetaAttributeData();
        this.name = value;
        this.id = id;
        return this;
    }
    

    function equals_1(htmlMetaAttributeData) {
        if ((htmlMetaAttributeData.id == this.id)) {
            return true;
        } else {
            return false;
        }
    }
    

    function toString_0() {
        return this.name;
    }
}



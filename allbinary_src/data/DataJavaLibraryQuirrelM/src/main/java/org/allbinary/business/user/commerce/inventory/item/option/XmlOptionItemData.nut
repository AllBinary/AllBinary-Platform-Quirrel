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
// package org.allbinary.business.user.commerce.inventory.item.option

::XmlOptionItemData <- class(::JObject) {
    static jclassname = "XmlOptionItemData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item.option";
    static jinterfaces = " ";

    function initFields_XmlOptionItemData() {
    }

    function jinit_XmlOptionItemData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XmlOptionItemData();
        return this;
    }
    function staticGet_XML_FILE_STATUS() {
        if (!("XmlOptionItemData.XML_FILE_STATUS" in ::jstatic)) {
            ::jstatic["XmlOptionItemData.XML_FILE_STATUS"] <- null;
            ::jstatic["XmlOptionItemData.XML_FILE_STATUS"] <- "XMLOPTIONITEM_XML_FILE_STATUS";
        }
        return ::jstatic["XmlOptionItemData.XML_FILE_STATUS"];
    }
    function staticSet_XML_FILE_STATUS(value) {
        ::jstatic["XmlOptionItemData.XML_FILE_STATUS"] <- value;
        return value;
    };
    function staticGet_OPTION_XML_FILE() {
        if (!("XmlOptionItemData.OPTION_XML_FILE" in ::jstatic)) {
            ::jstatic["XmlOptionItemData.OPTION_XML_FILE"] <- null;
            ::jstatic["XmlOptionItemData.OPTION_XML_FILE"] <- "XMLOPTIONITEM_OPTION_XML_FILE";
        }
        return ::jstatic["XmlOptionItemData.OPTION_XML_FILE"];
    }
    function staticSet_OPTION_XML_FILE(value) {
        ::jstatic["XmlOptionItemData.OPTION_XML_FILE"] <- value;
        return value;
    };
}



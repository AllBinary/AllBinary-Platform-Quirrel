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
// package org.allbinary.business.time.modified

::TimeLastModifiedView <- class(::JObject) {
    static jclassname = "TimeLastModifiedView";
    static jpackage = "org.allbinary.business.time.modified";
    static jinterfaces = " DomNodeInterface ";
    timeLastModified = null;

    function initFields_TimeLastModifiedView() {
        this.timeLastModified = null;
    }
    

    function jinit_TimeLastModifiedView_1(timeLastModified) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeLastModifiedView();
        this.setTimeLastModified_1(timeLastModified);
        return this;
    }
    

    function jinit_TimeLastModifiedView_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeLastModifiedView();
        this.setTimeLastModified_1(::TimeLastModified().jinit_TimeLastModified_1(::DomNodeHelper.getTextNodeValue_1(node)));
        return this;
    }
    

    function toXmlNode_1(document) {
        return ::ModDomHelper.createTextNode_3(document, ::EntryData.getInstance_0().TIMECREATED, ::jcall(this.getTimeLastModified_0(), "toString_0"));
    }
    

    function getTimeLastModified_0() {
        return this.timeLastModified;
    }
    

    function setTimeLastModified_1(timeLastModified) {
        this.timeLastModified = timeLastModified;
    }
}



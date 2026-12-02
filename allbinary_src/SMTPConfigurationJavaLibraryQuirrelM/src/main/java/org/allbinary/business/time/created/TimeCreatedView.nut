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
// package org.allbinary.business.time.created

::TimeCreatedView <- class(::JObject) {
    static jclassname = "TimeCreatedView";
    static jpackage = "org.allbinary.business.time.created";
    static jinterfaces = " DomNodeInterface ";
    timeCreated = null;

    function initFields_TimeCreatedView() {
        this.timeCreated = null;
    }
    

    function jinit_TimeCreatedView_1(timeCreated) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeCreatedView();
        this.setTimeCreated_1(timeCreated);
        return this;
    }
    

    function jinit_TimeCreatedView_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeCreatedView();
        this.setTimeCreated_1(::TimeCreated().jinit_TimeCreated_1(::DomNodeHelper.getTextNodeValue_1(node)));
        return this;
    }
    

    function toXmlNode_1(document) {
        return ::ModDomHelper.createTextNode_3(document, ::EntryData.getInstance_0().TIMECREATED, ::jcall(this.getTimeCreated_0(), "toString_0"));
    }
    

    function getTimeCreated_0() {
        return this.timeCreated;
    }
    

    function setTimeCreated_1(timeCreated) {
        this.timeCreated = timeCreated;
    }
}



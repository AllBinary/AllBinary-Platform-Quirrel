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
    

    // jquirrel overload: TimeCreated
    function jinit_TimeCreatedView_1_jo1(timeCreated) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeCreatedView();
        this.setTimeCreated_1(timeCreated);
        return this;
    }
    

    // jquirrel overload: Node
    function jinit_TimeCreatedView_1_jo2(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeCreatedView();
        this.setTimeCreated_1(::TimeCreated().jinit_TimeCreated_1(::DomNodeHelper.getTextNodeValue_1(node)));
        return this;
    }

    // Quirrel: Java overloads of jinit_TimeCreatedView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_TimeCreatedView_1(jarg0) {
        if (::jquirreloverload([jarg0], "TimeCreated")) return this.jinit_TimeCreatedView_1_jo1(jarg0);
        return this.jinit_TimeCreatedView_1_jo2(jarg0);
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



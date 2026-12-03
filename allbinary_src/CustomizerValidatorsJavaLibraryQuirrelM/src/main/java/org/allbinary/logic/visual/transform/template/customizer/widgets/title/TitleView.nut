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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title

::TitleView <- class(::JObject) {
    static jclassname = "TitleView";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.widgets.title";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    title = null;

    function initFields_TitleView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    function staticGet_NAME() {
        if (!("TitleView.NAME" in ::jstatic)) {
            ::jstatic["TitleView.NAME"] <- null;
            ::jstatic["TitleView.NAME"] <- "None";
        }
        return ::jstatic["TitleView.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["TitleView.NAME"] <- value;
        return value;
    };
    

    function jinit_TitleView_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TitleView();
        this.title = ::TitleView.staticGet_NAME();
        return this;
    }
    

    // jquirrel overload: Node
    function jinit_TitleView_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TitleView();
        local titleTextNode = ::DomSearchHelper.getNode_2(::TitleData.getInstance_0().TEXT, node.getChildNodes_0());
        local valueNode = ::DomSearchHelper.getNode_2(::DomData.staticGet_VALUE(), titleTextNode.getChildNodes_0());
        this.title = ::DomNodeHelper.getTextNodeValue_1(valueNode);
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.title)) {
            this.title = ::TitleView.staticGet_NAME();
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Title: " + ::jstr(this.getTitle_0())), this, "Consructor()");
        }
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_TitleView_1_jo2(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TitleView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        this.getFormData_1(hashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_TitleView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_TitleView_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_TitleView_1_jo1(jarg0);
        return this.jinit_TitleView_1_jo2(jarg0);
    }
    

    function getTitle_0() {
        return this.title;
    }
    

    function getFormData_1(hashMap) {
        this.title = hashMap.get_1(::TitleData.getInstance_0().TEXT);
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.title)) {
            this.title = ::TitleView.staticGet_NAME();
        }
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::TitleData.getInstance_0().TEXT, this.getTitle_0());
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.toHashMap_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("TitleView HashMap: " + ::jcall(hashMap, "toString_0")), this, "toXmlNode()");
        }
        return ::ModDomHelper.createNameValueNodes_3(document, ::TitleData.getInstance_0().NAME, hashMap);
    }
}



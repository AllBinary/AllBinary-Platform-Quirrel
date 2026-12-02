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
// package org.allbinary.logic.visual.dhtml.style.css.property

::CssProperty <- class(::JObject) {
    static jclassname = "CssProperty";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    propertyName = null;
    cssPropertyValues = null;

    function initFields_CssProperty() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_CssProperty_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssProperty();
        this.propertyName = name;
        this.cssPropertyValues = ::CssPropertyValues().jinit_CssPropertyValues_0();
        return this;
    }
    

    function jinit_CssProperty_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssProperty();
        local propertyNode = ::DomSearchHelper.getNode_2(::DomData.staticGet_VALUE(), node.getChildNodes_0());
        this.propertyName = ::DomNodeHelper.getTextNodeValue_1(propertyNode);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().STYLE)) {
            this.logUtil.putF_3(("Name: " + this.getName_0()), this, "CssProperty()");
        }
        local propertyValuesNode = ::DomSearchHelper.getNode_2(::CssPropertyData.getInstance_0().VALUES, node.getChildNodes_0());
        this.cssPropertyValues = ::CssPropertyValues().jinit_CssPropertyValues_1(propertyValuesNode);
        return this;
    }
    

    function getName_0() {
        return this.propertyName;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::CssPropertyData.getInstance_0().NAME, this.propertyName);
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.toHashMap_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("CssView HashMap: " + ::jcall(hashMap, "toString_0")), this, "toXmlNode()");
        }
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::CssPropertyData.getInstance_0().NAME, this.propertyName);
        node.appendChild_1(this.cssPropertyValues.toXmlNode_1(document));
        return node;
    }
}



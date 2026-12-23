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

::CssPropertyValues <- class(::JObject) {
    static jclassname = "CssPropertyValues";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    propertyValueVector = null;

    function initFields_CssPropertyValues() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_CssPropertyValues_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertyValues();
        this.propertyValueVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function jinit_CssPropertyValues_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertyValues();
        local indexPropertyValueHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        this.propertyValueVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local cssPropertyNodeVector = ::DomSearchHelper.getAllNodes_2(::CssPropertyValueData.getInstance_0().NAME, node.getChildNodes_0());
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().STYLE)) {
            this.logUtil.putF_3(("Number Of Properties: " + ::jstr(cssPropertyNodeVector.size_0())), this, "CssProperties()");
        }
        local size = cssPropertyNodeVector.size_0();
        for (local index = 0; (index < size); index++) {
            local cssPropertyValueNode = cssPropertyNodeVector.get_1(index);
            local valueNode = ::DomSearchHelper.getNode_2(::DomData.staticGet_VALUE(), cssPropertyValueNode.getChildNodes_0());
            local propertyValue = ::DomNodeHelper.getTextNodeValue_1(valueNode);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().STYLE)) {
                this.logUtil.putF_3(("Property Value: " + propertyValue), this, "CssProperties()");
            }
            local indexNode = ::DomSearchHelper.getNode_2(::DomData.staticGet_INDEX(), cssPropertyValueNode.getChildNodes_0());
            local indexValue = ::DomNodeHelper.getTextNodeValue_1(indexNode);
            indexPropertyValueHashMap.put_2(indexValue, propertyValue);
        }
        local size2 = indexPropertyValueHashMap.keySet_0().size_0();
        for (local index = 0; (index < size2); index++) {
            local indexInt = index;
            local propertyValue = indexPropertyValueHashMap.get_1(::jcall(indexInt, "toString_0"));
            this.propertyValueVector.add_1(propertyValue);
        }
        return this;
    }
    

    function toHashMap_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local cssPropertyValueData = ::CssPropertyValueData.getInstance_0();
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local size = this.propertyValueVector.size_0();
        for (local index = 0; (index < size); index++) {
            local value = this.propertyValueVector.get_1(index);
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(cssPropertyValueData.NAME);
            stringBuffer.append_1(commonSeps.BRACKET_OPEN);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(commonSeps.BRACKET_CLOSE);
            hashMap.put_2(::jcall(stringBuffer, "toString_0"), value);
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local hashMap = this.toHashMap_0();
            this.logUtil.putF_3(("CssPropertyValues HashMap: " + ::jcall(hashMap, "toString_0")), this, "toXmlNode()");
        }
        return ::ModDomHelper.createNameValueIndexNodes_4(document, ::CssPropertyData.getInstance_0().VALUES, ::CssPropertyValueData.getInstance_0().NAME, this.propertyValueVector);
    }
}



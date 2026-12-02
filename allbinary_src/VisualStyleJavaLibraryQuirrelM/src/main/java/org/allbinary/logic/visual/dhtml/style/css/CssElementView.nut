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
// package org.allbinary.logic.visual.dhtml.style.css

::CssElementView <- class(::JObject) {
    static jclassname = "CssElementView";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    TITLE = null;
    DESCRIPTION = null;
    value = null;
    title = null;
    description = null;
    cssElementVector = null;
    cssPropertyVector = null;

    function initFields_CssElementView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.TITLE = "title";
        this.DESCRIPTION = "description";
        ;
        ;
        ;
        this.cssElementVector = null;
        ;
    }
    

    function jinit_CssElementView_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssElementView();
        this.cssPropertyVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local stringUtil = ::StringUtil.getInstance_0();
        this.title = stringUtil.EMPTY_STRING;
        this.description = stringUtil.EMPTY_STRING;
        this.value = stringUtil.EMPTY_STRING;
        return this;
    }
    

    function jinit_CssElementView_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssElementView();
        try {
            local valueNode = ::DomSearchHelper.getNode_2(::DomData.staticGet_VALUE(), node.getChildNodes_0());
            this.value = ::DomNodeHelper.getTextNodeValue_1(valueNode);
            local titleValueNode = ::DomSearchHelper.getNodeNoThrow_2(this.TITLE, node.getChildNodes_0());
            if ((titleValueNode != null)) {
                this.title = ::DomNodeHelper.getTextNodeValue_1(titleValueNode);
            } else {
                local stringUtil = ::StringUtil.getInstance_0();
                this.title = stringUtil.EMPTY_STRING;
            }
            local descriptionValueNode = ::DomSearchHelper.getNodeNoThrow_2(this.DESCRIPTION, node.getChildNodes_0());
            if ((descriptionValueNode != null)) {
                this.description = ::DomNodeHelper.getTextNodeValue_1(descriptionValueNode);
            } else {
                this.description = ::StringUtil.getInstance_0().EMPTY_STRING;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Value: ").append_1(this.value).append_1("\nTitle: ").append_1(this.title).append_1("\nDescription: ").append_1(this.description), "toString_0"), this, this.commonStrings.CONSTRUCTOR);
            }
            local cssElementStyleNodeVector = ::DomSearchHelper.getAllNodes_2(::CssElementData.getInstance_0().NAME, node.getChildNodes_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Child Css Elements: " + ::jstr(cssElementStyleNodeVector.size_0())), this, "CssElementView()");
            }
            this.cssElementVector = ::CssElementsValidationFactory.getInstance_1(cssElementStyleNodeVector);
            local nodeList = node.getChildNodes_0();
            this.cssPropertyVector = ::CssPropertiesValidationFactory.getInstance_1(nodeList);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Value: ").append_1(this.value).append_1("\nTitle: ").append_1(this.title).append_1("\nDescription: ").append_1(this.description), "toString_0"), this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw ::Exception().jinit_Exception_1("CssElementView");
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function getValue_0() {
        return this.value;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::DomData.staticGet_VALUE(), this.value);
        hashMap.put_2(this.TITLE, this.title);
        hashMap.put_2(this.DESCRIPTION, this.description);
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.toHashMap_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("CssView HashMap: " + ::jcall(hashMap, "toString_0")), this, "toXmlNode");
        }
        local node = ::ModDomHelper.createNodeWithValueNodes_3(document, ::CssElementData.getInstance_0().NAME, hashMap);
        local size = this.cssPropertyVector.size_0();
        for (local index = 0; (index < size); index++) {
            local cssPropertyDomNodeInterface = this.cssPropertyVector.get_1(index);
            node.appendChild_1(cssPropertyDomNodeInterface.toXmlNode_1(document));
        }
        local size2 = this.cssElementVector.size_0();
        for (local index = 0; (index < size2); index++) {
            local cssElementDomNodeInterface = this.cssElementVector.get_1(index);
            node.appendChild_1(cssElementDomNodeInterface.toXmlNode_1(document));
        }
        return node;
    }
}



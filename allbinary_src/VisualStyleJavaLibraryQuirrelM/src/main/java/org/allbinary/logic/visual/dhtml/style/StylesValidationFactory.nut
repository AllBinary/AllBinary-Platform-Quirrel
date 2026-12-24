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
// package org.allbinary.logic.visual.dhtml.style

::StylesValidationFactory <- class(::JObject) {
    static jclassname = "StylesValidationFactory";
    static jpackage = "org.allbinary.logic.visual.dhtml.style";
    static jinterfaces = " ";
    static jclinitstate = [0, "StylesValidationFactory"];
    logUtil = null;

    function initFields_StylesValidationFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::StylesValidationFactory.jclinitstate[0] != 3) {
            ::jclinit(::StylesValidationFactory);
            if (!("StylesValidationFactory.instance" in ::jstatic)) {
                ::jstatic["StylesValidationFactory.instance"] <- null;
                ::jstatic["StylesValidationFactory.instance"] <- ::StylesValidationFactory().jinit_StylesValidationFactory_0();
            }
        }
        return ::jstatic["StylesValidationFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::StylesValidationFactory.jclinitstate[0] != 3) ::jclinit(::StylesValidationFactory);
        ::jstatic["StylesValidationFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StylesValidationFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StylesValidationFactory.staticGet_instance();
    }
    

    function jinit_StylesValidationFactory_0() {
        if (::StylesValidationFactory.jclinitstate[0] != 3) ::jclinit(::StylesValidationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StylesValidationFactory();
        return this;
    }
    

    // jquirrel overload: Document
    function getInstance_1_jo1(document) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local nodeList = document.getElementsByTagName_1(::StylesData.getInstance_0().NAME);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Style Present: " + ::XmlDocumentHelper.toString_1(document)), this, commonStrings.GET_INSTANCE);
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Styles Present: " + ::jstr(nodeList.getLength_0())), this, commonStrings.GET_INSTANCE);
        }
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local stylesNode = nodeList.item_1(index);
            local styleNodeList = ::DomSearchHelper.getAllNodes_2(::StyleData.getInstance_0().NAME, stylesNode.getChildNodes_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Number Of Style Nodes Present: " + ::jstr(styleNodeList.size_0())), this, commonStrings.GET_INSTANCE);
            }
            for (local styleNodesIndex = 0; (styleNodesIndex < styleNodeList.size_0()); styleNodesIndex++) {
                local styleNode = styleNodeList.get_1(styleNodesIndex);
                local cssElementStyleNodeList = ::DomSearchHelper.getAllNodes_2(::CssElementData.getInstance_0().NAME, styleNode.getChildNodes_0());
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(("Number Of Element Nodes Present: " + ::jstr(cssElementStyleNodeList.size_0())), this, commonStrings.GET_INSTANCE);
                }
                return ::CssElementsValidationFactory.getInstance_1(cssElementStyleNodeList);
            }
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3("No Style Present", this, commonStrings.GET_INSTANCE);
        }
        return ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    // jquirrel overload: HashMap
    function getInstance_1_jo2(hashMap) {
        if (::StylesValidationFactory.jclinitstate[0] != 3) ::jclinit(::StylesValidationFactory);
        local stylesDocument = hashMap.get_1(::NameSpaceRequestParamData.staticGet_DOCUMENT());
        return ::StylesValidationFactory.getInstance_0().getInstance_1(stylesDocument);
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "Document")) return this.getInstance_1_jo1(jarg0);
        return this.getInstance_1_jo2(jarg0);
    }
}



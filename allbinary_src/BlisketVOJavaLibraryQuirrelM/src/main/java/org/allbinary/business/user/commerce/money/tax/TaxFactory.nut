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
// package org.allbinary.business.user.commerce.money.tax

::TaxFactory <- class(::JObject) {
    static jclassname = "TaxFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.tax";
    static jinterfaces = " ";
    static jclinitstate = [0, "TaxFactory"];
    logUtil = null;
    commonStrings = null;
    TAXATIONFILENAME = null;

    function initFields_TaxFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.TAXATIONFILENAME = "taxationMethod.xml";
    }
    function staticGet_instance() {
        if (::TaxFactory.jclinitstate[0] != 3) {
            ::jclinit(::TaxFactory);
            if (!("TaxFactory.instance" in ::jstatic)) {
                ::jstatic["TaxFactory.instance"] <- null;
                ::jstatic["TaxFactory.instance"] <- ::TaxFactory().jinit_TaxFactory_0();
            }
        }
        return ::jstatic["TaxFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TaxFactory.jclinitstate[0] != 3) ::jclinit(::TaxFactory);
        ::jstatic["TaxFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TaxFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TaxFactory.staticGet_instance();
    }
    

    function jinit_TaxFactory_0() {
        if (::TaxFactory.jclinitstate[0] != 3) ::jclinit(::TaxFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TaxFactory();
        return this;
    }
    

    function getInstance_2(abeClientInformation, storeFrontInterface) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
        stringBuffer.append_1(::jcall(storeFrontInterface, "getName_0"));
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        stringBuffer.append_1("generic");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        stringBuffer.append_1("taxes");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        local abPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), this.TAXATIONFILENAME);
        local transformInfoObjectConfigData = ::TransformInfoObjectConfigData.getInstance_0();
        local data = ::CryptFileReader().jinit_CryptFileReader_2(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.ENCRYPTED_EXTENSION).get_1(abPath);
        local document = ::DomDocumentHelper.create_1(data);
        local taxNameNodeList = document.getElementsByTagName_1(::TaxData.staticGet_NAME());
        for (local index = 0; (index < taxNameNodeList.getLength_0()); index++) {
            local node = taxNameNodeList.item_1(index);
            local nodeList = node.getChildNodes_0();
            if ((nodeList != null)) {
                local classNameNode = ::DomSearchHelper.getNode_2(::DynamicObjectData.staticGet_NAME(), nodeList);
                if ((classNameNode != null)) {
                    local className = ::DomNodeHelper.getTextNodeValue_1(classNameNode);
                    return ::AbeFactory.getInstance_0().getInstance_2(abeClientInformation, className);
                } else {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAX)) {
                        this.logUtil.putF_3("Class Node Null", this, this.commonStrings.GET_INSTANCE);
                    }
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAX)) {
                    this.logUtil.putF_3("Tax Name Node Node Children", this, this.commonStrings.GET_INSTANCE);
                }
            }
        }
        return ::SimpleStateTaxModule().jinit_SimpleStateTaxModule_0();
    }
}



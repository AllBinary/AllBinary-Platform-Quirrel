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
// package org.allbinary.business.user.commerce.money.tax.modules

::SimpleStateTaxModule <- class(::JObject) {
    static jclassname = "SimpleStateTaxModule";
    static jpackage = "org.allbinary.business.user.commerce.money.tax.modules";
    static jinterfaces = " TaxModuleInterface ";
    logUtil = null;
    commonStrings = null;
    streetAddress = null;
    storeFrontInterface = null;
    ALL = null;
    STATETAXPATH = null;
    STATETAXFILE = null;
    document = null;

    function initFields_SimpleStateTaxModule() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.streetAddress = null;
        this.storeFrontInterface = null;
        this.ALL = ::CommonPhoneStrings.getInstance_0().STAR;
        this.STATETAXPATH = "/generic/taxes/";
        this.STATETAXFILE = "stateTaxation.xml";
        this.document = null;
    }
    

    function jinit_SimpleStateTaxModule_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SimpleStateTaxModule();
        return this;
    }
    

    function getTaxRate_2(streetAddress, storeFrontInterface) {
        this.streetAddress = streetAddress;
        this.storeFrontInterface = storeFrontInterface;
        local fileAbPath = ::AbPath().jinit_AbPath_2((((::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH) + ::jcall(this.storeFrontInterface, "getName_0")) + this.STATETAXPATH), this.STATETAXFILE);
        local data = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(fileAbPath);
        this.document = ::DomDocumentHelper.create_1(data);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAX)) {
            this.logUtil.putF_3(("Tax Doc: " + ::XmlDocumentHelper.toString_1(this.document)), this, "getTaxRate");
        }
        local state = this.streetAddress.getState_0();
        local country = this.streetAddress.getCountry_0();
        state = ::jcall(state, "toUpperCase_0");
        local nodeList = this.document.getElementsByTagName_1(::TaxData.staticGet_NAME());
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local node = nodeList.item_1(index);
            local taxNodeChildren = node.getChildNodes_0();
            local streetAddressNode = ::DomSearchHelper.getNode_2(::StreetAddressData.staticGet_NAME(), taxNodeChildren);
            local taxableStreetAddress = ::StreetAddress().jinit_StreetAddress_1(streetAddressNode);
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if (((!::jcall(stringValidationUtil, "isEmpty_1", country) && !::jcall(stringValidationUtil, "isEmpty_1", taxableStreetAddress.getCountry_0())) && (::jcall(country, "compareTo_1", taxableStreetAddress.getCountry_0()) == 0))) {
                if ((((state != null) && (taxableStreetAddress.getState_0() != null)) && (::jcall(state, "compareTo_1", taxableStreetAddress.getState_0()) == 0))) {
                    local rateNode = ::DomSearchHelper.getNode_2(::TaxData.staticGet_RATE(), taxNodeChildren);
                    local taxRate = ::DomNodeHelper.getTextNodeValue_1(rateNode);
                    local taxRateFloat = ::jtofloat((::jcall(::jtofloat(taxRate), "floatValue_0") * 0.01));
                    return taxRateFloat;
                }
            }
        }
        return ::jtofloat(0);
    }
    

    function isValid_2(streetAddress, storeFrontInterface) {
        try {
            this.streetAddress = streetAddress;
            this.storeFrontInterface = storeFrontInterface;
            local fileAbPath = ::AbPath().jinit_AbPath_2((((::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH) + ::jcall(this.storeFrontInterface, "getName_0")) + this.STATETAXPATH), this.STATETAXFILE);
            local data = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(fileAbPath);
            this.document = ::DomDocumentHelper.create_1(data);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAX)) {
                this.logUtil.putF_3(("Tax Doc: " + ::XmlDocumentHelper.toString_1(this.document)), this, this.commonStrings.IS_VALID);
            }
            local country = this.streetAddress.getCountry_0();
            local rootNode = this.document.getElementsByTagName_1(::TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0);
            local nodeList = this.document.getElementsByTagName_1(::TaxData.staticGet_NAME());
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local node = nodeList.item_1(index);
                local taxNodeChildren = node.getChildNodes_0();
                local streetAddressNode = ::DomSearchHelper.getNode_2(::StreetAddressData.staticGet_NAME(), taxNodeChildren);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAX)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("StreetAddress Node: ");
                    stringBuffer.append_1(streetAddressNode.getNodeName_0());
                    stringBuffer.append_1(" Value: ");
                    stringBuffer.append_1(streetAddressNode.getNodeValue_0());
                    stringBuffer.append_1(" Number Of Children: ");
                    stringBuffer.appendint_1(::jint(streetAddressNode.getChildNodes_0().getLength_0()));
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                }
                local taxableStreetAddress = ::StreetAddress().jinit_StreetAddress_1(streetAddressNode);
                local stringValidationUtil = ::StringValidationUtil.getInstance_0();
                if (((!::jcall(stringValidationUtil, "isEmpty_1", country) && !::jcall(stringValidationUtil, "isEmpty_1", taxableStreetAddress.getCountry_0())) && (::jcall(taxableStreetAddress.getCountry_0(), "compareTo_1", this.ALL) == 0))) {
                    return true;
                }
                if (((!::jcall(stringValidationUtil, "isEmpty_1", country) && !::jcall(stringValidationUtil, "isEmpty_1", taxableStreetAddress.getCountry_0())) && (::jcall(country, "compareTo_1", taxableStreetAddress.getCountry_0()) == 0))) {
                    local state = this.streetAddress.getState_0();
                    if ((state != null)) {
                        return true;
                    }
                }
            }
            return false;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
}



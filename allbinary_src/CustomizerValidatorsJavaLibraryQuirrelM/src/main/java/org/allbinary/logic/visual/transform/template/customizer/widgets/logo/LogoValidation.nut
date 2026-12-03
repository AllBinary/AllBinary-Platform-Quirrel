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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

::LogoValidation <- class(::Validation) {
    static jclassname = "LogoValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.widgets.logo";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    logoFileItem = null;
    logoAbPath = null;
    logoFile = null;
    isFile = false;

    function initFields_LogoValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.logoFileItem = null;
        ;
        ;
        ;
    }
    

    function jinit_LogoValidation_0() {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_LogoValidation();
        this.isFile = false;
        this.logoAbPath = null;
        this.logoFile = null;
        return this;
    }
    

    // jquirrel overload: Node
    function jinit_LogoValidation_1_jo1(node) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_LogoValidation();
        this.isFile = false;
        this.logoAbPath = ::AbPath().jinit_AbPath_2(::DomSearchHelper.getNode_2(::LogoData.getInstance_0().IMAGEPATH, node.getChildNodes_0()).getNodeValue_0(), ::StringUtil.getInstance_0().EMPTY_STRING);
        this.logoFile = ::DomSearchHelper.getNode_2(::LogoData.getInstance_0().IMAGEFILENAME, node.getChildNodes_0()).getNodeValue_0();
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_LogoValidation_1_jo2(hashMap) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_LogoValidation();
        this.isFile = true;
        this.getFormData_1(hashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_LogoValidation_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_LogoValidation_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_LogoValidation_1_jo1(jarg0);
        return this.jinit_LogoValidation_1_jo2(jarg0);
    }
    

    function getFormData_1(hashMap) {
        this.logoFileItem = hashMap.get_1(::LogoData.getInstance_0().IMAGE);
        this.logoAbPath = ::AbPath().jinit_AbPath_2(hashMap.get_1(::LogoData.getInstance_0().IMAGEPATH), ::StringUtil.getInstance_0().EMPTY_STRING);
        if ((this.logoFileItem != null)) {
            this.logoFile = ::HttpRequestUtil.getInstance_0().generateFileName_1(::jcall(this.logoFileItem, "getName_0"));
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("HashMap: ");
            stringBuffer.append_1(::jcall(hashMap, "toString_0"));
            stringBuffer.append_1("\nLogoFileName: ");
            stringBuffer.append_1(this.logoFile);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "getFormData()");
        }
    }
    

    function isValid_0() {
        try {
            local valid = true;
            local fileData = ::FileData.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("LogoValidation", this, this.commonStrings.IS_VALID);
            }
            if (!::StringValidationUtil.getInstance_0().isValidRequired_3(::jcall(this.logoAbPath, "toString_0"), 0, 512)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(("logoPath is invalid: " + ::jcall(this.logoAbPath, "toString_0")), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (!::StringValidationUtil.getInstance_0().isValidRequired_3(this.logoFile, fileData.MINLEN, fileData.MAXLEN)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(("logoFile is invalid: " + this.logoFile), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (this.isFile) {
                if ((this.logoFileItem == null)) {
                    return false;
                }
                if (((this.logoFileItem.getSize_0() > fileData.MAXIMAGEFILESIZE) || (this.logoFileItem.getSize_0() < fileData.MINIMAGEFILESIZE))) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                        this.logUtil.putF_3(((("Image File Is Not The Right Size. " + ::jstr(fileData.MINIMAGEFILESIZE)) + "< > ") + ::jstr(fileData.MAXIMAGEFILESIZE)), this, this.commonStrings.IS_VALID);
                    }
                    return false;
                }
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Logo Validation: " + ::jstr(valid)), this, this.commonStrings.IS_VALID);
            }
            return valid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Logo is not valid.");
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
            } else {
                throw jcaught1;
            }
        }
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function toHashMap_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::LogoData.getInstance_0().IMAGE, stringUtil.EMPTY_STRING);
        if ((this.logoFile != null)) {
            hashMap.put_2(::LogoData.getInstance_0().IMAGEPATH, ::jcall(this.logoAbPath, "toString_0"));
            hashMap.put_2(::LogoData.getInstance_0().IMAGEFILENAME, this.logoFile);
        } else {
            hashMap.put_2(::LogoData.getInstance_0().IMAGEPATH, null);
            hashMap.put_2(::LogoData.getInstance_0().IMAGEFILENAME, this.logoFile);
        }
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.toHashMap_0();
        return ::ModDomHelper.createNameValueNodes_3(document, ::LogoData.getInstance_0().NAME, hashMap);
    }
    

    function processLogoFile_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Processing logoFile: ");
            stringBuffer.append_1(::jcall(this.logoAbPath, "toString_0"));
            stringBuffer.append_1(this.logoFile);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "processLogoFile()");
        }
        ::LogoImageFileUtil().jinit_LogoImageFileUtil_2(this.logoAbPath, this.logoFile).saveFiles_1(this.logoFileItem);
    }
}



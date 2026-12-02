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
// package views.business.context.modules.storefront.customizer.generic.page

::PageValidationView <- class(::PageView) {
    static jclassname = "PageValidationView";
    static jpackage = "views.business.context.modules.storefront.customizer.generic.page";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_PageValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_PageValidationView_1(transformInfoInterface) {
        ::PageView.jinit_PageView_1.call(this, transformInfoInterface);
        this.initFields_PageValidationView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, "PageViewValidation()");
        }
        return this;
    }
    

    function isValid_0() {
        try {
            local isValid = true;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            local transformInfoEntityInterface = ::TransformInfoEntityBuilder.getInstance_0();
            local pageObjectConfigInterface = this.getTransformInfoInterface_0().getObjectConfigInterface_0();
            local allViewsToBeModifiedVector = pageObjectConfigInterface.getGroupTransforms_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Views To Be Modified: " + ::jstr(allViewsToBeModifiedVector.size_0())), this, "get(transformInfoInterface)");
            }
            local size = allViewsToBeModifiedVector.size_0();
            for (local index = 0; (index < size); index++) {
                local transformInfoInterface = allViewsToBeModifiedVector.get_1(index);
                local viewNameOfViewToBeModified = ::jcall(transformInfoInterface, "getName_0");
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1(::jcall(this.getTransformInfoInterface_0(), "getName_0"));
                    stringBuffer.append_1(" is modifying view: ");
                    stringBuffer.append_1(viewNameOfViewToBeModified);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "insert()");
                }
                local httpTransformInfoInterface = this.getTransformInfoInterface_0();
                local specifiedTransformInfoInterface = transformInfoEntityInterface.get_3(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0());
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1(::jcall(this.getTransformInfoInterface_0(), "getName_0"));
                    stringBuffer.append_1(" is adding data to view: ");
                    stringBuffer.append_1(viewNameOfViewToBeModified);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "insert()");
                }
                local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
                local title = ::jcall(::jcall(specifiedTransformInfoInterface, "getName_0"), "substring_1", ::jcall(this.getTransformInfoInterface_0().getStoreName_0(), "length_0"));
                if ((::jcall(title, "compareTo_1", "index") == 0)) {
                    hashMap.put_2(::TitleData.getInstance_0().TEXT, (this.getTransformInfoInterface_0().getStoreName_0() + " - Home Page"));
                } else {
                    hashMap.put_2(::TitleData.getInstance_0().TEXT, ((this.getTransformInfoInterface_0().getStoreName_0() + " -") + title));
                }
                local pageValidation = ::PageValidation().jinit_PageValidation_1(hashMap);
                if ((pageValidation.isValid_0() == false)) {
                    isValid = false;
                }
                if ((isValid == true)) {
                    local document = ::DomDocumentHelper.create_0();
                    document.appendChild_1(pageValidation.toXmlNode_1(document));
                    local documentString = ::XmlDocumentHelper.toString_1(document);
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                        stringBuffer.append_1(viewNameOfViewToBeModified);
                        stringBuffer.append_1(" is changing data in ");
                        stringBuffer.append_1(::jcall(specifiedTransformInfoInterface.getDataFilePath_0(), "toString_0"));
                        stringBuffer.append_1(" to the following data:\n");
                        stringBuffer.append_1(documentString);
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                    }
                    ::CustomizerUtil.getInstance_0().write_2(specifiedTransformInfoInterface, documentString);
                }
            }
            return isValid;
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
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local transformInfoEntityInterface = ::TransformInfoEntityBuilder.getInstance_0();
            local objectConfig = this.getTransformInfoInterface_0().getObjectConfigInterface_0();
            local httpTransformInfoInterface = this.getTransformInfoInterface_0();
            local allViewsToBeModifiedVector = objectConfig.getGroupTransforms_0();
            local size = allViewsToBeModifiedVector.size_0();
            for (local index = 0; (index < size); index++) {
                local transformInfoInterface = allViewsToBeModifiedVector.get_1(index);
                local viewNameOfViewToBeModified = ::jcall(transformInfoInterface, "getName_0");
                local specifiedTransformInfoInterface = transformInfoEntityInterface.get_3(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0());
                local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
                local title = ::jcall(::jcall(specifiedTransformInfoInterface, "getName_0"), "substring_1", ::jcall(this.getTransformInfoInterface_0().getStoreName_0(), "length_0"));
                if ((::jcall(title, "compareTo_1", "index") == 0)) {
                    hashMap.put_2(::TitleData.getInstance_0().TEXT, (this.getTransformInfoInterface_0().getStoreName_0() + " - Home Page"));
                } else {
                    hashMap.put_2(::TitleData.getInstance_0().TEXT, ((this.getTransformInfoInterface_0().getStoreName_0() + " -") + title));
                }
                local pageValidation = ::PageValidation().jinit_PageValidation_1(hashMap);
                if ((pageValidation.isValid_0() == false)) {
                    stringBuffer.append_1(("TransformInfo Name for PageValidation:" + ::jcall(specifiedTransformInfoInterface, "getName_0")));
                    stringBuffer.append_1(("PageValidation:" + ::jstr(hashMap)));
                    stringBuffer.append_1(("PageValidation Info:" + ::jstr(pageValidation.validationInfo_0())));
                }
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "An auto generated page name was invalid.";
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
    

    function getTransformInfoInterface_0() {
        return ::PageView.getTransformInfoInterface_0.call(this);
    }
}



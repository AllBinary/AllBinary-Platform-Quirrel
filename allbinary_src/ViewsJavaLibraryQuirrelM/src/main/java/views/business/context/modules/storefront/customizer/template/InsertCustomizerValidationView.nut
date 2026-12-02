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
// package views.business.context.modules.storefront.customizer.template

//Sets Template Type
::InsertCustomizerValidationView <- class(::HttpStoreComponentView) {
    static jclassname = "InsertCustomizerValidationView";
    static jpackage = "views.business.context.modules.storefront.customizer.template";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    viewName = null;

    function initFields_InsertCustomizerValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_InsertCustomizerValidationView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_InsertCustomizerValidationView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        local requestHashMap = ::RequestParams().jinit_RequestParams_1(this.getPageContext_0()).toHashMap_0();
        this.viewName = requestHashMap.get_1(::TransformInfoData.getInstance_0().NAME);
        return this;
    }
    

    function isValid_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("Started Validation", this, this.commonStrings.IS_VALID);
            }
            local isValid = true;
            if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.viewName)) {
                isValid = false;
            } else {
                local objectConfig = ::NoTemplateTransformInfoObjectConfig().jinit_NoTemplateTransformInfoObjectConfig_2(this.getTransformInfoInterface_0(), this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0());
                local componentVector = objectConfig.getGroupTransforms_0();
                local size = componentVector.size_0();
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("Pointing ");
                    stringBuffer.appendint_1(componentVector.size_0());
                    stringBuffer.append_1(" Components");
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                }
                for (local index = 0; (index < size); index++) {
                    local transformInfo = componentVector.get_1(index);
                    local transformInfoName = ::jcall(transformInfo, "getName_0");
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                        this.logUtil.putF_3(("Setting Template Component with ViewName: " + transformInfoName), this, this.commonStrings.IS_VALID);
                    }
                    local componentInterface = ::TransformFactory.getInstance_0().getInstance_3(this.abeClientInformation, transformInfoName, this.getTransformInfoInterface_0());
                    local templateViewObjectConfig = ::InsertTemplateCustomizerTransformInfoObjectConfig().jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2(componentInterface.getTransformInfoInterface_0(), componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0());
                    local storeName = this.getTransformInfoInterface_0().getStoreName_0();
                    local endIndex = ::jint(::jcall(this.viewName, "indexOf_1", storeName) + ::jcall(storeName, "length_0"));
                    local storePrepend = ::jcall(this.viewName, "substring_2", 0, endIndex);
                    local viewNamePostfix = ::jcall(this.viewName, "substring_2", endIndex, ::jcall(this.viewName, "length_0"));
                    local newViewNameStringBuffer = ::StringMaker().jinit_StringMaker_0();
                    newViewNameStringBuffer.append_1(storePrepend);
                    local commonSeps = ::CommonSeps.getInstance_0();
                    local transformInfosData = ::TransformInfosData.getInstance_0();
                    if ((::jcall(transformInfoName, "indexOf_1", transformInfosData.SMALL_PREVIEW) >= 0)) {
                        newViewNameStringBuffer.append_1(commonSeps.SPACE);
                        newViewNameStringBuffer.append_1(transformInfosData.SMALL_PREVIEW);
                    } else if ((::jcall(transformInfoName, "indexOf_1", transformInfosData.PREVIEW) >= 0)) {
                        newViewNameStringBuffer.append_1(commonSeps.SPACE);
                        newViewNameStringBuffer.append_1(transformInfosData.PREVIEW);
                    }
                    newViewNameStringBuffer.append_1(commonSeps.SPACE);
                    newViewNameStringBuffer.append_1(viewNamePostfix);
                    if ((::jcall(transformInfoName, "indexOf_1", ::GeneratorTransformInfoData.staticGet_NAME()) >= 0)) {
                        newViewNameStringBuffer.append_1(commonSeps.SPACE);
                        newViewNameStringBuffer.append_1(::GeneratorTransformInfoData.staticGet_NAME());
                    }
                    local newViewName = ::jcall(newViewNameStringBuffer, "toString_0");
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                        stringBuffer.append_1("Template Component: ");
                        stringBuffer.append_1(transformInfoName);
                        stringBuffer.append_1("\n Now Pointing To View Name: ");
                        stringBuffer.append_1(newViewName);
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                    }
                    templateViewObjectConfig.set_1(newViewName);
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                        stringBuffer.append_1("Template Component: ");
                        stringBuffer.append_1(transformInfoName);
                        stringBuffer.append_1("\n with ObjectConfig: ");
                        stringBuffer.append_1(::jcall(templateViewObjectConfig, "toString_0"));
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                    }
                    componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1(templateViewObjectConfig);
                    local updatedTransformInfoHashMap = componentInterface.getTransformInfoInterface_0().toHashMap_0();
                    ::TransformInfoEntityBuilder.getInstance_0().update_1(updatedTransformInfoHashMap);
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
            stringBuffer.append_1("Error: Template Name Is Empty.");
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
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
    

    function view_0() {
        return ::ValidationOnlyTempUtil.getInstance_0().view_1(this);
    }
    

    function getTransformInfoInterface_0() {
        return ::HttpStoreComponentView.getTransformInfoInterface_0.call(this);
    }
}



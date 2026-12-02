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
// package views.generic.user

::AddValidationUserView <- class(::HttpStoreComponentView) {
    static jclassname = "AddValidationUserView";
    static jpackage = "views.generic.user";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    user = null;

    function initFields_AddValidationUserView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_AddValidationUserView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_AddValidationUserView();
        this.user = ::NewUserFactory.getInstance_1(transformInfoInterface);
        return this;
    }
    

    function isValid_0() {
        try {
            if ((::UserEntityFactory.getInstance_0().getUser_1(this.user.getUserName_0()) != null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("User already in existance.", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if ((this.user.isValid_0() == false)) {
                return false;
            }
            return true;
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
            if ((::UserEntityFactory.getInstance_0().getUser_1(this.user.getUserName_0()) != null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("User already exists", this, "validationInfo()");
                }
                stringBuffer.append_1("The User Name you selected is already in use.<br/>  Please select another User Name.<br />");
            }
            if ((this.user.isValid_0() == false)) {
                stringBuffer.append_1(this.user.validationInfo_0());
            }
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



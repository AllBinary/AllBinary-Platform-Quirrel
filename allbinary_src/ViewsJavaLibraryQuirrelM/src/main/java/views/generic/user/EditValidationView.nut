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

::EditValidationView <- class(::UserView) {
    static jclassname = "EditValidationView";
    static jpackage = "views.generic.user";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_EditValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_EditValidationView_1(transformInfoInterface) {
        ::UserView.jinit_UserView_1.call(this, transformInfoInterface);
        this.initFields_EditValidationView();
        return this;
    }
    

    function isValid_0() {
        try {
            if ((::UserName.getInstance_0().isValid_1(this.getWeblisketSession_0().getUserName_0()) == false)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Failed to validate username", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            this.user = ::UserEntityFactory.getInstance_0().getUser_1(this.getWeblisketSession_0().getUserName_0());
            if ((this.user == null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("User does not exist", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if ((this.user.isValid_0() == false)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("User exists but is invalid - Probably manually modified", this, this.commonStrings.IS_VALID);
                }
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
            if ((::UserName.getInstance_0().isValid_1(this.getWeblisketSession_0().getUserName_0()) == false)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Failed to validate username", this, "validationInfo()");
                }
                stringBuffer.append_1("Session User Name is not valid - Your session data has been logged!");
            }
            if ((this.user == null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("User does not exist", this, this.commonStrings.IS_VALID);
                }
                stringBuffer.append_1("User profile does not exist - Your session data has been logged!");
            }
            if ((this.user.isValid_0() == false)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("User exists but is invalid - Probably manually modified", this, this.commonStrings.IS_VALID);
                }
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
    

    function getTransformInfoInterface_0() {
        return ::UserView.getTransformInfoInterface_0.call(this);
    }
}



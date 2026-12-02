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

::DeleteValidationUserView <- class(::UserView) {
    static jclassname = "DeleteValidationUserView";
    static jpackage = "views.generic.user";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    userName = null;

    function initFields_DeleteValidationUserView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_DeleteValidationUserView_1(transformInfoInterface) {
        ::UserView.jinit_UserView_1.call(this, transformInfoInterface);
        this.initFields_DeleteValidationUserView();
        local httpServletRequest = this.getPageContext_0().getRequest_0();
        local hashMap = ::RequestParams().jinit_RequestParams_1(httpServletRequest).toHashMap_0();
        this.userName = ::UserName().jinit_UserName_1(hashMap).get_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("User Name: " + this.userName), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function isValid_0() {
        try {
            if ((::UserName.getInstance_0().isValid_1(this.userName) == true)) {
                this.user = ::UserEntityFactory.getInstance_0().getUser_1(this.userName);
                if ((this.user == null)) {
                    return false;
                }
            } else {
                return false;
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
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
            if ((::UserName.getInstance_0().isValid_1(this.userName) == true)) {
                this.user = ::UserEntityFactory.getInstance_0().getUser_1(this.userName);
                if ((this.user == null)) {
                    stringBuffer.append_1("User does not exist.<br />");
                }
            } else {
                stringBuffer.append_1("User Name is not valid.<br />");
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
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
    

    function getTransformInfoInterface_0() {
        return ::UserView.getTransformInfoInterface_0.call(this);
    }
}



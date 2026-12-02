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
// package views.admin.user

::UsersValidationView <- class(::UsersView) {
    static jclassname = "UsersValidationView";
    static jpackage = "views.admin.user";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_UsersValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_UsersValidationView_1(transformInfoInterface) {
        ::UsersView.jinit_UsersView_1.call(this, transformInfoInterface);
        this.initFields_UsersValidationView();
        local httpTransformInfoInterface = this.getTransformInfoInterface_0();
        local role = httpTransformInfoInterface.getPropertiesHashMap_0().get_1(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"));
        local userRole = ::UserRoleB.getRole_1(role);
        this.userVector = ::UserEntityFactory.getInstance_0().getUsersWithRole_1(userRole);
        return this;
    }
    

    function isValid_0() {
        try {
            if ((this.userVector.size_0() > 0)) {
                return true;
            } else {
                return false;
            }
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
            return "No Users";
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
        return ::UsersView.getTransformInfoInterface_0.call(this);
    }
}



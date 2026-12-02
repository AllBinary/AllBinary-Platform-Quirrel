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
// package tags.generic.user

::UsersTag <- class(::StoreValidationTransformTag) {
    static jclassname = "UsersTag";
    static jpackage = "tags.generic.user";
    static jinterfaces = " ";
    role = null;

    function initFields_UsersTag() {
        this.role = null;
    }
    

    function jinit_UsersTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_UsersTag();
        return this;
    }
    

    function setRole_1(value) {
        this.role = value;
    }
    

    function doStartTag_0() {
        try {
            this.setName_1("Generic Users View");
            this.setObjectFile_1("views.generic.user.UsersValidationView");
            if ((this.getCommand_0() != null)) {
                this.getPropertiesHashMap_0().put_2(::UserRoleData.staticGet_NAME(), this.role);
                if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_VIEW()) == 0)) {
                } else {
                    throw ::Exception().jinit_Exception_1(("No Such View Command: " + ::jstr(this.getCommand_0())));
                }
                return ::StoreValidationTransformTag.doStartTag_0.call(this);
            }
            throw ::Exception().jinit_Exception_1("Command Null");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::UsersTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



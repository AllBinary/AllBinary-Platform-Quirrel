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

::UserTag <- class(::StoreValidationTransformTag) {
    static jclassname = "UserTag";
    static jpackage = "tags.generic.user";
    static jinterfaces = " ";
    role = null;

    function initFields_UserTag() {
        this.role = null;
    }
    

    function jinit_UserTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_UserTag();
        return this;
    }
    

    function setRole_1(value) {
        this.role = value;
        this.getPropertiesHashMap_0().put_2(::UserRoleData.staticGet_NAME(), this.role);
    }
    

    function doStartTag_0() {
        try {
            if ((this.getCommand_0() != null)) {
                if ((::jcall(this.getCommand_0(), "compareTo_1", (::GLOBALS2.staticGet_EDIT() + ::GLOBALS2.staticGet_EDIT())) == 0)) {
                    this.setName_1("Edit Session Validation User View - i.e. User Profile Edit");
                    this.setObjectFile_1("views.generic.user.EditValidationView");
                }
                if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_NEW()) == 0)) {
                    this.setName_1("New User View");
                    this.setObjectFile_1("views.generic.user.NewUserView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.INSERT) == 0)) {
                    this.setName_1("Add Validation User View");
                    this.setObjectFile_1("views.generic.user.AddValidationUserView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_VIEW()) == 0)) {
                    this.setName_1("Validation User View");
                    this.setObjectFile_1("views.generic.user.ViewValidationUserView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_EDIT()) == 0)) {
                    this.setName_1("Validation User View");
                    this.setObjectFile_1("views.generic.user.EditValidationUserView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.UPDATE) == 0)) {
                    this.setName_1("Update Validation User View");
                    this.setObjectFile_1("views.generic.user.UpdateValidationUserView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DELETE) == 0)) {
                    this.setName_1("Delete Validation User View");
                    this.setObjectFile_1("views.generic.user.DeleteValidationUserView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_BACKUP()) == 0)) {
                    throw ::Exception().jinit_Exception_1("View not implemented");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_RESTORE()) == 0)) {
                    throw ::Exception().jinit_Exception_1("View not implemented");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DROP) == 0)) {
                    throw ::Exception().jinit_Exception_1("View not implemented");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.CREATE) == 0)) {
                    throw ::Exception().jinit_Exception_1("View not implemented");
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
            return ::jinheritedstatic(::UserTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



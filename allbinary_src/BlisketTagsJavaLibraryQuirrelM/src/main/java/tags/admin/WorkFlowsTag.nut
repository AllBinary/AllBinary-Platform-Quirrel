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
// package tags.admin

::WorkFlowsTag <- class(::StoreValidationTransformTag) {
    static jclassname = "WorkFlowsTag";
    static jpackage = "tags.admin";
    static jinterfaces = " ";

    function initFields_WorkFlowsTag() {
    }
    

    function jinit_WorkFlowsTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_WorkFlowsTag();
        return this;
    }
    

    function doStartTag_0() {
        try {
            if ((this.getCommand_0() != null)) {
                if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_NEW()) == 0)) {
                    this.setName_1("New WorkFlow View");
                    this.setObjectFile_1("views.admin.workflow.NewView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.INSERT) == 0)) {
                    this.setName_1("Add Validation WorkFlow View");
                    this.setObjectFile_1("views.admin.workflow.AddValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_VIEW()) == 0)) {
                    this.setName_1("Validation WorkFlow View");
                    this.setObjectFile_1("views.admin.workflow.WorkflowsValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_EDIT()) == 0)) {
                    this.setName_1("Validation WorkFlow View");
                    this.setObjectFile_1("views.admin.workflow.EditValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.UPDATE) == 0)) {
                    this.setName_1("Update Validation WorkFlow View");
                    this.setObjectFile_1("views.admin.workflow.UpdateValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DELETE) == 0)) {
                    this.setName_1("Delete Validation WorkFlow View");
                    this.setObjectFile_1("views.admin.workflow.DeleteValidationView");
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
            return ::jinheritedstatic(::WorkFlowsTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



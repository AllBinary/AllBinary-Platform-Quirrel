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
// package tags.admin.inventory

::DownloadItemTag <- class(::StoreValidationTransformTag) {
    static jclassname = "DownloadItemTag";
    static jpackage = "tags.admin.inventory";
    static jinterfaces = " ";

    function initFields_DownloadItemTag() {
    }
    

    function jinit_DownloadItemTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_DownloadItemTag();
        return this;
    }
    

    function doStartTag_0() {
        try {
            if ((this.getCommand_0() != null)) {
                if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_VIEW()) == 0)) {
                    throw ::Exception().jinit_Exception_1(("No Such View Command: " + ::jstr(this.getCommand_0())));
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.INSERT) == 0)) {
                    this.setName_1("Add Inventory Item Validation View");
                    this.setObjectFile_1("views.admin.inventory.download.AddFileValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DELETE) == 0)) {
                    this.setName_1("Delete Inventory Item Validation View");
                    this.setObjectFile_1("views.admin.inventory.download.DeleteFileValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_EDIT()) == 0)) {
                    this.setName_1("Edit Inventory Item Validation View");
                    this.setObjectFile_1("views.admin.inventory.download.EditValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_NEW()) == 0)) {
                    this.setName_1("New Inventory Item Validation View");
                    this.setObjectFile_1("views.admin.inventory.download.NewValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.UPDATE) == 0)) {
                    this.setName_1("Update Inventory Item Validation View");
                    this.setObjectFile_1("views.admin.inventory.download.UpdateFileValidationView");
                } else {
                    throw ::Exception().jinit_Exception_1(("No Such View Command: " + ::jstr(this.getCommand_0())));
                }
                return ::StoreValidationTransformTag.doStartTag_0.call(this);
            }
            throw ::Exception().jinit_Exception_1("Command Null");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::DownloadItemTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::DownloadItemTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



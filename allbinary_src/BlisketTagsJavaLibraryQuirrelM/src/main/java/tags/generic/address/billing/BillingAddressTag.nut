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
// package tags.generic.address.billing

::BillingAddressTag <- class(::StoreValidationTransformTag) {
    static jclassname = "BillingAddressTag";
    static jpackage = "tags.generic.address.billing";
    static jinterfaces = " ";

    function initFields_BillingAddressTag() {
    }
    

    function jinit_BillingAddressTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_BillingAddressTag();
        return this;
    }
    

    function doStartTag_0() {
        try {
            if ((this.getCommand_0() != null)) {
                if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_VIEW()) == 0)) {
                    this.setName_1("Basic Billing Address View");
                    this.setObjectFile_1("views.generic.address.billing.ValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_EDIT()) == 0)) {
                    this.setName_1("Basic Billing Address View");
                    this.setObjectFile_1("views.generic.address.billing.EditValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_NEW()) == 0)) {
                    this.setName_1("Basic Billing Address View");
                    this.setObjectFile_1("views.generic.address.billing.NewValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.INSERT) == 0)) {
                    this.setName_1("Basic Billing Address View");
                    this.setObjectFile_1("views.generic.address.billing.AddValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DELETE) == 0)) {
                    this.setName_1("Basic Billing Address View");
                    this.setObjectFile_1("views.generic.address.billing.DeleteValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::BillingAddressData.staticGet_SELECT()) == 0)) {
                    this.setName_1("Basic Billing Address View");
                    this.setObjectFile_1("views.generic.address.billing.SelectValidationView");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::BillingAddressData.staticGet_SETTOSHIPPINGADDRESS()) == 0)) {
                    this.setName_1("Basic Billing Address View");
                    this.setObjectFile_1("views.generic.address.billing.SetValidationView");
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
            return ::jinheritedstatic(::BillingAddressTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::BillingAddressTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



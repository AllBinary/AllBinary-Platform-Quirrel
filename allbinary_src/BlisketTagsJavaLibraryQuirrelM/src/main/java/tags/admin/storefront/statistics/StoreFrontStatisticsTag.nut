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
// package tags.admin.storefront.statistics

::StoreFrontStatisticsTag <- class(::StoreValidationTransformTag) {
    static jclassname = "StoreFrontStatisticsTag";
    static jpackage = "tags.admin.storefront.statistics";
    static jinterfaces = " ";

    function initFields_StoreFrontStatisticsTag() {
    }
    

    function jinit_StoreFrontStatisticsTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_StoreFrontStatisticsTag();
        return this;
    }
    

    function doStartTag_0() {
        try {
            if ((this.getCommand_0() != null)) {
                if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_VIEW()) == 0)) {
                    this.setName_1("Validation StoreFrontStatistics View");
                    this.setObjectFile_1("views.admin.storefront.statistics.ValidationStoreFrontStatisticsView");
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
            return ::jinheritedstatic(::StoreFrontStatisticsTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::StoreFrontStatisticsTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



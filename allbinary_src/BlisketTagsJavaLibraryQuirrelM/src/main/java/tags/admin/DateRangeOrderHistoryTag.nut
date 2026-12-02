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

::DateRangeOrderHistoryTag <- class(::StoreValidationTransformTag) {
    static jclassname = "DateRangeOrderHistoryTag";
    static jpackage = "tags.admin";
    static jinterfaces = " ";
    logUtil = null;
    status = null;

    function initFields_DateRangeOrderHistoryTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.status = null;
    }
    

    function jinit_DateRangeOrderHistoryTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_DateRangeOrderHistoryTag();
        return this;
    }
    

    function setStatus_1(value) {
        this.status = value;
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3("Tag Start", this, this.tagStrings.DO_START_TAG);
            }
            this.setName_1("Range Order History View");
            this.setObjectFile_1("views.admin.orderhistory.DateRangeOrderHistoryView");
            if ((this.getCommand_0() != null)) {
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
            return ::jinheritedstatic(::DateRangeOrderHistoryTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



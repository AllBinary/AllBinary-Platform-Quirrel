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
// package tags.generic.advertisement

::AdvertisementTag <- class(::StoreValidationTransformTag) {
    static jclassname = "AdvertisementTag";
    static jpackage = "tags.generic.advertisement";
    static jinterfaces = " ";

    function initFields_AdvertisementTag() {
    }
    

    function jinit_AdvertisementTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_AdvertisementTag();
        return this;
    }
    

    function doStartTag_0() {
        try {
            this.setName_1("Basic Ad View");
            this.setObjectFile_1("views.generic.advertisement.ValidationView");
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
            return ::jinheritedstatic(::AdvertisementTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



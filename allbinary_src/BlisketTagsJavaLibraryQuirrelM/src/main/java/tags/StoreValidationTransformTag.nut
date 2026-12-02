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
// package tags

::StoreValidationTransformTag <- class(::ValidationTransformTag) {
    static jclassname = "StoreValidationTransformTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    logUtil = null;
    storeName = null;

    function initFields_StoreValidationTransformTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.storeName = null;
    }
    

    function jinit_StoreValidationTransformTag_0() {
        ::ValidationTransformTag.jinit_ValidationTransformTag_0.call(this);
        this.initFields_StoreValidationTransformTag();
        return this;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
        this.getPropertiesHashMap_0().put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3("Tag Start", this, this.tagStrings.DO_START_TAG);
            }
            return ::ValidationTransformTag.doStartTag_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::StoreValidationTransformTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}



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
// package admin.taghelpers

::CustomLoaderHelper <- class(::JObject) {
    static jclassname = "CustomLoaderHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;

    function initFields_CustomLoaderHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_CustomLoaderHelper_2(hashMap, pageContext) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomLoaderHelper();
        return this;
    }
    

    function jinit_CustomLoaderHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomLoaderHelper();
        return this;
    }
    

    function getWebappPath_0() {
        try {
            return ::URLGLOBALS.getWebappPath_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setWebappPath_1(path) {
        try {
            local urlGlobals = ::AppUrlGlobals().jinit_AppUrlGlobals_0();
            urlGlobals.setWebappPath_1(path);
            ::URLGLOBALS.init_1(urlGlobals);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setWebappPath()", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
}



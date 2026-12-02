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
// package views

//Replace when validation node is added
::ValidationOnlyTempUtil <- class(::JObject) {
    static jclassname = "ValidationOnlyTempUtil";
    static jpackage = "views";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_ValidationOnlyTempUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (!("ValidationOnlyTempUtil.instance" in ::jstatic)) {
            ::jstatic["ValidationOnlyTempUtil.instance"] <- null;
            ::jstatic["ValidationOnlyTempUtil.instance"] <- ::ValidationOnlyTempUtil().jinit_ValidationOnlyTempUtil_0();
        }
        return ::jstatic["ValidationOnlyTempUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ValidationOnlyTempUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ValidationOnlyTempUtil.staticGet_instance();
    }
    

    function jinit_ValidationOnlyTempUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ValidationOnlyTempUtil();
        return this;
    }
    

    function view_1(validationComponentInterface) {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("View Name: " + ::jcall(validationComponentInterface.getTransformInfoInterface_0(), "getName_0")), this, "view()");
            }
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}



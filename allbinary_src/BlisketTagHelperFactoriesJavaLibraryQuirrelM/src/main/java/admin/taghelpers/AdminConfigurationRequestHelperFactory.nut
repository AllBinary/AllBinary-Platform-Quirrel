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

::AdminConfigurationRequestHelperFactory <- class(::TagHelperFactory) {
    static jclassname = "AdminConfigurationRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_AdminConfigurationRequestHelperFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_AdminConfigurationRequestHelperFactory_0() {
        ::TagHelperFactory.jinit_TagHelperFactory_0.call(this);
        this.initFields_AdminConfigurationRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        try {
            return ::AdminConfigurationRequestHelper().jinit_AdminConfigurationRequestHelper_2(hashMap, pageContext);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}



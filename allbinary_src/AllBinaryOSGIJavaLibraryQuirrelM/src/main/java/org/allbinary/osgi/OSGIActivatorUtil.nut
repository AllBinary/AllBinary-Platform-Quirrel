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
// package org.allbinary.osgi

::OSGIActivatorUtil <- class(::JObject) {
    static jclassname = "OSGIActivatorUtil";
    static jpackage = "org.allbinary.osgi";
    static jinterfaces = " ";

    function initFields_OSGIActivatorUtil() {
    }
    

    function jinit_OSGIActivatorUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OSGIActivatorUtil();
        return this;
    }
    

    function registerAsService_3(bundleContext, anyType, serviceName) {
        ::OSGIActivatorUtil.registerAsService_4(bundleContext, anyType, serviceName, ::StdUtil.getInstance_0().createHashtable_0());
    }
    

    function registerAsService_4(bundleContext, anyType, serviceName, properties) {
        local serviceRegistration = bundleContext.registerService_3(serviceName, anyType, properties);
        local serviceReference = serviceRegistration.getReference_0();
        serviceReference = bundleContext.getServiceReference_1(serviceName);
        if ((serviceReference == ::NullServiceReferenceFactory.getInstance_0().NULL_SERVICE_REFERENCE)) {
            throw ::Exception().jinit_Exception_1("No Such Service Reference");
        }
    }
}



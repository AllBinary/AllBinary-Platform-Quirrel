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
// package org.allbinary.osgi.service

::InputAutomationServiceConsumer <- class(::JObject) {
    static jclassname = "InputAutomationServiceConsumer";
    static jpackage = "org.allbinary.osgi.service";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    osgiServiceUtil = null;
    registryName = null;
    bundleContext = null;
    osgiServiceVisitorInterface = null;

    function initFields_InputAutomationServiceConsumer() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.osgiServiceUtil = ::OSGIServiceUtil.getInstance_0();
        this.registryName = null;
        this.bundleContext = null;
        this.osgiServiceVisitorInterface = null;
    }
    

    function jinit_InputAutomationServiceConsumer_3(registryName, bundleContext, osgiServiceVisitorInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationServiceConsumer();
        this.setRegistryName_1(registryName);
        this.setBundleContext_1(bundleContext);
        this.setOsgiServiceVisitorInterface_1(osgiServiceVisitorInterface);
        return this;
    }
    

    function process_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.PROCESS);
        local vector = this.osgiServiceUtil.getServicesObjectVector_2(this.getBundleContext_0(), this.getServiceReferences_0());
        this.logUtil.putF_3((("Processing " + ::jstr(vector.size_0())) + " Services"), this, this.commonStrings.PROCESS);
        local size = vector.size_0();
        local osgiServiceInterface = null;
        for (local index = 0; (index < size); index++) {
            osgiServiceInterface = vector.get_1(index);
            if (!this.getOsgiServiceVisitorInterface_0().visit_1(osgiServiceInterface)) {
                throw ::Exception().jinit_Exception_1(("Unable to process service: " + ::jstr(osgiServiceInterface)));
            }
        }
    }
    

    function getServiceReferences_0() {
        return this.getBundleContext_0().getServiceReferences_2(this.getRegistryName_0(), null);
    }
    

    function getBundleContext_0() {
        return this.bundleContext;
    }
    

    function setBundleContext_1(aBundleContext) {
        this.bundleContext = aBundleContext;
    }
    

    function getRegistryName_0() {
        return this.registryName;
    }
    

    function setRegistryName_1(registryName) {
        this.registryName = registryName;
    }
    

    function getOsgiServiceVisitorInterface_0() {
        return this.osgiServiceVisitorInterface;
    }
    

    function setOsgiServiceVisitorInterface_1(osgiServiceVisitorInterface) {
        this.osgiServiceVisitorInterface = osgiServiceVisitorInterface;
    }
}



/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2019 AllBinary 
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
// package org.allbinary.android

::AndroidServicesUtil <- class(::JObject) {
    static jclassname = "AndroidServicesUtil";
    static jpackage = "org.allbinary.android";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidServicesUtil"];
    logUtil = null;
    resourceUtil = null;
    SERVICE_LIMIT_MAX = 0;
    IS_SERVICE_RUNNING = null;
    SERVICE_NOT_FOUND_RUNNING = null;

    function initFields_AndroidServicesUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.resourceUtil = ::ResourceUtil.getInstance_0();
        this.SERVICE_LIMIT_MAX = 1000;
        this.IS_SERVICE_RUNNING = "isServiceRunning";
        this.SERVICE_NOT_FOUND_RUNNING = "Service not found Running: ";
    }

    function jinit_AndroidServicesUtil_0() {
        if (::AndroidServicesUtil.jclinitstate[0] != 3) ::jclinit(::AndroidServicesUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidServicesUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AndroidServicesUtil.jclinitstate[0] != 3) {
            ::jclinit(::AndroidServicesUtil);
            if (!("AndroidServicesUtil.instance" in ::jstatic)) {
                ::jstatic["AndroidServicesUtil.instance"] <- null;
                ::jstatic["AndroidServicesUtil.instance"] <- ::AndroidServicesUtil().jinit_AndroidServicesUtil_0();
            }
        }
        return ::jstatic["AndroidServicesUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AndroidServicesUtil.jclinitstate[0] != 3) ::jclinit(::AndroidServicesUtil);
        ::jstatic["AndroidServicesUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidServicesUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AndroidServicesUtil.staticGet_instance();
    }
    

    function isServiceRunning_1(name) {
        local activityManager = this.resourceUtil.getContext_0().getSystemService_1(::Context.staticGet_ACTIVITY_SERVICE());
        local runningServicesList = activityManager.getRunningServices_1(this.SERVICE_LIMIT_MAX);
        local runningServiceInfo = null;
        local serviceComponent = null;
        local serviceName = null;
        local size = runningServicesList.size_0();
        for (local index = 0; (index < size); index++) {
            runningServiceInfo = runningServicesList.get_1(index);
            serviceComponent = runningServiceInfo.service;
            serviceName = ::jcall(serviceComponent, "toString_0");
            if ((::jcall(serviceName, "indexOf_1", name) >= 0)) {
                return true;
            }
        }
        this.logUtil.putF_3((this.SERVICE_NOT_FOUND_RUNNING + name), this, this.IS_SERVICE_RUNNING);
        return false;
    }
}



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

::OSGIServiceUtil <- class(::JObject) {
    static jclassname = "OSGIServiceUtil";
    static jpackage = "org.allbinary.osgi.service";
    static jinterfaces = " ";
    static jclinitstate = [0, "OSGIServiceUtil"];
    logUtil = null;

    function initFields_OSGIServiceUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::OSGIServiceUtil.jclinitstate[0] != 3) {
            ::jclinit(::OSGIServiceUtil);
            if (!("OSGIServiceUtil.instance" in ::jstatic)) {
                ::jstatic["OSGIServiceUtil.instance"] <- null;
                ::jstatic["OSGIServiceUtil.instance"] <- ::OSGIServiceUtil().jinit_OSGIServiceUtil_0();
            }
        }
        return ::jstatic["OSGIServiceUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OSGIServiceUtil.jclinitstate[0] != 3) ::jclinit(::OSGIServiceUtil);
        ::jstatic["OSGIServiceUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OSGIServiceUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OSGIServiceUtil.staticGet_instance();
    }
    

    function jinit_OSGIServiceUtil_0() {
        if (::OSGIServiceUtil.jclinitstate[0] != 3) ::jclinit(::OSGIServiceUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OSGIServiceUtil();
        return this;
    }
    

    function getServicesObjectVector_2(bundleContext, serviceReferences) {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        if ((serviceReferences != null)) {
            local size = serviceReferences.len();
            this.logUtil.putF_3(("Service References: " + ::jstr(size)), this, "getServicesObjectVector");
            for (local index = 0; (index < size); index++) {
                local serviceReference = serviceReferences[index];
                if ((serviceReference != null)) {
                    local osgiServiceInterface = bundleContext.getService_1(serviceReference);
                    if ((osgiServiceInterface == null)) {
                        throw ::Exception().jinit_Exception_1("No Service For Reference");
                    }
                    vector.add_1(osgiServiceInterface);
                }
            }
        }
        return vector;
    }
}



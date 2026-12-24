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
// package org.allbinary.logic.system.security.licensing

::ServiceClientInformationInterfaceFactory <- class(::JObject) {
    static jclassname = "ServiceClientInformationInterfaceFactory";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "ServiceClientInformationInterfaceFactory"];

    function initFields_ServiceClientInformationInterfaceFactory() {
    }

    function jinit_ServiceClientInformationInterfaceFactory_0() {
        if (::ServiceClientInformationInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::ServiceClientInformationInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ServiceClientInformationInterfaceFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ServiceClientInformationInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::ServiceClientInformationInterfaceFactory);
            if (!("ServiceClientInformationInterfaceFactory.instance" in ::jstatic)) {
                ::jstatic["ServiceClientInformationInterfaceFactory.instance"] <- null;
                ::jstatic["ServiceClientInformationInterfaceFactory.instance"] <- ::TestClientInformation().jinit_TestClientInformation_0();
            }
        }
        return ::jstatic["ServiceClientInformationInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ServiceClientInformationInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::ServiceClientInformationInterfaceFactory);
        ::jstatic["ServiceClientInformationInterfaceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ServiceClientInformationInterfaceFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ServiceClientInformationInterfaceFactory.staticGet_instance();
    }
}



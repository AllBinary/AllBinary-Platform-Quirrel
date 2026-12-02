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

    function initFields_ServiceClientInformationInterfaceFactory() {
    }

    function jinit_ServiceClientInformationInterfaceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ServiceClientInformationInterfaceFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("ServiceClientInformationInterfaceFactory.instance" in ::jstatic)) {
            ::jstatic["ServiceClientInformationInterfaceFactory.instance"] <- null;
            ::jstatic["ServiceClientInformationInterfaceFactory.instance"] <- ::TestClientInformation().jinit_TestClientInformation_0();
        }
        return ::jstatic["ServiceClientInformationInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ServiceClientInformationInterfaceFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ServiceClientInformationInterfaceFactory.staticGet_instance();
    }
}



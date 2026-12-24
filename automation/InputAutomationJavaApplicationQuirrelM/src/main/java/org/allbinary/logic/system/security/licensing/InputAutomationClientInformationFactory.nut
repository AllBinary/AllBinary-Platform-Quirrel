/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::InputAutomationClientInformationFactory <- class(::JObject) {
    static jclassname = "InputAutomationClientInformationFactory";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputAutomationClientInformationFactory"];

    function initFields_InputAutomationClientInformationFactory() {
    }

    function jinit_InputAutomationClientInformationFactory_0() {
        if (::InputAutomationClientInformationFactory.jclinitstate[0] != 3) ::jclinit(::InputAutomationClientInformationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationClientInformationFactory();
        return this;
    }
    function staticGet_instance() {
        if (::InputAutomationClientInformationFactory.jclinitstate[0] != 3) {
            ::jclinit(::InputAutomationClientInformationFactory);
            if (!("InputAutomationClientInformationFactory.instance" in ::jstatic)) {
                ::jstatic["InputAutomationClientInformationFactory.instance"] <- null;
                ::jstatic["InputAutomationClientInformationFactory.instance"] <- ::InputAutomationClientInformation().jinit_InputAutomationClientInformation_0();
            }
        }
        return ::jstatic["InputAutomationClientInformationFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::InputAutomationClientInformationFactory.jclinitstate[0] != 3) ::jclinit(::InputAutomationClientInformationFactory);
        ::jstatic["InputAutomationClientInformationFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputAutomationClientInformationFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InputAutomationClientInformationFactory.staticGet_instance();
    }
}



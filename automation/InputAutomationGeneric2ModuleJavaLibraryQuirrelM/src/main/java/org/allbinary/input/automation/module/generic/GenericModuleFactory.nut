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
// package org.allbinary.input.automation.module.generic

::GenericModuleFactory <- class(::AbstractInputAutomationFactory) {
    static jclassname = "GenericModuleFactory";
    static jpackage = "org.allbinary.input.automation.module.generic";
    static jinterfaces = " ";
    static jclinitstate = [0, "GenericModuleFactory"];

    function initFields_GenericModuleFactory() {
    }
    function staticGet_NAME() {
        if (::GenericModuleFactory.jclinitstate[0] != 3) {
            ::jclinit(::GenericModuleFactory);
            if (!("GenericModuleFactory.NAME" in ::jstatic)) {
                ::jstatic["GenericModuleFactory.NAME"] <- null;
                ::jstatic["GenericModuleFactory.NAME"] <- ("Generic" + ::InputAutomationModuleData.staticGet_MODULE_NAME_END());
            }
        }
        return ::jstatic["GenericModuleFactory.NAME"];
    }
    function staticSet_NAME(value) {
        if (::GenericModuleFactory.jclinitstate[0] != 3) ::jclinit(::GenericModuleFactory);
        ::jstatic["GenericModuleFactory.NAME"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GenericModuleFactory, ["NAME"]);
    }
    

    function jinit_GenericModuleFactory_0() {
        if (::GenericModuleFactory.jclinitstate[0] != 3) ::jclinit(::GenericModuleFactory);
        ::AbstractInputAutomationFactory.jinit_AbstractInputAutomationFactory_2.call(this, ::GenericModuleFactory.staticGet_NAME(), ::GenericModuleConfigurationJPanel().jinit_GenericModuleConfigurationJPanel_0());
        this.initFields_GenericModuleFactory();
        return this;
    }
    

    function getInstance_0() {
        local genericProfile = (this.getConfigurationJPanel_0()).getSelectedGenericProfile_0();
        local inputAutomationActionInterface = ::GenericInputAutomationAction().jinit_GenericInputAutomationAction_0();
        return ::GenericInputAutomationWorker().jinit_GenericInputAutomationWorker_4(inputAutomationActionInterface, genericProfile, ::NoMotionRectangleConstraints().jinit_NoMotionRectangleConstraints_0(), ::NoImageComparatorConstraints().jinit_NoImageComparatorConstraints_0());
    }
}



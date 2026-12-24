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
// package org.allbinary.input.automation.module.game.test

::TestModuleFactory <- class(::AbstractInputAutomationFactory) {
    static jclassname = "TestModuleFactory";
    static jpackage = "org.allbinary.input.automation.module.game.test";
    static jinterfaces = " ";
    static jclinitstate = [0, "TestModuleFactory"];
    blankModuleConfigurationJPanel = null;

    function initFields_TestModuleFactory() {
        ;
    }
    function staticGet_NAME() {
        if (::TestModuleFactory.jclinitstate[0] != 3) {
            ::jclinit(::TestModuleFactory);
            if (!("TestModuleFactory.NAME" in ::jstatic)) {
                ::jstatic["TestModuleFactory.NAME"] <- null;
                ::jstatic["TestModuleFactory.NAME"] <- ("Test New Game" + ::InputAutomationModuleData.staticGet_MODULE_NAME_END());
            }
        }
        return ::jstatic["TestModuleFactory.NAME"];
    }
    function staticSet_NAME(value) {
        if (::TestModuleFactory.jclinitstate[0] != 3) ::jclinit(::TestModuleFactory);
        ::jstatic["TestModuleFactory.NAME"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TestModuleFactory, ["NAME"]);
    }
    

    function jinit_TestModuleFactory_0() {
        if (::TestModuleFactory.jclinitstate[0] != 3) ::jclinit(::TestModuleFactory);
        ::AbstractInputAutomationFactory.jinit_AbstractInputAutomationFactory_2.call(this, ::TestModuleFactory.staticGet_NAME(), ::BlankModuleConfigurationJPanel().jinit_BlankModuleConfigurationJPanel_0());
        this.initFields_TestModuleFactory();
        return this;
    }
    

    function getName_0() {
        return ::TestModuleFactory.staticGet_NAME();
    }
    

    function getConfigurationJPanel_0() {
        return this.blankModuleConfigurationJPanel;
    }
    

    function getInstance_0() {
        return null;
    }
}



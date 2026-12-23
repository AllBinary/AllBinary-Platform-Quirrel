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
// package org.allbinary.input.automation.module

::AbstractInputAutomationFactory <- class(::InputAutomationModuleFactoryInterface) {
    static jclassname = "AbstractInputAutomationFactory";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ";
    name = null;
    jPanel = null;
    helpSet = null;

    function initFields_AbstractInputAutomationFactory() {
        ;
        ;
        ;
    }
    

    function jinit_AbstractInputAutomationFactory_3(name, jPanel, helpSet) {
        ::InputAutomationModuleFactoryInterface.jinit_InputAutomationModuleFactoryInterface_0.call(this);
        this.initFields_AbstractInputAutomationFactory();
        this.name = name;
        this.jPanel = jPanel;
        this.helpSet = helpSet;
        return this;
    }
    

    function jinit_AbstractInputAutomationFactory_2(name, jPanel) {
        ::InputAutomationModuleFactoryInterface.jinit_InputAutomationModuleFactoryInterface_0.call(this);
        this.initFields_AbstractInputAutomationFactory();
        this.name = name;
        this.jPanel = jPanel;
        local url = ::jcall(::jgetclass(this), "getResource_1", "/help/Help.hs");
        this.helpSet = ::JavaHelpUtil.getInstance_0().getHelpSet_1(url);
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getConfigurationJPanel_0() {
        return this.jPanel;
    }
    

    function getHelpSet_0() {
        return this.helpSet;
    }
}



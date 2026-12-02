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
// package org.allbinary.input.automation.osgi

::DesktopBundle <- class(::JObject) {
    static jclassname = "DesktopBundle";
    static jpackage = "org.allbinary.input.automation.osgi";
    static jinterfaces = " ";
    bundle = null;

    function initFields_DesktopBundle() {
        this.bundle = null;
    }
    function staticGet_DESKTOP_SYMBOLIC_NAME() {
        if (!("DesktopBundle.DESKTOP_SYMBOLIC_NAME" in ::jstatic)) {
            ::jstatic["DesktopBundle.DESKTOP_SYMBOLIC_NAME"] <- null;
            ::jstatic["DesktopBundle.DESKTOP_SYMBOLIC_NAME"] <- "org.knopflerfish.bundle.desktop";
        }
        return ::jstatic["DesktopBundle.DESKTOP_SYMBOLIC_NAME"];
    }
    function staticSet_DESKTOP_SYMBOLIC_NAME(value) {
        ::jstatic["DesktopBundle.DESKTOP_SYMBOLIC_NAME"] <- value;
        return value;
    };
    

    function jinit_DesktopBundle_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DesktopBundle();
        local bundleContext = ::InputAutomationBundleActivator.getBundleContext_0();
        if ((bundleContext != null)) {
            local bundleArray = bundleContext.getBundles_0();
            for (local index = 0; (index < bundleArray.len()); index++) {
                local bundle = bundleArray[index];
                local symbolicName = bundle.getSymbolicName_0();
                if ((::jcall(symbolicName, "compareTo_1", ::DesktopBundle.staticGet_DESKTOP_SYMBOLIC_NAME()) == 0)) {
                    this.bundle = bundle;
                }
            }
        } else {
            local textJDialog = ::BasicTextJDialog().jinit_BasicTextJDialog_1("BundlContext is Null");
            textJDialog.setVisible_1(true);
        }
        return this;
    }
    

    function start_0() {
        this.bundle.start_0();
    }
}



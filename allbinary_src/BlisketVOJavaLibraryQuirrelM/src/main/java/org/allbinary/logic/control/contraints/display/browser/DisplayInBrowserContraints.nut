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
// package org.allbinary.logic.control.contraints.display.browser

::DisplayInBrowserContraints <- class(::JObject) {
    static jclassname = "DisplayInBrowserContraints";
    static jpackage = "org.allbinary.logic.control.contraints.display.browser";
    static jinterfaces = " DisplayInBrowserContraintsInterface ";
    frameable = false;
    mountable = false;
    quickFrameable = false;
    mountedLink = null;

    function initFields_DisplayInBrowserContraints() {
        this.frameable = false;
        this.mountable = false;
        this.quickFrameable = false;
        this.mountedLink = null;
    }
    

    function jinit_DisplayInBrowserContraints_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DisplayInBrowserContraints();
        return this;
    }
    

    function isMountable_0() {
        return this.mountable;
    }
    

    function setMountable_1(mountable) {
        this.mountable = mountable;
    }
    

    function isFrameable_0() {
        return this.frameable;
    }
    

    function setFrameable_1(frameable) {
        this.frameable = frameable;
    }
    

    function isQuickFrameable_0() {
        return this.quickFrameable;
    }
    

    function setQuickFrameable_1(quickFrameable) {
        this.quickFrameable = quickFrameable;
    }
    

    function getMountedLink_0() {
        return this.mountedLink;
    }
    

    function setMountedLink_1(mountedLink) {
        this.mountedLink = mountedLink;
    }
}



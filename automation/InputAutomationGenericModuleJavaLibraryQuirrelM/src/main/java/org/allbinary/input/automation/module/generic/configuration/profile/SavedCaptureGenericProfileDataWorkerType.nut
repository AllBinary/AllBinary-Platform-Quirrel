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
// package org.allbinary.input.automation.module.generic.configuration.profile

::SavedCaptureGenericProfileDataWorkerType <- class(::GenericProfileDataWorkerType) {
    static jclassname = "SavedCaptureGenericProfileDataWorkerType";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile";
    static jinterfaces = " ";
    static jclinitstate = [0, "SavedCaptureGenericProfileDataWorkerType"];
    path = null;
    lastFrame = 0;

    function initFields_SavedCaptureGenericProfileDataWorkerType() {
        ;
        ;
    }
    function staticGet_SAVED_CAPTURE() {
        if (::SavedCaptureGenericProfileDataWorkerType.jclinitstate[0] != 3) {
            ::jclinit(::SavedCaptureGenericProfileDataWorkerType);
            if (!("SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE" in ::jstatic)) {
                ::jstatic["SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE"] <- null;
                ::jstatic["SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE"] <- ::SavedCaptureGenericProfileDataWorkerType().jinit_SavedCaptureGenericProfileDataWorkerType_3(("Saved " + ::jcall(::InputImageType.staticGet_CAPTURE(), "getName_0")), "c:\\share\\captures\\2\\", 100);
            }
        }
        return ::jstatic["SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE"];
    }
    function staticSet_SAVED_CAPTURE(value) {
        if (::SavedCaptureGenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::SavedCaptureGenericProfileDataWorkerType);
        ::jstatic["SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SavedCaptureGenericProfileDataWorkerType, ["SAVED_CAPTURE"]);
    }
    

    function jinit_SavedCaptureGenericProfileDataWorkerType_3(name, path, lastFrame) {
        if (::SavedCaptureGenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::SavedCaptureGenericProfileDataWorkerType);
        ::GenericProfileDataWorkerType.jinit_GenericProfileDataWorkerType_1.call(this, name);
        this.initFields_SavedCaptureGenericProfileDataWorkerType();
        this.setPath_1(path);
        this.setLastFrame_1(lastFrame);
        return this;
    }
    

    function getPath_0() {
        return this.path;
    }
    

    function setPath_1(path) {
        this.path = path;
    }
    

    function getLastFrame_0() {
        return this.lastFrame;
    }
    

    function setLastFrame_1(lastFrame) {
        this.lastFrame = lastFrame;
    }
}



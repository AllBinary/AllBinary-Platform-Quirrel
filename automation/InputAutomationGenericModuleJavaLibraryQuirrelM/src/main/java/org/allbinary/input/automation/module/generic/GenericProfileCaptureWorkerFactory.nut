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

::GenericProfileCaptureWorkerFactory <- class(::JObject) {
    static jclassname = "GenericProfileCaptureWorkerFactory";
    static jpackage = "org.allbinary.input.automation.module.generic";
    static jinterfaces = " ";

    function initFields_GenericProfileCaptureWorkerFactory() {
    }
    

    function jinit_GenericProfileCaptureWorkerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileCaptureWorkerFactory();
        return this;
    }
    

    function getInstance_1(genericProfile) {
        local vector = genericProfile.getGenericProfileDataWorkerTypeVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local genericProfileDataWorkerType = vector.get_1(index);
            if ((genericProfileDataWorkerType == ::GenericProfileDataWorkerType.staticGet_SCREEN_CAPTURE())) {
                return ::ScreenCaptureImagesWorker().jinit_ScreenCaptureImagesWorker_0();
            } else if ((genericProfileDataWorkerType == ::GenericProfileDataWorkerType.staticGet_SAVED_CAPTURE())) {
                return ::SavedCaptureImagesWorker().jinit_SavedCaptureImagesWorker_1(genericProfileDataWorkerType);
            }
        }
        throw ::Exception().jinit_Exception_1("No CaptureWorkerInterface specified in GenericProfile");
    }
}



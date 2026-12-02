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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output

::ImageActionScriptOutputProcessor <- class(::JObject) {
    static jclassname = "ImageActionScriptOutputProcessor";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_ImageActionScriptOutputProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_ImageActionScriptOutputProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageActionScriptOutputProcessor();
        return this;
    }
    

    function process_2(imageActionScriptOutputInterface, frame) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        logUtil.putF_3(("Start - Processing at: " + ::jcall(imageActionScriptOutputInterface, "toString_0")), "ImageActionScriptOutputProcessor", commonStrings.PROCESS);
        local imageTypes = imageActionScriptOutputInterface.getImageTypes_0();
        local vector = imageTypes.getVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local imageType = vector.get_1(index);
            local imageIOInterface = ::InputImageIOInterfaceFactory.getInstance_1(imageType);
            imageIOInterface.save_1(frame);
        }
    }
}



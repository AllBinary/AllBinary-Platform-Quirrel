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
// package org.allbinary.logic.visual.transform.info.objectConfig.generator

::BasicGenerator <- class(::TransformInfoObjectConfigGenerator) {
    static jclassname = "BasicGenerator";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig.generator";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_BasicGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_BasicGenerator_0() {
        ::TransformInfoObjectConfigGenerator.jinit_TransformInfoObjectConfigGenerator_0.call(this);
        this.initFields_BasicGenerator();
        return this;
    }
    

    function process_1(input) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3("Processing", this, this.commonStrings.PROCESS);
        }
        return input;
    }
}



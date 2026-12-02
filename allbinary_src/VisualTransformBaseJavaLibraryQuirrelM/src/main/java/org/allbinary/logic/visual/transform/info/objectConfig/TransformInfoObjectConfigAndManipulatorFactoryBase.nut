/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.visual.transform.info.objectConfig

::TransformInfoObjectConfigAndManipulatorFactoryBase <- class(::JObject) {
    static jclassname = "TransformInfoObjectConfigAndManipulatorFactoryBase";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig";
    static jinterfaces = " TransformInfoObjectConfigAndManipulatorFactoryInterface ";
    commonStrings = null;

    function initFields_TransformInfoObjectConfigAndManipulatorFactoryBase() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectConfigAndManipulatorFactoryBase();
        return this;
    }
    

    // jquirrel overload: AbeClientInformationInterface TransformInfoInterface AbPath
    function getInstance_3(abeClientInformation, transformInfoInterface, objectConfigFileAbPath) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getInstance_2(abeClientInformation, transformInfoInterface) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    // jquirrel overload: AbeClientInformationInterface TransformInfoInterface Document
    // Quirrel: getInstance_3 (abeClientInformation, transformInfoInterface, document) left out: Java overloads with the same arity and the same body as the getInstance_3 above (Quirrel rejects a duplicate class member)
}



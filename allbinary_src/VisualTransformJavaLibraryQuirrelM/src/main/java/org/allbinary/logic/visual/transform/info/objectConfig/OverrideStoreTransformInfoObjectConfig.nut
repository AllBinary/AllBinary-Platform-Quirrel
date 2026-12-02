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
// package org.allbinary.logic.visual.transform.info.objectConfig

::OverrideStoreTransformInfoObjectConfig <- class(::GenericStoreTransformInfoObjectConfig) {
    static jclassname = "OverrideStoreTransformInfoObjectConfig";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig";
    static jinterfaces = " ";

    function initFields_OverrideStoreTransformInfoObjectConfig() {
    }
    

    function jinit_OverrideStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface) {
        ::GenericStoreTransformInfoObjectConfig.jinit_GenericStoreTransformInfoObjectConfig_2.call(this, abeClientInformation, transformInfoInterface);
        this.initFields_OverrideStoreTransformInfoObjectConfig();
        return this;
    }
    

    function jinit_OverrideStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document) {
        ::GenericStoreTransformInfoObjectConfig.jinit_GenericStoreTransformInfoObjectConfig_3.call(this, abeClientInformation, transformInfoInterface, document);
        this.initFields_OverrideStoreTransformInfoObjectConfig();
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function jinit_OverrideStoreTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type_) {
        ::GenericStoreTransformInfoObjectConfig.jinit_GenericStoreTransformInfoObjectConfig_4.call(this, abeClientInformation, transformInfoInterface, name, type_);
        this.initFields_OverrideStoreTransformInfoObjectConfig();
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function generate_1(objectConfigDocument) {
        local newObjectConfigDocument = ::GenericStoreTransformInfoObjectConfig.generate_1.call(this, objectConfigDocument);
        return newObjectConfigDocument;
    }
}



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
// package org.allbinary.logic.visual.transform

::TransformInfoCustomUriTransformer <- class(::BasicTransformer) {
    static jclassname = "TransformInfoCustomUriTransformer";
    static jpackage = "org.allbinary.logic.visual.transform";
    static jinterfaces = " ";

    function initFields_TransformInfoCustomUriTransformer() {
    }
    

    function jinit_TransformInfoCustomUriTransformer_2(abeClientInformation, transformInfoInterface) {
        ::BasicTransformer.jinit_BasicTransformer_2.call(this, abeClientInformation, transformInfoInterface);
        this.initFields_TransformInfoCustomUriTransformer();
        local transformInfoObjectConfigInterface = ::TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface);
        this.setURIResolver_1(::CustomUriResolver().jinit_CustomUriResolver_2(transformInfoObjectConfigInterface.getImportUriPath_0(), this.getURIResolver_0()));
        return this;
    }
}



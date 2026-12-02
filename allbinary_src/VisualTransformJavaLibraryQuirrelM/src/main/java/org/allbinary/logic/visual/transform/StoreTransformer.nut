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

::StoreTransformer <- class(::BasicTransformer) {
    static jclassname = "StoreTransformer";
    static jpackage = "org.allbinary.logic.visual.transform";
    static jinterfaces = " ";

    function initFields_StoreTransformer() {
    }
    

    function jinit_StoreTransformer_2(abeClientInformation, transformInfoInterface) {
        ::BasicTransformer.jinit_BasicTransformer_2.call(this, abeClientInformation, transformInfoInterface);
        this.initFields_StoreTransformer();
        this.setURIResolver_1(::StoreUriResolver().jinit_StoreUriResolver_2(this.getTransformInfoInterface_0(), this.getURIResolver_0()));
        return this;
    }
}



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

::ContextTransformer <- class(::BasicTransformer) {
    static jclassname = "ContextTransformer";
    static jpackage = "org.allbinary.logic.visual.transform";
    static jinterfaces = " ";

    function initFields_ContextTransformer() {
    }
    

    function jinit_ContextTransformer_2(abeClientInformation, transformInfoInterface) {
        ::BasicTransformer.jinit_BasicTransformer_2.call(this, abeClientInformation, transformInfoInterface);
        this.initFields_ContextTransformer();
        this.setURIResolver_1(::ContextUriResolver().jinit_ContextUriResolver_1(this.getURIResolver_0()));
        return this;
    }
}



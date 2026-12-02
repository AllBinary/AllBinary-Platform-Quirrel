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
// package org.allbinary.logic.system.loader

::SecuredNativeLibraryHelperWrapper <- class(::NativeLibraryHelperWrapper) {
    static jclassname = "SecuredNativeLibraryHelperWrapper";
    static jpackage = "org.allbinary.logic.system.loader";
    static jinterfaces = " ";
    securedNativeLibraryInterface = null;

    function initFields_SecuredNativeLibraryHelperWrapper() {
        ;
    }
    

    function jinit_SecuredNativeLibraryHelperWrapper_1(securedNativeLibraryInterface) {
        ::NativeLibraryHelperWrapper.jinit_NativeLibraryHelperWrapper_1.call(this, securedNativeLibraryInterface.getLibraryName_0());
        this.initFields_SecuredNativeLibraryHelperWrapper();
        this.securedNativeLibraryInterface = securedNativeLibraryInterface;
        return this;
    }
    

    function unlock_1(abeClientInformation) {
        return this.securedNativeLibraryInterface.unlock_1(::AbKeys.getInstance_0().getKey_2(abeClientInformation, ::jcall(this.securedNativeLibraryInterface, "getName_0")));
    }
}



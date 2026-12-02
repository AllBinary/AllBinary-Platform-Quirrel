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
// package org.allbinary.thirdparty.store

::NoThirdPartyStore <- class(::ThirdPartyStore) {
    static jclassname = "NoThirdPartyStore";
    static jpackage = "org.allbinary.thirdparty.store";
    static jinterfaces = " ";

    function initFields_NoThirdPartyStore() {
    }
    

    function jinit_NoThirdPartyStore_0() {
        ::ThirdPartyStore.jinit_ThirdPartyStore_1.call(this, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.initFields_NoThirdPartyStore();
        return this;
    }
    

    function authorize_1(clientInformationInterface) {
        this.setAuthorized_1(true);
    }
}



/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.data.tables.generator

::IdGeneratorEntityFactory <- class(::JObject) {
    static jclassname = "IdGeneratorEntityFactory";
    static jpackage = "org.allbinary.data.tables.generator";
    static jinterfaces = " ";

    function initFields_IdGeneratorEntityFactory() {
    }
    

    function jinit_IdGeneratorEntityFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_IdGeneratorEntityFactory();
        return this;
    }
    

    function getInstance_0() {
        try {
            return ::IdGeneratorEntity().jinit_IdGeneratorEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, "ServerLicenseRequestEntityFactory", commonStrings.GET_INSTANCE, e);
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}



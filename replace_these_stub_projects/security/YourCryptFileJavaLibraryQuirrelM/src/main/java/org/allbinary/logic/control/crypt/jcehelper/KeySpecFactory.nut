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
// package org.allbinary.logic.control.crypt.jcehelper

::KeySpecFactory <- class(::JObject) {
    static jclassname = "KeySpecFactory";
    static jpackage = "org.allbinary.logic.control.crypt.jcehelper";
    static jinterfaces = " ";

    function initFields_KeySpecFactory() {
    }
    function staticGet_DES() {
        if (!("KeySpecFactory.DES" in ::jstatic)) {
            ::jstatic["KeySpecFactory.DES"] <- null;
            ::jstatic["KeySpecFactory.DES"] <- "DES";
        }
        return ::jstatic["KeySpecFactory.DES"];
    }
    function staticSet_DES(value) {
        ::jstatic["KeySpecFactory.DES"] <- value;
        return value;
    };
    function staticGet_DESEDE() {
        if (!("KeySpecFactory.DESEDE" in ::jstatic)) {
            ::jstatic["KeySpecFactory.DESEDE"] <- null;
            ::jstatic["KeySpecFactory.DESEDE"] <- "DESede";
        }
        return ::jstatic["KeySpecFactory.DESEDE"];
    }
    function staticSet_DESEDE(value) {
        ::jstatic["KeySpecFactory.DESEDE"] <- value;
        return value;
    };
    

    function jinit_KeySpecFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeySpecFactory();
        return this;
    }
    

    function getInstance_2(algorithm, keyData) {
        return null;
    }
}



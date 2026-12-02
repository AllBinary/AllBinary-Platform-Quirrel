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
// package org.allbinary.business.installer

::Portion <- class(::JObject) {
    static jclassname = "Portion";
    static jpackage = "org.allbinary.business.installer";
    static jinterfaces = " ";
    current = null;
    total = null;

    function initFields_Portion() {
        ;
        ;
    }
    

    function jinit_Portion_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Portion();
        this.current = hashMap.get_1("current");
        this.total = hashMap.get_1("total");
        return this;
    }
    

    function getCurrent_0() {
        return this.current;
    }
    

    function getTotal_0() {
        return this.total;
    }
}



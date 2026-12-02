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
// package org.allbinary.game.layer.capital

::Capital <- class(::JObject) {
    static jclassname = "Capital";
    static jpackage = "org.allbinary.game.layer.capital";
    static jinterfaces = " ";
    value = 0;

    function initFields_Capital() {
        this.value = 0;
    }
    

    function jinit_Capital_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Capital();
        return this;
    }
    

    function getTotalMoney_0() {
        return this.value;
    }
    

    function removeMoney_1(points) {
        this.value = ::jint(this.value - points);
    }
    

    function addMoney_1(points) {
        this.value = ::jint(this.value + points);
    }
}



/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input.form

::NullRTSFormInputFactory <- class(::JObject) {
    static jclassname = "NullRTSFormInputFactory";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullRTSFormInputFactory"];

    function initFields_NullRTSFormInputFactory() {
    }

    function jinit_NullRTSFormInputFactory_0() {
        if (::NullRTSFormInputFactory.jclinitstate[0] != 3) ::jclinit(::NullRTSFormInputFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullRTSFormInputFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::NullRTSFormInputFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullRTSFormInputFactory);
            if (!("NullRTSFormInputFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["NullRTSFormInputFactory.SINGLETON"] <- null;
                ::jstatic["NullRTSFormInputFactory.SINGLETON"] <- ::RTSFormInput().jinit_RTSFormInput_1(::BasicGroupFactory.getInstance_0().NONE_ARRAY);
            }
        }
        return ::jstatic["NullRTSFormInputFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NullRTSFormInputFactory.jclinitstate[0] != 3) ::jclinit(::NullRTSFormInputFactory);
        ::jstatic["NullRTSFormInputFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullRTSFormInputFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NullRTSFormInputFactory.staticGet_SINGLETON();
    }
}



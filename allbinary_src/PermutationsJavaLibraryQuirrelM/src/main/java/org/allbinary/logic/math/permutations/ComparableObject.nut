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
// package org.allbinary.logic.math.permutations

::ComparableObject <- class(::JObject) {
    static jclassname = "ComparableObject";
    static jpackage = "org.allbinary.logic.math.permutations";
    static jinterfaces = " Comparable ";

    function initFields_ComparableObject() {
    }

    function jinit_ComparableObject_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ComparableObject();
        return this;
    }
    

    function compareTo_1(anyType) {
        if ((::jcall(::TsUtil.getInstance_0(), "hashCode_1", this) < ::jcall(::TsUtil.getInstance_0(), "hashCode_1", anyType))) {
            return ::jint(-1);
        } else if ((::jcall(::TsUtil.getInstance_0(), "hashCode_1", this) > ::jcall(::TsUtil.getInstance_0(), "hashCode_1", anyType))) {
            return 1;
        }
        return 0;
    }
}



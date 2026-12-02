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
// package org.allbinary.logic.util.queue

::BasicQueue <- class(::JObject) {
    static jclassname = "BasicQueue";
    static jpackage = "org.allbinary.logic.util.queue";
    static jinterfaces = " ";
    queueVector = null;

    function initFields_BasicQueue() {
        this.queueVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_BasicQueue_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicQueue();
        return this;
    }
    

    function offer_1(anyType) {
        this.queueVector.add_1(anyType);
        return true;
    }
    

    function remove_1(anyType) {
        this.queueVector.remove_1(anyType);
    }
    

    function removeLast_0() {
        local anyType = this.queueVector.get_1(::jint(this.queueVector.size_0() - 1));
        this.queueVector.remove_1(anyType);
        return anyType;
    }
}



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
// package org.allbinary.graphics.color

::BasicColorArrayIndexer <- class(::JObject) {
    static jclassname = "BasicColorArrayIndexer";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    basicColorArray = null;
    circularIndexUtil = null;

    function initFields_BasicColorArrayIndexer() {
        ;
        ;
    }
    

    function jinit_BasicColorArrayIndexer_1(basicColorArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicColorArrayIndexer();
        this.basicColorArray = basicColorArray;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.basicColorArray.len());
        return this;
    }
    

    function next_0() {
        this.circularIndexUtil.next_0();
    }
    

    function get_0() {
        return this.basicColorArray[this.circularIndexUtil.getIndex_0()];
    }
    

    function getBasicColorArray_0() {
        return this.basicColorArray;
    }
}



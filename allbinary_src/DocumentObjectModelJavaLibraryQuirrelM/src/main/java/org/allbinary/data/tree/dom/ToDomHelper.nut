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
// package org.allbinary.data.tree.dom

::ToDomHelper <- class(::JObject) {
    static jclassname = "ToDomHelper";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";

    function initFields_ToDomHelper() {
    }
    

    function jinit_ToDomHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ToDomHelper();
        return this;
    }
    

    function convertNull_1(value) {
        if ((value == null)) {
            value = ::StringUtil.getInstance_0().NULL_STRING;
        }
        return value;
    }
}



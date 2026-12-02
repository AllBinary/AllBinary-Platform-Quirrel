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

::DomNodeListHelper <- class(::JObject) {
    static jclassname = "DomNodeListHelper";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";

    function initFields_DomNodeListHelper() {
    }

    function jinit_DomNodeListHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DomNodeListHelper();
        return this;
    }
    

    function getVector_1(nodeList) {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = nodeList.getLength_0();
        for (local index = 0; (index < size); index++) {
            vector.add_1(::DomNodeHelper.getTextNodeValue_1(nodeList.item_1(index)));
        }
        return vector;
    }
}



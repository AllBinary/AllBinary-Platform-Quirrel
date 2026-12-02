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

::BasicErrorNodeUtil <- class(::JObject) {
    static jclassname = "BasicErrorNodeUtil";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";

    function initFields_BasicErrorNodeUtil() {
    }
    

    function jinit_BasicErrorNodeUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicErrorNodeUtil();
        return this;
    }
    

    function get_2(document, errorText) {
        try {
            local node = document.createElement_1(::ErrorData.getInstance_0().NAME);
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::ErrorData.getInstance_0().TEXT, errorText));
            return node;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw ::Exception().jinit_Exception_1("Error Node Creation Failure");
            } else {
                throw jcaught0;
            }
        }
    }
}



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
// package org.allbinary.business.user.commerce.inventory.item

::ItemFactoryUnused <- class(::JObject) {
    static jclassname = "ItemFactoryUnused";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " ";

    function initFields_ItemFactoryUnused() {
    }
    

    function jinit_ItemFactoryUnused_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ItemFactoryUnused();
        return this;
    }
    

    // jquirrel overload: HashMap
    function getInstance_1_jo1(hashMap) {
        return ::Item().jinit_Item_1(hashMap);
    }
    

    // jquirrel overload: HttpServletRequest
    function getInstance_1_jo2(request) {
        return ::Item().jinit_Item_1(::RequestParams().jinit_RequestParams_1(request).toHashMap_0());
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "HashMap")) return this.getInstance_1_jo1(jarg0);
        return this.getInstance_1_jo2(jarg0);
    }
}



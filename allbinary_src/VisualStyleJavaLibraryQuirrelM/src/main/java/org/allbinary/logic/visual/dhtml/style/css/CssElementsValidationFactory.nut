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
// package org.allbinary.logic.visual.dhtml.style.css

::CssElementsValidationFactory <- class(::JObject) {
    static jclassname = "CssElementsValidationFactory";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css";
    static jinterfaces = " ";

    function initFields_CssElementsValidationFactory() {
    }
    

    function jinit_CssElementsValidationFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssElementsValidationFactory();
        return this;
    }
    

    // jquirrel overload: BasicArrayList
    function getInstance_1_jo1(cssElementStyleNodeList) {
        local styles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = cssElementStyleNodeList.size_0();
        local cssElementStyleNode = null;
        local cssValidationInterface = null;
        for (local index = 0; (index < size); index++) {
            cssElementStyleNode = cssElementStyleNodeList.get_1(index);
            cssValidationInterface = ::CssElementValidationFactory.getInstance_1(cssElementStyleNode);
            styles.add_1(cssValidationInterface);
        }
        return styles;
    }
    

    // jquirrel overload: HashMap
    function getInstance_1_jo2(hashMap) {
        local styles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return styles;
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "BasicArrayList")) return this.getInstance_1_jo1(jarg0);
        return this.getInstance_1_jo2(jarg0);
    }
}



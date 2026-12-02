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
// package org.allbinary.logic.visual.dhtml.style.css.property

::CssPropertiesValidationFactory <- class(::JObject) {
    static jclassname = "CssPropertiesValidationFactory";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property";
    static jinterfaces = " ";

    function initFields_CssPropertiesValidationFactory() {
    }
    

    function jinit_CssPropertiesValidationFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertiesValidationFactory();
        return this;
    }
    

    // jquirrel overload: NodeList
    function getInstance_1_jo1(nodeList) {
        local propertiesVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local node = nodeList.item_1(index);
            if ((::jcall(node.getNodeName_0(), "compareTo_1", ::CssPropertyData.getInstance_0().NAME) == 0)) {
                local cssPropertyValidationInterface = ::CssPropertyValidationFactory.getInstance_1(node);
                propertiesVector.add_1(cssPropertyValidationInterface);
            }
        }
        return propertiesVector;
    }
    

    // jquirrel overload: HashMap
    function getInstance_1_jo2(hashMap) {
        local styles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return styles;
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "NodeList")) return this.getInstance_1_jo1(jarg0);
        return this.getInstance_1_jo2(jarg0);
    }
}



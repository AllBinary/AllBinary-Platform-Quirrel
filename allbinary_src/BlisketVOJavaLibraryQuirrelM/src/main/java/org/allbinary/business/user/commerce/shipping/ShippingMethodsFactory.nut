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
// package org.allbinary.business.user.commerce.shipping

::ShippingMethodsFactory <- class(::JObject) {
    static jclassname = "ShippingMethodsFactory";
    static jpackage = "org.allbinary.business.user.commerce.shipping";
    static jinterfaces = " ";
    static jclinitstate = [0, "ShippingMethodsFactory"];
    defaultShippingMethodInterface = null;
    document = null;
    shippingVector = null;

    function initFields_ShippingMethodsFactory() {
        ;
        ;
        ;
    }
    function staticGet_SHIPPINGMETHODSFILEPATHSTRING() {
        if (::ShippingMethodsFactory.jclinitstate[0] != 3) {
            ::jclinit(::ShippingMethodsFactory);
            if (!("ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING" in ::jstatic)) {
                ::jstatic["ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING"] <- null;
                ::jstatic["ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING"] <- null;
            }
        }
        return ::jstatic["ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING"];
    }
    function staticSet_SHIPPINGMETHODSFILEPATHSTRING(value) {
        if (::ShippingMethodsFactory.jclinitstate[0] != 3) ::jclinit(::ShippingMethodsFactory);
        ::jstatic["ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING"] <- value;
        return value;
    };
    function staticGet_SHIPPINGMETHODSFILENAME() {
        if (!("ShippingMethodsFactory.SHIPPINGMETHODSFILENAME" in ::jstatic)) ::jstatic["ShippingMethodsFactory.SHIPPINGMETHODSFILENAME"] <- "shippingMethods.xml";
        return ::jstatic["ShippingMethodsFactory.SHIPPINGMETHODSFILENAME"];
    }
    function staticSet_SHIPPINGMETHODSFILENAME(value) {
        if (::ShippingMethodsFactory.jclinitstate[0] != 3) ::jclinit(::ShippingMethodsFactory);
        ::jstatic["ShippingMethodsFactory.SHIPPINGMETHODSFILENAME"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ShippingMethodsFactory, ["SHIPPINGMETHODSFILEPATHSTRING"]);
        {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local sep = ::AbPathData.getInstance_0().SEPARATOR;
        stringBuffer.append_1(sep);
        stringBuffer.append_1("generic");
        stringBuffer.append_1(sep);
        stringBuffer.append_1("shipping");
        stringBuffer.append_1(sep);
        ::ShippingMethodsFactory.staticSet_SHIPPINGMETHODSFILEPATHSTRING(::jcall(stringBuffer, "toString_0"));
        }
        ::jstaticfields(::ShippingMethodsFactory, ["SHIPPINGMETHODSFILENAME"]);
    }
    
    

    function jinit_ShippingMethodsFactory_2(abeClientInformation, storeFrontInterface) {
        if (::ShippingMethodsFactory.jclinitstate[0] != 3) ::jclinit(::ShippingMethodsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShippingMethodsFactory();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local sep = ::AbPathData.getInstance_0().SEPARATOR;
        stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
        stringBuffer.append_1(::jcall(storeFrontInterface, "getName_0"));
        stringBuffer.append_1(sep);
        stringBuffer.append_1(::ShippingMethodsFactory.staticGet_SHIPPINGMETHODSFILEPATHSTRING());
        local abPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::ShippingMethodsFactory.staticGet_SHIPPINGMETHODSFILENAME());
        local data = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(abPath);
        this.document = ::DomDocumentHelper.create_1(data);
        this.shippingVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local nodeList = this.document.getElementsByTagName_1(::ShippingMethodsData.staticGet_NAME());
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local node = nodeList.item_1(index);
            local shippingMethodNodeChildren = node.getChildNodes_0();
            local shippingMethodNameNode = ::DomSearchHelper.getNode_2(::ShippingMethodData.staticGet_NAME(), shippingMethodNodeChildren);
            local classNameNode = ::DomSearchHelper.getNode_2(::DynamicObjectData.staticGet_NAME(), shippingMethodNameNode.getChildNodes_0());
            local shippingMethodClassName = ::DomNodeHelper.getTextNodeValue_1(classNameNode);
            local shippingMethodInterface = ::AbeFactory.getInstance_0().getInstance_2(abeClientInformation, shippingMethodClassName);
            this.shippingVector.add_1(shippingMethodInterface);
            local defaultShippingMethodNameNode = ::DomSearchHelper.getNode_2(::ShippingMethodData.staticGet_DEFAULT(), shippingMethodNameNode.getChildNodes_0());
            local defaultShippingMethodNameNodeValue = ::DomNodeHelper.getTextNodeValue_1(defaultShippingMethodNameNode);
            if (((defaultShippingMethodNameNodeValue != null) && (::jcall(defaultShippingMethodNameNodeValue, "compareTo_1", ::ShippingMethodData.staticGet_DEFAULT()) == 0))) {
                this.defaultShippingMethodInterface = shippingMethodInterface;
            }
        }
        if ((this.shippingVector.size_0() < 1)) {
            this.defaultShippingMethodInterface = ::BasicWeightShippingModuleView().jinit_BasicWeightShippingModuleView_0();
            this.shippingVector.add_1(this.defaultShippingMethodInterface);
            this.shippingVector.add_1(::NoShippingModuleView().jinit_NoShippingModuleView_0());
        }
        return this;
    }
    

    function getInstance_0() {
        return this.shippingVector;
    }
    

    function getDefaultInstance_0() {
        return this.defaultShippingMethodInterface;
    }
}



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
// package views.business.context.modules.storefront.customizer

::CustomizerUtil <- class(::JObject) {
    static jclassname = "CustomizerUtil";
    static jpackage = "views.business.context.modules.storefront.customizer";
    static jinterfaces = " ";
    static jclinitstate = [0, "CustomizerUtil"];
    logUtil = null;

    function initFields_CustomizerUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::CustomizerUtil.jclinitstate[0] != 3) {
            ::jclinit(::CustomizerUtil);
            if (!("CustomizerUtil.instance" in ::jstatic)) {
                ::jstatic["CustomizerUtil.instance"] <- null;
                ::jstatic["CustomizerUtil.instance"] <- ::CustomizerUtil().jinit_CustomizerUtil_0();
            }
        }
        return ::jstatic["CustomizerUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::CustomizerUtil.jclinitstate[0] != 3) ::jclinit(::CustomizerUtil);
        ::jstatic["CustomizerUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CustomizerUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CustomizerUtil.staticGet_instance();
    }
    

    function jinit_CustomizerUtil_0() {
        if (::CustomizerUtil.jclinitstate[0] != 3) ::jclinit(::CustomizerUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomizerUtil();
        return this;
    }
    

    function getTransformInfoInterfaceToCustomize_2(customizerTransformInfoInterface, transformInfoInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(customizerTransformInfoInterface, "getName_0")), this, "getTransformInfoInterfaceToCustomize()");
        }
        local transformInfoEntityInterface = ::TransformInfoEntityBuilder.getInstance_0();
        local viewName = ::jcall(transformInfoInterface, "getName_0");
        local httpTransformInfoInterface = customizerTransformInfoInterface;
        local customizedTransformInfoInterface = transformInfoEntityInterface.get_3(viewName, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0());
        return customizedTransformInfoInterface;
    }
    

    function getTransformInfoObjectConfigComponentNodesToCustomize_2(customizerTransformInfoInterface, transformInfoInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(customizerTransformInfoInterface, "getName_0")), this, "getTransformInfoObjectConfigComponentNodesToCustomize()");
        }
        local transformInfoEntityInterface = ::TransformInfoEntityBuilder.getInstance_0();
        local viewName = ::jcall(transformInfoInterface, "getName_0");
        local httpTransformInfoInterface = customizerTransformInfoInterface;
        local customizedTransformInfoInterface = transformInfoEntityInterface.get_3(viewName, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0());
        return this.getTransformInfoObjectConfigComponentNodes_1(customizedTransformInfoInterface);
    }
    

    function getTransformInfoObjectConfigComponentNodes_1(transformInfoInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, "getTransformInfoObjectConfigComponentNodes()");
        }
        local transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface_0();
        return transformInfoObjectConfigInterface.getTransforms_0();
    }
    

    function getTransformInfoObjectConfigGroupComponentNodes_1(transformInfoInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, "getTransformInfoObjectConfigComponentNodes()");
        }
        local transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface_0();
        return transformInfoObjectConfigInterface.getGroupTransforms_0();
    }
    

    function insert_2(transformInfoInterface, domNodeInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, "insert()");
        }
        local transformInfoEntityInterface = ::TransformInfoEntityBuilder.getInstance_0();
        local allViewsToBeModified = this.getTransformInfoObjectConfigGroupComponentNodes_1(transformInfoInterface);
        local document = ::DomDocumentHelper.create_0();
        document.appendChild_1(domNodeInterface.toXmlNode_1(document));
        local documentString = ::XmlDocumentHelper.toString_1(document);
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            stringBuffer.append_1("Total Views For Modification: ");
            stringBuffer.appendint_1(allViewsToBeModified.size_0());
            stringBuffer.append_1(" New Xml/Data: ");
            stringBuffer.append_1(documentString);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "insert()");
        }
        transformInfoInterface.setData_1(documentString);
        local size = allViewsToBeModified.size_0();
        for (local index = 0; (index < size); index++) {
            local transformInfo = allViewsToBeModified.get_1(index);
            local viewNameOfViewToBeModified = ::jcall(transformInfo, "getName_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(::jcall(transformInfoInterface, "getName_0"));
                stringBuffer.append_1(" is modifying view: ");
                stringBuffer.append_1(viewNameOfViewToBeModified);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "insert()");
            }
            local httpTransformInfoInterface = transformInfoInterface;
            local specifiedTransformInfoInterface = transformInfoEntityInterface.get_3(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0());
            if ((specifiedTransformInfoInterface == null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1(::jcall(transformInfoInterface, "getName_0"));
                    stringBuffer.append_1(" is unable to add data to view: ");
                    stringBuffer.append_1(viewNameOfViewToBeModified);
                    stringBuffer.append_1(" since it does not exist");
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "insert()");
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(((::jcall(transformInfoInterface, "getName_0") + " is adding data to view: ") + viewNameOfViewToBeModified), this, "insert()");
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1(viewNameOfViewToBeModified);
                    stringBuffer.append_1(" is changing data in ");
                    stringBuffer.append_1(::jcall(specifiedTransformInfoInterface.getDataFilePath_0(), "toString_0"));
                    stringBuffer.append_1(" to the following data:\n");
                    stringBuffer.append_1(documentString);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "insert()");
                }
                this.write_2(specifiedTransformInfoInterface, documentString);
            }
        }
    }
    

    function write_2(specifiedTransformInfoInterface, documentString) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(specifiedTransformInfoInterface, "getName_0")), this, "write()");
        }
        local transformInfoEntityInterface = ::TransformInfoEntityBuilder.getInstance_0();
        specifiedTransformInfoInterface.setData_1(documentString);
        transformInfoEntityInterface.update_1(specifiedTransformInfoInterface.toHashMap_0());
    }
    

    function getViewDataForComponentsInObjectConfig_1(transformInfoInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, "getViewDataForComponentsInObjectConfig()");
        }
        local transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface_0();
        local allViewsToBeModified = transformInfoObjectConfigInterface.getGroupTransforms_0();
        local transformInfoEntityInterface = ::TransformInfoEntityBuilder.getInstance_0();
        local size = allViewsToBeModified.size_0();
        for (local index = 0; (index < size); index++) {
            local nextTransformInfoInterface = allViewsToBeModified.get_1(index);
            local viewNameOfViewToBeModified = ::jcall(nextTransformInfoInterface, "getName_0");
            local httpTransformInfoInterface = transformInfoInterface;
            local specifiedTransformInfoInterface = transformInfoEntityInterface.get_3(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0());
            return specifiedTransformInfoInterface.getDataDocument_0();
        }
        throw ::Exception().jinit_Exception_1("No Components Specified in ObjectConfig");
    }
}



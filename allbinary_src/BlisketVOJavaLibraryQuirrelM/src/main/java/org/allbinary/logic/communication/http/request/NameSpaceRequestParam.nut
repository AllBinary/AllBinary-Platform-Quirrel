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
// package org.allbinary.logic.communication.http.request

::NameSpaceRequestParam <- class(::JObject) {
    static jclassname = "NameSpaceRequestParam";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";
    logUtil = null;
    nameSpaceVector = null;
    nameSpacePropertiesHashMap = null;
    value = null;

    function initFields_NameSpaceRequestParam() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_NameSpaceRequestParam_2(nameSpace, value) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NameSpaceRequestParam();
        this.nameSpaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.nameSpacePropertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        this.value = value;
        local beginIndex = ::jcall(nameSpace, "indexOf_1", ::NameSpaceRequestParamData.staticGet_NAME());
        if ((beginIndex < 0)) {
            throw ::Exception().jinit_Exception_1("Not a NameSpaceRequest");
        }
        local packages = ::jcall(nameSpace, "substring_1", ::jint(::jint(beginIndex + ::jcall(::NameSpaceRequestParamData.staticGet_NAME(), "length_0")) + ::jcall(::NameSpaceRequestParamData.staticGet_SEP(), "length_0")));
        local sepTokenizer = ::Tokenizer().jinit_Tokenizer_1(::NameSpaceRequestParamData.staticGet_SEP());
        local nameSpaceWithPropertiesVector = sepTokenizer.getTokensFromString_2(packages, ::BasicArrayListD().jinit_BasicArrayListD_0());
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(("\nSep Tokens: " + ::jcall(nameSpaceWithPropertiesVector, "toString_0")), this, "NameSpaceRequestParam()");
        }
        local nameSpaceAndPropertiesTokenizer = ::Tokenizer().jinit_Tokenizer_1(::NameSpaceRequestParamData.staticGet_PROPERTIES());
        local packageIndex = 0;
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local index = 0;
        local size = nameSpaceWithPropertiesVector.size_0();
        while ((index < size)) {
            local nameSpaceWithProperties = nameSpaceWithPropertiesVector.get_1((index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
            list.clear_0();
            local nameSpaceAndPropertiesVector = nameSpaceAndPropertiesTokenizer.getTokensFromString_2(nameSpaceWithProperties, list);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                this.logUtil.putF_3(("\nPackageName and PackageName Properties Tokens: " + ::jcall(nameSpaceAndPropertiesVector, "toString_0")), this, "NameSpaceRequestParam()");
            }
            if ((nameSpaceAndPropertiesVector.size_0() > 0)) {
                local packageName = nameSpaceAndPropertiesVector.get_1(0);
                if ((packageName == null)) {
                    throw ::Exception().jinit_Exception_1("Package Name Is Null");
                }
                this.nameSpaceVector.add_1(packageName);
                if ((nameSpaceAndPropertiesVector.size_0() > 1)) {
                    local properties = nameSpaceAndPropertiesVector.get_1(1);
                    local packagePropertiesHashMap = this.generatePackagePropertiesHashMap_1(properties);
                    this.nameSpacePropertiesHashMap.put_2(::Integer.toString_1(packageIndex), packagePropertiesHashMap);
                }
                packageIndex += (packageIndex != 2147483647 ? 1 : -4294967295);
            }
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(("NameSpace: " + ::jcall(this.nameSpaceVector, "toString_0")), this, "NameSpaceRequestParam()");
        }
        return this;
    }
    

    function getPackages_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(("NameSpace: " + ::jcall(this.nameSpaceVector, "toString_0")), this, "getPackages()");
        }
        return this.nameSpaceVector;
    }
    

    function getPackageProperties_1(packageIndex) {
        local packagePropertiesHashMap = this.nameSpacePropertiesHashMap.get_1(::Integer.toString_1(packageIndex));
        if ((packagePropertiesHashMap == null)) {
            packagePropertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(("Package Properties: " + ::jcall(packagePropertiesHashMap, "toString_0")), this, "getPackagesProperties()");
        }
        return packagePropertiesHashMap;
    }
    

    function getValue_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(("\nValue: " + this.value), this, "getValue()");
        }
        return this.value;
    }
    

    function generatePackagePropertiesHashMap_1(properties) {
        local propertiesTokenizer = ::Tokenizer().jinit_Tokenizer_1(::NameSpaceRequestParamData.staticGet_PROPERTIESSEPARATOR());
        local packagePropertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local propertyVector = propertiesTokenizer.getTokensFromString_2(properties, ::BasicArrayListD().jinit_BasicArrayListD_0());
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local propertyTokenizer = ::Tokenizer().jinit_Tokenizer_1(::HtmlNameMathData.getInstance_0().EQUALS);
        local index = 0;
        local size = propertyVector.size_0();
        while ((index < size)) {
            local property = propertyVector.get_1(index);
            list.clear_0();
            local propertyNameValueVector = propertyTokenizer.getTokensFromString_2(property, list);
            local index2 = 0;
            while ((index2 < propertyNameValueVector.size_0())) {
                local propertyName = propertyNameValueVector.get_1((index2++ == 2147483647 ? (index2 -= 4294967296) + 4294967295 : index2 - 1));
                if ((propertyNameValueVector.size_0() > 1)) {
                    local propertyValue = propertyNameValueVector.get_1((index2++ == 2147483647 ? (index2 -= 4294967296) + 4294967295 : index2 - 1));
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                        this.logUtil.putF_3(((("\nProperty Name: " + propertyName) + "\nProperty Value: ") + propertyValue), this, "generatePackagePropertiesHashMap()");
                    }
                    packagePropertiesHashMap.put_2(propertyName, propertyValue);
                } else {
                    packagePropertiesHashMap.put_2(propertyName, ::StringUtil.getInstance_0().EMPTY_STRING);
                }
            }
        }
        return packagePropertiesHashMap;
    }
}



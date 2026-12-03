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
// package org.allbinary.business.user.address

::StreetAddress <- class(::JObject) {
    static jclassname = "StreetAddress";
    static jpackage = "org.allbinary.business.user.address";
    static jinterfaces = " ";
    logUtil = null;
    id = null;
    name = null;
    street = null;
    city = null;
    state = null;
    code = null;
    country = null;
    isDefault = false;

    function initFields_StreetAddress() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.isDefault = false;
    }
    

    function jinit_StreetAddress_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StreetAddress();
        return this;
    }
    

    // jquirrel overload: Node
    function jinit_StreetAddress_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StreetAddress();
        local nameNode = ::DomSearchHelper.getNode_2(::StreetAddressData.staticGet_NAME(), node.getChildNodes_0());
        this.name = ::DomNodeHelper.getTextNodeValue_1(nameNode);
        local streetNode = ::DomSearchHelper.getNode_2(::StreetAddressData.staticGet_STREET(), node.getChildNodes_0());
        this.street = ::DomNodeHelper.getTextNodeValue_1(streetNode);
        local cityNode = ::DomSearchHelper.getNode_2(::StreetAddressData.staticGet_CITY(), node.getChildNodes_0());
        this.city = ::DomNodeHelper.getTextNodeValue_1(cityNode);
        local stateNode = ::DomSearchHelper.getNode_2(::StreetAddressData.staticGet_STATE(), node.getChildNodes_0());
        this.state = ::DomNodeHelper.getTextNodeValue_1(stateNode);
        local codeNode = ::DomSearchHelper.getNode_2(::StreetAddressData.staticGet_CODE(), node.getChildNodes_0());
        this.code = ::DomNodeHelper.getTextNodeValue_1(codeNode);
        local countryNode = ::DomSearchHelper.getNode_2(::StreetAddressData.staticGet_COUNTRY(), node.getChildNodes_0());
        this.country = ::DomNodeHelper.getTextNodeValue_1(countryNode);
        this.log_0();
        return this;
    }
    

    // jquirrel overload: StreetAddress
    function jinit_StreetAddress_1_jo2(streetAddress) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StreetAddress();
        this.id = streetAddress.getId_0();
        this.name = ::jcall(streetAddress, "getName_0");
        this.street = streetAddress.getStreet_0();
        this.city = streetAddress.getCity_0();
        this.state = streetAddress.getState_0();
        this.code = streetAddress.getCode_0();
        this.country = streetAddress.getCountry_0();
        this.isDefault = streetAddress.isDefault_0();
        this.log_0();
        return this;
    }
    

    // jquirrel overload: HttpServletRequest
    function jinit_StreetAddress_1_jo3(request) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StreetAddress();
        this.setId_1(request.getParameter_1(::StreetAddressData.staticGet_ID()));
        this.setName_1(request.getParameter_1(::StreetAddressData.staticGet_NAME()));
        this.setStreet_1(request.getParameter_1(::StreetAddressData.staticGet_STREET()));
        this.setCity_1(request.getParameter_1(::StreetAddressData.staticGet_CITY()));
        this.setState_1(request.getParameter_1(::StreetAddressData.staticGet_STATE()));
        this.setCode_1(request.getParameter_1(::StreetAddressData.staticGet_CODE()));
        this.setCountry_1(request.getParameter_1(::StreetAddressData.staticGet_COUNTRY()));
        this.log_0();
        return this;
    }
    

    function jinit_StreetAddress_6(name, street, city, state, code, country) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StreetAddress();
        this.name = name;
        this.street = street;
        this.city = city;
        this.state = state;
        this.code = code;
        this.country = country;
        this.log_0();
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_StreetAddress_1_jo4(address) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StreetAddress();
        this.id = address.get_1(::StreetAddressData.staticGet_ID());
        this.name = address.get_1(::StreetAddressData.staticGet_NAME());
        this.street = address.get_1(::StreetAddressData.staticGet_STREET());
        this.city = address.get_1(::StreetAddressData.staticGet_CITY());
        this.state = address.get_1(::StreetAddressData.staticGet_STATE());
        this.code = address.get_1(::StreetAddressData.staticGet_CODE());
        this.country = address.get_1(::StreetAddressData.staticGet_COUNTRY());
        local def = address.get_1(::StreetAddressData.staticGet_DEFAULT());
        if (((def != null) && (::jcall(def, "compareTo_1", ::StreetAddressData.staticGet_DEFAULT()) == 0))) {
            this.isDefault = true;
        } else {
            this.isDefault = false;
        }
        this.log_0();
        return this;
    }

    // Quirrel: Java overloads of jinit_StreetAddress_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_StreetAddress_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_StreetAddress_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "StreetAddress")) return this.jinit_StreetAddress_1_jo2(jarg0);
        if (::jquirreloverload([jarg0], "HttpServletRequest")) return this.jinit_StreetAddress_1_jo3(jarg0);
        return this.jinit_StreetAddress_1_jo4(jarg0);
    }
    

    function log_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
            this.logUtil.putF_3(("Created Address: \n" + ::jstr(this.toHashMap_0())), this, "log");
        }
    }
    

    function setId_1(id) {
        this.id = id;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function setStreet_1(value) {
        this.street = value;
    }
    

    function setCity_1(value) {
        this.city = value;
    }
    

    function setState_1(value) {
        this.state = value;
    }
    

    function setCode_1(value) {
        this.code = value;
    }
    

    function setCountry_1(value) {
        this.country = value;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getStreet_0() {
        return this.street;
    }
    

    function getCity_0() {
        return this.city;
    }
    

    function getState_0() {
        return this.state;
    }
    

    function getCode_0() {
        return this.code;
    }
    

    function getCountry_0() {
        return this.country;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function isDefault_0() {
        return this.isDefault;
    }
    

    function isEmpty_0() {
        local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        if (((((((((((((this.getName_0() == null) && (::jcall(this.getName_0(), "compareTo_1", EMPTY_STRING) == 0)) && (this.getStreet_0() == null)) && (::jcall(this.getStreet_0(), "compareTo_1", EMPTY_STRING) == 0)) && (this.getCity_0() == null)) && (::jcall(this.getCity_0(), "compareTo_1", EMPTY_STRING) == 0)) && (this.getState_0() == null)) && (::jcall(this.getState_0(), "compareTo_1", EMPTY_STRING) == 0)) && (this.getCode_0() == null)) && (::jcall(this.getCode_0(), "compareTo_1", EMPTY_STRING) == 0)) && (this.getCountry_0() == null)) && (::jcall(this.getCountry_0(), "compareTo_1", EMPTY_STRING) == 0))) {
            return true;
        }
        return false;
    }
    

    function isValid_0() {
        local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        if (((((((((((((this.getName_0() == null) || (::jcall(this.getName_0(), "compareTo_1", EMPTY_STRING) == 0)) || (this.getStreet_0() == null)) || (::jcall(this.getStreet_0(), "compareTo_1", EMPTY_STRING) == 0)) || (this.getCity_0() == null)) || (::jcall(this.getCity_0(), "compareTo_1", EMPTY_STRING) == 0)) || (this.getState_0() == null)) || (::jcall(this.getState_0(), "compareTo_1", EMPTY_STRING) == 0)) || (this.getCode_0() == null)) || (::jcall(this.getCode_0(), "compareTo_1", EMPTY_STRING) == 0)) || (this.getCountry_0() == null)) || (::jcall(this.getCountry_0(), "compareTo_1", EMPTY_STRING) == 0))) {
            return false;
        }
        return true;
    }
    

    function validationInfo_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Address Failed To Validate - All fields must contain data.<br></br>");
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!stringValidationUtil.isValidRequired_3(this.getName_0(), ::StreetAddressData.staticGet_MIN(), ::StreetAddressData.staticGet_MAX())) {
            stringBuffer.append_1("Please enter a valid name");
            stringBuffer.append_1("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired_3(this.getStreet_0(), ::StreetAddressData.staticGet_MIN(), ::StreetAddressData.staticGet_MAX())) {
            stringBuffer.append_1("Please enter a valid street");
            stringBuffer.append_1("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired_3(this.getCity_0(), ::StreetAddressData.staticGet_MIN(), ::StreetAddressData.staticGet_MAX())) {
            stringBuffer.append_1("Please enter a valid city");
            stringBuffer.append_1("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired_3(this.getState_0(), ::StreetAddressData.staticGet_MIN(), ::StreetAddressData.staticGet_MAX())) {
            stringBuffer.append_1("Please enter a valid state");
            stringBuffer.append_1("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired_3(this.getCode_0(), ::StreetAddressData.staticGet_MIN(), ::StreetAddressData.staticGet_MAX())) {
            stringBuffer.append_1("Please enter a valid zipcode");
            stringBuffer.append_1("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired_3(this.getCountry_0(), ::StreetAddressData.staticGet_MIN(), ::StreetAddressData.staticGet_MAX())) {
            stringBuffer.append_1("Please enter a valid country");
            stringBuffer.append_1("<br></br>");
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        try {
            local node = document.createElement_1(::StreetAddressData.staticGet_FORM());
            node.appendChild_1(this.toXmlNode_1(document));
            return node;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "toValidationInfoNode", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::StreetAddressData.staticGet_ID(), this.id);
        hashMap.put_2(::StreetAddressData.staticGet_NAME(), this.name);
        hashMap.put_2(::StreetAddressData.staticGet_STREET(), this.street);
        hashMap.put_2(::StreetAddressData.staticGet_CITY(), this.city);
        hashMap.put_2(::StreetAddressData.staticGet_STATE(), this.state);
        hashMap.put_2(::StreetAddressData.staticGet_CODE(), this.code);
        hashMap.put_2(::StreetAddressData.staticGet_COUNTRY(), this.country);
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local stringUtil = ::StringUtil.getInstance_0();
        local hashMap = this.toHashMap_0();
        local keySet = hashMap.keySet_0();
        local keyArray = keySet.toArray_0();
        local size = keyArray.len();
        local node = document.createElement_1(::StreetAddressData.staticGet_ADDRESS());
        for (local i = 0; (i < size); i++) {
            local name = keyArray[i];
            local value = stringUtil.getNonNull_1(hashMap.get_1(name));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
        }
        return node;
    }
}



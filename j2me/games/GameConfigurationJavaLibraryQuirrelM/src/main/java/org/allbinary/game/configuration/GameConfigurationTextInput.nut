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
// package org.allbinary.game.configuration

::GameConfigurationTextInput <- class(::JObject) {
    static jclassname = "GameConfigurationTextInput";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameConfigurationTextInput"];
    label = null;
    text = null;

    function initFields_GameConfigurationTextInput() {
        this.label = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.text = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    function staticGet_hashtable() {
        if (::GameConfigurationTextInput.jclinitstate[0] != 3) {
            ::jclinit(::GameConfigurationTextInput);
            if (!("GameConfigurationTextInput.hashtable" in ::jstatic)) {
                ::jstatic["GameConfigurationTextInput.hashtable"] <- null;
                ::jstatic["GameConfigurationTextInput.hashtable"] <- ::StdUtil.getInstance_0().createHashtable_0();
            }
        }
        return ::jstatic["GameConfigurationTextInput.hashtable"];
    }
    function staticSet_hashtable(value) {
        if (::GameConfigurationTextInput.jclinitstate[0] != 3) ::jclinit(::GameConfigurationTextInput);
        ::jstatic["GameConfigurationTextInput.hashtable"] <- value;
        return value;
    };
    function staticGet_SIMULATOR_IP() {
        if (::GameConfigurationTextInput.jclinitstate[0] != 3) {
            ::jclinit(::GameConfigurationTextInput);
            if (!("GameConfigurationTextInput.SIMULATOR_IP" in ::jstatic)) {
                ::jstatic["GameConfigurationTextInput.SIMULATOR_IP"] <- null;
                ::jstatic["GameConfigurationTextInput.SIMULATOR_IP"] <- ::GameConfigurationTextInput().jinit_GameConfigurationTextInput_2("IP: ", "192.168.1.3");
            }
        }
        return ::jstatic["GameConfigurationTextInput.SIMULATOR_IP"];
    }
    function staticSet_SIMULATOR_IP(value) {
        if (::GameConfigurationTextInput.jclinitstate[0] != 3) ::jclinit(::GameConfigurationTextInput);
        ::jstatic["GameConfigurationTextInput.SIMULATOR_IP"] <- value;
        return value;
    };
    function staticGet_SIMULATOR_PORT() {
        if (::GameConfigurationTextInput.jclinitstate[0] != 3) {
            ::jclinit(::GameConfigurationTextInput);
            if (!("GameConfigurationTextInput.SIMULATOR_PORT" in ::jstatic)) {
                ::jstatic["GameConfigurationTextInput.SIMULATOR_PORT"] <- null;
                ::jstatic["GameConfigurationTextInput.SIMULATOR_PORT"] <- ::GameConfigurationTextInput().jinit_GameConfigurationTextInput_2("Port: ", "8010");
            }
        }
        return ::jstatic["GameConfigurationTextInput.SIMULATOR_PORT"];
    }
    function staticSet_SIMULATOR_PORT(value) {
        if (::GameConfigurationTextInput.jclinitstate[0] != 3) ::jclinit(::GameConfigurationTextInput);
        ::jstatic["GameConfigurationTextInput.SIMULATOR_PORT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameConfigurationTextInput, ["hashtable", "SIMULATOR_IP", "SIMULATOR_PORT"]);
    }
    

    function jinit_GameConfigurationTextInput_2(label, text) {
        if (::GameConfigurationTextInput.jclinitstate[0] != 3) ::jclinit(::GameConfigurationTextInput);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameConfigurationTextInput();
        this.setText_1(text);
        this.setLabel_1(label);
        ::GameConfigurationTextInput.staticGet_hashtable().put_2(this.getLabel_0(), this);
        return this;
    }
    

    function update_1(textField) {
        if (::GameConfigurationTextInput.jclinitstate[0] != 3) ::jclinit(::GameConfigurationTextInput);
        local anyType = textField.getLabel_0();
        local gameConfigurationTextInput = ::GameConfigurationTextInput.staticGet_hashtable().get_1(anyType);
        gameConfigurationTextInput.setText_1(textField.getString_0());
    }
    

    function setText_1(text) {
        this.text = text;
    }
    

    function getText_0() {
        return this.text;
    }
    

    function setLabel_1(label) {
        this.label = label;
    }
    

    function getLabel_0() {
        return this.label;
    }
    

    function getHashtable_0() {
        return ::GameConfigurationTextInput.staticGet_hashtable();
    }
}



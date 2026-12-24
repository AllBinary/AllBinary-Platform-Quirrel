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
// package org.allbinary.game.input

::LocalPlayerInputIdFactory <- class(::JObject) {
    static jclassname = "LocalPlayerInputIdFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "LocalPlayerInputIdFactory"];
    logUtil = null;
    MAX_NUMBER_OF_PLAYERS = 0;
    MAX_FAST_DEVICEID = 0;
    deviceIdToplayerId = null;
    playerIdToDeviceId = null;
    playersInPlay = null;
    totalDevicesMapped = 0;

    function initFields_LocalPlayerInputIdFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.MAX_NUMBER_OF_PLAYERS = 6;
        this.MAX_FAST_DEVICEID = 65;
        this.deviceIdToplayerId = ::jnewarray(this.MAX_FAST_DEVICEID, 0);
        this.playerIdToDeviceId = ::jnewarray(this.MAX_NUMBER_OF_PLAYERS, 0);
        this.playersInPlay = ::jnewarray(this.MAX_NUMBER_OF_PLAYERS, false);
        this.totalDevicesMapped = 0;
    }
    function staticGet_instance() {
        if (::LocalPlayerInputIdFactory.jclinitstate[0] != 3) {
            ::jclinit(::LocalPlayerInputIdFactory);
            if (!("LocalPlayerInputIdFactory.instance" in ::jstatic)) {
                ::jstatic["LocalPlayerInputIdFactory.instance"] <- null;
                ::jstatic["LocalPlayerInputIdFactory.instance"] <- ::LocalPlayerInputIdFactory().jinit_LocalPlayerInputIdFactory_0();
            }
        }
        return ::jstatic["LocalPlayerInputIdFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LocalPlayerInputIdFactory.jclinitstate[0] != 3) ::jclinit(::LocalPlayerInputIdFactory);
        ::jstatic["LocalPlayerInputIdFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LocalPlayerInputIdFactory, ["instance"]);
    }
    

    function jinit_LocalPlayerInputIdFactory_0() {
        if (::LocalPlayerInputIdFactory.jclinitstate[0] != 3) ::jclinit(::LocalPlayerInputIdFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LocalPlayerInputIdFactory();
        for (local index = ::jint(this.deviceIdToplayerId.len() - 1); (index >= 0); index--) {
            this.deviceIdToplayerId[index] = ::jint(-1);
        }
        return this;
    }
    

    function getInstance_0() {
        return ::LocalPlayerInputIdFactory.staticGet_instance();
    }
    

    function getDeviceId_1(playerInputId) {
        return this.playerIdToDeviceId[playerInputId];
    }
    

    function getPlayerForDevice_1(deviceId) {
        local index = 0;
        if ((deviceId < this.MAX_FAST_DEVICEID)) {
            local playerInputId = this.deviceIdToplayerId[deviceId];
            if ((playerInputId != ::jint(-1))) {
                return playerInputId;
            }
        } else {
            for (index = ::jint(this.totalDevicesMapped - 1); (index >= 0); index--) {
                if ((this.playerIdToDeviceId[index] == deviceId)) {
                    return index;
                }
            }
        }
        index = this.totalDevicesMapped;
        if ((deviceId < this.MAX_FAST_DEVICEID)) {
            this.deviceIdToplayerId[deviceId] = index;
        } else {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Added DeviceId: ").appendint_1(deviceId).append_1(" beyond fast Id list"), "toString_0"), this, "getPlayerForDevice");
        }
        this.playerIdToDeviceId[index] = deviceId;
        ::AnalogLocationInputFactory.getInstance_0().addPlayer_1(this.totalDevicesMapped);
        this.totalDevicesMapped += (this.totalDevicesMapped != 2147483647 ? 1 : -4294967295);
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Added DeviceId: ").appendint_1(deviceId).append_1(" at: ").appendint_1(index).append_1(" Total: ").appendint_1(this.totalDevicesMapped), "toString_0"), this, "getPlayerForDevice");
        return index;
    }
    

    function getTotalDevicesInPlay_0() {
        local total = 0;
        for (local index = ::jint(this.totalDevicesMapped - 1); (index >= 0); index--) {
            if ((this.playersInPlay[index] == true)) {
                total += (total != 2147483647 ? 1 : -4294967295);
            }
        }
        return total;
    }
    

    function isPlayerInPlay_1(playerInputId) {
        return this.playersInPlay[playerInputId];
    }
    

    function setPlayerInPlay_1(playerInputId) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Setting PlayerInPlay with playerInputId: ").appendint_1(playerInputId), "toString_0"), this, "setPlayerInPlay");
        this.playersInPlay[playerInputId] = true;
    }
    

    function setPlayerOutOfPlay_1(playerInputId) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Setting PlayerOutOfPlay with playerInputId: ").appendint_1(playerInputId), "toString_0"), this, "setPlayerOutOfPlay");
        this.playersInPlay[playerInputId] = false;
    }
    

    function getPlayersInPlay_0() {
        return this.playersInPlay;
    }
}



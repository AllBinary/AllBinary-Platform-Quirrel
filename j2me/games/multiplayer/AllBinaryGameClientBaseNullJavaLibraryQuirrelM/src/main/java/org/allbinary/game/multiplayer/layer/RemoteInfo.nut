/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.multiplayer.layer

::RemoteInfo <- class(::JObject) {
    static jclassname = "RemoteInfo";
    static jpackage = "org.allbinary.game.multiplayer.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "RemoteInfo"];

    function initFields_RemoteInfo() {
    }
    function staticGet_NEW_PLAYER_ID() {
        if (!("RemoteInfo.NEW_PLAYER_ID" in ::jstatic)) ::jstatic["RemoteInfo.NEW_PLAYER_ID"] <- 0;
        return ::jstatic["RemoteInfo.NEW_PLAYER_ID"];
    }
    function staticSet_NEW_PLAYER_ID(value) {
        if (::RemoteInfo.jclinitstate[0] != 3) ::jclinit(::RemoteInfo);
        ::jstatic["RemoteInfo.NEW_PLAYER_ID"] <- value;
        return value;
    };
    function staticGet_REMOTE_INFO() {
        if (::RemoteInfo.jclinitstate[0] != 3) {
            ::jclinit(::RemoteInfo);
            if (!("RemoteInfo.REMOTE_INFO" in ::jstatic)) {
                ::jstatic["RemoteInfo.REMOTE_INFO"] <- null;
                ::jstatic["RemoteInfo.REMOTE_INFO"] <- ::RemoteInfo().jinit_RemoteInfo_4(::StringUtil.getInstance_0().EMPTY_STRING, ::jint(-1), ::jint(-1), ::RemoteInfo.staticGet_NEW_PLAYER_ID());
            }
        }
        return ::jstatic["RemoteInfo.REMOTE_INFO"];
    }
    function staticSet_REMOTE_INFO(value) {
        if (::RemoteInfo.jclinitstate[0] != 3) ::jclinit(::RemoteInfo);
        ::jstatic["RemoteInfo.REMOTE_INFO"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RemoteInfo, ["NEW_PLAYER_ID", "REMOTE_INFO"]);
    }
    

    function jinit_RemoteInfo_4(username, actorSessionId, playerInputId, id) {
        if (::RemoteInfo.jclinitstate[0] != 3) ::jclinit(::RemoteInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RemoteInfo();
        return this;
    }
}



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
// package org.allbinary.game.identification

::Group <- class(::JObject) {
    static jclassname = "Group";
    static jpackage = "org.allbinary.game.identification";
    static jinterfaces = " GroupInterface ";
    name = null;
    teamId = 0;
    string = null;

    function initFields_Group() {
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
        ;
        this.string = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_Group_2(teamName, teamId) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Group();
        this.teamId = teamId;
        this.setName_1(teamName);
        return this;
    }
    

    function getGroupName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
        local groupCommonFactory = ::GroupCommonFactory.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(groupCommonFactory.GROUP_NAME_LABEL);
        stringBuffer.append_1(this.name);
        stringBuffer.append_1(groupCommonFactory.ID_LABEL);
        stringBuffer.appendshort_1(this.teamId);
        this.string = ::jcall(stringBuffer, "toString_0");
    }
    

    function getGroupId_0() {
        return this.teamId;
    }
    

    function toString_0() {
        return this.string;
    }
}



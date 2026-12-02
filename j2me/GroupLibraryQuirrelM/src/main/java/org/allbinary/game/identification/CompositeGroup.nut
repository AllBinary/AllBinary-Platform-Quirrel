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

::CompositeGroup <- class(::JObject) {
    static jclassname = "CompositeGroup";
    static jpackage = "org.allbinary.game.identification";
    static jinterfaces = " ";
    logUtil = null;
    groupInterface = null;
    list = null;

    function initFields_CompositeGroup() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_CompositeGroup_1(groupInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CompositeGroup();
        this.groupInterface = groupInterface;
        return this;
    }
    

    function clear_0() {
        this.list.clear_0();
    }
    

    function add_1(groupInterface) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local groupCommonFactory = ::GroupCommonFactory.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(groupCommonFactory.ADDING_LABEL);
        stringBuffer.append_1(::jcall(groupInterface, "toString_0"));
        stringBuffer.append_1(groupCommonFactory.TO_LABEL);
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.groupInterface));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, commonStrings.ADD);
        this.list.add_1(groupInterface);
    }
    

    function isInGroup_1(groupInterface) {
        if (::jcall(this.list, "contains_1", groupInterface)) {
            return true;
        } else {
            return false;
        }
    }
    

    function getGroup_0() {
        return this.groupInterface;
    }
}



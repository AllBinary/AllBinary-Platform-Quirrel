/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.input.motion.button

::EndLevelTouchButtonsBuilder <- class(::TouchButtonsListBuilder) {
    static jclassname = "EndLevelTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_EndLevelTouchButtonsBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_EndLevelTouchButtonsBuilder_0() {
        ::TouchButtonsListBuilder.jinit_TouchButtonsListBuilder_0.call(this);
        this.initFields_EndLevelTouchButtonsBuilder();
        return this;
    }
    

    function getList_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.addAllList_1(::BasicTouchButtonsBuilder().jinit_BasicTouchButtonsBuilder_0().getList_0());
            list.addAllList_1(::BuildingScrollTouchButtonsBuilder().jinit_BuildingScrollTouchButtonsBuilder_0().getList_0());
            list.addAllList_1(::UpgradeDowngradeTouchButtonsBuilder().jinit_UpgradeDowngradeTouchButtonsBuilder_0().getList_0());
            this.addList_1(list);
            return list;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
            } else {
                throw jcaught0;
            }
        }
    }
}



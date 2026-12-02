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
// package org.allbinary.game.configuration.feature

::GameFeatureItemCommandListener <- class(::JObject) {
    static jclassname = "GameFeatureItemCommandListener";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ItemCommandListener ";
    logUtil = null;
    gameOptionsForm = null;

    function initFields_GameFeatureItemCommandListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_GameFeatureItemCommandListener_1(gameOptionsForm) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameFeatureItemCommandListener();
        this.gameOptionsForm = gameOptionsForm;
        return this;
    }
    

    function commandAction_2(command, item) {
        try {
            local itemLabel = item.getLabel_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().ITEM_LABEL).append_1(itemLabel), "toString_0"), this, ::MidletStrings.getInstance_0().COMMAND_ACTION);
            if (::jinstanceof(item, "GameConfigurationGauge")) {
                ::GameConfigurationUtil.getInstance_0().change_2(this.gameOptionsForm, item);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, ::MidletStrings.getInstance_0().COMMAND_ACTION, e);
            } else {
                throw jcaught0;
            }
        }
    }
}



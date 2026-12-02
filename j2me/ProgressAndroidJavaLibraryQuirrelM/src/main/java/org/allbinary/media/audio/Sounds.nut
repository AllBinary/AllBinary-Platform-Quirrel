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
// package org.allbinary.media.audio

::Sounds <- class(::JObject) {
    static jclassname = "Sounds";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    soundStrings = null;
    soundsFactoryInterface = null;

    function initFields_Sounds() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.soundStrings = ::SoundStrings.getInstance_0();
        ;
    }
    

    function jinit_Sounds_1(soundsFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Sounds();
        this.soundsFactoryInterface = soundsFactoryInterface;
        return this;
    }
    

    function init_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.INIT);
        local commonLabels = ::CommonLabels.getInstance_0();
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        this.soundsFactoryInterface.init_0();
        local soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray_0();
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local indexInteger = null;
        local indexString = null;
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        for (local i = 0; (i < soundInterfaceArray.len()); i++) {
            local soundInterfaceCanBeNull = soundInterfaceArray[i];
            if ((soundInterfaceCanBeNull != null)) {
                indexInteger = smallIntegerSingletonFactory.getAt_1(i);
                indexString = ::jcall(indexInteger, "toString_0");
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(commonLabels.INDEX_LABEL);
                stringBuffer.append_1(indexString);
                stringBuffer.append_1(this.soundStrings.SOUND);
                stringBuffer.append_1(::jcall(::jgetclass(soundInterfaceCanBeNull), "getName_0"));
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.INIT);
                soundInterfaceCanBeNull.init_0();
                progressCanvas.addNormalPortion_2(100, ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.soundStrings.INIT_SOUND).append_1(indexString), "toString_0"));
            }
        }
        this.soundsFactoryInterface.setInitialized_1(true);
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.INIT);
    }
    

    function stopAll_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.soundStrings.STOP_ALL);
        local soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray_0();
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        local player = null;
        for (local index = 0; (index < soundInterfaceArray.len()); index++) {
            if ((soundInterfaceArray[index] != null)) {
                player = soundInterfaceArray[index].getPlayerP_0();
                if ((player != null)) {
                    player.stop_0();
                    progressCanvas.addPortion_3(100, this.soundStrings.STOPPING_SOUND, index);
                }
            }
        }
    }
    

    function closeAll_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.soundStrings.CLOSE_ALL);
        local soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray_0();
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        local player = null;
        for (local index = 0; (index < soundInterfaceArray.len()); index++) {
            if ((soundInterfaceArray[index] != null)) {
                player = soundInterfaceArray[index].getPlayerP_0();
                if ((player != null)) {
                    player.close_0();
                    progressCanvas.addPortion_3(100, this.soundStrings.CLOSING_SOUND, index);
                }
            }
        }
    }
}



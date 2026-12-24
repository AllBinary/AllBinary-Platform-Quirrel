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
// package org.allbinary.game.input.mapping

::InputToGameKeyMapping <- class(::InputMapping) {
    static jclassname = "InputToGameKeyMapping";
    static jpackage = "org.allbinary.game.input.mapping";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputToGameKeyMapping"];
    gameKeyFactory = null;
    mappedGameKeys = null;
    platformToGameKeyMapping = null;
    negativePlatformToGameKeyMapping = null;

    function initFields_InputToGameKeyMapping() {
        this.gameKeyFactory = ::GameKeyFactory.getInstance_0();
        this.mappedGameKeys = [this.gameKeyFactory.UP, this.gameKeyFactory.DOWN, this.gameKeyFactory.LEFT, this.gameKeyFactory.RIGHT];
        this.platformToGameKeyMapping = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
        this.negativePlatformToGameKeyMapping = ::jnewarray(0, null);
    }
    function staticGet_instance() {
        if (::InputToGameKeyMapping.jclinitstate[0] != 3) {
            ::jclinit(::InputToGameKeyMapping);
            if (!("InputToGameKeyMapping.instance" in ::jstatic)) {
                ::jstatic["InputToGameKeyMapping.instance"] <- null;
                ::jstatic["InputToGameKeyMapping.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["InputToGameKeyMapping.instance"];
    }
    function staticSet_instance(value) {
        if (::InputToGameKeyMapping.jclinitstate[0] != 3) ::jclinit(::InputToGameKeyMapping);
        ::jstatic["InputToGameKeyMapping.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputToGameKeyMapping, ["instance"]);
    }
    

    function getNullInstance_0() {
        if (::InputToGameKeyMapping.jclinitstate[0] != 3) ::jclinit(::InputToGameKeyMapping);
        if ((::InputToGameKeyMapping.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::InputToGameKeyMapping.staticSet_instance(::InputToGameKeyMapping().jinit_InputToGameKeyMapping_0());
        }
        return ::InputToGameKeyMapping.staticGet_instance();
    }
    

    function jinit_InputToGameKeyMapping_0() {
        if (::InputToGameKeyMapping.jclinitstate[0] != 3) ::jclinit(::InputToGameKeyMapping);
        ::InputMapping.jinit_InputMapping_0.call(this);
        this.initFields_InputToGameKeyMapping();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.clear_0();
        return this;
    }
    

    function clear_0() {
        for (local index = ::jint(this.platformToGameKeyMapping.len() - 1); (index >= 0); index--) {
            this.platformToGameKeyMapping[index] = this.gameKeyFactory.NONE;
        }
    }
    

    function removeAll_0() {
        ::InputMapping.removeAll_0.call(this);
        this.clear_0();
    }
    

    function addMapping_1(inputToGameKeyMapping) {
        for (local index = ::jint(inputToGameKeyMapping.getMaxMappable_0() - 1); (index >= 0); index--) {
            local input = inputToGameKeyMapping.getInstance_1(index);
            if ((input != this.gameKeyFactory.NONE)) {
                this.addAll_2(input, inputToGameKeyMapping.getMappedInput_1(input));
            }
        }
    }
    

    function addAll_2(input, list) {
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            local mappedToInput = list.objectArray[index];
            this.add_2(input, mappedToInput);
        }
    }
    

    function add_2(input, mappedToInput) {
        ::InputMapping.add_2.call(this, input, mappedToInput);
        this.set_2(input, mappedToInput);
    }
    

    function remove_2(input, mappedToInput) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", input)).append_1(" == ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", mappedToInput)), "toString_0"), this, "InputToGameKeyMapping::remove");
        ::InputMapping.remove_2.call(this, input, mappedToInput);
        this.set_2(input, this.gameKeyFactory.NONE);
    }
    

    function set_2(input, mappedToInput) {
        local id = mappedToInput.getId_0();
        if (((id >= 0) && (id < this.platformToGameKeyMapping.len()))) {
            this.platformToGameKeyMapping[id] = input;
        }
    }
    

    function getMaxMappable_0() {
        return this.platformToGameKeyMapping.len();
    }
    

    function getReverseInstance_1(id) {
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local inputFactory = ::InputFactory.getInstance_0();
        for (local index = 0; (index < this.platformToGameKeyMapping.len()); index++) {
            if ((this.platformToGameKeyMapping[index].getId_0() == id)) {
                local input = inputFactory.getInstanceById_1(index);
                if ((input != null)) {
                    list.add_1(input);
                }
            }
        }
        return list;
    }
    

    function initGameKey_2(canvas, gameKey) {
        local key = canvas.getKeyCode_1(gameKey.getId_0());
        if (((key < 0) && (::jint(-key) < this.negativePlatformToGameKeyMapping.len()))) {
            this.negativePlatformToGameKeyMapping[::jint(-key)] = gameKey;
        } else if ((key > 0)) {
            if ((this.platformToGameKeyMapping[key] == this.gameKeyFactory.NONE)) {
                this.platformToGameKeyMapping[key] = gameKey;
            }
        } else {
            ::PreLogUtil.putOE_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(gameKey, "toString_0")).append_1(::CommonSeps.getInstance_0().COLON_SEP).appendint_1(key), "toString_0"), this, this.commonStrings.INIT, ::Exception().jinit_Exception_0());
        }
    }
    

    function getSmallestCanvasGameKeyCode_1(canvas) {
        local nextKey = 0;
        local smallestKey = 0;
        for (local index = this.mappedGameKeys.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            nextKey = canvas.getKeyCode_1(this.mappedGameKeys[index].getId_0());
            if ((nextKey < smallestKey)) {
                smallestKey = nextKey;
            }
        }
        return smallestKey;
    }
    

    function init_1(canvas) {
        try {
            local negativePlatformToGameKeyMapping = ::jnewarray(0, null);
            local smallestKey = this.getSmallestCanvasGameKeyCode_1(canvas);
            if ((smallestKey < 0)) {
                smallestKey -= (smallestKey != -2147483648 ? 1 : -4294967295);
                if ((smallestKey < ::jint(-256))) {
                    smallestKey = ::jint(-256);
                }
                negativePlatformToGameKeyMapping = ::jnewarray(::jint(-smallestKey), null);
                for (local index = negativePlatformToGameKeyMapping.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
                    negativePlatformToGameKeyMapping[index] = this.gameKeyFactory.NONE;
                }
                this.negativePlatformToGameKeyMapping = negativePlatformToGameKeyMapping;
            }
            for (local index = this.mappedGameKeys.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
                this.initGameKey_2(canvas, this.mappedGameKeys[index]);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (true) {
                local t = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, t);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getInstanceForCanvas_2(canvas, id) {
        if (((id >= 0) && (id < this.platformToGameKeyMapping.len()))) {
            return this.platformToGameKeyMapping[id];
        } else if (((id < 0) && (::jint(-id) < this.negativePlatformToGameKeyMapping.len()))) {
            return this.negativePlatformToGameKeyMapping[::jint(-id)];
        } else {
            return this.gameKeyFactory.NONE;
        }
    }
    

    function getInstance_1(id) {
        if (((id >= 0) && (id < this.platformToGameKeyMapping.len()))) {
            return this.platformToGameKeyMapping[id];
        } else if (((id < 0) && (::jint(-id) < this.negativePlatformToGameKeyMapping.len()))) {
            return this.negativePlatformToGameKeyMapping[::jint(-id)];
        } else {
            return this.gameKeyFactory.NONE;
        }
    }
}



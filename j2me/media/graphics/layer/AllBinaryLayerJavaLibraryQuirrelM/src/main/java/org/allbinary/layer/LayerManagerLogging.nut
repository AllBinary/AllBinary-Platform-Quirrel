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
// package org.allbinary.layer

::LayerManagerLogging <- class(::LayerManagerLoggingBase) {
    static jclassname = "LayerManagerLogging";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerManagerLogging"];
    logUtil = null;
    stringBuilder = null;
    APPEND = null;
    APPEND_ = null;
    _AT_ = null;
    ATTEMPT_REMOVE_ = null;
    REMOVE_ = null;
    REMOVE = null;
    DID_NOT_REMOVE = null;
    CLEAR = null;

    function initFields_LayerManagerLogging() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stringBuilder = ::StringMaker().jinit_StringMaker_0();
        this.APPEND = "append";
        this.APPEND_ = " append: ";
        this._AT_ = " at: ";
        this.ATTEMPT_REMOVE_ = " Remove Attempt: ";
        this.REMOVE_ = " Remove: ";
        this.REMOVE = "remove";
        this.DID_NOT_REMOVE = " Did not remove: ";
        this.CLEAR = " Clear List";
    }

    function jinit_LayerManagerLogging_0() {
        if (::LayerManagerLogging.jclinitstate[0] != 3) ::jclinit(::LayerManagerLogging);
        ::LayerManagerLoggingBase.jinit_LayerManagerLoggingBase_0.call(this);
        this.initFields_LayerManagerLogging();
        return this;
    }
    function staticGet_instance() {
        if (::LayerManagerLogging.jclinitstate[0] != 3) {
            ::jclinit(::LayerManagerLogging);
            if (!("LayerManagerLogging.instance" in ::jstatic)) {
                ::jstatic["LayerManagerLogging.instance"] <- null;
                ::jstatic["LayerManagerLogging.instance"] <- ::LayerManagerLogging().jinit_LayerManagerLogging_0();
            }
        }
        return ::jstatic["LayerManagerLogging.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerManagerLogging.jclinitstate[0] != 3) ::jclinit(::LayerManagerLogging);
        ::jstatic["LayerManagerLogging.instance"] <- value;
        return value;
    };
    function staticGet_removeFailed() {
        if (::LayerManagerLogging.jclinitstate[0] != 3) {
            ::jclinit(::LayerManagerLogging);
            if (!("LayerManagerLogging.removeFailed" in ::jstatic)) {
                ::jstatic["LayerManagerLogging.removeFailed"] <- false;
                ::jstatic["LayerManagerLogging.removeFailed"] <- false;
            }
        }
        return ::jstatic["LayerManagerLogging.removeFailed"];
    }
    function staticSet_removeFailed(value) {
        if (::LayerManagerLogging.jclinitstate[0] != 3) ::jclinit(::LayerManagerLogging);
        ::jstatic["LayerManagerLogging.removeFailed"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerManagerLogging, ["instance", "removeFailed"]);
    }
    

    function getInstance_0() {
        return ::LayerManagerLogging.staticGet_instance();
    }
    

    function append_1(layerInterface) {
        this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
        this.logUtil.putF_3(::jcall(this.stringBuilder.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this)).append_1(this.APPEND_).append_1(::jcall(layerInterface, "getName_0")), "toString_0"), this, this.APPEND);
    }
    

    function appendAt_2(layerInterface, index) {
        this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
        this.logUtil.putF_3(::jcall(this.stringBuilder.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this)).append_1(this.APPEND_).append_1(::jcall(layerInterface, "getName_0")).append_1(this._AT_).appendint_1(index), "toString_0"), this, this.APPEND);
    }
    

    function remove_1(layerInterface) {
        if ((layerInterface == null)) {
            this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
            this.logUtil.putF_3(::jcall(this.stringBuilder.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this)).append_1(this.ATTEMPT_REMOVE_).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", layerInterface)), "toString_0"), this, this.REMOVE);
        } else {
            this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
            this.logUtil.putF_3(::jcall(this.stringBuilder.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this)).append_1(this.ATTEMPT_REMOVE_).append_1(::jcall(layerInterface, "getName_0")), "toString_0"), this, this.REMOVE);
        }
    }
    

    function removeResult_3(layerManager, layerInterface, result) {
        if ((layerInterface == null)) {
            this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
            this.logUtil.putF_3(::jcall(this.stringBuilder.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this)).append_1(this.REMOVE_).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", layerInterface)), "toString_0"), this, this.REMOVE);
        } else if (result) {
            if (::LayerManagerLogging.staticGet_removeFailed()) {
                this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
                this.logUtil.putF_3(::jcall(this.stringBuilder.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this)).append_1(this.REMOVE_).append_1(::jcall(layerInterface, "getName_0")), "toString_0"), this, this.REMOVE);
            }
        } else {
            this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
            this.logUtil.putF_3(::jcall(this.stringBuilder.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this)).append_1(this.DID_NOT_REMOVE).append_1(::jcall(layerInterface, "getName_0")), "toString_0"), this, this.REMOVE);
            ::LayerManagerLogging.staticSet_removeFailed(true);
        }
    }
    

    function log_1(layerManager) {
        this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
        local size = layerManager.getSize_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        this.stringBuilder.append_1(::Integer.toHexString_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", layerManager))).append_1(commonSeps.COLON_SEP);
        this.stringBuilder.appendint_1(size).append_1(commonSeps.COLON_SEP);
        local allBinaryLayer = null;
        for (local index = 0; (index < size); index++) {
            allBinaryLayer = (layerManager.getLayerAt_1(index));
            this.stringBuilder.append_1(::jcall(allBinaryLayer, "getName_0")).append_1(commonSeps.COMMA);
        }
        this.logUtil.putF_3(::jcall(this.stringBuilder, "toString_0"), this, this.REMOVE);
    }
    

    function clear_0() {
        this.stringBuilder.delete_2(0, ::jcall(this.stringBuilder, "length_0"));
        this.logUtil.putF_3(::jcall(this.stringBuilder.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this)).append_1(this.CLEAR), "toString_0"), this, this.CLEAR);
    }
}



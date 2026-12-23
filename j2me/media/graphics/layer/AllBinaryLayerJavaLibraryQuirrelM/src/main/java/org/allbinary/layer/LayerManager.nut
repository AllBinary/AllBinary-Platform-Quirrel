// Generated Code Do Not Modify
// package org.allbinary.layer

::LayerManager <- class(::JObject) {
    static jclassname = "LayerManager";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    systemWrapper = null;
    tsUtil = null;
    layerManagerLogging = null;
    list = null;
    anyType = null;

    function initFields_LayerManager() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.systemWrapper = ::ABSystemWrapper.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
        ;
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.anyType = ::SynchObject().jinit_SynchObject_0();
    }
    

    function jinit_LayerManager_1(layerManagerLogging) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerManager();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.layerManagerLogging = layerManagerLogging;
        return this;
    }
    

    function contains_1(layerInterface) {
        return ::jcall(this.list, "contains_1", layerInterface);
    }
    

    function update_1(layerInterface) {
        local had = this.list.remove_1(layerInterface);
        if (had) {
            local nextLayerInterface = null;
            local size = this.list.size_0();
            for (local index = 0; (index < size); index++) {
                nextLayerInterface = this.list.get_1(index);
                if ((layerInterface.getZP_0() > nextLayerInterface.getZP_0())) {
                    this.list.addAt_2(index, layerInterface);
                    return;
                }
            }
            this.list.add_1(layerInterface);
        }
    }
    

    function insert_1(layerInterface) {
        local nextLayerInterface = null;
        local size = this.list.size_0();
        for (local index = 0; (index < size); index++) {
            nextLayerInterface = this.list.get_1(index);
            if ((layerInterface.getZP_0() > nextLayerInterface.getZP_0())) {
                this.appendAt_2(layerInterface, index);
                return;
            }
        }
        this.append_1(layerInterface);
    }
    

    function append_1(layerInterface) {
        this.layerManagerLogging.append_1(layerInterface);
        this.list.add_1(layerInterface);
    }
    

    function appendAt_2(layerInterface, index) {
        this.layerManagerLogging.appendAt_2(layerInterface, index);
        this.list.addAt_2(index, layerInterface);
    }
    

    function remove_1(layerInterface) {
        {
            this.layerManagerLogging.remove_1(layerInterface);
            local result = this.list.remove_1(layerInterface);
            this.layerManagerLogging.removeResult_3(this, layerInterface, result);
        }
    }
    

    function getLayerAt_1(index) {
        return this.list.objectArray[index];
    }
    

    function getSize_0() {
        return this.list.size_0();
    }
    

    function cleanup_0() {
        {
            this.list.clear_0();
            this.layerManagerLogging.clear_0();
            this.tsUtil.gc_0();
            this.tsUtil.gc_0();
        }
    }
    

    function paint_3(g, x, y) {
        {
            local comp = null;
            for (local index = this.list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
                comp = this.list.objectArray[index];
                if (((comp != null) && comp.isVisible_0())) {
                    comp.paint_1(g);
                }
            }
        }
    }
}



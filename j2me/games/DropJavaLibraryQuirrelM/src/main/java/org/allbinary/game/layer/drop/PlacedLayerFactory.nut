// Generated Code Do Not Modify
// package org.allbinary.game.layer.drop

::PlacedLayerFactory <- class(::JObject) {
    static jclassname = "PlacedLayerFactory";
    static jpackage = "org.allbinary.game.layer.drop";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlacedLayerFactory"];
    list = null;
    basicArrayListUtil = null;

    function initFields_PlacedLayerFactory() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::PlacedLayerFactory.jclinitstate[0] != 3) {
            ::jclinit(::PlacedLayerFactory);
            if (!("PlacedLayerFactory.instance" in ::jstatic)) {
                ::jstatic["PlacedLayerFactory.instance"] <- null;
                ::jstatic["PlacedLayerFactory.instance"] <- ::PlacedLayerFactory().jinit_PlacedLayerFactory_0();
            }
        }
        return ::jstatic["PlacedLayerFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PlacedLayerFactory.jclinitstate[0] != 3) ::jclinit(::PlacedLayerFactory);
        ::jstatic["PlacedLayerFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlacedLayerFactory, ["instance"]);
    }
    

    function jinit_PlacedLayerFactory_0() {
        if (::PlacedLayerFactory.jclinitstate[0] != 3) ::jclinit(::PlacedLayerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlacedLayerFactory();
        return this;
    }
    

    function clear_0() {
        this.list.clear_0();
    }
    

    function getInstance_0() {
        return ::PlacedLayerFactory.staticGet_instance();
    }
    

    function getSize_0() {
        return this.list.size_0();
    }
    

    function getRandomInstance_0() {
        return this.basicArrayListUtil.getRandom_1(this.list);
    }
    

    function add_1(layerInterfaceFactoryInterface) {
        this.list.add_1(layerInterfaceFactoryInterface);
    }
}



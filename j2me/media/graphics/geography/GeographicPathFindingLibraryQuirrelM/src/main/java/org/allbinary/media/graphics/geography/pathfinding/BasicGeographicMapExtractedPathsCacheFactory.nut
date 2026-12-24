// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding

::BasicGeographicMapExtractedPathsCacheFactory <- class(::BaseBasicArrayListCache) {
    static jclassname = "BasicGeographicMapExtractedPathsCacheFactory";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicGeographicMapExtractedPathsCacheFactory"];
    maxConcurrentPaths = 0;
    maxPaths = 0;

    function initFields_BasicGeographicMapExtractedPathsCacheFactory() {
        ;
        ;
    }
    function staticGet_instance() {
        if (::BasicGeographicMapExtractedPathsCacheFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicGeographicMapExtractedPathsCacheFactory);
            if (!("BasicGeographicMapExtractedPathsCacheFactory.instance" in ::jstatic)) {
                ::jstatic["BasicGeographicMapExtractedPathsCacheFactory.instance"] <- null;
                ::jstatic["BasicGeographicMapExtractedPathsCacheFactory.instance"] <- ::BasicGeographicMapExtractedPathsCacheFactory().jinit_BasicGeographicMapExtractedPathsCacheFactory_0();
            }
        }
        return ::jstatic["BasicGeographicMapExtractedPathsCacheFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicGeographicMapExtractedPathsCacheFactory.jclinitstate[0] != 3) ::jclinit(::BasicGeographicMapExtractedPathsCacheFactory);
        ::jstatic["BasicGeographicMapExtractedPathsCacheFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicGeographicMapExtractedPathsCacheFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicGeographicMapExtractedPathsCacheFactory.staticGet_instance();
    }
    

    function jinit_BasicGeographicMapExtractedPathsCacheFactory_0() {
        if (::BasicGeographicMapExtractedPathsCacheFactory.jclinitstate[0] != 3) ::jclinit(::BasicGeographicMapExtractedPathsCacheFactory);
        ::BaseBasicArrayListCache.jinit_BaseBasicArrayListCache_0.call(this);
        this.initFields_BasicGeographicMapExtractedPathsCacheFactory();
        return this;
    }
    

    function init_2(maxConcurrentPaths, maxPaths) {
        if ((maxConcurrentPaths != this.maxConcurrentPaths)) {
            for (local index = maxConcurrentPaths; (index >= this.maxConcurrentPaths); index--) {
                this.list.add_1(::BasicArrayListS().jinit_BasicArrayListS_1(maxPaths));
            }
            this.maxConcurrentPaths = maxConcurrentPaths;
        }
        this.maxPaths = maxPaths;
    }
    

    function getPaths_0() {
        if ((this.list.size_0() > 0)) {
            return this.list.removeAt_1(0);
        } else {
            return ::BasicArrayListS().jinit_BasicArrayListS_1(this.maxPaths);
        }
    }
    

    function release_1(list) {
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            ::BasicGeographicMapExtractedPathCacheFactory.getInstance_0().release_1(list.get_1(index));
        }
        list.clear_0();
        this.list.add_1(list);
    }
}



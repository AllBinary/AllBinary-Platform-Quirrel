// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding

::BasicGeographicMapExtractedPathCacheFactory <- class(::BaseBasicArrayListCache) {
    static jclassname = "BasicGeographicMapExtractedPathCacheFactory";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicGeographicMapExtractedPathCacheFactory"];
    maxConcurrentPaths = 0;
    maxPaths = 0;

    function initFields_BasicGeographicMapExtractedPathCacheFactory() {
        ;
        ;
    }
    function staticGet_instance() {
        if (::BasicGeographicMapExtractedPathCacheFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicGeographicMapExtractedPathCacheFactory);
            if (!("BasicGeographicMapExtractedPathCacheFactory.instance" in ::jstatic)) {
                ::jstatic["BasicGeographicMapExtractedPathCacheFactory.instance"] <- null;
                ::jstatic["BasicGeographicMapExtractedPathCacheFactory.instance"] <- ::BasicGeographicMapExtractedPathCacheFactory().jinit_BasicGeographicMapExtractedPathCacheFactory_0();
            }
        }
        return ::jstatic["BasicGeographicMapExtractedPathCacheFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicGeographicMapExtractedPathCacheFactory.jclinitstate[0] != 3) ::jclinit(::BasicGeographicMapExtractedPathCacheFactory);
        ::jstatic["BasicGeographicMapExtractedPathCacheFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicGeographicMapExtractedPathCacheFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicGeographicMapExtractedPathCacheFactory.staticGet_instance();
    }
    

    function jinit_BasicGeographicMapExtractedPathCacheFactory_0() {
        if (::BasicGeographicMapExtractedPathCacheFactory.jclinitstate[0] != 3) ::jclinit(::BasicGeographicMapExtractedPathCacheFactory);
        ::BaseBasicArrayListCache.jinit_BaseBasicArrayListCache_0.call(this);
        this.initFields_BasicGeographicMapExtractedPathCacheFactory();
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
    

    function getPath_0() {
        if ((this.list.size_0() > 0)) {
            return this.list.removeAt_1(0);
        } else {
            return ::BasicArrayListS().jinit_BasicArrayListS_1(this.maxPaths);
        }
    }
    

    function release_1(list) {
        list.clear_0();
        this.list.add_1(list);
    }
}



// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas

//HTMLForJ2ME
::NullDisplayable <- class(::Canvas) {
    static jclassname = "NullDisplayable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    baseGameStatistics = null;

    function initFields_NullDisplayable() {
        this.baseGameStatistics = ::GameStatisticsFactory.getInstance_0();
    }
    function staticGet_SINGLETON() {
        if (!("NullDisplayable.SINGLETON" in ::jstatic)) {
            ::jstatic["NullDisplayable.SINGLETON"] <- null;
            ::jstatic["NullDisplayable.SINGLETON"] <- ::NullDisplayable().jinit_NullDisplayable_0();
        }
        return ::jstatic["NullDisplayable.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["NullDisplayable.SINGLETON"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NullDisplayable.staticGet_SINGLETON();
    }
    

    function jinit_NullDisplayable_0() {
        ::Canvas.jinit_Canvas_0.call(this);
        this.initFields_NullDisplayable();
        return this;
    }
    

    function paint_1(graphics) {
        this.baseGameStatistics.nextRefresh_0();
    }
}



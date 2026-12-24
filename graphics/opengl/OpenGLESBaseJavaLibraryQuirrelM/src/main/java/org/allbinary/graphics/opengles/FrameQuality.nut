// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

// Sample only consecutive frames from the same driving scene. Times are monotonic milliseconds. 
::FrameQuality <- class(::JObject) {
    static jclassname = "FrameQuality";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "FrameQuality"];
    scene = 0;
    previous = 0;
    readyAt = 0;
    elapsed = 0;
    count = 0;
    late = 0;
    slowWindows = 0;
    averageMs = 0;
    latePercent = 0;

    function initFields_FrameQuality() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }

    function jinit_FrameQuality_0() {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FrameQuality();
        return this;
    }
    function staticGet_LEGACY() {
        if (!("FrameQuality.LEGACY" in ::jstatic)) ::jstatic["FrameQuality.LEGACY"] <- 0;
        return ::jstatic["FrameQuality.LEGACY"];
    }
    function staticSet_LEGACY(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.LEGACY"] <- value;
        return value;
    };
    function staticGet_LOW() {
        if (!("FrameQuality.LOW" in ::jstatic)) ::jstatic["FrameQuality.LOW"] <- 1;
        return ::jstatic["FrameQuality.LOW"];
    }
    function staticSet_LOW(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.LOW"] <- value;
        return value;
    };
    function staticGet_MEDIUM() {
        if (!("FrameQuality.MEDIUM" in ::jstatic)) ::jstatic["FrameQuality.MEDIUM"] <- 2;
        return ::jstatic["FrameQuality.MEDIUM"];
    }
    function staticSet_MEDIUM(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.MEDIUM"] <- value;
        return value;
    };
    function staticGet_HIGH() {
        if (!("FrameQuality.HIGH" in ::jstatic)) ::jstatic["FrameQuality.HIGH"] <- 3;
        return ::jstatic["FrameQuality.HIGH"];
    }
    function staticSet_HIGH(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.HIGH"] <- value;
        return value;
    };
    function staticGet_ULTRA() {
        if (!("FrameQuality.ULTRA" in ::jstatic)) ::jstatic["FrameQuality.ULTRA"] <- 4;
        return ::jstatic["FrameQuality.ULTRA"];
    }
    function staticSet_ULTRA(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.ULTRA"] <- value;
        return value;
    };
    function staticGet_NONE() {
        if (!("FrameQuality.NONE" in ::jstatic)) ::jstatic["FrameQuality.NONE"] <- 0;
        return ::jstatic["FrameQuality.NONE"];
    }
    function staticSet_NONE(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.NONE"] <- value;
        return value;
    };
    function staticGet_DEMO() {
        if (!("FrameQuality.DEMO" in ::jstatic)) ::jstatic["FrameQuality.DEMO"] <- 1;
        return ::jstatic["FrameQuality.DEMO"];
    }
    function staticSet_DEMO(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.DEMO"] <- value;
        return value;
    };
    function staticGet_GAME_START() {
        if (!("FrameQuality.GAME_START" in ::jstatic)) ::jstatic["FrameQuality.GAME_START"] <- 2;
        return ::jstatic["FrameQuality.GAME_START"];
    }
    function staticSet_GAME_START(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.GAME_START"] <- value;
        return value;
    };
    function staticGet_NAMES() {
        if (::FrameQuality.jclinitstate[0] != 3) {
            ::jclinit(::FrameQuality);
            if (!("FrameQuality.NAMES" in ::jstatic)) {
                ::jstatic["FrameQuality.NAMES"] <- null;
                ::jstatic["FrameQuality.NAMES"] <- ["Legacy", "Low", "Medium", "High", "Ultra"];
            }
        }
        return ::jstatic["FrameQuality.NAMES"];
    }
    function staticSet_NAMES(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.NAMES"] <- value;
        return value;
    };
    function staticGet_WINDOW_MS() {
        if (!("FrameQuality.WINDOW_MS" in ::jstatic)) ::jstatic["FrameQuality.WINDOW_MS"] <- 3000;
        return ::jstatic["FrameQuality.WINDOW_MS"];
    }
    function staticSet_WINDOW_MS(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.WINDOW_MS"] <- value;
        return value;
    };
    function staticGet_CLOCK_TOLERANCE_MS() {
        if (!("FrameQuality.CLOCK_TOLERANCE_MS" in ::jstatic)) ::jstatic["FrameQuality.CLOCK_TOLERANCE_MS"] <- 1;
        return ::jstatic["FrameQuality.CLOCK_TOLERANCE_MS"];
    }
    function staticSet_CLOCK_TOLERANCE_MS(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.CLOCK_TOLERANCE_MS"] <- value;
        return value;
    };
    function staticGet_LATE_LIMIT_PERCENT() {
        if (!("FrameQuality.LATE_LIMIT_PERCENT" in ::jstatic)) ::jstatic["FrameQuality.LATE_LIMIT_PERCENT"] <- 20;
        return ::jstatic["FrameQuality.LATE_LIMIT_PERCENT"];
    }
    function staticSet_LATE_LIMIT_PERCENT(value) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        ::jstatic["FrameQuality.LATE_LIMIT_PERCENT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FrameQuality, ["LEGACY", "LOW", "MEDIUM", "HIGH", "ULTRA", "NONE", "DEMO", "GAME_START", "NAMES", "WINDOW_MS", "CLOCK_TOLERANCE_MS", "LATE_LIMIT_PERCENT"]);
    }
    

    function averageMs_0() {
        return this.averageMs;
    }
    

    function latePercent_0() {
        return this.latePercent;
    }
    

    function name_1(level) {
        if (::FrameQuality.jclinitstate[0] != 3) ::jclinit(::FrameQuality);
        return ::FrameQuality.staticGet_NAMES()[level];
    }
    

    function reset_0() {
        this.scene = ::FrameQuality.staticGet_NONE();
        this.slowWindows = 0;
    }
    

    function sample_4(now, currentScene, targetMs, level) {
        local delta = (now - this.previous);
        this.previous = now;
        if (((((currentScene != ::FrameQuality.staticGet_DEMO()) || (currentScene != this.scene)) || (delta <= 0)) || (delta > 500))) {
            this.scene = currentScene;
            this.readyAt = (now + ::FrameQuality.staticGet_WINDOW_MS());
            this.elapsed = 0;
            this.count = 0;
            this.late = 0;
            this.slowWindows = 0;
            return ::jint(-1);
        }
        if ((now < this.readyAt)) {
            return ::jint(-1);
        }
        this.elapsed = (this.elapsed + delta);
        this.count += (this.count != 2147483647 ? 1 : -4294967295);
        if ((delta > ::jint(targetMs + ::FrameQuality.staticGet_CLOCK_TOLERANCE_MS()))) {
            this.late += (this.late != 2147483647 ? 1 : -4294967295);
        }
        if ((this.elapsed < ::FrameQuality.staticGet_WINDOW_MS())) {
            return ::jint(-1);
        }
        this.averageMs = ::jint((::jldiv(((this.elapsed + (this.count / 2))), this.count)));
        this.latePercent = ::jint(::jint(this.late * 100) / this.count);
        local slow = ((this.latePercent >= ::FrameQuality.staticGet_LATE_LIMIT_PERCENT()) || (((this.latePercent >= 10) && (this.averageMs > ::jint(targetMs + ::FrameQuality.staticGet_CLOCK_TOLERANCE_MS())))));
        this.elapsed = 0;
        this.count = 0;
        this.late = 0;
        if (!slow) {
            this.slowWindows = 0;
            return level;
        }
        this.slowWindows += (this.slowWindows != 2147483647 ? 1 : -4294967295);
        if (((this.slowWindows < 2) && (this.averageMs < (::jint(targetMs * 3) / 2)))) {
            return ::jint(-1);
        }
        this.slowWindows = 0;
        this.readyAt = (now + 750);
        return ::Math.max_2(::FrameQuality.staticGet_LEGACY(), ::jint(level - 1));
    }
}



// Generated Code Do Not Modify
// package org.allbinary.android

::ViewSwapper <- class(::JObject) {
    static jclassname = "ViewSwapper";
    static jpackage = "org.allbinary.android";
    static jinterfaces = " ";
    static jclinitstate = [0, "ViewSwapper"];
    rootViewId = 0;
    activity = null;
    currentMainViewId = 0;
    mainViewArray = null;
    topViewArray = null;

    function initFields_ViewSwapper() {
        ;
        ;
        this.currentMainViewId = ::jint(-1);
        this.mainViewArray = ::ViewSwapper.staticGet_NULL_VIEW_ARRAY();
        this.topViewArray = ::ViewSwapper.staticGet_NULL_VIEW_ARRAY();
    }
    function staticGet_NULL_VIEW_ARRAY() {
        if (::ViewSwapper.jclinitstate[0] != 3) {
            ::jclinit(::ViewSwapper);
            if (!("ViewSwapper.NULL_VIEW_ARRAY" in ::jstatic)) {
                ::jstatic["ViewSwapper.NULL_VIEW_ARRAY"] <- null;
                ::jstatic["ViewSwapper.NULL_VIEW_ARRAY"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["ViewSwapper.NULL_VIEW_ARRAY"];
    }
    function staticSet_NULL_VIEW_ARRAY(value) {
        if (::ViewSwapper.jclinitstate[0] != 3) ::jclinit(::ViewSwapper);
        ::jstatic["ViewSwapper.NULL_VIEW_ARRAY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ViewSwapper, ["NULL_VIEW_ARRAY"]);
    }
    

    function jinit_ViewSwapper_2(activity, rootViewId) {
        if (::ViewSwapper.jclinitstate[0] != 3) ::jclinit(::ViewSwapper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ViewSwapper();
        this.activity = activity;
        this.rootViewId = rootViewId;
        return this;
    }
    

    function setMainViews_1(viewArray) {
        this.mainViewArray = viewArray;
    }
    

    function setTopViewArray_1(topViewArray) {
        this.topViewArray = topViewArray;
    }
    

    function setMainView_1(id) {
        local viewGroup = this.activity.findViewById_1(this.rootViewId);
        if ((id != this.currentMainViewId)) {
            for (local index = 0; (index < this.topViewArray.len()); index++) {
                viewGroup.removeView_1(this.topViewArray[index]);
            }
            for (local index = 0; (index < this.mainViewArray.len()); index++) {
                if ((id != this.mainViewArray[index].getId_0())) {
                    viewGroup.removeView_1(this.mainViewArray[index]);
                }
            }
            for (local index = 0; (index < this.mainViewArray.len()); index++) {
                if ((id == this.mainViewArray[index].getId_0())) {
                    viewGroup.addView_1(this.mainViewArray[index]);
                    this.currentMainViewId = id;
                }
            }
            for (local index = 0; (index < this.topViewArray.len()); index++) {
                viewGroup.addView_1(this.topViewArray[index]);
            }
        }
    }
}



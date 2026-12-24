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
// package org.allbinary.graphics.opengles

::CurrentDisplayableFactory <- class(::JObject) {
    static jclassname = "CurrentDisplayableFactory";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "CurrentDisplayableFactory"];
    commonStrings = null;
    canvasStrings = null;
    stringUtil = null;
    SET_DISPLAYABLE = null;
    SET_RUNNABLE = null;
    CLEAR_RUNNABLE = null;
    SET_USED_RUNNABLE = null;
    RUNNABLE = null;
    RUNNABLE_WAS_ALREADY_IN_USE = null;
    DEFAULT_CHILD_NAME_LIST = null;
    displayable = null;
    openGlReadydisplayable = null;
    runnable = null;
    usedRunnable = null;

    function initFields_CurrentDisplayableFactory() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.canvasStrings = ::CanvasStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.SET_DISPLAYABLE = "setDisplayable";
        this.SET_RUNNABLE = "setRunnable";
        this.CLEAR_RUNNABLE = "clearRunnable";
        this.SET_USED_RUNNABLE = "setUsedRunnable";
        this.RUNNABLE = "Runnable: ";
        this.RUNNABLE_WAS_ALREADY_IN_USE = "Runnable was already in use: ";
        this.DEFAULT_CHILD_NAME_LIST = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.displayable = ::NullDisplayable.getInstance_0();
        this.openGlReadydisplayable = ::NullDisplayable.getInstance_0();
        this.runnable = ::NullWaitGameRunnable.getInstance_0();
        this.usedRunnable = ::NullWaitGameRunnable.getInstance_0();
    }
    function staticGet_instance() {
        if (::CurrentDisplayableFactory.jclinitstate[0] != 3) {
            ::jclinit(::CurrentDisplayableFactory);
            if (!("CurrentDisplayableFactory.instance" in ::jstatic)) {
                ::jstatic["CurrentDisplayableFactory.instance"] <- null;
                ::jstatic["CurrentDisplayableFactory.instance"] <- ::CurrentDisplayableFactory().jinit_CurrentDisplayableFactory_0();
            }
        }
        return ::jstatic["CurrentDisplayableFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::CurrentDisplayableFactory.jclinitstate[0] != 3) ::jclinit(::CurrentDisplayableFactory);
        ::jstatic["CurrentDisplayableFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CurrentDisplayableFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CurrentDisplayableFactory.staticGet_instance();
    }
    

    function jinit_CurrentDisplayableFactory_0() {
        if (::CurrentDisplayableFactory.jclinitstate[0] != 3) ::jclinit(::CurrentDisplayableFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CurrentDisplayableFactory();
        this.DEFAULT_CHILD_NAME_LIST.add_1(this.canvasStrings.ABOUT);
        this.DEFAULT_CHILD_NAME_LIST.add_1(this.canvasStrings.OPTIONS);
        this.DEFAULT_CHILD_NAME_LIST.add_1(::GameInputMappingCanvas.staticGet_NAME());
        this.DEFAULT_CHILD_NAME_LIST.add_1(::GameInputMappingInstructionsCanvas.staticGet_NAME());
        this.DEFAULT_CHILD_NAME_LIST.add_1(::HighScoresCanvas.staticGet_NAME());
        return this;
    }
    

    function setMyCanvas_1(displayable) {
        if (::jinstanceof(this.displayable, "MyCanvas")) {
            if (displayable.hasChild_1(this.displayable)) {
                ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Child Displayable is already set for: ").append_1(::jcall(this.stringUtil, "toString_1", displayable)), "toString_0"), this, this.SET_DISPLAYABLE);
                return;
            }
        }
        this.setDisplayable_1(displayable);
    }
    

    function setDisplayable_1(displayable) {
        this.displayable = displayable;
        this.setOpenGlReadydisplayable_1(displayable);
    }
    

    function setOpenGlReadydisplayable_1(openGlReadydisplayable) {
        this.openGlReadydisplayable = openGlReadydisplayable;
        this.update_0();
    }
    

    function getOpenGlReadydisplayable_0() {
        return this.openGlReadydisplayable;
    }
    

    function setRunnable_1(runnable) {
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.RUNNABLE).append_1(::jcall(this.stringUtil, "toString_1", runnable)), "toString_0"), this, this.SET_RUNNABLE);
        this.runnable = runnable;
        if ((this.usedRunnable != this.runnable)) {
            this.update_0();
        } else {
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.RUNNABLE_WAS_ALREADY_IN_USE).append_1(::jcall(this.stringUtil, "toString_1", runnable)), "toString_0"), this, this.SET_RUNNABLE);
        }
    }
    

    function clearRunnable_0() {
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.RUNNABLE).append_1(::jcall(this.stringUtil, "toString_1", ::NullRunnable.getInstance_0())), "toString_0"), this, this.CLEAR_RUNNABLE);
        this.setUsedRunnable_1(::NullWaitGameRunnable.getInstance_0());
    }
    

    function update_0() {
        {
            local commonSeps = ::CommonSeps.getInstance_0();
            local features = ::Features.getInstance_0();
            local stringMaker = ::StringMaker().jinit_StringMaker_0();
            stringMaker.append_1(::jcall(this.stringUtil, "toString_1", this.openGlReadydisplayable));
            if ((::SWTUtil.staticGet_isSWT() && !features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
                ::PreLogUtil.put_3(::jcall(stringMaker.append_1(commonSeps.SPACE).append_1(::SWTUtil.staticGet_SWT()).append_1(commonSeps.SPACE).append_1(this.RUNNABLE).append_1(::jcall(this.stringUtil, "toString_1", ::NullRunnable.getInstance_0())), "toString_0"), this, this.commonStrings.UPDATE);
                this.setUsedRunnable_1(::NullWaitGameRunnable.getInstance_0());
            } else if (::J2MEUtil.isHTML_0()) {
                ::PreLogUtil.put_3(::jcall(stringMaker.append_1(commonSeps.SPACE).append_1(::GraphicsStrings.getInstance_0().HTML).append_1(commonSeps.SPACE).append_1(this.RUNNABLE).append_1(::jcall(this.stringUtil, "toString_1", this.runnable)), "toString_0"), this, this.commonStrings.UPDATE);
                this.setUsedRunnable_1(this.runnable);
            } else if (((::jinstanceof(this.openGlReadydisplayable, "DemoCanvas") || ::jinstanceof(this.openGlReadydisplayable, "AllBinaryGameCanvas")) || features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
                ::PreLogUtil.put_3(::jcall(stringMaker.append_1(commonSeps.SPACE).append_1(::jcall(::OpenGLFeatureFactory.getInstance_0().OPENGL, "toString_0")).append_1(commonSeps.SPACE).append_1(this.RUNNABLE).append_1(::jcall(this.stringUtil, "toString_1", this.runnable)), "toString_0"), this, this.commonStrings.UPDATE);
                this.setUsedRunnable_1(this.runnable);
            } else {
                ::PreLogUtil.put_3(::jcall(stringMaker.append_1(this.RUNNABLE).append_1(::jcall(this.stringUtil, "toString_1", ::NullRunnable.getInstance_0())), "toString_0"), this, this.commonStrings.UPDATE);
                this.setUsedRunnable_1(::NullWaitGameRunnable.getInstance_0());
            }
        }
    }
    

    function getDisplayable_0() {
        return this.displayable;
    }
    

    function getUsedRunnable_0() {
        return this.usedRunnable;
    }
    

    function setUsedRunnable_1(usedRunnable) {
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.RUNNABLE).append_1(::jcall(this.stringUtil, "toString_1", this.runnable)).append_1(::CommonSeps.getInstance_0().COLON_SEP).append_1(::jcall(this.stringUtil, "toString_1", usedRunnable)), "toString_0"), this, this.SET_USED_RUNNABLE);
        this.usedRunnable = usedRunnable;
    }
}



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
// package org.allbinary.input.automation.robot

::InputRobotFactory <- class(::JObject) {
    static jclassname = "InputRobotFactory";
    static jpackage = "org.allbinary.input.automation.robot";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputRobotFactory"];
    logUtil = null;
    commonStrings = null;
    hashtable = null;
    helpSetListenerInterface = null;

    function initFields_InputRobotFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        ;
    }
    function staticGet_inputRobotFactory() {
        if (::InputRobotFactory.jclinitstate[0] != 3) {
            ::jclinit(::InputRobotFactory);
            if (!("InputRobotFactory.inputRobotFactory" in ::jstatic)) {
                ::jstatic["InputRobotFactory.inputRobotFactory"] <- null;
                ::jstatic["InputRobotFactory.inputRobotFactory"] <- ::InputRobotFactory().jinit_InputRobotFactory_0();
            }
        }
        return ::jstatic["InputRobotFactory.inputRobotFactory"];
    }
    function staticSet_inputRobotFactory(value) {
        if (::InputRobotFactory.jclinitstate[0] != 3) ::jclinit(::InputRobotFactory);
        ::jstatic["InputRobotFactory.inputRobotFactory"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputRobotFactory, ["inputRobotFactory"]);
    }
    

    function getInstance_0() {
        return ::InputRobotFactory.staticGet_inputRobotFactory();
    }
    

    function jinit_InputRobotFactory_0() {
        if (::InputRobotFactory.jclinitstate[0] != 3) ::jclinit(::InputRobotFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputRobotFactory();
        try {
            local graphenv = ::GraphicsEnvironment.getLocalGraphicsEnvironment_0();
            local screens = graphenv.getScreenDevices_0();
            local inputRobotInterface = null;
            for (local i = 0; (i < screens.len()); i++) {
                inputRobotInterface = ::InputRobot().jinit_InputRobot_1(screens[i]);
                this.logUtil.putF_3(("Adding Robot: " + ::jcall(inputRobotInterface, "getName_0")), this, "getRobots");
                this.get_0().put_2(::jcall(inputRobotInterface, "getName_0"), inputRobotInterface);
            }
            this.logUtil.putF_3(("Number Of Robots: " + ::jstr(this.hashtable.size_0())), this, "getRobots");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.putF_3(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function addListener_1(helpSetListenerInterface) {
        this.helpSetListenerInterface = helpSetListenerInterface;
    }
    

    function add_1(inputRobotInterface) {
        this.logUtil.putF_3(("Adding InputRobotInterface: " + ::jcall(inputRobotInterface, "getName_0")), this, "add");
        this.get_0().put_2(::jcall(inputRobotInterface, "getName_0"), inputRobotInterface);
        local helpSet = inputRobotInterface.getHelpSet_0();
        if ((this.helpSetListenerInterface != null)) {
            if ((helpSet != null)) {
                if (!::JavaHelpSetNotifier.isNotified_1(helpSet)) {
                    local helpSetEvent = ::HelpSetEvent().jinit_HelpSetEvent_3(this, helpSet, ::HelpSetEvent.staticGet_HELPSET_ADDED());
                    this.helpSetListenerInterface.helpSetAdded_1(helpSetEvent);
                }
            } else {
                this.logUtil.putF_3(("Null HelpSet For: " + ::jcall(inputRobotInterface, "getName_0")), this, "add");
            }
        } else {
            this.logUtil.putF_3("No HelpSet Listener", this, "add");
        }
    }
    

    function loadLibraries_0() {
        local set = this.get_0().keySet_0();
        this.logUtil.putF_3("Loading Libraries", this, "loadLibraries");
        local nameArray = set.toArray_0();
        local size = nameArray.len();
        for (local index = 0; (index < size); index++) {
            local inputRobotInterface = ::InputRobotFactory.getInstance_0().get_1(nameArray[index]);
            ::InputRobotFactory.loadLibrary_1(inputRobotInterface);
        }
    }
    

    function loadLibraries_1(collection) {
        if (::InputRobotFactory.jclinitstate[0] != 3) ::jclinit(::InputRobotFactory);
        local logUtil = ::LogUtil.getInstance_0();
        logUtil.putF_3("Loading Libraries", "InputRobotFactory", "loadLibraries");
        local iterator = collection.iterator_0();
        while (iterator.hasNext_0()) {
            ::InputRobotFactory.loadLibrary_1(iterator.next_0());
        }
    }
    

    function loadLibrary_1(inputRobotInterface) {
        if (::InputRobotFactory.jclinitstate[0] != 3) ::jclinit(::InputRobotFactory);
        local logUtil = ::LogUtil.getInstance_0();
        if (::InterfaceUtil.isImplemented_2("org.allbinary.logic.system.loader.SecuredNativeLibraryInterface", inputRobotInterface)) {
            logUtil.putF_3(("Loading Library: " + ::jcall(inputRobotInterface, "getName_0")), "InputRobotFactory", "loadLibraries");
            local securedNativeLibraryInterface = inputRobotInterface;
            securedNativeLibraryInterface.load_0();
        }
    }
    

    function unloadLibraries_0() {
        this.logUtil.putF_3("Unloading Libraries", this, "unloadLibraries");
        local set = this.get_0().keySet_0();
        local inputRobotInterface = null;
        local inputRobotArray = set.toArray_0();
        local size = inputRobotArray.len();
        for (local index = 0; (index < size); index++) {
            inputRobotInterface = this.get_1(inputRobotArray[index]);
            if (::InterfaceUtil.isImplemented_2("org.allbinary.logic.system.loader.SecuredNativeLibraryInterface", inputRobotInterface)) {
                this.logUtil.putF_3(("Unloading Library: " + ::jcall(inputRobotInterface, "getName_0")), this, "unloadLibraries");
                local securedNativeLibraryInterface = inputRobotInterface;
                securedNativeLibraryInterface.unload_0();
            }
        }
    }
    

    function get_0() {
        return this.hashtable;
    }
    

    function get_1(name) {
        this.logUtil.putF_3(("Getting Robot: " + name), this, "getRobots");
        return this.hashtable.get_1(name);
    }
}



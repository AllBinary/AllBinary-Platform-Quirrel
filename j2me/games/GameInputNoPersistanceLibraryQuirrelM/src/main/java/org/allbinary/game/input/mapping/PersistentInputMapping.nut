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
// package org.allbinary.game.input.mapping

//GameInputNoPersistanceLibrary
::PersistentInputMapping <- class(::JObject) {
    static jclassname = "PersistentInputMapping";
    static jpackage = "org.allbinary.game.input.mapping";
    static jinterfaces = " ";
    static jclinitstate = [0, "PersistentInputMapping"];
    logUtil = null;
    commonStrings = null;
    enumerationUtil = null;
    inputMapping = null;
    inputMappingEventListenerInterface = null;
    inputPersistance = null;
    inputMappingEvent = null;

    function initFields_PersistentInputMapping() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.enumerationUtil = ::EnumerationUtil.getInstance_0();
        this.inputMapping = ::InputToGameKeyMapping().jinit_InputToGameKeyMapping_0();
        this.inputMappingEventListenerInterface = ::NullInputMappingEventListener.staticGet_NULL_INPUT_MAPPING_EVENT_LISTENER();
        ;
        this.inputMappingEvent = ::InputMappingEvent().jinit_InputMappingEvent_1(this);
    }
    function staticGet_instance() {
        if (::PersistentInputMapping.jclinitstate[0] != 3) {
            ::jclinit(::PersistentInputMapping);
            if (!("PersistentInputMapping.instance" in ::jstatic)) {
                ::jstatic["PersistentInputMapping.instance"] <- null;
                ::jstatic["PersistentInputMapping.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["PersistentInputMapping.instance"];
    }
    function staticSet_instance(value) {
        if (::PersistentInputMapping.jclinitstate[0] != 3) ::jclinit(::PersistentInputMapping);
        ::jstatic["PersistentInputMapping.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PersistentInputMapping, ["instance"]);
    }
    

    function getNullInstance_0() {
        if (::PersistentInputMapping.jclinitstate[0] != 3) ::jclinit(::PersistentInputMapping);
        if ((::PersistentInputMapping.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::PersistentInputMapping.staticSet_instance(::PersistentInputMapping().jinit_PersistentInputMapping_1(::GamePersistanceStrings.getInstance_0().SAVED_INPUT_CONFIGURATION_RECORD_ID));
        }
        return ::PersistentInputMapping.staticGet_instance();
    }
    

    function jinit_PersistentInputMapping_1(name) {
        if (::PersistentInputMapping.jclinitstate[0] != 3) ::jclinit(::PersistentInputMapping);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PersistentInputMapping();
        this.inputPersistance = ::InputPersistance().jinit_InputPersistance_1(name);
        return this;
    }
    

    function getTotalMapped_0() {
        return this.getInputMapping_0().getHashtable_0().size_0();
    }
    

    function isDefaultNew_0() {
        return false;
    }
    

    function getDefault_0() {
        return ::InputToGameKeyMapping.getNullInstance_0();
    }
    

    function setDefault_1(abeClientInformation) {
        this.getInputMapping_0().removeAll_0();
        this.getInputMapping_0().addMapping_1(this.getDefault_0());
        this.save_1(abeClientInformation);
    }
    

    function update_1(abeClientInformation) {
        this.inputPersistance.deleteAll_1(abeClientInformation);
        this.save_1(abeClientInformation);
    }
    

    function save_1(abeClientInformation) {
        this.inputPersistance.save_2(abeClientInformation, this.getInputMapping_0().getHashtable_0());
        this.inputMappingEvent.setInputToGameKeyMapping_1(this.getInputMapping_0());
        if ((this.getInputMappingEventListenerInterface_0() != null)) {
            this.getInputMappingEventListenerInterface_0().onInputMappingEvent_1(this.inputMappingEvent);
        }
    }
    

    function init_1(abeClientInformation) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.INIT);
        try {
            this.inputPersistance.loadAll_1(abeClientInformation);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            this.inputPersistance.deleteRecoreStore_1(abeClientInformation);
            this.setDefault_1(abeClientInformation);
            this.inputPersistance.loadAll_1(abeClientInformation);
            } else {
                throw jcaught0;
            }
        }
        local list = this.inputPersistance.getList_0();
        local totalMappedTo = 0;
        local size = list.size_0();
        local hashtable = null;
        local enumeration = null;
        local mappedToInput = null;
        local gameActionInput = null;
        for (local index = 0; (index < size); index++) {
            hashtable = list.objectArray[index];
            enumeration = hashtable.keys_0();
            while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
                mappedToInput = this.enumerationUtil.nextElement_1(enumeration);
                gameActionInput = hashtable.get_1(mappedToInput);
                totalMappedTo += (totalMappedTo != 2147483647 ? 1 : -4294967295);
                this.getInputMapping_0().add_2(gameActionInput, mappedToInput);
            }
        }
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("End - Total Loaded Keys Mapped: ");
        stringBuffer.appendint_1(this.getTotalMapped_0());
        stringBuffer.append_1(" to: ");
        stringBuffer.appendint_1(totalMappedTo);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.INIT);
    }
    

    function setInputMappingEventListenerInterface_1(inputMappingEventListenerInterface) {
        this.inputMappingEventListenerInterface = inputMappingEventListenerInterface;
    }
    

    function getInputMappingEventListenerInterface_0() {
        return this.inputMappingEventListenerInterface;
    }
    

    function getInputMapping_0() {
        return this.inputMapping;
    }
    

    function isDelete_1(input) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function isSystemInput_1(input) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
}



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
// package org.allbinary.game.resource

::ResourceLoadingLevel <- class(::JObject) {
    static jclassname = "ResourceLoadingLevel";
    static jpackage = "org.allbinary.game.resource";
    static jinterfaces = " ";
    name = null;
    level = 0;

    function initFields_ResourceLoadingLevel() {
        ;
        ;
    }
    

    function jinit_ResourceLoadingLevel_2(name, level) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ResourceLoadingLevel();
        this.name = name;
        this.level = level;
        return this;
    }
    

    function getLevel_0() {
        return this.level;
    }
    

    function getName_0() {
        return this.name;
    }
}



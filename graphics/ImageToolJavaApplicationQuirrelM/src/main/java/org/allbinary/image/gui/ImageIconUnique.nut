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
// package org.allbinary.image.gui

::ImageIconUnique <- class(::ImageIcon) {
    static jclassname = "ImageIconUnique";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    id = 0;

    function initFields_ImageIconUnique() {
        this.id = 0;
    }
    

    function jinit_ImageIconUnique_2(bufferedImage, index) {
        ::ImageIcon.jinit_ImageIcon_1.call(this, bufferedImage);
        this.initFields_ImageIconUnique();
        this.setId_1(index);
        return this;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function setId_1(id) {
        this.id = id;
    }
}



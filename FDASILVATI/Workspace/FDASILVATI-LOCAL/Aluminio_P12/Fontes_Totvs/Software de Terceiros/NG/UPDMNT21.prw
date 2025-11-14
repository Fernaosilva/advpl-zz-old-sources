#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥UPDMNT21  ≥ Autor ≥ Marcos Wagner Junior  ≥ Data ≥24/03/2011 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥Update que cria:  TL_NOTFIS/TT_NOTFIS e TL_SERIE/TT_SERIE    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥SIGAMNT                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function UPDMNT21()

	Local cModulo := "MNT"
	Local bPrepar := {|| fMNT21INI() }
	Local nVersao := 01
	
	NGCriaUpd(cModulo,bPrepar,nVersao,Nil)

Return Nil

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fMNT21INI ≥ Autor ≥ Marcos Wagner Junior  ≥ Data ≥ 24/03/2011 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Cria os novos campos do dicionario                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ UPDMNT21                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function fMNT21INI()

aSX2 := {}
aSX3 := {}
aSXB := {}
aSIX := {}
aSX7 := {}
aSX9 := {}
aHelp:= {}
aSx3Alter := {}

aAdd(aSX2,{'STL',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'STT',Nil,Nil,Nil,Nil,Nil,Nil})

//…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª
//∫STL -                                       ∫
//»ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº  
dbSelectArea("SX3")
dbSetOrder(2)
dbSeek('C5_NOTA')
aAdd(aSX3,   {"STL",Nil,"TL_NOTFIS","C",SX3->X3_TAMANHO,SX3->X3_DECIMAL,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
                 "Nota Fiscal","Factura","Invoice",; // //Tit. Port.,Tit.Esp.,Tit.Ing.
                 "Numero da Nota Fiscal","Numero de la Factura","Invoice Number",; // //Desc. Port.,Desc.Esp.,Desc.Ing.
                 "@R 999.999.999",;                           //Picture
                 " " ,;                                         //Valid
                 X3_EMUSO_USADO,;                                       //Usado
                 " " ,;                                                                  //Relacao
                 " ",1,X3_USADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
                 "  ","S"," "," "," ",;                          //Propri,Browse,Visual,Context,Obrigat
                 " ",;                                           //VldUser
                 " "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
                 " "," "," ","018"," "," "})                           //PictVar,When,Ini BRW,GRP SXG,Folder

dbSeek('C5_SERIE')
aAdd(aSX3,   {"STL",Nil,"TL_SERIE","C",SX3->X3_TAMANHO,SX3->X3_DECIMAL,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
                 "Serie","Serie","Series",; // //Tit. Port.,Tit.Esp.,Tit.Ing.
                 "Serie da Nota Fiscal","Serie de la Factura","Invoice Series",;  // //Desc. Port.,Desc.Esp.,Desc.Ing.
                 "@!",;                           //Picture
                 " " ,;                                         //Valid
                 X3_EMUSO_USADO,;                                       //Usado
                 " " ,;                                                                  //Relacao
                 " ",1,X3_USADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
                 "  ","S"," "," "," ",;                          //Propri,Browse,Visual,Context,Obrigat
                 " ",;                                           //VldUser
                 " "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
                 " "," "," "," "," "," "})                           //PictVar,When,Ini BRW,GRP SXG,Folder
                 

//…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª
//∫STT -                                       ∫
//»ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº  
dbSeek('C5_NOTA')
aAdd(aSX3,   {"STT",Nil,"TT_NOTFIS","C",SX3->X3_TAMANHO,SX3->X3_DECIMAL,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
                 "Nota Fiscal","Factura","Invoice",; // //Tit. Port.,Tit.Esp.,Tit.Ing.
                 "Numero da Nota Fiscal","Numero de la Factura","Invoice Number",; // //Desc. Port.,Desc.Esp.,Desc.Ing.
                 "@R 999.999.999",;                           //Picture
                 " " ,;                                         //Valid
                 X3_EMUSO_USADO,;                                       //Usado
                 " " ,;                                                                  //Relacao
                 " ",1,X3_USADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
                 "  ","S"," "," "," ",;                          //Propri,Browse,Visual,Context,Obrigat
                 " ",;                                           //VldUser
                 " "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
                 " "," "," ","018"," "," "})                           //PictVar,When,Ini BRW,GRP SXG,Folder

dbSeek('C5_SERIE')
aAdd(aSX3,   {"STT",Nil,"TT_SERIE","C",SX3->X3_TAMANHO,SX3->X3_DECIMAL,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
                 "Serie","Serie","Series",; // //Tit. Port.,Tit.Esp.,Tit.Ing.
                 "Serie da Nota Fiscal","Serie de la Factura","Invoice Series",;  // //Desc. Port.,Desc.Esp.,Desc.Ing.
                 "@!",;                           //Picture
                 " " ,;                                         //Valid
                 X3_EMUSO_USADO,;                                       //Usado
                 " " ,;                                                                  //Relacao
                 " ",1,X3_USADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
                 "  ","S"," "," "," ",;                          //Propri,Browse,Visual,Context,Obrigat
                 " ",;                                           //VldUser
                 " "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
                 " "," "," "," "," "," "})                           //PictVar,When,Ini BRW,GRP SXG,Folder

//…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª
//∫PREPARANDO HELP∫
//»ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº

aAdd(aHelp,{"TL_NOTFIS",STR0060}) //"Numero da Nota Fiscal"
aAdd(aHelp,{"TL_SERIE" ,STR0062}) //"Serie da Nota Fiscal"
aAdd(aHelp,{"TT_NOTFIS",STR0060}) //"Numero da Nota Fiscal"
aAdd(aHelp,{"TT_SERIE" ,STR0062}) //"Serie da Nota Fiscal"

Return Nil 

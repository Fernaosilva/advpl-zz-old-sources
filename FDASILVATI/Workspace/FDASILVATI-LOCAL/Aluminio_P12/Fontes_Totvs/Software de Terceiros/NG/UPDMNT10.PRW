#include "Protheus.ch" 
#INCLUDE "UPDNGCH.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDMNT10  ³ Autor ³Inacio Luiz Kolling    ³ Data ³12/03/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Rotina que cria campos relacionados ao STL e STT.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT10()

Local cModulo := "MNT"
Local bPrepar := {|| fMNT10INI() }
Local nVersao := 01

	
NGCriaUpd(cModulo,bPrepar,nVersao)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMNT10INI ³ Autor ³Inacio Luiz Kolling    ³ Data ³12/03/2010  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria os novos campos do dicionario                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNT10                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNT10INI()
aHelp := {}
aSX2 := {}
aAdd(aSX2,{"STL"})
aAdd(aSX2,{"STT"})
// Atualizacao do dicionario
DbSelecTarea("SX3")
DbSetOrder(2)
DbSeek("T9_FABRICA")
cUsdNor := SX3->X3_USADO   // Normal
cRsvNor := SX3->X3_RESERV
cPxOSTL := If(!DbSeek("TL_PERMDOE"),NGSX3PROXORD("STL"),SX3->X3_ORDEM)
cPxOSTT := If(!DbSeek("TT_PERMDOE"),NGSX3PROXORD("STT"),SX3->X3_ORDEM)

aSX3 := {}
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºSTL -                                       º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3, {"STL",cPxOSTL,"TL_PERMDOE","N",06,2,;              //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            "Perc. MDO Ex","Perc. MDO Ex","Perc. MDO Ex",;      // "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing.
            "Perc. MDO Executada","Perc. MDO Executada","Perc. MDO Executada",;  //Desc. Port.,Desc.Esp.,Desc.Ing.
            "@E 999.99",;                                          //Picture
            'If (NGFUNCRPO("NGMDOEXECU",.F.),NGMDOEXECU(M->TL_PERMDOE,M->TL_TAREFA),.T.)',;   //Valid
            cUsdNor,;                                         //Usado
            " " ,;                                          //Relacao
            " ",1,cRsvNor," "," ",;                        //F3,Nivel,Reserv,Check,Trigger
            "S","N","A","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
            " ",;                                          //VldUser
            " "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
            " ",'M->TL_TIPOREG = "M"'," "," "," "," " })                          //PictVar,When,Ini BRW,GRP SXG,Folder

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºSTT -                                       º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3, {"STT",cPxOSTT,"TT_PERMDOE","N",06,2,;              //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            "Perc. MDO Ex","Perc. MDO Ex","Perc. MDO Ex",;      // "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing.
            "Perc. MDO Executada","Perc. MDO Executada","Perc. MDO Executada",;  //Desc. Port.,Desc.Esp.,Desc.Ing.
            "@E 999.99",;                                          //Picture  
            'If (NGFUNCRPO("NGMDOEXECU",.F.),NGMDOEXECU(M->TT_PERMDOE,M->TT_TAREFA),.T.)',;   //Valid
             cUsdNor,;                                         //Usado
            " " ,;                                          //Relacao
            " ",1,cRsvNor," "," ",;                        //F3,Nivel,Reserv,Check,Trigger
            "S ","N","A","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
            " ",;                                          //VldUser
            " "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
            " ",'M->TT_TIPOREG = "M"'," "," "," "," " })                          //PictVar,When,Ini BRW,GRP SXG,Folder

aAdd(aHelp,{'TL_PERMDOE',STR0140,Nil,Nil})
aAdd(aHelp,{'TT_PERMDOE',STR0140,Nil,Nil}) 

Return Nil

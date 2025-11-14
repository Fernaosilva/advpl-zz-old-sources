#include "Protheus.ch"
#include "updngch.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMNT03 ³ Autor ³ Inacio Luiz Kolling   ³ Data ³10/08/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Rotina p/alteracoes do dicionario e base do MNT              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT03()
Local cModulo := "MNT"
Local bPrepar := {|| fMNT03INI() }
Local nVersao := 1
NGCriaUpd(cModulo,bPrepar,nVersao,Nil,Nil)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMNT03INI ³ Autor ³ Inacio Luiz Kolling   ³ Data ³ 10/08/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria os novos campos do dicionario                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNT03                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNT03INI()
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aSX2 := {}

aAdd(aSX2,{'ST6',Nil,Nil,Nil,Nil,Nil,Nil})
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

aSX3 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao de campos da tabela ST6³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aSX3,{"ST6",Nil,"T6_VARDIA1","N",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            STR0739+" 1",STR0739+" 1",STR0739+" 1",;       //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Formula Med1"###"Formula Med1"###"Formula Med1"
            STR0740+" 1",STR0740+" 1",STR0740+" 1",;       //Desc. Port.,Desc.Esp.,Desc.Ing. //"Formula da Media 1"###"Formula da Media 1"###"Formula da Media 1"
            "999999",;                   //Picture
            "Positivo()" ,;                 //Valid
            X3_EMUSO_USADO,;                //Usado
            " " ,;                          //Relacao
            " ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
            " ","N"," "," "," ",;           //Propri,Browse,Visual,Context,Obrigat
            " ",;                           //VldUser
            " "," "," ",;                   //Box Port.,Box Esp.,Box Ing. //"1=Tipo/Unidade;2=Unidade/Tipo"###"1=Tipo/Unidade;2=Unidade/Tipo"###"1=Tipo/Unidade;2=Unidade/Tipo"
            " "," "," "," "," " })          //PictVar,When,Ini BRW,GRP SXG,Folder

aAdd(aSX3,{"ST6",Nil,"T6_VARDIA2","N",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            STR0739+" 2",STR0739+" 2",STR0739+" 1",;       //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Formula Med1"###"Formula Med1"###"Formula Med1"
            STR0740+" 2",STR0740+" 2",STR0740+" 1",;       //Desc. Port.,Desc.Esp.,Desc.Ing. //"Formula da Media 1"###"Formula da Media 1"###"Formula da Media 1"
            "999999",;                   //Picture
            "Positivo()" ,;                 //Valid
            X3_EMUSO_USADO,;                //Usado
            " " ,;                          //Relacao
            " ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
            " ","N"," "," "," ",;           //Propri,Browse,Visual,Context,Obrigat
            " ",;                           //VldUser
            " "," "," ",;                   //Box Port.,Box Esp.,Box Ing. //"1=Tipo/Unidade;2=Unidade/Tipo"###"1=Tipo/Unidade;2=Unidade/Tipo"###"1=Tipo/Unidade;2=Unidade/Tipo"
            " "," "," "," "," " })          //PictVar,When,Ini BRW,GRP SXG,Folder

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO HELPSº
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aHelp := {}

aAdd(aHelp,{"T6_VARDIA1",STR0741+" 1"})
aAdd(aHelp,{"T6_VARDIA2",STR0741+" 2"})
Return Nil

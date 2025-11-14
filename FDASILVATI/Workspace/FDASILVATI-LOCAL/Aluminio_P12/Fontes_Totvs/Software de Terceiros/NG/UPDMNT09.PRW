#include "Protheus.ch"
#include "updngch.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMNT09 ³ Autor ³ Inacio Luiz Kolling   ³ Data ³30/09/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Rotina p/alteracoes do dicionario e base do MNT              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT09()
Local cModulo := "MNT"
Local bPrepar := {|| fMNT09INI() }
Local bFinish := {|| fMNT09FIM() }
Local nVersao := 1
NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,Nil)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMNT09INI ³ Autor ³ Inacio Luiz Kolling   ³ Data ³ 30/09/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria os novos campos do dicionario                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNT09                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNT09INI()
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aSX2 := {}  

aAdd(aSX2,{'ST4',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'STJ',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TPC',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TPF',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TTE',Nil,Nil,Nil,Nil,Nil,Nil})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

aSX3 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao de campo da tabela ST4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aSX3,{"ST4",Nil,"T4_MSBLQL","C",1,0,;                                       //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            STR0734,STR0734,STR0734,;                                    //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Formula Med1"###"Formula Med1"###"Formula Med1"
            STR0735,STR0735,STR0735,;  //Desc. Port.,Desc.Esp.,Desc.Ing. //"Formula da Media 1"###"Formula da Media 1"###"Formula da Media 1"
            "  ",;                                                                                       //Picture
            'PERTENCE("12")  .AND. MNTA040BLQ()',;                              //Valid
            X3_EMUSO_USADO,;                                                            //Usado
            'If(inclui,"2",M->T4_MSBLQL)' ,;                                               //Relacao
            " ",1,X3_USADO_RESERV," "," ",;                                          //F3,Nivel,Reserv,Check,Trigger
            " ","N"," "," "," ",;                                                                    //Propri,Browse,Visual,Context,Obrigat
            " ",;                                                                                       //VldUser
            "1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No",;                           //Box Port.,Box Esp.,Box Ing. //"1=Tipo/Unidade;2=Unidade/Tipo"###"1=Tipo/Unidade;2=Unidade/Tipo"###"1=Tipo/Unidade;2=Unidade/Tipo"
            " "," "," "," "," " })                                                                   //PictVar,When,Ini BRW,GRP SXG,Folder
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO HELPSº
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aHelp := {}

aAdd(aHelp,{"T4_MSBLQL",STR0736})

aSIX := {}
nIndS4 := NGRETORDEM("STJ","TJ_FILIAL+TJ_SERVICO+TJ_SITUACA+TJ_TERMINO")
If Empty(nIndS4)
   nIndS4 :=  NGSIXPROXORD("STJ")
Else
   nIndS4 := NGCONVINDICE(nIndS4,"N")
EndIf
Aadd(aSIX,{"STJ",nIndS4,"TJ_FILIAL+TJ_SERVICO+TJ_SITUACA+TJ_TERMINO",;
           STR0737,STR0737,STR0737,;
           "S","  ","  "})

nIndPC := NGRETORDEM("TPC","TPC_FILIAL+TPC_SERVIC")
If Empty(nIndPC)
   nIndPC :=  NGSIXPROXORD("TPC")
Else
   nIndPC := NGCONVINDICE(nIndPC,"N")
EndIf
Aadd(aSIX,{"TPC",nIndPC,"TPC_FILIAL+TPC_SERVIC",;
           STR0738,STR0738,STR0738,"S","  ","  "})

nIndPF := NGRETORDEM("TPF","TPF_FILIAL+TPF_SERVIC")
If Empty(nIndPF)
   nIndPF :=  NGSIXPROXORD("TPF")
Else
   nIndPF := NGCONVINDICE(nIndPF,"N")
EndIf
Aadd(aSIX,{"TPF",nIndPF,"TPF_FILIAL+TPF_SERVIC",;
           STR0738,STR0738,STR0738,"S","  ","  "})

nIndTE := NGRETORDEM("TTE","TTE_FILIAL+TTE_SERVIC")
If Empty(nIndTE)
   nIndTE :=  NGSIXPROXORD("TTE")
Else
   nIndTE := NGCONVINDICE(nIndTE,"N")
EndIf
Aadd(aSIX,{"TTE",nIndTE,"TTE_FILIAL+TTE_SERVIC",;
           STR0738,STR0738,STR0738,"S","  ","  "})
Return Nil
                      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMNT09FIM ³ Autor ³ In cio Luiz Kolling   ³ Data ³ 30/09/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alimenta campos da base                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNT09                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNT09FIM()
NGSETIFARQUI("ST4")
While !Eof()
   If Empty(ST4->T4_MSBLQL)
      RecLock("ST4",.f.)
      ST4->T4_MSBLQL := "2"
      ST4->(MSUNLOCK())
   EndIf
   Dbskip()
End
Return

#INCLUDE "HSPAHA93.ch"
#include "protheus.CH"
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥HSPAHA93  ∫ Autor ≥ Marcelo Jose       ∫ Data ≥  09/02/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ CADASTRO DE ENDERECOS DO SAME-SPP                          ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Administracao Hospitalar                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±± 
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ BOPS ≥  Motivo da Alteracao                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Marcelo jose≥09/02/06≥xxxxxx≥ Foram refeitas as rotinas, substituido o ≥±±
±±≥            ≥        ≥      ≥ axCadastro por mBrowse, e suas respecti- ≥±±
±±≥            ≥        ≥      ≥ vas validacoes de inclusao e exclusao.   ≥±±
±±≥            ≥        ≥      ≥ inclusao da rotina HS_GeMult,  HS_VALPAS ≥±±
±±≥            ≥        ≥      ≥                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

Function HSPAHA93()
 Private cCadastro := STR0001   //"Cadastro de Enderecos"
 Private cPerg     := "HSPA93" 
 Private cDelFunc  := "HS_VEA93()" /* tudo OK (validacao) para exclusao*/
 Private aRotina   := { {"Pesquisar"     ,"AxPesqui"   ,0,1} ,;
                        {"Visualizar"    ,"AxVisual"   ,0,2} ,;
                        {"Incluir"       ,"HS_A93"     ,0,3} ,;
                        {"Alterar"       ,"AxAltera"   ,0,4} ,;
                        {"Gerar Pastas"  ,"HS_GeraE()" ,0,4} ,;                      
                        {"Excluir"       ,"axDeleta"   ,0,5} }
 dbSelectArea("GSD")
 dbSetOrder(1)
 mBrowse( 6,1,22,75,"GSD")
Return(Nil)        
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±     HS_A93 VALIDA INCLUSAO                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function HS_A93(cAlias, nReg, nOpc)
 Local nOpcA := 0
 If nOpc == 3
  nOpcA := axInclui("GSD",, 3,,,, "HS_VIA93()") 
 EndIf                            
Return(nOpcA)
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±     HS_VIA93 VALIDA INCLUSAO                                            ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function HS_VIA93()
 Local lvai := .T. 
 If Inclui
  If DBSeek(xFilial("GSD") + M->GSD_CODEND )
   HS_MsgInf(STR0002, STR0004, STR0005)   //"Endereco ja Existente. Tente outro."###"Atencao"###"Inclus„o n„o Permitida"
   lvai := .F.
  EndIf
 EndIf 
Return( lvai )
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±     HS_VEA93 VALIDA EXCLUSAO                                            ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function HS_VEA93()
 Local lvai := .T.,  _sAlias := Alias()
 dbSelectArea("GSB")
 dbSetOrder(2)
 If DBSeek( xFilial("GSB") + GSD->GSD_CODEND )
  HS_MsgInf(STR0003, STR0004, STR0006)  //"Endereco com relacionamento. Nao pode excluir."###"Atencao"###"Exclus„o n„o Permitida"
  lvai := .F.         
 EndIf       
 dbSelectArea(_sAlias)
 dbSetOrder(1)
 If lvai
  RecLock("GSD", .F.,.T.)
  DBDelete()
  MsUnLock()
 EndIf
Return( lvai )
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±     HS_GEMULT - GERA ENDERECOS AUTOMATICOS PARA MULTIPRONTUARIOS        ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function HS_GeraE()
 Local cMaiorReg := 0 , nCtaFor := 0

 GeraSX1( cPerg )
 If !Pergunte(cPerg,.T.)
 	return( Nil )
 EndIf         

 If MsgYesNo(STR0007 + ALLTRIM(STR(MV_PAR01,6,0)) + STR0008)
  
  dbSelectArea("SX3")
  dbSetOrder(2)
  DBSeek("GSD_CODEND")  
  dbSelectArea("GSD")  
  cMaiorReg := ALLTRIM(STR(VAL(ProxReg(1,Len(GSD->GSD_CODEND),2)),12,0))

  dbSelectArea("GSD")  
  dbSetOrder(1)
  
  M->GSD_LOTE := CriaVar("GSD_LOTE")
  M->GSD_LOTE := HS_VSxeNum("GSD", "M->GSD_LOTE", 1)
 
  For nCtafor := 1 to MV_PAR01 
   If !DBSeek( xFilial("GSD") + cMaiorReg )   
    RecLock("GSD", .T.)
     GSD->GSD_FILIAL := xFILIAL("GSD")
     GSD->GSD_CODEND := cMaiorReg
     GSD->GSD_DESEND := "Pasta " + cMaiorReg
     GSD->GSD_TIPEND := IIf(MV_PAR02 <> 4 ,STR(MV_PAR02,1,0),"")
     GSD->GSD_EATIVO := "0"
     GSD->GSD_ENDTIP := "1" /* PASTA */
     GSD->GSD_STATUS := "0"
     GSD->GSD_ARQEXT := "0"
     GSD->GSD_LOTE   := M->GSD_LOTE
     GSD->GSD_LOGARQ := HS_LOGARQ()
    MsUnLock()
   EndIf
   cMaiorReg := Soma1(cMaiorReg, Len(GSD->GSD_CODEND))
  Next
 EndIf

Return ( Nil ) 
                                                                             
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± FUNCAO GERASX1() PADRAO    AUTOR: MARCELO JOSE        DATA: 19/01/2006  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GeraSX1(cPerg) 
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}
Local aPergs   := {}
Local _sAlias := Alias()

DbSelectArea("SX1")
If MsSeek(cPerg) // Se encontrar a pergunta retorna, pois ja foi criada.
	DbSelectArea(_sAlias)
	Return
Endif

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Qtde de Enderecos Pasta a Gerar   ")
AADD(aHelpSpa,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aPergs,{"Quantidade","Quantidade","Quantidade","mv_ch1","N",06,0,1,"G","","mv_par01","","","","","","",;
"","","","","","","","","","","","","","","","","","","","N","","",;
 aHelpPor,aHelpEng,aHelpSpa})   
 
 aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Selecione o tipo de endereco...ou ")
AADD(aHelpPor,"EM ABERTO para deixar sem um tipo ")
AADD(aHelpPor,"especifico a ser criado.          ")
AADD(aHelpSpa,"                                  ") 
AADD(aHelpSpa,"                                  ")
AADD(aHelpSpa,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aHelpEng,"                                  ")
AADD(aPergs,{"Tipo","Tipo","Tipo","mv_ch2","N",01,0,1,"C","","mv_par02","Ambulatorio","","","","","Pronto Atendimento",;
"","","","","Hospitalar","","","","","em aberto","","","","","","","","","","N","","",;
 aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1(cPerg, aPergs)
DbSelectArea(_sAlias)
Return (nil)

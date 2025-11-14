#INCLUDE "HSPAHA05.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA05  º Autor ³ Luiz Pereira S. Jr.º Data ³  22/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Empresa                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ Eduardo Alves - 18/04/2006 -  Validacao de exclusao para   º±±
±±º          ³ GBH.                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function HSPAHA05()

 Private aRotina := {	{OemtoAnsi(STR0001)	 , "axPesqui" , 0, 1}, ; //"Pesquisar"
                      	{OemtoAnsi(STR0002) , "HS_A05"			, 0, 2}, ; //"Visualizar"
                      	{OemtoAnsi(STR0003) , "HS_A05"		 , 0, 3}, ; //"Incluir"
                      	{OemtoAnsi(STR0004) , "HS_A05"		 , 0, 4}, ; //"Alterar"
                      	{OemtoAnsi(STR0005) , "HS_A05"		 , 0, 5} } //"Excluir"



 DbSelectArea("GAE")
 DbSetOrder(1)
 
 
 mBrowse(06, 01, 22, 75, "GAE")
 
Return 

Function HS_A05(cAlias, nReg, nOpc)
 Local nOpcA := 0
 
 Private lGFQ := HS_LocTab("GFQ", .F.)
                                  
 Private nOpcE := aRotina[nOpc, 4]
 Private nGDOpc := IIf(StrZero(nOpcE,2) $ "03/04" , GD_INSERT + GD_UPDATE + GD_DELETE, 0  )
 Private aTela 					:= {}
 Private aGets      := {}
 Private aHeader 			:= {}
 Private aCols      := {}
 Private nUsado     := 0
 Private oGAE, oGetGFQ
 Private lGDVazio := .F.
 Private nCodPla  :=0

 RegToMemory("GAE",(nOpcE == 3)) //Gera variavies de memoria para o GAE
 
 If lGFQ
 	HS_BDados("GFQ", @aHeader, @aCols,, 1,, IIf(!Empty(M->GAE_CODEMP), "GFQ->GFQ_CODEMP == '" + M->GAE_CODEMP + "'", Nil))
 	nCodPla := aScan(aHeader, {| aVet | aVet[2] == "GFQ_CODPLA"})
 EndIf

 nOpcA := 0

 aSize := MsAdvSize(.T.)
 aObjects := {}
 AAdd( aObjects, { 100, 030, .T., .T. } )
 AAdd( aObjects, { 100, 070, .T., .T. } )
  
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )

 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) From aSize[7],0 TO aSize[6], aSize[5]	PIXEL of oMainWnd  //"Cadastro de Empresa"

  oGAE:= MsMGet():New(cAlias, nReg, nOpcE,,,,, {aPObjs[1, 1], aPObjs[1, 2], aPObjs[1, 3], aPObjs[1, 4]},,,,,, oDlg)
  oGAE:oBox:align:= CONTROL_ALIGN_ALLCLIENT
  
  If lGFQ
  	oGetGFQ := MsNewGetDados():New(aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], nGDOpc,"HS_DuplAC(oGetGFQ:oBrowse:nAt, oGetGFQ:aCols, {nCodPla})",,,,,,,,, oDlg, aHeader, aCols)
  	oGetGFQ:oBrowse:align:= CONTROL_ALIGN_BOTTOM
  EndIf

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {|| nOpcA := 1, IIF(Obrigatorio(aGets, aTela) .And. IIf(nOpcE == 5, Fs_Exc05(), .T.), oDlg:End(), nOpcA == 0)}, ;
                                                   			{|| nOpcA := 0, oDlg:End()})
 If nOpcA == 0
  While __lSx8
   RollBackSxe()
  End
 ElseIf nOpcA == 1 .And. nOpcE <> 2
	 Begin Transaction
	  FS_GrvA05(nReg)
	 End Transaction
 EndIf

Return()

Function FS_GrvA05(nReg)
 Local aArea := GetArea()
 Local nFor
 Local lAchou :=.F.
 
 DbSelectArea("GAE")  
 
 If nOpcE <> 3
  DbGoTo(nReg)
 Endif
  
 If nOpcE == 3 .Or. nOpcE == 4 //Inclusao e Alterar
 
	 RecLock("GAE", (nOpcE == 3))
	  HS_GrvCpo("GAE")
	  GAE->GAE_FILIAL := xFilial("GAE")
	  GAE->GAE_LOGARQ := HS_LogArq()
	 MsUnlock() 
	 
	 //Gravar GetDados
	 
	 If lGFQ
	 	
	 	DbSelectArea("GFQ")
	 	DbSetOrder(1)//GFQ_FILIAL+GFQ_CODEMP+GFQ_CODPLA
	 
	 	For nFor :=1 To Len(oGetGFQ:aCols) 	  
	  	lAchou := DbSeek(xFilial("GFQ") + M->GAE_CODEMP + oGetGFQ:aCols[nFor, nCodPla])
	  	If oGetGFQ:aCols[nFor, Len(oGetGFQ:aHeader)+1 ]== .T.  // Se a linha esta deletada na get e achou o kra no banco
	   	If lAchou .And. nOpcE <> 3
	    	RecLock("GFQ", .F., .F. )
      	DbDelete()
     	MsUnlock()
     	WriteSx2("GFQ")
    	EndIf
   	Else
    	RecLock("GFQ", !lAchou )
     	HS_GRVCPO("GFQ", oGetGFQ:aCols, oGetGFQ:aHeader, nFor)
     	GFQ->GFQ_FILIAL := xFilial("GFQ")
     	GFQ->GFQ_CODEMP := M->GAE_CODEMP
     	GFQ->GFQ_LOGARQ := HS_LogArq()
    	MsUnlock()
	  	EndIf
	 	Next
	 
	 EndIf
		
 ElseIf nOpcE == 5 //Exclusao
 	If lGFQ
  
  	DbSelectArea("GFQ")
  	DbSetOrder(1)//GFQ_FILIAL+GFQ_CODEMP+GFQ_CODPLA
  	DbSeek(xFilial("GFQ") + M->GAE_CODEMP )
  	While !Eof() .And. GFQ->GFQ_FILIAL = xFilial("GFQ") .And. GFQ->GFQ_CODEMP = M->GAE_CODEMP
   	RecLock("GFQ", .F., .F. )
    	DbDelete()
   	MsUnlock()
   	WriteSx2("GFQ")
   	DbSkip()
  	End
  
  EndIf
	 
	 RecLock("GAE", .F., .F. )
   DbDelete()
  MsUnlock()
  WriteSx2("GAE")
 Endif

 RestArea(aArea)

Return()

// Funcao de Exclusao
Function Fs_Exc05()
 Local lRet := .T.                                                                        
 
 // Verifica relacionamento na GCY (Atendimento).
	If HS_CountTB("GCY", "GCY_CODEMP  = '" + GAE->GAE_CODEMP + "'")  > 0
	 HS_MsgInf(STR0007,STR0008,STR0006)  //"Existe(m) atendimento(s) cadastrado(s) para esta empresa. Exclusão não permitida"###"Atenção"###"Cadastro de Empresa"
  lRet := .F.
	EndIf
 
 // Verifica relacionamento na GBH (Paciente).
 If lRet .And. GBH->(FieldPos("GBH_CODEMP")) > 0
		If HS_CountTB("GBH", "GBH_CODEMP  = '" + GAE->GAE_CODEMP + "'")  > 0
	 	HS_MsgInf(STR0009,STR0008,STR0006)  //"Existe(m) paciente(s) cadastrado(s) para esta empresa. Exclusão não permitida"###"Atenção"###"Cadastro de Empresa"
  	lRet := .F.
		EndIf
 EndIf
 
Return(lRet)

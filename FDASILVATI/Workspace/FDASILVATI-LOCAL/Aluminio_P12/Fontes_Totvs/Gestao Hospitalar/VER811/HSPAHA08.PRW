#INCLUDE "HSPAHA08.ch"
#INCLUDE "Protheus.ch"
#include "colors.CH"
#include "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHA08  บ Autor ณ Eduardo AlveS      บ Data ณ  13/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Especialidade                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HSPAHA08
 Private cCadastro := STR0001 //"Cadastro de Especialidade"
 Private aRotina := { 	{STR0002,				"AxPesqui",0,1} ,; //"Pesquisar"
             										{STR0003,				"HS_A08"		,0,2} ,; //"Visualizar"
             										{STR0004,				"HS_A08"		,0,3} ,; //"Incluir"
             										{STR0005,				"HS_A08"		,0,4} ,; //"Alterar"
             										{STR0006,				"HS_A08"		,0,5} } //"Excluir"
 Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
 Private cTab := "EM"
 Private cIndex 
 Private cKey
 Private cCondicao

 Private lGFR := HS_LocTab("GFR", .F.)
 Private cAlias := IIf(lGFR, "GFR", "SX5")

 DbSelectArea(cAlias)
 dbSetOrder(1)

 If lGFR
	 mBrowse( 6, 1, 22, 75, cAlias)
 Else
	 mBrowse( 6, 1, 22, 75, cAlias,,,,,,,,,,,,,, "X5_TABELA = 'EM'")  
 EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_A08    บAutor  ณEduardo AlveS       บ Data ณ  13/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescrio ณ Funcao de Tratamento do Cadastro de Especialidade          ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_A08(cAlias, nReg, nOpc)
 Local nOpcE
 Local oEnchoi

 Private aTela 		:= {}, aGets := {}

 If lGFR
	
	 // Funcao utilizada para alocar o conteudo da tabela memoria
	 RegToMemory("GFR", (nOpc == 3))
	
	 aSize 			:= MsAdvSize(.T.)
	 aObjects := {}
	
	 AAdd( aObjects, { 100, 100, .T., .T. } )
	 AAdd( aObjects, { 100, 100, .T., .T. } )
	
	 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
	 aPObjs := MsObjSize( aInfo, aObjects, .T. )
	
	 DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From aSize[7],0 TO aSize[6], aSize[5]	PIXEL of oMainWnd
	 
	 oEnchoi := MsMGet():New("GFR",nReg,nOpc, , , , ,{aPObjs[1, 1], aPObjs[1, 2], aPObjs[1, 3], aPObjs[1, 4]}, , , , , ,oDlg)
	 oEnchoi :oBox:align:= CONTROL_ALIGN_ALLCLIENT
	 
	 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {|| nOpcE := 1, IIF(Obrigatorio(aGets, aTela), oDlg:End(), nOpcE := 0)},;
	 {|| nOpcE := 0, oDlg:End()})
	 
	 If (nOpcE == 1) .And. (nOpc <> 2) // Em caso de Inclusao, Alteracao ou Exclusao e o botao OK pressionado.
	 	Begin Transaction
	 	FS_GrvA08()
	 	End Transaction
	 EndIf

 Else
  cSayCpo1 := STR0011 //"Especialidade"
  cSayCpo2 := STR0012 //"Descri็ใo"	

  HS_TelSx5('FS_VldExc(M->X5_CHAVE)',,nOpc)
		
 EndIf

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvA08 บAutor  ณEduardo Alves       บ Data ณ  13/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescrio ณFuncao de Gravacao ou Exclusao de Especialidade												 ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GrvA08()

 // Grava dados da Enchoice

 If Inclui .Or. Altera

 	RecLock("GFR", Inclui)
  	HS_GrvCpo("GFR")
  	GFR->GFR_FILIAL := xFilial("GFR")
  	GFR->GFR_LOGARQ := HS_LogArq()
 	MsUnLock() 
 
 // Exclui dados da Enchoice
 Else 
		
	 If FS_VldExc(M->GFR_CDESPE)
  	RecLock("GFR", .F., .T.)
  	DbDelete()
  	MsUnLock() 
	 EndIf 
		  
 Endif
 
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldExc บAutor  ณEduardo Alves       บ Data ณ  20/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescrio ณFuncao de Valida็ใo da Exclusao de Especialidade											 ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function FS_VldExc(cCodEsp)

Local lRet      := .T.

// Validacoes para Exclusao da Especialidade

// Profissional: Verifica nos 3 campos de especialidades existentes;

DbSelectArea("GBJ")
DbSetOrder(2) //GBJ/2  espec1
If DbSeek(xFilial("GBJ") + cCodEsp)
	HS_MsgInf( STR0007, STR0008, STR0009) //"Existe(m) Profissional(is) cadastrado(s) com esta Especialidade."###"Aten็ใo"###"Exclusใo nใo Permitida"
	lRet := .F.
End

If lRet
	DbSetOrder(3) //GBJ/3  espec2
	If DbSeek(xFilial("GBJ") + cCodEsp)
		HS_MsgInf( STR0007, STR0008, STR0009) //"Existe(m) Profissional(is) cadastrado(s) com esta Especialidade."###"Aten็ใo"###"Exclusใo nใo Permitida"
		lRet := .F.
	EndIf
EndIf

If lRet
	DbSetOrder(4) //GBJ/4  espec3
	If DbSeek(xFilial("GBJ") + cCodEsp)
		HS_MsgInf( STR0007, STR0008, STR0009) //"Existe(m) Profissional(is) cadastrado(s) com esta Especialidade."###"Aten็ใo"###"Exclusใo nใo Permitida"
		lRet := .F.
	EndIf
EndIf

//GFP - Relacionamento Especialidade x Profissional
If lRet .And. HS_LocTab("GFP", .F.)
	If HS_CountTB("GFP", "GFP_CODESP  = '" + cCodEsp + "'")  > 0
		HS_MsgInf(STR0010, STR0008, STR0009) //"Existe(m) Relacionamento(s) cadastrado(s) entre Especialidade x Profissional."###"Aten็ใo"###"Exclusใo nใo Permitida"
		lRet := .F.
	EndIf
EndIf

// GA7 - Cadastro de Procedimento
If lRet
	DbSelectArea("GA7")
	DbSetOrder(7) //GA7/7
	If DbSeek(xFilial("GA7") + cCodEsp)
		HS_MsgInf( STR0007, STR0008, STR0009) //"Existe(m) Profissional(is) cadastrado(s) com esta Especialidade."###"Aten็ใo"###"Exclusใo nใo Permitida"
		lRet := .F.
	EndIf
EndIf

Return(lRet)


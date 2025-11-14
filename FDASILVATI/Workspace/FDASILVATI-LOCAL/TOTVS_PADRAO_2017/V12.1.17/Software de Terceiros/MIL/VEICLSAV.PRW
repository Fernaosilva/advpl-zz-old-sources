////////////////
// Versao 001 //
////////////////

#include "protheus.ch"
//#include "VEICLSAV.CH"

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Andre Luis Almeida
    @since  10/10/2017
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "007279_1"


Function VEICLSAV()
Return

/*/{Protheus.doc} DMS_Veiculo
	@author       Andre Luis Almeida
	@since        19/06/2017
	@description  Acessa o banco para processar veiculos(VV1)
/*/
Class DMS_Veiculo

	Method New() CONSTRUCTOR
	Method GetB1_COD()
	Method CriaVeiculo()
	Method CriaPeca()
EndClass


/*/{Protheus.doc} New
	Construtor simples DMS_Veiculo

	@author Andre Luis Almeida
	@since 19/06/2017
/*/
Method New() Class DMS_Veiculo
Return SELF
                      
/*/{Protheus.doc} GetB1_COD
	Retorna o B1_COD do Veiculo

	@author Andre Luis Almeida
	@since 19/06/2017
/*/
Method GetB1_COD(cChaInt) Class DMS_Veiculo
Return Left(GetMv("MV_GRUVEI")+Space(10),TamSX3("B1_GRUPO")[1])+"_"+cChaInt

/*/{Protheus.doc} CriaVeiculo
	Cria o Veiculo VV1

	@author Andre Luis Almeida
	@since 19/06/2017
/*/
Method CriaVeiculo(cCodVV1,nOpcVV1,aData,cPE) Class DMS_Veiculo
	Local ni        := 0
	Private aIncVV1 := {}
	Default cCodVV1 := ""
	Default nOpcVV1 := 3
	Default aData   := {}
	Default cPE     := ""
	If nOpcVV1 == 3 // Incluir
		If Empty(cCodVV1)
			AADD(aIncVV1, { "VV1_FILIAL" , xFilial("VV1")                , Nil })
			AADD(aIncVV1, { "VV1_CHAINT" , GetSXENum("VV1","VV1_CHAINT") , Nil })
			ConfirmSX8()
		EndIf
	Else // nOpcVV1 <> 3 // Alterar
		If Empty(cCodVV1)
			Return .f.
		EndIf
		DbSelectArea("VV1")
		DbSetOrder(1)
		If !DbSeek(xFilial("VV1")+cCodVV1)
			Return .f.
		EndIf
	EndIf
	aEVAL(aData, { |x| AADD(aIncVV1, { x[1] , x[2] , Nil }) }) // Adicionar CAMPOS/CONTEUDOS no Vetor de Integracao
	If !Empty(cPE)
		If ExistBlock(cPE)
			aIncVV1 := ExecBlock(cPE,.f.,.f.,{aIncVV1}) // Executa PE para manipular o Vetor de Integracao
		EndIf
	EndIf
	DbSelectArea("VV1")
	RecLock("VV1",(nOpcVV1==3)) // .t. (Incluir) ou .f. (Alterar)
	For ni := 1 to len(aIncVV1)
		If VV1->(FieldPos(aIncVV1[ni,1])) > 0 // Existe o campo
			&("VV1->"+aIncVV1[ni,1]) := aIncVV1[ni,2] // Atribui valor para o campo
		EndIf
	Next
	MsUnLock()
Return .t.

	
Return lRet

/*/{Protheus.doc} CriaPeca
	Cria Peca (SB1) com o Veiculo

	@author Andre Luis Almeida
	@since 19/06/2017
/*/
Method CriaPeca(cCodVV1,nOpcSB1,aData,cPE) Class DMS_Veiculo
	Local oParams
	Local oPeca     := DMS_Peca():New()
	Local cCodSB1   := ""
	Private aIncSB1 := {}
	Default cCodVV1 := ""
	Default nOpcSB1 := 3
	Default aData   := {}
	Default cPE     := ""
	//
	If Empty(cCodVV1)
		Return .f.
	EndIf
	//
	VV1->(DbSetOrder(1))
	If !VV1->(DbSeek(xFilial("VV1")+cCodVV1)) // VV1->VV1_CHAINT
		Return .f.
	EndIf
	//
	DbSelectArea("VV1")
	RegToMemory("VV1",.f.) // Cria variaveis de Memoria que podem ser utilizadas nos PEs de criacao do SB1
	//
	cCodSB1 := Self:GetB1_COD(cCodVV1) // Retorna B1_COD do Veiculo
	//
	If nOpcSB1 == 3 // Inclusao
		//
		oParams := DMS_DataContainer():New(aData)
		//
		aAdd(aIncSB1,{"B1_FILIAL"  , oParams:GetValue("B1_FILIAL" ,xFilial("SB1"))})
		aAdd(aIncSB1,{"B1_COD"     , oParams:GetValue("B1_COD"    ,cCodSB1)})
		aAdd(aIncSB1,{"B1_CODITE"  , oParams:GetValue("B1_CODITE" ,VV1->VV1_CHAINT)})
		aAdd(aIncSB1,{"B1_DESC"    , oParams:GetValue("B1_DESC"   ,VV1->VV1_CHASSI)})
		aAdd(aIncSB1,{"B1_LOCPAD"  , oParams:GetValue("B1_LOCPAD" ,VV1->VV1_LOCPAD)})
		aAdd(aIncSB1,{"B1_PRV1"    , oParams:GetValue("B1_PRV1"   ,VV1->VV1_SUGVDA)})
		aAdd(aIncSB1,{"B1_PESO"    , oParams:GetValue("B1_PESO"   ,VV1->VV1_PESLIQ)})
		aAdd(aIncSB1,{"B1_PESBRU"  , oParams:GetValue("B1_PESBRU" ,VV1->VV1_PESBRU)})
		aAdd(aIncSB1,{"B1_CODBAR"  , oParams:GetValue("B1_CODBAR" ,VV1->VV1_CHAINT)})
		aAdd(aIncSB1,{"B1_ORIGEM"  , oParams:GetValue("B1_ORIGEM" ,VV1->VV1_PROVEI)})
		aAdd(aIncSB1,{"B1_POSIPI"  , oParams:GetValue("B1_POSIPI" ,VV1->VV1_POSIPI)})
		aAdd(aIncSB1,{"B1_GRTRIB"  , oParams:GetValue("B1_GRTRIB" ,VV1->VV1_GRTRIB)})
		aAdd(aIncSB1,{"B1_TIPO"    , oParams:GetValue("B1_TIPO"   ,GetMv("MV_TIPVEI"))})
		aAdd(aIncSB1,{"B1_GRUPO"   , oParams:GetValue("B1_GRUPO"  ,GetMv("MV_GRUVEI"))})
		aAdd(aIncSB1,{"B1_UM"      , oParams:GetValue("B1_UM"     ,"UN")})
		aAdd(aIncSB1,{"B1_PICM"    , oParams:GetValue("B1_PICM"   ,0)})
		aAdd(aIncSB1,{"B1_IPI"     , oParams:GetValue("B1_IPI"    ,0)})
		aAdd(aIncSB1,{"B1_TE"      , oParams:GetValue("B1_TE"     ,"")})
		aAdd(aIncSB1,{"B1_CONTA"   , oParams:GetValue("B1_CONTA"  ,"")})
		aAdd(aIncSB1,{"B1_CC"      , oParams:GetValue("B1_CC"     ,"")})
		aAdd(aIncSB1,{"B1_FABRIC"  , oParams:GetValue("B1_FABRIC" ,"")})
		aAdd(aIncSB1,{"B1_TIPOCQ"  , oParams:GetValue("B1_TIPOCQ" ,"M")})
		aAdd(aIncSB1,{"B1_CONTRAT" , oParams:GetValue("B1_CONTRAT","N")})
		aAdd(aIncSB1,{"B1_LOCALIZ" , oParams:GetValue("B1_LOCALIZ","N")})
		aAdd(aIncSB1,{"B1_IRRF"    , oParams:GetValue("B1_IRRF"   ,"N")})
		aAdd(aIncSB1,{"B1_CONTSOC" , oParams:GetValue("B1_CONTSOC","N")})
		aAdd(aIncSB1,{"B1_MRP"     , oParams:GetValue("B1_MRP"    ,"N")})
		If GetNewPar("MV_MARGSOL",0) > 0
			aAdd(aIncSB1,{"B1_PICMENT" , oParams:GetValue("B1_PICMENT",GetNewPar("MV_MARGSOL",0))})
		EndIf
		If SB1->(FieldPos("B1_CHASSI")) > 0
			aAdd(aIncSB1,{"B1_CHASSI"  , oParams:GetValue("B1_CHASSI" ,Left(VV1->VV1_CHASSI,TamSX3("B1_CHASSI")[1]))})
		EndIf
		If SB1->(FieldPos("B1_CEST")) > 0 .and. VV1->(FieldPos("VV1_CEST")) > 0
			aAdd(aIncSB1,{"B1_CEST"    , oParams:GetValue("B1_CEST"   ,VV1->VV1_CEST)})
		EndIf
		If VV1->(FieldPos("VV1_CONTA")) > 0
			aAdd(aIncSB1,{"B1_CONTA"   , oParams:GetValue("B1_CONTA"  ,VV1->VV1_CONTA)})
			aAdd(aIncSB1,{"B1_CC"      , oParams:GetValue("B1_CC"     ,VV1->VV1_CC)})
			aAdd(aIncSB1,{"B1_ITEMCC"  , oParams:GetValue("B1_ITEMCC" ,VV1->VV1_ITEMCC)})
			aAdd(aIncSB1,{"B1_CLVL"    , oParams:GetValue("B1_CLVL"   ,VV1->VV1_CLVL)})
		Else
			aAdd(aIncSB1,{"B1_CONTA"   , oParams:GetValue("B1_CONTA"  ,"")})
			aAdd(aIncSB1,{"B1_CC"      , oParams:GetValue("B1_CC"     ,"")})
			aAdd(aIncSB1,{"B1_ITEMCC"  , oParams:GetValue("B1_ITEMCC" ,"")})
			aAdd(aIncSB1,{"B1_CLVL"    , oParams:GetValue("B1_CLVL"   ,"")})
		EndIf
		//
	Else // Alteracao
		//
		aIncSB1 := aClone(aData) // Adicionar CAMPOS/CONTEUDOS no Vetor de Integracao
		//
	EndIf
Return oPeca:CriaPeca(cCodSB1,nOpcSB1,aIncSB1,cPE)
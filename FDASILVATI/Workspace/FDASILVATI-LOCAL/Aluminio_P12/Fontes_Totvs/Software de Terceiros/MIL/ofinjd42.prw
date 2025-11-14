// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 4      º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#include "protheus.ch"
#include "OFINJD42.CH"
#INCLUDE "XMLXFUN.CH"

Static FMXAjustaSX1 := FindFunction("FMX_AJSX1")
Static cGetVersao := GetVersao(.f.,.f.)

#DEFINE COL_GRUPO             01
#DEFINE COL_DESCRICAO_GRUPO   02
#DEFINE COL_MODELO            03
#DEFINE COL_CODIGO            04
#DEFINE COL_TEMPO             05
#DEFINE COL_DESCRICAO_SERVICO 06
#DEFINE COL_DESCRICAO_TRABALHADA_SERVICO 07

#define PULALINHA chr(13) + chr(10)

Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "006834_4"

/*/{Protheus.doc} OFINJD42

Importacao da tabela de tempo padrão da John Deere

@author Rubens
@since 18/05/2017
@version undefined

@type function
/*/
Function OFINJD42()

	Local cPerg := "OFINJD42"

	Private oDlgOFN42
	Private oGetDGruSer
	Private oGetDModelo
	Private oGetDServico

	Private cCodMarca := FMX_RETMAR("JD ")
	Private M->VSL_CODMAR := cCodMarca
	Private cFilCodMar    := cCodMarca // Variavel uilizada no SXB do VV2SQL

	Private aSrvcSlv := {}

	CriaSX1(cPerg)
	If !Pergunte(cPerg)
		Return
	EndIf

	OFNJD42TELA()

	// Carrega Arquivo de Tempo
	MsgRun( STR0009 , STR0010 , { || OFNJD42LOAD(MV_PAR01) } ) // "Processando arquivo de tempo" / "Importação"
	//

	ACTIVATE MSDIALOG oDlgOFN42 ON INIT EnchoiceBar( oDlgOFN42 , { || IIf( OFNJD42IMPORTA() , oDlgOFN42:End() , .F. ) }, { || oDlgOFN42:End() },,)

Return

/*/{Protheus.doc} OFNJD42IMPORTA
Gravação dos códigos de serviços importados
@author Rubens
@since 05/06/2017
@version undefined

@type function
/*/
Function OFNJD42IMPORTA()

	Local aBkpACols
	Local VO6CODSER := FG_POSVAR("VO6_CODSER","oGetDServico:aHeader")
	Local SERVICOJD := FG_POSVAR("SERVICOJD","oGetDServico:aHeader")
	Local cSrvcAtu := ""
	Local nCOnt := 1
	Local nTamVO6DESDET := TamSX3("VO6_DESDET")[1]
	If !MsgYesNo(STR0011,STR0012) // "Confirma importação do arquivo ?" / Atenção
		Return
	EndIf

	aBkpACols := oGetDServico:aCols

	VO6->(dbSetOrder(2)) // VO6_FILIAL+VO6_CODMAR+VO6_CODSER
	VO7->(dbSetOrder(1))

	Begin Transaction

	For nCont := 1 to Len(oGetDServico:aCols)

		If Empty(oGetDServico:aCols[nCont,FG_POSVAR("VO6_GRUSER","oGetDServico:aHeader")])
			Loop
		EndIf
		cSrvcAtu := oGetDServico:aCols[nCont,VO6CODSER]
		If cSrvcAtu <> VO6->VO6_CODSER
			dbSelectArea("VO6")
			If !VO6->(dbSeek(xFilial("VO6") + cCodMarca + oGetDServico:aCols[nCont,VO6CODSER]))
				RecLock("VO6",.T.)
				VO6->VO6_FILIAL := xFilial("VO6")
				VO6->VO6_SERINT := GetSXENum("VO6","VO6_SERINT")
				ConfirmSx8()
				VO6->VO6_CODMAR := cCodMarca
				VO6->VO6_GRUSER := oGetDServico:aCols[nCont,FG_POSVAR("VO6_GRUSER","oGetDServico:aHeader")]
				VO6->VO6_CODSER := oGetDServico:aCols[nCont,FG_POSVAR("VO6_CODSER","oGetDServico:aHeader")]
				VO6->VO6_DESSER := oGetDServico:aCols[nCont,FG_POSVAR("VO6_DESSER","oGetDServico:aHeader")]
				VO6->VO6_DESABR := oGetDServico:aCols[nCont,FG_POSVAR("VO6_DESABR","oGetDServico:aHeader")]
				VO6->VO6_QTDMEC := 1
				VO6->VO6_SERATI := "1"
			Else
				RecLock("VO6",.F.)
			EndIf
			VO6->VO6_TEMFAB := oGetDServico:aCols[nCont,FG_POSVAR("VO6_TEMFAB","oGetDServico:aHeader")]
			MSMM(VO6->VO6_DESMEM,nTamVO6DESDET,,aSrvcSlv[nCont,COL_DESCRICAO_TRABALHADA_SERVICO],1,,,"VO6","VO6_DESMEM")
			VO6->(MsUnlock())
			cSrvcAtu := VO6->VO6_CODSER
			cSrvcInt := VO6->VO6_SERINT
		EndIf

		// Procura Modelo ...
		nPosModelo := aScan( oGetDModelo:aCols , { |x| x[1] == oGetDServico:aCols[nCont,FG_POSVAR("MODELOJD","oGetDServico:aHeader")] } )
		If !Empty(oGetDModelo:aCols[nPosModelo,FG_POSVAR("VV2_MODVEI","oGetDModelo:aHeader")])

			cModVei := oGetDModelo:aCols[nPosModelo,FG_POSVAR("VV2_MODVEI","oGetDModelo:aHeader")]

			DbSelectArea("VO7")
			DbSetOrder(1)
			If !DbSeek(xFilial("VO7") + cCodMarca + VO6->VO6_CODSER + cModVei )
				RecLock("VO7", .T. )
				VO7->VO7_FILIAL := xFilial("VO7")
				VO7->VO7_CODMAR := cCodMarca
				VO7->VO7_CODSER := cSrvcAtu
				VO7->VO7_MODVEI := cModVei
				VO7->VO7_TEMFAB := oGetDServico:aCols[nCont,FG_POSVAR("VO6_TEMFAB","oGetDServico:aHeader")]
				VO7->VO7_SERINT := cSrvcInt
				MsUnlock()
			EndIf
		EndIf
	Next

	End Transaction

	MsgInfo(STR0013,STR0012) // "Arquivo Importado." / "Atenção"

Return .t.

/*/{Protheus.doc} OFNJD42LOAD
Gravação do conteudo do arquivo de importação nas variaveis de tela
@author Rubens
@since 05/06/2017
@version undefined
@param cParDir, characters, descricao
@type function
/*/
Static Function OFNJD42LOAD(cParDir)

	Local aSrvc
	Local nCont := 0
	Local nQtdCol := Len(oGetDServico:aHeader) + 1 // Mais duas posições ( Deleção de Linha / Descrição Detalhada)
	Local i := 0
	Local cError := ""
	Local cWarning := ""

	cParDir := AllTrim(cParDir)
	cFile := cParDir + IIf(Right(cParDir,1) $ "/\" , "" , "/") + "tmo.xml"

	oXmlTMO := XmlParserFile( cFile, "_", @cError, @cWarning )
	If !Empty(cError)
		MsgStop(IIf( !Empty(cError), "Erro: " + AllTrim(cError), "" ),"Erro")
		Return .f.
	EndIf

	aServicos := oXmlTMO:_TMO:_SERVICO

	oGetDServico:aCols := {}
	oGetDGruSer:aCols := {}
	oGetDModelo:aCols := {}

	For i := 1 To Len(aServicos)

		aSrvc := Array(7)
		oXmlSer := aServicos[i]
		aSrvc[COL_GRUPO] := PadL(oXmlSer:_GRUPO:Text,3,"0")
		aSrvc[COL_DESCRICAO_GRUPO] := oXmlSer:_DESCRICAO_GRUPO:Text
		aSrvc[COL_MODELO] := oXmlSer:_MODELO:Text
		aSrvc[COL_CODIGO] := oXmlSer:_CODIGO:Text
		aSrvc[COL_TEMPO] := oXmlSer:_TEMPO:Text
		aSrvc[COL_DESCRICAO_SERVICO] := oXmlSer:_DESCRICAO_SERVICO:Text
		aSrvc[COL_DESCRICAO_TRABALHADA_SERVICO] := Upper(FwNoAccent(oXmlSer:_DESCRICAO_TRABALHADA_SERVICO:Text))

		cDescServc := Upper(FwNoAccent(aSrvc[COL_DESCRICAO_SERVICO]))

		OFNJD42GRUSER( aSrvc )
		OFNJD42MODELO( aSrvc )

		AADD( oGetDServico:aCols , Array(nQtdCol) )
		nCont++
		oGetDServico:aCols[nCont,1] := aSrvc[COL_GRUPO]
		oGetDServico:aCols[nCont,2] := aSrvc[COL_MODELO]
		oGetDServico:aCols[nCont,3] := aSrvc[COL_CODIGO]
		oGetDServico:aCols[nCont,4] := "  "					// VO6_GRUSER
		oGetDServico:aCols[nCont,5] := aSrvc[COL_CODIGO]	// VO6_CODSER
		oGetDServico:aCols[nCont,6] := cDescServc 			// VO6_DESSER
		oGetDServico:aCols[nCont,7] := cDescServc 			// VO6_DESABR
		oGetDServico:aCols[nCont,8] := Val(StrTran( aSrvc[COL_TEMPO] ,",",".")) * 100	// VO6_TEMFAB
		oGetDServico:aCols[nCont,9] := .F.
		aAdd(aSrvcSlv,aClone(aSrvc))
	Next

	// Verifica quais modelos já existem
	OFNJD42RELACIONA()
	//

Return

/*/{Protheus.doc} OFNJD42FOK
Posicionamento dos grupos de serviços e modelo de veiculos para montagem da tela
@author Rubens
@since 05/06/2017
@version undefined
@param cOrigem, characters, descricao
@type function
/*/
Function OFNJD42FOK(cOrigem)

	Local cReadVar := ReadVar()

	Do Case
	Case cOrigem == 'GRUSER'
		Do Case
		Case cReadVar == "M->VOS_CODGRU"
			VOS->(dbSetOrder(1))
			If VOS->(dbSeek(xFilial("VOS") + cCodMarca + M->VOS_CODGRU ))
				oGetDGruSer:aCols[oGetDGruSer:nAt,FG_POSVAR("VOS_DESGRU","oGetDGruSer:aHeader")] := VOS->VOS_DESGRU
				aEval( oGetDServico:aCols , { |x| IIf( x[1] == M->GRUPOJD , x[4] := M->VOS_CODGRU , ) } )
				oGetDServico:oBrowse:Refresh()
			Else
				Return .f.
			EndIf
		EndCase
	Case cOrigem == 'MODELO'
		Do Case
		Case cReadVar == "M->VV2_MODVEI"

			If Empty(M->VV2_MODVEI)
				cDescMod := ""
			Else
				VV2->(dbSetOrder(1))
				If !VV2->(dbSeek(xFilial("VV2") + cCodMarca + M->VV2_MODVEI ))
					Help("  ",1,"REGNOIS")
					Return .f.
				EndIf
				cDescMod := VV2->VV2_DESMOD
			EndIf
			oGetDModelo:aCols[oGetDModelo:nAt,FG_POSVAR("VV2_DESMOD","oGetDModelo:aHeader")] := M->VV2_DESMOD := cDescMod

		EndCase
	EndCase

Return .t.

/*/{Protheus.doc} OFNJD42GRUSER
Criação do objeto de Grupo de serviço
@author Rubens
@since 05/06/2017
@version undefined
@param aSrvc, array, descricao
@type function
/*/
Static Function OFNJD42GRUSER(aSrvc)
	Local nAuxPos
	If (nAuxPos := aScan( oGetDGruSer:aCols, { |x| x[1] == aSrvc[COL_GRUPO]} ) ) == 0
		AADD( oGetDGruSer:aCols , Array(Len(oGetDGruSer:aHeader) + 1 ) )
		nAuxPos := Len(oGetDGruSer:aCols)
		oGetDGruSer:aCols[ nAuxPos , 1 ] := aSrvc[COL_GRUPO]
		oGetDGruSer:aCols[ nAuxPos , 2 ] := aSrvc[COL_DESCRICAO_GRUPO]
		oGetDGruSer:aCols[ nAuxPos , 3 ] := Space(oGetDGruSer:aHeader[3,4])
		oGetDGruSer:aCols[ nAuxPos , 4 ] := Space(oGetDGruSer:aHeader[4,4])
		oGetDGruSer:aCols[ nAuxPos , 5 ] := .F.
	EndIf
Return

/*/{Protheus.doc} OFNJD42MODELO
Criação do objeto de Modelo de Veiculos
@author Rubens
@since 05/06/2017
@version undefined
@param aSrvc, array, descricao
@type function
/*/
Static Function OFNJD42MODELO(aSrvc)
	Local nAuxPos
	If (nAuxPos := aScan( oGetDModelo:aCols, { |x| x[1] == aSrvc[COL_MODELO]} ) ) == 0
		AADD( oGetDModelo:aCols , Array(Len(oGetDModelo:aHeader) + 1 ) )
		nAuxPos := Len(oGetDModelo:aCols)
		oGetDModelo:aCols[ nAuxPos , 1 ] := aSrvc[COL_MODELO]
		oGetDModelo:aCols[ nAuxPos , 2 ] := Space(oGetDModelo:aHeader[2,4])//
		oGetDModelo:aCols[ nAuxPos , 3 ] := Space(oGetDModelo:aHeader[3,4])
		oGetDModelo:aCols[ nAuxPos , 4 ] := .F.
	EndIf
Return

/*/{Protheus.doc} OFNJD42RELACIONA
Função que levantará o modelo do veiculo caso o mesmo já esteja cadastrado no sitema
@author Rubens
@since 05/06/2017
@version undefined
@param nProcIni, numeric, descricao
@param nProcAte, numeric, descricao
@type function
/*/
Static Function OFNJD42RELACIONA( nProcIni , nProcAte )
	Local nCont
	Local cQueryBase
	Local cQuery
	Local MODELOJD := FG_POSVAR("MODELOJD","oGetDModelo:aHeader")
	Local VV2MODVEI := FG_POSVAR("VV2_MODVEI","oGetDModelo:aHeader")
	Local VV2DESMOD := FG_POSVAR("VV2_DESMOD","oGetDModelo:aHeader")
	Local cVV2Alias := "SQLVV2"
	Local lRetorno := .f.

	Default nProcIni := 1
	Default nProcAte := Len(oGetDModelo:aCols)

	cQueryBase := "SELECT VV2_MODVEI , VV2_DESMOD " +;
		 " FROM " + RetSQLName("VV2") + " VV2 " +;
		" WHERE VV2.VV2_FILIAL = '" + xFilial("VV2") + "'" +;
		  " AND VV2.VV2_CODMAR = '" + cCodMarca + "'" +;
		  " AND VV2.D_E_L_E_T_ = ' ' "

	For nCont := nProcIni to nProcAte
		cQuery := cQueryBase +;
			" AND VV2.VV2_MODFAB = '" + oGetDModelo:aCols[nCont,MODELOJD] + "'"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cVV2Alias, .F., .T. )
		If !(cVV2Alias)->(Eof())
			lRetorno := .t.
			oGetDModelo:aCols[nCont,VV2MODVEI] := (cVV2Alias)->VV2_MODVEI
			oGetDModelo:aCols[nCont,VV2DESMOD] := (cVV2Alias)->VV2_DESMOD
		EndIf
		(cVV2Alias)->(dbCloseArea())
	Next nCont
	dbSelectArea("VV2")

Return lRetorno

/*/{Protheus.doc} OFNJD42TELA
Montagem da tela
@author Rubens
@since 05/06/2017
@version undefined

@type function
/*/
Static Function OFNJD42TELA()

	Local oInterfHelper := DMS_InterfaceHelper():New()
	Local oSizePrinc

	oInterfHelper:nOpc := 3

	oInterfHelper:SetOwnerPvt("OFINJD42")

	oSizePrinc := oInterfHelper:CreateDefSize( .t. , ;
		{ ;
			{ "LINHA1" , 100 , 100 , .T. , .F. } ,; //
			{ "LINHA2" , 100 , 100 , .T. , .T. }  ; //
		} , ,  )
	oSizePrinc:aMargins := { 0 , 2 , 0 , 0 }
	oSizePrinc:Process()

	oInterfHelper:SetDefSize(oSizePrinc)
	oDlgOFN42 := oInterfHelper:CreateDialog(STR0001) // "Importação de Tabela de Tempo Padrão - John Deere"
	oInterfHelper:SetDialog(oDlgOFN42)

	oSizeL1 := oInterfHelper:CreateDefSize( .f. , ;
		{ ;
			{ "COLUNA1" , 070 , 100 , .T. , .T. } ,; //
			{ "COLUNA2" , 100 , 100 , .T. , .T. }  ; //
		},;
		oSizePrinc:GetNextCallArea("LINHA1") , )
	oSizeL1:lLateral := .t.
	oSizeL1:Process()

	oSizeL1C1 := oInterfHelper:CreateDefSize( .f. , ;
		{ ;
			{ "L1C1L1" , 100 , 010 , .T. , .F. } ,; //
			{ "L1C1L2" , 100 , 100 , .T. , .T. }  ; //
		},;
		oSizeL1:GetNextCallArea("COLUNA1") , )
	oSizeL1C1:Process()

	oSizeL1C2 := oInterfHelper:CreateDefSize( .f. , ;
		{ ;
			{ "L1C2L1" , 100 , 010 , .T. , .F. } ,; //
			{ "L1C2L2" , 100 , 100 , .T. , .T. }  ; //
		},;
		oSizeL1:GetNextCallArea("COLUNA2") , )
	oSizeL1C2:Process()

	oSizeGetDSrvc := oInterfHelper:CreateDefSize( .f. , ;
		{ ;
			{ "CABEC"    , 100 , 010 , .T. , .F. } ,; //
			{ "GETDADOS" , 100 , 100 , .T. , .T. }  ; //
		},;
		oSizePrinc:GetNextCallArea("LINHA2") , )
	oSizeGetDSrvc:Process()


	// GetDados de Grupo de Servico
	oInterfHelper:SetDefSize(oSizeL1C1,"L1C1L1")
	oInterfHelper:CreateTPanel({;
		{"TEXTO",STR0002} ,; // "Grupo de Serviço"
		{"COR", CLR_WHITE } ,;
		{"FUNDO", RGB( 10 , 114 , 140 ) } ;
		})

	oInterfHelper:SetDefSize(oSizeL1C1,"L1C1L2")
	oInterfHelper:AddHeaderOBJ( DMS_IFColString():New( {;
		{ "TITULO" , STR0003 } ,; // "Cód."
		{ "CAMPO" , "GRUPOJD"  } ,;
		{ "TAMANHO" , 2 },;
		{ "ALTERA" , .F. } } ) )
	oInterfHelper:AddHeaderOBJ( DMS_IFColString():New( {;
		{ "TITULO" , STR0004 } ,; // "Desc. Grupo"
		{ "CAMPO" , "DESCGRJD"  } ,;
		{ "TAMANHO" , 30 },;
		{ "ALTERA" , .F. } } ) )
	oInterfHelper:AddHeader( { { "X3" , "VOS_CODGRU" } , { "X3_VALID"  , ""  } , { "X3_F3" , "VAC   " } } )
	oInterfHelper:AddHeader( { { "X3" , "VOS_DESGRU" } , { "X3_VISUAL" , "V" } } )
	oGetDGruSer := oInterfHelper:CreateNewGetDados("oGetDGruSer" , { ;
		{ "OPERACAO" , GD_UPDATE } ,;
		{ "FIELDOK" , "OFNJD42FOK('GRUSER')" } } )

	// GetDados de Modelo de Veiculos
	oInterfHelper:SetDefSize(oSizeL1C2,"L1C2L1")
	oInterfHelper:CreateTPanel({;
		{"TEXTO", STR0005 } ,; // "Modelo"
		{"COR", CLR_WHITE } ,;
		{"FUNDO", RGB( 10 , 114 , 140 ) } ;
		})

	oInterfHelper:Clean()
	oInterfHelper:nOpc := 3
	oInterfHelper:SetDefSize(oSizeL1C2,"L1C2L2")
	oInterfHelper:AddHeaderOBJ( DMS_IFColString():New( {;
		{ "TITULO" , STR0003 } ,; // "Cód."
		{ "CAMPO" , "MODELOJD"  } ,;
		{ "TAMANHO" , 15 },;
		{ "ALTERA" , .F. } } ) )
	oInterfHelper:AddHeader( { { "X3" , "VV2_MODVEI" } , { "X3_VALID"  , ""  } , { "X3_F3" , "VV2SQL" }} )
	oInterfHelper:AddHeader( { { "X3" , "VV2_DESMOD" } , { "X3_VISUAL" , "V" } } )

	oGetDModelo := oInterfHelper:CreateNewGetDados("oGetDModelo" , { ;
		{ "OPERACAO" , GD_UPDATE } ,;
		{ "FIELDOK" , "OFNJD42FOK('MODELO')" } } )

	// GetDados de Servicos
	oInterfHelper:SetDefSize(oSizeGetDSrvc,"CABEC")
	oInterfHelper:CreateTPanel({;
		{"TEXTO",STR0006} ,; // "Lista de Serviços"
		{"COR", CLR_WHITE } ,;
		{"FUNDO", RGB( 10 , 114 , 140 ) } ;
		})

	oInterfHelper:Clean()
	oInterfHelper:nOpc := 3
	oInterfHelper:SetDefSize(oSizeGetDSrvc,"GETDADOS")
	oInterfHelper:AddHeaderOBJ( DMS_IFColString():New( {;
		{ "TITULO" , STR0003 } ,; // "Cód."
		{ "CAMPO" , "GRUPOJD"  } ,;
		{ "TAMANHO" , 2 },;
		{ "ALTERA" , .F. } } ) ) // 01
	oInterfHelper:AddHeaderOBJ( DMS_IFColString():New( {;
		{ "TITULO" , STR0005 } ,; // "Modelo"
		{ "CAMPO" , "MODELOJD"  } ,;
		{ "TAMANHO" , 15 },;
		{ "ALTERA" , .F. } } ) ) // 02
	oInterfHelper:AddHeaderOBJ( DMS_IFColString():New( {;
		{ "TITULO" , STR0007 } ,; // "Cód. Srvc."
		{ "CAMPO" , "SERVICOJD"  } ,;
		{ "TAMANHO" , 15 },;
		{ "ALTERA" , .F. } } ) ) // 03
	oInterfHelper:AddHeader( { { "X3" , "VO6_GRUSER" } , { "X3_VISUAL" , "V" } } ) // 04
	oInterfHelper:AddHeader( { { "X3" , "VO6_CODSER" } , { "X3_VISUAL" , "V" } } ) // 05
	oInterfHelper:AddHeader( { { "X3" , "VO6_DESSER" } , { "X3_VISUAL" , "V" } } ) // 06
	oInterfHelper:AddHeader( { { "X3" , "VO6_DESABR" } , { "X3_VISUAL" , "V" } } ) // 07
	oInterfHelper:AddHeader( { { "X3" , "VO6_TEMFAB" } , { "X3_VISUAL" , "V" } } ) // 08
	oGetDServico := oInterfHelper:CreateNewGetDados("oGetDServico")

Return

/*/{Protheus.doc} CriaSX1
Função de criação da pergunt
@author Rubens
@since 05/06/2017
@version undefined
@param cPerg, characters, descricao
@type function
/*/
Static Function CriaSX1(cPerg)

	Local aRegs := {}
	Local nOpcGetFil := GETF_RETDIRECTORY

	AADD(aRegs,{STR0008,STR0008,STR0008,"MV_CH1","C",99,0,0,"G","!Vazio().or.(MV_PAR01:=cGetFile('Diretorio','',,,,"+AllTrim(Str(nOpcGetFil))+"))","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",{},{},{}}) // Arquivo

	If cGetVersao >= "12" .and. FMXAjustaSX1
		FMX_AJSX1(cPerg,aRegs)
	ElseIf cGetVersao < "12"
		AjustaSX1(cPerg,aRegs)
	EndIf

Return

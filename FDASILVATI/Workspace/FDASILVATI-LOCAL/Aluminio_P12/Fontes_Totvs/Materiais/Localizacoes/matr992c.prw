#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "MATR992C.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR992C ³ Autor ³ Ricardo Berti 	    ³ Data ³23/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Relatorio de Autorretencao na Fonte de CREE	  ³±±
±±³          ³                             								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MATR992C()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gera Informe de Autorretencao de CREE - COLOMBIA           ³±±
±±³          ³ - mesmo processo do FISA015 mas nao se trata de certificado³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÃÄÄÄÄÄÄÄÄÃÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR992C()

Local clPerg	:= "MATR992C"
Local cQuery	:= ""
Local cTmp		:= ""
Local alCertRet	:= {}
Local olDlg		:= NIl

Private cpMarca		:= GetMark()
Private llMarc	    := .T.
Private apCampos	:= {}
Private aSize		:= MsAdvSize(.T.)

If cPaisLoc == "COL"
	SX3->(dbSetOrder(2))
	If ! SX3->(DbSeek("F1_VALIMPA"))
		MsgAlert(STR0018) // "Los campos necesarios para retencion del CREE no se crearon, verificar si se ejecuto el UPDFLOC."
		Return
	EndIf
EndIf

AjustaSX1()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis utilizadas para parametros                        ³
  ³ MV_PAR01		//Filial Inicial                            ³
  ³ MV_PAR02		//Filial Final	                            ³
  ³ MV_PAR03		//Data Inicial                              ³
  ³ MV_PAR04		//Data Final	                            ³
  ³ MV_PAR05		//Cli/For Inicial|Fornecedor Inicial     	³
  ³ MV_PAR06		//Loja Inicial								³
  ³ MV_PAR07		//Cli/For Inicial|Fornecedor Final			³
  ³ MV_PAR08		//Loja Final								³
  ³ MV_PAR09		//Documento Inicial							³
  ³ MV_PAR10		//Serie Inicial								³
  ³ MV_PAR11		//Documento Final							³
  ³ MV_PAR12		//Serie Final								³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If Pergunte(clPerg,.T.)

	cQuery := ""
	cQuery += " SELECT '  ' AS OK "
	cQuery += ", F1_DOC "
	cQuery += ", F1_SERIE "
	cQuery += ", F1_FORNECE "
	cQuery += ", F1_LOJA "
	cQuery += ", F1_EMISSAO "
	cQuery += ", F1_DTDIGIT "
	cQuery += ", F1_VALBRUT "
            
	cQuery += ", F1_VALIMP1 "
	cQuery += ", F1_VALIMP2 "
	cQuery += ", F1_VALIMP4 "
	cQuery += ", F1_VALIMP7 "
	cQuery += ", F1_VALIMPA "

	cQuery += ", F1_BASIMP1 "
	cQuery += ", F1_BASIMP4 "                                                                                   
	cQuery += ", F1_BASIMP7 "
	cQuery += ", F1_BASIMPA "

	cQuery += ", F3_ALQIMP2 "
	cQuery += ", F3_ALQIMP4 "
	cQuery += ", F3_ALQIMP7 "
	cQuery += ", F3_ALQIMPA "
	cQuery += ", F3_ENTRADA "
	cQuery += ", F3_CFO "

	cQuery += " FROM "+RetSqlName("SF1")+" SF1"

	cQuery += " INNER JOIN "+RetSqlName("SF3")+" SF3"
	cQuery += " ON SF3.D_E_L_E_T_ = ' '"
	cQuery += " AND F3_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	cQuery += " AND F3_CLIEFOR = F1_FORNECE "
	cQuery += " AND F3_LOJA	= F1_LOJA "
	cQuery += " AND F3_NFISCAL	= F1_DOC "
	cQuery += " AND F3_SERIE	= F1_SERIE "
	cQuery += " AND F3_VALIMPA >0 "

	cQuery += " WHERE SF1.D_E_L_E_T_ = ' '"
	cQuery += " AND F1_EMISSAO BETWEEN'" + DtoS(MV_PAR03)+"' AND '" + DtoS(MV_PAR04)+"'"
	cQuery += " AND F1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	cQuery += " AND F1_VALIMPA >0 "

	cQuery += " AND F1_FORNECE >= '"	+ MV_PAR05 +"'"
	cQuery += " AND F1_LOJA >= '" 		+ MV_PAR06 +"'"

	cQuery += " AND F1_FORNECE <= '" 	+ MV_PAR07 +"'"
	cQuery += " AND F1_LOJA <= '" 		+ MV_PAR08 +"'"

	cQuery += " AND F1_DOC >= '" 	+ MV_PAR09 +"'"
	cQuery += " AND F1_SERIE >= '"	+ MV_PAR10 +"'"

	cQuery += " AND F1_DOC <= '"	+ MV_PAR11 +"'"
	cQuery += " AND F1_SERIE <= '"	+ MV_PAR12 +"'"

	cQuery += " ORDER BY F1_FORNECE "
	cQuery += ", F1_LOJA "
	cQuery += ", F3_ALQIMPA "

	cQuery	:= ChangeQuery(cQuery)
	
	If Select("TMP")>0
		DbSelectArea("TMP")
		TMP->(dbCloseArea())
	Endif
	      
	TcQuery cQuery New Alias "TMP"
	
	If TMP->(!Eof())
			TCSetField("TMP","F1_VALIMP1","N",TamSx3("F1_VALIMP1")[1]	,TamSx3("F1_VALIMP1")[2])
			TCSetField("TMP","F1_VALIMP2","N",TamSx3("F1_VALIMP2")[1]	,TamSx3("F1_VALIMP2")[2])
			TCSetField("TMP","F1_VALIMP4","N",TamSx3("F1_VALIMP4")[1]	,TamSx3("F1_VALIMP4")[2])
			TCSetField("TMP","F1_VALIMP7","N",TamSx3("F1_VALIMP7")[1]	,TamSx3("F1_VALIMP7")[2])
			TCSetField("TMP","F1_VALIMPA","N",TamSx3("F1_VALIMPA")[1]	,TamSx3("F1_VALIMPA")[2])
			TCSetField("TMP","F1_VALBRUT","N",TamSx3("F1_VALBRUT")[1]	,TamSx3("F1_VALBRUT")[2])
			TCSetField("TMP","F1_BASIMPA","N",TamSx3("F1_BASIMPA")[1]	,TamSx3("F1_BASIMPA")[2])
			TCSetField("TMP","F1_BASIMP1","N",TamSx3("F1_BASIMP1")[1]	,TamSx3("F1_BASIMP1")[2])
			TCSetField("TMP","F1_BASIMP4","N",TamSx3("F1_BASIMP4")[1]	,TamSx3("F1_BASIMP4")[2])
			TCSetField("TMP","F1_BASIMP7","N",TamSx3("F1_BASIMP7")[1]	,TamSx3("F1_BASIMP7")[2])
			TCSetField("TMP","F1_EMISSAO","D")
			TCSetField("TMP","F1_DTDIGIT","D")
			TCSetField("TMP","F3_ENTRADA","D")

			cTmp := CriaTrab(Nil,.F.)
			Copy To &cTmp

			If Select("TMP1")>0
				DbSelectArea("TMP1")
				TMP1->(DbCloseArea())
			Endif
			DbUseArea(.T.,,cTmp,"TMP1",.F.,.F.)

			aAdd(apCampos,{"OK"			, , ""		,""	,,})
			aAdd(apCampos,{"F1_DOC"		, , "Fatura"	,""	,,}) // "Fatura"
			aAdd(apCampos,{"F1_SERIE"	, , "Serie"	,""	,,}) // "Serie"
			aAdd(apCampos,{"F1_FORNECE"	, , "Proveedor"	,""	,,}) // "Fornecedor"
			aAdd(apCampos,{"F1_LOJA"	, , "Tienda"	,""	,,}) // "Loja"
			aAdd(apCampos,{"F1_EMISSAO"	, , "Emision"	,""	,,}) // "Emissão"
			aAdd(apCampos,{"F1_DTDIGIT"	, , "Entrada"	,"" ,,}) // "Entrada"
			aAdd(apCampos,{"F1_VALBRUT"	, , "Valor Factura"	,Pesqpict("SF1","F1_VALBRUT"),TamSx3("F1_VALBRUT")[1],TamSx3("F1_VALBRUT")[2]	}) // "Valor Fatura"
			aAdd(apCampos,{"F1_VALIMPA"	, , "Retencion CREE",Pesqpict("SF1","F1_VALIMPA"),TamSx3("F1_VALIMPA")[1],TamSx3("F1_VALIMPA")[2]	}) // "Retenção CREE"
	EndIf
	Define MsDialog olDlg Title STR0001 From aSize[1],aSize[2] TO aSize[1]+600,aSize[2]+788 Pixel // "Informe de Autorretenciones en la Fuente del CREE"
	@ aSize[1]+5,aSize[2] Group oGrpImps To aSize[1]+280,aSize[2]+384 Label "Retencion CREE" Of olDlg Pixel

	oBtALL := tButton():New(aSize[1]+263,aSize[2]		,"Seleccionar Todas",olDlg,{|| FMarca( llMarc)},60,10,,,,.T.) // "Selecionar Todas"
	oBtOFF := tButton():New(aSize[1]+263,aSize[2]+067	,"Desmarcar Todas",olDlg,{|| FMarca(!llMarc)},60,10,,,,.T.) // "Desmarcar Todas"

	oBtn02 := SButton():New(aSize[1]+285,aSize[2]+320,1, {|| FGrvImp(),olDlg:End()	},,.T.)
	oBtn03 := SButton():New(aSize[1]+285,aSize[2]+350,2, {|| olDlg:End()         		},,.T.)

	If Select("TMP1")>0
		olMark:=MsSelect():New("TMP1","OK",,apCampos,,@cpMarca,{aSize[1]+15,aSize[2],aSize[1]+255,aSize[2]+379})
		olMark:oBrowse:lhasMark := .T.
		olMark:oBrowse:lCanAllmark := .F.			
		ACTIVATE MSDIALOG olDlg CENTERED
	Else 
		Aviso("Informe de Autorretenciones","Las Facturas, de acuerdo con los parametros, no se encuentran en la base de datos. ",{"OK"}) // As Notas Fiscais, de acordo com os parametros, nao foram encontradas na base de dados. "
		Return
	EndIf	

	If Select("TMP1")>0
		TMP1->(dbCloseArea())
		FErase(cTmp+GetDBExtension())
	EndIf

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FMarca   ³ Autor ³ Hermes Ferreira       ³ Data ³16/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca ou Desmarca todas as opções existentes no Browse     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FMarca                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ llMarc - Variavel logica, recebe o TRUE ao clicar no Marc, ³±±
±±³          ³ e FALSE ao desmarcar.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR992C													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FMarca(llMarc)

dbSelectArea("TMP1")
TMP1->(dbGoTop())
If llMarc
	While TMP1->(!Eof())
		If RecLock("TMP1",.F.)
			Replace TMP1->OK With cpMarca
			MsUnLock()
		EndIf
		TMP1->(dbSkip())
	EndDo
Else
	While TMP1->(!Eof())
		If RecLock("TMP1",.F.)
			Replace TMP1->OK With Space(2)
			MsUnLock()
		EndIf
		TMP1->(dbSkip())
	EndDo
EndIf
TMP1->(dbGoTop())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FGrvImp  ³ Autor ³ Ricardo Berti 	    ³ Data ³23/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera array com registros selecionados e chama funcao para  ³±±
±±³          ³ imprimir o informe de autoretencao de Cree				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR992C													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FGrvImp()

Local llImpri	:= .F.
Local alCertRet	:= {}  

dbSelectArea("TMP1")
TMP1->(dbGoTop())
WHILE TMP1->(!EOF())
	If !Empty(TMP1->OK)
		llImpri := .T.
		aadd(alCertRet,{"",;				// [1]	Numero Certificado
						dDataBase,;			// [2]	Data Emissao
						TMP1->F1_FORNECE,;	// [3]	Codigo do Fornecedor
						TMP1->F1_LOJA,;		// [4]	Loja
						"",;				// [5]	Tipo
						TMP1->F1_DOC,;		// [6]	Numero da fatura
						TMP1->F1_SERIE,;	// [7]	Serie da fatura
						TMP1->F1_BASIMPA,;	// [8]	Base de calculo da retenção
						TMP1->F3_ALQIMPA,;	// [9]	Aliquota para o Calculo
						xFilial("SF1"),;	// [10]	Filial que está gerando o informe
						TMP1->F1_VALIMPA,;	// [11]	Valor do imposto da retenção
						TMP1->F1_VALIMPA,;	// [12]	Valor da retenção
						TMP1->F3_CFO,;		// [13]	Codigo Fiscal da Operação
						TMP1->F3_ENTRADA;	// [14]	Data Entrada
						})
	EndIf
	TMP1->(dbSkip())
EndDo               

If llImpri
    ImpRetCre(alCertRet)
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImpRetCre ³ Autor ³ Ricardo Berti 	    ³ Data ³23/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Relatorio de Autorretencao na Fonte de CREE	  ³±±
±±³          ³                             								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpRetCre(ExpA1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1: Array c/ dados dos documentos c/ ret.CREE de        ³±±
±±³			 ³		  acordo com os parametros preenchido pelo usuario.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR992C													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpRetCre(alDados)

Local olReport	:= NIL
	
If TRepInUse()	//verifica se relatorios personalizaveis esta disponivel
	olReport := ReportDef(alDados)
	olReport:PrintDialog()
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ Ricardo Berti 	    ³ Data ³23/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera o objeto olReport, retornando objeto olReport.        ³±±
±±³          ³                             								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef(ExpA1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1: Array c/ dados dos documentos c/ ret.CREE de        ³±±
±±³			 ³		  acordo com os parametros preenchido pelo usuario.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR992C													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(alDados)

	Local olReport	:= TReport():New("MATR992C",,,{|olReport|PrintReport(olReport,alDados)},"")
	olReport:LHEADERVISIBLE		:= .F. 	// Nao imprime cabecalho do protheus
	olReport:LFOOTERVISIBLE  	:= .F.	// Nao imprime rodape do protheus
	olReport:LPARAMPAGE			:= .F.	// Nao imprime pagina de parametros
	olReport:oPage:NPAPERSIZE	:= 9 	// Impressao em papel A4 
		
Return olReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrintReport³ Autor ³ Ricardo Berti 	    ³ Data ³23/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Impressao do Informe de retencao de CREE		   			  ³±±
±±³          ³                             								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpA1)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1: Array c/ dados dos documentos c/ ret.CREE de        ³±±
±±³			 ³		  acordo com os parametros preenchido pelo usuario.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ReportDef												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(olReport,alDados)
    
    Local cData		:= ""
    Local cPerEnt	:= ""
	Local cNitCC	:= ""
	Local cPicNit	:= ""
	Local cPicNitAg	:= GetSx3Cache( "A2_CGC" , "X3_PICTURE" )
	Local nLin		:= 0
    Local nI		:= 1
    Local nX		:= 0
	Local nColMax	:= 2350 // 2425
	Local nTamDados := Len(alDados)
    Local olFontN 	:= TFont():New("Courier New",,-14,,.T.)
    Local olFontI 	:= TFont():New("Courier New",,-8,,)
    Local olFont12	:= TFont():New("Courier New",,-12,,)
    Local olFont 	:= TFont():New("Courier New",,-10,,)
    Local nlChave	:= TamSx3("X5_CHAVE")[1]
	Local nlForn	:= TamSx3("F3_CLIEFOR")[1]
	Local nlLoja	:= TamSx3("F3_LOJA")[1]
	Local nlNota	:= TamSx3("F3_NFISCAL")[1]
	Local nlSerie	:= TamSx3("F3_SERIE")[1]
	Local nAliq		:= 0
	Local nTotGBase	:= 0
	Local nTotGRet	:= 0
	Local nTotVBase	:= 0
	Local nTotVRet	:= 0
	Local nVBase	:= 0
	Local nVRet		:= 0
	Local cCFo		:= ""
	Local clForn	:= ""
	Local clLoja	:= ""
    Local cDocto	:= ""
    Local cSerie	:= ""
	Local nlPags	:= 1
    Local nlCont	:= 0
    Local alFornPag	:= {}
	Local nlPos		:= 0
	Local clNomRet	:= ""

	While nI <= Len(alDados)
	    	    	    
		cData	:= SubStr(DtoS(dDataBase),7,2)+"."+SubStr(DtoS(dDataBase),5,2)+"."+SubStr(DtoS(dDataBase),1,4)
	
		olReport:Box(0120,0050,2930,nColMax)

		olReport:Say(0160,0490,STR0001,olFontN,10,,) // "Informe de Autorretenciones en la Fuente del CREE"
		olReport:Say(0250,1910,"Emission: "+cData		,olFont,10,,) //"Emission: "             STR0003
    	olReport:Line(0300,0050,0300,nColMax)

	    olReport:Say(0315,0080,STR0004,olFontI,10,,) //"Cidade onde está inscrita a retenção" 	    //Ciudad donde se consigna la retención
	    olReport:Say(0360,0120,Alltrim(SM0->M0_CIDENT)	,olFont,10,,)
	    olReport:Line(0400,0050,0400,nColMax)

		olReport:Line(0400,1900,0640,1900)

	    //"Nombre/razon social a quien se aplica la retencion"
	    olReport:Say(0420,0080,STR0005 				,olFontI,10,,) //"Nome/razão social a quem se aplica a retenção"
	    //"C.C. o NIT"
	    olReport:Say(0420,1920,STR0006				,olFontI,10,,) // "C.C. ou NIT"

	    DbSelectArea("SA2")
	    If DbSeek(xFilial("SA2")+PadR(alDados[nI,3],nlForn)+PadR(alDados[nI,4],nlLoja))
			If SA2->A2_PESSOA == "F"
	    		If AllTrim(SA2->A2_NOMEMAT + SA2->A2_NOMEPAT) <> ""
	    			clNomRet := RTRIM(SA2->A2_NOMEPRI) + RTRIM(" "+SA2->A2_NOMEPES) + RTRIM(" "+SA2->A2_NOMEMAT) + RTRIM(" "+SA2->A2_NOMEPAT)
	    		Else
	    			clNomRet := Alltrim(SA2->A2_NOME)
	    		EndIf
	   			cNitCC 	:= SA2->A2_PFISICA
	    		cPicNit	:= GetSx3Cache( "A2_PFISICA" , "X3_PICTURE" )
			Else
	   			clNomRet := RTRIM(SA2->A2_NOME)
	   			cNitCC 	:= SA2->A2_CGC
	    		cPicNit	:= GetSx3Cache( "A2_CGC" , "X3_PICTURE" )
	    	EndIf
	    	olReport:Say(0470,0120,clNomRet					,olFont ,10,,)
			olReport:Say(0470,1950,Transf(cNitCC,cPicNit)	,olFont ,10,,)			
		EndIf
	                  
	    olReport:Line(0520,0050,0520,nColMax)

	    // "Razon social completa o nombres del Agente Retenedor"
	    olReport:Say(0540,0080,STR0007				 	,olFontI,10,,)  // 1370  "Razão social completa ou nomes do Agente Retentor"
	    olReport:Say(0540,1920,STR0006				 	,olFontI,10,,)	// 1440   "C.C. ou NIT"
	    olReport:Say(0590,0120,Alltrim(SM0->M0_NOMECOM),olFont ,10,,)
	    //C.C o NIT
	    olReport:Say(0590,1950,Transf(Alltrim(SM0->M0_CGC),cPicNitAg)	,olFont ,10,,)    

	    olReport:Line(0640,0050,0640,nColMax)
	    
	    olReport:Say(0660,0080,STR0008				 	,olFontI,10,,) // "Direccion Agente de Retencion"  // "Endereço do Agente Retentor"
	    olReport:Say(0660,1490,STR0009					,olFontI,10,,) // "Municipio"
	    olReport:Say(0660,2030,STR0010					,olFontI,10,,) // "Departamento" // "Estado"

	    olReport:Say(0710,0120,Alltrim(SM0->M0_ENDENT)	,olFont ,10,,)
	    olReport:Say(0710,1500,Alltrim(SM0->M0_CIDENT)	,olFont ,10,,)
	    olReport:Say(0710,2070,Alltrim(SM0->M0_ESTENT)	,olFont ,10,,)

	    olReport:Line(0640,2010,0760,2010)
	    olReport:Line(0640,1470,0760,1470)

	    olReport:Line(0760,0050,0760,nColMax)
                       
		// Colunas verticais
	    olReport:Line(0760,0170,2930,0150)
	    olReport:Line(0760,1130,2930,1130)
	    olReport:Line(0760,1470,2930,1470)
	    olReport:Line(0760,1630,2930,1630)
	    olReport:Line(0760,2010,2930,2010)
		olReport:Line(0880,0050,0880,nColMax)

	    olReport:Say(0800,0060,"Alic."					,olFontI,10,,)
	    olReport:Say(0800,0180,STR0011					,olFontI,10,,) // "Concepto"
	    olReport:Say(0800,1200,"Num. Factura"			,olFontI,10,,) // "Num. Factura  STR0012
	    olReport:Say(0800,1480,STR0013			 		,olFontI,10,,) // Periodo
   	    olReport:Say(0800,1700,"Valor Base"				,olFontI,10,,) // "Valor Base  STR0014
	    olReport:Say(0800,2040,"Valor Retencion"		,olFontI,10,,) //  Valor Retencion"
	    olReport:Say(0840,0090,"%"				 		,olFontI,10,,)
	    olReport:Say(0840,1220,"/Serie"					,olFontI,10,,)	//  /Serie"

		nLin	:= 0920           
		clForn	:= alDados[nI,3]
		clLoja	:= alDados[nI,4]

		DbSelectArea("SF3")
		DbSetOrder(4)
		//Impressao dos dados do mesmo fornecedor / ALIQUOTA

		While nI <= nTamDados .And. alDados[nI,3] == clForn .And. clLoja	 == alDados[nI,4]

			nAliq	:= alDados[nI,9]

			While nI <= nTamDados .And. alDados[nI,3] == clForn .And. clLoja	 == alDados[nI,4] .And. nAliq == alDados[nI,9]

				cCFo	:= alDados[nI,13]

				While nI <= nTamDados .And. alDados[nI,3] == clForn .And. clLoja	 == alDados[nI,4] .And. nAliq == alDados[nI,9] ;
					.And. cCFO == alDados[nI,13]

					cDocto	:= alDados[nI,6]
					cSerie	:= alDados[nI,7]
					cPerEnt	:= SubStr(DtoS(alDados[nI,14]),5,2)+"/"+SubStr(DtoS(alDados[nI,14]),1,4)
					
					// Acumula valores na mesma nota e mesma aliquota
					While nI <= nTamDados .And. alDados[nI,3] == clForn .And. clLoja	 == alDados[nI,4] .And. nAliq == alDados[nI,9] ;
						.And. cCFO == alDados[nI,13] .And. cDocto+cSerie == alDados[nI,6]+alDados[nI,7]

						nVBase += alDados[nI,8]
						nVRet += alDados[nI,12]
						nI++
						nlCont++  // no.facturas do forn.
					EndDo	
	                      
					olReport:Say(nLin,0050,Transform(nAliq,"@E 99.99") 				,olFont,10,,)
					olReport:Say(nLin+5,0180,Subs(Tabela("13",PadR(cCFO,nlChave),.F.),1,55)	,olFontI,10,,) // SX5 - CONCEPTO
					olReport:Say(nLin,1140,cDocto+"/"+cSerie						,olFont,10,,) // No.Fatura + Serie
					olReport:Say(nLin,1480,cPerEnt									,olFont,10,,) // periodo F3_ENTRADA (MM/AAAA)
					olReport:Say(nLin,1720,Transform(nVBase	,"@E 999,999,999.99")	,olFont,10,,)
					olReport:Say(nLin,2060,Transform(nVRet	,"@E 999,999,999.99")	,olFont,10,,)
					nTotVBase += nVBase
					nTotVRet += nVRet
					nVBase	:= 0
					nVRet	:= 0					

					nLin	+= 50
					nX++	// LINHAS impressas por pagina

					If nLin > 2800
						Exit
					EndIf

				EndDo
				If nLin > 2800
					Exit
				EndIf
			EndDo

			If nI > nTamDados .Or. alDados[nI,3] <> clForn .Or. clLoja <> alDados[nI,4] .Or. nAliq <> alDados[nI,9]
				// Quebra aliquota
				nLin += 20
				olReport:Say(nLin,0650,STR0016+Transform(nAliq,"@E 999.99")+"%"	,olFont,10,,)  // "Total Alicuota"
				olReport:Say(nLin,1720,Transform(nTotVBase	,"@E 999,999,999.99")	,olFont,10,,)
				olReport:Say(nLin,2060,Transform(nTotVRet	,"@E 999,999,999.99")	,olFont,10,,)
				nLin += 70

				nTotGBase += nTotVBase
				nTotGRet  += nTotVRet
				nTotVBase := 0
				nTotVRet  := 0
			EndIf
						
		EndDo
        
		If nI > nTamDados .Or. alDados[nI,3] <> clForn .Or. clLoja <> alDados[nI,4]
			// Quebra fornec.
			olReport:Say(nLin,0750,STR0017										,olFont,10,,) //"Total Proveeedor"
			olReport:Say(nLin,1720,Transform(nTotGBase	,"@E 999,999,999.99")	,olFont,10,,)
			olReport:Say(nLin,2060,Transform(nTotGRet	,"@E 999,999,999.99")	,olFont,10,,)
			nTotGBase := 0
			nTotGRet  := 0
			nLin += 70
		EndIf

//		olReport:Line(2900,0050,2900,nColMax)

		nlPos	:= aScan(alFornPag,{|aX| aX[1] == clForn .and. aX[2] == clLoja})
		If nlPos == 0			
			nlPags	:= Int(nlCont/34)
			If nlPags == 0
				nlPags	:= 1			
			ElseIf nlCont%34 > 0
				nlPags++
			EndIf

			aAdd(alFornPag,{clForn,clLoja,1,nlPags})
					
		Else			
			alFornPag[nlPos,3]++
		Endif
		nlCont	:= 0
    
	    nlPos	:= aScan(alFornPag,{|aX| aX[1] == clForn .and. aX[2] == clLoja})
		If nlPos > 0
	    	olReport:Say(2950,2170,Alltrim(Str(alFornPag[nlPos,3]))+" / "+Alltrim(Str(alFornPag[nlPos,4])),olFont,10,,)
		Endif
		
	    olReport:EndPage()
	    
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AjustaSX1³ Autor ³ Ricardo Berti	                  ³ Data ³27/01/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ajusta grupo de pergunte 											³±±
±±³          ³		                                                				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSX1(ExpC1)                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Grupo de pergunte 		                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR992C                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local cPerg		:= "MATR992C"

//     cGrupo cOrdem  cPergunt                 cPerSpa                    cPerEng                       cVar     cTipo nTamanho               nDecimal  nPresel cGSC    cValid          			cF3,   cGrpSx cPyme cVar01     cDef01 			  cDefSpa1 			    cDefEng1 		  cCnt01 cDef02  			  cDefSpa2 				  cDefEng2         cDef03   cDefSpa3 cDefEng3 cDef04 cDefSpa4 cDefEng4 cDef05 cDefSpa5 cDefEng5 aHelpPor aHelpEng aHelpSpa cHelp

aHelpPor := { "Informe ou Selecione o Código da Filial ","Inicial para Filtro dos dados."}
aHelpEng := { "Enter or select the initial code of the ","branch to filter the data."}
aHelpSpa := { "Informe o seleccione el codigo de la "	,"sucursal inicial para filtrar los datos."}
PutSx1(cPerg, "01",   "Filial De ?"		     , "¿De Sucursal ?"         , "From Branch ?"            , "MV_CH1", "C",  FWGETTAMFILIAL      	, 0,		0,		"G",	""			  			,	"XM0", "033", "S",	"MV_PAR01", ""				, ""				  , ""				, "", 	 ""					, ""					, ""			 , "",	 	"",	  	 "",	  "",	 "",	  "",	 "",	  "",	   "",		aHelpPor, aHelpEng, aHelpSpa )  // .RHFILDE.

aHelpPor := { "Informe ou Selecione o Código da Filial ","Final para Filtro dos dados."}
aHelpEng := { "Enter or select the final code of the ","branch to filter the data."}
aHelpSpa := { "Informe o seleccione el codigo de la "	,"sucursal final para filtrar los datos."}
PutSx1(cPerg, "02",   "Filial Ate ?"	     , "¿A Sucursal ?"          , "To Branch ?"              , "MV_CH2", "C",  FWGETTAMFILIAL    	, 0,		0,		"G",	""			  			,	"XM0", "033", "S",	"MV_PAR02", ""				, ""				  , ""				, "", 	 ""					, ""					, ""			 , "",	 	"",	  	 "",	  "",	 "",	  "",	 "",	  "",	   "",		aHelpPor, aHelpEng, aHelpSpa )  // .RHFILAT.

aHelpPor := { "Informe a data de emissão inicial."		 }
aHelpEng := { "Enter start issue date."				 	 }
aHelpSpa := { "Indique la fecha de emission inicial."	 }
PutSx1(cPerg, "03",	  "Data Inicial ?" 	   	 , "¿Fecha Inicial ?"		, "Initial Date ?"			 , "MV_CH3", "D",	8					, 0,		1,		"G",	""						,	"",		"",	  "S",	"MV_PAR03", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "", 	 "",	  "",	 "",	  "",	   "",		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe a data de emissão final."		 }
aHelpEng := { "Enter end issue date."				 	 }
aHelpSpa := { "Indique la fecha de emission final."	 }
PutSx1(cPerg, "04",	  "Data Final ?" 	   	 , "¿Fecha Final ?"			, "Final Date ?"			 , "MV_CH4", "D",	8					, 0,		1,		"G",	""						,	"",		"",	  "S",	"MV_PAR04", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "", 	 "",	  "",	 "",	  "",	   "",		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe o codigo do fornecedor inicial."	 }
aHelpEng := { "Enter start supplier code."			 }
aHelpSpa := { "Informe el codigo del proveedor inicial." }
PutSx1(cPerg, "05",	  "Fornecedor De ?"		 , "¿De Proveedor ?"		, "From supplier ?"			 , "MV_CH5", "C",TamSx3("F1_FORNECE")[1],0,		0,		"G",	""						,	"SA2",	"001","S",  "MV_PAR05", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "",	 "",	  "",	 "",	  "",	   "", 		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe a loja inicial do fornecedor."	 }
aHelpEng := { "Enter supplier start unit."		 }
aHelpSpa := { "Informe la tienda inicial del proveedor." } 
PutSx1(cPerg, "06",	  "Loja De ?"			 , "¿De Tienda ?"			, "From unit ?"				 , "MV_CH6", "C",TamSx3("F1_LOJA")[1]	, 0,		0,		"G",	""						,	"",		"002","S",  "MV_PAR06", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "",	 "",	  "",	 "",	  "",	   "", 		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe o codigo do fornecedor final."	 }
aHelpEng := { "Enter end supplier code."				 }
aHelpSpa := { "Informe el codigo del proveedor final." 	 } 
PutSx1(cPerg, "07",	  "Fornecedor Ate ?"	 , "¿A Proveedor ?"			, "To supplier ?"			 , "MV_CH7", "C",TamSx3("F1_FORNECE")[1],0,		0,		"G",	""						,	"SA2",	"001","S",  "MV_PAR07", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "",	 "",	  "",	 "",	  "",	   "", 		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe a loja final do fornecedor."		 }
aHelpEng := { "Enter supplier end unit."			 }
aHelpSpa := { "Informe la tienda final del proveedor."	 } 
PutSx1(cPerg, "08",	  "Loja Ate ?"			 , "¿A Tienda ?"			, "To unit ?"				 , "MV_CH8", "C",TamSx3("F1_LOJA")[1]	, 0,		0,		"G",	""						,	"",		"002","S",  "MV_PAR08", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "",	 "",	  "",	 "",	  "",	   "", 		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe o documento de entrada inicial."	 }
aHelpEng := { "Enter start inflow document."			 }
aHelpSpa := { "Informe el documento de entrada inicial." }
PutSx1(cPerg, "09",	  "Documento Inicial ?"	 , "¿Documento Inicial ?"	, "Initial doc. ?"			 , "MV_CH9", "C",TamSx3("F1_DOC")[1]	, 0,		0,		"G",	""						,	"",		"018","S",  "MV_PAR09", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "",	 "",	  "",	 "",	  "",	   "", 		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe a serie inicial do documento ", "de entrada."		 }
aHelpEng := { "Enter inflow document start series."			 }
aHelpSpa := { "Informe la serie inicial del ", "documento de entrada."	 }
PutSx1(cPerg, "10",	  "Serie Inicial ?"		 , "¿Serie Inicial ?"		, "Initial serie ?"			 , "MV_CHA", "C",	3					, 0,		0,		"G",	""						,	"",		""	 ,"S",  "MV_PAR10", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "",	 "",	  "",	 "",	  "",	   "", 		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe o documento de entrada final."	 }
aHelpEng := { "Enter end inflow document."	 			 }
aHelpSpa := { "Informe el documento de entrada final."	 }
PutSx1(cPerg, "11",	  "Documento final ?"	 , "¿Documento final ?"		, "Final doc. ?"			 , "MV_CHB", "C",TamSx3("F1_DOC")[1]	, 0,		0,		"G",	""						,	"",		"018","S",  "MV_PAR11", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "",	 "",	  "",	 "",	  "",	   "", 		aHelpPor, aHelpEng, aHelpSpa )

aHelpPor := { "Informe a serie final do documento ", "de entrada."	 }
aHelpEng := { "Enter inflow document end series."	 }
aHelpSpa := { "Informe la serie final del ", "documento de entrada." }
PutSx1(cPerg, "12",	  "Serie Final ?"		 , "¿Serie Final ?"			, "Final serie ?"			 , "MV_CHC", "C",	3					, 0,		0,		"G",	""						,	"",		""	 ,"S",  "MV_PAR12", ""				, ""				  , ""				, "",	 ""					, ""					, ""			 , "",		"",		 "",	  "",	 "",	  "",	 "",	  "",	   "", 		aHelpPor, aHelpEng, aHelpSpa )

Return .T.

#INCLUDE 'Protheus.ch'
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ESTXDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} A005CONFIRM()
Função para Confirmar as alterações efetuadas
@author Bruno.schmidt
@since  18/08/2015
@version 1.0
@return 
/*/
//-------------------------------------------------------------------	
Static Function ESTXCONFIRM()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A005SUBOPER()
Função para Substituir o Operador
@author Bruno.schmidt
@since  18/08/2015
@version 1.0
@return 
/*/
//-------------------------------------------------------------------	
Static Function ESTXSUBOPER()

// -- Tem que ir na tabela IN4(Planilha de Contagem) e alterar o operador 
// --  Ir na IN5 incluir o Operador e o que foi substiuido (Combobox de Alterado) 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A005NOVCONT()
Função para Efetuar uma nova contagem
@author Bruno.schmidt
@since  18/08/2015
@version 1.0
@return 
/*/
//-------------------------------------------------------------------	
Static Function ESTXNOVCONT()

// -- Tela pra informar qual tipo de nova contagem
//-- Verificar os tipos na pagina 39


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A005DVALID()
Função para Validar a Contagem escolhida
@author Bruno.schmidt
@since  18/08/2015
@version 1.0
@return 
/*/
//-------------------------------------------------------------------	
Static Function ESTXDVALID()

// -- Trocar no grid de contagens a opção valida

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTXVISFLD()
Função para verificar quais são os folders que devem ser visualizados

@author Bruno Schmidt
@since  17/11/2015
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------	
Function ESTXVISFLD() 
Local cFolder		:= " "
Local lLocaliz	:= IIF(GetMV("MV_LOCALIZ")=='S',.T.,.F.)
Local lWMS			:= IntDl()
Local lRastro		:= IIF(GetMV("MV_RASTRO" )=='S',.T.,.F.)

If AliasInDic("MFU")
	If MFU->(FieldPos('MFU_FILIAL'))>0
		If MFU->(DBSeek(xFilial("MFU")))
			cFolder += "1|"
		EndIf
	EndIf
EndIf

If lLocaliz
	cFolder += "2|"
EndIf

If lWMS
	cFolder += "3|"
EndIf

If lRastro
	cFolder += "4|"
EndIf

Return cFolder

//-------------------------------------------------------------------
/*/{Protheus.doc} EstxMxPrVl()
Valid do campo IND_MIXPRD

@author José Eulálio
@since  12/02/2016
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------	
Function EstxMxPrVl()
Local lRet := .T.
lRet := ExistCpo("MFW",FWFldGet("IND_MIXPRD"))
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} EstxMxPrWh()
When do campo IND_MIXPRD

@author José Eulálio
@since  12/02/2016
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------	
Function EstxMxPrWh()
Local lRet := .T.
If lRet := AliasInDic("MFW")
	lRet := MFW->(FieldPos('MFW_FILIAL')) > 0
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}ESTBissest
[Função idêntica a GCPBissest, porém, os fontes do GCP não existem em clientes antigos que utilizam versões 11.8 ou anteriores]
Função verifica quantos dias existem num determinado período, considerando os anos bissestos.
Parâmetros:
nVal é o valor de referência para o cálculo
dRef é a data de referência, caso não seja informada será adotada a data base, pode ser informada em formato de caracter ('dd/mm/aaa')
cBase determina qual será a unidade base para o cálculo: Meses ("M") ou Anos ("A"), caso não seja informado será adotado Mês como referência

@author jose.eulalio
@since 28/04/2015
@version P12
/*/
//-------------------------------------------------------------------
Function ESTBissest(nVal,dRef,cBase)
Local dNewData    := dDataBase

DEFAULT nVal     := 0
DEFAULT dRef     := dDataBase
DEFAULT cBase    := "M"

If ValType(dRef) == "C"
    dRef := CtoD(dRef)
EndIf

Do Case
    Case Upper(cBase) == "A"
        dNewData := YearSum(dRef,nVal)
    OtherWise
        dNewData := MonthSum(dRef,nVal)        
EndCase

nDias := dNewdata - dRef

Return nDias

//-------------------------------------------------------------------
/*/{Protheus.doc} EstxVlDeAt()
Validação do Range de Locais, estruturas e endereços

@author José Eulálio
@since  02/03/2016
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------	
Function EstxVlDeAt(cValor,cCodCfg,cSequencia)
Local aDados			:= {}
Local aDadosRange		:= {}
Local aDeAte			:= {}

Local cVar				:= ReadVar()
Local cExemplo		:= ""

Local nCarac			:= Len(AllTrim(cValor))
Local nX				:= 0
Local nY				:= 0

Local lRet				:= .T.

Default cValor 		:= ""
Default cCodCfg		:= ""
Default cSequencia	:= ""

cValor := AllTrim(cValor)

If !(Empty(cValor))

	//Verifica todas as posições do cValor
	For nX := 1 To nCarac
		cSubs := SubStr(cValor,nX,1)
		
		If nX == 1 .And. cSubs $ ";-"
			lRet := .F.
			Help( ,, 'EstxVlDeAt1',, "Não é permitido que o valor do campo inicie com um os separador (;) ou (-)", 1, 0 ) // "Existem caracteres inválidos. Somente os separadores (;) e (-) são aceitos entre os valores"
			Exit
		ElseIf nX == nCarac .And. cSubs $ ";-"
			lRet := .F.
			Help( ,, 'EstxVlDeAt2',, "Não é permitido que o valor do campo termine com um os separador (;) ou (-)", 1, 0 ) // "Existem caracteres inválidos. Somente os separadores (;) e (-) são aceitos entre os valores"
			Exit
		ElseIf cSubs $  Chr(39) + Chr(145) + Chr(146) + Chr(147) + Chr(148) + '"'
			lRet := .F.
			Help( ,, 'EstxVlDeAt3',, "Existem caracteres inválidos. Somente os separadores (;) e (-) são aceitos entre os valores", 1, 0 ) // "Existem caracteres inválidos. Somente os separadores (;) e (-) são aceitos entre os valores"
			Exit		
		EndIf
		
	Next nX
	
	//Valida se não existem divisores com dois hífens. Exemplo: 'AB01;01-05-07'
	If lRet
		If "_FILTRO" $ cVar   //-- Deve pesquisar tamanho do DC7_POSIC relacionado ao WMS
			DC7->(dbSetOrder(1)) //-- DC7_FILIAL+DC7_CODCFG+DC7_SEQUEN 
			If DC7->(dbSeek(xFilial("DC7")+cCodCfg+cSequencia))
				aDados := StrToKarr(cValor,";")
				For nX := 1 To Len(aDados)
					aDadosRange := StrToKarr(aDados[nX],"-")
					For nY := 1 To Len(aDadosRange)
						If Len(aDadosRange[nY]) # DC7->DC7_POSIC
							lRet:= .F.
							cExemplo:= Replicate("E",DC7->DC7_POSIC)+ "-" + Replicate("E",DC7->DC7_POSIC) + ";" + Replicate("E",DC7->DC7_POSIC) + "-" + Replicate("E",DC7->DC7_POSIC)
							Help( ,, 'EstxVlDeAtTam',, "Não é permitido o valor informado:" + CHR(10) + cValor + CHR(10) + "A cadeia de caracteres deve ter respeitar o cadastro de código de endereço(DLGA160) de acordo com o campo de posições. Exemplo:" + CHR(10) + cExemplo , 1, 0 ) //-- 
							Exit
						EndIf
					Next nY
				Next nX
			EndIf
		EndIf
		
		aDeAte := EstxDeAte(cValor)
		
		If lRet .And. Len(aDeAte) > 1
		
			For nX := 1 To Len(aDeAte[2])
				If Len(aDeAte[2][nX]) > 2
					lRet := .F.
					Help( ,, 'EstxVlDeAt4',, "Existem separadores de intervalo(range) inválidos. Ex.: (AA-BB-CC). Utilize o separador (-) aos pares. Exemplo correto (AA-BB;BB-CC)", 1, 0 ) // "Existem caracteres inválidos. Somente os separadores (;) e (-) são aceitos entre os valores"
					Exit
				EndIf 
			Next nX
		
		EndIf
	
	EndIf
	
EndIf	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} EstxDeAte()
Validação do Range de Locais, estruturas e endereços

@author José Eulálio
@since  02/03/2016
@version 1.0
@return aDeAte

Exemplo do cValor: cValor = 'AB01;01-05;CA02;02'

Valores Avulsos
aDeAte[1][n]
Exemplo: 	aDeAte[1][1] = 'AB01'
			aDeAte[1][2] = 'CA02'
			aDeAte[1][3] = '02' // (AB01;CA02;02)

Valores de Range
aDeAte[2][agrupaRange][1](De)
aDeAte[2][agrupaRange][2](Até)
Exemplo: 	aDeAte[2][1][1] = '01'
			aDeAte[2][1][2] = '05' // (01-05) De '01' até '05' 

/*/
//-------------------------------------------------------------------	
Function EstxDeAte(cValor)
Local aDeAte	:= {{}}
Local aPosDel	:= {}
Local nLen		:= 0
Local nX		:= 0

//Divide pelo separador (;)
aDeAte[1] := StrToKarr(cValor,";")

nLen	:= Len(aDeAte[1])

//Verifica se existe
For nX := 1 To nLen

	If At("-",aDeAte[1][nX]) > 0
		If Len(aDeAte) == 1
			Aadd(aDeAte,{})
		EndIf
		Aadd(aDeAte[2],StrToKarr(aDeAte[1][nX],"-"))
		
		Aadd(aPosDel,nX)
		
	EndIf	

Next nX

//Limpa posicões com range do aDeAte[1]
For nX := 1 To Len(aPosDel)
	Adel(aDeAte[1],aPosDel[nX])
Next nX

//Redimensiona aDeAte[1]
Asize(aDeAte[1],Len(aDeAte[1]) - Len(aPosDel))

Return aDeAte


//-------------------------------------------------------------------
/*/{Protheus.doc} ESTXTbTmp()

nOper
@author Bruno.Schmidt
@since  12/02/2016
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------	
Function ESTXTbTmp(cInvent,cAliasTB,lIn4)
Default lIn4 := .F.

//Visão 1 - Produto/Armazém/Lote/Endereço/Contagem
ESTXVIS1(cInvent,cAliasTB,lIn4)

//Visão 2 - Armazém/Endereço/Produto/Lote/Contagem
ESTXVIS2(cInvent,cAliasTB,lIn4)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTXCriaTb
Cria tabela fisicamente no banco de dados

@author Leonardo Quintania

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTXCriaTb(cArquivo,cCpoTab,cIndex,cTipoTabela)
Local aStruct	:= {}
Local aTam	:= {}

Default cIndex	:= ""
Default cCpoTab	:= ""

Do case 
	Case cTipoTabela = "01"
		If	"CODPRO" $ cCpoTab 
			aTam := TamSX3("B1_COD"		);	aAdd( aStruct,{"CODPRO"	,aTam[03],aTam[01],aTam[02]} )
			aTam := TamSX3("B1_DESC"		);	aAdd( aStruct,{"DESCPRO"	,aTam[03],aTam[01],aTam[02]} )
			IIF( Empty(cIndex),cIndex += "CODPRO",cIndex += "+CODPRO")
		EndIf
		If	"CODARM" $ cCpoTab 
			aTam := TamSX3("NNR_CODIGO"	);	aAdd( aStruct,{"CODARM"	,aTam[03],aTam[01],aTam[02]} )
			aTam := TamSX3("NNR_DESCRI"	);	aAdd( aStruct,{"DESCARM"	,aTam[03],aTam[01],aTam[02]} )
			IIF( Empty(cIndex),cIndex += "CODARM",cIndex += "+CODARM")
		EndIf
		
		If	"ENDERECO" $ cCpoTab 
			aTam := TamSX3("BF_LOCALIZ"	);	aAdd( aStruct,{"ENDERECO"	,aTam[03],aTam[01],aTam[02]} )
			aTam := TamSX3("BF_NUMSERI"	);	aAdd( aStruct,{"NSERIE"		,aTam[03],aTam[01],aTam[02]} )
			cIndex += "+ENDERECO+NSERIE"
		EndIf
		
		If	"LOTE" $ cCpoTab 
			aTam := TamSX3("B8_LOTECTL"	);	aAdd( aStruct,{"LOTE"	,aTam[03],aTam[01],aTam[02]} )
			aTam := TamSX3("B8_NUMLOTE"	);	aAdd( aStruct,{"SUBLOTE"	,aTam[03],aTam[01],aTam[02]} )
			cIndex += "+LOTE+SUBLOTE"
		EndIf
		
		aTam := TamSX3("B2_QATU"	);	aAdd( aStruct,{"DIVERQ",aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("B2_CM1"	);	aAdd( aStruct,{"DIVERC",aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("B2_QATU"	);	aAdd( aStruct,{"FALTAQ",aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("B2_CM1"	);	aAdd( aStruct,{"FALTAC",aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("B2_QATU"	);	aAdd( aStruct,{"SOBRAQ",aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("B2_CM1"	);	aAdd( aStruct,{"SOBRAC",aTam[03],aTam[01],aTam[02]} )
		
		aAdd( aStruct,{"STATUS"	,"C"		, 1			,0 			} )
		aAdd( aStruct,{"MANUAL"	,"C"		, 1			,0			} )
	Case  cTipoTabela = "02"
		aTam := TamSX3("IN5_FILIAL"	);	aAdd( aStruct,{"FILIAL"	,aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("IN2_CODINV"	);	aAdd( aStruct,{"CODINV"	,aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("IN5_CODUSU"	);	aAdd( aStruct,{"CODUSU"	,aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("NNR_CODIGO"	);	aAdd( aStruct,{"ARMAZEM"	,aTam[03],aTam[01],aTam[02]} )
		aTam := TamSX3("BF_LOCALIZ"	);	aAdd( aStruct,{"ENDERE"	,aTam[03],aTam[01],aTam[02]} )
EndCase	


FWDBCreate(cArquivo,aStruct,"TOPCONN", .T. )

dbUseArea(.T., "TOPCONN", cArquivo , cArquivo, .T., .F.)
DBCreateIndex(cArquivo+"1",cIndex)
Set Index To (cArquivo+"1")
DBClearIndex()
dbCloseArea()

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} ESTXInsert
Cria tabela fisicamente no banco de dados

@author Bruno.Schmidt

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTXInsert(cArquivo,cQueryCPl,cAliasTB,aCpos)
Local nX := 0


cQuery := "INSERT INTO " + cArquivo +  " ( "

For nX := 1 to Len(aCpos[1])
	
	cQuery +=  aCpos[1][nX]
	If 	nX < Len(aCpos[1])
		cQuery +=","
	EndIf
Next nX

cQuery += " ) " + cQueryCPl

If  TcSqlExec(cQuery) <> 0
	FWWriteLog( cAliasTB, TCSQLError(), 1, .F.  )
	lRet:= .F.	
EndIf

Return .T.


//-----------------------------------------------------------------
/*/{Protheus.doc} ESTXVIS1
Cria tabela fisicamente no banco de dados

@author Bruno.Schmidt

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTXVIS1(cInvent,cAliasTB,lIn4)
Local aCpos	:= {}

//Visão 1 - Produto/Armazém/Lote/Endereço/Contagem
//-- Produto
cArquivo:= "V01N01I"+cInvent
cIndex:= "CODPRO"
		
//-- Preenchendo as tabelas novas
cQuery :=	" SELECT DISTINCT "
cQuery +=	" SB1.B1_COD CODPRO"
cQuery +=	" ,SB1.B1_DESC DESCPRO"
cQuery +=	" ,'0' STATUS"
cQuery +=	" ,'2' MANUAL"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERG")[1]	)	+"'	DIVERQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERC")[1]	)	+"'	DIVERC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAQ")[1]	)	+"'	FALTAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAC")[1]	)	+"'	FALTAC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAQ")[1]	)	+"'	SOBRAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAC")[1]	)	+"'	SOBRAC"
cQuery +=	" FROM " +RetSqlName(cAliasTB)+ " " + cAliasTB 

cQuery +=	" INNER JOIN " + RetSqlName("SB1")+ " SB1 "
cQuery +=	"   ON SB1.B1_COD = " + cAliastb + "." + cAliastb + "_CODPRO "
cQuery +=	"   AND SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery +=	"   AND SB1.D_E_L_E_T_ = '' "

cQuery +=	" WHERE SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery +=	" AND " + cAliastb + "." + cAliastb + "_CODINV " + " = '" +cInvent +"'"

If lIn4
	cQuery +=	" AND NOT EXISTS( SELECT 1 FROM " +  RetSqlName("IN4") + " "
	cQuery +=	" Where IN4_FILIAL = '"+xFilial("IN4")+"'"
	cQuery +=	" AND IN4_CODPRO = IN2.IN2_CODPRO)"
EndIf

AADD(aCpos,{"CODPRO","DESCPRO","STATUS","MANUAL","DIVERQ","DIVERC","FALTAQ","FALTAC","SOBRAQ","SOBRAC"})
ESTXInsert(cArquivo,cQuery,cAliasTB,aCpos)
aCpos :={}

//-- Armazem
cArquivo:= "V01N02I"+cInvent
cIndex:= "CODPRO+CODARM"

cQuery :=	" SELECT DISTINCT "
cQuery +=	" SB1.B1_COD CODPRO"
cQuery +=	" ,SB1.B1_DESC DESCPRO"
cQuery +=	" ,NNR.NNR_CODIGO CODARM"
cQuery +=	" ,NNR.NNR_DESCRI DESCARM"
cQuery +=	" ,'0' STATUS"
cQuery +=	" ,'2' MANUAL"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERG")[1]	)	+"'	DIVERQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERC")[1]	)	+"'	DIVERC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAQ")[1]	)	+"'	FALTAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAC")[1]	)	+"'	FALTAC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAQ")[1]	)	+"'	SOBRAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAC")[1]	)	+"'	SOBRAC"
cQuery +=	" FROM " +RetSqlName(cAliasTB)+ " " + cAliasTB 

cQuery +=	" INNER JOIN " +RetSqlName("SB1")+ " SB1 "
cQuery +=	"   ON SB1.B1_COD = " + cAliastb + "." + cAliastb + "_CODPRO "
cQuery +=	"   AND SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery +=	"   AND SB1.D_E_L_E_T_ = '' "

cQuery +=	" INNER JOIN " +RetSqlName("NNR")+ " NNR "
cQuery +=	"   ON NNR.NNR_CODIGO = " + cAliastb + "." + cAliastb + "_LOCAL "
cQuery +=	"   AND NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	"   AND NNR.D_E_L_E_T_ = '' "

cQuery +=	" WHERE SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
cQuery +=	" AND " + cAliastb + "." + cAliastb + "_CODINV = '" + cInvent +"'"

If lIn4
	cQuery +=	" AND NOT EXISTS( SELECT 1 FROM " +  RetSqlName("IN4") + " "
	cQuery +=	" Where AND IN4_FILIAL = '"+xFilial("IN4")+"'"
	cQuery +=	" AND IN4_CODPRO = IN2.IN2_CODPRO)"
EndIf

AADD(aCpos,{"CODPRO","DESCPRO","CODARM","DESCARM","STATUS","MANUAL","DIVERQ","DIVERC","FALTAQ","FALTAC","SOBRAQ","SOBRAC"})
ESTXInsert(cArquivo,cQuery,cAliasTB,aCpos)
aCpos :={}


//-- Endereço
cArquivo:= "V01N03I"+cInvent
cIndex:= "CODPRO+CODARM+ENDERECO+NSERIE"

cQuery :=	" SELECT DISTINCT "
cQuery +=	" SB1.B1_COD CODPRO"
cQuery +=	" ,SB1.B1_DESC DESCPRO"
cQuery +=	" ,NNR.NNR_CODIGO CODARM"
cQuery +=	" ,NNR.NNR_DESCRI DESCARM"
cQuery +=	" ,ISNULL(SBF.BF_LOCALIZ,'') ENDERECO "
cQuery +=	" ,ISNULL(SBF.BF_NUMSERI,'') NSERIE "
cQuery +=	" ,'0' STATUS"
cQuery +=	" ,'2' MANUAL"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERG")[1]	)	+"'	DIVERQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERC")[1]	)	+"'	DIVERC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAQ")[1]	)	+"'	FALTAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAC")[1]	)	+"'	FALTAC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAQ")[1]	)	+"'	SOBRAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAC")[1]	)	+"'	SOBRAC"
cQuery +=	" FROM " +RetSqlName(cAliasTB)+ " " + cAliasTB 

cQuery +=	" INNER JOIN " +RetSqlName("SB1")+ " SB1 "
cQuery +=	"   ON SB1.B1_COD = " + cAliastb + "." + cAliastb + "_CODPRO "
cQuery +=	"   AND SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery +=	"   AND SB1.D_E_L_E_T_ = '' "

cQuery +=	" INNER JOIN " +RetSqlName("NNR")+ " NNR "
cQuery +=	"   ON NNR.NNR_CODIGO = " + cAliastb + "." + cAliastb + "_LOCAL "
cQuery +=	"   AND NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	"   AND NNR.D_E_L_E_T_ = '' "

cQuery +=	" LEFT JOIN " +RetSqlName("SBF")+ " SBF "
cQuery +=	"   ON SB1.B1_COD = SBF.BF_PRODUTO AND NNR.NNR_CODIGO = SBF.BF_LOCAL "
cQuery +=	"   AND SBF.BF_FILIAL = '"+xFilial("SBF")+"'"
cQuery +=	"   AND SBF.D_E_L_E_T_ = '' "

cQuery +=	" WHERE SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
cQuery +=	" AND " + cAliastb + "." + cAliastb + "_CODINV = '" + cInvent +"'"

If lIn4
	cQuery +=	" AND NOT EXISTS( SELECT 1 FROM " +  RetSqlName("IN4") + " "
	cQuery +=	" Where AND IN4_FILIAL = '"+xFilial("IN4")+"'"
	cQuery +=	" AND IN4_CODPRO = IN2.IN2_CODPRO)"
EndIf

AADD(aCpos,{"CODPRO","DESCPRO","CODARM","DESCARM","ENDERECO","NSERIE","STATUS","MANUAL","DIVERQ","DIVERC","FALTAQ","FALTAC","SOBRAQ","SOBRAC"})
ESTXInsert(cArquivo,cQuery,cAliasTB,aCpos)
aCpos :={}


//-- Lote
cArquivo:= "V01N04I"+cInvent
cIndex:= "CODPRO+CODARM+ENDERECO+NSERIE+LOTE+SUBLOTE"

cQuery :=	" SELECT DISTINCT "
cQuery +=	" SB1.B1_COD CODPRO "
cQuery +=	" ,SB1.B1_DESC DESCPRO"
cQuery +=	" ,NNR.NNR_CODIGO CODARM"
cQuery +=	" ,NNR.NNR_DESCRI DESCARM
cQuery +=	" ,ISNULL(SB8.B8_LOTECTL,'') LOTE "
cQuery +=	" ,ISNULL(SB8.B8_NUMLOTE,'') SUBLOTE "
cQuery +=	" ,ISNULL(SBF.BF_LOCALIZ,'') ENDERECO "
cQuery +=	" ,ISNULL(SBF.BF_NUMSERI,'') NSERIE "
cQuery +=	" ,'0' STATUS"
cQuery +=	" ,'2' MANUAL"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERG")[1]	)	+"'	DIVERQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERC")[1]	)	+"'	DIVERC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAQ")[1]	)	+"'	FALTAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAC")[1]	)	+"'	FALTAC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAQ")[1]	)	+"'	SOBRAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAC")[1]	)	+"'	SOBRAC"
cQuery +=	" FROM " +RetSqlName(cAliasTB)+ " " + cAliasTB 

cQuery +=	" INNER JOIN " +RetSqlName("SB1")+ " SB1 "
cQuery +=	"   ON SB1.B1_COD = " + cAliastb + "." + cAliastb + "_CODPRO "
cQuery +=	"   AND SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery +=	"   AND SB1.D_E_L_E_T_ = '' "

cQuery +=	" INNER JOIN " +RetSqlName("NNR")+ " NNR "
cQuery +=	"   ON NNR.NNR_CODIGO = " + cAliastb + "." + cAliastb + "_LOCAL "
cQuery +=	"   AND NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	"   AND NNR.D_E_L_E_T_ = '' "

cQuery +=	" LEFT JOIN " +RetSqlName("SB8")+ " SB8 "
cQuery +=	"   ON SB1.B1_COD = SB8.B8_PRODUTO AND NNR.NNR_CODIGO = SB8.B8_LOCAL "
cQuery +=	"   AND SB8.B8_FILIAL = '"+xFilial("SB8")+"'"
cQuery +=	"   AND SB8.D_E_L_E_T_ = '' "

cQuery +=	" LEFT JOIN " +RetSqlName("SBF")+ " SBF "
cQuery +=	"   ON SB1.B1_COD = SBF.BF_PRODUTO AND NNR.NNR_CODIGO = SBF.BF_LOCAL "
cQuery +=	"   AND SBF.BF_FILIAL = '"+xFilial("SBF")+"'"
cQuery +=	"		AND ((SB8.B8_LOTECTL = SBF.BF_LOTECTL AND SB8.B8_NUMLOTE = SBF.BF_NUMLOTE) "
cQuery +=	"        	OR (SB8.B8_NUMLOTE IS NULL AND SB8.B8_LOTECTL IS NULL ) ) "
cQuery +=	"   AND SBF.D_E_L_E_T_ = '' "

cQuery +=	" WHERE SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
cQuery +=	" AND " + cAliastb + "." + cAliastb + "_CODINV = '" + cInvent +"'"

If lIn4
	cQuery +=	" AND NOT EXISTS( SELECT 1 FROM " +  RetSqlName("IN4") + " "
	cQuery +=	" Where AND IN4_FILIAL = '"+xFilial("IN4")+"'"
	cQuery +=	" AND IN4_CODPRO = IN2.IN2_CODPRO)"
EndIf

AADD(aCpos,{"CODPRO","DESCPRO","CODARM","DESCARM","LOTE","SUBLOTE","ENDERECO","NSERIE","STATUS","MANUAL","DIVERQ","DIVERC","FALTAQ","FALTAC","SOBRAQ","SOBRAC"})
ESTXInsert(cArquivo,cQuery,cAliasTB,aCpos)
aCpos :={}

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTXVIS2
Cria tabela fisicamente no banco de dados

@author Bruno.Schmidt

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTXVIS2(cInvent,cAliasTB,lIn4)
Local aCpos :={}
//Visão 2 - Armazém/Endereço/Produto/Lote/Contagem

//-- Armazem
cArquivo:= "V02N01I"+cInvent
cIndex:= "CODARM"

cQuery :=	" SELECT DISTINCT "
cQuery +=	" NNR.NNR_CODIGO CODARM"
cQuery +=	" ,NNR.NNR_DESCRI DESCARM"
cQuery +=	" ,'0' STATUS"
cQuery +=	" ,'2' MANUAL"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERG")[1]	)	+"'	DIVERQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERC")[1]	)	+"'	DIVERC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAQ")[1]	)	+"'	FALTAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAC")[1]	)	+"'	FALTAC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAQ")[1]	)	+"'	SOBRAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAC")[1]	)	+"'	SOBRAC"
cQuery +=	" FROM " +RetSqlName(cAliasTB)+ " " + cAliasTB 

cQuery +=	" INNER JOIN " +RetSqlName("NNR")+ " NNR "
cQuery +=	"   ON NNR.NNR_CODIGO = " + cAliastb + "." + cAliastb + "_LOCAL "
cQuery +=	"   AND NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	"   AND NNR.D_E_L_E_T_ = '' "

cQuery +=	" WHERE NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	" AND " + cAliastb + "." + cAliastb + "_CODINV = '" + cInvent +"'"

If lIn4
	cQuery +=	" AND NOT EXISTS( SELECT 1 FROM " +  RetSqlName("IN4") + " "
	cQuery +=	" Where AND IN4_FILIAL = '"+xFilial("IN4")+"'"
	cQuery +=	" AND IN4_CODPRO = IN2.IN2_CODPRO)"
EndIf

AADD(aCpos,{"CODARM","DESCARM","STATUS","MANUAL","DIVERQ","DIVERC","FALTAQ","FALTAC","SOBRAQ","SOBRAC"})
ESTXInsert(cArquivo,cQuery,cAliasTB,aCpos)
aCpos :={}


//-- Endereço
cArquivo:= "V02N02I"+cInvent
cIndex:= "CODARM+ENDERECO"

cQuery :=	" SELECT DISTINCT "
cQuery +=	" NNR.NNR_CODIGO CODARM"
cQuery +=	" ,NNR.NNR_DESCRI DESCARM"
cQuery +=	" ,ISNULL(SBF.BF_LOCALIZ,'') ENDERECO "
cQuery +=	" ,ISNULL(SBF.BF_NUMSERI,'') NSERIE "
cQuery +=	" ,'0' STATUS"
cQuery +=	" ,'2' MANUAL"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERG")[1]	)	+"'	DIVERQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERC")[1]	)	+"'	DIVERC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAQ")[1]	)	+"'	FALTAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAC")[1]	)	+"'	FALTAC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAQ")[1]	)	+"'	SOBRAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAC")[1]	)	+"'	SOBRAC"
cQuery +=	" FROM " +RetSqlName(cAliasTB)+ " " + cAliasTB 

cQuery +=	" INNER JOIN " +RetSqlName("NNR")+ " NNR "
cQuery +=	"   ON NNR.NNR_CODIGO = " + cAliastb + "." + cAliastb + "_LOCAL "
cQuery +=	"   AND NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	"   AND NNR.D_E_L_E_T_ = '' "

cQuery +=	" LEFT JOIN " +RetSqlName("SBF")+ " SBF "
cQuery +=	"   ON NNR.NNR_CODIGO = SBF.BF_LOCAL "
cQuery +=	"   AND SBF.BF_FILIAL = '"+xFilial("SBF")+"'"
cQuery +=	"   AND SBF.D_E_L_E_T_ = '' "

cQuery +=	" WHERE NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	" AND " + cAliastb + "." + cAliastb + "_CODINV = '" + cInvent +"'"

If lIn4
	cQuery +=	" AND NOT EXISTS( SELECT 1 FROM " +  RetSqlName("IN4") + " "
	cQuery +=	" Where AND IN4_FILIAL = '"+xFilial("IN4")+"'"
	cQuery +=	" AND IN4_CODPRO = IN2.IN2_CODPRO)"
EndIf

AADD(aCpos,{"CODARM","DESCARM","ENDERECO","NSERIE","STATUS","MANUAL","DIVERQ","DIVERC","FALTAQ","FALTAC","SOBRAQ","SOBRAC"})
ESTXInsert(cArquivo,cQuery,cAliasTB,aCpos)
aCpos :={}


//-- Produto
cArquivo:= "V02N03I"+cInvent
cIndex:= "CODARM+ENDERECO+CODPRO"

cQuery :=	" SELECT DISTINCT "
cQuery +=	" NNR.NNR_CODIGO CODARM"
cQuery +=	" ,NNR.NNR_DESCRI DESCARM"
cQuery +=	" ,ISNULL(SBF.BF_LOCALIZ,'') ENDERECO "
cQuery +=	" ,ISNULL(SBF.BF_NUMSERI,'') NSERIE "
cQuery +=	" ,SB1.B1_COD CODPRO "
cQuery +=	" ,SB1.B1_DESC DESCPRO"
cQuery +=	" ,'0' STATUS"
cQuery +=	" ,'2' MANUAL"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERG")[1]	)	+"'	DIVERQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERC")[1]	)	+"'	DIVERC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAQ")[1]	)	+"'	FALTAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAC")[1]	)	+"'	FALTAC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAQ")[1]	)	+"'	SOBRAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAC")[1]	)	+"'	SOBRAC"
cQuery +=	" FROM " +RetSqlName(cAliasTB)+ " " + cAliasTB 

cQuery +=	" INNER JOIN " +RetSqlName("NNR")+ " NNR "
cQuery +=	"   ON NNR.NNR_CODIGO = " + cAliastb + "." + cAliastb + "_LOCAL "
cQuery +=	"   AND NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	"   AND NNR.D_E_L_E_T_ = '' "

cQuery +=	" LEFT JOIN " +RetSqlName("SBF")+ " SBF "
cQuery +=	"   ON NNR.NNR_CODIGO = SBF.BF_LOCAL "
cQuery +=	"   AND SBF.BF_FILIAL = '"+xFilial("SBF")+"'"
cQuery +=	"   AND SBF.D_E_L_E_T_ = '' "

cQuery +=	" INNER JOIN " +RetSqlName("SB1")+ " SB1 "
cQuery +=	"   ON SB1.B1_COD = " + cAliastb + "." + cAliastb + "_CODPRO "
cQuery +=	"   AND SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery +=	"   AND SB1.D_E_L_E_T_ = '' "

cQuery +=	" WHERE NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	" AND " + cAliastb + "." + cAliastb + "_CODINV = '" + cInvent +"'"

If lIn4
	cQuery +=	" AND NOT EXISTS( SELECT 1 FROM " +  RetSqlName("IN4") + " "
	cQuery +=	" Where AND IN4_FILIAL = '"+xFilial("IN4")+"'"
	cQuery +=	" AND IN4_CODPRO = IN2.IN2_CODPRO)"
EndIf

AADD(aCpos,{"CODARM","DESCARM","ENDERECO","NSERIE","CODPRO","DESCPRO","STATUS","MANUAL","DIVERQ","DIVERC","FALTAQ","FALTAC","SOBRAQ","SOBRAC"})
ESTXInsert(cArquivo,cQuery,cAliasTB,aCpos)
aCpos :={}


//-- Lote
cArquivo:= "V02N04I"+cInvent
cIndex:= "CODARM+ENDERECO+CODPRO+LOTE+SUBLOTE"

cQuery :=	" SELECT DISTINCT "
cQuery +=	" NNR.NNR_CODIGO CODARM"
cQuery +=	" ,NNR.NNR_DESCRI DESCARM
cQuery +=	" ,ISNULL(SBF.BF_LOCALIZ,'') ENDERECO "
cQuery +=	" ,ISNULL(SBF.BF_NUMSERI,'') NSERIE "
cQuery +=	" ,SB1.B1_COD CODPRO "
cQuery +=	" ,SB1.B1_DESC DESCPRO"
cQuery +=	" ,ISNULL(SB8.B8_LOTECTL,'') LOTE "
cQuery +=	" ,ISNULL(SB8.B8_NUMLOTE,'') SUBLOTE "
cQuery +=	" ,'0' STATUS"
cQuery +=	" ,'2' MANUAL"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERG")[1]	)	+"'	DIVERQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_DIVERC")[1]	)	+"'	DIVERC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAQ")[1]	)	+"'	FALTAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_FALTAC")[1]	)	+"'	FALTAC"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAQ")[1]	)	+"'	SOBRAQ"
cQuery +=	" ,'" + PadL("0", TamSX3("IN4_SOBRAC")[1]	)	+"'	SOBRAC"
cQuery +=	" FROM " +RetSqlName(cAliasTB)+ " " + cAliasTB 

cQuery +=	" INNER JOIN " +RetSqlName("NNR")+ " NNR "
cQuery +=	"   ON NNR.NNR_CODIGO = " + cAliastb + "." + cAliastb + "_LOCAL "
cQuery +=	"   AND NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	"   AND NNR.D_E_L_E_T_ = '' "

cQuery +=	" INNER JOIN " +RetSqlName("SB1")+ " SB1 "
cQuery +=	"   ON SB1.B1_COD = " + cAliastb + "." + cAliastb + "_CODPRO "
cQuery +=	"   AND SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery +=	"   AND SB1.D_E_L_E_T_ = '' "

cQuery +=	" LEFT JOIN " +RetSqlName("SB8")+ " SB8 "
cQuery +=	"   ON SB1.B1_COD = SB8.B8_PRODUTO AND NNR.NNR_CODIGO = SB8.B8_LOCAL "
cQuery +=	"   AND SB8.B8_FILIAL = '"+xFilial("SB8")+"'"
cQuery +=	"   AND SB8.D_E_L_E_T_ = '' "

cQuery +=	" LEFT JOIN " +RetSqlName("SBF")+ " SBF "
cQuery +=	"   ON SB1.B1_COD = SBF.BF_PRODUTO AND NNR.NNR_CODIGO = SBF.BF_LOCAL "
cQuery +=	"   AND SBF.BF_FILIAL = '"+xFilial("SBF")+"'"
cQuery +=	"		AND ((SB8.B8_LOTECTL = SBF.BF_LOTECTL AND SB8.B8_NUMLOTE = SBF.BF_NUMLOTE) "
cQuery +=	"        	OR (SB8.B8_NUMLOTE IS NULL AND SB8.B8_LOTECTL IS NULL ) ) "
cQuery +=	"   AND SBF.D_E_L_E_T_ = '' "

cQuery +=	" WHERE NNR.NNR_FILIAL = '"+xFilial("NNR")+"'"
cQuery +=	" AND " + cAliastb + "." + cAliastb + "_CODINV = '" + cInvent +"'"

If lIn4
	cQuery +=	" AND NOT EXISTS( SELECT 1 FROM " +  RetSqlName("IN4") + " "
	cQuery +=	" Where AND IN4_FILIAL = '"+xFilial("IN4")+"'"
	cQuery +=	" AND IN4_CODPRO = IN2.IN2_CODPRO)"
EndIf

AADD(aCpos,{"CODARM","DESCARM","ENDERECO","NSERIE","CODPRO","DESCPRO","LOTE","SUBLOTE","STATUS","MANUAL","DIVERQ","DIVERC","FALTAQ","FALTAC","SOBRAQ","SOBRAC"})
ESTXInsert(cArquivo,cQuery,cAliasTB,aCpos)
aCpos :={}

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTXMTQRY

@author Bruno.Schmidt

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTXMTQRY(nOper,nNivels,oInvent)
Local cInvent	:= INF->INF_CODINV
Local cSituac	:= INF->INF_SITUAC
Local nx 		:= 0
Local nVisions:= 0
Local nLevels	:= 0
Local lFilho := .F.
Local aChaveIN := {}

Static cChave := ""


Default nNivels := 0
aVisao := oInvent:GetVisions()

If nNivels == 0
	oInvent := InventoryVision():New()
	oInvent:SetVision("001")
	oInvent:SetInventory(cInvent)
	oInvent:Activate()
	nLevels := Len(oInvent:alevels) -1
	nVisions	:= Len(oInvent:aVisions) 
Else
	nLevels := nNivels
EndIf

// Verificar se registros é unico no nivel
lFilho := ESTXEXTREG(nNivels,oInvent,@aChaveIN)
	
If !lFilho
	For nX:=1 To (nNivels - nX)
		lFilho := ESTXEXTREG(nNivels - nX,oInvent,@aChaveIN)
		If lFilho .or. (nNivels - nX) == 1
			ESTDELTEMP(nNivels - nX,Len(oInvent:alevels) -1,cInvent,nVisions)
			Exit
		EndIf
	Next nX
EndIf

If !lFilho
	If nNivels == 1
		ESTDELTEMP(nNivels,Len(oInvent:alevels) -1,cInvent)
	EndIf
	// Grava IN2 e IN4
	ESTIN2IN4(nOper,cInvent,oInvent,aChaveIN,cSituac)
Else
	ESTIN2IN4(nOper,cInvent,oInvent,aChaveIN,cSituac,.F.)
EndIf

oInvent:DeActivate()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTXEXTREG
Função que retorna se existe um unico registro na visao
@author Bruno.Schmidt

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTXEXTREG(nNivels,oInvent,aChaveIN)
Local cQuery	:= ""
Local cInvent	:= INF->INF_CODINV
Local nx 		:= 0
Local ny 		:= 0  
Local nLevels	:= 0
Local aRelFields	:= {}
Local cAliasREG := GetNextAlias()
Local lRet := .F.
aChaveIN := {}

cQuery := "SELECT COUNT(*) QTD FROM V01N0" + Alltrim(str(nNivels))+ "I"  + cInvent
cWhere	:= " WHERE "
For nX:=1 To nNivels //-- Percorre os niveis anteriores
	If nX >1
		cWhere += " AND "
	EndIf
	cTableOri:= oInvent:GetTable(nX) //-- Pega o nivel anterior para gravar a chave
	aRelFields	:= oInvent:GetFilterFields(nX) //-- Pega campos chave
 
	For nY := 1 to Len(aRelFields)
		If nY > 1
			cWhere += " AND "
		EndIf
		cWhere  += (cTableOri)-> (aRelFields[nY,2])+ " = '" + (cTableOri)->&(aRelFields[nY,2]) + "'"
		AADD(aChaveIN,{(cTableOri)-> (aRelFields[nY,2]),(cTableOri)->&(aRelFields[nY,2])})
	Next nY
Next nX

cQuery := ChangeQuery((cQuery + cWhere))
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasREG)

cChave := cWhere

If (cAliasREG)->QTD > 1
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTDELTEMP
Função que retorna se existe um unico registro na visao
@author Bruno.Schmidt

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTDELTEMP(nNivelAtu,nNivels,cInvent,nVisionAtu,nVisions)
Local cQuery := ""
Local nX		:= 0
Local nY		:= 0

Default nVisions := 2 //Atualizar esse valor de acordo com a quantidade de visões padrão
Default nVisionAtu := 1 //Visão atual

For nY := nVisionAtu To nVisions //Utilizando o Default irá percorrer da primeira visão (1) até a última visão disponível (2)
	For nX :=1 To nNivels 
	
		cQuery := "DELETE FROM V0" + Alltrim(str(nY))+ "N0" + Alltrim(str(nNivelAtu++))+ "I"  + cInvent
		//cChave é Static, atualizar de acordo com a chave do nível
		cQuery +=	cChave

		If TCSQLEXEC(cQuery) < 0
			Help( ,, 'ESTDELTEMP',, 'Erro durante a Atualização das tabelas temporárias ' + TCSQLError() +'  ', 1, 0 )
		EndIf
	Next nX
Next nY

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTIN2IN4
Função que deleta / Insere / Exclui  In2 e In4
@author Bruno.Schmidt

nOper -  Indica a operação a ser executada 
					1 -  Inclusão
					2 - Deleção
					3 -  Alterar
cInvent -  Numero do Inventário
oInvent -  Objeto do Inventário
aChaveIN -  Array que contem os campos e os dados para o Where 
cSituac -  Informa a Situação do Inventário
lIn2 - Se gera In2 

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTIN2IN4(nOper,cInvent,oInvent,aChaveIN,cSituac,lIn2,cUpdate)
Local nY :=0
Local aCpos :={}

Local cQueryIn2 := "1"

Default lIn2 		:= .T.
Default cSituac 	:= "01"
Default cUpdate	:= "00"	

Do Case
	Case nOper == 5
	
		IF lIn2
			cQueryIn2 := "DELETE FROM " + RetSqlName('IN2') + "  WHERE  IN2_CODINV = '" + cInvent + "'" + " AND "
			cQueryIn2 += ESTXWHERE(aChaveIN,oInvent,'IN2')
					
			If TCSQLEXEC(cQueryIn2) < 0
				Help( ,, 'Help',, 'Erro durante a Atualização das tabelas temporárias ' + TCSQLError() +'  ', 1, 0 )
			EndIf
		EndIf
		
		If cSituac == '02'
			cQueryIn2 := "DELETE FROM " + RetSqlName('IN4') + "  WHERE  IN4_CODINV = '" + cInvent + "'" + " AND "
			cQueryIn2 += ESTXWHERE(aChaveIN,oInvent)
			
			If TCSQLEXEC(cQueryIn2) < 0
				Help( ,, 'Help',, 'Erro durante a Atualização das tabelas temporárias ' + TCSQLError() +'  ', 1, 0 )
			EndIf
		EndIf
		
	Case nOper == 1
		IF lIn2
			// Chamada a Query para atualizar a In2 Conforme os filtros da query 
			A001GerIn2(.T.,,,@CQUERYIN2)
			AADD(aCpos,{'IN2_FILIAL','IN2_CODINV','IN2_DTREFE','IN2_CODPRO','IN2_LOCAL','IN2_LOTECT','IN2_NUMLOT','IN2_LOCALI','IN2_NUMSER'})
			ESTXInsert( RetSqlName('IN2'),CQUERYIN2,RetSqlName('IN2'),aCpos)
		EndIf
		
		If cSituac == '02' 
			If MsgYesNo( "Deseja gerar contagens para os itens incluídos conforme a equipe do inventário? ", "Atenção" )
				AADD(aCpos,{'IN4_FILIAL','IN4_CODINV','IN4_DTREFE','IN4_CODPRO','IN4_LOCAL','IN4_LOTECT','IN4_NUMLOT','IN4_LOCALI','IN4_NUMSER'})
				ESTXInsert( RetSqlName('IN4'),CQUERYIN2,RetSqlName('IN4'),aCpos)
				Est03OpIn4(cInvent)
			Else
				ESTIN2IN4(MODEL_OPERATION_UPDATE,cInvent,oInvent,aChaveIN)
			EndIf
		EndIf
		
	Case nOper == 3
		cQueryIn2 := "UPDATE " + RetSQLName("IN2")+ " SET IN2_SITUAC = '" + cUpdate + "'  WHERE  IN2_CODINV = '" + cInvent + "' AND "
		cQueryIn2 += " IN2_FILIAL = '"	+	aChaveIN[7][2]	+ "' AND IN2_CODINV = '"	+  aChaveIN[8][2]	+ "'" 
		cQueryIn2 += " AND IN2_DTREFE = '"		+	Dtos(aChaveIN[9][2])	+ "' AND IN2_CODPRO = '"	+	aChaveIN[1][2]+ "'"   
		cQueryIn2 += " AND IN2_LOCAL = '"		+	aChaveIN[2][2]	+ "' AND IN2_LOTECT = '"	+  aChaveIN[5][2]	+ "'"
		cQueryIn2 += " AND IN2_NUMLOT = '"		+	aChaveIN[6][2]	+ "' AND IN2_LOCALI = '"	+  aChaveIN[3][2]	+ "'"
		cQueryIn2 += " AND IN2_NUMSER = '" 	+	aChaveIN[4][2] + "'"
		
		If TCSQLEXEC(cQueryIn2) < 0
			Help( ,, 'Help',, 'Erro durante a Atualização das tabelas temporárias ' + TCSQLError() +'  ', 1, 0 )
		EndIf
		
Endcase

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTXWHERE
Função que retorna se existe um unico registro na visao
@author Bruno.Schmidt

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTXWHERE(aChaveIN,oInvent,cTpAlias)
Local cQueryIn2 := ""
Local nY := ""

For nY:= 1 To Len(aChaveIN)
	If nY > 1
		cQueryIn2 += " AND "
	EndIf
	cQueryIn2 += oInvent:GetWhereSQL(aChaveIN[ny][1],cTpAlias) + " = '" + aChaveIN[ny][2] + "' "
Next nY 

Return cQueryIn2

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTSTTEMP
Função que retorna se existe um unico registro na visao
@author Bruno.Schmidt

@since  03/03/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTSTTEMP(oInvent,cInvent,nNivels,nNivelAtu,aChaveIN,cTpAlias)
Local nX := 0
Local cQuery := ""
Local aRelFields := {}
Local nY := 0
Local nW := 0

For nX:=1 To nNivels 
	cQuery := "UPDATE V01N0" + Alltrim(str(nNivelAtu++))+ "I"  + cInvent + " SET STATUS = '2'  WHERE " 
	
	aAux := oInvent:GetFilterFields(nX)
	
	If len(aAux) > 1
		For nY := 1 to Len(aAux)
			AADD(aRelFields,{aAux[nY]})
		Next nY
	Else
		AADD(aRelFields,oInvent:GetFilterFields(nX)) //-- Pega campos chave
	EndIf
 	
	For nY := 1 to Len(aRelFields)
		If nY > 1
			cQuery += " AND "
		EndIf
		For nW := 1 to Len(aRelFields[nY])
			If nW > 1
				cQuery += " AND "
			EndIf
			cQuery +=	oInvent:GetWhereSQL(aRelFields[ny][nW][1],cTpAlias) + " = '" + aChaveIN[nY][2] + "' "
		Next nW
	Next nY
	aAux := {}

	If TCSQLEXEC(cQuery) < 0
		Help( ,, 'Help',, 'Erro durante a Atualização das tabelas temporárias ' + TCSQLError() +'  ', 1, 0 )
	EndIf
Next nX

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTQntCont
Função de gatilho da quantidade contada para falta e sobra
	
	cOper = 'S' - Sobra
	cOper = 'F' - Falta

@author Flavio Lopes Rasta
@since  16/03/2016
@version 11.80
@return cCusto
/*/
//-------------------------------------------------------------------
Function ESTQntCont(cOper)
Local oModel	:= FwModelActive()
Local oModelIN4	:= Nil
Local nQtd		:= 0

If oModel:GetId() == "ESTA003"
	oModelIN4	:= oModel:GetModel("IN4DETAIL")
ElseIf oModel:GetId() == "ESTA004"
	oModelIN4	:= oModel:GetId() == "IN4MASTER"
Endif

nQtd := oModelIN4:GetValue('IN4_DIVERG')

If (nQtd == 0) .Or. (cOper == 'F' .And. Positivo(nQtd)) .Or. (cOper == 'S' .And. !Positivo(nQtd))
	nQtd := 0 	
Endif	


Return Abs(nQtd)

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTCusSB2
Função que retorna o custo do produto de acordo com as operações de
inventário: 
	cOper = 'S' - Sobra
	cOper = 'F' - Falta

@author Flavio Lopes Rasta
@since  16/03/2016
@version 11.80
@return cCusto
/*/
//-------------------------------------------------------------------
Function ESTCusSB2(cProduto,cArmazem,cOper)
Local oModel	:= FwModelActive()
Local oModelIN4	:= Nil
Local nQtdDiv	:= 0
Local nCusto	:= 0
Local lPositivo	:= .T.
Local lModel		:= ValType( oModel) <> "U"

If lModel
	If oModel:GetId() == "ESTA003" 
	oModelIN4	:= oModel:GetModel("IN4DETAIL")
	ElseIf oModel:GetId() == "ESTA004"
	oModelIN4	:= oModel:GetModel("IN4MASTER")
	Endif
EndIf

//Se não existir modelo, pega o posicionado
If IsInCallStack("EstAtuIn4C")  .Or. !lModel
	nQtdDiv	:= IN4->IN4_DIVERG
Else
	nQtdDiv	:= oModelIN4:GetValue('IN4_DIVERG')
EndIf

lPositivo := IIF(nQtdDiv < 0,.F.,.T.)

If (nQtdDiv <> 0) .And. ((cOper == 'F' .And. !lPositivo) .Or. (cOper == 'S' .And. lPositivo))
	If SB2->(DbSeek( xFilial('SB2') + cProduto + cArmazem )) 
		nCusto := nQtdDiv * SB2->B2_CM1 
	EndIf	
Endif	


Return Abs(nCusto)		
	                                                          		
//-------------------------------------------------------------------
/*/{Protheus.doc} 
Função que atualiza sobras e faltas das tabelas temporárias do 
inventário

@author Flavio Lopes Rasta
@since  17/03/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------
Function EstAtuSF(cCodInv,aChavNivel)	
Local nX			:= 1
Local nY			:= 1
Local nZ			:= 1
Local nW			:= 1
Local nVis			:= 0
Local nLevels		:= 0
Local cQuery		:= ""
Local cWhereCon		:= ""
Local cWhereGrv		:= ""
Local cAliasTMP	:= ""
Local oInvent		:= InventoryVision():New()
Local aRelFields 	:= {}

nVis := Len(oInvent:aVisions)

For nW := 1 To nVis
	
	//Retorna os níveis das visões
	oInvent:SetVision("00" + Alltrim(Str(nW)))
	oInvent:SetInventory(cCodInv)
	oInvent:OpenArea(.F.)
	oInvent:Activate()
	nLevels := Len(oInvent:alevels) -1

	For nX:=1 To nLevels

		cWhereCon	:= ""
		cWhereGrv	:= ""
		
		cAliasTMP := GetNextAlias()
		
		cQuery := " SELECT " 
		cQuery += " 	SUM(IN4_DIVERG)DIVERQ, "
		cQuery += " 	SUM(IN4_DIVERC)DIVERC, "
		cQuery += " 	SUM(IN4_FALTAQ)FALTAQ, "
		cQuery += " 	SUM(IN4_FALTAC)FALTAC, "
		cQuery += " 	SUM(IN4_SOBRAQ)SOBRAQ, " 
		cQuery += " 	SUM(IN4_SOBRAC)SOBRAC "
		cQuery += " FROM "+ RetSqlName("IN4") +" "
		cQuery += " WHERE "
		cQuery += "		IN4_CODINV = '" + cCodInv +"' AND "
		
		aAux := oInvent:GetFilterFields(nX)
		
		If len(aAux) > 1
			For nY := 1 to Len(aAux)
				AADD(aRelFields,{aAux[nY]})
			Next nY
		Else
			AADD(aRelFields,oInvent:GetFilterFields(nX)) //-- Pega campos chave
		EndIf
		
		For nY := 1 to Len(aRelFields)
			If nY > 1
				cWhereCon	+= " AND "
				cWhereGrv	+= " AND "
			EndIf
			For nZ := 1 to Len(aRelFields[nY])
				If at(aRelFields[nY][nZ][1],cWhereCon) == 0
					If nZ > 1
						cWhereCon	+= " AND "
						cWhereGrv	+= " AND "
					EndIf
					
					cWhereCon	+= aRelFields[nY][nZ][1] + " = '" + aChavNivel[nY][2] + "' "
					cWhereGrv	+= oInvent:GetWhereSQL(aRelFields[nY][nZ][1],'IN4') + " = '" + aChavNivel[nY][2] + "' "
				EndIf
			Next nZ
		Next nY
		aAux := {}
		aRelFields := {}
		
		cQuery += cWhereCon
		
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery) , cAliasTMP , .T., .F.)
		
		cQuery := " UPDATE V0" + Alltrim(str(nW))+ "N0" + Alltrim(str(nX))+ "I"  + cCodInv + " SET  "
		cQuery += " DIVERQ = '"+ PadL(AllTrim(STR((cAliasTMP)->DIVERQ)),TamSX3("IN4_DIVERG")[1]) +"', "
		cQuery += " DIVERC = '"+ PadL(AllTrim(STR((cAliasTMP)->DIVERC)),TamSX3("IN4_DIVERC")[1]) +"', "
		cQuery += " FALTAQ = '"+ PadL(AllTrim(STR((cAliasTMP)->FALTAQ)),TamSX3("IN4_FALTAQ")[1]) +"', "
		cQuery += " FALTAC = '"+ PadL(AllTrim(STR((cAliasTMP)->SOBRAQ)),TamSX3("IN4_FALTAC")[1]) +"', "
		cQuery += " SOBRAQ = '"+ PadL(AllTrim(STR((cAliasTMP)->SOBRAQ)),TamSX3("IN4_SOBRAQ")[1]) +"', "
		cQuery += " SOBRAC = '"+ PadL(AllTrim(STR((cAliasTMP)->SOBRAC)),TamSX3("IN4_SOBRAC")[1]) +"' "
		cQuery += " WHERE "
		cQuery += cWhereGrv
		
		If TCSQLEXEC(cQuery) < 0
			Aviso("Erro SQL",'Erro durante a Atualização das tabelas temporárias ' + TCSQLError(),{"OK"},3)
			//Help( ,, 'Help',, 'Erro durante a Atualização das tabelas temporárias ' + TCSQLError() +'  ', 1, 0 )
		EndIf
		
		(cAliasTMP)->(DbCloseArea())
	Next nX
	
	oInvent:DeActivate()
	
Next nW

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} 
Função que atualiza sobras e faltas das tabelas temporárias do 
inventário

S - Valor total das Sobras
F - Valor total das faltas
T- Total de Contagens

@author Bruno Schmidt
@since  04/04/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------
Function EstCalCus(cCodInv)	
Local cAliasCus	:= GetNextAlias()
Local aValor		:= {}

cQuery := "SELECT COUNT(*) TOTAL, (Select COUNT(*) "  
cQuery += " FROM " +RetSqlName('IN4')+ " Where IN4_CONTOK = '01'
cQuery += " AND IN4_CODINV = '" + cCodInv + "' AND IN4_FILIAL = '"+xFilial("IN4")+ "' AND D_E_L_E_T_ = '') CONTADO, "
cQuery += " SUM(IN4_SOBRAC) SOBRA, SUM(IN4_FALTAC) FALTA FROM " +   RetSqlName('IN4')
cQuery += " WHERE IN4_CODINV = '" + cCodInv + "' AND IN4_FILIAL = '"+xFilial("IN4")+"'"
cQuery +=	" AND D_E_L_E_T_ = '' "

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCus, .T., .T. )

AADD(aValor,(cAliasCus)->TOTAL)
AADD(aValor,(cAliasCus)->CONTADO)
AADD(aValor,(cAliasCus)->SOBRA)
AADD(aValor,(cAliasCus)->FALTA)

Return aValor	

//-------------------------------------------------------------------
/*/{Protheus.doc} EstCalPor
Função que atualiza sobras e faltas das tabelas temporárias do 
inventário

@author Bruno Schmidt
@since  04/04/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------
Function EstCalPor(aValor)	
Local nValor := 0

nCalcTot	:= aValor[1]	
nCalcCont	:= aValor[2]

If nCalcCont > 0
	nValor := ((nCalcCont * 100) / nCalcTot) 
EndIf

Return nValor	

//-------------------------------------------------------------------
/*/{Protheus.doc} EstDropTmp
Dropa todas as tabelas temporárias das visões

@author jose.eulalio
@since  09/04/2016
@version 11.80
@return Nil
/*/
//-------------------------------------------------------------------
Function EstDropTmp(cInvent)
Local oInvent := Nil
Local nLevels	:= 0
Local nX		:= 0
Local nY		:= 0
Local nVis		:= 0

Default cInvent	:= ""

//Retorna as visões
oInvent 	:= InventoryVision():New()
nVis		:= Len(oInvent:aVisions)
				
//Dropa tabelas de visões
For nX := 1 To nVis
	
	//Retorna os níveis das visões
	oInvent:SetVision("00" + AllTrim(Str(nX)))
	oInvent:SetInventory(cInvent)
	oInvent:OpenArea(.F.)
	oInvent:Activate()
	nLevels := Len(oInvent:alevels) -1
					
	For nY := 1 To nLevels
		cQuery := "DROP TABLE V0" + Alltrim(str(nX))+ "N0" + Alltrim(str(nY))+ "I"  + cInvent
		lRet := !(TCSQLEXEC(cQuery) < 0)
		
		//sai do laço menor
		If !lRet
			Exit
		EndIf
		
	Next
	
	oInvent:DeActivate()
	
	//sai do laço maior
	If !lRet
		Exit
	EndIf

Next nX

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} EstPesqDC7
Pesquisa total de DC7 atraves do campo DC7_POSIC

@since  04/04/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------
Function EstPesqDC7(cCodCfg,cSequencia)
Local nTamPosic	:= 0
Local nTamSeq		:= 0

DC7->(dbSetOrder(1)) //-- DC7_FILIAL+DC7_CODCFG+DC7_SEQUEN 
If DC7->(dbSeek(xFilial("DC7")+cCodCfg))
	While !DC7->(EOF()) .And. DC7->(DC7_FILIAL+DC7_CODCFG) == xFilial("DC7")+cCodCfg
		nTamPosic += DC7->DC7_POSIC
		If cSequencia > DC7->DC7_SEQUEN
			nTamSeq += DC7->DC7_POSIC
		EndIf
		DC7->(dbSkip())
	EndDo

EndIf

If Empty(nTamSeq)
	nTamSeq := 1
EndIf

Return {nTamPosic,nTamSeq}

//-------------------------------------------------------------------
/*/{Protheus.doc} EstVlNewInv
Valida novo inventário para verificar se os itens gerados já estão sendo inventariados

@author jose.eulalio
@since  09/04/2016
@version 11.80
@return Nil
/*/
//-------------------------------------------------------------------
Function EstVlNewInv(cInvent)
Local cQuery		:= ""
Local cInvAux		:= ""
Local cTableOri	:= ""
Local cAliasIN	:= GetNextAlias()
Local nVisions	:= 0
Local nLevels		:= 0
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 0
Local nOperDel	:= 5
Local aChave		:= {}
Local aRelFields	:= {}
Local oInvent

cQuery :=  " SELECT " 
cQuery +=  "	INF.INF_CODINV, "
cQuery +=  "	INF.INF_SITUAC, "
cQuery +=  "	IN2.IN2_CODPRO, "
cQuery +=  "	IN2.IN2_LOCAL, "
cQuery +=  "	IN2.IN2_LOCALI, "
cQuery +=  "	IN2.IN2_LOTECT, "
cQuery +=  "	IN2.IN2_NUMSER, "
cQuery +=  "	IN2.IN2_NUMLOT "
cQuery +=  " FROM " + RetSqlName("INF") + " INF " 
cQuery +=  " JOIN " + RetSqlName("IN2") + " IN2 "
cQuery +=  " ON "
cQuery +=  " 	INF.INF_CODINV = IN2.IN2_CODINV "
cQuery +=  " WHERE "
cQuery +=  " 	IN2.IN2_CODINV <> '" + cInvent + "' AND "
cQuery +=  " 	INF.INF_SITUAC IN ('00','01','02') AND " 
cQuery +=  " 	IN2.IN2_CODPRO IN (SELECT IN2A.IN2_CODPRO FROM " + RetSqlName("IN2") + " IN2A WHERE IN2_CODINV = '" + cInvent + "' AND IN2A.D_E_L_E_T_ = '') AND "
cQuery +=  "	INF.D_E_L_E_T_ = '' AND "
cQuery +=  "	IN2.D_E_L_E_T_ = '' "

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN, .T., .T. )

While !(cAliasIN)->(EOF())
	cInvAux :=  (cAliasIN)->INF_CODINV
	aChave := {}

	AADD(aChave,{'IN2_CODPRO'	,(cAliasIN)->IN2_CODPRO	})
	AADD(aChave,{'IN2_LOCAL'		,(cAliasIN)->IN2_LOCAL	})
	AADD(aChave,{'IN2_LOCALI'	,(cAliasIN)->IN2_LOCALI	})
	AADD(aChave,{'IN2_NUMSER'	,(cAliasIN)->IN2_NUMSER	})
	AADD(aChave,{'IN2_LOTECT'	,(cAliasIN)->IN2_LOTECT	})
	AADD(aChave,{'IN2_NUMLOT'	,(cAliasIN)->IN2_NUMLOT	})
	
	//Instancia visão
	oInvent 	:= InventoryVision():New()
	oInvent:SetVision("001")
	oInvent:SetInventory(cInvAux)
	oInvent:Activate()
	nVisions	:= Len(oInvent:aVisions)
	
	//Deleta itens da IN4 e IN2
	ESTIN2IN4(nOperDel,cInvAux,oInvent,aChave,,,,'3')
	
	//Percorre os níveis para deletar os itens das tabelas temporárias
	For nY := 1 To nVisions
		
		//Instancia novamente de acordo com a visão
		oInvent:DeActivate()
		oInvent:SetVision("00" + Alltrim(Str(nY)))
		oInvent:SetInventory(cInvAux)
		oInvent:OpenArea(.F.)
		oInvent:Activate()
		nLevels	:= Len(oInvent:alevels) - 1
		
		For nX := 1 To nLevels
			
			cTableOri:= oInvent:GetTable(nX) //-- Pega o nivel anterior para gravar a chave
			aRelFields	:= oInvent:GetFilterFields(nX)
			
			If nX > 1
				cChave += " AND "
			Else
				cChave := " WHERE "
			EndIf
			
			For nZ := 1 to Len(aRelFields)
				If nZ > 1
					cChave += " AND "
				EndIf
				cChave += aRelFields[nZ][2] + " = '" + (cAliasIN)->&(StrTran(aRelFields[nZ][1],"4","2")) + "' " //IN2_CODPRO
			Next nZ
			
			//Deleta itens de apenas um nível
			ESTDELTEMP(nX,1,cInvAux,nY,nY)
			
		Next nX
		
	Next nY
	oInvent:DeActivate()
	(cAliasIN)->(DbSkip())
EndDo



(cAliasIN)->(dbCloseArea())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} EstSelSituac
Função que monta automaticamente a situação do invent´ario

@author Bruno Schmidt
@since  04/04/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function EstSelSituac(cSitOri,cSitAtu)
Local aSituac := {}

Do Case
	case cSitOri == DEF_SELAB //-- Elaboração
		cSitAtu := "Elaboração"
		aAdd(aSituac,"Em Definição de Itens")
		aAdd(aSituac,"Em Definição de Contagens")
		aAdd(aSituac,"Execução")
	Case cSitOri == DEF_SDEIT //-- Em Definição de Itens
		cSitAtu := "Em Definição de Itens"
		aAdd(aSituac,"Em Definição de Contagens")
		aAdd(aSituac,"Execução")
		aAdd(aSituac,"Elaboração")
	Case cSitOri == DEF_DECON //-- Em Definição de Contagens
		cSitAtu := "Em Definição de Contagens"
		aAdd(aSituac,"Execução")
		aAdd(aSituac,"Elaboração")
		aAdd(aSituac,"Em Definição de Itens")
	Case cSitOri == DEF_SEXEC //-- Execução
		cSitAtu:="Execução"
		aAdd(aSituac,"Em Apuração")
		aAdd(aSituac,"Cancelado")
		aAdd(aSituac,"Elaboração")
		aAdd(aSituac,"Em Definição de Itens")
		aAdd(aSituac,"Em Definição de Contagens")
	Case cSitOri == DEF_SAPUR //-- Em Apuração
		cSitAtu:="Em Apuração"
		aAdd(aSituac,"Finalizado")
		aAdd(aSituac,"Cancelado")
	Case cSitOri == DEF_SFINA //-- Finalizado
		cSitAtu:="Finalizado"
		aAdd(aSituac,"Cancelado")
End Case

Return	 aSituac	

//-------------------------------------------------------------------
/*/{Protheus.doc} EstProxSituac
Função que Executa automaticamente conforme a situação do invent´ario

@author Bruno Schmidt
@since  06/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function EstProxSituac(cSitOri,cSitAtu,cInvent,cPlano,lAuto)
Local cFolder	:= ""
Local nSitOri	:= VAl(cSitOri)
Local nSitAtu	:= Val(cSitAtu)
Local lRet	:= .T.
Local aArea	:= GetArea()
Local aVisions	:= {}
Local oInvent

Default lAuto := .F.

If cSitAtu <> DEF_SVIGE  
	While nSitOri < nSitAtu
		nSitOri++
		cFolder += "0" + Alltrim(Str(nSitOri)) + " | "
		Dbskip()
	EndDo
Else
	cFolder += cSitAtu
EndIf

RestArea(aArea)
If DEF_SDEIT $ cFolder //-- Em Definição de Itens 

	//Criar tabelas de visões
	oInvent 	:= InventoryVision():New()
	aVisions	:= oInvent:GetVisions()
	EstGeraVis(cInvent,oInvent,Len(aVisions))

	Begin Transaction
		If lAuto
			Conout("Processando Inventário...")
			lRet:= A001GerIn2(Nil,Nil,lAuto)
			If lRet .And. IN1->IN1_BLQEST =='1'	
				Conout("Efetuando Bloqueio...")
				lRet:= A001Blq(cInvent,.T.)
			EndIf	
			
			If !lRet
				Conout("Erro na geração de registros para inventário. A situação do inventário não foi alterada")
			Else
				ESTXTbTmp(cInvent,'IN2')	
			EndIf
		Else 			
			MsgRun("Processando Inventário...","Aguarde...",{|| lRet:= A001GerIn2()})//"Aguarde..."//"Processando"
			If lRet .And. IN1->IN1_BLQEST =='1'
				//Se a opção de bloqueio do plano for no início do inventário, inicia o bloqueio
				MsgRun("Efetuando Bloqueio...","Aguarde...",{|| lRet:= A001Blq(cInvent)})//"Aguarde..."//"Processando"
			EndIf	
			
			If	!lRet
				Help( ,, 'Est01NoGerInv',, "Erro na geração de registros para inventário. A situação do inventário não foi alterada", 1, 0 ) // "Erro na geração de registros para inventário. A situação do inventário não foi alterada"
			Else
				ESTXTbTmp(cInvent,'IN2')
			EndIf
		EndIf
	
		If lRet  
			RestArea(aArea)
			RecLock("INF",.F.)
			INF->INF_SITUAC:= cSitAtu	
			INF->(MsUnlock())
		Else
			DisarmTransaction()
			lRet := .F.
			//Dropa as tabelas que foram geradas 
			EstDropTmp(cInvent)
		Endif
	End Transaction
EndIf

If lRet .and. DEF_DECON $ cFolder  //-- Em Definição de Contagens
		If lAuto
			Conout("Processando contagens dos operadores...")
			lRet:= A001GerIn4()
			If !lRet
				Conout("Erro na geração de registros para inventário. A situação do inventário não foi alterada")
			EndIf
		Else			
			MsgRun("Processando contagens dos operadores...","Aguarde...",{|| lRet:= A001GerIn4()})//"Aguarde..."//"Processando"
			If !lRet
				Help( ,, 'Est01NoGerInv',, "Erro na geração de registros para inventário. A situação do inventário não foi alterada", 1, 0 ) // "Erro na geração de registros para inventário. A situação do inventário não foi alterada"
			EndIf
		EndIf
		
		If lRet
			//Gera a tabela Operador x Endereço	
			Est03OpEnd(cInvent,cPlano)
			
			//Distribui as contagens para a IN4 Gerada
			Est03OpIn4(cInvent,cPlano)
			
			//Ordena as contagens dos operadores
			Est03OrdOp(cInvent)	
		endIf
	
		// Gravar a situação na tabela INF
		If lRet 
			RestArea(aArea)
			RestArea(aArea)
			RecLock("INF",.F.)
			INF->INF_SITUAC:= DEF_DECON	
			INF->(MsUnlock())
		Else
			DisarmTransaction()
		Endif
EndIf

If lRet .and. DEF_SEXEC $ cFolder  //-- Execução
	RecLock("INF",.F.)
	INF->INF_SITUAC:= DEF_SEXEC	
	INF->(MsUnlock())
EndIf

If DEF_SAPUR $ cFolder  //-- Em Apuração 
		If lRet:= A001VldCont(cInvent)
		
			A001Canc(cInvent)
		
			//Atualiza o custo na IN4 (B2_CM1)
			If lRet
				EstAtuIn4C(cInvent)
			EndIf
			
			lAcompanha:= IN1->IN1_CATEGO == "2" //-- É acompanhamento?
			lRet:= EstXApura(lAcompanha,cInvent)
		
			// Gravar a situação na tabela INF
			If lRet .And. !lAcompanha //-- Não for acompanhamento
				RestArea(aArea) 
				RecLock("INF",.F.)
				INF->INF_SITUAC:= DEF_SAPUR	
				INF->(MsUnlock())
			Else
				DisarmTransaction()
			Endif
		EndIf	
EndIf

If DEF_SVIGE  $ cFolder  //--Cancelamento
		If IN1->IN1_BLQEST =='1'
			MsgRun("Efetuando Cancelamento...","Aguarde...",{|| lRet:= A001Canc(cInvent)})//"Aguarde..."//"Processando"
			If lRet
				//Deleta tabela de operador x endereço
				Est03OpEnd(cInvent,cPlano,.T.)
				EstDropTmp(cInvent)
				EstDelSFC(cInvent)
				EstAtuSit({"IN2","IN4"},'5',cInvent)
				RestArea(aArea)
				RecLock("INF",.F.)			
				INF->INF_SITUAC:= DEF_SVIGE			 			
				INF->(MsUnlock())
			Else
				Help( ,, 'EstPrxSit01',, "Erro no cancelamentodo inventário. A situação do inventário não foi alterada", 1, 0 ) // Falha no cancelamento do inventário
				DisarmTransaction()
			Endif
		Endif	
EndIf

Return	


//-------------------------------------------------------------------
/*/{Protheus.doc} EstAntSituac
Função que Executa automaticamente conforme a situação do invent´ario

@author Bruno Schmidt
@since  06/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function EstAntSituac(cSitOri,cSitAtu,cInvent,cPlano,lAuto)
Local cFolder	:= ""
Local nSitOri	:= VAl(cSitOri)
Local nSitAtu	:= Val(cSitAtu)
Local lRet	:= .T.
Local aArea	:= GetArea()

Default lAuto := .F.

While nSitOri > nSitAtu
	nSitOri--
	cFolder += "0" + Alltrim(Str(nSitOri)) + " | "
	Dbskip()
EndDo 

RestArea(aArea)

If DEF_DECON $ cFolder  //-- Em Definição de Contagens
	Begin Transaction
		
	RecLock("INF",.F.)
	INF->INF_SITUAC:= DEF_DECON	
	INF->(MsUnlock())
		
		//Atualiza situação da contagem
		cQuery := "UPDATE " + RetSqlName('IN4') + " SET IN4_SITUAC = '0' WHERE IN4_CODINV = " + cInvent
		If (TCSQLEXEC(cQuery) < 0)
			DisarmTransaction()
		EndIf
		
	End Transaction
	
EndIf

If	lRet .and. DEF_SDEIT $ cFolder //-- Em Definição de Itens 
	// Desbloquear os itens
	A001Canc(INF->INF_CODINV)
	//Deleta registros da IN4
	cQuery := "DELETE FROM " + RetSqlName('IN4') + " WHERE IN4_CODINV = " + cInvent
	lRet := !(TCSQLEXEC(cQuery) < 0)

	If lRet
		cQuery := "UPDATE "+ RetSQLName("IN2")+" SET IN2_GERADO = 'F' " 	
		cQuery += "WHERE IN2_CODINV = '" + cInvent + "' AND IN2_GERADO = 'T'  AND D_E_L_E_T_ = '' " 
		lRet := !(TCSQLEXEC(cQuery) < 0)
	EndIf
	
	//Dropa tabela de Endereço por Operador
	If lRet
		cQuery := "DROP TABLE OPEND" + cInvent
		lRet := !(TCSQLEXEC(cQuery) < 0)
	EndIf
	
	If lRet
		RecLock("INF",.F.)
		INF->INF_SITUAC:= DEF_SDEIT	
		INF->(MsUnlock())
	EndIf
EndIf

If lRet .and. DEF_SELAB $ cFolder //-- Em Elaboração 
	//Excluir In2 e Excluir temporarias
	cQuery := "DELETE FROM " + RetSqlName('IN2') + " WHERE IN2_CODINV = " + cInvent
	lRet := !(TCSQLEXEC(cQuery) < 0)
	
	If lRet
		EstDropTmp(cInvent)
	EndIf
	
	If lRet
		RecLock("INF",.F.)
		INF->INF_SITUAC:= DEF_SELAB	
		INF->(MsUnlock())
	EndIf
EndIf

//Retorna o erro
If !lRet
	Help( ,, 'EstSitAnt',, 'Erro durante a Atualização das tabelas ' + TCSQLError() +'  ', 1, 0 )
EndIf

Return	

//-------------------------------------------------------------------
/*/{Protheus.doc} EstAtuIn4C
Atualiza o custo na tabela IN4

@author jose.eulalio
@since  13/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function EstAtuIn4C(cInvent)
Local aAreaIN4	:= IN4->(GetArea())
Local cProduto	:= ""
Local cArmazem	:= ""
Local cOper		:= ""

IN4->(DbSetOrder(5)) //IN4_FILIAL+IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT
If IN4->(DbSeek(xFilial("IN4") + cInvent))
	While !(IN4->(Eof())) .And. IN4->IN4_CODINV == cInvent
		cOper		:= IIF(IN4->IN4_DIVERG > 0,"S",(IIF(IN4->IN4_DIVERG < 0,"F","")))
		If !(Empty(cOper)) .And. (IN4->IN4_CODPRO + IN4->IN4_LOCAL) <> (cProduto + cArmazem)
			nCusto := ESTCusSB2(IN4->IN4_CODPRO,IN4->IN4_LOCAL,cOper)
		EndIf
		RecLock("IN4",.F.)
		IN4->IN4_FALTAC := IIf(cOper == "F",nCusto,0)
		IN4->IN4_SOBRAC := IIf(cOper == "S",nCusto,0)
		IN4->(MsUnLock())
		cProduto	:= IN4->IN4_CODPRO
		cArmazem	:= IN4->IN4_LOCAL
		cOper		:= ""
		IN4->(DbSkip())
	EndDo                                                                                   
EndIf

RestArea(aAreaIN4)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} EstGeraVis
Gera tabelas para as visões. Ex. V01N01I000000001, onde:
V01 = Visão nº 01
N01 = Nível nº 01
I000000001 = Inventário código 000000001

@author jose.eulalio
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function EstGeraVis(cInvent,oInvent,nVision)
Local cArquivo	:= ""
Local cCpoTab		:= ""
Local nX			:= 0
Local nY			:= 0

Default nVision := 2

For nX := 1 To nVision // Visões
	oInvent:SetVision("00" + Alltrim(Str(nX)))
	oInvent:OpenArea(.F.) 
	oInvent:SetInventory(cInvent)
	oInvent:Activate()
	For nY := 1 To  Len(oInvent:alevels) -1 // Niveis das Visões
		cArquivo:= "V0"+ AllTrim(Str(nX)) + "N0" + AllTrim(Str(nY)) + "I" + AllTrim(cInvent)
		cCpoTab += oInvent:GetFields(nY)[1][1] + "|"
		ESTXCriaTb(cArquivo,cCpoTab,"","01") 
	Next nY
	oInvent:DeActivate()
	cCpoTab := ""
Next nX
Return	

//-------------------------------------------------------------------
/*/{Protheus.doc} EstXApura()
Função responsavel pelo tratamento de apuração
@author Leonardo Quintania
@since  16/02/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function EstXApura(lAcompanha,cInvent)
Local lRet	:= .T.

If lAcompanha
	MsgInfo( "Este inventário é de acompanhamento, por esse motivo não sofrerá ajuste e será finalizado ", "Atenção" )
	INF->(dbSetOrder(1)) //-- INF_FILIAL+INF_CODINV+INF_CPLANO+INF_SEQUEN
	If INF->(dbSeek(xFilial("INF")+cInvent))
		RecLock("INF",.F.)
		INF->INF_SITUAC:= "05"	//-- Finalizado
		INF->(MsUnlock())
	EndIf
EndIf

MsgRun("Realizando apuração de Sobras...","Aguarde...",{|| lRet:= A001GerINB() })//"Aguarde..."//Realizando apuração de Sobras

If lRet
	MsgRun("Realizando apuração de Faltas...","Aguarde...",{|| lRet:= A001GerINH() })//"Aguarde..."//Realizando apuração de Faltas
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} EstMt103Comp
Realiza ajuste na sobra a partir de um documento de entrada.
Obs1.: o Item do documento de entrada precisa estar configurado com o campo Ajuste de Inventário = 1-Sim
Obs2.: a TES desse item não deve movimentar estoque a fim de ser utilizada apenas para compensação

nOpComp: 1 = Compensa, 2 = Estorna 

@author jose.eulalio
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function EstMt103Comp(cDocNF,cSerieNF,cItemNF,cTes,cProd,cLocal,cLoteCt,cNumLot,nQuant,nOpComp)
Local cQuery		:= ""
Local cAliasINB	:= GetNextAlias()
Local nSaldoNovo	:= 0
Local nCustoAux	:= 0
Local nRecINB		:= 0
Local nMaxSobra	:= 0
Local aAreaSF4	:= SF4->(GetArea())
Local lAchou		:= .F.

Default cLoteCt	:= ""
Default cNumLot	:= ""

//Verificar se a TES movimenta Estoque e é de transferência entre filiais
SF4->(DbSetOrder(1)) //F4_FILIAL+F4_CODIGO
If SF4->(DbSeek(xFilial("SF4") + cTes )) .And. SF4->F4_ESTOQUE == "S"// .And. SF4->F4_TRANFIL == "1"
	
	cQuery := " SELECT INB.INB_FILIAL,INB.INB_CODPRO,INB.INB_LOCAL,INB.INB_LOTECT,INB.INB_NUMLOT,INB.INB_FILORI,INB_SALDO,INB.R_E_C_N_O_ RECNOINB FROM " + RetSqlName("INB") + " INB "
	cQuery += " JOIN " + RetSqlName("INF") + " INF "
	cQuery += " ON INB.INB_CODINV = INF.INF_CODINV "
	cQuery += " WHERE INB.INB_CODPRO = '" + cProd + "' "
	cQuery += " AND INB.INB_LOCAL = '" + cLocal + "' "
	cQuery += " AND INB.INB_LOTECT = '" + cLoteCt + "' "
	cQuery += " AND INB.INB_NUMLOT = '" + cNumLot + "' "
	cQuery += " AND INB.D_E_L_E_T_ = '' "
	cQuery += " AND INF.D_E_L_E_T_ = '' "
	cQuery += " AND INF.INF_SITUAC = '04' "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasINB, .T., .T. )

	//Posiciona na maior sobra, independente de endereço
	While !((cAliasINB)->(EoF())) 
	
		If (cAliasINB)->INB_SALDO > nMaxSobra
			lAchou		:= .T.
			nMaxSobra	:= (cAliasINB)->INB_SALDO 
			nRecINB 	:= (cAliasINB)->RECNOINB 
		EndIf
		(cAliasINB)->(DbSkip())
		
	EndDo
			
	If lAchou
			
		INB->(DbGoTo(nRecINB))
		
		Do Case
			//Compensa
			Case nOpComp == 1
	
				If INB->INB_SALDO > 0
					//Grava Doc Entrada X Sobra na compensação
					RecLock("INI",.T.)
					INI->INI_FILIAL	:= INB->INB_FILIAL
					INI->INI_CODINV	:= INB->INB_CODINV
					INI->INI_DOCNF	:= cDocNF
					INI->INI_SERINF	:= cSerieNF
					INI->INI_ITEMNF	:= cItemNF
					INI->INI_CODPRO	:= cProd
					INI->INI_TRSALD	:= Min(nQuant,INB->INB_SALDO)
					INI->INI_LOCAL	:= cLocal
					INI->INI_LOCALI	:= INB->INB_LOCALI
					INI->INI_NSERIE	:= INB->INB_NSERIE
					INI->INI_LOTECT	:= cLoteCt
					INI->INI_NUMLOT	:= cNumLot
					//INI->INI_FILORI	:=  
					INI->INI_RECINB	:= INB->(Recno())
					
					nSaldoNovo := INB->INB_SALDO - nQuant
					
					nCustoAux	:= INB->INB_SALDO / INB->INB_CUSTO  
					
					RecLock("INB",.F.)
					INB->INB_SALDO := IIf(nSaldoNovo < 0,0,nSaldoNovo)
					INB->INB_CUSTO := INB->INB_SALDO * nCustoAux
					INB->(MsUnlock())
					INI->(MsUnlock())
					Conout("Compensação realizada com sucesso!")
				EndIf
			//Estorna
			Case nOpComp == 2
				INI->(DbSetOrder(4))
				If INI->(DbSeek(xFilial("INI") + cDocNF + cSerieNF + cItemNF))
					INB->(DbGoTo(INI->INI_RECINB))
					
					nCustoAux	:= INB->INB_SALDO / INB->INB_CUSTO 
					
					RecLock("INB",.F.)
					
					INB->INB_SALDO += INI->INI_TRSALD
					INB->INB_CUSTO := INB->INB_SALDO * nCustoAux
					
					RecLock("INI",.F.)
					INI->(DbDelete())
					INB->(MsUnlock())
					INI->(MsUnlock())
					Conout("Estorno de compensação realizado com sucesso!")
				EndIf
		EndCase
	Else
		Conout("Não foi localizado inventário em apuração neste momento para seja realizada a compensação.")
	EndIf
EndIf

RestArea(aAreaSF4)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} EstDelSFC
Deleta os registros das tabelas de Sobras(INB), Faltas(INH) e Compensacoes(IN6) referentes ao inventario

@author rafael.duram
@since  27/05/2016
@version 11.80
@return Nil
/*/
//-------------------------------------------------------------------
Function EstDelSFC(cInvent)
Local cQuery 		:= ""
Local aAreaINB	:= INB->(GetArea())
Local aAreaINH	:= INH->(GetArea())
Local aAreaIN6	:= IN6->(GetArea())

cQuery := "DELETE FROM " + RetSqlName("INB") + " WHERE INB_CODINV = '" + cInvent + "'"
If TCSQLEXEC(cQuery) < 0
	MsgStop(TCSQLError())
Endif

cQuery := "DELETE FROM " + RetSqlName("INH") + " WHERE INH_CODINV = '" + cInvent + "'"
If TCSQLEXEC(cQuery) < 0
	MsgStop(TCSQLError())
Endif

cQuery := "DELETE FROM " + RetSqlName("IN6") + " WHERE IN6_CODINV = '" + cInvent + "'"
If TCSQLEXEC(cQuery) < 0
	MsgStop(TCSQLError())
Endif

RestArea(aAreaINB)
RestArea(aAreaINH)
RestArea(aAreaIN6)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} EstAtuSit
Atualiza situacao dos registros das tabelas informadas

@author rafael.duram
@since  27/05/2016
@version 11.80
@return Nil
/*/
//-------------------------------------------------------------------
Function EstAtuSit(aTabelas,cNewSitu,cInvent)
Local nX 			:= 0
Local cQuery		:= ""
Default aTabelas 	:= {}

For nX:= 1 To Len(aTabelas)
	cQuery := "UPDATE "+RetSqlName(aTabelas[nX])+" SET "+aTabelas[nX]+"_SITUAC = '" + cNewSitu + "'"
	cQuery += " WHERE "+aTabelas[nX]+"_CODINV = '" + cInvent + "'"
	If TCSQLEXEC(cQuery) < 0
		MsgStop(TCSQLError())
	Endif
Next nX

Return NIL



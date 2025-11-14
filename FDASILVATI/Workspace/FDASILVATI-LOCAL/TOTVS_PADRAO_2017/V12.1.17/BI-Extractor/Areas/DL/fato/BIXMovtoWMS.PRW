#INCLUDE "BIXDEFS.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMovtoWMS
Função de acesso direto ao método de processamento do extrator.
	
@author  Felipe Machado de Oliveira
@version P12
@since   04/06/2014
/*/
//-------------------------------------------------------------------
Function BIXMovtoWMS( aParam )
BIXMovtoWMS():BIXMovtoWMS( aParam )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMovtoWMS
Representação do extrator.

@author  Felipe Machado de Oliveira
@version P12
@since   04/06/2014
/*/
//-------------------------------------------------------------------
Class BIXMovtoWMS from BIXProcess
Method New() CONSTRUCTOR
Method BIXMovtoWMS() CONSTRUCTOR
Method BIXAdvPL() 
Method BIXNoSXTable()        
Method BIXNoSX()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Construtor padrão.

@author  Felipe Machado de Oliveira
@version P12
@since   04/06/2014
/*/
//-------------------------------------------------------------------
Method New() class BIXMovtoWMS
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.

@Return lNoSX	Identifica se a tabela é criada via código.

@author  Felipe Machado de Oliveira
@version P12
@since   04/06/2014
/*/
//-------------------------------------------------------------------
Method BIXNoSX() class BIXMovtoWMS
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.

@Return aStruct	Estrutura de campos e índices da tabela.

@author  Felipe Machado de Oliveira
@version P12
@since   04/06/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXMovtoWMS
Local aFields := {}
Local aIndexes := {}

aAdd( aFields, {'HOS_EMPRES',	'C', 32,	0, UK} )
aAdd( aFields, {'HOS_ESTABL',	'C', 32,	0, UK} )
aAdd( aFields, {'HOS_DEPOSI',	'C', 32,	0, FK, "SB2"} )
aAdd( aFields, {'HOS_ITEM',		'C', 32,	0, FK, "SB1"} )
aAdd( aFields, {'HOS_TIPMOV',	'C', 32,	0, UK} )
aAdd( aFields, {'HOS_GRPEST',	'C', 32,	0, FK, "SBM"} )

aAdd( aFields, {'HOS_DATA',		'D',  8,	0} )
aAdd( aFields, {'HOS_QTMOVI',	'N', 18,	4} )
aAdd( aFields, {'HOS_QTPMOV',	'N', 18,	4} )
aAdd( aFields, {'HOS_QTOCOR',	'N',  4,	0} )
aAdd( aFields, {'HOS_INSTAL',	'N',  4,	0} )

aAdd( aIndexes, {"HOS_ISTCIA", "HOS_LINPRO", "HOS_FILIAL"} )
  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMovtoWMS
Apresenta informações dos movimentos do WMS por produto, bem como quantidade de 
movimentações, tempo de movimentação e quantidade de ocorrêcias. 

@param aParam	Parâmetros para execução do extrator, onde:
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final

@author  Felipe Machado de Oliveira
@version P12
@since   04/06/2014
/*/
//-------------------------------------------------------------------
Method BIXMovtoWMS(aParam) class BIXMovtoWMS
Self:BIXProcess( aParam, Nil, "HOS" )

return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados.

@param cAlias		Alias temporário.
@param cDataDe		Data inicial de extração.
@param cDataAte	Data final de extração.
@param aStruct		Estrutura da tabela origem.

@author  Felipe Machado de Oliveira
@version P12
@since   04/06/2014
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMovtoWMS
Local aAlias := {}
Local cTemp2
Local cQuery := ""
Local cChave := ""
Local cTipMov := ""
Local cGrupoItem := ""
Local nTempoGas := 0
Local nPos := 0
Local nI := 0

Private aHOS := {}
Private cTemp := GetNextAlias()

//-------------------------------------------------------------------
// Cria a área de trabalho temporária.
//-------------------------------------------------------------------
BIXMainFlow( cTemp, cDataDe, cDataAte )

//-------------------------------------------------------------------
// Itera por todos os registros do fluxo principal.
// Será montado a estrutura dos dados antes da inclusão
//-------------------------------------------------------------------
While ! (cTemp)->( Eof() )
	
	// Tipo de Movimentação
	If (cTemp)->DCF_ORIGEM $ "SD1.SD2.DAS.SCM"
		cTipMov := "2" // Entrada
	ElseIf (cTemp)->DCF_ORIGEM $ "SC9.SD4.SCN.DBN"
		cTipMov := "3" // Saída
	ElseIf (cTemp)->DCF_ORIGEM $ "DCF.SD3"
		cTipMov := "4" // Movimentos Internos
	EndIf
	
	// Grupo do Item/Estoque
	cGrupoItem := Posicione("SB1",1,xFilial("SB1")+(cTemp)->DCF_CODPRO,"B1_GRUPO")
	
	// Deposito+Tipo Movimento+Grupo do Item+Item+Data Movimentação
	cChave := (cTemp)->DCF_LOCAL + cTipMov + cGrupoItem + (cTemp)->DCF_CODPRO + DToS( (cTemp)->DCF_DATA )
	
	// Caso a chave ja exista no array, apenas atualiza as quantidades, sem criar um novo registro
	nPos := aScan( aHOS, {|x| AllTrim( x[1]+x[2]+x[3]+x[4]+DToS(x[5]) ) == AllTrim(cChave) } )
	
	nI := 0
	If nPos == 0
		aAdd( aHOS, Array(12) )
		nI := Len(aHOS)
		
		aHOS[nI][1] := (cTemp)->DCF_LOCAL
		aHOS[nI][2] := cTipMov
		aHOS[nI][3] := cGrupoItem
		aHOS[nI][4] := (cTemp)->DCF_CODPRO
		aHOS[nI][5] := (cTemp)->DCF_DATA
		aHos[nI][6] := (cTemp)->DCF_DOCTO
		aHos[nI][7] := SerieNFID(cTemp, 2, "DCF_SERIE") 
		aHos[nI][8] := (cTemp)->DCF_CLIFOR
		aHos[nI][9] := (cTemp)->DCF_LOJA
		aHOS[nI][10] := 0
		aHOS[nI][11] := 0
		aHOS[nI][12] := 1
	EndIf
	
	cQuery := " SELECT SDB.DB_DATA, "
	cQuery += "        SDB.DB_HRINI, "
	cQuery += "        SDB.DB_DATAFIM, "
	cQuery += "        SDB.DB_HRFIM "
	cQuery += "   FROM " + RetSqlName("SDB")+" SDB "
	cQuery += "  WHERE SDB.DB_FILIAL = '" + xFilial("SDB") + "' "
	cQuery += "    AND SDB.D_E_L_E_T_ = '' "
	cQuery += "    AND SDB.DB_ESTORNO <> 'S' "
	cQuery += "    AND SDB.DB_ATUEST = 'N' "
	cQuery += "    AND SDB.DB_NUMSEQ = '"+AllTrim((cTemp)->DCF_NUMSEQ)+"' "
	
	cQuery := ChangeQuery( cQuery )
	cTemp2	:= GetNextAlias()
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp2, .T., .F. )
	
	TcSetField( cTemp2, "DB_DATA", "D", 8, 0 )
	TcSetField( cTemp2, "DB_DATAFIM", "D", 8, 0 )
	
	// Cálculo do Tempo de Movimentação em horas
	nTempoGas := 0
	While !( cTemp2 )->( Eof() )
		nTempoGas += WMSCALTIME((cTemp2)->DB_DATA,;
									(cTemp2)->DB_HRINI,;
									(cTemp2)->DB_DATAFIM,;
									(cTemp2)->DB_HRFIM)
		(cTemp2)->( dbSkip() )
		
	EndDo
	
	( cTemp2 )->( DBCloseArea() )
	
	If nPos > nI
		nI := nPos
	EndIf
	
	// Qtde Movimentação
	aHOS[nI][10] += 1
	
	// Tempo Movimentação
	aHOS[nI][11] += nTempoGas
	
	// A cada novo documento adiciona uma ocorrencia
	// Documento+Serie+Cliente/Fornecedor+Loja
	If AllTrim( aHos[nI][6] + aHos[nI][7] + aHos[nI][8] + aHos[nI][9] ) != AllTrim( (cTemp)->DCF_DOCTO + SerieNFId( cTemp, 2, "DCF_SERIE") + (cTemp)->DCF_CLIFOR + (cTemp)->DCF_LOJA )
		// Quantidade de ocorrências
		aHOS[nI][12] += 1
	EndIf
	
	(cTemp)->( DBSkip() )
EndDo

//-------------------------------------------------------------------
// Fecha a área de trabalho temporária.
//-------------------------------------------------------------------
If !( Select( cTemp ) == 0 )
	( cTemp )->( DBCloseArea() )
EndIf

For nI := 1 To Len( aHOS )
	(cAlias)->( dbAppend() )
	
	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial.
	//-------------------------------------------------------------------
	aAlias := {}
	aAdd( aAlias, { "SB2", 2, {"aHOS["+AllTrim(Str(nI))+"][1]" }, "HJD",	{"B2_LOCAL"}, .T.} ) // Local (HOS_DEPOSI)
	aAdd( aAlias, { "SBM", 1, {"aHOS["+AllTrim(Str(nI))+"][3]" }, "HG3",	{"BM_GRUPO"}, .T.} ) // Grupos de Estoque	(HOS_GRPEST)
	aAdd( aAlias, { "SB1", 1, {"aHOS["+AllTrim(Str(nI))+"][4]" }, "HJ8",	{"B1_COD"}	, .T.} ) // Item (HOS_ITEM)
		
	//-------------------------------------------------------------------
	// Valida integridade dos lookups...
	//-------------------------------------------------------------------
	BIXVldIntegridade( cAlias, @aAlias )
	
	//-------------------------------------------------------------------
	// Grava os lookups validados...
	//-------------------------------------------------------------------
	BIXGravaLookUp( cAlias, aAlias )
	
	(cAlias)->HOS_TIPMOV	 := aHOS[nI][2]
	(cAlias)->HOS_DATA	 := aHOS[nI][5]
	(cAlias)->HOS_QTMOVI	 := aHOS[nI][10]
	(cAlias)->HOS_QTPMOV	 := aHOS[nI][11]
	(cAlias)->HOS_QTOCOR	 := aHOS[nI][12]

Next nI

return
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Seleção principal das ordens de serviço finalizadas.

@author  Felipe Machado de Oliveira
@version P12
@since   04/06/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
Local cQuery := ""

cQuery := " SELECT DCF.DCF_NUMSEQ, "
cQuery +=        " DCF.DCF_CODPRO, "
cQuery +=        " DCF.DCF_LOCAL, "
cQuery +=        " DCF.DCF_ORIGEM, "
cQuery +=        " DCF.DCF_DATA, "
cQuery +=        " DCF.DCF_DOCTO, "
cQuery +=        " DCF.DCF_SERIE, "
cQuery +=        " DCF.DCF_CLIFOR, "
cQuery +=        " DCF.DCF_LOJA, "
cQuery +=        " DCF.DCF_QUANT "
cQuery +=   " FROM " + RetSqlName("DCF") + " DCF "
cQuery +=  " WHERE DCF.D_E_L_E_T_ = '' "
cQuery +=    " AND DCF.DCF_FILIAL = '" + xFilial("DCF") + "' "
cQuery +=    " AND DCF.DCF_STSERV = '3' "
cQuery +=    " AND DCF.DCF_DATA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
cQuery +=    " AND NOT EXISTS (SELECT 1 "
If SuperGetMv("MV_WMSNEW",.F.,.F.)
	cQuery +=  " FROM " + RetSqlName("D12") + " D12 "
	cQuery += " WHERE D12.D_E_L_E_T_ = '' "
	cQuery +=   " AND D12.D12_FILIAL = '" + xFilial("D12") + "' "
	cQuery +=   " AND D12.D12_STATUS NOT IN ('1','A','M') "
	cQuery +=   " AND D12.D12_IDDCF "
Else
	cQuery +=  " FROM " + RetSqlName("SDB") + " SDB "
	cQuery += " WHERE SDB.D_E_L_E_T_ = '' "
	cQuery +=   " AND SDB.DB_FILIAL = '" + xFilial("SDB") + "' "
	cQuery +=   " AND SDB.DB_ATUEST = 'N' "
	cQuery +=   " AND SDB.DB_ESTORNO <> 'S' "
	cQuery +=   " AND SDB.DB_STATUS NOT IN ('1','A','M') "
	cQuery +=   " AND SDB.DB_IDDCF "
EndIf
cQuery += " IN (SELECT DCR.DCR_IDORI "
cQuery +=       " FROM " + RetSqlName("DCR") + " DCR "
cQuery +=      " WHERE DCR.D_E_L_E_T_ = '' "
cQuery +=        " AND DCR.DCR_FILIAL = '" + xFilial("DCR") + "' "
cQuery +=        " AND DCR.DCR_IDDCF = DCF.DCF_ID) ) "

//-------------------------------------------------------------------
// Transforma a query em ANSI.
//-------------------------------------------------------------------
cQuery := ChangeQuery( cQuery )

//-------------------------------------------------------------------
// Abre a área de trabalho temporária.
//-------------------------------------------------------------------
DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp, .T., .F. )

//-------------------------------------------------------------------
// Converte os campos do tipo data.
//-------------------------------------------------------------------
TcSetField( cTemp, "DCF_DATA", "D", 8, 0 )

Return Nil

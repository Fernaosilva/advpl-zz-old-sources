#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH" 

#DEFINE VBOX      080
#DEFINE VSPACE    008
#DEFINE HSPACE    010
#DEFINE SAYVSPACE 008
#DEFINE SAYHSPACE 008
#DEFINE HMARGEM   030
#DEFINE VMARGEM   030
#DEFINE MAXITEM   Max((022-Max(0,Len(aMensagem)-02)),1)
#DEFINE MAXITEMP2 055
#DEFINE MAXMENLIN 070

Static aUltChar2pix
Static aUltVChar2pix
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁPrtCteSef Ё Autor ЁAdalberto SM           Ё Data Ё09/02/09  Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁFuncao responsavel por imprimir o DACTE.                    Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

User Function PrtCteSef()

Local nCount      := 0
Local nCount_2    := 0
Local cLabel      := ""
Local nSoma       := 0
Local nCInic      := 0			// Coluna Inicial
Local cChaveA		:= ''
Local cChaveB		:= ''
Local cTmsAntt		:= SuperGetMv( "MV_TMSANTT", .F., .F. )
Local cAliasD2		:= ''
Local cCFOP			:= ''
Local cDescCfop	:= ''
Local aCab        := {}
Local aDoc        := {}
Local oFont08     := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Local oFont08N    := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Local oFont10N    := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Local lControl    := .F.
Local cAliasInfNF := ''
Local cPerg       := 'TMR620'
Local cAmbiente   := ''
Local cIdEnt      := ''
Local cURL        := PadR(GetNewPar("MV_SPEDURL","http://"),250)
Local lOk         := .T.
Local oWS
Local nCont       := 0 
Local lSeqDes     := .F.
Local cObs			:= ''
Local cObs2			:= ''

//-- Variaveis Default
//Default cDocTms     := '2'

//-- Variaveis Private
Private cAlias      := GetNextAlias()
Private oDacte
Private nLInic      := 0 		// Linha Inicial
Private nLFim       := 0		// Linha Inicial
Private nDifEsq     := 0		// Variavel com Diferenca para alinhar os Print da Esquerda com os da Direita
Private cInsRemOpc  := ''		// Remetente com sequencia de IE
Private nFolhas     := 0
Private nFolhAtu    := 1

If !Pergunte(cPerg,.T.)
	Return()
EndIf


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁObtem a entidade da filial																Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cIdEnt := TmsIdEnt()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁObtem o ambiente de execucao do Totvs Services SPED                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oWS := WsSpedCfgNFe():New()
oWS:cUSERTOKEN := "TOTVS"
oWS:cID_ENT    := cIdEnt
oWS:nAmbiente  := 0	
oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
lOk := oWS:CFGAMBIENTE()
cAmbiente := oWS:cCfgAmbienteResult
				
cQuery := ''
cQuery += " SELECT CTRC.DT6_FILDOC,	" +CRLF
cQuery += " 		 CTRC.DT6_SERIE,	" +CRLF
cQuery += " 		 CTRC.DT6_DOC,		" +CRLF
cQuery += " 		 CTRC.DT6_DATEMI,	" +CRLF
cQuery += " 		 CTRC.DT6_HOREMI,	" +CRLF
cQuery += " 		 CTRC.DT6_DOCTMS,	" +CRLF
cQuery += " 		 CTRC.DT6_TIPTRA,	" +CRLF
cQuery += " 		 CTRC.DT6_FILIAL,	" +CRLF
cQuery += " 		 CTRC.DT6_CLIDEV,	" +CRLF
cQuery += " 		 CTRC.DT6_LOJDEV,	" +CRLF
cQuery += " 		 CTRC.DT6_CLIREM,	" +CRLF
cQuery += " 		 CTRC.DT6_LOJREM,	" +CRLF
cQuery += " 		 CTRC.DT6_CLIDES,	" +CRLF
cQuery += " 		 CTRC.DT6_LOJDES,	" +CRLF
cQuery += " 		 CTRC.DT6_CLICON,	" +CRLF
cQuery += " 		 CTRC.DT6_LOJCON,	" +CRLF
cQuery += " 		 CTRC.DT6_CLIDPC,	" +CRLF
cQuery += " 		 CTRC.DT6_LOJDPC,	" +CRLF
cQuery += " 		 CTRC.DT6_VALTOT,	" +CRLF
cQuery += " 		 CTRC.DT6_PRZENT,	" +CRLF
cQuery += " 		 CTRC.DT6_VOLORI,	" +CRLF
cQuery += " 		 CTRC.DT6_CHVCTE,	" +CRLF
cQuery += " 		 CTRC.DT6_PROCTE,	" +CRLF
cQuery += " 		 CTRC.DT6_VALMER,	" +CRLF
cQuery += " 		 CTRC.DT6_VALFAT,	" +CRLF
cQuery += " 		 CTRC.DT6_PESO,	" +CRLF
cQuery += " 		 CTRC.DT6_PESOM3,	" +CRLF
cQuery += " 		 CTRC.DT6_METRO3,	" +CRLF
cQuery += " 		 CTRC.DT6_SERVIC,	" +CRLF
cQuery += " 		 CTRC.DT6_LOTNFC,	" +CRLF
cQuery += " 		 CTRC.DT6_FILDCO,	" +CRLF
cQuery += " 		 CTRC.DT6_DOCDCO,	" +CRLF
cQuery += " 		 CTRC.DT6_SERDCO,	" +CRLF
cQuery += " 		 CTRC.DT6_CODMSG,	" +CRLF

cQuery += "			 CLIREM.A1_NOME REM_NOME,			" +CRLF
cQuery += "			 CLIREM.A1_END REM_END,				" +CRLF
cQuery += "			 CLIREM.A1_BAIRRO REM_BAIRRO,		" +CRLF
cQuery += "			 CLIREM.A1_MUN REM_MUNICI,			" +CRLF
cQuery += "			 CLIREM.A1_EST REM_UF,				" +CRLF
cQuery += "			 CLIREM.A1_CEP REM_CEP,				" +CRLF
cQuery += "			 CLIREM.A1_CGC REM_CNPJ,			" +CRLF
cQuery += "			 CLIREM.A1_INSCR REM_INSC,			" +CRLF
cQuery += "			 CLIREM.A1_DDD REM_DDDTEL,			" +CRLF
cQuery += "			 CLIREM.A1_TEL REM_TEL,				" +CRLF
cQuery += "			 CLIREM.A1_PAIS REM_PAIS,			" +CRLF
cQuery += "			 CLIREM.A1_PESSOA REM_TPPESSOA,	" +CRLF

cQuery += "			 CLIDES.A1_NOME DES_NOME,			" +CRLF
cQuery += "			 CLIDES.A1_END DES_END,				" +CRLF
cQuery += "			 CLIDES.A1_BAIRRO DES_BAIRRO,		" +CRLF
cQuery += "			 CLIDES.A1_MUN DES_MUNICI,			" +CRLF
cQuery += "			 CLIDES.A1_EST DES_UF,				" +CRLF
cQuery += "			 CLIDES.A1_CEP DES_CEP,				" +CRLF
cQuery += "			 CLIDES.A1_CGC DES_CNPJ,			" +CRLF
cQuery += "			 CLIDES.A1_INSCR DES_INSC,			" +CRLF
cQuery += "			 CLIDES.A1_DDD DES_DDDTEL,			" +CRLF
cQuery += "			 CLIDES.A1_TEL DES_TEL,				" +CRLF
cQuery += "			 CLIDES.A1_PAIS DES_PAIS,			" +CRLF
cQuery += "			 CLIDES.A1_SUFRAMA DES_SUFRAMA,	" +CRLF
cQuery += "			 CLIDES.A1_PESSOA DES_TPPESSOA,	" +CRLF

cQuery += "        CLICON.A1_CGC CON_CNPJ,			" +CRLF
cQuery += "        CLICON.A1_INSCR CON_INSC,			" +CRLF
cQuery += "        CLICON.A1_CONTRIB CON_CONTRIB,	" +CRLF
cQuery += "        CLICON.A1_NOME CON_NOME,			" +CRLF
cQuery += "        CLICON.A1_DDD CON_DDDTEL,			" +CRLF
cQuery += "        CLICON.A1_TEL CON_TEL,				" +CRLF
cQuery += "        CLICON.A1_PESSOA CON_TPPESSOA,	" +CRLF
cQuery += "        CLICON.A1_SUFRAMA	CON_SUFRAMA," +CRLF
cQuery += "        CLICON.A1_END CON_END,				" +CRLF
cQuery += "        CLICON.A1_BAIRRO CON_BAIRRO,		" +CRLF
cQuery += "        CLICON.A1_MUN CON_MUNICI,			" +CRLF
cQuery += "        CLICON.A1_CEP CON_CEP,				" +CRLF
cQuery += "        CLICON.A1_EST CON_UF,				" +CRLF
cQuery += "        CLICON.A1_PAIS CON_PAIS, 			" +CRLF
cQuery += "        CLICON.A1_COD_MUN CON_COD_MUN,	" +CRLF
         
cQuery += "        CLIDPC.A1_CGC DPC_CNPJ,			" +CRLF
cQuery += "        CLIDPC.A1_INSCR DPC_INSC,			" +CRLF
cQuery += "        CLIDPC.A1_CONTRIB DPC_CONTRIB,	" +CRLF
cQuery += "        CLIDPC.A1_NOME DPC_NOME,			" +CRLF
cQuery += "        CLIDPC.A1_DDD DPC_DDDTEL,			" +CRLF
cQuery += "        CLIDPC.A1_TEL DPC_TEL,				" +CRLF
cQuery += "        CLIDPC.A1_PESSOA DPC_TPPESSOA,	" +CRLF
cQuery += "        CLIDPC.A1_SUFRAMA DPC_SUFRAMA,	" +CRLF
cQuery += "        CLIDPC.A1_END DPC_END,				" +CRLF
cQuery += "        CLIDPC.A1_BAIRRO DPC_BAIRRO,		" +CRLF
cQuery += "        CLIDPC.A1_MUN DPC_MUNICI,			" +CRLF
cQuery += "        CLIDPC.A1_CEP DPC_CEP,				" +CRLF
cQuery += "        CLIDPC.A1_EST DPC_UF,				" +CRLF
cQuery += "        CLIDPC.A1_PAIS DPC_PAIS,			" +CRLF 
cQuery += "        CLIDPC.A1_COD_MUN DPC_COD_MUN,	" +CRLF

cQuery += "			 CLIDEV.A1_NOME DEV_NOME,			" +CRLF
cQuery += "			 CLIDEV.A1_END DEV_END,				" +CRLF
cQuery += "			 CLIDEV.A1_BAIRRO DEV_BAIRRO,		" +CRLF
cQuery += "			 CLIDEV.A1_MUN DEV_MUNICI,			" +CRLF
cQuery += "			 CLIDEV.A1_EST DEV_UF,				" +CRLF
cQuery += "			 CLIDEV.A1_CEP DEV_CEP,				" +CRLF
cQuery += "			 CLIDEV.A1_CGC DEV_CNPJ,			" +CRLF
cQuery += "			 CLIDEV.A1_INSCR DEV_INSC,			" +CRLF
cQuery += "			 CLIDEV.A1_DDD DEV_DDDTEL,			" +CRLF
cQuery += "			 CLIDEV.A1_TEL DEV_TEL,				" +CRLF
cQuery += "			 CLIDEV.A1_PAIS DEV_PAIS,			" +CRLF
cQuery += "			 CLIDEV.A1_SUFRAMA DEV_SUFRAMA,	" +CRLF
cQuery += "			 CLIDEV.A1_PESSOA DEV_TPPESSOA,	" +CRLF

cQuery += "        LFISCAL.F3_CFO,			" +CRLF
cQuery += "        LFISCAL.F3_ALIQICM,		" +CRLF
cQuery += "        LFISCAL.F3_CFO CFOP,	" + CRLF
cQuery += "        LFISCAL.F3_CLIEFOR,		" + CRLF
cQuery += "        LFISCAL.F3_LOJA,			" + CRLF
cQuery += "        LFISCAL.F3_NFISCAL,		" + CRLF
cQuery += "        LFISCAL.F3_SERIE,		" + CRLF

cQuery += "        NF_LF.F2_BASEICM,	   " +CRLF
cQuery += "        NF_LF.F2_VALICM,	      " +CRLF
cQuery += "        NF_LF.F2_SERIE,	      " +CRLF
cQuery += "        NF_LF.F2_DOC,		      " +CRLF
cQuery += "        NF_LF.F2_CLIENTE,	   " +CRLF
cQuery += "        NF_LF.F2_LOJA		      " +CRLF
    
cQuery += "   FROM " + RetSqlName('DT6') + " CTRC " +CRLF
cQuery += "        LEFT  JOIN " + RetSqlName('SF2') + " NF_LF ON (NF_LF.F2_FILIAL = '" + xFilial('SF2') + "' AND NF_LF.F2_FILIAL = CTRC.DT6_FILDOC AND NF_LF.F2_DOC = CTRC.DT6_DOC AND NF_LF.F2_SERIE = CTRC.DT6_SERIE AND NF_LF.F2_CLIENTE = CTRC.DT6_CLIDEV AND NF_LF.F2_LOJA = CTRC.DT6_LOJDEV AND NF_LF.D_E_L_E_T_ = ' ')" +CRLF
cQuery += "        INNER JOIN " + RetSqlName('SF3') + " LFISCAL ON (LFISCAL.F3_FILIAL = '" + xFilial('SF3') + "' AND LFISCAL.F3_NFISCAL = CTRC.DT6_DOC AND LFISCAL.F3_SERIE = CTRC.DT6_SERIE  AND LFISCAL.D_E_L_E_T_ = ' ' ) " +CRLF
cQuery += "        INNER JOIN " + RetSqlName('SA1') + " CLIREM ON (CLIREM.A1_FILIAL = '" + xFilial('SA1') + "' AND CLIREM.A1_COD = CTRC.DT6_CLIREM AND CLIREM.A1_LOJA = CTRC.DT6_LOJREM AND CLIREM.D_E_L_E_T_ = ' ' ) " + CRLF
cQuery += "        INNER JOIN " + RetSqlName('SA1') + " CLIDES ON (CLIDES.A1_FILIAL = '" + xFilial('SA1') + "' AND CLIDES.A1_COD = CTRC.DT6_CLIDES AND CLIDES.A1_LOJA = CTRC.DT6_LOJDES AND CLIDES.D_E_L_E_T_ = ' ' ) " + CRLF
cQuery += "        INNER JOIN " + RetSqlName('SA1') + " CLIDEV ON (CLIDEV.A1_FILIAL = '" + xFilial('SA1') + "' AND CLIDEV.A1_COD = CTRC.DT6_CLIDEV AND CLIDEV.A1_LOJA = CTRC.DT6_LOJDEV AND CLIDEV.D_E_L_E_T_ = ' ' ) " + CRLF
cQuery += "        LEFT  JOIN " + RetSqlName('SA1') + " CLICON ON (CLICON.A1_FILIAL = '" + xFilial('SA1') + "' AND CLICON.A1_COD = CTRC.DT6_CLICON AND CLICON.A1_LOJA = CTRC.DT6_LOJCON AND CLICON.D_E_L_E_T_ = ' ' ) " + CRLF
cQuery += "        LEFT  JOIN " + RetSqlName('SA1') + " CLIDPC ON (CLIDPC.A1_FILIAL = '" + xFilial('SA1') + "' AND CLIDPC.A1_COD = CTRC.DT6_CLIDPC AND CLIDPC.A1_LOJA = CTRC.DT6_LOJDPC AND CLIDPC.D_E_L_E_T_ = ' ' ) " + CRLF
cQuery += "        INNER JOIN " + RetSqlName('DTP') + " LOTE   ON (LOTE.DTP_FILIAL  = '" + xFilial('DTP') + "' AND LOTE.DTP_FILORI = CTRC.DT6_FILORI AND LOTE.DTP_LOTNFC = CTRC.DT6_LOTNFC AND LOTE.D_E_L_E_T_ = ' ')" + CRLF

cQuery += "  WHERE CTRC.DT6_FILIAL = '"  + xFilial('DT6') + "'" +CRLF
cQuery += "    AND CTRC.DT6_FILORI = '"  + cFilAnt + "'" +CRLF // ver com godoi
cQuery += "    AND CTRC.DT6_LOTNFC >= '" + mv_par01 + "'" +CRLF
cQuery += "    AND CTRC.DT6_LOTNFC <= '" + mv_par02 + "'" +CRLF

If (mv_par04 == 1)
	cQuery += " AND CTRC.DT6_FIMP  = '" + StrZero(0, Len(DT6->DT6_FIMP)) + "'"
Else
	cQuery += " AND CTRC.DT6_FIMP <> '" + StrZero(0, Len(DT6->DT6_FIMP)) + "'"
EndIf

cQuery += "    AND CTRC.D_E_L_E_T_ = ' '	" +CRLF
cQuery += "  ORDER BY CTRC.DT6_FILIAL,		" +CRLF
cQuery += "	          CTRC.DT6_DOC,			" +CRLF
cQuery += "           CTRC.DT6_SERIE		"

cQuery := ChangeQuery(cQuery)
                                                                           
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)	

oDacte 	:= TMSPrinter():New("DACTE - Documento Auxiliar do Conhecimento EletrТnico")
oDacte:SetPortrait()

Private PixelX  := oDacte:nLogPixelX()
Private PixelY  := oDacte:nLogPixelY()
Private nMM     := 0

While !(cAlias)->(Eof())

	oDacte:StartPage()
	oDacte:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))


	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Seleciona a qtde de registros, p/ calcular a qtde de folhas            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cAliasInfNF := GetNextAlias()
	cQuery := ''
	cQuery += " SELECT Count(NF.DTC_NUMNFC) nTotal "
	cQuery += "   FROM " + RetSqlName('DTC') + " NF "
   cQuery += "  WHERE NF.DTC_FILIAL   = '" + xFilial("DTC") + "'"
   cQuery += "    AND NF.DTC_FILDOC   = '" + AllTrim((cAlias)->DT6_FILDOC) + "'"
   cQuery += "    AND NF.DTC_DOC      = '" + AllTrim((cAlias)->DT6_DOC)    + "'"
 	cQuery += "    AND NF.DTC_SERIE    = '" + AllTrim((cAlias)->DT6_SERIE)  + "'"
	cQuery += "    AND NF.D_E_L_E_T_   =' '"
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasInfNF, .F., .T.)

	If (cAliasInfNF)->nTotal > 0

		If (cAliasInfNF)->nTotal <= 8
			nFolhas := 1
		Else
			nFolhas := (cAliasInfNF)->nTotal - 8	//-- Qtde da primeira paginas.
			nFolhas := Int(( nFolhas / 74 ) + 2)	//-- Qtde da outras paginas.			
		EndIf

   EndIf
	(cAliasInfNF)->(DbCloseArea())

	//-- Controla o documento a ser enviado para montagem do cabecalho.	
	nCont += 1
	aAdd(aCab, {	AllTrim((cAlias)->DT6_DOC),;
				  	AllTrim((cAlias)->DT6_SERIE),;
				  	AllTrim((cAlias)->DT6_DATEMI),;
				  	AllTrim((cAlias)->DT6_HOREMI),;
				  	AllTrim((cAlias)->DT6_CHVCTE),;
				  	(cAlias)->DT6_PROCTE })

	nFolhAtu := 1
	Tmsr620Cab(aCab[nCont])
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё CFOP - Natureza da Prestacao                                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cAliasD2 := GetNextAlias()
	cQuery := " SELECT SX5.X5_DESCRI" + CRLF
	cQuery += "   FROM " +	RetSqlName("SX5") + " SX5 " + CRLF
	cQuery += "  WHERE SX5.X5_FILIAL ='"  + xFilial("SX5") + "'" + CRLF
	cQuery += "    AND SX5.X5_TABELA ='13'" + CRLF
	cQuery += "    AND SX5.X5_CHAVE  ='" + AllTrim((cAlias)->CFOP) + "'" + CRLF
	cQuery += "    AND SX5.D_E_L_E_T_<>'*'" 
	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasD2, .F., .T.)	
	
	If !(cAliasD2)->(Eof())
		cCFOP 	 := AllTrim((cAlias)->CFOP)
		cDescCfop := SubStr(AllTrim((cAliasD2)->X5_DESCRI),1,127)
	EndIf
	
	(cAliasD2)->(DbCloseArea())

  
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё BOX: CFOP - Natureza da Prestacao                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nSoma   := 26
	nDifEsq := 30
	nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	oDacte:Box(nLInic, 0030, (nLFim + nDifEsq)             , 2370)
	oDacte:Say(nLInic, 0035, "CFOP - Natureza da PrestaГЦo", oFont08N)


	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Natureza da Prestacao                                                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nSoma  := 12
	nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
	oDacte:Say(nLInic, 35, cCFOP + " - " + cDescCfop, oFont08)


	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё BOX: ORIGEM DA PRESTACAO                                               Ё
	//Ё BOX: DESTINO DA PRESTACAO                                              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nSoma   := 31
	nDifEsq := 25
	nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	
	oDacte:Box(nLInic, 0030, (nLFim + nDifEsq), 1170)
	oDacte:Box(nLInic, 1175, (nLFim + nDifEsq), 2370)
	
	oDacte:Say(nLInic, 0035, "Origem da PrestaГЦo" , oFont08N)
	oDacte:Say(nLInic, 1185, "Destino da PrestaГЦo", oFont08N)


	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё                                                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nSoma  := 12
	nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
	oDacte:Say(nLInic, 0035, AllTrim(SM0->M0_CIDCOB) + '  -  ' + AllTrim(SM0->M0_ESTCOB), oFont08)
	oDacte:Say(nLInic, 1185, AllTrim((cAlias)->DES_MUNICI) + ' - ' + AllTrim((cAlias)->DES_UF)          , oFont08)


	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё BOX: Remetente                                                         Ё
	//Ё BOX: Destinatario                                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nSoma   := 32
	nDifEsq := 150
	nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	oDacte:Box(nLInic, 30  , (nLFim + nDifEsq), 1170)
	oDacte:Box(nLInic, 1175, (nLFim + nDifEsq), 2370)
	
	oDacte:Say(nLInic, 0035, "Remetente:"      , oFont08N)
	oDacte:Say(nLInic, 0210, Substr((cAlias)->REM_NOME,1,50), oFont08)
	oDacte:Say(nLInic, 1185, "Destinatario:"    , oFont08N)
	oDacte:Say(nLInic, 1380, Substr((cAlias)->DES_NOME,1,50), oFont08)
	
	cInsRemOpc := AllTrim((cAlias)->REM_INSC)

	nSoma  := 12
	For nCount := 1 To 5
		nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
		

		//-- Estrutura da funcao que retorna o logradouro, numero e complemento.
		//-- Logradouro  FisGetEnd(XXXXXXXX)[1]
		//-- Numero  		FisGetEnd(XXXXXXXX)[2]
		//-- Complemento FisGetEnd(XXXXXXXX)[4]

		Do Case
			Case ( nCount == 1 )
				oDacte:Say(nLInic, 0035, "EndereГo:"                , oFont08)
				oDacte:Say(nLInic, 0210, AllTrim(FisGetEnd((cAlias)->REM_END)[1])  + ", " +;
				Iif(FisGetEnd((cAlias)->REM_END)[2]<>0, AllTrim(cValtoChar( FisGetEnd((cAlias)->REM_END)[2])),"S/N"), oFont08)

				oDacte:Say(nLInic, 1185, "EndereГo:"                , oFont08)
				oDacte:Say(nLInic, 1380, AllTrim(FisGetEnd((cAlias)->DES_END)[1]) + ", " + ;
				Iif(FisGetEnd((cAlias)->DES_END)[2]<>0, AllTrim(cValtoChar( FisGetEnd((cAlias)->DES_END)[2])),"S/N"), oFont08)
			
			Case ( nCount == 2 )
				oDacte:Say(nLInic, 0210, AllTrim(cValtoChar( FisGetEnd((cAlias)->REM_END)[4])) + ;
				" - " + AllTrim((cAlias)->REM_BAIRRO), oFont08)

				oDacte:Say(nLInic, 1380, AllTrim(cValtoChar( FisGetEnd((cAlias)->DES_END)[4])) + ;
				" - " + AllTrim((cAlias)->DES_BAIRRO), oFont08)
			Case ( nCount == 3 )
				oDacte:Say(nLInic, 0035, "Municipio:", oFont08)
				oDacte:Say(nLInic, 0210, AllTrim((cAlias)->REM_MUNICI) + ' - ' + AllTrim((cAlias)->REM_UF) + ' CEP.: ' + Transform(AllTrim((cAlias)->REM_CEP),"@r 99999-999"), oFont08)
				oDacte:Say(nLInic, 1185, "Municipio:", oFont08)
				oDacte:Say(nLInic, 1380, AllTrim((cAlias)->DES_MUNICI) + ' - ' + AllTrim((cAlias)->DES_UF) + ' CEP.: ' + Transform(AllTrim((cAlias)->DES_CEP),"@r 99999-999"), oFont08)
			Case ( nCount == 4 )
				oDacte:Say(nLInic, 0035, "CNPJ/CPF:", oFont08)
				oDacte:Say(nLInic, 0210, Transform(AllTrim((cAlias)->REM_CNPJ),"@r 99.999.999/9999-99") + "   InscriГЦo Estadual: " +  AllTrim(cInsRemOpc), oFont08)
				oDacte:Say(nLInic, 1185, "CNPJ/CPF:", oFont08)
				oDacte:Say(nLInic, 1380, Transform(AllTrim((cAlias)->DES_CNPJ),"@r 99.999.999/9999-99") + "   InscriГЦo Estadual: " +  AllTrim((cAlias)->DES_INSC), oFont08)
			Case ( nCount == 5 )
				oDacte:Say(nLInic, 0035, "Pais:", oFont08)
				oDacte:Say(nLInic, 0210, AllTrim((cAlias)->REM_PAIS) + ' Telefone.: (' + AllTrim((cAlias)->REM_DDDTEL) + ') ' + AllTrim((cAlias)->REM_TEL), oFont08)
				oDacte:Say(nLInic, 1185, "Pais:", oFont08)
				oDacte:Say(nLInic, 1380, AllTrim((cAlias)->DES_PAIS) + ' Telefone.: (' + AllTrim((cAlias)->DES_DDDTEL) + ') ' + AllTrim((cAlias)->DES_TEL), oFont08)
			EndCase
	Next nCount


	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o endereco de entrega e' diferente do principal            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cAliasTagE := GetNextAlias()
	cQuery := " SELECT DTC.DTC_SQEDES " + CRLF
	cQuery += "   FROM " + RetSqlName('DTC') + " DTC " + CRLF
	If AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 6, Len(DT6->DT6_DOCTMS)) .Or.;
		AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 7, Len(DT6->DT6_DOCTMS)) .Or.;
		AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 8, Len(DT6->DT6_DOCTMS)) .Or.;
		AllTrim((cAlias)->DT6_DOCTMS) == "M"
		cQuery += "   INNER JOIN " + RetSqlName('DT6') + " DT6 ON " +CRLF
		cQuery += "    DT6.DT6_FILIAL = '" + xFilial("DT6") + "'" +CRLF
		cQuery += "    AND DT6.DT6_FILDOC = '" + (cAlias)->DT6_FILDCO + "'" +CRLF
		cQuery += "    AND DT6.DT6_DOC = '" + (cAlias)->DT6_DOCDCO + "'" +CRLF
		cQuery += "    AND DT6.DT6_SERIE = '" + (cAlias)->DT6_SERDCO + "'" +CRLF
		cQuery += "    AND DT6.D_E_L_E_T_	= ' '"
	EndIf
	
	cQuery += "  WHERE DTC.DTC_FILIAL	= '" + xFilial('DTC') + "'" + CRLF
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se o tipo de Conhecimento for de Complemento, seleciona as       Ё
	//Ё informacoes do CTR principal, pois o complemento nao tem DTC     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 6, Len(DT6->DT6_DOCTMS)) .Or.;
		AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 7, Len(DT6->DT6_DOCTMS)) .Or.;
		AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 8, Len(DT6->DT6_DOCTMS)) .Or.;
		AllTrim((cAlias)->DT6_DOCTMS) == "M"
		cQuery += "    AND DTC.DTC_FILDOC   = '" + (cAlias)->DT6_FILDCO + "'" + CRLF
		cQuery += "    AND DTC.DTC_DOC      = '" + (cAlias)->DT6_DOCDCO + "'" + CRLF
		cQuery += "    AND DTC.DTC_SERIE    = '" + (cAlias)->DT6_SERDCO + "'" + CRLF
		cQuery += "    AND DTC.DTC_SERVIC	= DT6.DT6_SERVIC " +CRLF
		cQuery += "    AND DTC.DTC_LOTNFC	= DT6.DT6_LOTNFC " +CRLF
	ElseIf AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 2, Len(DT6->DT6_DOCTMS))
		cQuery += "    AND DTC.DTC_FILDOC	= '" + (cAlias)->DT6_FILDOC + "'" + CRLF
		cQuery += "    AND DTC.DTC_DOC		= '" + (cAlias)->DT6_DOC    + "'" + CRLF
		cQuery += "    AND DTC.DTC_SERIE		= '" + (cAlias)->DT6_SERIE  + "'" + CRLF
		cQuery += "    AND DTC.DTC_SERVIC	= '" + (cAlias)->DT6_SERVIC  + "'" +CRLF
		cQuery += "    AND DTC.DTC_LOTNFC	= '" + (cAlias)->DT6_LOTNFC  + "'" +CRLF
	EndIf
	cQuery += "    AND DTC.D_E_L_E_T_	= ' '"
	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTagE, .F., .T.)
	
	If !Empty((cAliasTagE)->DTC_SQEDES)
		DUL->(DbSetOrder(2))       
		If DUL->(MsSeek(xFilial('DUL')+(cAlias)->DT6_CLIDES + (cAlias)->DT6_LOJDES + (cAliasTagE)->DTC_SQEDES))
			lSeqDes := .T.
		EndIf
	EndIf
	(cAliasTagE)->(dBCloseArea())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё BOX: Expedidor / BOX: Recebedor                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nSoma   := 31
	nDifEsq := 150
	nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	oDacte:Box(nLInic, 0030, (nLFim + nDifEsq), 1170)
	oDacte:Box(nLInic, 1175, (nLFim + nDifEsq), 2370)

	oDacte:Say(nLInic, 0035, "Expedidor:", oFont08N)
	oDacte:Say(nLInic, 0210, ""          , oFont08)
	
	//--Sequencia de endereco preenchida, fica como local de entrega.
	oDacte:Say(nLInic, 1185, Iif(lSeqDes,"Local de Entrega:","Recebedor:"), oFont08N)
	oDacte:Say(nLInic, 1450, Iif(lSeqDes, Substr((cAlias)->DES_NOME,1,50), ""), oFont08)

	nSoma  := 12
  	For nCount := 1 To 5
		nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
		
		Do Case
			Case ( nCount == 1 )
				oDacte:Say(nLInic, 0035, "EndereГo:", oFont08)
				oDacte:Say(nLInic, 0210, ""         , oFont08)
				
				oDacte:Say(nLInic, 1185, "EndereГo:", oFont08)

				//--Sequencia de endereco preenchida, fica como local de entrega.
				If lSeqDes
					oDacte:Say(nLInic, 1450, AllTrim(FisGetEnd(DUL->DUL_END)[1]) + ", " +;
					Iif(FisGetEnd(DUL->DUL_END)[2]<>0, AllTrim(cValtoChar( FisGetEnd(DUL->DUL_END))),"S/N"), oFont08)
				Else
					oDacte:Say(nLInic, 1450, "", oFont08)				
				EndIf

			Case ( nCount == 2 )
				oDacte:Say(nLInic, 0210, "", oFont08)
				
				oDacte:Say(nLInic, 1450, Iif(lSeqDes, AllTrim(cValtoChar( FisGetEnd(DUL->DUL_END)[4])) + " - " , "") + ;
				Iif(lSeqDes,AllTrim(DUL->DUL_BAIRRO), ""), oFont08)
				
			Case ( nCount == 3 )
				oDacte:Say(nLInic, 0035, "Municipio:", oFont08)
				oDacte:Say(nLInic, 0210, ""          , oFont08)
				oDacte:Say(nLInic, 1185, "Municipio:", oFont08)
				oDacte:Say(nLInic, 1450, Iif(lSeqDes, AllTrim(DUL->DUL_MUN) + ' - ' + AllTrim(DUL->DUL_EST), ""), oFont08)
			Case ( nCount == 4 )
				oDacte:Say(nLInic, 0035, "CNPJ/CPF:", oFont08)
				oDacte:Say(nLInic, 0210, ""         , oFont08)
				oDacte:Say(nLInic, 1185, "CNPJ/CPF:", oFont08)
				oDacte:Say(nLInic, 1450, Iif(lSeqDes, Transform(AllTrim((cAlias)->DES_CNPJ),"@r 99.999.999/9999-99") + "   InscriГЦo Estadual: " +  AllTrim((cAlias)->DES_INSC), ""), oFont08)
			Case ( nCount == 5 )
				oDacte:Say(nLInic, 0035, "Pais:", oFont08)
				oDacte:Say(nLInic, 0210, ""     , oFont08)
				oDacte:Say(nLInic, 1185, "Pais:", oFont08)
				oDacte:Say(nLInic, 1450, Iif(lSeqDes, AllTrim((cAlias)->DES_PAIS), ""), oFont08)
		EndCase
	Next nCount


	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё BOX: Tomador do Servico                                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nSoma   := 33
	nDifEsq := 55
	nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	oDacte:Box(nLInic, 0030, (nLFim + nDifEsq), 2370)
	
	oDacte:Say(nLInic, 0035, "Tomador do ServiГo:", oFont08N)
	oDacte:Say(nLInic, 0335, SubStr((cAlias)->DEV_NOME,1,45), oFont08)
	oDacte:Say(nLInic, 1185, "Municipio:", oFont08)
	oDacte:Say(nLInic, 1380, AllTrim((cAlias)->DEV_MUNICI) + ' - ' + AllTrim((cAlias)->DEV_UF) + ' CEP.: ' + Transform(AllTrim((cAlias)->DEV_CEP),"@r 99999-999"), oFont08)

	nSoma  := 12
	For nCount := 1 To 2
		nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
		Do Case
			Case ( nCount == 1 )
				oDacte:Say(nLInic, 0035, "EndereГo:"                , oFont08)
				oDacte:Say(nLInic, 0210, AllTrim(FisGetEnd((cAlias)->DEV_END)[1])  + ", " +;
				Iif(FisGetEnd((cAlias)->DEV_END)[2]<>0, AllTrim(cValtoChar( FisGetEnd((cAlias)->DEV_END)[2])),"S/N"), oFont08)

				oDacte:Say(nLInic, 1185, "Pais:", oFont08)
				oDacte:Say(nLInic, 1380, AllTrim((cAlias)->DEV_PAIS), oFont08)
			Case ( nCount == 2 )
				oDacte:Say(nLInic, 0035, "CNPJ/CPF:", oFont08)
				oDacte:Say(nLInic, 0210, Transform(AllTrim((cAlias)->DEV_CNPJ),"@r 99.999.999/9999-99") + "   InscriГЦo Estadual: " + AllTrim((cAlias)->DEV_INSC), oFont08)
				oDacte:Say(nLInic, 1185, "Telefone:", oFont08)
				oDacte:Say(nLInic, 1380, "(" + AllTrim((cAlias)->DEV_DDDTEL) + ") " + AllTrim((cAlias)->DEV_TEL), oFont08)
		EndCase
	Next nCount

   If (cAlias)->DT6_DOCTMS = '2'

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BOX: PROD.PREDOMINANTE / OUT.CARACT / VLR.TOTAL MERCADORIA             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cAliasInfNF := GetNextAlias()
		cQuery := ''
		cQuery += " SELECT MAX(DTC.DTC_VALOR), " + CRLF
		cQuery += " 		 DTC.DTC_TIPNFC,		" + CRLF
		cQuery += " 		 DV3.DV3_INSCR,		" + CRLF
		cQuery += " 		 SB1.B1_DESC, 			" + CRLF
		cQuery += " 		 SX5.X5_DESCRI       " + CRLF
		cQuery += "   FROM " + RetSqlName('DTC') + " DTC " + CRLF
	
		cQuery += " 		 INNER JOIN " + RetSqlName('SB1') + " SB1 " + CRLF
		cQuery += "						ON (SB1.B1_FILIAL = '" + xFilial("SB1") + "'"  + CRLF
		cQuery += "					  AND SB1.B1_COD = DTC.DTC_CODPRO " + CRLF
		cQuery += "					  AND SB1.D_E_L_E_T_ = ' ') " + CRLF  
		
		cQuery += "        INNER JOIN " + RetSqlName("DB0") + " DB0 " + CRLF
		cQuery += "                ON DB0.DB0_FILIAL = '"  + xFilial("DB0")	+ "'" + CRLF
		cQuery += "               AND DB0.DB0_CODMOD = SB1.B1_TIPCAR " + CRLF
		cQuery += "               AND DB0.D_E_L_E_T_ = ' ' " + CRLF
		
		cQuery += "        INNER JOIN " + RetSqlName("SX5") + " SX5 " + CRLF
		cQuery += "                ON SX5.X5_FILIAL ='"  + xFilial("SX5") + "'" + CRLF
		cQuery += "               AND SX5.X5_TABELA ='DU'" + CRLF
		cQuery += "               AND SX5.X5_CHAVE  = DB0.DB0_TIPCAR " + CRLF
		cQuery += "               AND SX5.D_E_L_E_T_=' '"
	
		cQuery += " 		 LEFT JOIN " + RetSqlName('DV3') + " DV3 " + CRLF
		cQuery += "					  ON (DV3.DV3_FILIAL = '" + xFilial("DV3") + "'"  + CRLF
		cQuery += "					 AND DV3.DV3_CODCLI = DTC.DTC_CLIREM " + CRLF
		cQuery += "					 AND DV3.DV3_LOJCLI = DTC.DTC_LOJREM " + CRLF
		cQuery += "					 AND DV3.DV3_SEQUEN = DTC.DTC_SQIREM " + CRLF
		cQuery += "					 AND DV3.D_E_L_E_T_ = ' ') " + CRLF
							
		cQuery += "  WHERE DTC.DTC_FILIAL = '" + xFilial('DTC') + "'" 
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se o tipo de Conhecimento for de Complemento, seleciona as      Ё
		//Ё informacoes do CTR principal, pois o complemento nao tem DTC    Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 6, Len(DT6->DT6_DOCTMS)) .Or.;
			AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 7, Len(DT6->DT6_DOCTMS)) .Or.;
			AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 8, Len(DT6->DT6_DOCTMS)) .Or.;
			AllTrim((cAlias)->DT6_DOCTMS) == "M"							   
			cQuery += " AND DTC.DTC_FILDOC   = '" + (cAlias)->DT6_FILDCO + "'" + CRLF
			cQuery += " AND DTC.DTC_DOC      = '" + (cAlias)->DT6_DOCDCO + "'" + CRLF
			cQuery += " AND DTC.DTC_SERIE    = '" + (cAlias)->DT6_SERDCO + "'" + CRLF
	
		ElseIf AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 2, Len(DT6->DT6_DOCTMS))
			cQuery += " AND DTC.DTC_FILDOC   = '" + (cAlias)->DT6_FILDOC + "'" + CRLF
			cQuery += " AND DTC.DTC_DOC      = '" + (cAlias)->DT6_DOC    + "'" + CRLF
			cQuery += " AND DTC.DTC_SERIE    = '" + (cAlias)->DT6_SERIE  + "'" + CRLF
		EndIf                        
	
		cQuery += " AND DTC.D_E_L_E_T_   = ' '" + CRLF
		cQuery += " GROUP BY DV3.DV3_INSCR, DTC.DTC_TIPNFC, SB1.B1_DESC, SX5.X5_DESCRI " + CRLF
		cQuery += " ORDER BY MAX(DTC.DTC_VALOR) DESC" + CRLF
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasInfNF, .F., .T.)
	
		IIF(!(cAliasInfNF)->(Eof()),(cAliasInfNF)->B1_DESC,'')
		
		nSoma   := 33
		nDifEsq := 25
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	
		oDacte:Box(nLInic , 0030, (nLFim + nDifEsq)                , 2370)
	   	oDacte:Line(nLInic, 0800, (nLFim + nDifEsq)                , 0800) // Linha: Prod.Predominante e Out.Caracteristicas
	   	oDacte:Line(nLInic, 1585, (nLFim + nDifEsq)                , 1585) // Linha: Out.Caracteristicas e Vlr.Total
		oDacte:Say(nLInic , 0035, "Produto Predominante"           , oFont08N)
		oDacte:Say(nLInic , 0815, "Outras Caracteristicas da Carga", oFont08N)
		oDacte:Say(nLInic , 1595, "Valor Total da Mercadoria"      , oFont08N)

	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё                                                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma  := 12
		nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
		oDacte:Say(nLInic , 0035, IIF(!(cAliasInfNF)->(Eof()),SubStr((cAliasInfNF)->B1_DESC,1,40),'') , oFont08)
		oDacte:Say(nLInic , 0815, AllTrim((cAliasInfNF)->X5_DESCRI), oFont08)
		oDacte:Say(nLInic , 1595, PadL(Transform((cAlias)->DT6_VALMER,'@E 999999.99'), 20), oFont08)
	
		(cAliasInfNF)->(DbCloseArea())
	
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BOX: QNT. / UNIDADE MEDIDA / BOX: SEGURADORA                           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 33
		nDifEsq := 50
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	
		oDacte:Box(nLInic,  0030, (nLFim + nDifEsq),  1300) 
		oDacte:Box(nLInic,  1308, (nLFim + nDifEsq),  2370) 
	
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё IMPRIMIR LABEL: VALORES DO QNT. / UNIDADE MEDIDA                       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nCInic := 35
		oDacte:Say(nLInic , nCInic, "Peso Bruto (KG)", oFont08N)
		nCInic += 254
		oDacte:Line(nLInic, (nCInic - 5), (nLFim + nDifEsq), (nCInic - 5)) // Linha: Separador
	
		oDacte:Say(nLInic , nCInic, "Peso Cubado    ", oFont08N)
		nCInic += 254
		oDacte:Line(nLInic, (nCInic - 5), (nLFim + nDifEsq), (nCInic - 5)) // Linha: Separador
		
		oDacte:Say(nLInic , nCInic, "MЁ             ", oFont08N)
		nCInic += 254
		oDacte:Line(nLInic, (nCInic - 5), (nLFim + nDifEsq), (nCInic - 5)) // Linha: Separador
	
		oDacte:Say(nLInic , nCInic, "Qtd. Volume (Un)", oFont08N)
		nCInic += 254
		oDacte:Line(nLInic, (nCInic - 5), (nLFim + nDifEsq), (nCInic - 5)) // Linha: Separador
	
		oDacte:Say(nLInic , nCInic, "                ", oFont08N)
		nCInic += 254
		oDacte:Line(nLInic, (nCInic - 5), (nLFim + nDifEsq), (nCInic - 5)) // Linha: Separador	
	
		oDacte:Say(nLInic , 1318, "Nome da Seguradora:", oFont08N)
		oDacte:Say(nLInic , 1630, ""                   , oFont08)
	
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё                                                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma  := 12
		nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
	   	oDacte:Line(nLInic, 1308, nLInic               , 2370)
	
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё IMPRIMIR VALORES DO Peso / Peso Cubado / Metro3 / Volume               Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nCInic := 35
		oDacte:Say(nLInic , nCInic, Transform((cAlias)->DT6_PESO,'@E 99999.999')	 , oFont08)
		nCInic += 254

		oDacte:Say(nLInic , nCInic, Transform((cAlias)->DT6_PESOM3,'@E 99999.999')	 , oFont08)
		nCInic += 254
	
		oDacte:Say(nLInic , nCInic, Transform((cAlias)->DT6_METRO3,'@E 99999.999')	 , oFont08)
		nCInic += 254
	
		oDacte:Say(nLInic , nCInic, Transform((cAlias)->DT6_VOLORI,'@E 99999.999')	 , oFont08)
		nCInic += 254
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Solicitacao para que sejam "calculadas" as linhas faltantes            Ё
		//Ё para completar o BOX                                                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   	nLInic  := CalcLinha(1, 1, nLInic, nSoma, oDacte, oFont08N, 2) 
	
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё IMPRIMIR LABEL: RESP / NR.APOLICE / NR.AVERBACAO                       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nCInic := 1318
	  	For nCount := 1 To 3
			Do Case
				Case ( nCount == 1 )
					cLabel := "Responsavel"
				Case ( nCount == 2 )
					cLabel := "NЗmero da Apolice"
				Case ( nCount == 3 )
					cLabel := "NЗmero da AverbaГЦo"
			EndCase
	
	      If (nCount > 1)
			   oDacte:Line(nLInic, (nCInic - 5), (nLFim + nDifEsq), (nCInic - 5)) // Linha: Separador
		   EndIf
	  	
			oDacte:Say(nLInic , nCInic, cLabel, oFont08N)
			nCInic += 354
	   	Next nCount
	
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё CONTEUDO DO BOX SEGURADORA: RESP / APOLICE E AVERBACAO                 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma  := 12
		nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
	      
      	Tms620Comp()
	

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BOX: DOCUMENTOS ORIGINARIOS                                            Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 20
		nDifEsq := 282
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

		oDacte:Box(nLInic , 0030, (nLFim + nDifEsq)       , 2370) // 
		oDacte:Say(nLInic , 0980, "Documentos OriginАrios", oFont08N)
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё                                                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 12
		nDifEsq := 250
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	
	   oDacte:Line(nLInic, 0030, nLInic              , 2370)		// Linha: DOCUMENTOS ORIGINARIOS
	   oDacte:Line(nLInic, 1165, (nLFim + nDifEsq)   , 1165)	// Linha: Separador DOCUMENTOS ORIGINARIOS
	
		oDacte:Say(nLInic , 0035, "Tp.Doc"            , oFont08N)
		oDacte:Say(nLInic , 0170, "CNPJ/CPF Emitente" , oFont08N)
		oDacte:Say(nLInic , 0650, "SИrie/Nr.Documento", oFont08N)
		oDacte:Say(nLInic , 1175, "Tp.Doc"            , oFont08N)
		oDacte:Say(nLInic , 1310, "CNPJ/CPF Emitente" , oFont08N)
		oDacte:Say(nLInic , 1790, "SИrie/Nr.Documento", oFont08N)
	
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё                                                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma    := 12
		nDifEsq  := 50
		nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim    := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
		nCount   := 0
		nCount_2 := 0
		lControl := .F.
	
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Documentos Originarios                                                 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁDTC - Notas Fiscais                                                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cAliasInfNF := GetNextAlias()
		cQuery := ''
		cQuery += " SELECT NF.DTC_SERNFC, "
		cQuery += " NF.DTC_NUMNFC, "
		cQuery += " NF.DTC_EMINFC, "
		cQuery += " NF.DTC_VALOR, "
		cQuery += " NF.DTC_PESO, "
		cQuery += " NF.DTC_NFEID "
  		cQuery += " FROM " + RetSqlName('DTC') + " NF "
	   	cQuery += " WHERE "
		cQuery += " 	NF.DTC_FILIAL   = '" + xFilial("DTC") + "'"
   		cQuery += " AND NF.DTC_FILDOC   = '" + AllTrim((cAlias)->DT6_FILDOC) + "'"
   		cQuery += " AND NF.DTC_DOC      = '" + AllTrim((cAlias)->DT6_DOC)    + "'"
 	   	cQuery += " AND NF.DTC_SERIE    = '" + AllTrim((cAlias)->DT6_SERIE)  + "'"
		cQuery += " AND NF.D_E_L_E_T_   =' '"
	
		cQuery := ChangeQuery(cQuery)
	
		DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasInfNF, .F., .T.)
	
		nCount   := 0
		aDoc     := {}
		While !(cAliasInfNF)->(Eof())

	 		nCount   += 1	    	
	  	   lControl 	:= !lControl     
   	  	
			If nCount < 11
				If (lControl == .T.)
					oDacte:Say(nLInic, 0035, "NF"                                                                             , oFont08)
					oDacte:Say(nLInic, 0170, Transform(AllTrim((cAlias)->REM_CNPJ),"@r 99.999.999/9999-99")                  , oFont08)
					oDacte:Say(nLInic, 0650, AllTrim((cAliasInfNF)->DTC_SERNFC) + " / " + AllTrim((cAliasInfNF)->DTC_NUMNFC), oFont08)
	
					//-- Imprime a Chave da NF-e, lado direito
					cChaveA := AllTrim((cAliasInfNF)->DTC_NFEID)
				Else
					oDacte:Say(nLInic, 1175, "NF"                                                                             , oFont08)
					oDacte:Say(nLInic, 1310, Transform(AllTrim((cAlias)->REM_CNPJ),"@r 99.999.999/9999-99")                  , oFont08)
					oDacte:Say(nLInic, 1790, AllTrim((cAliasInfNF)->DTC_SERNFC) + " / " + AllTrim((cAliasInfNF)->DTC_NUMNFC), oFont08)
	
					//-- Imprime a Chave da NF-e, lado esquerdo
					cChaveB := AllTrim((cAliasInfNF)->DTC_NFEID)
					
				EndIf
			Else
	
				aadd(aDoc,{ AllTrim((cAlias)->REM_CNPJ),;
							AllTrim((cAliasInfNF)->DTC_SERNFC) + " / " + AllTrim((cAliasInfNF)->DTC_NUMNFC),;
							AllTrim((cAliasInfNF)->DTC_NFEID)})
					
			EndIf
	
	      (cAliasInfNF)->(DbSkip())
	
  			// FORCAR A "QUEBRA" DA LINHA
			If !lControl//( (mod(nCount,2)) == 0 )

 	  			If nCount < 11 
					
					If !Empty(cChaveA) .OR. !Empty(cChaveB)
						nSoma    := 12
						nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
				 		nCount   += 1	    	
					EndIF
					
					If !Empty(cChaveA)		
						oDacte:Say(nLInic, 0035, "NF-E CHAVE:", 		oFont08)
						oDacte:Say(nLInic, 0240, cChaveA,	oFont08)
						cChaveA := ''
					EndIf
	            
					If !Empty(cChaveB)
						oDacte:Say(nLInic, 1175, "NF-E CHAVE:"       , oFont08)
						oDacte:Say(nLInic, 1380, cChaveB    , oFont08)
						cChaveB := ''
					EndIf
					
					If !(cAliasInfNF)->(Eof())
						nSoma    := 12
						nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
					EndIf
									
		  		EndIf
			EndIf

		EndDo
	
		//-- Imprime a Chave da NF-e, lado esquerdo
		If !Empty(cChaveA)
			nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
			oDacte:Say(nLInic, 0035, "NF-E CHAVE:", 		oFont08)
			oDacte:Say(nLInic, 0240, cChaveA,	oFont08)
		EndIf
		//-- Imprime a Chave da NF-e, lado direito
		If !Empty(cChaveB)
			nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
			oDacte:Say(nLInic, 0035, "NF-E CHAVE:", 		oFont08)
			oDacte:Say(nLInic, 0240, cChaveB,	oFont08)
		EndIf

  	   nLInic  := 2261
	   (cAliasInfNF)->(dbCloseArea())
	      
      Else
      	Tmsr620Cmp()
      	Tms620Comp()
      EndIf


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BOX: OBSERVACOES                                                       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If (cAlias)->DT6_DOCTMS = '2'
			nSoma   := 0
			nDifEsq := 180
		Else
			nSoma   := 20
			nDifEsq := 150
		EndIf

		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
		oDacte:Box(nLInic , 0030, (nLFim + nDifEsq), 2370)
		oDacte:Say(nLInic , 1050, "ObservaГУes"    , oFont08N)


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё                                                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 12
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	   oDacte:Line(nLInic, 0030, nLInic               , 2370) // Linha: OBSERVACOES
	   If Substr(cAmbiente, 1, 1)  = '2'
	   	oDacte:Say (nLInic, 0045, " DOCUMENTO GERADO EM AMBIENTE DE HOMOLOGAгцO", oFont10N)
   		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	   EndIf
	   DbSelectArea("DT6")
	   cObs := StrTran(MsMM((cAlias)->DT6_CODMSG),Chr(13),"")
	   cObs2:= SubStr(cObs,161,160)
	   cObs := SubStr(cObs,1,160)

	   oDacte:Say (nLInic, 0045, cObs, oFont08)
	   nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	   oDacte:Say (nLInic, 0045, cObs2, oFont08)  
	   nLInic  := CalcLinha(1, 5, nLInic, 0, oDacte, oFont08, 0) // Solicitacao para que sejam "calculadas" as linhas faltantes para completar o BOX

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BOX: INFORMACOES ESPECIFICAS DO MODAL                                  Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 0
		nDifEsq := 90
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
		oDacte:Box(nLInic , 0030, (nLFim + nDifEsq), 2370)
		oDacte:Say(nLInic , 0760, "Dados Especificos do Modal RodoviАrio", oFont08N) // Titulo nao pode ser "FIXO"


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё                                                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 12
		nDifEsq := 47
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
	   oDacte:Line(nLInic, 0030, nLInic                    , 2370) // Linha: INFORMACOES ESPECIFICAS DO MODAL
	   oDacte:Line(nLInic, 0580, (nLFim + nDifEsq)         , 0580) // Linha: Separador LOTACAO
	   oDacte:Line(nLInic, 0730, (nLFim + nDifEsq)         , 0730) // Linha: Separador DATA PREVISTA
	   oDacte:Line(nLInic, 1160, (nLFim + nDifEsq)         , 1160) // Linha: Separador TEXTO do CONHECIMENTO DE TRANSPORTE
		oDacte:Say(nLInic , 0605, "LotaГЦo"                 , oFont08N)
		oDacte:Say(nLInic , 0780, "Data Prevista de Entrega", oFont08N)


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё RNTRC                                                                  Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 12
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		oDacte:Say(nLInic, 0035, "RNTRC da Empresa: ", oFont08N)
		oDacte:Say(nLInic, 0330, cTmsAntt            , oFont08)
 		oDacte:Say(nLInic, 0625, "NЦo"               , oFont08)
		oDacte:Say(nLInic, 0860, SubStr(AllTrim((cAlias)->DT6_PRZENT), 7, 2) + '/' + SubStr(AllTrim((cAlias)->DT6_PRZENT), 5, 2) + "/" + SubStr(AllTrim((cAlias)->DT6_PRZENT), 1, 4), oFont08)
		oDacte:Say(nLInic, 1180, "Esse Conhecimento de Transporte atende А LegislaГЦo de Transporte RodoviАrio em Vigor", oFont08)


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BOX: USO EXCLUSICO DO EMISSOR                                          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 35
		nDifEsq := 300
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
		oDacte:Box(nLInic , 0030, (nLFim + nDifEsq), 2370)
		oDacte:Say(nLInic , 0235, "Declaro que recebi os volumes deste conhecimento em perfeito estado pelo que dou por cumprido o presente contrato de transporte", oFont08N)


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё                                                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nSoma   := 12
		nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	   	oDacte:Line(nLInic, 0700, (nLFim + nDifEsq), 0700) // Linha: Separador NOME e RG
	   	oDacte:Line(nLInic, 1690, (nLFim + nDifEsq), 1690) // Linha: Separador CHEGADA e SAIDA
	   	oDacte:Line(nLInic, 0030, nLInic           , 2370) // Linha: USO EXCLUSICO DO EMISSOR

	  	For nCount := 1 To 6
			Do Case
				Case ( nCount == 1 )
					oDacte:Say(nLInic , 0035, "Nome"               , oFont08N)
					oDacte:Say(nLInic , 1700, "Chegada Data / Hora", oFont08N)
				Case ( nCount == 6 )
	   			oDacte:Line(nLInic, 0030, nLInic               , 0700) // Linha: NOME
	   			oDacte:Line(nLInic, 1690, nLInic               , 2370) // Linha: CHEGADA
					oDacte:Say(nLInic , 0035, "R.G"                , oFont08N)
					oDacte:Say(nLInic , 1700, "SaМda Data / Hora"  , oFont08N)
			EndCase					

			nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
	   Next nCount

	   nLInic  := CalcLinha(1, 5, nLInic, 12, oDacte, oFont08N, 0) // Solicitacao para que sejam "calculadas" as linhas faltantes para completar o BOX


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualizar o Status de Impressa ou Reimpressao no CTe                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		DT6->(dbSetOrder(1))
		If	DT6->(MsSeek(xFilial('DT6')+(cAlias)->DT6_FILDOC+(cAlias)->DT6_DOC+(cAlias)->DT6_SERIE))
			RecLock('DT6',.F.)
			DT6->DT6_FIMP   := Iif( DT6->DT6_FIMP <> "1","1","2")
			MsUnLock()
		EndIf

	  	oDacte:EndPage()

		//-- aDoc > 0, existe mais de uma pagina com Doc a ser impressa.
		If Len(aDoc) > 0
			//-- Caso de mais de uma pagina, chama a funcao para montar as paginas seguites.
			Tms620Cont(aDoc, aCab[nCont])
		EndIf	
		
	(cAlias)->(DbSkip())
EndDo


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё TERMINO ROTINA DE IMPRESSAO                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oDacte:Preview()

(cAlias)->(dbCloseArea())	

Return(.T.)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁChar2PixV Ё Autor Ё                       Ё Data Ё          Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁRotina copiada do fonte DANFEII.                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Char2PixV(oDacte,cChar,oFont)
Local nX := 0

Default aUltVChar2pix := {}

	cChar := SubStr(cChar,1,1)
	nX := aScan(aUltVChar2pix,{|x| x[1] == cChar .And. x[2] == oFont})
	If nX == 0
		aadd(aUltVChar2pix,{cChar,oFont,oDacte:GetTextWidht(cChar,oFont)*(300/PixelY)})
		nX := Len(aUltVChar2pix)
	EndIf

Return(aUltVChar2pix[nX][3])


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁCalcLinha Ё Autor ЁAdalberto SM           Ё Data Ё09/02/09  Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁFuncao responsavel por Calcular o numero de linhas necessa- Ё╠╠
╠╠Ё          Ёrias para completar o layout, da sessao solicitante.        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function CalcLinha(nInic, nTot, nLInic, nSoma, oDacte, oFont, nMod)
Local nCount := 0
Default nMod := 0

For nCount := nInic To nTot
	If ( nMod = 0 )
		nLInic   += Char2PixV(oDacte,"X",oFont) + nSoma
	Else
		// FORCAR UMA "QUEBRA" DE LINHA, SENDO O CAMPO nMod A QUANTIDADE DE "COLUNAS" POR LINHA.
		If ( (mod(nCount, nMod)) == 0 )
			nSoma    := nSoma
			nLInic   += Char2PixV(oDacte,"X",oFont) + nSoma
		EndIf
	EndIf
	
   Next nCount

Return(nLInic)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  |Tms620ContЁ Autor ЁAndre Godoi		        Ё Data Ё04/12/09  Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁCaso de mais de uma pagina, chama a funcao para montar 	  Ё╠╠
╠╠Ё          Ёas paginas seguites. 													  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   |			                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Tms620Cont(aDoc, aCab)
Local oFont07     := TFont():New("Arial",07,07,,.F.,,,,.T.,.F.)
Local oFont07N    := TFont():New("Arial",07,07,,.T.,,,,.T.,.F.)
Local oFont08     := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Local oFont08N    := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Local lControl    := .F.
Local nCount      := 0
Local aDoc1       := {}
Local cChaveA     := ''
Local cChaveB     := ''

Default aDoc := {}

oDacte:StartPage()
oDacte:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Funcao responsavel pela montagem do cabecalho do DACTE                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Tmsr620Cab(aCab)

nSoma   := 26
nDifEsq := 20
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont07))
oDacte:Box(nLInic, 0030, 3150 , 2370)
oDacte:Say(nLInic, 1000, "DOCUMENTOS ORIGINARIOS", oFont07N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 30
nDifEsq := 1500
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

oDacte:Line(nLInic, 0030, nLInic , 2370) // Linha: DOCUMENTOS ORIGINARIOS
oDacte:Line(nLInic, 1165, 3150   , 1165) // Linha: Separador DOCUMENTOS ORIGINARIOS

oDacte:Say(nLInic , 0035, "Tp.Doc"            , oFont08N)
oDacte:Say(nLInic , 0170, "CNPJ/CPF Emitente" , oFont08N)
oDacte:Say(nLInic , 0650, "SИrie/Nr.Documento", oFont08N)
oDacte:Say(nLInic , 1175, "Tp.Doc"            , oFont08N)
oDacte:Say(nLInic , 1310, "CNPJ/CPF Emitente" , oFont08N)
oDacte:Say(nLInic , 1790, "SИrie/Nr.Documento", oFont08N)

nSoma    := 12
nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime as NF                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lControl := .F.
For nCount := 1 To Len(aDoc)
	lControl := !lControl

	If nCount < 75
		If (lControl == .T.)
			oDacte:Say(nLInic, 0035, "NF",																oFont08N)
			oDacte:Say(nLInic, 0170, Transform(aDoc[nCount,1],"@r 99.999.999/9999-99"),	oFont08)
			oDacte:Say(nLInic, 0650, aDoc[nCount,2], 												oFont08)
			cChaveA:= aDoc[nCount,3]
		Else
			oDacte:Say(nLInic, 1175, "NF", 																oFont08N)
			oDacte:Say(nLInic, 1310, Transform(aDoc[nCount,1],"@r 99.999.999/9999-99"),	oFont08)
			oDacte:Say(nLInic, 1790, aDoc[nCount,2], 											   oFont08)
			cChaveB :=aDoc[nCount,3]
		EndIf
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁFORCAR A "QUEBRA" DA LINHA                                              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lControl //( (mod(nCount,2)) == 0 )
			If !Empty(cChaveA) .or. !Empty(cChaveB)
				nSoma    := 12
				nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
			EndIf
			
			If !Empty(cChaveA) 
				oDacte:Say(nLInic, 0035, "NF-E CHAVE:",	oFont08N)
				oDacte:Say(nLInic, 0240,cChaveA ,	oFont08)
				cChaveA := ''
         EndIf
         
			If !Empty(cChaveB) 
				oDacte:Say(nLInic, 1175, "NF-E CHAVE:",	oFont08N)
				oDacte:Say(nLInic, 1380, cChaveB,	oFont08)
				cChaveB := ''
			EndIf

			nSoma    := 12
			nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
		EndIf
	Else

		aAdd(aDoc1,{aDoc[nCount,1],;
		aDoc[nCount,2],;
		aDoc[nCount,3]})

	EndIf
Next nCount


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁImprime a ultima Chave.                                                 Ё
//ЁFORCAR A "QUEBRA" DA LINHA                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cChaveA)
	nSoma    := 12
	nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma

	oDacte:Say(nLInic, 0035, "NF-E CHAVE:",	oFont08N)
	oDacte:Say(nLInic, 0240,cChaveA ,	oFont08)
	cChaveA := ''

	oDacte:Say(nLInic, 1175, "NF-E CHAVE:",	oFont08N)
	oDacte:Say(nLInic, 1380, cChaveB,	oFont08)
	cChaveB := ''

	nSoma    := 12
	nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Linha de box.                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oDacte:Line(3150, 0030, 3150, 2370)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Linha de finalizacao.                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oDacte:EndPage()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se existir mais doc para outra pagina, chama a mesma funcao.           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aDoc1) > 1
	Tms620Cont(aDoc1)
EndIf

Return


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁTmsr620CabЁ Autor ЁAndre Godoi		        Ё Data Ё04/12/09  Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁFuncao responsavel por montar o cabecalho do relatorio		  Ё╠╠
╠╠Ё          Ё																				  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   |			                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Tmsr620Cab(aCab)
Local oFont07   := TFont():New("Arial",07,07,,.F.,,,,.T.,.F.)
Local oFont08   := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Local oFont08N  := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Local oFont10   := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
Local oFont10N  := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Local cAliasAll := GetNextAlias()
Local cStartPath	:= GetSrvProfString("Startpath","")

//--Insira o caminho do Logo da empresa, na variavel cLogoTp.
Local cLogoTp   := cStartPath + "logoCte.bmp"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё INICIO ROTINA DE IMPRESSAO                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё MONTAGEM SETOR: INFORMACOES DACTE                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: Empresa / DACTE / MODAL / LOGO                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLInic := 30
nLFim  := (nLInic + 70)
nSoma  := 12
oDacte:Box(nLInic, 0030, 00646, 1395)
oDacte:Box(nLInic, 1400, nLFim, 1990)
oDacte:Box(nLInic, 1995, nLFim, 2370)
oDacte:SayBitmap( nLInic + 10, 80,cLogoTp,900,280 )


oDacte:Say(nLInic, 1650,"DACTE",oFont08N)
oDacte:Say(nLInic, 2135,"MODAL",oFont08N)

nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
oDacte:Say(nLInic, 2110, "RodoviАrio",oFont08)
oDacte:Say(nLInic, 1475, (Upper("Documento Auxiliar do CT-e")),oFont08)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁBOX: Modelo / Serie / Numero / Folha / Emis                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma  := 26
nLInic += Char2PixV(oDacte,"X",oFont08) + nSoma
nLFim  := (nLInic + 70)
oDacte:Box(nLInic, 1400, nLFim    , 2370)
oDacte:Say(nLInic, 1450, "Modelo" , oFont08N)
oDacte:Say(nLInic, 1600, "Serie"  , oFont08N)
oDacte:Say(nLInic, 1710, "NЗmero" , oFont08N)
oDacte:Say(nLInic, 1900, "Folha"  , oFont08N)
oDacte:Say(nLInic, 2130, "EmissЦo", oFont08N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma  := 12
nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
oDacte:Say(nLInic, 1485,"57",oFont08)

//If (AllTrim(aCab[1,2]) == "UNI")
//	oDacte:Say(nLInic, 1605, "0", oFont08N)
//Else
	oDacte:Say(nLInic, 1605,cValtoChar( Val(aCab[2]) ) , oFont08N)
//EndIf

oDacte:Say(nLInic, 1710, cValtoChar( Val(aCab[1]) ), oFont08N)

oDacte:Say(nLInic, 1900, AllTrim(Str(nFolhAtu)) + " / " + AllTrim(Str(nFolhas)), oFont08)
nFolhAtu ++
oDacte:Say(nLInic, 2075, SubStr(AllTrim(aCab[3]), 7, 2) + '/' + SubStr(AllTrim(aCab[3]), 5, 2) + "/" +;
SubStr(AllTrim(aCab[3]), 1, 4) + " - " + SubStr(AllTrim(aCab[4]), 1, 2) + ":"+;
SubStr(AllTrim(aCab[4]), 3, 2) + ":00")


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: Controle do Fisco                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma  := 26
nLInic += Char2PixV(oDacte,"X",oFont08) + nSoma
nLFim  := (nLInic + 540)
oDacte:Box(nLInic, 1400, nLFim, 2370)
oDacte:Say(nLInic, 1755,(Upper("Controle do Fisco")),oFont08N) // 1975
MSBAR3("CODE128",2,12.50,(cAlias)->DT6_CHVCTE,oDacte,/*lCheck*/,/*Color*/,/*lHorz*/,.02960,2.2,/*lBanner*/,/*cFont*/,"C",.F.)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: EMPRESA - NOME                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma  := 120
nLInic += Char2PixV(oDacte,"X",oFont08) + nSoma
oDacte:Say(nLInic, 40, AllTrim(SM0->M0_NOMECOM),oFont10N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: EMPRESA - ENDERECO                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma  := 26
nLInic += Char2PixV(oDacte,"X",oFont10N) + nSoma
oDacte:Say(nLInic, 40, AllTrim(SM0->M0_ENDCOB),oFont10)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: EMPRESA - BAIRRO                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma  := 26
nLInic += Char2PixV(oDacte,"X",oFont10) + nSoma
oDacte:Say(nLInic, 40, AllTrim(SM0->M0_BAIRCOB) ,oFont10)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: EMPRESA - UF / MUNICIPIO / CEP                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma  := 26
nLInic += Char2PixV(oDacte,"X",oFont10) + nSoma
oDacte:Say(nLInic, 40, AllTrim(SM0->M0_CIDCOB) + '  -  ' + AllTrim(SM0->M0_ESTCOB) + '  CEP.:  ' + AllTrim(SM0->M0_CEPCOB) ,oFont10)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: EMPRESA - CNPJ e INSCRICAO EST.                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 26
nDifEsq := 50
nLInic  += Char2PixV(oDacte,"X",oFont08) + nSoma
oDacte:Say(nLInic, 40, "CNPJ: " + Transform(AllTrim(SM0->M0_CGC),"@r 99.999.999/9999-99") + "   InscriГЦo Estadual: " + AllTrim(SM0->M0_INSC), oFont10)


oDacte:Line( (nLInic + nDifEsq), 1410, (nLInic + nDifEsq), 2360 )
oDacte:Say( (nLInic + nDifEsq), 1445,"Chave de acesso para consulta de autenticidade no site www.cte.fazenda.gov.br",oFont07)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: EMPRESA - TELEFONE                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 26
nDifEsq := 50
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
oDacte:Say(nLInic, 40,'Telefone.: ' + AllTrim(SM0->M0_TEL),oFont10)
oDacte:Say((nLInic + nDifEsq), 1455, Transform(AllTrim(aCab[5]),"@r 99.9999.99.999.999/9999-99-99-999-999.999.999.999.999.999.9"), oFont08N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё  BOX: Tipo do CTe                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 26
nDifEsq := 50
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma + nDifEsq
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

oDacte:Box(nLInic , 0030, 00722 , 1395)
oDacte:Line(nLInic, 1400, nLInic, 2370) // Linha: Sobre Protocolo e Suframa Dest.
oDacte:Line(nLInic, 1890, nLFim , 1890) // Linha: Divide Protocolo e Suframa Dest.
oDacte:Line(nLInic, 0295, nLFim , 0295) // Linha: Divide Tp.CTe e Tp.Servico
oDacte:Line(nLInic, 0630, nLFim , 0630) // Linha: Tp.Servico e Tomador
oDacte:Line(nLInic, 1030, nLFim , 1030) // Linha: Tomador e Forma Pagto

oDacte:Say(nLInic, 0035, "Tipo do CTe"                 , oFont08N)
oDacte:Say(nLInic, 0300, "Tipo de ServiГo"             , oFont08N)
oDacte:Say(nLInic, 0635, "Tomador do ServiГo"          , oFont08N)
oDacte:Say(nLInic, 1035, "Forma de Pagamento"          , oFont08N)
oDacte:Say(nLInic, 1450, "NЗmero do Protocolo"         , oFont08N)
oDacte:Say(nLInic, 1900, "Insc.Suframa do DestinatАrio", oFont08N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma  := 12
nLInic += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim  := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
oDacte:Line(nLInic, 0295, nLFim, 0295 ) // Linha: Divide Tp.CTe e Tp.Servico
oDacte:Line(nLInic, 0630, nLFim, 0630 ) // Linha: Tp.Servico e Tomador
oDacte:Line(nLInic, 1030, nLFim, 1030 ) // Linha: Tomador e Forma Pagto

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tipo de Conhecimento                                                   Ё
//Ё 0 - Normal                                                             Ё
//Ё 1 - Complemento de Valores                                             Ё
//Ё 2 - Emitido em Hipotese de anulacao de Debito                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ( AllTrim((cAlias)->DT6_DOCTMS) = "2" )
	oDacte:Say(nLInic,  0035, "NORMAL", oFont08)
ElseIf ( AllTrim((cAlias)->DT6_DOCTMS) = "6" )
	oDacte:Say(nLInic,  0035, "DEVOLUCAO", oFont08)
ElseIf ( AllTrim((cAlias)->DT6_DOCTMS) = "7" )
	oDacte:Say(nLInic,  0035, "RE-ENTREGA", oFont08)
ElseIf ( AllTrim((cAlias)->DT6_DOCTMS) = "8" )
	oDacte:Say(nLInic,  0035, "COMPLEMENTO", oFont08)
ElseIf ( AllTrim((cAlias)->DT6_DOCTMS) = "M" )
	oDacte:Say(nLInic,  0035, "ANULACAO", oFont08)
Else
	oDacte:Say(nLInic,  0035, "NORMAL", oFont08)
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tipo de Servico                                                 Ё
//Ё 0 - Normal                                                      Ё
//Ё 1 - SubContratacao                                              Ё
//Ё 2 - Redespacho                                                  Ё
//Ё 3 - Redespacho Intermediario                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё DTC - Notas Fiscais: (Informacao do campo DTC_TIPNFC)           Ё
//Ё			0 - Normal                                              Ё
//Ё			1 - Devolucao                                           Ё
//Ё			2 - SubContratacao                                      Ё
//Ё			3 - Dcto Nao Fiscal                                     Ё
//Ё			4 - Redespacho                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona as informacoes do produto, baseado na DTC             Ё
//Ё Pega o produto com maior valor de mercadoria, definido como     Ё
//Ё o produto predominante										   			  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cAliasAll := "DTC_TMP"

If (Select(cAliasAll) > 0)
	(cAliasAll)->(DbCloseArea())
EndIf

cQuery := ''
cQuery += " SELECT DTC.DTC_CODPRO,	" +CRLF
cQuery += " 		 DTC.DTC_TIPNFC,	" +CRLF
cQuery += " 		 DV3.DV3_INSCR	   " +CRLF
cQuery += "   FROM " + RetSqlName('DTC') + " DTC " +CRLF

cQuery += " 		 LEFT JOIN " + RetSqlName('DV3') + " DV3 " +CRLF
cQuery += "						ON (DV3.DV3_FILIAL = '" + xFilial("DV3") + "'"  +CRLF
cQuery += "					  AND DV3.DV3_CODCLI = DTC.DTC_CLIREM " +CRLF
cQuery += "					  AND DV3.DV3_LOJCLI = DTC.DTC_LOJREM " +CRLF
cQuery += "					  AND DV3.DV3_SEQUEN = DTC.DTC_SQIREM " +CRLF
cQuery += "					  AND DV3.D_E_L_E_T_ = ' ') " +CRLF

cQuery += "  WHERE DTC.DTC_FILIAL	= '" + xFilial('DTC')			+ "'" +CRLF

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se o tipo de Conhecimento for de Complemento, seleciona as      Ё
//Ё informacoes do CTR principal, pois o complemento nao tem DTC    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 6, Len(DT6->DT6_DOCTMS)) .Or.;
	AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 7, Len(DT6->DT6_DOCTMS)) .Or.;
	AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 8, Len(DT6->DT6_DOCTMS)) .Or.;
	AllTrim((cAlias)->DT6_DOCTMS) == "M"
	cQuery += " AND DTC.DTC_FILDOC   = '" + (cAlias)->DT6_FILDCO + "'" + CRLF
	cQuery += " AND DTC.DTC_DOC      = '" + (cAlias)->DT6_DOCDCO + "'" + CRLF
	cQuery += " AND DTC.DTC_SERIE    = '" + (cAlias)->DT6_SERDCO + "'" + CRLF
	
ElseIf AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 2, Len(DT6->DT6_DOCTMS))
	cQuery += " AND DTC.DTC_FILDOC   = '" + (cAlias)->DT6_FILDOC + "'" + CRLF
	cQuery += " AND DTC.DTC_DOC      = '" + (cAlias)->DT6_DOC    + "'" + CRLF
	cQuery += " AND DTC.DTC_SERIE    = '" + (cAlias)->DT6_SERIE  + "'" + CRLF
EndIf

cQuery += " 	AND DTC.D_E_L_E_T_	= ' '"

cQuery := ChangeQuery(cQuery)
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasAll, .F., .T.)

If (!(cAliasAll)->(Eof()))
	
	//-- Caso tenha sequencia de IE do remetente.
	If !Empty((cAliasAll)->DV3_INSCR)
		cInsRemOpc := AllTrim( (cAliasAll)->DV3_INSCR )
	EndIf
	
	If ((cAliasAll)->DTC_TIPNFC == '0')
		oDacte:Say(nLInic,  0300, "NORMAL", oFont08)
	ElseIf ((cAliasAll)->DTC_TIPNFC == '2')
		oDacte:Say(nLInic,  0300, "SUBCONTRATAгцO", oFont08)
	ElseIf ((cAliasAll)->DTC_TIPNFC == '3')
		oDacte:Say(nLInic,  0300, "DOC. NцO FISCAL", oFont08)
	ElseIf ((cAliasAll)->DTC_TIPNFC == '4')
		oDacte:Say(nLInic,  0300, "REDESPACHO", oFont08)
	Else
		oDacte:Say(nLInic,  0300, "NORMAL", oFont08)
	EndIf
Else
	oDacte:Say(nLInic,  0300, "NORMAL", oFont08)
EndIf
(cAliasAll)->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tomador do Servico                                               Ё
//Ё 0 - Remetente;                                                   Ё
//Ё 1 - Expedidor;                                                   Ё
//Ё 2 - Recebedor;                                                   Ё
//Ё 3 - Destinatario;                                                Ё
//Ё 4 - Outros. (Consignatario / Despachante)                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Forma de Pagamento do Servico                                    Ё
//Ё 0 - Pago / 1 - A pagar / 2 - Outros                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ( ((cAlias)->DT6_CLIREM = (cAlias)->DT6_CLIDEV) .and.;
	((cAlias)->DT6_LOJREM = (cAlias)->DT6_LOJDEV) )
	oDacte:Say(nLInic,  0635, "REMETENTE"  , oFont08)
	oDacte:Say(nLInic,  1035, "PAGO"       , oFont08)
ElseIf ( ((cAlias)->DT6_CLIDES = (cAlias)->DT6_CLIDEV) .and.;
	((cAlias)->DT6_LOJDES = (cAlias)->DT6_LOJDEV) )
	oDacte:Say(nLInic,  0635, "DESTINATаRIO"  , oFont08)
	oDacte:Say(nLInic,  1035, "A PAGAR"       , oFont08)
ElseIf ( ((cAlias)->DT6_CLICON = (cAlias)->DT6_CLIDEV) .And.;
	((cAlias)->DT6_LOJCON = (cAlias)->DT6_LOJDEV) ) .Or.;
	( ((cAlias)->DT6_CLIDPC = (cAlias)->DT6_CLIDEV) .And.;
	((cAlias)->DT6_LOJDPC = (cAlias)->DT6_LOJDEV) )
	oDacte:Say(nLInic,  0635, "OUTROS"  , oFont08)
	oDacte:Say(nLInic,  1035, "OUTROS"  , oFont08)
Else
	oDacte:Say(nLInic,  0635, "EXPEDIDOR"  , oFont08)
	oDacte:Say(nLInic,  1035, "OUTROS"     , oFont08)
EndIf

oDacte:Line(nLInic, 1890, nLFim           , 1890 )
oDacte:Say(nLInic,  1450, aCab[6], oFont08)
oDacte:Say(nLInic,  1900, AllTrim((cAlias)->DES_SUFRAMA), oFont08)

Return


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁTms620CompЁ Autor ЁAndre Sperandio        Ё Data Ё04/12/09  Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁFuncao responsavel por montar o BOX com as informacoes do	  Ё╠╠
╠╠Ё          Ёcomponentes do frete e impostos									  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   |			                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Tms620Comp()

Local cAliasDT8   := GetNextAlias()
Local cAliasRBC	:= ''
Local cLabel      := ''
Local nSoma       := 0
Local nCInic      := 0			// Coluna Inicial
Local oFont08     := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Local oFont08N    := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Local oFont10N    := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Local lControl    := .F.
Local nCount      := 0
Local nCount_2    := 0
Local cSitTriba	:= "Sit Trib"
Local cBaseIcms	:= ''			//-- Base de Calculo
Local cBaseRet		:= ''			//-- Base ICMS Retido
Local cAliqIcms	:= ''			//-- Aliquota ICMS
Local cValIcms		:= ''			//-- Valor ICMS
Local cRedBcCalc	:= ''			//-- "Red.Bc.Calc." 
Local cIcmsSt		:= ''			//-- ICMS ST


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: COMPONENTES DA PRESTACAO                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 26
nDifEsq := 168
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

oDacte:Box(nLInic , 0030, (nLFim + nDifEsq)                             , 2370)
oDacte:Say(nLInic , 0850, "Componentes do Valor da PrestaГЦo de ServiГo", oFont08N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: VALOR TOTAL DO SERVICO                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 12
nDifEsq := 150
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

oDacte:Box(nLInic , 1700, (nLFim + nDifEsq), 2370)
oDacte:Line(nLInic, 0030, nLInic           , 2370) // Linha: Componentes da Prestacao

nCInic := 35
For nCount := 1 To 6
	lControl := !lControl
	
	If (lControl == .T.)
		cLabel := "Nome"
	Else
		cLabel := "Valor"
	EndIf
	
	If (nCount > 1)
		oDacte:Line(nLInic, (nCInic - 5), (nLFim + nDifEsq), (nCInic - 5)) // Linha: Separador
	EndIf
	
	oDacte:Say(nLInic , nCInic, cLabel, oFont08N)
	nCInic += 278
Next nCount

oDacte:Say(nLInic , 1710, "Valor Total do ServiГo", oFont10N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Componentes do Valor da Prestacao de Servico                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁDT8 - Componentes do Frete                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma    := 12
nDifEsq  := 50
nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim    := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
nCount   := 0
nCount_2 := 0
lControl := .F.

cQuery := ''
cQuery += " SELECT DOCCOMP.DT8_VALTOT, " +CRLF
cQuery += " 		 COMP.DT3_DESCRI " +CRLF
cQuery += "   FROM " + RetSqlName('DT8') + " DOCCOMP " +CRLF
cQuery += " 		 INNER JOIN  " + RetSqlName('DT3') + " COMP " +CRLF
cQuery += " 				   ON ( COMP.DT3_FILIAL='" + xFilial("DT3") + "'" +CRLF
cQuery += " 					AND COMP.DT3_FILIAL = DOCCOMP.DT8_FILIAL " +CRLF
cQuery += "						AND COMP.DT3_CODPAS = DOCCOMP.DT8_CODPAS " +CRLF
cQuery += "						AND COMP.D_E_L_E_T_=' ')" +CRLF
cQuery += "  WHERE DOCCOMP.DT8_FILIAL  = '" + xFilial("DT8") + "'" +CRLF
cQuery += "    AND DOCCOMP.DT8_FILDOC  = '" + AllTrim((cAlias)->DT6_FILDOC)	+ "'" +CRLF
cQuery += "    AND DOCCOMP.DT8_DOC     = '" + AllTrim((cAlias)->DT6_DOC)		+ "'" +CRLF
cQuery += "    AND DOCCOMP.DT8_SERIE   = '" + AllTrim((cAlias)->DT6_SERIE)	+ "'" +CRLF
cQuery += "    AND DOCCOMP.D_E_L_E_T_  = ' '"
cQuery := ChangeQuery(cQuery)

DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasDT8, .F., .T.)

nCInic := 35
While !(cAliasDT8)->(Eof())
	nCount += 2
	oDacte:Say(nLInic, nCInic, SubStr(AllTrim((cAliasDT8)->DT3_DESCRI),1,12)   , oFont08)
	
	nCInic += 278
	oDacte:Say(nLInic, nCInic, Transform((cAliasDT8)->DT8_VALTOT, '@E 9,999999.99'), oFont08)
	
	nCInic += 278
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё FORCAR A "QUEBRA" DA LINHA, SENDO 6 CAMPOS POR LINHA.                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ( (mod(nCount,6)) == 0 )
		nCount_2 += 1
		
		Do Case
			Case ( nCount_2 == 1 )
				cLabel := Transform((cAlias)->DT6_VALFAT,'@E 999999.99')
			Case ( nCount_2 == 2 )
				cLabel := ""
			Case ( nCount_2 == 3 )
				oDacte:Line(nLInic, 1700, nLInic           , 2370) // Linha: VALOR A RECEBER
				cLabel := "Valor a Receber"
			Case ( nCount_2 == 4 )
				cLabel := Transform((cAlias)->DT6_VALFAT,'@E 999999.99')
		EndCase
		
		oDacte:Say(nLInic , 1710, cLabel, oFont10N)
		
		nSoma    := 12
		nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nCInic   := 35
	EndIf
	
	(cAliasDT8)->(DbSkip())
EndDo

For nCount := (1 + nCount) To 24
	lControl := !lControl
	nCInic   += 278
	cLabel   := ""
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё FORCAR A "QUEBRA" DA LINHA, SENDO 6 CAMPOS POR LINHA.                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ( (mod(nCount,6)) == 0 )
		nCount_2 += 1
		
		Do Case
			Case ( nCount_2 == 1 )
				cLabel := PadL(Transform((cAlias)->DT6_VALFAT,'@E 999999.99'),20)
			Case ( nCount_2 == 2 )
				cLabel := ""
			Case ( nCount_2 == 3 )
				oDacte:Line(nLInic, 1700, nLInic, 2370) // Linha: VALOR A RECEBER
				cLabel := "Valor a Receber"
			Case ( nCount_2 == 4 )
				cLabel := PadL(Transform((cAlias)->DT6_VALFAT,'@E 999999.99'),20)
		EndCase
		
		oDacte:Say(nLInic , 1710, cLabel, oFont10N)
		
		nSoma    := 12
		nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
		nCInic   := 35
	EndIf
Next nCount

(cAliasDT8)->(dbCloseArea())		

	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: INFORMACOES RELATIVAS AO IMPOSTO                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 12
nDifEsq := 64
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

oDacte:Box(nLInic , 0030, (nLFim + nDifEsq)                 , 2370)
oDacte:Say(nLInic , 0900, "InformaГУes Relativas ao Imposto", oFont08N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё INFORMACOES RELATIVAS AO IMPOSTO                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 12
nDifEsq := 30
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

oDacte:Line(nLInic, 0030, nLInic               , 2370)
oDacte:Line(nLInic, 0990, (nLFim + nDifEsq)    , 0990) // Linha: Separador Base de Calculo
oDacte:Line(nLInic, 1310, (nLFim + nDifEsq)    , 1310) // Linha: Separador Aliq.ICMS
oDacte:Line(nLInic, 1490, (nLFim + nDifEsq)    , 1490) // Linha: Separador Valor ICMS
oDacte:Line(nLInic, 1810, (nLFim + nDifEsq)    , 1810) // Linha: Separador %Red Bc.Calc
oDacte:Line(nLInic, 2060, (nLFim + nDifEsq)    , 2060) // Linha: Separador ICMS ST

oDacte:Say(nLInic , 0035, "SituaГЦo TributАria", oFont08N)
oDacte:Say(nLInic , 1000, "Base de CАlculo"    , oFont08N)
oDacte:Say(nLInic , 1320, "Aliq.ICMS"          , oFont08N)
oDacte:Say(nLInic , 1500, "Valor ICMS"         , oFont08N)
oDacte:Say(nLInic , 1820, "%Red.Bc.Calc."      , oFont08N)
oDacte:Say(nLInic , 2070, "ICMS ST"            , oFont08N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cAliasImp := GetNextAlias()

cQuery := " SELECT SFT.FT_NFISCAL, SFT.FT_SERIE, SFT.FT_CLASFIS, " + CRLF
cQuery += " 		 MAX(SFT.FT_ALIQICM) FT_ALIQICM, " + CRLF
cQuery += " 		 SUM(SFT.FT_BASEICM) FT_BASEICM, " + CRLF
cQuery += "        SUM(SFT.FT_VALICM) FT_VALICM,   " + CRLF
cQuery += " 		 SUM(SFT.FT_BASERET) FT_BASERET, " + CRLF
cQuery += " 		 SUM(SFT.FT_ICMSRET) FT_ICMSRET  " + CRLF
cQuery += "   FROM " + RetSqlName('SFT') + " SFT  " + CRLF
cQuery += "  WHERE SFT.FT_FILIAL		= '" + xFilial('SFT') + "'" + CRLF

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se o tipo de Conhecimento for de Complemento, seleciona as      Ё
//Ёinformacoes do CTR principal, pois o complemento nao tem DTC     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 6, Len(DT6->DT6_DOCTMS)) .Or.;
	AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 7, Len(DT6->DT6_DOCTMS)) .Or.;
	AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 8, Len(DT6->DT6_DOCTMS)) .Or.;
	AllTrim((cAlias)->DT6_DOCTMS) == "M"
	cQuery += "    AND SFT.FT_NFISCAL	= '" + (cAlias)->DT6_DOCDCO + "'" + CRLF
	cQuery += "    AND SFT.FT_SERIE		= '" + (cAlias)->DT6_SERDCO + "'" + CRLF
ElseIf AllTrim((cAlias)->DT6_DOCTMS) == StrZero( 2, Len(DT6->DT6_DOCTMS))
	cQuery += "    AND SFT.FT_NFISCAL	= '" + (cAlias)->F3_NFISCAL   + "'" + CRLF
	cQuery += "    AND SFT.FT_SERIE		= '" + (cAlias)->F3_SERIE + "'" + CRLF
EndIf

cQuery += "    AND SFT.D_E_L_E_T_	= ' '" + CRLF
cQuery += "  GROUP BY SFT.FT_NFISCAL, SFT.FT_SERIE, SFT.FT_CLASFIS "
cQuery := ChangeQuery(cQuery)

DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasImp, .F., .T.)

If !(cAliasImp)->(Eof())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Seleciona a descricao da Substituicao Tributaria.                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cAliasD2 := GetNextAlias()
	cQuery := " SELECT SX5.X5_DESCRI"
	cQuery += " FROM "
	cQuery += 	RetSqlName("SX5") + " SX5 "
	cQuery += " WHERE "
	cQuery += "		 SX5.X5_FILIAL ='"  + xFilial("SX5") + "'"
	cQuery += " AND SX5.X5_TABELA ='S2'"
	cQuery += " AND SX5.X5_CHAVE  ='" + SUBSTR((cAliasImp)->FT_CLASFIS,2,2) + "'"
	cQuery += " AND SX5.D_E_L_E_T_<>'*'"
	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasD2, .F., .T.)
	
	If !(cAliasD2)->(Eof())
		cSitTriba := SUBSTR((cAliasImp)->FT_CLASFIS,2,2) + " - " + SubStr(AllTrim((cAliasD2)->X5_DESCRI),1,40)
	EndIf
	(cAliasD2)->(DbCloseArea())

	//-- Inicio % de Reducao Base Calculo ICM
	If SubStr((cAliasImp)->FT_CLASFIS, 2, 2) == '00'

		cBaseIcms	:= (cAliasImp)->FT_BASEICM
		cAliqIcms	:= (cAliasImp)->FT_ALIQICM
		cValIcms		:= (cAliasImp)->FT_VALICM 

	ElseIf SubStr((cAliasImp)->FT_CLASFIS, 2, 2) $ "40,41,51"

		//зддддддддддддддддддддддддддддддддддддддддд©
		//Ё ICMS Isento, nao Tributado ou diferido  Ё
		//Ё - 40: ICMS Isencao                      Ё
		//Ё - 41: ICMS Nao Tributada                Ё
		//Ё - 51: ICMS Diferido                     Ё
		//юддддддддддддддддддддддддддддддддддддддддды
		cBaseIcms	:= (cAliasImp)->FT_BASEICM	
		cAliqIcms	:= (cAliasImp)->FT_ALIQICM	
		cValIcms		:= (cAliasImp)->FT_VALICM

	ElseIf SubStr((cAliasImp)->FT_CLASFIS, 2, 2) $ "10,30,60,70" 

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё - 80: ICMS pagto atribuido ao tomador ou ao 3o previsto para    Ё
		//Ё substituicao tributaria                                         Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cBaseRet		:= (cAliasImp)->FT_BASERET	
		cAliqIcms 	:= (cAliasImp)->FT_ALIQICM	
		cIcmsSt		:= (cAliasImp)->FT_ICMSRET	

	ElseIf SubStr((cAliasImp)->FT_CLASFIS, 2, 2) $ '20,90' .Or. AllTrim((cAliasDT6)->CFOP) $ "5932,6932"

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё - 81: ICMS DEVIDOS A OUTRAS UF'S                                Ё
		//Ё - 90: ICMS Outros                                               Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cAliasRBC := GetNextAlias()
		cQuery := " SELECT F4_BASEICM " + CRLF
		cQuery += "   FROM " + RetSqlName("SD2") + " D2," + RetSqlName("SF4") + " F4 "  + CRLF
		cQuery += "  WHERE D2.D2_FILIAL	= '"  + xFilial('SD2')	+ "'" + CRLF
		cQuery += "    AND D2.D2_DOC		= '"  + (cAlias)->F3_NFISCAL	+ "'" + CRLF
		cQuery += "    AND D2.D2_SERIE 	= '"  + (cAlias)->F3_SERIE		+ "'" + CRLF
		cQuery += "    AND D2.D2_CLIENTE	= '"  + (cAlias)->F3_CLIEFOR	+ "'" + CRLF
		cQuery += "    AND D2.D2_LOJA		= '"  + (cAlias)->F3_LOJA		+ "'" + CRLF
		cQuery += " 	AND D2.D_E_L_E_T_<>'*'" + CRLF

		cQuery += "    AND F4.F4_FILIAL	= '"  + xFilial('SF4') + "'" + CRLF
		cQuery += "    AND F4.F4_CODIGO	= D2.D2_TES" + CRLF
		cQuery += "    AND F4.D_E_L_E_T_<>'*'"
		cQuery := ChangeQuery(cQuery)

		DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasRBC, .F., .T.)

		If !(cAliasRBC)->(Eof())
			cRedBCalc := AllTrim(Str(100-(cAliasRBC)->F4_BASEICM ))
		EndIf

		(cAliasRBC)->(DbCloseArea())

		cBaseRet		:= (cAliasImp)->FT_BASERET	
		cAliqIcms	:= (cAliasImp)->FT_ALIQICM	
		cIcmsSt		:= (cAliasImp)->FT_ICMSRET	
									   	
	EndIf 	
	
EndIf
(cAliasImp)->(DbCloseArea())

nSoma   := 12
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma

oDacte:Say(nLInic , 0035, cSitTriba                          	 , oFont08)
oDacte:Say(nLInic , 1000, Transform(cBaseIcms ,'@E 999999.99'), oFont08)
oDacte:Say(nLInic , 1000, Transform(cBaseRet  ,'@E 999999.99'), oFont08)
oDacte:Say(nLInic , 1320, Transform(cAliqIcms ,'@E 999999.99'), oFont08)
oDacte:Say(nLInic , 1500, Transform(cValIcms  ,'@E 999999.99'), oFont08)
oDacte:Say(nLInic , 1820, Transform(cRedBcCalc,'@E 999999.99'), oFont08)
oDacte:Say(nLInic , 2070, Transform(cIcmsSt   ,'@E 999999.99'), oFont08)

Return


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁTmsr620CmpЁ Autor ЁAndre Sperandio        Ё Data Ё04/12/09  Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁFuncao responsavel por montar o BOX relativo as informacoes Ё╠╠
╠╠Ё          Ёdos componentes e valores complementados						  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   |			                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Tmsr620Cmp()

Local nCount    := 0
Local nCount_2  := 0
Local nSoma     := 0
Local oFont08   := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Local oFont08N  := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Local lControl  := .F.
Local cAliasChv := ''


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOX: COMPONENTES DO VALOR DA PRESTACAO DO SERVICO                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 20
nDifEsq := 282
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

oDacte:Box(nLInic , 0030, (nLFim + nDifEsq)       , 2370) //
oDacte:Say(nLInic , 0850, "Componentes do Valor da PrestaГЦo do ServiГo", oFont08N)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma   := 12
nDifEsq := 250
nLInic  += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim   := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)

oDacte:Line(nLInic, 0030, nLInic              , 2370)		// Linha: DOCUMENTOS ORIGINARIOS
oDacte:Line(nLInic, 1165, (nLFim + nDifEsq)   , 1165)	// Linha: Separador DOCUMENTOS ORIGINARIOS

oDacte:Say(nLInic , 0035, "Chave do CT-e Complementado", oFont08N)
oDacte:Say(nLInic , 0840, "Valor Complementado", oFont08N)
oDacte:Say(nLInic , 1175, "Chave do CT-e Complementado", oFont08N)
oDacte:Say(nLInic , 2040, "Valor Complementado", oFont08N)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nSoma    := 12
nDifEsq  := 50
nLInic   += Char2PixV(oDacte,"X",oFont08N) + nSoma
nLFim    := (nLInic + Char2PixV(oDacte,"X",oFont08N) + nSoma)
nCount   := 0
nCount_2 := 0
lControl := .F.


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё COMPONENTES DO VALOR DA PRESTACAO DO SERVICO                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//-- Query para pesquisar a chave do CTE original
cAliasChv :=  GetNextAlias()
cQuery := ''
cQuery += " SELECT DT6.DT6_CHVCTE " +CRLF
cQuery += "   FROM " + RetSqlName('DT6') + " DT6 " +CRLF
cQuery += "  WHERE DT6.DT6_FILIAL = '" + xFilial('DT6') + "'" +CRLF
cQuery += "    AND DT6.DT6_FILDOC = '" + (cAlias)->DT6_FILDCO + "'" +CRLF
cQuery += "    AND DT6.DT6_DOC    = '" + (cAlias)->DT6_DOCDCO + "'" +CRLF
cQuery += "    AND DT6.DT6_SERIE  = '" + (cAlias)->DT6_SERDCO + "'" +CRLF
cQuery += "    AND DT6.D_E_L_E_T_ = ' '"
							
cQuery := ChangeQuery(cQuery)

DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasChv, .F., .T.)

nCount   := 0
While !(cAliasChv)->(Eof())
	
	nCount   += 1
	lControl := !lControl
	
	If nCount < 9

		If (lControl == .T.)
			oDacte:Say(nLInic, 0045, Transform(AllTrim((cAliasChv)->DT6_CHVCTE),"@!")				, oFont08)
			oDacte:Say(nLInic, 0840, PadL(Transform((cAlias)->DT6_VALFAT,'@E 999999.99'),20)	, oFont08)
		Else
			oDacte:Say(nLInic, 1175, Transform(AllTrim((cAliasChv)->DT6_CHVCTE),"@!")				, oFont08)
		EndIf
		
	EndIf

	(cAliasChv)->(DbSkip())

EndDo

// Solicitacao para que sejam "calculadas" as linhas faltantes para completar o BOX
nLInic  := CalcLinha((1 + nCount), 16, nLInic, 12, oDacte, oFont08N, 2) 
(cAliasChv)->(dbCloseArea())

Return

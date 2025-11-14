#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RTMSR29.CH"

Static cArqTrbR29   := ""			// Cria o Arquivo de Trabalho
//==========================================================================================
/*{Protheus.doc} RTMSR29
FUNÇÃO PARA VERIFICAR OS REGISTROS QUE FORAM SELECIONADOS PARA A IMPRESSÃO DA ETIQUETA
@author     Fanny Suzuki 
@since      10/10/2014
@project    MAN0000027_EF_030
@version    P11
@return     lRetorno
@menu       
@Param      cAliasMrk
@Obs        
*/
//==========================================================================================

User Function RTMSR29()
Local aAreaAtu 	:=  GetArea() 	 // Recebe a Area Atual
Private aRotina	:= MenuDef()	 // Recebe o MenuDef

// Monta a Tela de Impressao	
R29SelEtq()

RestArea(aAreaAtu)

Return

//==========================================================================================
/*{Protheus.doc} RTMSR29I
FUNÇÃO PARA Imprimir as Etiquetas
@author     Fanny Suzuki 
@since      10/10/2014
@project    MAN0000027_EF_030
@version    P11
@return     lRetorno
@menu       
@Param      cAliasMrk
@Obs        
*/
//==========================================================================================

User Function RTMSR29I(aEtqts)

Local aArea     := GetArea()	// Recebe a Area ativa
Local cCodEti	:= ""				// Codigo da Etiqueta a ser impressa
Local cFilOri	:= ""				// Recebe o codigo da Etiqueta
Local nVol		:= 0				// Numero do volume referente a etiqueta que será impressa
Local nTotVol	:= 0				// Total de etiquetas ref NF
Local cLocImp	:= ""				// Parametro que carrega o código da configuração de impressão cadastrada na CB5
Local nQtdImp	:= 0				// Quantidade a ser impressa de uma mesma etiqueta
Local aRetEtqs 	:= {}			// Retorna as etiquetas
Local nCount 	:= 0				// Recebe o contador
Local aRetParam	:= {}			// Recebe o Retorno dos parametros
Local cAliasQry	:= "" 			// Recebe o Proximo Alias Disponivel

Default aEtqts := {}


//==========================================================================================
// CHAMA FUNÇÃO PARAMBOX PARA PASSAR PARAMETROS DO TIPO DE IMPRESSÃO / QTD
//==========================================================================================

aRetParam := aClone(RTMS29PAR())
If Empty(aRetParam)
	RestArea(aArea)
	Return {}
Endif
        	
//==========================================================================================
// PARAMETROS INFORMADOS NA FUNÇÃO ANTERIOR
//==========================================================================================
        
cLocImp	:= aRetParam[01]
nQtdImp	:= aRetParam[02]

//==========================================================================================
// CHAMA FUNÇÃO PARA VALIDAR CADASTRO DA IMPRESSORA QUE MONTA O MSCBPRINTER
//==========================================================================================
                      	
If !CB5SetImp(cLocImp)
	RestArea(aArea)
	Return {}
Endif 
	
//==========================================================================================
// VERIFICA REGISTROS SELECIONADOS
//==========================================================================================
dbSelectArea("DDR")
DDR->( dbSetOrder(1) )
 	
For nCount := 1 to Len(aEtqts) 
  
    cCodEti 	:= aEtqts[nCount][1]
    cFilOri 	:= aEtqts[nCount][2]
    
    If DDR->( dbSeek( FwxFilial("DDR") + cFilOri + cCodEti ) ) 
    	
    	cAliasQry	:= GetNextAlias() 
		cQuery := " SELECT MAX(DDR_SEQIMP)AS SEQ	 "
		cQuery += " ,COUNT(DDR_SEQIMP) AS QTDVOL 	 " 
		cQuery += " FROM " + RetSqlName("DDR") 
		cQuery += " WHERE                     		 "
		cQuery += " 	DDR_FILIAL	= '"+ FWxFilial("DDR") +"'   	 "
		cQuery += " 	AND DDR_FILNFC	= '"+ DDR->DDR_FILNFC +"'   "
		cQuery += " 	AND DDR_NUMNFC	= '"+ DDR->DDR_NUMNFC +"'   "
		cQuery += " 	AND DDR_SERNFC	= '"+ DDR->DDR_SERNFC +"'   "
		cQuery += " 	AND DDR_LOTNFC	= '"+ DDR->DDR_LOTNFC +"'   "
		cQuery += " 	AND DDR_CODPRO	= '"+ DDR->DDR_CODPRO +"'   "
		cQuery += "     AND D_E_L_E_T_ = ' '						"
		
		cQuery :=  ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cAliasQry, .F., .T. )
		
		dbSelectArea(cAliasQry)

		If (cAliasQry)->(!Eof()) 
    	
    	
	    	// Define a Sequencia de Impressao 
	    	If DDR->DDR_FIMP == '1'
				nVol := DDR->DDR_SEQIMP
			Else
				 
				nVol := (cAliasQry)->SEQ + 1
	    	EndIf
	    	
			nTotVol	:= (cAliasQry)->QTDVOL
			
			//Imprime a Etiqueta	
			If TMSR29PETQ(cCodEti,cFilOri,nVol,nTotVol,nQtdImp) 
				AADD(aRetEtqs,{cCodEti,cFilOri})
			EndIf
		
		EndIf
			
		(cAliasQry)->(dbCloseArea())  
		
	EndIf
Next nCount

RestArea(aArea)

Return aRetEtqs

//==========================================================================================
/*{Protheus.doc} TMSR29PETQ()
IMPRIME ETIQUETA - TMSA 050
@author     Fanny Suzuki 
@since      10/10/2014
@project    MAN0000027_EF_030
@version    P11
@return     lRetorno
@menu       
@Param    	cCodEti // Código da Etiqueta
@Param    	cFilOri // Filial de Origem da Etiqueta
@Param 		cVol 	// Número do Volume
@Param 		nTotVol	// Quantidade total dos volumes
@Param 		nQtdImp	// Número de impressão por etiqueta 	
@Obs        
*/
//==========================================================================================

Static Function TMSR29PETQ(cCodEti,cFilOri,nVol,nTotVol,nQtdImp)

Local cTipoBar  := 'MB07'			// CODE 128 - Tipo do código de barras
Local nLinH     := 0 				// Linha para posicionamento da etiqueta
Local nLinV     := 0 				// Coluna para posicionamento da etiqueta
Local cTamFont  := "020,020"		// Variavel para informar o tamanho da fonte a ser impressa na etiqueta
Local cLogo     := "LOGO.GRF"		// Nome do arquito a ser impresso na etiqueta
Local cNumNf	:= ""					// Recebe o Numero da Nota
Local cSerNf	:= ""					// Recebe a serie da nota
Local cFilDes   := ""				// Recebe a Filial de Destino	
Local cRemet    := ""				// Recebe o nome do Cliente remetente	 
Local cDestin   := ""				// Recebe o Nome do cliente destinatario
Local cRota     := ""				// Recebe a Rota
Local cMunic    := ""				// Recebe o Municipio
Local cEstado   := ""				// Recebe o Estado
Local cRotac    := "N"				// Recebe a Rotação de Impressão
Local cCodPro	:= ""					// Recebe o Codigo do Produto
Local cQuery	:= ""					// Recebe a Query	
Local cAliasQry := GetNextAlias()  // Recebe o Proximo alias disponivel
Local aArea     := GetArea()		// Recebe a Area atual
Local lRet 		:= .F.				// Recebe o Retorno

Default cCodEti	:= ""
Default cFilOri	:= ""
Default nVol	:= 0
Default nTotVol	:= 0
Default nQtdImp := 0

DbSelectarea("DDR")                 // Cadastro de Etiquetas de volume
DDR->(DbSetOrder( 1 ))              // Indice - Filial + FilialOrigem + NumNfc

//==========================================================================================
// SELECIONA REGISTROS REFERENTE A NF/SERIE POSICIONADA PARA GERAÇÃO DE ETIQUETA
//==========================================================================================

cQuery := " SELECT "
cQuery +=    	" DTC_FILIAL, DTC_FILORI, DTC_NUMNFC, DTC_SERNFC, DTC_QTDVOL, DTC_CDRDES, "
cQuery +=    	" DDR_FILIAL, DDR_FILORI, DDR_NUMNFC, DDR_SERNFC, DDR_CODETI, "
cQuery +=    	" DTC_CLIDES, DTC_LOJDES, DDR_LOTNFC, DDR_CODPRO, "
cQuery +=    	" DTC_CLIREM, DTC_LOJREM, DTC_ROTA, DDR_FIMP, DDR_FIMP, "
cQuery +=    	" A1_FILIAL, A1_COD, A1_LOJA, A1_NREDUZ, A1_MUN, A1_EST "
cQuery += " FROM "+ RetSqlName("DDR") + " DDR "         // Tabela - Etiqueta de volume                 
cQuery += " INNER JOIN "+ RetSqlName("DTC") + " DTC "   // Tabela - Doc de cliente para transporte          
cQuery +=    	" ON DTC.DTC_FILORI = DDR.DDR_FILORI "                    
cQuery +=    	" AND DTC.DTC_NUMNFC = DDR.DDR_NUMNFC "           
cQuery +=    	" AND DTC.DTC_SERNFC = DDR.DDR_SERNFC "
cQuery +=       " AND DTC.DTC_CLIREM = DDR.DDR_CLIREM "
cQuery +=       " AND DTC.DTC_LOJREM = DDR.DDR_LOJREM "
cQuery +=       " AND DTC.DTC_FILIAL = '"+ FWxFilial("DTC") +"' "  
cQuery += " INNER JOIN "+ RetSqlName("SA1") + " SA1 "   // Tabela - Cliente                  
cQuery +=       " ON DTC.DTC_CLIREM = SA1.A1_COD "                    
cQuery +=       " AND DTC.DTC_LOJREM = SA1.A1_LOJA "  
cQuery +=       " AND SA1.A1_FILIAL = '"+ FWxFilial("SA1") +"' "  
cQuery += " WHERE "    
cQuery +=    " DDR.DDR_CODETI = '" + cCodEti + "'" 
cQuery +=    " AND DDR.DDR_FILORI = '" + cFilOri + " ' " 
cQuery +=    " AND DDR.D_E_L_E_T_ = ' ' " 
cQuery +=    " AND DTC.D_E_L_E_T_ = ' ' "
cQuery +=    " AND SA1.D_E_L_E_T_ = ' ' "    

cQuery :=  ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cAliasQry, .F., .T. )

dbSelectArea(cAliasQry)

If (cAliasQry)->(!Eof())       

	MSCBLOADGRF(cLogo)             // Carrega Imagem - Arq tipo GRF, gerado através do PCX ou TIF no software fornecido pelo fabricante da zebra  
	
	//==========================================================================================
	// GRAVA/TRATA VARIAVEIS A SEREM IMPRESSAS
	//==========================================================================================
	                                   
	cNumNf    	:= AllTrim((cAliasQry)->DDR_NUMNFC)
	cSerNf    	:= AllTrim((cAliasQry)->DDR_SERNFC)
	cFilDes   	:= Posicione("DUY",1,xFilial("DUY") + (cAliasQry)->DTC_CDRDES, "DUY_FILDES") // Tabela - Grupos de regiões
	cEstado   	:= AllTrim((cAliasQry)->A1_EST)
	cRemet    	:= AllTrim((cAliasQry)->A1_NREDUZ)
	cDestin   	:= Posicione("SA1",1,xFilial("SA1") + (cAliasQry)->DTC_CLIDES + (cAliasQry)->DTC_LOJDES,"A1_NREDUZ")
	cMunic    	:= Posicione("SA1",1,xFilial("SA1") + (cAliasQry)->DTC_CLIDES + (cAliasQry)->DTC_LOJDES,"A1_MUN")
	cCodPro		:= AllTrim((cAliasQry)->DDR_CODPRO)
	cRota    	:= AllTrim((cAliasQry)->DTC_ROTA)
	   	            
       
	//==========================================================================================
	// MONTA LAYOUT DA ETIQUETA E IMPRIME A QUANTIDADE DE VEZES SOLICITADA
	//==========================================================================================
	MSCBBEGIN(nQtdImp,6,93)              // Inicia Construção de lay-out da etiqueta
	MSCBBOX(02,05,130,093,2)            // Borda Grande Etiqueta
	MSCBGRAFIC(005,010,"LOGO")
	MSCBSAY(nLinV+035,nLinH+010, STR0001 +cNumNf+'-'+cSerNf,   cRotac,"9",cTamFont)	  		// "NF-SERIE: "
	MSCBSAY(nLinV+035,nLinH+015, STR0002 +cFilOri,              cRotac,"9",cTamFont)  		// "FIL.ORI: "
	MSCBSAY(nLinV+035,nLinH+020, STR0003 +cFilDes,               cRotac,"9",cTamFont) 		// "FIL.DES: "
	MSCBSAY(nLinV+035,nLinH+025, STR0004 + cValToChar(nVol) +'/'+ cValToChar(nTotVol) ,      cRotac,"9",cTamFont) // "VOLUME: "
	MSCBSAY(nLinV+035,nLinH+030, STR0005 +cCodPro,                cRotac,"9",cTamFont)		// "PROD.: "
	MSCBSAY(nLinV+035,nLinH+035, STR0006 +cRota,                   cRotac,"9",cTamFont) 	// "ROTA: "
	MSCBSAY(nLinV+005,nLinH+040, STR0007 ,                        cRotac,"9",cTamFont)  	// "REMET.: "
	MSCBSAY(nLinV+035,nLinH+040, cRemet  ,                           cRotac,"9",cTamFont) 
	MSCBSAY(nLinV+005,nLinH+045, STR0008 ,                       cRotac,"9",cTamFont) 	   	// "DESTIN.: "
	MSCBSAY(nLinV+035,nLinH+045, cDestin ,                          cRotac,"9",cTamFont) 
	MSCBSAY(nLinV+005,nLinH+050, STR0009 ,                     cRotac,"9",cTamFont)			// "CID.DEST.: "
	MSCBSAY(nLinV+045,nLinH+050, cMunic,                           cRotac,"9",cTamFont) 	
	MSCBSAYBAR(nLinH+035,nLinV+065,AllTrim(cCodEti),    cRotac,cTipoBar,8.36,.F.,.T.,.F.,,3,2,.F.,.F.,"1",.T.) // Imprime código de barra
	MSCBEND()           // Finaliza montagem de imagem
	MSCBCLOSEPRINTER()
	
	//==========================================================================================
	// ALTERA O CAMPO DDR_IMP COM 1 = ETIQUETA IMPRESSA E O CAMPO SEQUENCIA DE IMPRESSAO
	//==========================================================================================
	             
	DbSelectarea("DDR")     // Cadastro de Etiquetas de volume
	DDR->(DbSetOrder( 1 ))  // Indice - Filial + FilialOrigem + CodEtiqueta
	            
	IF DDR->(DbSeek( FWxFilial( "DDR" ) + cFilOri + cCodEti ))
		Reclock("DDR",.F.)
		DDR->DDR_FIMP 	:= "1"
		DDR->DDR_SEQIMP := nVol
		DDR->(MsUnlock("DDR"))  
		
		lRet := .T.
	ENDIF     
	            

EndIf

(cAliasQry)->(dbCloseArea())  
       
RestArea(aArea)

Return lRet

//==========================================================================================
/*/{Protheus.doc} RTMS29PAR()
MONTA TELA PARA INFORMAR O CODIGO DO CADASTRO DE IMPRESSORA A SER UTILIZADA P/ IMPRESSÃO DE ETIQUETA
@author     Fanny Suzuki 
@since      10/10/2014
@project    MAN0000027_EF_030
@version    P11
@return     {cLocImp,nQtdImp}
@menu       
@Param      
@Obs        
/*/
//==========================================================================================

Static Function RTMS29PAR()
	
Local aParamBox   := {}								// Recebe o Array do Parambox
Local aRet        := {}								// Recebe o Retorno
Local cLocImp     := Space(TamSX3("CB5_CODIGO")[1])	// Cadastro do local de impressão / qtd de etq
Local nQtdImp     := 0								// Recebe a Quantidade de copias de impressão

Private cCadastro := "xParambox"

//==========================================================================================
// MONTAGEM DO VETOR A SER PASSADO NESSA FUNÇÃO
//==========================================================================================

aAdd(aParamBox,{1,STR0010,Space(6),"@!","","CB5TMS",".T.",50,.F.}) //"Local de Impressão"

aAdd(aParamBox,{1,STR0011,1,"@E 99","","",".T.",02,.T.})      // "Quantidade de Etiquetas" 

If !ParamBox(aParamBox,STR0012,@aRet,,,.T.,,,,,.T.,) //"Teste Parâmetros..."
	Return {}
Endif

cLocImp := MV_PAR01
nQtdImp := MV_PAR02

Return {cLocImp,nQtdImp}

/*/-----------------------------------------------------------
{Protheus.doc} R29SelEtq()
Monta o Browse de etiquetas

Uso: SIGATMS

@sample
//R29SelEtq()

@author Paulo Henrique Correa Cardoso
@since 09/03/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function R29SelEtq()
Local aRet 		:= {}				// Recebe os Retornos
Local cDataDe	 	:= ""				// Recebe a Data Inicial
Local cDataAte	:= ""				// Recebe a Data Final
Local cCliRemDe	:= ""				// Recebe o Cliente Remetente De
Local cCliRemAte	:= ""				// Recebe o Cliente Remetente Ate
Local cLojRemAte	:= ""				// Recebe a loja do Cliente Remetente Ate
Local cLojRemDe	:= ""				// Recebe a loja do Cliente Remetente De
Local cEtqDe	 	:= ""				// Recebe a Etiqueta De
Local cEtqAte	 	:= ""				// Recebe a Etiqueta Ate
Local cFilNfcDe	:= ""				// Recebe a filial da Nfc De
Local cFilNfcAte 	:= ""				// Recebe a filial da Nfc Ate
Local cNfcDe	 	:= ""				// Recebe a Nfc De
Local cNfcAte 	:= ""				// Recebe a Nfc Ate
Local cSerNfcDe	:= ""				// Recebe a serie da Nfc De
Local cSerNfcAte	:= ""				// Recebe a serie da Nfc Ate
Local cQry		 	:= ""				// Recebe a Query	
Local oDlgMrk	 	:= NIL				// Recebe o container de criação do Browse
Local aColumns	:= {}				// Recebe os campos do MarkBrowse
Local cArqTrab   	:= ""				// Cria o Arquivo de Trabalho
Local aStru		:= {}				// Recebe a Estrutura dos campos	
Local nCount	 	:= 0 				// Recebe o contador
Local cChave	 	:= ""				// Recebe a Chave de indice da tabela temporaria
Local cOrdem	 	:= ""				// Recebe a Ordem de Busca dos Registros

Private oMrkBrowse	 := ""			// Recebe o objeto do MarkBrowse

If Pergunte("RTMSR29",.T.)
	cDataDe		 := DTOS(MV_PAR01)
	cDataAte	 := DTOS(MV_PAR02)
	cCliRemDe  	 := MV_PAR03
	cLojRemDe 	 := MV_PAR04
	cCliRemAte 	 := MV_PAR05
	cLojRemAte   := MV_PAR06
	cEtqDe	 	 := MV_PAR07
	cEtqAte	 	 := MV_PAR08
	cFilNfcDe	 := MV_PAR09
	cNfcDe 	     := MV_PAR10
	cSerNfcDe  	 := MV_PAR11
	cFilNfcAte 	 := MV_PAR12
	cNfcAte	 	 := MV_PAR13
	cSerNfcAte 	 := MV_PAR14
	cOrdem		 := MV_PAR15
	
	// Monta a Query
	cQry := " SELECT DDR_FILNFC									  "
	cQry += "       ,DDR_NUMNFC                                   "
	cQry += " 	    ,DDR_SERNFC                                   "
	cQry += " 	    ,DDR_CLIREM                                   "
	cQry += " 	    ,DDR_LOJREM                                   "
	cQry += " 	    ,A1_NOME	                                  "
	cQry += " 	    ,DDR_CODPRO                                   "
	cQry += " 	    ,DDR_CODETI                                   "
	cQry += " 	    ,DDW_DATMOV 								  "
	cQry += " 	    ,DDR_FIMP                                     "
	cQry += " 	    ,DDR_FILORI                                   "
	cQry += " FROM "+ RetSqlName("DDR") + " DDR                   "
	cQry += " INNER JOIN "+ RetSqlName("DDW") + " DDW             "
	cQry += " 	ON DDW_FILIAL =  DDR_FILIAL                       "
	cQry += " 	   AND DDW_FILORI = DDR_FILORI                    "
	cQry += " 	   AND DDW_CODETI = DDR_CODETI                    "
	cQry += " INNER JOIN "+ RetSqlName("SA1") + " SA1             "
	cQry += " 	ON A1_FILIAL =  '"+FwxFilial("SA1")+"'            "
	cQry += " 	   AND A1_COD = DDR_CLIREM                    	  "
	cQry += " 	   AND A1_LOJA = DDR_LOJREM                       "
	cQry += " WHERE DDR_FILIAL  = '"+ FwxFilial("DDR") +"'  AND   "
	cQry += "       DDW_STATUS  = '1' AND                         "
	cQry += "       DDW_DATMOV >= '"+ cDataDe +"'    AND  DDW_DATMOV <= '"+ cDataAte +"'   AND  "
	cQry += " 	  	DDR_CLIREM >= '"+ cCliRemDe +"'  AND  DDR_CLIREM <= '"+ cCliRemAte +"' AND  "
	cQry += " 	  	DDR_LOJREM >= '"+ cLojRemDe +"'  AND  DDR_LOJREM <= '"+ cLojRemAte +"' AND  "
	cQry += " 	  	DDR_CODETI >= '"+ cEtqDe +"'     AND  DDR_CODETI <= '"+ cEtqAte +"'    AND  "
	cQry += " 	  	DDR_FILNFC >= '"+ cFilNfcDe +"'  AND  DDR_FILNFC <= '"+ cFilNfcAte +"' AND  "
	cQry += " 	  	DDR_NUMNFC >= '"+ cNfcDe +"'    AND  DDR_NUMNFC  <= '"+ cNfcAte +"'    AND  "
	cQry += " 	  	DDR_SERNFC >= '"+ cSerNfcDe +"' AND  DDR_SERNFC  <= '"+ cSerNfcAte +"' AND  "
	cQry += "       DDR.D_E_L_E_T_ = ' ' AND                      "
	cQry += "       DDW.D_E_L_E_T_ = ' '                          "
	
	If  cOrdem == 1
		cQry += " ORDER BY DDR_FILNFC,DDR_NUMNFC,DDR_SERNFC,DDR_CODPRO" 
	ElseIf  cOrdem == 2
		cQry += " ORDER BY DDR_CLIREM,DDR_LOJREM,DDR_FILNFC,DDR_NUMNFC,DDR_SERNFC,DDR_CODPRO"
	ElseIf cOrdem == 3
		cQry += " ORDER BY DDR_CODPRO" 
	EndIf
	
    cChave	:= "DDR_FILORI+DDR_CODETI"	
		
	
	// Monta a Estrutura de campos
	Aadd(aStru, {"OK",        "C", 2                   	  ,0}) 		//-- Campo Para Marcação
	Aadd(aStru, {"DDR_FILNFC","C",TamSX3("DDR_FILNFC") [1],0})
	Aadd(aStru, {"DDR_NUMNFC","C",TamSX3("DDR_NUMNFC") [1],0})
	Aadd(aStru, {"DDR_SERNFC","C",TamSX3("DDR_SERNFC") [1],0})
	Aadd(aStru, {"DDR_CLIREM","C",TamSX3("DDR_CLIREM") [1],0})
	Aadd(aStru, {"DDR_LOJREM","C",TamSX3("DDR_LOJREM") [1],0})
	Aadd(aStru, {"A1_NOME"	 ,"C",TamSX3("A1_NOME")	   [1],0})
	Aadd(aStru, {"DDR_CODPRO","C",TamSX3("DDR_CODPRO") [1],0})
	Aadd(aStru, {"DDR_CODETI","C",TamSX3("DDR_CODETI") [1],0})
	Aadd(aStru, {"DDW_DATMOV","D",TamSX3("DDW_DATMOV") [1],0})
	Aadd(aStru, {"DDR_FIMP"  ,"C",TamSX3("DDR_FILIAL") [1],0})
	Aadd(aStru, {"DDR_FILORI","C",TamSX3("DDR_FILORI") [1],0})
	


	cArqTrbR29 := CriaTrab(aStru,.T.) 										// Nome do arquivo temporario
	dbUseArea(.T.,__LocalDriver,cArqTrbR29,cArqTrbR29,.F.) 
	Processa({||SqlToTrb(cQry, aStru, cArqTrbR29)})							// exibe diálogo onde a execução de um processo pode ser monitorada através da régua de progressão.
	IndRegua (cArqTrbR29,cArqTrbR29,cChave,,,STR0013+"...")	// Cria índice temporário com expressão de filtro.  ### "Selecionando Registros"
	DbSetOrder(0) 															// Fica na ordem da query

	//==========================================================================================
	// DEFINE AS COLUNAS A SEREM APRESENTADAS NA FWMARKBROWSE
	//==========================================================================================

	For nCount := 1 To Len(aStru)
		If	aStru[nCount][1] $ "DDR_FILNFC|DDR_NUMNFC|DDR_SERNFC|DDR_CLIREM|DDR_LOJREM|A1_NOME|DDR_CODPRO|DDR_CODETI|DDW_DATMOV|DDR_FIMP|"
			AAdd(aColumns,FWBrwColumn():New())
			
			If aStru[nCount][1] == "DDR_FIMP"
				aColumns[Len(aColumns)]:SetData( &("{|| X3Combo('"+aStru[nCount][1]+"',"+cArqTrbR29+"->"+aStru[nCount][1]+")}") ) 
			Else
				aColumns[Len(aColumns)]:SetData( &("{||"+aStru[nCount][1]+"}") )
			EndIf
			aColumns[Len(aColumns)]:SetTitle(RetTitle(aStru[nCount][1]))
			aColumns[Len(aColumns)]:SetSize(aStru[nCount][3])
			aColumns[Len(aColumns)]:SetDecimal(aStru[nCount][4])
		EndIf
	Next nCount
	

	// Cria o Browse se impressão de Etiquetas
	oMrkBrowse:=FWMarkBrowse():New()
			
	// Indica o campo que deverá ser atualizado com a marca no registro
	oMrkBrowse:SetFieldMark(STR0014) // "OK"
	
	// Define a Função de Marcação de todas as etiquetas
	oMrkBrowse:SetAllMark({|| R29AllMark(oMrkBrowse) })
	
	// Indica o container para criação do Browse
	oMrkBrowse:SetOwner(oDlgMrk)
	
	// Indica o alias da tabela que será utilizada no Browse
	oMrkBrowse:SetAlias(cArqTrbR29)
	
    // Indica o programa que será utilizado para a carga do menu funcional
	oMrkBrowse:SetMenuDef("RTMSR29")

	// Indica a descrição do Browse
	oMrkBrowse:SetDescription(STR0015) //"Selecione as etiquetas para impressão"

	// Adiciona uma coluna no Browse em tempo de execução
	oMrkBrowse:SetColumns(aColumns)

	// Desabilita a impressão das informações disponíveis no Browse
	oMrkBrowse:DisableReport()

	// Desabilita a utilização das configurações do Browse
	oMrkBrowse:DisableConfig()

	// Desabilita a gravação das configurações realizadas no Browse
	oMrkBrowse:DisableSaveConfig()

	// Método de ativação da classe
	oMrkBrowse:Activate()
	
	If !Empty (cArqTrbR29)
			dbSelectArea(cArqTrbR29)
			dbCloseArea()
			Ferase(cArqTrbR29+GetDBExtension())
			Ferase(cArqTrbR29+OrdBagExt())
			cArqTrbR29 := ""
	EndIf
	
Endif

Return NIL

//------------------------------------------------------------------------------
/*/{Protheus.doc} R29AllMark
Marca / Desmarca todas as etiquetas no browse.

@sample 	R29AllMark(oMrkBrowse)

@param		ExpA1 	Objeto FwMarkBrowse.

@return		ExpL 	Verdadeiro

@author		Paulo Henrique
@since		08/04/2015
@version	P11 
/*/
//------------------------------------------------------------------------------
Static Function R29AllMark(oMrkBrowse)

Local lRetorno	:= .T.		   								// Retorno da rotina.                           
Local aAreaTmp	:= (oMrkBrowse:Alias())->(GetArea())		// Guarda a area do browse.
Local lGoTop 	:= .T.										// Posiciona no primeiro registro.

(oMrkBrowse:Alias())->(DbGoTop())

While (oMrkBrowse:Alias())->(!Eof())
	If ( !oMrkBrowse:IsMark() )
		RecLock(oMrkBrowse:Alias(),.F.)
		(oMrkBrowse:Alias())->OK  := oMrkBrowse:Mark()
		(oMrkBrowse:Alias())->(MsUnLock())
	Else
		RecLock(oMrkBrowse:Alias(),.F.)
		(oMrkBrowse:Alias())->OK  := ""
		(oMrkBrowse:Alias())->(MsUnLock())
	EndIf
	(oMrkBrowse:Alias())->(DbSkip())
End

RestArea(aAreaTmp)  
oMrkBrowse:Refresh(lGoTop)

Return( lRetorno )    

//==========================================================================================
/*/{Protheus.doc} MENUDEF()
@author     Fanny Suzuki 
@since      02/12/2014
@project    
@version    P11
@return     aRotina
@menu       
@Param      
@Obs        
/*/
//==========================================================================================

Static Function MENUDEF()

Local aArea      := GetArea()		// Recebe a Area atua
Local aRotina    := {}				// Recebe as Rotinas de Menu

// Confirma impressão das etiquetas selecionadas	
AAdd(aRotina, { STR0016, 'U_R29GetMrk'    ,0 ,3})	//"Imprime Etiquetas" 

RestArea(aArea)

Return aRotina


/*/-----------------------------------------------------------
{Protheus.doc} GetMrkEtq()
Seleciona as etiquetas

Uso: SIGATMS

@sample
//R29SelEtq()

@author Paulo Henrique Correa Cardoso
@since 09/03/2015
@version 1.0
-----------------------------------------------------------/*/
User Function R29GetMrk()
Local aEtqtMark	 := {}   // Recebe as Etiquetas marcadas
Local nCount	 := 0 	 // Recebe o contador
Local aRetImp	 := {}	 // Recebe as Etiquetas que foram impressas

If !Empty(cArqTrbR29)
	
	If !(cArqTrbR29)->(Eof())
		(cArqTrbR29)->(dbGoTop())
		While !(cArqTrbR29)->(Eof())
			
			// Verifica itens marcados
			If  !Empty((cArqTrbR29)->OK)
				AADD(aEtqtMark,{(cArqTrbR29)->DDR_CODETI,(cArqTrbR29)->DDR_FILORI})
			EndIf
			
			(cArqTrbR29)->(DbSkip())
		EndDo
		
		
		// Imprime as etiquetas
		If Len(aEtqtMark) >0 
			aRetImp := U_RTMSR29I(aEtqtMark)
			If Len(aRetImp) > 0
				For nCount := 1 to Len(aRetImp)
					If (cArqTrbR29)->(dbSeek(aRetImp[nCount][2]+aRetImp[nCount][1]))
						RecLock(cArqTrbR29,.F.)
							(cArqTrbR29)->DDR_FIMP := "1"
						(cArqTrbR29)->(MsUnLock())
					EndIf
				Next nCount
			
				oMrkBrowse:Refresh(.T.)
			EndIf
		EndIf
		
	EndIf
EndIf

Return
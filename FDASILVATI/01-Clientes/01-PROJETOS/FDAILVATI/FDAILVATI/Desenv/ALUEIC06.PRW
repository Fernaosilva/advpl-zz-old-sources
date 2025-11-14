#Include "Protheus.ch"
#Include "Topconn.ch"  
#Include "FWPrintSetup.ch"   
#INCLUDE "RPTDEF.CH"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUEIC06 ³ Autor ³ Alex Borges          ³ Data ³02/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração e Impressão de Invoices de Exportação              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³21/03/16³ Chamado 343791. Projeto A010/15              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³06/05/16³ Chamado 346744. Correção do arredondamento   ³±±
±±³               ³        ³ de casas decimais.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³17/05/16³ Chamado 346744. Correção do arredondamento   ³±±
±±³               ³        ³ de casas decimais.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³19/05/16³ Chamado 346744. Implementação do M3          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³26/12/16³ Chamado 358053. Correcao tratamento frete    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³05/05/17³ Chamado 358053. Correcao tratamento frete    ³±±
±±³                          entrada em produção com problemas revisado.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³06/06/17³ Chamado 358053. CPag Packing List            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³07/07/17³ Chamado 366386. Ajuste Peso                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³20/07/17³ Chamado 366386. Arredondamento peso bruto    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³11/09/17³ Chamado 366386. Correcao peso conf NFE       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³12/09/17³ Chamado 366386. Revisado calculo peso        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Murilo Santos ³10/04/18³ Chamado 375465. Correcao no envio do anexo.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Murilo Santos ³27/04/18³ Chamado 375465.#MS20180427 Gravação do anexo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function ALUEIC06()


Private aEmpresas := {}
Private nLin      := 0 
Private cPerg     := "EIC06"
Private lAuto     := IIF(Select("SM0") > 0, .F., .T.)

IF lAuto
	CONOUT("INICIO EXECUCAO ALUEIC06 "+ Dtoc(MsDate())+" "+Time()) 
	// Busca o parametro para saber quais empresas irao ser processadas
	RpcSetType(03)
	RpcSetEnv("01","01") 
	aEmpresas   := CTBSplit(GETMV("CE_EMPINVO"), ",")
	RpcClearEnv()	
	
	For i:= 1 To Len(aEmpresas)
		cEmpr  := Substr(aEmpresas[i],1,2)
		cFl    := Substr(aEmpresas[i],3,2)
		RpcSetType(03) // Nao consome licenca
		RpcSetEnv(cEmpr,cFl) // Prepara ambiente
		Processa( { || 	fFiltro() } , "Gerando Invoices de Exportação...") // Para cada empresa processa a ausencia
	   	RpcClearEnv() // Fecha Ambiente
	Next
Else
	VerPerg()
	If pergunte(cPerg,.T.) 
		Processa( { || 	fFiltro() } , "Gerando Invoices de Exportação...") // Para cada empresa processa a ausencia
	EndIf
	
	
EndIf

	
If lAuto
	CONOUT("FIM EXECUCAO ALUEIC06 "+ Dtoc(MsDate())+" "+Time())   
EndIf


Return


Static Function fFiltro

Local lPrim       := .T.

Private cFili       := ""
Private cCliente    := ""
Private cLoja       := ""
Private cData       := ""
Private cTransp     := ""
Private cTp         := ""
Private cMailTransp := ""
Private cNumInvoice := ""
Private cPrefixInv  := ""
Private cSeqInvoice := ""
Private cNumProc    := ""
Private cNomArquivo := "" 
Private lPossuiFolha:= .F.
Private nContador   := 0  
Private oPrint 
Private cPasta      := GETMV("CE_INVPAST")
Private nQtdMaxEmb  := GETMV("CE_QTDMAXE")

_cQuery := "SELECT DISTINCT F2_FILIAL, F2_CLIENTE,F2_LOJA, F2_TRANSP, F2_A_OE "+CRLF 
_cQuery += "  FROM "+ RetSqlName("SF2") + CRLF 
_cQuery += " WHERE  F2_FILIAL = '"+xFilial("SF2")+"'"+CRLF 
_cQuery += "   AND F2_EST     = 'EX'"+CRLF 
_cQuery += "   AND F2_EMISSAO >= '"+GETMV("CE_DTCOINV")+"'"+CRLF 
_cQuery += "   AND F2_A_OE    <> ' '"+CRLF 
_cQuery += "   AND F2_INVOICE = ' '"+CRLF 
_cQuery += "   AND D_E_L_E_T_ <> '*'"+CRLF 
If !lAuto
	_cQuery += "   AND F2_DOC     BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+CRLF 
	_cQuery += "   AND F2_SERIE   BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "+CRLF 
	_cQuery += "   AND F2_CLIENTE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "+CRLF 
	_cQuery += "   AND F2_TRANSP  BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "+CRLF		 
EndIf 
_cQuery += " ORDER BY F2_FILIAL, F2_CLIENTE,F2_LOJA,F2_A_OE,F2_TRANSP"+CRLF 

cAliasX  := GetNextAlias()

IF SELECT(cAliasX) > 0 
	(cAliasX)->( dbclosearea() )
Endif 

TcQuery _cQuery New Alias (cAliasX)


lPrim     := .T. 
_aVetor   := {}
nContador := 0

//Monta um Array com as divisoes da Ordem de Embarque dentro do limite por Invoice
Do While !(cAliasX)->(Eof())

	If lPrim
    	
    	nContador := 1
    	
   		cFili    := (cAliasX)->F2_FILIAL
		cCliente := (cAliasX)->F2_CLIENTE
		cLoja    := (cAliasX)->F2_LOJA
		cTransp  := (cAliasX)->F2_TRANSP
		
		lPrim    := .F. 
		
	Endif	
	
	If cFili = (cAliasX)->F2_FILIAL .AND. cCliente = (cAliasX)->F2_CLIENTE .AND. cLoja = (cAliasX)->F2_LOJA .AND. cTransp = (cAliasX)->F2_TRANSP	
		If Len(_aVetor) = 0
			aAdd( _aVetor, { (cAliasX)->F2_FILIAL , (cAliasX)->F2_CLIENTE , (cAliasX)->F2_LOJA , (cAliasX)->F2_TRANSP, "'"+Alltrim((cAliasX)->F2_A_OE)+"'",1} )	
		Else
			/*For i:= 1 To Len(_aVetor)
				If cFili = _aVetor[i][1] .AND. cCliente = _aVetor[i][2] .AND. cLoja = _aVetor[i][3] .AND. cTransp = _aVetor[i][4]						
					If _aVetor[i][6] < nQtdMaxEmbarque
						If !(Alltrim((cAliasX)->F2_A_OE) $ _aVetor[i][5])
							_aVetor[i][5] := _aVetor[i][5] + ",'"+Alltrim((cAliasX)->F2_A_OE)+"'"
							_aVetor[i][6] += 1
						EndIf	
					Else
						aAdd( _aVetor, { (cAliasX)->F2_FILIAL , (cAliasX)->F2_CLIENTE , (cAliasX)->F2_LOJA , (cAliasX)->F2_TRANSP, "'"+Alltrim((cAliasX)->F2_A_OE)+"'",1})	
						_aVetor[i][6] += 1
					EndIf
				EndiF
			Next*/
			
			i:= Len(_aVetor)
			If cFili = _aVetor[i][1] .AND. cCliente = _aVetor[i][2] .AND. cLoja = _aVetor[i][3] .AND. cTransp = _aVetor[i][4]						
				//If _aVetor[i][6] < nQtdMaxEmbarque // Alex Borges - 06/05/16 -  Chamado 346744
				If _aVetor[i][6] < nQtdMaxEmb
					If !(Alltrim((cAliasX)->F2_A_OE) $ _aVetor[i][5])
						_aVetor[i][5] := _aVetor[i][5] + ",'"+Alltrim((cAliasX)->F2_A_OE)+"'"
						_aVetor[i][6] += 1
					EndIf	
				Else
					aAdd( _aVetor, { (cAliasX)->F2_FILIAL , (cAliasX)->F2_CLIENTE , (cAliasX)->F2_LOJA , (cAliasX)->F2_TRANSP, "'"+Alltrim((cAliasX)->F2_A_OE)+"'",1})	
					_aVetor[i][6] += 1
				EndiF			
			EndIf
		EndIf
	EndIf
	
	(cAliasX)->(dbSkip())
	
	If cFili <> (cAliasX)->F2_FILIAL .OR. cCliente <> (cAliasX)->F2_CLIENTE .OR. cLoja <> (cAliasX)->F2_LOJA .OR. cTransp <> (cAliasX)->F2_TRANSP 
		
		cFili    := (cAliasX)->F2_FILIAL
		cCliente := (cAliasX)->F2_CLIENTE
		cLoja    := (cAliasX)->F2_LOJA
		cTransp  := (cAliasX)->F2_TRANSP 
		
		If !Empty(cFili)
			//aAdd( _aVetor, { (cAliasX)->F2_FILIAL , (cAliasX)->F2_CLIENTE , (cAliasX)->F2_LOJA , (cAliasX)->F2_TRANSP, "'"+Alltrim((cAliasX)->F2_A_OE)+"'"})	// Alex Borges - 06/05/16 -  Chamado 346744
			aAdd( _aVetor, { (cAliasX)->F2_FILIAL , (cAliasX)->F2_CLIENTE , (cAliasX)->F2_LOJA , (cAliasX)->F2_TRANSP, "'"+Alltrim((cAliasX)->F2_A_OE)+"'",1})	
			nContador := 1
		EndIf
		
	EndIf
EndDo


For x:= 1 To Len(_aVetor)
	//Imprime as Invoices conforme quebra do Array
	
	lPrim := .T.
	FIMPRIME(_aVetor[x][1], _aVetor[x][2], _aVetor[x][3], _aVetor[x][4], _aVetor[x][5]) 
	lPossuiFolha := .F. // // Alex Borges - 17/05/16 -  Chamado 346744
Next


Return


Static Function FIMPRIME(c_Filial,c_Cliente,c_Loja,c_Transp,c_OE)


Local nx		:= 0
Local nCount    := 0
Local oLogErro  

Private oFnt08N     := TFont():New("Arial",,08,,.T.,,,,.T.,.F.)
Private oFnt08     	:= TFont():New("Arial",,08,,.F.,,,,.T.,.F.)
Private oFnt10N	    := TFont():New("Arial",,10,,.T.,,,,.T.,.F.)
Private oFnt10     	:= TFont():New("Arial",,10,,.F.,,,,.T.,.F.)
Private oFnt14N     := TFont():New("Arial",,14,,.T.,,,,.T.,.F.)
Private oFnt14     	:= TFont():New("Arial",,14,,.F.,,,,.T.,.F.)
Private oFnt12N	    := TFont():New("Arial",,12,,.T.,,,,.T.,.F.)
Private oFnt12     	:= TFont():New("Arial",,12,,.F.,,,,.T.,.F.)
Private oFnt16N	    := TFont():New("Arial",,16,,.T.,,,,.T.,.F.)
Private oFnt16	    := TFont():New("Arial",,16,,.F.,,,,.T.,.F.)
Private oFnt18N	    := TFont():New("Arial",,18,,.T.,,,,.T.,.F.)
Private oFnt18	    := TFont():New("Arial",,18,,.F.,,,,.T.,.F.)
Private oFnt20N	    := TFont():New("Arial",,20,,.T.,,,,.T.,.F.)
Private oFnt20	    := TFont():New("Arial",,20,,.F.,,,,.T.,.F.)
Private oFnt24N	    := TFont():New("Arial",,24,,.T.,,,,.T.,.F.)
Private oFnt24	    := TFont():New("Arial",,24,,.F.,,,,.T.,.F.)
Private oBrush      := TBrush():New( , CLR_HGRAY)

Private nLinInip:= 0050
Private nColIni	:= 0050
Private nColFim	:= 2350
Private nRowFim	:= 2890

Private cAlias  := GetNextAlias()
Private cTabPrc := ""
Private cCmpM3  := ""

Private nBloco := 128
Private cBuffer := SPACE(512)
              

// Chamado 366386 - correção peso
_aPeso := {}
_cQrPeso := ""

ProcRegua(0)
IncProc("Filtrando dados...")
                                                                                           
_cQuery := "   SELECT F2_FILIAL, F2_CLIENTE,F2_LOJA, F2_TRANSP,D2_TP, F2_ESPECI1,F2_TPFRETE, "+CRLF 

// Chamado 366386 - correção peso
_cQrPeso += _cQuery + "F2_EMISSAO,F2_PLIQUI,F2_PBRUTO "+CRLF  // Para o recalculo do peso

_cQuery += "          Min(F2_EMISSAO) EMISSAO_MIN,Sum(F2_FRETE) FRETE,sum(F2_VOLUME1) VOLUME, Sum(F2_PLIQUI) PLIQUIDO,sum(F2_PBRUTO)PBRUTO"+CRLF
_Filtro := "     FROM "+ RetSqlName("SF2") + " F2,"+CRLF
_Filtro += "          "+ RetSqlName("SD2") + " D2"+CRLF
_Filtro += "    WHERE F2_FILIAL  = D2_FILIAL"+CRLF
_Filtro += "      AND F2_DOC     = D2_DOC"+CRLF
_Filtro += "      AND F2_SERIE   = D2_SERIE"+CRLF
_Filtro += "      AND F2_CLIENTE = D2_CLIENTE"+CRLF
_Filtro += "      AND F2_LOJA    = D2_LOJA"+CRLF
_Filtro += "      AND F2_FILIAL  = '"+c_Filial+"'"+CRLF 
_Filtro += "      AND F2_CLIENTE = '"+c_Cliente+"'"+CRLF
_Filtro += "      AND F2_LOJA    = '"+c_Loja+"'"+CRLF
_Filtro += "      AND F2_EST     = 'EX'"+CRLF 
_Filtro += "      AND F2_A_OE    IN ("+c_OE+") "+CRLF 
_Filtro += "      AND F2_INVOICE = ' '"+CRLF  
_Filtro += "      AND F2_EMISSAO >= '"+GETMV("CE_DTCOINV")+"'"+CRLF 
_Filtro += "      AND F2.D_E_L_E_T_ <> '*' "+CRLF
_Filtro += "      AND D2.D_E_L_E_T_ <> '*' "+CRLF

// Chamado 366386 - correção peso
_cQrPeso += _Filtro // Monta string especifica para calculo do Peso total 
_aPeso := RecalcPeso(_cQrPeso) // Recalcula peso seguindo os criterios de envio da Nfe

_cQuery += _Filtro
_cQuery +=  " GROUP BY F2_FILIAL, F2_CLIENTE,F2_LOJA, F2_TRANSP,D2_TP, F2_ESPECI1,F2_TPFRETE "+CRLF
_cQuery +=  " ORDER BY F2_FILIAL, F2_CLIENTE,F2_LOJA, F2_TRANSP,F2_ESPECI1,F2_TPFRETE "

memowrite("ALUEIC06.SQL",_cQuery)

IF SELECT(cAlias) > 0 
	(cAlias)->( dbclosearea() )
Endif 

TcQuery _cQuery New Alias (cAlias)

lAdjustToLegacy := .F. 
lDisableSetup   := .T.
lPrim           := .T.

ProcRegua(nCount)

Do While !(cAlias)->(Eof())
	
    If (cAlias)->D2_TP = "PA"
		cPrefixInv  := GETMV("CE_PREFINV")
		cSeqInvoice := Soma1(GETMV("CE_SEQINVO"))
		lPrim := .T.
		cNumInvoice := cPrefixInv+cSeqInvoice
		cNumProc    := cNumInvoice
		PUTMV("CE_SEQINV",cSeqInvoice) 		
	Else	
		If Empty(cNumInvoice)
		
			cPrefixInv  := GETMV("CE_PREFINV")
			cSeqInvoice := Soma1(GETMV("CE_SEQINVO"))
			lPrim := .T.
			cNumInvoice := cPrefixInv+cSeqInvoice
		
			PUTMV("CE_SEQINV",cSeqInvoice) 					
		EndIf
			
		cNumInvoice := cNumInvoice+"A"
		lPossuiFolha := .T.
	EndIf
    
    If lPrim
    
    	cFili    := (cAlias)->F2_FILIAL
		cCliente := (cAlias)->F2_CLIENTE
		cLoja    := (cAlias)->F2_LOJA
		cTransp  := (cAlias)->F2_TRANSP
		cTp      := (cAlias)->D2_TP
			
		//Criado o novo obj para geração do pdf
	   	oPrint := FWMSPrinter():New(cNumProc+".pdf",6,.T.,cPasta,.T.)
	  	oPrint:SetResolution(72)
		oPrint:SetPortrait()
		oPrint:SetPaperSize(9)
		oPrint:SetMargin(10,10,10,10)
		oPrint:cPathPDF := cPasta
		oPrint:LVIEWPDF := .F.
			
		lPrim    := .F.
		
    EndIf
    
	If cFili = (cAlias)->F2_FILIAL .AND. cCliente = (cAlias)->F2_CLIENTE .AND. cLoja = (cAlias)->F2_LOJA .AND. cTransp = (cAlias)->F2_TRANSP
	    
	    //Invoice
		oPrint:StartPage()
		Invoice(c_OE)
		oPrint:EndPage()

		//Packing List
		oPrint:StartPage()
		Packinglist(c_OE)
		oPrint:EndPage() 
		
		//Após a impressão das invoices, grava o número da Invoice na tabela SF2
		_cUpdQry := "UPDATE "+RetSqlName("SF2")+" SET F2_INVOICE = '"+cNumInvoice+"' "+CRLF
		_cUpdQry += " WHERE F2_FILIAL  = '"+cFili+"' "+CRLF 
		_cUpdQry += "   AND F2_EST     = 'EX' "+CRLF 
		_cUpdQry += "   AND F2_CLIENTE = '"+cCliente+"' "+CRLF
		_cUpdQry += "   AND F2_LOJA    = '"+cLoja+"' "+CRLF
		_cUpdQry += "   AND F2_TRANSP  = '"+cTransp+"' "+CRLF
		_cUpdQry += "   AND F2_A_OE    IN ("+c_OE+") "+CRLF  
		_cUpdQry += "   AND F2_EMISSAO >= '"+GETMV("CE_DTCOINV")+"'"+CRLF 
		_cUpdQry += "   AND F2_INVOICE = ' ' "+CRLF 
		If (cAlias)->D2_TP = 'PA'
			_cUpdQry += "   AND F2_DUPL  <> ' ' "+CRLF 
		Else
			_cUpdQry += "   AND F2_DUPL  = ' ' "+CRLF
		EndIf
		_cUpdQry += "   AND D_E_L_E_T_ <> '*' "+CRLF
		
		// #MS20180427.bn -> Função para validar se o arquivo existe no formato PDF, caso não exista recria novamente.
		oPrint:Print()
		IF FILE(cPasta+cNumProc+".pdf")
			nBytes := FREAD(Fopen(cPasta+cNumProc+".pdf"), @cBuffer, nBloco) // Valida se o arquivo não está corrompido
			If nBytes == nBloco
				MONTAEML() 
			Else
				ALUEIC06V(c_OE) //Chama a função para recriar o arquivo
				MONTAEML()
			EndIF
		Else
			ALUEIC06V(c_OE)	//Chama a função para recriar o arquivo
			MONTAEML()
		EndIf
		// #MS20180427.en
		
		If TCSQLExec(_cUpdQry) != 0
			CONOUT("ALUEIC06 -Erro ao atualizar a Tabela SF2. '"+TCSQLERROR())
			Exit
		Else
			TcSqlExec( "COMMIT" )
		EndIf
			
   	EndIf
	
	(cAlias)->(dbSkip())
			
EndDo              

//oPrint:Print()	// #MS20180427.o
		
//MONTAEML() 		// #MS20180427.o

return(.T.)



Static Function Invoice(c_OE)

EIC06Cabec()
DetInvoice(c_OE)	
ItensInvoice(c_OE)

Return



Static Function Packinglist(c_OE)

EIC06Cabec()
DetPacking()
ItensPacking(c_OE)

Return


Static Function EIC06Cabec(cTp)

Private cBitMap :=  "logo.png"

nLin := nLinInip
nLin += 35
oPrint:SayBitmap(nLin-0005,nColFim-500,cBitMap,0500,0160)
oPrint:oFontAtu := oFnt14N
oPrint:Say(nLin ,nColIni,SM0->M0_NOMECOM,oFnt16N)
nLin += 50
oPrint:Say(nLin ,nColIni,Alltrim(SM0->M0_ENDENT)+' CEP: '+SUBSTR(SM0->M0_CEPENT,1,5)+'-'+SUBSTR(SM0->M0_CEPENT,6,3)+ ', '+ Alltrim(SM0->M0_BAIRENT),oFnt12) 
nLin += 50
oPrint:Say(nLin ,nColIni,ALLTRIM(SM0->M0_CIDENT)+' - '+SM0->M0_ESTENT,oFnt12) 
nLin += 50
oPrint:Say(nLin ,nColIni,"CNPJ : ",oFnt12N)
oPrint:Say(nLin ,nColIni+100,TRANSFORM(SM0->M0_CGC, "@R 99.999.999/9999-99"),oFnt12)
//nLin+50	

Return

Static Function DetInvoice(c_OE)

cNome     := ""
cEnd      := ""
cMun      := ""
cTel      := ""
cFax      := ""
cCondPgto := ""
cTabPrc   := ""

//Inicio - Detalhamento do cliente

nLin+=0050

oPrint:Box(nLin,nColIni,nLin+0070,nColFim) 
oPrint:Say(nLin+0050,(nColFim/2)-300,"COMMERCIAL INVOICE",oFnt18N)

nLin+=0120
oPrint:Box(nLin,nColIni,nLin+0400,nColFim)
oPrint:Line(nLin,(nColFim/2),nLin+0400,(nColFim/2))
nLin+=0030
oPrint:Say(nLin,nColIni+0010,"Invoice-to address",oFnt14N)
oPrint:Say(nLin,(nColFim/2)+0010,"Ship-to Address",oFnt14N)
nLin+=0050

dbSelectArea("SA1")
dbSetOrder(1)
If dbSeek(xFilial("SA1")+(cAlias)->F2_CLIENTE+(cAlias)->F2_LOJA)
   cNome     := SA1->A1_NOME
   cEnd      := SA1->A1_END
   cMun      := SA1->A1_MUN
   cTel      := SA1->A1_TEL
   cFax      := SA1->A1_FAX
   cCompl    := SA1->A1_COMPLEM
//   cCondPgto := SA1->A1_COND  // Luiz Cesar - ch 358053 
EndIf

// Luiz Cesar - Reposicionado dados da tabela - ch 358053 - 05/05/2017
//Busca a tabela de preço do cliente
_cQueryN  := "SELECT MAX(ZR_CODTAB) ZR_CODTAB "+CRLF 
_cQueryN  += "  FROM " + RetSqlName("SZR") + " ZR,"+CRLF 
_cQueryN  += "       " + RetSqlName("SZS") + " ZS "+CRLF
_cQueryN  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"+CRLF
_cQueryN  += "   AND ZR.D_E_L_E_T_ = ' '"+CRLF
_cQueryN  += "   AND ZR_CLIENTE = '" + SA1->A1_COD + "'"+CRLF
_cQueryN  += "   AND ZR_LOJACLI = '" + SA1->A1_LOJA + "'"+CRLF
_cQueryN  += "   AND SubStr(ZR_DATADE,1,6) <= '" + Str(Year(Stod((cAlias)->EMISSAO_MIN)),4)+Strzero(Month(Stod((cAlias)->EMISSAO_MIN)),2)+ "'"+CRLF 
_cQueryN  += "   AND SubStr(ZR_DATAATE,1,6) >= '" + Str(Year(Stod((cAlias)->EMISSAO_MIN)),4)+Strzero(Month(Stod((cAlias)->EMISSAO_MIN)),2)+ "'"+CRLF
_cQueryN  += "   AND ZR_CODTAB = ZS_CODTAB "+CRLF
_cQueryN  += "   AND ZS.D_E_L_E_T_ <> '*' "

_cQueryN  := ChangeQuery(_cQueryN)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBTAB", .F., .F. )
		
Do While TRBTAB->(!Eof())
	cTabPrc := TRBTAB->ZR_CODTAB
	TRBTAB->(dBskip())	 
EndDo 
TRBTAB->(dbCloseArea())     

dbSelectArea("SZR")
dbSetOrder(1)
dbSeek(xFilial("SZR")+cTabPrc)

cCondPgto := SZR->ZR_CONDPAG 

oPrint:Say(nLin ,nColIni+0010,cNome,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,cNome,oFnt16)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,cEnd,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,cEnd,oFnt16) 
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,cMun,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,cMun,oFnt16) 
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Tel: "+cTel,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,"Tel: "+cTel,oFnt16) 
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Fax:"+cFax,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,"Fax:"+cFax,oFnt16) 
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,cCompl,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,cCompl,oFnt16) 
nLin+=0180
//Fim - Detalhamento do cliente

//Inicio - Informações do Carregamento
nLinIni := nLin
oPrint:Box(nLin,nColIni,nLin+0450,nColFim)
nLin+=0030
oPrint:Say(nLin ,nColIni+0010,"Invoice Number",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Invoice Date",oFnt12)  
nLin+=0040
oPrint:Say(nLin ,nColIni+0010,cNumInvoice,oFnt14N)  
cDtInvoice := Alltrim(CMONTH(StoD((cAlias)->EMISSAO_MIN))) +" "+Alltrim(STR(DAY(Stod((cAlias)->EMISSAO_MIN)))) +", "+  Alltrim(STR(YEAR(StoD((cAlias)->EMISSAO_MIN))))
oPrint:Say(nLin ,(nColFim/2)+0010,cDtInvoice,oFnt14N)  
oPrint:Line(nLin+10,nColIni,nLin+0010,nColFim-1)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Payment Terms",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Origin of Goods",oFnt12)  
nLin+=0040

//Condição de pagamento
If (cAlias)->D2_TP = 'PA'
	SE4->(DbSetOrder(1))
	SE4->(DbSeek(xFilial("SE4")+cCondPgto))
	oPrint:Say(nLin ,nColIni+0010,Alltrim(SE4->E4_COND)+" ("+Alltrim(SE4->E4_DESCRI)+")",oFnt14N)  
	oPrint:Say(nLin ,(nColFim/2)+0010,"BRAZIL",oFnt14N)  
Else
	oPrint:Say(nLin ,nColIni+0010,"Without Commercial Value",oFnt14N)	 
	oPrint:Say(nLin ,(nColFim/2)+0010,"United States",oFnt14N)  
Endif

oPrint:Line(nLin+10,nColIni,nLin+0010,nColFim-1)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Place of Departure",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Incoterm",oFnt12)  
nLin+=0040
oPrint:Say(nLin ,nColIni+0010,ALLTRIM(SM0->M0_CIDENT)+' - '+SM0->M0_ESTENT,oFnt14N)  

cIncoterm := IF((cAlias)->F2_TPFRETE="F","FCA",IF((cAlias)->F2_TPFRETE="C","CPT",SZR->ZR_INCOTER)) // Luiz Cesar ch. 358053 05/05/2017

oPrint:Say(nLin ,(nColFim/2)+0010,cIncoterm,oFnt14N) 
oPrint:Line(nLin+10,nColIni,nLin+10,nColFim-1)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Packing Information",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Transport",oFnt12)  
nLin+=0040


// Alex Borges - 24/05/2016 - Chamado 346744
// Calculo do m3

If (cAlias)->D2_TP = 'PA'
	cQuerym3 := "SELECT  SUM((D2_QUANT / (BM_A_QTDCA/1000))* BM_A_M3CAM) M3 "+CRLF
	cQuerym3 += "  FROM " + RetSqlName("SF2") + " F2,"    +CRLF
	cQuerym3 += "       " + RetSqlName("SD2") + " D2,"    +CRLF
	cQuerym3 += "       " + RetSqlName("SBM") + " BM"     +CRLF
	cQuerym3 += " WHERE F2_FILIAL      = D2_FILIAL "      +CRLF
	cQuerym3 += "       AND F2_DOC     = D2_DOC "         +CRLF
	cQuerym3 += "       AND F2_SERIE   = D2_SERIE  "      +CRLF
	cQuerym3 += "       AND F2_CLIENTE = D2_CLIENTE "     +CRLF
	cQuerym3 += "       AND F2_LOJA    = D2_LOJA "        +CRLF
	cQuerym3 += "       AND D2_FILIAL  = BM_FILIAL "      +CRLF
	cQuerym3 += "       AND D2_GRUPO   = BM_GRUPO "       +CRLF
	cQuerym3 += "       AND F2_LOJA    = D2_LOJA"         +CRLF
	cQuerym3 += "       AND F2_FILIAL  = '"+(cAlias)->F2_FILIAL+"'"  +CRLF 
	cQuerym3 += "       AND F2_CLIENTE = '"+(cAlias)->F2_CLIENTE+"'" +CRLF
	cQuerym3 += "       AND F2_LOJA    = '"+(cAlias)->F2_LOJA+"'"    +CRLF
	cQuerym3 += "       AND F2_EST     = 'EX'"            +CRLF 
	cQuerym3 += "       AND F2_A_OE    IN ("+c_OE+") "    +CRLF 
	cQuerym3 += "       AND F2_INVOICE = ' '"             +CRLF  
	cQuerym3 += "       AND F2_EMISSAO >= '"+GETMV("CE_DTCOINV")+"'"+CRLF 
	cQuerym3 += "       AND D2_TP      = 'PA'
	cQuerym3 += "       AND F2.D_E_L_E_T_ <> '*' "        +CRLF 
	cQuerym3 += "       AND D2.D_E_L_E_T_ <> '*' "        +CRLF
	cQuerym3 += "       AND BM.D_E_L_E_T_ <> '*' "        +CRLF
	
	cQuerym3  := ChangeQuery(cQuerym3)
	DbUseArea( .T., "TopConn", TCGenQry(,,cQuerym3), "TRBM3", .F., .F. )
			

	Do While TRBM3->(!Eof())
		nM3 := TRBM3->M3
		TRBM3->(dBskip())	 
	EndDo 
	TRBM3->(dbCloseArea())

Else

    cQuerym3 := "SELECT  SUM(D2_QUANT* BM_A_M3CAM) M3 "   +CRLF
	cQuerym3 += "  FROM " + RetSqlName("SF2") + " F2,"    +CRLF
	cQuerym3 += "       " + RetSqlName("SD2") + " D2,"    +CRLF
	cQuerym3 += "       " + RetSqlName("SBM") + " BM"     +CRLF
	cQuerym3 += " WHERE F2_FILIAL      = D2_FILIAL "      +CRLF
	cQuerym3 += "       AND F2_DOC     = D2_DOC "         +CRLF
	cQuerym3 += "       AND F2_SERIE   = D2_SERIE  "      +CRLF
	cQuerym3 += "       AND F2_CLIENTE = D2_CLIENTE "     +CRLF
	cQuerym3 += "       AND F2_LOJA    = D2_LOJA "        +CRLF
	cQuerym3 += "       AND D2_FILIAL  = BM_FILIAL "      +CRLF
	cQuerym3 += "       AND D2_GRUPO   = BM_GRUPO "       +CRLF
	cQuerym3 += "       AND F2_LOJA    = D2_LOJA"         +CRLF
	cQuerym3 += "       AND F2_FILIAL  = '"+(cAlias)->F2_FILIAL+"'"  +CRLF 
	cQuerym3 += "       AND F2_CLIENTE = '"+(cAlias)->F2_CLIENTE+"'" +CRLF
	cQuerym3 += "       AND F2_LOJA    = '"+(cAlias)->F2_LOJA+"'"    +CRLF
	cQuerym3 += "       AND F2_EST     = 'EX'"            +CRLF 
	cQuerym3 += "       AND F2_A_OE    IN ("+c_OE+") "    +CRLF 
	cQuerym3 += "       AND F2_INVOICE = ' '"             +CRLF  
	cQuerym3 += "       AND F2_EMISSAO >= '"+GETMV("CE_DTCOINV")+"'"+CRLF 
	cQuerym3 += "       AND D2_TP      = 'ME'
	cQuerym3 += "       AND F2.D_E_L_E_T_ <> '*' "        +CRLF 
	cQuerym3 += "       AND D2.D_E_L_E_T_ <> '*' "        +CRLF
	cQuerym3 += "       AND BM.D_E_L_E_T_ <> '*' "        +CRLF
	
	cQuerym3  := ChangeQuery(cQuerym3)
	DbUseArea( .T., "TopConn", TCGenQry(,,cQuerym3), "TRBM3", .F., .F. )
			

	Do While TRBM3->(!Eof())
		nM3 := TRBM3->M3
		TRBM3->(dBskip())	 
	EndDo 
	TRBM3->(dbCloseArea())

EndIf
	
cCmpM3  := " ("+Alltrim(TRANSFORM(nM3, "@E 999.999"))+" m3) "
cCmpVol := TRANSFORM((cAlias)->VOLUME, "@R 999,999")+" "+Alltrim((cAlias)->F2_ESPECI1) + cCmpM3 

oPrint:Say(nLin ,nColIni+0010,cCmpVol,oFnt14N)  

//Transportadora
dbSelectArea("SA4")                   
dbSetOrder(1)
dbSeek(xFilial()+(cAlias)->F2_TRANSP)
cNomeTransp := SA4->A4_NOME
cMailTransp := SA4->A4_EMAIL
oPrint:Say(nLin ,(nColFim/2)+0010,cNomeTransp,oFnt14N)   

oPrint:Line(nLin+10,nColIni,nLin+0010,nColFim-1)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Net Weigh",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Gross Weight",oFnt12)  
nLin+=0040
//oPrint:Say(nLin ,nColIni+0010,TRANSFORM((cAlias)->PLIQUIDO, "@R 999,999.999")+" kg",oFnt14N) // chamado 366386 
//oPrint:Say(nLin ,(nColFim/2)+0010,TRANSFORM((cAlias)->PBRUTO, "@R 999,999.999")+" kg",oFnt14N) // chamado REVISADO 366386                  

// Chamado 366386 - correção peso
If (cAlias)->D2_TP = 'PA' 
   oPrint:Say(nLin ,nColIni+0010,TRANSFORM(_aPeso[1], "@R 999,999.999")+" kg",oFnt14N) // chamado 366386 
   oPrint:Say(nLin ,(nColFim/2)+0010,TRANSFORM(_aPeso[2], "@R 999,999.999")+" kg",oFnt14N) // chamado REVISADO 366386                  
else
   oPrint:Say(nLin ,nColIni+0010,TRANSFORM(_aPeso[3], "@R 999,999.999")+" kg",oFnt14N) // chamado 366386 
   oPrint:Say(nLin ,(nColFim/2)+0010,TRANSFORM(_aPeso[4], "@R 999,999.999")+" kg",oFnt14N) // chamado REVISADO 366386                  
endif   

oPrint:Line(nLinIni,(nColFim/2),nLinIni+(nLin-nLinIni)+0018,(nColFim/2))

//Fim - Informações do Carregamento

Return

Static Function DetPacking

cNome     := ""
cEnd      := ""
cMun      := ""
cTel      := ""
cFax      := ""
cCondPgto := ""
cTabPrc   := ""

//Inicio - Detalhamento do cliente

nLin+=0050

oPrint:Box(nLin,nColIni,nLin+0070,nColFim) 
oPrint:Say(nLin+0050,(nColFim/2)-200,"PACKING LIST",oFnt18N)

nLin+=0120
oPrint:Box(nLin,nColIni,nLin+0400,nColFim)
oPrint:Line(nLin,(nColFim/2),nLin+0400,(nColFim/2))
nLin+=0030
oPrint:Say(nLin,nColIni+0010,"Invoice-to address",oFnt14N)
oPrint:Say(nLin,(nColFim/2)+0010,"Ship-to Address",oFnt14N)
nLin+=0050

dbSelectArea("SA1")
dbSetOrder(1)
If dbSeek(xFilial("SA1")+(cAlias)->F2_CLIENTE+(cAlias)->F2_LOJA)
   cNome     := SA1->A1_NOME
   cEnd      := SA1->A1_END
   cMun      := SA1->A1_MUN
   cCompl    := SA1->A1_COMPLEM
   cTel      := SA1->A1_TEL
   cFax      := SA1->A1_FAX
//   cCondPgto := SA1->A1_COND // Luiz Cesar - ch 358053 - 06/06/2017 
EndIf
oPrint:Say(nLin ,nColIni+0010,cNome,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,cNome,oFnt16)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,cEnd,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,cEnd,oFnt16) 
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,cMun,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,cMun,oFnt16) 
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Tel: "+cTel,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,"Tel: "+cTel,oFnt16) 
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Fax:"+cFax,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,"Fax:"+cFax,oFnt16)  
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,cCompl,oFnt16) 
oPrint:Say(nLin ,(nColFim/2)+0010,cCompl,oFnt16) 
nLin+=0180
//Fim - Detalhamento do cliente

//Inicio - Informações do Carregamento
nLinIni := nLin
oPrint:Box(nLin,nColIni,nLin+0450,nColFim)
nLin+=0030
oPrint:Say(nLin ,nColIni+0010,"Packing List Number",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Packing List Date",oFnt12)  
nLin+=0040
oPrint:Say(nLin ,nColIni+0010,cNumInvoice,oFnt14N)  

cDtInvoice := Alltrim(CMONTH(StoD((cAlias)->EMISSAO_MIN))) +" "+Alltrim(STR(DAY(Stod((cAlias)->EMISSAO_MIN)))) +", "+  Alltrim(STR(YEAR(StoD((cAlias)->EMISSAO_MIN))))
oPrint:Say(nLin ,(nColFim/2)+0010,cDtInvoice,oFnt14N)  
oPrint:Line(nLin+10,nColIni,nLin+0010,nColFim-1)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Payment Terms",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Origin of Goods",oFnt12)  
nLin+=0040

// Luiz Cesar - Reposicionado dados da tabela - ch 358053 - 06/06/2017
//Busca a tabela de preço do cliente
_cQueryN  := "SELECT MAX(ZR_CODTAB) ZR_CODTAB "+CRLF 
_cQueryN  += "  FROM " + RetSqlName("SZR") + " ZR,"+CRLF 
_cQueryN  += "       " + RetSqlName("SZS") + " ZS "+CRLF
_cQueryN  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"+CRLF
_cQueryN  += "   AND ZR.D_E_L_E_T_ = ' '"+CRLF
_cQueryN  += "   AND ZR_CLIENTE = '" + SA1->A1_COD + "'"+CRLF
_cQueryN  += "   AND ZR_LOJACLI = '" + SA1->A1_LOJA + "'"+CRLF
_cQueryN  += "   AND SubStr(ZR_DATADE,1,6) <= '" + Str(Year(Stod((cAlias)->EMISSAO_MIN)),4)+Strzero(Month(Stod((cAlias)->EMISSAO_MIN)),2)+ "'"+CRLF 
_cQueryN  += "   AND SubStr(ZR_DATAATE,1,6) >= '" + Str(Year(Stod((cAlias)->EMISSAO_MIN)),4)+Strzero(Month(Stod((cAlias)->EMISSAO_MIN)),2)+ "'"+CRLF
_cQueryN  += "   AND ZR_CODTAB = ZS_CODTAB "+CRLF
_cQueryN  += "   AND ZS.D_E_L_E_T_ <> '*' "

_cQueryN  := ChangeQuery(_cQueryN)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBTAB", .F., .F. )
		
Do While TRBTAB->(!Eof())
	cTabPrc := TRBTAB->ZR_CODTAB
	TRBTAB->(dBskip())	 
EndDo 
TRBTAB->(dbCloseArea())     

dbSelectArea("SZR")
dbSetOrder(1)
dbSeek(xFilial("SZR")+cTabPrc)

cCondPgto := SZR->ZR_CONDPAG 

//Condição de pagamento
If (cAlias)->D2_TP = 'PA'
	SE4->(DbSetOrder(1))
	SE4->(DbSeek(xFilial("SE4")+cCondPgto))
	oPrint:Say(nLin ,nColIni+0010,Alltrim(SE4->E4_COND)+" ("+Alltrim(SE4->E4_DESCRI)+")",oFnt14N)  
	oPrint:Say(nLin ,(nColFim/2)+0010,"BRAZIL",oFnt14N)  
Else
	oPrint:Say(nLin ,nColIni+0010,"Without Commercial Value",oFnt14N)	 
	oPrint:Say(nLin ,(nColFim/2)+0010,"United States",oFnt14N)  
Endif

oPrint:Line(nLin+10,nColIni,nLin+0010,nColFim-1)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Place of Departure",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Incoterm",oFnt12)  
nLin+=0040
oPrint:Say(nLin ,nColIni+0010,ALLTRIM(SM0->M0_CIDENT)+' - '+SM0->M0_ESTENT,oFnt14N)  


cIncoterm := IF((cAlias)->F2_TPFRETE="F","FCA",IF((cAlias)->F2_TPFRETE="C","CPT",SZR->ZR_INCOTER))
oPrint:Say(nLin ,(nColFim/2)+0010,cIncoterm,oFnt14N)

oPrint:Line(nLin+10,nColIni,nLin+10,nColFim-1)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Packing Information",oFnt12)  
oPrint:Say(nLin ,(nColFim/2)+0010,"Transport",oFnt12)  
nLin+=0040
oPrint:Say(nLin ,nColIni+0010,TRANSFORM((cAlias)->VOLUME, "@R 999,999")+" "+(cAlias)->F2_ESPECI1,oFnt14N)  

//Transportadora
dbSelectArea("SA4")                   
dbSetOrder(1)
dbSeek(xFilial()+(cAlias)->F2_TRANSP)
cNomeTransp := SA4->A4_NOME                                                      
cMailTransp := SA4->A4_EMAIL
oPrint:Say(nLin ,(nColFim/2)+0010,cNomeTransp,oFnt14N)   

oPrint:Line(nLin+10,nColIni,nLin+0010,nColFim-1)
nLin+=0050
oPrint:Say(nLin ,nColIni+0010,"Invoice Number",oFnt12)  

nLin+=0040
oPrint:Say(nLin ,nColIni+0010,cNumInvoice,oFnt14N) 

oPrint:Say(nLin ,(nColFim/2)+0010,cCmpM3,oFnt14N)  // Alex Borges - 19/05/2016 - Chamado 346744

oPrint:Line(nLinIni,(nColFim/2),nLinIni+(nLin-nLinIni)+0018,(nColFim/2))

//Fim - Informações do Carregamento

Return

      
Static Function ItensInvoice(c_OE)

cAlias1     := GetNextAlias()
nTotal      := 0
NTotalFrete := 0

//Inicio - Informações do Carregamento
                                                       
_cQuery1 := "   SELECT F2_DOC,F2_TPFRETE,F2_FRETE,D2_COD,D2_QUANT,D2_PRCVEN, D2_TOTAL "+CRLF
_cQuery1 += "     FROM "+ RetSqlName("SF2") + " F2,"+CRLF
_cQuery1 += "          "+ RetSqlName("SD2") + " D2 "+CRLF
_cQuery1 += "    WHERE F2_FILIAL  = D2_FILIAL "+CRLF
_cQuery1 += "      AND F2_DOC     = D2_DOC "+CRLF
_cQuery1 += "      AND F2_SERIE   = D2_SERIE "+CRLF
_cQuery1 += "      AND F2_CLIENTE = D2_CLIENTE "+CRLF
_cQuery1 += "      AND F2_LOJA    = D2_LOJA  "+CRLF 
_cQuery1 += "      AND F2_EST     = 'EX' "+CRLF
_cQuery1 += "      AND F2_CLIENTE = '"+(cAlias)->F2_CLIENTE+"' "+CRLF
_cQuery1 += "      AND F2_LOJA    = '"+(cAlias)->F2_LOJA+"' "+CRLF
_cQuery1 += "      AND F2_TRANSP  = '"+(cAlias)->F2_TRANSP+"' "+CRLF
_cQuery1 += "      AND D2_TP      = '"+(cAlias)->D2_TP+"' "+CRLF
_cQuery1 += "      AND F2_A_OE    IN ("+c_OE+") "+CRLF 
_cQuery1 += "      AND F2_EMISSAO >= '"+GETMV("CE_DTCOINV")+"'"+CRLF 
_cQuery1 += "      AND F2.D_E_L_E_T_ <> '*' "+CRLF
_cQuery1 += "      AND D2.D_E_L_E_T_ <> '*' "+CRLF
_cQuery1 += "      ORDER BY F2_FILIAL, F2_CLIENTE,F2_LOJA,F2_TRANSP,F2_ESPECI1,F2_TPFRETE

memowrite("ALUEIC06_1.SQL",_cQuery1)      

IF SELECT(cAlias1) > 0 
	(cAlias1)->( dbclosearea() )
Endif 

TcQuery _cQuery1 New Alias (cAlias1)

nLin     +=0100
nLinIni  := nLin 
nLinGrI  := nLin-0020
nLinGrF  := nLinGrI+1200
nLin     +=0030

oPrint:Box(nLinGrI,nColIni,nLinGrF,nColFim)
oPrint:Line(nLinGrI,nColIni+0380,nLinGrf, nColIni+0380)
oPrint:Line(nLinGrI,nColFim-0720,nLinGrf, nColFim-0720)
oPrint:Line(nLinGrI,nColFim-0350,nLinGrf, nColFim-0350) 


If (cAlias)->D2_TP = 'ME'
	oPrint:Say(nLin ,nColIni+0200,"Quantity",oFnt14N)  
Else
	oPrint:Say(nLin ,nColIni+0010,"Qty. Thounsand Units",oFnt14N) 	
EndIf


oPrint:Say(nLin ,nColIni+0400,"Description",oFnt14N) 
oPrint:Say(nLin ,nColFim-0640,"Unit Price(US$)",oFnt14N)  
oPrint:Say(nLin ,nColFim-0250,"Amount (US$)",oFnt14N)
nLin+=0100

//Posiciona no primeiro registro
(cAlias1)->(dbGotop())
Do While ! (cAlias1)->(Eof())
	
	//Se for Folha D2_TP - PA - Produto Acabado; ME - Material Embalagem
	If (cAlias)->D2_TP = 'ME'
		
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+(cAlias1)->D2_COD)
		
		nValTab      := SB1->B1_PRV1
		nValFrete    := IF(cTransp $ Getmv("CE_A_TRFOB"),0,GETMV("CE_VLRFRT"))  
		cDescPro     := SB1->B1_DESC
		cDescProIngl := SB1->B1_DESCING
		cNCM         := SB1->B1_POSIPI 
	
	Else
	
		_cQuery2  := "SELECT B1_DESC,B1_POSIPI,B1_DESCING, PBS_A_PVUS,PBS_A_VLFR "+CRLF  
	 	_cQuery2  += "  FROM " + RetSqlName("SZS") + " ZS,"+CRLF
	  	_cQuery2  += "     " + RetSqlName("SB1") + " B1,"+CRLF
	   	_cQuery2  += "     " + RetSqlName("PBS") + " BS"+CRLF
	   	_cQuery2  += " WHERE ZS_FILIAL = B1_FILIAL "+CRLF
	   	_cQuery2  += "   AND ZS_CODPRO = B1_COD "+CRLF
	    _cQuery2  += "   AND B1_GRUPO  = PBS_A_CODG "+CRLF
		_cQuery2  += "   AND ZS_FILIAL = PBS_FILIAL "+CRLF
	    _cQuery2  += "   AND ZS_CODTAB = PBS_A_CODT "+CRLF
		_cQuery2  += "   AND ZS_CODTAB = '"+cTabPrc+"' "+CRLF
		_cQuery2  += "   AND ZS_CODPRO = '"+(cAlias1)->D2_COD+"' "+CRLF
		_cQuery2  += "   AND ZS.D_E_L_E_T_ <> '*' "+CRLF
		_cQuery2  += "   AND B1.D_E_L_E_T_ <> '*' "+CRLF
		_cQuery2  += "   AND BS.D_E_L_E_T_ <> '*' "+CRLF
		
		_cQuery2  := ChangeQuery(_cQuery2)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery2), "TRBPRC", .F., .F. )
	
		nValTab      := 0
		nValFrete    := 0
		cDescPro     := ""
		cDescProIngl := "" 
		cNCM         := ""
		nPtax        := 0 // Luiz Cesar - ch 358053 - 05/05/2017
		
		//Preço em dolar 
		Do While TRBPRC->(!Eof())
			nValTab      := TRBPRC->PBS_A_PVUS                                
			nPtax        := (cAlias1)->D2_PRCVEN/TRBPRC->PBS_A_PVUS // Luiz Cesar - ch 358053 - 05/05/2017
//			nValFrete    := IF(cTransp$Getmv("CE_A_TRFOB"),0,PRC->PBS_A_VLFR)
		    nValFrete    := IF((cAlias1)->F2_TPFRETE="F",0,(cAlias1)->F2_FRETE/nPtax)
			cDescPro     := TRBPRC->B1_DESC
			cDescProIngl := TRBPRC->B1_DESCING
			cNCM         := TRBPRC->B1_POSIPI
			TRBPRC->(dBskip())	 
		EndDo                                              
				
		TRBPRC->(dbCloseArea())  
	
	EndIf
	
	nLinPrd := nLin
	
	oPrint:Say(nLin ,nColIni+0120,TRANSFORM((cAlias1)->D2_QUANT, "@E 999,999,999.999"),oFnt14)  

	nTamDescr := 58
	cDesc := Alltrim(Alltrim((cAlias1)->D2_COD)+" - "+IIF(Empty(cDescProIngl),cDescPro,cDescProIngl))
	nLinhas := Ceiling(Len(cDesc)/nTamDescr)
	For i:=1 To nLinhas		
		
		cDesLinha := Substr(cDesc,i,nTamDescr)
		cDesc     := Substr(cDesc,nTamDescr,len(cDesc))
		oPrint:Say(nLin ,nColIni+0400,cDesLinha,oFnt14)
		nLin += 35
	End

	oPrint:Say(nLin,nColIni+0400,"NCM: "+TRANSFORM(cNCM,"@r 9999.99.99") + " NF: "+(cAlias1)->F2_DOC,oFnt14) 
	//oPrint:Say(nLinPrd ,nColFim-0570,TRANSFORM(nValTab, "@E 999,999,999.999"),oFnt14)// Alex Borges - 17/05/16 -  Chamado 346744  
	oPrint:Say(nLinPrd ,nColFim-0570,TRANSFORM(nValTab, "@E 999,999,999.9999"),oFnt14) 
	// nTotalItem := (cAlias1)->D2_QUANT*nValTab // Alex Borges - 06/05/16 -  Chamado 346744
	nTotalItem := Round((cAlias1)->D2_QUANT*nValTab,2)
	oPrint:Say(nLinPrd ,nColFim-0220,TRANSFORM(nTotalItem, "@E 999,999,999.99"),oFnt14)
	nTotal += nTotalItem 

	If (cAlias)->D2_TP = 'ME'
		//NTotalFrete	:= nValFrete // Alex Borges - 06/05/16 -  Chamado 346744
		NTotalFrete	+= Round(nValFrete,2)
	Else	
		//NTotalFrete += nValFrete*((cAlias1)->D2_QUANT) // Alex Borges - 06/05/16 -  Chamado 346744 
		//NTotalFrete += Round(nValFrete*((cAlias1)->D2_QUANT),2) // Alex Borges - 17/05/16 -  Chamado 346744 
//		NTotalFrete += nValFrete*((cAlias1)->D2_QUANT)
		NTotalFrete += nValFrete // ch 358053 Luiz Cesar 
	EndIf
  
  
//    NTotalFrete += nValfrete

	nLin+=0080

	(cAlias1)->(dbSkip())
		
EndDo              

If (cAlias)->D2_TP = 'ME'
	oPrint:Say(nLinGrI+0980 ,nColIni+0400,"Return of Temporary Importation",oFnt14N)
EndIf

oPrint:Say(nLinGrI+1100 ,nColIni+0400,"International Freight",oFnt14N) 
oPrint:Say(nLinGrI+1100 ,nColFim-0220,TRANSFORM(NTotalFrete, "@R 999,999,999.99"),oFnt14)

nTotal += NTotalFrete
nLin   := nLinGrF
//Fim - Informações do Carregamento

//Inicio - Informações do Rodapé

oPrint:Box(nLin,nColIni+0380,nLin+080,nColFim)

nLin+=050
oPrint:Say(nLin ,nColFim-0700,"TOTAL US$",oFnt20N) 
oPrint:Say(nLin ,nColFim-0300,TRANSFORM(nTotal, "@R 999,999,999.99"),oFnt18N) 
oPrint:Line(nLin-0050,nColFim-0350,nLin+30, nColFim-0350) 
nLin +=200

oPrint:Say(nLin ,(nColFim/2)+100,SM0->M0_NOMECOM,oFnt10N)  

Return 



Static Function ItensPacking(c_OE)

cAlias1     := GetNextAlias()
nTotalLiq   := 0
nTotalBrut  := 0
nTotalQtd   := 0

//Inicio - Informações do Carregamento

_cQuery1 := "   SELECT F2_DOC,D2_COD,D2_QUANT,D2_PRCVEN, D2_TOTAL "+CRLF
_cQuery1 += "     FROM "+ RetSqlName("SF2") + " F2,"+CRLF
_cQuery1 += "          "+ RetSqlName("SD2") + " D2 "+CRLF
_cQuery1 += "    WHERE F2_FILIAL  = D2_FILIAL "+CRLF
_cQuery1 += "      AND F2_DOC     = D2_DOC "+CRLF
_cQuery1 += "      AND F2_SERIE   = D2_SERIE "+CRLF
_cQuery1 += "      AND F2_CLIENTE = D2_CLIENTE "+CRLF
_cQuery1 += "      AND F2_LOJA    = D2_LOJA  "+CRLF 
_cQuery1 += "      AND F2_EST     = 'EX' "+CRLF
_cQuery1 += "      AND F2_CLIENTE = '"+(cAlias)->F2_CLIENTE+"' "+CRLF
_cQuery1 += "      AND F2_LOJA    = '"+(cAlias)->F2_LOJA+"' "+CRLF
_cQuery1 += "      AND F2_TRANSP  = '"+(cAlias)->F2_TRANSP+"' "+CRLF
_cQuery1 += "      AND D2_TP      = '"+(cAlias)->D2_TP+"' "+CRLF
_cQuery1 += "      AND F2_A_OE    IN ("+c_OE+") "+CRLF
_cQuery1 += "      AND F2_EMISSAO >= '"+GETMV("CE_DTCOINV")+"'"+CRLF 
_cQuery1 += "      AND F2.D_E_L_E_T_ <> '*' "+CRLF
_cQuery1 += "      AND D2.D_E_L_E_T_ <> '*' "+CRLF
_cQuery1 += "      ORDER BY F2_FILIAL, F2_CLIENTE,F2_LOJA,F2_TRANSP,F2_ESPECI1
      
memowrite("ALUEIC06_2.SQL",_cQuery1)      

IF SELECT(cAlias1) > 0 
	(cAlias1)->( dbclosearea() )
Endif 

TcQuery _cQuery1 New Alias (cAlias1)

nLin    += 0100
nLinIni := nLin 
nLin    += 0030
nLinIni := nLin 
nLinGrI := nLin-0020
nLinGrF := nLinGrI+1200
nLin    += 0030

oPrint:Box(nLinGrI,nColIni,nLinGrF,nColFim)
oPrint:Box(nLinGrF,nColIni,nLinGrF+050,nColFim)
oPrint:Line(nLinGrI,nColIni+0380,nLinGrf+0050, nColIni+0380)
oPrint:Line(nLinGrI,nColFim-0720,nLinGrf+0050, nColFim-0720)
oPrint:Line(nLinGrI,nColFim-0350,nLinGrf+0050, nColFim-0350) 

If (cAlias)->D2_TP = 'ME'
	oPrint:Say(nLin ,nColIni+0200,"Quantity",oFnt14N)  
Else
	oPrint:Say(nLin ,nColIni+0010,"Qty. Thounsand Units",oFnt14N) 	
EndIf

oPrint:Say(nLin ,nColIni+0400,"Description",oFnt14N) 
oPrint:Say(nLin ,nColFim-0645," Net Weight (KG)",oFnt14N)  
oPrint:Say(nLin ,nColFim-0330,"Gross Weight (KG)",oFnt14N)
nLin+=0100

//Posiciona no primeiro registro
(cAlias1)->(dbGotop())
Do While ! (cAlias1)->(Eof())

	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+(cAlias1)->D2_COD)
	
	cDescPro     := SB1->B1_DESC
	cDescProIngl := SB1->B1_DESCING
	nPesoLiq     := SB1->B1_PESO
	nPesoBruto   := SB1->B1_PESOBR
	cNCM         := SB1->B1_POSIPI
	
	nTotalQtd += (cAlias1)->D2_QUANT
	
	nLinPrd := nLin
	
	oPrint:Say(nLin ,nColIni+0120,TRANSFORM((cAlias1)->D2_QUANT, "@E 999,999,999.999"),oFnt14)  

	nTamDescr := 58
	cDesc := Alltrim(Alltrim((cAlias1)->D2_COD)+" - "+IIF(Empty(cDescProIngl),cDescPro,cDescProIngl))
	nLinhas := Ceiling(Len(cDesc)/nTamDescr)
	
	For i:=1 To nLinhas		
		cDesLinha := Substr(cDesc,i,nTamDescr)
		cDesc     := Substr(cDesc,nTamDescr,len(cDesc))
		oPrint:Say(nLin ,nColIni+0400,cDesLinha,oFnt14)
		nLin += 35
	End
	
	oPrint:Say(nLin,nColIni+0400,"NCM: "+TRANSFORM(cNCM,"@r 9999.99.99") + " NF: "+(cAlias1)->F2_DOC,oFnt14) 
	/*nLiquido := (cAlias1)->D2_QUANT * nPesoLiq
    nTotalLiq += nLiquido */  // Alex Borges - 06/05/16 -  Chamado 346744
   	nLiquido := Round((cAlias1)->D2_QUANT * nPesoLiq,4)
   	
   	nLiquido := convType(nLiquido,15,3) 
    nLiquido := val(nLiquido)
   	
    nTotalLiq += nLiquido
	//oPrint:Say(nLinPrd ,nColFim-0570,TRANSFORM(nLiquido, "@E 999,999,999.999"),oFnt14) // Alex Borges - 24/05/16 -  Chamado 346744  
	oPrint:Say(nLinPrd ,nColFim-0570,TRANSFORM(nLiquido, "@E 999,999,999.999"),oFnt14)
	/*nBruto := (cAlias1)->D2_QUANT * nPesoBruto
	nTotalBrut += nBruto */  // Alex Borges - 06/05/16 -  Chamado 346744
	nBruto := Round((cAlias1)->D2_QUANT * nPesoBruto,4) // Luiz Cesar - ch 366386 - revisado nao arredonda 3 casas
	
   	nBruto := convType(nBruto,15,3) 
    nBruto := val(nBruto)	
	
	nTotalBrut += nBruto	
	
	oPrint:Say(nLinPrd ,nColFim-0220,TRANSFORM(nBruto, "@E 999,999,999.999"),oFnt14)
	
	nLin+=0080
	
	(cAlias1)->(dbSkip())
		
EndDo              

nLin:= nLinGrF

nLin+=040

oPrint:Say(nLin ,nColIni+0120,TRANSFORM(nTotalQtd, "@E 999,999,999.999"),oFnt14N)
oPrint:Say(nLin ,nColIni+0750,"TOTAL WEIGHT",oFnt16N) 
//oPrint:Say(nLin ,nColFim-0570,TRANSFORM(nTotalLiq, "@E 999,999,999.999"),oFnt14N) // Alex Borges - 24/05/16 -  Chamado 346744 
oPrint:Say(nLin ,nColFim-0570,TRANSFORM(nTotalLiq, "@E 999,999,999.999"),oFnt14N)  
oPrint:Say(nLin ,nColFim-0220,TRANSFORM(nTotalBrut, "@E 999,999,999.999"),oFnt14N)
nLin+=020

//Fim - Informações do Carregamento

nLin +=200

oPrint:Say(nLin ,(nColFim/2)+100,SM0->M0_NOMECOM,oFnt10N)  

Return


Static Function MONTAEML()

Local _aAreaAnt := GetArea()
Local _cEOL     := CHR(13)+CHR(10)	 
Local _cDestina := cMailTransp
Local _cCC      := GETMV("CE_MAILINV")
Local _cMensag  := ""
                                                
If !lPossuiFolha
	_cMensag := "Bom dia,<br><br>"
	_cMensag += "Segue em anexo novo processo de exportação "+cNumProc+".<br><br>"

Else
	_cMensag := "Bom dia,<br><br>"
	_cMensag += " Segue em anexo novo processo de exportação.<br><br>" 
	_cMensag += "Por favor se atentar aos dois processos, um  de exportação de latas e o outro de retorno de admissão temporária de folhas plásticas .<br><br>" 
	_cMensag += "Notar que as folhas separadoras estão em cada camada de lata como material de embalagem, e como foi feito processo de admissão temporária destas folhas, precisamos obrigatoriamente registrar o retorno, e para isso, é preciso  que  alinhe com o despachante o desembaraço dos dois processos (latas e folhas) juntos, para evitarmos quaisquer problemas, pois caso não seja feito da forma correta, poderemos ser penalizados pela Receita Federal.<br><br>"
	
EndIf

_cMensag += "<br><br>" 
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
_cMensag += "Data: " + DtoC(Date()) + " Hora: " + Time() + _cEOL + "<br>"
_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens.<br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"

//If !(FILE(cPasta+cNumProc+".pdf"))
	//Sleep(5000)
//EndIF 

U_EnviaEml( _cDestina , _cCC , "Instrução de Processo Fat: "+cNumProc, _cMensag , cPasta+cNumProc+".pdf" , .F. )

RestArea(_aAreaAnt)

Return  

Static Function VerPerg()

PutSX1(cperg,"01","Nf De             ?","","","mv_ch1","C",TAMSX3("F2_DOC")[1]    ,0,0,"G","",""	,"",,"mv_par01","","","","","","","","","","","","","","","","",{"Nota Fiscal Inicial",""})
PutSX1(cperg,"02","Nf Ate            ?","","","mv_ch2","C",TAMSX3("F2_DOC")[1]    ,0,0,"G","",""	,"",,"mv_par02","","","","","","","","","","","","","","","","",{"Nota Fiscal Final",""})
PutSX1(cperg,"03","Serie De          ?","","","mv_ch3","C",TAMSX3("F2_SERIE")[1]  ,0,0,"G","",""	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"Serie da Nota Fiscal Inicial",""})
PutSX1(cperg,"04","Serie Ate         ?","","","mv_ch4","C",TAMSX3("F2_SERIE")[1]  ,0,0,"G","",""	,"",,"mv_par04","","","","","","","","","","","","","","","","",{"Serie da Nota Fiscal Final",""})
PutSX1(cperg,"05","Cliente De        ?","","","mv_ch5","C",TAMSX3("F2_CLIENTE")[1],0,0,"G","","SA1"	,"",,"mv_par05","","","","","","","","","","","","","","","","",{"Codigo do Cliente Inicial",""})
PutSX1(cperg,"06","Cliente Ate       ?","","","mv_ch6","C",TAMSX3("F2_CLIENTE")[1],0,0,"G","","SA1"	,"",,"mv_par06","","","","","","","","","","","","","","","","",{"Codigo do Cliente Final",""})
PutSX1(cperg,"07","Transportadora De ?","","","mv_ch7","C",TAMSX3("F2_TRANSP")[1] ,0,0,"G","","SA4"	,"",,"mv_par07","","","","","","","","","","","","","","","","",{"Codigo da Transportadora Inicial",""})
PutSX1(cperg,"08","Transportadora Ate?","","","mv_ch8","C",TAMSX3("F2_TRANSP")[1] ,0,0,"G","","SA4"	,"",,"mv_par08","","","","","","","","","","","","","","","","",{"Codigo da Transportadora Final",""})

Return

// Chamado 366386 - correção peso
Static Function RecalcPeso(_cQry)

Local _aRet := {}

_cAliasP := GetNextAlias()  

            
TcQuery _cQry New Alias (_cAliasP) 

_nPesol := 0
_nPesob := 0     

_nPeso1 := 0
_nPeso2 := 0     
_nPeso3 := 0
_nPeso4 := 0     

(_cAliasP)->(dbgotop())

Do While !(_cAliasP)->(Eof())

    _cPesoL := convType((_cAliasP)->F2_PLIQUI,15,3)
    _cPesoB := convType((_cAliasP)->F2_PBRUTO,15,3)  
    
    if (_cAliasP)->D2_TP='PA'
        _nPeso1 += val(_cPesoL)
        _nPeso2 += val(_cPesoB)
    else    
        _nPeso3 += val(_cPesoL)
        _nPeso4 += val(_cPesoB)
    endif    
    
   (_cAliasP)->(dbskip()) 
End                     

_aRet := {_nPeso1,_nPeso2,_nPeso3,_nPeso4}                         

(_cAliasP)->( dbclosearea() )

Return (_aRet)   


Static Function ConvType(xValor,nTam,nDec)

Local cNovo := ""
DEFAULT nDec := 0
Do Case
	Case ValType(xValor)=="N"
		If xValor <> 0
			cNovo := AllTrim(Str(xValor,nTam,nDec))	
		Else
			cNovo := "0"
		EndIf
	Case ValType(xValor)=="D"
		cNovo := FsDateConv(xValor,"YYYYMMDD")
		cNovo := SubStr(cNovo,1,4)+"-"+SubStr(cNovo,5,2)+"-"+SubStr(cNovo,7)
	Case ValType(xValor)=="C"
		If nTam==Nil
			xValor := AllTrim(xValor)
		EndIf
		DEFAULT nTam := 60
		cNovo := AllTrim(EnCodeUtf8(NoAcento(SubStr(xValor,1,nTam))))
EndCase
Return(cNovo)

//#MS20180427.bn
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ALUEIC06V   ºAutor  ³ Murilo Santos      º Data ³ 27/04/2018±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função usada para recriar o arquivo PDF caso não exista	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Corus                                                   	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ALUEIC06V(c_OE)

oPrint := FWMSPrinter():New(cNumProc+".pdf",6,.T.,cPasta,.T.)
oPrint:SetResolution(72)
oPrint:SetPortrait()
oPrint:SetPaperSize(9)
oPrint:SetMargin(10,10,10,10)
oPrint:cPathPDF := cPasta
oPrint:LVIEWPDF := .F.

//Invoice
oPrint:StartPage()
Invoice(c_OE)
oPrint:EndPage()

//Packing List
oPrint:StartPage()
Packinglist(c_OE)
oPrint:EndPage()
oPrint:Print()
Sleep(5000)

IF !(FILE(cPasta+cNumProc+".pdf"))
	ALUEIC06V(c_OE)
EndIf

Return
//#MS20180427.en
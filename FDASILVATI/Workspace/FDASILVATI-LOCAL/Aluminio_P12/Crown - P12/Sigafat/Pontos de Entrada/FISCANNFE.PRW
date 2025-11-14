#INCLUDE "PROTHEUS.CH"
#include "topconn.ch"
#INCLUDE "SPEDNFE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³FISCANNFE  ³ Autor ³ Alex Borges             ³ Data ³16/06/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Ponto de entrada utilizado para mostrar ao usuário que existe  ³±±
±±³           ³ uma nota fiscal emitida em contingencia.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ Crown                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges³17/06/2014³ Chamado 297670. Apresentação das NF's em contingencia±±
±±³Alex Borges³03/03/2015³ Chamado 315600. Problema na trasmissão da exclusao NF±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/

User Function FISCANNFE

Static lVerifica := .T.

NQtdDias := 7 
aAreaAnt := GetArea() //Alex Borges - 03/03/2015 - Chamado 315600

If lVerifica 
    lVerifica := .F.
	//Busca informações da filial para consultar a base SPED
	dbSelectArea("PC5")
	dbSetOrder(1)
	If dbSeek( xFilial("PC5") + SM0->M0_CODFIL )
		cIdent := PC5->PC5_ID_EMP
	Else
		Aviso( "SPED" , "Identificador TSS não localizado no cadastro (Tabela PC5)." , {"Ok"} )
		Return ""
	EndIf
	// Busca as ultimas notas fiscais não transmitidas dos ultimos dias
	_cQuery := "SELECT F2_DOC DOC, F2_SERIE SERIE, F2_CLIENTE CLIFOR,F2_LOJA LOJA,F2_EMISSAO EMISSAO, F2_TIPO TIPO, 'S' TIPONF "
	_cQuery += "  FROM " + RetSQLName("SF2")
	_cQuery += " WHERE F2_FILIAL = '"+xFilial("SF2")+"' " 
	_cQuery += "   AND F2_EMISSAO >= "+dtoS(date())+" - "+cValToChar(NQtdDias)
	_cQuery += "   AND F2_CHVNFE = ' ' 
	_cQuery += "   AND D_E_L_E_T_ <> '*'
	_cQuery += " UNION
	_cQuery += "SELECT F1_DOC DOC, F1_SERIE SERIE, F1_FORNECE CLIFOR,F1_LOJA LOJA,F1_EMISSAO EMISSAO, F1_TIPO TIPO, 'E' TIPONF "
	_cQuery += "  FROM " + RetSQLName("SF1")
	_cQuery += " WHERE F1_FILIAL = '"+xFilial("SF1")+"' " 
	_cQuery	+= "   AND F1_FORMUL = 'S' "
	_cQuery	+= "   AND F1_ESPECIE = 'SPED' "
	_cQuery += "   AND F1_EMISSAO >= "+dtoS(date())+" - "+cValToChar(NQtdDias)
   	_cQuery += "   AND F1_CHVNFE = ' ' 
	_cQuery += "   AND D_E_L_E_T_ <> '*'

	If SELECT("TMPX") <> 0
		TMPX->(dbCloseArea())
	EndIf
	
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, _cQuery ), "TMPX", .F., .T. )
	
	aNotas := {}
	DbSelectArea("TMPX")
	TMPX->(DbGoTop())
	While TMPX->(!EOF())
	  	// Verifica se a NF de contingencia esta aprovada pelo SEFAZ
	  	CheckNF(cIdent,TMPX->DOC,TMPX->SERIE,TMPX->CLIFOR,TMPX->LOJA,DTOC(STOD(TMPX->EMISSAO)),TMPX->TIPO,TMPX->TIPONF)
	    TMPX->(dbskip())
	EndDo
	
	// Só mostrará a tela se houver alguma NF sem transmitir a contingencia.
	If Len(aNotas) > 0
		nList:= 1
		DEFINE FONT oFont NAME "Arial" SIZE 7,17 BOLD
		DEFINE MSDIALOG _oDlg FROM 0,0 TO 390,908 PIXEL TITLE "Notas Fiscais em Contingencias não transmitidas ao SEFAZ dos ultimos "+cValToChar(NQtdDias)+" dias"
		
		@ 10,10  SAY 'As notas fiscais abaixo foram emitidas em Contingencias e precisam ser transmitidas ao SEFAZ ' SIZE 400,9 Of _oDlg PIXEL FONT oFont COLOR CLR_RED  
		
		@ 30,10 LISTBOX oList VAR _cVar FIELDS HEADER ;
			"Tipo","Num Nota" , "Serie" ,"Cliente","Loja", "Nome", "Emissao"  SIZE 440,120 OF _oDlg PIXEL
			oList:SetArray( aNotas )
			oList:bLine := {|| {aNotas[oList:nAt,1] ,;
			                    aNotas[oList:nAt,2] ,;
			                    aNotas[oList:nAt,3] ,;
			                    aNotas[oList:nAt,4] ,;
			                    aNotas[oList:nAt,5] ,;
			                    aNotas[oList:nAt,6] }} 
			        
			oButton:=tButton():New(160,390,"OK",_oDlg,{||lRet:=.F.,_oDlg:End()},50,20,,,,.T.)
		ACTIVATE MSDIALOG _oDlg CENTERED
    EndIf
EndIf

//Alex Borges - 03/03/2015 - Chamado 315600
cNFeSef:= PARAMIXB[1]
aNotas := PARAMIXB[2]

RestArea(aAreaAnt)

Return (cNFeSef) 
//Return "" //Alex Borges - 03/03/2015 - Chamado 315600
                       

Static Function CheckNF(_cIdEnt,_cNumNF,cSerie,_cClifor, _cLoja, _cEmissao,_cTipo,_cTipoNf)

//Variaveis locais
Local _aMsg    := {}
Local _lOk     := .T.
Local _nTpNF   := _cTipoNf
Local _cURL    := Alltrim(PadR(GetNewPar("MV_SPEDURL","http://"),250))
Local _oOk     := LoadBitMap(GetResources(), "ENABLE")
Local _oNo     := LoadBitMap(GetResources(), "DISABLE")

Local _oWS
Local _oRetorno

//WebServices
_oWS				:= WSNFeSBRA():New()
_oWS:cUSERTOKEN    	:= "TOTVS"
_oWS:cID_ENT       	:= _cIdEnt 
_oWS:_URL          	:= AllTrim(_cURL)+"/NFeSBRA.apw"
_oWS:cIdInicial    	:= cSerie+_cNumNF
_oWS:cIdFinal      	:= cSerie+_cNumNF
_lOk 				:= _oWS:MONITORFAIXA()
_oRetorno 			:= _oWS:oWsMonitorFaixaResult

//Incrementa da regua
IncProc("Verificando notas fiscais de contingência...")

//Valida se o TSS esta acessivel
If _lOk

	//Se a NF foi encontrada no SPED TSS
	If Len(_oRetorno:oWSMONITORNFE) > 0
		For _nX := 1 To Len(_oRetorno:oWSMONITORNFE)
	  		_aMsg := {}
	 		_oXml := _oRetorno:oWSMONITORNFE[_nX]
	 		If Type("_oXml:OWSERRO:OWSLOTENFE")<>"U"
		 		For nY := 1 To Len(	_oXml:OWSERRO:OWSLOTENFE) 				                            
	 				If _oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE<>0
		 				aadd(_aMsg,{_oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE,_oXml:OWSERRO:OWSLOTENFE[nY]:DDATALOTE,_oXml:OWSERRO:OWSLOTENFE[nY]:CHORALOTE,;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:NRECIBOSEFAZ,;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODENVLOTE,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGENVLOTE,50),;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETRECIBO,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETRECIBO,50),;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETNFE,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETNFE,50)})
					EndIf
				Next nY
	 		EndIf		
	        
	        // Busca o Nome do Cliente/Fornecedor
			If _cTipoNF = 'S'
				If _cTipo $ 'D/B'
			 		cNomCliFor := ALLTRIM(POSICIONE("SA2",1,xFilial("SA2")+_cClifor+_cLoja,"A2_NOME"))
			 	Else
			 		cNomCliFor := ALLTRIM(POSICIONE("SA1",1,xFilial("SA1")+_cClifor+_cLoja,"A1_NOME"))
			 	EndIf
		 	Else
		 		If _cTipo $ 'D/B'
			 		cNomCliFor := ALLTRIM(POSICIONE("SA1",1,xFilial("SA1")+_cClifor+_cLoja,"A1_NOME"))
			 	Else
			 		cNomCliFor := ALLTRIM(POSICIONE("SA2",1,xFilial("SA2")+_cClifor+_cLoja,"A2_NOME"))
			 	EndIf
		 	EndIF
            //Verifica se tem protocolo do SEFAZ, se nao houver adiciona ao ARRAY aNotas
		   	If Empty(_oXml:cPROTOCOLO)
		 		aadd(aNotas,;
		         {IIF(_cTipoNF = "S","Saida","Entrada"),_cNumNF,cSerie,_cClifor,_cLoja,cNomCliFor, _cEmissao})
	        EndIf
	
		Next _nX
    EndIf

Else
	Aviso( "SPED" ,"Falha ao acessar a base do SPED TSS. Favor entrar em contato com a área de TI !!!" , {"Ok"} )
EndIf

Return()


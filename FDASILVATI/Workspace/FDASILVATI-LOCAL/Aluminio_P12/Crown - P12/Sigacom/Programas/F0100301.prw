#INCLUDE "RWMAKE.CH"
#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "AP5MAIL.CH"
#include 'rptdef.ch'
#DEFINE CRLF Chr(13) + Chr(10) 

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100301
// Param         : nReg, nFunc
// Return        : NIL
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Realiza as chamadas das funcoes dos perfis  | 365934
//          | TOTVS             | de portaria, almoxarifado e fiscal          | 
// ---------+-------------------+---------------------------------------------+---------------
// 29/08/17 | Amanda Silva      | Correção erro.log VLDITENS campo caracter e | 368226
//          |                   | numerico linha 1796/1797                    |
// ---------+-------------------+---------------------------------------------+---------------
// 19/10/17 | Amanda Silva      | Verifica se existe pre-nota para liberacao  | 369075
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
user function F0100301(nReg, nFunc)
	Local aArea	:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())

	Do Case
	Case (nFunc == 1) //FUNCAO DA PORTARIA
		Portaria()
	Case (nFunc == 2)//FUNCAO DO ALMOXARIFADO PARA APONTAMENTO DE DIVERGENCIAS
		Diverg(nReg)
	Case (nFunc == 3)//FUNCAO DO ALMOXARIFADO PARA LIBERACAO DE NOTAS
		LibPN(nReg)
	Case (nFunc == 4)//FUNCAO DO ALMOXARIFADO PARA REJEICAO DE NOTAS
		RejPN(nReg)
	Case (nFunc == 5)//FUNCAO DO RECEBIMENTO FISCAL PARA LIBERACAO DE NOTAS
		Fiscal(nReg)
	Case (nFunc == 6)//FUNCAO DE RETORNO DE STATUS PARA O ALMOXARIFADO
		RetAlmox(nReg)
	EndCase

	RestArea(aAreaSDS)
	RestArea(aAreaSDT)
	RestArea(aArea)
Return NIL



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : Portaria
// Param         : 
// Return        : NIL
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Realiza a função de recebimento da nota     | 365934
//          | TOTVS             | na portaria                                 | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function Portaria()
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local oButton1
	Local oButton2
	Local nOpt	:= 0
	Local oFont1 := TFont():New("MS Sans Serif",,018,,.F.,,,,,.F.,.F.)
	Local oGet1
	Local cGet1 := SPace(44)
	Local oPanel1
	Local oSay1
	Private aRegMark	:= {}  
	Static oDlg

	SDS->(DBSetOrder(2))
	SDS->(DBGotop())

	DEFINE MSDIALOG oDlg TITLE "PORTARIA" FROM 000, 000  TO 200, 400 COLORS 0, 16777215 PIXEL

	@ 020, 017 SAY oSay1 PROMPT "Informe a chave da NFE" SIZE 082, 012 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL
	@ 045, 017 MSGET oGet1 VAR cGet1 SIZE 160, 012 OF oDlg PICTURE "@!" COLORS 0, 16777215 FONT oFont1 PIXEL
	oButton1:=tButton():New(70,17,'Cancelar',oDlg,{||oDlg:End()},37,12,,,,.T.)
	oButton2:=tButton():New(70,125,'Ok',oDlg,{||nOpt := 1, oDlg:End() },37,12,,,,.T.)

	ACTIVATE MSDIALOG oDlg CENTERED
	  

	If SDS->(MsSeek(FWXFilial("SDS") + AllTrim(cGet1))) .And. nOpt == 1
		If	SDS->DS_XANDAM == '2'
			aAdd(aRegMark,SDS->(Recno()))
			If GerarDocs() //SDS->DS_STATUS == "P"'
				RecLock("SDS", .F.)
					SDS->DS_XANDAM := "3"
				SDS->(MSUnlock())
				GrvLog('3',"Portaria gerou Pré-nota")
				Aviso("Atenção", "Portaria gerou Pré-nota", {"Ok"} )
			EndIf
		Else
			Aviso("Atenção", "Não será possível gerar pré-nota para esta nota fiscal! ";
			+"Esta nota pode ainda não estar consistente e/ou não possuir os requisitos desta rotina específica.", {"Ok"} )
		EndIf
	ElseIf nOpt == 1
		Aviso("Atenção", "Chave da NFE não encontrada!", {"Ok"} )
	EndIf

	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)

Return nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : GerarDocs
// Param         : 
// Return        : lRet
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 20/08/15 | eduardo.hubsch    | Gera a prenota na portaria                  | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function GerarDocs()
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local nX 		:= 1
	Local lRet := .T.

	SDS->(dbGoTo(aRegMark[nX]))
	lret := ProcDocs()

	RestArea(aAreaSDS)
	RestArea(aArea)
Return lRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ProcDocs
// Param         : 
// Return        : lRet
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 23/11/15 | eduardo.hubsch    | Processa o documento de entrada             | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ProcDocs()
	Local aCabec 	:= {}
	Local aItens 	:= {}
	Local nX	 	:= 0
	Local nY		:= 0
	Local cFilBkp	:= cFilAnt
	Local lRet		:= .F.
	Private lMSErroAuto	   := .F.

	//-- Se filial diferente, troca
	If PadR(cFilAnt,Len(AllTrim(SDS->DS_FILIAL))) # AllTrim(SDS->DS_FILIAL)
		Do Case
			Case FWModeAccess("SB2",3) == "E"
				cFilAnt := SDS->DS_FILIAL
			Case FWModeAccess("SB2",2) == "E" .Or. FWModeAccess("SB2",1) == "E"
				SM0->(dbSetOrder(1))
				SM0->(MSSeek(cEmpAnt+SDS->DS_FILIAL))
				cFilAnt := SM0->M0_CODFIL
		EndCase
	EndIf
	aCabec := MontaSF1()
	aItens := MontaSD1()

	lRet := VldItens(aItens)
	If lRet
		If (lRet := (SDS->DS_STATUS <> "E"))
			If !(SDS->DS_TIPO $ "OC") //prenota
				lRet := .T.
				MSExecAuto({|x,y,z| MATA140(x,y,z)},aCabec,aItens,3)
			Else
				lRet := .F.		
			EndIf
		EndIf	
		
		If lRet
			//-- Grava resultado do processamento na SDS
			lRet := !lMsErroAuto
			If !lMsErroAuto
				RecLock("SDS",.F.)
				Replace SDS->DS_USERPRE	With cUserName
				Replace SDS->DS_DATAPRE	With dDataBase
				Replace SDS->DS_HORAPRE	With Time()
				Replace SDS->DS_STATUS	With 'P'
				Replace SDS->DS_DOCLOG	With ''
				SDS->(MsUnLock()) 		   		
			Else
				Mostraerro()
			EndIf	
		EndIf			
	EndIf

Return lRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : MontaSF1
// Param         : 
// Return        : aRet
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Processa o documento de entrada             | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function MontaSF1()
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local aAreaSF1	:= SF1->(GetArea())
	Local aRet	 	 := {}
	Local cTipoNF	 := ""
	Local cCondPagto := ""
	Local lRemet	 := .F.

	Do Case
		Case SDS->DS_TIPO == "T"
			cTipoNF := "C"
		Case SDS->DS_TIPO == "O"
			cTipoNF := "N"
		Otherwise
			cTipoNF := SDS->DS_TIPO
	EndCase

	// Quando a empresa for remetente da mercadoria (FOB) nao deve passar F1_TPFRETE na rotina automatica, caso contrario vai cair na validacao A103FRETE que nao permite vincular pedido de compra a documentos com TPFRETE preenchido
	If SDS->DS_TIPO == "T" .And. SDS->DS_TPFRETE == "F"
		lRemet := .T.
	EndIf

	aAdd(aRet,{"F1_FILIAL",  SDS->DS_FILIAL,	Nil})
	If AllTrim(SDS->DS_ESPECI) == "CTE"
		SDT->(dbSetOrder(2))
		If lRemet .And. SDT->(MSSeek(xFilial("SDT")+SDS->(DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE))) .And.  (AllTrim(SDT->DT_COD) $ AllTrim(SuperGetMV("MV_XMLPFCT",.F.,"")) ) 
			aAdd(aRet,{"F1_TIPO",		"N",			Nil})
		Else
			aAdd(aRet,{"F1_TIPO",	cTipoNF,			Nil})
		EndIf
	Else
		aAdd(aRet,{"F1_TIPO",  cTipoNF,				Nil})
	EndIf

	aAdd(aRet,{"F1_FORMUL",  SDS->DS_FORMUL,	Nil})
	aAdd(aRet,{"F1_DOC",     SDS->DS_DOC,		Nil})
	aAdd(aRet,{"F1_SERIE",   Substr(SDS->DS_CHAVENF,23,3),		Nil})
	aAdd(aRet,{"F1_EMISSAO", SDS->DS_EMISSA,	Nil})
	aAdd(aRet,{"F1_FORNECE", SDS->DS_FORNEC,	Nil})
	aAdd(aRet,{"F1_LOJA",    SDS->DS_LOJA,		Nil})
	aAdd(aRet,{"F1_ESPECIE", SDS->DS_ESPECI,	Nil})
	aAdd(aRet,{"F1_DTDIGIT", dDataBase,			Nil})
	aAdd(aRet,{"F1_EST",     SDS->DS_EST,		Nil})
	aAdd(aRet,{"F1_CHVNFE",  SDS->DS_CHAVENF,	Nil})
	aAdd(aRet,{"F1_FRETE",   SDS->DS_FRETE,		Nil})
	aAdd(aRet,{"F1_DESPESA", SDS->DS_DESPESA,	Nil})
	aAdd(aRet,{"F1_DESCONT", SDS->DS_DESCONT,	Nil})
	aAdd(aRet,{"F1_SEGURO",  SDS->DS_SEGURO,	Nil})
	If !Empty(SDS->DS_TRANSP)
		aAdd(aRet,{"F1_TRANSP",	SDS->DS_TRANSP,		Nil})
	EndIf
	aAdd(aRet,{"F1_PLACA",   SDS->DS_PLACA,		Nil})	
	aAdd(aRet,{"F1_PLIQUI",  SDS->DS_PLIQUI	,	Nil})
	aAdd(aRet,{"F1_PBRUTO",  SDS->DS_PBRUTO	,	Nil})
	aAdd(aRet,{"F1_ESPECI1", SDS->DS_ESPECI1,	Nil})		
	aAdd(aRet,{"F1_VOLUME1", SDS->DS_VOLUME1,	Nil})
	aAdd(aRet,{"F1_ESPECI2", SDS->DS_ESPECI2,	Nil})
	aAdd(aRet,{"F1_VOLUME2", SDS->DS_VOLUME2,	Nil})
	aAdd(aRet,{"F1_ESPECI3", SDS->DS_ESPECI3,	Nil})
	aAdd(aRet,{"F1_VOLUME3", SDS->DS_VOLUME3,	Nil})
	aAdd(aRet,{"F1_ESPECI4", SDS->DS_ESPECI4,	Nil})
	aAdd(aRet,{"F1_VOLUME4", SDS->DS_VOLUME4,	Nil})
	If !lRemet	// Nao deve passar TPFRETE quando for CT-e e a empresa for remetente da mercadoria (FOB). Para os outros casos deve passar,
		aAdd(aRet,{"F1_TPFRETE", SDS->DS_TPFRETE,	Nil})
	EndIf
							
	If Alltrim(SDS->DS_ESPECI) == "NFS" .And. FieldPos("DS_CODNFE") > 0 .And.;
		FieldPos("DS_NUMRPS") > 0 .And. FieldPos("DS_HORNFE") > 0
		aAdd(aRet,{"F1_CODNFE"	, SDS->DS_CODNFE	, Nil})
		aAdd(aRet,{"F1_NUMRPS"	, SDS->DS_NUMRPS	, Nil})
		aAdd(aRet,{"F1_NFELETR"	, SDS->DS_DOC		, Nil})
		aAdd(aRet,{"F1_EMINFE"	, SDS->DS_EMISSA	, Nil})
		aAdd(aRet,{"F1_HORNFE"	, SDS->DS_HORNFE	, Nil})
	EndIf		

	//aAdd(aRet,{"F1_IPI"	, 0	, Nil})
	aAdd(aRet,{"F1_PESOL"	, 0	, Nil})
				
	//-- Preenche condicao de pagamento para tipos de documento que geram NF
	Do Case
		Case SDS->DS_TIPO == "C" //-- Complemento de preco
			//-- Obtem cond. pagto utilizada na nota origem
			SDT->(dbSetOrder(2))
			SDT->(MSSeek(xFilial("SDT")+SDS->(DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)))
			While Empty(cCondPagto) .And. SDT->(!EOF()) .And. ;
				SDT->(DT_FILIAL+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE) == xFilial("SDT")+SDS->(DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)
				SF1->(dbSetOrder(1))
				If SF1->(MSSeek(xFilial("SF1")+SDT->(DT_NFORI+DT_SERIORI+DT_FORNEC+DT_LOJA))) .And. !Empty(SF1->F1_COND)
					cCondPagto := SF1->F1_COND
				EndIf
				SDT->(dbSkip())
			End
			aAdd(aRet,{"F1_COND"	, cCondPagto			,Nil})		
		Case SDS->DS_TIPO == "T" .And. SuperGetMV("MV_COMCOL1",.F.,0) == 2 //-- Conhecimento de transporte
			//-- Obtem cond. pagto para utilizacao no CT-e (MV_XMLCPCT)
			CTe_RetTES(NIL,NIL,@cCondPagto,2)
			aAdd(aRet,{"F1_COND"	, cCondPagto			,Nil})
	EndCase

	//-- Flag colab para tratamentos especificos
	aAdd(aRet,{"F1_XCLB"	, "S"					,NIL})
	aAdd(aRet,{"COLAB"		, "S"					,NIL})

	RestArea(aAreaSF1)
	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return aRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : MontaSD1
// Param         : 
// Return        : aRet
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Monta itens para rotina automatica com      | 365934
//          | TOTVS             | os dados do SDS posicionado                 | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function MontaSD1()
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea())
	Local aAreaSA5	:= SA5->(GetArea())
	Local aRet	    := {} 
	Local cTES_CT	:= ""	
	Local lLote		:= SDT->(FieldPos("DT_LOTE")) > 0 .And. SDT->(FieldPos("DT_DTVALID")) > 0
	Local cChave	:= ""
	Local nTotal	:= 0


	SDT->(dbSetOrder(2))
	SDT->(MSSeek(xFilial("SDT")+SDS->(DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)))
	cChave	:= xFilial("SDT")+SDS->(DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)
	While SDT->(!EOF()) .AND. SDT->(DT_FILIAL+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE) == cChave
		aAdd(aRet,{})
		aAdd(aTail(aRet),{'D1_FILIAL'	, SDT->DT_FILIAL		,Nil})
		aAdd(aTail(aRet),{"D1_ITEM"		, SDT->DT_ITEM			,NIL})
		aAdd(aTail(aRet),{"D1_FORMUL"	, "S"					,NIL})
		
		aAdd(aTail(aRet),{"D1_COD"		, SDT->DT_COD			,NIL})
		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))    
		If SB1->(MSSeek(xFilial("SB1")+SDT->DT_COD)) 
			aAdd(aTail(aRet),{"D1_A_NCM"	, SB1->B1_POSIPI		,NIL})
			aAdd(aTail(aRet),{"D1_UM"		, SB1->B1_UM			,NIL})
			aAdd(aTail(aRet),{"D1_CDESCRI"	, SB1->B1_DESC			,NIL})
			aAdd(aTail(aRet),{"D1_TP"		, SB1->B1_TIPO			,NIL})
			aAdd(aTail(aRet),{"D1_CONTA"	, SB1->B1_CONTA			,NIL})
			aAdd(aTail(aRet),{"D1_CLASFIS"	, (SB1->B1_ORIGEM +SB1->B1_CLASFIS)					,NIL})	
		EndIf
		
		aAdd(aTail(aRet),{"D1_QUANT"	, SDT->DT_QUANT			,NIL})
		aAdd(aTail(aRet),{"D1_VUNIT"	, SDT->DT_VUNIT			,NIL})
		nTotal := Round(SDT->DT_VUNIT * SDT->DT_QUANT,TamSX3("D1_TOTAL")[2])
		aAdd(aTail(aRet),{"D1_TOTAL"	, nTotal				,NIL})
		aAdd(aTail(aRet),{"D1_VALFRE"	, SDT->DT_VALFRE		,NIL})
		aAdd(aTail(aRet),{"D1_SEGURO"	, SDT->DT_SEGURO		,NIL})
		aAdd(aTail(aRet),{"D1_DESPESA"	, SDT->DT_DESPESA		,NIL})
		aAdd(aTail(aRet),{"D1_VALDESC"	, SDT->DT_VALDESC		,NIL})
		
		aAdd(aTail(aRet),{"D1_CRWVANF"	, "X"					,NIL})
		aAdd(aTail(aRet),{"D1_PETVALI"	, "X"					,NIL})  
		aAdd(aTail(aRet),{"D1_PLACA"	, SDS->DS_PLACA			,NIL})
			
		If !Empty(SDT->DT_PEDIDO)
			aAdd(aTail(aRet),{"D1_PEDIDO"	, SDT->DT_PEDIDO		,NIL})
			aAdd(aTail(aRet),{"D1_ITEMPC"	, SDT->DT_ITEMPC		,NIL})
		EndIf
		If !Empty(SDT->DT_NFORI)
			aAdd(aTail(aRet),{"D1_NFORI"	, SDT->DT_NFORI			,NIL})
			aAdd(aTail(aRet),{"D1_SERIORI"	, SDT->DT_SERIORI		,NIL})
			aAdd(aTail(aRet),{"D1_ITEMORI"	, SDT->DT_ITEMORI		,NIL})
		EndIf	
		If !Empty(SDT->DT_CFOP) 
			aAdd(aTail(aRet),{"CFOP"		, SDT->DT_CFOP			,Nil}) //-- "CFOP" Variável ao qual armazena o valor do campo DT_CFOP	
		EndIf
		If lLote .And. (Rastro(SDT->DT_COD)) .And. !Empty(SDT->DT_LOTE) 
			aAdd(aTail(aRet),{"D1_LOTECTL"	, SDT->DT_LOTE   		,Nil})
			aAdd(aTail(aRet),{"D1_DTVALID"	, SDT->DT_DTVALID		,Nil})
		EndIf
		
		//-- Realiza validacoes pertinentes e preenche TES
		Do Case 
			Case SDS->DS_TIPO == "C" //-- Complemento de preco
				//-- Valida vinculo com documento origem
				If Empty(SDT->DT_NFORI)
					RecLock("SDS",.F.)
					Replace SDS->DS_DOCLOG With SDS->DS_DOCLOG + CRLF + CRLF ;
					+'Por tratar-se de um documento de complemento de preço, deverá ser realizado o vínculo com o documento origem para o item ';
					 +SDT->DT_ITEM + ' deste documento.' 
					Replace SDS->DS_STATUS With 'E'
					SDS->(MsUnlock())
				EndIf
				//-- Obtem TES
				SA5->(dbSetOrder(1))
				If SA5->(MSSeek(xFilial("SA5")+SDT->(DT_FORNEC+DT_LOJA+DT_COD))) .And. Empty(SA5->A5_TESCP)
					RecLock("SDS",.F.)
					Replace SDS->DS_DOCLOG With SDS->DS_DOCLOG +CRLF+CRLF +;
						'Por tratar-se de um documento de complemento de preço, deverá ser identificado o tipo de entrada para o produto ' ;
						+AllTrim(SDT->DT_COD) + ' e fornecedor ' +AllTrim(SDS->DS_FORNEC) +'/' +AllTrim(SDS->DS_LOJA);
						+ ' no campo "TE p/ Compl." (A5_TESCP) no cadastro de Produto X Fornecedor.' //-- Por tratar-se de um documento de complemento de preço, deverá ser identificado o tipo de entrada para o produto # e fornecedor # no campo "TE p/ Compl." (A5_TESCP) no cadastro de Produto X Fornecedor.
					Replace SDS->DS_STATUS With 'E'
					SDS->(MsUnlock())
				Else
					aAdd(aTail(aRet),{"D1_TES"		, SA5->A5_TESCP			,NIL})
				EndIf
			Case SDS->DS_TIPO == "T" .And. SuperGetMV("MV_COMCOL1",.F.,0) == 2 //-- Conhecimento de transporte
				//-- Obtem cond. pagto para utilizacao no CT-e (MV_XMLCPCT)
				CTe_RetTES(NIL,@cTES_CT,NIL,3)
				// -- Valida config. do parametro MV_XMLCPCT
				If Empty(cTES_CT)
					RecLock("SDS",.F.)
					Replace SDS->DS_DOCLOG With SDS->DS_DOCLOG +CRLF+CRLF +"Por tratar-se de um documento de transporte, deverá ser identificado o tipo de entrada a ser utilizado através do parâmetro MV_XMLCPCT."
					Replace SDS->DS_STATUS With 'E'
					SDS->(MsUnlock())
					Exit
				Else
					aAdd(aTail(aRet),{"D1_TES"		, cTES_CT			,NIL})
				EndIf
			Case SDS->DS_TIPO == "O"
				SA5->(dbSetOrder(1))
				If SA5->(MSSeek(xFilial("SA5")+SDT->DT_FORNEC+SDT->DT_LOJA+SDT->DT_COD)) .And. Empty(SA5->A5_TESBP)
					RecLock("SDS",.F.)
					Replace SDS->DS_DOCLOG With 'Por tratar-se de um documento de bonificação, deverá ser identificado o tipo de entrada para o produto ';
						+ AllTrim(SDT->DT_COD) +'e fornecedor ' + AllTrim(SDS->DS_FORNEC) +'/' + AllTrim(SDS->DS_LOJA) + ' no campo "TE p/ Bonif." (A5_TESBP) no cadastro de Produto X Fornecedor.'
					Replace SDS->DS_STATUS With 'E'
					SDS->(MsUnlock())
				Else
					aAdd(aTail(aRet),{"D1_TES"		, SA5->A5_TESBP		, NIL})
				EndIf
		EndCase
		SDT->(dbSkip())	
	EndDo

	RestArea(aAreaSA5)
	RestArea(aAreaSB1)
	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return aRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : COLNfeAut
// Param         : aCabec: Cabecalho documento de entrada
//               : cItens: Itens documento de entrada
// Return        : lRet: (True/False) verifica se passou todas as validacoes 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Validacao das tabelas SE4/SF4 para geracao  | 365934
//          | TOTVS             | automatica dos documentos TOTVS Colaboracao| 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function COLNfeAut(aCabec,aItens)
	Local aAreaSB1 := SB1->(GetArea())
	Local aAreaSF4 := SF4->(GetArea())
	Local aAreaSE4 := SE4->(GetArea())
	Local aAreaSA1 := SA1->(GetArea())
	Local aAreaSA2 := SA2->(GetArea())	
	Local lRet     := .T.
	Local nX       := 0
	Local nPosFor  := aScan(aCabec,{|x| AllTrim(x[1]) == "F1_FORNECE"})
	Local nPosLoj  := aScan(aCabec,{|x| AllTrim(x[1]) == "F1_LOJA"})
	Local nPosTpNF := aScan(aCabec,{|x| AllTrim(x[1]) == "F1_TIPO"})
	Local nPosCPg  := aScan(aCabec,{|x| AllTrim(x[1]) == "F1_COND"})
	Local nPosFre  := aScan(aCabec,{|x| AllTrim(x[1]) == "F1_TPFRETE"})
	Local nPosPrd  := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_COD"})
	Local nPosPed  := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_PEDIDO"})
	Local nPosItPC := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_ITEMPC"})
	Local nPosTes  := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_TES"})
	Local nPosOp   := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_OPER"})
	Local nPosQtde := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_QUANT"})
	Local nPosPrec := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_VUNIT"})
	Local nPosCFOP := aScan(aItens[1],{|x| AllTrim(x[1]) == "CFOP"})	
	Local cCodTes  := ""
	Local cCondPg  := ""
	Local clQuery  := ""
	Local clArqSQL := "TMP"  
	Local lGerDupl := .F.
	Local cTpOper  := ''
	Local cForne   := ''
	Local cLoja	   := ''
	Local cProd	   := ''
	Local cDescr	:= ""
	Local aRet 		:= {}
	Local aParamBox := {}

	Private aHeader := {}

	//--> Cria aHeader para ser utilizado na função padrão MaTesInt().
	SX3->(dbSetOrder(1))
	SX3->(MSSeek('SD1'))
	While SX3->(!EOF()) .And.  SX3->X3_ARQUIVO == 'SD1'
		If (cNivel >= SX3->X3_NIVEL) .AND.  (X3USO(SX3->X3_USADO))
			aAdd( aHeader, { AlLTrim( X3Titulo() ),; // 01 - Titulo
			SX3->X3_CAMPO	,;			// 02 - Campo
			SX3->X3_Picture	,;			// 03 - Picture
			SX3->X3_TAMANHO	,;			// 04 - Tamanho
			SX3->X3_DECIMAL	,;			// 05 - Decimal
			SX3->X3_Valid  	,;			// 06 - Valid
			SX3->X3_USADO  	,;			// 07 - Usado
			SX3->X3_TIPO   	,;			// 08 - Tipo
			SX3->X3_F3		,;			// 09 - F3
			SX3->X3_CONTEXT ,;       	// 10 - Contexto
			SX3->X3_CBOX	,; 	  		// 11 - ComboBox
			SX3->X3_RELACAO , } )  		// 12 - Relacao
		Endif
		SX3->(dbSkip())
	End


	SB1->(dbSetOrder(1))
	SF4->(dbSetOrder(1))


	IIF(nPosFor > 0 ,cForne  := AvKey(aCabec[nPosFor][2],'F1_FORNECE'),)
	IIF(nPosLoj > 0 , cLoja	 := AvKey(aCabec[nPosLoj][2],'F1_LOJA'),)

	For nX := 1 To Len(aItens)
		aParamBox := {} //restaurar parambox caso haja mais de uma ausencia de tes
		SB1->(MSSeek(xFilial("SB1")+aItens[nX][nPosPrd][2])) //Codigo do Produto
		cCodTes := ""
		
		IIF(nPosCFOP > 0, cTpOper	:= AvKey(ColConDHJ(aItens[nX][nPosCFOP][2]),'FM_TIPO'),)
		
		If Empty(cTpOper)
			cTpOper := RetTpOper(aItens[nX])
		EndIf	
		IIF(nPosPrd > 0, cProd	:= AvKey(aItens[nX][nPosPrd][2],'D1_COD'),)
		cCodTes	:= MaTesInt(1, cTpOper, cForne,cLoja,"F",cProd,'D1_TES')
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// |  Caso nao encontre a TES cancelar a operacao |
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(cCodTes)
			cDescr := POSICIONE("SB1",1,(XFILIAL("SB1")+cProd),"B1_DESC")
			AAdd(aParamBox,{9, "O produto:" ,,,,})
			AAdd(aParamBox,{9, cProd + " - " + AllTrim(cDescr) ,,,,.T.})
			AAdd(aParamBox,{9,  "não possui TES Inteligente cadastrada, selecione uma TES manualmente.",,,,})
			AADD(aParamBox,{1,"Código da TES",Space(3),"","ExistCpo('SF4').And.MaAvalTes('E',MV_PAR04)","SF4","",0,.T.})
			If ParamBox(aParamBox,"Selecione uma TES",@aRet,,,,,,,,.F.,.F.)
				cCodTes := aRet[4]
			Else
				lRet := .F.
				Exit		
			EndIf
		EndIf
		
		If nPosTes > 0
			aItens[nX][nPosTes][2] := cCodTes
		Else
			aAdd(aItens[nX],{"D1_TES"	, cCodTes			,NIL})
		EndIf
		If SF4->(MSSeek(xFilial("SF4")+ cCodTes))
			aAdd(aItens[nX],{"D1_CF"		, SF4->F4_CF	,NIL})        
		 Endif	
		 aAdd(aItens[nX],{"D1_RATEIO"		, "2"	,NIL})
	Next nX

								  
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// |  Obter a cond de pagto |
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		SF4->(dbSetOrder(1))
		For nX := 1 To Len(aItens)
			nPosTes  := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_TES"})
			If SF4->(MSSeek(xFilial("SF4")+aItens[nX][nPosTes][2])) .And. SF4->F4_DUPLIC == "S"
				lGerDupl := .T.
				Exit
			EndIf
		Next nX
		If lGerDupl
			SE4->(dbSetOrder(1))
			IF aCabec[nPosTpNF,2] == "N" 
				For nX := 1 To Len(aItens)
					#IFDEF TOP            	
						// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
						// |  MONTA QUERY   |	
						// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
						clQuery += " SELECT C7_NUM, C7_ITEM, C7_COND"
						clQuery += " FROM " + RetSqlName("SC7") + " SC7 "
						clQuery += " WHERE C7_FILIAL = '" + xFilial("SC7") + "' AND D_E_L_E_T_ <> '*' "
						clQuery += " AND C7_FORNECE = '" + aCabec[nPosFor,2] + "' AND C7_LOJA = '" + aCabec[nPosLoj,2] + "'"
						clQuery += " AND C7_PRODUTO = '" + aItens[nX][nPosPrd][2] + "'"
						clQuery += " AND C7_NUM = '" + aItens[nX][nPosPed][2] + "'"
						clQuery += " AND C7_ITEM = '" + aItens[nX][nPosItPC][2] + "'"
						clQuery += " ORDER BY C7_DATPRF"
						clQuery := ChangeQuery(clQuery)
						dbUseArea(.T., "TOPCONN", TCGenQry(,,clQuery),"TMP", .T., .T.)
						DbSelectArea(clArqSQL)
						TMP->(dbGoTop())
						If !TMP->(Eof())
							cCondPg	:= TMP->C7_COND	
						EndIf
						clQuery := ""
						TMP->(dbCloseArea())
					#ENDIF	
				Next nX
			EndIf
			If Empty(cCondPg)
				If aCabec[nPosTpNF,2] $ "B"
					SA1->(dbSetOrder(1))
					If SA1->(MSSeek(xFilial("SA1")+aCabec[nPosFor,2]+aCabec[nPosLoj,2]))
						cCondPg	:= SA1->A1_COND
					EndIf
				Else
					SA2->(dbSetOrder(1))
					If SA2->(MSSeek(xFilial("SA2")+aCabec[nPosFor,2]+aCabec[nPosLoj,2]))
						cCondPg	:= SA2->A2_COND
					EndIf
				EndIf		
			EndIf
			If !Empty(cCondPg) .And. nPosCPg > 0
				aCabec[nX][nPosCPg][2] := cCondPg
			ElseIf !Empty(cCondPg)
				aAdd(aCabec,{"F1_COND"	, cCondPg			,NIL})
			Else
				lRet := .F.
			EndIf
		EndIf
	EndIf
	RestArea(aAreaSB1)
	RestArea(aAreaSF4)
	RestArea(aAreaSE4)
	RestArea(aAreaSA1)
	RestArea(aAreaSA2)
Return lRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : Diverg
// Param         : nReg
// Return        :  
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Inclui apontamento de quantidades           | 365934
//          | TOTVS             | divergentes no recebimento                  | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function Diverg(nReg)
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local aAreaSX3	:= SX3->(GetArea())
	Local oButton1
	Local oButton2
	Local oSay1
	Local oSay2
	Local oSay3
	Local oSay4
	Local oGetDados
	Local lDiverg	:= .F.
	Local nOpc	:= 0
	Local nX	:= 0
	Private aHeader	:={}
	Private aCols	:= {}
	Static oDlg


	SDS->(DBGoTo(nReg))

	DbSelectArea("SX3")
	SX3->(DbSetOrder(1))
	SX3->(MSSeek("SDT"))
	While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "SDT"
		If AllTrim(SX3->X3_CAMPO) $ "|DT_ITEM|DT_QUANT|DT_XQTFDIV|"
			AADD(aHeader,{Trim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,SX3->X3_VALID,"",SX3->X3_TIPO,"","" })
		EndIf
		SX3->(DbSkip())
	End
	//DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE
	DbSelectArea("SDT")
	If SDT->(MSSeek(FWXFilial("SDT") + SDS->DS_CNPJ + SDS->DS_FORNEC + SDS->DS_LOJA + SDS->DS_DOC + SDS->DS_SERIE))
		While !SDT->(EOF()) .And. (SDS->DS_CNPJ == SDT->DT_CNPJ .And. SDS->DS_FORNEC == SDT->DT_FORNEC .And.;
		SDS->DS_LOJA == SDT->DT_LOJA .And. SDS->DS_DOC == SDT->DT_DOC .And. SDS->DS_SERIE == SDT->DT_SERIE)
			AADD(aCols,{SDT->DT_ITEM, SDT->DT_QUANT,SDT->DT_XQTFDIV, .f. })
			SDT->(DBSKip())
		EndDo
	EndIf
	  DEFINE MSDIALOG oDlg TITLE "Informe de divergência" FROM 000, 000  TO 350, 350 COLORS 0, 16777215 PIXEL

		@ 018, 026 SAY oSay1 PROMPT "Número da NF" SIZE 039, 007 OF oDlg COLORS 0, 16777215 PIXEL
		@ 018, 100 SAY oSay2 PROMPT "Série" SIZE 018, 007 OF oDlg COLORS 0, 16777215 PIXEL
		@ 030, 026 SAY oSay3 PROMPT SDS->DS_DOC SIZE 039, 007 OF oDlg COLORS 0, 16777215 PIXEL
		@ 030, 100 SAY oSay4 PROMPT SDS->DS_SERIE SIZE 018, 007 OF oDlg COLORS 0, 16777215 PIXEL

		oGetDados := MsGetDados():New(40, 20, 140, 150, 4,,,,, {"DT_XQTFDIV"}, , .F., ,, ,,, oDlg)
		oButton1:=tButton():New(150,020,'Cancelar',oDlg,{||oDlg:End()},037,012,,,,.T.)
		oButton2:=tButton():New(150,117,'Ok',oDlg,{||oDlg:End(), nOpc:=1},037,012,,,,.T.)

	  ACTIVATE MSDIALOG oDlg CENTERED

	If nOpc == 1
		//DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE
		If SDT->(MSSeek(FWXFilial("SDT") + SDS->DS_CNPJ + SDS->DS_FORNEC + SDS->DS_LOJA + SDS->DS_DOC + SDS->DS_SERIE))
			While !SDT->(EOF()) .And. (SDS->DS_CNPJ == SDT->DT_CNPJ .And. SDS->DS_FORNEC == SDT->DT_FORNEC .And.;
			SDS->DS_LOJA == SDT->DT_LOJA .And. SDS->DS_DOC == SDT->DT_DOC .And. SDS->DS_SERIE == SDT->DT_SERIE)
				nX := AsCan(aCols,{|x|x[1]==SDT->DT_ITEM})
				RecLock("SDT", .F.)
					SDT->DT_XQTFDIV := aCols[nX][3]
				SDT->(MSUnlock())
				If SDT->DT_XQTFDIV <> SDT->DT_QUANT .And. SDT->DT_XQTFDIV <> 0 
					lDiverg := .T.
				EndIf
				SDT->(DBSKip())
			EndDo
		EndIf
	EndIf

	IIF(lDiverg, EnvEmlDiv(nReg), )

	RestArea(aAreaSX3)
	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : LibPN
// Param         : nReg
// Return        : NIL 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Realiza a liberacao da PreNota pelo         | 365934
//          | TOTVS             | almoxarifado para o setor fiscal            | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function LibPN(nReg)
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())

	SDS->(DBGoto(nReg))
	// Amanda Silva - 19/10/17
	DbSelectArea("SF1")
	DbSetOrder(1) //F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_TIPO, R_E_C_N_O_, D_E_L_E_T_
	IF DbSeek( xFilial("SF1") + SDS->DS_DOC + SDS->DS_SERIE + SDS->DS_FORNEC + SDS->DS_LOJA )
		If MsgYesNo("Deseja liberar a pré-nota " + SDS->DS_DOC + " SERIE " +  SDS->DS_SERIE +" para o recebimento fiscal?", "Atenção")
		Reclock("SDS", .F.)
			SDS->DS_XANDAM := '4'
		SDS->(MSUNLOCK())
		GrvLog('4',"Almoxarifado liberou a pré-nota")
		EndIf
	ELSE
		MsgBox("Para esse Processo de Recebimento Não Existe Lançamento de Pré-Nota, Verifique!","Aprovação Pré-Nota","INFO")
	ENDIF
	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : RejPN
// Param         : nReg
// Return        : NIL 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Rejeita a pré nota e realiza a sua exclusao | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function RejPN(nReg)
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local acabec	:= {}
	Local aItens	:= {}
	Local aPar		:= {}
	Local aParam	:= {}
	Local nMv		:= 0
	Local aMvPar	:= {}
	Local lRet		:= .T.
	Private lMSErroAuto	   := .F.

	//salva MV_PAR previa e zera
	For nMv := 1 To 40
		aAdd( aMvPar, &( "MV_PAR" + StrZero( nMv, 2, 0 ) ) )
		&( "MV_PAR" + StrZero( nMv, 2, 0 ) ) := nil
	Next nMv

	SDS->(DBGoto(nReg))
	If MsgYesNo("Deseja rejeitar a pré-nota " + SDS->DS_DOC + " SERIE " +  SDS->DS_SERIE +" para o recebimento fiscal?", "Atenção")
		aAdd(aPar,{1,"Motivo"  ,Space(TamSX3("DS_XMOTIVO")[1]),"@!","!Empty(mv_par01)","","",50,.T.}) // Motivo
		If !ParamBox( aPar, 'Motivo de rejeição', @aParam,,,,,,,, .F. )
			lRet := .F.
		EndIf
		
		If lRet
			Begin Transaction
				aCabec := MontaSF1()
				aItens := MontaSD1()
				MSExecAuto({|x,y,z| MATA140(x,y,z)},aCabec,aItens,5)
				//-- Grava resultado do processamento na SDS
				SDS->(DBGoto(nReg))
				If !lMsErroAuto
					RecLock("SDS",.F.)
					Replace SDS->DS_USERPRE	With cUserName
					Replace SDS->DS_DATAPRE	With dDataBase
					Replace SDS->DS_HORAPRE	With Time()
					Replace SDS->DS_XANDAM  With '5'
					Replace SDS->DS_DOCLOG	With '' 	
					Replace SDS->DS_XMOTIVO  With aParam[1]	
					SDS->(MsUnLock())
					//DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE
					If SDT->(MSSeek(FWXFilial("SDT") + SDS->DS_CNPJ + SDS->DS_FORNEC + SDS->DS_LOJA + SDS->DS_DOC + SDS->DS_SERIE))
						While !SDT->(EOF()) .And. (SDS->DS_CNPJ == SDT->DT_CNPJ .And. SDS->DS_FORNEC == SDT->DT_FORNEC .And.;
						SDS->DS_LOJA == SDT->DT_LOJA .And. SDS->DS_DOC == SDT->DT_DOC .And. SDS->DS_SERIE == SDT->DT_SERIE)
							RecLock("SDT",.F.)
							Replace SDT->DT_PEDIDO With ""
							Replace SDT->DT_ITEMPC With ""
							SDT->(MsUnLock())
							SDT->(DBSKip())
						EndDo
					EndIf
		
					lret := .T.   		
				Else
					Mostraerro()
					lRet := .F.
				EndIf
				
				If lRet
					GrvLog('5',"Almoxarifado rejeitou a pré-nota")
				EndIf
			End Transaction
		EndIf
	EndIf

	//Restaura MV_PAR previa
	For nMv := 1 To Len( aMvPar )
		&( "MV_PAR" + StrZero( nMv, 2, 0 ) ) := aMvPar[ nMv ]
	Next nMv

	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : Fiscal
// Param         : nReg
// Return        : NIL 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Realiza o recebimento fiscal da prenota     | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function Fiscal(nReg)
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local aCabec	:= {}
	Local aItens	:= {}
	Local lRet		:= .T.

	Private lMsErroAuto := .F.

	lCond	:= ChkCondPg(nReg)

	If SDS->DS_XANDAM == '6'
		Aviso("Atenção", "Nota Fiscal já classificada!", {"Ok"} )
	ElseIf !lCond
		Aviso("Atenção", "Divergência no vencimento da duplicata, utilize a rotina padrão para classificar!", {"Ok"} )
	ElseIf lCond
		SDS->(DBGoto(nReg))
		aCabec := MontaSF1()
		aItens := MontaSD1()
		
		lRet := VldItens(aItens)
		If lRet
			If (SDS->DS_TIPO != "D")  .Or. (SDS->DS_TIPO $ "OCT")//nota fiscal
				lRet   := IIf(SDS->DS_TIPO $ "OCT",.T.,COLNfeAut(@aCabec,@aItens))
				aItens  := xORDSX3(aItens,"SD1")
				aCabec  := xORDSX3(aCabec,"SF1",.F.)
				If lRet
					conout("f0100301 - MSEXECAUTO")
					MSExecAuto({|x,y,z| MATA103(x,y,z)},aCabec,aItens,4)
				EndIf
			EndIf	
			
			If lRet
				If lMsErroAuto
					ConOut("","[F0100301] - " + Time()  +  " - ERRO NA GERACAO DA NOTA FISCAL","")
					Mostraerro()
				EndIf	
			Else
				ConOut("","[F0100301] - " + Time()  +  " - A nota fiscal não pode ser incluida, verifique cadastros!","")
				Aviso("Atenção", "A nota fiscal não pode ser incluida, verifique cadastros!", {"Ok"} )
			EndIf	
		EndIf
	EndIf

	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : GrvLog
// Param         : cSit,cMotivo
// Return        : NIL 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 20/05/15 | eduardo.hubsch    | Realiza a gravação de log do totvs          | 365934
//          | TOTVS             | colaboracao                                 | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function GrvLog(cSit,cMotivo)
	Local aArea	:= GetARea()
	Local aAreaZA1	:= ZA1->(GetARea())
	RecLock("ZA1", .T.)
		ZA1->ZA1_FILIAL	:= FWXFilial("ZA1")
		ZA1->ZA1_CHAVE	:= SDS->DS_CHAVENF
		ZA1->ZA1_NUMNF	:= SDS->DS_DOC
		ZA1->ZA1_SERNF	:= SDS->DS_SERIE
		ZA1->ZA1_USR	:= PswRet(1)[1][1]
		ZA1->ZA1_NMUSR	:= PswRet(1)[1][2]
		ZA1->ZA1_DATA	:= Date()
		ZA1->ZA1_HORA	:= Subst(Time(), 1, 5)
		ZA1->ZA1_SIT	:= cSit
		ZA1->ZA1_MOTIVO	:= cMotivo
	ZA1->(MsUnlock())
	RestArea(aAreaZA1)
	RestArea(aArea)
Return Nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : EnvEmlDiv
// Param         : nReg
// Return        : NIL 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 27/06/15 | eduardo.hubsch    | Realiza o envio do email com a divergencia  | 365934
//          | TOTVS             | para o solicitante                          | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function EnvEmlDiv(nReg)
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local aAreaSC7	:= SC7->(GetArea())
	Local aAreaSA2	:= SA2->(GetArea())
	Local nX		:= 0
	Local aDet		:= {} 
	Local cPara 	:= ""
	Local cCabec	:= ""
	Local cItem		:= ""
	Local cHTML		:= ""

	SDS->(DBGoTo(nReg))
	SDT->(DBSetOrder(1))
	SDT->(DBGoTop())
	 //DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE
	If SDT->(MSSeek(FWXFilial("SDT") + SDS->DS_CNPJ + SDS->DS_FORNEC + SDS->DS_LOJA + SDS->DS_DOC + SDS->DS_SERIE))
		While !SDT->(EOF()) .And. (SDS->DS_CNPJ == SDT->DT_CNPJ .And. SDS->DS_FORNEC == SDT->DT_FORNEC .And.;
		SDS->DS_LOJA == SDT->DT_LOJA .And. SDS->DS_DOC == SDT->DT_DOC .And. SDS->DS_SERIE == SDT->DT_SERIE)
			If SDT->DT_XQTFDIV <> SDT->DT_QUANT .And. SDT->DT_XQTFDIV <> 0 
				AADD(aDet,{SDT->DT_ITEM, SDT->DT_COD, POSICIONE("SB1",1,(XFILIAL("SB1")+SDT->DT_COD),"B1_DESC"),; 
				 Str(SDT->DT_QUANT, TamSX3("DT_QUANT")[1],TamSX3("DT_QUANT")[2]),;
				 Str(SDT->DT_XQTFDIV, TamSX3("DT_XQTFDIV")[1],TamSX3("DT_XQTFDIV")[2]), "Divergencia nas quantidades",;
				 RetEmail(Posicione("SC7",1, FWXFilial("SC7") + SDT->DT_PEDIDO + SDT->DT_ITEMPC, "C7_CRWSOLI" ))  })
			EndIf
			SDT->(DBSKip())
		EndDo
	EndIf
	 
	aDet:= aSort(aDet,,,{|x,y| x[7]+x[1] < y[7]+y[1]})


	cCabec := "<p>Sr. (a) Solicitante</p>"
	cCabec += "<p>&nbsp;</p>"
	cCabec += "<p>Existe(m) diverg&ecirc;ncia(s) na NFE abaixo descrita, para que seja(m) sanada(s).</p>"
	cCabec += "<p>&nbsp;</p>"
	cCabec += "<p>Nota Fiscal: " + SDS->DS_DOC + "&nbsp;&nbsp;&nbsp; S&eacute;rie: " + SDS->DS_SERIE +"</p>"
	cCabec += "<p>C&oacute;digo do Fornecedor: " + SDS->DS_FORNEC +"&nbsp; Loja: " + SDS->DS_LOJA 
	cCabec += "Nome: " + Posicione("SA2",1, FWXFilial("SA2") + SDS->DS_FORNEC + SDS->DS_LOJA, "A2_NOME" )   + "</p>"
	cCabec += "<p>Respons&aacute;vel pela rejei&ccedil;&atilde;o: " + PswRet(1)[1][2]  + "</p>"
	cCabec += "<p>&nbsp;</p>"
	cCabec += '<table border="1" cellpadding="1" cellspacing="1" style="width: 500px;"><tbody><tr>'
	cCabec += "<td>Item NF</td><td>Cod. Produto</td><td>Descri&ccedil;&atilde;o</td><td>Qtde NF</td><td>Qtde Fisica</td>"
	cCabec +="<td>Motivo da Rejei&ccedil;&atilde;o</td></tr>"

	cPara := aDet[1][7]

	For nX:= 1 to Len(aDet)
		If cPara <> aDet[1][7] 
			cPara := aDet[1][7]
			cItem := "<tr><td>" + aDet[nX][1]+ "</td>"
			cItem += "<td>" + aDet[nX][2]+ "</td>"
			cItem += "<td>" + aDet[nX][3]+ "</td>" 
			cItem += "<td>" + aDet[nX][4]+ "</td>"
			cItem += "<td>" + aDet[nX][5]+ "</td>"
			cItem += "<td>" + aDet[nX][6]+ "</td>"
			cItem += "</tr></tbody></table><p>&nbsp;</p>"
		Else
			cItem += "<tr><td>" + aDet[nX][1]+ "</td>"
			cItem += "<td>" + aDet[nX][2]+ "</td>"
			cItem += "<td>" + aDet[nX][3]+ "</td>"
			cItem += "<td>" + aDet[nX][4]+ "</td>"
			cItem += "<td>" + aDet[nX][5]+ "</td>"
			cItem += "<td>" + aDet[nX][6]+ "</td>"
			cItem += "</tr></tbody></table><p>&nbsp;</p>"
		EndIf
		EnvMail(cPara,"","Divergencia em NF",cCabec + cItem)
	Next nX

	RestArea(aAreaSA2)
	RestArea(aAreaSC7)
	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea) 
Return Nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : RetEmail
// Param         : cUsuario
// Return        : cEmail 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 30/11/15 | eduardo.hubsch    | Retorna o email pelo nome de usuario        | 365934
//          | TOTVS             | cadastrado no Protheus                      | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function RetEmail(cUsuario)
	Local aArea := GetArea()
	Local cUserID
	Local nOrder := 2 
	PswOrder(nOrder)
	If PswSeek( cUsuario, .T. )
		cUserId := PswID()
	EndIf
	cEmail := UsrRetMail(cUserId)

	RestArea(aArea)
Return cEmail



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : EnvMail
// Param         : cPara,cCC,cAssunto,cTexto,cAnexo
// Return        :  
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 20/05/15 | eduardo.hubsch    | Realiza o envio de email                    | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function EnvMail(cPara,cCC,cAssunto,cTexto,cAnexo)
	Local lOk           := .F.
	Local cErrorMsg		:= ""
	Local cAccount  	:= GETMV("MV_EMCONTA")
	Local cMailServer 	:= GETMV("MV_RELSERV")
	Local cPassword  	:= GETMV("MV_EMSENHA")

	CONNECT SMTP SERVER cMailServer ACCOUNT cAccount PASSWORD cPassword RESULT lOk
	If lOk
		 If ! MailAuth(cAccount,cPassword)
			  Get Mail Error cErrorMsg
			  Conout("Error: "+cErrorMsg)
			  Disconnect Smtp Server Result lOk
			  If !lOk
				   Get Mail Error cErrorMsg
				   Conout("Error: "+cErrorMsg)
			  EndIf
			  Return
		 EndIf
		 Send Mail From cAccount To cPara CC "" Subject cAssunto Body cTexto Result lOk     
		 If ! lOk
			  Get Mail Error cErrorMsg
			  Conout("Error: "+cErrorMsg)
		 EndIf
	Else
		 Get Mail Error cErrorMsg
		 Conout("Error: "+cErrorMsg)
	EndIf
	Disconnect Smtp Server

Return



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ColConDHJ
// Param         : cCfop
// Return        : cOp
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 30/06/15 | eduardo.hubsch    | Consulta OP pelo CFOP                       | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ColConDHJ(cCfop)
	Local aArea	:= GetArea()
	Local aAreaDHJ	:= DHJ->(GetArea())
	Local cOp :=""

	DHJ->(DbSetOrder(2))
	If DHJ->(MSSeek(xFilial("DHJ")+cCfop))
		cOp := AllTrim(DHJ->DHJ_TPOP)
	Endif

	RestArea(aAreaDHJ)
	RestArea(aArea)
Return cOp



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : RetAlmox
// Param         : nReg
// Return        : nil
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 13/09/16 | eduardo.hubsch    | Retorna a prenota para o Almoxarifado       | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function RetAlmox(nReg)
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())

	SDS->(DBGoto(nReg))
		If SDS->DS_XANDAM == "4"
			RecLock("SDS", .F.)
				SDS->DS_XANDAM := "3"
			SDS->(MSUnlock())
			GrvLog('3',"Fiscal retornou Pré-nota para o Almoxarifado")
		EndIf

	RestArea(aAreaSDS)
	RestArea(aAreaSDT)
	RestArea(aArea)
Return nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : RetTpOper
// Param         : nItem : numerico - item da nota fiscal corrente
// Return        : cTpOper : string - codigo do tipo de operacao
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 13/09/16 | eduardo.hubsch    | Retorna o codigo de Tipo de Operacao        | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function RetTpOper(aItem)
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local nY		:= 0
	Local cTpOper	:= ""
	Local nPosPed	:= 0
	Local nPosItPc	:= 0
	Local lCont		:= .F.
	Default aItem	:= {}

	nPosPed 	:= aScan(aItem,{|x| AllTrim(x[1]) == "D1_PEDIDO"})
	nPosItPC	:= aScan(aItem,{|x| AllTrim(x[1]) == "D1_ITEMPC"})

	lCont		:= (nPosPed > 0 .And. nPosItPC > 0)

	If  lCont .And. SC7->(MsSeek(FwXFilial("SC7") + aItem[nPosPed][2] + aItem[nPosItPC][2])) 		
		cTpOper := Posicione("SC1", 1, FwXFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC, "C1_XTPOPER")
	EndIf

	RestArea(aAreaSDS)
	RestArea(aAreaSDT)
	RestArea(aArea)

Return cTpOper



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100302
// Param         : 
// Return        : 
// Ponto Entrada : COMCOLSD
// Obs           : Ponto de entrada para verificar o preenchimento por completo
//               : dos pedidos de compra e respectivos itens
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 04/05/15 | eduardo.hubsch    | Ponto de entrada COMCOLSD                   | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function F0100302()

	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local aAreaSC7	:= SC7->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea())
	Local aAreaAIC	:= AIC->(GetArea())
	Local lPed		:= .T.
	Local lVinc		:= IsInCallStack("Vincular").Or.IsInCallstack("VincXPC")
	Local aCols 	:= PARAMIXB[1]
	Local aHeader 	:= PARAMIXB[2]
	Local nPosPed	:= 0
	Local nVlrXML	:= 0
	Local nPosItPC	:= 0
	Local nPosVlUn	:= 0
	Local nX		:= 0
	Local cPC		:= ""
	Local cItnPC	:= ""
	Local cCodigo	:= ""
	Local cLoja		:= ""
	Local cProd		:= ""
	Local nVlrPC	:= 0
	Local lCont		:= .T.
	Local cGRPPrd	:= ""
	Local nPerTol	:= 0
	Local cMotivo	:= ''
	Local lToler	:= GetMV("FS_TOLER", .T., .F.)

	cCodigo	:=  SDS->DS_FORNEC
	cLoja	:=	SDS->DS_LOJA 

	nPosPed  := aScan(aHeader,{|x| AllTrim(x[2]) == "DT_PEDIDO"})
	nPosItPC := aScan(aHeader,{|x| AllTrim(x[2]) == "DT_ITEMPC"})
	nPosVlUn := aScan(aHeader,{|x| AllTrim(x[2]) == "DT_VUNIT"})

	If lVinc
		For nX := 1 To Len(aCols)
			cPc := aCols[nX][nPosPed]
			cItnPC	:= aCols[nX][nPosItPC]
			//VALIDACOES GERAIS DA CUSTOMIZACAO
			DBSelectArea("SC7")
			SC7->(DBSetorder(1))
			If !Empty(cPc) .And. !Empty(cItnPC) .And. SC7->(MSSeek(FWxFilial("SC7")+ cPc + cItnPC ))
				If (SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA) > 0 .And.;
						SC7->C7_ENCER != "E" .And. SC7->C7_RESIDUO != "S" .And.;
						((SuperGetMV("MV_RESTNFE") == "S" .And. SC7->C7_CONAPRO <> 'B') .Or.;
						(SuperGetMV("MV_RESTNFE") <> "S")) 
					cProd	:= SC7->C7_PRODUTO
					If SC7->C7_MOEDA == 1
						nVlrPC	:= SC7->C7_PRECO
					Else
						nVlrPC	:= SC7->C7_PRECO * SC7->C7_TXMOEDA
					EndIf
					nVlrXML	:= aCols[nX][nPosVlUn]
					If SC7->C7_FORNECE <> cCodigo .OR. SC7->C7_LOJA <> cLoja
						lCont := .F.
					EndIf
					If nVlrPC <> aCols[nX][nPosVlUn] .And. lToler
						cGRPPrd	:= Posicione("SB1", 1, FWxFilial("SB1")+ cProd, "B1_GRUPO")	
						DBSelectArea("AIC")
						AIC->(DBSetOrder(2))					
						If AIC->(MSSeek(FWxFilial("AIC")+ cCodigo + cLoja + cProd + cGRPPrd))
							nPerTol := AIC->AIC_PPRECO
						ElseIf AIC->(MSSeek(FWxFilial("AIC")+ cCodigo + cLoja + cProd))
							nPerTol := AIC->AIC_PPRECO
						ElseIf AIC->(MSSeek(FWxFilial("AIC")+ cCodigo + cLoja))
							nPerTol := AIC->AIC_PPRECO
						Else	//não tem tolerancia cadastrada
							lCont	:= .F.
						EndIf						
						If (Abs(nVlrPC/nVlrXML-1) * 100) > nPerTol
							lCont	:= .F.						
						EndIf
					EndIf
					IIF(!lCont, cMotivo := "Há diferença de valores entre o Pedido de Compras e o XML acima da tolerância cadastrada!", )					
				Else //não esta liberado
					cMotivo := "Solicitação de compras não liberada ou com saldo insuficiente."
					lCont := .F.
				EndIf
				
			Else
				lCont := .F.
				cMotivo := "Pedido de compras não localizado!"
			EndIf	
			If Empty(aCols[nX][nPosPed]) .Or. Empty(aCols[nX][nPosItPC])
				lPed := .F.
			EndIf
		Next nX
		If lPed .And.(SDS->DS_XINCONS == 'S') 
			If lCont
				RecLock("SDS",.F.)
				SDS->DS_XANDAM := '2'
				SDS->DS_XINCONS	:= "N"
				SDS->(MSUnlock())
				GrvLog('2',"Incluidos pedidos de compra faltantes.")
			Else
				Aviso("Atenção", cMotivo, {"Ok"} )
			EndIf
		ElseIf !lPed .And.(SDS->DS_XANDAM == '2' .AND. SDS->DS_XINCONS == 'N')
			RecLock("SDS",.F.)
			SDS->DS_XANDAM := '1'
			SDS->DS_XINCONS	:= "S"
			SDS->(MSUnlock())
			GrvLog('1',"Retirado pedidos de compra de item da nota fiscal.")	
		EndIf
	EndIf

	RestArea(aAreaAIC)
	RestArea(aAreaSB1)
	RestArea(aAreaSC7)
	RestArea(aAreaSDS)
	RestArea(aAreaSDT) 
	RestArea(aArea)
Return



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100303
// Param         : 
// Return        : 
// Ponto Entrada : MT100GE2
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 08/05/15 | eduardo.hubsch    |Ponto de Entrada para incluir uma divergencia| 365934
//          | TOTVS             |na criacao do titulo                         | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function F0100303()
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local cDiverg	:= ""
	Local nvalor	:= 0
	Local cChave	:= ""

	If IsInCallStack("U_F0100301") 	
		DBSelectArea("SDT")
		SDT->(dbSetOrder(2))
		cChave := xFilial("SDT")+SDS->(DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)
		SDT->(MSSeek(cChave))
		While SDT->(!EOF()) .AND. SDT->(DT_FILIAL+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE) == cChave
			If SDT->DT_XQTFDIV <> SDT->DT_QUANT .And. SDT->DT_XQTFDIV <> 0
			   cDiverg := "B"
			   If Reclock("SE2",.f.)
				  SE2->E2_DIVERG := 'S'
				  SE2->(MsUnlock())       
			   Endif   
			   cChave := FwXFilial("SZD") + SE2->E2_NUM + SE2->E2_PREFIXO + Space(TamSX3("ZD_PEDIDO")[1]) + Space(TamSX3("ZD_ITEMPC")[1]) + cDiverg
			   nValor := (SDT->DT_QUANT - SDT->DT_XQTFDIV) * SDT->DT_VUNIT  
			   If !SZD->(MSSeek(cChave)) .Or. (SZD->ZD_VALOR <> nValor .Or. SZD->ZD_PRODUTO <> SDT->DT_COD)
					RecLock("SZD",.t.) 
					SZD->ZD_FILIAL  := xFilial("SZD")
					SZD->ZD_NUM     := SE2->E2_NUM
					SZD->ZD_SERIE   := SE2->E2_PREFIXO
					SZD->ZD_FORNECE := SE2->E2_FORNECE
					SZD->ZD_LOJA    := SE2->E2_LOJA
					SZD->ZD_NREDUZ  := SE2->E2_NOMFOR
					SZD->ZD_PRODUTO := SDT->DT_COD
					SZD->ZD_DIVERG  := cDiverg
					SZD->ZD_VALOR   := ABS(nValor)
					SZD->ZD_SOLICIT := ALLTRIM(SUBSTR(CUSERNAME,1,25)) 
					SZD->ZD_DATA    := SE2->E2_EMISSAO
					SZD->ZD_DTVENC  := SE2->E2_VENCTO
					SZD->ZD_USUAR   := ALLTRIM(SUBSTR(CUSERNAME,1,25))
					SZD->ZD_SOLUCAO := ''
					SZD->ZD_CRWCONF := SE2->E2_CRWCONF
					SZD->ZD_PARCELA := SE2->E2_PARCELA
					SZD->ZD_TIPO    := SE2->E2_TIPO
					SZD->(MsUnlock())
					ConOut("","[F0100301] - " + Time()  +  " - Gerada uma divergencia através do TOTVS COLABORACAO","")
			   Endif
			EndIf
			SDT->(DBSKip())
		EndDo
	Endif 

	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return 



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100304
// Param         : 
// Return        : 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 12/05/15 | eduardo.hubsch    |Ponto de entrada apos exclusao manual da nota| 365934
//          | TOTVS             |fiscal                                       | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function F0100304()
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local cChave 	:= ""
	Local cSerie	:= ""

	If SF1->F1_XCLB == "S"	
		cSerie := SF1->F1_SERIE
		cSerie := CValToChar(Val(cSerie)) 
		cSerie += Space (TamSX3("F1_SERIE")[1] - Len(cSerie)) 
		cChave := FwXFilial("SDS") + SF1->F1_DOC + cSerie + SF1->F1_FORNECE + SF1->F1_LOJA
		SDS->(DBSetOrder(1))
		If SDS->(MsSeek(cChave))
			RecLock("SDS", .F.)
				Replace SDS->DS_USERPRE	With ""
				Replace SDS->DS_DATAPRE	With STOD(Space(8))
				Replace SDS->DS_HORAPRE	With ""
				Replace SDS->DS_STATUS	With ""
				Replace SDS->DS_DOCLOG	With ''
				Replace SDS->DS_XANDAM	With '1'
				Replace SDS->DS_XINCONS	With 'S'
			SDS->(MsUnlock())
			SDT->(dbSetOrder(1))
			cChave	:= FWXFilial("SDT")  + SDS->(DS_CNPJ + DS_FORNEC + DS_LOJA + DS_DOC + DS_SERIE )
		//	DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE 
			SDT->(MSSeek(cChave))
			While !SDT->(EOF()) .And. SDT->(DT_FILIAL + DT_CNPJ + DT_FORNEC + DT_LOJA + DT_DOC + DT_SERIE) == cChave	
				Reclock("SDT", .F.)
					SDT->DT_PEDIDO	:= ""
					SDT->DT_ITEMPC 	:= ""
				SDT->(MSUnlock())		
				SDT->(DBSkip())	
			EndDo
		EndIf
	EndIf

	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : xORDSX3
// Param         : aCampos,cAlias,lItens
// Return        : aRet
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 12/05/15 | eduardo.hubsch    |Ordena o array de msexecauto, na ordem do SX3| 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function xORDSX3(aCampos,cAlias,lItens)
	Local aArea		:= GetArea()
	Local aAreaSX3 	:= SX3->(GetArea())
	Local aRet 		:= {}
	Local nX		:= 0
		
	Default lItens 	:= .T.

	if lItens 
		For nx := 1 to Len(aCampos)
			Aadd(aRet,{})        
		Next nx
	endif    

	SX3->(DBSETORDER(1))     
	SX3->(MSSeek(cAlias))
	While !SX3->(EOF()) .AND. SX3->X3_ARQUIVO == cAlias
		If lItens 
			For nx := 1 to Len(aCampos)
				nPosCPO := Ascan(aCampos[nx],{|x| Upper(Alltrim(x[1])) == Upper(Alltrim(SX3->X3_CAMPO))})
				If nPosCPO > 0 
					//Verifico se o campo nao esta duplicado
					If !(Ascan(aRet[nx],{|x| Upper(Alltrim(x[1])) == Upper(Alltrim(SX3->X3_CAMPO))}) > 0) 			
						Aadd(aRet[nx],aCampos[nx,nPosCPO])
					endif		
				endif
			Next nx
		else
			For nx := 1 to Len(aCampos)
				nPosCPO := Ascan(aCampos,{|x| Upper(Alltrim(x[1])) == Upper(Alltrim(SX3->X3_CAMPO))})
				If nPosCPO > 0 
					//Verifico se o campo nao esta duplicado
					If !(Ascan(aRet,{|x| Upper(Alltrim(x[1])) == Upper(Alltrim(SX3->X3_CAMPO))}) > 0) 			
						Aadd(aRet,aCampos[nPosCPO])
					endif		
				endif
			Next nx
		endif	
		SX3->(DBSKIP())
	EndDo

	RestArea(aAreaSX3)
	RestArea(aArea)
Return aRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100305
// Param         : 
// Return        : 
// Ponto Entrada : SD1100I
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 12/05/15 | eduardo.hubsch    |Ponto de entrada apos CRIACAO da nota fiscal | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function F0100305()
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local cDoc		:= ""
	Local cSerie	:= ""
	Local cFornec	:= ""
	Local cLoja		:= ""
	Local cChave	:= ""

	If IsInCallStack("U_F0100301") .Or. SF1->F1_XCLB == "S"
		DBSelectArea("SDS")
		SDS->(DBSetOrder(1))
		//DS_FILIAL+DS_DOC+DS_SERIE+DS_FORNEC+DS_LOJA
		cDoc	:= SF1->F1_DOC
		cSerie 	:= SF1->F1_SERIE
		cSerie 	:= CValToChar(Val(cSerie)) 
		cSerie 	+= Space (TamSX3("F1_SERIE")[1] - Len(cSerie)) 
		cFornec	:= SF1->F1_FORNECE
		cLoja	:= SF1->F1_LOJA	
		cChave	:= FWXFilial("SDS") + cDoc + cSerie + cFornec + cLoja
		If SDS->(MSSeek(cChave))	
			ConOut("","[F0100301] - " + Time()  +  " - NOTA FISCAL GERADA","")
			RecLock("SDS",.F.)
			Replace	SDS->DS_XANDAM  With '6'
			SDS->(MsUnLock())
			GrvLog('6',"Nota fiscal foi gerada")
			Aviso("Atenção", "Nota fiscal classificada com sucesso.", {"Ok"} )
	   EndIf
	EndIf
			
	RestArea(aAreaSDS)
	RestArea(aArea)
Return



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ChkCondPg
// Param         : nReg
// Return        : lRet
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 12/05/15 | eduardo.hubsch    |Checa  a condicao de pagamento calculada     | 365934
//          | TOTVS             |pelos sistema e compara com o xml            | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ChkCondPg(nReg)
	Local aArea		:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local aAreaSA2	:= SA2->(GetArea())
	Local aAreaZA0	:= ZA0->(GetArea())
	Local lRet		:= .T.
	Local cCondPg	:= ""
	Local clQuery	:= ""
	Local cChave	:= ""
	Local aVenc		:= {}
	Local aVencTit	:= {}
	Local nValor	:= 0
	Local nX 		:= 0
	Local clArqSQL 	:= "TMP"  

	SDS->(DBGoto(nReg))
	SDT->(dbSetOrder(1))
	cChave	:= FWXFilial("SDT")  + SDS->(DS_CNPJ + DS_FORNEC + DS_LOJA + DS_DOC + DS_SERIE )
	//	DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE 
	SDT->(MSSeek(cChave))


	#IFDEF TOP            	
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
		// |  MONTA QUERY   |	
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
		clQuery += " SELECT C7_NUM, C7_ITEM, C7_COND"
		clQuery += " FROM " + RetSqlName("SC7") + " SC7 "
		clQuery += " WHERE C7_FILIAL = '" + xFilial("SC7") + "' AND D_E_L_E_T_ <> '*' "
		clQuery += " AND C7_FORNECE = '" + SDT->DT_FORNEC + "' AND C7_LOJA = '" + SDT->DT_LOJA + "'"
		clQuery += " AND C7_PRODUTO = '" + SDT->DT_COD + "'"
		clQuery += " AND C7_NUM = '" + SDT->DT_PEDIDO + "'"
		clQuery += " AND C7_ITEM = '" + SDT->DT_ITEMPC + "'"
		clQuery += " ORDER BY C7_DATPRF"
		clQuery := ChangeQuery(clQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,clQuery),"TMP", .T., .T.)
		DbSelectArea(clArqSQL)
		TMP->(dbGoTop())
		If !TMP->(Eof())
			cCondPg	:= TMP->C7_COND	
		EndIf
		clQuery := ""
			TMP->(dbCloseArea())
	#ENDIF	

	If Empty(cCondPg)
		SA2->(dbSetOrder(1))
		If SA2->(MSSeek(xFilial("SA2") + SDT->DT_FORNEC + SDT->DT_LOJA))
			cCondPg	:= SA2->A2_COND
		EndIf		
	EndIf

	IIF(SDS->DS_XTOTNFE > 0, nValor := SDS->DS_XTOTNFE, nValor := 1)
	aVenc := CONDICAO(nValor ,cCondPg, 0, SDS->DS_EMISSA)
		  
	If ZA0->(MSSeek(FWXFilial("ZA0") + SDS->DS_CHAVENF))
		While ( ZA0->(!Eof()) .And.  ZA0->ZA0_XCHAVE == SDS->DS_CHAVENF)
			aAdd(aVencTit,  ZA0->ZA0_XDTVEN)
			ZA0->(dbSkip())
		EndDo
	EndIf

	If Len(aVenc) == Len(aVencTit)
		For nX:= 1 to Len(aVenc)
			IIF(lRet, lRet := (aVenc[nX][1] == DataValida(aVencTit[nX] , .T.)), )
			IIF(lRet, lRet := (aVenc[nX][1] > Date()), )
		Next nX
	Else 
		lRet := .F.
	EndIf

	RestArea(aAreaZA0)
	RestArea(aAreaSA2)
	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aArea)
Return lRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : VldItens
// Param         : aItens
// Return        : lRet
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 12/05/15 | eduardo.hubsch    |Verifica se existe pedido de compras e       | 365934
//          | TOTVS             |se os mesmo são compativeis                  | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function VldItens(aItens)
	Local lRet := .F.
	Local nPosPed  := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_PEDIDO"})
	Local nPosItPC := aScan(aItens[1],{|x| AllTrim(x[1]) == "D1_ITEMPC"})
	Local cPedido	:= ""
	Local cItemPed	:= ""
	Local nX		:= 0

	Default aItens	:= {}


	If nPosPed > 0 .And. nPosItPC > 0
		For nX := 1 to Len (aItens)
			
			lRet := .F.
			cPedido		:= aItens[nX][nPosPed][2] 
			cItemPed	:= aItens[nX][nPosItPC][2]
			
			If Empty(cPedido).Or.Empty(cItemPed)
				Exit
			Else
				If SC7->(MsSeek(FwxFilial("SC7")+cPedido+cItemPed))
					If	(SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA) > 0 .And.;
						SC7->C7_ENCER != "E" .And. SC7->C7_RESIDUO != "S" .And.;
						((SuperGetMV("MV_RESTNFE") == "S" .And. SC7->C7_CONAPRO <> 'B') .Or.;
						(SuperGetMV("MV_RESTNFE") <> "S"))
						lRet := .T.
					Else
						Exit
					EndIf
				Else
					Exit
				EndIf
			EndIf
		Next nX
	EndIf

	If !LRet
		Aviso("Atenção", "Problemas com o(s) Pedido(s) de Compra(s), solicite apoio do Setor de Suprimentos!", {"Ok"} )
	EndIf

Return lRet

#INCLUDE "SPEDNFE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFAT83 ³AUTOR: ³ Felipe Geraldo (MRC)  ³DATA: ³ 03/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina que abre o monitor de notas fiscais eletronicas, nos³±±
±±³          ³ mesmos moldes da rotina padrao (monitor - faixa), porem    ³±±
±±³          ³ possui mais parametros e permite exportar o excel		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Faturamento - NFeSefaz - Projeto A010/12 - Chamado: 260798 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Amanda Silva   ³03/11/17³Mostrar nota em contingencia. Chamado:369340  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFAT83()

//Variaveis Locais
Local _aSize    := {}
Local _aObjects := {}
Local _aInfo    := {}
Local _aPosObj  := {}
Local _aFiliais := {}
Local _aAreaSM0 := SM0->(GetArea())
Local _oDlg
Local _oListBox
Local _oBtn1
Local _oBtn2
Local _oBtn3

//Variaveis Privadas
Private _oXml
Private _dDtEmis := StoD("")
Private _cNumNF  := ""
Private _cTipoNF := ""
Private _cPerg   := "Z_ALUFAT83"
Private _aNotas  := {}
Private _aListBox:= {}

//Grupo de Perguntas
ValidPerg()
If !Pergunte(_cPerg,.T.)
	Return
EndIf

//Obtem o codigo das entidades das filiais solicitadas
dbSelectArea("SM0")
dbSetOrder(1)
SM0->(dbGoTop())
dbSeek(cEmpAnt)
While SM0->(!Eof()) .AND. SM0->M0_CODIGO == cEmpAnt
	If SM0->M0_CODFIL >= MV_PAR08 .AND. SM0->M0_CODFIL <= MV_PAR09 .AND. SM0->M0_CODIGO + SM0->M0_CODFIL <> "0103"
		dbSelectArea("SX2")
		dbSetOrder(1)
		If dbSeek("PC5")
			dbSelectArea("PC5")
			dbSetOrder(1)
			If dbSeek( xFilial("PC5") + SM0->M0_CODFIL )
				aAdd(_aFiliais,{ SM0->M0_CODFIL , PC5_ID_EMP , Alltrim(SM0->M0_FILIAL) })
			Else
				Aviso( "SPED" , "Identificador TSS não localizado no cadastro (Tabela PC5). As notas fiscais da filial " + Alltrim(SM0->M0_FILIAL) + " serão desconsideradas!!!" , {"Ok"} )
			EndIf
		Else
			If SM0->M0_CODIGO + SM0->M0_CODFIL == "0101"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000003" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000001" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0104"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000005" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0301"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000002" , Alltrim(SM0->M0_FILIAL) })		
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0302"		
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000006" , Alltrim(SM0->M0_FILIAL) })
			EndIf
		EndIf
	EndIf
	dbSelectArea("SM0")
	SM0->(dbSkip())
End
RestArea(_aAreaSM0)

//Busca as NFs e monta o array _aListBox
For _nI:=1 To Len(_aFiliais)
	Processa({||FAT83QRY(_aFiliais[_nI,1],_aFiliais[_nI,3])},"Aguarde, buscando Notas Fiscais...")     //Busca as NFs
	Processa({||FAT83MNT(_aFiliais[_nI,2],_aFiliais[_nI,3])},"Aguarde, buscando dados no SPED TSS...") //Monta o array nota a nota
Next _nI

//Monta a janela
If !Empty(_aListBox) 
	_aSize := MsAdvSize()
	_aObjects := {}
	AAdd( _aObjects, { 100, 100, .t., .t. } )
	AAdd( _aObjects, { 100, 015, .t., .f. } )
	_aInfo := { _aSize[ 1 ], _aSize[ 2 ], _aSize[ 3 ], _aSize[ 4 ], 3, 3 }
	_aPosObj := MsObjSize( _aInfo, _aObjects )
	DEFINE MSDIALOG _oDlg TITLE "SPED - NFe" From _aSize[7],0 to _aSize[6],_aSize[5] OF oMainWnd PIXEL
	@ _aPosObj[1,1],_aPosObj[1,2] LISTBOX _oListBox Fields HEADER "","NF","Tipo","Data","Filial","Ambiente","Modalidade","Protocolo","Recomendação","Tempo decorrido","Tempo SEF","Mensagem" SIZE _aPosObj[1,4]-_aPosObj[1,2],_aPosObj[1,3]-_aPosObj[1,1] PIXEL
	_oListBox:SetArray( _aListBox )
	_oListBox:bLine := { || { _aListBox[_oListBox:nAT,1],_aListBox[_oListBox:nAT,2],_aListBox[_oListBox:nAT,3],_aListBox[_oListBox:nAT,4],_aListBox[_oListBox:nAT,5],_aListBox[_oListBox:nAT,6],_aListBox[_oListBox:nAT,7],_aListBox[_oListBox:nAT,8],_aListBox[_oListBox:nAT,9],_aListBox[_oListBox:nAT,10],_aListBox[_oListBox:nAT,11],_aListBox[_oListBox:nAT,13] }}
	@ _aPosObj[2,1],_aPosObj[2,4]-040 BUTTON _oBtn1 PROMPT "Ok"   		ACTION _oDlg:End() OF _oDlg PIXEL SIZE 035,011
	@ _aPosObj[2,1],_aPosObj[2,4]-080 BUTTON _oBtn2 PROMPT "Excel"		ACTION (FAT83EXC(_aListBox)) OF _oDlg PIXEL SIZE 035,011
	@ _aPosObj[2,1],_aPosObj[2,4]-120 BUTTON _oBtn3 PROMPT "Mensagens" ACTION (FAT83MSG(_aListBox[_oListBox:nAT][12])) OF _oDlg PIXEL SIZE 035,011
	ACTIVATE MSDIALOG _oDlg
Else
	Aviso( "SPED" , "Não há dados. Verifique os parametros !!!" , {"Ok"} )
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT83QRY ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 03/01/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra as notas fiscais de entrada e saida					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³  Data  ³Motivo da Alteracao			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT83QRY(_cFil,_cNomeFil)

//Variaveis Locais
Local _nTpNF   := MV_PAR07
Local _cQuery  := ""
Local _nQtdReg := 0

//Zerando a variavel privada
_aNotas := {}

//Saidas ou Ambas
If _nTpNF = 1 .OR. _nTpNF = 3

	//Verifica se o Alias esta em uso
	If Select("TRBSF2") > 0
		TRBSF2->(dbCloseArea())
	EndIf

	//Executa a seleção dos registros de NFs de saida
	_cQuery	:= " SELECT SF2.*  "
	_cQuery	+= " FROM " + RetSqlName("SF2") + " SF2 "
	_cQuery	+= " WHERE F2_FILIAL = '" + _cFil + "' "
	_cQuery	+= " AND F2_DOC >= '" + MV_PAR03 + "' "
	_cQuery	+= " AND F2_DOC <= '" + MV_PAR04 + "' "
	_cQuery	+= " AND F2_SERIE >= '" + MV_PAR01 + "' "
	_cQuery	+= " AND F2_SERIE <= '" + MV_PAR02 + "' "
	_cQuery	+= " AND F2_EMISSAO >= '" + dToS(MV_PAR05) + "' "
	_cQuery	+= " AND F2_EMISSAO <= '" + dToS(MV_PAR06) + "' "
	_cQuery	+= " ORDER BY F2_SERIE , F2_DOC "
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRBSF2", .T., .T.)
	
	//Abre o alias, monta regua e posiciona no primeiro registro
	dbSelectArea("TRBSF2")
	TRBSF2->(dbGoTop())
	dbEval( {|| _nQtdReg++ }) 
	TRBSF2->(dbGoTop())
	If _nTpNF = 1 //Apenas Saidas
		ProcRegua(_nQtdReg)
	Else //Ambas
		ProcRegua(_nQtdReg*1.5)
	EndIf
	
	//Percorre o alias ate o final e salva a ultima NF
	While TRBSF2->(!Eof())
		IncProc("Verificando Saídas da filial: " + _cNomeFil + "...")
		aAdd(_aNotas,{ TRBSF2->F2_SERIE + TRBSF2->F2_DOC , TRBSF2->F2_CLIENTE + TRBSF2->F2_LOJA , "S" , TRBSF2->F2_EMISSAO })
		TRBSF2->(dbSkip())
	End

	//Fecha o alias
	TRBSF2->(dbCloseArea())
	
EndIf

//Entradas ou Ambas
If _nTpNF = 2 .OR. _nTpNF = 3

	//Verifica se o Alias esta em uso
	If Select("TRBSF1") > 0
		TRBSF1->(dbCloseArea())
	EndIf

	//Executa a seleção dos registros de NFs de entrada
	_cQuery	:= " SELECT SF1.*  "
	_cQuery	+= " FROM " + RetSqlName("SF1") + " SF1 "
	_cQuery	+= " WHERE F1_FILIAL = '" + _cFil + "' "
	_cQuery	+= " AND F1_DOC >= '" + MV_PAR03 + "' "
	_cQuery	+= " AND F1_DOC <= '" + MV_PAR04 + "' "
	_cQuery	+= " AND F1_SERIE >= '" + MV_PAR01 + "' "
	_cQuery	+= " AND F1_SERIE <= '" + MV_PAR02 + "' "
	_cQuery	+= " AND F1_EMISSAO >= '" + dToS(MV_PAR05) + "' "
	_cQuery	+= " AND F1_EMISSAO <= '" + dToS(MV_PAR06) + "' "
	_cQuery	+= " AND F1_FORMUL = 'S' "
	_cQuery	+= " AND F1_ESPECIE = 'SPED' "
	_cQuery	+= " ORDER BY F1_SERIE , F1_DOC "
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRBSF1", .T., .T.)
	
	//Abre o alias, monta regua e posiciona no primeiro registro
	dbSelectArea("TRBSF1")
	TRBSF1->(dbGoTop())
	If _nTpNF = 2 //Apenas Entradas
		dbEval( {|| _nQtdReg++ }) 
		TRBSF1->(dbGoTop())
		ProcRegua(_nQtdReg)
	EndIf

	//Percorre o alias ate o final e salva a ultima NF
	While TRBSF1->(!Eof())
		IncProc("Verificando Entradas da filial: " + _cNomeFil + "...")		
		aAdd(_aNotas,{ TRBSF1->F1_SERIE + TRBSF1->F1_DOC , TRBSF1->F1_FORNECE + TRBSF1->F1_LOJA , "E" , TRBSF1->F1_EMISSAO })
		TRBSF1->(dbSkip())
	End

	//Fecha o alias
	TRBSF1->(dbCloseArea())

EndIf

//Ordena o array _aNotas por serie/numero
aSort(_aNotas,,,{|x,y| x[1] < y[1]}) 

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT83MNT ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 03/01/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o tamanho da regua de processamento e chama rotina que ³±±
±±³			 ³ monta o array de dados _aListBox								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³  Data  ³Motivo da Alteracao			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT83MNT(_cIdEnt,_cNomeFil)

//Tamanho da Regua
ProcRegua(Len(_aNotas))

//Busca os dados nota a nota na base do SPED
For _nJ:=1 To Len(_aNotas)
	_cNumNF  := _aNotas[_nJ,1]
	_cTipoNF := _aNotas[_nJ,3]
	_dDtEmis := StoD(_aNotas[_nJ,4])
	FAT83DAD(_cIdEnt,_cNomeFil) //Chamada da rotina que monta o array de dados
Next _nJ

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT83DAD ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 04/01/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o array que com as informacoes que serao apresentadas	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³  Data  ³Motivo da Alteracao			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT83DAD(_cIdEnt,_cNomeFil)

//Variaveis locais
Local _aMsg    := {}
Local _lOk     := .T.
Local _nTpNF   := MV_PAR07
Local _cURL    := Alltrim(PadR(GetNewPar("MV_SPEDURL","http://"),250))
Local _cTipo   := ""
Local _oOk     := LoadBitMap(GetResources(), "ENABLE")
Local _oNo     := LoadBitMap(GetResources(), "DISABLE")
Local _oWS
Local _oRetorno

//WebServices
_oWS:= WSNFeSBRA():New()
_oWS:cUSERTOKEN    := "TOTVS"
_oWS:cID_ENT       := _cIdEnt 
_oWS:_URL          := AllTrim(_cURL)+"/NFeSBRA.apw"
_oWS:cIdInicial    := _cNumNF
_oWS:cIdFinal      := _cNumNF
_lOk := _oWS:MONITORFAIXA()
_oRetorno := _oWS:oWsMonitorFaixaResult

//Incrementa da regua
IncProc("Buscando informações da NF: " + _cNumNF + " da filial: " +_cNomeFil)

//Tipo da NF 
If _cTipoNF == "E"
	_cTipo := "Entrada"
Else
	_cTipo := "Saída"
EndIf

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
					// Alterado por Amanda Silva em 03/11/2017 | Chamado:369340
					Else
		 				aadd(_aMsg,{"","","",;
		 							"",;
		 							"",PadR("",50),;
		 							"",PadR("",50),;
		 							"",PadR("",50)})					
					EndIf
				Next nY
	 		EndIf		
	
			//Adiciona os dados no array a ListBox
			If MV_PAR10 = 1
		   		aadd(_aListBox,{ IIf(Empty(_oXml:cPROTOCOLO),_oNo,_oOk),;
				_cNumNF,;
				_cTipo,;
				DtoC(_dDtEmis),;
				_cNomeFil,;
				IIf(_oXml:nAMBIENTE==1,"Produção","Homologação"),;
				IIf(_oXml:nMODALIDADE==1 .Or. _oXml:nMODALIDADE==4 .Or. _oXml:nModalidade==6,"Normal","Contingência"),;
				_oXml:cPROTOCOLO,;
				Alltrim(PadR(_oXml:cRECOMENDACAO,250)),;
				_oXml:cTEMPODEESPERA,;
				_oXml:nTEMPOMEDIOSEF,;
				_aMsg,;
				Iif(Len(_aMsg)>0,Alltrim(_aMsg[1,10]),"") })
			Else
				For _nZ:=1 To Len(_aMsg)
			   		aadd(_aListBox,{ IIf(Empty(_oXml:cPROTOCOLO),_oNo,_oOk),;
					_cNumNF,;
					_cTipo,;
					DtoC(_dDtEmis),;
					_cNomeFil,;
					IIf(_oXml:nAMBIENTE==1,"Produção","Homologação"),;
					IIf(_oXml:nMODALIDADE==1 .Or. _oXml:nMODALIDADE==4 .Or. _oXml:nModalidade==6,"Normal","Contingência"),;
					_oXml:cPROTOCOLO,;
					Alltrim(PadR(_oXml:cRECOMENDACAO,250)),;
					_oXml:cTEMPODEESPERA,;
					_oXml:nTEMPOMEDIOSEF,;
					_aMsg,;
					Alltrim(_aMsg[_nZ,10]) })
				Next _nZ
			EndIf
		
		Next _nX
	Else
       	//Adiciona os dados no array _aListBox - NF nao transmitida
		aadd(_aListBox,{_oNo,;
		_cNumNF,;
		_cTipo,;
		DtoC(_dDtEmis),;
		_cNomeFil,;
		"",;
		"",;
		"",;
		"Não transmitida",;
		"",;
		"",;
		_aMsg,;
		"NF não encontrada no SPED TSS"})
    EndIf

Else
	Aviso( "SPED" ,"Falha ao acessar a base do SPED TSS. Favor entrar em contato com a área de TI !!!" , {"Ok"} )
EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT83EXC ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 03/01/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exporta dados para o MSExcel									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³  Data  ³Motivo da Alteracao			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT83EXC(_aDados)

//Variaveis Locais
Local _aCabec := {}
Local _aItens := {}

//Validacao da instalacao do Excel
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
//Cabecalho
_aCabec := { "Status" , "NF" , "Tipo" , "Data" , "Filial" , "Ambiente" , "Modalidade" , "Protocolo" , "Recomendação" , "Tempo decorrido" , "Tempo SEF" , "Mensagem" }

//Itens
For _ni:=1 To Len(_aDados)
	Aadd(_aItens,{ Iif(!Empty(_aDados[_ni,8]),"OK","NÃO"),_aDados[_ni,2],_aDados[_ni,3],_aDados[_ni,4],_aDados[_ni,5],_aDados[_ni,6],_aDados[_ni,7],_aDados[_ni,8],_aDados[_ni,9],_aDados[_ni,10],_aDados[_ni,11],_aDados[_ni,13]  })
Next	
	
//Abre o Excel
DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT83MSG ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 07/01/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Detalhamentos das mensagens retornadas pelo SPED TSS			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³  Data  ³Motivo da Alteracao			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT83MSG(_aMsg)

Local _aSize   := MsAdvSize()
Local _aObjects:= {}
Local _aInfo   := {}
Local _aPosObj := {}
Local _oDlg1
Local _oListBox
Local _oBtn1

If !Empty(_aMsg)
	AAdd( _aObjects, { 100, 100, .t., .t. } )
	AAdd( _aObjects, { 100, 015, .t., .f. } )
	_aInfo := { _aSize[ 1 ], _aSize[ 2 ], _aSize[ 3 ], _aSize[ 4 ], 3, 3 }
	_aPosObj := MsObjSize( _aInfo, _aObjects )
	
	DEFINE MSDIALOG _oDlg1 TITLE "SPED - NFe" From _aSize[7],0 to _aSize[6],_aSize[5] OF oMainWnd PIXEL
	@ _aPosObj[1,1],_aPosObj[1,2] LISTBOX _oListBox Fields HEADER "Lote","Dt.Lote","Hr.Lote","Recibo SEF","Cod.Env.Lote","Ms.Env.Lote","Cod.Ret.Lote","Msg.Ret.Lote","Cod.Ret.NFe","Msg.Ret.NFe" SIZE _aPosObj[1,4]-_aPosObj[1,2],_aPosObj[1,3]-_aPosObj[1,1] PIXEL
	_oListBox:SetArray( _aMsg )
	_oListBox:bLine := { || { _aMsg[ _oListBox:nAT,1 ],_aMsg[ _oListBox:nAT,2 ],_aMsg[ _oListBox:nAT,3 ],_aMsg[ _oListBox:nAT,4 ],_aMsg[ _oListBox:nAT,5 ],_aMsg[ _oListBox:nAT,6 ],_aMsg[ _oListBox:nAT,7 ],_aMsg[ _oListBox:nAT,8 ],_aMsg[ _oListBox:nAT,9 ],_aMsg[ _oListBox:nAT,10 ]} }
	@ _aPosObj[2,1],_aPosObj[2,4]-030 BUTTON _oBtn1 PROMPT "Ok" ACTION _oDlg1:End() OF _oDlg1 PIXEL SIZE 028,011
	ACTIVATE MSDIALOG _oDlg1
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³                    º Data ³  02/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico.                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg()

Local _aAlias := GetArea()
Local _aRegs := {}

dbSelectArea("SX1")
dbSetOrder(1)
//          Grupo/Ordem/Pergunta              /Variavel/      Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01     /Def01      /Cnt01/ Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/X1_F3
AAdd(_aRegs,{_cPerg,"01","Serie NF De"  ,"","","mv_ch1","C",03,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Serie NF Ate" ,"","","mv_ch2","C",03,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Numero NF De" ,"","","mv_ch3","C",09,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(_aRegs,{_cPerg,"04","Numero NF Ate","","","mv_ch4","C",09,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(_aRegs,{_cPerg,"05","Data NF De"   ,"","","mv_ch5","D",08,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(_aRegs,{_cPerg,"06","Data NF Ate"  ,"","","mv_ch6","D",08,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"07","Tipo NF"      ,"","","mv_ch7","N",01,0,0,"C","","MV_PAR07","Saidas","","","","","Entradas","","","","","Ambas","","","","","","","","","","","","","","","","","","",""})
AAdd(_aRegs,{_cPerg,"08","Filial De"    ,"","","mv_ch8","C",02,0,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(_aRegs,{_cPerg,"09","Filial Ate"   ,"","","mv_ch9","C",02,0,0,"G","","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"10","Detalha?"     ,"","","mv_cha","N",01,0,0,"C","","MV_PAR10","Nao","","","","","Sim","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(_aRegs)
	If !DbSeek(_cPerg+_aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs[i])
				FieldPut(j,_aRegs[i,j])
			EndIf
		Next
		MsUnLock()
	EndIf
Next

RestArea(_aAlias)

Return()
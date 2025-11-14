#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ COM_FORN ³AUTOR: ³ Luis Alberto          ³DATA: ³ 25/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³Programa que aglutina e compartilha o cadastro de fornecedores³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PROGRAMADOR³  DATA  ³ ALTERACAO OCORRIDA 				                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³   			                                     	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM_FORN()

//Variaveis Privadas
Private _aCmpMan := {}
Private _aCmpArj := {}
Private _aCmpPtg := {}
Private _aCmpEst := {}
Private _aCmpIsa := {}
Private _aCmpTer := {}
Private _aHeaderCE := {} //aheader Cema
Private _aHeaderAR := {} //aheader Aruma
Private _lComita   := .T.
Private _cEnter    := Chr(13)

//Soh pode ser executado na empresa Cema Cabreuva
If SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"

	//Confirma execucao da rotina
	If MsgYesNo("Esse programa irá migrar o cadastro de fornecedores das filiais Manaus/Aracaju/Ponta Grossa/Sergipe/Sta Isabel/Tereseina para o cadastro " + ; 
		"de Cabreuva, irá atualizar o histórico de movimentações além de compartilhar o cadastro de Cabreuva. Deseja realmente continuar?")
		
		// *** ETAPA 1 - Carrega array com os campos a serem alterados
		GET_FIELDS()

        // *** ETAPA 2 - Carrega array com os campos do aheader da tabela SX3 referente ao cadastro de fornecedores SA2
        GET_AHEAD()


		// *** ETAPA 3 - UNIFICA O CADASTRO DE FORNECEDORES DE TODAS AS FILIAIS EM CABREUVA
		If MsgYesNo("UNIFICA O CADASTRO DE FORNECEDORES? ATENÇÃO: SE O CADASTRO JÁ FOI UNIFICADO NUMA EXECUÇÃO ANTERIOR E AGORA " + ; 
					"DESEJA APENAS ATUALIZAR AS MOVIMENTAÇÕES, CLIQUE EM NÃO. CASO QUEIRA UNIFICAR O CADASTRO CLIQUE EM SIM." )

			BeginTran() //Abre a transacao
			Processa({||ATU_FORN('01','01')}, "Aguarde, aglutinando cadastros empr: 01/01" ) //Manaus
			If _lComita
				If (TcSqlExec( "COMMIT" ) < 0)
					DisarmTransaction() //Aborta a transacao
					MsUnlockAll() //Libera todos os registros lockados
					Return MsgStop("TCSQLError() " + TCSQLError())
				Else 
					EndTran() //Finaliza a transacao e grava os registros
					MsUnlockAll() //Libera todos os registros lockados  
				EndIf				
			Else
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
				Return MsgStop("Falha na unificacao do cadastro de fornecedores de Manaus")
			Endif
	
			BeginTran() //Abre a transacao
			Processa({||ATU_FORN('01','03')}, "Aguarde, aglutinando cadastros empr: 01/03" ) //Cema Aracaju
			If _lComita
				If (TcSqlExec( "COMMIT" ) < 0)
					DisarmTransaction() //Aborta a transacao
					MsUnlockAll() //Libera todos os registros lockados
					Return MsgStop("TCSQLError() " + TCSQLError())
				Else 
					EndTran() //Finaliza a transacao e grava os registros
					MsUnlockAll() //Libera todos os registros lockados  
				EndIf				
			Else
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
				Return MsgStop("Falha na unificacao do cadastro de fornecedores de Aracaju")
			Endif
	
			BeginTran() //Abre a transacao
			Processa({||ATU_FORN('01','04')}, "Aguarde, aglutinando cadastros empr: 01/04" ) //Ponta Grossa
			If _lComita
				If (TcSqlExec( "COMMIT" ) < 0)
					DisarmTransaction() //Aborta a transacao
					MsUnlockAll() //Libera todos os registros lockados
					Return MsgStop("TCSQLError() " + TCSQLError())
				Else 
					EndTran() //Finaliza a transacao e grava os registros
					MsUnlockAll() //Libera todos os registros lockados  
				EndIf				
			Else
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
				Return MsgStop("Falha na unificacao do cadastro de fornecedores de Pta Grossa")
			Endif
	
			BeginTran() //Abre a transacao
			Processa({||ATU_FORN('03','  ')}, "Aguarde, aglutinando cadastros empr: 03" ) //Aruma
			If _lComita
				If (TcSqlExec( "COMMIT" ) < 0)
					DisarmTransaction() //Aborta a transacao
					MsUnlockAll() //Libera todos os registros lockados
					Return MsgStop("TCSQLError() " + TCSQLError())
				Else 
					EndTran() //Finaliza a transacao e grava os registros
					MsUnlockAll() //Libera todos os registros lockados  
				EndIf				
			Else
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
				Return MsgStop("Falha na unificacao do cadastro de fornecedores de ARUMA")
			Endif
        
		EndIf


		// *** ETAPA 4 - ATUALIZA A BASE DE DADOS DE CADA FILIAL


		If Len(_aCmpMan) > 0
			Processa({||ATU_BASE('01','01',_aCmpMan)}, "Aguarde, alterando movimento empr.: 01/01") //Cema Manaus
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Manaus")
			Endif
		EndIf
		
		If Len(_aCmpArj) > 0
			Processa({||ATU_BASE('01','03',_aCmpArj)}, "Aguarde, alterando movimento empr.: 01/03") //Cema Aracaju
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Aracaju")
			Endif
		EndIf

		If Len(_aCmpPtg) > 0
			Processa({||ATU_BASE('01','04',_aCmpPtg)}, "Aguarde, alterando movimento empr.: 01/04") //Cema Pta Grossa
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Pta Grossa")
			Endif
		EndIf

		If Len(_aCmpEst) > 0
			Processa({||ATU_BASE('03','01',_aCmpEst)}, "Aguarde, alterando movimento empr.: 03/01") //Aruma Estancia
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Estancia")			
			Endif
		EndIf        
        
		If Len(_aCmpIsa) > 0
			Processa({||ATU_BASE('03','02',_aCmpIsa)}, "Aguarde, alterando movimento empr.: 03/02") //Aruma Sta Isabel
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Sta Isabel")			
			Endif
		EndIf

		If Len(_aCmpTer) > 0
			Processa({||ATU_BASE('03','03',_aCmpTer)}, "Aguarde, alterando movimento empr.: 03/03") //Aruma Teresina
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Teresina")			
			Endif
		EndIf
		
		
		// *** ETAPA 5 - COMPARTILHA O CADASTRO DE FORNECEDORES DE CABREUVA PARA TODAS AS FILIAIS

		Processa({||COMP_CAD()}, "Aguarde, compartilhando o cadastro..." )
		If _lComita
			If (TcSqlExec( "COMMIT" ) < 0)
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
				Return MsgStop("TCSQLError() " + TCSQLError())
			Else 
				EndTran() //Finaliza a transacao e grava os registros
				MsUnlockAll() //Libera todos os registros lockados  
			EndIf	
		Else
			DisarmTransaction() //Aborta a transacao
			MsUnlockAll() //Libera todos os registros lockados
		EndIf

	EndIf

Else
	Alert("Para executar essa rotina deve estar conectado a empresa CEMA CABREUVA")
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GET_FIELDS³ Autor ³ Luis Alberto          ³ Data ³ 25/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array com as tabelas e campos a serem atualizados    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GET_FIELDS()

dbSelectArea("ZZZ")
dbSetOrder(1)
dbSeek( xFilial("ZZZ") + "F" )
While ZZZ->(!Eof() .AND. ZZZ->ZZZ_TIPO == "F" )

	If Empty(ZZZ->ZZZ_MAN)
		aAdd( _aCmpMan , { ZZZ->ZZZ_TABELA , ZZZ->ZZZ_ALIAS , ZZZ->ZZZ_COL3 , ZZZ->ZZZ_COL4 , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf
	
	If Empty(ZZZ->ZZZ_ARJ)
		aAdd( _aCmpArj , { ZZZ->ZZZ_TABELA , ZZZ->ZZZ_ALIAS , ZZZ->ZZZ_COL3 , ZZZ->ZZZ_COL4 , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf
	
	If Empty(ZZZ->ZZZ_PTG)
		aAdd( _aCmpPtg , { ZZZ->ZZZ_TABELA , ZZZ->ZZZ_ALIAS , ZZZ->ZZZ_COL3 , ZZZ->ZZZ_COL4 , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf

	If Empty(ZZZ->ZZZ_EST)
		aAdd( _aCmpEst , { ZZZ->ZZZ_TABELA , ZZZ->ZZZ_ALIAS , ZZZ->ZZZ_COL3 , ZZZ->ZZZ_COL4 , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf

	If Empty(ZZZ->ZZZ_ISABEL)
		aAdd( _aCmpIsa , { ZZZ->ZZZ_TABELA , ZZZ->ZZZ_ALIAS , ZZZ->ZZZ_COL3 , ZZZ->ZZZ_COL4 , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf	

	If Empty(ZZZ->ZZZ_TER)
		aAdd( _aCmpTer , { ZZZ->ZZZ_TABELA , ZZZ->ZZZ_ALIAS , ZZZ->ZZZ_COL3 , ZZZ->ZZZ_COL4 , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf	

	ZZZ->(dbSkip())
	
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ATU_FORN ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aglutina o cadastro de Santa Isabel no cadastro de Sergipe ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ATU_FORN(_cEmpr,_cFil)

//Variaveis locais
Local _nQtdReg := 0
Local _cCodFor := ""
Local _cLojFor := ""
Local _cCgcFor := ""
Local _cProxCod:= ""
Local _cQuery :=  ""

//Se a empresa for Aruma cria um novo alias para abrir a tabela
Local _cModo    := "" //"C"
Local _cAlsSA2  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SA2")
Local _aAreaSA2 := Iif(Alltrim(_cEmpr)==Alltrim(SM0->M0_CODIGO),(_cAlsSA2)->(GetArea()),{})
_cCodGov:="ESTADO/FGTS/INPS/INSS/MUNIC/UNIAO/GOV-PA"

//Valida se o alias esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQuery := " SELECT A2_COD COD , A2_LOJA LOJA , A2_CGC CGC , A2_EST EST , A2_MSBLQL ,R_E_C_N_O_ REC "
_cQuery += " FROM SA2"+_cEmpr+"0"+" SA2 "    //" FROM SA2030 SA2 "
_cQuery += " WHERE A2_FILIAL = '"+_cFil+"' " //" WHERE A2_FILIAL = '02' "
_cQuery += " AND SA2.D_E_L_E_T_ = ' ' "
If _cEmpr + _cFil == "0101"
	_cQuery += " AND A2_COD NOT IN ('001777','001778') " //DESCONSIDERA FORNECEDOR QUE TEM CNPJ DUPLICADO E QUE NAO TEM MOVIMENTACAO
EndIf
_cQuery += " ORDER BY SA2.A2_CGC,SA2.A2_COD "
MemoWrite("\SYSTEM\QUERY\COM_FORN_DADOS_"+ _cEmpr+"_"+_cFil+".SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"DADOS",.T.,.T.)

//Abre o resultado da query
dbSelectArea("DADOS")
DADOS->(dbGotop())
dbEval( {|| _nQtdReg++ }) 
DADOS->(dbGoTop())

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//Abre as tabelas de outra empresa (ARUMA)
If Alltrim(_cEmpr) <> Alltrim(SM0->M0_CODIGO)

	If !EmpOpenFile(_cAlsSA2,"SA2",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de fornecedores da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAreaSA2 := (_cAlsSA2)->(GetArea())
	EndIf
Endif

//Percorre o retorno da query
While DADOS->(!Eof())

	//Atualiza variaveis
	_cCodFor := DADOS->COD
	_cLojFor := DADOS->LOJA
	_cCgcFor := DADOS->CGC
	
	//Regua Processamento
	IncProc( "Aglutinando Fornecedor: " + _cCgcFor)
	
	//Se for fornecedor fora do Brasil
	If DADOS->EST == "EX" //.AND. _cCodFor >= "001518"
		
		//Posiciona no fornecedor
		dbSelectArea(_cAlsSA2)
		dbSetOrder(1)
		If dbSeek( _cFil + _cCodFor + _cLojFor )

			//Proximo codigo
			_cProxCod := GetSx8Num("SA2","A2_COD")

			If Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO) 

            	//Se for Aruma cria um novo registro na CEMA
				dbSelectArea("SA2")
				Reclock("SA2",.T.)
				For _nCont := 1 To Len(_aHeaderCE)
					_nPos := FieldPos(_aHeaderCE[_nCont][2])
					_TrbCampo := _aHeaderCE[_nCont][2]
                    If  _aHeaderCE[_nCont][2] ="A2_COD"
						SA2->&_TrbCampo := _cProxCod
					Else
						SA2->&_TrbCampo := (_cAlsSA2)->&_TrbCampo
					Endif
				Next _nCont
				SA2->(msUnlock())

				Reclock("SA2",.F.)
				SA2->A2_A_C0300 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
				SA2->A2_FILIAL  := "02"
				SA2->A2_LOJA    := "01"
				SA2->(msUnlock())

			Else 

				//Se for a empresa CEMA altera o registro para a filial Cabreuva com o novo codigo de fornecedor
				//Atualiza o cadastro
				Reclock("SA2",.F.)
    	        If _cEmpr+_cFil ='0101'
					SA2->A2_A_C0101 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
                Elseif _cEmpr+_cFil ='0103'
					SA2->A2_A_C0103 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
                Elseif _cEmpr+_cFil ='0104'
					SA2->A2_A_C0104 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
				Endif
				SA2->A2_FILIAL  := "02"
				SA2->A2_COD     := _cProxCod
				SA2->A2_LOJA    := "01"
				SA2->(msUnlock())
				
			Endif
			
			//Confirma o codigo do SX8
			ConfirmSx8()

		EndIf
		
	Else //Se eh nacional

		//Verifica se o fornecedor esta cadastrado em Cabreuva
		If !Empty(_cCgcFor) .AND. substr(_cCgcFor,1,10) <> "0000000000" 

			dbSelectArea("SA2")
			dbSetOrder(3)
			If dbSeek( "02" + _cCgcFor )
				
				//Ja existe em Cabreuva - Atualiza campos que guardam o codigo do fornecedor da filial compartilhada
				Reclock("SA2",.F.)
	            If _cEmpr+_cFil ='0101'
					SA2->A2_A_C0101 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
        	    Elseif _cEmpr+_cFil ='0103'
					SA2->A2_A_C0103 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
	            Elseif _cEmpr+_cFil ='0104'
					SA2->A2_A_C0104 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
        	    Elseif _cEmpr+_cFil ='03  '
					SA2->A2_A_C0300 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
				Endif
				If SA2->A2_MSBLQL == "1" .AND. DADOS->A2_MSBLQL <> "1"
					SA2->A2_MSBLQL := "2"
				EndIf				
				SA2->(msUnlock())

			Else

				//Posiciona no fornecedor da filial que esta sendo importado os dados
				dbSelectArea(_cAlsSA2)
				dbSetOrder(1)
				If dbSeek( _cFil + _cCodFor +	_cLojFor ) 

					//Proximo codigo
					_cProxCod := GetSx8Num("SA2","A2_COD")//GETSX8NUM("SA2")
		    
					//NAO existe em Cabreuva - Migra a filial, altera o codigo e guarda o codigo do fornecedor compartilhado
					SA2->(dbGoTo(DADOS->REC))

    	    	    If Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO) 

        	    		//Se for Aruma cria um novo registro na CEMA
						dbSelectArea("SA2")
						Reclock("SA2",.T.)
						For _nCont := 1 To Len(_aHeaderCE)
							_nPos := FieldPos(_aHeaderCE[_nCont][2])
							_nPosOri := FieldPos(_aHeaderAR[_nCont][2])
							_TrbCampo := _aHeaderCE[_nCont][2]
		                    If  _aHeaderCE[_nCont][2] ="A2_COD"
								SA2->&_TrbCampo := _cProxCod
							Else
								SA2->&_TrbCampo := (_cAlsSA2)->&_TrbCampo
							Endif
						Next _nCont
						SA2->(msUnlock())

						Reclock("SA2",.F.)
						SA2->A2_A_C0300 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
						SA2->A2_FILIAL  := "02"
						SA2->A2_LOJA    := "01"
						SA2->(msUnlock())
						
					Else
					 
						//Se for a empresa CEMA altera o registro para a filial Cabreuva com o novo codigo de fornecedor
						//Atualiza o cadastro
						Reclock("SA2",.F.)
			            If _cEmpr+_cFil ='0101'
							SA2->A2_A_C0101 := _cCodFor+_cLojFor //Codigo fornecedor e loja anterior
	            	    Elseif _cEmpr+_cFil ='0103'
							SA2->A2_A_C0103 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
			            Elseif _cEmpr+_cFil ='0104'
							SA2->A2_A_C0104 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
						Endif
						SA2->A2_FILIAL  := "02"
						SA2->A2_COD     := _cProxCod
						SA2->A2_LOJA    := "01"
						SA2->(msUnlock())
					
					Endif

					//Confirma o codigo do SX8
					ConfirmSx8()

				Endif
				
			EndIf

		//Fornecedores Governo
		Elseif ALLTRIM(_cCodFor) $  _cCodGov
		
			dbSelectArea("SA2")
			dbSetOrder(1)
			If dbSeek( "02" + _cCodFor +_cLojFor )
			
				//Ja existe em Cabreuva - Atualiza campos que guardam o codigo do fornecedor em Santa Isabel
				Reclock("SA2",.F.)
		        If _cEmpr+_cFil ='0101'
					SA2->A2_A_C0101 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
	    		Elseif _cEmpr+_cFil ='0103'
					SA2->A2_A_C0103 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
		        Elseif _cEmpr+_cFil ='0104'
					SA2->A2_A_C0104 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
		        Elseif _cEmpr+_cFil ='03  '
					SA2->A2_A_C0300 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
				Endif
				SA2->(msUnlock())
			
            Else
				
				//Posiciona no fornecedor da filial que esta sendo importado os dados
				dbSelectArea(_cAlsSA2)
				dbSetOrder(1)
				If dbSeek( _cFil + _cCodFor +	_cLojFor ) 
		    
					//NAO existe em Cabreuva - Migra a filial, altera o codigo e guarda o codigo do fornecedor compartilhado
					SA2->(dbGoTo(DADOS->REC))

    	    	    If Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO) 
        	    		//Se for Aruma cria um novo registro na CEMA
						dbSelectArea("SA2")
						Reclock("SA2",.T.)
						For _nCont := 1 To Len(_aHeaderCE)
							_nPos := FieldPos(_aHeaderCE[_nCont][2])
							_nPosOri := FieldPos(_aHeaderAR[_nCont][2])
							_TrbCampo := _aHeaderCE[_nCont][2]
							SA2->&_TrbCampo := (_cAlsSA2)->&_TrbCampo
						Next _nCont
						SA2->(msUnlock())

						Reclock("SA2",.F.)
						SA2->A2_A_C0300 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
						SA2->A2_FILIAL  := "02"
						SA2->(msUnlock())

					Else 

						//Se for a empresa CEMA altera o registro para a filial Cabreuva com o novo codigo de fornecedor
						//Atualiza o cadastro
						Reclock("SA2",.F.)
			            If _cEmpr+_cFil ='0101'
							SA2->A2_A_C0101 := _cCodFor+_cLojFor //Codigo fornecedor e loja anterior
	            	    Elseif _cEmpr+_cFil ='0103'
							SA2->A2_A_C0103 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
			            Elseif _cEmpr+_cFil ='0104'
							SA2->A2_A_C0104 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
						Endif
						SA2->A2_FILIAL  := "02"
						SA2->(msUnlock())

					Endif

					//Confirma o codigo do SX8
					ConfirmSx8()
				
				Endif
			
			EndIf
		
		//Demais fornecedores com CGC "00000000000000" ou CGC em branco, criar novo registro em Cabreuva
		Else  // _cCgcFor == "00000000000000" .and. !ALLTRIM(_cCodFor) $ _cCodGov
		
			//Posiciona no fornecedor da filial que esta sendo importado os dados
			dbSelectArea(_cAlsSA2)
			dbSetOrder(1)
			If dbSeek( _cFil + _cCodFor +	_cLojFor ) 

				//Proximo codigo
				_cProxCod := GetSx8Num("SA2","A2_COD")//GETSX8NUM("SA2")
		    
				//NAO existe em Cabreuva - Migra a filial, altera o codigo e guarda o codigo do fornecedor compartilhado
				SA2->(dbGoTo(DADOS->REC))

   	    	    If Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO) 
        
       	    		//Se for Aruma cria um novo registro na CEMA
					dbSelectArea("SA2")
					Reclock("SA2",.T.)
					For _nCont := 1 To Len(_aHeaderCE)
						_nPos := FieldPos(_aHeaderCE[_nCont][2])
						_nPosOri := FieldPos(_aHeaderAR[_nCont][2])
						_TrbCampo := _aHeaderCE[_nCont][2]
	                    If  _aHeaderCE[_nCont][2] ="A2_COD"
							SA2->&_TrbCampo := _cProxCod
						Else
							SA2->&_TrbCampo := (_cAlsSA2)->&_TrbCampo
						Endif
					Next _nCont
					SA2->(msUnlock())

					Reclock("SA2",.F.)
					SA2->A2_A_C0300 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
					SA2->A2_FILIAL  := "02"
					SA2->A2_LOJA    := "01"
					SA2->(msUnlock())
	
				Else 
		
					//Se for a empresa CEMA altera o registro para a filial Cabreuva com o novo codigo de fornecedor
					//Atualiza o cadastro
					Reclock("SA2",.F.)
		            If _cEmpr+_cFil ='0101'
						SA2->A2_A_C0101 := _cCodFor+_cLojFor //Codigo fornecedor e loja anterior
            	    Elseif _cEmpr+_cFil ='0103'
						SA2->A2_A_C0103 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
		            Elseif _cEmpr+_cFil ='0104'
						SA2->A2_A_C0104 := _cCodFor+_cLojFor  //Codigo fornecedor e loja anterior
					Endif
					SA2->A2_FILIAL  := "02"
					SA2->A2_COD     := _cProxCod
					SA2->A2_LOJA    := "01"
					SA2->(msUnlock())
		
				Endif

				//Confirma o codigo do SX8
				ConfirmSx8()

			Endif
		EndIf
	EndIf	
	
	//Proximo fornecedor
	dbSelectArea("DADOS")
	DADOS->(dbSkip())
	
End

//Valida se o alias esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ATU_BASE ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza as movimentacoes na base de dados de Santa Isabel ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//Static Function ATU_BASE(_cCod_Old , _cLoja_Old , _cCodNew , _cLojaNew,_cEmpr,_cFil,_cCGC)
Static Function ATU_BASE(_cEmpr,_cFil,_aCampos)

//Variaveis locais
Local _cUpdate := ""
Local _cAlias  := ""
Local _cFldCod := ""
Local _cFldLoj := ""
Local _cFldFil := ""
Local _cFldCon := ""
Local _cFldCon2 := ""
Local _cFldFlg := ""
Local _nQtdReg := Len(_aCampos)

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

For _nI:=1 To _nQtdReg

	//Regua Processamento
	IncProc( "Atualizando tabela: " + _aCampos[_nI,1] )
	
	//Alias da tabela a ser atualizada
	_cAlias := _aCampos[_nI,1] //Tabela
	
	//Campos da tabela a serem ataulizados
	_cFldCod := _aCampos[_nI,2]  //Codigo fornecedor
	_cFldLoj := _aCampos[_nI,3]  //Loja fornecedor
	_cFldFil := _aCampos[_nI,4]  //Filial tabela
	_cFldCon := _aCampos[_nI,5]  //Condicao
	_cFldCon2:= _aCampos[_nI,7]  //Condicao 2
	_cFldFlg := _aCampos[_nI,6]  //Flag alteracao
	_cChave1 := _aCampos[_nI,8]  //Chave tabela
	_cChave2 := _aCampos[_nI,9]  //Chave tabela	
	_cChave3 := _aCampos[_nI,10]  //Chave tabela
	_cChave4 := _aCampos[_nI,11]  //Chave tabela
	_cChave5 := _aCampos[_nI,12]  //Chave tabela
	_cChave6 := _aCampos[_nI,13]  //Chave tabela
	_cChave7 := _aCampos[_nI,14]  //Chave tabela
	_cChave8 := _aCampos[_nI,15]  //Chave tabela
	_cChave9 := _aCampos[_nI,16]  //Chave tabela
	_cChave10 := _aCampos[_nI,17]  //Chave tabela

    _cAliasA:=_cAlias+"A"
    If _cEmpr ='01' 
       _cEmpFil=_cEmpr+_cFil
    Else
       _cEmpFil=_cEmpr+"00"
    Endif
    _cCod_Old  := " SubStr(SA2.A2_A_C"+ _cEmpFil+",1,6) "
    _cLoja_Old := " SubStr(SA2.A2_A_C"+ _cEmpFil+",7,2) "	
	
	//Query de update
    //Tabela SC9 nao tem nenhum campo que identifica se o pedido eh de cliente ou fornecedor. Necessario verificar na tabela SC5 
	If _cAlias == "SC9"
		_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr+"0 "+" SC9A " +_cEnter
		_cUpdate += " INNER JOIN SC5" + _cEmpr+"0 "+" SC5 ON " +_cEnter
		_cUpdate += " (SC9A.C9_FILIAL = SC5.C5_FILIAL " +_cEnter
		_cUpdate += "  AND SC9A.C9_PEDIDO = SC5.C5_NUM " +_cEnter
		_cUpdate += "  AND SC5.C5_TIPO IN('D','B') " +_cEnter
		_cUpdate += "  AND SC5.D_E_L_E_T_=' ') " +_cEnter
		_cUpdate += " INNER JOIN SA2010 "            +" SA2 ON "+_cEnter
		_cUpdate += " (SC9A.C9_CLIENTE = " + _cCod_Old+_cEnter
		_cUpdate += "  AND SC9A.C9_LOJA = " + _cLoja_Old+_cEnter
		_cUpdate += "  AND SA2.A2_FILIAL  ='02' "+_cEnter
		_cUpdate += "  AND SA2.A2_COD||SA2.A2_LOJA <> SA2.A2_A_C"+ _cEmpFil +_cEnter		
		_cUpdate += "  AND SA2.D_E_L_E_T_=' ') "+_cEnter
		_cUpdate += "  WHERE (" +_cEnter
		_cUpdate += "  " + _cFldFil + " = '"+_cFil+"' "  +_cEnter
		_cUpdate += " AND " + _cFldCod + " = " + _cCod_Old + " " +_cEnter
		_cUpdate += " AND " + _cFldLoj + " = " + _cLoja_Old + " "	 +_cEnter
		_cUpdate += " AND SC9A.D_E_L_E_T_=' ')) " +_cEnter
		_cUpdate += " LOOP " +_cEnter
		_cUpdate += " UPDATE  " + _cAlias + _cEmpr+"0 "+" SC9 " +_cEnter
		_cUpdate += " SET " + _cFldCod + " = R.A2_COD " 
		_cUpdate += " , " + _cFldLoj + " =  R.A2_LOJA " 
 		_cUpdate += " , " + _cFldFlg + " =  R.A2_A_C" + _cEmpFil+" " +_cEnter
		_cUpdate += " WHERE " +_cEnter
		_cUpdate += " R.C9_FILIAL = SC9.C9_FILIAL " +_cEnter
		_cUpdate += " AND R.C9_PEDIDO = SC9.C9_PEDIDO " +_cEnter
		_cUpdate += " AND SC9.D_E_L_E_T_=' '; " +_cEnter
		_cUpdate += " END LOOP; " +_cEnter
		_cUpdate += " END; " +_cEnter		

    //Tabela SC6 nao tem nenhum campo que identifica se o pedido eh de cliente ou fornecedor. Necessario verificar na tabela SC5 
	Elseif _cAlias == "SC6"
		_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr+"0 "+" SC6A "+_cEnter
		_cUpdate += " INNER JOIN SC5" + _cEmpr+"0 "+" SC5 ON "+_cEnter
		_cUpdate += " (SC6A.C6_FILIAL = SC5.C5_FILIAL "+_cEnter
		_cUpdate += "  AND SC6A.C6_NUM = SC5.C5_NUM "+_cEnter
		_cUpdate += "  AND SC5.C5_TIPO IN('D','B') "+_cEnter
		_cUpdate += "  AND SC5.D_E_L_E_T_=' ') "+_cEnter
		_cUpdate += " INNER JOIN SA2010 "       +" SA2 ON "+_cEnter
		_cUpdate += " (SC6A.C6_CLI = " + _cCod_Old+_cEnter
		_cUpdate += "  AND SC6A.C6_LOJA = " + _cLoja_Old+_cEnter
		_cUpdate += "  AND SA2.A2_FILIAL  ='02' "+_cEnter
		_cUpdate += "  AND SA2.A2_COD||SA2.A2_LOJA <> SA2.A2_A_C"+ _cEmpFil +_cEnter		
		_cUpdate += "  AND SA2.D_E_L_E_T_=' ') "+_cEnter
		_cUpdate += "  WHERE ("+_cEnter
		_cUpdate += "  " + _cFldFil + " = '"+_cFil+"' " +_cEnter
		_cUpdate += " AND " + _cFldCod + " = " + _cCod_Old + " "+_cEnter
		_cUpdate += " AND " + _cFldLoj + " = " + _cLoja_Old + " "	+_cEnter
		_cUpdate += " AND SC6A.D_E_L_E_T_=' ')) "+_cEnter
		_cUpdate += " LOOP "+_cEnter
		_cUpdate += " UPDATE  " + _cAlias + _cEmpr+"0 "+" SC6 "+_cEnter
		_cUpdate += " SET " + _cFldCod + " = R.A2_COD " 
		_cUpdate += " , " + _cFldLoj + " =  R.A2_LOJA " 
 		_cUpdate += " , " + _cFldFlg + " =  R.A2_A_C" + _cEmpFil+" " +_cEnter
		_cUpdate += " WHERE "+_cEnter
		_cUpdate += " R.C6_FILIAL = SC6.C6_FILIAL "+_cEnter
		_cUpdate += " AND R.C6_NUM = SC6.C6_NUM "+_cEnter
		_cUpdate += " AND SC6.D_E_L_E_T_=' '; "+_cEnter
		_cUpdate += " END LOOP; "+_cEnter
		_cUpdate += " END; "+_cEnter
    Else
		_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr+"0 "+" "+_cAliasA  +_cEnter
		_cUpdate += " INNER JOIN SA2010 SA2 ON " +_cEnter
		If _cAlias $ ('ZZB/AC9') //O codigo  eh composto pelo codigo do fornecedor + loja
			_cUpdate += " (TRIM("+_cAliasA+"."+_cFldCod +") = " + _cCod_Old + "||" + _cLoja_Old +" " +_cEnter
		Else
			//_cUpdate += " ("+_cAliasA+"."+_cFldCod +" = SubStr(SA2.A2_A_C"+ _cEmpFil+",1,6) "  +_cEnter			
			_cUpdate += " ("+_cAliasA+"."+_cFldCod +" = " + _cCod_Old + " " +_cEnter			
			If !Empty(_cFldLoj) .and. _cAlias <>"SAK" 
				_cUpdate += "  AND "+ _cAliasA+"."+_cFldLoj+ " = " + _cLoja_Old + " "	 +_cEnter
	        Endif 
		Endif
		_cUpdate += "  AND SA2.A2_COD||SA2.A2_LOJA <> SA2.A2_A_C"+ _cEmpFil +_cEnter
		_cUpdate += "  AND SA2.A2_FILIAL = '02' " +_cEnter
		_cUpdate += "  AND SA2.A2_A_C"+ _cEmpFil+" <>' ' " +_cEnter
		_cUpdate += "  AND SA2.D_E_L_E_T_=' ') " +_cEnter
		_cUpdate += "  WHERE ("+_cEnter				
	    If _cAlias $ ('SA4/GU3') .and. _cEmpr ='03'//Cadastro de transportadora e emitentes em Aruma eh compartilhado 
			_cUpdate += " " + _cFldFil + " = ' ' " +_cEnter
	    Else
			_cUpdate += " " + _cFldFil + " = '"+_cFil+"' " +_cEnter
		Endif		
		If _cAlias $ ('ZZB/AC9') //Tabelas onde eh composto pelo codigo do cliente + loja
			_cUpdate += " AND TRIM(" + Alltrim(_cFldCod) + ") = " + _cCod_Old + "||" + _cLoja_Old +" "+_cEnter
		Else
			_cUpdate += " AND " + _cFldCod + " = " + _cCod_Old + " "+_cEnter
			If !Empty(_cFldLoj)
				_cUpdate += " AND " + _cFldLoj + " = " + _cLoja_Old + " "	+_cEnter
			EndIf
		Endif
		If !Empty(_cFldFlg)
			_cUpdate += " AND ( " + _cFldFlg + " = ' ' OR TRIM(" + _cFldFlg + ") = " + _cCod_Old  + "||" + _cLoja_Old + " ) "+_cEnter
		EndIf
		If !Empty(_cFldCon) .AND. (_cAlias == "AIF" .OR. _cAlias == "AC9" )
			_cUpdate += " AND TRIM(" + Alltrim(_cFldCon) + ") = 'SA2' "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SB6"
			_cUpdate += " AND " + _cFldCon + " IN ('F',' ') "+_cEnter			
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SD1"
			_cUpdate += " AND " + _cFldCon + " NOT IN ('D','B') "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias $ ('SC5/SD2/SF2')
			_cUpdate += " AND " + _cFldCon + " IN ('D','B') "+_cEnter                   
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDA"
			_cUpdate += " AND(( " + _cFldCon + " ='SD1' AND " +_cFldCon2 + " ='N') OR (" + _cFldCon + " ='SD2' AND " +_cFldCon2 + " IN ('D','B'))) "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDB"
			_cUpdate += " AND(( " + _cFldCon + " ='SD1' AND " +_cFldCon2 + " ='N') OR (" + _cFldCon + " ='SD2' AND " +_cFldCon2 + " IN ('D','B'))) "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDS"
			_cUpdate += " AND " + _cFldCon + " = SA2.A2_CGC " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDT"
			_cUpdate += " AND " + _cFldCon + " = SA2.A2_CGC " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SE5"
			_cUpdate += " AND ((" + _cFldCon + " = 'R' AND E5_TIPO <> 'RA' ) " +_cEnter
			_cUpdate += " OR   (" + _cFldCon + " = 'P' )) " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SF1"
			_cUpdate += " AND " + _cFldCon + " NOT IN ('D','B') "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SF3"
			_cUpdate += " AND " + _cFldCon + " < '5000' "+_cEnter
			_cUpdate += " AND F3_TIPO NOT IN ('D','B') " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SFT"
			_cUpdate += " AND " + _cFldCon + " = 'E' "	+_cEnter
			_cUpdate += " AND FT_TIPO NOT IN ('D','B') "+_cEnter
		Elseif !Empty(_cFldCon) .AND. _cAlias == "ZZB"
			_cUpdate += " AND " + _cFldCon + " = SA2.A2_CGC " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "GU3"
			_cUpdate += " AND " + _cFldCon + " = '1' "	+_cEnter
		EndIf
		_cUpdate += " AND " + _cFldCod + " <> ' ' " +_cEnter
		_cUpdate += " AND "+_cAliasA+".D_E_L_E_T_=' ')) " +_cEnter
		_cUpdate += " LOOP " +_cEnter
		_cUpdate += " UPDATE  " + _cAlias + _cEmpr+"0 "+_cAlias+" " +_cEnter
		If _cAlias $ ('ZZB/AC9') //Tabelas onde o codigo eh composto pelo codigo do cliente + loja
			_cUpdate += " SET " + _cFldCod + " = R.A2_COD||R.A2_LOJA " 
        Else
			_cUpdate += " SET " + _cFldCod + " = R.A2_COD " 
			If !Empty(_cFldLoj)  
				_cUpdate += " , " + _cFldLoj + " =  R.A2_LOJA "
            Endif
        Endif		
 		_cUpdate += " , " + _cFldFlg + " =  R.A2_A_C" + _cEmpFil+" " +_cEnter
		_cUpdate += " WHERE " +_cEnter
		_cUpdate += " R."+_cChave1+" = "+_cAlias+"."+_cChave1   +_cEnter         //Chave da tabela
		_cUpdate += " AND R."+_cChave2+" = "+_cAlias+"."+_cChave2  +_cEnter      //Chave da tabela
        If !empty(_cChave3)
			_cUpdate += " AND R."+_cChave3+" = "+_cAlias+"."+_cChave3  +_cEnter      //Chave da tabela
        Endif
        If !empty(_cChave4)
			_cUpdate += " AND R."+_cChave4+" = "+_cAlias+"."+_cChave4  +_cEnter      //Chave da tabela
        Endif
        If !empty(_cChave5)
			_cUpdate += " AND R."+_cChave5+" = "+_cAlias+"."+_cChave5  +_cEnter      //Chave da tabela
        Endif
        If !empty(_cChave6)
			_cUpdate += " AND R."+_cChave6+" = "+_cAlias+"."+_cChave6  +_cEnter      //Chave da tabela
        Endif
        If !empty(_cChave7)
			_cUpdate += " AND R."+_cChave7+" = "+_cAlias+"."+_cChave7  +_cEnter      //Chave da tabela
        Endif
        If !empty(_cChave8)
			_cUpdate += " AND R."+_cChave8+" = "+_cAlias+"."+_cChave8  +_cEnter      //Chave da tabela
        Endif
        If !empty(_cChave9)
			_cUpdate += " AND R."+_cChave9+" = "+_cAlias+"."+_cChave9  +_cEnter      //Chave da tabela
        Endif
        If !empty(_cChave10)
			_cUpdate += " AND R."+_cChave10+" = "+_cAlias+"."+_cChave10  +_cEnter      //Chave da tabela
        Endif
		_cUpdate += " AND "+_cAlias+".D_E_L_E_T_=' '; " +_cEnter
		_cUpdate += " END LOOP; " +_cEnter
		_cUpdate += " END; " +_cEnter

	Endif
	
	MemoWrite("\SYSTEM\QUERY\COM_FORN_UPD_" + _cEmpr+"_"+_cFil+"_"+_cCod_Old + "_" + _cFldCod + ".SQL",_cUpdate)

	BeginTran() //Abre o controle de transacao

	If (TCSQLExec(_cUpdate) < 0)
		_lComita :=.F.
		DisarmTransaction() //Aborta a transacao
		MsUnlockAll() //Libera todos os registros lockados
    	Return MsgStop("TCSQLError() " + TCSQLError())
	EndIf

	If (TcSqlExec( "COMMIT" ) < 0)
		_lComita :=.F.
		DisarmTransaction() //Aborta a transacao
		MsUnlockAll() //Libera todos os registros lockados
		Return MsgStop("TCSQLError() " + TCSQLError())
	Else 
	   EndTran() //Finaliza a transacao e grava os registros
	   MsUnlockAll() //Libera todos os registros lockados  
	EndIf

	dbSelectArea("ZZZ")
	dbSetOrder(2)
	If dbSeek( xFilial("ZZZ") + "F" + _aCampos[_nI,2] )
		Reclock("ZZZ",.F.)
		If _cEmpr + _cFil == "0101"
			ZZZ->ZZZ_MAN := "X"
		ElseIf _cEmpr + _cFil == "0103"
			ZZZ->ZZZ_ARJ := "X"
		ElseIf _cEmpr + _cFil == "0104"
			ZZZ->ZZZ_PTG := "X"		
		ElseIf _cEmpr + _cFil == "0301"
			ZZZ->ZZZ_EST := "X"
		ElseIf _cEmpr + _cFil == "0302"
			ZZZ->ZZZ_ISABEL := "X"
		ElseIf _cEmpr + _cFil == "0303"
			ZZZ->ZZZ_TER := "X"		
		EndIf
		ZZZ->(MsUnlock())
	EndIf	

Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COMP_CAD ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compartilha o cadastro de fornecedores			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COMP_CAD()

//Variaveis locais
Local _cUpdate := ""
Local _nQtdReg := 5 //1800

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//Fornecedores - Apaga os registros da CEMA Manaus
dbSelectArea("SA2")
dbSetOrder(1)
SA2->(dbGoTop())
dbSeek( "01" )
While SA2->(!Eof()) .AND. SA2->A2_FILIAL == "01"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de Fornecedores" )
    
	//Deleta registro
	SA2->(Reclock("SA2",.F.))
	SA2->(dbDelete())
	SA2->(msUnlock())
	
	//Proximo registro
	SA2->(dbSkip())
	
End

//Fornecedores - Apaga os registros da CEMA Aracaju
dbSelectArea("SA2")
dbSetOrder(1)
SA2->(dbGoTop())
dbSeek( "03" )
While SA2->(!Eof()) .AND. SA2->A2_FILIAL == "03"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de Fornecedores" )
    
	//Deleta registro
	SA2->(Reclock("SA2",.F.))
	SA2->(dbDelete())
	SA2->(msUnlock())
	
	//Proximo registro
	SA2->(dbSkip())
	
End

//Fornecedores - Apaga os registros da CEMA Ponta Grossa
dbSelectArea("SA2")
dbSetOrder(1)
SA2->(dbGoTop())
dbSeek( "04" )
While SA2->(!Eof()) .AND. SA2->A2_FILIAL == "04"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de Fornecedores" )
    
	//Deleta registro
	SA2->(Reclock("SA2",.F.))
	SA2->(dbDelete())
	SA2->(msUnlock())
	
	//Proximo registro
	SA2->(dbSkip())
	
End

//Abre SA2 em modo exclusivo
SA2->(dbCloseArea())

//Fornecedores - Limpa o campo filial
_cUpdate := " UPDATE SA2010 "
_cUpdate += " SET A2_FILIAL = '  ' "
_cUpdate += " WHERE D_E_L_E_T_ = ' ' "
_cUpdate += " AND A2_FILIAL = '02' "
If (TCSQLExec(_cUpdate) < 0)
	_lComita :=.F.
   	Return MsgStop("TCSQLError() " + TCSQLError())
EndIf

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("SA2")
	SX2->(Reclock("SX2",.F.))
	SX2->X2_MODO    := "C"
	SX2->X2_MODOUN  := "C"
	SX2->X2_MODOEMP := "C"
	SX2->(msUnlock())		
Else
	Alert("Não localizou SA2 no SX2 !!!")
EndIf

//Atualiza SX2 na ARUMA
_cArq  := "SX2030" 
dbUseArea(.T.,"CTREECDX",_cArq,'SX2030',.T.,.F.)
dbSetIndex(FileNoExt(_cArq))
dbSelectArea("SX2030")
dbsetorder(1)
dbgotop()
If dbSeek("SA2")
	SX2030->(Reclock("SX2030",.F.))
	SX2030->X2_ARQUIVO := "SA2010"
	SX2030->X2_MODO    := "C"
	SX2030->X2_MODOUN  := "C"
	SX2030->X2_MODOEMP := "C"
	SX2030->(msUnlock())		
EndIf
SX2030->(dbCloseArea())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GET_HEAD  ³ Autor ³ Luis Alberto          ³ Data ³ 28/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria aHeader do SA2                           	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GET_AHEAD()

Local _aSaveArea:= GetArea()
Local _aFora		:= {"A2_A_C0101","A2_A_C0103","A2_A_C0104","A2_A_C0300","A2_T_FLAG"} 

// Montagem da matriz aHeader CEMA
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SA2")
While !EOF() .And. (x3_arquivo == "SA2")
	If 	x3Uso(x3_usado) 
		If Ascan(_aFora,Trim(X3_CAMPO)) <= 0 .AND. SX3->X3_CONTEXT <> "V"		
			AADD(_aHeaderCE,{ TRIM(X3Titulo()),x3_campo,})
		EndIF
	EndIF
	dbSkip()
EndDO

// Montagem da matriz aHeader ARUMA
_cArq  := "SX3030" 
dbUseArea(.T.,"CTREECDX",_cArq,'SX3030',.T.,.F.)
dbSetIndex(FileNoExt(_cArq))
DbSelectArea("SX3030")
Dbsetorder(1)
dbgotop()
DbSeek("SA2")
While !EOF() .And. (x3_arquivo == "SA2")
	If 	x3Uso(x3_usado) 
		If Ascan(_aFora,Trim(X3_CAMPO)) <= 0 .AND. SX3->X3_CONTEXT <> "V"		
			AADD(_aHeaderAR,{ TRIM(X3Titulo()),x3_campo,})
		EndIF
	EndIF
	dbSkip()
EndDO
SX3030->(dbCloseArea())

Return
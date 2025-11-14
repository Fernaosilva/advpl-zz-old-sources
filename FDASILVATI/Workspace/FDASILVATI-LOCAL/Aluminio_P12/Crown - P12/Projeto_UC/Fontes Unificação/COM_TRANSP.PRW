#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ COM_TRAN ³AUTOR: ³ Luis Albeto           ³DATA: ³ 21/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Programa que aglutina e compartilha o cadastro de transp.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PROGRAMADOR³  DATA  ³ ALTERACAO OCORRIDA 				                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³                                                	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM_TRAN()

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

//Soh pode ser executado na empresa CEMA Cabreuva
If SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"

	//Confirma execucao da rotina
	If MsgYesNo("Esse programa irá migrar o cadastro de transportadoras das filiais Manaus,Ponta Grossa,Sergipe e Teresina para "+ ; 
		"o cadastro de Cabreuva, irá atualizar o histórico de movimentações além de compartilhar o cadastro de Cabreuva. Deseja realmente contiuar?")
		
		// *** ETAPA 1 - Carrega array com os campos a serem alterados
		GET_FIELDS()

		
        // *** ETAPA 2 - Carrega array com os campos do aheader da tabela SX3 referente ao cadastro de clientes SA1
        GET_AHEAD()
		

		// *** ETAPA 3 - UNIFICA O CADASTRO DE TRANSPORTADORAS DE TODAS AS FILIAIS EM CABREUVA
		If MsgYesNo("UNIFICA O CADASTRO DE TRANSPORTADORAS? ATENÇÃO: SE O CADASTRO JÁ FOI UNIFICADO NUMA EXECUÇÃO ANTERIOR E AGORA " + ; 
					"DESEJA APENAS ATUALIZAR AS MOVIMENTAÇÕES, CLIQUE EM NÃO. CASO QUEIRA UNIFICAR O CADASTRO CLIQUE EM SIM." )

			BeginTran() //Abre a transacao
			Processa({||ATU_TRAN('01','01')}, "Aguarde, aglutinando cadastros empr: 01/01" ) //Manaus		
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
				Return MsgStop("Falha na unificacao do cadastro de transportadoras de Manaus")			   
			Endif
	
			BeginTran() //Abre o controle de transacao
			Processa({||ATU_TRAN('01','03')}, "Aguarde, aglutinando cadastros empr: 01/03" ) //Cema Aracaju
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
				Return MsgStop("Falha na unificacao do cadastro de transportadoras de Aracaju")
			Endif
	
			BeginTran() //Abre o controle de transacao
			Processa({||ATU_TRAN('01','04')}, "Aguarde, aglutinando cadastros empr: 01/04" ) //Ponta Grossa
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
				Return MsgStop("Falha na unificacao do cadastro de transportadoras de Ponta Grossa")
			Endif
	
			BeginTran() //Abre o controle de transacao		
			Processa({||ATU_TRAN('03','  ')}, "Aguarde, aglutinando cadastros empr: 03" ) //Aruma (Sergipe,Sta Isabel e Teresina)		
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
				Return MsgStop("Falha na unificacao do cadastro de transportadoras de ARUMA")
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


		// *** ETAPA 5 - COMPARTILHA O CADASTRO DE CLIENTES DE CABREUVA PARA TODAS AS FILIAIS
        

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
	Alert("Para executar essa rotina deve estar conectado a empresa CEMA Cabreuva")
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GET_FIELDS³ Autor ³ Luis Alberto          ³ Data ³ 27/08/14 ³±±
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
dbSeek( xFilial("ZZZ") + "T" )
While ZZZ->(!Eof() .AND. ZZZ->ZZZ_TIPO == "T" )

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
±±³Fun‡„o	 ³ ATU_TRAN ³ Autor ³ Luis Alberto          ³ Data ³ 27/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aglutina o cadastro de transportadoras na filial Cabreuva  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ATU_TRAN(_cEmpr,_cFil)

//Variaveis locais
Local _nQtdReg  := 0
Local _cCodTran := ""
Local _cCgcTran := ""
Local _cProxCod := ""
Local _cQuery   :=  ""

//Se a empresa for Aruma cria um novo alias para abrir a tabela
Local _cModo    := "" //"C"
Local _cAlsSA4  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SA4")
Local _aAreaSA4 := Iif(Alltrim(_cEmpr)==Alltrim(SM0->M0_CODIGO),(_cAlsSA4)->(GetArea()),{})

//Valida se o alias esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQuery := " SELECT A4_COD COD ,  A4_CGC CGC , A4_MSBLQL , R_E_C_N_O_ REC "
_cQuery += " FROM SA4"+_cEmpr+"0"+" SA4 "
_cQuery += " WHERE A4_FILIAL = '"+_cFil+"' "
_cQuery += " AND SA4.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY SA4.A4_CGC "
MemoWrite("\SYSTEM\QUERY\COM_TRAN_DADOS_"+ _cEmpr+"_"+_cFil+".SQL",_cQuery)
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

	If !EmpOpenFile(_cAlsSA4,"SA4",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de transportadoras da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAreaSA4 := (_cAlsSA4)->(GetArea())
	EndIf

Endif

//Percorre o retorno da query
While DADOS->(!Eof())

	//Atualiza variaveis
	_cCodTran := DADOS->COD
	_cCgcTran := DADOS->CGC
	
	//Regua Processamento
	IncProc( "Empresa "+_cEmpr+"/"+_cFil+ " - Transp: " + _cCgcTran)
	
	//Se transportadora nao tiver CGC cria um novo registro
	If Empty(DADOS->CGC)  
		
		//Posiciona no transportadora da filial que esta sendo importado os dados
		dbSelectArea(_cAlsSA4)
		dbSetOrder(1)
		If dbSeek( _cFil + _cCodTran ) 
			
			//Proximo codigo
			_cProxCod := GetSx8Num("SA4","A4_COD")//GETSX8NUM("SA4")

            //Se a empresa for Aruma, cria um novo registro na CEMA 
            If Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO) 
				dbSelectArea("SA4")
				Reclock("SA4",.T.)
				For _nCont := 1 To Len(_aHeaderCE)
					_nPos := FieldPos(_aHeaderCE[_nCont][2])
					_TrbCampo := _aHeaderCE[_nCont][2]
                    If  _aHeaderCE[_nCont][2] ="A4_COD"
						SA4->&_TrbCampo := _cProxCod
					Else
						SA4->&_TrbCampo := (_cAlsSA4)->&_TrbCampo
					Endif
				Next _nCont
				SA4->(msUnlock())

				Reclock("SA4",.F.)
				SA4->A4_A_C0300 := _cCodTran  //Codigo transportadora
				SA4->A4_FILIAL  := "02"
				SA4->(msUnlock())

			Else 

				//Se for a empresa CEMA altera o registro para a filial Cabreuva com o novo codigo de transportadora
				//Atualiza o cadastro
				Reclock("SA4",.F.)
                If _cEmpr+_cFil ='0101'
					SA4->A4_A_C0101 := _cCodtran  //Codigo transportadora
                Elseif _cEmpr+_cFil ='0103'
					SA4->A4_A_C0103 := _cCodTran  //Codigo transportadora
                Elseif _cEmpr+_cFil ='0104'
					SA4->A4_A_C0104 := _cCodtran  //Codigo transportadora
				Endif
				SA4->A4_FILIAL  := "02"
				SA4->A4_COD     := _cProxCod
				SA4->(msUnlock())

			Endif

			//Confirma o codigo do SX8
			ConfirmSx8()

		EndIf
		
	Else //Se tem o CGC preenchido

		//Verifica se o tranportadora esta cadastrado em Cabreuva
		dbSelectArea("SA4")
		dbSetOrder(3) 
		If dbSeek( "02" + _cCgctran ) 
			
			//Ja existe em Cabreuva- Atualiza campos que guardam o codigo do transportadora da filial compartilhada
			Reclock("SA4",.F.)
            If _cEmpr+_cFil ='0101'
				SA4->A4_A_C0101 := _cCodtran  //Codigo transportadora anterior
            Elseif _cEmpr+_cFil ='0103'
				SA4->A4_A_C0103 := _cCodtran  //Codigo transportadora anterior
            Elseif _cEmpr+_cFil ='0104'
				SA4->A4_A_C0104 := _cCodtran  //Codigo transportadora anterior
            Elseif _cEmpr+_cFil ='03  '
				SA4->A4_A_C0300 := _cCodtran //Codigo transportadora anterior
			Endif
			If SA4->A4_MSBLQL == "1" .AND. DADOS->A4_MSBLQL <> "1"
				SA4->A4_MSBLQL := "2"
			EndIf			
			SA4->(msUnlock())

		Else
			
			//Posiciona no transportadora da filial que esta sendo importado os dados
			dbSelectArea(_cAlsSA4)
			dbSetOrder(1)
			If dbSeek( _cFil + _cCodtran ) 
		
				//Proximo codigo
				_cProxCod := GetSx8Num("SA4","A4_COD")//GETSX8NUM("SA4")
		    
				//NAO existe em Cabreuva - Migra a filial, altera o codigo e guarda o codigo do transportadora
				SA4->(dbGoTo(DADOS->REC))

        	    If Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO) 
        
					//Se for Aruma cria um novo registro na CEMA
					dbSelectArea("SA4")
					Reclock("SA4",.T.)
					For _nCont := 1 To Len(_aHeaderCE)
						_nPos := FieldPos(_aHeaderCE[_nCont][2])
						_nPosOri := FieldPos(_aHeaderAR[_nCont][2])
						_TrbCampo := _aHeaderCE[_nCont][2]
	                    If  _aHeaderCE[_nCont][2] ="A4_COD"
							SA4->&_TrbCampo := _cProxCod
						Else
							SA4->&_TrbCampo := (_cAlsSA4)->&_TrbCampo
						Endif
					Next _nCont
					SA4->(msUnlock())

					Reclock("SA4",.F.)
					SA4->A4_A_C0300 := _cCodtran  //Codigo transportadora anterior
					SA4->A4_FILIAL  := "02"
					SA4->(msUnlock())
					
				Else 
					
					//Se for a empresa CEMA altera o registro para a filial Cabreuva com o novo codigo de transportadora
					//Atualiza o cadastro
					Reclock("SA4",.F.)
		            If _cEmpr+_cFil ='0101'
						SA4->A4_A_C0101 := _cCodtran  //Codigo transportadora anterior
	                Elseif _cEmpr+_cFil ='0103'
						SA4->A4_A_C0103 := _cCodtran  //Codigo transportadora anterior
		            Elseif _cEmpr+_cFil ='0104'
						SA4->A4_A_C0104 := _cCodtran //Codigo transportadora anterior
		            Elseif _cEmpr+_cFil ='03  '
						SA4->A4_A_C0300 := _cCodtran //Codigo transportadora anterior
					Endif
					SA4->A4_FILIAL  := "02"
					SA4->A4_COD     := _cProxCod
					SA4->(msUnlock())
					
				Endif

				//Confirma o codigo do SX8
				ConfirmSx8()
			
			EndIf

		EndIf        
			
	EndIf	
	
	//Proximo transportadora	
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
±±³Fun‡„o	 ³ ATU_BASE ³ Autor ³ Felipe Geraldo        ³ Data ³ 20/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza as movimentacoes na base de dados de Santa Isabel ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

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
	_cAlias := _aCampos[_nI,1]   //Tabela 
	
	//Campos da tabela a serem ataulizados
	_cFldCod  := _aCampos[_nI,2]  //Codigo cliente
	_cFldLoj  := _aCampos[_nI,3]  //Loja cliente
	_cFldFil  := _aCampos[_nI,4]  //Filial tabela
	_cFldCon  := _aCampos[_nI,5]  //Condicao
	_cFldCon2 := _aCampos[_nI,7]  //Condicao 2
	_cFldFlg  := _aCampos[_nI,6]  //Flag alteracao
	_cChave1  := _aCampos[_nI,8]  //Chave tabela
	_cChave2  := _aCampos[_nI,9]  //Chave tabela
	_cChave3  := _aCampos[_nI,10]  //Chave tabela
	_cChave4  := _aCampos[_nI,11]  //Chave tabela
	_cChave5  := _aCampos[_nI,12]  //Chave tabela
	_cChave6  := _aCampos[_nI,13]  //Chave tabela
	_cChave7  := _aCampos[_nI,14]  //Chave tabela
	_cChave8  := _aCampos[_nI,15]  //Chave tabela
	_cChave9  := _aCampos[_nI,16]  //Chave tabela
	_cChave10 := _aCampos[_nI,17]  //Chave tabela

    _cAliasA:=_cAlias+"A"
    If _cEmpr ='01' 
       _cEmpFil=_cEmpr+_cFil
    Else
       _cEmpFil=_cEmpr+"00"
    Endif
    _cCod_Old  := " SubStr(SA4.A4_A_C"+ _cEmpFil+",1,6) "
    _cLoja_Old := ""

	If _cAlias $ ('SA1/SA2/ZZC') //Tabela compartilhada. Campo filial contido no campo ZZC_FILORI 
		_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + "010 " + _cAliasA  +_cEnter
	Else
		_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr+"0 "+" "+_cAliasA  +_cEnter
	EndIf
	_cUpdate += " INNER JOIN SA4010 SA4 ON " +_cEnter
	_cUpdate += " ("+_cAliasA+"."+_cFldCod +" = " + _cCod_Old + " " +_cEnter						
	_cUpdate += "  AND SA4.A4_COD <> TRIM(SA4.A4_A_C"+ _cEmpFil + ")" + _cEnter
	_cUpdate += "  AND SA4.A4_FILIAL = '02' " +_cEnter
	_cUpdate += "  AND TRIM(SA4.A4_A_C"+ _cEmpFil+") <>' ' " +_cEnter
	_cUpdate += "  AND SA4.D_E_L_E_T_=' ') " +_cEnter
	_cUpdate += "  WHERE ("+_cEnter		
	If _cAlias $ ('ZZC') //Tabela compartilhada. Campo filial contido no campo ZZC_FILORI 
		_cUpdate += " " + _cFldCon + " = '"+_cEmpr+"' " +_cEnter
		_cUpdate += " AND " + _cFldCon2 + " = '"+_cFil+"' " +_cEnter
    ElseIf _cAlias $ ('SA1/SA2/GU3') .AND. _cEmpr == "03"
		_cUpdate += "  " + _cFldFil + " = ' ' " +_cEnter    
    Else
		_cUpdate += "  " + _cFldFil + " = '"+_cFil+"' " +_cEnter
    Endif
	_cUpdate += " AND " + _cFldCod + " = " + _cCod_Old + " "+_cEnter
	If !Empty(_cFldFlg)
		_cUpdate += " AND ( " + _cFldFlg + " = ' ' OR TRIM(" + _cFldFlg + ") = " + _cCod_Old  + ") " +_cEnter
	EndIf
	If !Empty(_cFldCon) .AND. _cAlias == "AIF"
		_cUpdate += " AND " + _cFldCon + " = 'SA4' " +_cEnter
	ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDS"
		_cUpdate += " AND " + _cFldCon + " = SA4.A4_CGC " +_cEnter
	ElseIf !Empty(_cFldCon) .AND. _cAlias == "GU3"
		_cUpdate += " AND " + _cFldCon + " = '1' "	+_cEnter		
	EndIf
	_cUpdate += " AND " + _cFldCod + " <> ' ' " +_cEnter
	_cUpdate += " AND " + _cAliasA + ".D_E_L_E_T_=' ')) " +_cEnter
	_cUpdate += " LOOP " +_cEnter
	If _cAlias $ ('SA1/SA2/ZZC') //Tabela compartilhada. Aruma estah utilizando a tabela da CEMA
		_cUpdate += " UPDATE  " + _cAlias + "010 "+_cAlias+" " +_cEnter
	Else
		_cUpdate += " UPDATE  " + _cAlias + _cEmpr+"0 "+_cAlias+" " +_cEnter
    Endif
	_cUpdate += " SET " + _cFldCod + " = R.A4_COD " 
 	_cUpdate += " , " + _cFldFlg + " =  R.A4_A_C" + _cEmpFil+" " +_cEnter
	_cUpdate += " WHERE " +_cEnter
	_cUpdate += " R."+_cChave1+" = "+_cAlias+"."+_cChave1   +_cEnter         //Chave da tabela
    If !empty(_cChave2)
		_cUpdate += " AND R."+_cChave2+" = "+_cAlias+"."+_cChave2  +_cEnter      //Chave da tabela
	EndIf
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

	MemoWrite("\SYSTEM\QUERY\COM_TRAN_UPD_" + _cEmpr+"_"+_cFil+"_"+_cCod_Old + "_" + _cFldCod + ".SQL",_cUpdate)
	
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
	If dbSeek( xFilial("ZZZ") + "T" + _aCampos[_nI,2] )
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
±±³Fun‡„o	 ³ COMP_CAD ³ Autor ³ Felipe Geraldo        ³ Data ³ 20/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compartilha os cadastros de transportadora                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COMP_CAD()

//Variaveis locais
Local _cUpdate := ""
Local _nQtdReg := 5

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//Transportadora - Apaga os registros da Filial 01 (CEMA MANAUS)
dbSelectArea("SA4")
dbSetOrder(1)
SA4->(dbGoTop())
dbSeek( "01" )
While SA4->(!Eof()) .AND. SA4->A4_FILIAL == "01"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de transportadora" )
    
	//Deleta registro
	SA4->(Reclock("SA4",.F.))
	SA4->(dbDelete())
	SA4->(msUnlock())
	
	//Proximo registro
	SA4->(dbSkip())
	
End

//Transportadora - Apaga os registros da Filial 01 (CEMA ARACAJU)
dbSelectArea("SA4")
dbSetOrder(1)
SA4->(dbGoTop())
dbSeek( "03" )
While SA4->(!Eof()) .AND. SA4->A4_FILIAL == "03"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de transportadora" )
    
	//Deleta registro
	SA4->(Reclock("SA4",.F.))
	SA4->(dbDelete())
	SA4->(msUnlock())
	
	//Proximo registro
	SA4->(dbSkip())
	
End

//Transportadora - Apaga os registros da Filial 01 (CEMA PONTA GROSSA)
dbSelectArea("SA4")
dbSetOrder(1)
SA4->(dbGoTop())
dbSeek( "04" )
While SA4->(!Eof()) .AND. SA4->A4_FILIAL == "04"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de transportadora" )
    
	//Deleta registro
	SA4->(Reclock("SA4",.F.))
	SA4->(dbDelete())
	SA4->(msUnlock())
	
	//Proximo registro
	SA4->(dbSkip())
	
End

//Abre SA4 em modo exclusivo
SA4->(dbCloseArea())

//Transportadora - Limpa o campo filial
_cUpdate := " UPDATE SA4010 "
_cUpdate += " SET A4_FILIAL = '  ' "
_cUpdate += " WHERE D_E_L_E_T_ = ' ' "
_cUpdate += " AND A4_FILIAL = '02' "
If (TCSQLExec(_cUpdate) < 0)
	_lComita :=.F.
   	Return MsgStop("TCSQLError() " + TCSQLError())
EndIf	

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("SA4")
	SX2->(Reclock("SX2",.F.))
	SX2->X2_MODO    := "C"
	SX2->X2_MODOUN  := "C"
	SX2->X2_MODOEMP := "C"
	SX2->(msUnlock())		
Else
	Alert("Não localizou SA4 no SX2 !!!")
EndIf

//Atualiza SX2 na ARUMA
_cArq  := "SX2030" 
dbUseArea(.T.,"CTREECDX",_cArq,'SX2030',.T.,.F.)
dbSetIndex(FileNoExt(_cArq))
dbSelectArea("SX2030")
dbsetorder(1)
dbgotop()
If dbSeek("SA4")
	SX2030->(Reclock("SX2030",.F.))
	SX2030->X2_ARQUIVO := "SA4010"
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
±±³Descri‡„o ³ Cria aHeader do SA4                           	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GET_AHEAD()

Local _aSaveArea:= GetArea()
Local _aFora		:= {"A4_A_C0101","A4_A_C0103","A4_A_C0104","A4_A_C0300"} 

// Montagem da matriz aHeader CEMA
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SA4")
While !EOF() .And. (x3_arquivo == "SA4")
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
DbSeek("SA4")
While !EOF() .And. (x3_arquivo == "SA4")
	If 	x3Uso(x3_usado) 
		If Ascan(_aFora,Trim(X3_CAMPO)) <= 0 .AND. SX3->X3_CONTEXT <> "V"
			AADD(_aHeaderAR,{ TRIM(X3Titulo()),x3_campo,})
		EndIF
	EndIF
	dbSkip()
EndDO
SX3030->(dbCloseArea())


Return
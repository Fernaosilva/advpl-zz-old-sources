#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³COMP_CLIE ³AUTOR: ³ Luis Albeto           ³DATA: ³ 21/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Programa que aglutina e compartilha o cadastro de clientes 	³±±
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

User Function COMP_CLIE()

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
	If MsgYesNo("Esse programa irá migrar o cadastro de clientes das filiais Manaus,Ponta Grossa,Sergipe e Teresina para "+ ; 
		"o cadastro de Cabreuva, irá atualizar o histórico de movimentações além de compartilhar o cadastro de Cabreuva. Deseja realmente contiuar?")
		
		// *** ETAPA 1 - Carrega array com os campos a serem alterados
		GET_FIELDS()
        
        // *** ETAPA 2 - Carrega array com os campos do aheader da tabela SX3 referente ao cadastro de clientes SA1
        GET_AHEAD()


		// *** ETAPA 3 - UNIFICA O CADASTRO DE CLIENTES DE TODAS AS FILIAIS EM CABREUVA
		If MsgYesNo("UNIFICA O CADASTRO DE CLIENTES? ATENÇÃO: SE O CADASTRO JÁ FOI UNIFICADO NUMA EXECUÇÃO ANTERIOR E AGORA " + ; 
					"DESEJA APENAS ATUALIZAR AS MOVIMENTAÇÕES, CLIQUE EM NÃO. CASO QUEIRA UNIFICAR O CADASTRO CLIQUE EM SIM." )
		
			BeginTran() //Abre o controle de transacao
			Processa({||ATU_CLIE('01','01')}, "Aguarde, aglutinando cadastros empr:01/01" ) //Manaus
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
				Return MsgStop("Falha na unificacao do ccadastro de clientes de Manaus")			   
			Endif
	
			BeginTran() //Abre o controle de transacao
			Processa({||ATU_CLIE('01','02')}, "Aguarde, aglutinando cadastros empr:01/02" ) //Cabreuva - Somente ZZG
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
				Return MsgStop("Falha na unificacao do ccadastro de clientes de Cabreuva")			
			Endif		
	
			BeginTran() //Abre o controle de transacao
			Processa({||ATU_CLIE('01','03')}, "Aguarde, aglutinando cadastros empr:01/03" ) //Cema Aracaju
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
				Return MsgStop("Falha na unificacao do ccadastro de clientes de Aracaju")
			Endif
	
			BeginTran() //Abre o controle de transacao
			Processa({||ATU_CLIE('01','04')}, "Aguarde, aglutinando cadastros empr:01/04" ) //Ponta Grossa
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
				Return MsgStop("Falha na unificacao do ccadastro de clientes de Pta Grossa")
			Endif
	
			BeginTran() //Abre o controle de transacao
			Processa({||ATU_CLIE('03','  ')}, "Aguarde, aglutinando cadastros empr:03" ) //Aruma (Sergipe,Sta Isabel e Teresina)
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
				Return MsgStop("Falha na unificacao do ccadastro de clientes de ARUMA")
			Endif
        
		EndIf


		// *** ETAPA 4 - ATUALIZA A BASE DE DADOS DE CADA FILIAL
		

		If Len(_aCmpMan) > 0
			Processa({||ATU_BASE('01','01',_aCmpMan)}, "Aguarde, alterando movimento empr.:01/01") //Cema Manaus
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Manaus")
			Endif
		EndIf
		
		If Len(_aCmpArj) > 0
			Processa({||ATU_BASE('01','03',_aCmpArj)}, "Aguarde, alterando movimento empr.:01/03") //Cema Aracaju
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Aracaju")
			Endif
		EndIf

		If Len(_aCmpPtg) > 0
			Processa({||ATU_BASE('01','04',_aCmpPtg)}, "Aguarde, alterando movimento empr.:01/04") //Cema Pta Grossa
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Pta Grossa")
			Endif
		EndIf

		If Len(_aCmpEst) > 0
			Processa({||ATU_BASE('03','01',_aCmpEst)}, "Aguarde, alterando movimento empr.:03/01") //Aruma Estancia
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Estancia")			
			Endif
		EndIf        
        
		If Len(_aCmpIsa) > 0
			Processa({||ATU_BASE('03','02',_aCmpIsa)}, "Aguarde, alterando movimento empr.:03/02") //Aruma Sta Isabel
			If !_lComita
				Return MsgStop("Falha na atualizazao da base de Sta Isabel")			
			Endif
		EndIf

		If Len(_aCmpTer) > 0
			Processa({||ATU_BASE('03','03',_aCmpTer)}, "Aguarde, alterando movimento empr.:03/03") //Aruma Teresina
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
dbSeek( xFilial("ZZZ") + "C" )
While ZZZ->(!Eof() .AND. ZZZ->ZZZ_TIPO == "C" )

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
±±³Fun‡„o	 ³ ATU_CLIE ³ Autor ³ Luis Alberto          ³ Data ³ 27/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aglutina o cadastro de clientes na filial Cabreuva         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ATU_CLIE(_cEmpr,_cFil)

//Variaveis locais
Local _nQtdReg := 0
Local _cCodCli := ""
Local _cLojCli := ""
Local _cCgcCli := ""
Local _cProxCod:= ""
Local _cQuery :=  ""

//Se a empresa for Aruma cria um novo alias para abrir a tabela
Local _cModo    := "" //"C"
Local _cAlsSA1  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SA1")
Local _aAreaSA1 := Iif(Alltrim(_cEmpr)==Alltrim(SM0->M0_CODIGO),(_cAlsSA1)->(GetArea()),{})
Local _cAlsZZG  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"ZZG") //Tabela auxliar de clientes
Local _aAreaZZG := Iif(Alltrim(_cEmpr)==Alltrim(SM0->M0_CODIGO),(_cAlsZZG)->(GetArea()),{})

//Valida se o alias esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQuery := " SELECT A1_COD COD , A1_LOJA LOJA , A1_CGC CGC , A1_EST EST , R_E_C_N_O_ REC , SA1.* "
_cQuery += " FROM SA1"+_cEmpr+"0"+" SA1 "
_cQuery += " WHERE A1_FILIAL = '"+_cFil+"' "
_cQuery += " AND SA1.D_E_L_E_T_ = ' ' "
If _cEmpr + _cFil == "0101"
	_cQuery += " AND A1_COD <> '000422' " //DESCONSIDERA CLIENTE QUE TEM CNPJ DUPLICADO E QUE NAO TEM MOVIMENTACAO
EndIf
_cQuery += " ORDER BY SA1.A1_CGC "
MemoWrite("\SYSTEM\QUERY\COM_CLIE_DADOS_"+ _cEmpr+"_"+_cFil+".SQL",_cQuery)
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

	If !EmpOpenFile(_cAlsSA1,"SA1",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de clientes da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAreaSA1 := (_cAlsSA1)->(GetArea())
	EndIf

	If !EmpOpenFile(_cAlsZZG,"ZZG",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro auxiliar de clientes da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAreaZZG := (_cAlsZZG)->(GetArea())
	EndIf

Endif

//Percorre o retorno da query
While DADOS->(!Eof())

	//Atualiza variaveis
	_cCodCli := DADOS->COD
	_cLojCli := DADOS->LOJA
	_cCgcCli := DADOS->CGC
	
	//Regua Processamento
	IncProc( "Aglutinando Cliente: " + _cCgcCli)

	If _cEmpr + _cFil <> "0102"
	
		//Se for cliente fora do Brasil                                          
		//Obs.: Existem alguns clientes na filial 01/03 CEMA ARACAJU que estao com o CGC em branco e o estado eh diferente de EX
		If DADOS->EST == "EX" .OR. (DADOS->EST<>"EX" .AND. EMPTY(DADOS->CGC))  
			
			//Posiciona no cliente da filial que esta sendo importado os dados
			dbSelectArea(_cAlsSA1)
			dbSetOrder(1)
			If dbSeek( _cFil + _cCodCli +	_cLojCli ) 
				
				//Proximo codigo
				_cProxCod := GetSx8Num("SA1","A1_COD")//GETSX8NUM("SA1")
	
	            If Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO) 
	            	
	            	//Se for Aruma cria um novo registro na CEMA
					dbSelectArea("SA1")
					Reclock("SA1",.T.)
					For _nCont := 1 To Len(_aHeaderCE)
						_nPos := FieldPos(_aHeaderCE[_nCont][2])
						_TrbCampo := _aHeaderCE[_nCont][2]
	                    If  _aHeaderCE[_nCont][2] ="A1_COD"
							SA1->&_TrbCampo := _cProxCod
						Else
							SA1->&_TrbCampo := (_cAlsSA1)->&_TrbCampo
						Endif
					Next _nCont
					SA1->(msUnlock())
	
					Reclock("SA1",.F.)
					SA1->A1_A_C0300 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
					SA1->A1_FILIAL  := "02"
					SA1->A1_LOJA    := "01"
					SA1->(msUnlock())
	
				Else 
				
					//Se for a empresa CEMA altera o registro para a filial Cabreuva com o novo codigo de cliente
					//Atualiza o cadastro
					Reclock("SA1",.F.)
	                If _cEmpr+_cFil ='0101'
						SA1->A1_A_C0101 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
	                Elseif _cEmpr+_cFil ='0103'
						SA1->A1_A_C0103 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
	                Elseif _cEmpr+_cFil ='0104'
						SA1->A1_A_C0104 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
					Endif
					SA1->A1_FILIAL  := "02"
					SA1->A1_COD     := _cProxCod
					SA1->A1_LOJA    := "01"
					SA1->(msUnlock())
				
				Endif
				
				//Confirma o codigo do SX8
				ConfirmSx8()
	
			EndIf
			
		Else //Se eh nacional
	
			//Verifica se o cliente esta cadastrado em Cabreuva
			dbSelectArea("SA1")
			dbSetOrder(3)
			If dbSeek( "02" + _cCgcCli ) 
				
				//Ja existe em Cabreuva- Atualiza campos que guardam o codigo do cliente da filial compartilhada
				Reclock("SA1",.F.)
	            If _cEmpr+_cFil ='0101'
					SA1->A1_A_C0101 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
	            Elseif _cEmpr+_cFil ='0103'
					SA1->A1_A_C0103 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
	            Elseif _cEmpr+_cFil ='0104'
					SA1->A1_A_C0104 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
	            Elseif _cEmpr+_cFil ='03  '
					SA1->A1_A_C0300 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
				Endif
				If SA1->A1_MSBLQL == "1" .AND. DADOS->A1_MSBLQL <> "1"
					SA1->A1_MSBLQL := "2"
				EndIf
				SA1->(msUnlock())
	
			Else
				
				//Posiciona no cliente da filial que esta sendo importado os dados
				dbSelectArea(_cAlsSA1)
				dbSetOrder(1)
				If dbSeek( _cFil + _cCodCli +	_cLojCli ) 
	
					//Proximo codigo
					_cProxCod := GetSx8Num("SA1","A1_COD")//GETSX8NUM("SA1")
			    
					//NAO existe em Cabreuva - Migra a filial, altera o codigo e guarda o codigo do cliente em Santa Isabel
					SA1->(dbGoTo(DADOS->REC))
	
	        	    If Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO) 
	
	            		//Se for Aruma cria um novo registro na CEMA
						dbSelectArea("SA1")
						Reclock("SA1",.T.)
						For _nCont := 1 To Len(_aHeaderCE)
							_nPos := FieldPos(_aHeaderCE[_nCont][2])
							_nPosOri := FieldPos(_aHeaderAR[_nCont][2])
							_TrbCampo := _aHeaderCE[_nCont][2]
		                    If  _aHeaderCE[_nCont][2] ="A1_COD"
								SA1->&_TrbCampo := _cProxCod
							Else
								SA1->&_TrbCampo := (_cAlsSA1)->&_TrbCampo
							Endif
						Next _nCont
						SA1->(msUnlock())
	
						Reclock("SA1",.F.)
						SA1->A1_A_C0300 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
						SA1->A1_FILIAL  := "02"
						SA1->A1_LOJA    := "01"
						SA1->(msUnlock())
	
					Else 
	
						//Se for a empresa CEMA altera o registro para a filial Cabreuva com o novo codigo de cliente
						//Atualiza o cadastro
						Reclock("SA1",.F.)
			            If _cEmpr+_cFil ='0101'
							SA1->A1_A_C0101 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
		                Elseif _cEmpr+_cFil ='0103'
							SA1->A1_A_C0103 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
			            Elseif _cEmpr+_cFil ='0104'
							SA1->A1_A_C0104 := _cCodCli+_cLojCli  //Codigo cliente e loja anterior
						Endif
						SA1->A1_FILIAL  := "02"
						SA1->A1_COD     := _cProxCod
						SA1->A1_LOJA    := "01"
						SA1->(msUnlock())
	
					Endif
	
					//Confirma o codigo do SX8
					ConfirmSx8()
	
				EndIf
			EndIf        
		EndIf
	EndIf

	//ATUALIZA A TABELA AUXILIAR DE CLIENTES ZZG
	If _cEmpr == "01"

		//Cria cadastro auxiliar de clientes com os dados referentes a operação triangular e tabela de preco compartilhada
		dbSelectArea(_cAlsZZG)
		dbSetOrder(1)
//		If !dbSeek( _cFil + DADOS->A1_COD + DADOS->A1_LOJA ) 
		If !dbSeek( _cFil + SA1->A1_COD + SA1->A1_LOJA ) 
			Reclock(_cAlsZZG,.T.)
			(_cAlsZZG)->ZZG_FILIAL := _cFil
			(_cAlsZZG)->ZZG_A_CL   := SA1->A1_COD  //DADOS->A1_COD
			(_cAlsZZG)->ZZG_A_LJ   := SA1->A1_LOJA //DADOS->A1_LOJA
			(_cAlsZZG)->ZZG_A_CTRI := DADOS->A1_A_CODCL //Cliente operacao triangular
			(_cAlsZZG)->ZZG_A_LJTR := DADOS->A1_A_LJCL
			(_cAlsZZG)->ZZG_A_TES4 := DADOS->A1_A_TESAL //Tes Aliquota oper.triangular
			(_cAlsZZG)->ZZG_A_TES5 := DADOS->A1_A_TESPA //Tes Pauta  oper.triangular
			(_cAlsZZG)->ZZG_A_TES6 := DADOS->A1_A_TESIS //Tes Isento oper.triangular
			(_cAlsZZG)->ZZG_A_TPFR := DADOS->A1_TPFRET  //Tipo de frete
			(_cAlsZZG)->ZZG_A_COND := DADOS->A1_COND    //Condicao de pagto
			(_cAlsZZG)->ZZG_A_TES1 := DADOS->A1_A_TES1  //Tes Aliquota tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES2 := DADOS->A1_A_TES2  //Tes Pauta  tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES3 := DADOS->A1_A_TES3  //Tes Isento tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_EMB  := DADOS->A1_A_EMBAL //Se gera material de embalagem na NF
			(_cAlsZZG)->(MsUnlock())
		Else
			Reclock(_cAlsZZG,.F.)
			(_cAlsZZG)->ZZG_A_CTRI := DADOS->A1_A_CODCL //Cliente operacao triangular
			(_cAlsZZG)->ZZG_A_LJTR := DADOS->A1_A_LJCL
			(_cAlsZZG)->ZZG_A_TES4 := DADOS->A1_A_TESAL //Tes Aliquota oper.triangular
			(_cAlsZZG)->ZZG_A_TES5 := DADOS->A1_A_TESPA //Tes Pauta  oper.triangular
			(_cAlsZZG)->ZZG_A_TES6 := DADOS->A1_A_TESIS //Tes Isento oper.triangular
			(_cAlsZZG)->ZZG_A_TPFR := DADOS->A1_TPFRET  //Tipo de frete
			(_cAlsZZG)->ZZG_A_COND := DADOS->A1_COND    //Condicao de pagto
			(_cAlsZZG)->ZZG_A_TES1 := DADOS->A1_A_TES1  //Tes Aliquota tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES2 := DADOS->A1_A_TES2  //Tes Pauta  tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES3 := DADOS->A1_A_TES3  //Tes Isento tab.preco compartilhada					
			(_cAlsZZG)->ZZG_A_EMB  := DADOS->A1_A_EMBAL //Se gera material de embalagem na NF			
			(_cAlsZZG)->(MsUnlock())
		Endif

	Else

		//Cria cadastro auxiliar de clientes com os dados referentes a operação triangular e tabela de preco compartilhada
		dbSelectArea(_cAlsZZG)
		dbSetOrder(1)
//		If !dbSeek( "01" + DADOS->A1_COD + DADOS->A1_LOJA ) 
		If !dbSeek( "01" + SA1->A1_COD + SA1->A1_LOJA ) 
			Reclock(_cAlsZZG,.T.)
			(_cAlsZZG)->ZZG_FILIAL := "01"
			(_cAlsZZG)->ZZG_A_CL   := SA1->A1_COD  //DADOS->A1_COD
			(_cAlsZZG)->ZZG_A_LJ   := SA1->A1_LOJA //DADOS->A1_LOJA
			(_cAlsZZG)->ZZG_A_CTRI := DADOS->A1_A_CODCL //Cliente operacao triangular
			(_cAlsZZG)->ZZG_A_LJTR := DADOS->A1_A_LJCL
			(_cAlsZZG)->ZZG_A_TES4 := DADOS->A1_A_TESAL //Tes Aliquota oper.triangular
			(_cAlsZZG)->ZZG_A_TES5 := DADOS->A1_A_TESPA //Tes Pauta  oper.triangular
			(_cAlsZZG)->ZZG_A_TES6 := DADOS->A1_A_TESIS //Tes Isento oper.triangular
			(_cAlsZZG)->ZZG_A_TPFR := DADOS->A1_TPFRET  //Tipo de frete
			(_cAlsZZG)->ZZG_A_COND := DADOS->A1_COND    //Condicao de pagto
			(_cAlsZZG)->ZZG_A_TES1 := DADOS->A1_A_TES1  //Tes Aliquota tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES2 := DADOS->A1_A_TES2  //Tes Pauta  tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES3 := DADOS->A1_A_TES3  //Tes Isento tab.preco compartilhada			
			(_cAlsZZG)->ZZG_A_EMB  := DADOS->A1_A_EMBAL //Se gera material de embalagem na NF			
			(_cAlsZZG)->(MsUnlock())
		Else
			Reclock(_cAlsZZG,.F.)
			(_cAlsZZG)->ZZG_A_CTRI := DADOS->A1_A_CODCL //Cliente operacao triangular
			(_cAlsZZG)->ZZG_A_LJTR := DADOS->A1_A_LJCL
			(_cAlsZZG)->ZZG_A_TES4 := DADOS->A1_A_TESAL //Tes Aliquota oper.triangular
			(_cAlsZZG)->ZZG_A_TES5 := DADOS->A1_A_TESPA //Tes Pauta  oper.triangular
			(_cAlsZZG)->ZZG_A_TES6 := DADOS->A1_A_TESIS //Tes Isento oper.triangular
			(_cAlsZZG)->ZZG_A_TPFR := DADOS->A1_TPFRET  //Tipo de frete
			(_cAlsZZG)->ZZG_A_COND := DADOS->A1_COND    //Condicao de pagto
			(_cAlsZZG)->ZZG_A_TES1 := DADOS->A1_A_TES1  //Tes Aliquota tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES2 := DADOS->A1_A_TES2  //Tes Pauta  tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES3 := DADOS->A1_A_TES3  //Tes Isento tab.preco compartilhada					
			(_cAlsZZG)->ZZG_A_EMB  := DADOS->A1_A_EMBAL //Se gera material de embalagem na NF			
			(_cAlsZZG)->(MsUnlock())		
		Endif

//		If !dbSeek( "03" + DADOS->A1_COD + DADOS->A1_LOJA ) 
		If !dbSeek( "03" + SA1->A1_COD + SA1->A1_LOJA ) 
			Reclock(_cAlsZZG,.T.)
			(_cAlsZZG)->ZZG_FILIAL := "03"
			(_cAlsZZG)->ZZG_A_CL   := DADOS->A1_COD
			(_cAlsZZG)->ZZG_A_LJ   := DADOS->A1_LOJA
			(_cAlsZZG)->ZZG_A_CTRI := DADOS->A1_A_CODCL //Cliente operacao triangular
			(_cAlsZZG)->ZZG_A_LJTR := DADOS->A1_A_LJCL
			(_cAlsZZG)->ZZG_A_TES4 := DADOS->A1_A_TESAL //Tes Aliquota oper.triangular
			(_cAlsZZG)->ZZG_A_TES5 := DADOS->A1_A_TESPA //Tes Pauta  oper.triangular
			(_cAlsZZG)->ZZG_A_TES6 := DADOS->A1_A_TESIS //Tes Isento oper.triangular
			(_cAlsZZG)->ZZG_A_TPFR := DADOS->A1_A_TPFRE //Tipo de frete			
			(_cAlsZZG)->ZZG_A_COND := DADOS->A1_COND    //Condicao de pagto
			(_cAlsZZG)->ZZG_A_TES1 := DADOS->A1_A_TES1  //Tes Aliquota tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES2 := DADOS->A1_A_TES2  //Tes Pauta  tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES3 := DADOS->A1_A_TES3  //Tes Isento tab.preco compartilhada						
			(_cAlsZZG)->ZZG_A_EMB  := DADOS->A1_A_EMBAL //Se gera material de embalagem na NF
			(_cAlsZZG)->(MsUnlock())
		Else
			Reclock(_cAlsZZG,.F.)
			(_cAlsZZG)->ZZG_A_CTRI := DADOS->A1_A_CODCL //Cliente operacao triangular
			(_cAlsZZG)->ZZG_A_LJTR := DADOS->A1_A_LJCL
			(_cAlsZZG)->ZZG_A_TES4 := DADOS->A1_A_TESAL //Tes Aliquota oper.triangular
			(_cAlsZZG)->ZZG_A_TES5 := DADOS->A1_A_TESPA //Tes Pauta  oper.triangular
			(_cAlsZZG)->ZZG_A_TES6 := DADOS->A1_A_TESIS //Tes Isento oper.triangular
			(_cAlsZZG)->ZZG_A_TPFR := DADOS->A1_A_TPFRE //Tipo de frete			
			(_cAlsZZG)->ZZG_A_COND := DADOS->A1_COND    //Condicao de pagto
			(_cAlsZZG)->ZZG_A_TES1 := DADOS->A1_A_TES1  //Tes Aliquota tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES2 := DADOS->A1_A_TES2  //Tes Pauta  tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_TES3 := DADOS->A1_A_TES3  //Tes Isento tab.preco compartilhada
			(_cAlsZZG)->ZZG_A_EMB  := DADOS->A1_A_EMBAL //Se gera material de embalagem na NF			
			(_cAlsZZG)->(MsUnlock())		
		Endif			

	EndIf
	
	//Proximo cliente	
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
Local _cFldCon2:= ""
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
	_cFldCod := _aCampos[_nI,2]  //Codigo cliente
	_cFldLoj := _aCampos[_nI,3]  //Loja cliente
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
    _cCod_Old  := " SubStr(SA1.A1_A_C"+ _cEmpFil+",1,6) "
    _cLoja_Old := " SubStr(SA1.A1_A_C"+ _cEmpFil+",7,2) "

	//Query de update
    //Tabela SC9 nao tem nenhum campo que identifica se o pedido eh de cliente ou fornecedor. Necessario verificar na tabela SC5 
	If _cAlias == "SC9"
		_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr+"0 "+" SC9A " +_cEnter
		_cUpdate += " INNER JOIN SC5" + _cEmpr+"0 "+" SC5 ON " +_cEnter
		_cUpdate += " (SC9A.C9_FILIAL = SC5.C5_FILIAL " +_cEnter
		_cUpdate += "  AND SC9A.C9_PEDIDO = SC5.C5_NUM " +_cEnter
		_cUpdate += "  AND SC5.C5_TIPO NOT IN('D','B') " +_cEnter
		_cUpdate += "  AND SC5.D_E_L_E_T_=' ') " +_cEnter
		_cUpdate += " INNER JOIN SA1010 "            +" SA1 ON "+_cEnter
		_cUpdate += " (SC9A.C9_CLIENTE = " + _cCod_Old+_cEnter
		_cUpdate += "  AND SC9A.C9_LOJA = " + _cLoja_Old+_cEnter
		_cUpdate += "  AND SA1.A1_FILIAL  ='02' "+_cEnter
		_cUpdate += "  AND SA1.A1_COD||SA1.A1_LOJA <> SA1.A1_A_C"+ _cEmpFil +_cEnter		
		_cUpdate += "  AND SA1.D_E_L_E_T_=' ') "+_cEnter
		_cUpdate += "  WHERE (" +_cEnter
		_cUpdate += "  " + _cFldFil + " = '"+_cFil+"' "  +_cEnter
		_cUpdate += " AND " + _cFldCod + " = " + _cCod_Old + " " +_cEnter
		_cUpdate += " AND " + _cFldLoj + " = " + _cLoja_Old + " "	 +_cEnter
		_cUpdate += " AND SC9A.D_E_L_E_T_=' ')) " +_cEnter
		_cUpdate += " LOOP " +_cEnter
		_cUpdate += " UPDATE  " + _cAlias + _cEmpr+"0 "+" SC9 " +_cEnter
		_cUpdate += " SET " + _cFldCod + " = R.A1_COD " 
		_cUpdate += " , " + _cFldLoj + " =  R.A1_LOJA " 
 		_cUpdate += " , " + _cFldFlg + " =  R.A1_A_C" + _cEmpFil+" " +_cEnter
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
		_cUpdate += "  AND SC5.C5_TIPO NOT IN('D','B') "+_cEnter
		_cUpdate += "  AND SC5.D_E_L_E_T_=' ') "+_cEnter
		_cUpdate += " INNER JOIN SA1010 "       +" SA1 ON "+_cEnter
		_cUpdate += " (SC6A.C6_CLI = " + _cCod_Old+_cEnter
		_cUpdate += "  AND SC6A.C6_LOJA = " + _cLoja_Old+_cEnter
		_cUpdate += "  AND SA1.A1_FILIAL  ='02' "+_cEnter
		_cUpdate += "  AND SA1.A1_COD||SA1.A1_LOJA <> SA1.A1_A_C"+ _cEmpFil +_cEnter		
		_cUpdate += "  AND SA1.D_E_L_E_T_=' ') "+_cEnter
		_cUpdate += "  WHERE ("+_cEnter
		_cUpdate += "  " + _cFldFil + " = '"+_cFil+"' " +_cEnter
		_cUpdate += " AND " + _cFldCod + " = " + _cCod_Old + " "+_cEnter
		_cUpdate += " AND " + _cFldLoj + " = " + _cLoja_Old + " "	+_cEnter
		_cUpdate += " AND SC6A.D_E_L_E_T_=' ')) "+_cEnter
		_cUpdate += " LOOP "+_cEnter
		_cUpdate += " UPDATE  " + _cAlias + _cEmpr+"0 "+" SC6 "+_cEnter
		_cUpdate += " SET " + _cFldCod + " = R.A1_COD " 
		_cUpdate += " , " + _cFldLoj + " =  R.A1_LOJA " 
 		_cUpdate += " , " + _cFldFlg + " =  R.A1_A_C" + _cEmpFil+" " +_cEnter
		_cUpdate += " WHERE "+_cEnter
		_cUpdate += " R.C6_FILIAL = SC6.C6_FILIAL "+_cEnter
		_cUpdate += " AND R.C6_NUM = SC6.C6_NUM "+_cEnter
		_cUpdate += " AND SC6.D_E_L_E_T_=' '; "+_cEnter
		_cUpdate += " END LOOP; "+_cEnter
		_cUpdate += " END; "+_cEnter
    Else
		If _cAlias $ ('ZZC') //Tabela compartilhada. Campo filial contido no campo ZZC_FILORI 
			_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + "010 " + _cAliasA  +_cEnter
		Else
			_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr+"0 "+" "+_cAliasA  +_cEnter
		EndIf
		_cUpdate += " INNER JOIN SA1010 SA1 ON " +_cEnter
		//If _cAlias $ ('ZZB') //O codigo  eh composto pelo codigo do fornecedor + loja
		If _cAlias $ ('PB4/PB5/PB6/PB7/PB8/PBA/PBB/PBC/PBE/PBF/ZZB/PAB') //Tabelas do onsite. O codigo on site eh composto pelo codigo do cliente + loja
			//_cUpdate += " ("+_cFldCod + " = " + _cCod_Old + "||" + _cLoja_Old +" " +_cEnter
			_cUpdate += " ("+_cAliasA+"."+_cFldCod +" = " + _cCod_Old + "||" + _cLoja_Old +" " +_cEnter
		Else
			//_cUpdate += " ("+_cAliasA+"."+_cFldCod +" = SubStr(SA1.A1_A_C"+ _cEmpFil+",1,6) "  +_cEnter
			_cUpdate += " ("+_cAliasA+"."+_cFldCod +" = " + _cCod_Old + " " +_cEnter						
			If !Empty(_cFldLoj) .and. _cAlias <>"SAK" 
				_cUpdate += "  AND "+ _cAliasA+"."+_cFldLoj+ " = " + _cLoja_Old + " "	 +_cEnter
	        Endif 
	    Endif
		_cUpdate += "  AND SA1.A1_COD||SA1.A1_LOJA <> SA1.A1_A_C"+ _cEmpFil +_cEnter
		_cUpdate += "  AND SA1.A1_FILIAL = '02' " +_cEnter
		_cUpdate += "  AND SA1.A1_A_C"+ _cEmpFil+" <>' ' " +_cEnter
		_cUpdate += "  AND SA1.D_E_L_E_T_=' ') " +_cEnter
		_cUpdate += "  WHERE ("+_cEnter		
		If _cAlias $ ('ZZC') //Tabela compartilhada. Campo filial contido no campo ZZC_FILORI 
			_cUpdate += " " + _cFldCon + " = '"+_cEmpr+"' " +_cEnter
			_cUpdate += " AND " + _cFldCon2 + " = '"+_cFil+"' " +_cEnter
	    ElseIf _cAlias == "GU3" .AND. _cEmpr == "03"
			_cUpdate += "  " + _cFldFil + " = ' ' " +_cEnter
	    Else
			_cUpdate += "  " + _cFldFil + " = '"+_cFil+"' " +_cEnter
	    Endif
		If _cAlias $ ('PB4/PB5/PB6/PB7/PB8/PBA/PBB/PBC/PBE/PBF/ZZB/PAB') //Tabelas do onsite. O codigo on site eh composto pelo codigo do cliente + loja
			_cUpdate += " AND " + _cFldCod + " = " + _cCod_Old + "||" + _cLoja_Old +" "+_cEnter
		Else
			_cUpdate += " AND " + _cFldCod + " = " + _cCod_Old + " "+_cEnter
			If !Empty(_cFldLoj) .and. _cAlias <>"ZZC" 
				_cUpdate += " AND " + _cFldLoj + " = " + _cLoja_Old + " "	+_cEnter
			EndIf
		Endif
		If !Empty(_cFldFlg)
			_cUpdate += " AND ( " + _cFldFlg + " = ' ' OR TRIM(" + _cFldFlg + ") = " + _cCod_Old  + "||" + _cLoja_Old + " ) "+_cEnter
		EndIf
		If !Empty(_cFldCon) .AND. _cAlias == "AIF"
			_cUpdate += " AND " + _cFldCon + " = 'SA1' "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SB6"
			_cUpdate += " AND " + _cFldCon + " IN ('C') "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SD1"
			_cUpdate += " AND " + _cFldCon + " IN ('D','B') "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias $ ('SC5/SD2/SF2')
			_cUpdate += " AND " + _cFldCon + " NOT IN ('D','B') "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDA"
			_cUpdate += " AND(( " + _cFldCon + " ='SD2' AND " +_cFldCon2 + " ='N') OR (" + _cFldCon + " ='SD1' AND " +_cFldCon2 + " IN ('D','B'))) "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDB"
			_cUpdate += " AND(( " + _cFldCon + " ='SD2' AND " +_cFldCon2 + " ='N') OR (" + _cFldCon + " ='SD1' AND " +_cFldCon2 + " IN ('D','B')) OR " + _cFldCon + " IN('SC6','SD3','   ' )) "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDS"
			_cUpdate += " AND " + _cFldCon + " = SA1.A1_CGC " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SDT"
			_cUpdate += " AND " + _cFldCon + " = SA1.A1_CGC " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SE5"
			_cUpdate += " AND " + _cFldCon + " = 'R' "+_cEnter
			_cUpdate += " AND E5_TIPO <> 'PA' "+_cEnter
 			_cUpdate += " AND E5_TIPODOC <> 'ES' "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SF1"
			_cUpdate += " AND " + _cFldCon + " IN ('D','B') "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SF3"
			_cUpdate += " AND " + _cFldCon + " >= '5000' "+_cEnter
			_cUpdate += " AND F3_TIPO NOT IN ('D','B') " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "SFT"
			_cUpdate += " AND " + _cFldCon + " = 'S' "	+_cEnter
			_cUpdate += " AND FT_TIPO NOT IN ('D','B') "+_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "ZZB"
			_cUpdate += " AND " + _cFldCon + " = SA1.A1_CGC " +_cEnter
		ElseIf !Empty(_cFldCon) .AND. _cAlias == "GU3"
			_cUpdate += " AND " + _cFldCon + " = '1' "	+_cEnter
		EndIf
		_cUpdate += " AND " + _cFldCod + " <> ' ' " +_cEnter
		_cUpdate += " AND "+_cAliasA+".D_E_L_E_T_=' ')) " +_cEnter
		_cUpdate += " LOOP " +_cEnter
		If _cAlias $ ('ZZC') //Tabela compartilhada. Aruma estah utilizando a tabela da CEMA
			_cUpdate += " UPDATE  " + _cAlias + "010 "+_cAlias+" " +_cEnter
        Else
			_cUpdate += " UPDATE  " + _cAlias + _cEmpr+"0 "+_cAlias+" " +_cEnter
        Endif
		If _cAlias $ ('PB4/PB5/PB6/PB7/PB8/PBA/PBB/PBC/PBE/PBF/ZZB/PAB') //Tabelas do onsite. O codigo on site eh composto pelo codigo do cliente + loja
			_cUpdate += " SET " + _cFldCod + " = R.A1_COD||R.A1_LOJA " 
        Else
			_cUpdate += " SET " + _cFldCod + " = R.A1_COD " 
			If !Empty(_cFldLoj) .and. _cAlias <>"ZZC"  
				_cUpdate += " , " + _cFldLoj + " =  R.A1_LOJA " 
            Endif
        Endif
 		_cUpdate += " , " + _cFldFlg + " =  R.A1_A_C" + _cEmpFil+" " +_cEnter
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

	MemoWrite("\SYSTEM\QUERY\COM_CLIE_UPD_" + _cEmpr+"_"+_cFil+"_"+_cCod_Old + "_" + _cFldCod + ".SQL",_cUpdate)
	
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
	If dbSeek( xFilial("ZZZ") + "C" + _aCampos[_nI,2] )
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
±±³Descri‡„o ³ Compartilha os cadastros de clientes				          ³±±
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

//Clientes - Apaga os registros da Filial 01 (CEMA MANAUS)
dbSelectArea("SA1")
dbSetOrder(1)
SA1->(dbGoTop())
dbSeek( "01" )
While SA1->(!Eof()) .AND. SA1->A1_FILIAL == "01"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de Clientes" )
    
	//Deleta registro
	SA1->(Reclock("SA1",.F.))
	SA1->(dbDelete())
	SA1->(msUnlock())
	
	//Proximo registro
	SA1->(dbSkip())
	
End

//Clientes - Apaga os registros da Filial 01 (CEMA ARACAJU)
dbSelectArea("SA1")
dbSetOrder(1)
SA1->(dbGoTop())
dbSeek( "03" )
While SA1->(!Eof()) .AND. SA1->A1_FILIAL == "03"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de Clientes" )
    
	//Deleta registro
	SA1->(Reclock("SA1",.F.))
	SA1->(dbDelete())
	SA1->(msUnlock())
	
	//Proximo registro
	SA1->(dbSkip())
	
End

//Clientes - Apaga os registros da Filial 01 (CEMA PONTA GROSSA)
dbSelectArea("SA1")
dbSetOrder(1)
SA1->(dbGoTop())
dbSeek( "04" )
While SA1->(!Eof()) .AND. SA1->A1_FILIAL == "04"
	
	//Regua Processamento
	IncProc( "Compartilhando cadastro de Clientes" )
    
	//Deleta registro
	SA1->(Reclock("SA1",.F.))
	SA1->(dbDelete())
	SA1->(msUnlock())
	
	//Proximo registro
	SA1->(dbSkip())
	
End

//Abre SA1 em modo exclusivo
SA1->(dbCloseArea())

//Clientes - Limpa o campo filial
_cUpdate := " UPDATE SA1010 "
_cUpdate += " SET A1_FILIAL = '  ' "
_cUpdate += " WHERE D_E_L_E_T_ = ' ' "
_cUpdate += " AND A1_FILIAL = '02' "
If (TCSQLExec(_cUpdate) < 0)
	_lComita :=.F.
   	Return MsgStop("TCSQLError() " + TCSQLError())
EndIf

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("SA1")
	SX2->(Reclock("SX2",.F.))
	SX2->X2_MODO    := "C"
	SX2->X2_MODOUN  := "C"
	SX2->X2_MODOEMP := "C"
	SX2->(msUnlock())		
Else
	Alert("Não localizou SA1 no SX2 !!!")
EndIf

//Atualiza SX2 na ARUMA
_cArq  := "SX2030" 
dbUseArea(.T.,"CTREECDX",_cArq,'SX2030',.T.,.F.)
dbSetIndex(FileNoExt(_cArq))
dbSelectArea("SX2030")
dbsetorder(1)
dbgotop()
If dbSeek("SA1")
	SX2030->(Reclock("SX2030",.F.))
	SX2030->X2_ARQUIVO := "SA1010"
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
±±³Descri‡„o ³ Cria aHeader do SA1                           	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GET_AHEAD()

Local _aSaveArea:= GetArea()
Local _aFora		:= {"A1_A_C0101","A1_A_C0103","A1_A_C0104","A1_A_C0300","A1_T_FLAG"}

// Montagem da matriz aHeader CEMA
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SA1")
While !EOF() .And. (x3_arquivo == "SA1")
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
DbSeek("SA1")
While !EOF() .And. (x3_arquivo == "SA1")
	If 	x3Uso(x3_usado) 
		If Ascan(_aFora,Trim(X3_CAMPO)) <= 0 .AND. SX3->X3_CONTEXT <> "V"
			AADD(_aHeaderAR,{ TRIM(X3Titulo()),x3_campo,})
		EndIF
	EndIF
	dbSkip()
EndDO
SX3030->(dbCloseArea())

Return
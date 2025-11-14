#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ VOL_CLIE ³AUTOR: ³ Luis Albeto           ³DATA: ³ 21/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Programa que volta o processamento efetuado de aglutincao no ³±±
±±³          ³ cadastro de clientes.                                        ³±±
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

User Function VOL_CLIE()

//Variaveis Privadas
Private _aCampos := {}
Private _aHeaderCE := {} //aheader Cema
Private _aHeaderAR := {} //aheader Aruma
Private _lcomita   := .t.
Private _cEnter    := Chr(13)

//Soh pode ser executado na empresa CEMA Cabreuva
If SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"

	//Confirma execucao da rotina
	If MsgYesNo("Esse programa irá migrar o cadastro de clientes das filiais Manaus,Ponta Grossa,Sergipe e Teresina para "+ ; 
		"o cadastro de Cabreuva, irá atualizar o histórico de movimentações além de compartilhar o cadastro de Cabreuva. Deseja realmente contiuar?")
		
		//Carrega array com os campos a serem alterados
		GET_FIELDS()
		
		BeginTran() //Abre a transacao
		Processa({||ATU_FLAG('01')}, "Aguarde, limpando flag tabelas empr:01" ) //Limpa os campos de flag CEMA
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
			Return MsgStop("Falha limpeza da base de dados da CEMA")
		EndIf

		BeginTran() //Abre a transacao
		Processa({||ATU_FLAG('03')}, "Aguarde, limpando flag tabelas empr:03" ) //Limpa os campos de flag ARUMA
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
			Return MsgStop("Falha limpeza da base de dados da ARUMA")
		EndIf
		
		dbSelectArea("ZZZ")
		dbSetOrder(1)
		dbSeek( xFilial("ZZZ") + "C" )
		While ZZZ->(!Eof() .AND. ZZZ->ZZZ_TIPO == "C" )

			Reclock("ZZZ",.F.)
			ZZZ->ZZZ_MAN := ""
			ZZZ->ZZZ_ARJ := ""
			ZZZ->ZZZ_PTG := ""
			ZZZ->ZZZ_EST := ""
			ZZZ->ZZZ_ISABEL := ""
			ZZZ->ZZZ_TER := ""
			ZZZ->(Msunlock())

			ZZZ->(dbSkip())

		End		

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

	aAdd( _aCampos , { ZZZ->ZZZ_TABELA , ZZZ->ZZZ_ALIAS , ZZZ->ZZZ_COL3 , ZZZ->ZZZ_COL4 , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	ZZZ->(dbSkip())
	
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ATU_FLAG  ³ Autor ³ Luis Alberto          ³ Data ³ 28/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpa os campos de flag das tabelas a serem alteradas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ATU_FLAG(_cEmpr)

Local _nQtdReg := Len(_aCampos)
Local _cAlsAnt := ""

//Tamanho da regua de processamento
ProcRegua(_nQtdReg*2)

For _nI:=1 To _nQtdReg

	//Regua Processamento
	IncProc( "Atualizando tabela: " + _aCampos[_nI,1] )

	//Alias da tabela a ser atualizada
	_cAlias := _aCampos[_nI,1]   //Tabela 
	_cCodigo:= _aCampos[_nI,2]   //Codigo cliente
	_cLoja  := _aCampos[_nI,3]   //Loja
	_cFldFil := _aCampos[_nI,4]  //Filial tabela
	_cFldFlg := _aCampos[_nI,6]  //Flag alteracao
	
	//Query de update
	If _cAlias $ ('ZZC') //Tabela compartilhada. Aruma estah utilizando a tabela da CEMA
		_cUpdate := " UPDATE " + _cAlias + "010 "
    Else
		_cUpdate := " UPDATE " + _cAlias + _cEmpr+"0 "
	Endif
	If _cAlias $ ('PB4/PB5/PB6/PB7/PB8/PBA/PBB/PBC/PBE/PBF/ZZB/PAB') //Tabelas do onsite. O codigo on site eh composto pelo codigo do cliente + loja
		_cUpdate += " SET " + _cCodigo + " = TRIM(" + _cFldFlg +") "
	Else
		_cUpdate += " SET " + _cCodigo+ " = substr(" + _cFldFlg+",1,6) "
		If !Empty(_cLoja) .and. _cAlias <>"ZZC" 
			_cUpdate += " , " + _cLoja+ " = substr(" + _cFldFlg+",7,2) "
		EndIf
    Endif
	_cUpdate += " WHERE D_E_L_E_T_ = ' ' "
	If _cAlias $ ('ZZC') //Tabela compartilhada. Campo filial contido no campo ZZC_FILORI 
		_cUpdate += " AND ZZC_EMPORI = '"+_cEmpr+"' " 
    Endif
	_cUpdate += " AND "+_cFldFlg + " <> ' '"

	MemoWrite("\SYSTEM\QUERY\COM_CLIE_VOL_RET_CLI" + _cEmpr+"_"+"_"+ _cCodigo + ".SQL",_cUpdate)
	If (TCSQLExec(_cUpdate) < 0)
		_lComita :=.F.
    	Return MsgStop("TCSQLError() " + TCSQLError())
	EndIf	

Next

For _nI:=1 To _nQtdReg

	//Regua Processamento
	IncProc( "Limpando flag: " + _aCampos[_nI,1] )

	//Alias da tabela a ser atualizada
	_cAlias  := _aCampos[_nI,1]  //Tabela 
	_cFldFlg := _aCampos[_nI,6]  //Flag alteracao

	If Alltrim(_cAlsAnt) <> Alltrim(_cAlias)
	
		//Query de update
		If _cAlias $ ('ZZC') //Tabela compartilhada. Aruma esta utilizando a tabela da CEMA
			_cUpdate := " UPDATE " + _cAlias + "010 "
	    Else
			_cUpdate := " UPDATE " + _cAlias + _cEmpr+"0 "
		Endif
		_cUpdate += " SET " + _cFldFlg + " = ' ' "	
		_cUpdate += " WHERE D_E_L_E_T_ = ' ' "
		If _cAlias $ ('ZZC') //Tabela compartilhada. Campo filial contido no campo ZZC_FILORI 
			_cUpdate += " AND ZZC_EMPORI = '"+_cEmpr+"' " 
	    Endif
	   	_cUpdate += " AND " + _cFldFlg + " <> ' ' "	
	
		MemoWrite("\SYSTEM\QUERY\COM_CLIE_VOL_LIMPA_FLAG" + _cEmpr+"_"+"_"+ _cAlias + ".SQL",_cUpdate)
		If (TCSQLExec(_cUpdate) < 0)
			_lComita :=.F.
	    	Return MsgStop("TCSQLError() " + TCSQLError())
		EndIf
	
	EndIf
	
	_cAlsAnt := Alltrim(_cAlias)
		
Next

Return
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ COM_CTBA ³AUTOR: ³ Felipe Geraldo        ³DATA: ³ 28/02/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Programa que compartilha os cadastros do SIGACTB de Aruma    ³±±
±±³          ³ mantendo os cadastros da filial 01 como principal            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PROGRAMADOR³  DATA  ³ ALTERACAO OCORRIDA 				                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³   			                                     	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM_CTBA()

//Variaveis Privadas
Private _aCampos := {}

//Soh pode ser executado na empresa CEMA CBV
If SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"

	//Confirma execucao da rotina
	If MsgYesNo("Esse programa irá compartilhar os cadastros do módulo Contabilidade Gerencial, deixando os registros "+ ; 
		"da filial Cabreúva para as demais filiais. Deseja realmente contiuar?")
		
		// *** ETAPA 1 - Carrega array com as tabelas que serao compartilhadas
		GET_TABLES()

		// *** ETAPA 2 - COMPARTILHA OS CADASTROS DE DE CABREUVA PARA TODAS AS FILIAIS
		Processa({||COMP_CAD()}, "Aguarde, compartilhando os cadastros..." )

	EndIf

Else
	Alert("Para executar essa rotina deve estar conectado a empresa CEMA CABREÚVA")
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GET_TABLES³ Autor ³ Felipe Geraldo        ³ Data ³ 28/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array com as tabelas a serem compartilhados	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GET_TABLES()

aAdd( _aCampos , { "CT1" , "CT1_FILIAL" })
aAdd( _aCampos , { "CT8" , "CT8_FILIAL" })
aAdd( _aCampos , { "CT9" , "CT9_FILIAL" })
aAdd( _aCampos , { "CTA" , "CTA_FILIAL" })
aAdd( _aCampos , { "CTB" , "CTB_FILIAL" })
aAdd( _aCampos , { "CTD" , "CTD_FILIAL" })
aAdd( _aCampos , { "CTE" , "CTE_FILIAL" })
aAdd( _aCampos , { "CTG" , "CTG_FILIAL" })
aAdd( _aCampos , { "CTH" , "CTH_FILIAL" })
aAdd( _aCampos , { "CTJ" , "CTJ_FILIAL" })
aAdd( _aCampos , { "CTL" , "CTL_FILIAL" })
aAdd( _aCampos , { "CTO" , "CTO_FILIAL" })
aAdd( _aCampos , { "CTR" , "CTR_FILIAL" })
aAdd( _aCampos , { "CTS" , "CTS_FILIAL" })
aAdd( _aCampos , { "CV5" , "CV5_FILIAL" })
aAdd( _aCampos , { "CV9" , "CV9_FILIAL" })
aAdd( _aCampos , { "CVA" , "CVA_FILIAL" })
aAdd( _aCampos , { "CVB" , "CVB_FILIAL" })
aAdd( _aCampos , { "CVC" , "CVC_FILIAL" })
aAdd( _aCampos , { "CVD" , "CVD_FILIAL" })
aAdd( _aCampos , { "CVE" , "CVE_FILIAL" })
aAdd( _aCampos , { "CVF" , "CVF_FILIAL" })
//aAdd( _aCampos , { "CTT" , "CTT_FILIAL" })
//aAdd( _aCampos , { "CT5" , "CT5_FILIAL" })
//aAdd( _aCampos , { "CTN" , "CTN_FILIAL" })
//aAdd( _aCampos , { "CTP" , "CTP_FILIAL" })

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COMP_CAD ³ Autor ³ Felipe Geraldo        ³ Data ³ 28/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compartilha os cadastros									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COMP_CAD()

//Variaveis locais
Local _cUpdate := ""
Local _cAlias  := ""
Local _cFldFil := ""
Local _cCondic := ""
Local _nQtdReg := Len(_aCampos)

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

For _nI:=1 To _nQtdReg

	//Atualiza as variaveis
	_cAlias  := _aCampos[_nI,1]
	_cFldFil := _aCampos[_nI,2]
	_cCondic := _cAlias + "->" + _cFldFil

	//Regua Processamento
	IncProc( "Compartilhando tabela: " + _cAlias )

	//Query que compartilha os registros da filial 02
	_cUpdate := " UPDATE " + _cAlias + "010 "
	_cUpdate += " SET " + _cFldFil + " = ' ' "
	_cUpdate += " WHERE D_E_L_E_T_ = ' ' "
	_cUpdate += " AND " + _cFldFil + " = '02' " 
	TcSqlExec(_cUpdate)
	MemoWrite("\SYSTEM\QUERY\COM_CTB_" + _cAlias + ".SQL",_cUpdate)
	
	//Apaga os registros da filial 01
	/*
	dbSelectArea(_cAlias)
	dbSetOrder(1)
	dbGoTop()
	dbSeek( "01" )
	While !Eof() .AND. &(_cCondic) == "01"

		//Deleta registro
		Reclock(_cAlias,.F.)
		dbDelete()
		msUnlock()
	
		//Proximo registro
		dbSkip()
	
	End

	//Apaga os registros da filial 03
	dbSelectArea(_cAlias)
	dbSetOrder(1)
	dbGoTop()
	dbSeek( "03" )
	While !Eof() .AND. &(_cCondic) == "03"

		//Deleta registro
		Reclock(_cAlias,.F.)
		dbDelete()
		msUnlock()
	
		//Proximo registro
		dbSkip()
	
	End

	//Apaga os registros da filial 04
	dbSelectArea(_cAlias)
	dbSetOrder(1)
	dbGoTop()
	dbSeek( "04" )
	While !Eof() .AND. &(_cCondic) == "04"

		//Deleta registro
		Reclock(_cAlias,.F.)
		dbDelete()
		msUnlock()
	
		//Proximo registro
		dbSkip()
	
	End		
	*/
	
	//Fecha a tabela
	dbCloseArea()

	//Abre a tabela em modo exclusivo e excuta o Pack
	/*
	If ChkFile(_cAlias , .T.)
		__dbPack()
	Else
		Alert("Não foi possivel abrir o " + _cAlias + " em modo exclusivo. Pack não será efetuado !!!")
	EndIf
	*/
    
	//Altera o modo da tabela no SX2
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek(_cAlias)
		SX2->(Reclock("SX2",.F.))
		SX2->X2_MODO    := "C"
		SX2->X2_MODOUN  := "C"
		SX2->X2_MODOEMP := "C"
		SX2->(msUnlock())		
	EndIf
	
	//Atualiza SX2 na ARUMA
	_cArq  := "SX2030"
	dbUseArea(.T.,"CTREECDX",_cArq,'SX2030',.T.,.F.)
	dbSetIndex(FileNoExt(_cArq))
	dbSelectArea(_cArq)
	dbsetorder(1)
	dbgotop()
	If dbSeek(_cAlias)
		SX2030->(Reclock("SX2030",.F.))
		SX2030->X2_ARQUIVO := _cAlias + "010"
		SX2030->X2_MODO    := "C"
		SX2030->X2_MODOUN  := "C"
		SX2030->X2_MODOEMP := "C"
		SX2030->(msUnlock())		
	EndIf

	SX2030->(dbCloseArea())

	//Atualiza SX2 na DISTRIBUIDORA
	_cArq  := "SX2090"
	dbUseArea(.T.,"CTREECDX",_cArq,'SX2090',.T.,.F.)
	dbSetIndex(FileNoExt(_cArq))
	dbSelectArea(_cArq)
	dbsetorder(1)
	dbgotop()
	If dbSeek(_cAlias)
		SX2090->(Reclock("SX2090",.F.))
		SX2090->X2_ARQUIVO := _cAlias + "010"
		SX2090->X2_MODO    := "C"
		SX2090->X2_MODOUN  := "C"
		SX2090->X2_MODOEMP := "C"
		SX2090->(msUnlock())		
	EndIf

	SX2090->(dbCloseArea())	
	
	//Atualiza SX2 na HOLDING
	_cArq  := "SX2120"
	dbUseArea(.T.,"CTREECDX",_cArq,'SX2120',.T.,.F.)
	dbSetIndex(FileNoExt(_cArq))
	dbSelectArea(_cArq)
	dbsetorder(1)
	dbgotop()
	If dbSeek(_cAlias)
		SX2120->(Reclock("SX2120",.F.))
		SX2120->X2_ARQUIVO := _cAlias + "010"
		SX2120->X2_MODO    := "C"
		SX2120->X2_MODOUN  := "C"
		SX2120->X2_MODOEMP := "C"
		SX2120->(msUnlock())		
	EndIf

	SX2120->(dbCloseArea())

	//Atualiza SX2 na CROWN BRASIL
	_cArq  := "SX2200"
	dbUseArea(.T.,"CTREECDX",_cArq,'SX2200',.T.,.F.)
	dbSetIndex(FileNoExt(_cArq))
	dbSelectArea(_cArq)
	dbsetorder(1)
	dbgotop()
	If dbSeek(_cAlias)
		SX2200->(Reclock("SX2200",.F.))
		SX2200->X2_ARQUIVO := _cAlias + "010"
		SX2200->X2_MODO    := "C"
		SX2200->X2_MODOUN  := "C"
		SX2200->X2_MODOEMP := "C"
		SX2200->(msUnlock())		
	EndIf

	SX2200->(dbCloseArea())	
	
	//Atualiza SX2 na CROWN patrimonial
	_cArq  := "SX2250"
	dbUseArea(.T.,"CTREECDX",_cArq,'SX2250',.T.,.F.)
	dbSetIndex(FileNoExt(_cArq))
	dbSelectArea(_cArq)
	dbsetorder(1)
	dbgotop()
	If dbSeek(_cAlias)
		SX2250->(Reclock("SX2250",.F.))
		SX2250->X2_ARQUIVO := _cAlias + "010"
		SX2250->X2_MODO    := "C"
		SX2250->X2_MODOUN  := "C"
		SX2250->X2_MODOEMP := "C"
		SX2250->(msUnlock())		
	EndIf

	SX2250->(dbCloseArea())		

	//Atualiza SX2 na CEMA CONSOLIDADA
	_cArq  := "SX2260"
	dbUseArea(.T.,"CTREECDX",_cArq,'SX2260',.T.,.F.)
	dbSetIndex(FileNoExt(_cArq))
	dbSelectArea(_cArq)
	dbsetorder(1)
	dbgotop()
	If dbSeek(_cAlias)
		SX2260->(Reclock("SX2260",.F.))
		SX2260->X2_ARQUIVO := _cAlias + "010"
		SX2260->X2_MODO    := "C"
		SX2260->X2_MODOUN  := "C"
		SX2260->X2_MODOEMP := "C"
		SX2260->(msUnlock())		
	EndIf

	SX2260->(dbCloseArea())		
	
	//Atualiza SX2 na ARUMA CONSOLIDADA
	_cArq  := "SX2270"
	dbUseArea(.T.,"CTREECDX",_cArq,'SX2270',.T.,.F.)
	dbSetIndex(FileNoExt(_cArq))
	dbSelectArea(_cArq)
	dbsetorder(1)
	dbgotop()
	If dbSeek(_cAlias)
		SX2270->(Reclock("SX2270",.F.))
		SX2270->X2_ARQUIVO := _cAlias + "010"
		SX2270->X2_MODO    := "C"
		SX2270->X2_MODOUN  := "C"
		SX2270->X2_MODOEMP := "C"
		SX2270->(msUnlock())		
	EndIf

	SX2270->(dbCloseArea())		

Next

Return
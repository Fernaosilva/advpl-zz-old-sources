#INCLUDE "RWMAKE.CH"
#INCLUDE "MSOLE.CH"
#INCLUDE "GPEWORD.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFIN41 ³ Autor ³ Felipe Geraldo        ³ Data ³ 28/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera carta de credito do cliente								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Financeiro - Chamado 307868									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN41()

//Grupo de perguntas
Local _cPerg := "Z_FIN41PER"

//Perguntas
ValidPerg(_cPerg)

If Pergunte(_cPerg,.T.)  
	FIN41WRD()
Endif

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN41WRD ³ Autor ³ Felipe Geraldo        ³ Data ³ 28/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza as variaveis e integra com o word					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN41WRD()

//VARIAVEIS LOCAIS
Local _cPathDot     := cGetFile('Modelos Word(.DOT ou .DOTX)|*.*','Selecione o Modelo',0,'C:\TEMP\',.T.,GETF_LOCALHARD+GETF_NETWORKDRIVE,.T.)
Local _cQuery	    := ""
Local _cNomeFil     := ""
Local _cEndFil      := ""
Local _cTelFil      := ""
Local _cCityFil     := ""
Local _cNumSeq      := ""
Local _cDiaSemana   := ""
Local _cMesExtenso  := ""
Local _cNumNF       := ""
Local _cNomeCli     := ""
Local _cRazaoSocial := ""
Local _cEnderCli    := ""
Local _cCepCli      := ""
Local _cCityCli     := ""
Local _cEstCli      := ""
Local _nValorNF     := 0
Local _nDiaMes      := 0
Local _nAno         := 0
Local _nNumSeq      := GetMv("CE_SEQNCC")

//VARIAVEIS PRIVADAS
Private	hWord

//Valida se ja existe o alias
If Select("TRBSF1") > 0
	TRBSF1->(dbCloseArea())
EndIf

If Empty(_cPathDot)
	Return
ElseIf Right(UPPER(_cPathDot),4) <> ".DOT" .AND. Right(UPPER(_cPathDot),5) <> ".DOTX"
	Alert("Arquivo inválido. Selecione um modelo com extensão .DOT ou .DOTX!!!")
	Return
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT * "
_cQuery	+= " FROM " + RetSqlName("SF1") + " SF1 "
_cQuery	+= " WHERE SF1.D_E_L_E_T_ <> '*' "
_cQuery	+= " AND F1_FILIAL  = '" + xFilial("SF1") + "' "
_cQuery	+= " AND F1_TIPO    = 'D' "
_cQuery	+= " AND F1_DOC     = '" + MV_PAR01 + "' "
_cQuery	+= " AND F1_SERIE   = '" + MV_PAR02 + "' "
_cQuery	+= " AND F1_FORNECE = '" + MV_PAR03 + "' "
_cQuery	+= " AND F1_LOJA    = '" + MV_PAR04 + "' "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSF1",.T.,.T.)

//Busca o maior valor do campo PC6_CODTAB na filial atual
dbSelectArea("TRBSF1")
TRBSF1->(dbGoTop())
If TRBSF1->(!Eof())

	// Inicializa o WinWord
	hWord := OLE_CreateLink()
	// Seto a propriedade de visibilidade do word
	OLE_SetProperty( hWord, oleWdVisible,   .T. )
	// Seto a propriedade de impressão (segundo plano .T. ou .F.)
	OLE_SetProperty( hWord, oleWdPrintBack, .F. )
	// Cria uma Nova Página
	OLE_NewFile(hWord,_cPathDot)
	
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek( xFilial("SA1") + TRBSF1->F1_FORNECE + TRBSF1->F1_LOJA )
	
	// Atualiza variaveis
	If SM0->M0_CODIGO == "01"
		_cNomeFil := "CROWN EMBALAGENS METALICAS DA AMAZONIA S.A."
	ElseIf SM0->M0_CODIGO == "03"
		_cNomeFil := "ARUMÃ PRODUTORA DE EMBALAGENS DO SERGIPE LTDA"
	Else
		_cNomeFil := Alltrim(SM0->M0_NOMECOM)
	EndIf
	_cEndFil      := Alltrim(SM0->M0_ENDENT) + " - " + Alltrim(SM0->M0_CIDENT) + " - " + Alltrim(SM0->M0_ESTENT)
	_cTelFil      := "(0xx11) 4529-1042"
	_cCityFil     := Capital(Alltrim(SM0->M0_CIDENT))
	_cNumSeq      := StrZero(_nNumSeq,4)
	_cDiaSemana   := Alltrim(DIASEMANA(DATE())) + " feira"
	_cMesExtenso  := MesExtenso()
	_cNumNF       := TRBSF1->F1_DOC
	_cNomeCli     := Alltrim(SA1->A1_NREDUZ)
	_cRazaoSocial := Alltrim(SA1->A1_NOME)
	_cEnderCli    := Alltrim(SA1->A1_END)
	_cCepCli      := SA1->A1_CEP
	_cCityCli     := Alltrim(SA1->A1_MUN)
	_cEstCli      := Alltrim(SA1->A1_EST)
	_nValorNF     := TRBSF1->F1_VALBRUT
	_nDiaMes      := Day(DATE())
	_nAno         := Year(DATE())

	//Montagem das variaveis do cabecalho
	OLE_SetDocumentVar(hWord, '_cNomeFil'	 , _cNomeFil)
	OLE_SetDocumentVar(hWord, '_cEndFil'	 , _cEndFil)
	OLE_SetDocumentVar(hWord, '_cTelFil'	 , _cTelFil)
	OLE_SetDocumentVar(hWord, '_cCityFil'	 , _cCityFil)
	OLE_SetDocumentVar(hWord, '_cNumSeq'	 , _cNumSeq)
	OLE_SetDocumentVar(hWord, '_cDiaSemana'	 , _cDiaSemana)
	OLE_SetDocumentVar(hWord, '_nDiaMes'     , _nDiaMes)
	OLE_SetDocumentVar(hWord, '_cMesExtenso' , _cMesExtenso)
	OLE_SetDocumentVar(hWord, '_nAno'	     , _nAno)
	OLE_SetDocumentVar(hWord, '_cNumNF'	     , _cNumNF)
	OLE_SetDocumentVar(hWord, '_cNomeCli'	 , _cNomeCli)
	OLE_SetDocumentVar(hWord, '_cRazaoSocial', _cRazaoSocial)
	OLE_SetDocumentVar(hWord, '_cEnderCli'	 , _cEnderCli)
	OLE_SetDocumentVar(hWord, '_cCityCli'	 , _cCityCli)
	OLE_SetDocumentVar(hWord, '_cEstCli'	 , _cEstCli)
	OLE_SetDocumentVar(hWord, '_cCepCli'	 , _cCepCli)
	OLE_SetDocumentVar(hWord, '_nValorNF'	 , Alltrim(Transform(_nValorNF,"@E 9,999,999,999.99")) )
	OLE_UpdateFields(hWord)	// Atualizando as variaveis do documento do Word
	
	//Incrementa o contador de NCC
	PUTMV("CE_SEQNCC",_nNumSeq+1)
	
	//Encerrando o Link com o Documento                                      ³
	If MsgYesNo("Deseja Fechar o Arquivo ? ")
		OLE_CloseFile( hWord )//fecha o arquivo do word
		OLE_CloseLink( hWord )
	EndIf

EndIf

//Valida se ja existe o alias
If Select("TRBSF1") > 0
	TRBSF1->(dbCloseArea())
EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg(_cPerg)

//Variaveis Locais
Local _aArea := GetArea()
Local _aRegs := {}

//Perguntas
aAdd(_aRegs,{_cPerg,"01","Nro da NF","","","MV_CH1","C",09,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SF1","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Serie NF" ,"","","MV_CH2","C",03,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Cliente"  ,"","","MV_CH3","C",06,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","","","",""})
aAdd(_aRegs,{_cPerg,"04","Loja"     ,"","","MV_CH4","C",02,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//Atualizacao do SX1 com os parametros criados
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

//Retorna ambiente original
RestArea(_aArea)

Return()
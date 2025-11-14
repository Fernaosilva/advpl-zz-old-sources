#Include "protheus.ch"
#Include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUCOM42 ³ Autor ³ Felipe Geraldo        ³ Data ³ 16/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Atualizacao da taxa da moeda 7 (PTAX Medio)		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A033/10 - TABELA DE PRECOS - Chamado 268694			³±±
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

User Function ALUCOM42()

//Variaveis Locais
Local _cPerg := "Z_ALUCOM42"
Local _nOpcA := 0

//Perguntas
COM42PER(_cPerg)

//Se confirmou as perguntas
If Pergunte(_cPerg,.T.)

	//Monta Tela Inicial
	_oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Atualização da Taxa da Moeda 7 - PTAX Médio",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
	@ 02,010 SAY "Essa rotina tem como função atualizar a taxa da Moeda 7 - PTAX Médio em um "
	@ 12,010 SAY "determinado período, com base nos parâmetros informados."
	@ 45,170 BMPBUTTON TYPE 05 ACTION (Pergunte(_cPerg))
	
	bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
	bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
	bInit   := {|| EnchoiceBar(_oDlg, bOk, bCancel) }
	oSend( _oDlg, "Activate",,,,.T.,,, bInit )
	
	//Se cancelou
	If _nOpcA == 0
		Return
	EndIf
		
	//Atualiza a taxa do periodo informado
	Processa({||COM42ATU()}, "Aguarde, Atualizando a taxa do período..." )

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM42ATU ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a taxa da moeda 7 no periodo informado				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM42ATU()

//Variaveis Locais
Local _cPath     := "\SYSTEM\LOG\"
Local _cFile     := _cPath + "LOG_MOEDA7_" + DtoS(ddatabase) + ".LOG"
Local _cTexto 	 := "DATAS NÃO ATUALIZADAS" + CHR(13)+CHR(10)
Local _nQtdReg   := 0
Local _nTaxaM7   := 0
Local _dDataIni  := StoD("")
Local _dDataFim  := StoD("")
Local _dDataAux  := StoD("")
Local _lContinua := .T.
Local _lNaoEncon := .F.

//Valida Parametros
If Empty(MV_PAR01)
	_lContinua := .F.
	MsgInfo( "Data inicial não informada!!!" , "Não Permitido" )
ElseIf Empty(MV_PAR02)
	_lContinua := .F.
	MsgInfo( "Data final não informada!!!" , "Não Permitido" )
ElseIf MV_PAR01 > MV_PAR02
	_lContinua := .F.
	MsgInfo( "Data inicial não pode ser maior que a data final!!!" , "Não Permitido" )
ElseIf MV_PAR03 <= 0
	_lContinua := .F.
	MsgInfo( "Taxa da Moeda 7 inválida" , "Não Permitido" )
EndIf

//Se parametros estao OK
If _lContinua

	//Atualiza variaveis
	_dDataIni := MV_PAR01
	_dDataFim := MV_PAR02
	_dDataAux := MV_PAR01
	_nTaxaM7  := MV_PAR03
	_nQtdReg  := MV_PAR02 - MV_PAR01

	//Tamanho da regua
	ProcRegua(_nQtdReg)
	
	//Atualiza a taxa de todos os dias do periodo
	While _dDataAux <= _dDataFim
		
		//Incrementa a regua
		IncProc( "Atualizando a Taxa da Moeda 7 no dia: " + DtoC(_dDataAux) )
		
		//Posiciona o registro e atualiza a taxa do dia
		dbSelectArea("SM2")
		dbSetOrder(1)
		If dbSeek( DtoS(_dDataAux) )
			SM2->(Reclock("SM2",.F.))
			SM2->M2_MOEDA7 := _nTaxaM7
			SM2->(MsUnlock())
		Else
			_lNaoEncon := .T. //nao encontrou registro da data no SM2
			_cTexto += "DATA: " + DtoC(_dDataAux) + CHR(13)+CHR(10)
		EndIf

		//Proximo dia
		_dDataAux := _dDataAux + 1
		
	End

	//Se nao localizou alguma data no SM2
	If _lNaoEncon
		MsgInfo( "Não foi atualizada a taxa de uma ou mais datas do período solicitado pois não existe nenhuma moeda cadastrada no(s) dia(s). " +; 
				  "Para maiores detalhes, verifique o arquivo de LOG gravado na pasta C:\TEMP !!!" , "Inconsistência" )
		MemoWrite( _cFile , _cTexto) //GRava as datas não encontradas no LOG
		CpyS2T( _cFile , "C:\TEMP\", .F. ) // Copia arquivo de LOG do servidor para pata temp local
	EndIf

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM42PER ³ Autor ³ Felipe Geraldo        ³ Data ³ 16/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXP_C1 - Grupo de Perguntas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM42PER(_cPerg)

//Cria as Perguntas no SX1
PutSX1(_cPerg,"01","Data Inicial"   ,"","","MV_CH1","D",08,0,0,"G","","","",,"MV_PAR01","","","","","","","","","","","","","","","","",{"Dt. inicio p/atualização da taxa moeda 7"})
PutSX1(_cPerg,"02","Data Final"     ,"","","MV_CH2","D",08,0,0,"G","","","",,"MV_PAR02","","","","","","","","","","","","","","","","",{"Data fim p/atualização da taxa moeda 7"})
PutSX1(_cPerg,"03","Taxa da Moeda 7","","","MV_CH3","N",11,5,0,"G","","","",,"MV_PAR03","","","","","","","","","","","","","","","","",{"Taxa da moeda 7 a ser utilizada"})

Return
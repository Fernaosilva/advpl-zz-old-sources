#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA420NAR ³ Autor ³ Ricardo Lima                  ³ Data ³31/07/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ PE na rotina de geracao de arquivo ao banco que muda o nome do     ³±±
±±³          ³ arquivo de saida - Chamado: 301424                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de Entrada padrao do Siga.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIN                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³   Motivo da Alteracao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ricardo lima³14/11/14³301424 ³alterado caminha para salvar o arquivo de remessa³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³06/03/15³316177 ³ MUDA OPCAO DE FINNET DE PARAMETRO PARA MSGYESNO ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³24/04/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET             ³±±
±±³            ³        ³       ³ Valida se nos parametros ha borderos normais e  ³±±
±±³            ³        ³       ³ via van. Se houver somente via van gera arquivo ³±±
±±³            ³        ³       ³ na pasta de saida da finnet					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre MRC      ³21/07/16³346263 ³ Criado parametro CE_DIRREM                   ³±±
±±³               ³        ³       ³ para facilitar futuras manutencoes           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function FA420NAR()

Local _aAreaAtu := GetArea()
Local _aAreaSEA := SEA->(GetArea())
Local cArqSaida := PARAMIXB			// parametro 1 - nome do arquivo de saida.
Local cNomeAnt	:= "" 				// novo nome do arquivo de saida.
Local cEndArq	:= ""
Local _tppag	:= ""
Local _codfil	:= ""
Local _cBordIni := MV_PAR01
Local _cBordFim := MV_PAR02
Local _lBorVVan := .F.				//Bordero via Van
Local _lBorNorm := .F.				//Bordero Normal

//Felipe - 24/04/16 - Chamado 346263 -  Valida se ha borderos normais e via van nos parametros
dbSelectArea("SEA")
dbSetOrder(1)
dbSeek( xFilial("SEA") + _cBordIni )
While SEA->(!Eof()) .AND. SEA->EA_NUMBOR >= _cBordIni .AND. SEA->EA_NUMBOR <= _cBordFim
	If SEA->EA_TIPOPAG == "21"
		_lBorVVan := .T.
	Else
		_lBorNorm := .T.
	EndIf		
	SEA->(dbSkip())
End

//Felipe - 24/04/16 - Chamado 346263 - Nao permite se houver os 2 tipos de borderos
If _lBorNorm .AND. _lBorVVan
	MsgStop("Não é permitido gerar arquivos de borderos normais e via van na mesma execução. Altere os parametros e execute novamente!!!")
	RestArea(_aAreaSEA)
	RestArea(_aAreaAtu)
	Return("")
EndIf

// RICARDO LIMA - 06/03/15
If _lBorVVan //PROCESSO DE GERACAO PELA FINNET

	If cEmpAnt = '01'
		if cfilant = '01'
			_codfil := "MAN"
		elseif cfilant = '02'
			_codfil := "CBV"
		elseif cfilant = '03'
			_codfil := "ARA"
		elseif cfilant = '04'
			_codfil := "PTG"
		elseif cfilant = '05'
			_codfil := "SERCEMA"
		elseif cfilant = '06'
			_codfil := "TERCEMA"
		Endif
	ElseIf cEmpAnt = '03'
		if cfilant = '01'
			_codfil := "SER"
		elseif cfilant = '02'
			_codfil := "STI"
		elseif cfilant = '03'
			_codfil := "TER"
		EndIf
	EndIf
	
	_tppag :=  ALLTRIM(Posicione("SEA",1,xFilial("SEA") + MV_PAR01 ,"EA_MODELO"))
	_tppag := SUBSTR(ALLTRIM(Posicione("SX5",1,xFilial("SX5")+"58"+alltrim(_tppag),"X5_DESCRI")),1,3)
	
	cNomeAnt := "PAG" + MV_PAR05 + _tppag + _codfil + DTOS(DATE())
	
	//Ricardo Lima - 14/11/14 - endereco fixo informado pelo financeiro
	//cEndArq := "\\192.168.10.214\dptos\o0055finnet\saida\" + cNomeAnt + MV_PAR01 + ".REM"
	//cEndArq := "\\192.168.10.214\dptos\o0055finnet\saida\teste\" + cNomeAnt + MV_PAR01 + ".REM"	
	cEndArq := GetMV("CE_DIRREM") + cNomeAnt + MV_PAR01 + ".REM"	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle de diretorio a ser gravado o arquivo de REMESSA

Else  // PROCESSO NORMAL
	cEndArq := PARAMIXB
EndIf

RestArea(_aAreaSEA)
RestArea(_aAreaAtu)

Return cEndArq

#include "rwmake.ch"
#include "topconn.ch"
#Include "PROTHEUS.CH"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUATF02 ³ Autor ³ Felipe Geraldo        ³ Data ³ 07.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua restore das tabelas do Atixo Fixo de DBF p/ Oracle  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Restore realizdo da filial corrente		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaATF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³chamado³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³12/01/18³362811³ Revisao Protheus 12                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUATF02()

Local _nOpca := 0
Local _dData := Date()
Local oButton1
Local oButton2
Local oGet1
Local oGroup1
Local oSay1
Local oSay2
Local oSay3
Local oSay4
Static oDlg

  DEFINE MSDIALOG oDlg TITLE "Ativo Fixo" FROM 000, 000  TO 315, 500 COLORS 0, 16777215 PIXEL

    @ 006, 008 GROUP oGroup1 TO 117, 238 PROMPT "Restore das Tabelas do Ativo Fixo" OF oDlg COLOR 0, 16777215 PIXEL
    @ 029, 022 SAY oSay1 PROMPT "Essa rotina tem a funcao de restaurar as tabelas do modulo de Ativo Fixo, na filial corrente, utilizando o backup realizado na data digitada." SIZE 177, 017 OF oDlg COLORS 0, 16777215 PIXEL
    @ 048, 022 SAY oSay2 PROMPT "ATENCAO: ESSA ROTINA IRA APAGAR O CONTEUDO DE TODAS TABELAS DO ATIVO, DA FILIAL, E RESTAURAR O BACKUP DA DATA INFORMADA!!!" SIZE 200, 015 OF oDlg COLORS 255, 16777215 PIXEL
    @ 070, 022 SAY oSay3 PROMPT "Data do backup a ser resturado:" SIZE 079, 014 OF oDlg COLORS 0, 16777215 PIXEL
    @ 068, 102 MSGET oGet1 VAR _dData SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 089, 022 SAY oSay4 PROMPT "ESSA ROTINA EXIGE ACESSO EXCLUSIVO NO MODULO, INCLUINDO FILIAIS" SIZE 201, 015 OF oDlg COLORS 0, 16777215 PIXEL
    @ 122, 150 BUTTON oButton1 PROMPT "Confirma" SIZE 037, 012 OF oDlg ACTION (ConfRest(_dData) , close(oDlg) )  PIXEL
    @ 122, 200 BUTTON oButton2 PROMPT "Cancela" SIZE 037, 012 OF oDlg ACTION (_nOpca := 0 , close(oDlg))  PIXEL

  ACTIVATE MSDIALOG oDlg CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CONFREST ³ Autor ³ Felipe Geraldo        ³ Data ³ 07.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra mensagem de exclusividade e confirma o restore      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamado pela funcao ALUATF02()    		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaATF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CONFREST(_dData)

If MsgYesNo("O modulo de ATIVO ficara indisponivel, para essa empresa e filiais, enquanto esse processo estiver em execucao. Confirma ?" ,"AVISO")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tenta abrir as tabelas e indices do ATIVO em modo exclusivo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   /*	MA280FLock("SN1") .And.;
	MA280FLock("SN2") .And.;
	MA280FLock("SN3") .And.;
	MA280FLock("SN4") .And.;
	MA280FLock("SN5") .And.;
	MA280FLock("SN6")*/ 
	
	OpenIndx("SN1")
	OpenIndx("SN2")
	OpenIndx("SN3")
	OpenIndx("SN4")
	OpenIndx("SN5")
	OpenIndx("SN6")

	Begin Transaction
	RestAtf(_dData)
	End Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha tabelas e indices modo exclusivo e abre compartilhadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbCloseAll()
	OpenFile(SubStr(cNumEmp,1,2))
	
	MsgInfo("Processo Encerrado.","Encerrado")
	Return
Else
	MsgInfo("Processo Cancelado.","Cancelado")
	Return
EndIf

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RESTATF  ³ Autor ³ Felipe Geraldo        ³ Data ³ 07.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua restore das tabelas do Atixo Fixo de DBF p/ Oracle  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamado pela funcao CONFREST()    		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaATF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³13.06.08    ³Katia(JMJ)     ³ Alterada a variavel cusuario p/cusername,³±±
±±³            ³               ³  devido a conversao para o P10.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Silva  ³22/06/17³      ³Revisao Atualizacao p/ Protheus 12        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RESTATF(_dData)

Local _cEmp   := SM0->M0_CODIGO
Local _cFil   := SM0->M0_CODFIL
Local _nDir  := MakeDir("\BKPATF\" + _cEmp + _cFil + "\" + DTOS(_dData) + "\")
Local _cPath  := "\BKPATF\" + _cEmp + _cFil + "\" + DTOS(_dData) + "\*.DBF"
Local _cPath1 := "\BKPATF\" + _cEmp + _cFil + "\" + DTOS(_dData) + "\"
Local _cUser  := Alltrim(cUserName)
Local _aFiles := Directory(_cPath)
Local _nX     := 1
Local _nQRegs := 0
Local _cUlDep := LastDay(_dData-30)
// Alex - 22/06/17
Local _cSnxCampo := ""
Local _cDbfCampo := ""
Local _cAlias := ""
Local _cArquivo := ""
Local _aStruct := ""
Local _nZ := 1
Local _cFilial := ""

If _nDir = 0
	MsgStop("Nao foi encontrado backup para essa filial na data digitada. Favor verificar.")
	DirRemove("\BKPATF\" + _cEmp + _cFil + "\" + DTOS(_dData) + "\")
	Return nil
EndIf

MsAguarde(,"Aguarde","Este processamento poderá levar alguns minutos...")

For _nX := 1 to Len(_aFiles)
	
	_cAlias   := SUBSTR(_aFiles[_nX,1],1,3)
	_cArquivo := _cPath1 + _aFiles[_nX,1]
	_nQRegs   := 0
	
	dbUseArea(.T.,"DBFCDXADS", _cArquivo, "CEATF" ,.F.,.F.)
	
	DbSelectArea("SX2")
	DbSetOrder(1)
	DbSeek(_cAlias)
	If SX2->X2_MODO = "E"
		_cFilial := xFilial(_cAlias)
	Else
		_cFilial := "  "
	EndIf
	
	DbSelectArea(_cAlias)
	DbSetOrder(1)
	DbGoTop()
	DbSeek(xFilial(_cAlias))
	_aStruct := dbStruct()
	While _cFilial = &((SUBSTR(_cAlias,2,2)) + "_Filial")
		If _nQRegs > 50000
			DbCommit()
			_nQRegs := 0
		EndIf
		RecLock(_cAlias,.F.)
		DbDelete()
		MsUnlock()
		_nQRegs += 1
		DbSkip()
	End
	
	DbCommit()
	_nQRegs := 0
	
	DBSelectArea("CEATF")
	DbGoTop()
	While !Eof()
		If _nQRegs > 50000
			DbCommit()
			_nQRegs := 0
		EndIf
		DbSelectArea(_cAlias)
		RecLock(_cAlias,.T.)
		For _nZ := 1 to Len(_aStruct)
			_cSnxCampo := _aStruct[_nZ,1]
			_cDbfCampo := "CEATF->" + _aStruct[_nZ,1]
			&_cSnxCampo := &_cDbfCampo
		Next
		MsUnlock()
		_nQRegs += 1
		DbSelectArea("CEATF")
		DbSkip()
	End
	
	DbCommit()
	
	DbSelectArea("CEATF")
	DbCloseArea()
	DbSelectArea(_cAlias)
	DbCloseArea()
	
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Parametro data do ultimo calculo depreciacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_ULTDEPR",_cUlDep)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo texto e atuliaza com o nome do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _cArqTxt := _cPath1 + "RESTATF.TXT"
Private _nHdl    := fCreate(_cArqTxt)
Private _cEOL    := "CHR(13)+CHR(10)"
Private _cCpo := ""

If Empty(_cEOL)
	_cEOL := CHR(13)+CHR(10)
Else
	_cEOL := Trim(_cEOL)
	_cEOL := &_cEOL
Endif

_cCpo	:= _cUser
_cCpo	+=	_cEol

fWrite(_nHdl,_cCpo,Len(_cCpo))
fClose(_nHdl)

Return
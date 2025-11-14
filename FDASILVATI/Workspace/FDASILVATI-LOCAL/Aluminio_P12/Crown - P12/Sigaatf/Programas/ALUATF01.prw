#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUATF01 ³ Autor ³ Felipe Geraldo        ³ Data ³ 06.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua backup das tabelas do Atixo Fixo em DBF	    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Backup realizdo da filial corrente		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaATF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³12/01/18³362811³compatibilizado para Protheus 12          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUATF01()

_nOpca := 0

_oDlg := oSend( MSDialog(), "New", 5, 10, 25, 63,"Backup das Tabelas do Ativo Fixo",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 40,18  SAY "Essa rotina tem a funcao de realizar backup das tabelas do modulo de"
@ 50,18  SAY "Ativo Fixo, na filial corrente."
@ 70,18  SAY "ATENCAO: CASO SEJA EXECUTADO O BACKUP MAIS DE UMA VEZ NA"
@ 80,18  SAY "MESMA DATABASE, OS ARQUIVOS SERAO SOBREPOSTOS!!!"

bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
bInit   := {|| EnchoiceBar(_oDlg, bOk, bCancel) }

oSend( _oDlg, "Activate",,,,.T.,,, bInit )

If _nOpca == 0
	Return
EndIf

MsAguarde({|| BkpAtf() },"Aguarde","Este processamento poderá levar alguns minutos...")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  BKPATF  ³ Autor ³ Felipe Geraldo        ³ Data ³ 06.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua backup das tabelas do Atixo Fixo em DBF		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamado pela funcao ALUATF01()    		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaATF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±13.06.08     ³Katia(JMJ)     ³ Alterada a variavel cusuario p/cusername,Ù±±
±±             ³               ³  devido a conversao para o P10.          Ù±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function BKPATF()

//Alex Borges ³ 19/07/17
Private _cEmp  := SM0->M0_CODIGO
Private _cFil  := SM0->M0_CODFIL
Private cIniFile	:= GetADV97()
Private _nDir  := 0 //MakeDir( GetPvProfString( GetEnvServer(), "RootPath", "ERROR", cIniFile ) + "\BKPATF\" + _cEmp + _cFil + "\" + DTOS(ddatabase) + "\")  //DirRemove("<PATH>")
Private _cPath := "BKPATF\" + _cEmp + _cFil + "\" + DTOS(ddatabase) + "\"
Private _cUser := Alltrim(cUserName)

//Alex Borges ³ 19/07/17
MakeDir("BKPATF\")
MakeDir("BKPATF\" + _cEmp + _cFil + "\")
MakeDir("BKPATF\" + _cEmp + _cFil + "\" + DTOS(ddatabase) + "\")

_nDir  := Directory( _cPath  , )

If len(_nDir) <> 0
	If !MsgYesNo("Ja existe um backup realizado nessa data. Deseja sobrepor ?" ,"AVISO")
		Return nil
	EndIf
EndIf

DBSelectArea("SX2")
DbSetOrder(1)
DbSeek("SN")
While !Eof() .AND. SUBSTR(SX2->X2_CHAVE,1,2) = "SN"
	
	_cArqDes := _cPath + ALLTRIM(SX2->X2_ARQUIVO) + '.dbf'
	
	If SX2->X2_MODO = "C"
		_cFil := " "
	Else
	   	_cFil := xFilial(SUBSTR(SX2->X2_CHAVE,1,3))
	EndIf
	
	//Alex Borges ³ 19/07/17
	CHKFILE( substr(SX2->X2_ARQUIVO,1,3) )	
		
	cQuery  := "SELECT * "
	cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " + SUBSTR(SX2->X2_CHAVE,2,2) + "_FILIAL = '" + _cFil + "' AND D_E_L_E_T_ <> '*' "
	cQuery  := ChangeQuery(cQuery)
	DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F.)
	DBSelectArea(SUBSTR(SX2->X2_ARQUIVO,1,3))
	
	_aStruct := dbStruct()
	_cArqOri := Criatrab(Nil,.F.)
	MsCreate(_cArqOri, dbStruct(), 'DBFCDXADS')
	DBUseArea(.T., "DBFCDXADS",_cArqOri,"TRB",.t.,.f.)
	
	DbSelectArea("TCQ")
	DbGotop()
	While !Eof()
		
		RecLock("TRB",.T.)
		
		For _n := 1 to Len(_aStruct)
			
			_TrbCampo := _aStruct[_n,1]
			_TcqCampo := "TCQ->" + _aStruct[_n,1]
			
			If _aStruct[_n,2] <> "D"
				TRB->&_TrbCampo := &_TcqCampo
			Else
				_dStruct := CTOD(SUBSTR(&_TcqCampo,7,2) + "/" + SUBSTR(&_TcqCampo,5,2) + "/" + SUBSTR(&_TcqCampo,1,4))
				TRB->&_TrbCampo := _dStruct
			EndIf
			
		Next
		
		MsUnlock()
		
		DbSelectArea("TCQ")
		DbSkip()
		
	End
	
	DBSelectArea("TRB")
	DBGotop()
	
	__CopyFile(Alltrim(_cArqOri)+'.dbf',_cArqDes)
	
	DbSelectArea("TCQ")
	DbCloseArea()
	DbSelectArea("TRB")
	DbCloseArea()
	
	Ferase(_cArqOri+".DBF")         // Elimina arquivos de Trabalho
	Ferase(_cArqOri+OrdBagExt())    // Elimina arquivos de Trabalho
	
	dbSelectArea("SX2")
	dbSkip()
	
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo texto e atuliaza com o nome do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private _cArqTxt := _cPath + "BKPATF.TXT"
Private _nHdl    := fCreate(_cArqTxt)
Private _cEOL    := "CHR(13)+CHR(10)"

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
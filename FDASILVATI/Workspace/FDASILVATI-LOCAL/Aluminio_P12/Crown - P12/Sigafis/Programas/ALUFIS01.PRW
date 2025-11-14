#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AluFIS01 ³ Autor ³ Felipe Geraldo        ³ Data ³ 06.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua backup das tabelas do CIAP em DBF		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Backup realizdo da filial corrente		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaATF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia (JMJ)   ³13/06/08³ Alterada a variavel cusuario p/cusername,    Ù±±
±±                ³        ³ devido a conversao para o P10.               Ù±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function AluFIS01()

_nOpca := 0

_oDlg := oSend( MSDialog(), "New", 5, 10, 15, 63,"Backup das Tabelas do CIAP",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 20,18  SAY "Essa rotina tem a funcao de realizar backup das tabelas do modulo de"
@ 30,18  SAY "CIAP, na filial corrente."
@ 50,18  SAY "ATENCAO: CASO SEJA EXECUTADO O BACKUP MAIS DE UMA VEZ NA"
@ 60,18  SAY "MESMA DATABASE, OS ARQUIVOS SERAO SOBREPOSTOS!!!"

bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
bInit   := {|| EnchoiceBar(_oDlg, bOk, bCancel) }

oSend( _oDlg, "Activate",,,,.T.,,, bInit )

If _nOpca == 0
	Return
EndIf

MsAguarde({|| BkpFis() },"Aguarde","Este processamento poderá levar alguns minutos...")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  BKPFis  ³ Autor ³ Felipe Geraldo        ³ Data ³ 06.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua backup das tabelas do CIAP em DBF	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamado pela funcao AluFis01()    		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFis                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Katia (JMJ)   ³13/06/08³ Alterada a variavel cusuario p/cusername,    Ù±±
±±                ³        ³ devido a conversao para o P10.               Ù±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function BKPFIS()

Local _cEmp  := SM0->M0_CODIGO
Local _cFil  := SM0->M0_CODFIL
Local _nDir  := MakeDir("\BKPFis\" + _cEmp + _cFil + "\" + DTOS(ddatabase) )  //DirRemove("<PATH>")
Local _cPath := "\BKPFis\" + _cEmp + _cFil + "\" + DTOS(ddatabase)
Local _cUser := ALLTRIM(cUserName)

If _nDir <> 0
	If !MsgYesNo("Ja existe um backup realizado nessa data. Deseja sobrepor ?" ,"AVISO")
		Return nil
	EndIf
EndIf

DBSelectArea("SX2")
DbSetOrder(1)
DbSeek("SF9")
While !Eof() .AND. SUBSTR(SX2->X2_CHAVE,1,3)$("SF9/SFA")
	
	_cArqDes := _cPath + ALLTRIM(SX2->X2_ARQUIVO) + '.dbf'
	
	If SX2->X2_MODO = "C"
		_cFil := " "
	Else
	   	_cFil := xFilial(SUBSTR(SX2->X2_CHAVE,1,3))
	EndIf
	
	cQuery  := "SELECT * "
	cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " + SUBSTR(X2_CHAVE,2,2) + "_FILIAL = '" + _cFil + "' AND D_E_L_E_T_ <> '*' "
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

Private _cArqTxt := _cPath + "BKPFis.TXT"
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
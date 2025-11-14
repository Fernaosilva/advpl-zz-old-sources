#INCLUDE "TOTCA04.CH"
#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCA04    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Copia base de blocos cadastradas para intervalos         º±±
±±º           º definidos pelo usuario.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TOTCA04()
Local _cPerg	:= "OTCA04"
Local _nProc := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")

Ferase("BASEBLO.DBF")

If Pergunte(_cPerg,.T.)
	
	If !SB1->(dbSeek(xFilial('SB1')+mv_par01))
		MsgBox(STR0001,'Erro') //'Produto Invalido SB1'
		Return .F.
	Endif
	
	IF !LF3->(dbSeek(xFilial('LF3')+mv_par01))
		MsgBox(STR0002,'Erro') //'Produto Invalido LF3'
		Return .F.
	Endif
	
	dbSelectArea('LF3')
	Copy To BASEBLO For LF3->LF3_PRODUT == mv_par01
	Use BASEBLO Shared New
	
	dbSelectArea("SB1")
	SB1->(dbSeek(xFilial('SB1')+mv_par02))
	While !Eof() .and. SB1->B1_COD<=mv_par03
		If SB1->B1_TIPO <> 'BL'
			MsgStop(SB1->B1_COD+"-"+SB1->B1_DESC+STR0003,'Erro') //' nao é BLOCO'
			Loop
		Endif
		//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
		//Replicacao do codigo do produto com mesmas bases do original
		//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
		Select BASEBLO
		dbGotop()
		While !Eof()
			dbrLock()
			Replace BASEBLO->LF3_PRODUT With SB1->B1_COD
			dbrUnlock()
			dbSkip()
		Enddo
		dbCommit()
		dbUnLockAll()
		dbGoTop()
		Select LF3
		Append From BASEBLO
		_nProc++
		
		dbSelectArea("SB1")
		dbSkip()
	Enddo
	dbCommit()
	dbUnLockAll()
	
	Select BASEBLO
	dbCloseArea()
	Ferase("BASEBLO.DBF")
	
	MsgBox(AllTrim(Str(_nProc))+STR0004,STR0005) //' registros processados.'###'Fim'
Endif

Return

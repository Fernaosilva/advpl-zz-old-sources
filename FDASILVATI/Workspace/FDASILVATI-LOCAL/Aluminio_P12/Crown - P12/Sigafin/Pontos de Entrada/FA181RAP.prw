#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA181RAP  º Autor ³ Luis Alberto       º Data ³  07/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada utilizado na rotina de resgate de         º±±
±±º          ³ operacoes financeiras(FINA181).                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³13/03/07³ Nao gravar a apropriacao de juros no resgate.³±±
±±³               ³        ³ O sistema efetuara a apropriacao automatica  ³±±
±±³               ³        ³ no fim do mes atraves da rotina de apropriacao±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³21/03/07³ Gravar a apropriacao de juros quando o       ³±±
±±³               ³        ³ saldo da aplicacao zerar.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³11/07/07³ ajuste no posicionamento do SEI (estava      ³±±
±±³               ³        ³ posicionado no registro de emprestimo e      ³±±
±±³               ³        ³ gerava contabilizacao de juros emprestimo    ³±±
±±³               ³        ³ indevidamente)                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FA181RAP

_nVariacao := SuperGetMv("MV_VARRESG")
_aArea  := GetArea()
Dbselectarea("SEI")
_aAreaSEI := GetArea()

If dDataBase == lastday(dDataBase)
	
	dbSelectArea("SEI")
	dbSetOrder(2)
	dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+"APR"+Dtos(dDataBase),.T.)
	While !eof() .and.  xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+"APR"+Dtos(dDataBase)==;
		EI_FILIAL+SEI->EI_APLEMP+SEI->EI_NUMERO+SEI->EI_REVISAO+EI_MOTBX+DTOS(EI_DATA)
		If SEI->EI_TIPODOC ='JR'
			RecLock("SEI",.F.)
			dbDelete()
			Msunlock()
		Else
			RecLock("SEI",.F.)
			SEI->EI_LA  := " "
			Msunlock()
		Endif
		dbskip()
	Enddo
Else
	dbSelectArea("SEI")
	dbSetOrder(2)
	dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+"APR"+Dtos(dDataBase)+"JR",.T.)
	While !eof() .and.  xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+"APR"+Dtos(dDataBase)+"JR"==;
		EI_FILIAL+SEI->EI_APLEMP+SEI->EI_NUMERO+SEI->EI_REVISAO+EI_MOTBX+DTOS(EI_DATA)+EI_TIPODOC
		RecLock("SEI",.F.)
		dbDelete()
		Msunlock()
		dbskip()
	Enddo
	dbSelectArea("SEI")
	dbSetOrder(2)
	dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+"NOR"+Dtos(dDataBase)+"JR",.T.)
	While !eof() .and.  xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+"NOR"+Dtos(dDataBase)+"JR"==;
		EI_FILIAL+SEI->EI_APLEMP+SEI->EI_NUMERO+SEI->EI_REVISAO+EI_MOTBX+DTOS(EI_DATA)+EI_TIPODOC
		RecLock("SEI",.F.)
		dbDelete()
		Msunlock()
		_nRecno := Recno()
		dbskip()
	Enddo
	Dbselectarea("SEH")
	Reclock("SEH",.F.)
	SEH->EH_VALJUR  := 0
	Msunlock()
	
Endif

*--------------------------------------------------------------*
*  Alterado por Luis Alberto - 21/03/2007                      *
*--------------------------------------------------------------*
_nSaldo := SEH->EH_VLCRUZ
_cSeq   := " "
_cNat   := " "
dbSelectArea("SEI")
dbSetOrder(1) // EI_APLEMP+EI_NUMERO+EI_REVISAO+EI_SEQ
dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO,.T.)
While !eof() .and.  xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO==;
	EI_FILIAL+SEI->EI_APLEMP+SEI->EI_NUMERO+SEI->EI_REVISAO
    If SEI->EI_SEQ =='C'
       dbskip()
       Loop
    Endif
	If SEI->EI_TIPODOC ='JR' .AND. SEI->EI_MOTBX ='APR'
		_nSaldo += SEI->EI_VALOR
	Elseif SEI->EI_TIPODOC ='RG' .AND. SEI->EI_MOTBX='NOR'
		_nSaldo -= SEI->EI_VALOR
	Endif
	_cSeq := SEI->EI_SEQ
	_cNat := SEI->EI_NATUREZ
	dbskip()
Enddo

If _nSaldo < 0
	dbSelectArea("SEI")
	dbSetOrder(1) // EI_APLEMP+EI_NUMERO+EI_REVISAO+EI_SEQ
	dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+_cSeq,.T.)
	While !eof() .and.  xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+_cSeq==;
		EI_FILIAL+SEI->EI_APLEMP+SEI->EI_NUMERO+SEI->EI_REVISAO+SEI->EI_SEQ
		If SEI->EI_TIPODOC=='JR' .AND. SEI->EI_MOTBX='NOR'
			Reclock("SEI",.F.)
			SEI->EI_VALOR  := _nSaldo*(-1)
			MSUNLOCK()
			EXIT
		Endif
		dbskip()
	Enddo
	
	
	dbSetOrder(2)
	If dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+"APR"+Dtos(dDataBase)+"JR")
		Dbselectarea("SEI")
		Reclock("SEI",.F.)
		SEI->EI_VALOR  := _nSaldo*(-1)
		Msunlock()
	Else
		Reclock("SEI",.T.)
		SEI->EI_FILIAL  := xFilial("SEI")
		SEI->EI_NUMERO  := SEH->EH_NUMERO
		SEI->EI_REVISAO := SEH->EH_REVISAO
		SEI->EI_TIPODOC := 'JR'
		SEI->EI_DATA    := dDataBase
		SEI->EI_TIPO     := SEH->EH_TIPO
		SEI->EI_APLEMP  := SEH->EH_APLEMP
		SEI->EI_VALOR   := _nSaldo*(-1)
		SEI->EI_NATUREZ := _cNat
		SEI->EI_DTDIGIT := dDataBase
		SEI->EI_LA       := If(MV_PAR02==1,"S","")
		SEI->EI_SEQ     := _cSeq
		SEI->EI_VLMOED2 := 0
		SEI->EI_MOTBX   := "APR"
		SEI->EI_STATUS  := ""
		SEI->EI_HISTOR  := "Apropriacao Mensal"
		SEI->EI_TAXA    := SEH->EH_TAXA
		SEI->EI_TXMOEDA := nA181VlMoed
		Msunlock()
	Endif
	Dbselectarea("SEH")
	Reclock("SEH",.F.)
	SEH->EH_VALJUR  := _nSaldo*(-1)
	Msunlock()
Endif
*--------------------------------------------------------------*

If SEH->EH_SALDO < _nVariacao
	Reclock("SEH",.F.)
	SEH->EH_SALDO  := 0
	Msunlock()
Endif

//-------------------
// Alberto - 11/07/07
//-------------------
Dbselectarea("SEI")
RestArea(_aAreaSEI)
//-------------------
RestArea(_aArea)

Return(.T.)



#INCLUDE 'APVT100.CH'
#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MS520VLD ³ Autor ³ Felipe Geraldo        ³ Data ³ 18.09.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de Entrada valida exclusao da NF saida               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada pela funcao MATA521 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Valdir      ³30/01/08³      ³ Tratamento de exclusao de nf dep fechado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³12/06/08³      ³ Executar apenas para dep fechado         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³11/02/14³287585³ Projeto SLIIC - Nao permite excluir NF se³±±
±±³Geraldo -MRC³        ³      ³ houver ordem de embarque vinculada       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³24/03/14³293053³ Declaracao de variaveis utilizadas na	  ³±±
±±³Geraldo -MRC³        ³      ³ query								      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MS520VLD()

Local _lRet := .T.

//Felipe - 24/03/14 - Declaracao de variaveis
Local cNota  := SF2->F2_DOC
Local cSerie := SF2->F2_SERIE

_aArea := GetArea()
                     
//Alterado por Luiz Cesar - 10/06/2008 - Projeto Deposito Fechado
/*If !alltrim(Funname())="ALUFAT24" .OR. !alltrim(Funname())="ALUFAT25" .OR. !alltrim(Funname())="ALUFAT26" ;
  .OR. !alltrim(Funname())="ALUFAT27" .OR. !alltrim(Funname())="ALUFAT28"  .OR. !alltrim(Funname())="ALUFAT29"
   Return .t.
EndIf */

//Felipe - 11/02/14 - Nao permite excluir NF se estiver em uma Ordem de Embarque
If !Empty(SF2->F2_A_OE)
	If !IsTelNet()
		MsgInfo("Não será possível excluir a NF pois a mesma está vinculada a Ordem de Embarque " + SF2->F2_A_OE + ". Cancele primeiro a ordem de embarque antes de excluir a NF!!!" , "F2_A_OE" )
	Else		
		Vtalert("Não será possível excluir a NF pois a mesma está vinculada a Ordem de Embarque " + SF2->F2_A_OE + ". Cancele primeiro a ordem de embarque antes de excluir a NF!!!" )
	EndIf
	RestArea(_aArea)
	Return .F.
EndIf 

//Nao permite excluir NF pelo Protheus que tenha sido gerada pelo coletor
If ! IsTelNet() //valida a remessa
	dbSelectArea("CB0")
	CB0->(dbOrderNickName("CB0NFSAI"))
	If CB0->(DbSeek(xFilial("CB0") + SF2->F2_DOC + SF2->F2_SERIE))
		MsgStop("Nao sera possivel excluir a NF, pois existem etiquetas associadas. Utilize o modulo SigaAcd para essa operacao.")
		RestArea(_aArea)
		Return .F.
	EndIf
EndIf 

//**************************************************Valdir - 30/01/08
If SELECT( "TRBNUM")<>0
   TRBNUM->(DbCloseArea())
EndIf 
_cQueryN  := "SELECT MAX(PB8_NUMPRE) AS PB8_NUMPRE ,PB8_NFFAT,PB8_SERFAT,PB8_NFRET,PB8_SERRET "
_cQueryN  += " FROM " + RetSqlName("PB8")+" WHERE PB8_FILIAL = '" + xFilial("PB8") + "' AND "
_cQueryN  += " PB8_NFFAT= '"+cNota+"' AND PB8_SERFAT = '"+cSerie+"'   AND "
_cQueryN  += " D_E_L_E_T_ = ' ' "
_cQueryN  += " Group By PB8_NUMPRE,PB8_NFFAT,PB8_SERFAT,PB8_NFRET,PB8_SERRET "
_cQueryN  := ChangeQuery(_cQueryN)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
DbSelectArea("TRBNUM")
If !Eof()
   _lRet:=.f.
   If !IsTelNet()
	 alert("Esta nota nao pode ser excluida, por existir movimentacao de Deposito Fechado")
   Else		
	 Vtalert("Esta nota nao pode ser excluida, por existir movimentacao de Deposito Fechado")
   EndIf
Endif
//********************************************************************************************

RestArea(_aArea)

Return _lRet
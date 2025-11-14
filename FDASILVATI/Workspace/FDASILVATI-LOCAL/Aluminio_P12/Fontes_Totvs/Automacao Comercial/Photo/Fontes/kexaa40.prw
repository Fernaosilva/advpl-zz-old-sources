#include "apwizard.ch"
#include "fivewin.ch"
#include "KEXAA40.CH"

#DEFINE _PICTURE 	19
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KEXAA40  ³ Autor ³Ronaldo Ricardo        ³ Data ³ 06/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de abertura e fechamento do minilab.				  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXAA40()                               						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																		     ³±±
±±³          ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXAA40()

Local lRet:=.F.
Local _oTipo, _oNumMaq, _oNomMaq, _oData, _oResp
Local _oRevIni, _oImpIni, _oRevFim, _oImpFim
Local _oRadio1

Private oWizard
Private _nTipo := 1
Private cNumMaq := CriaVar("PB8_NUMMAQ")
Private cNomMaq := CriaVar("PB8_NOMMAQ")
Private dData  := dDataBase
Private _cResp  := CriaVar("PB8_REABER")
Private cReAber := CriaVar("PB8_REABER")
Private cReFech := CriaVar("PB8_REFECH")
Private nRevIni := 0, nImpIni := 0
Private nRevFim := 0, nImpFim := 0
Private nRIni   := 0, nIIni   := 0
Private lExisAber := .F.
Private _lReabre  := .F.
Private _lReaFech := .F.
Private _cKMiniAF := SuperGetMv("MV_KMINIAF",.T.,"N")
Private _nRelConta:= 1
Private _oBitMap

// Painel 1 - Tela inicial do Wizard
DEFINE WIZARD oWizard TITLE OemToAnsi(STR0001) HEADER OemToAnsi(STR0002) MESSAGE " " ;
TEXT OemToAnsi(STR0003)+CHR(13)+CHR(13)+OemToAnsi(STR0004) PANEL NEXT {|| .T.} FINISH {|| .T.}
//"Assistente de abertura/fechamento de Minilab" ### "Processo de abertura/fechamento de Minilab do KRMS" ###
//"Este assistente ira ajuda-lo a executar os processos de abertura/fechamento do Minilab." ###
//"Clique em avancar para iniciar o assistente"

// Painel 2 - Selecao do processo - abertura/fechamento
CREATE PANEL oWizard HEADER OemToAnsi(STR0005) MESSAGE OemToAnsi(STR0006);
PANEL BACK {|| .T.} NEXT {|| .T. } FINISH {|| A40Sai(lRet)} EXEC {|| .T.}
//"Selecao do processo" ### "Qual operacao voce deseja realizar ?"
@ 010,050 TO 125,235 OF oWizard:oMPanel[2] PIXEL
@ 020,057 RADIO _oTipo VAR _nTipo 3D SIZE 130,10 PROMPT OemToAnsi(STR0007),OemToAnsi(STR0008) OF oWizard:oMPanel[2] PIXEL
//"Abertura" ### "Fechamento"

//Painel 3 - Selecao do codigo do Minilab
CREATE PANEL oWizard HEADER OemToAnsi(STR0009) MESSAGE OemToAnsi(STR0010) ;
PANEL BACK {|| .T.} NEXT {|| (A40Val("1") .And. AbreFecha(_nTipo) .And. IIF(_nTipo==1,.T.,(oWizard:NPanel:=4,.T.))) } FINISH {|| A40Sai(lRet)} EXEC {|| .T.}
//"Selecao do Minilab" ### "Selecione abaixo o codigo do Minilab."
@ 010,050 TO 125,235 OF oWizard:oMPanel[3] PIXEL
@ 020,057 Say OemToAnsi(STR0011) Of oWizard:oMPanel[3] PIXEL	//"Num. Maq. :"
@ 018,088 MsGet _oNumMaq VAR cNumMaq F3 "K25" Valid(NaoVazio() .And. ExistMaq()) Picture "@!"  Size 20,8 Of oWizard:oMPanel[3] PIXEL
@ 035,057 Say OemToAnsi(STR0012) Of oWizard:oMPanel[3] PIXEL	//"Nome da Maquina : "
@ 033,105 MsGet _oNomMaq VAR cNomMaq When .F. Size 76,8 Of oWizard:oMPanel[3] PIXEL

// Painel 4 - Dados de abertura
CREATE PANEL oWizard HEADER OemToAnsi(STR0013) MESSAGE OemToAnsi(STR0014);
PANEL BACK {|| .T.} NEXT {|| A40Abr() .And. (oWizard:NPanel:=6,.T.)} FINISH {|| A40Sai(lRet)} EXEC {|| .T.}
//"Dados de abertura" ### "Informe os dados de abertura do Minilab."
@ 010,050 TO 125,235 OF oWizard:oMPanel[4] PIXEL
@ 020,057 Say OemToAnsi(STR0011) Of oWizard:oMPanel[4] PIXEL	//"Num. Maq. :"
@ 020,088 MsGet _oNumMaq VAR cNumMaq When .F. Picture "@!"  Size 20,8 Of oWizard:oMPanel[4] PIXEL
@ 020,120 Say OemToAnsi(STR0021) Of oWizard:oMPanel[4] PIXEL	//"Nome Maq. : "
@ 020,155 MsGet _oNomMaq VAR cNomMaq When .F. Size 70,8 Of oWizard:oMPanel[4] PIXEL
@ 040,057 Say OemToAnsi(STR0015) Of oWizard:oMPanel[4] PIXEL	//"Data : "
@ 040,088 MsGet _oData VAR dData When .F. Size 30,8 Of oWizard:oMPanel[4] PIXEL
@ 040,120 Say OemToAnsi(STR0016) Of oWizard:oMPanel[4] PIXEL	//"Responsavel : "
@ 040,155 MsGet _oResp VAR _cResp When .F. Size 70,8 Of oWizard:oMPanel[4] PIXEL
@ 060,057 Say OemToAnsi(STR0017) Of oWizard:oMPanel[4] PIXEL	//"Revelacao Inicial : "
@ 060,105 MsGet _oRevIni VAR nRevIni Picture PesqPict("PB8","PB8_REVINI") VALID(KdVldAbeFe(nRevIni,nRevIni,.F.)) Size 30,8 Of oWizard:oMPanel[4] PIXEL
@ 060,142 Say OemToAnsi(STR0018) Of oWizard:oMPanel[4] PIXEL	//"Impressao Inicial : "
@ 060,190 MsGet _oImpIni VAR nImpIni Picture PesqPict("PB8","PB8_IMPINI") VALID(KdVldAbeFe(nImpIni,nImpIni,.F.)) Size 30,8 Of oWizard:oMPanel[4] PIXEL

// Painel 5 - Dados de fechamento
CREATE PANEL oWizard HEADER OemToAnsi(STR0019) MESSAGE OemToAnsi(STR0020);
PANEL BACK {|| (oWizard:NPanel:=4,.T.)} NEXT {|| .T.} FINISH {|| A40Sai(lRet)} EXEC {|| .T.}
//"Dados de fechamento" ### "Informe os dados de fechamento do Minilab."
@ 010,050 TO 125,235 OF oWizard:oMPanel[5] PIXEL
@ 020,057 Say OemToAnsi(STR0011) Of oWizard:oMPanel[5] PIXEL	//"Num. Maq. :"
@ 020,088 MsGet _oNumMaq VAR cNumMaq When .F. Picture "@!"  Size 20,8 Of oWizard:oMPanel[5] PIXEL
@ 020,120 Say OemToAnsi(STR0021) Of oWizard:oMPanel[5] PIXEL	//"Nome Maq. : "
@ 020,155 MsGet _oNomMaq VAR cNomMaq When .F. Size 70,8 Of oWizard:oMPanel[5] PIXEL
@ 040,057 Say OemtoAnsi(STR0015) Of oWizard:oMPanel[5] PIXEL	//"Data : "
@ 040,088 MsGet _oData VAR dData When .F. Size 30,8 Of oWizard:oMPanel[5] PIXEL
@ 040,120 Say OemToAnsi(STR0016) Of oWizard:oMPanel[5] PIXEL	//"Responsavel : "
@ 040,155 MsGet _oResp VAR _cResp When .F. Size 70,8 Of oWizard:oMPanel[5] PIXEL
@ 060,057 Say OemToAnsi(STR0022) Of oWizard:oMPanel[5] PIXEL	//"Revelacao Final : "
@ 060,105 MsGet _oRevFim VAR nRevFim Picture PesqPict("PB8","PB8_REVFIM") VALID(KdVldAbeFe(nRevFim,nRevIni,.T.)) Size 30,8 Of oWizard:oMPanel[5] PIXEL
@ 060,142 Say OemToAnsi(STR0023) Of oWizard:oMPanel[5] PIXEL	//"Impressao Final : "
@ 060,190 MsGet _oImpFim VAR nImpFim Picture PesqPict("PB8","PB8_IMPFIM") VALID(KdVldAbeFe(nImpFim,nImpIni,.T.)) Size 30,8 Of oWizard:oMPanel[5] PIXEL

// Painel 6 - Relatorio de contadores minilab
CREATE PANEL oWizard HEADER OemToAnsi(STR0024) MESSAGE OemToAnsi(STR0025);
PANEL BACK {|| .T.} NEXT {|| .T. } FINISH {|| A40Sai(lRet)} EXEC {|| .T.}
//"Relatorio Contadores Minilab" ### "Deseja imprimir o relatorio de contadores Minilab ?"
@ 010,050 TO 125,235 OF oWizard:oMPanel[6] PIXEL
@ 020,057 RADIO _oRadio1 VAR _nRelConta 3D SIZE 130,10 PROMPT OemToAnsi(STR0026),OemToAnsi(STR0027) OF ;
oWizard:oMPanel[6] PIXEL		//"Sim" ### "Nao"

// Painel 7 - Tela de finalizacao do Wizard
CREATE PANEL oWizard HEADER OemToAnsi(STR0028) MESSAGE OemToAnsi(STR0029);
PANEL BACK {|| IIF(_nTipo==2,.T.,(oWizard:NPanel:=5,.T.))} NEXT {|| .T. } FINISH {|| lRet:=A40Fim() } EXEC {|| .T.}
//"Finalizar" ### "Para confirmar o processo de abertura/fechamento do Minilab clique em Finalizar"
@ 010,050 TO 125,235 OF oWizard:oMPanel[7] PIXEL
@ 020,057 Say OemToAnsi(STR0030) Size 180,30 Of oWizard:oMPanel[7] PIXEL	
//"Parabens! Voce terminou os procedimentos para abertura/fechamento do Minilab do KRMS."
@ 050,170 BitMap _oBitMap RESNAME "MP8PHOTO.JPG" Size 60,70 Of oWizard:oMPanel[7] PIXEL	 NOBORDER

ACTIVATE WIZARD oWizard CENTERED VALID {|| A40Sai(lRet)}

If lRet	// Caso tenha confirmado inicia processo de abertura/fechamento do Minilab
	LjMsgRun(OemToAnsi(STR0031),,{|| A40Grava()})
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A40Fim   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 09/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagem para confirmar atualizacao da configuracao.        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A40Fim()

If MsgNoYes(OemToAnsi(STR0032),OemToAnsi(STR0000))
	//"Se voce confirmar os procedimentos de abertura/fechamento do Minilab serao efetuados."+CHR(13)+"Confirma ? " ### "Atencao!"	
	Return(.T.)	
EndIf	

Return(.F.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A40Val   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os campos que estao em branco.							  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A40Val(_cTp)

Do Case
	//Valida se o campo codigo do minilab esta em branco
	Case _cTp == "1"		
		If Empty(cNumMaq)
			MsgInfo(OemToAnsi(STR0033),OemToAnsi(STR0000))
			//"E necessario informar o numero do Minilab" ### "Atencao!"
			Return(.F.)
		EndIf
		If _nTipo == 2
			DbSelectArea("PB8")
			DbSetOrder(2)
			If !DbSeek(xFilial("PB8")+cNumMaq+Dtos(dData))			
				MsgInfo(OemToAnsi(STR0034),OemToansi(STR0000))	
				//"Nao e possivel efetuar o fechamento porque a abertura do Minilab nao foi efetuada!" ### "Atencao!"
				Return(.F.)
			EndIf
		EndIf
EndCase

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A40Grava ³ Autor ³Ronaldo Ricardo        ³ Data ³ 03/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao efetuar os procedimentos de abertura do caixa.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A40Grava()

Local _nY

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 4 e 5 - Dados de abertura/fechamento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
K251Grava(_nTipo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 6 - Relatorio Contadores Minilab  		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nTipo == 2 .And. _nRelConta == 1

	//Ajusta os parametros
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("KEXR25" + "01")
	   If RecLock("SX1",.F.)
	      Replace X1_CNT01 with xFilial("PB8")
		   MsUnlock()      
	   Endif
	Endif
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("KEXR25" + "02")
	   If RecLock("SX1",.F.)
	      Replace X1_CNT01 with xFilial("PB8")
		   MsUnlock()      
	   Endif
	Endif
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("KEXR25" + "03")
	   If RecLock("SX1",.F.)
	      Replace X1_CNT01 with "'" + DTOC(dData) + "'"
		   MsUnlock()      
	   Endif
	Endif
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("KEXR25" + "04")
	   If RecLock("SX1",.F.)
	      Replace X1_CNT01 with "'" + DTOC(dData) + "'"
		   MsUnlock()      
	   Endif
	Endif
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("KEXR25" + "05")
	   If RecLock("SX1",.F.)
	      Replace X1_CNT01 with cNumMaq
		   MsUnlock()      
	   Endif
	Endif
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("KEXR25" + "06")
	   If RecLock("SX1",.F.)
	      Replace X1_CNT01 with cNumMaq
		   MsUnlock()      
	   Endif
	Endif
		
	//Executa chamada para o relatorio
	sKEXR250()

EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A40Abr   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 09/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para verificar se os dados de abertura estao diferen-³±±
±±³          ³tes do fechamento do dia anterior                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A40Abr()

Local nFecRev := 0
Local nFecImp := 0
Local dDiaAnt   := dData - 1

//Verifica fechamento do dia anterior
DbSeek(xFilial("PB8")+cNumMaq+Dtos(dDiaAnt),.T.)
If !Found()
	DbSkip(-1)
	dDiaAnt := PB8->PB8_DATA
EndIf

//Se encontrou fechamento do dia anterior verifica diferenca
nFecRev := PB8->PB8_REVFIM
nFecImp := PB8->PB8_IMPFIM

If ( nFecRev <> nRevIni .Or. nFecImp <> nImpIni ) .And. cNumMaq == PB8->PB8_NUMMAQ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso tenha encontrado deiferenca entre fechamento/abertura,³
	//³pergunta se deseja redigitar os dados. Caso positivo,      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTexto := OemToAnsi(STR0035)+DtoC(dDiaAnt)+" "+OemToAnsi(STR0036)+DtoC(dData)+CHR(13)+OemToAnsi(STR0037)
	//"Houve diferenca entre fechamento do dia " ### "com a abertura do dia " ### "Deseja redigitar?"
	
	If MsgYesNo(cTexto,OemToAnsi(STR0038))	//"Abertura da Maquina"
		Return(.F.)
	EndIf
EndIf

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A40Sai   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagem para confirmar saida do assistente.        		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A40Sai(_lConfirma)

If _lConfirma		//Se confimou gravacao sai do assistente
	Return(.T.)		
Else
	If MsgNoYes(OemToAnsi(STR0039),OemToAnsi(STR0000))	//"Confirma saida do assistente ?" ### "Atencao!"
		Return(.T.)	
	EndIf	
EndIf

Return(.F.)

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³KdVldAbeFe³ Autor ³Paulo Lima		        ³ Data ³ 27/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valid que nao permitira a digitacao de valores negativos 	  ³±±
±±³          ³e nao permitira que o valor de fechamento seja inferior     ³±±
±±³          ³ao valor digitado na abertura								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Param    ³ nValor - Valor a ser verificado							  ³±±
±±³ 		 ³ nAbertura - Valor digitado na Abertura (Revelacao ou Impr.)³±±
±±³ 		 ³ lCompara - Se .T. -> Compara o valor da abertura com o 	  ³±±
±±³ 		 ³ fechamento.											 	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KdVldAbeFe(nValor,nAbertura,lCompara)

if nValor < 0 
	MsgAlert(STR0040) //Nao serah permitido a digitacao de valores negativos
	Return(.F.)	
Endif

if lCompara
	if nValor < nAbertura
		MsgAlert(STR0041)  //O valor de fechamento nao poderah ser inferior ao valor de abertura
		Return(.F.)
	Endif
Endif

Return(.T.)
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIS24 ³ Autor ³ Luis Alberto          ³ Data ³ 03/05/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Alterar a chave da nf-e (especie SPED ou CTE)              ³±±
±±³          ³ Chamado 242.552                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIS24()

Local _aAreaa     := GetArea()
Private _cChvNFe := Criavar("F1_CHVNFE",.T.)
Private _lChvOk  := .T.
Private _lCancela:= .F.
SetPrvt("cCADASTRO,aROTINA,_cSerie,_cDoc,_cFornec,_cLoja")

DbSelectArea("SF1")
DbGotop()

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= IndexKey()
_cFiltro := ''

_cFiltro := " F1_FILIAL = '" + XFilial("SF1") + "'"

IndRegua("SF1",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")

#IFNDEF TOP
	DbSetIndex(_cIndex+OrdBagExt())
#ENDIF

DbGoTop()

cCadastro := ""
aRotina := { {"Pesquisa"      , "AxPesqui"				,0, 1 } ,;
{"Visualiza"     , "AxVisual"				,0, 2 } ,;
{"Altera Chave nf-e" , 'U_FIS24CHV'              ,0, 4 }}

mBrowse(6,1,22,75,"SF1",,,,,,)
DbSelectArea("SF1")
SF1->(DbGotop())

RetIndex("SF1")
FErase(_cIndex+OrdBagExt())

RestArea(_aAreaa)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FIS24CHV     ³ Autor ³ Luis Alberto      ³ Data ³ 03/05/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para criticar e atualizar a chave da nota fiscal    ³±±
±±³          ³ eletronica F1_CHVNFE                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FIS24CHV()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FIS24CHV()

Local _lRet := .T.
//Local _aArea     := GetArea()
Local _cQuery    := ""
Local _cTMQRY    := ""
Local _cEnter    := Chr(13)

_cSerie  := SF1->F1_SERIE
_cDoc    := SF1->F1_DOC
_cFornec := SF1->F1_FORNECE
_cLoja   := SF1->F1_LOJA
_lRet    := .t.

If SF1->F1_FORMUL ='S'
	MsgAlert("Nota fiscal de formulario proprio.Chave nao pode ser alterada. "," Atencao ")
	_lRet := .f.
Endif

If !ALLTRIM(SF1->F1_ESPECIE) $ "CTE/SPED"
	MsgAlert("Especie da Nota fiscal diferente de CTE ou SPED.Chave nao pode ser alterada. "," Atencao ")
	_lRet := .f.
Endif

If _lRet
	//A tela sempre eh aberta enquanto nao for informado uma chave valida
	_cChvNfe :=SF1->F1_CHVNFE
	While .T.
		_lRetorno := WndChv()
		If _lRetorno
			Exit
		EndIf
	End
	
	If !_lCancela
		//Grava a Chave da NFe
		SF1->(Reclock("SF1",.F.))
		SF1->F1_CHVNFE := _cChvNFe
		SF1->(MsUnlock())
		
		Dbselectarea("SFT")
		Dbsetorder(1)
		Dbseek(XFILIAL("SFT")+"E"+SF1->F1_SERIE+SF1->F1_DOC+SF1->F1_FORNECE+SF1->F1_LOJA)
		If found()
			While !eof() .and. FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA = XFILIAL("SFT")+"E"+SF1->F1_SERIE+SF1->F1_DOC+SF1->F1_FORNECE+SF1->F1_LOJA
				Dbselectarea("SFT")
				RecLock("SFT",.F.)
				Replace FT_CHVNFE  with _cChvNfe
				MsUnlock()
				dbskip()
			Enddo
		Endif
		
		Dbselectarea("SF3")
		Dbsetorder(1)
		Dbseek(XFILIAL("SF3")+DTOS(SF1->F1_DTDIGIT)+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
		If found()
			While !eof() .and. F3_FILIAL+DTOS(F3_ENTRADA)+F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA = XFILIAL("SF3")+DTOS(SF1->F1_DTDIGIT)+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
				Dbselectarea("SF3")
				RecLock("SF3",.F.)
				Replace F3_CHVNFE  with _cChvNfe
				MsUnlock()
				dbskip()
			Enddo
		Endif
	Endif
	
EndIf

//RestArea(_aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³  WndChv  ³ Autor ³ Alberto               ³ Data ³ 03.05.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta tela para digitacao da chave da NFe				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function WndChv()

Local _lRet := .T.
_lCancela:=.f.

@ 150,10 to 250,335 DIALOG WndChvNFe TITLE "Chave NF-e"
@ 012,010 SAY "Informe a Chave da NF-e:"
@ 012,075 GET _cChvNFe  Valid VldChv()
@ 032,090 BMPBUTTON TYPE 1 ACTION Close(WndChvNFe)
@ 032,130 BMPBUTTON TYPE 2 ACTION {_lCancela:=.t.,Close(WndChvNFe)}
ACTIVATE DIALOG WndChvNFe CENTERED

//Se estiver ok variavel de controle fica T e fecha a janela
_lRet := _lChvOk
If _lCancela
	_lRet :=_lCancela
Endif

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³  VldChv  ³ Autor ³ ALBERTO               ³ Data ³ 03.05.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a chave informada									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function	VldChv()

Local _lRet := .T.

If Empty(_cChvNFe) .OR. Len(Alltrim(_cChvNFe)) <> 44
	_lRet := .F.
	Aviso( "Chave da NFe" , "Informe a chave válida da NF-e !!!" , {"&Ok"} )
EndIf
//Alberto - 03/05/2012 - Chamado 242.552 -Validacao da chave da nf-e
//Composicao da chave
_cEOL := CHR(13)+CHR(10)
_cUF    :=substr(_cChvNfe,1,2)
_cAAMM  :=substr(_cChvNfe,3,4)
_cCNPJ  :=substr(_cChvNfe,7,14)
_cModelo:=substr(_cChvNfe,21,2)
_cSerie :=substr(_cChvNfe,23,3)
_cNumNFE:=substr(_cChvNfe,26,9)
_cForma :=substr(_cChvNfe,35,1)
_cCodNum:=substr(_cChvNfe,36,43)
_cDigVer:=substr(_cChvNfe,44,1)
If SF1->F1_TIPO $ "B/D"
	_cCNPJF1:=  GetAdvFVal("SA1","A1_CGC",XFILIAL("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA,1,"")
Else
	_cCNPJF1:=  GetAdvFVal("SA2","A2_CGC",XFILIAL("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,1,"")
Endif

If _cNumNFE<> SF1->F1_DOC
	_lRet := .F.
	_cMensagem:="Numero da nota fiscal digitada na chave invalida(posicao 26 a 34). Informar chave válida."+_cEOL
	_cMensagem+="Numero da nota = " + alltrim(SF1->F1_DOC)+" - Numero da nota na chave = "+ alltrim(_cNumNFE)+ _cEOL
	ALERT(_cMensagem)
Endif
If _cCNPJ <> _cCNPJF1
	_lRet := .F.
	_cMensagem:="CNPJ da nota fiscal digitada na chave invalida(posicao 7 a 20). Informar chave válida."+_cEOL
	_cMensagem+="CNPJ da nota = " + alltrim(_cCNPJF1)+" - CNPJ na chave = "+ alltrim(_cCNPJ)+ _cEOL
	ALERT(_cMensagem)
Endif


//Variavel deve conter o mesmo conteudo do retorno da funcao
_lChvOk := _lRet

Return _lRet

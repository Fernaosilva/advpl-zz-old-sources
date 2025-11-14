#INCLUDE "CRC.CH"
#include "rwmake.ch"

User Function AluCtb16()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³AluCtb16  ³AUTOR: ³                       ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Import Hyperion                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³05/10/06³Inclui o tratamento para empresa de Manaus.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto       ³27/02/07³Alteracao do codigo da empresa 09             ³±±
±±³               ³        ³Distrituidora de 407 para 412                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marion        ³17/07/07³Projeto CEMA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia Bugov   ³03/06/08³ Revisao Protheus 10                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia Bugov   ³03/06/08³ Padronizacao variaveis                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marion        ³27/10/08³Projeto Aruma                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto       ³05/12/10³Projeto Ponta Grossa                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe Geraldo³15/04/11³Projeto CEMA Norte  #LFG15042011              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe Geraldo³09/10/13³Projeto ARUMA Teresena - Chamado 284710       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³06/07/16³Inclusao das novas filiais Cema Estancia e    ³±±
±±³               ³        ³Teresina Chamado: 350681.                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Local _oDlgMes
Local _oBotaoOk  
Local _oBotaSair
Local _nOpcA := 0

SetPrvt("_NARQ,_CHYP_NUM,_NRESP,_CARQ,_CTIPO")
SetPrvt("_CTEXTO,_CHYP_VALOR,_CHYP_CONTA,")

_dData	 := ctod("  /  /  ")
_nArq    := ""

_oDlg := oSend( MSDialog(), "New", 5, 10, 13, 63,"Import Hyperion",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 20,18 SAY "Importa dados da Contabilidade Gerencial para um arquivo texto!!"
@ 40,18 SAY "Data de referencia.: "
@ 40,70 GET _dData  Picture "99/99/99" Valid DataValida(_dData) SIZE 40,10

bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
bInit   := {|| EnchoiceBar(_oDlg, bOk, bCancel) }
oSend( _oDlg, "Activate",,,,.T.,,, bInit )

If _nOpca == 0
	Return
EndIf

MsAguarde({|| Exec_Hyper() },"Aguarde","Este processamento poderá levar alguns minutos...")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Exec_Hyper³AUTOR: ³                       ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Import Hyperion                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia Bugov   ³03/06/08³ Revisao Protheus 10                          ³±±
±±³ Katia Bugov   ³03/06/08³ Padronizacao variaveis                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function Exec_Hyper()

If SM0->M0_CODIGO == "01" .AND. SM0->M0_CODFIL == "02" //Alterado por Marion em 17/07/07 - Projeto CEMA
	_chyp_num   := 409
Elseif SM0->M0_CODIGO == "01" .AND. SM0->M0_CODFIL == "03"
	_chyp_num   := 411
Elseif SM0->M0_CODIGO + SM0->M0_CODFIL == "0301" .or. SM0->M0_CODIGO + SM0->M0_CODFIL == "0105" // Ricardo Lima - 06/07/16 //Marion 27/10/08 - Projeto Aruma
	_chyp_num   := 407
Elseif SM0->M0_CODIGO == "09" .AND. SM0->M0_CODFIL == "01" 
	_chyp_num   := 412 //Alterado por Alberto - 27/02/2007
Elseif SM0->M0_CODIGO == "12" .AND. SM0->M0_CODFIL == "01"
	_chyp_num   := 404
Elseif SM0->M0_CODIGO == "20" .AND. SM0->M0_CODFIL == "01"
	_chyp_num   := 405                         
Elseif SM0->M0_CODIGO == "01" .AND. SM0->M0_CODFIL == "01" //Alterado por Marion em 17/07/07 - Projeto CEMA
	_chyp_num   := 414
Elseif SM0->M0_CODIGO == "01" .AND. SM0->M0_CODFIL == "04" //Alberto 05/12/10 - Projeto Ponta Grossa
	_chyp_num   := 406
Elseif SM0->M0_CODIGO == "03" .AND. SM0->M0_CODFIL == "02" //#LFG15042011.b
	_chyp_num   := 413
Elseif SM0->M0_CODIGO + SM0->M0_CODFIL == "0303" .OR. SM0->M0_CODIGO + SM0->M0_CODFIL == "0106" //Felipe Geraldo - 09/10/13 - Projeto ARUMA Teresena
	_chyp_num   := 413	//Segundo a controladoria Santa Isabel foi substituido por Teresina, por isso usam o mesmo codigo
Else
	_nResp := Aviso("Atencao","Filial invalida",{"   OK   "})
	Return
Endif

_cTipo := "Arquivos Hyperion  (*."   +  ALLTRIM(STR(_chyp_num)) +  ")        | *.TXT | "
_cTipo := _cTipo + "Todos os Arquivos  (*." +  ALLTRIM(STR(_chyp_num)) + "| *." + ALLTRIM(STR(_chyp_num))
_nArq := cGetFile(_cTipo,"Arquivo Hyperion a ser Gerado")
_cARQ := fcreate(_nArq,0)

_cTexto := "ACTU" + SUBSTR(ALLTRIM(STR(YEAR(DDATABASE))),3,2) + CHR(10)
FWrite(_cArq,_cTexto)
_cTexto := ALLTRIM(STRZERO(MONTH(_dData),2,0)) + CHR(10)
FWrite(_cARQ,_cTexto)
_cTexto := ALLTRIM(STRZERO(MONTH(_dData),2,0)) + CHR(10)
FWrite(_cARQ,_ctexto)

dbselectarea("CT1")
dbSetOrder(1)

dbSelectArea("SZI")
dbSetOrder(1)
dbSeek(xFilial("SZI"))

_cFilial := SZI->ZI_FILIAL

While !EOF() .AND. SZI->ZI_FILIAL = _cFilial
	
	dbSelectArea("CT1")
	dbSetOrder(1)
	
	If DbSeek(xFilial()+SZI->ZI_CODIGO)
		_chyp_valor := SaldoConta(CT1->CT1_CONTA,_dData,"01","1",1)
		If Empty(_chyp_valor)
			_cConta:='"'
			While !EOF() .and. substr(CT1->CT1_CONTA,1,Len(ALLTRIM(SZI->ZI_CODIGO)))==ALLTRIM(SZI->ZI_CODIGO)
				_cConta+=alltrim(CT1->CT1_CONTA)+','
				DbSkip()
			Enddo
			_cConta:=substr(_cConta,1,len(_cConta)-1)+'"'
			_chyp_valor:=CtSmConta(&_cConta,_dData,"01","1",1)
		Endif
		_chyp_valor := _chyp_valor * (-1)
		_chyp_conta := SZI->ZI_CODIGO		
		_cTexto := ALLTRIM(STR(_chyp_num)) +".INPUT" + "," + ALLTRIM(_chyp_conta) + "," + ALLTRIM(STR(_chyp_valor)) + CHR(10)
		FWrite(_cARQ,_ctexto)
		_chyp_valor:=0
	Endif

	dbSelectArea("SZI")
	dbSkip()
Enddo

FCLOSE(_cArq)
Alert("Arquivo Gerado com sucesso.")

Return
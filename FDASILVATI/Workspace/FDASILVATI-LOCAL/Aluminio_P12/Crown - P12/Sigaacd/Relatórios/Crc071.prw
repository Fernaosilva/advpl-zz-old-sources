#INCLUDE "CRC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRC071    ³AUTOR: ³Henrigue Gomes Oikawa  ³DATA: ³ 19/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Servico de monitoramento vindas da paletizadora para       ³±±
±±³          ³ impressao da etiqueta e apontamento da producao com base da³±±
±±³          ³ captura dos pesos das sucatas via integracao com a balanca ³±±
±±³          ³ confianca                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³30102006³Trocada selecao de codigos fixos por          ³±±
±±³               ³        ³parametros                                    ³±±
±±³ Anderson      ³12062008³Ajustes de Cabecalho e Identacao              ³±± 
±±³ Marion        ³04/02/09³Projeo Aruma - Peso manual                    ³±±
±±³ Alberto       ³06/12/10³Projeo Ponta Grossa - Peso manual             ³±±
±±³ J.Francisco   ³14/02/11³Criado parametro pra liberar pesagem manual   ³±±
±±³ Cristiane     ³13/07/11³Separacao da pergunta das empresas/filiais    ³±±
±±³ J.Francisco   ³01/09/11³Melhoria que deixa P/parametro a configuracao ³±±
±±³               ³        ³porta de comunicacao com a Balanca            ³±±
±±³ Felipe (MRC)  ³12/12/11³ Nao habilita o botao de impresso se o peso   ³±±
±±³               ³        ³ for menor ou igual a 0 					  ³±±
±±³ Cristiane     ³25/01/12³ Pegar Turno do SX1 / Servidor                ³±±   
±±³ Cristiane     ³21/08/12³Ajustei SX1 sem o parametro 02 Chamado(236360)³±±
±±³ Alberto       ³01/07/13³Melhoria para informar o tamanho da varial de ³±±
±±³               ³        ³de retorno do peso no parametro CE_VARBAL.    ³±±
±±³               ³        ³Dessa forma qdo houver mudanca de modelo da   ³±±
±±³               ³        ³balanca, nao sera necessario alterar essa no  ³±±
±±³               ³        ³programa.  Chamado 273923                     ³±±
±±³ Fernando Avela³30/07/13³Ajuste da balanca para as plantas PTG/MAMN/ARU³±±
±±³               ³        ³Chamado: 275706                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³09/10/13³ PROJETO A027/13 - ARUMA TERESINA - FASE II   ³±±
±±³               ³        ³CHAMADO: 284710 - Tratamentos para nova filial³±±
±±³               ³        ³ARUMA Teresina                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³21/11/13³Ajuste da balanca para buscar o peso liquido  ³±±
±±³               ³        ³Chamado: 275762                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³20/12/13³Ajustado para implantação da balança em       ³±±
±±³               ³        ³Estancia Chamado: 286706                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³06/06/14³ Integracao da balanca de Teresina			  ³±±
±±³               ³        ³ Chamado: 298485		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³30/09/15³ Implementação de Begin Transaction           ³±±
±±³               ³        ³ Chamado: 332084		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³06/07/16³ Inclusao das novas filiais Cema Estancia e   ³±±
±±³               ³        ³ Teresina Chamado: 350681                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³07/07/16³ Correção das novas filiais Cema Estancia e   ³±±
±±³               ³        ³ Teresina Chamado: 355214                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function CRC071()

Local oOP
Local oProduto
Local oDescricao
Local oPesoSuc
Local oLocalImp
// J.Francisco   ³14/02/11³Criado parametro pra liberar pesagem manual
Private _cEmpPesManual := GetMv("CE_EMPPESM")
//----------------------------
Private lSeleOK        := .F.
Private nTipoSel       := 0
Private oDlg
Private cOP            :=space(11)
Private cTM 		   := "012"
Private nPesoSuc
Private cProdProducao  :=space(15)
Private cDescricao	   :=space(30)	
Private cLocalImp      :=space(06) 
Private cTurno         :=space(01)
Private lMSHelpAuto    := .F.
Private lPeso		   := .F.
Private bRefresh       := {||oProduto:Refresh(),oDescricao:Refresh(),oOP:Refresh(),oLocalImp:Refresh(),}
Private bOP            := {||oOP:SetFocus()}

SelTpSuc()

If !lSeleOK
	Return
Endif

//--------------------------------
// Cristiane 13/07/11   21/08/12
//--------------------------------
If SM0->M0_CODIGO+SM0->M0_CODFIL     = '0101'
	_cPerg :="ETICF1    "
ElseIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0102'
	_cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0104'
	_cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0105' // Luiz Cesar   - 11/10/16
	_cPerg :="ETICF5    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0106' // Luiz Cesar   - 11/10/16
	_cPerg :="ETICF6    "
EndIf

Pergunte(_cPerg,.F.)

dbselectarea("SX1")
dbsetorder(1)
dbseek(_cPerg+"02")
cTurno  := alltrim(X1_CNT01)
MV_PAR02:= alltrim(X1_CNT01)

If !NewVar()
	Return
Endif

DEFINE MSDIALOG oDlg FROM 5, 5 TO 15, 80 TITLE OemToAnsi("Impressao de etiquetas de sucata (Integracao Balcanca CONFIANCA)" )

	oDlg:lEscClose := .F.

    @ 002 ,003 To 060, 295 PIXEL
    @ 002 ,133 To 060, 134 PIXEL
	
	@ 008 ,007 SAY 'Tipo de Movimento' OF oDlg PIXEL SIZE 45 ,9 
	@ 007 ,052 MSGET cTM OF oDlg PIXEL SIZE 24 ,9 When .F.
	@ 021 ,007 SAY 'OP' OF oDlg PIXEL SIZE 45 ,9 
	@ 020 ,052 MSGET oOP VAR cOP OF oDlg PIXEL SIZE 54 ,9  WHEN .F. //Valid VldOP() F3 "SC2" 
	@ 034 ,007 SAY 'Produto' OF oDlg PIXEL SIZE 45 ,9 
	@ 033 ,052 MSGET oProduto VAR cProdProducao OF oDlg PIXEL SIZE 64 ,9 When .F.

	@ 008 ,137 SAY 'Descricao' OF oDlg PIXEL SIZE 45 ,9 
	@ 007 ,187 MSGET oDescricao VAR cDescricao OF oDlg PIXEL SIZE 94 ,9 When .F.
	@ 021 ,137 SAY 'Local Imp' OF oDlg PIXEL SIZE 45 ,9 
	@ 020 ,187 MSGET oLocalImp VAR cLocalImp OF oDlg PIXEL SIZE 34 ,9 F3 'CB5' VALID VldLocal() 
	@ 034 ,137 SAY 'Peso' OF oDlg PIXEL SIZE 40 ,9 
	
    //--------------------------------
    // Marion 04/02/09 - Projeto Aruma
    //--------------------------------
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpPesManual // J.Francisco   ³14/02/11³Criado parametro pra liberar pesagem manual  // '0301/0104' // Alberto - 06/12/10- Inclusao Ponta Grossa
	   @ 033 ,187 MSGET oPesoSuc VAR nPesoSuc Picture "@E 999999.9" OF oDlg PIXEL SIZE 25 ,9 	
   	   @ 062 ,200 BUTTON "Pesagem"    SIZE 40 ,11  FONT oDlg:oFont ACTION Pesagem() OF oDlg PIXEL
	   //Felipe - 12/12/11 - Nao habilita o botao de impresso se o peso for menor ou igual a 0
	   @ 062 ,254 BUTTON "Imp.Etiquetas"   WHEN nPesoSuc > 0 SIZE 40 ,11  FONT oDlg:oFont ACTION ImpEti() OF oDlg PIXEL 
    ELse   
    //--------------------------------
	   @ 033 ,187 MSGET oPesoSuc VAR nPesoSuc Picture "@E 999999.9" OF oDlg PIXEL SIZE 25 ,9 When .F.	
   	   @ 062 ,200 BUTTON "Pesagem"    SIZE 40 ,11  FONT oDlg:oFont ACTION Pesagem() OF oDlg PIXEL
	   //Felipe - 12/12/11 - Nao habilita o botao de impresso se o peso for menor ou igual a 0
	   @ 062 ,254 BUTTON "Imp.Etiquetas"  WHEN nPesoSuc > 0   SIZE 40 ,11  FONT oDlg:oFont ACTION ImpEti() When lPeso OF oDlg PIXEL 
    Endif

ACTIVATE MSDIALOG oDlg  CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³VldOp     ³AUTOR: ³Henrigue Gomes Oikawa  ³DATA: ³ 19/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Validacao da OP informada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³         s                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function VldOP()

dbSelectArea("SC2")
dbSetOrder(1)
If ! SC2->(dbSeek(xFilial("SC2")+cOP))
   Aviso("Erro","Op nao cadastrada",{"Ok"})
   Return .t.
EndIf

If cTM <> SC2->C2_CRWTM
   Aviso("Erro","Tipo de Movimento Invalido. Favor verificar.",{"OK"})
	Return .t.
EndIf

If (SC2->C2_QUANT - SC2->C2_CRWQIMP - SC2->C2_PERDA <= 0)
	Aviso("Erro","OP ja foi encerrada, nao podera ser apontada.",{"OK"})
	Return .t.
EndIf

CarregaSC2()

eval(bRefresh)
SysRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CarregaSC2³AUTOR: ³Henrigue Gomes Oikawa  ³DATA: ³ 19/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao auxiliar de abstecimento de variaveis e posicionam. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³         s                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CarregaSC2()

cProdProducao := SC2->C2_PRODUTO

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cProdProducao)
cDescricao := SB1->B1_DESC

dbSelectArea("SB5")
dbSetOrder(1)
dbSeek(xFilial("SB5")+cProdProducao)

Return .t.       
                            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³NewVar    ³AUTOR: ³Henrigue Gomes Oikawa  ³DATA: ³ 19/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Verifica se existem OP em aberto para Produto              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³         s                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function NewVar()

Local  cOPTmp   := Space(11)
Local  cProdSuc := if(nTipoSel>=1 .and. ntipoSel<=6,Getmv("CE_SUCATA"+Str(nTipoSel,1,0)),"") // busca os codigos conforme selecao - retorna (CE_SUCATA1, ... CE_SUCATA6)

if ntipoSel=0
   Return .F. 
endif

SC2->(DbSetOrder(2))
SC2->(DbSeek(xFilial("SC2")+alltrim(cProdSuc)))
While SC2->(!Eof() .AND. C2_FILIAL+alltrim(C2_PRODUTO) == xFilial("SC2")+alltrim(cProdSuc))
   If Empty(SC2->C2_DATRF)
      cOPTmp := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
      Exit
   Endif
   SC2->(DbSkip())
Enddo

If Empty(cOPTmp)
	Aviso("Erro","Nao existem OPs em aberto do produto "+AllTrim(cProdSuc)+"!",{"Ok"})
	Return .F.
Endif
//----------------------------------------
// Alterado por Cristiane  - 25/01/2012
//----------------------------------------
//----------------------------------------
// Alterado por Cristiane  - 23/08/2012
//----------------------------------------

If SM0->M0_CODIGO+SM0->M0_CODFIL     = '0101'
	_cPerg :="ETICF1    "
ElseIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0102'
	_cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0104'
	_cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0301' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL = '0105' // Ricardo Lima - 06/07/16
	_cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0302'
	_cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0303' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL = '0106' // Ricardo Lima - 06/07/16 //Felipe - 09/10/13 - Inclusao de grupo de perguntas para Teresina
	_cPerg :="ETICF4    "
EndIf

dbselectarea("SX1")
dbsetorder(1)
dbseek(_cPerg+"02")
cTurno  := alltrim(X1_CNT01)
MV_PAR02:= alltrim(X1_CNT01)

//----------------------------------------

cOP		  	  := cOPTmp
cTM           := "012"
nPesoSuc      := 0
cProdProducao := cProdSuc
cDescricao    := Left(Posicione("SB1",1,xFilial('SB1')+cProdSuc,"B1_DESC"),30)
cLocalImp     := MV_PAR01 
//cTurno        := MV_PAR02

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³VldLocal  ³AUTOR: ³Henrigue Gomes Oikawa  ³DATA: ³ 19/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Valida Local                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³         s                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldLocal()

If ! CB5->(DbSeek(xFilial("CB5")+cLocalImp))
   Aviso("Erro","Codigo nao cadastrado",{"Ok"})
   cLocalImp:=Space(6)
   Return .f.
EndIf

cLocalImp := CB5->CB5_CODIGO

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Pesagem   ³AUTOR: ³Henrigue Gomes Oikawa  ³DATA: ³ 19/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Pesagem                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ J.Francisco   ³01/09/11³Melhoria que deixa P/parametro a configuracao ³±±
±±³               ³        ³porta de comunicacao com a Balanca            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pesagem()

Local cPorta   := "COM2"
Local cBaudRate:= "9600"
Local cParity  := "0" // 0=NoParity,1=OddParity,2=EvenParity,3=MarkParity,4=SpaceParity
Local cData    := "8"
Local cStop    := "2" // 0=OneStopBit,1=One5StopBits,2=TwoStopBits
Local cTimeOut := "00500"
Local cSettings:= cBaudRate+','+cParity+','+cData+','+cStop+','+cTimeOut
Local cConteudo:= ""           
Local cChar    := ""

//³ J.Francisco   ³01/09/11³Melhoria que deixa P/parametro a configuracao da porta de comunicacao com a Balanca 
//Local nH       := FOpenPort(cPorta,cSettings,2)
Local _cPortaImp := GetMv("CE_PORTBAL" , .T. , cPorta +":"+cSettings) //String com a porta   ex.: "COM2:9600,0,8,2,00500"
Local nH         := CBOpenPort(_cPortaImp) //Funcao localizada no programa padrao MSCBIMP
//---------------------
Local nbytes   := 0
Local nLiq     := 0
Local nTara    := 0
Local cPeso
Local nPeso    := 0
//Alberto - 01/07/13- Obtem a posicao inicial e o tamanho da variavel de retorno do peso da balanca. Chamado 273923
Local _cVarPeso  := GetMv("CE_VARPESO" , .T. , "06,10") 
Local _nPosIni := VAL(SUBSTR(_cVarPeso, 1, AT(",", _cVarPeso) - 1))
Local _nTamanho:= VAL(SUBSTR(_cVarPeso, AT(",", _cVarPeso) + 1))

If Empty(cOP)
	fclose(nH)
	Return .F.
Endif

If Aviso("Confirmacao","Confirma a pesagem do produto?",{"Sim","Nao"}) == 2
   fclose(nH)
   Return .f.
EndIf   

If nH < 0      
	MsgAlert("ERRO - NAO ABRIU A PORTA "+_cPortaImp)
	fclose(nH)
	Return .f.
EndIf	

IncProc("Lendo Balanca ...",.t.)

//Fernando Avelar - 30/07/2013 - Chamado 275706
If CNUMEMP == '0101' //Manaus
	While cChar <> "p"
   		nbytes:= fread(nH,@cChar,1)
   		Sleep(100)
   		ProcessMessage()
	Enddo
ElseIf CNUMEMP == '0104' //Ponta Grossa
	While !cChar $ "D/F"
   		nbytes:= fread(nH,@cChar,1)
   		Sleep(100)
   		ProcessMessage()   
	Enddo
ElseIf CNUMEMP == '0301' .OR. CNUMEMP == '0303' .OR. CNUMEMP == '0105' .OR. CNUMEMP == '0106' // Ricardo Lima - 06/07/16 //Estancia ou Teresina (Felipe - 06/06/14 - Inclusao de Teresina)
	While cChar <> "p" //cChar <> chr(10) Alex Borges 20/12/2013 - Ajustado para implantação da balança em Estancia. Chamado 286706.
   		nbytes:= fread(nH,@cChar,1)
   		Sleep(100)
   		ProcessMessage()   
	Enddo
Else
	While cChar <> chr(10)
   		nbytes:= fread(nH,@cChar,1)
   		Sleep(100)
   		ProcessMessage()   
	Enddo
EndIf
//---------------------------------------------

//Alex Borges 21/11/2013 - Ajustado qtd de leitura de bytes para buscar o peso liquido. chamado 275762
//nbytes:= fread(nH,@cConteudo,20)
nbytes:= fread(nH,@cConteudo,30)

// Calculo para considerar as casas decimais da balanca de acordo com o campo do SX3
//cPeso := Alltrim(Substr(cConteudo,06,10))
cPeso := Alltrim(Substr(cConteudo,_nPosini,_nTamanho))  //Alberto - 01/07/13 - Utiliza as variaveis _nPosini e _nTamanho para ler a varivel de peso. Chamado 273923
nPeso := Val(cPeso)
fclose(nH)
nPesoSuc := nPeso

If (SC2->C2_QUANT - SC2->C2_CRWQIMP - SC2->C2_PERDA) < nPesoSuc
	MsgAlert("Peso do produto e maior que o saldo da OP:"+CHR(13)+CHR(10)+"Peso = "+Str(nPesoSuc,6,1)+CHR(13)+CHR(10)+"Saldo OP = "+Str((SC2->C2_QUANT - SC2->C2_CRWQIMP - SC2->C2_PERDA),10,1))
	lPeso := .F.
	fclose(nH)
	Return .f.
Endif

If nPesoSuc > 0
	lPeso := .T.
Else
	lPeso := .F.
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ImpEti    ³AUTOR: ³Henrigue Gomes Oikawa  ³DATA: ³ 19/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Impressao das Etiquetas                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³         s                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpEti()

If	Aviso("Confirmacao","Confirma a impressao das etiquetas?",{"Sim","Nao"}) == 2
   Return .f.
EndIf   

// Alex Borges - 30/09/15 - Chamado: 332084
Begin Transaction

U_EtiqPrdc(nPesoSuc)

//Gravacao da quantidade impressa em campo especifico Crown:
RecLock("SC2",.F.)
SC2->C2_CRWQIMP += nPesoSuc
SC2->(MsUnLock())

End Transaction

lPeso := .F.
Close(oDlg)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SelTpSuc ³ Autor ³Henrique Gomes Oikawa  ³ Data ³20/10/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por manter o Layout independente da     ³±±
±±³          ³ resolucao horizontal do Monitor do Usuario.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaEST                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe     ³29/09/06³      ³ Inserido mais um tipo de selcao na janela³±±
±±³            ³        ³      ³ inicial da rotina                        ³±±
±±³ Luiz Cesar ³30/10/06³      ³ Ins. mais um tipo de selecao na janela   ³±±
±±³            ³        ³      ³ inicial da rotina (Espula)               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SelTpSuc()

Local nRadioGrp1	 := 0
Local oRadioGrp1
Local _aArea   		:= {}
Local _aAlias  		:= {}
Private _oDlg				// Dialog Principal
Private VISUAL := .F.                        
Private INCLUI := .F.                        
Private ALTERA := .F.                        
Private DELETA := .F.                        

DEFINE MSDIALOG _oDlg TITLE OemtoAnsi("Impressao de etiquetas de sucata") FROM C(331),C(390) TO C(487),C(662) PIXEL

	@ C(004),C(004) TO C(065),C(134) LABEL "Selecione o tipo de Sucata" PIXEL OF _oDlg
	@ C(010),C(007) Radio oRadioGrp1 Var nRadioGrp1 Items "Sucata sem pintura (Tipo 1)","Sucata pintada (Tipo 3)","Pontas e caldas","Sucata por devolução","Sucata Processo 1912","Espula" 3D Size C(095),C(010) PIXEL OF _oDlg
	DEFINE SBUTTON FROM C(067),C(100) TYPE 1 ENABLE OF _oDlg ACTION (lSeleOK:=.T.,nTipoSel:=nRadioGrp1,_oDlg:End())

ACTIVATE MSDIALOG _oDlg CENTERED 

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ C        ³ Autor ³Henrique Gomes Oikawa  ³ Data ³20/10/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao auxiliar para as interfaces do programa principal   ³±±
±±³          ³ Utilizado para austes conforme resolucao de video          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaEST                                                    ³±±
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
Static Function C(nTam)                                                         

Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     

If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
	nTam *= 0.8                                                                
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
	nTam *= 1                                                                  
Else	// Resolucao 1024x768 e acima                                           
	nTam *= 1.28                                                               
EndIf                                                                         
                                                                                
// Tratamento para tema "Flat"                                               
If "MP8" $ oApp:cVersion                                                      
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
		nTam *= 0.90                                                            
	EndIf                                                                      
EndIf                                                                         

Return Int(nTam)

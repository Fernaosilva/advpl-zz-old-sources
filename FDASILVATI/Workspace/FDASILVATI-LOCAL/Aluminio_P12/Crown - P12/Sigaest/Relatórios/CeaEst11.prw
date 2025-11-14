#INCLUDE "CRC.CH"
#DEFINE ARQOP   "OP.REG"

#DEFINE OP        1
#DEFINE TM        2
#DEFINE QTD       3
#DEFINE QTDSPROD  4
#DEFINE PRODUTO   5
#DEFINE DESCRICAO 6
#DEFINE PESOB     7
#DEFINE MODOAPONT 8
#DEFINE LINHA     9
#DEFINE QTDSIMP   10 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³DEFINE usado no array de controle de etiqueta                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE POSPRODUTO  1
#DEFINE POSQTD      2
#DEFINE POSUSUARIO  3
#DEFINE POSNOTA     4
#DEFINE POSSERIE    5
#DEFINE POSFORNECE  6
#DEFINE POSLOJA     7
#DEFINE POSOP      11

Static nSegundo   := Seconds()

Static lManual    := .F.
STATIC lOPEncerra := .F. //OP encerrada


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CEAEST11   ³ Autor ³ Adriano Marion      ³ Data ³ 27/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de impressao de etiquetas de Tampas Basicas - CEA   ³±±
±±³          ³ Baseado no CRC070.prw                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³15/03/07³Mudanca da descricao finaliza para finaliza OP³±±
±±³ Marion        ³17/07/07³Projeto CEMA                                  ³±±
±±³ Katia (JMJ)   ³17/08/07³Inibicao do campo Encerra/Finaliza            ³±±
±±³ Katia (JMJ)   ³13/06/08³ Alterada a variavel cusuario p/cusername,    ³±±
±±³                ³        ³ devido a conversao para o P10.              ³±±
±±³ Luiz Cesar    ³24/09/08³Correcao busca de cperg (P10)                 ³±±
±±³ Luiz Cesar    ³26/09/08³Revisao busca SX1                             ³±±
±±³ Cristiane     ³11/06/13³Chamado 272265 - Tratar o peso por fabricante ³±±
±±³ Cristiane     ³05/09/13³Chamado 274559 - Coloquei para finalizar a OP ³±± 
±±³ Cristiane     ³27/11/13³Nao permitir inclusao de OP fora do mes poste ³±±
±±³				  ³		   ³rior em Manaus. Chamado: 283651               ³±±
±±³ Cristiane     ³02/12/13³Tratar a funcao data - mudanca de turno       ³±±
±±³				  ³		   ³ Chamado: 283653                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³07/01/15³ Projeto A001/15 - Chamado: 312366 			  ³±±
±±³               ³        ³ Tratamento para turnos 1, 2 e 3 com horarios ³±±
±±³               ³        ³ distintos em cada filial					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³20/03/15³ Chamado: 317700 - Melhoria -Alteração peso da³±±
±±³               ³        ³ embalagem de tampas.    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³22/02/16³Chamado:341535 - altera peso de determinados  ³±±
±±³               ³        ³ produtos do parametro    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³26/09/16³Chamado:354564 - Ajuste cálculo tampa básica  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³06/07/16³Chamado: 350681 Inclusao das novas filiais    ³±±
±±³               ³        ³Cema Estancia e Teresina.  					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CEAEST11()
Local oOP
Local oProduto
Local oDescricao
Local oMeter
Local oQTD
Local oPeso
Local oQTDSPROD
Local oQTDSPallet
Local oQTDISPALLET
Local oLocalImp
Local oModoApont
Local oLinha
Local aModoApont :={"Manual"}//,"Automatico"}
Local oTimer
Local aTamanho := {space(6),space(11),space(15),space(10),space(10),space(25),space(10)}
Local aArea2 := {}

Private cCRWDirPlc := GetMv("MV_CRWDPLC")
Private oDlg
Private cOP            :=space(11)
Private cTM 		     :=space(3)
Private nQtdProducao   := 0          
Private nPesoBruto     := 0        
Private nSaldoPallet   := 0
Private nSaldoIPallet  := 0
Private nSaldoProducao := 0
Private nSaldoImp      := 0
Private cProdProducao  :=space(15)
Private cDescricao	  :=space(30)
Private cLocalImp      :=space(06)
Private cLinhaProd     :=space(1)
Private cModoApont     :=space(10)
Private nProd          := 0

Private lMSHelpAuto := .F.
Private aListBox    := {}
Private bRefresh    := {||oProduto:Refresh(),oDescricao:Refresh(),oQTDSPROD:Refresh(),oQTD:Refresh(),oPeso:Refresh(),oOP:Refresh(),oModoApont:Refresh(),oLinha:Refresh(),oQTDSPallet:Refresh(),oQTDISPALLET:Refresh(),oMeter:Refresh()}
Private bMeter      := {|x|oMeter:Set(x)}
Private bOP         := {||oOP:SetFocus()}
Private oList
Private oBotaoPar
Private oBotaoExclui
Private oBotao
Private oBotao2
Private _lContinua := .t.

Private XX_PAR02	// Variavel para controle de troca de turno

//Ú´PA0 - Tabela de LogÃÄ
If !U_DDPA0()
	Aviso("Tabela de Log","Tabela de Log (PA0) não está disponível!",{"OK"})
EndIf
//ÀÄPA0 - Tabela de LogÃ
 
// Cristiane 23/05/11
If SM0->M0_CODIGO+SM0->M0_CODFIL     = '0101'
       _cPerg :="ETICF1    "
ElseIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0102'
       _cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0104'
       _cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0301'  .OR. SM0->M0_CODIGO+SM0->M0_CODFIL = '0105'  // Rciardo Lima - 30/09/16
       _cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0302'
       _cPerg :="ETICF3    "
EndIf

Pergunte(_cPerg,.F.)
XX_PAR02 := Upper(MV_PAR02)

If MudaTurno()
	Aviso("Turno","Favor mudar o turno",{"OK"})
	Pergunte(_cPerg,.t.)
EndIf
MV_PAR02 := Upper(MV_PAR02)

//Registra "Troca de Turno" realizada pelo operador
If XX_PAR02 != Upper(MV_PAR02)
	LocLog("O operador trocou o Turno de "+XX_PAR02+" para "+MV_PAR02)
EndIf

aArea2  := GetArea()
dbselectarea("SX1")
dbsetorder(1)

// Luiz Cesar - 26/09/2008 - Correcao de busca
dbseek(_cPerg+"02")

RECLOCK("SX1",.F.)
X1_CNT01 := Upper(MV_PAR02)
MSUNLOCK()
RestArea(aArea2)

__cInternet := NIL

NewVar()
DEFINE MSDIALOG oDlg FROM 5, 5 TO 25, 80 TITLE OemToAnsi("Apontamento Tampa Basica Turno ("+MV_PAR02+")" )
oDlg:lEscClose := .F.

@ 002 ,003 To 060, 295 PIXEL
@ 002 ,133 To 060, 134 PIXEL
@ 008 ,007 SAY 'Tipo de Movimento' OF oDlg PIXEL SIZE 45 ,9
@ 007 ,052 MSGET cTM OF oDlg PIXEL SIZE 24 ,9 VALID ExistCpo("SF5") .and. a250TM() F3 "SF5" When Empty(cTM)
@ 021 ,007 SAY 'OP' OF oDlg PIXEL SIZE 45 ,9
@ 020 ,052 MSGET oOP VAR cOP OF oDlg PIXEL SIZE 54 ,9 Valid VldOP() F3 "SC2"

@ 034 ,007 SAY 'Peso Bruto' OF oDlg PIXEL SIZE 45 ,9
@ 033 ,052 MSGET oPeso VAR nPesoBruto Picture "@E 999999.999" OF oDlg PIXEL SIZE 64 ,9 Valid (CalcTB() .and. nPesoBruto > 35 )

@ 047 ,007 SAY 'Produto' OF oDlg PIXEL SIZE 45 ,9
@ 046 ,052 MSGET oProduto VAR cProdProducao OF oDlg PIXEL SIZE 64 ,9 When .F.

@ 008 ,137 SAY 'Descricao' OF oDlg PIXEL SIZE 45 ,9
@ 007 ,187 MSGET oDescricao VAR cDescricao OF oDlg PIXEL SIZE 94 ,9 When .F.
@ 021 ,137 SAY 'Falta produzir MI' OF oDlg PIXEL SIZE 45 ,9
@ 020 ,187 MSGET oQTDSPROD VAR nSaldoProducao OF oDlg PIXEL SIZE 44 ,9 When .F.

@ 021 ,234 SAY 'Pal' OF oDlg PIXEL SIZE 40 ,9
@ 020 ,255 MSGET oQTDSPallet VAR nSaldoPallet Picture "@E 999999.999" OF oDlg PIXEL SIZE 25 ,9 When .F.

@ 034 ,234 SAY 'Impr' OF oDlg PIXEL SIZE 40 ,9
@ 033 ,255 MSGET oQTDISPallet VAR nSaldoIPallet Picture "@E 999999.999" OF oDlg PIXEL SIZE 25 ,9 When .F.

@ 034 ,137 SAY 'Qtd por Pallet' OF oDlg PIXEL SIZE 45 ,9
@ 033 ,187 MSGET oQTD VAR nQtdProducao Picture "@E 999999.999" OF oDlg PIXEL SIZE 44 ,9 When .F. 

@ 047 ,234 SAY 'Linha' OF oDlg PIXEL SIZE 14 ,9
@ 046 ,267 MSGET oLinha VAR cLinhaProd OF oDlg PIXEL SIZE 14 ,9  When .f.

@ 047 ,137 SAY 'Modo Apontamento' OF oDlg PIXEL SIZE 45 ,9
@ 046, 187 MSCOMBOBOX oModoApont  VAR cModoApont    ITEMS aModoApont    SIZE 40,09 PIXEL OF oDlg VALID  (Var2ListBox(oList:nAT),.t.)
																										  
@ 065 ,003 LISTBOX oList ITEMS aTamanho FIELDS HEADER "Linha","OP", "Produto","Qtd por Pallet","Falta produzir","Falta Imprimir","Modo" ,"Local Imp" SIZE 290, 55 ON CHANGE ListBox2Var(oList:nAT) OF oDlg PIXEL
@ 125 ,003 METER oMeter VAR nProd TOTAL 100 SIZE 290, 10 OF oDlg BARCOLOR GetSysColor(13),GetSysColor() PIXEL
@ 137 ,108 BUTTON oBotaoPar PROMPT "Parametros" SIZE 40 ,11  FONT oDlg:oFont ACTION  VldPerg() OF oDlg PIXEL
@ 137 ,158 BUTTON oBotao PROMPT "Apontar" SIZE 40 ,11  FONT oDlg:oFont ACTION  Aponta(oList:nAT,.t.) OF oDlg PIXEL

// Cristiane 05/09/13
@ 137 ,208 BUTTON oBotao2 PROMPT "Finaliza OP" SIZE 40 ,11  FONT oDlg:oFont ACTION FinalizaOP() OF oDlg PIXEL

NewListBox()
DEFINE TIMER oTimer INTERVAL 3000 ACTION AnalisaSinal() OF oDlg
oTimer:Activate()

ACTIVATE MSDIALOG oDlg  CENTERED
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³VldPerg   ³AUTOR: ³                       ³DATA: ³ 19/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Valida Dicionario de Perguntas utilizadas                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³23/05/11³Separacao da pergunta das empresas/filiais    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldPerg()

//Luiz Cesar - 24/09/2008 - Correcao CPERG
Local cPerg  := "ETICF2    "
Local aArea  := GetArea()
Local aPergu := {}
Local nI     := 0
Local nX     := 0
Local aArea1 := {}

If SM0->M0_CODIGO+SM0->M0_CODFIL     = '0101'
       cPerg :="ETICF1    "
ElseIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0102'
       cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0104'
       cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0301'
       cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0302'
       cPerg :="ETICF3    "
EndIf

dbSelectArea("SX1")
dbSetOrder(1)

cPerg := PADR(cPerg,6)

If GetSrvProfString("RpoVersion","")=="507"
	Aadd(aPergu,{cPerg,"01","Destino da Impressao?","mv_ch01","C",06,0,0,"G","","mv_par01",''             ,''               ,"",""               ,"",""     ,""      ,""      ,""      ,""      ,"","","","","CB5"})
	Aadd(aPergu,{cPerg,"02","Turno               ?","mv_ch02","C",01,0,0,"G","","mv_par02",''             ," "              ,"",''               ,"",""     ,''      ,''      ,''      ,""      ,"","","","",""})
Elseif GetSrvProfString("RpoVersion","")=="508"
	//                 1         2                        3                      4                     5       6  7  8 9  10  11    12         13                14              15       16           17    18               19      20    21 22    23       24       25    26  27 28       29 30 31 32 33 34 35 36   37   38
	Aadd(aPergu,{cPerg,"01","Impressora          ?","Pesquisar por       ?","Pesquisar por       ?","mv_ch1" ,"C",06,0,0,"G","","mv_par01",''              ,''               ,""   ,""               ,"",""                ,"" ,""       ,"","",""      ,""      ,""      ,"","",""      ,"","","","","","","","","CB5",""})
	Aadd(aPergu,{cPerg,"02","Turno               ?","Turno               ?","Turno               ?","mv_ch2" ,"C",01,0,0,"G","","mv_par02",""              ,""               ,''   ," "              ,"",""                ,"" ,""       ,"","",""      ,""      ,""      ,"","",""      ,"","","","","","","","",""   ,""})
Endif

For nI:=1 to Len(aPergu)
	If !dbSeek(cPerg+aPergu[nI,2])
		RecLock("SX1",.T.)
		For nX:=1 to FCount()
			FieldPut(nX,aPergu[nI,nX])
		Next
		MsUnlock()
	Endif
Next
RestArea(aArea)

If Pergunte(cPerg,.t.)
   
	If MV_PAR02 $ "a"
		MV_PAR02 := "A"
	ElseIf MV_PAR02 $ "b"
		MV_PAR02 := "B"
	ElseIf MV_PAR02 $ "c"
		MV_PAR02 := "C"
	ElseIf MV_PAR02 $ "d"
		MV_PAR02 := "D"	
	EndIf

	//Ú´Registra "Troca de Turno" realizada pelo operadorÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If XX_PAR02 != Upper(MV_PAR02)
		LocLog("O operador trocou o Turno de "+XX_PAR02+" para "+MV_PAR02)
	EndIf
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Registra "Troca de Turno" realizada pelo operadorÃ

	//Felipe em 17/11/2005 -> Atualiza o SX1 para na impressao da sucata ter o mesmo turno
	aArea1  := GetArea()
	dbselectarea("SX1")
	dbsetorder(1)
	If dbseek(cperg+"02")
		RECLOCK("SX1",.F.)
		X1_CNT01 := Upper(MV_PAR02)
		MSUNLOCK()
	EndIf
	
	RestArea(aArea1)

EndIf

Return

Static Function GeraSD3(nQtdPerd,nX)

Local aMATA250 := {}
Local cDoc

Private lMSErroAuto := .F.
DEFAULT nQtdPerd := 0
cDoc := u_ProxDoc()
aMata250      :={{"D3_TM"     ,cTM       , NIL},;
{"D3_COD"    ,SC2->C2_PRODUTO		  , NIL},;
{"D3_UM"     ,SC2->C2_UM            , NIL},;
{"D3_OP"     ,aListBox[nX,OP]       , NIL},;
{"D3_LOCAL"  ,SC2->C2_LOCAL         , NIL},;
{"D3_CLINHA" ,SC2->C2_CLINHA        , NIL},;
{"D3_CTURNO" ,mv_par02              , NIL},;
{"D3_EMISSAO",U_RetData()           , NIL},;
{"D3_DOC"    ,cDoc , NIL}}

If nQtdPerd == 0
	aadd(aMata250,{"D3_QUANT"  ,aListBox[nX,QTD]      , NIL})
Else
	aadd(aMata250,{"D3_PERDA"  ,nQtdPerd              , NIL})
	aadd(aMata250,{"D3_QUANT"  ,0                     , NIL})
	aadd(aMata250,{"D3_PARCTOT","T"                   , NIL})
EndIf

MSExecAuto({|x|MATA250(x)},aMata250)
If lMsErroAuto
	conout(replicate("-",80))
	conout("E R R O")
	conout("Falha no apontamento da producao")
	conout("Data: "+dtoc(ddataBase))
	conout("Hora: "+Time())
	conout("Verifique o arquivo AUTOERRO.LOG")
	conout(replicate("-",80))
	Aviso("ERRO","Falha no apontamento da producao, verifique o arquivo AUTOERRO.LOG para maiores detalhes.",{"OK"})
Else
	dbSelectArea("SC2")
	If RecLock("SC2",.F.)
		SC2->C2_APNA := 0
		msUnLock()
	EndIf
endIf

Return !lMSErroAuto

Static Function FinalizaOP()
Local nCont:=0
Local nH
If cModoApont#'Manual'
	MsgStop('Em modo automatico','AVISO')
	Return .f.
EndIf
If	Aviso("Atencao","Esta opcao ira finalizacar a OP nao permitindo mais o apontamento, com isso a quantidade restante estara registrada como qtde perdida, confirma a finalizacao da OP?",{"Sim","Nao"}) == 2
	Return .f.
EndIf
CB0->(DBSetOrder(4)) // INDICE POR CB0_FILIAL+CB0_OP+CB0_NUMSEQ
CB0->(DBSeek(xFilial()+aListBox[oList:nAT,OP]+Space(6)))
While CB0->(! Eof() .and. CB0_FILIAL+CB0_OP+CB0_NUMSEQ == xFilial()+aListBox[oList:nAT,OP]+Space(6))
	nCont++
	CB0->(DBSkip())
End
If ! Empty(nCont)
	If	Aviso("Atencao","Existem "+Alltrim(Str(nCont,5))+" pallets ainda nao apontados, confirma o encerramento da OP?",{"Sim","Nao"}) == 2
		Return .f.
	EndIf
EndIf
If nSaldoProducao > 0
	If RecLock("SC2",.f.)
		SC2->C2_DATRF   := dDatabase
		SC2->C2_CRWFINA := Alltrim(cUserName)
		SC2->C2_CRWQFIN := SC2->C2_CRWQIMP
		SC2->C2_CRWQIMP := SC2->C2_QUANT
		MsUnlock()
	Endif
	
EndIf
Return .t.

Static Function AnalisaSinal()
Local nX:= 0
Local aDir
Local cFile:=''

If MudaTurno()
	Final("Atencao","Troca de turno")
EndIf
oDlg:cCaption := "Apontamento Tampa Basica Turno ("+MV_PAR02+")"
dbSelectArea("SC2")
dbSetOrder(1)
For nX:= 1 to Len(aListBox)
	cFile:=''
	SC2->(dbSeek(xFilial()+aListBox[nx,OP]))
	aListBox[nX,QTDSPROD] := Round(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA,3)
	aListBox[nX,QTDSIMP ] := Round(SC2->C2_QUANT - SC2->C2_CRWQIMP - SC2->C2_PERDA,3)
	If nX == oList:nAt
		nSaldoProducao := Round(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA,3)
		nSaldoImp      := Round(SC2->C2_QUANT - SC2->C2_CRWQIMP - SC2->C2_PERDA,3)
		nSaldoPallet   := Round(nSaldoProducao/nQtdProducao,3)
		nSaldoIPallet  := Round(nSaldoImp/nQtdProducao,3)
		nProd := ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)
		eval(bMeter,nProd)
		eval(bRefresh)
	EndIf
	oList:Refresh()
	If aListBox[nX,MODOAPONT] # 'Automatico'
		loop
	EndIf
	IF Val(aListBox[nX,LINHA]) <= 0
		loop
	EndIf
	
	aDir := Directory(Alltrim(cCRWDirPlc)+"\*."+StrZero(Val(aListBox[nX,LINHA]),3))
	If Len (aDir) <= 0
		Loop
	EndIf

	If Aponta(nX,.F.)
		cFile:=aDir[1,1]
		__CopyFile(Alltrim(cCRWDirPlc)+"\"+cFile,Alltrim(cCRWDirPlc)+'\lidos\'+cFile)
		FErase(Alltrim(cCRWDirPlc)+"\"+cFile)
	EndIf
Next
Return

Static Function Aponta(nX,lPergunta)
Local lEtiqPrd  := ExistBlock("EtiqPrdc")
Local lOk := .t.
Local nH

If lPergunta#NIL
	If lPergunta
		If cModoApont#'Manual'
			MsgStop('Em modo automatico','AVISO')
			Return .f.
		EndIf
		If aListBox[nX,QTDSIMP] < aListBox[nX,3] .OR. aListBox[nX,QTDSIMP] <= 0 //Felipe - 06/10 - Op permitia gerar etiqueta com saldo maior q o disponivel na OP
			MsgStop('Op Finalizada ou com saldo insuficiente!'  + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
			return .f.
		EndIf
		If aListBox[nX,QTDSPROD] < aListBox[nX,3] .OR. aListBox[nX,QTDSPROD] <= 0//Felipe -06/10 - Op permitia gerar etiqueta com saldo maior q o disponivel na OP
			MsgStop('Op Finalizada ou com saldo insuficiente!!' + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
			return .f.
		EndIf
		If	Aviso("Confirmacao","Confirma o Apontamento?",{"Sim","Nao"}) == 2
			Return .f.
		EndIf
	Else
		If aListBox[nX,QTDSIMP] < aListBox[nX,3] .OR. aListBox[nX,QTDSIMP] <= 0 //Felipe - 06/10 - Op permitia gerar etiqueta com saldo maior q o disponivel na OP
			MsgStop('Op Finalizada ou com saldo insuficiente!'  + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
			return .f.
		EndIf
		If aListBox[nX,QTDSPROD] < aListBox[nX,3] .OR. aListBox[nX,QTDSPROD] <= 0//Felipe -06/10 - Op permitia gerar etiqueta com saldo maior q o disponivel na OP
			MsgStop('Op Finalizada ou com saldo insuficiente!!' + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
			return .f.
		EndIf
	EndIf
EndIf

If aListBox[nX,QTDSIMP] <= 0
  	return .f.
EndIf
If aListBox[nX,QTDSPROD] <= 0
   return .f.
EndIf

// nH := U_SemD3Lock() *** Felipe em 13/02/06
dbSelectArea("SC2")
SC2->(DbSetOrder(1))
SC2->(DbSeek(xFilial()+aListBox[nX,OP]))
RecLock("SC2",.F.)
SC2->C2_APNA := SC2->C2_APNA + aListBox[nX,QTD]
SC2->C2_CRWQIMP +=  aListBox[nX,QTD]
MsUnLock()

If VerficaSeAponta()
	lOk := .t. //GeraSD3(,nX)
EndIf
If lEtiqPrd .and. lOK

   //Alterado por Marion em 17/07/07 - Projeto CEMA *
   If SM0->M0_CODIGO+SM0->M0_CODFIL == "0101"
      U_CEAEST09(aListBox[nX,QTD])
   Endif
EndIf

// U_SemD3UnLock(nH) *** Felipe em 13/02/06
oList:Refresh()

Return .T.

Static Function VerficaSeAponta()
Local nTimePar := 0
If Empty(GetNewPar("MV_TIMEPRD",0) )
	Return .t.
EndIF
nTimePar := nPar*60
If (nSegundo+nTimePar <= Seconds()) .and. nTimePar > 0
	nSegundo := Seconds()
	Return .t.
EndIf
If SC2->C2_APNA == 0
	Return .f.
EndIf
Return .f.

Static Function CalcTB()
dbSelectArea("SB1")
dbSetOrder(1)         
dbSeek(xFilial("SB1")+cProdProducao)
If Substr(SB1->B1_GRUPO,1,2) <> "TB"
	Aviso("Erro","Produto nao e do grupo de Tampa Basica",{"Ok"})
	If Empty(aListBox[oList:nAT,PESOB])
		Return .f.
	EndIf
Endif                     

//Alterado por Cristiane 11/06/13

// Luiz Cesar - chamado 353564 - Inversão IF para calculo correto tampa basica - 26/09/2016
IF ALLTRIM(SB1->B1_COD) $ ALLTRIM(GetNewPar("CE_PESPRB2","0")) // RICARDO LIMA - 22/02/16
   nQtdProducao := ROUND(((nPesoBruto-GetNewPar("CE_PESEMB2","0"))/(SB1->B1_PESO/1000)),0) /1000
ELSEIF ALLTRIM(SB1->B1_FABRIC)="SHEN"
   //nQtdProducao := ROUND(((nPesoBruto-35)/(SB1->B1_PESO/1000)),0) /1000 //Alex Borges - 20/03/15 - Chamado: 317700
   nQtdProducao := ROUND(((nPesoBruto-GetNewPar("CE_PESEMB0","0"))/(SB1->B1_PESO/1000)),0) /1000
ELSE
   //nQtdProducao := ROUND(((nPesoBruto-33)/(SB1->B1_PESO/1000)),0) /1000 //Alex Borges - 20/03/15 - Chamado: 317700
   nQtdProducao := ROUND(((nPesoBruto-GetNewPar("CE_PESEMB1","0"))/(SB1->B1_PESO/1000)),0) /1000 
ENDIF 

Return .t.

Static Function VldOP()
Local nX

// Cristiane 27/11/13
Local aArea3 := {}  
dbSelectArea("SC2")
dbSetOrder(1)
aArea3  := GetArea()
dbSelectArea("CB0")
CB0->(dbSetOrder(7))
If CB0->(dbSeek(xFilial("CB0")+cOP+'01001')) //SE A OP FOR ENCONTRADA NA TABELA DE ETIQUETAS
	_dNascOP := CB0->CB0_DTNASC
EndIf  

_dDataAtual := U_RetData()  // 02/12/13

If CNUMEMP == '0101' //SE A EMPRESA FOR MANAUS
	If SC2->(dbSeek(xFilial("SC2")+cOP)) //SE A OP FOR ENCONTRADA
		If SC2->C2_APNA > 0 .AND. SUBSTR(DToc(_dNascOP),4,2) < SUBSTR(DToC(_dDataAtual),4,2) //SE JA TEM ETIQUETA E FOI IMPRESSA NO MES ATUAL
			If SUBSTR(DToC(SC2->C2_EMISSAO),4,2) < SUBSTR(DToC(_dDataAtual),4,2) //SE O MES DE EMISSAO DA OP E MENOR DO QUE O MES ATUAL
				Aviso("OP Invalida","OP fora de validade. Utilize uma OP cadastrada para o mes corrente",{"Ok"})
				Return .f.
			ElseIf SUBSTR(DToC(SC2->C2_EMISSAO),4,2) > SUBSTR(DToC(_dDataAtual),4,2)	
 	            Aviso("OP Invalida","OP fora de validade. Utilize uma OP cadastrada para o mes corrente",{"Ok"})
		        Return .f.	
			EndIf
		ElseIf SUBSTR(DToC(SC2->C2_EMISSAO),4,2) > SUBSTR(DToC(_dDataAtual),4,2)	
	        Aviso("OP Invalida","OP fora de validade. Utilize uma OP cadastrada para o mes corrente",{"Ok"})
		    Return .f.
		EndIf
	Else
		Aviso("Erro","Op nao cadastrada",{"Ok"})
		Return .f.
	EndIf
EndIf

RestArea(aArea3)  

//posicionar CB0 para buscar data de nascimento de etiqueta colocar a validacao pela data + ano
dbSelectArea("SC2")
dbSetOrder(1)
If ! SC2->(dbSeek(xFilial()+cOP))
	Aviso("Erro","Op nao cadastrada",{"Ok"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf                

//Alterado por Marcos Cesar - Nao deixar apontar OP Prevista - 01/03/06 
If SC2->C2_TPOP = "P"
  MsgStop("Esta OP está com status de Prevista. Portanto ela não poderá ser produzida.")
  If Empty(aListBox[oList:nAT,OP])
  	Return .f.
  EndIf
  cOp := aListBox[oList:nAT,OP]
  Return .t.
Endif

If cTM <> SC2->C2_CRWTM
	Aviso("Erro","Tipo de Movimento Invalido. Favor verificar.",{"OK"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf

If (SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA <= 0)
	Aviso("Erro","OP ja foi encerrada, nao podera ser apontada.",{"OK"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf
If Ascan(aListBox,{|x|x[1] == cOP}) > 0
	Aviso("Erro","OP ja inserida",{"OK"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf
nX := Ascan(aListBox,{|x|Alltrim(x[LINHA]) == SC2->C2_CLINHA})
If  nX> 0
	Aviso("Erro","A Linha "+SC2->C2_CLINHA+" da OP "+cOP+" ja esta em uso na OP "+aListBox[nX,OP],{"Ok"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf
CarregaSC2(.t.)

If ! _lContinua

	Aviso("Erro"," O produto "+SC2->C2_PRODUTO+" da OP "+cOP+" nao pode ser apontado nesta rotina !",{"Ok"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
	
Endif	

nProd := ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)
eval(bMeter,nProd)
eval(bRefresh)
IncListBox()
SysRefresh()
Return

Static Function CarregaSC2(lPrimeiraVez)

_cProdApont := GETMV("CE_PRDTBOP")
lPrimeiraVez := If(lPrimeiraVez==NIL,.f.,lPrimeiraVez)
cProdProducao := SC2->C2_PRODUTO
nSaldoProducao := Round(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA,3)
nSaldoImp      := Round(SC2->C2_QUANT - SC2->C2_CRWQIMP - SC2->C2_PERDA,3)
dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial()+cProdProducao)
cDescricao := SB1->B1_DESC
dbSelectArea("SB5")   
dbSetOrder(1)
dbSeek(xFilial()+cProdProducao)
cLinhaProd := SC2->C2_CLINHA

_lContinua  :=  Iif(substr(cProdProducao,1,4) $ _cProdApont .and. sb1->b1_tipo = "PI",.t.,.f.)

If lPrimeiraVez
	cModoApont   := 'Manual'
EndIf
nSaldoPallet   := Round(nSaldoProducao/nQtdProducao,3)
nSaldoIPallet   := Round(nSaldoImp/nQtdProducao,3)
nProd := ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)
Return .t.

Static Function NewListBox()
Local nLinha
aadd(aListBox,Array(10))
nLinha := Len(aListBox)
aListBox[nLinha,OP]       := 	""
aListBox[nLinha,PRODUTO]  := 	""
aListBox[nLinha,QTD]      := 	0
aListBox[nLinha,QTDSPROD] := 	0
aListBox[nLinha,QTDSIMP]  := 	0
aListBox[nLinha,TM]       := 	""
aListBox[nLinha,DESCRICAO]:= 	""
aListBox[nLinha,PESOB]    := 	0
aListBox[nLinha,MODOAPONT]:= 	""
aListBox[nLinha,LINHA]    := 	" "
aListBox[nLinha,PESOB]    := 	0
nProd := 0
eval(bMeter,nProd)
oList:nAT:=Len(aListBox)
oList:SetArray(aListBox)
oList:bLine := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD], aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,PESOB]} }
oList:Refresh()
Return

Static Function IncListBox()
Local nLinha
If Len(aListBox) == 1 .and. Empty(aListBox[1,OP])
	nLinha := 1
Else
	aadd(aListBox,Array(10))
	nLinha := len(aListBox)
EndIf
aListBox[nLinha,OP]       := 	cOP
aListBox[nLinha,PRODUTO]  := 	cProdProducao
aListBox[nLinha,QTD]      := 	nQtdProducao
aListBox[nLinha,QTDSPROD] := 	nSaldoProducao
aListBox[nLinha,QTDSIMP]  := 	nSaldoImp
aListBox[nLinha,TM]       :=  cTM
aListBox[nLinha,DESCRICAO]:=  cDescricao
aListBox[nLinha,PESOB]    := 	nPesoBruto
aListBox[nLinha,MODOAPONT]:= 	cModoApont
aListBox[nLinha,LINHA]    := 	cLinhaProd
oList:nAT:=Len(aListBox)
oList:SetArray(aListBox)
oList:bLine := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD], aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,PESOB]} }
oList:Refresh()
lManual := 	(cModoApont=='Manual')
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Var2ListBox ³ Autor ³                     ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza informacoes no array que mostrado na tela         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork          	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe Geraldo³04/05/06³Tratamento para produtos com 22 camadas por   ³±±
±±³				  ³		   ³pallet										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Var2ListBox(nLinha)

//Alterado por Felipe - 04/05/2006 - Cristiane 11/06/13
lManual := 	(cModoApont=='Manual')
IF !lManual    
   IF ALLTRIM(SB1->B1_FABRIC)="SHEN"
      nQtdProducao := ROUND(((nPesoBruto-35)/(SB1->B1_PESO/1000)),0) /1000
   ELSE
      nQtdProducao := ROUND(((nPesoBruto-33)/(SB1->B1_PESO/1000)),0) /1000
   ENDIF 
ENDIF

aListBox[nLinha,OP]       := 	cOP
aListBox[nLinha,PRODUTO]  := 	cProdProducao
aListBox[nLinha,QTD]      := 	nQtdProducao
aListBox[nLinha,QTDSPROD] := 	nSaldoProducao
aListBox[nLinha,QTDSIMP]  := 	nSaldoImp
aListBox[nLinha,TM]       :=  cTM
aListBox[nLinha,DESCRICAO]:=  cDescricao
aListBox[nLinha,PESOB]    := 	nPesoBruto
aListBox[nLinha,MODOAPONT]:= 	cModoApont
aListBox[nLinha,LINHA]    := 	cLinhaProd
oList:SetArray(aListBox)
oList:bLine := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD],aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,PESOB]} }
oList:Refresh()
eval(bMeter,nProd)
lManual := 	(cModoApont=='Manual')
Return

Static Function NewVar()
cOP		  	  := space(11)
cTM           := space(3)
nQtdProducao  := 0
nSaldoProducao:= 0
nSaldoImp     := 0
nSaldoPallet  := 0
nSaldoIPallet := 0
cProdProducao := space(15)
cDescricao    := space(30)  
nPesoBruto    := 0
cLocalImp     := MV_PAR01
cModoApont    := "Manual"
cLinhaProd 	  := ' '
Return

Static Function ListBox2Var(nLinha)
If Empty(aListBox[nLinha,OP])
	Return
EndIf
cOP 				:= aListBox[nLinha,OP]
cProdProducao 	:= aListBox[nLinha,PRODUTO]
yucao 	:=	aListBox[nLinha,QTD]
nSaldoProducao := aListBox[nLinha,QTDSPROD]
nSaldoImp      := aListBox[nLinha,QTDSIMP]
nSaldoPallet   := Round(nSaldoProducao/nQtdProducao,3)
nSaldoIPallet   := Round(nSaldoImp/nQtdProducao,3)
cTM				:= aListBox[nLinha,TM]
cDescricao 		:= aListBox[nLinha,DESCRICAO]
nPesoBruto    	:=	aListBox[nLinha,PESOB]
cModoApont		:= aListBox[nLinha,MODOAPONT]
cLinhaProd		:= aListBox[nLinha,LINHA]
lManual := 	(cModoApont=='Manual')
SC2->(DbSeek(xFilial()+cOP))
nProd := ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)
eval(bMeter,nProd)
eval(bRefresh)
SysRefresh()
Return


Static Function ExcluiOp()
Local	nLinha := oList:nAT
If Empty(aListBox[nLinha,OP])
	Return
EndIF
If	Aviso("Confirmacao","Confirma a exclusao da OP?",{"Sim","Nao"}) == 2
	Return .f.
EndIf

aDel(aListBox,nLinha)
aSize(aListBox,Len(aListBox)-1)
If Empty(aListBox)
	NewListBox()
EndIf
oList:Refresh()
ListBox2Var(oList:nAT)
Return

Static Function VldLocal()
If ! CB5->(DbSeek(xFilial()+cLocalImp))
	Aviso("Erro","Codigo nao cadastrado",{"Ok"})
	cLocalImp:=Space(6)
	Return .f.
EndIf
Var2ListBox(oList:nAT)
Return .t.

Static Function MudaTurno()
Local _nFusoH := GetMv("MV_CRWHORA")
Local cHora  := Stuff(Left(time(),5),3,1,"")
Local cTurno:=''
Local cTpTurno := GetMv("MV_TURNOTP")

//Felipe - 07/01/15 - Hora de cada turno fica em parametros
Local cHrTur1 := GetNewPar("CE_HRTURN1","0600")
Local cHrTur2 := GetNewPar("CE_HRTURN2","1400")
Local cHrTur3 := GetNewPar("CE_HRTURN3","2200")

cHora := Alltrim(StrZERO(Val(Substr(chora,1,2))+_nfusoh,2)+Substr(cHora,3,2))
If Empty(MV_PAR02)
	Return .t.
EndIf

If cTpTurno == "1"
	
	//Felipe - 07/01/15 - Utiliza variaveis vindas de parametros
	If cHora >= cHrTur1 .and. cHora < cHrTur2
		cTurno:='1'
	ElseIf cHora >= cHrTur2 .and. cHora < cHrTur3
		cTurno:='2'
	Else
		cTurno:='3'
	EndIf
	
	If Alltrim(MV_PAR02) <> Alltrim(cTurno)
		
		//Ú´Registra Alerta do SistemaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		LocLog("Aviso para a troca de Turno! Turno atual = "+MV_PAR02)
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Registra Alerta do SistemaÃ
		
		Return .t.
	EndIf
	
Else
	
	If cHora >= '0600' .and. cHora < "1800"
		cTurno:='AC'
	Else
		cTurno:='BD'
	EndIf
	If (MV_PAR02 $ "AC" .and. cTurno == "BD") .or. (MV_PAR02 $ "BD" .and. cTurno == "AC")
		
		//Ú´Registra Alerta do SistemaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		LocLog("Aviso para a troca de Turno! Turno atual = "+MV_PAR02)
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Registra Alerta do SistemaÃ
		
		Return .t.
	EndIf
	
Endif

Return .f.


//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao LocLogÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

Grava Log

´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

01. Comentario

´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

NIL

ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/

Static Function LocLog(cMensagem)
Local aArea   := SX2->(GetArea())  // Salva Area


//Ú´PA0 - Tabela de LogÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
RecLock("PA0",.T.)
PA0->PA0_FILIAL	:= xFilial("PA0")					// Filial
PA0->PA0_DATA	:= Date()							// Data do Servidor
PA0->PA0_HORA	:= Left(Time(),5)					// Hora do Servidor
PA0->PA0_USUOPE	:= Alltrim(cUserName)   			// Usuario
PA0->PA0_CODIGO	:= GetSX8Num("PA0","PA0_CODIGO")	// Sequencia
PA0->PA0_CODORI	:= GetClientIp()					// IP do Cliente
PA0->PA0_MSG 	:= cMensagem						// Mesnsagem
ConfirmSx8()
MsUnLock()
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´PA0 - Tabela de LogÃ

RestArea(aArea)						// Retorna Area

Return Nil

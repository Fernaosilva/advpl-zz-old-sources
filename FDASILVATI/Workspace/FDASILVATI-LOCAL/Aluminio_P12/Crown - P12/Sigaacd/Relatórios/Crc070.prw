#INCLUDE "CRC.CH"
#DEFINE ARQOP   "OP.REG"
#DEFINE OP        1
#DEFINE TM        2
#DEFINE QTD       3
#DEFINE QTDSPROD  4
#DEFINE PRODUTO   5
#DEFINE DESCRICAO 6
#DEFINE LOCALIMP  7
#DEFINE MODOAPONT 8
#DEFINE LINHA     9
#DEFINE QTDSIMP   10
// DEFINE usado no array de controle de etiqueta
#DEFINE POSPRODUTO  1
#DEFINE POSQTD      2
#DEFINE POSUSUARIO  3
#DEFINE POSNOTA     4
#DEFINE POSSERIE    5
#DEFINE POSFORNECE  6
#DEFINE POSLOJA     7
#DEFINE POSOP      11

//ÚÄÄÄÄÄAÄTÄEÄNÄCÄAÄOÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Antes de rodar as funcoes verifique se contem os requisitos:                ³
//³01-campos                                                                   ³
//³C2_APNA          N  11  2 ---> Acumulado da producao que nao foi apontado   ³
//³B5_QPA           N  08  2 ---> Quantidade padrao de apontamento             ³
//³                                                                            ³
//³02-parametros                                                               ³
//³MV_TIMEPRD       C        ---> Tempo estimado para Apontamento da Producao  ³
//³                                                                            ³
//³03-Indice                                                                   ³
//³                                                                            ³
//³03-Tabelas                                                                  ³
//³                                                                            ³
//³02-Paramentro no arquivo APRSRV.INI                                         ³
//³Etiqueta             Posicao que esta contida o codigo da etiqueta          ³
//³                     Etiqueta=1-6 (posicao 1 tamanho 6)                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static nSegundo   := Seconds()
Static lManual    := .F.
STATIC lOPEncerra := .F. //OP encerrada

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CRC070     ³ Autor ³ Fernando Alves      ³ Data ³ 26/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Servico de monitoramento  das informacoes vindas da paleti-³±±
±±³          ³ zadora para impressao da etiqueta e apontamento da producao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork          	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marcos Cesar  ³01/03/06³Nao deixar apontar OPs Previstas.             ³±±
±±³ Felipe Geraldo³03/05/06³Tratamento para produtos com 22 camadas por   ³±±
±±³				  ³		   ³pallet										  ³±±
±±³ Marion        ³10/05/06³Tratamento para Etiquetas CEA                 ³±±
±±³ Marion        ³27/07/06³Tratamento Fuso Horario                       ³±±
±±³ Marion        ³08/05/07³Tratamento Paletes 21 e 22 camadas            ³±±
±±³ Katia         ³13/07/07³Projeto Custo CEA                             ³±±
±±³ Marion        ³17/07/07³Projeto CEMA                                  ³±±
±±³ Katia (JMJ)   ³17/08/07³Inibicao do campo Encerra/Finaliza            ³±±
±±³ Alberto       ³05/12/07³Criacao de parametro(ETICF1) para Manaus      ³±±
±±³ Marion        ³27/10/08³Projeto Aruma                                 ³±±
±±³ Fernando      ³05/05/10³Projeto Impr. automatica de etiqueta em Aruma ³±±
±±³ Alberto       ³01/12/10³ Projeto Ponta Grossa.Passou a utilizar o     ³±±
±±³		          ³	       ³ parametro CE_FILLATA que controlam as filiais³±±
±±³			      ³	       ³ que produzem latas.                          ³±±
±±³	J.Francisco   ³17/01/11|Acerto emissao de etiqueta automatica/Manual  ³±±
±±³			      ³	       ³utilizando Tabela PBH + PBT                   ³±±
±±³               ³        ³Chamado : 208014 Projeto A024/10              ³±±
±±³ Cristiane     ³23/05/11³Separacao da pergunta das empresas/filiais    ³±±
±±³ Cristiane     ³10/08/11³Chamado 224765-Liberar finaliza OP p/Manaus   ³±±
±±³ Cristiane     ³09/08/12³Pegar Turno do SX1 / Servidor. Chamado(236360)³±±
±±³ Cristiane     ³21/08/12³Ajustei SX1 sem o parametro 02 Chamado(236360)³±±
±±³ Fernando Avela³20/06/13³Nao permitir inclusao de OP fora do mes para  ³±±
±±³				  ³		   ³a planta de Manaus. Chamado: 268957           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³09/10/13³ PROJETO A027/13 - ARUMA TERESINA - FASE II   ³±±
±±³               ³		   ³CHAMADO: 284710 - Tratamentos para nova filial³±±
±±³               ³        ³ARUMA Teresina                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³08/11/13³Nao permitir inclusao de OP fora do mes poste ³±±
±±³				  ³		   ³rior em Manaus. Chamado: 283651               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³02/12/13³Nao permitir inclusao de OP fora do mes poste ³±±
±±³				  ³		   ³rior em Manaus. Chamado: 283653               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes ³05/05/14³Ajuste horario de mnaus em relacao a Cabreuva ³±±
±±³				  ³		   ³Chamado: 291514 e 297125                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³07/01/15³ Projeto A001/15 - Chamado: 312366 			  ³±±
±±³               ³        ³ Tratamento para turnos 1, 2 e 3 com horarios ³±±
±±³               ³        ³ distintos em cada filial					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³05/05/14³Chamado 316489. Validacao se o produto controla±±
±±³				  ³		   ³endereco.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³23/04/15³Chamado 319648. Mensagem de alerta das etiq.  ³±±
±±³				  ³		   ³nao endereçadas a mais de "X" horas           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³26/05/15³Chamado 322925. Mostrar msg somente para prod.³±±
±±³				  ³		   ³acabado, e também tratamento para etiquetas   ³±±
±±³				  ³		   ³emitidas entre 23:00 ate 00:59                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³24/06/15³Chamado 322925. Mostrar msg somente para prod.³±±
±±³Alex Borges    ³06/07/15³Chamado 322925. Controle dos horários p mostrar±±
±±³               ³        ³mensagem ao usuario.                           ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³23/07/15³Chamado 327068. Problema no posicionamento da ³±±
±±³               ³        ³tabela SB1.                                    ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³01/10/15³Chamado 327606. Mostrar ao usuário se o produto±±
±±³               ³        ³a ser produzido possui saldo no fracionados.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³20/10/15³Chamado 333593. Problema na mudança de turno  ³±±
±±³               ³        ³durante o horário de verão.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³30/12/15³Chamado 335471. Valida se a ultima etiqueta   ³±±
±±³               ³        ³gerada pela op tem mais de 2 dias, caso sim   ³±±
±±³               ³        ³bloqueia o apontamento da OP.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³11/03/16³Chamado 343208. Atualiza variaveis depois do  ³±±
±±³               ³        ³apontamento da OP.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³28/03/16³Chamado 344142. Atualiza variaveis somente    ³±±
±±³               ³        ³para modo manual.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³17/05/17³Chamado 358331. Retira o Botao Finaliza OP    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³20/12/17³CHAMADO: 371895 - Projeto Producao Data       ³±±
±±³               ³		   ³Informada.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³04/11/18³CHAMADO: 373212 - Ajuste impresao retrabalho  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CRC070()

Local oOP
Local oProduto
Local oDescricao
Local oMeter
Local oQTD
Local oQTDSPROD
Local oQTDSPALLET
Local oQTDISPALLET
Local oLocalImp
Local oModoApont
Local oLinha
Local aModoApont :={"Manual","Automatico"}
Local oTimer
Local aTamanho := {space(6),space(11),space(15),space(10),space(10),space(25),space(10)}
Local aArea2 := {}
Local cturno := ' '

Private cCRWDirPlc := GetMv("MV_CRWDPLC")
Private oDlg
Private cOP            :=space(11)
Private cTM 		     :=space(3)
Private nQtdProducao   := 0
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
Private bRefresh    := {||oProduto:Refresh(),oDescricao:Refresh(),oQTDSPROD:Refresh(),oQTD:Refresh(),oOP:Refresh(),oLocalImp:Refresh(),oModoApont:Refresh(),oLinha:Refresh(),oQTDSPALLET:Refresh(),oQTDISPALLET:Refresh(),oMeter:Refresh()}
Private bMeter      := {|x|oMeter:Set(x)}
Private bOP         := {||oOP:SetFocus()}
Private oList
Private oBotaoPar
Private oBotaoExclui
Private oBotao
Private oBotao2
Private XX_PAR02	// Variavel para controle de troca de turno
Private aDir21 := ''
Private aDir22 := ''
//J.Francisco   17/01/11 |Tratamento com novo arquivo de final de linha
Private _aDirVar := ''
Private _cExtVar := ''

Private _lcontinua := .t.
Private _cProdApont := ''
Private _dNascOP := CTOD("//") //Fernando Avelar - 20/06/13 - Ch: 268957

If !U_DDPA0()
	Aviso("Tabela de Log","Tabela de Log (PA0) não está disponível!",{"OK"})
EndIf


// Alterado por Cristiane  - 21/08/12
If SM0->M0_CODIGO+SM0->M0_CODFIL     = '0101'
	_cPerg :="ETICF1    "
ElseIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0102'
	_cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0104'
	_cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0301' .or. SM0->M0_CODIGO+SM0->M0_CODFIL = '0105'  // Ricardo Lima - 30/09/16
	_cPerg :="ETICF5    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0302'
	_cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0303' .or. SM0->M0_CODIGO+SM0->M0_CODFIL = '0106' // Ricardo Lima - 30/09/16 //Felipe - 09/10/13 - Inclusao de grupo de perguntas para Teresina
	_cPerg :="ETICF6    "
EndIf

// Alterado por Cristiane  - 09/08/12
Pergunte(_cPerg,.F.)

dbselectarea("SX1")
dbsetorder(1)
dbseek(_cPerg+"02")
cTurno  := alltrim(X1_CNT01)
MV_PAR02:= alltrim(X1_CNT01)
XX_PAR02 := Upper(MV_PAR02)

If MudaTurno()
	Aviso("Turno","Favor mudar o turno",{"OK"})
	Pergunte(_cPerg,.t.)
EndIf

MV_PAR02 := Upper(MV_PAR02)

// Registra "Troca de Turno" realizada pelo operador
If XX_PAR02 != Upper(MV_PAR02)
	LocLog("O operador trocou o Turno de "+XX_PAR02+" para "+MV_PAR02)
EndIf

// Atualiza o SX1 para na impressao da sucata ter o mesmo turno
aArea2  := GetArea()
dbselectarea("SX1")
dbsetorder(1)
dbseek(_cPerg+"02")

RECLOCK("SX1",.F.)
X1_CNT01 := Upper(MV_PAR02)
MSUNLOCK()

RestArea(aArea2)

__cInternet := NIL

NewVar()
DEFINE MSDIALOG oDlg FROM 5, 5 TO 25, 80 TITLE OemToAnsi("Apontamento automatico da producao Turno ("+MV_PAR02+")" )
oDlg:lEscClose := .F.

@ 002 ,003 To 060, 295 PIXEL
@ 002 ,133 To 060, 134 PIXEL
@ 008 ,007 SAY 'Tipo de Movimento' OF oDlg PIXEL SIZE 45 ,9
@ 007 ,052 MSGET cTM OF oDlg PIXEL SIZE 24 ,9 VALID ExistCpo("SF5")  F3 "SF5" When Empty(cTM)
@ 021 ,007 SAY 'OP' OF oDlg PIXEL SIZE 45 ,9
@ 020 ,052 MSGET oOP VAR cOP OF oDlg PIXEL SIZE 54 ,9 Valid VldOP() F3 "SC2"
@ 034 ,007 SAY 'Qtd por Pallet' OF oDlg PIXEL SIZE 45 ,9
@ 033 ,052 MSGET oQTD VAR nQtdProducao OF oDlg PIXEL SIZE 64 ,9 When If(lManual,.T.,(nQtdProducao:=SB5->B5_QPA,.F.))
@ 047 ,007 SAY 'Produto' OF oDlg PIXEL SIZE 45 ,9
@ 046 ,052 MSGET oProduto VAR cProdProducao OF oDlg PIXEL SIZE 64 ,9 When .F.
@ 008 ,137 SAY 'Descricao' OF oDlg PIXEL SIZE 45 ,9
@ 007 ,187 MSGET oDescricao VAR cDescricao OF oDlg PIXEL SIZE 94 ,9 When .F.
@ 021 ,137 SAY 'Falta produzir MI' OF oDlg PIXEL SIZE 45 ,9
@ 020 ,187 MSGET oQTDSPROD VAR nSaldoProducao OF oDlg PIXEL SIZE 44 ,9 When .F.
@ 021 ,234 SAY 'Pal' OF oDlg PIXEL SIZE 40 ,9
@ 020 ,245 MSGET oQTDSPallet VAR nSaldoPallet Picture "@E 999999.999" OF oDlg PIXEL SIZE 25 ,9 When .F.
@ 034 ,234 SAY 'Impr' OF oDlg PIXEL SIZE 40 ,9
@ 033 ,245 MSGET oQTDISPallet VAR nSaldoIPallet Picture "@E 999999.999" OF oDlg PIXEL SIZE 25 ,9 When .F.
@ 034 ,137 SAY 'Local Imp' OF oDlg PIXEL SIZE 45 ,9
@ 033 ,187 MSGET oLocalImp VAR cLocalImp OF oDlg PIXEL SIZE 34 ,9 F3 'CB5' VALID VldLocal()
@ 047 ,234 SAY 'Linha' OF oDlg PIXEL SIZE 14 ,9
@ 046 ,267 MSGET oLinha VAR cLinhaProd OF oDlg PIXEL SIZE 14 ,9  When .f.
@ 047 ,137 SAY 'Modo Apontamento' OF oDlg PIXEL SIZE 45 ,9
@ 046, 187 MSCOMBOBOX oModoApont  VAR cModoApont    ITEMS aModoApont    SIZE 40,09 PIXEL OF oDlg VALID  (Var2ListBox(oList:nAT),.t.)
@ 065 ,003 LISTBOX oList ITEMS aTamanho FIELDS HEADER "Linha","OP", "Produto","Qtd por Pallet","Falta produzir","Falta Imprimir","Modo" ,"Local Imp" SIZE 290, 55 ON CHANGE ListBox2Var(oList:nAT) OF oDlg PIXEL
@ 125 ,003 METER oMeter VAR nProd TOTAL 100 SIZE 290, 10 OF oDlg BARCOLOR GetSysColor(13),GetSysColor() PIXEL
@ 137 ,108 BUTTON oBotaoPar PROMPT "Parametros" SIZE 40 ,11  FONT oDlg:oFont ACTION  VldPerg() OF oDlg PIXEL
@ 137 ,158 BUTTON oBotao PROMPT "Apontar" SIZE 40 ,11  FONT oDlg:oFont ACTION  Aponta(oList:nAT,.t.) OF oDlg PIXEL

// Ricardo Lima - 17/05/17
// Cristiane 10/08/11
if __cuserid $ GetMv("CE_CRC070")
  @ 137 ,208 BUTTON oBotao2 PROMPT "Finaliza OP" SIZE 40 ,11  FONT oDlg:oFont ACTION FinalizaOP() OF oDlg PIXEL
endif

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

// Cristiane 23/05/11
Local cPerg  := IF(SM0->M0_CODIGO+SM0->M0_CODFIL == '0101',"ETICF1","ETICF2")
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
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0301' .or. SM0->M0_CODIGO+SM0->M0_CODFIL = '0105' // Ricardo Lima - 30/09/16
	cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0302'
	cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0303' .or. SM0->M0_CODIGO+SM0->M0_CODFIL = '0106' // Ricardo Lima - 30/09/16 //Felipe - 09/10/13 - Inclusao de grupo de perguntas para Teresina
	cPerg :="ETICF4    "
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
	
	// Registra "Troca de Turno" realizada pelo operador
	If XX_PAR02 != Upper(MV_PAR02)
		LocLog("O operador trocou o Turno de "+XX_PAR02+" para "+MV_PAR02)
	EndIf
	
	// Atualiza o SX1 para na impressao da sucata ter o mesmo turno
	aArea1  := GetArea()
	dbselectarea("SX1")
	dbsetorder(1)
	dbseek(_cPerg+"02")
	
	RECLOCK("SX1",.F.)
	X1_CNT01 := Upper(MV_PAR02)
	MSUNLOCK()
	
	RestArea(aArea1)
	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³GeraSD3   ³AUTOR: ³                       ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Gera Movimentacoes Internas necessarias                    ³±±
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ FinalizaOP³AUTOR: ³                       ³DATA: ³         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Finalizacao de Ordens de Producao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
CB0->(DBSeek(xFilial("CB0")+aListBox[oList:nAT,OP]+Space(6)))
While CB0->(! Eof() .and. CB0_FILIAL+CB0_OP+CB0_NUMSEQ == xFilial("CB0")+aListBox[oList:nAT,OP]+Space(6))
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
		SC2->C2_CRWFINA := SubStr(cusuario,7,15)
		SC2->C2_CRWQFIN := SC2->C2_CRWQIMP
		SC2->C2_CRWQIMP := SC2->C2_QUANT
		MsUnlock()
	Endif
EndIf

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ AnalisaSinal  ³AUTOR: ³                  ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³                                                            ³±±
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
Static Function AnalisaSinal()

Local nX:= 0
Local cFile:=''

If MudaTurno()
	Final("Atencao","Troca de turno")
EndIf

oDlg:cCaption := "Apontamento automatico da producao Turno ("+MV_PAR02+")"

dbSelectArea("SC2")
dbSetOrder(1)
For nX:= 1 to Len(aListBox)
	cFile:=''
	SC2->(dbSeek(xFilial("SC2")+aListBox[nx,OP]))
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
	
	//J.Francisco   17/01/11 |Tratamento com novo arquivo de final de linha
	dbSelectArea("PBT")
	dbSetOrder(1)
	PBT->(dbSeek(xFilial("PBT")+aListBox[nX,LINHA]))
	Do While !Eof() .And. PBT->PBT_A_COD == aListBox[nX,LINHA]
		_aDirVar := Directory(Alltrim(cCRWDirPlc)+"\*."+PBT->PBT_A_EXT)
		_cExtVar := PBT->PBT_A_EXT
		IF Len(_aDirVar) > 0
			DbSelectArea("SC2")
			Exit
		Endif
		DbSkip()
	Enddo
	if Len(_aDirVar) <= 0
		Loop
	Endif
	If Aponta(nX,.F.)
		cFile := _aDirVar[1,1]
		__CopyFile(Alltrim(cCRWDirPlc)+"\"+cFile,Alltrim(cCRWDirPlc)+'\lidos\'+cFile)
		FErase(Alltrim(cCRWDirPlc)+"\"+cFile)
	EndIf
	DbSelectArea("SC2")
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ Aponta        ³AUTOR: ³                  ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Finaliza OP                                                ³±±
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
Static Function Aponta(nX,lPergunta)

Local lEtiqPrd  := ExistBlock("EtiqPrdc")
Local lOk := .t.
Local nH

//Alberto-01/12/10- Projeto Ponta Grossa
//Parametro para individualizar filiais que produzem latas
Local _cFilLata := GetMv("CE_FILLATA")  //Alberto-01/12/10- Projeto Ponta Grossa

//Felipe - 03/01/2012 - Retirar ate 29/02/2012
//Apagar as variaveis abaixo
Local _cPath   := "\SYSTEM\"
Local _cArqTxt := ""
Local _cCpo	   := ""
Local _cBuffer := ""
Local _cEOL    := CHR(13) + CHR(10)
Local _nHdl    := 0
Local cHora1 := Stuff(Left(time(),5),3,1,"") 	// Fernando Avelar - 20/06/13 - Ch: 268957
Local aArea4 := {} 								// Fernando Avelar - 20/06/13 - Ch: 268957

//Adriano Guedes  chamado 291514
Local _nFusoM := GetMv("MV_CRWHORA")   // Fuso horario Manaus
Local cHoraM := Stuff(Left(time(),5),3,1,"") // variavel para calcular Hora de Manaus

//Fernando Avelar - 20/06/13 - Ch: 268957
aArea4  := GetArea()

dbSelectArea("CB0")
CB0->(dbSetOrder(7))
If CB0->(dbSeek(xFilial("CB0")+cOP+'01001')) //SE A OP FOR ENCONTRADA NA TABELA DE ETIQUETAS
	_dNacOP1 := CB0->CB0_DTNASC
EndIf

If CNUMEMP == '0101' //SE A EMPRESA FOR MANAUS  

  // Adriano Guedes chamado 291514  tratanmento Horario de Manaus                             
  cHoraM := Alltrim(StrZERO(Val(Substr(choraM,1,2))+_nfusoM,2)+Substr(cHoraM,3,2))
 
	If SUBSTR(DToC(SC2->C2_EMISSAO),4,2) < SUBSTR(DToC(Date()),4,2) //SE O MES DE EMISSAO DA OP E MENOR DO QUE O MES ATUAL
		If SC2->C2_APNA > 0 //SE OP JA TEVE ETIQUETA EMITIDA
			If SUBSTR(DToc(_dNacOP1),4,2) < SUBSTR(DToC(Date()),4,2) //SE A DATA DA ETIQUETA E MENOR DO QUE O MES ATUAL
			  	If !(SUBSTR(DToC(Date()),1,2) == '01' .AND. cHoraM < '0600')//SE O DIA FOR 01 E FOR DEPOIS DAS 6 HORAS DA MANHA
					Aviso("OP fora da data","Essa OP so poderia ser apontada ate as 06:00 da manha do dia 1. Saia da rotina, entre novamente e troque de OP",{"Ok"})
					Return .f.
				EndIF
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea4)

If lPergunta#NIL
	
	If aListBox[nX,QTDSIMP] < aListBox[nX,3] .OR. aListBox[nX,QTDSIMP] <= 0 //Felipe - 06/10 - Op permitia gerar etiqueta com saldo maior q o disponivel na OP
		MsgStop('Op Finalizada ou com saldo insuficiente!'  + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
		return .f.
	EndIf
	
	If aListBox[nX,QTDSPROD] < aListBox[nX,3] .OR. aListBox[nX,QTDSPROD] <= 0//Felipe -06/10 - Op permitia gerar etiqueta com saldo maior q o disponivel na OP
		MsgStop('Op Finalizada ou com saldo insuficiente!' + '                O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
		return .f.
	EndIf
	
	//Alex Borges - 23/04/15 - 319648 
	//Mostra ao usuário etiquetas nao distribuidas
	EtiNDist()
	
	If lPergunta
		
		If cModoApont#'Manual'
			MsgStop('Em modo automatico','AVISO')
			Return .f.
		EndIf
		
		If	Aviso("Confirmacao","Confirma o Apontamento?",{"Sim","Nao"}) == 2
			Return .f.
		EndIf
	Else
		DbSelectArea("PBT")
		DbSetOrder(1)
		If PBT->(dbSeek(xFilial("PBT")+aListBox[nX,LINHA]+_cExtVar))
			If PBT->PBT_A_QTDE <> aListBox[nX,QTD]
				_cMsg := "Palete de " + Transf(PBT->PBT_A_CAMD,"@E 999") + " camadas com OP com quantidade diferente " + Transf(aListBox[nX,QTD],"@E 999,999,999.999") + " . Deseja eliminar o sinal gerado?"
				If MsgYesNo(_cMsg ,"AVISO")
					FErase(Alltrim(cCRWDirPlc)+"\"+_aDirVar[1,1])
				Endif
				Return .f.
			Endif
		EndIf
	Endif
Endif

If aListBox[nX,QTDSIMP] <= 0
	return .f.
EndIf
If aListBox[nX,QTDSPROD] <= 0
	return .f.
EndIf

dbSelectArea("SC2")
SC2->(DbSetOrder(1))
SC2->(DbSeek(xFilial("SC2")+aListBox[nX,OP]))
RecLock("SC2",.F.)
SC2->C2_APNA := SC2->C2_APNA + aListBox[nX,QTD]
SC2->C2_CRWQIMP +=  aListBox[nX,QTD]
MsUnLock()

If VerficaSeAponta()
	lOk := .t.
EndIf
  
// Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017

_cEtqAtiv  := alltrim(GETMV("CE_ETQATIV"))
_cImpRetr  := alltrim(GETMV("CE_IMPRETR"))
_cTm1Vld    := alltrim(GETMV("CE_ETQSERV"))
_aRetrab   := {}

IF SC2->C2_CRWTM $ _cTM1Vld .AND. _cEtqAtiv="S"               
   _aRetrab := TelaRetrab()
      
Endif

// Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017

If lEtiqPrd .and. lOK
	If SM0->M0_CODIGO+SM0->M0_CODFIL == "0101"
		U_CEAEST09(aListBox[nX,QTD])
		// Marion 27/10/08 - Projeto Aruma
		// Alberto 01/12/10 - Projeto Ponta Grossa,criado parametro para individualizar filiais que produzem latas
	ElseIf SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata
		//Felipe - 03/01/2012 - Retirar ate 29/02/2012
		//Deixar apenas U_EtiqPrdc(aListBox[nX,QTD]) para TODAS as empresas
		If SM0->M0_CODIGO + SM0->M0_CODFIL == "0301" .or. SM0->M0_CODIGO + SM0->M0_CODFIL == "0105"
			_cCpo := Alltrim(cUserName) + " - " + DtoC(Date()) + " - " + Time()
			_cArqTxt := _cPath + "LOGET_L" + Alltrim(SC2->C2_CLINHA)  + ".LOG"
			_nHdl := fOpen(_cArqTxt,68)
			_cBuffer := _cCpo + _cEol
			fSeek(_nHdl, 0, 2)
			fWrite(_nHdl,_cBuffer,Len(_cBuffer))
            // Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
            IF SC2->C2_CRWTM $ _cTM1Vld 

			   _cCpo := U_EtiqPrdc(aListBox[nX,QTD],_aRetrab[1,1],_aRetrab[1,2],_cImpRetr)
            else

			   _cCpo := U_EtiqPrdc(aListBox[nX,QTD])
   			   
		    EndIf
			_cBuffer := _cCpo + " - " + Time() + _cEol
			fWrite(_nHdl,_cBuffer,Len(_cBuffer))
			fClose(_nHdl)
		Else      

           // Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
           IF SC2->C2_CRWTM $ _cTM1Vld                 

			   U_EtiqPrdc(aListBox[nX,QTD],_aRetrab[1,1],_aRetrab[1,2],_cImpRetr)
           else

			   U_EtiqPrdc(aListBox[nX,QTD])
   			   
		   EndIf
		endif   
		
	Endif
EndIf

oList:Refresh()
// Ricardo Lima - 11/03/16
If cModoApont == 'Manual' // Ricardo Lima - 28/03/16
  AnalisaSinal()
endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ VerficaSeAponta  ³AUTOR: ³               ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Verifica se Pode Finalizar OP                              ³±±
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ VldOP            ³AUTOR: ³               ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Valida OP informada                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR   ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Fernando Avelar³20/06/13³ Nao permitir incl. de OP fora do mes p/ MNS ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldOP()

Local nX
Local aArea3 := {} //Fernando Avelar - 20/06/13 - Ch: 268957

dbSelectArea("SC2")
dbSetOrder(1)

// Fernando Avelar - 20/06/13 - Ch: 268957
aArea3  := GetArea()

dbSelectArea("CB0")
CB0->(dbSetOrder(7))
If CB0->(dbSeek(xFilial("CB0")+cOP+'01001')) //SE A OP FOR ENCONTRADA NA TABELA DE ETIQUETAS
	_dNascOP := CB0->CB0_DTNASC
EndIf

_dDataAtual := U_RetData()

If CNUMEMP == '0101' //SE A EMPRESA FOR MANAUS
	If SC2->(dbSeek(xFilial("SC2")+cOP)) //SE A OP FOR ENCONTRADA
		If SC2->C2_APNA > 0 .AND. SUBSTR(DToc(_dNascOP),4,2) < SUBSTR(DToC(_dDataAtual),4,2) //SE JA TEM ETIQUETA E FOI IMPRESSA NO MES ATUAL
			If SUBSTR(DToC(SC2->C2_EMISSAO),4,2) < SUBSTR(DToC(_dDataAtual),4,2) //SE O MES DE EMISSAO DA OP E MENOR DO QUE O MES ATUAL
				Aviso("OP Invalida","OP fora de validade. Utilize uma OP cadastrada para o mes corrente",{"Ok"})
				Return .f.
			ElseIf SUBSTR(DToC(SC2->C2_EMISSAO),4,2) > SUBSTR(DToC(_dDataAtual),4,2)	 // Cristiane 08/11/13 - 02/12/13 Mes posterior o mes atual
 	            Aviso("OP Invalida","OP fora de validade. Utilize uma OP cadastrada para o mes corrente",{"Ok"})
		        Return .f.	
			EndIf
		ElseIf SUBSTR(DToC(SC2->C2_EMISSAO),4,2) > SUBSTR(DToC(_dDataAtual),4,2)	 // Cristiane 08/11/13 Mes posterior o mes atual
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
If ! SC2->(dbSeek(xFilial("SC2")+cOP))
	Aviso("Erro","Op nao cadastrada",{"Ok"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf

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

//Alex Borges - 01/10/15 - Chamado 327606
//Identifica se o produto a ser produzido possui saldo no fracionados.
//Verifica se o produto possui saldo em estoque
cAlmoxFRA    := GetNewPar("CE_ALMOFRA","80")
Dbselectarea("SB2")
Dbsetorder(1)
If Dbseek(xfilial("SB2")+SC2->C2_PRODUTO+cAlmoxFRA) 
	If SB2-> B2_QATU > 0
		MsgInfo("Apenas para informar, este produto "+Alltrim(SC2->C2_PRODUTO)+" possui saldo no almoxarifado de fracionados!!!")
	EndIf
EndIf

If Ascan(aListBox,{|x|x[1] == cOP}) > 0
	Aviso("Erro","OP ja inserida",{"OK"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf

//Alex Borges - 05/05/14 - Chamado 316489
//Valida o produto da OP se controla localização
_aArea := GetArea()
cContrLoc := POSICIONE("SB1",1,xFilial("SB1")+SC2->C2_PRODUTO,"B1_LOCALIZ")
// Verifica se o produto controla Localizacao
If cContrLoc = "N"
	Aviso("Erro","O produto "+Alltrim(SC2->C2_PRODUTO)+" esta cadastrado com o campo 'Contr. Locali'(B1_LOCALIZ) como 'Nao'. Favor verificar com a Logistica.",{"OK"}) 
	Return .F.
EndIf

// RICARDO LIMA - 30/12/15

IF !VLDOPDT(cOP)
  Aviso("Erro"," A Ordem de Produção: " + cOP + " Não Pode ser Apontada, Pois a ultima etiqueta tem mais de 2 dias, Verifique com a Logística.",{"Ok"})
  Return .F.
ENDIF
//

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ CarregaSC2  ³AUTOR: ³                    ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	J.Francisco   ³17/01/11|Retirado a critica de Produtos Autorizado e   ³±±
±±³               ³        ³Deixando apenas critica do B1_TIPO = 'PA'     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CarregaSC2(lPrimeiraVez)

_cProdApont := GETMV("CE_PRODOK")
lPrimeiraVez := If(lPrimeiraVez==NIL,.f.,lPrimeiraVez)
cProdProducao := SC2->C2_PRODUTO
nSaldoProducao := Round(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA,3)
nSaldoImp      := Round(SC2->C2_QUANT - SC2->C2_CRWQIMP - SC2->C2_PERDA,3)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cProdProducao)
cDescricao := SB1->B1_DESC

dbSelectArea("SB5")
dbSetOrder(1)
dbSeek(xFilial("SB5")+cProdProducao)
nQtdProducao := SB5->B5_QPA
cLinhaProd := SC2->C2_CLINHA

//J.Francisco   17/01/11  |  Elimina critica do paramentro _cProdApont
_lContinua  :=  Iif(SB1->B1_TIPO = "PA",.T.,.F.)

If lPrimeiraVez
	cModoApont   := 'Manual'
EndIf

nSaldoPallet   := Round(nSaldoProducao/nQtdProducao,3)
nSaldoIPallet   := Round(nSaldoImp/nQtdProducao,3)
nProd := ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ NewListBox  ³AUTOR: ³                    ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao para ListBox da Interface                           ³±±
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
aListBox[nLinha,LOCALIMP ]:= 	""
aListBox[nLinha,MODOAPONT]:= 	""
aListBox[nLinha,LINHA]    := 	" "
nProd := 0
eval(bMeter,nProd)
oList:nAT:=Len(aListBox)
oList:SetArray(aListBox)
oList:bLine := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD], aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,LOCALIMP]} }
oList:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ IncListBox  ³AUTOR: ³                    ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao para ListBox da Interface                           ³±±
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
aListBox[nLinha,LOCALIMP ]:= 	cLocalImp
aListBox[nLinha,MODOAPONT]:= 	cModoApont
aListBox[nLinha,LINHA]    := 	cLinhaProd
oList:nAT:=Len(aListBox)
oList:SetArray(aListBox)
oList:bLine := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD], aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,LOCALIMP]} }
oList:Refresh()
lManual := 	(cModoApont=='Manual')

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Var2ListBox ³ Autor ³                     ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza informacoes no array que mostrado na tela         ³±±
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
Static Function Var2ListBox(nLinha)

lManual := 	(cModoApont=='Manual')

IF !lManual
	nQtdProducao := SB5->B5_QPA
ENDIF

aListBox[nLinha,OP]       := 	cOP
aListBox[nLinha,PRODUTO]  := 	cProdProducao
aListBox[nLinha,QTD]      := 	nQtdProducao
aListBox[nLinha,QTDSPROD] := 	nSaldoProducao
aListBox[nLinha,QTDSIMP]  := 	nSaldoImp
aListBox[nLinha,TM]       :=  cTM
aListBox[nLinha,DESCRICAO]:=  cDescricao
aListBox[nLinha,LOCALIMP ]:= 	cLocalImp
aListBox[nLinha,MODOAPONT]:= 	cModoApont
aListBox[nLinha,LINHA]    := 	cLinhaProd
oList:SetArray(aListBox)
oList:bLine := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD], aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,LOCALIMP]} }
oList:Refresh()
eval(bMeter,nProd)
lManual := 	(cModoApont=='Manual')

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³  NewVar   ³ Autor ³                      ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpa Variaveis                                            ³±±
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

cOP		  	  := space(11)
cTM           := space(3)
nQtdProducao  := 0
nSaldoProducao:= 0
nSaldoImp     := 0
nSaldoPallet  := 0
nSaldoIPallet := 0
cProdProducao := space(15)
cDescricao    := space(30)
cLocalImp     := MV_PAR01
cModoApont    := "Manual"
cLinhaProd 	  := ' '

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ListBox2Var ³ Autor ³                     ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para uso da ListBox                                 ³±±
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
Static Function ListBox2Var(nLinha)

If Empty(aListBox[nLinha,OP])
	Return
EndIf

cOP 				:= aListBox[nLinha,OP]
cProdProducao 	:= aListBox[nLinha,PRODUTO]
nQtdProducao 	:=	aListBox[nLinha,QTD]
nSaldoProducao := aListBox[nLinha,QTDSPROD]
nSaldoImp      := aListBox[nLinha,QTDSIMP]
nSaldoPallet   := Round(nSaldoProducao/nQtdProducao,3)
nSaldoIPallet   := Round(nSaldoImp/nQtdProducao,3)
cTM				:= aListBox[nLinha,TM]
cDescricao 		:= aListBox[nLinha,DESCRICAO]
cLocalImp		:= aListBox[nLinha,LOCALIMP ]
cModoApont		:= aListBox[nLinha,MODOAPONT]
cLinhaProd		:= aListBox[nLinha,LINHA]
lManual := 	(cModoApont=='Manual')
SC2->(DbSeek(xFilial("SC2")+cOP))
nProd := ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)
eval(bMeter,nProd)
eval(bRefresh)
SysRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ExcluiOp   ³ Autor ³                     ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para Exclusao de OP                                 ³±±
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldLocal   ³ Autor ³                     ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao Validar Localizacao                                 ³±±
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

Var2ListBox(oList:nAT)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ MudaTurno  ³ Autor ³                     ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para mudanca de turno                               ³±±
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
Static Function MudaTurno()

Local cHora := Stuff(Left(time(),5),3,1,"")
Local cTurno:=''
Local cTpTurno := GetMv("MV_TURNOTP")
Local _nFusoH := GetMv("MV_CRWHORA")

//Felipe - 07/01/15 - Hora de cada turno fica em parametros
Local cHrTur1 := GetNewPar("CE_HRTURN1","0600")
Local cHrTur2 := GetNewPar("CE_HRTURN2","1400")
Local cHrTur3 := GetNewPar("CE_HRTURN3","2200")

If CNUMEMP == '0101' .AND. Substr(Alltrim(cHora),1,2) == "00"  //Alex Borges - 20/10/15 - Chamado 333593
	cHora := "24" + Substr(Alltrim(cHora),3,2)
EndIf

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

		// Registra Alerta do Sistema
		LocLog("Aviso para a troca de Turno! Turno atual = "+MV_PAR02)
		Return .t.

	EndIf
Else
	If cHora >= '0600' .and. cHora < "1800"
		cTurno:='AC'
	Else
		cTurno:='BD'
	EndIf
	If (MV_PAR02 $ "AC" .and. cTurno == "BD") .or. (MV_PAR02 $ "BD" .and. cTurno == "AC")
		
		// Registra Alerta do Sistema
		LocLog("Aviso para a troca de Turno! Turno atual = "+MV_PAR02)
		Return .t.
	EndIf
Endif

Return .f.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ LocLog     ³ Autor ³                     ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza LOG                                               ³±±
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
Static Function LocLog(cMensagem)

Local aArea   := SX2->(GetArea())  // Salva Area

RecLock("PA0",.T.)
PA0->PA0_FILIAL	:= xFilial("PA0")					// Filial
PA0->PA0_DATA	:= Date()							// Data do Servidor
PA0->PA0_HORA	:= Left(Time(),5)					// Hora do Servidor
PA0->PA0_USUOPE	:= SubStr(cUsuario,7,15)			// Usuario
PA0->PA0_CODIGO	:= GetSX8Num("PA0","PA0_CODIGO")	// Sequencia
PA0->PA0_CODORI	:= GetClientIp()					// IP do Cliente
PA0->PA0_MSG 	:= cMensagem						// Mesnsagem
ConfirmSx8()
MsUnLock()

RestArea(aArea)						// Retorna Area

Return Nil



Static Function EtiNDist()


cEtiq := ""
nQtdHchk := GETMV("CE_QTHRND") // Parametro que armazena a quantidade de horas para apresentar a mensagem

_cQuery  := "SELECT CB0_CODETI, CB0_CODPRO,CB0_DTNASC,CB0_CRWHOR 
_cQuery  += "  FROM "+ RetSqlName("CB0")+" CB0, "+ RetSqlName("SB1")+" SB1 " 
_cQuery  += " WHERE CB0_CODPRO = B1_COD "
_cQuery  += " AND B1_FILIAL = '"+xFilial("SB1")+"' "
_cQuery  += " AND CB0_FILIAL = '"+xFilial("CB0")+"' "
cHora := Stuff(Left(time(),5),3,1,"")
If Substr(cHora,1,2) = "00"
	_cQuery  += " AND ( (	CB0_DTNASC = '"+DtoS(Date()-1)+"' AND  CB0_CRWHOR BETWEEN '01:00' AND '23:"+Substr(cHora,3,2)+"') ) "
Else
	If Substr(cHora,1,2) < "06"
		cDia := DtoS(Date()-1)
	Else
		cDia := DtoS(Date())
	EndIf
	cHoraCalc := PADL((val(Substr(cHora,1,2))- nQtdHchk),2,"0") // Desconta 1 hora 
	cHoraVld  := cHoraCalc+":"+Substr(Stuff(Left(time(),5),3,1,""),3,2)
	cHoraAtu  := Left(time(),5)
	_cQuery  += " AND ( 
	If Substr(cHora,1,2) >= "06"  
		_cQuery  += " CB0_DTNASC = '"+DtoS(Date()-1)+"'	OR
	EndIf
	_cQuery  += "  CB0_DTNASC = '"+cDia+"' and CB0_CRWHOR <= '"+cHoraVld+"' OR CB0_DTNASC = '"+cDia+"' AND CB0_CRWHOR > '"+cHoraAtu+"')
EndIf
_cQuery  += "   AND CB0_LOCALI = ' ' "                                   
_cQuery  += "   AND CB0_OP <> ' '  "
_cQuery  += "   AND SB1.B1_TIPO = 'PA' "                           
_cQuery  += "   AND SB1.D_E_L_E_T_ <> '*' "
_cQuery  += "   AND CB0.D_E_L_E_T_ <> '*' "

memowrite("CRC070ETIQ.SQL",_cQuery)

_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBCB0", .F., .F. )

DbSelectArea("TRBCB0")
Do While !Eof()
	cEtiq += TRBCB0->CB0_CODETI+"; " //Cria a lista das etiquetas
	TRBCB0->(DbSkip())	
Enddo
TRBCB0->(DbCloseArea())

// Apresenta ao usuário a lista das etiquetas não distribuidas a mais de "x" horas.
If !Empty(cEtiq)
	MsgInfo("As seguintes etiquetas estão mais de "+ALLTRIM(Str(nQtdHchk))+" hora(s) sem endereçar. "+Chr(13)+cEtiq)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VLDOPDT    ³ Autor ³ Ricardo Lima        ³ Data ³ 30/12/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se a op pode ser apontada, so permite se a ultima   ³±±
±±³          ³ etiqueta tem menos de 2 dias.            		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION VLDOPDT(cNumOP)

Local lRet := .T.
Local dDtNas := stod("")

Local _cTMVLD := GETMV("CE_TMVLD") // Chamado Producao data informada - Luiz Cesar - 20/12/2018                                  

if SC2->C2_CRWTM $ _cTMVLD

   _cQuery  := " SELECT MAX(CB0_DTNASC) CB0_DTNASC "
   _cQuery  += " FROM " + RetSqlName("CB0") + " "
   _cQuery  += " WHERE CB0_OP = '" + cNumOP + "' " 
   _cQuery  += " AND CB0_FILIAL = '" + xFilial("CB0") + "' AND D_E_L_E_T_ = ' ' "
   _cQuery  += " ORDER BY R_E_C_N_O_ DESC "

   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TMPCB0", .F., .F. )

   DbSelectArea("TMPCB0")
   While !Eof()
	
	    dDtNas := IIF(!EMPTY(TMPCB0->CB0_DTNASC),STOD(TMPCB0->CB0_DTNASC),DATE()) + 2
	    if Date() > dDtNas
	       lRet := .F.
	    endif 
	
    	TMPCB0->(DbSkip())
		
   Enddo
   DbSelectArea("TMPCB0")
   TMPCB0->(DbCloseArea())   

endif

RETURN(lRet)

Static Function TelaRetrab() 
                                                                            
Local _oDLGEtq
Local _oBotaoOK
Local _oBotaoSair
Local _lok1 := .f.
Local _bOK := {|| _lok:= .t. , Close(_oDLGEtq) ,.t.}
Local _bNOK := {|| _lok:= .f.,Alert("Preencher Dados") , .f.}
Local _aEtRetr := {}

Local _bValid := {|| if (VldRetrab(_cEtiqueta) ,Eval(_bOk),Eval(_bNOk)) }

_cEtiqueta := space(6)
_cData := ctod("")
_cHora := ""

DEFINE MSDIALOG _oDLGEtq FROM 50, 10 TO 63, 57 TITLE OemToAnsi("ETIQUETA ORIGINAL")
@ 012,010 SAY    'ETIQUETA ORIGINAL' OF _oDlgEtq PIXEL SIZE 120 ,9
@ 027,010 SAY    'DATA'       OF _oDlgEtq PIXEL SIZE 120 ,9
@ 042,010 SAY    'HORA'       OF _oDlgEtq PIXEL SIZE 120 ,9

@ 012,130 MSGET _cEtiqueta VALID VldRetrab(_cEtiqueta) Picture "@!" PIXEL SIZE 40,9 OF _oDlgEtq 
@ 027,130 MSGET _cData     When .f.      SIZE 040,09 PIXEL OF _oDlgEtq 
@ 042,130 MSGET _cHora     When .f.      SIZE 040,09 PIXEL OF _oDlgEtq 

@ 077,080 BUTTON _oBotaoOk   prompt "Ok"      size 40,11 font _oDlgEtq:oFont ACTION Eval(_bValid)   of _oDlgEtq PIXEL
@ 077,128 BUTTON _oBotaoSair prompt "Cancela" size 40,11 font _oDlgEtq:oFont ACTION Close(_oDlgEtq) of _oDlgEtq PIXEL

ACTIVATE MSDIALOG _oDLGEtq Centered ON INIT {||_oDLGEtq:End()}  

aadd(_aEtRetr,{_cData,_cHora})

Return(_aEtRetr)


Static Function VldRetrab(_cCodEtiq)
Local _lok2 := .t.

CheckRetrab(_cCodEtiq)

CB0->(dbsetorder(1))
CB0->(dbseek(xFilial("CB0")+_cCodEtiq))
if CB0->(eof())
	Aviso("Erro","Codigo Etiqueta nao cadastrado",{"Ok"})
   _lok2 := .f.                    
elseif CB0->CB0_CODPRO <> SC2->C2_PRODUTO
    Aviso("Erro","Codigo do Produto na etiqueta difere do produto apontado",{"Ok"})
   _lok2 := .f.                    
elseif alltrim(CB0->CB0_NFSAI)="" .AND. AllTrim(CB0->CB0_LOCALI)=""               
    Aviso("Erro","Etiqueta nao distribuida",{"Ok"})
   _lok2 := .f.                 
ELSE
    _cData := CB0->CB0_A_ORIG
    _cHora := CB0->CB0_A_HRO      
endif
                               
Return(_lok2)


Static Function CheckRetrab(_cEtqRetrab)
             
_cRet := _cEtqRetrab

_lVer := .T.
               
While _lVer

     PA1->(DbOrderNickName("PA1CODETI"))
     if PA1->(dbseek(xFilial("PA1")+alltrim(_cEtqRetrab)+ "    S"))
           
        _cxOp := PA1->PA1_OP           
        PA1->(DbOrderNickName("PA1OP"))
        if PA1->(dbseek(xFilial("PA1")+_cxOp)) .and. PA1->PA1_TIPO="E"
           _cEtqRetrab := PA1->PA1_CODETI
           _cRet       := PA1->PA1_CODETI
        else                       
        
           _lVer := .F.
        Endif
     
     else
       _lVer := .F.
     endif
end

_cEtiqueta := _cRet
CB0->(dbsetorder(1))
CB0->(dbseek(xFilial("CB0")+_cEtiqueta))
_cData := CB0->CB0_A_ORIG
_cHora := CB0->CB0_A_HRO      

Return(_cRet)

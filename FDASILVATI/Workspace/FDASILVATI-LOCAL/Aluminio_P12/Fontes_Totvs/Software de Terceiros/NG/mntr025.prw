#INCLUDE "MNTR025.ch"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR025  ³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Custo do Centro de Custo por Empresa/Filial                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Relatorio original MNTR750 (adaptado para multiempresa)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTR025
Local vVETHORAS  := {}
Local WNREL      := "MNTR025"
Local LIMITE     := 132
Local cDESC1     := STR0001 //"Relatorio de Custos do Centro de Custos por Empresa/Filial."
Local cDESC2     := STR0002 //"Este programa seleciona por default OS finalizadas e as"
Local cDESC3     := STR0003 //"em aberto conforme parametro selecionado."
Local cSTRING    := "STJ"

Private nTamPro	  := TamSX3("TL_CODIGO")[1] - 15
Private NOMEPROG := "MNTR025"
Private TAMANHO  := If(nTamPro>0,"G","M")
Private aRETURN  := {STR0004,1,STR0005,1,2,1,"",1} //"Zebrado"###"Administracao"
Private TITULO   := STR0006 //"Relatorio de Custos Por Centro de Custos por Empresa/Filial"
Private nLASTKEY := 0
Private cPERG    := "MNR025"
Private aTIPOREG := {{"E",STR0007},{"F",STR0008},{"P",STR0009}} //"Espe"###"Ferr"###"Prod"
Private CABEC1   := " ",CABEC2 := CABEC1
Private cTIPOREG,cCODPROD,cNOME,nCUSTO,nEXTRA

SETKEY(VK_F9, {|| NGVersao("MNTR025",04)})

cCONDSTL := '(STL->TL_TIPOREG == "P" .And. MV_PAR09 != 2) .Or. '
cCONDSTL += '(STL->TL_TIPOREG == "M" .And. MV_PAR09 != 3) .Or. '
cCONDSTL += '(STL->TL_TIPOREG == "F" .And. MV_PAR09 != 4) .Or. '
cCONDSTL += '(STL->TL_TIPOREG == "T" .And. MV_PAR09 != 5)'

cCONDSTT := '(STT->TT_TIPOREG == "P" .And. MV_PAR09 != 2) .Or. '
cCONDSTT += '(STT->TT_TIPOREG == "M" .And. MV_PAR09 != 3) .Or. '
cCONDSTT += '(STT->TT_TIPOREG == "F" .And. MV_PAR09 != 4) .Or. '
cCONDSTT += '(STT->TT_TIPOREG == "T" .And. MV_PAR09 != 5)'

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros!                                        ³
³ mv_par01   // De Centro de Custo                                             ³
³ mv_par02   // Ate Centro de Custo                                            ³
³ mv_par03   // De Centro de Trabalho                                          ³
³ mv_par04   // Ate Centro de Trabalho                                         ³
³ mv_par05   // De Familia de Bens                                             ³
³ mv_par06   // Ate Familia de Bens                                            ³
³ mv_par07   // De Servico                                                     ³
³ mv_par08   // Ate Servico                                                    ³
³ mv_par09   // Tipo de Insumo(Todos/Produto/funcionario/ferramentas/Terceiros)³
³ mv_par10   // Considera OS (Liberada/pendente/ambas/nenhuma)                 ³
³ mv_par11   // De data manutencao                                             ³
³ mv_par12   // Ate data manutencao                                            ³
³ mv_par13   // Tipo de Custo          ( Medio/Standard)                       ³
³ mv_par14   // Custo Maquina Parada   ( Sim/Nao )                             ³
³ mv_par15   // Alglutina Mao de Obra  ( Sim/Nao )                             ³
³ mv_par16   // Detalhado ou Resumido  (Detalhado/Resumido )                   ³
³ mv_par17   // Considera Estrutura    (Nao/Sim)                               ³
³ mv_par18   // Considera Data (Da O.S\Do Insumo)                              ³
³ mv_par19   // De Empresa/Filial                                              ³
³ mv_par20   // Ate Empresa/Filial                                             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek(cPERG+Space(Len(SX1->X1_GRUPO)-6)+"01")
	aPerg := {}
	aAdd(aPerg, {STR0010,"C",09,0,"If(empty(mv_par01),.t.,ExistCpo('SI3',mv_par01))","CTT","G"}) //"De Centro de Custo    ?"
	aAdd(aPerg, {STR0011,"C",09,0,"If(atecodigo('SI3',mv_par01,mv_par02,9),.t.,.f.)","CTT","G"}) //"Ate Centro Custo      ?"
	aAdd(aPerg, {STR0012,"C",06,0,'If(empty(mv_par03),.t.,ExistCpo("SHB",mv_par03))',"SHB","G"}) //"De Centro de Trab.    ?"
	aAdd(aPerg, {STR0013,"C",06,0,'If(atecodigo("SHB",mv_par03,mv_par04,6),.t.,.f.)',"SHB","G"}) //"Ate Centro de Trab.   ?"
	aAdd(aPerg, {STR0014,"C",06,0,'If(Empty(mv_par05),.T.,Existcpo("ST6",mv_par05)) .and. NGT()',"ST6","G"}) //"De Família de Bens    ?"
	aAdd(aPerg, {STR0015,"C",06,0,'If(atecodigo("ST6",mv_par05,mv_par06,6),.T.,.F.).and.NGT()',"ST6","G"}) //"Ate Família de Bens   ?"
	aAdd(aPerg, {STR0016,"C",06,0,'If(empty(mv_par07),.t.,ExistCpo("ST4",mv_par07))',"ST4","G"}) //"De Serviço            ?"
	aAdd(aPerg, {STR0017,"C",06,0,'If(atecodigo("ST4",mv_par07,mv_par08,6),.t.,.f.)',"ST4","G"}) //"Ate Serviço           ?"
	aAdd(aPerg, {STR0018,"N",01,0,'naovazio()',"","C",STR0019,STR0020,STR0021,STR0022,STR0023}) //"Tipo de Insumo        ?"###"Todos"###"Produto"###"Funcion."###"Ferram."###"Terceiros"
	aAdd(aPerg, {STR0024,"N",01,0,'naovazio()',"","C",STR0025,STR0026,STR0027,STR0028}) //"Considera O.S.        ?"###"Liberada"###"Pendente"###"Ambas"###"Nenhuma"
	aAdd(aPerg, {STR0029,"D",08,0,'naovazio()',"","G"}) //"De Data Manutenção    ?"
	aAdd(aPerg, {STR0030,"D",08,0,'(mv_par12 >= mv_par11)',"","G"}) //"Ate Data Manutenção   ?"
	aAdd(aPerg, {STR0031,"N",01,0,'naovazio()',"","C",STR0032,STR0033}) //"Tipo de Custo         ?"###"Medio"###"Standard"
	aAdd(aPerg, {STR0034,"N",01,0,'naovazio()',"","C",STR0035,STR0036}) //"Custo Maq. Parada     ?"###"Sim"###"Não"
	aAdd(aPerg, {STR0037,"N",01,0,'naovazio()',"","C",STR0035,STR0036}) //"Aglutina M.D.O.       ?"###"Sim"###"Não"
	aAdd(aPerg, {STR0038,"N",01,0,'',"","C",STR0039,STR0040}) //"Detalhado ou Resumido ?"###"Detalhado"###"Resumido"
	aAdd(aPerg, {STR0041,"N",01,0,'NGT()',"","C",STR0042,STR0035}) //"Considera Estrutura   ?"###"Nao"###"Sim"
	aAdd(aPerg, {STR0043,"N",01,0,'naovazio()',"","C",STR0044,STR0045}) //"Considera Data        ?"###"Da O.S."###"Do Insumo"
	aAdd(aPerg, {STR0046,"C",4,0,'M025VLDEF(19)',"EMP","G"}) //"De Empresa/Filial     ?"
	aAdd(aPerg, {STR0047,"C",4,0,'M025VLDEF(20)',"EMP","G"}) //"Ate Empresa/Filial    ?"

	NgChkSx1(cPERG,aPerg)
	
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01"+'.',STR0048,.T.) //"Informe a partir de qual Centro de Custo deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02"+'.',STR0049,.T.) //"Informe até qual Centro de Custo deseja visualizar o Custo das Ordens de Serviço. Pressione a tecla [F3] para selecionar um Centro de Custo ou digite ZZZZZZZZZ neste campo e deixe o campo acima em branco para considerar todos os Centros de Custo."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03"+'.',STR0050,.T.) //"Informe a partir de qual Centro de Trabalho deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"04"+'.',STR0051,.T.) //"Informe até qual Centro de Trabalho deseja visualizar o Custo das Ordens de Serviço. Pressione a tecla [F3] para selecionar um Centro de Trabalho ou digite ZZZZZZZZZ neste campo e deixe o campo acima em branco para considerar todos os Centros de Trabalho."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"05"+'.',STR0052,.T.) //"Informe a partir de qual Família de Bens deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"06"+'.',STR0053,.T.) //"Informe até qual Família de Bens deseja visualizar o Custo das Ordens de Serviço. Pressione a tecla [F3] para selecionar uma Família ou digite ZZZZZZ neste campo e deixe o campo acima em branco para considerar todas as Famílias."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"07"+'.',STR0054,.T.) //"Informe a partir de qual Serviço deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"08"+'.',STR0055,.T.) //"Informe até qual Serviço deseja visualizar o Custo das Ordens de Serviço. Pressione a tecla [F3] para selecionar um Servço ou digite ZZZZZZ neste campo e deixe o campo acima em branco para considerar todos os Serviços"
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"09"+'.',STR0056,.T.) //"Informe para qual Tipo de Insumo deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"10"+'.',STR0057,.T.) //"Informe para quais Ordens de Serviço deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"11"+'.',STR0058,.T.) //"Informe a partir de qual Data deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"12"+'.',STR0059,.T.) //"Informe até qual Data deseja visualizar o Custo das Ordens de Serviço. Pressione a tecla [F3] para selecionar uma data."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"13"+'.',STR0060,.T.) //"Informe para qual Tipo de Custo deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"14"+'.',STR0061,.T.) //"Informe se deseja considerar o Custo de Máquina Parada no Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"15"+'.',STR0062,.T.) //"Informe se deseja aglutinar Mao-de-Obra no Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"16"+'.',STR0063,.T.) //"Informe se deseja fazer a impressão do relatório de Custo das Ordens de Serviço no modo Detalhado ou Resumido."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"17"+'.',STR0064,.T.) //"Informe se deseja considerar Estrutura dos Bens no Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"18"+'.',STR0065,.T.) //"Informe se deseja considerar a data da O.S. ou do Insumo no relatório de Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"19"+'.',STR0066,.T.) //"Informe a partir de qual Empresa/Filial deseja visualizar o Custo das Ordens de Serviço."
	NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"20"+'.',STR0067,.T.) //"Informe até qual Empresa/Filial deseja visualizar o Custo das Ordens de Serviço. Pressione a tecla [F3] para selecionar uma Empresa/Filial."

EndIf

PERGUNTE(cPERG,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL:=SETPRINT(cSTRING,WNREL,cPERG,TITULO,cDESC1,cDESC2,cDESC3,.F.,"")
If nLASTKEY = 27
   SET FILTER TO
   RETURN
Endif
SETDEFAULT(aRETURN,cSTRING)

RPTSTATUS({|lEND| R025IMP(@lEND,WNREL,TITULO,TAMANHO)},TITULO)

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R025Imp  ³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR025                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function R025IMP(lEND,WNREL,TITULO,TAMANHO)
Local cRODATXT := ""
Local nCNTIMPR := 0
Local nX

Private li := 80 ,m_pag := 1
Private cPROD,cTIPO,nCUSTO,cCOD,cCCUSTO,cBEMPAI
Private aEMPFIL := {}
nTIPO := IIf(aRETURN[4]==1,15,18)

//*********************SE MV_PAR17 = NAO E MV_PAR16 = 1

/*
          1         2         3         4         5         6         7         8         9         0         1         2         3
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Centro Custo.: 1              TESTE
*************************************************************************************************************************************
Tipo Codigo Insumo   Nome Insumo                ........Previsto.........     ........Realizado........
                                                Quantidade Un.      Custo     Quantidade Un.      Custo      Diferença         Var.%
*************************************************************************************************************************************
BEM.:xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
O.S.:xxxxxx   PLANO.:xxxxxx   SERVICO.:xxxxx   xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   DATA....:28/01/01
xxxx xxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxx  xxx.xxx,xx xxx xxx.xxx,xx     xxx.xxx,xx xxx xxx.xxx,xx     xxx.xxx,xx     xxx.xxx,xx
     TOTAL DA O.S                           X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99

     TOTAL DO BEM                           X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99
     
     TOTAL DO CENTRO CUSTO                  X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.X99.999,99
     
     TOTAL DO RELATORIO                     X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.X99.999,99

*********************SE MV_PAR17 = SIM  E MV_PAR16 = 1
          1         2         3         4         5         6         7         8         9         0         1         2         3
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Centro Custo.: 1              TESTE
*************************************************************************************************************************************
Tipo Codigo Insumo   Nome Insumo                ........Previsto.........     ........Realizado........
                                                Quantidade Un.      Custo     Quantidade Un.      Custo      Diferença         Var.%
*************************************************************************************************************************************
BEM PAI.:xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
O.S.:xxxxxx   PLANO.:xxxxxx   SERVICO.:xxxxx   xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   DATA....:28/01/01
xxxx xxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxx  xxx.xxx,xx xxx xxx.xxx,xx     xxx.xxx,xx xxx xxx.xxx,xx     xxx.xxx,xx     xxx.xxx,xx
     TOTAL DA O.S                           X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99

     TOTAL DO BEM                           X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99
BEM FILHO.:xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
O.S.:xxxxxx   PLANO.:xxxxxx   SERVICO.:xxxxx   xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   DATA....:28/01/01
xxxx xxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxx  xxx.xxx,xx xxx xxx.xxx,xx     xxx.xxx,xx xxx xxx.xxx,xx     xxx.xxx,xx     xxx.xxx,xx
xxxx xxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxx  xxx.xxx,xx xxx xxx.xxx,xx     xxx.xxx,xx xxx xxx.xxx,xx     xxx.xxx,xx     xxx.xxx,xx
     TOTAL DA O.S                           X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99
     
     TOTAL DO BEM FILHO                     X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99

     TOTAL DO GERAL DO PAI                  X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99
     
     TOTAL DO CENTRO CUSTO                  X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99
     
     TOTAL DO RELATORIO                     X99.999.999,99 X99.999.999,99 X99,999.999,99 X99.999.999,99 X99.999.999,99 999.999.999,99

*********************SE MV_PAR17 = SIM E MV_PAR16 = 2
          1         2         3         4         5         6         7         8         9         0         1         2         3
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Centro Custo.: 1              TESTE
*************************************************************************************************************************************
Bem              Descricao                                 Custo Previsto   Custo Realizado         Diferenca            Var. %
*************************************************************************************************************************************
BEM PAI.....:                                                 
xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx      xxx.xxx,xx        xxx.xxx,xx        xxx.xxx,xx        xxx.xxx,xx

BENS FILHOS.:
xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx      xxx.xxx,xx        xxx.xxx,xx        xxx.xxx,xx        xxx.xxx,xx
xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx      xxx.xxx,xx        xxx.xxx,xx        xxx.xxx,xx        xxx.xxx,xx

     TOTAL DO BEM PAI                                      X99.999.999,99    X99.999.999,99    X99.999.999,99    X99.999.999,99
     
     TOTAL DO CENTRO CUSTO                                 X99.999.999,99    X99.999.999,99    X99.999.999,99    X99.999.999,99
     
     TOTAL DO RELATORIO                                    X99.999.999,99    X99.999.999,99    X99.999,999,99    X99.999.999,99

*********************SE MV_PAR17 = NAO E MV_PAR16 = 2
          1         2         3         4         5         6         7         8         9         0         1         2         3
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Centro Custo.: 1              TESTE
*************************************************************************************************************************************
Bem              Descricao                                 Custo Previsto   Custo Realizado         Diferenca            Var. %
*************************************************************************************************************************************
xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx      xxx.xxx,xx        xxx.xxx,xx        xxx.xxx,xx        xxx.xxx,xx

     TOTAL DO CENTRO CUSTO                                 X99.999.999,99    X99.999.999,99    X99.999,999,99    X99.999.999,99
     
     TOTAL DO RELATORIO                                    X99.999.999,99    X99.999.999,99    X99.999,999,99    X99.999.999,99
/*/

aCAMPOS := {}
AADD(aCAMPOS,{"EMPRESA"  ,"C",02,0})
AADD(aCAMPOS,{"FILIAL"   ,"C",02,0})
AADD(aCAMPOS,{"EMPORI"   ,"C",02,0})
AADD(aCAMPOS,{"FILORI"   ,"C",02,0})
AADD(aCAMPOS,{"PLANO"    ,"C",06,0})
AADD(aCAMPOS,{"CCUSTO"   ,"C",Len(stj->tj_ccusto),0})
AADD(aCAMPOS,{"CTRAB"    ,"C",Len(stj->tj_centrab),0})
AADD(aCAMPOS,{"CODBEM"   ,"C",16,0})
AADD(aCAMPOS,{"SERVICO"  ,"C",06,0})
AADD(aCAMPOS,{"ORDEM"    ,"C",06,0})
AADD(aCAMPOS,{"TIPOREG"  ,"C",01,0})
AADD(aCAMPOS,{"PRODUTO"  ,"C",TamSX3("TL_CODIGO")[1],0})
AADD(aCAMPOS,{"NOMPROD"  ,"C",40,0})
AADD(aCAMPOS,{"TERMINO"  ,"C",01,0})
AADD(aCAMPOS,{"QUANTPRE" ,"N",09,2})
AADD(aCAMPOS,{"UNIDPRE"  ,"C",03,0})
AADD(aCAMPOS,{"VALORPRE" ,"N",12,2})
AADD(aCAMPOS,{"QUANTREA" ,"N",09,2})
AADD(aCAMPOS,{"UNIDREA"  ,"C",03,0})
AADD(aCAMPOS,{"VALORREA" ,"N",12,2})
AADD(aCAMPOS,{"ARQUIVO"  ,"C",03,0})
AADD(aCAMPOS,{"ORIGI"    ,"D",08,0})

cTRB1 := CriaTrab(aCAMPOS)                               
cIDX1 := Left(cTRB1,7)+"A"
cIDX2 := Left(cTRB1,7)+"B"

DbUseArea(.T.,,cTRB1,"TRB",.F.,.F.)
IndRegua("TRB",cIDX1,"EMPRESA+FILIAL+CCUSTO+EMPORI+FILORI+CODBEM+ORDEM+PLANO+TIPOREG+PRODUTO",,,STR0068) //"Selecionando Registros..."
IndRegua("TRB",cIDX2,"EMPRESA+FILIAL+CCUSTO+CTRAB+CODBEM",,,STR0068) //"Selecionando Registros..."

dbClearIndex()
DbSetIndex(cIDX1 + OrdBagExt())
DbSetIndex(cIDX2 + OrdBagExt())

aCAMPOS  := {}
AADD(aCAMPOS,{"EMPRESA"  ,"C",02,0})
AADD(aCAMPOS,{"FILIAL"   ,"C",02,0})
AADD(aCAMPOS,{"EMPORI"   ,"C",02,0})
AADD(aCAMPOS,{"FILORI"   ,"C",02,0})
AADD(aCAMPOS,{"PLANO"    ,"C",06,0})
AADD(aCAMPOS,{"ORDEM"    ,"C",06,0})
AADD(aCAMPOS,{"QUANTPRE" ,"N",09,2})
AADD(aCAMPOS,{"VALORPRE" ,"N",12,2})
AADD(aCAMPOS,{"QUANTREA" ,"N",09,2})
AADD(aCAMPOS,{"VALORREA" ,"N",12,2})

cTRB2 := CriaTrab(aCAMPOS)
dbUseArea(.T.,,cTRB2,"TRB2",.f.)  
cInd1TRB2 := CriaTrab(Nil, .F.)
            
IndRegua("TRB2",cInd1TRB2,"EMPRESA+FILIAL+EMPORI+FILORI+ORDEM+PLANO",,,STR0068) //"Selecionando Registros..."
           
dbClearIndex()
dbSetIndex(cInd1TRB2 + OrdBagExt())

//ARQUIVO DE TRABALHO DE GRAVACAO DOS FILHOS DO PAI DA ESTRUTURA
aCAMPOS := {}
AADD(aCAMPOS,{"EMPRESA"  ,"C",02,0})
AADD(aCAMPOS,{"FILIAL"   ,"C",02,0})
AADD(aCAMPOS,{"EMPORI"   ,"C",02,0})
AADD(aCAMPOS,{"FILORI"   ,"C",02,0})
AADD(aCAMPOS,{"BEMPAI"   ,"C",16,0})
AADD(aCAMPOS,{"CODBEM"   ,"C",16,0})
AADD(aCAMPOS,{"ORDEM"    ,"C",06,0})
AADD(aCAMPOS,{"PLANO"    ,"C",06,0})
AADD(aCAMPOS,{"SERVICO"  ,"C",06,0})
AADD(aCAMPOS,{"TIPOREG"  ,"C",01,0})
AADD(aCAMPOS,{"PRODUTO"  ,"C",TamSX3("TL_CODIGO")[1],0})
AADD(aCAMPOS,{"NOMPROD"  ,"C",40,0})
AADD(aCAMPOS,{"TERMINO"  ,"C",01,0})
AADD(aCAMPOS,{"QUANTPRE" ,"N",09,2})
AADD(aCAMPOS,{"UNIDPRE"  ,"C",03,0})
AADD(aCAMPOS,{"VALORPRE" ,"N",12,2})
AADD(aCAMPOS,{"QUANTREA" ,"N",09,2})
AADD(aCAMPOS,{"UNIDREA"  ,"C",03,0})
AADD(aCAMPOS,{"VALORREA" ,"N",12,2})
AADD(aCAMPOS,{"ARQUIVO"  ,"C",03,0})
AADD(aCAMPOS,{"ORIGI"    ,"D",08,0})

cTRB3 := CriaTrab(aCAMPOS)
dbUseArea(.T.,,cTRB3,"TRB3",.f.)  
cInd1TRB3 := CriaTrab(Nil, .F.)
            
IndRegua("TRB3",cInd1TRB3,"EMPRESA+FILIAL+EMPORI+FILORI+BEMPAI+CODBEM+ORDEM+PLANO+TIPOREG+PRODUTO",,,STR0068) //"Selecionando Registros..."
           
dbClearIndex()
dbSetIndex(cInd1TRB3 + OrdBagExt())

//ARQUIVO DE TRABALHO PARA VERIFICAR SE A O.S JA FOI LIDA
aCAMPOS := {}
AADD(aCAMPOS,{"EMPRESA","C",02,0})
AADD(aCAMPOS,{"FILIAL" ,"C",02,0})
AADD(aCAMPOS,{"EMPORI" ,"C",02,0})
AADD(aCAMPOS,{"FILORI" ,"C",02,0})
AADD(aCAMPOS,{"CODBEM" ,"C",16,0})
AADD(aCAMPOS,{"ORDEM"  ,"C",06,0})
AADD(aCAMPOS,{"PLANO"  ,"C",06,0})

cTRB4 := CriaTrab(aCAMPOS)
dbUseArea(.T.,,cTRB4,"TRB4",.f.)  
cInd1TRB4 := CriaTrab(Nil, .F.)
            
IndRegua("TRB4",cInd1TRB4,"EMPRESA+FILIAL+EMPORI+FILORI+CODBEM+ORDEM+PLANO",,,STR0068) //"Selecionando Registros..."
           
dbClearIndex()
dbSetIndex(cInd1TRB4 + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os arquivos para processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Carrega aEMPFIL
Processa({ |lEnd| M025EMPFIL() },"Selecionando Empresas e Filiais")

For nX := 1 To Len(aEMPFIL)

   NGPrepTBL({{"STL",01},{"STT",01}},aEMPFIL[nX,1])
	
	If MV_PAR17 = 1
		
	   NGPrepTBL({{"STJ",07}},aEMPFIL[nX,1])
	   cFilSTJ := NGTROCAFILI("STJ",aEMPFIL[nX,2],aEMPFIL[nX,1])
	   dbSeek(cFilSTJ+MV_PAR01,.T.)
	   nREG := LASTREC()
	 	
	   NGPrepTBL({{"STS",04}},aEMPFIL[nX,1])
	   cFilSTS := NGTROCAFILI("STS",aEMPFIL[nX,2],aEMPFIL[nX,1])
	   Dbseek(cFilSTS+MV_PAR01,.T.)
	   nREG := nREG+LASTREC()
		
	   SETREGUA(nREG)
		
	   cCONDST9 := '(ST9->T9_CODFAMI >= MV_PAR05 .And. ST9->T9_CODFAMI <= MV_PAR06)'
		
	   cCONDSTJ := '(STJ->TJ_CENTRAB >= MV_PAR03 .And. STJ->TJ_CENTRAB <= MV_PAR04)'
	   cCONDSTJ += ' .And. (STJ->TJ_SERVICO >= MV_PAR07 .And. STJ->TJ_SERVICO <= MV_PAR08)'
	   cCONDSTJ += ' .And. STJ->TJ_TIPOOS $ "BM"'
		
	   cCONDSTS := 'STS->TS_SITUACA = "L" .And. STS->TS_TERMINO = "S" .And. '
	   cCONDSTS += '(STS->TS_CENTRAB >= MV_PAR03 .And. STS->TS_CENTRAB <= MV_PAR04)'
	   cCONDSTS += ' .And. (STS->TS_SERVICO >= MV_PAR07 .And. STS->TS_SERVICO <= MV_PAR08)'
	   cCONDSTS += ' .And. STS->TS_TIPOOS $ "BM"'
		
	   Dbselectarea("STJ")
	   While !Eof() .And. STJ->TJ_FILIAL == cFilSTJ .And.;
	      STJ->TJ_CCUSTO <= MV_PAR02
			
	      INCREGUA()
	      If &(cCONDSTJ)
	         If !NGTRCSTJOS(MV_PAR11,MV_PAR12,MV_PAR10,MV_PAR18,STJ->TJ_SITUACA,;
	                        STJ->TJ_TERMINO,STJ->TJ_DTMRINI,STJ->TJ_DTMPINI)
	            DbSkip()
	            Loop
	         EndIf
			   NGPrepTBL({{"ST9",01}},If(Empty(STJ->TJ_EMPORIG),aEMPFIL[nX,1],STJ->TJ_EMPORIG))
	   		cFilST9 := NGTROCAFILI("ST9",If(Empty(STJ->TJ_FILORIG),aEMPFIL[nX,2],STJ->TJ_FILORIG),If(Empty(STJ->TJ_EMPORIG),aEMPFIL[nX,1],STJ->TJ_EMPORIG))
	         If Dbseek(cFilST9+STJ->TJ_CODBEM)
	            If &(cCONDST9)
	               NGCUST1STJ(aEMPFIL[nX,1],aEMPFIL[nX,2])
	            Endif
	         Endif
	      Endif
	      Dbselectarea("STJ")
	      Dbskip()
	   End
		
	   Dbselectarea("STS")
	   While !Eof() .And. STS->TS_FILIAL == cFilSTS .And.;
	      STS->TS_CCUSTO <= MV_PAR02
	
	      INCREGUA()
	      If &(cCONDSTS)
	         If !NGTRCSTSOS(MV_PAR11,MV_PAR12,MV_PAR18,STS->TS_SITUACA,;
	                        STS->TS_TERMINO,STS->TS_DTMRINI)
	            DbSkip()
	            Loop
	         EndIf
			   NGPrepTBL({{"ST9",01}},If(Empty(STS->TS_EMPORIG),aEMPFIL[nX,1],STS->TS_EMPORIG))
	   		cFilST9 := NGTROCAFILI("ST9",If(Empty(STS->TS_FILORIG),aEMPFIL[nX,2],STS->TS_FILORIG),If(Empty(STS->TS_EMPORIG),aEMPFIL[nX,1],STS->TS_EMPORIG))
	         If Dbseek(cFilST9+STS->TS_CODBEM)
	            If &(cCONDST9)
	               NGCUST1STS(aEMPFIL[nX,1],aEMPFIL[nX,2])
	            Endif
	         Endif
	      Endif
	
	      Dbselectarea("STS")
	      Dbskip()
	   End
	
		//Se STJ for Compartilhada, vai pra proxima empresa
		If NGRETX2CP("STJ",aEMPFIL[nX,1],"X2_MODO") == "C"
			cEMP := aEMPFIL[nX,1]
			While aEMPFIL[nX,1] == cEMP
				nX++		
			EndDo
		EndIf
	
	Else
				
   	 cFilST9 := NGTROCAFILI("ST9",aEMPFIL[nX,2],aEMPFIL[nX,1])
   	 cFilTPN := NGTROCAFILI("TPN",aEMPFIL[nX,2],aEMPFIL[nX,1])
	
	    cCONDTPN := '(TPN->TPN_CCUSTO >= MV_PAR01 .And. TPN->TPN_CCUSTO <= MV_PAR02) .And. '
	    cCONDTPN += '(TPN->TPN_CTRAB >= MV_PAR03 .And. TPN->TPN_CTRAB <= MV_PAR04)'
	
		 NGPrepTBL({{"ST9",04}},aEMPFIL[nX,1])
	    Dbseek(cFilST9+MV_PAR05,.T.)
	    SETREGUA(LASTREC())
	    While !Eof() .And. ST9->T9_FILIAL == cFilST9 .And.;
	       ST9->T9_CODFAMI <= MV_PAR06
	       
			 NGPrepTBL({{"TPN",02}},aEMPFIL[nX,1])
	       If Dbseek(cFilTPN+ST9->T9_CODBEM)
	          lPRIMBEM := .t.
	          While !Eof() .And. TPN->TPN_FILIAL == cFilTPN .And.;
	             TPN->TPN_CODBEM == ST9->T9_CODBEM
	
	             If &(cCONDTPN)
	                Dbselectarea("TRB")
	                Dbsetorder(02)
	                If !Dbseek(aEMPFIL[nX,1]+cFilTPN+TPN->TPN_CCUSTO+TPN->TPN_CTRAB+TPN->TPN_CODBEM)
	                   //Calcula o Custo da O.S do Pai da Estrutura(STJ)
	                   NGCUST3STJ(TPN->TPN_CODBEM,TPN->TPN_CCUSTO,TPN->TPN_CTRAB,aEMPFIL[nX,1],aEMPFIL[nX,2])//CALCULA O CUSTO DO PAI STJ
	                   //Calcula o Custo da O.S do Pai da Estrutura(STS)
	                   NGCUST3STS(TPN->TPN_CODBEM,TPN->TPN_CCUSTO,TPN->TPN_CTRAB,aEMPFIL[nX,1],aEMPFIL[nX,2])//CALCULA O CUSTO DO PAI STS
	
	                   If lPRIMBEM
	                      aRet := { }
	                      lPai := .F.
	                      aRet := NGBEMPER(TPN->TPN_CODBEM,MV_PAR11,MV_PAR12,aEMPFIL[nX,2],aEMPFIL[nX,1])
	                      lPRIMBEM := .f.
	                   Endif
	
	                   If !EMPTY(aRet)
	                      //Calcula o Custo da O.S dos Filhos do Pai da  Estrutura(STJ)
	                      NGCUST2STJ(aRet,TPN->TPN_CODBEM,TPN->TPN_CCUSTO,TPN->TPN_CTRAB,aEMPFIL[nX,1],aEMPFIL[nX,2])//CALCULA O CUSTO DOS FILHOS STJ
	                      //Calcula o Custo das O.S dos Filhos do Pai da  Estrutura(STS)
	                      NGCUST2STS(aRet,TPN->TPN_CODBEM,TPN->TPN_CCUSTO,TPN->TPN_CTRAB,aEMPFIL[nX,1],aEMPFIL[nX,2])//CALCULA O CUSTO DOS FILHOS STS
	                   Endif
	                Endif
	             Endif
	             Dbselectarea("TPN")
	             Dbskip()
	          End
	       Endif
	       Dbselectarea("ST9")
	       Dbskip()
	    End

	Endif

Next nX

NGPrepTBL({{"STL",01},{"STT",01},{"STJ",01},{"STS",01},{"ST9",01},{"TPN",01}},SM0->M0_CODIGO)

//*********************** INICIO DA IMPRESSAO

If MV_PAR16 = 1 //***********************RELATORIO DO TIPO DETALHADO

  If MV_PAR17 = 2 //CONSIDERANDO O CUSTO DA ESTRUTURA
     Dbselectarea("TRB")
     Dbsetorder(1)
     Dbgotop()
     SETREGUA(LASTREC())
     Store 0.00 To nTOTP,nTOTR,nHTOTP,nHTOTR

     While !Eof()
     
        cEMPRESA := TRB->EMPRESA
        
        Store 0.00 To nEMPP,nEMPR,nHEMPP,nHEMPR
        dbSelectArea("TRB")
        While !Eof() .And. TRB->EMPRESA == cEMPRESA
        
	        cFILIAL := TRB->FILIAL
	        Store 0.00 To nFILP,nFILR,nHFILP,nHFILR
	        dbSelectArea("TRB")
	        While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL
        
		        cCCUSTO := TRB->CCUSTO
		        Li := 100
		        SOMALIN()
		        Store 0.00 To nCUSTP,nCUSTR,nHCUSTP,nHCUSTR
		
		        Dbselectarea("TRB")
		        While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL .And. TRB->CCUSTO == cCCUSTO
		        
				     MNTR025ORI(If(Empty(TRB->EMPORI),TRB->EMPRESA,TRB->EMPORI),If(Empty(TRB->FILORI),TRB->FILIAL,TRB->FILORI))
		    		  cEMPORI := TRB->EMPORI
		    		  
			       Dbselectarea("TRB")
			       While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL .And.;
			       		  TRB->CCUSTO == cCCUSTO .And. TRB->EMPORI == cEMPORI
		        
			           cBEMPAI := TRB->CODBEM
			           Store 0.00 To nBEMP,nBEMR,nHBEMP,nHBEMR,;
		                         nCBEMPAIP,nCBEMPAIR,nHBEMPAIP,nHBEMPAIR
			           SOMALIN()
			           @ Li,000 PSAY STR0077+cBEMPAI+"   "+NGSEEK('ST9',cBEMPAI,1,'T9_NOME',;
			           If(Empty(TRB->FILORI),TRB->FILIAL,TRB->FILORI),If(Empty(TRB->EMPORI),TRB->EMPRESA,TRB->EMPORI)) //"BEM PAI.: "
			           SOMALIN()
		          
			           nCONT := 0
			           Dbselectarea("TRB")
			           While !Eof() .And. TRB->CCUSTO == cCCUSTO .And. TRB->CODBEM == cBEMPAI
		                
			              If !EMPTY(TRB->ORDEM)
			                 cSERV := TRB->SERVICO
			                 @ Li,000 PSAY STR0078+TRB->ORDEM+"   "+STR0079+TRB->PLANO+"   "+; //"O.S.:"##"PLANO.:"
			                               STR0080+cSERV+"   "+NGSEEK('ST4',cSERV,1,'T4_NOME',cFILIAL,cEMPRESA)+"   "+STR0080+DTOC(TRB->ORIGI) //"DATA....:"
		
			                 Dbselectarea("TRB")
			                 SOMALIN()
		
			                 If !Empty(TRB->ARQUIVO)
			                    MNTR025MEM(TRB->ARQUIVO,TRB->ORDEM,TRB->PLANO)
			                 Endif
		
			                 Store 0.00 To nOSP,nOSR,nHOSP,nHOSR
			                 cNUM   := TRB->ORDEM
			                 cPLANO := TRB->PLANO
								
								  Dbselectarea("TRB")
			                 While !Eof() .And.TRB->CCUSTO == cCCUSTO .And.;
			                    TRB->CODBEM == cBEMPAI .And. TRB->ORDEM == cNUM .And. ;
			                    TRB->PLANO  == cPLANO
			
		   	                 INCREGUA()
				                 MNTR025IP1(TRB->TIPOREG,TRB->VALORREA,TRB->VALORPRE,;
			                               TRB->QUANTPRE,TRB->QUANTREA,TRB->PRODUTO,;
		         	                      TRB->NOMPROD,TRB->UNIDPRE,TRB->UNIDREA)
		      	              nCONT := nCONT + 1
			                    Dbselectarea("TRB")
			                    Dbskip()
			                 End
			                 If MV_PAR14 == 1
			                    Dbselectarea("TRB2")
			                    If TRB2->(Dbseek(cEMPRESA+cFILIAL+TRB->EMPORI+TRB->FILORI+cNUM+cPLANO))
			                       MNTR025IP3(STR0081,TRB2->QUANTPRE,TRB2->VALORPRE,; //"Custo Hora Parada do Bem "
			                                  TRB2->QUANTREA,TRB2->VALORREA)
			                    Endif
			                 Endif
			                 Dbselectarea("TRB")
			                 nBEMP  += nOSP
			                 nBEMR  += nOSR
			
			                 MNTR025IP2(STR0082,nHOSP,nOSP,nHOSR,nOSR) //"TOTAL DA O.S."
			              Else
			                 Dbselectarea("TRB")
			                 Dbskip()
			              Endif
			           End
		
			           nCBEMPAIP += nBEMP //SOMA O CUSTO GERAL DO BEM PAI
			           nCBEMPAIR += nBEMR
			           If nCONT > 0
			              MNTR025IP2(STR0083,nHBEMP,nBEMP,nHBEMR,nBEMR) //"TOTAL DO PAI"
			           Endif
			        
			           //IMPRESSAO DAS O.S DOS FILHOS DA ESTRUTURA*****************************************
			           Dbselectarea("TRB3")
			           If Dbseek(cEMPRESA+cFILIAL+TRB->EMPORI+TRB->FILORI+cBEMPAI)
			              While !Eof() .And. TRB3->BEMPAI == cBEMPAI
			                 cBEMFILHO := TRB3->CODBEM
			                 Store 0.00 To nBEMFP,nBEMFR,nHBEMFP,nHBEMFR
			                 SOMALIN()
			                 @ Li,000 PSAY STR0084+cBEMFILHO+"   "+NGSEEK('ST9',TRB3->CODBEM,1,'T9_NOME',;
			                 If(Empty(TRB->FILORI),cFILIAL,TRB->FILORI), If(Empty(TRB->EMPORI),cEMPRESA,TRB->EMPORI)) //"BEM FILHO.: "
			                 SOMALIN()
								  
			                 Dbselectarea("TRB3")
			                 While !Eof() .And. TRB3->BEMPAI == cBEMPAI .And. TRB3->CODBEM == cBEMFILHO
			                    cSERV := TRB->SERVICO 
			                    @ Li,000 PSAY STR0078+TRB3->ORDEM+"   "+STR0079+TRB3->PLANO+"   "+; //"O.S.:" ## "PLANO.:"
			                                   STR0085+cSERV+"   "+NGSEEK('ST4',cSERV,1,'T4_NOME',cFILIAL,cEMPRESA)+"   "+STR0086+DTOC(TRB3->ORIGI) //"SERVICO.:"##"DATA....:"
			                    Dbselectarea("TRB3")
			                    SOMALIN()
			
			                    If !Empty(TRB3->ARQUIVO)
			                       MNTR025MEM(TRB3->ARQUIVO,TRB3->ORDEM,TRB3->PLANO)
			                    Endif
			
			                    Store 0.00 To nOSP,nOSR,nHOSP,nHOSR
			                    cNUM   := TRB3->ORDEM
			                    cPLANO := TRB3->PLANO
			
									  Dbselectarea("TRB3")
			                    While !Eof() .And. TRB3->BEMPAI == cBEMPAI .And. ;
			                       TRB3->CODBEM == cBEMFILHO .And. TRB3->ORDEM == cNUM .And. ;
			                       TRB3->PLANO  == cPLANO
			
			                       INCREGUA()
			                       MNTR025IP1(TRB3->TIPOREG,TRB3->VALORREA,TRB3->VALORPRE,;
			                               TRB3->QUANTPRE,TRB3->QUANTREA,TRB3->PRODUTO,;
			                               TRB3->NOMPROD,TRB3->UNIDPRE,TRB3->UNIDREA)
			                       Dbselectarea("TRB3")
			                       Dbskip()
			                    End
			                    If MV_PAR14 == 1
			                       Dbselectarea("TRB2")
			                       If TRB2->(Dbseek(TRB->EMPRESA+TRB->FILIAL+TRB->EMPORI+TRB->FILORI+cNUM+cPLANO))
			                          MNTR025IP3(STR0081,TRB2->QUANTPRE,TRB2->VALORPRE,; //"Custo Hora Parada do Bem "
			                                     TRB2->QUANTREA,TRB2->VALORREA)
			                       Endif
			                    Endif
			                    Dbselectarea("TRB3")
			                    MNTR025IP2(STR0082,nHOSP,nOSP,nHOSR,nOSR) //"TOTAL DA O.S."
			                    nBEMFP += nOSP //SOMA O CUSTO DO BEM FILHO
			                    nBEMFR += nOSR
			                 End
			
			                 MNTR025IP2(STR0083,nHBEMFP,nBEMFP,nHBEMFR,nBEMFR) //"TOTAL DO FILHO"
			                 nCBEMPAIP += nBEMFP //SOMA O CUSTO DO BEM PAI
			                 nCBEMPAIR += nBEMFR
			              End
			              
			              MNTR025IP2(STR0087,nHBEMPAIP,nCBEMPAIP,nHBEMPAIR,nCBEMPAIR) //"TOTAL GERAL DO PAI"
			           Endif
			           nCUSTP += nCBEMPAIP
			           nCUSTR += nCBEMPAIR
			           Dbselectarea("TRB")
			        End
			        
				  End			        
		        
		        Dbselectarea("TRB")
		        MNTR025IP2(STR0092,nHCUSTP,nCUSTP,nHCUSTR,nCUSTR) //"TOTAL DO CENTRO CUSTO"
	
	   	     nFILP += nCUSTP
	      	  nFILR += nCUSTR
		     End
	        Dbselectarea("TRB")
	        
	        MNTR025IP2(STR0089,nHFILP,nFILP,nHFILR,nFILR) //"TOTAL DA FILIAL"
	
	        nEMPP += nFILP
	        nEMPR += nFILR
	     End
        Dbselectarea("TRB")
        
        MNTR025IP2(STR0093,nHEMPP,nEMPP,nHEMPR,nEMPR) //"TOTAL DA EMPRESA"

        nTOTP += nEMPP
        nTOTR += nEMPR
     End
	  
     If nTOTP > 0 .Or. nTOTR  > 0
        MNTR025IP2(STR0094,nHTOTP,nTOTP,nHTOTR,nTOTR) //"TOTAL GERAL   "
     Endif
  Else //************************NAO CONSIDERANDO O CUSTO DA ESTRUTURA
    Dbselectarea("TRB")
    Dbsetorder(1)
    Dbgotop()
    SETREGUA(LASTREC())
    Store 0.00 To nTOTP,nTOTR,nHTOTP,nHTOTR
    While !Eof()

       cEMPRESA := TRB->EMPRESA
       
       Store 0.00 To nEMPP,nEMPR,nHEMPP,nHEMPR
       dbSelectArea("TRB")
       While TRB->EMPRESA == cEMPRESA
       
          cFILIAL := TRB->FILIAL
          Store 0.00 To nFILP,nFILR,nHFILP,nHFILR
          dbSelectArea("TRB")
          While TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL
       
	  	       cCCUSTO := TRB->CCUSTO
		       Li := 100
		       SOMALIN()
		       Store 0.00 To nCUSTP,nCUSTR,nHCUSTP,nHCUSTR
		       Dbselectarea("TRB")
		       While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL .And. TRB->CCUSTO == cCCUSTO
		       
					 MNTR025ORI(If(Empty(TRB->EMPORI),TRB->EMPRESA,TRB->EMPORI),If(Empty(TRB->FILORI),TRB->FILIAL,TRB->FILORI))
		    		 
		    		 cEMPORI := TRB->EMPORI
		    		 
			       Dbselectarea("TRB")
			       While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL .And.;
			       		  TRB->CCUSTO == cCCUSTO .And. TRB->EMPORI == cEMPORI
			       
			          cCODBEM := TRB->CODBEM
			          Store 0.00 To nBEMP,nBEMR,nHBEMP,nHBEMR
			          SOMALIN()
			          @ Li,000 PSAY "BEM.:"+cCODBEM+"   "+NGSEEK('ST9',cCODBEM,1,'T9_NOME',;
			          			 If(Empty(TRB->FILORI),cFILIAL,TRB->FILORI),If(Empty(TRB->EMPORI),cEMPRESA,TRB->EMPORI))
			          SOMALIN()
		          
			          Dbselectarea("TRB")
			          While !Eof() .And. TRB->CCUSTO == cCCUSTO .And. TRB->CODBEM == cCODBEM
			             cSERV := TRB->SERVICO
			             @ Li,000 PSAY STR0078+TRB->ORDEM+"   "+STR0079+TRB->PLANO+"   "+; //"O.S.:"##"PLANO.:"
			                           STR0085+cSERV+"   "+NGSEEK('ST4',cSERV,1,'T4_NOME',cFILIAL,cEMPRESA)+"   "+STR0086+DTOC(TRB->ORIGI) //"SERVICO.:"##"DATA....:"
			         
			             Dbselectarea("TRB")
			             SOMALIN()
			             If !Empty(TRB->ARQUIVO)
			                MNTR025MEM(TRB->ARQUIVO,TRB->ORDEM,TRB->PLANO,cFILIAL,cEMPRESA)
			             Endif
			
			             Store 0.00 To nOSP,nOSR,nHOSP,nHOSR
			             cNUM   := TRB->ORDEM
			             cPLANO := TRB->PLANO
			
							 Dbselectarea("TRB")
			             While !Eof() .And. TRB->CCUSTO == cCCUSTO  .And. ;
			                TRB->CODBEM == cCODBEM .And. TRB->ORDEM == cNUM .And. ;
			                TRB->PLANO == cPLANO
			
			                INCREGUA()
			                MNTR025IP1(TRB->TIPOREG,TRB->VALORREA,TRB->VALORPRE,;
			                           TRB->QUANTPRE,TRB->QUANTREA,TRB->PRODUTO,;
			                           TRB->NOMPROD,TRB->UNIDPRE,TRB->UNIDREA)
			                Dbselectarea("TRB")
			                Dbskip()
			             End
			             If MV_PAR14 == 1
			                Dbselectarea("TRB2")
			                If TRB2->(Dbseek(TRB->EMPRESA+TRB->FILIAL+TRB->EMPORI+TRB->FILORI+cNUM+cPLANO))
			                   MNTR025IP3(STR0081,TRB2->QUANTPRE,TRB2->VALORPRE,; //"Custo Hora Parada do Bem "
			                              TRB2->QUANTREA,TRB2->VALORREA)
			                Endif
			             Endif
			             Dbselectarea("TRB")
			             
			             MNTR025IP2(STR0082,nHOSP,nOSP,nHOSR,nOSR) //"TOTAL DA O.S."
			             
			             nBEMP += nOSP
			             nBEMR += nOSR
			          End
		             Dbselectarea("TRB")
			          MNTR025IP2(STR0091,nHBEMP,nBEMP,nHBEMR,nBEMR) //"TOTAL DO BEM "
		          
			          nCUSTP += nBEMP
			          nCUSTR += nBEMR
			          
			       End
			          
		      End
            Dbselectarea("TRB")	       
	       	MNTR025IP2(STR0092,nHCUSTP,nCUSTP,nHCUSTR,nCUSTR) //"TOTAL DO CENTRO CUSTO"
	   
		       nFILP += nCUSTP
		       nFILR += nCUSTR
		    End
          Dbselectarea("TRB")
			 MNTR025IP2(STR0089,nHFILP,nFILP,nHFILR,nFILR) //"TOTAL DA FILIAL"
 
	       nEMPP += nFILP
	       nEMPR += nFILR
       
		 End
       Dbselectarea("TRB")
       MNTR025IP2(STR0093,nHEMPP,nEMPP,nHEMPR,nEMPR) //"TOTAL DA EMPRESA"
 
       nTOTP += nEMPP
       nTOTR += nEMPR
	   
    End
    If nTOTP > 0 .Or. nTOTR  > 0
       MNTR025IP2(STR0094,nHTOTP,nTOTP,nHTOTR,nTOTR) //"TOTAL GERAL   "
    Endif
  Endif
Else//*******************************RELATORIO DO TIPO RESUMIDO
   If MV_PAR17 = 2  //CONSIDERANDO CUSTO DA ESTRUTURA
      Dbselectarea("TRB")
      Dbsetorder(1)
      Dbgotop()
      SETREGUA(LASTREC())
      Store 0.00 To nTOTP,nTOTR
      While !Eof()

         cEMPRESA := TRB->EMPRESA
         
         Store 0.00 To nEMPP,nEMPR,nHEMPP,nHEMPR
         dbSelectArea("TRB")
         While !Eof() .And. TRB->EMPRESA == cEMPRESA

	         cFILIAL := TRB->FILIAL
	         Store 0.00 To nFILP,nFILR,nHFILP,nHFILR
	         dbSelectArea("TRB")
	         While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL

		         cCCUSTO := TRB->CCUSTO
		         Li := 100
		         SOMALIN()
		         Store 0.00 To nCUSTP,nCUSTR
		         Dbselectarea("TRB")
			      While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL .And. TRB->CCUSTO == cCCUSTO
		    			
						MNTR025ORI(If(Empty(TRB->EMPORI),TRB->EMPRESA,TRB->EMPORI),If(Empty(TRB->FILORI),TRB->FILIAL,TRB->FILORI))
						cEMPORI := TRB->EMPORI
						
				     Dbselectarea("TRB")
				     While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL .And.;
			        		  TRB->CCUSTO == cCCUSTO .And. TRB->EMPORI == cEMPORI
						
			            cBEMPAI := TRB->CODBEM
			            Store 0.00 To nBEMP,nBEMR,nCBEMPAIP,nCBEMPAIR
							
			            SOMALIN()
			            @ Li,000 PSAY STR0090 //"BEM PAI......:"
			            Dbselectarea("TRB")
			            While !Eof() .And. TRB->CCUSTO == cCCUSTO .And. TRB->CODBEM == cBEMPAI
			               Store 0.00 To nOSP,nOSR
			               cNUM   := TRB->ORDEM
			               cPLANO := TRB->PLANO
			               While !Eof() .And. TRB->CCUSTO == cCCUSTO  .And. ;
			                  TRB->CODBEM == cBEMPAI .And. TRB->ORDEM == cNUM .And. ;
			                  TRB->PLANO  == cPLANO
			
			                  INCREGUA()
			                  nOSP += TRB->VALORPRE
			                  nOSR += TRB->VALORREA
			                  Dbselectarea("TRB")
			                  Dbskip()
			               End
			               If MV_PAR14 == 1
			                  Dbselectarea("TRB2")
			                  If TRB2->(Dbseek(TRB->EMPRESA+TRB->FILIAL+TRB->EMPORI+TRB->FILORI+cNUM+cPLANO))
			                     nOSP += TRB2->VALORPRE
			                     nOSR += TRB2->VALORREA
			                  Endif
			               Endif
			               Dbselectarea("TRB")
			               nBEMP += nOSP
			               nBEMR += nOSR
			            End
			
			            MNTR025IP4(cBEMPAI,nBEMP,nBEMR,cFILIAL,cEMPRESA)
			            nCBEMPAIP += nBEMP //SOMA O CUSTO DO BEM PAI
			            nCBEMPAIR += nBEMR
			
			            //IMPRESSAO DAS O.S DOS FILHOS DA ESTRUTURA*****************************************
			            Dbselectarea("TRB3")
			            If Dbseek(cEMPRESA+cFILIAL+TRB->EMPORI+TRB->FILORI+cBEMPAI)
			
			               LPRIFI := .T.
			               While !Eof() .And. TRB3->BEMPAI == cBEMPAI
									cBEMFILHO := TRB3->CODBEM
									cEMPRESA := TRB3->EMPRESA
									cFILIAL := TRB3->FILIAL
			                  Store 0.00 To nBEMFP,nBEMFR
			                  If LPRIFI
			                     SOMALIN()
			                     SOMALIN()
			                     @ Li,000 PSAY STR0088 //"BENS FILHOS..:"
			                     LPRIFI := .F.
			                  Endif
			                  Dbselectarea("TRB3")
			                  cNUM   := TRB->ORDEM
			                  cPLANO := TRB->PLANO
			                  While !Eof() .And. TRB3->BEMPAI == cBEMPAI .And. TRB3->CODBEM == cBEMFILHO
			                     Store 0.00 To nOSP,nOSR
			                     cNUM   := TRB3->ORDEM
			                     cPLANO := TRB3->PLANO
			                     While !Eof() .And. TRB3->BEMPAI == cBEMPAI .And. ;
			                        TRB3->CODBEM == cBEMFILHO .And. TRB3->ORDEM == cNUM .And. ;
			                        TRB3->PLANO  == cPLANO
			
			                        INCREGUA()
			                        nOSP += TRB3->VALORPRE
			                        nOSR += TRB3->VALORREA
			
			                        Dbselectarea("TRB3")
			                        Dbskip()
			                     End
			                     If MV_PAR14 == 1
			                        Dbselectarea("TRB2")
			                        If TRB2->(Dbseek(TRB->EMPRESA+TRB->FILIAL+TRB->EMPORI+TRB->FILORI+cNUM+cPLANO))
			                           nOSP += TRB2->VALORPRE
			                           nOSR += TRB2->VALORREA
			                        Endif
			                     Endif
			                     Dbselectarea("TRB3")
			                     nBEMFP += nOSP //SOMA O CUSTO DO BEM FILHO
			                     nBEMFR += nOSR
			                  End
			
			                  MNTR025IP4(cBEMFILHO,nBEMFP,nBEMFR,cFILIAL,cEMPRESA)
			                  nCBEMPAIP += nBEMFP //SOMA O CUSTO DO BEM PAI
			                  nCBEMPAIR += nBEMFR
			               End
			            Endif
			            SOMALIN()
			            SOMALIN()
			            MNTR025IP5(STR0083,nCBEMPAIP,nCBEMPAIR) //"TOTAL DO PAI"
			            nCUSTP += nCBEMPAIP
			            nCUSTR += nCBEMPAIR
			
			            Dbselectarea("TRB")
			         End
			         Dbselectarea("TRB")
			         
					End
					
		         MNTR025IP5(STR0092,nCUSTP,nCUSTR) //"TOTAL DO CENTRO CUSTO"
		         nFILP += nCUSTP
		         nFILR += nCUSTR
		      End
	         Dbselectarea("TRB")
	
	         MNTR025IP5(STR0089,nFILP,nFILR) //"TOTAL DA FILIAL"
	         nEMPP += nFILP
	         nEMPR += nFILR
			End
   	   Dbselectarea("TRB")
	
	      MNTR025IP5(STR0093,nEMPP,nEMPR) //"TOTAL DA EMPRESA"
	      nTOTP += nEMPP
	      nTOTR += nEMPR
		End

      If nTOTP > 0 .Or. nTOTR > 0
         MNTR025IP5(STR0094,nTOTP,nTOTR) //"TOTAL GERAL   "
      Endif
   Else //NAO CONSIDERANDO CUSTO DA ESTRUTURA
       Dbselectarea("TRB")
       Dbsetorder(1)
       Dbgotop()
       SETREGUA(LASTREC())
       Store 0.00 To nTOTP,nTOTR

       While !Eof()

			 cEMPRESA := TRB->EMPRESA
			 
			 Store 0.00 To nEMPP,nEMPR,nHEMP,nHEMPR
			 dbSelectArea("TRB")
			 While TRB->EMPRESA == cEMPRESA
			 
      	    cFILIAL := TRB->FILIAL
		       Store 0.00 To nFILP,nFILR,nHFILP,nHFILR
	          dbSelectArea("TRB")
	          While TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL
          
					 cCCUSTO := TRB->CCUSTO
		          Li := 100
		          SOMALIN()
		          Store 0.00 To nCUSTP,nCUSTR
		          Dbselectarea("TRB")
			       While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL .And. TRB->CCUSTO == cCCUSTO
		          
						 MNTR025ORI(If(Empty(TRB->EMPORI),TRB->EMPRESA,TRB->EMPORI),If(Empty(TRB->FILORI),TRB->FILIAL,TRB->FILORI))
			    		 cEMPORI := TRB->EMPORI
			    		 
				       Dbselectarea("TRB")
				       While !Eof() .And. TRB->EMPRESA == cEMPRESA .And. TRB->FILIAL == cFILIAL .And.;
				       		  TRB->CCUSTO == cCCUSTO .And. TRB->EMPORI == cEMPORI
						
			             cCODBEM := TRB->CODBEM
			             Store 0.00 To nBEMP,nBEMR
			             While !Eof() .And. TRB->CCUSTO == cCCUSTO .And. TRB->CODBEM == cCODBEM
			                Store 0.00 To nOSP,nOSR
			                cNUM   := TRB->ORDEM
			                cPLANO := TRB->PLANO
			                While !Eof() .And. TRB->CCUSTO == cCCUSTO .And. ;
			                   TRB->CODBEM == cCODBEM .And. TRB->ORDEM == cNUM .And. ;
			                   TRB->PLANO  == cPLANO
			
			                   INCREGUA()
			                   nOSP += TRB->VALORPRE
			                   nOSR += TRB->VALORREA
			                   Dbselectarea("TRB")
			                   Dbskip()
			                End
			                If MV_PAR14 == 1
			                   Dbselectarea("TRB2")
			                   If TRB2->(Dbseek(TRB->EMPRESA+TRB->FILIAL+TRB->EMPORI+TRB->FILORI+cNUM+cPLANO))
			                      nOSP += TRB2->VALORPRE
			                      nOSR += TRB2->VALORREA
			                   Endif
			                Endif
			                Dbselectarea("TRB")
			                nBEMP += nOSP
			                nBEMR += nOSR
			             End
			
			             MNTR025IP4(cCODBEM,nBEMP,nBEMR,cFILIAL,cEMPRESA)
			             nCUSTP += nBEMP
			             nCUSTR += nBEMR
			             
						End
						
		          End
		          If nCUSTP > 0 .Or. nCUSTR > 0
		             SOMALIN()
		             SOMALIN()
		             MNTR025IP5(STR0092,nCUSTP,nCUSTR) //"TOTAL DO CENTRO CUSTO"
		             nFILP += nCUSTP
		             nFILR += nCUSTR
		          Endif
		       End
	          If nFILP > 0 .Or. nFILR > 0
	             SOMALIN()
	             SOMALIN()
	             MNTR025IP5(STR0089,nFILP,nFILR) //"TOTAL DA FILIAL"
	             nEMPP += nFILP
	             nEMPR += nFILR
	          Endif
	       End
          If nEMPP > 0 .Or. nEMPR > 0
             SOMALIN()
             SOMALIN()
             MNTR025IP5(STR0093,nEMPP,nEMPR) //"TOTAL DA EMPRESA"
             nTOTP += nEMPP
             nTOTR += nEMPR
          Endif
       End
       If nTOTP > 0 .Or. nTOTR > 0
          SOMALIN()
          SOMALIN()
          MNTR025IP5(STR0094,nTOTP,nTOTR) //"TOTAL GERAL   "
       Endif
   Endif
Endif
RODA(nCNTIMPR,cRODATXT,TAMANHO)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga arquivo de Trabalho                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Dbselectarea("TRB")
USE   
FErase(cTRB1 + GetDbExtension())
FErase(cIDX1 + OrdBagExt())
FErase(cIDX2 + OrdBagExt())  

Dbselectarea("TRB2")
USE
FErase(cTRB2 + GetDbExtension())
FErase(cInd1TRB2 + OrdBagExt())

Dbselectarea("TRB3")
USE                 
FErase(cTRB3 + GetDbExtension())
FErase(cInd1TRB3 + OrdBagExt())

Dbselectarea("TRB4")
USE             
FErase(cTRB4 + GetDbExtension())
FErase(cInd1TRB4 + OrdBagExt())

RETINDEX("ST9")
SET FILTER TO
SET DEVICE TO SCREEN
If aRETURN[5] = 1
   SET PRINTER TO
   dbCommitAll()
   OURSPOOL(WNREL)
Endif
MS_FLUSH()
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ SOMALIN  ³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Incrementa Linha e Controla Salto de Pagina                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR025                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function SOMALIN()
Li++
If Li > 58
   CABEC(TITULO,CABEC1,CABEC2,NOMEPROG,TAMANHO,nTIPO)
   @Li,000 PSAY REPLICATE("*",132+nTamPro)
   SOMALIN()
	@LI,000 PSAY STR0069 //"Empresa.:"
   @LI,015 PSAY Alltrim(cEMPRESA) +" "+ AllTrim(NGSEEKSM0(cEMPRESA,{"M0_NOMECOM"})[1])
	@LI,050 PSAY STR0070 //"Filial..:"
   @LI,065 PSAY Alltrim(cFILIAL) +" "+ AllTrim(NGSEEKSM0(cEMPRESA+cFILIAL,{"M0_NOME"})[1])
   SOMALIN()
   @LI,000 PSAY STR0071 //"Centro Custo.:"
   NGPrepTBL({{"SI3",01}},cEMPRESA)
   @LI,015 PSAY Alltrim(cCCUSTO) +" "+ NGSEEK('SI3',cCCUSTO,1,'I3_DESC',cFILIAL,cEMPRESA)
   NGPrepTBL({{"SI3",01}},SM0->M0_CODIGO)
   SOMALIN()
   @Li,000 PSAY REPLICATE("*",132+nTamPro)
   SOMALIN()
   If MV_PAR16 = 1
      @Li,000 PSAY STR0072+Space(nTamPro)+STR0073 //"Tipo Codigo Insumo   "###"Nome Insumo"
      @Li,047+nTamPro PSAY STR0074 //"........Previsto.........     ........Realizado........"
      SOMALIN()
      @Li,047+nTamPro PSAY STR0075 //"Quantidade Un.      Custo     Quantidade Un.      Custo      Diferença         Var.%"
   Else
      @Li,000 PSAY "Bem              Descricao                                 Custo Previsto   Custo Realizado         Diferenca            Var. %" //STR0076 
   Endif
   SOMALIN()
   @Li,000 PSAY REPLICATE("*",132+nTamPro)
   Li := prow() + 1
   Dbselectarea("TRB")
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGCUST1STJ³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Calcula o Custo da O.S do arquivo STJ                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function NGCUST1STJ(cEMP,cFIL)

NGPrepTBL({{"STL",01}},cEMP)
cFilSTL := NGTROCAFILI("STL",cFIL,cEMP)
Dbseek(cFilSTL+STJ->TJ_ORDEM+STJ->TJ_PLANO)
While !Eof() .And. STL->TL_FILIAL == cFilSTL .And.;
   STL->TL_ORDEM == STJ->TJ_ORDEM .And. STL->TL_PLANO == STJ->TJ_PLANO

   //Calcula o custo do Insumo
   NGPrepTBL({{"ST1",01},{"SD3",01},{"SB1",01},{"SB2",01},{"ST2",01},{"ST0",01},{"TPO",01},{"SH4",01},{"SH7",01}},cEMP)
   MNTA901STL(cEMP,cFIL)
   NGPrepTBL({{"ST1",01},{"SD3",01},{"SB1",01},{"SB2",01},{"ST2",01},{"ST0",01},{"TPO",01},{"SH4",01},{"SH7",01}},SM0->M0_CODIGO)
   	
   Dbselectarea("STL")
   If MV_PAR09 != 1
      If &(cCONDSTL)
         Dbselectarea("STL")
         Dbskip()
         Loop
      Endif
   Endif

   If !NGTRDTINSU(MV_PAR18,MV_PAR11,MV_PAR12,STL->TL_DTINICI)
      dbSkip()
      Loop
   Endif

   MNTR025AUX(stl->tl_tiporeg,stl->tl_codigo,If(NGCADICBASE('TL_PCTHREX','A','STL',.F.),STL->TL_PCTHREX,VAL(STL->TL_HREXTRA)))
   //Verifica o Tipo do Insumo
   MNTR025TIN(STL->TL_TIPOREG,STL->TL_CODIGO,cEMP,cFIL)
   DbselectArea("STJ")
   DbSetOrder(STJ->(INDEXORD()))
   cOBSERVA := If(FieldPos('TJ_MMSYP') > 0,NGMEMOSYP(STJ->TJ_MMSYP,cFIL,cEMP),If(FieldPos('TJ_OBSERVA')>0,STJ->TJ_OBSERVA," "))

   NGPrepTBL({{"ST1",01},{"SH7",01}},cEMP)
   vVETHORAS := NGTQUATINS(STL->TL_CODIGO,STL->TL_TIPOREG,STL->TL_USACALE,;
                           STL->TL_QUANTID,STL->TL_TIPOHOR,STL->TL_DTINICI,;
                           STL->TL_HOINICI,STL->TL_DTFIM,STL->TL_HOFIM,STL->TL_UNIDADE,cEMP,cFIL)
   NGPrepTBL({{"ST1",01},{"SH7",01}},SM0->M0_CODIGO)
   
   nQTDHORAS := vVETHORAS[1]

   MNTR025TRB(STJ->TJ_CCUSTO,STJ->TJ_CODBEM,STJ->TJ_ORDEM,STJ->TJ_PLANO,;
              STJ->TJ_CENTRAB,STJ->TJ_SERVICO,cTIPOREG,cCODPROD,cNOME,;
              STL->TL_REPFIM,cOBSERVA,STJ->TJ_DTORIGI,STL->TL_CUSTO,;
              nEXTRA,nQTDHORAS,STL->TL_UNIDADE,'STJ',;
              Val(STL->TL_SEQRELA),cEMP,cFIL,STJ->TJ_EMPORIG,STJ->TJ_FILORIG)
   Dbselectarea("STL")
   Dbskip()
End
dbSelectArea("ST9")
Dbseek(cFilST9+STJ->TJ_CODBEM)
If !EMPTY(ST9->T9_CUSTOHO)
   If MV_PAR14 == 1
      MNTR025PAR(STJ->TJ_CODBEM,STJ->TJ_SERVICO,STJ->TJ_SEQRELA,;
                 STJ->TJ_ORDEM,STJ->TJ_PLANO,STJ->TJ_DTPPINI,STJ->TJ_HOPPINI,;
                 STJ->TJ_DTMPINI,STJ->TJ_HOMPINI,STJ->TJ_DTPPFIM,;
                 STJ->TJ_HOPPFIM,STJ->TJ_DTMPFIM,STJ->TJ_HOMPFIM,;
                 STJ->TJ_DTPRINI,STJ->TJ_HOPRINI,STJ->TJ_DTMRINI,;
                 STJ->TJ_HOMRINI,STJ->TJ_DTPRFIM,STJ->TJ_HOPRFIM,;
                 STJ->TJ_DTMRFIM,STJ->TJ_HOMRFIM,'STJ',cEMP,cFIL,STJ->TJ_EMPORIG,STJ->TJ_FILORIG)
   Endif
Endif
NGPrepTBL({{"STL",01}},SM0->M0_CODIGO)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGCUST2STJ³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Calcula o Custo da O.S do arquivo STJ  dos Filhos da Estr.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function NGCUST2STJ(aEstrutura,nBEMPAI,cCCUSTOSTJ,cCENTRA,cEMP,cFIL)
Local i := 0
cCENTRTJ  := cCENTRA
cCONDSTJ2 := 'stj->tj_centrab = cCENTRTJ'
cCONDSTJ2 += ' .And. (stj->tj_servico >= MV_PAR07 .And. stj->tj_servico <= MV_PAR08)'
lPRI      := .T.

For i := 1 to len(aEstrutura)    
	NGPrepTBL({{"STJ",13}},cEMP)
	cFilSTJ := NGTROCAFILI("STJ",cFIL,cEMP)
   Dbseek(cFilSTJ+"B"+aEstrutura[i][1]+cCCUSTOSTJ)
   SETREGUA(LASTREC())
   While !Eof() .And. STJ->TJ_FILIAL == cFilSTJ                      .And.;
      STJ->TJ_TIPOOS $ "BM" .And. STJ->TJ_CODBEM == aEstrutura[i][1] .And.;
      STJ->TJ_CCUSTO == cCCUSTOSTJ

      INCREGUA()
      If &(cCONDSTJ2)
         If !NGTRCSTJOS(aEstrutura[i][3],aEstrutura[i][4],MV_PAR10,MV_PAR18,;
                        STJ->TJ_SITUACA,STJ->TJ_TERMINO,STJ->TJ_DTMRINI,;
                        STJ->TJ_DTMPINI)
            DbSkip()
            Loop
         EndIf

         Dbselectarea("TRB4")
         If !Dbseek(cEMP+cFilSTJ+STJ->TJ_EMPORIG+STJ->TJ_FILORIG+STJ->TJ_CODBEM+STJ->TJ_ORDEM+STJ->TJ_PLANO)
				NGPrepTBL({{"STL",01}},cEMP)
				cFilSTL := NGTROCAFILI("STL",cFIL,cEMP)
            Dbseek(cFilSTL+STJ->TJ_ORDEM+STJ->TJ_PLANO)
            While !Eof() .And. STL->TL_FILIAL == cFilSTL .And.;
               STL->TL_ORDEM == STJ->TJ_ORDEM .And. STL->TL_PLANO == STJ->TJ_PLANO

               //Calcula o custo do Insumo
				   NGPrepTBL({{"ST1",01},{"SD3",01},{"SB1",01},{"SB2",01},{"ST2",01},{"ST0",01},{"TPO",01},{"SH4",01},{"SH7",01}},cEMP)
				   MNTA901STL(cEMP,cFIL)
				   NGPrepTBL({{"ST1",01},{"SD3",01},{"SB1",01},{"SB2",01},{"ST2",01},{"ST0",01},{"TPO",01},{"SH4",01},{"SH7",01}},SM0->M0_CODIGO)
				   
               Dbselectarea("STL")
               If MV_PAR09 != 1
                  If &(cCONDSTL)
                     Dbselectarea("STL")
                     Dbskip()
                     Loop
                  Endif
               Endif

               If !NGTRDTINSU(MV_PAR18,MV_PAR11,MV_PAR12,STL->TL_DTINICI)
                  dbSkip()
                  Loop
               Endif

               If lPRI
                  MNTA025TRL(STJ->TJ_CCUSTO,STJ->TJ_CENTRAB,nBEMPAI,cEMP,cFIL,STJ->TJ_EMPORIG+STJ->TJ_FILORIG)
                  lPRI := .F.
               Endif

               MNTR025AUX(stl->tl_tiporeg,stl->tl_codigo,If(NGCADICBASE('TL_PCTHREX','A','STL',.F.),STL->TL_PCTHREX,VAL(STL->TL_HREXTRA)))
               //Verifica o Tipo do Insumo
				   MNTR025TIN(STL->TL_TIPOREG,STL->TL_CODIGO,cEMP,cFIL)
				   
               DbselectArea("STJ")
               DbSetOrder(STJ->(INDEXORD()))
               cOBSERVA := If(FieldPos('TJ_MMSYP') > 0,NGMEMOSYP(STJ->TJ_MMSYP,cFIL,cEMP),If(FieldPos('TJ_OBSERVA')>0,STJ->TJ_OBSERVA," "))

					NGPrepTBL({{"ST1",01},{"SH7",01}},cEMP)
               vVETHORAS := NGTQUATINS(STL->TL_CODIGO,STL->TL_TIPOREG,STL->TL_USACALE,;
                                       STL->TL_QUANTID,STL->TL_TIPOHOR,STL->TL_DTINICI,;
                                       STL->TL_HOINICI,STL->TL_DTFIM,STL->TL_HOFIM,STL->TL_UNIDADE,cEMP,cFIL)
					NGPrepTBL({{"ST1",01},{"SH7",01}},SM0->M0_CODIGO)
					
               nQTDHORAS := vVETHORAS[1]

               MNTR025TR3(nBEMPAI,STJ->TJ_CODBEM,STJ->TJ_ORDEM,STJ->TJ_PLANO,cTIPOREG,;
                          cCODPROD,STJ->TJ_SERVICO,cNOME,STL->TL_REPFIM,cOBSERVA,;
                          STJ->TJ_DTORIGI,STL->TL_CUSTO,nQTDHORAS,STL->TL_UNIDADE,;
                          'STJ',Val(STL->TL_SEQRELA),cEMP,cFIL,STJ->TJ_EMPORIG,STJ->TJ_FILORIG)
               Dbselectarea("STL")
               Dbskip()
            End

            Dbselectarea("ST9")
            Dbsetorder(01)
            Dbseek(cFilST9+STJ->TJ_CODBEM)
            If !EMPTY(ST9->T9_CUSTOHO)

               If MV_PAR14 == 1
                  MNTR025PAR(STJ->TJ_CODBEM,STJ->TJ_SERVICO,STJ->TJ_SEQRELA,;
                             STJ->TJ_ORDEM,STJ->TJ_PLANO,STJ->TJ_DTPPINI,STJ->TJ_HOPPINI,;
                             STJ->TJ_DTMPINI,STJ->TJ_HOMPINI,STJ->TJ_DTPPFIM,STJ->TJ_HOPPFIM,;
                             STJ->TJ_DTMPFIM,STJ->TJ_HOMPFIM,STJ->TJ_DTPRINI,STJ->TJ_HOPRINI,;
                             STJ->TJ_DTMRINI,STJ->TJ_HOMRINI,STJ->TJ_DTPRFIM,STJ->TJ_HOPRFIM,;
                             STJ->TJ_DTMRFIM,STJ->TJ_HOMRFIM,'STJ',cEMP,cFIL,STJ->TJ_EMPORIG,STJ->TJ_FILORIG)
               Endif
            Endif
         Endif
      Endif
      Dbselectarea("STJ")
      Dbskip()
   End
	NGPrepTBL({{"STJ"},{"STL"}},SM0->M0_CODIGO)
Next i
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGCUST3STJ³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Calcula o Custo da O.S do PAI DA ESTRUTURA(STJ)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function NGCUST3STJ(nBEMPAI,cCCUSTO3,cTRAB3,cEMP,cFIL)
cTRABA3   := cTRAB3
cCONDSTJ3 := 'STJ->TJ_CENTRAB = cTRABA3'
cCONDSTJ3 += ' .And. (STJ->TJ_SERVICO >= MV_PAR07 .And. STJ->TJ_SERVICO <= MV_PAR08)'

NGPrepTBL({{"STJ",13}},cEMP)
cFilSTJ := NGTROCAFILI("STJ",cFIL,cEMP)

Dbseek(cFilSTJ+"B"+nBEMPAI+cCCUSTO3)
SETREGUA(LASTREC())
While !Eof() .And. STJ->TJ_FILIAL == cFilSTJ             .And.;
   STJ->TJ_TIPOOS $ "BM" .And. STJ->TJ_CODBEM == nBEMPAI .And.;
   STJ->TJ_CCUSTO == cCCUSTO3
   INCREGUA()
   If &(cCONDSTJ3)
      If !NGTRCSTJOS(MV_PAR11,MV_PAR12,MV_PAR10,MV_PAR18,STJ->TJ_SITUACA,;
                     STJ->TJ_TERMINO,STJ->TJ_DTMRINI,STJ->TJ_DTMPINI)
         DbSkip()
         Loop
      EndIf
      Dbselectarea("TRB4")
      If !Dbseek(cEMP+cFilSTJ+STJ->TJ_EMPORIG+STJ->TJ_FILORIG+STJ->TJ_CODBEM+STJ->TJ_ORDEM+STJ->TJ_PLANO)
         //Calcula o Custo da O.S do Pai da Estrutura
         NGCUST1STJ(cEMP,cFIL)
      Endif
   Endif
   Dbselectarea("STJ")
   Dbskip()
End
NGPrepTBL({{"STJ",13}},SM0->M0_CODIGO)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGCUST1STS³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Calcula o Custo da O.S do arquivo STS                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function NGCUST1STS(cEMP,cFIL)

NGPrepTBL({{"STT",01}},cEMP)
cFilSTT := NGTROCAFILI("STT",cFIL,cEMP)
Dbseek(cFilSTT+STS->TS_ORDEM+STS->TS_PLANO)
While !Eof() .And. STT->TT_FILIAL == cFilSTT .And.;
   STT->TT_ORDEM == STS->TS_ORDEM .And. STT->TT_PLANO == STS->TS_PLANO

   //Calcula o custo do Insumo
   NGPrepTBL({{"ST1",01},{"SD3",01},{"SB1",01},{"SB2",01},{"ST2",01},{"ST0",01},{"TPO",01},{"SH4",01},{"SH7",01}},cEMP)
   MNTA901STT(cEMP,cFIL)
   NGPrepTBL({{"ST1",01},{"SD3",01},{"SB1",01},{"SB2",01},{"ST2",01},{"ST0",01},{"TPO",01},{"SH4",01},{"SH7",01}},SM0->M0_CODIGO)
   Dbselectarea("STT")
   If MV_PAR09 != 1
      If &(cCONDSTT)
         Dbselectarea("STT")
         Dbskip()
         Loop
      Endif
   Endif

   If !NGTRDTINSU(MV_PAR18,MV_PAR11,MV_PAR12,STT->TT_DTINICI)
      dbSkip()
      Loop
   Endif

   MNTR025AUX(stt->tt_tiporeg,stt->tt_codigo,If(NGCADICBASE('TT_PCTHREX','A','STT',.F.),STT->TT_PCTHREX,VAL(STT->TT_HREXTRA)))
   //Verifica o Tipo do Insumo
   MNTR025TIN(STT->TT_TIPOREG,STT->TT_CODIGO,cEMP,cFIL)
   DbselectArea("STS")
   DbSetOrder(STS->(INDEXORD()))
   cOBSERVA := If(FieldPos('TS_MMSYP') > 0,NGMEMOSYP(STS->TS_MMSYP,cFIL,cEMP),If(FieldPos('TS_OBSERVA')>0,STS->TS_OBSERVA," "))
	
	NGPrepTBL({{"ST1",01},{"SH7",01}},cEMP)
   vVETHORAS := NGTQUATINS(STT->TT_CODIGO,STT->TT_TIPOREG,STT->TT_USACALE,;
                           STT->TT_QUANTID,STT->TT_TIPOHOR,STT->TT_DTINICI,;
                           STT->TT_HOINICI,STT->TT_DTFIM,STT->TT_HOFIM,STT->TT_UNIDADE,cEMP,cFIL)
	NGPrepTBL({{"ST1",01},{"SH7",01}},SM0->M0_CODIGO)
	
   nQTDHORAS := vVETHORAS[1]

   MNTR025TRB(STS->TS_CCUSTO,STS->TS_CODBEM,STS->TS_ORDEM,STS->TS_PLANO,;
              STS->TS_CENTRAB,STS->TS_SERVICO,cTIPOREG,cCODPROD,cNOME,;
              STT->TT_REPFIM,cOBSERVA,STS->TS_DTORIGI,STT->TT_CUSTO,;
              nEXTRA,nQTDHORAS,STT->TT_UNIDADE,'STS',;
              Val(STT->TT_SEQRELA),cEMP,cFIL,STT->TS_EMPORIG,STT->TS_FILORIG)
   Dbselectarea("STT")
   Dbskip()
End
Dbselectarea("ST9")
If !EMPTY(ST9->T9_CUSTOHO)
   If MV_PAR14 == 1
      MNTR025PAR(STS->TS_CODBEM,STS->TS_SERVICO,STS->TS_SEQRELA,;
                 STS->TS_ORDEM,STS->TS_PLANO,STS->TS_DTPPINI,STS->TS_HOPPINI,;
                 STS->TS_DTMPINI,STS->TS_HOMPINI,STS->TS_DTPPFIM,STS->TS_HOPPFIM,;
                 STS->TS_DTMPFIM,STS->TS_HOMPFIM,STS->TS_DTPRINI,STS->TS_HOPRINI,;
                 STS->TS_DTMRINI,STS->TS_HOMRINI,STS->TS_DTPRFIM,STS->TS_HOPRFIM,;
                 STS->TS_DTMRFIM,STS->TS_HOMRFIM,'STS',cEMP,cFIL,STS->TS_EMPORIG,STS->TS_FILORIG)
   Endif
Endif
NGPrepTBL({{"STT",01}},SM0->M0_CODIGO)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGCUST2STS³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Calcula o Custo da O.S do arquivo STS  dos Filhos da Estr.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function  NGCUST2STS(aEstrutura,nBEMPAI,cCCUSTOSTS,cCENTRA,cEMP,cFIL)
Local i := 0
cCENTRTS  := cCENTRA
cCONDSTS2 := 'sts->ts_situaca = "L" .And. sts->ts_termino = "S" .And. sts->ts_centrab = cCENTRTS'
cCONDSTS2 += ' .And. (sts->ts_servico >= MV_PAR07 .And. sts->ts_servico <= MV_PAR08)'
lPRI := .T.

For i := 1 to len(aEstrutura)
   NGPrepTBL({{"STS",09}},cEMP)
   cFilSTS := NGTROCAFILI("STS",cFIL,cEMP)
   Dbseek(cFilSTS+"B"+aEstrutura[i][1]+cCCUSTOSTS)
   SETREGUA(LASTREC())
   While !Eof() .And. STS->TS_FILIAL == cFilSTS                      .And.;
      STS->TS_TIPOOS $ "BM" .And. STS->TS_CODBEM == aEstrutura[i][1] .And.;
      STS->TS_CCUSTO == cCCUSTOSTS

      INCREGUA()

      If &(cCONDSTS2)
         If !NGTRCSTSOS(aEstrutura[i][3],aEstrutura[i][4],MV_PAR18,;
                        STS->TS_SITUACA,STS->TS_TERMINO,STS->TS_DTMRINI)
            DbSkip()
            Loop
         EndIf

         Dbselectarea("TRB4")
         If !Dbseek(cEmp+cFilSTS+STS->TS_EMPORIG+STS->TS_FILORIG+STS->TS_CODBEM+STS->TS_ORDEM+STS->TS_PLANO)
            
				NGPrepTBL({{"STT",01}},cEMP)
				cFilSTT := NGTROCAFILI("STT",cFIL,cEMP)
            Dbseek(cFilSTT+STS->TS_ORDEM+STS->TS_PLANO)
            While !Eof() .And. STT->TT_FILIAL == cFilSTT .And.;
               STT->TT_ORDEM == STS->TS_ORDEM .And. STT->TT_PLANO == STS->TS_PLANO

               //Calcula o custo do Insumo
				   NGPrepTBL({{"ST1",01},{"SD3",01},{"SB1",01},{"SB2",01},{"ST2",01},{"ST0",01},{"TPO",01},{"SH4",01},{"SH7",01}},aEMPFIL[nX,1])
				   MNTA901STT(cEMP,cFIL)
				   NGPrepTBL({{"ST1",01},{"SD3",01},{"SB1",01},{"SB2",01},{"ST2",01},{"ST0",01},{"TPO",01},{"SH4",01},{"SH7",01}},SM0->M0_CODIGO)
               Dbselectarea("STT")
               If MV_PAR09 != 1
                  If &(cCONDSTT)
                      Dbselectarea("STT")
                      Dbskip()
                      Loop
                  Endif
               Endif

               If !NGTRDTINSU(MV_PAR18,MV_PAR11,MV_PAR12,STT->TT_DTINICI)
                  dbSkip()
                  Loop
               Endif

               If lPRI
                  MNTA025TRL(STS->TS_CCUSTO,STS->TS_CENTRAB,nBEMPAI,cEMP,cFIL,STS->TS_EMPORIG+STJ->TS_FILORIG)
                  lPRI := .F.
               Endif

				   MNTR025AUX(stt->tt_tiporeg,stt->tt_codigo,If(NGCADICBASE('TT_PCTHREX','A','STT',.F.),STT->TT_PCTHREX,VAL(STT->TT_HREXTRA)))
               //Verifica o Tipo de Insumo
               MNTR025TIN(STT->TT_TIPOREG,STT->TT_CODIGO,cEMP,cFIL)
               DbselectArea("STS")
               DbSetOrder(STS->(INDEXORD()))
               cOBSERVA := If(FieldPos('TS_MMSYP') > 0,NGMEMOSYP(STS->TS_MMSYP,cFIL,cEMP),If(FieldPos('TS_OBSERVA')>0,STS->TS_OBSERVA," "))

               vVETHORAS := NGTQUATINS(STT->TT_CODIGO,STT->TT_TIPOREG,STT->TT_USACALE,;
                                       STT->TT_QUANTID,STT->TT_TIPOHOR,STT->TT_DTINICI,;
                                       STT->TT_HOINICI,STT->TT_DTFIM,STT->TT_HOFIM,STT->TT_UNIDADE,cEMP,cFIL)
               nQTDHORAS := vVETHORAS[1]

               MNTR025TR3(nBEMPAI,STS->TS_CODBEM,STS->TS_ORDEM,STS->TS_PLANO,cTIPOREG,;
                          cCODPROD,STS->TS_SERVICO,cNOME,STT->TT_REPFIM,cOBSERVA,;
                          STS->TS_DTORIGI,STT->TT_CUSTO,nQTDHORAS,STT->TT_UNIDADE,;
                          'STS',Val(STT->TT_SEQRELA),cEMP,cFIL,STS->TS_EMPORIG,STS->TS_FILORIG)
               Dbselectarea("STT")
               Dbskip()
            End
            Dbselectarea("ST9")
            Dbsetorder(01)
            Dbseek(cFilST9+STS->TS_CODBEM)
            If !EMPTY(ST9->T9_CUSTOHO)

               If MV_PAR14 == 1
                  MNTR025PAR(STS->TS_CODBEM,STS->TS_SERVICO,STS->TS_SEQRELA,;
                             STS->TS_ORDEM,STS->TS_PLANO,STS->TS_DTPPINI,STS->TS_HOPPINI,;
                             STS->TS_DTMPINI,STS->TS_HOMPINI,STS->TS_DTPPFIM,STS->TS_HOPPFIM,;
                             STS->TS_DTMPFIM,STS->TS_HOMPFIM,STS->TS_DTPRINI,STS->TS_HOPRINI,;
                             STS->TS_DTMRINI,STS->TS_HOMRINI,STS->TS_DTPRFIM,STS->TS_HOPRFIM,;
                             STS->TS_DTMRFIM,STS->TS_HOMRFIM,'STS',STS->TS_EMPORIG,STS->TS_FILORIG)
               Endif
            Endif
         Endif
      Endif
      Dbselectarea("STS")
      Dbskip()
   End
	NGPrepTBL({{"STS"},{"STT"}},SM0->M0_CODIGO)   
Next i

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGCUST3STS³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Calcula o Custo da O.S do PAI DA ESTRUTURA(STS)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function NGCUST3STS(nBEMPAI,cCCUSTO3,cTRAB3,cEMP,cFIL)
cTRABA3 := cTRAB3
cCONDSTS3 := 'STS->TS_SITUACA = "L" .And. STS->TS_TERMINO = "S" .And. STS->TS_CENTRAB = cTRABA3'
cCONDSTS3 += ' .And. (STS->TS_SERVICO >= MV_PAR07 .And. STS->TS_SERVICO <= MV_PAR08)'

NGPrepTBL({{"STS",09}},cEMP)
cFilSTS := NGTROCAFILI("STS",cFIL,cEMP)

Dbseek(cFilSTS+"B"+nBEMPAI+cCCUSTO3)
SETREGUA(LASTREC())
While !Eof() .And. STS->TS_FILIAL == cFilSTS            .And.;
   STS->TS_TIPOOS $ "BM" .And. STS->TS_CODBEM == nBEMPAI .And.;
   STS->TS_CCUSTO == cCCUSTO3

   INCREGUA()
   If &(cCONDSTS3)
      If !NGTRCSTSOS(MV_PAR11,MV_PAR12,MV_PAR18,STS->TS_SITUACA,;
                     STS->TS_TERMINO,STS->TS_DTMRINI)
         DbSkip()
         Loop
      EndIf
      Dbselectarea("TRB4")
      If !Dbseek(cEMP+cFIL+STS->TS_EMPORIG+STS->TS_FILORIG+STS->TS_CODBEM+STS->TS_ORDEM+STS->TS_PLANO)
         //Calcula o Custo da O.S do Pai da Estrutura
         NGCUST1STS(cEMP,cFIL)
      Endif
   Endif
   Dbselectarea("STS")
   Dbskip()
End
NGPrepTBL({{"STS",09}},SM0->M0_CODIGO)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025TRB³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Grava arquivo temporario (TRB)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025TRB(cCUST,cBEM,cOROS,cPLANO,cCTRAB,cSERV,cTIP,cCODPR,;
                cNOM,cREPF,cOBSM,dDTORI,nCUST,nEXTRA,nQTD,cUNID,cARQ,nSEQREL,cEMP,cFIL,cEMPORI,cFILORI)
Dbselectarea("TRB")
Dbsetorder(1)
If !TRB->(Dbseek(cEMP+cFIL+cCUST+cEMPORI+cFILORI+cBEM+cOROS+cPLANO+cTIP+cCODPR))
   TRB->(DbAppend())
   TRB->EMPRESA := cEMP
	TRB->FILIAL  := NGTROCAFILI("STJ",cFIL,cEMP)
   TRB->PLANO   := cPLANO
   TRB->CCUSTO  := cCUST
   TRB->CTRAB   := cCTRAB
   TRB->CODBEM  := cBEM
   TRB->SERVICO := cSERV
   TRB->ORDEM   := cOROS
   TRB->TIPOREG := cTIP
   TRB->PRODUTO := cCODPR
   TRB->NOMPROD := cNOM
   TRB->TERMINO := cREPF
   TRB->ARQUIVO := If(!Empty(cOBSM),cARQ,Space(Len(TRB->ARQUIVO)))
   TRB->ORIGI   := dDTORI
   TRB->EMPORI  := cEMPORI
   TRB->FILORI  := cFILORI
   If MV_PAR17 = 2
      Dbselectarea("TRB4")
      TRB4->(DbAppend())
	   TRB4->EMPRESA := cEMP
		TRB4->FILIAL  := NGTROCAFILI("STJ",cFIL,cEMP)
	   TRB4->EMPORI := cEMPORI
		TRB4->FILORI := cFILORI
      TRB4->CODBEM := cBEM
      TRB4->ORDEM  := cOROS
      TRB4->PLANO  := cPLANO
   Endif
Endif
nCUSTO := If(MV_PAR13 = 1,nCUST * nEXTRA,nCUSTO * nQTD)
If nSEQREL == 0
   TRB->QUANTPRE += nQTD
   TRB->UNIDPRE  := cUNID
   TRB->VALORPRE += nCUSTO
Else
   TRB->QUANTREA += nQTD
   TRB->UNIDREA  := cUNID
   TRB->VALORREA += nCUSTO
Endif
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025TIN³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Verifica o tipo do insumo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MNTR025TIN(cTIP,cCOD,cEMP,cFIL)
Local cCODX := cCOD
If cTIP <> "P"
   If cTIP = "E"
      cCODX := Substr(cCOD,1,3)
   ElseIf cTIP = "T"
      cCODX := Substr(cCOD,1,Len(sa2->a2_cod))
   Else
      cCODX := Substr(cCOD,1,6)
   Endif
Endif

If cTIP == "M"
   cNOMTIPO := "FUN."
   
	NGPrepTBL({{"ST1",01}},cEMP)
	cFilST1 := NGTROCAFILI("ST1",cFIL,cEMP)
	Dbseek(cFilST1+cCODX)
   cNOME  := ST1->T1_NOME
   nCUSTO := (ST1->T1_SALARIO * nEXTRA)
   If MV_PAR15 == 1
      cNOMTIPO := "ESP."
		NGPrepTBL({{"ST2",01}},cEMP)
		cFilST2 := NGTROCAFILI("ST2",cFIL,cEMP)
      If Dbseek(cFilST2+cCODX)
         cTIPOREG := "E"
         cCODPROD := ST2->T2_ESPECIA
			NGPrepTBL({{"ST0",01}},cEMP)
			cFilST0 := NGTROCAFILI("ST0",cFIL,cEMP)
         Dbseek(cFilST0+cCODPROD)
         cNOME  := ST0->T0_NOME
         nCUSTO := If(EMPTY(nCUSTO),ST0->T0_SALARIO,nCUSTO)
         nCUSTO := nCUSTO * nEXTRA
      Endif
   Endif
   
	NGPrepTBL({{"ST1",01},{"ST2",01},{"ST0",01}},SM0->M0_CODIGO)
   
Elseif cTIP == "P"
   cNOMTIPO := "PRO."
	cFilSB1 := NGTROCAFILI("SB1",cFIL,cEMP)
	NGPrepTBL({{"SB1",01}},cEMP)
   Dbseek(cFilSB1+cCODX)
   cNOME  := SB1->B1_DESC
   nCUSTO := SB1->B1_CUSTD
	NGPrepTBL({{"SB1",01}},SM0->M0_CODIGO)
Elseif cTIP == "T"
   cNOMTIPO := "TER."
	NGPrepTBL({{"SA2",01}},cEMP)
	cFilSA2 := NGTROCAFILI("SA2",cFIL,cEMP)
   DbSeek(cFilSA2+cCODX)
   cNOME := SA2->A2_NOME
	NGPrepTBL({{"TPO",01}},cEMP)
	cFilTPO := NGTROCAFILI("TPO",cFIL,cEMP)
   If DbSeek(cFilTPO+cCODX)
      nCUSTO := TPO->TPO_CUSTO
   EndIf
	NGPrepTBL({{"SA2",01},{"TPO",01}},SM0->M0_CODIGO)
Elseif cTIP == "F"
   cNOMTIPO := "FER."
  	NGPrepTBL({{"SH4",01}},cEMP)
	cFilSH4 := NGTROCAFILI("SH4",cFIL,cEMP)
   Dbseek(cFilSH4+cCODX)
   cNOME  := SH4->H4_DESCRI 
   nCUSTO := SH4->H4_CUSTOH
	NGPrepTBL({{"SH4",01}},SM0->M0_CODIGO)
Else
   cNOMTIPO := "ESP."
	NGPrepTBL({{"ST0",01}},cEMP)
	cFilST0 := NGTROCAFILI("ST0",cFIL,cEMP)
   Dbseek(cFilST0+cCODX)
   cNOME  := ST0->T0_NOME
   nCUSTO := ST0->T0_SALARIO
   nCUSTO := nCUSTO * nEXTRA
	NGPrepTBL({{"ST0",01}},SM0->M0_CODIGO)
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025PAR³ Autor ³ Felipe N. Welter      ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Verifica as horas de paradas                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025PAR(cBEM,cSERV,nSEQ,cORDEM,cPLANO,dDTPPINI,cHOPPINI,;
                           dDTMPINI,cHOMPINI,dDTPPFIM,cHOPPFIM,dDTMPFIM,;
                           cHOMPFIM,dDTPRINI,cHOPRINI,dDTMRINI,cHOMRINI,;
                           dDTPRFIM,cHOPRFIM,dDTMRFIM,cHOMRFIM,cARQ,cEMP,cFIL,cEMPORI,cFILORI)
NGPrepTBL({{"STF",01}},cEMP)
cFilSTF := NGTROCAFILI("STF",cFIL,cEMP)
Dbseek(cFilSTF+cBEM+cSERV+nSEQ)
If STF->TF_PARADA == "S" .Or. cPLANO == "000000"
   dINI := If(!EMPTY(dDTPPINI),dDTPPINI,dDTMPINI)
   hINI := If(!EMPTY(dDTPPINI),cHOPPINI,cHOMPINI)
   dFIM := If(!EMPTY(dDTPPFIM),dDTPPFIM,dDTMPFIM)
   hFIM := If(!EMPTY(dDTPPFIM),cHOPPFIM,cHOMPFIM)

   nPRE := NGCALEBEM(dINI,hINI,dFIM,hFIM,cBEM,cFIL,cEMP)
   nPRE := HtoM(nPRE)/60
   nPRE := If(nPRE < 0.00,0.00,nPRE)

   dINI := If(!EMPTY(dDTPRINI),dDTPRINI,dDTMRINI)
   hINI := If(!EMPTY(dDTPRINI),cHOPRINI,cHOMRINI)
   dFIM := If(!EMPTY(dDTPRFIM),dDTPRFIM,dDTMRFIM)
   hFIM := If(!EMPTY(dDTPRFIM),cHOPRFIM,cHOMRFIM)

   nREA    := NGCALEBEM(dINI,hINI,dFIM,hFIM,cBEM,cFIL,cEMP)
   nREA    := HTOM(nREA)/60
   nREA    := If(nREA < 0.00,0.00,nREA)
   lPARADA := .T.

   If cARQ = 'STJ'
      If STJ->(FIELDPOS("TJ_PARADA")) > 0
         If STJ->TJ_PARADA == "N"
            lPARADA := .F.
         Endif
      Endif
   Else
      If STS->(FIELDPOS("TS_PARADA")) > 0
         If STS->TS_PARADA == "N"
            lPARADA := .F.
         Endif
      Endif
   Endif
   If lPARADA
      Dbselectarea("TRB2")
      If !Dbseek(cEMP+cFIL+TRB->EMPORI+TRB->FILORI+cORDEM+cPLANO)
         DbAppend()
         TRB2->EMPRESA := cEMP
         TRB2->FILIAL  := NGTROCAFILI("STJ",cFIL,cEMP)
         TRB2->ORDEM := cORDEM
         TRB2->PLANO := cPLANO
         TRB2->EMPORI := cEMPORI
         TRB2->FILORI  := cFILORI
      Endif
      TRB2->QUANTPRE += nPRE
      TRB2->QUANTREA += nREA
      TRB2->VALORPRE += (nPRE * ST9->T9_CUSTOHO)
      TRB2->VALORREA += (nREA * ST9->T9_CUSTOHO)
   Endif
Endif
NGPrepTBL({{"STF",01}},SM0->M0_CODIGO)
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025TRL³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Grava arquivo temporario (TRB)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTA025TRL(cvCUS,cvCENT,cBEMPAI,cEMP,cFIL,cEMPORI,cFILORI)
Dbselectarea("TRB")
Dbsetorder(02)
If !Dbseek(cEMP+cFIL+cvCUS+cvCENT+cBEMPAI)
   TRB->(DbAppend())
   TRB->EMPRESA := cEMP
   TRB->FILIAL  := cFIL
   TRB->CCUSTO := cvCUS
   TRB->CTRAB  := cvCENT
   TRB->CODBEM := cBEMPAI
   TRB->EMPORI  := cEMPORI
   TRB->FILORI  := cFILORI
Endif
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025AUX³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Alimenta variaveis                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025AUX(ctipo,ccodi,nhre)
cTIPOREG := ctipo
cCODPROD := ccodi
cNOME    := SPACE(40)
nCUSTO   := 0.00
nEXTRA   := If(MV_PAR13 == 2, 1+(nhre/100), 1)
            //So aplica Hr.Extra no Custo Standard
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025TR3³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Grava arquivo temporario (TRB3/TRB4)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025TR3(cBEMP,cBEM,cORD,cPLANO,cTIPR,cPROD,cSERV,cNOM,cREP,;
                           cOBS,dDTORI,nCUST,nQTD,nUNID,cARQ,cSEQ,cEMP,cFIL,cEMPORI,cFILORI)
Dbselectarea("TRB3")
If !TRB3->(Dbseek(cEMP+cFIL+cEMPORI+cFILORI+cBEMP+cBEM+cORD+cPLANO+cTIPR+cPROD))
   TRB3->(DbAppend())
	TRB3->EMPRESA := cEMP
	TRB3->FILIAL  := cFIL
   TRB3->BEMPAI  := cBEMP
   TRB3->CODBEM  := cBEM
   TRB3->ORDEM   := cORD
   TRB3->PLANO   := cPLANO
   TRB3->SERVICO := cSERV
   TRB3->TIPOREG := cTIPR
   TRB3->PRODUTO := cPROD
   TRB3->NOMPROD := cNOM
   TRB3->TERMINO := cREP
   TRB3->ARQUIVO := If(!Empty(cOBS),cARQ,Space(Len(TRB3->ARQUIVO)))
   TRB3->ORIGI   := dDTORI
	TRB3->EMPORI  := cEMPORI
	TRB3->FILORI  := cFILORI

   Dbselectarea("TRB4")
   TRB4->(DbAppend())
   TRB4->EMPRESA := cEMP
   TRB4->FILIAL  := cFIL
   TRB4->EMPORI := cEMPORI
   TRB4->FILORI  := cFILORI
   TRB4->CODBEM := cBEM
   TRB4->ORDEM  := cORD
   TRB4->PLANO  := cPLANO
Endif
nCUSTO := If(MV_PAR13 = 1,nCUST * nEXTRA,nCUSTO * nQTD)
If cSEQ == 0
   TRB3->QUANTPRE += nQTD
   TRB3->UNIDPRE  := nUNID
   TRB3->VALORPRE += nCUSTO
Else
   TRB3->QUANTREA += nQTD
   TRB3->UNIDREA  := nUNID
   TRB3->VALORREA += nCUSTO
Endif
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025MEM³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime campo memo                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025MEM(cTMEMO,cORDEM,cPLANO,cFil,cEmp)
Dbselectarea(cTMEMO)                           /*opcionais*/
Dbsetorder(01)
Dbseek(xFILIAL(cTMEMO)+cORDEM+cPLANO)
cMEMO := If(cTMEMO = 'STJ',If(FieldPos('TJ_MMSYP') > 0,NGMEMOSYP(STJ->TJ_MMSYP,cFil,cEmp),If(FieldPos('TJ_OBSERVA')>0,STJ->TJ_OBSERVA," ")),;
                           If(FieldPos('TS_MMSYP') > 0,NGMEMOSYP(STS->TS_MMSYP,cFil,cEmp),If(FieldPos('TS_OBSERVA')>0,STS->TS_OBSERVA," ")))
NG2IMPMEMO(cMEMO,100,0,"Descricao da OS.: ",.F.,.F.,"SOMALIN()")
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025IP1³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime insumos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025IP1(cTIPOR,nVLREA,nVLPRE,nQTDPRE,nQTDREA,cPROD,;
                           cNOMPR,cUNIPRE,cUNIREA)
cTIPOREG := cTIPOR
nPOS     := aSCAN(aTIPOREG,{|x| (x[1]) == cTIPOREG})
cTIPO    := If(nPOS > 0,aTIPOREG[nPOS][2],'MDO.')
nDIF     := nVLREA - nVLPRE
nPER     := (nDIF / nVLPRE) * 100
nOSP     += nVLPRE
nOSR     += nVLREA
@ Li,000 PSAY cTIPO
@ Li,005 PSAY cPROD
@ Li,021+nTamPro PSAY Left(cNOMPR,25)
If cTIPOR <> "P"
   @ Li,047+nTamPro PSAY NGRHODSEXN(nQTDPRE, "D") Picture "@E 999,999.99"
Else
   @ Li,047+nTamPro PSAY nQTDPRE Picture "@E 999,999.99"
EndIf    
@ Li,058+nTamPro PSAY cUNIPRE Picture "@!"
@ Li,063+nTamPro PSAY nVLPRE  Picture "@E 999,999.99"
If cTIPOR <> "P"
   @ Li,077+nTamPro PSAY NGRHODSEXN(nQTDREA, "D") Picture "@E 999,999.99"
Else
   @ Li,077+nTamPro PSAY nQTDREA Picture "@E 999,999.99"
EndIf    
@ Li,088+nTamPro PSAY cUNIREA Picture "@!"
@ Li,093+nTamPro PSAY nVLREA  Picture "@E 999,999.99"
@ Li,107+nTamPro PSAY nDIF    Picture "@E 999,999.99"
@ Li,122+nTamPro PSAY nPER    Picture "@E 999,999.99"
SOMALIN()
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025IP2³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime Totais                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025IP2(cDESC,nVHOSP,nVOSP,nVHOSR,nVOSR)
Local nDIF := nVOSR - nVOSP
Local nPER := (nDIF / nVOSP) * 100
@ Li,005 PSAY cDESC
@ Li,059+nTamPro PSAY nVOSP  Picture "@E 999,999,999.99"
@ Li,089+nTamPro PSAY nVOSR  Picture "@E 999,999,999.99"
@ Li,103+nTamPro PSAY nDIF   Picture "@E 999,999,999.99"
@ Li,118+nTamPro PSAY nPER   Picture "@E 999,999,999.99"
SOMALIN()
SOMALIN()
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025IP3³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime Totais                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025IP3(cDESC,nQTAPRE,nVLRPRE,nQTDREA,nVLRREA)
@ Li,005 PSAY cDESC
@ Li,043+nTamPro PSAY NGRHODSEXN(nQTAPRE, "D") Picture "@E 999,999,999.99"
@ Li,059+nTamPro PSAY nVLRPRE Picture "@E 999,999,999.99"
@ Li,073+nTamPro PSAY NGRHODSEXN(nQTDREA, "D") Picture "@E 999,999,999.99"
@ Li,089+nTamPro PSAY nVLRREA Picture "@E 999,999,999.99"
nOSP += TRB2->VALORPRE
nOSR += TRB2->VALORREA
SOMALIN()
SOMALIN()
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025IP4³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime Totais                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025IP4(cBEM,nVBEMP,nVBEMR,cFILIAL,cEMPRESA)
Local nDIF := nVBEMR - nVBEMP
Local nPER := (nDIF / nVBEMP) * 100
SOMALIN()
@ Li,000 PSAY cBEM
@ Li,017 PSAY NGSEEK('ST9',cBEM,1,'T9_NOME',cFILIAL,cEMPRESA)
@ Li,063+nTamPro PSAY nVBEMP  Picture "@E 999,999.99"
@ Li,081+nTamPro PSAY nVBEMR  Picture "@E 999,999.99"
@ Li,099+nTamPro PSAY nDIF    Picture "@E 999,999.99"
@ Li,117+nTamPro PSAY nPER    Picture "@E 999,999.99"
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025IP5³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime Totais                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MNTR025IP5(cDESC,nVCBEMPAI,nVCBEMPAR)
Local nDIF := nVCBEMPAR - nVCBEMPAI
Local nPER := (nDIF / nVCBEMPAI) * 100
@ Li,000 PSAY cDESC
@ Li,059+nTamPro PSAY nVCBEMPAI Picture "@E 999,999,999.99"
@ Li,077+nTamPro PSAY nVCBEMPAR Picture "@E 999,999,999.99"
@ Li,095+nTamPro PSAY nDIF      Picture "@E 999,999,999.99"
@ Li,113+nTamPro PSAY nPER      Picture "@E 999,999,999.99"
SOMALIN()
SOMALIN()
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³M025VLDEF ³ Autor ³Felipe N. Welter       ³ Data ³ 12/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Valida parametros de/ate Empresa/Filial                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M025VLDEF(nPar)

Local lRet := .F.

If nPar == 19
	If !Empty(MV_PAR19)
		If ExistCpo("SM0",MV_PAR19)
			lRet := .T.
		EndIf
	EndIf
ElseIf nPar == 20
	If !Empty(MV_PAR20)
		If ExistCpo("SM0",MV_PAR20)
			If MV_PAR20 >= MV_PAR19
				lRet := .T.
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MNTR025ORI³ Autor ³Felipe N. Welter       ³ Data ³ 24/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime Empresa proprietaria do bem                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MNTR025ORI(cEMPRESA,cFILIAL)

	SOMALIN()
	cText := "Empresa/Filial Proprietária dos Bens: "+Alltrim(cEMPRESA) +" - "+ AllTrim(NGSEEKSM0(cEMPRESA,{"M0_NOMECOM"})[1])+;
				"/"+Alltrim(cFILIAL)+" - "+ AllTrim(NGSEEKSM0(cEMPRESA+cFILIAL,{"M0_NOME"})[1])
	@Li,000 PSAY cText
	@Li,000 PSAY Replicate("_",Len(cText)+02)
	SOMALIN()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³M025EMPFIL³ Autor ³Felipe N. Welter       ³ Data ³ 24/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime Empresa proprietaria do bem                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR025                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M025EMPFIL()

Local cEMP := ""
Local nX, nQnTot := nQnPrc := 0
Local aOpenTBL := {"SA2","SB1","SB2","SD3","SH4","SH7","SI3","ST0","ST1","ST2","ST9","STF","STJ","STL","STS","STT","TPN","TPO"}

aEMPFIL := {}

dbSelectArea("SM0")
dbSetOrder(01)
nRec := SM0->(Recno())
dbSeek(MV_PAR19)
While (!Eof() .And. SM0->M0_CODIGO+SM0->M0_CODFIL <= MV_PAR20)
	nQnTot++
	dbSelectArea("SM0")
	dbSkip()
EndDo
dbSeek(MV_PAR19)
ProcRegua(nQnTot)

While !Eof() .And. (SM0->M0_CODIGO+SM0->M0_CODFIL <= MV_PAR20)
	
	nQnPrc++
	IncProc("Empresa "+SM0->M0_CODIGO+" Filial "+SM0->M0_CODFIL+"   ("+AllTrim(STR(nQnPrc))+"/"+AllTrim(STR(nQnTot))+")")
	
	If AllTrim(NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGMULEM",SM0->M0_CODIGO)) == "S" .And.;
		NGRETCPEMP("SX3",02,"X3_CAMPO","TJ_FILORIG",SM0->M0_CODIGO) != NIL .And. NGEMPUSFRT(SM0->M0_CODIGO)
		
		lAdd := .T.
		
		If (cEMP != SM0->M0_CODIGO)
			cEMP := SM0->M0_CODIGO
			For nX := 1 To Len(aOpenTBL)
				If !(NGOPENDB(aOpenTBL[nX],SM0->M0_CODIGO))
					lAdd := .F.
					Exit
				EndIf
			Next nX
		EndIf

		If lAdd
			aAdd(aEMPFIL,{SM0->M0_CODIGO,SM0->M0_CODFIL})
		EndIf
		
	EndIf
	
	dbSelectArea("SM0")
	dbSkip()
EndDo
dbSelectArea("SM0")
dbGoTo(nRec)

Return
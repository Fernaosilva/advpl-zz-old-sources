#include "ACAA680.CH" 
#include "PROTHEUS.CH"
#include "APWEBEX.CH"
#include "ACADEF.CH"

#define __PERFIES	1
#define __PERBOLSA	2
#define __VLFIES	3
#define __VLBOLSA	4
#define __LIQBRU	5
#define __CONVEN	6
#define __BXAUT    7
#define __VLBXMAT  8
#define __PERPROU	9
#define __VLPROU   10
         
Static cMV1DUP, cMVSIMB1, nMV_ACMULTA, nMV_TXPER, cMVACMXDIS, cMVACSABU, aPrefixo, cMVACTVENC, cSE1NUM

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA680   ºAutor  ³Edney S. de Souza   º Data ³  01/30/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geraçào de Boletos                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAC                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA680() 

Local cProcesso	:= Space(TamSx3("JA6_CODIGO")[1])
Local cNumRAi	:= Space(TamSx3("JA2_NUMRA")[1])
Local cNumRAf	:= Space(TamSx3("JA2_NUMRA")[1])
Local cCodCuri	:= Space(TamSx3("JBE_CODCUR")[1])
Local cCodCurf	:= Space(TamSx3("JBE_CODCUR")[1])
Local cUnidadei	:= Space(TamSx3("JAH_UNIDAD")[1])
Local cUnidadef	:= Space(TamSx3("JAH_UNIDAD")[1])
Local nOpc 		:= 0
Local aOpcoes 	:= {"001;002;006;010","010","002","001","006"}
Local nOpcao  	:= 0
Local cTipo 	:= " "
Local lPerg		:= .F.
Local aSays		:= {}
Local aButtons 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()
             
aAdd(aSays, STR0005) //" Este programa irá gerar os títulos a receber para emissão dos boletos"
aAdd(aSays, STR0006) //" de cobrança dos alunos, de acordo com os parâmetros informados. "

ValidPerg("ACA680")

aAdd(aButtons, { 5, .T., { || lPerg := Pergunte("ACA680",.T.) }})
aAdd(aButtons, { 1, .T., { || nOpc  := if( lPerg .or. Pergunte("ACA680",.T.), 1, 2 ), if( nOpc == 1, FechaBatch(), nil ) }})
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch(STR0007, aSays, aButtons) //"Geração de Boletos"

if nOpc <> 1
	Return nil
endif

cProcesso	:= mv_par01
nOpcao		:= if( mv_par02 < 0 .or. mv_par02 > len(aOpcoes), 1, mv_par02 )
cNumRAi		:= mv_par03
cNumRAf		:= mv_par04
cCodCuri	:= mv_par05
cCodCurf	:= mv_par06
cUnidadei	:= mv_par07
cUnidadef	:= mv_par08
cAnoi		:= mv_par09
cAnof		:= mv_par10
cPerleti	:= mv_par11
cPerletf	:= mv_par12

cTipo := aOpcoes[nOpcao]

Processa({ || AC680BOLET(cProcesso,cTipo,cNumRai,cNumRaf,cCodCuri,cCodCurf,,,,cUnidadei,cUnidadef,.T.)},STR0008) //"Gerando Boletos..."

MsgInfo(STR0009) //"Geração Concluída"

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC680BOLETºAutor  ³Edney Souza         º Data ³  03/20/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o(s) Boleto(s) a partir dos parâmetros informados     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Sz  ³26/07/06³103923³Adicionado tratamento para baixa de titulo³±±
±±³            ³        ³      ³automatica de bolsa qdo o campo JC5_MATR  ³±±
±±³            ³        ³      ³estvier como Nao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tiago       ³11/10/06³100759³Feito a melhoria para que nos titulos com ³±±
±±³            ³        ³      ³prefixos = DIS, seja gravado os campos    ³±± 
±±³            ³        ³      ³referente ao desconto.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC680BOLET(cProcesso,cTipo,cNumRAi,cNumRAf,cCodCuri,cCodCurf,nParc,cPerLet,cTurma,cUnidadei,cUnidadef,lProcessa,lWeb,lCurExt,cAliasSE1,cHabilitacao,cMsg1)

Local cAlias			:= GetNextAlias()
Local aAreaAnt  		:= If(Empty(Alias()),JA2->(GetArea()),GetArea())
Local aTitulo 			:= {}
Local nParcela 			:= 0
Local i, nLaco			:= 0
Local aBolsa 			:= {0,0,0,0,"","","","N"}
Local aDiscip 			:= {{},{},{},{}}
Local aNormal 			:= {}
Local aJC7Rec 			:= {}
Local nValor 			:= 0
Local aCampos 			:= {} // Campos para o arquivo de trabalho
Local aClientes 		:= {"","",0,0,""}
Local nCount 			:= 0
Local nParcial 			:= 0
Local nPosDis 			:= 0
Local nTipo 			:= 0
Local cCodfin 			:= ""
Local bCondicao 		:= { || .T. }
Local lParcMat  		:= .F.
Local cNrDoc    		:= ""
Local cAtivo    		:= "1"
Local lDiscip   		:= .F.
Local nParcDis  		:= 0
Local dDataDis  		:= ctod("  /  /    ")
Local lMsg      		:= .F.
Local cNumRAExt 		:= ""
Local cCursoExt 		:= ""
Local lNaoCobra 		:= .F.
Local nRollBack			:= 0
Local aAuxADA			:= {}
Local lGradeLivre 		:= .F.
Local lPref				:= .F. // Para controlar quando o titulo eh - DEP - TUT - ADA ou DIS
Local aValTitulo 		:= {0,0,0}
Local aBaixa     		:= {}
Local cTitulo    		:= ""
Local nDivParc	 		:= 0 	//Controla em quantas vezes sera dividida uma mesma parcela
Local nRecJAH    		:= 0
Local cTipoCurso 		:= ""
Local aParcGer   		:= {} //Guarda as parcelas geradas durante a execucao do processo
Local nPosGer    		:= 0
Local lVMatric  		:= .F.
Local aAreaSA1			:= SA1->( GetArea() )
Local aAreaSE1			:= SE1->( GetArea() )
Local aAreaJA2			:= JA2->( GetArea() )
Local aAreaJBE			:= JBE->( GetArea() )
Local lSoDP				:= .F.
Local aDesc				:= {}
Local nValorSE1			:= 0	// Valor do titulo no SE1 - Bops 100759
Local lMatCheia			:= GetNewPar( "MV_ACMATRI", .F. )
Local lBolEmp			:= GetNewPar( "MV_ACBOLEM", .F. ) // Valida se vai gravar o campo E1_VLBOLSA para bolsa tipo empresa.
Local lgerou			:= .F.
Local dData1, dData2
Local cCurCob
Local cPerCob
Local cHabCob
Local lHist				:= .T. // Preenche E1_HIST qunado necessario.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para gerar log de todos os alunos cuja matricula ainda nao possui o   ³
//³ devido cadastro de calendarioa financeiro.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aExibirLog		:= {}
Local nCODCURPos		:= 0  // Variavel de controle usado em aExibirLog
Local nPERLETPos		:= 0  // Variavel de controle usado em aExibirLog
Local cJHTBAtiv      	:= ' '    
Local lA680GAtv			:= ExistBlock("AC680Atv")
Local nCli				:= 0    //  Variavel para Verificar o Cliente Tipo (Empresa/Aluno)
Local lValBolsa         := .F.  //  Validacao de Bolsa 
Local lEmpBolsa         := .F.  //  Validacao para Geracao do Valor da Bolsa
Local lBxBolsa			:= .F.  //  Validacao para Baixa do Titula de Bolsa
Local aMenVarLog		:= {}   
Local lDescBolsa        := .F.  //  Validacao para Desconto de Bolsa no Titulo
Local lCobraDestino		:= .F.	//  Validacao para cobranca de valor do curso destino

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para gerar boleto de responsaveis financeiros                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPercent	 := 100   
Local aRespons   := {}  // armazena dados dos responsaveis financeiros do aluno


Private cAnoi	 		:= Iif(FunName()=="ACAA680", mv_par09, Space(TamSx3("JBE_ANOLET")[1]))
Private cAnof   		:= Iif(FunName()=="ACAA680", iif(empty(alltrim(mv_par10)), "ZZZZ", mv_par10), "ZZZZ")
Private cPerleti		:= Iif(FunName()=="ACAA680", mv_par11, Space(TamSx3("JBE_PERLET")[1]))
Private cPerletf 		:= Iif(FunName()=="ACAA680", iif(empty(alltrim(mv_par12)), "ZZ", mv_par12), "ZZ")
Private lSequence := JC7->( FieldPos("JC7_SEQ") ) > 0 .and. JBE->( FieldPos("JBE_SEQ") ) > 0
Private lNaoCic   := JAH->( FieldPos("JAH_MANCIC") ) > 0 
Private lProu   := SE1->( FieldPos("E1_VLPROU") ) > 0 

Default cProcesso	 	:= Space(TamSx3("JA6_CODIGO")[1])
Default cTipo		 	:= "001;002;006;010"
Default cNumRAi		 	:= Space(TamSx3("JA2_NUMRA")[1])
Default cNumRAf		 	:= Space(TamSx3("JA2_NUMRA")[1])
Default cCodCuri	 	:= Space(TamSx3("JBE_CODCUR")[1])
Default cCodCurf	 	:= Space(TamSx3("JBE_CODCUR")[1])
Default cUnidadei	 	:= Space(TamSx3("JAH_UNIDAD")[1])
Default cUnidadef	 	:= Repl("z", TamSx3("JAH_UNIDAD")[1])
Default nParc		 	:= 0
Default cPerLet		 	:= Space(TamSx3("JBE_PERLET")[1])
Default cHabilitacao 	:= Space(TamSx3("JBE_HABILI")[1])
Default cTurma		 	:= Space(TamSx3("JBE_TURMA")[1])
Default lProcessa    	:= .F.
Default lWeb         	:= .F.
Default lCurExt      	:= .F.
Default cAliasSE1	 	:= "SE1"
Default cMsg1			:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso não exista area de trabalho selecionar uma para não provocar erros na função do financeiro    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(Alias())
	DbSelectArea("JA2")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ(¿
//³Ajusta o Dicionário de Dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ(Ù
AjustaSX()                                                                                                          	
                     
lMsg := lProcessa .and. !lWeb .and. (cNumRAi==cNumRAf) .and. (cCodCuri==cCodCurf) .and. ! cTipo="001;002;006;010" .and. cAliasSE1 == "SE1"

If cMVSIMB1 == NIL
	cMVSIMB1 := GETMV("MV_SIMB1")
EndIf

If nMV_ACMULTA == NIL
	nMV_ACMULTA	:= GETMV("MV_ACMULTA")
EndIf

If nMV_TXPER == NIL
	nMV_TXPER 	:= GETMV("MV_TXPER")
EndIf

If cMVACMXDIS == NIL
	cMVACMXDIS  := GETMV("MV_ACMXDIS")
EndIf

If cMVACTVENC == NIL
	cMVACTVENC  := GetMV("MV_ACTVENC")
EndIf

If aPrefixo == NIL
	aPrefixo 	:= ACPrefixo()
EndIf

cUnidadef := if( Empty(cUnidadef), Repl("z", TamSx3("JAH_UNIDAD")[1]), cUnidadef )

// Cria Arquivo de Trabalho
Aadd(aCampos,{"CODCUR","C",TamSx3("JBE_CODCUR")[1],0})
Aadd(aCampos,{"PERLET","C",006,0})
Aadd(aCampos,{"HABILI","C",006,0})
Aadd(aCampos,{"TURMA" ,"C",TamSx3("JBE_TURMA")[1],0})
Aadd(aCampos,{"HORA1" ,"C",005,0})
Aadd(aCampos,{"HORA2" ,"C",005,0})
Aadd(aCampos,{"DIASEM","C",007,0})

cArqTmp := CriaTrab(aCampos,.T.)
dbUseArea( .T.,,cArqTmp, "TRB680", .F., .F. )
IndRegua("TRB680",cArqTmp,"CODCUR+PERLET+HABILI+TURMA",,,STR0010) //"Indexando registros"

// Posiciona nos indices que serao utilizados nessa rotina
JA2->(dbSetOrder(1))
JAR->(dbSetOrder(1))
JA6->(dbSetOrder(1))
JAH->(dbSetOrder(1))
JAS->(dbSetOrder(2))
JB5->(dbSetOrder(1))
JBL->(dbSetOrder(1))
JC4->(dbSetOrder(1))
JC5->(dbSetOrder(1))
JC7->(dbSetOrder(1))
JCC->(dBSetOrder(4))
SA1->(dbSetOrder(1))
SA6->(dbSetOrder(1))

// Posiciona no processo seletivo indicado
JA6->(dbSeek(xFilial("JA6")+cProcesso))

//Verifica se esta posicionado na JHT e JBE, se sim chamada de estorno de requerimento 
If Select("JHT") > 0 .and.  Select("JBE") > 0 .and. !(FunName() == "ACAA241")
  cJHTBAtiv := JHT->JHT_BEATIV
  If !Empty(cAnoi) 
	  bCondicao := { || (JBE->JBE_ATIVO == "4" .or. JBE->JBE_ATIVO == "6" .or. JBE->JBE_ATIVO == "7" .or. JBE->JBE_ATIVO== "8" ) .and.  cJHTBAtiv $ "12" .and. (JBE->JBE_ANOLET >= cAnoi .and. JBE->JBE_ANOLET <= cAnof )} 
  Else
      bCondicao := { || (JBE->JBE_ATIVO == "4" .or. JBE->JBE_ATIVO == "6" .or. JBE->JBE_ATIVO == "7" .or. JBE->JBE_ATIVO== "8" ) .and.  cJHTBAtiv $ "12"}
  EndIf 
Else
   If ! Empty(cCodCuri) .and. ! Empty(cPerLet) .and. ! Empty(cTurma) .and. ! Empty(cNumRAi) .and. ! Empty(cAnoi)
	   // Posiciona na grade de um aluno especifico
	  	bCondicao := { || JBE->JBE_NUMRA == cNumRAi .and. JBE->JBE_CODCUR == cCodCuri .and. JBE->JBE_PERLET == cPerlet .and. (JBE->JBE_ANOLET >= cAnoi .and. JBE->JBE_ANOLET <= cAnof ) .and. JBE->JBE_HABILI == cHabilitacao .And. JBE->JBE_TURMA == cTurma .and. JBE->JBE_ATIVO $ "12" }

		JBE->(dBSetOrder(1))
		JBE->(dBSeek(xFilial("JBE")+cNumRAi+cCodCuri+cPerlet+cHabilitacao+cTurma))

		while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_ANOLET+JBE_PERLET+JBE_HABILI+JBE_TURMA == xFilial("JBE")+cNumRAi+cCodCuri+cAnoi+cPerlet+cHabilitacao+cTurma .and. !(JBE_ATIVO$"12") )
			JBE->( dbSkip() )
		end
	ElseIf !lCurExt
		// Posiciona na primeira grade ativa do aluno informado
		bCondicao := { || (JBE->JBE_ATIVO == "1" .or. JBE->JBE_ATIVO == "2")}
	
		JBE->(dBSetOrder(3)) //JBE_FILIAL, JBE_ATIVO, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, R_E_C_N_O_, D_E_L_E_T_

		If ! Empty(cNumRAi)
			If ! JBE->(dBSeek(xFilial("JBE")+"1"+cNumRAi))
				JBE->(dBSeek(xFilial("JBE")+"2"+cNumRAi))

				cAtivo := "2"
			EndIf
		Else
			If ! JBE->(dBSeek(xFilial("JBE")+"1"))
				JBE->(dBSeek(xFilial("JBE")+"2"))

				cAtivo := "2"
			EndIf
		EndIf 
		If lSequence
			//posiciona na ultima JBE do periodo
			JBE->(dBSetOrder(1)) //	JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_SEQ, R_E_C_N_O_, D_E_L_E_T_
			JBE->(dBSeek(xFilial("JBE")+ JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI +  JBE_TURMA +  ACSequence(JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_TURMA, JBE_HABILI, .f.) ))
		EndIf	
	EndIf

EndIf

if lProcessa
	ProcRegua(JBE->(Reccount()))
EndIf

If lMsg .And. !lCurExt
	If ! (JBE->JBE_FILIAL == xFilial("JBE") .and. Eval(bCondicao) .and. ! JBE->(Eof()))
		MsgStop(STR0021) //"Não foram encontradas matrículas ativas ou pré-matriculas desse aluno"
	EndIf
EndIf

WHILE (JBE->JBE_FILIAL == xFilial("JBE") .and. Eval(bCondicao) .and. ! JBE->(Eof())) .Or. lCurExt
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a funcao foi chamada por um curso de extensao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumRAExt := Iif(lCurExt, cNumRAi , JBE->JBE_NUMRA)
	cCursoExt := Iif(lCurExt, cCodCuri, JBE->JBE_CODCUR)
	ncli := 0
	lCobrDisp := .F.
	lValBolsa := .F.    //  Validacao de Bolsa
	if lProcessa
		If lCurExt
			IncProc(STR0011+cNumRAExt+"/"+cCursoExt," ","") //"Cabeçalho da Alocação do Aluno:"
		Else
			IncProc(STR0011+JBE->JBE_NUMRA+"/"+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+JBE->JBE_HABILI+"/"+JBE->JBE_TURMA," ","") //"Cabeçalho da Alocação do Aluno:"
		EndIf
	EndIf
	
	if !lCurExt .and. !Empty(cAnoi) .and. !(JBE->JBE_ANOLET >= cAnoi .and. JBE->JBE_ANOLET <= cAnof)
	   JBE->(dbSkip())
	   Loop
	endif
	If !lCurExt .And. ! Empty(cNumRAf) .and. (JBE->JBE_NUMRA > cNumRAf .or. ! cAtivo == JBE->JBE_ATIVO)
		Do Case
			Case JBE->(indexord()) == 1 .and. JBE->JBE_NUMRA > cNumRAf
				Exit
			Case JBE->(indexord()) == 2	.and. JBE->JBE_NUMRA > cNumRAf
				JBE->(dbSkip())
				Loop
			Case JBE->(indexord()) == 3
				if cAtivo == "1"
					cAtivo := JBE->JBE_ATIVO
					If ! Empty(cNumRAi)
						JBE->(dBSeek(xFilial("JBE")+"2"+cNumRAi))
						Loop
					Else
						JBE->(dBSeek(xFilial("JBE")+"2"))
						Loop
					EndIf
				Else
					Exit
				EndIf
		EndCase
	EndIf
	
	If !lCurExt .And. ! Empty(cCodCuri) .and. JBE->JBE_CODCUR < cCodCuri
		If lMsg
			MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+JBE->JBE_HABILI+STR0023+cCodCuri) //"Ignorando registro referente ao curso: "###" menor que "
		EndIf
		JBE->(dbSkip())
		Loop
	EndIf
	
	If !lCurExt .And. ! Empty(cCodCurf) .and. JBE->JBE_CODCUR > cCodCurf
		If lMsg
			MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+JBE->JBE_HABILI+STR0024+cCodCurf) //"Ignorando registro referente ao curso: "###" maior que "
		EndIf
		JBE->(dbSkip())
		Loop
	EndIf
	
	If !lCurExt .And. Empty(JBE->JBE_SITUAC) .or. Iif(lA680GAtv, !ExecBlock("AC680Atv", .F., .F.),( JBE->JBE_ATIVO == "2" .and. ! JBE->JBE_SITUAC == "1" ))
		If lMsg
			MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+JBE->JBE_HABILI+STR0025) //"Ignorando registro referente ao curso: "###" não é ativo nem pré-matriculado"
		EndIf
		JBE->(dbSkip())
		Loop
	EndIf
	
	JA2->(dbSeek(xFilial("JA2")+cNumRAExt))
	
	If !lCurExt .And. ! Empty(cProcesso) .and. ! JA2->JA2_PROSEL == cProcesso
		If lMsg
			MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+JBE->JBE_HABILI+STR0026+cProcesso) //"Ignorando registro referente ao curso: "###" não pertence ao processo seletivo: "
		EndIf
		JBE->(dbSkip())
	
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a pesquisa na JC7 para verificar se existe outro curso  ³
	//³ cadastrado, e depois verifica se o curso cobra valor ou nao.³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JBE->JBE_ATIVO == "1" .And. JBE->JBE_SITUAC == "2"
		JC7->(dbSeek(xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))
		While JC7->(!Eof()) .And. JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) == (xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA) 
			If Empty(JC7->JC7_OUTCUR)
				JC7->(dbSkip())
				Loop             
			Else
				JAH->(dbSeek(xFilial("JAH")+JC7->JC7_OUTCUR))
				If JAH->JAH_VALOR == "1"
					lCobraDestino := .T.
				EndIf
				Exit				
			EndIf
		EndDo
    EndIf

	JAH->(dbSeek(xFilial("JAH")+cCursoExt))
	
	If (JAH->JAH_VALOR == "2" .And. !lCobraDestino) .or. JAH->JAH_UNIDAD < cUnidadei .or. JAH->JAH_UNIDAD > cUnidadef .or. IIf(JAH->(FieldPos("JAH_TPPARC")) >0, JAH->JAH_TPPARC == '2', .F. ) // Curso possui valor: 1=Sim / 2=Nao - Curso eh tipo Forma Pagto
		If lMsg
			If lCurExt
				MsgStop(STR0022+cCursoExt+STR0027+cUnidadei+"-"+cUnidadef) //"Ignorando registro referente ao curso: "###" não possui valor ou não pertence a faixa de unidades: "
			Else
				MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+JBE->JBE_HABILI+STR0027+cUnidadei+"-"+cUnidadef) //"Ignorando registro referente ao curso: "###" não possui valor ou não pertence a faixa de unidades: "
			EndIf
		EndIf
		If lCurExt
			Exit
		Else
			JBE->(dbSkip())
			Loop
		EndIf
	EndIf

	If Empty(cProcesso)
		JA6->(dbSeek(xFilial("JA6")+JA2->JA2_PROSEL))
	EndIf
	
	//Ponto de Entrada para permitir novos filtros do usuário.
	if ExistBlock("AC680Fil")
		if !U_AC680Fil(@lVMatric,@aMenVarLog)
			If lMsg
				If lCurExt
					MsgStop(STR0022+cCursoExt+STR0028) //"Ignorando registro referente ao curso: "###" por filtro do usuário"
				Else
					MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+JBE->JBE_HABILI+STR0028) //"Ignorando registro referente ao curso: "###" por filtro do usuário"
				EndIf
			EndIf
			
			If lCurExt
				Exit
			Else
				JBE->( dbSkip() )
				loop
			endif
		endif
	endif
	
	// Verifica se o periodo letivo do aluno eh de somente dependencia para identificar o calendario financeiro adequado
	if JBE->( JBE_ANOLET+JBE_PERIOD > Posicione("JAR",1,xFilial("JAR")+JBE_CODCUR+JBE_PERLET+JBE_HABILI,"JAR_ANOLET")+JAR->JAR_PERIOD )
		lSoDP := .T.
		
		JAH->( dbSetOrder(1) )
		JAH->( dbSeek( xFilial("JAH")+JBE->JBE_CODCUR ) )
		
		cQuery := "Select distinct JB5_CODCUR, JB5_PERLET, JB5_HABILI"
		cQuery += "  from "+RetSQLName("JAR")+" JAR, "
		cQuery += "       "+RetSQLName("JAH")+" JAH, "
		cQuery += "       "+RetSQLName("JB5")+" JB5 "
		cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' '"
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
		cQuery += "   and JB5_FILIAL = '"+xFilial("JB5")+"' and JB5.D_E_L_E_T_ = ' '"
		cQuery += "   and JAH_CODIGO = JAR_CODCUR"
		cQuery += "   and JB5_CODCUR = JAR_CODCUR"
		cQuery += "   and JB5_PERLET = JAR_PERLET"
		cQuery += "   and JB5_HABILI = JAR_HABILI"
		cQuery += "   and JAH_CURSO  = '"+JAH->JAH_CURSO+"'"
		cQuery += "   and JAH_UNIDAD = '"+JAH->JAH_UNIDAD+"'"
		cQuery += "   and JAH_TURNO  = '"+JAH->JAH_TURNO+"'"
		cQuery += "   and JAR_ANOLET = '"+JBE->JBE_ANOLET+"'"
		cQuery += "   and JAR_PERIOD = '"+JBE->JBE_PERIOD+"'"
		cQuery += "   and JAR_PERLET = '"+JBE->JBE_PERLET+"'"
		cQuery += "   and JAR_HABILI = '"+JBE->JBE_HABILI+"'"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery ), cAlias, .F., .T. )

		cCurCob := (cAlias)->JB5_CODCUR
		cPerCob	:= (cAlias)->JB5_PERLET
		cHabCob	:= (cAlias)->JB5_HABILI
                                                             
		If Empty(cCurCob)
			//localiza curso vigente x financeiro do curso de DP (outcur) 
			JC7->(dbSeek(xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))
			While JC7->(!Eof()) .and. JC7->( JC7_FILIAL + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA )== xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA 
				if Empty( JC7->JC7_OUTCUR )
					JC7->( dbSkip() )
					Loop             
				ELSE
					cCurCob := JC7->JC7_OUTCUR
					cPerCob	:= JC7->JC7_OUTPER
					cHabCob	:= JC7->JC7_OUTHAB

					EXIT	
					
				endif
			ENDDO	

		EndIf
		(cAlias)->( dbCloseArea() )
		dbSelectArea("JBE")
	elseif lCurExt
		lSoDP	:= .F.
		cCurCob := cCodCuri
		cPerCob	:= '01'
		cHabCob	:= SPACE(TAMSX3("JBE_HABILI")[1])
	else
		lSoDP	:= .F.
		cCurCob := JBE->JBE_CODCUR
		cPerCob	:= JBE->JBE_PERLET
		cHabCob	:= JBE->JBE_HABILI
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a funcao foi chamada por um curso de extensao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPerLetExt := Iif(lCurExt, "01", JBE->JBE_PERLET )
	
	If !lCurExt
		If ! TRB680->(dbSeek(JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))
			JBL->( dbSeek( xFilial("JBL")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA ) )
			JAR->( dbSetOrder(1) )
			JAR->( dbSeek( xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI ) )
			
			dData1 := JAR->JAR_DATA1
			dData2 := JAR->JAR_DATA2
			
			TRB680->(RecLock("TRB680",.T.))
			TRB680->CODCUR := JBE->JBE_CODCUR
			TRB680->PERLET := JBE->JBE_PERLET
			TRB680->HABILI := JBE->JBE_HABILI
			TRB680->TURMA := JBE->JBE_TURMA
			
			While JBL->JBL_FILIAL+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA == xFilial("JBL")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA .and. ! JBL->(Eof())
				if lProcessa
					IncProc(STR0012+JBL->JBL_CODCUR+"/"+JBL->JBL_PERLET+"/"+JBE->JBE_HABILI+"/"+JBL->JBL_TURMA+"/"+JBL->JBL_CODDIS+"/"+JBL->JBL_MATPRF," ","") //"Grade de Aulas:"
				EndIf
				
				If JBL->JBL_HORA1 < TRB680->HORA1 .or. Empty(TRB680->HORA1)
					TRB680->HORA1 := JBL->JBL_HORA1
				EndIf

				If JBL->JBL_HORA2 > TRB680->HORA2
					TRB680->HORA2 := JBL->JBL_HORA2
				EndIf

				If ! JBL->JBL_DIASEM $ TRB680->DIASEM
					TRB680->DIASEM := AllTrim(TRB680->DIASEM)+JBL->JBL_DIASEM
				EndIf

				JBL->(dbSkip())
			End

			TRB680->(MsUnlock())
		EndIf
	EndIf

	cNrDoc := if( lCurExt, cCursoExt, JBE->JBE_CODCUR + JBE->JBE_PERLET )

	if lSoDP
		cNrDoc += "*"
	endif

	cNrDoc := PadR( cNrDoc, TamSX3("E1_NRDOC")[1] )
	
	SE1->( dbSetOrder(9) ) 	// NumDoc + Prefixo + Cliente + Loja
	
	if !JB5->( dbSeek(xFilial("JB5")+cCurCob+cPerCob+cHabCob+"01")) .and. !lSodp
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para coleta de dados que devera ser exibido na janela de log, chamado  ³
		//³ a partir da funcao AC680ExibLog()                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ( nCODCURPos := AScan( aExibirLog, { |x| x[1] == cCursoExt } ) ) == 0
			AAdd( aExibirLog, { JAH->JAH_CURSO, JAH->JAH_DESC, { { cPerLetExt, { { JA2->JA2_NUMRA, JA2->JA2_NOME } } } } } )
		else
			if ( nPERLETPos := AScan( aExibirLog[ nCODCURPos,3 ], { |x| x[1] == cPerLetExt } ) ) == 0
				AAdd( aExibirLog[ nCODCURPos,3 ], { cPerLetExt, { { JA2->JA2_NUMRA, JA2->JA2_NOME } } } )
			else
				AAdd( aExibirLog[ nCODCURPos,3,nPERLETPos], { JA2->JA2_NUMRA, JA2->JA2_NOME } )
			end
		end
		
		JBE->(dbSkip())
	
		Loop
	EndIf

    if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+Substr(cNrDoc,1,6), "JAH_MANCIC" ) == "1"
	 	lParcMat := .F.
	else        
	    If FunName()=="ACAA350" .and. lSoDp
		    lParcMat := .T.
			cCurCob := JBE->JBE_CODCUR
			cPerCob	:= JBE->JBE_PERLET
			cHabCob	:= JBE->JBE_HABILI
			JB5->( dbSeek(xFilial("JB5")+cCurCob+cPerCob+cHabCob+"01")) //COLOCADO AQUI POR CAUSA DO DB2		    
	    Else                                                                                                                                   
	    	// verifica se já existe boleto de MAT gerado para o aluno
	    	cQuery := " SELECT E1_NUM FROM " + RetSqlName("SE1") 
	    	cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' " 
	    	cQuery += " AND E1_NRDOC = '" + cNrDoc + "' " 
	    	cQuery += " AND E1_PREFIXO = '" + aPrefixo[__MAT] + "' "
	    	cQuery += " AND E1_NUMRA = '" + JA2->JA2_NUMRA + "' "	    	
	    	cQuery += " AND D_E_L_E_T_ = ' ' " 
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery ), "TEMMAT", .F., .T. )
	    		    
	    	lParcMat := (JB5->JB5_MATPAG == "1" .or. FunName()=="ACAA480" ) .And. TEMMAT->(Eof()) .or. ( cAliasSE1 <> "SE1" .and. nParc <= 1 )	
	    	TEMMAT->(DBCloseArea())
	    	
	    EndIf
	endif

	If lSoDp .and. !GetNewPar("MV_ACTITDP",.F.)
		lParcMat := .F.
	EndIf
	If lVMatric
		lParcMat := .F.
	EndIf    

	cCodFin := If(empty(JA6->JA6_CODFIN) .or. ! cPerLetExt == "01",JB5->JB5_CODFIN,JA6->JA6_CODFIN)
	
	// verificar se o processo seletivo estava fechado, caso esteja, utilizar o calendario financeiro curso vigente
	if !Empty(JA6->JA6_CODFIN) 
		if JA6->JA6_GERTIT == "2" .OR. (JBE->JBE_ANOLET <> JA6->JA6_ANOLET .OR. JBE->JBE_PERLET <> JA6->JA6_PERLET) 
			cCodFin  := JB5->JB5_CODFIN
		endif
	endif
	
	If lCurExt
		nPosDis := __MES
		
		JAS->(dbSetOrder(1))
		JAS->(dbSeek(xFilial("JAS") + cCursoExt + cPerLetExt + JBE->JBE_HABILI ))
		
		While JAS->JAS_FILIAL == xFilial("JAS") .And.;
			JAS->JAS_CODCUR == cCursoExt        .And.;
			JAS->JAS_PERLET == cPerLetExt       .And.;
			JAS->JAS_HABILI == JBE->JBE_HABILI  .And. JAS->(!Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desconsidera as disciplinas que sao optativas e que escolhem dia.             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JAS->JAS_TIPO <> "1" .Or. JAS->JAS_ESCDIA == "1"
				JAS->(dbSkip())
				Loop
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O controle de boletos é feito pelo JBE. Por isso não adiciona no array aJC7Rec.³
			//³Esse array controla a quantidade de disciplinas.                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Ascan(aNormal,{ |x| x[1] == JAS->JAS_CODDIS }) == 0
				Aadd(aNormal, { JAS->JAS_CODDIS, Ac680VlDis(JAS->JAS_CODCUR, JAS->JAS_PERLET, JAS->JAS_HABILI, JAS->JAS_CODDIS, "010") })
			EndIf
			
			If Ascan(aDiscip[nPosDis],{ |x| x[1] == JAS->JAS_CODDIS }) == 0
				Aadd(aDiscip[nPosDis], { JAS->JAS_CODDIS, Ac680VlDis(JAS->JAS_CODCUR, JAS->JAS_PERLET, JAS->JAS_HABILI, JAS->JAS_CODDIS, "010"), Space(TamSX3("JC7_BOLETO")[1]), cCodFin, JAS->JAS_CODCUR, JAS->JAS_PERLET, NIL, NIL, NIL })
			EndIf
			
			JAS->(dbSkip())
		EndDo
	Else
		JC7->(dbSeek(xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))

		aDiscip := {{},{},{},{}}
		aNormal := {}
		aJC7Rec := {}

		WHILE JC7->JC7_FILIAL == xFilial("JC7") .and. JC7->JC7_NUMRA == JBE->JBE_NUMRA .and. JC7->JC7_CODCUR == JBE->JBE_CODCUR .and. JC7->JC7_PERLET == JBE->JBE_PERLET .And. JC7->JC7_HABILI == JBE->JBE_HABILI .and. JC7->JC7_TURMA == JBE->JBE_TURMA .and. ! JC7->(Eof())
			if lProcessa
				IncProc(STR0014+JC7->JC7_NUMRA+"/"+JC7->JC7_CODCUR+"/"+JC7->JC7_PERLET+"/"+JC7->JC7_HABILI+"/"+JC7->JC7_TURMA+"/"+JC7->JC7_DISCIP+"/"+JC7->JC7_CODLOC+"/"+JC7->JC7_CODPRE+"/"+JC7->JC7_ANDAR+"/"+JC7->JC7_CODSAL+"/"+JC7->JC7_DIASEM+"/"+JC7->JC7_HORA1," ","") //"Itens da Alocação do Aluno:"
			EndIf
			
			if lSequence .and. JC7->JC7_SEQ <> JBE->JBE_SEQ
				JC7->(dBSkip())
				Loop
			EndIf
			
			If ! JC7->JC7_SITDIS $ cTipo 		// Adaptacao;Dependencia;Tutoria;Normal
				JC7->(dBSkip())
				Loop
			EndIf
			
			If JC7->JC7_SITUAC $ "789" .or. (JC7->JC7_SITUAC == "A" .and. ! (JBE->JBE_TIPO $ "25"))	// 7=Trancado, 8=Dispensado, 9=Cancelado; A=A Cursar
				JC7->(dBSkip())
				Loop
			EndIf
			
			// Alterado por Rafael Rodrigues em 19/Out/05 - Ignora aulas atreladas a cursos sem cobranca
			nRecJAH := JAH->( Recno() )

			if !Empty( JC7->JC7_OUTCUR ) .and. Posicione("JAH",1,xFilial("JAH")+JC7->JC7_OUTCUR,"JAH_VALOR") == "2"
				JAH->( dbGoTo( nRecJAH ) )

				JC7->( dbSkip() )
				Loop
			endif
			// Fim da alteracao
			
			JAR->( dbSetOrder(1) )
			
			if !Empty( JC7->JC7_OUTCUR )
				JAR->( dbSeek( xFilial("JAR")+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB ) )
			else
				JAR->( dbSeek( xFilial("JAR")+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI ) )
			endif
			          
			if !Empty(JC7->JC7_OUTCUR)
			   cTipoCurso := Posicione("JAH",1,xFilial("JAH")+JC7->JC7_OUTCUR,"JAH_TIPO")
			else
			   cTipoCurso := Posicione("JAH",1,xFilial("JAH")+JC7->JC7_CODCUR,"JAH_TIPO")			
			endif
			
			JAH->( dbgoto(nRecJAH ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³fazer a verificacao se o curso é de EAD, caso positivo o valor deverá ser cobrado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if cTipoCurso == "004" // curso de EAD
			   lNaoCobra := .F.
			else
    		   lNaoCobra := JC7->JC7_SITDIS == "001" .and. JC7->JC7_HORA1 >= TRB680->HORA1 .and. JC7->JC7_HORA2 <= TRB680->HORA2 .And. JC7->JC7_DIASEM $ TRB680->DIASEM .and. !JBE->JBE_TIPO$"25" .and. !( dData1 > JAR->JAR_DATA2 .or. dData2 < JAR->JAR_DATA1 )
    		endif	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ponto de Entrada AC680Cob para alterar o flag de lNaoCobra com outras validaçoes
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("AC680Cob")
				lNaoCobra := U_AC680Cob( lnaoCobra,cTipoCurso,dData1,dData2 )
			EndIf
			Do Case
				Case JC7->JC7_SITDIS == "001"
					nPosDis := __ADA

					aadd(aJC7Rec,{JC7->(Recno()),lNaoCobra})
				Case JC7->JC7_SITDIS == "002"
					nPosDis := __DEP

					aadd(aJC7Rec,{JC7->(Recno()),lNaoCobra})
				Case JC7->JC7_SITDIS == "006"
					nPosDis := __TUT

					aadd(aJC7Rec,{JC7->(Recno()),lNaoCobra})
				Case JC7->JC7_SITDIS == "010"
					nPosDis := __MES
					// O controle de boletos e feito pelo JBE, por isso nao adiciona no array aJC7Rec
					// Esse array controla a quantidade de disciplinas
					if Ascan(aNormal,{ |x| x[1] == JC7->JC7_DISCIP }) == 0
						Aadd(aNormal, { JC7->JC7_DISCIP, Ac680VlDis(JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_DISCIP, JC7->JC7_SITDIS) })
					EndIf
			EndCase

			if JAH->JAH_TIPO <> "005"
				If ! Empty(JC7->JC7_OUTCUR) 
					If aScan( aDiscip[nPosDis], {|x| x[1]+x[5]+x[6]+x[8]+x[9] == JC7->( JC7_DISCIP+JC7_OUTCUR+JC7_OUTPER )+JAR->( JAR_ANOLET+JAR_PERIOD ) } ) == 0
						JB5->( dBSeek( xFilial("JB5")+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB+"01" ) )

						aadd(aDiscip[nPosDis], { JC7->JC7_DISCIP, Ac680VlDis(JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTHAB,JC7->JC7_DISCIP, JC7->JC7_SITDIS), JC7->JC7_BOLETO, JB5->JB5_CODFIN, JC7->JC7_OUTCUR, JC7->JC7_OUTPER, lNaoCobra , JAR->JAR_ANOLET, JAR->JAR_PERIOD })
					Endif
				Else
					If aScan( aDiscip[nPosDis], {|x| x[1]+x[5]+x[6]+x[8]+x[9] == JC7->( JC7_DISCIP+JC7_CODCUR+JC7_PERLET )+JAR->( JAR_ANOLET+JAR_PERIOD ) } ) == 0
	     		    	aadd(aDiscip[nPosDis], { JC7->JC7_DISCIP, Ac680VlDis(JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,JC7->JC7_DISCIP, JC7->JC7_SITDIS), JC7->JC7_BOLETO, cCodFin        , JC7->JC7_CODCUR, JC7->JC7_PERLET, lNaoCobra, JAR->JAR_ANOLET, JAR->JAR_PERIOD })
					Endif
				Endif

	         else 
				//tratamento para curso da grade livre
				If ! Empty(JC7->JC7_OUTCUR) .AND. JAH->JAH_MAXDIS > 0 
					If aScan( aDiscip[nPosDis], {|x| x[1]+x[5]+x[6]+x[8]+x[9] == JC7->( JC7_DISCIP+JC7_OUTCUR+JC7_OUTPER )+JAR->( JAR_ANOLET+JAR_PERIOD ) } ) == 0
						JB5->( dBSeek( xFilial("JB5")+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB+"01" ) )
	
						aadd(aDiscip[nPosDis], { JC7->JC7_DISCIP, Ac680VlDis(JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTHAB,JC7->JC7_DISCIP, JC7->JC7_SITDIS), JC7->JC7_BOLETO, JB5->JB5_CODFIN, JC7->JC7_OUTCUR, JC7->JC7_OUTPER, lNaoCobra, JAR->JAR_ANOLET, JAR->JAR_PERIOD })
					Endif
				Else
					If aScan( aDiscip[nPosDis], {|x| x[1]+x[5]+x[6]+x[8]+x[9] == JC7->( JC7_DISCIP+JC7_CODCUR+JC7_PERLET )+JAR->( JAR_ANOLET+JAR_PERIOD ) } ) == 0 .AND. JAH->JAH_MAXDIS > 0
	     		    	aadd(aDiscip[nPosDis], { JC7->JC7_DISCIP, Ac680VlDis(JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,JC7->JC7_DISCIP, JC7->JC7_SITDIS), JC7->JC7_BOLETO, cCodFin        , JC7->JC7_CODCUR, JC7->JC7_PERLET, lNaoCobra, JAR->JAR_ANOLET, JAR->JAR_PERIOD })
					Endif
				Endif
         
     	    endif                         

			JC7->(dBSkip())
		ENDDO
	EndIf
    
	If ExistBlock("AC680DIS")
		U_AC680DIS( @aDiscip, @aNormal, cAliasSE1 != "SE1" )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para boletos acionados pela web³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lWeb
    	lGradeLivre := JAH->JAH_TIPO == "005" .and. JAH->JAH_MAXDIS == 0 
    else
    	lGradeLivre := JAH->JAH_TIPO == "005" .and. JAH->JAH_MAXDIS == 0 .and. Empty(aDiscip[__MES]) .and. Empty(aDiscip[__ADA]) .and. Empty(aDiscip[__DEP]) .and. Empty(aDiscip[__TUT])    
    endif
	
	If Empty(aDiscip[__MES]) .and. Empty(aDiscip[__ADA]) .and. Empty(aDiscip[__DEP]) .and. Empty(aDiscip[__TUT]) .and. !lParcMat .and. !lGradeLivre
		If lMsg
			MsgStop(STR0022+cCursoExt+"/"+cPerLetExt+STR0029) //"Ignorando registro referente ao curso: "###" - não foram encontradas disciplinas para serem processadas"
		EndIf
		If lCurExt
			Exit
		Else
			JBE->( dbSkip() )
			loop
		EndIf
	EndIf
	
	For nTipo := __MES to __ADA step -1
		If Empty(aDiscip[nTipo]) .and. ( ( !lGradeLivre .and. !lParcMat ) .or. nTipo <> __MES )
			If lMsg
				MsgStop(STR0022+cCursoExt+"/"+cPerLetExt+"/"+aPrefixo[nTipo]+STR0030) //"Ignorando registro referente ao curso: "###" - sem valor"
			EndIf
			Loop
		EndIf
		
		If nTipo == __MES
			JCC->(dBSeek(xFilial("JCC")+cCodFin))
			
			WHILE JCC->JCC_FILIAL == xFilial("JCC") .and. JCC->JCC_CODFIN == cCodFin .and. ! JCC->(Eof())
				if lProcessa
					IncProc(STR0013+JCC->JCC_CODFIN+"/"+JCC->JCC_PARCEL," ","") //"Calendário Financeiro - 1:"
				EndIf

				nParcela := VAL(JCC->JCC_PARCEL)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe ponto de entrada para o tratamento da parcela. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("AC680PARC") .And. !U_AC680PARC(nParcela, aPrefixo[nTipo])
					JCC->(dbSkip())

					Loop
				EndIf

				If ! Empty(nParc) .and. ! nParc == nParcela
					If lMsg
						MsgStop(STR0022+cCursoExt+"/"+cPerLetExt+"/"+aPrefixo[nTipo]+"/"+AllTrim(Str(nParcela))+STR0031+AllTrim(Str(nParc))) //"Ignorando registro referente ao curso: "###" - parcela diferente de "
					EndIf
					JCC->(dbSkip())
					Loop
				EndIf
				If !(nParcela == 1 .Or. lParcMat) .and. (lCurExt .Or. JBE->JBE_SITUAC <> "2" .or. (! JBE->JBE_TIPO $ "1346")) .and. !lSoDP
					If lMsg
						MsgStop(STR0022+cCursoExt+"/"+cPerLetExt+"/"+aPrefixo[nTipo]+"/"+AllTrim(Str(nParcela))+STR0032) //"Ignorando registro referente ao curso: "###" - parcela diferente da 1a. para pré-matricula"
					EndIf                                                                                               			
					JCC->(dbSkip())
					Loop
				EndIf
				
				nValor		:= 0
				nParcial	:= 0
				lCobMat		:= Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI),"JAR_COBMAT") # '2'
                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Foi habilitada a geracao do primeiro titulo de mensalidade quando nao              ³
				//³existir cobranca de matricula, quando executada rotina de Gera-Pre-Mat BOPS 143940 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				if FunName() == 'ACAA480' .and. !lCobMat .and. 	(len(aNormal) >= JAH->JAH_MAXDIS)
				   	nValor := JB5->JB5_VALOR 
				endif

				if lMatCheia .and. !lSoDP
					lDiscip		:= 	len( aNormal ) < if( empty( JAH->JAH_MAXDIS ), cMVACMXDIS, JAH->JAH_MAXDIS )				
				else
					lDiscip		:= 	( nParcela <> 1 .or. !lCobMat ) .and. !lParcMat .and. len( aNormal ) < if( empty( JAH->JAH_MAXDIS ), cMVACMXDIS, JAH->JAH_MAXDIS )
				endif

				nDivParc    := 0 
				
				if lGradeLivre // curso de grade livre com valor do numero maximo de disciplinas igual a zero ( jah_maxdis = 0 )
					lDiscip := .F.
				endif
				
				If lCurExt .Or. ! SUBSTR(JBE->JBE_BOLETO,nParcela,1) == "X" .or. cAliasSE1 <> "SE1"
					If !lDiscip
						If JB5->(dBSeek(xFilial("JB5")+cCurCob+cPerCob+cHabCob+StrZero(nParcela,2)))
							nValor := ( JB5->JB5_VALOR )
						Else
							//Se não encontrar, posiciona no registro da matricula e zera o valor, pois estava gerando
							//boleto para as parcelas não encontradas na JB5, devido ao posicionamento no registro da matricula.
							JB5->(dBSeek(xFilial("JB5")+cCurCob+cPerCob+cHabCob+"01"))
							nValor := 0
						EndIf
					Else
						aEval(aNormal,{ |x| nValor += x[2]})
					EndIF

					nValor := (nValor * (JCC->JCC_PERC/100))-if(JA6->JA6_DESTAX="1" .and. nParcela==1 .and. cPerLetExt="01",JA6->JA6_VALOR,0)
				EndIf
				
				If ( nParcela != 1 .or. !lCobMat )
					If len( aDiscip[__ADA] ) > 0 // .and. JBE->JBE_TIPO $ "25"
						If  lDiscip
							For i := 1 to len( aJC7Rec )
								aJC7Rec[i] := {aJC7Rec[i][1],.F.}
							Next i
						Else
							aAuxADA := aClone( aDiscip[__ADA] )
							aDiscip[__ADA] := {}

							For i := 1 to len( aAuxADA )
								If ! aAuxADA[i][7] // lNaoCobra
									aAdd( aDiscip[__ADA], aAuxADA[i] )
								EndIF
							Next i
						EndIF
					endif
				EndIf

				if ! Empty(nValor)
					WHILE JCC->JCC_FILIAL == xFilial("JCC") .and. JCC->JCC_CODFIN == cCodFin .and. nParcela == VAL(JCC->JCC_PARCEL) .and. ! JCC->(Eof())
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Controla em quantas vezes é dividida uma mesma parcela³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nDivParc += 1
						
						IF JCC->JCC_DATA < dDataBase .and. nParcela <> 1 .and. !lParcMat .and. cMVACTVENC <> "1"
							If lMsg
								MsgStop(STR0022+cCursoExt+"/"+cPerLetExt+"/"+aPrefixo[nTipo]+"/"+AllTrim(Str(nParcela))+STR0033) //"Ignorando registro referente ao curso: "###" - parcela vencida"
							EndIf
							JCC->(dbSkip())
							Loop
						ENDIF
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Na primeira parcela foi controlado o desconto da taxa, da segunda em diante o sistema irá aplicar o percentual³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nDivParc > 1 .And. JCC->JCC_PERC > 0  .And. JCC->JCC_PERC < 100
							nValor := 0
							nParcial	:= 0
							If !lDiscip
								nValor := JB5->JB5_VALOR
							Else
    							aEval(aNormal,{ |x| nValor += x[2]})
							EndIF

							nValor := ( nValor * (JCC->JCC_PERC/100) )
						EndIf

						if lProcessa
							IncProc(STR0015+JCC->JCC_CODFIN+"/"+JCC->JCC_PARCEL," ","") //"Calendário Financeiro - 2:"
						EndIf
						
						If ExistBlock("AC680PCL") .and. !ExecBlock("AC680PCL",.f.,.f.,{ cNumRAExt, cCursoExt, cPerLetExt, aPrefixo[nTipo], nParcela } )
							If lMsg
								MsgStop(STR0022+cCursoExt+"/"+cPerLetExt+STR0028) //"Ignorando registro referente ao curso: "###" por filtro do usuário"
							EndIf
							JCC->(dbSkip())
							Loop
						Endif
						
						aBolsa 		:= {0,0,0,0,"","","","N",0,0}
						aClientes	:= {} 
						aRespons    := {}
						nPercent	:= 100   

						JC5->(dbSeek(xFilial("JC5")+cNumRAExt))

						WHILE JC5->JC5_FILIAL == xFilial("JC5") .and. JC5->JC5_NUMRA == cNumRAExt .and. ! JC5->(Eof())
							if lProcessa
								IncProc(STR0016+JC5->JC5_NUMRA+"/"+JC5->JC5_TIPBOL," ","") //"Bolsas por Aluno:"
							EndIf
							    
							//If Empty(JC5->JC5_CURSO) .or. JC5->JC5_CURSO == JBE->JBE_CODCUR							
						If ExistBlock("A680BolCur")
							lDescBolsa := ExecBlock("A680BolCur", .F., .F.,{JBE->JBE_CODCUR, JC5->JC5_CURSO})	
						EndIf
						     
						If ((FunName()="ACAA810" .And. Empty(JC5->JC5_CURSO)) .Or. JC5->JC5_CURSO == JBE->JBE_CODCUR .or. lDescBolsa)
						
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Se a bolsa ainda for valida ou nao houver validade informada, realiza o desconto³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
								IF JC5->JC5_DTVAL1 <= JCC->JCC_DATA .and. JC5->JC5_DTVAL2 >= JCC->JCC_DATA .Or. (Empty(JC5->JC5_DTVAL1) .And. Empty(JC5->JC5_DTVAL2))
									JC4->(dBSeek(xFilial("JC4")+JC5->JC5_TIPBOL))

									IF JC4->JC4_TPCONV $ "3|4" //3=Fies; 4=Profae
										aBolsa[__PERFIES] += JC5->JC5_PERBOL
										aBolsa[__VLFIES]  += JC5->JC5_VLRBOL   
									Elseif JC4->JC4_TPCONV == "5" 
								   		aBolsa[__PERPROU] += JC5->JC5_PERBOL
										aBolsa[__VLPROU]  += JC5->JC5_VLRBOL 
									Elseif ! JC4->JC4_TPCONV == "2" .or. Empty(JC5->JC5_CLIENT) .or. Empty(JC5->JC5_LOJA)
										aBolsa[__PERBOLSA] += JC5->JC5_PERBOL
										aBolsa[__VLBOLSA]  += JC5->JC5_VLRBOL   
									Else
										lValBolsa := .T.    //  Validacao de Bolsa
										If (JC5->JC5_CLIENT+JC5->JC5_LOJA == JA2->JA2_ClIENT+JA2->JA2_LOJA) .And. If(JC4->JC4_TPCONV == "2",lBolEmp,.T.)        // Atualiza o Array de Bolsa quando o Cliente = Aluno
											aBolsa[__PERBOLSA] += JC5->JC5_PERBOL
											aBolsa[__VLBOLSA]  += JC5->JC5_VLRBOL 
										Else
											lBxBolsa := .T.  //  Validacao para Baixa do Titula de Bolsa
										EndIF
											
										if JC4->JC4_TPCONV $ "2" //Se for bolsa "Tipo Empresa", adiciona o quinto valor do array como "2" para indicar que esse cliente eh "Cliente Empresa"
											aadd(aClientes,{JC5->JC5_CLIENT,JC5->JC5_LOJA,JC5->JC5_PERBOL,JC5->JC5_VLRBOL, "2"}) //O quinto valor do array indica que: 1=Cliente Aluno; 2=Cliente Empresa
											lEmpBolsa := .T.  //  Validacao para Geracao do Valor da Bolsa
										else
											aadd(aClientes,{JC5->JC5_CLIENT,JC5->JC5_LOJA,JC5->JC5_PERBOL,JC5->JC5_VLRBOL, "1"}) //O quinto valor do array indica que: 1=Cliente Aluno; 2=Cliente Empresa
											ncli := Len(aClientes)
										endif
									EndIF

									aBolsa[__LIQBRU] := JC4->JC4_LIQBRU
									aBolsa[__CONVEN] := JC4->JC4_CONVEN
									aBolsa[__BXAUT]  += JC4->JC4_BAIXA
																											                                                                                                           
								ENDIF
							ENDIF
							If Empty(Alltrim(JC5->JC5_MATR)) .Or. JC5->JC5_MATR == "1" //Permite gerar matricula com valor da bolsa
										aBolsa[__VLBXMAT] := "S"
							Endif  
							If (FunName()="ACAA810" .And. Empty(JC5->JC5_CURSO)) //Matricula em Lote, Associação do Curso á Bolsa.
								RecLock("JC5",.F.)
								JC5->JC5_CURSO:= JBE->JBE_CODCUR
								JC5->(MsUnLock())
							EndIf
							JC5->(dBSkip())
						ENDDO
                        
						// adicionar aClientes os responsaveis financeiros
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Efetua Verificações relacionando Aluno aos responsáveis Financeiros encontrados na JC1 para posterior geração de Títulos.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JC1->( dbSetOrder(1) )
						JC1->( dbSeek(xFilial("JC1") + JA2->JA2_NUMRA ) )
		
						while JC1->( !eof() .and. JC1_FILIAL + JC1_NUMRA == xFilial("JC1") + JA2->JA2_NUMRA )
							If JC1->JC1_TIPO $ '23' // Responsaveis financeiros ou ambos
								// Adiciona valores relacionados a responsáveis Financeiros no Array
								AaDD( aClientes, { JC1->JC1_CLIENT,	JC1->JC1_LOJA,JC1->JC1_PERC,0,"1" } )
								AaDD( aRespons, { JC1->JC1_CLIENT,	JC1->JC1_LOJA } )
							EndIf	
							JC1->( dbSkip() )
						end

                        aEval(aClientes,{ |x| If( x[5] == "1", nPercent -= x[3], nPercent -= 0 ) })
                        
                        If lValBolsa //  Validacao de Bolsa
							// Validacao para nao gerar titulos duplicados quando possui cliente igual
							If aScan(aClientes, {|x| x[1] + x[2] == JA2->JA2_ClIENT+JA2->JA2_LOJA } ) == 0
								//Verifica se é um título de MAT se a bolsa não se aplica ao título
								if !(aBolsa[__VLBXMAT] == "N" .and. (nParcela == 1 .Or. lParcMat) .and. (JC5->JC5_CLIENT <> JA2->JA2_CLIENT))
									If nPercent > 0
										aadd(aClientes,{JA2->JA2_ClIENT,JA2->JA2_LOJA,nPercent,0, "1"}) //O quinto valor do array indica que: 1=Cliente Aluno; 2=Cliente Empresa
									EndIf	
								else
									If nPercent > 0
										aClientes[ncli] := (aClientes,{JA2->JA2_ClIENT,JA2->JA2_LOJA,nPercent,0, "1"}) //O quinto valor do array indica que: 1=Cliente Aluno; 2=Cliente Empresa
									EndIf	
								endif
							EndIf			
							
						Else								
							If nPercent > 0
								aadd(aClientes,{JA2->JA2_ClIENT,JA2->JA2_LOJA,nPercent,0, "1"}) //O quinto valor do array indica que: 1=Cliente Aluno; 2=Cliente Empresa
							EndIf
						EndIf
						
						For nCount := 1 to Len(aClientes)
							if nValor-nParcial > 0
								SA1->(dBSeek(xFilial("SA1")+aClientes[nCount][1]+aClientes[nCount][2]))
								
								aDesc := {}
								
								If ( aClientes[nCount][1]+aClientes[nCount][2] == JA2->JA2_ClIENT+JA2->JA2_LOJA  .and. if( Len(aClientes) == 1,If(JC4->JC4_TPCONV == "2",lBolEmp,.T.),.T.)).or. ; // Define o valor do titulo antes de gerar o resto dos campos									
									aScan(aRespons, {|x| x[1] + x[2] == aClientes[nCount][1]+aClientes[nCount][2] } ) > 0
									nValorSE1 := nValor-nParcial
								Else
									nValorSE1 := aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)
								EndIf
								
								lgerou := AC680GERT(aPrefixo[nTipo],nParcela,,@lParcMat,lDiscip,lCurExt,cCursoExt,cPerLetExt,cAliasSE1, @aDesc, @lPref, nValorSE1, lSoDP)
								
								if lgerou
								// Caso nao tenha gerado titulos na SE1, controla quantos numeros devem ser devolvidos aa SXE e SXF.
									if cAliasSE1 != "SE1"
										nRollBack++
									endif								
									
									If (aClientes[nCount][1]+aClientes[nCount][2] == JA2->JA2_ClIENT+JA2->JA2_LOJA  .and. if(Len(aClientes) == 1,If(JC4->JC4_TPCONV == "2",lBolEmp,.T.),.T.) ) .or.; // Se for aluno ou responsavel financeiro
   									   aScan(aRespons, {|x| x[1] + x[2] == aClientes[nCount][1]+aClientes[nCount][2] } ) > 0 										
										(cAliasSE1)->E1_VALOR	:= If(JC4->JC4_TPCONV == "2" .And. lBolEmp,nValorSE1, If(aClientes[nCount][3] > 0,((aClientes[nCount][3]/100)*nValorSE1), nValorSE1) )
										(cAliasSE1)->E1_VLMULTA	:= ((nMV_ACMULTA / 100) * (cAliasSE1)->E1_VALOR)
										(cAliasSE1)->E1_VALJUR	:= ((nMV_TXPER / 100) * (cAliasSE1)->E1_VALOR)
										(cAliasSE1)->E1_SALDO	:= (cAliasSE1)->E1_VALOR
										(cAliasSE1)->E1_VLCRUZ	:= (cAliasSE1)->E1_VALOR
																				
										If (cAliasSE1)->E1_PREFIXO == 'MAT' .AND.  aBolsa[__VLBXMAT] != "S"										
											lHist	:= .F.
										Endif
										
										If lHist											
											If ! aBolsa[__CONVEN] == "1" .or. empty(aDiscip[__DEP])
												If aBolsa[__PERFIES] > 0 .and. aBolsa[__PERBOLSA] > 0 	//Verifica se possui FIES e BOLSA incluidos como Porcentagem
													(cAliasSE1)->E1_HIST   := STR0017+AllTrim(STR(aBolsa[__PERFIES],3,0))+'% / ' + STR0018+AllTrim(STR(aBolsa[__PERBOLSA],3,0))+'%' //'Fies ###%' / 'Bolsa ###% '
												ElseIf aBolsa[__VLFIES] > 0 .and. aBolsa[__VLBOLSA] > 0 //Verifica se possui FIES e BOLSA incluidos como Valor
													(cAliasSE1)->E1_HIST   := STR0017+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLFIES],15,2))+ ' / ' +STR0018+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLBOLSA],15,2)) //'Fies '###' / ''Bolsa '###
												ElseIf aBolsa[__PERFIES] > 0 .and. aBolsa[__VLBOLSA] > 0 	//Verifica se possui FIES incluido como porcentagem e BOLSA como valor
													(cAliasSE1)->E1_HIST   := STR0017+AllTrim(STR(aBolsa[__PERFIES],3,0))+'% / ' + STR0018+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLBOLSA],15,2)) //'Fies '###' / ''Bolsa '###
												ElseIf aBolsa[__PERBOLSA] > 0 .and. aBolsa[__VLFIES] > 0 	//Verifica se possui BOLSA incluido como porcentagem e FIES como valor										
													(cAliasSE1)->E1_HIST   := STR0018+AllTrim(STR(aBolsa[__PERBOLSA],3,0))+'% / ' + STR0017+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLFIES],15,2)) //'Fies '###' / ''Bolsa '###										
												ElseIf aBolsa[__PERFIES] > 0
													(cAliasSE1)->E1_HIST   := STR0017+AllTrim(STR(aBolsa[__PERFIES],3,0))+'%' //'Fies '
												Elseif aBolsa[__VLFIES] > 0
													(cAliasSE1)->E1_HIST   := STR0017+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLFIES],15,2)) //'Fies '
												ElseIf aBolsa[__PERBOLSA] > 0
													(cAliasSE1)->E1_HIST   := STR0018+AllTrim(STR(aBolsa[__PERBOLSA],3,0))+'%' //'Bolsa '
												ElseIf aBolsa[__VLBOLSA] > 0
													(cAliasSE1)->E1_HIST   := STR0018+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLBOLSA],15,2)) //'Bolsa '
												EndIf
											EndIf
	                                    Endif
									Else
										(cAliasSE1)->E1_VALOR	:= aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)
										(cAliasSE1)->E1_VLMULTA	:= ((nMV_ACMULTA / 100) * (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)))
										(cAliasSE1)->E1_VALJUR	:= ((nMV_TXPER / 100) * (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)))
										(cAliasSE1)->E1_SALDO	:= aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)
										(cAliasSE1)->E1_VLCRUZ	:= aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)										
										nParcial += (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor))
									EndIf
									
									// Se o valor for por disciplinas, nao concede descontos. (Ver parametro MV_ACVALOR)
									If ( len(aNormal) >= if(empty(JAH->JAH_MAXDIS) .and. !lGradeLivre,cMVACMXDIS,JAH->JAH_MAXDIS) ) .Or. GetNewPar( "MV_ACVALOR", .F. ) // Considera o desconto do Curso Vigente X Financeiro para titulos com prefixo DIS, DEP, TUT e ADA.
										// Tem de ficar aqui pq o desconto por percentual e calculado sobre o valor E1_VALOR
										If ! Empty(JB5->JB5_PAGTO1)
											(cAliasSE1)->E1_DTDESC1  := RetData(JCC->JCC_DATA,JB5->JB5_PAGTO1,JB5->JB5_TPPAG1, Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_CALACA") )
											(cAliasSE1)->E1_DESCON1 := Iif(Empty(JB5->JB5_PERC1),Iif(JB5->JB5_DESC1 > (cAliasSE1)->E1_VALOR, (cAliasSE1)->E1_VALOR, JB5->JB5_DESC1 ),((JB5->JB5_PERC1/100) * (cAliasSE1)->E1_VALOR))
										EndIF                          
	
										If ! Empty(JB5->JB5_PAGTO2)
											(cAliasSE1)->E1_DTDESC2 := RetData(JCC->JCC_DATA,JB5->JB5_PAGTO2,JB5->JB5_TPPAG2, Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_CALACA"))
											(cAliasSE1)->E1_DESCON2 := Iif(Empty(JB5->JB5_PERC2),Iif(JB5->JB5_DESC2 > (cAliasSE1)->E1_VALOR, (cAliasSE1)->E1_VALOR, JB5->JB5_DESC2 ),((JB5->JB5_PERC2/100) * (cAliasSE1)->E1_VALOR))
										EndIf
	
										If ! Empty(JB5->JB5_PAGTO3)
											(cAliasSE1)->E1_DTDESC3 := RetData(JCC->JCC_DATA,JB5->JB5_PAGTO3,JB5->JB5_TPPAG3, Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_CALACA"))
											(cAliasSE1)->E1_DESCON3 := Iif(Empty(JB5->JB5_PERC3),Iif(JB5->JB5_DESC3 > (cAliasSE1)->E1_VALOR, (cAliasSE1)->E1_VALOR, JB5->JB5_DESC3 ),((JB5->JB5_PERC3/100) * (cAliasSE1)->E1_VALOR))
										EndIf
									Endif  
									
									// Se for convênio e possuir Dependência então perde a bolsa.
									If ! aBolsa[__CONVEN] == "1" .OR. empty(aDiscip[__DEP])

										//Se for Diferente de "2", caso tenha Bolsa, significa que para este cliente a Bolsa associada nao eh do tipo empresa
										//Verifica tambem se a Bolsa e 100% e se a Baixa do titulo de bolsa devera ser feita,										
										//Sendo assim permite gravar o Valor da Bolsa.
								   		If (aClientes[nCount][5] <> "2" .Or. aClientes[nCount][3] == 100 .Or. !lBxBolsa)
											If (cAliasSE1)->E1_PREFIXO == "MAT"
												If aBolsa[__VLBXMAT] == "S"
												
													(cAliasSE1)->E1_VLBOLSA := aBolsa[__VLBOLSA] + ((aBolsa[__PERBOLSA]/100)*if(aBolsa[__LIQBRU]=="1",(cAliasSE1)->E1_VALOR-(cAliasSE1)->E1_DESCON1,(cAliasSE1)->E1_VALOR))
												EndIf
											else
											
												(cAliasSE1)->E1_VLBOLSA := aBolsa[__VLBOLSA] + ((aBolsa[__PERBOLSA]/100)*if(aBolsa[__LIQBRU]=="1",(cAliasSE1)->E1_VALOR-(cAliasSE1)->E1_DESCON1,(cAliasSE1)->E1_VALOR))
											Endif
										EndIf 
										(cAliasSE1)->E1_VLFIES :=  aBolsa[__VLFIES] + ((aBolsa[__PERFIES]/100)*if(aBolsa[__LIQBRU]=="1",nValor-(cAliasSE1)->E1_DESCON1,nValor))
										If lProu
											(cAliasSE1)->E1_VLPROU :=  aBolsa[__VLPROU] + ((aBolsa[__PERPROU]/100)*if(aBolsa[__LIQBRU]=="1",nValor-(cAliasSE1)->E1_DESCON1,nValor))
										Endif
									Endif

									lValBolsa := .F.  // Retorno o Flag para o Padrão .F.

									If lPref
		                                For nLaco:= 1 To 3
											If len(aDesc[nLaco]) > 0
												(cAliasSE1)->&("E1_DESCON" + cValToChar( nLaco )) := Iif(Len(aDesc[nLaco]) > 0, Iif(aDesc[nLaco,2] > 1, Iif(aDesc[nLaco,2] > nValor, nValor, aDesc[nLaco,2]),(aDesc[nLaco,2] * nValor)), 0)
											EndIf
										Next nLaco
									EndIf
									
									(cAliasSE1)->(MsUnlock())
									// Data 30/01/08
									//criacao de PE para o IBTA para alterar a SE1 antes de realizar a baixa automatica de bolsa 100%
									// pois o AC680GRV estava alterando o valor da SE1 após a baixa, sendo assim, a baixa estava sendo gerada com o valor anterior
									// causando divergencia de valores na SE1 e SE5
									If ExistBlock("AC680VBX")
										ExecBlock("AC680VBX",.F.,.F.)
									EndIf
																									
									//Se Baixa Automatica e Bolsa 100% Ou Validacao Bolsa ou Validacao baixa titulo de bolsa, baixa os titulos
									If (( "1"$aBolsa[__BXAUT] ) .and. ( (cAliasSE1)->E1_VLBOLSA + (cAliasSE1)->E1_VLFIES + If(lProu,(cAliasSE1)->E1_VLPROU,0) = if(aBolsa[__LIQBRU]=="1",(cAliasSE1)->E1_VALOR-(cAliasSE1)->E1_DESCON1,(cAliasSE1)->E1_VALOR ) )) .Or. (( "1"$aBolsa[__BXAUT] ) .And. lEmpBolsa .And. !lBxBolsa .And. aClientes[nCount][5] <> "2" )
									    If (cAliasSE1)->E1_PREFIXO == "MAT"
										    If aBolsa[__VLBXMAT] == "S" //Existe alguma bolsa que pode ser baixada na parcela de matricula
											    aAreaSA1	:= SA1->( GetArea() )
											    aAreaSE1	:= SE1->( GetArea() )
											    aAreaJA2	:= JA2->( GetArea() )
											    aAreaJBE	:= JBE->( GetArea() )
											    
										    	aValTitulo := {0,0,0}
												aBaixa 	   := {"DAC", "", "", "", (cAliasSE1)->E1_EMISSAO, (cAliasSE1)->E1_EMISSAO, "BAIXA REF - "+(cAliasSE1)->E1_HIST,(cAliasSE1)->E1_VALOR,0,0,0,0}
												cTitulo    := FaBaixaCR(aValTitulo,aBaixa,.F.,.F.,.F.)
		
												FA070Aca()
												
												SA1->( RestArea( aAreaSA1 ) )
												SE1->( RestArea( aAreaSE1 ) )
												JA2->( RestArea( aAreaJA2 ) )
												JBE->( RestArea( aAreaJBE ) )
											Endif
										Else
										    aAreaSA1	:= SA1->( GetArea() )
										    aAreaSE1	:= SE1->( GetArea() )
										    aAreaJA2	:= JA2->( GetArea() )
										    aAreaJBE	:= JBE->( GetArea() )
										    
									    	aValTitulo := {0,0,0}
											aBaixa 	   := {"DAC", "", "", "", (cAliasSE1)->E1_EMISSAO, (cAliasSE1)->E1_EMISSAO, "BAIXA REF - "+(cAliasSE1)->E1_HIST,(cAliasSE1)->E1_VALOR,0,0,0,0}
											cTitulo    := FaBaixaCR(aValTitulo,aBaixa,.F.,.F.,.F.)
											FA070Aca()
											
											SA1->( RestArea( aAreaSA1 ) )
											SE1->( RestArea( aAreaSE1 ) )
											JA2->( RestArea( aAreaJA2 ) )
											JBE->( RestArea( aAreaJBE ) )
										Endif
									Endif
									
									lEmpBolsa := .F.  // Retorno o Flag para o Padrão .F.
									
									If ExistBlock("AC680GRV")
										ExecBlock("AC680GRV",.F.,.F.)
									EndIf
									
									if (cAliasSE1)->( !deleted() )
										if ! lWeb
											aadd(aTitulo,(cAliasSE1)->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM))
										else
											// customizado para web, sera passado como parametro para funcao acawcrypt()
											aadd(aTitulo,(cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO))
										endif
									endif
								endif// if lGerou
							endif
						Next nCount

						JCC->(dbSkip())
					EndDo
		
					lBxBolsa := .F. // Retorno o Flag para o Padrão .F.
								
					If !lCurExt .and. cAliasSE1 == "SE1" .and. lgerou
						If ExistBlock("ACAtAlu1")
							U_ACAtAlu1("JBE")
						EndIf
						
						JBE->(RecLock("JBE",.F.))
						JBE->JBE_BOLETO := Substr(JBE->JBE_BOLETO,1,nParcela-1)+"X"+Substr(JBE->JBE_BOLETO,nParcela+1)
						JBE->(MsUnLock())
						
						If ExistBlock("ACAtAlu2")
							U_ACAtAlu2("JBE")
						EndIf
					EndIf
				Else
					If lMsg
						MsgStop(STR0022+cCursoExt+"/"+cPerLetExt+"/"+aPrefixo[nTipo]+STR0030+STR0034+JCC->JCC_PARCEL) //"Ignorando registro referente ao curso: "###" - sem valor - parcela: XX"
					EndIf
					WHILE JCC->JCC_FILIAL == xFilial("JCC") .and. JCC->JCC_CODFIN == cCodFin .and. nParcela == VAL(JCC->JCC_PARCEL) .and. ! JCC->(Eof())
						If lProcessa
							IncProc(STR0019+JCC->JCC_CODFIN+"/"+JCC->JCC_PARCEL," ","") //"Calendário Financeiro - 3:"
						EndIf

						JCC->(dbSkip())
					EndDo
				EndIf
			EndDo
			
		Else    
			
			SA1->(dBSeek(xFilial("SA1")+JA2->JA2_ClIENT+JA2->JA2_LOJA))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe ponto de entrada para o trata- ³
			//³ mento do array que contem as disciplinas.         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("AC680DP")
				aDiscip := U_AC680DP(aDiscip, nTipo, cAliasSE1 == "SE1")
			EndIf
			
			For i := 1 to len( aDiscip[nTipo] )
			
				If aDiscip[nTipo][i][7]
					//se posição aDiscip[nTipo][i][7] = .T. não gerar titulo (lNaoCobra) 
					Loop
				EndIf
				JCC->(dBSeek(xFilial("JCC")+aDiscip[nTipo][i][4]))
				
				dDataDis := Posicione("JAR",1,xFilial("JAR")+aDiscip[nTipo][i][5]+aDiscip[nTipo][i][6],"JAR_DATA1")
				
				JAR->(dbSeek(xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI))
				
				WHILE JCC->JCC_FILIAL == xFilial("JCC") .and. JCC->JCC_CODFIN == aDiscip[nTipo][i][4] .and. ! JCC->(Eof())
					if lProcessa
						IncProc(STR0013+JCC->JCC_CODFIN+"/"+JCC->JCC_PARCEL," ","") //"Calendário Financeiro - 1:"
					EndIf
					
					nParcela := VAL(JCC->JCC_PARCEL)
				   
					If (! Empty(nParc) .and. ! nParc == nParcela) .or.;
						(nParcela == 1 .and. JAR->JAR_DATA2 > dDataDis .and. Posicione("JAH",1,xFilial("JAH")+aDiscip[nTipo][i][5],"JAH_TIPO") == '001' .and. !GetNewPar("MV_ACCOBDP", .F.))  //MV_ACCOBDP - Parametro indica se gera o primeiro titulo referente a "Matricula" de DP ou TUTORIA
						If lMsg
							MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+aPrefixo[nTipo]+"/"+AllTrim(Str(nParcela))) //"Ignorando registro referente ao curso: "
						EndIf
						JCC->(dbSkip())
						Loop
					EndIf
					
					nParcDis := nParcela
					
					If nParcela > 1 .and. JAR->JAR_DATA2 > dDataDis .and. Posicione("JAH",1,xFilial("JAH")+aDiscip[nTipo][i][5],"JAH_TIPO") == '001' .and. !GetNewPar("MV_ACCOBDP", .F.)  //MV_ACCOBDP - Parametro indica se gera o primeiro titulo referente a "Matricula" de DP ou TUTORIA
						nParcDis --
					EndIF
					
					If (Substr(aDiscip[nTipo][i][3],nParcDis,1) <> "X" .or. cAliasSE1 <> "SE1") .and. ! Empty(aDiscip[nTipo][i][2])
						WHILE JCC->JCC_FILIAL == xFilial("JCC") .and. JCC->JCC_CODFIN == aDiscip[nTipo][i][4] .and. nParcela == VAL(JCC->JCC_PARCEL) .and. ! JCC->(Eof())
							if lProcessa
								IncProc(STR0015+JCC->JCC_CODFIN+"/"+JCC->JCC_PARCEL," ","") //"Calendário Financeiro - 2:"
							EndIf
							
							IF (JCC->JCC_DATA < dDataBase .and. cMVACTVENC <> "1" .and. !ExistBlock( "AC680VCT"))
								If lMsg
									MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+"/"+aPrefixo[nTipo]+"/"+AllTrim(Str(nParcela))+STR0033) //"Ignorando registro referente ao curso: "###" - parcela vencida"
								EndIf
								JCC->(dbSkip())
								Loop
							ENDIF
							
							If ExistBlock("AC680PCL") .and. !ExecBlock("AC680PCL",.f.,.f.,{ JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, aPrefixo[nTipo], nParcela } )
								If lMsg
									MsgStop(STR0022+JBE->JBE_CODCUR+"/"+JBE->JBE_PERLET+STR0028) //"Ignorando registro referente ao curso: "###" por filtro do usuário"
								EndIf
								JCC->(dbSkip())
								Loop
							Endif
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Inserir um controlador de parcelas geradas para evitar que sejam geradas 2 parcelas para o mesmo mes³
							//³Isto acontece caso exista alguma baixa parcial seguida de matricula de uma nova disciplina          ³
							//³Parametros : Numero Ra, Numero da Parcela, Tipo                                                     ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nPosGer := aScan( aParcGer, {|x| x[1] == JA2->JA2_NUMRA .and. x[2] == nParcDis .AND. x[3] == aDiscip[nTipo][i][1] } )
							
							if nPosGer == 0
								aDesc := {}

								lgerou := AC680GERT(aPrefixo[nTipo], nParcDis, aDiscip[nTipo][i][1], @lParcMat,lDiscip,lCurExt,cCursoExt,cPerLetExt,cAliasSE1, @aDesc, @lPref, nValorSE1, lSoDP)
								
								if lgerou
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Guarda a ultima geracao para ser comparada em uma nova interação³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									AADD( aParcGer, { JA2->JA2_NUMRA, nParcDis, aDiscip[nTipo][i][1] } )                                
								
									// Caso nao tenha gerado titulos na SE1, controla quantos numeros devem ser devolvidos aa SXE e SXF.
									if cAliasSE1 != "SE1"
										nRollBack++
									endif
								
									(cAliasSE1)->E1_VALOR	:= aDiscip[nTipo][i][2]
									(cAliasSE1)->E1_VLMULTA	:= ((nMV_ACMULTA / 100)	* aDiscip[nTipo][i][2])
									(cAliasSE1)->E1_VALJUR	:= ((nMV_TXPER   / 100)	* aDiscip[nTipo][i][2])
									(cAliasSE1)->E1_SALDO	:= aDiscip[nTipo][i][2]
									(cAliasSE1)->E1_VLCRUZ	:= aDiscip[nTipo][i][2]
	
									nValor := (cAliasSE1)->E1_VALOR
	
									If lPref
										For nLaco := 1 To 3
											If len(aDesc[nLaco]) > 0
												(cAliasSE1)->&("E1_DESCON" + cValToChar( nLaco )) := Iif(Len(aDesc[nLaco]) > 0, Iif(aDesc[nLaco,2] > 1, Iif(aDesc[nLaco,2] > nValor, nValor, aDesc[nLaco,2]),(aDesc[nLaco,2] * nValor)), 0)
											EndIf    
										Next nLaco
									EndIf
									
									(cAliasSE1)->(MsUnlock())
								
									if cAliasSE1 == "SE1"
										If ExistBlock("AC680GRV")
											ExecBlock("AC680GRV",.F.,.F.)
										EndIf
									endif
								
									if (cAliasSE1)->( !deleted() )
										if ! lWeb
											aAdd(aTitulo, (cAliasSE1)->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM))
										else
											aAdd(aTitulo, (cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO))
										endif
									endif          
								endif // termina o if no nposger - verifica se ja foi processado
			                endif
							JCC->(dbSkip())
						EndDo
						
						if cAliasSE1 == "SE1" .AND. lgerou
							For nCount := 1 to len(aJC7Rec)
								If ! aJC7Rec[nCount][2] // ! lNaoCobra
									JC7->(dbGoto(aJC7Rec[nCount][1]))
									JC7->(RecLock("JC7",.F.))
									JC7->JC7_BOLETO := Substr(JC7->JC7_BOLETO,1,nParcDis-1)+"X"+Substr(JC7->JC7_BOLETO,nParcDis+1)
									JC7->(MsUnLock())
								EndIf
							Next nCount
						endif
					Else
						WHILE JCC->JCC_FILIAL == xFilial("JCC") .and. JCC->JCC_CODFIN == aDiscip[nTipo][i][4] .and. nParcela == VAL(JCC->JCC_PARCEL) .and. ! JCC->(Eof())
							If lProcessa
								IncProc(STR0019+JCC->JCC_CODFIN+"/"+JCC->JCC_PARCEL," ","") //"Calendário Financeiro - 3:"
							EndIf
							JCC->(dbSkip())
						EndDo
					EndIf
					
				ENDDO
			Next i
		EndIf
	Next nTipo
	
	If lCurExt
		Exit
	Else
		JBE->(dbSkip())
	EndIf
ENDDO

// Caso nao tenha gerado titulos na SE1, devolve as numeracoes ao SXE e SXF.
if cAliasSE1 != "SE1"
	for i := 1 to nRollBack
		RollBackSX8()
	next i
endif

TRB680->(dbCloseArea())

// Apaga os arquivos de trabalho
Ferase(cArqTmp + GetDbExtension())
Ferase(cArqTmp + OrdBagExt())

RestArea(aAreaAnt)

if ( FunName() == "ACAA680" )
	AC680ExibLog( aExibirLog )
end
                                            
if FUNNAME()=="ACAA680" .and. EXISTBLOCK("AC680LOG")
    U_AC680LOG(@aMenVarLog)
end

Return aTitulo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC680ExibLog ºAutor  ³Yale Amorim      º Data ³  29/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Esta rotina exibe um log (em forma de itens de um listbox) º±±
±±º          ³ contendo todos os alunos que nao possui cadastro no calen- º±±
±±º          ³ dário financeiro.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AC680BOLET - Esta contido neste mesmo fonte.               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC680ExibLog( aLog )

local oDlg, oLog, oFont, oLBox
local nC1, nC2, nC3
local cItem
local aPeriodos, aAlunos, aItems := {}

default aLog := {}

If Len( aLog ) > 0

	if MsgYesNo( "Há alunos que nao possui cadastro no calendário financeiro. Gostaria de verifica-los neste momento?", "Exibir lista" ) 
		aLog := ASort( aLog,,,{ |x,y| x[2] < y[2] } )
		
		for nC1 := 1 to Len( aLog )
			cItem := aLog[ nC1,2 ]
			AAdd( aItems, cItem )
			aPeriodos := aLog[ nC1,3 ]
			aPeriodos := ASort( aPeriodos,,,{ |x,y| x[1] < y[1] } )			

			for nC2 := 1 to Len( aPeriodos )
				cItem := Space(3)
				cItem += "Periodo Letivo: "
				cItem += aPeriodos[nC2,1]
				AAdd( aItems, cItem )
				aAlunos := aPeriodos[nC2,2]
				aAlunos := ASort( aAlunos,,,{ |x,y| x[2] < y[2] } )
				
				for nC3 := 1 to Len( aAlunos )
					cItem := Space(6)
					cItem += aAlunos[nC3,1]
					cItem += " - "
					cItem += aAlunos[nC3,2]
					AAdd( aItems, cItem )
				next
			next
		next
		
		DEFINE MSDIALOG oDlg FROM 92,69 TO 345,500 TITLE "Log" PIXEL
		DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Foi escolhido ser apresentado em um LISTBOX e não MEMO por motivo de limite da    ³
		//³ capacidade da variavel.                                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 15,0 LISTBOX oLBox ITEMS aItems SIZE 217,112 PIXEL OF oDlg

		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, {|| oDlg:End() }, {|| oDlg:End() } )
	EndIf
EndIf

return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC680GERT ºAutor  ³Edney S. Souza      º Data ³  01/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina unica para gravar os dados comuns entre titulo de   º±±
±±º          ³ MAT, MES e DEP, ADA, TUT                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA680                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Icaro      ³15/09/06³096617³Feito a melhoria para que nos titulos com ³±±
±±³ Queiroz    ³        ³099879³prefixos = DEP, TUT e ADA, seja gravado os³±±
±±³            ³        ³      ³campos referente ao desconto.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Tiago      ³10/10/06³ 00000³Inserido no parametro (valor do titulo)   ³±±
±±³ Bandeira   ³        ³100759³Feito a melhoria para que nos titulos com ³±±
±±³            ³        ³      ³prefixos = DIS, seja gravado os campos    ³±± 
±±³            ³        ³      ³referente ao desconto.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC680GERT(cPrefixo, nParcela, cDiscip, lParcMat,lDiscip,lCurExt,cCursoExt,cPerLetExt,cAliasSE1, aDesc, lPref, nValor, lSoDP)

Local dDataVenc									// Data de vencimento do titulo
Local lGeraNovo := GetNewPar("MV_ACNVNUM",.T.)	// Parametro que informa se a cada titulo gera um novo numero

												// independente da parcela. 
Local lGerou	:= .F.
Local cParc
Local nTamE1Parc:= TamSx3("E1_PARCELA")[1] 
Local lGeraTit  := .F.

default cDiscip 	:= ""
default cAliasSE1 	:= "SE1"
default lSoDP		:= .F.

If cMV1DUP == NIL
	cMV1DUP	:= GETMV("MV_1DUP")
EndIf

If aPrefixo == NIL
	aPrefixo 	:= ACPrefixo()
EndIf

cSE1PREFIXO := Iif((nParcela == 1 .Or. lParcMat) .and. cPrefixo == aPrefixo[__MES], aPrefixo[__MAT], cPrefixo)
If cSE1PREFIXO == aPrefixo[__MES] .and. lDiscip
	cSE1PREFIXO := aPrefixo[__DIS]
EndIf

If lGeraNovo
	if cAliasSE1 == "SE1"
		cSE1NUM     := GETSX8NUM("SE1","E1_NUM")
	else
		cSE1NUM     := StrZero( nParcela, 6 )
	endif
Else
	If cSE1NUM == Nil
		if cAliasSE1 == "SE1"
			cSE1NUM     := GETSX8NUM("SE1","E1_NUM")
		else
			cSE1NUM     := StrZero( nParcela, 6 )
		endif
	Endif
Endif

//alterado para gerar o numero da parcela (qdo MV1DUP=="1") conforme segue:
//tamanho do campo = 1: gera parcela 1,2,3,4,5,6,7,8,9,A,B,C,...                        
//tamanho do campo = 2: gera parcela 01,02,03,04,05,06,07,08,09,10,11,12...
//tamanho do campo = 3: gera parcela 001,002,003,004,005,006,007,008,009,010,011,012...100
If nTamE1Parc > 1
   cParc := strzero( nParcela-1,nTamE1Parc )
Else
   cParc := if(nParcela<=10 ,Str(nParcela-1,1),CHR(55+nParcela-1))
EndIf

cSE1PARCELA := IF(cMV1DUP=="1",SOMA1(cParc),CHR(Asc(cMV1DUP)-1+nParcela))
cSE1TIPO    := "BOL"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve gerar o título com o prefixo "MAT" ou "MES" para o curso e período letivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSE1PREFIXO := iif(	Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI),"JAR_COBMAT") # "2",;
					cSE1PREFIXO,;
					iif( cSE1PREFIXO == aPrefixo[__MAT], aPrefixo[__MES], cSE1PREFIXO ) )

If ExistBlock( "AC680VCT")
	dDataVenc := ExecBlock( "AC680VCT", .F., .F. ,{cSE1PREFIXO,cSE1PARCELA,JA2->JA2_NUMRA,cCursoExt,cPerLetExt,cDiscip,nParcela,lParcMat,lCurExt,cMVACTVENC})
Else
	dDataVenc := if(JCC->JCC_DATA < dDatabase .and. cMVACTVENC <> "1", dDatabase, JCC->JCC_DATA )
EndIf

if cAliasSE1 == "SE1"
	SE1->(dbSetOrder(1))	// Filial + Prefixo + Titulo + Parcela + Tipo
	Do While SE1->( dbSeek( xFilial( "SE1" ) + cSE1PREFIXO + cSE1NUM + cSE1PARCELA + cSE1TIPO ) )
		ConfirmSx8()
		cSE1NUM     := GETSX8NUM("SE1","E1_NUM")
	EndDo
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se gera o titulo ou nao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Se parametro MV_ACTVENC = 1 permite gerar parcela vencida
if cMVACTVENC <> "2"
	lGeraTit := .T.
	//Se parametro MV_ACTVENC = 2 verifica se parcela esta vencida
elseif cMVACTVENC <> "1"
	if JCC->JCC_DATA < dDatabase //Se a parcela esta vencida
		//A parcela estah vencida, entao verifica se permite gerar o titulo de acordo com o prefixo
		if nParcela == 1 .and. cSE1PREFIXO == "MAT"
			lGeraTit := .T.
		endif	
	else //Parcela nao estah vencida, entao permite gerar
		lGeraTit := .T.
	endif
endif


if lGeraTit
	// se MV_ACTVENC = 1 nao ha tratamento para parcelas vencidas
	if JBE->JBE_PERLET >= cPerleti .and. JBE->JBE_PERLET <= cPerletf .and. JBE->JBE_ANOLET >= cAnoi .and. JBE->JBE_ANOLET <= cAnof    
		lGerou := .T.                                                                                                                         
		
		(cAliasSE1)->(RecLock(cAliasSE1,.T.))
		
		(cAliasSE1)->E1_FILIAL := xFilial("SE1")
		(cAliasSE1)->E1_PREFIXO:= cSE1PREFIXO
		(cAliasSE1)->E1_NUM    := cSE1NUM
		(cAliasSE1)->E1_PARCELA:= cSE1PARCELA
		(cAliasSE1)->E1_TIPO   := cSE1TIPO
		(cAliasSE1)->E1_CLIENTE:= SA1->A1_COD
		(cAliasSE1)->E1_LOJA   := SA1->A1_LOJA
		
		if cSE1PREFIXO == aPrefixo[__MAT]
			(cAliasSE1)->E1_NATUREZ := &(GetNewPar("MV_ACNATMT", "'MATRICULA'"))
		else
			(cAliasSE1)->E1_NATUREZ := &(GetNewPar("MV_ACNATME", "'MENSALIDAD'"))
		endif
		
		(cAliasSE1)->E1_NOMCLI := SA1->A1_NOME
		(cAliasSE1)->E1_EMISSAO:= Min( dDataBase, dDataVenc )
		(cAliasSE1)->E1_VENCTO := dDataVenc
		(cAliasSE1)->E1_VENCREA:= DataValida( (cAliasSE1)->E1_VENCTO, .T. )
		(cAliasSE1)->E1_EMIS1  := (cAliasSE1)->E1_EMISSAO
		(cAliasSE1)->E1_VENCORI:= (cAliasSE1)->E1_VENCTO
		(cAliasSE1)->E1_NUMRA  := JA2->JA2_NUMRA
		
		if lCurExt
			(cAliasSE1)->E1_NRDOC  := cCursoExt 
			(cAliasSE1)->E1_CLIENTE:= JA2->JA2_CLIENT
			(cAliasSE1)->E1_LOJA   := JA2->JA2_LOJA
			(cAliasSE1)->E1_VENCTO := dDataVenc
			(cAliasSE1)->E1_VENCREA:= DataValida( (cAliasSE1)->E1_VENCTO, .T. )
		elseif lSoDP
			(cAliasSE1)->E1_NRDOC  := JBE->JBE_CODCUR+JBE->JBE_PERLET+alltrim(cDiscip)+"*"
		else
			(cAliasSE1)->E1_NRDOC  := JBE->JBE_CODCUR+JBE->JBE_PERLET+cDiscip
		endif
		
		(cAliasSE1)->E1_MOEDA  := 1
		(cAliasSE1)->E1_OCORREN:= '01'
		(cAliasSE1)->E1_STATUS := 'A'
		(cAliasSE1)->E1_ORIGEM := 'ACAA680'
		(cAliasSE1)->E1_FLUXO  := 'S'
		(cAliasSE1)->E1_SITUACA:= '0'
		(cAliasSE1)->E1_MULTNAT	:= "2"
		
		if JCB->( eof() ) .or. JCB->JCB_CODFIN <> JCC->JCC_CODFIN
			JCB->( dbSetOrder(2) )
			JCB->( dbSeek( xFilial("JCB")+JCC->JCC_CODFIN ) )
		endif
		(cAliasSE1)->E1_PORTADO	:= JCB->JCB_BANCO
		(cAliasSE1)->E1_AGEDEP	:= JCB->JCB_AGENCI
		(cAliasSE1)->E1_CONTA	:= JCB->JCB_NUMCON
		(cAliasSE1)->E1_SITUACA := if( !Empty( JCB->JCB_BANCO ), '1', '0' )
		
		// Alterado por Icaro Queiroz em 10/08/2006
		// Ira preencher a SE1 com os valores informados no Curso Vigente X Financeiro desde que o parametro esteja .T.
		
		If cSE1PREFIXO $ "MAT|MES" .or. (cSE1PREFIXO $ "DEP|TUT|ADA|DIS" .And. GetNewPar( "MV_ACVALOR", .F. ) == .T.) // Considera o desconto do Curso Vigente X Financeiro para titulos com prefixo DIS, DEP, TUT e ADA.
			If ! Empty(JB5->JB5_PAGTO1) .or. ! Empty(JB5->JB5_PAGTO2) .Or. ! Empty(JB5->JB5_PAGTO3)
				(cAliasSE1)->E1_DTDESC1 := RetData(JCC->JCC_DATA,JB5->JB5_PAGTO1,JB5->JB5_TPPAG1, Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_CALACA"))
				(cAliasSE1)->E1_DESCON1 := Iif(Empty(JB5->JB5_PERC1), If(JB5->JB5_DESC1 > nValor, nValor, JB5->JB5_DESC1 ),((JB5->JB5_PERC1/100) * nValor))
				aAdd(aDesc, {1, Iif(Empty(JB5->JB5_PERC1), JB5->JB5_DESC1, JB5->JB5_PERC1/100)})
				
				(cAliasSE1)->E1_DTDESC2 := RetData(JCC->JCC_DATA,JB5->JB5_PAGTO2,JB5->JB5_TPPAG2, Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_CALACA"))
				(cAliasSE1)->E1_DESCON2 := If(Empty(JB5->JB5_PERC2),Iif(JB5->JB5_DESC2 > nValor, nValor, JB5->JB5_DESC2 ),((JB5->JB5_PERC2/100) * nValor))
				aAdd(aDesc, {2, Iif(Empty(JB5->JB5_PERC2), JB5->JB5_DESC2, JB5->JB5_PERC2/100)})
				
				(cAliasSE1)->E1_DTDESC3 := RetData(JCC->JCC_DATA,JB5->JB5_PAGTO3,JB5->JB5_TPPAG3, Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_CALACA"))
				(cAliasSE1)->E1_DESCON3 := If(Empty(JB5->JB5_PERC3),Iif(JB5->JB5_DESC3 > nValor, nValor, JB5->JB5_DESC3 ),((JB5->JB5_PERC3/100) * nValor))
				aAdd(aDesc, {3, Iif(Empty(JB5->JB5_PERC3), JB5->JB5_DESC3, JB5->JB5_PERC3/100)})
				
				lPref := Iif(cSE1PREFIXO $ "DEP|TUT|ADA|DIS", .T., lPref )
			EndIf
		EndIf
		
		// Fim da alteracao
		lParcMat := .F.
		
		if cAliasSE1 == "SE1"
			ConfirmSx8()
		endif
	EndIf
	
Endif


Return lGerou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW680LstºAutor  ³Rafael Rodrigues    º Data ³  10/jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os titulos pendentes do aluno para emissao de 2a    º±±
±±º          ³via de boleto via web.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³ ExpC1 : Numero RA do aluno                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Array: Contendo a seguinte estrutura:                      º±±
±±º          ³ ExpA[1]       - String: Status de retorno, podendo ser:    º±±
±±º          ³                 0 - Sucesso                                º±±
±±º          ³                 1 - Aluno nao encontrado                   º±±
±±º          ³                 2 - Nenhum titulo para este aluno          º±±
±±º          ³                 9 - Erro no processamento                  º±±
±±º          ³ ExpA[2]       - Array: Titulos pendentes do aluno          º±±
±±º          ³ ExpA[2][i][1] - String: Check Key                          º±±
±±º          ³ ExpA[2][i][2] - String: Prefixo do Titulo                  º±±
±±º          ³ ExpA[2][i][3] - Number: Saldo do Titulo                    º±±
±±º          ³ ExpA[2][i][4] - Data  : Data de Vencimento                 º±±
±±º          ³ ExpA[2][i][5] - String: Historico do Titulo                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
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
Function ACAW680Lst( cNumRa )
local aArea		:= GetArea()
local aReturn	:= {"9", {}}  
Local nAtrMax   := GetNewPar("MV_ACATRM", 0) // Atraso maximo permitido para re-emissão dos Boletos
Local nPraMax   := GetNewPar("MV_ACPRM" , LastDay(dDatabase)-dDatabase )  // Prazo maximo permitido a frente data corrente para filtrar títulos a vencer que podem ter re-emissão dos Boletos
Local dAtraso
Local dPrzMax
Local dAnterior
Local dPosterior
Local nA        := "A" 

dbSelectArea('JA2')	// Alunos
dbSetOrder(1)		// Filial + RA

If !dbSeek(xfilial('JA2') + cNumRa)
	
	aReturn[1]	:= "1"
	
Else

 	   	cQuery := "Select distinct E1_NUM, E1_NUMRA, E1_TIPO, E1_NATUREZ, E1_SALDO, E1_VALOR, E1_PREFIXO, E1_PARCELA, E1_VENCTO, E1_HIST, E1_VENCREA, E1_PORTADO"
		cQuery += "  from "+RetSQLName("JA2")+" JA2, "
		cQuery += "       "+RetSQLName("SE1")+" SE1  "
		cQuery += " where JA2_FILIAL = '"+xFilial("JA2")+"' and JA2.D_E_L_E_T_ = ' '"
		cQuery += "   and E1_FILIAL = '"+xFilial("SE1")+"' and SE1.D_E_L_E_T_ = ' '"
		cQuery += "   and E1_NUMRA  = JA2_NUMRA"
		cQuery += "   and E1_NUMRA   = '"+ cNumRa +"'"
		cQuery += "   and E1_STATUS  = '"+ nA +"'"
		
	
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery ), "QRYBOLE", .F., .T. ) 
		
While QRYBOLE->(!Eof())           
	SE1->(dbSetOrder(18))
	SE1->(dbSeek(xFilial("SE1")+QRYBOLE->E1_NUMRA ))
		dAtraso    := dDatabase-nAtrMax  // Atraso maximo permitido
		dPrzMax    := dDatabase+nPraMax  // Prazo maximo acima da data permitido
		dAnterior  := DataValida(dAtraso,.T.)
		dPosterior := DataValida(dPrzMax,.T.)
		
	If !(dtoS(dAnterior)  <= QRYBOLE->E1_VENCREA  .AND. dtoS(dPosterior) >= QRYBOLE->E1_VENCREA) .or. Empty(QRYBOLE->E1_PORTADO)
	 dbSkip()
		loop
	endif
		 	
	If QRYBOLE->E1_SALDO > 0

		SE1->(DbSetorder(1))
		SE1->(DbSeek(xfilial("SE1")+QRYBOLE->E1_PREFIXO+QRYBOLE->E1_NUM+QRYBOLE->E1_PARCELA+QRYBOLE->E1_TIPO))
		
		If !ExistBlock("ACW680F") .or. ExecBlock("ACW680F", .F., .F.)
			aAdd(aReturn[2], { AcaWCrip(QRYBOLE->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)),QRYBOLE->E1_PREFIXO, QRYBOLE->E1_SALDO, sTod(QRYBOLE->E1_VENCTO), QRYBOLE->E1_HIST, QRYBOLE->E1_PARCELA })
	    Endif                          
	Endif
	
	QRYBOLE->(dbSkip())
end                                          

aReturn[1] := If( len(aReturn[2]) == 0, "2", "0" )
	
		
Endif

QRYBOLE->(dbCloseArea())

RestArea( aArea )

Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW680ImpºAutor  ³Rafael Rodrigues    º Data ³  10/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna as informacoes de um determinado Boleto para geracaoº±±
±±º          ³da segunda via em tela.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³ExpC1 : Chave criptografada do boleto a ser emitido.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Array: Contendo a seguinte estrutura:                      º±±
±±º          ³ ExpA[1]       - String: Status de retorno, podendo ser:    º±±
±±º          ³                 0 - Sucesso                                º±±
±±º          ³                 1 - Titulo nao encontrado                  º±±
±±º          ³                 2 - Titulo em carteira                     º±±
±±º          ³                 9 - Erro no processamento                  º±±
±±º          ³ ExpA[2]       - Array: Informacoes de impressao do boleto  º±±
±±º          ³ ExpA[2][1]    - String: Codigo e Digito do Banco           º±±
±±º          ³ ExpA[2][2]    - String: Linha de Digitacao                 º±±
±±º          ³ ExpA[2][3]    - Data  : Vencimento                         º±±
±±º          ³ ExpA[2][4]    - String: Nome do Cedente                    º±±
±±º          ³ ExpA[2][5]    - String: CNPJ do Cedente (Formatado)        º±±
±±º          ³ ExpA[2][6]    - String: Agencia do Cedente                 º±±
±±º          ³ ExpA[2][7]    - String: Conta do Cedente                   º±±
±±º          ³ ExpA[2][8]    - Data  : Data do Documento                  º±±
±±º          ³ ExpA[2][9]    - String: Num do Documento                   º±±
±±º          ³ ExpA[2][10]   - String: Especie do Documento               º±±
±±º          ³ ExpA[2][11]   - String: Aceite                             º±±
±±º          ³ ExpA[2][12]   - Data  : Data de Processamento              º±±
±±º          ³ ExpA[2][13]   - String: Nosso Numero                       º±±
±±º          ³ ExpA[2][14]   - String: Carteira                           º±±
±±º          ³ ExpA[2][15]   - String: Moeda                              º±±
±±º          ³ ExpA[2][16]   - Number: Valor do Documento                 º±±
±±º          ³ ExpA[2][17]   - Array : Mensagens do cedente               º±±
±±º          ³ ExpA[2][17][i]- String: Mensagem a ser impressa            º±±
±±º          ³ ExpA[2][18]   - String: Nome do Sacado                     º±±
±±º          ³ ExpA[2][19]   - String: Endereco do Sacado                 º±±
±±º          ³ ExpA[2][20]   - String: Cidade do Sacado                   º±±
±±º          ³ ExpA[2][21]   - String: UF do Sacado                       º±±
±±º          ³ ExpA[2][22]   - String: CEP do Sacado                      º±±
±±º          ³ ExpA[2][23]   - String: Descricao do Curso do Aluno        º±±
±±º          ³ ExpA[2][24]   - String: RA do Aluno                        º±±
±±º          ³ ExpA[2][25]   - String: Repr. Numerica do Codigo de Barras º±±
±±º          ³ ExpA[2][26]   - String: Parcela do Titulo                  º±±
±±º          ³ ExpA[2][27]   - String: Turma do Aluno                     º±±
±±º          ³ ExpA[2][28]   - String: Periodo Letivo                     º±±
±±º          ³ ExpA[2][29]   - String: Cabecalho do HTML do boleto        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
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
Function ACAW680Imp( cChave )

local aArea		:= GetArea()
local aArea2	:= {}
local aReturn	:= {"9", {}}
local cCNPJ		:= Transform(SM0->M0_CGC, if(len(alltrim(SM0->M0_CGC)) == 11, "@R 999.999.999-99", "@R 99.999.999/9999-99"))
local lAluno	:= .F.
local lRet      := .T.
local aRetPE	:= {}	//Array com o retorno do ponto de entrada para alteração dos dados do boleto
Local nFor		:= 0	//Controle de laço de processamento para o For	

If aPrefixo == NIL
	aPrefixo 	:= ACPrefixo()
EndIf

// Descriptografa a chave com o numero do titulo
cChave	:= ACAWDecrip(cChave)

SE1->(dbSetOrder(1))			// Filial + Prefixo + Numero + Parcela + Tipo

if !SE1->(dbSeek(xFilial("SE1")+cChave)) .or. Empty(cChave)
	aReturn[1] := "1"
elseif Empty(SE1->E1_PORTADO)
	aReturn[1] := "2"
else
	aReturn[2] := Array(29)
	
	// Ponto de entrada para calculo do nosso numero, codigo de barras e linha de digitacao
	if ExistBlock("ger_se1")
		dbSelectArea("SE1")
		aArea2 := GetArea()
		lRet := U_ger_se1(SE1->E1_PREFIXO, SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO)
		RestArea(aArea2)
		if ! lRet
			aReturn[1] := "2"
			Return aReturn
		EndIF
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o conteúdo do campo portador está correto para a geração do módulo 11³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If Empty(SE1->E1_PORTADO)
		aReturn[1] := "3"
		Return aReturn
	Else
		For nFor:=1 To Len(SE1->E1_PORTADO)
			If !SubStr(SE1->E1_PORTADO,nFor,1)$"0123456789"
				aReturn[1] := "3"
				Return aReturn
			EndIf
		Next nFor	
	EndIf	
	
	aReturn[2][1]	:= Alltrim(SE1->E1_PORTADO+"-"+Modulo11(SE1->E1_PORTADO,9,0))
	aReturn[2][2]	:= Alltrim(SE1->E1_CODDIG)
	aReturn[2][3]	:= SE1->E1_VENCTO
	aReturn[2][4]	:= Alltrim(SM0->M0_NOMECOM)
	aReturn[2][5]	:= Alltrim(cCNPJ)
	aReturn[2][6]	:= Alltrim(SE1->E1_AGEDEP)
	aReturn[2][7]	:= Alltrim(SE1->E1_CONTA)
	aReturn[2][8]	:= SE1->E1_EMISSAO
	aReturn[2][9]	:= Alltrim(SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA)
	aReturn[2][10]	:= Alltrim(SE1->E1_TIPO)
	aReturn[2][11]	:= "Não"
	aReturn[2][12]	:= SE1->E1_EMISSAO
	aReturn[2][13]	:= Alltrim(SE1->E1_NUMBCO)
	aReturn[2][14]	:= Alltrim(StrTran(Tabela("07", SE1->E1_SITUACA), STR0020, "")) //"Cobranca"
	aReturn[2][15]	:= Alltrim(GetMV("MV_SIMB"+Str(SE1->E1_MOEDA,1,0)))
	aReturn[2][16]	:= SE1->E1_SALDO
	
	if ExistBlock("AC680Msg")
		aReturn[2][17] := ExecBlock("AC680Msg", .F., .F.)
	else
		aReturn[2][17] := {}
	endif
	
	If SE1->E1_PREFIXO == aPrefixo[__REQ]
		JBH->(dbSetOrder(1))
		JBH->( dbSeek( xFilial( "JBH" ) + SE1->E1_NRDOC ) )
		
		If JBH->JBH_TIPSOL == "1" // Funcionario
			SRA->(dbSetOrder(1))
			SRA->( dbSeek( xFilial( "SRA" ) + Left(JBH->JBH_CODIDE,TamSX3("RA_MAT")[1]) ) )
			
			aReturn[2][18]	:= Alltrim(SRA->RA_NOME)
			aReturn[2][19]	:= Alltrim(SRA->RA_ENDEREC)+If(!Empty(SRA->RA_COMPLEM),", " + AllTrim(SRA->RA_COMPLEM), "")
			aReturn[2][20]	:= Alltrim(SRA->RA_MUNICIP)
			aReturn[2][21]	:= Alltrim(SRA->RA_ESTADO)
			aReturn[2][22]	:= Alltrim(SRA->RA_CEP)
		ElseIf JBH->JBH_TIPSOL == "2"	// Aluno
			JA2->(dbSetOrder(5))
			JA2->(dbSeek(xFilial("JA2")+SE1->E1_CLIENTE+SE1->E1_LOJA))
			
			aReturn[2][18]	:= Alltrim(JA2->JA2_NOME)
			aReturn[2][19]	:= Alltrim(JA2->JA2_END)+If(!Empty(JA2->JA2_NUMEND),", " + AllTrim(JA2->JA2_NUMEND), "")+If(!Empty(JA2->JA2_COMPLE)," - " + AllTrim(JA2->JA2_COMPLE), "")
			aReturn[2][20]	:= Alltrim(JA2->JA2_CIDADE)
			aReturn[2][21]	:= Alltrim(JA2->JA2_EST)
			aReturn[2][22]	:= Alltrim(JA2->JA2_CEP)
			
			// Impressao dos dados: RA, Periodo Letivo, Turma e Parcela no boleto
			lAluno := .T.
		ElseIf JBH->JBH_TIPSOL == "3"	// Candidato
			JA1->(dbSetOrder(1))	// JA1_FILIAL + JA1_CODINS
			JA1->(dbSeek(xFilial("JA1")+Left(JBH->JBH_CODIDE,TamSX3("JA1_CODINS")[1])))
			
			aReturn[2][18]	:= Alltrim(JA1->JA1_NOME)
			aReturn[2][19]	:= Alltrim(JA1->JA1_END)+if(!Empty(JA1->JA1_NUMERO), ", "+Alltrim(JA1->JA1_NUMERO), "")+if(!Empty(JA1->JA1_COMPLE), " - "+Alltrim(JA1->JA1_COMPLE),"")
			aReturn[2][20]	:= Alltrim(JA1->JA1_CIDADE)
			aReturn[2][21]	:= Alltrim(JA1->JA1_ESTADO)
			aReturn[2][22]	:= Alltrim(Transform(JA1->JA1_CEP, "@R 99999-999"))
		ElseIf JBH->JBH_TIPSOL == "4"	// Externo
			JCR->(dbSetOrder(1))	// JCR_FILIAL + JCR_RG
			JCR->( dbSeek( xFilial( "JCR" ) + Left( JBH->JBH_CODIDE, TamSX3( "JCR_RG" )[1] ) ) )
			
			aReturn[2][18]	:= Alltrim(JCR->JCR_NOME)
			aReturn[2][19]	:= Alltrim(JCR->JCR_END)+If(!Empty(JCR->JCR_NUMEND), ", "+Alltrim(JCR->JCR_NUMEND), "")+If(!Empty(JCR->JCR_COMPLE), " - "+Alltrim(JCR->JCR_COMPLE),"")
			aReturn[2][20]	:= Alltrim(JCR->JCR_CIDADE)
			aReturn[2][21]	:= Alltrim(JCR->JCR_EST)
			aReturn[2][22]	:= Alltrim(Transform(JCR->JCR_CEP, "@R 99999-999"))
		Endif
	Else
		
		JA1->(dbSetOrder(8))	// JA1_FILIAL+JA1_PRFTIT+JA1_NUMTIT
		
		If JA1->(dbSeek(xFilial("JA1")+SE1->E1_PREFIXO+SE1->E1_NUM))
			aReturn[2][18]	:= Alltrim(JA1->JA1_NOME)
			aReturn[2][19]	:= Alltrim(JA1->JA1_END)+if(!Empty(JA1->JA1_NUMERO), ", "+Alltrim(JA1->JA1_NUMERO), "")+if(!Empty(JA1->JA1_COMPLE), " - "+Alltrim(JA1->JA1_COMPLE),"")
			aReturn[2][20]	:= Alltrim(JA1->JA1_CIDADE)
			aReturn[2][21]	:= Alltrim(JA1->JA1_ESTADO)
			aReturn[2][22]	:= Alltrim(Transform(JA1->JA1_CEP, "@R 99999-999"))
		Else
			// Impressao dos dados: RA, Periodo Letivo, Turma e Parcela no boleto
			lAluno := .T.
			
			JA2->(dbSetOrder(5))
			JA2->(dbSeek(xFilial("JA2")+SE1->E1_CLIENTE+SE1->E1_LOJA))
			
			aReturn[2][18]	:= Alltrim(JA2->JA2_NOME)
			aReturn[2][19]	:= Alltrim(JA2->JA2_END)+If(!Empty(JA2->JA2_NUMEND),", " + AllTrim(JA2->JA2_NUMEND), "")+If(!Empty(JA2->JA2_COMPLE)," - " + AllTrim(JA2->JA2_COMPLE), "")
			aReturn[2][20]	:= Alltrim(JA2->JA2_CIDADE)
			aReturn[2][21]	:= Alltrim(JA2->JA2_EST)
			aReturn[2][22]	:= Alltrim(JA2->JA2_CEP)
		Endif
		
	Endif
	
	if SE1->E1_PREFIXO $ aPrefixo[__MAT]+"/"+aPrefixo[__MES]+"/"+aPrefixo[__ADA]+"/"+aPrefixo[__TUT]+"/"+aPrefixo[__DEP]+"/"+aPrefixo[__DIS]	// Se for matricula, mensalidade ou disciplinas, exibe o curso.
		
		JAH->(dbSetOrder(1))		// Filial + Curso
		JAH->(dbSeek(xFilial('JAH') + Substr(SE1->E1_NRDOC,1,TamSx3("JAH_CODIGO")[1])))
		
		JAF->(dbSetOrder(1))
		JAF->(dbSeek(xFilial("JAF")+JAH->JAH_CURSO))
		
		aReturn[2][23]	:= Alltrim(JAF->JAF_DESC)
		
	else	// Se nao for matricula nem mensalidade, nao exibe o nome do curso
		
		aReturn[2][23]	:= ""
		
	endif
	
	aReturn[2][25]	:= Alltrim(SE1->E1_CODBAR)
	
	// Soh gera no boleto o numero de RA, parcela, turma e periodo letivo se
	// for um aluno
	If lAluno
		
		aReturn[2][24]	:= Alltrim(SE1->E1_NUMRA)
		aReturn[2][26]	:= Alltrim(SE1->E1_PARCELA)
		aReturn[2][27]	:= Alltrim(JBE->JBE_TURMA)
		aReturn[2][28]	:= Alltrim(JBE->JBE_PERLET)
		
	EndIf
	
	if ExistBlock("AC680Htm")
		aReturn[2][29]	:= ExecBlock("AC680Htm", .F., .F.)
	else
		aReturn[2][29]	:= ""
	endif
	
	aReturn[1]	:= "0"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Este ponto de entrada irá possibilitar a alteração dos dados ³
	//³do boleto de acordo com as necessidades do cliente           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("AC680Bol")
		aRetPE  := ExecBlock( "AC680Bol", .F. , .F. , {aReturn} )
		If ValType(aRetPE) == "A" .And. Len(aRetPE) > 1 .And. aRetPE[1] == "0"
			aReturn := aClone(aRetPE)
		EndIf
	Endif
	
Endif

RestArea(aArea)
Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW680ExtºAutor  ³Rafael Rodrigues    º Data ³  12/jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna todos os titulos do extrato financeiro do aluno, de º±±
±±º          ³acordo com as opcoes passadas por parametros.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³ ExpC1 : Numero RA do aluno                                 º±±
±±º          ³ ExpC2 : Curso desejado (branco para todos)                 º±±
±±º          ³ ExpC3 : Situacao desejada, podendo ser:                    º±±
±±º          ³         1 - Em aberto                                      º±±
±±º          ³         2 - Pagos                                          º±±
±±º          ³         3 - Todos                                          º±±
±±º          ³ ExpN4 : Coluna de Indexacao                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Array: Contendo a seguinte estrutura:                      º±±
±±º          ³ ExpA[1]       - String: Status de retorno, podendo ser:    º±±
±±º          ³                 0 - Sucesso                                º±±
±±º          ³                 1 - Aluno nao encontrado                   º±±
±±º          ³                 2 - Nenhum titulo para este aluno          º±±
±±º          ³                 9 - Erro no processamento                  º±±
±±º          ³ ExpA[2]       - Array: Titulos do aluno                    º±±
±±º          ³ ExpA[2][i][1] - String: Parcela                            º±±
±±º          ³ ExpA[2][i][2] - Data  : Vencimento                         º±±
±±º          ³ ExpA[2][i][3] - Number: Valor do Titulo                    º±±
±±º          ³ ExpA[2][i][4] - Number: Descontos                          º±±
±±º          ³ ExpA[2][i][5] - Number: Bolsa + Fies                       º±±
±±º          ³ ExpA[2][i][6] - Number: Multa                              º±±
±±º          ³ ExpA[2][i][7] - Number: Juros                              º±±
±±º          ³ ExpA[2][i][8] - Number: Valor Pago                         º±±
±±º          ³ ExpA[2][i][9] - Data  : Data de Pagamento                  º±±
±±º          ³ ExpA[2][i][10]- Number: Saldo a Pagar                      º±±
±±º          ³ ExpA[2][i][11]- String: Historico do Titulo                º±±
±±º          ³ ExpA[2][i][12]- Data  : Data Reapresentacao                º±±
±±º          ³ ExpA[2][i][13]- Number: Valor da Multa                     º±±
±±º          ³ ExpA[2][i][14]- Number: Valor dos Juros                    º±±
±±º          ³ ExpA[2][i][15]- String: Status                             º±±
±±º          ³ ExpA[2][i][16]- String: Numero do aluno                    º±±
±±º          ³ ExpA[2][i][17]- Number: Porcentagem Juros                  º±±
±±º          ³ ExpA[2][i][18]- Number: Moeda		                      º±±
±±º          ³ ExpA[2][i][19]- String: Cliente		                      º±±
±±º          ³ ExpA[2][i][20]- String: NumRa		                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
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
Function ACAW680Ext( cNumRA, cCurIni, cStatus, nOrder)

local aArea		:= GetArea()
local aReturn	:= {"9", {}}
local cCurFim   
Local nTime     := 0                         
Local dPosterior     
Local lProu   := SE1->( FieldPos("E1_VLPROU") ) > 0
AjustaSX()

nTime     := GetNewPar("MV_ACADIAS",0)       

nOrder	:= if( nOrder == nil, 2, nOrder )
cCurIni	:= if( cCurIni == nil, "", cCurIni )
cCurFim	:= if( Empty(cCurIni), "zzzzzz", cCurIni )

dbSelectArea("JA2")
dbSetOrder(1)
if !dbSeek(xFilial()+cNumRA)	
	aReturn[1] := "1"	
else	
	dbSelectArea("SE1")	// Titulos a Receber
	dbSetOrder(18)
	dbSeek(xFilial()+cNumRA)
	while !eof() .and. Alltrim(SE1->E1_NUMRA) == cNumRA
		
		// Ignora pelo curso
		if Left(SE1->E1_NRDOC,TamSx3("JBE_CODCUR")[1]) < cCurIni .or. Left(SE1->E1_NRDOC,TamSx3("JBE_CODCUR")[1]) > cCurFim 
		    dbSkip()
			loop
		endif
		     
		dPosterior := dDatabase+nTime
			
		// Ignora pelo parametro de situacao
		if	(cStatus == "1" .and. SE1->E1_STATUS $ "B|R") .or. ;
			(cStatus == "2" .and. SE1->E1_STATUS <> "B") .or. ; // Em aberto / Baixados 
		    (Year(SE1->E1_VENCTO) >= Year(date()) .and. SE1->E1_VENCTO > dPosterior ) 
			dbSkip()
			loop
		endif     
		
		If Alltrim(SE1->E1_TIPO) $ "AB/RA/NCC"               
			dbSkip()
			loop
		endif     
		aAdd( aReturn[2], {	Rtrim(SE1->E1_PARCELA+" / "+SE1->E1_PREFIXO),;
		SE1->E1_VENCTO,;
		SE1->E1_VALOR,;
		SE1->E1_DESCON1,;
		SE1->E1_VLBOLSA+SE1->E1_VLFIES+If(lProu,SE1->E1_VLPROU,0),;
		SE1->E1_MULTA,;
		SE1->E1_JUROS,;
		SE1->E1_VALLIQ,;
		SE1->E1_BAIXA,;
		SE1->E1_SALDO,;
		Alltrim(SE1->E1_HIST),;
		SE1->E1_VENCREA,;
		SE1->E1_VLMULTA,;
		SE1->E1_VALJUR,;
		SE1->E1_STATUS,;
		SE1->E1_NUM,;
		SE1->E1_PORCJUR,;
		SE1->E1_MOEDA,;
		SE1->E1_CLIENTE,;
		SE1->E1_NUMRA})
		
		dbSelectArea("SE1")
		dbSkip()
	end
	
	if len(aReturn[2]) > 0
		if ValType(aReturn[2][1][nOrder]) == "C"
			aReturn[2] := aSort( aReturn[2],,, { |x,y| PadR(x[nOrder],255)+PadR(x[1],10)+dtos(x[2]) < PadR(y[nOrder],255)+PadR(y[1],10)+dtos(y[2]) } )
		elseif ValType(aReturn[2][1][nOrder]) == "D"
			aReturn[2] := aSort( aReturn[2],,, { |x,y| dtos(x[nOrder])+PadR(x[1],10)+dtos(x[2]) < dtos(y[nOrder])+PadR(y[1],10)+dtos(y[2]) } )
		elseif ValType(aReturn[2][1][nOrder]) == "N"
			aReturn[2] := aSort( aReturn[2],,, { |x,y| str(x[nOrder],14,7)+PadR(x[1],10)+dtos(x[2]) < str(y[nOrder],14,7)+PadR(y[1],10)+dtos(y[2]) } )
		else
			aReturn[2] := aSort( aReturn[2],,, { |x,y| x[nOrder] < y[nOrder] } )
		endif
	endif
	
	aReturn[1] := if(len(aReturn[2]) > 0, "0", "2")
	
endif

RestArea(aArea)
Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW680PrfºAutor  ³Rafael Rodrigues    º Data ³  13/jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna um array com a legenda dos prefixos de titulos      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³Nenhum                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Array: Contendo a seguinte estrutura:                      º±±
±±º          ³ ExpA[i][1] - String: Prefixo                               º±±
±±º          ³ ExpA[i][2] - String: Descricao do Prefixo                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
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
Function ACAW680Prf()

local aReturn	:= {}

if ExistBlock("AC680Prf")
	aReturn := ExecBlock("AC680Prf", .F., .F.)
endif

Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RetData   ºAutor  ³Mauro C. Pichiliani º Data ³  08/04/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetData(dData,cDia,cTipo, cCalaca)

Local nDia 	:= Val(cDia)
Local lLast := .F.
Local cFeriado    := AllTrim(GetMv("MV_ACFERIA"))
Local aArea := {}

If cMVACSABU == NIL
	cMVACSABU := GETMV("MV_ACSABU")
EndIf      

dbSelectArea("JBV")
dbSeek( xFilial("JBV") +  cCalaca)
aArea:= JBV->(GetArea())

If cTipo $ "124"
	// Se for do mes anterior, retroage a dData em 1 mes
	if cTipo == "4"
		dData := FirstDay( dData ) - 1
	endif

	If nDia <= 0
		nDia := 1
	ElseIf nDia >= 29
		nDia := 28
		lLast := .T.
	End
	if cTipo <> "2"
		While nDia <> Day(dData)
			dData --
		End
	EndIf
	
	If lLast
		dData := LastDay(dData)
	ElseIf cTipo == "2"
	 dData := FirstDay(dData)-1
	  While nDia > 0
          dData ++
 		  While  JBV->(!Eof()) .and. (JBV->JBV_COD == cCalaca)
				    If JBV->(JBV_TIPO) == cFeriado  .and. ( dData >= JBV->JBV_DTINI   .and. dData <= JBV->JBV_DTFIM    )
				    	dData ++ 
 	  	 		    EndIf
		  		    
		   JBV->(dbSkip())  
		  EndDo
		 RestArea(aArea) 
   		  If (Str(dow(dData),1) $ If(cMVACSABU=="S","234567","23456"))                             
			nDia --
		  EndIf
	  EndDo
	EndIf
ElseIf cTipo == "3"
	dData := dData - nDia
EndIf

Return dData

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac680VlDis  ³ Autor ³ Marcos Cesar       ³ Data ³ 21/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o valor da disciplina.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := Ac680VlDis(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC2 : Periodo Letivo                                     ³±±
±±³          ³ ExpC3 : Habilitacao                                        ³±±
±±³          ³ ExpC4 : Codigo da Disciplina                               ³±±
±±³          ³ ExpC5 : Situacao da Disciplina                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 : Valor da Disciplina                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa680                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac680VlDis(cCursoVig, cPerLet, cHabilitacao, cDisciplina, cSituacao)

Local aAreaAnt  := GetArea()
Local aAreaJAH  := { JAH->(IndexOrd()), JAH->(Recno()) }
Local cCargaJAS := ""
Local nValor    := 0
//Local nTamCarg1 := TamSX3("JAE_CARGA")[1]
//Local nTamCarg2 := TamSX3("JAE_CARGA")[2]

if ExistBlock( "ACVlDis" )
	nValor := ExecBlock( "ACVlDis", .F., .F., { cCursoVig, cPerLet, cHabilitacao,cDisciplina, cSituacao } )
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JAE (Disciplinas).                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAS")
	dbSetOrder(2)
	dbSeek(xFilial() + cCursoVig+cPerLet+cHabilitacao+cDisciplina)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JAH (Header do Curso Vigente). ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAH")
	dbSetOrder(1)
	if dbSeek(xFilial() + cCursoVig)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JAF (Header do Curso Padrao).  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JAF")
		dbSetOrder(1)
		if dbSeek(xFilial() + JAH->JAH_CURSO + JAH->JAH_VERSAO)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JAR (Curso Vigente x Periodo Letivo). ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JAR")
			dbSetOrder(1)
		if dbSeek(xFilial() + cCursoVig + cPerLet + cHabilitacao)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Adequa o tamanho do campo numerico do JAE para o formato caracter do JD4.         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//cCargaJAS := Alltrim(Str(JAS->JAS_CARGA, nTamCarg1, nTamCarg2))
				cCargaJAS := Alltrim(Str(JAS->JAS_CARGA))
				cCargaJAS := PadR(cCargaJAS, TamSX3("JD4_CARGA")[1])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Arquivo JD4 (Itens do Valor da Disciplina por Carga Horaria/Situacao). ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JD4->( dbSetOrder(1) )
				if	JD4->( dbSeek(xFilial("JD4") + JAF->JAF_REGIME + JAR->JAR_ANOLET + JAR->JAR_PERIOD + JAH->JAH_CURSO + JAR->JAR_PERLET + JAH->JAH_TURNO + cCargaJAS + cSituacao) ) .or.;
					JD4->( dbSeek(xFilial("JD4") + JAF->JAF_REGIME + JAR->JAR_ANOLET + JAR->JAR_PERIOD + JAH->JAH_CURSO + JAR->JAR_PERLET + Space( Len( JAH->JAH_TURNO ) ) + cCargaJAS + cSituacao) ) .or.;
					JD4->( dbSeek(xFilial("JD4") + JAF->JAF_REGIME + JAR->JAR_ANOLET + JAR->JAR_PERIOD + JAH->JAH_CURSO + Space( Len( JAR->JAR_PERLET ) ) + JAH->JAH_TURNO + cCargaJAS + cSituacao) ) .or.;
					JD4->( dbSeek(xFilial("JD4") + JAF->JAF_REGIME + JAR->JAR_ANOLET + JAR->JAR_PERIOD + JAH->JAH_CURSO + Space( Len( JAR->JAR_PERLET + JAH->JAH_TURNO ) ) + cCargaJAS + cSituacao) ) .or.;
					JD4->( dbSeek(xFilial("JD4") + JAF->JAF_REGIME + JAR->JAR_ANOLET + JAR->JAR_PERIOD + Space( Len( JAH->JAH_CURSO ) ) + JAR->JAR_PERLET + JAH->JAH_TURNO + cCargaJAS + cSituacao) ) .or.;
					JD4->( dbSeek(xFilial("JD4") + JAF->JAF_REGIME + JAR->JAR_ANOLET + JAR->JAR_PERIOD + Space( Len( JAH->JAH_CURSO ) ) + JAR->JAR_PERLET + Space( Len( JAH->JAH_TURNO ) ) + cCargaJAS + cSituacao) ) .or.;
					JD4->( dbSeek(xFilial("JD4") + JAF->JAF_REGIME + JAR->JAR_ANOLET + JAR->JAR_PERIOD + Space( Len( JAH->JAH_CURSO + JAR->JAR_PERLET ) ) + JAH->JAH_TURNO + cCargaJAS + cSituacao) ) .or.;
					JD4->( dbSeek(xFilial("JD4") + JAF->JAF_REGIME + JAR->JAR_ANOLET + JAR->JAR_PERIOD + Space( Len( JAH->JAH_CURSO + JAR->JAR_PERLET + JAH->JAH_TURNO ) ) + cCargaJAS + cSituacao) )
					
					nValor := JD4->JD4_VALOR
					
				Endif
			EndIf
		EndIf
	EndIf
	
	dbSelectArea("JAH")
	dbSetOrder(aAreaJAH[1])
	dbGoto(aAreaJAH[2])
endif

RestArea(aAreaAnt)

Return nValor

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Fabio Pereira       º Data ³  22/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta campo MV_ACNATME - Geração de boletos por mensalidadeº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local xAcaDias	:= GetNewPar("MV_ACADIAS",0)

SX6->( dbSetOrder(1) )
if SX6->( DbSeek("  MV_ACNATME" ) )
	if !('"'$SX6->X6_CONTEUD)
		RecLock("SX6", .F.)
		SX6->X6_CONTEUD := '"'+Alltrim(SX6->X6_CONTEUD)+'"'
		SX6->( MsUnLock() )
	endif
	if !('"'$SX6->X6_CONTSPA)
		RecLock("SX6", .F.)
		SX6->X6_CONTSPA := '"'+Alltrim(SX6->X6_CONTSPA)+'"'
		SX6->( MsUnLock() )
	endif
	if !('"'$SX6->X6_CONTENG)
		RecLock("SX6", .F.)
		SX6->X6_CONTENG := '"'+Alltrim(SX6->X6_CONTENG)+'"'
		SX6->( MsUnLock() )
	endif
endif    

If ValType(xAcaDias) == "D"
	GetMV("MV_ACADIAS")
	RecLock("SX6",.F.)
	SX6->X6_TIPO 	:= "N"
    SX6->(MsUnlock())	
Endif


Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPROGRAMA  ºValidPerg ºAUTOR ºCarlos Henrique T. XavierºDATA º          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º                                                                       º±±
±±º                                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg(cPerg)

Local aRegs  	:= {}
Local aRegUser	:= {}
Local nSX1Order	:= SX1->(IndexOrd()) 
Local nY, nX, nCont1
Local nCont		:= 0
Local nTam := 0    

DbSelectArea("SX1")
DbSetOrder(1)
nTam:=Len(SX1->X1_GRUPO)

cPerg := Left(cPerg, 6)

SX1->(dbSetOrder(1)) //X1_GRUPO + X1_ORDEM
SX1->(dbSeek(cPerg))
While SX1->(!Eof()) .And. Alltrim(SX1->X1_GRUPO) == Alltrim(cPerg)
	If SX1->X1_PYME == "S" .Or. (SX1->X1_ORDEM $ "09;10;11;12" .And. ((SX1->X1_VARIAVL <> "MV_CH0") .Or. (SX1->X1_VARIAVL == "MV_CH0" .And. Empty(SX1->X1_PERSPA) .And. Empty(SX1->X1_PERENG))))//Criado pela Microsiga
		RecLock("SX1", .F.)
		SX1->X1_PYME := "S"
		SX1->(MsUnlock())
		nCont++		
	Else
		aAdd(aRegUser, SX1->X1_ORDEM)
	Endif
	SX1->(DbSkip())
End

If nCont == 12
	Return
Endif

aAdd(aRegs, { cPerg, "09", "Ano de               ? ", "", "", "mv_ch9", "C", 04, 0, 0, "G", "", "mv_par09", "", "", "", "", "", "", "",	"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", "S"})
aAdd(aRegs, { cPerg, "10", "Ano até              ? ", "", "", "mv_cha", "C", 04, 0, 0, "G", "naovazio() .and. mv_par10>=mv_par09", "mv_par10", "", "", "", "", "", "",	"",	"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", "S"})
aAdd(aRegs, { cPerg, "11", "Período Letivo de    ? ", "", "", "mv_chb", "C", 02, 0, 0, "G", "", "mv_par11", "", "", "", "", "", "", "",	"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", "S"})
aAdd(aRegs, { cPerg, "12", "Periodo Letivo até   ? ", "", "", "mv_chc", "C", 02, 0, 0, "G", "naovazio() .and. mv_par12>=mv_par11", "mv_par12", "", "", "", "", "", "",	"",	"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", "S"})

If Len(aRegUser) > 0
	Asort(aRegUser,,, { |x,y| x  > y } )
	nCont := 12 + Len(aRegUser)
	For nCont1 := 1 To Len(aRegUser)
		SX1->(dbSeek(Padr(cPerg,nTam) + aRegUser[nCont1]))
		If RecLock("SX1", .F.)
			SX1->X1_ORDEM := Alltrim(Str(nCont))
			SX1->X1_VAR01 := "MV_PAR" + Alltrim(Str(nCont))
			SX1->(MsUnlock())
			nCont--
		Endif
	Next nCont1
Endif

For nX := 1 To Len(aRegs)	 
	If SX1->(! dbSeek(Padr(cPerg,nTam) + aRegs[nX, 2]))
		RecLock("SX1", .T.)
		For nY := 1 To fCount()
			If nY <= Len(aRegs[nX])
				SX1->(FieldPut(nY, aRegs[nX, nY]))
			EndIf
		Next nY
		SX1->(MsUnlock())
	EndIf
Next nX

SX1->(dbSetOrder(nSX1Order))

Return()  

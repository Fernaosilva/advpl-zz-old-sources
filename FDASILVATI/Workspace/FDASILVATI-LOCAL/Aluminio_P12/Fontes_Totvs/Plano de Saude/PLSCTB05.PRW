#INCLUDE "plsctb05.ch"
//
// Tratar versao do Produto Saude no acesso ao BI3/BT6 pois, no BD6/BD7 ainda nao
// esta gravando a versao
// No BI3, quando implementar Versao do Produto do BD6, utilizar o indice 1
//
// - So pode contabilizar depois de avaliar as guias do mes
// OBS.: Depois da guia contabilizada, pode haver cancelado e bloqueio da guia (como tratar???)
//
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбдддддддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSCTB05Ё Autor Ё Angelo Sperandio/Sandro Hoffman Ё Data Ё 15.11.05 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддадддддддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Contabilizacao de Guias                                             Ё╠╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSCTB05()                                                          Ё╠╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                                   Ё╠╠╠
╠╠цддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                                        Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбдддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                                Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддедддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё 14/12/05 Ё      Ё Sandro H.   Ё Revisao completa do programa                   Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддадддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSCTB05()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local   nOpca     := 0
Local   aSays     := {}
Local   aButtons  := {}
Private cCadastro := STR0001 //"Contabilizacao Off-Line de Guias"
Private cPerg     := "PLSCTB05"

If BD6->(FieldPos("BD6_LA")) == 0
	Aviso(STR0002,STR0003,{"OK"}) //"Atencao"###"Para contabilizar as guias И necessario criar o campo BD6_LA!"
	Return
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta perguntas                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza parametros                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta texto para janela de processamento                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aAdd(aSays,STR0004) //"Este programa tem como objetivo gerar os lancamentos contabeis off-line das"
aAdd(aSays,STR0005) //"guias lancadas, de forma independente dos titulos gerados."

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta botoes para janela de processamento                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
aAdd(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
aAdd(aButtons, { 2,.T.,{|| FechaBatch() }} )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe janela de processamento                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FormBatch(cCadastro,aSays,aButtons)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa Contabilizacao das Guias                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpca == 1
	MsAguarde({|lEnd| PlsCtb05Proc(lEnd)}, STR0006, "", .T.) //"Gerando Contabilizacao Guias"
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PlsCtb05Proc Ё Autor Ё Angelo Sperandio  Ё Data Ё 15.11.05 Ё╠╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Contabilizacao de Guias                                    Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function PlsCtb05Proc(lEnd)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incializa variaveis                                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local   cArquivo   := ""
Local   cChavBD6   := ""
Local   nHdlPrv    := 0
Local   aPadrao    := { { "PA0", .F. }, { "PA1", .F. }, { "PA9", .F. } }
Local   nTotLanc   := 0
Local   cNameBD6   := RetSQLName("BD6")
Local   nPosBAU
Local   nPosBAG
Local   nPosBHU
Local   nPosSA2
Local 	aFlagCTB := {}
Local 	lUsaFlag := GetNewPar("MV_CTBFLAG",.F.)

Private nPeriodo   := 1
Private cLote	  := Space(4)
Private LanceiCtb  := .F.
Private lCabecalho := .F.
Private cAliasCab

Private lDigita
Private lAglut
Private nSeparaPor
Private cCodOpe
Private cMesPag
Private cAnoPag
Private dDigIni
Private dDigFim

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza variaveis com o conteudo dos parametros informados no pergunte Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lDigita    := (mv_par01 == 1)
lAglut     := (mv_par02 == 1)
nSeparaPor := mv_par03
cCodOpe    := mv_par04
cMesPag    := mv_par05
cAnoPag    := mv_par06
dDigIni    := mv_par07
dDigFim    := mv_par08

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define tamanho da regua                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ProcRegua(nPeriodo)

MsProcTxt(PLSTR0001) // "Buscando dados no servidor..."

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros para processamento ...                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cSql := " SELECT BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, R_E_C_N_O_ BD6_RECNO "
cSql += " FROM " + cNameBD6
cSql += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
cSql +=       " BD6_CODOPE =  '" + cCodOpe       + "' AND "
If  ExistBlock("PLSCT05F")
	cSql += ExecBlock("PLSCT05F",.F.,.F.)
Else
	cSql +=       " BD6_ANOPAG =  '" + cAnoPag       + "' AND "
	cSql +=       " BD6_MESPAG =  '" + cMesPag       + "' "
Endif
cSql +=       " AND "
cSql +=       " BD6_LA      = '" + Space(TamSX3("BD6_LA")[1]) + "' AND "
cSql +=       " BD6_SITUAC  = '1' AND " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cSql +=       " BD6_FASE   IN ('3','4') AND " // 1 - Digitacao / 2 - Conferencia / 3 - Pronta / 4 - Faturada
cSql +=       " D_E_L_E_T_ = ' ' "
cSql += " ORDER BY BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV "
PLSQuery(cSql,"BD6QRY")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica o Nёmero do Lote                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LoteCont("PLS")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica a existencia dos Lancamentos Padroes "PA0", "PA1" e "PA9"  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aEval(aPadrao, {|x| x[2] := VerPadrao(x[1])})

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BD6-Itens da Guia                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BD6QRY->(Eof())
	
	LanceiCtb := .F.
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Cabecalho da Guia - BD5 (Consulta/Servico) ou BE4 (Internacao)    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BD6QRY->BD6_TIPGUI $ "  ,01,02" // Guia de Consulta ou Servico
		// Indice 1: BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
		BD5->(DbSetOrder(1))
		BD5->(MsSeek(xFilial("BD5")+BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
		cAliasCab := "BD5"
		BE4->(DbGoBottom())
		BE4->(DbSkip())
	Else
		// Indice 1: BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
		BE4->(DbSetOrder(1))
		BE4->(MsSeek(xFilial("BE4")+BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
		cAliasCab := "BE4"
		BD5->(DbGoBottom())
		BD5->(DbSkip())
	EndIf
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Chama rotina para posicionar tabelas auxiliares que poderao ser     Ё
	//Ё utilizadas no momento da contabilizacao off-line pelo Lancamentos   Ё
	//Ё Padroes PA0, PA1 e PA9                                              Ё
	//Ё Tabelas Posicionadas: BAU, BAG, BHU, SA2, BA1, BA3, BG9, BT5 e BQC  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	fPosTabCab(&(cAliasCab+"->"+cAliasCab+"_CODRDA"), ;
	&(cAliasCab+"->"+cAliasCab+"_OPEUSR"), ;
	&(cAliasCab+"->"+cAliasCab+"_CODEMP"), ;
	&(cAliasCab+"->"+cAliasCab+"_MATRIC"), ;
	&(cAliasCab+"->"+cAliasCab+"_TIPREG"), ;
	&(cAliasCab+"->"+cAliasCab+"_DIGITO") )
	
	nPosBAU := BAU->(RecNo())
	nPosBAG := BAG->(RecNo())
	nPosBHU := BHU->(RecNo())
	nPosSA2 := SA2->(RecNo())
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Contabiliza o Cabecalho da Guia                                     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aPadrao[1, 2] // PA0
		If ! lCabecalho
			PlsCtbCabec(@nHdlPrv,@cArquivo)
		EndIf
		If lUsaFlag
			aAdd(aFlagCTB,{"BD5_LA","S","BD5",BD5->(Recno()),0,0,0})
		EndIf
		nTotLanc += DetProva(nHdlPrv,aPadrao[1, 1],"PLSCTB05",cLote,,,,,,,,@aFlagCTB)
	EndIf
	
	cChavBD6 := BD6QRY->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
	
	Do While ! BD6QRY->(Eof()) .And. ;
		BD6QRY->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == cChavBD6
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Exibe progressao da regua...                                        Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		MsProcTxt(STR0007 + Transform(BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV), "@R 9999.9999.99999999.99999999.9" ) + "... ") //"Proc Guia "
		ProcessMessages()
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona BD6 - Itens da Guia                                       Ё
		//Ё           BAU - Redes de Atendimento                                Ё
		//Ё           BAG - Classes RDA                                         Ё
		//Ё           BHU - RDA x Contabilidade                                 Ё
		//Ё           SA2 - Fornecedores                                        Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD6->(dbGoTo(BD6QRY->BD6_RECNO))
		BAU->(dbGoTo(nPosBAU))
		BAG->(dbGoTo(nPosBAG))
		BHU->(dbGoTo(nPosBHU))
		SA2->(dbGoTo(nPosSA2))
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Chama rotina para posicionar tabelas auxiliares que poderao ser     Ё
		//Ё utilizadas no momento da contabilizacao off-line pelos Lancamentos  Ё
		//Ё Padroes PA1 e PA9                                                   Ё
		//Ё Tabelas Posicionadas: BI3, BT6                                      Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		fPosTabProc()
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Contabiliza os Procedimentos da Guia                                Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If aPadrao[2, 2] // PA1
			If ! lCabecalho
				PlsCtbCabec(@nHdlPrv,@cArquivo)
			EndIf
			If lUsaFlag
				aAdd(aFlagCTB,{"BD6_LA","S","BD6",BD6->(Recno()),0,0,0})
			EndIf
			nTotLanc += DetProva(nHdlPrv,aPadrao[2, 1],"PLSCTB05",cLote,,,,,,,,@aFlagCTB)
		EndIf
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Contabiliza a Composicao de cada Procedimento da Guia               Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		// Indice 1: BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			Do While ! BD7->(Eof()) .And. ;
				BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Chama rotina para posicionar tabelas auxiliares que poderao ser     Ё
				//Ё utilizadas no momento da contabilizacao off-line pelo Lancamentos   Ё
				//Ё Padroes PA9                                                         Ё
				//Ё Tabelas Posicionadas: BAU, BAG, BHU e SA2                           Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				fPosTabComp()
				
				If aPadrao[3, 2] // PA9
					If ! lCabecalho
						PlsCtbCabec(@nHdlPrv,@cArquivo)
					EndIf
					If lUsaFlag
						aAdd(aFlagCTB,{"BD7_LA","S","BD7",BD7->(Recno()),0,0,0})
					EndIf
					nTotLanc += DetProva(nHdlPrv,aPadrao[3, 1],"PLSCTB05",cLote,,,,,,,,@aFlagCTB)
				EndIf
				
				BD7->(DbSkip())
			EndDo
		EndIf
		
		//здддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza Flag de Lan┤amento Cont═bil - BD6 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддды
		If LanceiCtb // Atualizado pelo DetProva
			BD6->(Reclock("BD6",.F.))
			BD6->BD6_LA := "S"
			BD6->(msUnlock())
		EndIf
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acessa proximo registro                                             Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD6QRY->(DbSkip())
	EndDo
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava rodape - por Guia                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lCabecalho .And. nTotLanc > 0 .And. nSeparaPor == 2 // por Guia
		MsProcTxt(STR0008) //"Encerrando Contabilizacao Guia... "
		ProcessMessages()
		PlsCtbIncl(cArquivo,@nHdlPrv,cLote,@nTotLanc)
	EndIf
	
Enddo
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD6QRY->(DbCloseArea())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava rodape - por Periodo                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lCabecalho .And. nTotLanc > 0 .And. nSeparaPor == 1 // por Periodo
	MsProcTxt(STR0009) //"Encerrando Contabilizacao Periodo... "
	ProcessMessages()
	PlsCtbIncl(cArquivo,@nHdlPrv,cLote,@nTotLanc)
EndIf

Return

Static Function PlsCtbCabec(nHdlPrv,cArquivo,lCriar)

lCriar     := If(lCriar=NIL,.F.,lCriar)
nHdlPrv    := HeadProva(cLote,"PLSCTB05",Substr(cUsuario,7,6),@cArquivo,lCriar)
lCabecalho := .T.

Return

Static Function PlsCtbIncl(cArquivo,nHdlPrv,cLote,nTotal)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava rodape                                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nHdlPrv > 0
	RodaProva(nHdlPrv,nTotal)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Envia para Lan┤amento Cont═bil 							      Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cA100Incl(cArquivo,nHdlPrv,3,cLote,lDigita,lAglut)
	lCabecalho := .F.
	nHdlPrv    := 0
	nTotal     := 0
EndIf

Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Funcao    Ё fPosTabCab    Ё Autor Ё Sandro Hoffman Lopes Ё Data Ё 14.12.05 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descricao Ё Posiciona Tabelas para uso no LP "PA0", "PA1" e "PA9"          Ё╠╠
╠╠Ё           Ё BAU, BAG, BHU, SA2, BA1, BA3, BG9, BT5 e BQC                   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function fPosTabCab(cCodRDA, cOpeUsr, cCodEmp, cMatric, cTipreg, cDigito)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BAU-Cadastro RDA                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
	// Indice 1: BAU_FILIAL + BAU_CODIGO
	BAU->(DbSetOrder(1))
	BAU->(MsSeek(xFilial("BAU")+cCodRDA))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BAG-Cadastro Classes da RDA                               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BAG->(BAG_FILIAL+BAG_CODIGO) <> xFilial("BAG")+BAU->BAU_TIPPRE
	// Indice 1: BAG_FILIAL + BAG_CODIGO
	BAG->(DbSetOrder(1))
	BAG->(MsSeek(xFilial("BAG")+BAU->BAU_TIPPRE))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona SA2-Cadastro de Fornecedores                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If SA2->(A2_FILIAL+A2_COD+A2_LOJA) <> xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)
	// Indice 1: A2_FILIAL+A2_COD+A2_LOJA
	SA2->(DbSetOrder(1))
	SA2->(MsSeek(xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BHU-Cadastro Parametros Contabilidade da RDA              Ё
//Ё           (RDA Cadastro / Complemento / Parametros Contabilidade)   Ё
//Ё Cod Lan 101 - Producao Medica                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BHU->(BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO) <> xFilial("BHU")+cCodRDA+cOpeUsr+"101"
	// Indice 1: BHU_FILIAL + BHU_CODIGO + BHU_CODINT + BHU_CODOCO
	BHU->(DbSetOrder(1))
	BHU->(MsSeek(xFilial("BHU")+cCodRDA+cOpeUsr+"101"))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BA1 - Usuarios                                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) <> ;
	xFilial("BA1")+cOpeUsr+cCodEmp+cMatric+cTipreg+cDigito
	// Indice  2: BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
	BA1->(DbSetOrder(2))
	BA1->(MsSeek(xFilial("BA1")+cOpeUsr+cCodEmp+cMatric+cTipreg+cDigito))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BA3 - Familias                                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BA3->(BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB) <> ;
	xFilial("BA3")+cOpeUsr+BA1->(BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	// Indice 1: BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
	BA3->(DbSetOrder(1))
	If BA3->(MsSeek(xFilial("BA3")+cOpeUsr+BA1->(BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona BG9 - Grupo/Empresa                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If BG9->(BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO) <> xFilial("BG9")+cOpeUsr+BA3->(BA3_CODEMP+BA3_TIPOUS)
			// Indice 1: BG9_FILIAL + BG9_CODINT + BG9_CODIGO + BG9_TIPO
			BG9->(DbSetOrder(1))
			BG9->(MsSeek(xFilial("BG9")+cOpeUsr+BA3->(BA3_CODEMP+BA3_TIPOUS)))
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona BT5 - Contrato                                            Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If BT5->(BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO) <> ;
			xFilial("BT5")+cOpeUsr+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
			// Indice 1: BT5_FILIAL + BT5_CODINT + BT5_CODIGO + BT5_NUMCON + BT5_VERSAO
			BT5->(DbSetOrder(1))
			BT5->(MsSeek(xFilial("BT5")+cOpeUsr+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona BQC - Sub-Contrato                                        Ё
		//Ё BQC_CODIGO eh composto por COD OPER + COD EMPR                      Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB) <> ;
			xFilial("BQC")+cOpeUsr+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
			// Indice 1: BQC_FILIAL + BQC_CODIGO + BQC_NUMCON + BQC_VERCON + BQC_SUBCON + BQC_VERSUB
			BQC->(DbSetOrder(1))
			BQC->(MsSeek(xFilial("BQC")+cOpeUsr+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		EndIf
	EndIf
EndIf

Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Funcao    Ё fPosTabProc Ё Autor Ё Sandro Hoffman Lopes Ё Data Ё 14.12.05 Ё╠╠
╠╠цдддддддддддедддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descricao Ё Posiciona Tabelas para uso nos LP "PA1" e "PA9"              Ё╠╠
╠╠Ё           Ё BI3, BT6 e BR8                                               Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function fPosTabProc()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BI3-Produto Saude                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO) <> xFilial("BI3")+BD6->(BD6_OPEUSR+BD6_CODPLA)
	// Indice 5: BI3_FILIAL + BI3_CODINT + BI3_CODIGO
	BI3->(DbSetOrder(5))
	BI3->(MsSeek(xFilial("BI3")+BD6->(BD6_OPEUSR+BD6_CODPLA)))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BT6-Contrato x Produto                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BA3->BA3_TIPOUS = "2" // Contrato Pessoa Juridica
	If BT6->(BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO) <> ;
		xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA
		// Indice 1: BT6_FILIAL + BT6_CODINT + BT6_CODIGO + BT6_NUMCON + BT6_VERCON + BT6_SUBCON + BT6_VERSUB + BT6_CODPRO + BT6_VERSAO
		BT6->(DbSetOrder(1))
		BT6->(MsSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA))
	EndIf
Else
	BT6->(DbGoBottom())
	BT6->(DbSkip())
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BR8 - Tabela Padrao                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
// If BR8->(BR8_FILIAL+BR8_CODPSA+BR8_CODPAD) <> xFilial("BR8")+BD6->(BD6_CODPRO+BD6_CODPAD)
//    // Indice 3: BR8_FILIAL + BR8_CODPSA + BR8_CODPAD
//    BR8->(DbSetOrder(3))
//    BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPRO+BD6_CODPAD)))
// EndIf

Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Funcao    Ё fPosTabComp   Ё Autor Ё Sandro Hoffman Lopes Ё Data Ё 14.12.05 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descricao Ё Posiciona Tabelas para uso no LP "PA9"                         Ё╠╠
╠╠Ё           Ё BAU, BAG, BHU e SA2                                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function fPosTabComp()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BAU-Cadastro RDA                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+BD7->BD7_CODRDA
	// Indice 1: BAU_FILIAL + BAU_CODIGO
	BAU->(DbSetOrder(1))
	BAU->(MsSeek(xFilial("BAU")+BD7->BD7_CODRDA))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BAG-Cadastro Classes da RDA                               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BAG->(BAG_FILIAL+BAG_CODIGO) <> xFilial("BAG")+BAU->BAU_TIPPRE
	// Indice 1: BAG_FILIAL + BAG_CODIGO
	BAG->(DbSetOrder(1))
	BAG->(MsSeek(xFilial("BAG")+BAU->BAU_TIPPRE))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona SA2-Cadastro de Fornecedores                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If SA2->(A2_FILIAL+A2_COD+A2_LOJA) <> xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)
	// Indice 1: A2_FILIAL+A2_COD+A2_LOJA
	SA2->(DbSetOrder(1))
	SA2->(MsSeek(xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BHU-Cadastro Parametros Contabilidade da RDA              Ё
//Ё           (RDA Cadastro / Complemento / Parametros Contabilidade)   Ё
//Ё Cod Lan 101 - Producao Medica                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BHU->(BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO) <> xFilial("BHU")+BD7->(BD7_CODRDA+BD7_OPEUSR)+"101"
	// Indice 1: BHU_FILIAL + BHU_CODIGO + BHU_CODINT + BHU_CODOCO
	BHU->(DbSetOrder(1))
	BHU->(MsSeek(xFilial("BHU")+BD7->(BD7_CODRDA+BD7_OPEUSR)+"101"))
EndIf

Return


/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Funcao    Ё CriaSX1   Ё Autor Ё Sandro Hoffman Lopes Ё Data Ё 14.12.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descricao Ё Atualiza SX1                                               Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function CriaSX1()

Local aRegs	:=	{}

aAdd(aRegs,{cPerg,"01","Mostra Lanc Contab.  ?","","","mv_ch1","N", 1,0,1,"C","","mv_par01","Sim"    ,"","","","","Nao" ,"","","","","","","","","","","","","","","","","","",""   ,""})
aAdd(aRegs,{cPerg,"02","Aglutina Lanc Contab.?","","","mv_ch2","N", 1,0,1,"C","","mv_par02","Sim"    ,"","","","","Nao" ,"","","","","","","","","","","","","","","","","","",""   ,""})
aAdd(aRegs,{cPerg,"03","Separa por           ?","","","mv_ch3","N", 1,0,1,"C","","mv_par03","Periodo","","","","","Guia","","","","","","","","","","","","","","","","","","",""   ,""})
aAdd(aRegs,{cPerg,"04","Operadora            ?","","","mv_ch4","C", 4,0,0,"G","","mv_par04",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","B89",""})
aAdd(aRegs,{cPerg,"05","Mes Competencia      ?","","","mv_ch5","C", 2,0,0,"G","","mv_par05",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","",""   ,""})
aAdd(aRegs,{cPerg,"06","Ano Competencia      ?","","","mv_ch6","C", 4,0,0,"G","","mv_par06",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","",""   ,""})
//   aAdd(aRegs,{cPerg,"07","Data Inicial         ?","","","mv_ch7","D", 8,0,0,"G","","mv_par07",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","",""   ,""})
//   aAdd(aRegs,{cPerg,"08","Data Final           ?","","","mv_ch8","D", 8,0,0,"G","","mv_par08",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","",""   ,""})

PlsVldPerg( aRegs )

Return

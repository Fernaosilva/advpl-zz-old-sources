#Include "Protheus.ch"
#include "Dbtree.ch"
#Include "Folder.ch"
#Include "KEXAA50.CH"

Static nCont := 0				// Contador do Objeto _oPanel1

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao     ³ KEXAA50    ³ Autor ³ Ronaldo Ricardo		     ³ Data ³ 10/06/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡ao  ³ Configuracao dos parametros principais.							 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe    ³ KEXAA50()                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ void       ³                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ KRMS                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacao ³ Nao tem                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±   ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   ±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³   Data   ³    BOPS     ³  Analista    ³               Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³13/04/06  ³090099       ³Danilo Calil  ³ O objeto _oPanel1 estoura quando eh      ³±±
±±³			 ³			   ³			  ³	carregado pela 208 vez, apresentando 	 ³±±
±±³			 ³			   ³			  ³	Error.Log. Como correcao, quando chegar  ³±±
±±³			 ³			   ³			  ³	neste numero, o objeto eh fechado e cria-³±±
±±³			 ³			   ³			  ³	do novamente      						 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function KEXAA50()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis.                                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oBtn04
Local _cSenha := Space(6)
Local _lAbanSen := .F.

Private oDlgMain
Private oFont
Private _lOk := .F.
Private oTree

Private _cOnTree  := "PMSEDT2"
Private _cOffTree := "PMSEDT4"
Private _cOnItm	:= "PMSTASK4"
Private _cOffItm	:= "PMSTASK1"

Private _nItens  := 15
Private _nPanels := 1
Private _oPanel1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Captacao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_IMFISC, MV_OBRCAPT , MV_SINATES, MV_SINAPRO, MV_PRARRE, MV_OBRSINA, 
//MV_USRSINA, MV_SINAL, MV_MUDAF11, MV_DATCAP, MV_FATKITS, MV_KDUPENV, MV_KUSADV, MV_KENVGER
Private _aItem1 := {STR0025,STR0026,STR0027,STR0028,STR0029,STR0030,STR0031,STR0032,STR0033,;
STR0034,STR0035,STR0036,STR0108,STR0109,STR0152}
//"Recebimento do sinal","Captacao Obrigatoria","TES do Sinal","Produto do Sinal","Produto do Arredondamento",
//"Sinal Obrigatorio","Usuarios para Captacao sem Sinal","Utiliza Sinal","Funcionalidade do F11","Pega Data Base",
//"Explode Kits","Envelopes Duplicados","Usa Digito Verificador","Verifica Envelopes Gerados"
Private _cImFisc  := GetMv("MV_IMFISC"), _lImFisc := .F.
Private _aImFisc
Private _cObrCapt := IIF(GetMv("MV_OBRCAPT"),STR0037,STR0038), _lObrCapt := .F. //"Sim" ## "Nao"
Private _aObrCapt := {STR0037,STR0038}
Private _cSinaTES := GetMV("MV_SINATES") + Space(3-Len(GetMV("MV_SINATES")))
Private _cSinaPro := GetMV("MV_SINAPRO") + Space(15-Len(GetMV("MV_SINATES")))
Private _cPrArre  := GetMV("MV_PRARRE") + Space(15-Len(GetMV("MV_PRARRE")))
Private _cObrSina := GetMV("MV_OBRSINA"), _lObrSina := .F.
Private _aObrSina := {"S","N","P"}	//S - bloqueia, P - solicita senha, N - nao bloqueia
Private _cUsrSina := GetMV("MV_USRSINA") + Space(250-Len(GetMV("MV_USRSINA"))), _lUsrSina := .F.
Private _cSinal   := IIF(GetMv("MV_SINAL")=="S",STR0037,STR0038), _lSinal := .F.
Private _aSinal   := {STR0037,STR0038}
Private _cMudaF11 := IIF(GetMv("MV_MUDAF11"),STR0037,STR0038), _lMudaF11 := .F.
Private _aMudaF11 := {STR0037,STR0038}
Private _cDatCap  := IIF(GetMv("MV_DATCAP")=="S",STR0037,STR0038), _lDatCap := .F.
Private _aDatCap  := {STR0037,STR0038}
Private _cFatKits := IIF(GetMv("MV_FATKITS")=="S",STR0037,STR0038), _lFatKits := .F.
Private _aFatKits := {STR0037,STR0038}
Private _cKDupEnv := IIF(GetMv("MV_KDUPENV"),STR0037,STR0038), _lKDupEnv := .F.
Private _aKDupEnv := {STR0037,STR0038}
Private _cKUsaDv  := IIF(GetMv("MV_KUSADV"),STR0037,STR0038), _lKUsaDv := .F.
Private _aKUsaDv  := {STR0037,STR0038}
Private _cKEnvGer := IIF(GetMv("MV_KENVGER"),STR0037,STR0038), _lKEnvGer := .F.
Private _aKEnvGer := {STR0037,STR0038}
Private _cKObsEnv := IIF(GetMv("MV_KOBSENV"),STR0037,STR0038), _lKObsEnv := .F.
Private _aKObsEnv := {STR0037,STR0038}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Precificacao               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_ENTRVIA, MV_KMINIAF, MV_KUSAROL, MV_KOBROLO, MV_MOVAUT, MV_FILPA1
//MV_AUTENTI, MV_ETIQPAD, MV_ETIPORT, MV_AUTUNIC
Private _aItem2 := {STR0039,STR0040,STR0041,STR0042,STR0043,STR0044,STR0045,STR0046,STR0047,STR0127,STR0144,STR0153}
//"Habilita Digitacao do Cliente","Reabre Minilab","Usa Controle de Rolos","Obrigatorio Uso do Rolo","Doc. na Baixa de Insumos",
//"Filtra Envelopes na Precificacao","Autenticacao do Envelope","Modelo de Etiqueta","Porta da Etiqueta","Separacao de cupons"
//"Autentica uma unica vez","Tipos de impressão para autenticação"
Private _cEntrVia := IIF(GetMv("MV_ENTRVIA"),STR0037,STR0038), _lEntrVia := .F.
Private _aEntrVia := {STR0037,STR0038}
Private _cKMiniAF := GetMV("MV_KMINIAF"), _lKMiniAF := .F.
Private _aKMiniAF := {"S","N","P"}	//S - permite, N - nao permite, P - solicita senha
Private _cKUsaRol := IIF(GetMv("MV_KUSAROL"),STR0037,STR0038), _lKUsaRol := .F.
Private _aKUsaRol := {STR0037,STR0038}
Private _cKObRolo := IIF(GetMv("MV_KOBROLO"),STR0037,STR0038), _lKObRolo := .F.
Private _aKObRolo := {STR0037,STR0038}
Private _cMovAut  := GetMV("MV_MOVAUT") + Space(6-Len(GetMV("MV_MOVAUT"))), _lMovAut := .F.
Private _cFilPA1  := IIF(GetMv("MV_FILPA1"),STR0037,STR0038), _lFilPA1 := .F.
Private _aFilPA1  := {STR0037,STR0038}
Private _cAutenti := GetMv("MV_AUTENTI"), _lAutenti := .F.
Private _aAutenti := {"N","A","C","E"} //N - nao autentica, A - somente autentica, C - emite cupom e autentica, E - imprime etiqueta
Private _cEtiqPad := GetMV("MV_ETIQPAD") + Space(15-Len(GetMV("MV_ETIQPAD"))), _lEtiqPad := .F.
Private _cEtiPort := GetMv("MV_ETIPORT") + Space(8-Len(GetMV("MV_ETIPORT"))), _lEtiPort := .F.
Private _nKAvCup  := IIF(Empty(GetMV("MV_KAVCUP")),0,GetMV("MV_KAVCUP")), _lKAvCup := .F.
Private _cAutUnic := IIF(GetMv("MV_AUTUNIC"),STR0037,STR0038), _lAutUnic := .F.
Private _aAutUnic := {STR0037,STR0038}
Private _cImpAut  := GetMv("MV_KIMPAUT"), _lImpaut := .F.
Private _aImpAut

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Comissao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_COMISC, MV_COMISK, MV_COMIKOD
Private _aItem3 := {STR0048,STR0049,STR0050}	
//"Comissao p/ Captador","Tipo de calculo","Calculo de comissao"
Private _cComisC  := IIF(GetMv("MV_COMISC"),STR0037,STR0038), _lComisC := .F.
Private _aComisC  := {STR0037,STR0038}
Private _cComisK  := GetMv("MV_COMISK"), _lComisK := .F.
Private _aComisK  := {"P","V","A"}	//P - produto, V - vendedor, A - ambos
Private _cComiKod := IIF(GetMv("MV_COMIKOD"),STR0037,STR0038), _lComiKod := .F.
Private _aComiKod := {STR0037,STR0038}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impostos                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_ESTADO, MV_ICMPAD, MV_ALIQISS, MV_TESSAI
Private _aItem4 := Iif(cPaisLoc#"BRA",{STR0054},{STR0051,STR0052,STR0053,STR0054})
//"Selecao do Estado","Aliquota de ICMS","Aliquota de ISS","TES de Saida"

Private _cEstado  := GetMv("MV_ESTADO")
Private _nICMPad  := IIF(Empty(GetMV("MV_ICMPAD")),0,GetMV("MV_ICMPAD")), _lICMPad := .F.
Private _nAliqISS := IIF(Empty(GetMV("MV_ALIQISS")),0,GetMV("MV_ALIQISS")), _lAliqISS := .F.
Private _cTESSai := _cTESSaiAnt := GetMv("MV_TESSAI") + Space(3-Len(GetMV("MV_TESSAI")))  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faturamento em batch       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_INTLJFT, MV_ROMANUM, MV_ROMAMSG
Private _aItem5 := {STR0055,STR0056,STR0057}	
//"Usa Faturamento em Batch","Numero do Romaneio","Exibe No. do Romaneio"
Private _cIntLjFt := IIF(GetMv("MV_INTLJFT"),STR0037,STR0038), _lIntLjFt := .F.
Private _aIntLjFt := {STR0037,STR0038}
Private _cRomaNum := GetMv("MV_ROMANUM") + Space(8-Len(GetMV("MV_ROMANUM"))), _lRomaNum := .F.
Private _cRomaMsg := IIF(GetMv("MV_ROMAMSG")=="S",STR0037,STR0038), _lRomaMsg := .F.
Private _aRomaMsg := {STR0037,STR0038}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Promocao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PROMTOD, MV_PROMFAT, MV_PROMIMP, MV_KTRUNCA
Private _aItem6 := {STR0058,STR0059,STR0060,STR0061}	
//"Escolhe Promocao","Aplica na Precificacao","Verifica Historico","Trunca calculo"
Private _cPromTod := IIF(GetMv("MV_PROMTOD"),STR0037,STR0038), _lPromTod := .F.
Private _aPromTod := {STR0037,STR0038}
Private _cPromFat := IIF(GetMv("MV_PROMFAT")=="S",STR0037,STR0038), _lPromFat := .F.
Private _aPromFat := {STR0037,STR0038}
Private _cPromImp := IIF(GetMv("MV_PROMIMP")=="S",STR0037,STR0038), _lPromImp := .F.
Private _aPromImp := {STR0037,STR0038}
Private _cKTrunca := IIF(GetMv("MV_KTRUNCA"),STR0037,STR0038), _lKTrunca := .F.
Private _aKTrunca := {STR0037,STR0038}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vendas                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_IMPNFVD, MV_FISNOTA, MV_KMSGNF, MV_KMOSMOD, MV_ENVCLIE, MV_CONFCLI, MV_KODADES, MV_SEQATE
//MV_USAFOTO, MV_KCLICUP, MV_KZERAIT, MV_KVENENV, MV_KDESENV, MV_KTESENV, MV_KCODENV, MV_NTCOMP
//MV_ESTNEG

Private _aItem7 := {STR0062,IIF(cPaisLoc=="SAL",STR0151,STR0063),STR0064,STR0065,STR0066,STR0067,STR0068,STR0069,STR0070,STR0071,STR0072,;
STR0104,STR0105,STR0106,STR0107,STR0110,STR0145,STR0147,STR0149,STR0150}
	
//"Impressao de NF","NF e Cupom Fiscal","Pergunta se Imprime NF","Exibe Escolha da NF",
//"Venda de Envelope","Utiliza Config. do Cliente na Venda","Novas Regras de Desconto","Repeticao da Tela de Venda",
//"Usa Foto","Solicita nome e CGC/CPF no Cupom Fiscal","Zera itens na troca do cliente","Somente Numero do Envelope"
//"Descricao do Envelope","TES do Envelope","Codigo do produto Envelope", "Emite comprovante C.Corrente,"Estoque negativo"
//"Máximo de itens na nota fiscal","Bloqueia Venda"

Private _cImpNFVd := GetMv("MV_IMPNFVD"), _lImpNFVd := .F.
Private _aImpNFVd := {"N","C","F"}		//N - nao imprim, C - imprime cupom, F - imprime NF
Private _cFisNota := IIF(GetMv("MV_FISNOTA"),STR0037,STR0038), _lFisNota := .F.
Private _aFisNota := {STR0037,STR0038}
Private _cKMsgNF  := IIF(GetMv("MV_KMSGNF"),STR0037,STR0038), _lKMsgNF := .F.
Private _aKMsgNF  := {STR0037,STR0038}
Private _cKMosMod := IIF(GetMv("MV_KMOSMOD"),STR0037,STR0038), _lKMosMod := .F.
Private _aKMosMod := {STR0037,STR0038}
Private _cEnvClie := IIF(GetMv("MV_ENVCLIE"),STR0037,STR0038), _lEnvClie := .F.
Private _aEnvClie := {STR0037,STR0038}
Private _cConfCli := IIF(GetMv("MV_CONFCLI")=="S",STR0037,STR0038), _lConfCli := .F.
Private _aConfCli := {STR0037,STR0038}
Private _cKodaDes := IIF(GetMv("MV_KODADES"),STR0037,STR0038), _lKodaDes := .F.
Private _aKodaDes := {STR0037,STR0038}
Private _cSeqAte  := IIF(GetMv("MV_SEQATE"),STR0037,STR0038), _lSeqAte := .F.
Private _aSeqAte  := {STR0037,STR0038}
Private _cUsaFoto := IIF(GetMv("MV_USAFOTO"),STR0037,STR0038), _lUsaFoto := .F.
Private _aUsaFoto := {STR0037,STR0038}
Private _cKCliCup := GetMv("MV_KCLICUP"), _lKCliCup := .F.
Private _aKCliCup := {"T","P","N"}
Private _cKZeraIt := IIF(GetMv("MV_KZERAIT"),STR0037,STR0038), _lKZeraIt := .F.
Private _aKZeraIt := {STR0037,STR0038}
Private _cKVenEnv := IIF(GetMv("MV_KVENENV"),STR0037,STR0038), _lKVenEnv := .F.
Private _aKVenEnv := {STR0037,STR0038}
Private _cKDesEnv := GetMv("MV_KDESENV") + Space(250-Len(GetMV("MV_KDESENV"))), _lKDesEnv := .F.
Private _cKTESEnv := GetMV("MV_KTESENV") + Space(3-Len(GetMV("MV_KTESENV")))
Private _cKCodEnv := GetMV("MV_KCODENV") + Space(15-Len(GetMV("MV_KCODENV")))
Private _cNtComp  := IIF(GetMv("MV_NTCOMP"),STR0037,STR0038), _lNtComp := .F.
Private _aNtComp  := {STR0037,STR0038}
Private _cKCprNfi := IIF(GetMv("MV_KCPRNFI"),STR0037,STR0038), _lKCprNfi := .F.
Private _aKCprNfi := {STR0037,STR0038}
Private _cEstNeg  := IIF(GetMv("MV_ESTNEG")=="S",STR0037,STR0038), _lEstNeg := .F.
Private _aEstNeg  := {STR0037,STR0038}
Private _nNumIten := IIF(Empty(GetMV("MV_NUMITEN")),0,GetMV("MV_NUMITEN")), _lNumIten := .F.
Private _cKBloqV  := IIF(GetMv("MV_KBLOQV"),STR0037,STR0038), _lKBloqV := .F.
Private _aKBloqV  := {STR0037,STR0038}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Microterminal              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_MICTAUT, MICTINI, MICTFIM, MV_MICTSIN, MV_MICTQTD, MV_MICTPIM, 
//MV_MICTORP, MV_MICTORC, MV_MICTORL, MV_MICTORQ, MV_MICTPTO
Private _aItem8 := {STR0073,STR0074,STR0075,STR0076,STR0077,STR0079,;
STR0078,STR0112,STR0113,STR0114,STR0126}	
//"Microterminais que Autenticam","Comando p/ Ativar Aturenticacao",
//"Comando p/ Finalizar Autenticacao","Usa Sinal","Informa Quant. Antes do Produto",
//"Porta da Autenticacao","Confirma Gravacao","Programa de Impressao","Confirma Impressao"
//"Colunas da Impressora","Exibe Pontos na Entrada de Dados"
Private _cMictAut := GetMv("MV_MICTAUT") + Space(250-Len(GetMV("MV_MICTAUT"))), _lMictAut := .F.
Private _cMictIni := GetMv("MV_MICTINI") + Space(250-Len(GetMV("MV_MICTINI"))), _lMictIni := .F.
Private _cMictFim := GetMv("MV_MICTFIM") + Space(250-Len(GetMV("MV_MICTFIM"))), _lMictFim := .F.
Private _cMictSin := IIF(GetMv("MV_MICTSIN"),STR0037,STR0038), _lMictSin := .F.
Private _aMictSin := {STR0037,STR0038}
Private _cMictQtd := IIF(GetMv("MV_MICTQTD"),STR0037,STR0038), _lMictQtd := .F.
Private _aMictQtd := {STR0037,STR0038}
Private _cMictPim := GetMv("MV_MICTPIM") + Space(8-Len(GetMV("MV_MICTPIM"))), _lMictPim := .F.
Private _aMictPim := {"PARALELA","SERIAL"}
Private _cMictOrp := IIF(GetMv("MV_MICTORP"),STR0037,STR0038), _lMictOrp := .F.
Private _aMictOrp := {STR0037,STR0038}
Private _cMictOrc := GetMv("MV_MICTORC") + Space(250-Len(GetMV("MV_MICTORC"))), _lMictOrc := .F.
Private _cMictOrl := IIF(GetMv("MV_MICTORL"),STR0037,STR0038), _lMictOrl := .F.
Private _aMictOrl := {STR0037,STR0038}
Private _nMictOrq := IIF(Empty(GetMV("MV_MICTORQ")),0,GetMV("MV_MICTORQD")), _lMictOrq := .F.
Private _cMictPto := IIF(GetMv("MV_MICTPTO"),STR0037,STR0038), _lMictPto := .F.
Private _aMictPto := {STR0037,STR0038}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fidelidade                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_TIPOFID, MV_FIDLJMT, MV_DIASFID, MV_KODAMTZ
Private _aItem9 := {STR0080,STR0081,STR0082,STR0083}
//"Tipo da Fidelidade","Premiacao na Matriz ou Loja","Dias p/ Vencto dos Pontos","Loja Matriz"
Private _cTipoFid := GetMv("MV_TIPOFID"), _lTipoFid := .F.
Private _aTipoFid := {"I","T"}		//I - por item, T - por total da venda
Private _cFidLjMt := GetMv("MV_FIDLJMT"), _lFidLjMt := .F.
Private _aFidLjMt := {"L","M"}		//L - pela Loja, M - pela Matriz
Private _nDiasFid := IIF(Empty(GetMV("MV_DIASFID")),0,GetMV("MV_DIASFID")), _lDiasFid := .F.
Private _cKodaMtz := GetMv("MV_KODAMTZ") + Space(2-Len(GetMV("MV_KODAMTZ"))), _lKodaMtz := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ E-mail                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_SERVER, MV_MAILORI, MV_MAILDES, MV_RELSERV, MV_RELACNT, MV_RELPSW
//MV_KMPOP3, MV_KMACNT, MV_KMPSW, MV_KMSLVA, MV_KMCC, MV_KMBCC, MV_KMTDIAL, MV_KMWORKF
Private _aItem11 := {STR0084,STR0085,STR0086,STR0087,STR0088,STR0089,STR0120,STR0121,;
STR0122,STR0123,STR0124,STR0125,STR0146,STR0148,STR0154,STR0155}
//"Servidor smtp de e-mail","E-mail de Origem","E-mail de Destino",
//"Servidor de e-mail para Relatorios","Conta para conexão do Relatório","Senha do e-mail para Relatorios"
//"Servidor pop3 de e-mail","Conta de e-mail para conexao","Senha para conta de e-mail"
//"Diretorio para salvar e-mail","Copias do e-mail","Copia oculta do e-mail"
//"Tentativas de conexao dial-up"
//"Conexão WorkFlow"                                   
//"Autenicação de servidor de emails"
//"Conta de origem do Relatório"

Private _cServer  := GetMv("MV_SERVER")	+ Space(250-Len(GetMV("MV_SERVER")))	, _lServer := .F.
Private _cMailOri := GetMv("MV_MAILORI") + Space(250-Len(GetMV("MV_MAILORI"))), _lMailOri := .F.
Private _cMailDes := GetMv("MV_MAILDES") + Space(250-Len(GetMV("MV_MAILDES"))), _lMailDes := .F.
Private _cRelServ := GetMv("MV_RELSERV") + Space(250-Len(GetMV("MV_RELSERV"))), _lRelServ := .F.
Private _cRelAcnt := GetMv("MV_RELACNT") + Space(250-Len(GetMV("MV_RELACNT"))), _lRelAcnt := .F.
Private _cRelPsw  := GetMv("MV_RELPSW")	+ Space(250-Len(GetMV("MV_RELPSW")))	, _lRelPsw := .F.
Private _cKmPop3  := GetMv("MV_KMPOP3")	+ Space(250-Len(GetMV("MV_KMPOP3")))	, _lKmPop3 := .F.
Private _cKmAcnt  := GetMv("MV_KMACNT")	+ Space(250-Len(GetMV("MV_KMACNT")))	, _lKmAcnt := .F.
Private _cKmPsw   := GetMv("MV_KMPSW")	+ Space(250-Len(GetMV("MV_KMPSW"))) 	, _lKmPsw  := .F.
Private _cKmSlva  := GetMv("MV_KMSLVA")	+ Space(250-Len(GetMV("MV_KMSLVA")))	, _lKmSlva := .F.
Private _cKmCc    := GetMv("MV_KMCC")		+ Space(250-Len(GetMV("MV_KMCC")))  	, _lKmCc   := .F.
Private _cKmBcc   := GetMv("MV_KMBCC")	+ Space(250-Len(GetMV("MV_KMBCC"))) 	, _lKmBcc  := .F.
Private _nKMtDial := IIF(Empty(GetMV("MV_KMTDIAL")),3,GetMV("MV_KMTDIAL")), _lKMtDial := .F.
Private _cKMWorkF := IIF(GetMv("MV_KMWORKF"),STR0037,STR0038), _lKMWorkF := .F.
Private _aKmWorkF := {STR0037,STR0038}
Private _cRelauth := IIF(GetMv("MV_RELAUTH"),STR0037,STR0038), _lRelauth := .F.
Private _aRelauth := {STR0037,STR0038}
Private _cRelFrom := GetMv("MV_RELFROM") + Space(250-Len(GetMV("MV_RELFROM"))), _lRelfrom := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Financeiro                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PREFENV, MV_NATSIN, MV_ENVFALT, MV_NATCONS, 
//MV_KBAIXA, MV_KBXPRO, MV_KBXTES
If cPaisLoc=="BRA"
	Private _aItem12 := {STR0090,STR0091,STR0092,STR0093,STR0115,STR0116,STR0117}
Else
	Private _aItem12 := {STR0090,STR0091,STR0092,STR0093,STR0115,STR0116,STR0117,;
						STR0128,STR0129,STR0130,STR0131,STR0132,STR0133,STR0134,STR0135,STR0136,STR0137,STR0138,STR0139,STR0140,STR0141,STR0142}
EndIf

//"Prefixo do Sinal","Natureza do Sinal","Natureza NCC Envelope Faltante","Natureza do Consorcio","Num. Orc. da Baixa"
//"Produto do Orc. da Baixa","TES do Orc. da Baixa"
//"Titulo da Moeda 1","Titulo da Moeda 2","Titulo da Moeda 3","Titulo da Moeda 4","Titulo da Moeda 5"
//"Simbolo da Moeda 1","Simbolo da Moeda 2","Simbolo da Moeda 3","Simbolo da Moeda 4","Simbolo da Moeda 5"
//"Casas Decimais da Moeda 1","Casas Decimais da Moeda 2","Casas Decimais da Moeda 3","Casas Decimais da Moeda 4","Casas Decimais da Moeda 5"
Private _cPrefEnv := GetMv("MV_PREFENV") + Space(3-Len(GetMv("MV_PREFENV"))), _lPrefEnv := .F.
Private _cNatSin  := GetMv("MV_NATSIN") + Space(10-Len(GetMv("MV_NATSIN")))
Private _cEnvFalt := GetMv("MV_ENVFALT") + Space(10-Len(GetMv("MV_ENVFALT")))
Private _cNatCons := GetMv("MV_NATCONS") + Space(10-Len(GetMv("MV_NATCONS")))
Private _cKBaixa  := GetMv("MV_KBAIXA") + Space(6-Len(GetMv("MV_KBAIXA"))), _lKBaixa := .F.
Private _cKBxPro  := GetMv("MV_KBXPRO") + Space(15-Len(GetMv("MV_KBXPRO")))
Private _cKBxTES  := GetMv("MV_KBXTES") + Space(3-Len(GetMv("MV_KBXTES")))
Private _cMoeda1  := GetMv("MV_MOEDA1") + Space(100-Len(GetMV("MV_MOEDA1"))), _lMoeda1 := .F.
Private _cMoeda2  := GetMv("MV_MOEDA2") + Space(100-Len(GetMV("MV_MOEDA2"))), _lMoeda2 := .F.
Private _cMoeda3  := GetMv("MV_MOEDA3") + Space(100-Len(GetMV("MV_MOEDA3"))), _lMoeda3 := .F.
Private _cMoeda4  := GetMv("MV_MOEDA4") + Space(100-Len(GetMV("MV_MOEDA4"))), _lMoeda4 := .F.
Private _cMoeda5  := GetMv("MV_MOEDA5") + Space(100-Len(GetMV("MV_MOEDA5"))), _lMoeda5 := .F.
Private _cSimb1   := GetMv("MV_SIMB1") + Space(100-Len(GetMV("MV_SIMB1"))), _lSimb1 := .F.
Private _cSimb2   := GetMv("MV_SIMB2") + Space(100-Len(GetMV("MV_SIMB2"))), _lSimb2 := .F.
Private _cSimb3   := GetMv("MV_SIMB3") + Space(100-Len(GetMV("MV_SIMB3"))), _lSimb3 := .F.
Private _cSimb4   := GetMv("MV_SIMB4") + Space(100-Len(GetMV("MV_SIMB4"))), _lSimb4 := .F.
Private _cSimb5   := GetMv("MV_SIMB5") + Space(100-Len(GetMV("MV_SIMB5"))), _lSimb5 := .F.
Private _nCent    := IIF(Empty(GetMV("MV_CENT")),0,GetMV("MV_CENT")), _lCent := .F.
Private _nCent2   := IIF(Empty(GetMV("MV_CENT2")),0,GetMV("MV_CENT2")), _lCent2 := .F.
Private _nCent3   := IIF(Empty(GetMV("MV_CENT3")),0,GetMV("MV_CENT3")), _lCent3 := .F.
Private _nCent4   := IIF(Empty(GetMV("MV_CENT4")),0,GetMV("MV_CENT4")), _lCent4 := .F.
Private _nCent5   := IIF(Empty(GetMV("MV_CENT5")),0,GetMV("MV_CENT5")), _lCent5 := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Backup                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_ARQCOM, MV_RESCOM
Private _aItem13 := {STR0094,STR0095}
//"Comando para Backup","Comando para Restauracao"
Private _cArqCom  := GetMv("MV_ARQCOM") + Space(250-Len(GetMv("MV_ARQCOM"))), _lArqCom := .F.
Private _cResCom  := GetMv("MV_RESCOM") + Space(250-Len(GetMv("MV_RESCOM"))), _lResCom := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Troca/Devolucao            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_KDEVENV, MV_TESTROC, MV_LJNFTRO, MV_LJDELTD, MV_TROCAD, MV_DEVNCC
Private _aItem14 := Iif(cPaisLoc#"NIC",{STR0096,STR0097,STR0099,STR0100,STR0101,STR0098},{STR0096,STR0097,STR0099,STR0100,STR0101})
//"Devolve Envelope","TES da troca","Itens deletados","Exibe botao TROCAR","Gera credito","Serie da NF da troca"
Private _cKDevEnv := IIF(GetMv("MV_KDEVENV"),STR0037,STR0038), _lKDevEnv := .F.
Private _aKDevEnv := {STR0037,STR0038}
Private _cTesTroc := GetMv("MV_TESTROC") + Space(3-Len(GetMv("MV_TESTROC")))
Private _cLjNfTro := GetMv("MV_LJNFTRO") + Space(3-Len(GetMv("MV_LJNFTRO")))
Private _cLjDelTd := IIF(GetMv("MV_LJDELTD")=="S",STR0037,STR0038), _lLjDelTd := .F.
Private _aLjDelTd := {STR0037,STR0038}
Private _cTrocad  := IIF(GetMv("MV_TROCAD"),STR0037,STR0038), _lTrocad := .F.
Private _aTrocad  := {STR0037,STR0038}
Private _cDevNcc  := GetMv("MV_DEVNCC"), _lDevNcc := .F.
Private _aDevNcc  := {"1","2","3"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Outros                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_KALTBAT, MV_TRANGIA
Private _aItem15 := {STR0102,STR0103}
//"Altera Batimento","Transportadora da Guia"
Private _cKAltBat := GetMv("MV_KALTBAT"), _lKAltBat := .F.
Private _aKAltBat := {"N","S","B"}	//S - solicita senha, N - nao solicita senha, B - Bloqueia e so permite o Administrador
Private _cTrangia := GetMv("MV_TRANGIA") + Space(6-Len(GetMv("MV_TRANGIA")))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o parametro MV_IMFISC pelo pais   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	_aImFisc := {"C","D","E"}
Else
	_aImFisc := {"A","C","D","E","F"}
EndIf

_aImpAut := {"H","N","L"}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e o Administrador que esta acessando a rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If Len(cMestra) == 0
//  	cMestra := aConfig()[1]
//EndIf

//If Alltrim(cSenha) # Alltrim(cMestra) 
If PswAdmin(,,__cUserId) != 0 //Se for o Administrador permite alterar os orcamentos
	MsgInfo(OemToAnsi(STR0001),OemToAnsi(STR0000))	//"Atencao!"
	//"Somente o Administrador pode utilizar o configurador de parametros!"
	_lAbanSen := ljGetsenha("",@_cSenha)  // Tela de digitacao da senha	
//	If (Alltrim(_cSenha) # Alltrim(cMestra)) .OR. !_lAbanSen
	If PswAdmin("Administrador",_cSenha) != 0 .OR. !_lAbanSen
	    If _lAbanSen
			MsgInfo(OemToAnsi(STR0111),OemToAnsi(STR0000))	//"Senha do Administrador invalida!" ### "Atencao!"
		Endif	 
		Return
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a janela principal de tratamento da estruturacao.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD

DEFINE MSDIALOG oDlgMain FROM 008,000 TO 035,090 TITLE OemtoAnsi(STR0002)+ Space( 05 ) OF oMainWnd	
// "Configuracao dos parametros principais" 

DEFINE DBTREE oTree FROM 005,005 TO 197,130 CARGO OF oDlgMain ON	CHANGE ( A50MtDet( @oTree ) )
			
oTree:lValidLost:= .f.

DBADDTREE oTree PROMPT OemToAnsi(STR0003+SPACE(25)) OPEN RESOURCE _cOnTree,_cOffTree CARGO "1" + SPACE(4) //"Personalizacoes"       
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arvore com os itens   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaItem()

DBENDTREE	oTree

@ 003,135 TO 180,350 OF oDlgMain PIXEL

DEFINE SBUTTON oBtn04 FROM 185,280 TYPE 1 ENABLE OF oDlgMain PIXEL;
ACTION ( IIF( A50Fim(),(LjMsgRun(OemToAnsi(STR0004),,{|| A50Grava()})),))	//"Aguarde efetuando personalizacao...."

DEFINE SBUTTON FROM 185,280+30 TYPE 2 ENABLE OF oDlgMain PIXEL;
ACTION ( IIF(MsgNoYes(OemToAnsi(STR0005)),oDlgMain:End(),) )	//"Confirma saida do assistente ?"

ACTIVATE	DIALOG oDlgMain CENTERED VALID _lOk

SETAPILHA()

Release Objects oTree

RETURN Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao     ³ CriaItem   ³ Autor ³ Ronaldo Ricardo				  ³ Data ³ 11/06/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡ao  ³ Cria item do objeto oTree														 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ 				 ³ 																		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ KRMS                                                        			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacao ³ Nao tem                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CriaItem()

Local _nY

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tela com a descricao do item inicial do tree   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 007,136 MSPANEL _oPanel1 COLOR CLR_BLUE Size 210,172 OF oDlgMain   
@ 020,020 Say OemToAnsi(STR0007) FONT oFont OF _oPanel1 PIXEL		//"P E R S O N A L I Z A C O E S"
@ 035,020 Say OemToAnsi(STR0008+STR0009) Size 180,350 FONT oFont OF _oPanel1 PIXEL
//"Nas pastas do lado esquerdo estao os grupos de parametros que voce pode alterar." ###
//"Clique sobre cada um para visualiza-los e altera-los."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Itens da arvore   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Captacao - 11
DBADDTREE oTree PROMPT OemToAnsi(STR0010) RESOURCE _cOnTree,_cOffTree CARGO "11" + SPACE(3)		//"Captacao"
For _nY := 1 to Len(_aItem1)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem1[_nY] ) RESOURCE _cOnItm CARGO "11" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Vendas - 12
DBADDTREE oTree PROMPT OemToAnsi(STR0011) RESOURCE _cOnTree,_cOffTree CARGO "12" + SPACE(3)  //"Precificacao"
For _nY := 1 to Len(_aItem2)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem2[_nY] ) RESOURCE _cOnItm CARGO "12" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Comissao - 13
DBADDTREE oTree PROMPT OemToAnsi(STR0012) RESOURCE _cOnTree,_cOffTree CARGO "13" + SPACE(3)  	//"Comissao"
For _nY := 1 to Len(_aItem3)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem3[_nY] ) RESOURCE _cOnItm CARGO "13" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Impostos - 14
DBADDTREE oTree PROMPT OemToAnsi(STR0013) RESOURCE _cOnTree,_cOffTree CARGO "14" + SPACE(3)  	//"Impostos"
For _nY := 1 to Len(_aItem4)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem4[_nY] ) RESOURCE _cOnItm CARGO "14" + StrZero(Iif(cPaisLoc=="BRA",_nY,4),3)
Next _nY
DBENDTREE	oTree

//Faturamento em batch - 15
DBADDTREE oTree PROMPT OemToAnsi(STR0014) RESOURCE _cOnTree,_cOffTree CARGO "15" + SPACE(3)  	//"Faturamento em batch"
For _nY := 1 to Len(_aItem5)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem5[_nY] ) RESOURCE _cOnItm CARGO "15" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Promocao - 16
DBADDTREE oTree PROMPT OemToAnsi(STR0015) RESOURCE _cOnTree,_cOffTree CARGO "16" + SPACE(3)  	//"Promocao"
For _nY := 1 to Len(_aItem6)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem6[_nY] ) RESOURCE _cOnItm CARGO "16" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Promocao - 17
DBADDTREE oTree PROMPT OemToAnsi(STR0016) RESOURCE _cOnTree,_cOffTree CARGO "17" + SPACE(3)  	//"Vendas"
For _nY := 1 to Len(_aItem7)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem7[_nY] ) RESOURCE _cOnItm CARGO "17" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Microterminal - 18
DBADDTREE oTree PROMPT OemToAnsi(STR0017) RESOURCE _cOnTree,_cOffTree CARGO "18" + SPACE(3)  	//"Microterminal"
For _nY := 1 to Len(_aItem8)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem8[_nY] ) RESOURCE _cOnItm CARGO "18" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Fidelidade - 19
DBADDTREE oTree PROMPT OemToAnsi(STR0018) RESOURCE _cOnTree,_cOffTree CARGO "19" + SPACE(3)  	//"Fidelidade"
For _nY := 1 to Len(_aItem9)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem9[_nY] ) RESOURCE _cOnItm CARGO "19" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//E-mail - 1B
DBADDTREE oTree PROMPT OemToAnsi(STR0020) RESOURCE _cOnTree,_cOffTree CARGO "1B" + SPACE(3)  	//"E-mail"
For _nY := 1 to Len(_aItem11)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem11[_nY] ) RESOURCE _cOnItm CARGO "1B" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Financeiro - 1C
DBADDTREE oTree PROMPT OemToAnsi(STR0021) RESOURCE _cOnTree,_cOffTree CARGO "1C" + SPACE(3)  	//"Financeiro"
For _nY := 1 to Len(_aItem12)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem12[_nY] ) RESOURCE _cOnItm CARGO "1C" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Backup - 1D
DBADDTREE oTree PROMPT OemToAnsi(STR0022) RESOURCE _cOnTree,_cOffTree CARGO "1D" + SPACE(3)  	//"Backup"
For _nY := 1 to Len(_aItem13)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem13[_nY] ) RESOURCE _cOnItm CARGO "1D" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Troca/Devolucao - 1E
DBADDTREE oTree PROMPT OemToAnsi(STR0023) RESOURCE _cOnTree,_cOffTree CARGO "1E" + SPACE(3)  	//"Troca/Devolucao"
For _nY := 1 to Len(_aItem14)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem14[_nY] ) RESOURCE _cOnItm CARGO "1E" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

//Outros - 1F
DBADDTREE oTree PROMPT OemToAnsi(STR0024) RESOURCE _cOnTree,_cOffTree CARGO "1F" + SPACE(3)  	//"Outros"
For _nY := 1 to Len(_aItem15)
	DBADDITEM oTree PROMPT OemToAnsi( _aItem15[_nY] ) RESOURCE _cOnItm CARGO "1F" + StrZero(_nY,3)
Next _nY
DBENDTREE	oTree

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao     ³ Oculta     ³ Autor ³ Ronaldo Ricardo			 ³ Data ³ 11/06/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡ao  ³ Oculta dados da tela ao lado do oTree								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ 			³ 														 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ KRMS                                                      			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacao ³ Nao tem                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Oculta()

Local _nX 						// Controle de For
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o objeto foi carregado mais de 205 vezes, ³
//³eh recriado. Isto eh para evitar ERROR.LOG   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCont <= 205
	For _nX := 1 to _nPanels
		IIF(ValType(&("_oPanel"+Alltrim(Str(_nX))))=="O",&("_oPanel"+Alltrim(Str(_nX))+":End()"),)
	Next _nX
	nCont++
Else
	nCont := 0
	A50Grava()
	KEXAA50()
EndIf

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao     ³ A50MtDet   ³ Autor ³ Ronaldo Ricardo		     ³ Data ³ 11/06/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡ao  ³ Monta os dados que serao exibidos ao lado da arvore de parametros.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe    ³ A50MtDet( )                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ oTree      ³ Objeto do Tree de definicao dos segmentos do SisPag.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ KRMS                                                        			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacao ³ Nao tem                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A50MtDet( oTree )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis.                                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPos := Alltrim(oTree:GetCargo())		//posicao atual no tree

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados que aparecem nos itens da arvore conforme valor de ( Cargo ) do Tree      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPos == "1"		//Personalizacoes
	Oculta()		//U_Oculta tela
	@ 007,136 MSPANEL _oPanel1 COLOR CLR_BLUE Size 210,172 OF oDlgMain
	@ 020,020 Say OemToAnsi(STR0007) FONT oFont OF _oPanel1 PIXEL  //"P E R S O N A L I Z A C O E S"
	@ 035,020 Say OemToAnsi(STR0008+STR0009) Size 180,350 FONT oFont OF _oPanel1 PIXEL
ElseIf SubStr(nPos,1,2) == "11"		//CAPTACAO
	KEXAA50A(nPos)
ElseIf SubStr(nPos,1,2) == "12"		//PRECIFICACAO
	KEXAA50A(nPos)
ElseIf SubStr(nPos,1,2) == "13"		//COMISSAO
	KEXAA50A(nPos)
ElseIf SubStr(nPos,1,2) == "14"		//IMPOSTOS
	KEXAA50A(nPos)
ElseIf SubStr(nPos,1,2) == "15"		//FATURAMENTO EM BATCH
	KEXAA50A(nPos)
ElseIf SubStr(nPos,1,2) == "16"		//PROMOCAO
	KEXAA50A(nPos)
ElseIf SubStr(nPos,1,2) == "17"		//VENDAS
	KEXAA50B(nPos)
ElseIf SubStr(nPos,1,2) == "18"		//MICROTERMINAL
	KEXAA50B(nPos)
ElseIf SubStr(nPos,1,2) == "19"		//FIDELIDADE
	KEXAA50B(nPos)
ElseIf SubStr(nPos,1,2) == "1B"		//E-MAIL
	KEXAA50B(nPos)
ElseIf SubStr(nPos,1,2) == "1C"		//FINANCEIRO
	KEXAA50C(nPos)
ElseIf SubStr(nPos,1,2) == "1D"		//BACKUP
	KEXAA50C(nPos)
ElseIf SubStr(nPos,1,2) == "1E"		//TROCA/DEVOLUCAO
	KEXAA50C(nPos)
ElseIf SubStr(nPos,1,2) == "1F"		//OUTROS
	KEXAA50C(nPos)	
EndIf

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao     ³ A50Fim     ³ Autor ³ Ronaldo Ricardo				  ³ Data ³ 11/06/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡ao  ³ Confirma gravacao dos parametros												 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ 				 ³ 																		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ KRMS                                                        			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacao ³ Nao tem                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A50Fim()

If MsgNoYes(OemToAnsi(STR0006),OemToAnsi(STR0000))
	//"Se voce confirmar os parametros alterados serao gravados."+CHR(13)+"Confirma ? " ### "Atencao!" 
	Return(.T.)	
EndIf	

Return(.F.)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao     ³ A50Grava   ³ Autor ³ Ronaldo Ricardo				  ³ Data ³ 11/06/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡ao  ³ Grava os parametros																 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ 				 ³ 																		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ KRMS                                                        			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacao ³ Nao tem                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A50Grava()

Local _aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Captacao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lImFisc		//MV_IMFISC
	PutMv("MV_IMFISC",_cImFisc)
EndIf

If _lObrCapt	//MV_OBRCAPT
	PutMv("MV_OBRCAPT",IIF(_cObrCapt==STR0037,.T.,.F.))
EndIf

//MV_SINATES - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_SINATES",_cSinaTES)

//MV_SINAPRO - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_SINAPRO",_cSinaPro)

//MV_PRARRE - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_PRARRE",_cPrArre)

If _lObrSina	//MV_OBRSINA
	PutMv("MV_OBRSINA",_cObrSina)
EndIf

If _lUsrSina	//MV_USRSINA
	PutMv("MV_USRSINA",_cUsrSina)
EndIf

If _lSinal		//MV_SINAL
	PutMv("MV_SINAL",IIF(_cSinal==STR0037,"S","N"))
EndIf

If _lMudaF11	//MV_MUDAF11
	PutMv("MV_MUDAF11",IIF(_cMudaF11==STR0037,.T.,.F.))
EndIf

If _lDatCap		//MV_DATCAP
	PutMv("MV_DATCAP",IIF(_cDatCap==STR0037,"S","N"))
Endif

If _lFatKits	//MV_FATKITS
	PutMv("MV_FATKITS",IIF(_cFatKits==STR0037,"S","N"))
EndIf

If _lKDupEnv	//MV_KDUPENV
	PutMv("MV_KDUPENV",IIF(_cKDupEnv==STR0037,.T.,.F.))	
EndIf

If _lKUsaDv		//MV_KUSADV
	PutMv("MV_KUSADV",IIF(_cKUsaDv==STR0037,.T.,.F.))	
EndIf

If _lKEnvGer	//MV_KENVGER
	PutMv("MV_KENVGER",IIF(_cKEnvGer==STR0037,.T.,.F.))	
EndIf

If _lKObsEnv	//MV_KOBSENV
	PutMv("MV_KOBSENV",IIF(_cKObsEnv==STR0037,.T.,.F.))	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Precificacao               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lEntrVia	//MV_ENTRVIA
	PutMv("MV_ENTRVIA",IIF(_cEntrVia==STR0037,.T.,.F.))
EndIf

If _lKMiniAF		//MV_KMINIAF
	PutMv("MV_KMINIAF",_cKMiniAF)	
EndIf

If _lKUsaRol	//MV_KUSAROL
	PutMv("MV_KUSAROL",IIF(_cKUsaRol==STR0037,.T.,.F.))
EndIf

If _lKObRolo	//MV_KOBROLO
	PutMv("MV_KOBROLO",IIF(_cKObRolo==STR0037,.T.,.F.))
EndIf

If _lMovAut		//MV_MOVAUT
	PutMv("MV_MOVAUT",_cMovAut)
EndIf

If _lFilPA1		//MV_FILPA1
	PutMv("MV_FILPA1",IIF(_cFilPA1==STR0037,.T.,.F.))
EndIf

If _lAutenti	//MV_AUTENTI
	PutMv("MV_AUTENTI",_cAutenti)
EndIf

If _lEtiqPad	//MV_ETIQPAD
	PutMv("MV_ETIQPAD",_cEtiqPad)
EndIf

If _lEtiPort	//MV_ETIPORT
	PutMv("MV_ETIPORT",_cEtiPort)
EndIf

If _lKAvCup		//MV_KAVCUP
	PutMv("MV_KAVCUP",_nKAvCup)
EndIf

If _lAutUnic
	PutMv("MV_AUTUNIC",IIF(_cAutUnic==STR0037,.T.,.F.))
EndIf

If _lImpAut	//MV_KIMPAUT
	PutMv("MV_KIMPAUT",_cImpAut)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Comissao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lComisC		//MV_COMISC
	PutMv("MV_COMISC",IIF(_cComisC==STR0037,.T.,.F.))
Endif

If _lComisK		//MV_COMISK
	PutMv("MV_COMISK",_cComisK)
EndIf

If _lComiKod	//MV_COMIKOD
	PutMv("MV_COMIKOD",IIF(_cComiKod==STR0037,.T.,.F.))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impostos                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_ESTADO - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_ESTADO",_cEstado)	

If _lICMPad		//MV_ICMPAD
	PutMv("MV_ICMPAD",_nICMPad)
EndIf

If _lAliqISS	//MV_ALIQISS
	PutMv("MV_ALIQISS",_nAliqISS)
EndIf

//MV_TESSAI - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_TESSAI",_cTESSai)
           
If cPaisLoc=="CHI" .AND. (_cTESSai#_cTESSaiAnt)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama rotina para relacionar TES de saida com TES de entrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	KDRelaTES(_cTESSai)
		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faturamento em batch       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lIntLjFt	//MV_INTLJFT
	PutMv("MV_INTLJFT",IIF(_cIntLjFt==STR0037,.T.,.F.))
EndIf

If _lRomaNum	//MV_ROMANUM
	PutMv("MV_ROMANUM",_cRomaNum)
Endif

If _lRomaMsg	//MV_ROMAMSG
	PutMv("MV_ROMAMSG",IIF(_cRomaMsg==STR0037,"S","N"))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Promocao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lPromTod	//MV_PROMTOD
	PutMv("MV_PROMTOD",IIF(_cPromTod==STR0037,.T.,.F.))
EndIf

If _lPromFat	//MV_PROMFAT
	PutMv("MV_PROMFAT",IIF(_cPromFat==STR0037,"S","N"))
EndIf

If _lPromImp	//MV_PROMIMP
	PutMv("MV_PROMIMP",IIF(_cPromImp==STR0037,"S","N"))
EndIf

If _lKTrunca	//MV_KTRUNCA
	PutMV("MV_KTRUNCA",IIF(_cKTrunca==STR0037,.T.,.F.))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vendas                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lImpNFVd	//MV_IMPNFVD
	PutMv("MV_IMPNFVD",_cImpNFVd)
EndIf

If _lFisNota	//MV_FISNOTA
	PutMv("MV_FISNOTA",IIF(_cFisNota==STR0037,.T.,.F.))
EndIf

If _lKMsgNF		//MV_KMSGNF
	PutMv("MV_KMSGNF",IIF(_cKMsgNF==STR0037,.T.,.F.))
EndIf

If _lKMosMod	//MV_KMOSMOD
	PutMv("MV_KMOSMOD",IIF(_cKMosMod==STR0037,.T.,.F.))
EndIf

If _lEnvClie	//MV_ENVCLIE
	PutMv("MV_ENVCLIE",IIF(_cEnvClie==STR0037,.T.,.F.))
EndIf

If _lConfCli	//MV_CONFCLI
	PutMv("MV_CONFCLI",IIF(_cConfCli==STR0037,"S","N"))
EndIf

If _lKodaDes	//MV_KODADES
	PutMv("MV_KODADES",IIF(_cKodaDes==STR0037,.T.,.F.))
EndIf

If _lSeqAte		//MV_SEQATE
	PutMv("MV_SEQATE",IIF(_cSeqAte==STR0037,.T.,.F.))
EndIf

If _lUsaFoto	//MV_USAFOTO
	PutMv("MV_USAFOTO",IIF(_cUsaFoto==STR0037,.T.,.F.))
EndIf

If _lKCliCup	//MV_KCLICUP
	PutMv("MV_KCLICUP",_cKCliCup)
EndIf

If _lKZeraIt	//MV_KZERAIT
	PutMV("MV_KZERAIT",IIF(_cKZeraIt==STR0037,.T.,.F.))
EndIf

If _lKVenEnv	//MV_KVENENV
	PutMV("MV_KVENENV",IIF(_cKVenEnv==STR0037,.T.,.F.))
EndIf	

If _lKDesEnv	//MV_KDESENV
	PutMv("MV_KDESENV",_cKDesEnv)
EndIf

//MV_KTESENV - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_KTESENV",_cKTESEnv)

//MV_KCODENV - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_KCODENV",_cKCodEnv)

If _lNtComp		//MV_NTCOMP
	PutMv("MV_NTCOMP",IIF(_cNtComp==STR0037,.T.,.F.))
EndIf

If _lKCprNfi	//MV_KCPRNFI
	PutMv("MV_KCPRNFIP",IIF(_cKCprNfi==STR0037,.T.,.F.))
EndIf
		
If _lEstNeg	//MV_ESTNEG
	PutMv("MV_ESTNEG",IIF(_cEstNeg==STR0037,"S","N"))
EndIf

If _lNumIten		//MV_NUMITEN
	PutMv("MV_NUMITEN",_nNumIten)
EndIf

If _lKBloqV	//MV_KBLOQV
	PutMv("MV_KBLOQV",IIF(_cKBloqV==STR0037,.T.,.F.))
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Microterminal              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lMictAut	//MV_MICTAUT
	PutMv("MV_MICTAUT",_cMictAut)
EndIf

If _lMictIni	//MV_MICTINI
	PutMv("MV_MICTINI",_cMictIni)
EndIf

If _lMictFim	//MV_MICTFIM
	PutMv("MV_MICTFIM",_cMictFim)
EndIf

If _lMictSin	//MV_MICTSIN
	PutMv("MV_MICTSIN",IIF(_cMictSin==STR0037,.T.,.F.))
EndIf

If _lMictQtd	//MV_MICTQTD
	PutMv("MV_MICTQTD",IIF(_cMictQtd==STR0037,.T.,.F.))
EndIf

If _lMictPim	//MV_MICTPIM
	PutMv("MV_MICTPIM",_cMictPim)
EndIf

If _lMictOrp	//MV_MICTORP
	PutMv("MV_MICTORP",IIF(_cMictOrp==STR0037,.T.,.F.))
EndIf

If _lMictOrc	//MV_MICTORC
	PutMv("MV_MICTORC",_cMictOrc)
EndIf

If _lMictOrl	//MV_MICTORL
	PutMv("MV_MICTORL",IIF(_cMictOrl==STR0037,.T.,.F.))
EndIf

If _lMictOrq
	PutMv("MV_MICTORQ",_nMictOrq)
EndIf

If _lMictPto	//MV_MICTPTO
	PutMv("MV_MICTPTO",IIF(_cMictPto==STR0037,.T.,.F.))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fidelidade                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lTipoFid	//MV_TIPOFID
	PutMv("MV_TIPOFID",_cTipoFid)
EndIf

If _lFidLjMt	//MV_FIDLJMT
	PutMv("MV_FIDLJMT",_cFidLjMt)
EndIf

If _lDiasFid	//MV_DIASFID
	PutMv("MV_DIASFID",_nDiasFid)
EndIf

If _lKodaMtz	//MV_KODAMTZ
	PutMv("MV_KODAMTZ",_cKodaMtz)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ E-mail                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lServer		//MV_SERVER
	PutMv("MV_SERVER",_cServer)
EndIf

If _lMailOri	//MV_MAILORI
	PutMv("MV_MAILORI",_cMailOri)
EndIf

If _lMailDes	//MV_MAILDES
	PutMv("MV_MAILDES",_cMailDes)
EndIf

If _lRelServ	//MV_RELSERV
	PutMv("MV_RELSERV",_cRelServ)
EndIf
	
If _lRelAcnt	//MV_RELACNT
	PutMv("MV_RELACNT",_cRelAcnt)
EndIf

If _lRelPsw		//MV_RELPSW
	PutMv("MV_RELPSW",_cRelPsw)
EndIf	

If _lKmPop3		//MV_KMPOP3
	PutMv("MV_KMPOP3",_cKmPop3)
EndIf

If _lKmAcnt		//"MV_KMACNT"
	PutMv("MV_KMACNT",_cKmAcnt)
EndIf

If _lKmPsw		//"MV_KMPSW"
	PutMv("MV_KMPSW",_cKmPsw)
EndIf	

If _lKmSlva		//"MV_KMSLVA"
	PutMv("MV_KMSLVA",_cKmSlva)
EndIf

If _lKmCc		//"MV_KMCC"
	PutMv("MV_KMCC",_cKmCc)
EndIf
	
If _lKmBcc		//"MV_KMBCC"
	PutMv("MV_KMBCC",_cKmBcc)
EndIf	

If _lKMtDial	//MV_KMTDIAL
	PutMv("MV_KMTDIAL",_nKMtDial)
EndIf

If _lKMWorkF	//MV_KMWORKF
	PutMv("MV_KMWORKF",IIF(_cKMWorkF==STR0037,.T.,.F.))
EndIf

If _lRelauth	//MV_RELAUTH
	PutMv("MV_RELAUTH",IIF(_cRelauth==STR0037,.T.,.F.))
EndIf

If _lRelfrom	//MV_RELFROM
	PutMv("MV_RELFROM",_cRelFrom)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Financeiro                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lPrefEnv	//MV_PREFENV
	PutMv("MV_PREFENV",_cPrefEnv)
EndIf

//MV_NATSIN - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_NATSIN",_cNatSin)

//MV_ENVFALT - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_ENVFALT",_cEnvFalt)

//MV_NATCONS - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_NATCONS",_cNatCons)

If _lKBaixa		//MV_KBAIXA
	PutMv("MV_KBAIXA",_cKBaixa)
EndIf

//MV_KBXPRO - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_KBXPRO",_cKBxPro)

//MV_KBXTES - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_KBXTES",_cKBxTES)

If cPaisLoc # "BRA"

	If _lMoeda1		//MV_MOEDA1
		PutMv("MV_MOEDA1",_cMoeda1)
	EndIf
	
	If _lMoeda2		//MV_MOEDA2
		PutMv("MV_MOEDA2",_cMoeda2)
	EndIf
	
	If _lMoeda3		//MV_MOEDA3
		PutMv("MV_MOEDA3",_cMoeda3)
	EndIf
	
	If _lMoeda4		//MV_MOEDA4
		PutMv("MV_MOEDA4",_cMoeda4)
	EndIf
	
	If _lMoeda5		//MV_MOEDA5
		PutMv("MV_MOEDA5",_cMoeda5)
	EndIf
	
	If _lSimb1	//MV_SIMB1
		PutMv("MV_SIMB1",_cSimb1)
	EndIf
	
	If _lSimb2	//MV_SIMB2
		PutMv("MV_SIMB2",_cSimb2)
	EndIf
	
	If _lSimb3	//MV_SIMB3
		PutMv("MV_SIMB3",_cSimb3)
	EndIf
	
	If _lSimb4	//MV_SIMB4
		PutMv("MV_SIMB4",_cSimb4)
	EndIf
	
	If _lSimb5	//MV_SIMB5
		PutMv("MV_SIMB5",_cSimb5)
	EndIf
	
	If _lCent 	//MV_CENT 
		PutMv("MV_CENT",_nCent)
	EndIf
	
	If _lCent2	//MV_CENT2
		PutMv("MV_CENT2",_nCent2)
	EndIf
	
	If _lCent3	//MV_CENT3
		PutMv("MV_CENT3",_nCent3)
	EndIf
	
	If _lCent4	//MV_CENT4
		PutMv("MV_CENT4",_nCent4)
	EndIf
	
	If _lCent5	//MV_CENT5
		PutMv("MV_CENT5",_nCent5)
	EndIf
	
Endif
	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Backup                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lArqCom		//MV_ARQCOM
	PutMv("MV_ARQCOM",_cArqCom)
EndIf

If _lResCom		//MV_RESCOM
	PutMv("MV_RESCOM",_cResCom)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Troca/Devolucao            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lKDevEnv	//MV_KDEVENV
	PutMv("MV_KDEVENV",IIF(_cKDevEnv==STR0037,.T.,.F.))
EndIf

//MV_TESTROC - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_TESTROC",_cTesTroc)

//MV_LJNFTRO - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_LJNFTRO",_cLjNfTro)

If _lLjDelTd	//MV_LJDELTD
	PutMv("MV_LJDELTD",IIF(_cLjDelTd==STR0037,"S","N"))
EndIf

If _lTrocad		//MV_TROCAD
	PutMv("MV_TROCAD",IIF(_cTrocad==STR0037,.T.,.F.))
EndIf

If _lDevNcc		//MV_DEVNCC
	PutMv("MV_DEVNCC",_cDevNcc)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Outros                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lKAltBat	//MV_KALTBAT
	PutMv("MV_KALTBAT",_cKAltBat)
EndIf

//MV_TRANGIA - Este parametro e gravado sempre porque no ON CHANGE com F3 nao esta funcionando
PutMv("MV_TRANGIA",_cTrangia)

RestArea(_aArea)

//Fecha janela
_lOk := .T.
oDlgMain:End()

Return


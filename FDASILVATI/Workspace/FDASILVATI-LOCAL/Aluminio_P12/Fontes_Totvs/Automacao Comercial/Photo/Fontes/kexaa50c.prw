#Include "Protheus.ch"
#Include "KEXAA50C.CH"                                    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao     ³ KEXAA50C   ³ Autor ³ Ronaldo Ricardo		     ³ Data ³ 11/06/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡ao  ³ Monta os dados que serao exibidos ao lado da arvore de parametros.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe    ³ KEXAA50C( )                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ nPos       ³ Posicao na arvore										 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ KRMS                                                      			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacao ³ Nao tem                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXAA50C( nPos )          

Do Case

	case nPos == "1C"		//Financeiro
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0004) FONT oFont OF _oPanel1 PIXEL  //"F I N A N C E I R O"
		@ 035,020 Say OemtoAnsi(STR0005)+OemtoAnsi(STR0006)+OemToAnsi(STR0007)+CHR(13)+CHR(13)+;
		OemToAnsi(STR0001) Size 180,350 	FONT oFont OF _oPanel1 PIXEL
		//"O KRMS possui diversas rotinas para o gerenciamento financeiro da loja, tais como : "
		//"contas a pagar e a receber, classificacao das movimentacoes por naturezas, controle de saldos "
		//"bancarios, fluxo de caixa e outras funcoes." ### "Se necessario altere os parametros relacionados a este item."
		                                   
	Case nPos == "1C001"		//MV_PREFENV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_PREFENV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0008) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o prefixo do titulo gerado para o sinal "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cPrefEnv Picture "@!" ON CHANGE _lPrefEnv := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "1C002"		//MV_NATSIN
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_NATSIN" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0009) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a natureza do titulo do sinal "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cNatSin Picture "@!" F3 "SED" Valid(Vazio() .Or. ExistCpo("SED",_cNatSin)) ;
				SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "1C003"		//MV_ENVFALT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_ENVFALT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0010+STR0011) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a natureza do titulo gerado para a NCC dos envelopes faltantes " ### "que tiveram sinal "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cEnvFalt Picture "@!" F3 "SED" Valid(Vazio() .Or. ExistCpo("SED",_cEnvFalt)) ;
				SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "1C004"		//MV_NATCONS
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_NATCONS" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0012) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a natureza do titulo gerado para consorcio "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cNatCons Picture "@!" F3 "SED" Valid(Vazio() .Or. ExistCpo("SED",_cNatCons)) ;
				SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C005"		//MV_KBAIXA
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_KBAIXA" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0036+STR0037) Size 180,350 FONT oFont OF _oPanel1 PIXEL	
		//"Neste parametro informe o numero inicial para gerar o orcamento da " ### "baixa de titulos no caixa."
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKBaixa Picture "@!" ON CHANGE _lKBaixa := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C006"		//MV_KBXPRO
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_KBXPRO" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0038+STR0037) Size 180,350 FONT oFont OF _oPanel1 PIXEL	
		//"Neste parametro informe o produto que sera gravado no orcamento da " ### "baixa de titulos no caixa."
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKBxPro Picture "@!" F3 "SB1" Valid(Vazio() .Or. ExistCpo("SB1",_cKBxPro)) ;
				SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
				
	Case nPos == "1C007"		//MV_KBXTES
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_KBXTES" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0039+STR0037) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o TES que sera gravado no orcamento da " ### "baixa de titulos no caixa."
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKBxTES Picture "@!" F3 "SF4" Valid(Vazio() .Or. ExistCpo("SF4",_cKBxTES)) ;
				SIZE 30,5 FONT oFont OF _oPanel1 PIXEL								

	Case nPos == "1C008"		//MV_MOEDA1
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_MOEDA1" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0040) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o titulo da moeda 1 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMoeda1 Picture "@!" ON CHANGE _lMoeda1 := .T. SIZE 100,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "1C009"		//MV_MOEDA2
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_MOEDA2" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0041) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o titulo da moeda 2 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMoeda2 Picture "@!" ON CHANGE _lMoeda2 := .T. SIZE 100,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C010"		//MV_MOEDA3
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_MOEDA3" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0042) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o titulo da moeda 3 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMoeda3 Picture "@!" ON CHANGE _lMoeda3 := .T. SIZE 100,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C011"		//MV_MOEDA4
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_MOEDA4" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0043) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o titulo da moeda 4 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMoeda4 Picture "@!" ON CHANGE _lMoeda4 := .T. SIZE 100,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C012"		//MV_MOEDA5
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_MOEDA5" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0044) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o titulo da moeda 5 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMoeda5 Picture "@!" ON CHANGE _lMoeda5 := .T. SIZE 100,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C013"		//MV_SIMB1
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_SIMB1" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0045) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o simbolo utilizado pela moeda 1 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cSimb1 Picture "@!" ON CHANGE _lSimb1 := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C014"		//MV_SIMB2
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_SIMB2" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0046) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o simbolo utilizado pela moeda 2 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cSimb2 Picture "@!" ON CHANGE _lSimb2 := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C015"		//MV_SIMB3
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_SIMB3" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0047) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o simbolo utilizado pela moeda 3 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cSimb3 Picture "@!" ON CHANGE _lSimb3 := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C016"		//MV_SIMB4
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_SIMB4" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0048) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o simbolo utilizado pela moeda 4 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cSimb4 Picture "@!" ON CHANGE _lSimb4 := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C017"		//MV_SIMB5
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_SIMB5" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0049) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o simbolo utilizado pela moeda 5 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cSimb5 Picture "@!" ON CHANGE _lSimb5 := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C018"		//MV_CENT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_CENT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0050) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero de casas decimais utilizados para impressao de valores na moeda 1 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nCent Valid Positivo() Picture "@E 9"  ON CHANGE _lCent := .T. ;
		SIZE 15,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C019"		//MV_CENT2
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_CENT2" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0051) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero de casas decimais utilizados para impressao de valores na moeda 2 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nCent2 Valid Positivo() Picture "@E 9"  ON CHANGE _lCent2 := .T. ;
		SIZE 15,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C020"		//MV_CENT3
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_CENT3" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0052) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero de casas decimais utilizados para impressao de valores na moeda 3 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nCent3 Valid Positivo() Picture "@E 9"  ON CHANGE _lCent3 := .T. ;
		SIZE 15,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C021"		//MV_CENT4
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_CENT4" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0053) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero de casas decimais utilizados para impressao de valores na moeda 4 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nCent4 Valid Positivo() Picture "@E 9"  ON CHANGE _lCent4 := .T. ;
		SIZE 15,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1C022"		//MV_CENT5
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_CENT5" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0054) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero de casas decimais utilizados para impressao de valores na moeda 5 "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nCent5 Valid Positivo() Picture "@E 9"  ON CHANGE _lCent5 := .T. ;
		SIZE 15,5 FONT oFont OF _oPanel1 PIXEL

	case nPos == "1D"		//Backup
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0013) FONT oFont OF _oPanel1 PIXEL  //"B A C K U P"
		@ 035,020 Say OemToAnsi(STR0014)+OemtoAnsi(STR0015)+CHR(13)+CHR(13)+;
		OemToAnsi(STR0001) Size 180,350 	FONT oFont OF _oPanel1 PIXEL
		//"O KRMS possui o recurso de backup e restauracao. E uma rotina batch que foi baseada no programa PKZIP. "
		//"Ela efetua um backup em disquete ou em um diretorio especificado."
		//"Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "1D001"		//MV_ARQCOM
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_ARQCOM" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0016) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o comando para executar o backup "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cArqCom Picture "@!" ON CHANGE _lArqCom := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "1D002"		//MV_RESCOM
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_RESCOM" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0017) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o comando para executar a restauracao."
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cResCom Picture "@!" ON CHANGE _lResCom := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	case nPos == "1E"		//Troca/Devolucao
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemtoAnsi(STR0018) FONT oFont OF _oPanel1 PIXEL	 //"T R O C A / D E V O L U C A O"
		@ 035,020 Say OemToAnsi(STR0019)+CHR(13)+CHR(13)+OemToAnsi(STR0001) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"O KRMS permite a realizacao de trocas e devolucoes de mercadorias da propria loja ou de outras lojas da rede."
		//"Se necessario altere os parametros relacionados a este item."

	Case nPos == "1E001"		//MV_KDEVENV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_KDEVENV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0020) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se podera retornar o status do envelope que foi devolvido."
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKDevEnv ITEMS _aKDevEnv ON CHANGE _lKDevEnv := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1E002"		//MV_TESTROC
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_TESTROC" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0021) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o TES utilizado na troca."
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cTesTroc Picture "@!" F3 "SF4" Valid(Vazio() .Or. ExistCpo("SF4",_cTesTroc)) ;
				SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1E003"		//MV_LJDELTD
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_LJDELTD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0023) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se os itens que serao trocados deverao vir deletados."
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cLjDelTd ITEMS _aLjDelTd ON CHANGE _lLjDelTd := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1E004"		//MV_TROCAD
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_TROCAD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0024) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se o botao TROCAR deve ficar desabilitado."
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cTrocad ITEMS _aTrocad ON CHANGE _lTrocad := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1E005"		//MV_DEVNCC
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_DEVNCC" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0025)+CHR(13)+CHR(13)+OemToAnsi(STR0026)+CHR(13)+OemToAnsi(STR0027)+CHR(13)+;
		OemToAnsi(STR0028) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cDevNcc ITEMS _aDevNcc ON CHANGE _lDevNcc := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro o que sera feito com o credito que o cliente possuir na troca."
		//"1 - Gera credito ao cliente" ### "2 - Nao gera credito ao cliente" ### "3 - Solicita confirmacao para gerar credito ao cliente"

	Case nPos == "1E006"		//MV_LJNFTRO
		
		If cPaisLoc#"NIC"

			Oculta()		//U_Oculta tela
			@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
			@ 010,070 Say OemToAnsi(STR0002)+"MV_LJNFTRO" Size 80,8 FONT oFont OF _oPanel1 PIXEL
			@ 035,020 Say OemToAnsi(IIF(cPaisLoc=="SAL",STR0055,STR0022)) Size 180,350 FONT oFont OF _oPanel1 PIXEL
			//"Neste parametro informe a serie da nota fiscal de troca."
			@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
			@ 100-1,055 MSGet _cLjNfTro Picture "@!" F3 "01" Valid(Vazio() .Or. ExistCpo("SX5","01"+_cLjNfTro)) ;
					SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
        EndIf
        
		
	case nPos == "1F"		//Outros
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0029) FONT oFont OF _oPanel1 PIXEL  //"O U T R O S"
		@ 035,020 Say OemToAnsi(STR0030)+CHR(13)+CHR(13)+;
		OemToAnsi(STR0001) Size 180,350 	FONT oFont OF _oPanel1 PIXEL
		//"Neste item encontram-se outros parametros que nao foram classificados nos itens anteriores."
		//"Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "1F001"		//MV_KALTBAT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_KALTBAT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0031)+CHR(13)+CHR(13)+OemToAnsi(STR0032)+CHR(13)+OemToAnsi(STR0033)+CHR(13)+;
		OemToAnsi(STR0034) Size 180,350 	FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKAltBat ITEMS _aKAltBat ON CHANGE _lKAltBat := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se podera alterar o batimento " ### "N - nao solicita senha"
		//"S - solicita senha" ### "B - bloqueia alteracao e so permite o Administrador"
		
	Case nPos == "1F002"		//MV_TRANGIA
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0002)+"MV_TRANGIA" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0035) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a transportadora padrao para guia de remessa a terceiros. "
		@ 100,020 Say OemToAnsi(STR0003) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cTrangia Picture "@!" F3 "SA4" Valid(Vazio() .Or. ExistCpo("SA4",_cTrangia)) ;
			SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

EndCase

Return nil
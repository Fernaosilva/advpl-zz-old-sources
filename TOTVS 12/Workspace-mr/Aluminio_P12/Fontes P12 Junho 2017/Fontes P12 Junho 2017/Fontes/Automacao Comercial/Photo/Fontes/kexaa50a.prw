#Include "Protheus.ch"
#Include "KEXAA50A.CH"
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥ Funáao     ≥ KEXAA50A   ≥ Autor ≥ Ronaldo Ricardo		     ≥ Data ≥ 11/06/2003 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Descriáao  ≥ Monta os dados que serao exibidos ao lado da arvore de parametros.  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Sintaxe    ≥ KEXAA50A( )                                                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Parametros ≥ nPos       ≥ Posicao na arvore										 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso        ≥ KRMS                                                      			 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Observacao ≥ Nao tem                                                             ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function KEXAA50A( nPos )

Do Case
	
	Case nPos == "11"		//Captacao
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0001) FONT oFont OF _oPanel1 PIXEL	//"C A P T A C A O   D E   E N V E L O P E S"
		@ 035,020 Say OemToAnsi(STR0008+STR0009+STR0010)+CHR(13)+CHR(13)+OemToAnsi(STR0011) ;
		Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"A rotina de captacao de envelopes tem como funcao registrar a entrada do envelope na "
		//"loja. Atraves desta rotina tambem e possivel informar, caso exista, o sinal pago pelo cliente no "
		//"registro do envelope. " ### "Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "11001" 		//MV_IMFISC
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		If cPaisLoc == "BRA"
			@ 010,070 Say OemToAnsi(STR0012)+"MV_IMFISC" Size 80,8 FONT oFont OF _oPanel1 PIXEL	//"Parametro : MV_IMFISC"
			@ 035,020 Say OemToAnsi(STR0013)+CHR(13)+CHR(13)+OemToAnsi(STR0014)+CHR(13)+OemToAnsi(STR0015)+CHR(13)+;
			OemToAnsi(STR0016) Size 180,350 FONT oFont OF _oPanel1 PIXEL
			//"Parametro : MV_IMFISC" ### "Neste parametro informe qual sera o modo de recebimento do sinal."
			//"C - gera credito e nao imprime nada" ### "D - gera orcamento e rateia no item"
			//"E - gera orcamento e rateia no desconto" 
		Else
			@ 010,070 Say OemToAnsi(STR0012)+"MV_IMFISC" Size 80,8 FONT oFont OF _oPanel1 PIXEL
			@ 035,020 Say OemToAnsi(STR0013)+CHR(13)+CHR(13)+OemToAnsi(STR0017)+CHR(13)+OemToAnsi(STR0014)+CHR(13)+OemToAnsi(STR0015)+CHR(13)+;
			OemToAnsi(STR0016)+CHR(13)+OemToAnsi(STR0085) Size 180,350 FONT oFont OF _oPanel1 PIXEL		
			//"Parametro : MV_IMFISC" ### "Neste parametro informe qual sera o modo de recebimento do sinal."
			//"A - gera venda do sinal" ### "C - gera credito e nao imprime nada" ###"D - gera orcamento e rateia no item" 
			//"E - gera orcamento e rateia no desconto" ### "F - Gera orcamento e subtrai na venda"
		EndIf
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cImFisc ITEMS _aImFisc ON CHANGE _lImFisc := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11002"		//MV_OBRCAPT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_OBRCAPT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0019) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a captacao do envelope sera obrigatoria."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cObrCapt ITEMS _aObrCapt ON CHANGE _lObrCapt := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11003"		//MV_SINATES
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_SINATES" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0020) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o TES para a tributacao do sinal quando o mesmo for feito via orcamento."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cSinaTES Picture "@!" F3 "SF4" Valid(KDVerSinal(_cSinaTES) .And. KVldTESSai(_cSinaTES)) SIZE 30,5 ;
		FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11004"		//MV_SINAPRO
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_SINAPRO" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0021) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o produto do sinal quando o mesmo for feito por orcamento."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cSinaPro Picture "@!" F3 "SB1" Valid(Vazio() .Or. ExistCpo("SB1",_cSinaPro)) SIZE 070,5 ;
		FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11005"		//MV_PRARRE
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_PRARRE" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0022) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o produto do arredondamento do sinal quando o mesmo for feito por orcamento."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cPrArre Picture "@!" F3 "SB1" Valid(Vazio() .Or. ExistCpo("SB1",_cPrArre)) SIZE 070,5 ;
		FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11006"		//MV_OBRSINA
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_OBRSINA" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0023)+CHR(13)+CHR(13)+OemToAnsi(STR0024)+CHR(13)+OemToAnsi(STR0025)+CHR(13)+;
		OemToAnsi(STR0026) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cObrSina ITEMS _aObrSina ON CHANGE _lObrSina := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a captacao sem sinal sera bloqueada." ### "S - bloqueia captacao sem sinal"
		//"N - nao bloqueia captacao sem sinal" ### "P - solicita senha para captar sem sinal"
		
	Case nPos == "11007"		//MV_USRSINA
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_USRSINA" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0027) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe os usuarios que podem efetuar a liberacao da captacao sem sinal."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cUsrSina Picture "@!" ON CHANGE _lUsrSina := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11008"		//MV_SINAL
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_SINAL" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0028) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se o campo sinal podera ser utilizado na captacao dos envelopes."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cSinal ITEMS _aSinal ON CHANGE _lSinal := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11009"		//MV_MUDAF11
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_MUDAF11" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0029) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se o funcionamento do F11 com itens sera igual ao F11 sem itens."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cMudaF11 ITEMS _aMudaF11 ON CHANGE _lMudaF11 := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11010"		//MV_DATCAP
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_DATCAP" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0030) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se o sistema ira sugerir a data atual como data de captacao. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cDatCap ITEMS _aDatCap ON CHANGE _lDatCap := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "11011"		//MV_FATKITS
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_FATKITS" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0031) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se os itens do Kit serao explodidos ou nao."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cFatKits ITEMS _aFatKits ON CHANGE _lFatKits := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "11012"		//MV_KDUPENV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KDUPENV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0032) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera permitido utilizar numero de envelope repetido para clientes diferentes."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKDupEnv ITEMS _aKDupEnv ON CHANGE _lKDupEnv := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "11013"		//MV_KUSADV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KUSADV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0080)+OemToAnsi(STR0081) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera utilizado o ultimo digito do envelope " ### "como sendo o digito verificador."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKUsaDv ITEMS _aKUsaDv ON CHANGE _lKUsaDv := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "11014"		//MV_KENVGER
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KENVGER" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0082) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera verificado no sistema que o envelope que esta sendo incluido foi gerado."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKEnvGer ITEMS _aKEnvGer ON CHANGE _lKEnvGer := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "11015"		//MV_KOBSENV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KOBSENV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0088) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera utilizado observacao para o servico."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKObsEnv ITEMS _aKObsEnv ON CHANGE _lKObsEnv := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	case nPos == "12"		//Precificacao
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0002) FONT oFont OF _oPanel1 PIXEL	 //"P R E C I F I C A C A O   D E   E N V E L O P E S"	
		@ 035,020 Say OemToAnsi(STR0033+STR0034+STR0035+STR0036)+CHR(13)+CHR(13)+OemToAnsi(STR0011) Size 180,350 ;
		FONT oFont OF _oPanel1 PIXEL
		//"A rotina de Precificacao de Envelopes tem como objetivo confirmar o servico "
		//"captado, ou seja, apos efetuado o servico de revelacao, e necessario informar ao "
		//"sistema o numero de fotos que realmente foram reveladas.Alem disso, pode-se fazer o registro do envelope "
		//"atraves desta rotina, ou seja, fazer a captacao e a precificacao simultaneamente. "
		//"Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "12001"		//MV_ENTRVIA
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_ENTRVIA" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0038) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a digitacao do cliente sera permitida na precificacao."
		@ 80,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 80-1,055 MSCOMBOBOX _cEntrVia ITEMS _aEntrVia ON CHANGE _lEntrVia := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
		//Observacao da precificacao para o parametro MV_ENTRVIA
		//"OBS: Verifique o parametro MV_KDUPENV (Captacao: Envelopes Duplicados). Se a captacao nao for obrigatoria (parametro MV_OBRCAPT = NAO) e o parametro MV_KDUPENV = SIM,"
		//" informe SIM para o parametro MV_ENTRVIA (que permite identificar o cliente); do contrario, somente o cliente padrao (999999) estara habilitado na precificacao."
		@ 120,020 Say OemToAnsi(STR0093) Size 180,350 FONT oFont of _oPanel1 PIXEL
		
	Case nPos == "12002"		//MV_KMINIAF
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KMINIAF" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0039)+CHR(13)+CHR(13)+OemToAnsi(STR0040)+CHR(13)+OemToAnsi(STR0041)+CHR(13)+;
		OemtoAnsi(STR0042) Size 180,350 	FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKMiniAF ITEMS _aKMiniAF ON CHANGE _lKMiniAF := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera possivel a reabertura ou um novo fechamento do Minilab."
		//"S - permite reabertura e novo fechamento" ### "N - nao permite reabertura e novo fechamento"
		//"P - Solicita senha para reabertura e novo fechamento"
		
	Case nPos == "12003"		//MV_KUSAROL
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KUSAROL" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0043) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera usado o controle de rolos no KRMS. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKUsaRol ITEMS _aKUsaRol ON CHANGE _lKUsaRol :=.T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "12004"		//MV_KOBROLO
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KOBROLO" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0044) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera obrigatorio informar o numero do rolo de papel."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKObRolo ITEMS _aKObRolo ON CHANGE _lKObRolo := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "12005"		//MV_MOVAUT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_MOVAUT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0045) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero do documento que sera gravado na movimentacao dos insumos. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMovAut Picture "@!" ON CHANGE _lMovAut := .T. SIZE 070,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "12006"		//MV_FILPA1
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_FILPA1" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0046) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira filtrar os envelopes apresentados (trazer somente captados e precificados) no browse da precificacao."
		@ 100,020 Say OemToAnsi(STR0018) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cFilPA1 ITEMS _aFilPA1 ON CHANGE _lFilPA1 := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "12007"		//MV_AUTENTI
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_AUTENTI" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0047)+CHR(13)+CHR(13)+OemToAnsi(STR0048)+CHR(13)+OemToAnsi(STR0049)+CHR(13)+;
		OemToAnsi(STR0050)+CHR(13)+OemToAnsi(STR0051) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cAutenti ITEMS _aAutenti ON CHANGE _lAutenti := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe como sera a autenticacao na precificacao."
		//"N - nao autentica" ### "A - somente autentica" ### "C - emite cupom e autentica" ### "E - imprime etiqueta"
		
	Case nPos == "12008"		//MV_ETIQPAD
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_ETIQPAD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0052) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a etiqueta que sera usada na autenticacao."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cEtiqPad Picture "@!" ON CHANGE _lEtiqPad := .T. SIZE 070,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "12009"		//MV_ETIPORT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_ETIPORT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0053) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a porta de impressao da etiqueta da autenticacao. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cEtiPort Picture "@!" ON CHANGE _lEtiPort := .T. SIZE 070,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "12010"		//MV_KAVCUP
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KAVCUP" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0083)+OemToAnsi(STR0084) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero de linhas que serao acrescidas na "
		//"impressao do cupom da autenticacao para separacao entre os cupons"		
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nKAvCup Valid Positivo() Picture "@E 999"  ON CHANGE _lKAvCup := .T. ;
		SIZE 40,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "12011"		//MV_AUTUNIC
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_AUTUNIC" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0086+STR0087) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a autenticacao sera efetuada uma unica vez, sem exibir"
		//"tela para confirmacao."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cAutUnic ITEMS _aAutUnic ON CHANGE _lAutUnic := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "12012" 		//MV_KIMPAUT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KIMPAUT" Size 80,8 FONT oFont OF _oPanel1 PIXEL	//"Parametro : MV_KIMPAUT"
		@ 035,020 Say OemToAnsi(STR0089)+CHR(13)+CHR(13)+OemToAnsi(STR0091)+CHR(13)+OemToAnsi(STR0090)+CHR(13)+;
		OemToAnsi(STR0092) Size 180,350 FONT oFont OF _oPanel1 PIXEL
			//"Neste parametro informe qual sera o modo de impress„o da autenticaÁ„o:"
			//"N - N„o imprime a hora na autenticaÁ„o"
			//"H - Imprime a hora na autenticaÁ„o e os dados ser„o impressos em uma ˙nica linha" 
			//"L - Imprime a hora na autenticaÁ„o e os dados ser„o impressos em duas linhas"
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cImpAut ITEMS _aImpAut ON CHANGE _lImpAut := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	case nPos == "13"		//Comissoes
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0003) FONT oFont OF _oPanel1 PIXEL	 //"C O M I S S O E S"			
		@ 035,020 Say OemToAnsi(STR0054)+CHR(13)+CHR(13)+OemToAnsi(STR0011) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"O KRMS possui o conceito de comissao de vendas. O conceito e atraves de porcentagens."		
		//"Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "13001"		//MV_COMISC
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_COMISC" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0055) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera calculada a comissao para o captador. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cComisC ITEMS _aComisC ON CHANGE _lComisC := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "13002"		//MV_COMISK
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_COMISK" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0056)+CHR(13)+CHR(13)+OemToAnsi(STR0057)+CHR(13)+OemToAnsi(STR0058)+CHR(13)+;
		OemToAnsi(STR0059) Size 180,350 	FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cComisK ITEMS _aComisK ON CHANGE _lComisK := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o tipo de calculo da comissao. " ### "P - percentual de comissao no produto"
		//"V - percentual de comissao no vendedor" ### "A - Percentual de comissao no produto e vendedor"
		
	Case nPos == "13003"		//MV_COMIKOD
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_COMIKOD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0060) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se o calculo da comissao sera no feito no momento da venda."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cComiKod ITEMS _aComiKod ON CHANGE _lComiKod := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	case nPos == "14"		//Impostos
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0004) FONT oFont OF _oPanel1 PIXEL				
		@ 035,020 Say OemToAnsi(STR0061)+CHR(13)+CHR(13)+OemToAnsi(STR0011) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"O KRMS possui total controle dos impostos das mercadorias e servicos."
		//"Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "14001"		//MV_ESTADO
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_ESTADO" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0062) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o seu Estado. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cEstado Picture "@!" F3 "12" Valid(NaoVazio() .And.  ExistCpo("SX5","12"+_cEstado)) ;
		SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "14002"		//MV_ICMPAD
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_ICMPAD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0063) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a aliquota de ICMS do seu Estado. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nICMPad Valid(NaoVazio() .And. Positivo()) Picture "@E 99.99"  ON CHANGE _lICMPad := .T. ;
		SIZE 40,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "14003"		//MV_ALIQISS
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_ALIQISS" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0064) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a aliquota de ISS da sua Cidade. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nAliqISS Valid(NaoVazio() .And. Positivo()) Picture "@E 99.99"  ON CHANGE _lAliqISS := .T. ;
		SIZE 40,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "14004"		//MV_TESSAI
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_TESSAI" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToANsi(STR0065) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o TES padrao de saida. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cTESSai Picture "@!" F3 "SF4" Valid(NaoVazio() .And. ExistCpo("SF4",_cTESSai) .And. KVldTESSai(_cTESSai)) ;
		SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	case nPos == "15"		//Faturamento em batch
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0005) FONT oFont OF _oPanel1 PIXEL	 //"F A T U R A M E N T O   E M   B A T C H"					
		@ 035,020 Say OemToAnsi(STR0066+STR0067+STR0068)+CHR(13)+CHR(13)+OemToAnsi(STR0011) Size 180,350 ;
		FONT oFont OF _oPanel1 PIXEL
		//"Esta rotina tem a finalidade de facilitar o faturamento de clientes cuja quantidade de "
		//"envelopes e muito grande, o que torna repetitivo e com margem a erros se forem lancados na venda rapida "
		//"ou na venda balcao." ### "Se necessario altere os parametros relacionados a este item."		
		
	Case nPos == "15001"		//MV_INTLJFT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_INTLJFT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0069) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira utilizar a opcao de faturamento em batch. "
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cIntLjFt ITEMS _aIntLjFt ON CHANGE _lIntLjFt := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "15002"		//MV_ROMANUM
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_ROMANUM" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0070) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe numero do romaneio."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cRomaNum Picture "@!" ON CHANGE _lRomaNum := .T. SIZE 50,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "15003"		//MV_ROMAMSG
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_ROMAMSG" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0071) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a mensagem com o numero do romaneio sera apresentada no momento do faturamento. "
		@ 100,020 Say OemToAnsi(STR0018) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cRomaMsg ITEMS _aRomaMsg ON CHANGE _lRomaMsg := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	case nPos == "16"		//Promocao
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0006) FONT oFont OF _oPanel1 PIXEL	 //"P R O M O C A O"					
		@ 035,020 Say OemToAnsi(STR0072)+CHR(13)+CHR(13)+OemToAnsi(STR0011) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"No KRMS e possivel criar promocoes para os produtos e servicos, estabelecendo regras para aplicacao destas promocoes."
		//"Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "16001"		//MV_PROMTOD
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_PROMTOD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemtoAnsi(STR0073+STR0074) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a tela de escolha da promocao sera apresentada mesmo " 
		//"quando houver apenas uma promocao para o item. " 
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cPromTod ITEMS _aPromTod ON CHANGE _lPromTod := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "16002"		//MV_PROMFAT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_PROMFAT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0075) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a promocao sera aplicada na precificacao."
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cPromFat ITEMS _aPromFat ON CHANGE _lPromFat := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "16003"		//MV_PROMIMP
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_PROMIMP" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0076)+CHR(13)+CHR(13)+OemToAnsi(STR0077)+CHR(13)+OemToAnsi(STR0078) Size 180,350 ;
		FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cPromImp ITEMS _aPromImp ON CHANGE _lPromImp := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a promocao para envelopes importados nao sera aplicada. "
		//"S - impede a aplicacao da promocao" ### "N - a promocao sera aplica "
		
	Case nPos == "16004"		//MV_KTRUNCA
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0012)+"MV_KTRUNCA" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0079) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se o calculo da promocao sera truncado a partir da 3a. casa decimal. "
		@ 100,020 Say OemToAnsi(STR0018) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKTrunca ITEMS _aKTrunca ON CHANGE _lKTrunca := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
Endcase

Return


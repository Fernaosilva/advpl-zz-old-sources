#Include "Protheus.ch"
#Include "KEXAA50B.CH"
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥ Funáao     ≥ KEXAA50B   ≥ Autor ≥ Ronaldo Ricardo				  ≥ Data ≥ 11/06/2003 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Descriáao  ≥ Monta os dados que serao exibidos ao lado da arvore de parametros.  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Sintaxe    ≥ KEXAA50B( )                                                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Parametros ≥ nPos       ≥ Posicao na arvore													 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso        ≥ KRMS                                                        			 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Observacao ≥ Nao tem                                                             ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function KEXAA50B( nPos )

Do Case

	case nPos == "17"		//Vendas
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0056) FONT oFont OF _oPanel1 PIXEL	 //"V E N D A S"					
		@ 035,020 Say OemToAnsi(STR0002)+CHR(13)+CHR(13)+OemToAnsi(STR0001) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"No KRMS existem basicamente dois modelos de vendas : Venda Rapida e Venda Balcao."
		//"Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "17001"		//MV_IMPNFVD
		Oculta()		//U_Oculta tela N - nao imprim, C - imprime cupom, F - imprime NF
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_IMPNFVD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0003)+CHR(13)+CHR(13)+OemToAnsi(STR0004)+CHR(13)+OemToAnsi(STR0005)+CHR(13)+;
		OemToAnsi(IIF(cPaisLoc=="SAL",STR0091,STR0006))  Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cImpNFVd ITEMS _aImpNFVd ON CHANGE _lImpNFVd := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o que sera impresso ao final da venda sem cupom fiscal. "
		//"N - nao imprime nada" ### "C - imprime cupom nao fiscal" ### "F - imprime NF"
		
	Case nPos == "17002"		//MV_FISNOTA
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_FISNOTA" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(IIF(cPaisLoc=="SAL",STR0092,STR0007)) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se utiliza a pergunta Imprime cupom fiscal ou Nota Fiscal ao final da venda. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cFisNota ITEMS _aFisNota ON CHANGE _lFisNota := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "17003"		//MV_KMSGNF
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMSGNF" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(IIF(cPaisLoc=="SAL",STR0093,STR0008)) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira mostrar a tela de confirmacao da impressao da NF. "
		@ 100,020 Say OemToAnsi(STR0024)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKMsgNF ITEMS _aKMsgNF ON CHANGE _lKMsgNF := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "17004"		//MV_KMOSMOD
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMOSMOD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(IIF(cPaisLoc=="SAL",STR0094,STR0009)) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira mostrar a tela de escolha do modelo de NF ao final da venda. "
		@ 100,020 Say OemToAnsi(STR0024)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKMosMod ITEMS _aKMosMod ON CHANGE _lKMosMod := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "17005"		//MV_ENVCLIE
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_ENVCLIE" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0010+STR0011) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se serao visualizados na venda todos os envelopes ou somente os envelopes "
		//"do cliente selecionado. "
		@ 100,020 Say OemToAnsi(STR0024)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cEnvClie ITEMS _aEnvClie ON CHANGE _lEnvClie := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "17006"		//MV_CONFCLI
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_CONFCLI" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0012) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira utilizar a configuracao (condicao de pagto, desconto) do cliente no momento da venda. "
		@ 100,020 Say OemToAnsi(STR0024)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cConfCli ITEMS _aConfCli ON CHANGE _lConfCli := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "17007"		//MV_KODADES
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KODADES" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0013)+CHR(13)+OemToAnsi(STR0014) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira utilizar as novas regras de desconto. "
		//"Consulte no manual maiores detalhes sobre estas novas regras. "
		@ 100,020 Say OemToAnsi(STR0024)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKodaDes ITEMS _aKodaDes ON CHANGE _lKodaDes := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "17008"		//MV_SEQATE
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_SEQATE" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0015) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ao finalizar a venda balcao devera retornar para a tela de atendimento. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cSeqAte ITEMS _aSeqAte ON CHANGE _lSeqAte := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "17009"		//MV_USAFOTO
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_USAFOTO" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0016) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se sera exibida a foto do produto no momento da venda. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cUsaFoto ITEMS _aUsaFoto ON CHANGE _lUsaFoto := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "17010"		//MV_KCLICUP
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KCLICUP" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0017)+OemtoAnsi(STR0018)+CHR(13)+CHR(13)+OemtoAnsi(STR0080)+CHR(13)+;
		 OemToAnsi(IIF(cPaisLoc=="SAL",STR0088,STR0081))+CHR(13)+OemtoAnsi(STR0082) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira solicitar o nome e CGC/CPF do cliente na emissao de cupom "
		//"fiscal na Venda Balcao"
		//"T - Abre a tela para todos os clientes" ### "P - Abre somente para o cliente padrao"
		//"N - Nao abre a tela"
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKCliCup ITEMS _aKCliCup ON CHANGE _lKCliCup := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "17011"		//MV_KZERAIT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KZERAIT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0019) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se os itens da venda balcao serao apagados quando for alterado o codigo do cliente."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKZeraIt ITEMS _aKZeraIt ON CHANGE _lKZeraIt := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL		

	Case nPos == "17012"		//MV_KVENENV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KVENENV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0057)+OemToAnsi(STR0058)+CHR(13)+;
		OemToAnsi(STR0059) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKVenEnv ITEMS _aKVenEnv ON CHANGE _lKVenEnv := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe se deseja vender no cupom fiscal apenas o numero " ### "do envelope e o valor liquido do mesmo. "
		//"Somente disponivel na Venda Balcao."

	Case nPos == "17013"		//MV_KDESENV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KDESENV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0060)+OemToAnsi(STR0061)+CHR(13)+;
		OemToAnsi(STR0059) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKDesEnv Picture "@!" ON CHANGE _lKDesEnv := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a descricao no cupom fiscal que representara o Envelope "
		//"quando MV_KVENENV for Verdadeiro. " ### "Somente disponivel na Venda Balcao."
		
	Case nPos == "17014"		//MV_KTESENV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KTESENV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0062)+OemToAnsi(STR0061)+CHR(13)+;
		OemToAnsi(STR0059) Size 180,350 FONT oFont OF _oPanel1 PIXEL	
		@ 100,020 Say OemToAnsi(STR0024)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKTESEnv Picture "@!" F3 "SF4" Valid(Vazio() .Or. ExistCpo("SF4",_cKTESEnv)) SIZE 30,5 ;
		FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe TES de saida no cupom fiscal para o produto Envelope "
		//"quando MV_KVENENV for Verdadeiro. " ### "Somente disponivel na Venda Balcao."		
		
	Case nPos == "17015"		//MV_KCODENV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KCODENV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0063)+OemToAnsi(STR0061)+CHR(13)+;
		OemToAnsi(STR0059) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKCodEnv Picture "@!" F3 "SB1" Valid(Vazio() .Or. ExistCpo("SB1",_cKCodEnv)) SIZE 070,5 ;
		FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o codigo do produto no cupom fiscal que representara o Envelope "
		//"quando MV_KVENENV for Verdadeiro. " ### "Somente disponivel na Venda Balcao."

	Case nPos == "17016"		//MV_NTCOMP
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_NTCOMP" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(IIF(cPaisLoc=="SAL",STR0095,STR0064)) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cNtComp ITEMS _aNtComp ON CHANGE _lNtComp := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe se devera comprimir a impressao da Nota Fiscal do KRMS"

	Case nPos == "17017"		//MV_KCPRNFI
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KCPRNFI" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0083+STR0084) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKCprNfi ITEMS _aKCprNfi ON CHANGE _lKCprNfi := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe se devera imprimir o comprovante para assinatura do titulo de conta"
		//"corrente na impressora fiscal da Venda Balcao."

	Case nPos == "17018"		//MV_ESTNEG
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_ESTNEG" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0086) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cEstNeg ITEMS _aEstNeg ON CHANGE _lEstNeg := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe se ser· permitido estoque negativo nas movimentaÁıes."
		
	Case nPos == "17019"		//MV_NUMITEN
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_NUMITEN" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0089) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		// "Neste parametro informe a quantidade m·xima de itens que ser· considerado na nota fiscal"
		@ 100,020 Say OemToAnsi(STR0018)  Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nNumIten Valid Positivo() Picture "@E 999"  ON CHANGE _lNumIten := .T. ;
		SIZE 40,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "17020"		//MV_KBLOQV 
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KBLOQV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0090) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		// "Neste parametro informe se a venda dever· ser bloqueada caso a quantidade de itens for superior a determinada pelo par‚metro MV_NUMITEN, ou ainda, se o valor total da nota for negativo ou igual a zero"
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKBloqV  ITEMS _aKBloqV  ON CHANGE _lKBloqV := .T. SIZE 40,5 FONT oFont OF _oPanel1 PIXEL
		
	case nPos == "18"		//Microterminal
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0020) FONT oFont OF _oPanel1 PIXEL  //"M I C R O T E R M I N A L"
		@ 035,020 Say OemtoAnsi(STR0021+STR0022)+CHR(13)+CHR(13)+OemtoAnsi(STR0001) Size 180,350 ;
		FONT oFont OF _oPanel1 PIXEL
		//"No KRMS e possivel utilizar Microterminais para algumas operacoes, tais como: geracao de "
		//"orcamentos, captacao de envelopes, precificacao de envelopes e consulta de precos."
		//"Se necessario altere os parametros relacionados a este item."
				
	Case nPos == "18001"		//MV_MICTAUT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTAUT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0025) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe os microterminais que efetuarao a autenticao nos envelopes. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMictAut Picture "@!" ON CHANGE _lMictAut := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "18002"		//MV_MICTINI
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTINI" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0026) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o comando inicial para ativar a autenticacao, se a sua impressora necessitar."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMictIni Picture "@!" ON CHANGE _lMictIni := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "18003"		//MV_MICTFIM
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTFIM" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0027) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o comando final para desativar a autenticacao, se a sua impressora necessitar. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMictFim Picture "@!" ON CHANGE _lMictFim := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "18004"		//MV_MICTSIN
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTSIN" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0028) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira utilizar sinal no microterminal "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cMictSin ITEMS _aMictSin ON CHANGE _lMictSin := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "18005"		//MC_MICTQTD
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTQTD" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0029) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se deseja informar primeiramente a quantidade e a seguir o codigo do produto no orcamento. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cMictQtd ITEMS _aMictQtd ON CHANGE _lMictQtd := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "18006"		//MV_MICTPIM
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTPIM" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0030+STR0031) Size 180,350 	FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a porta de impressao da autenticao e do cupom de "
		//"controle no microterminal (PARALELA ou SERIAL)."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cMictPim ITEMS _aMictPim ON CHANGE _lMictPim := .T. SIZE 070,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "18007"		//MV_MICTORP
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTORP" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0065) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira solicitar confirmacao para gravacao do orcamento no Microterminal."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cMictOrp ITEMS _aMictOrp ON CHANGE _lMictOrp := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL		

	Case nPos == "18008"		//MV_MICTORC
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTORC" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0066+STR0067) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o nome do programa para impressao do cupom de controle "
		//"no Microterminal (padrao : ORCAMMT1)."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMictOrc Picture "@!" ON CHANGE _lMictOrc := .T. SIZE 70,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "18009"		//MV_MICTORL
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTORL" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0068) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se ira solicitar confirmacao para impressao do cupom de controle."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cMictOrl ITEMS _aMictOrl ON CHANGE _lMictOrl := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL		

	Case nPos == "18010"		//MV_MICTORQ
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTORQ" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0069) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste informe a quantidade de colunas da impressora do cupom de controle."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nMictOrq Valid(Positivo()) Picture "@E 999"  ON CHANGE _lMictOrq := .T. SIZE 68,5 FONT oFont OF _oPanel1 PIXEL		

	Case nPos == "18011"		//MV_MICTPTO
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MICTPTO" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0079) Size 180,350 FONT oFont OF _oPanel1 PIXEL	
		//"Neste parametro informe se ser„o exibidos os pontos nos campos de entrada de dados no Microterminal."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cMictPto ITEMS _aMictPto ON CHANGE _lMictPto := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		
	case nPos == "19"		//Fidelidade
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0032) FONT oFont OF _oPanel1 PIXEL  //"F I D E L I D A D E"
		@ 035,020 Say OemToAnsi(STR0033)+CHR(13)+CHR(13)+OemToAnsi(STR0001) Size 180,350 ;
		FONT oFont OF _oPanel1 PIXEL
		//"No KRMS e possivel oferecer descontos e brindes aos clientes atraves do controle de Fidelidade."		
		//"Se necessario altere os parametros relacionados a este item."
		
	Case nPos == "19001"		//MV_TIPOFID
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_TIPOFID" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0034)+CHR(13)+CHR(13)+OemToAnsi(STR0035)+CHR(13)+OemToAnsi(STR0036) Size 180,350 ;
		FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cTipoFid ITEMS _aTipoFid ON CHANGE _lTipoFid := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe como sera aplicada a fidelidade " ### "I - por item" ### "T - por total da venda"
		
	Case nPos == "19002"		//MV_FIDLJMT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_FIDLJMT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0037)+CHR(13)+CHR(13)+OemToAnsi(STR0038)+CHR(13)+OemToAnsi(STR0039) Size 180,350 ;
		FONT oFont OF _oPanel1 PIXEL
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cFidLjMt ITEMS _aFidLjMt ON CHANGE _lFidLjMt := .T.SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se a premiacao da fidelidade sera gerenciada pela Loja ou pela Matriz "
		//"L - pela Loja" ### "M - pela Matriz"
		
	Case nPos == "19003"		//MV_DIASFID
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_DIASFID" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0040+STR0041) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero de dias a ser acrescido da data de venda para calcular o "
		//"vencimento dos pontos da fidelidade  "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nDiasFid Valid(Positivo()) Picture "@E 999"  ON CHANGE _lDiasFid := .T. SIZE 68,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "19004"		//MV_KODAMTZ
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KODAMTZ" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemtoAnsi(STR0042+STR0043) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe qual e a loja matriz. Se nao possuir a configuracao loja+matriz, "
		//"informe a filial em uso "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKodaMtz Picture "XX" ON CHANGE _lKodaMtz := .T. SIZE 30,5 FONT oFont OF _oPanel1 PIXEL
				
	case nPos == "1B"		//E-mail
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 020,020 Say OemToAnsi(STR0048) FONT oFont OF _oPanel1 PIXEL	 //"E - M A I L"
		@ 035,020 Say OemToAnsi(STR0049)+CHR(13)+CHR(13)+;
		OemToAnsi(STR0001) Size 180,350 	FONT oFont OF _oPanel1 PIXEL
		//"O KRMS trabalha com o conceito de envio e recebimento de e-mail."
		//"Se necessario altere os parametros relacionados a este item."		
		
	Case nPos == "1B001"		//MV_SERVER
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_SERVER" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0050) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o seu servidor smtp de e-mail "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cServer ON CHANGE _lServer := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "1B002"		//MV_MAILORI
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MAILORI" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0051) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o e-mail de origem "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMailOri ON CHANGE _lMailOri := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "1B003"		//MV_MAILDES
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_MAILDES" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0052) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o e-mail de destino "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cMailDes ON CHANGE _lMailDes := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B004"		//MV_RELSERV
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_RELSERV" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0053) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o nome do servidor de e-mail utlizado no envio de relatorios. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cRelServ ON CHANGE _lRelServ := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B005"		//MV_RELACNT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_RELACNT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0054) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a conta para conex„o no envio de e-mail dos relatorios e arquivos. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cRelAcnt ON CHANGE _lRelAcnt := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B006"		//MV_RELPSW
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_RELPSW" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0055) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a senha da conta de para envio dos relatorios."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cRelPsw ON CHANGE _lRelPsw := .T. PASSWORD SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B007"		//MV_KMPOP3
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMPOP3" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0073) Size 180,350 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe o seu servidor pop3 de e-mail"
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKmPop3 ON CHANGE _lKmPop3 := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B008"		//MV_KMACNT
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMACNT" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0074) Size 180,350 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe a conta de e-mail para acesso ao servidor pop3"
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKmAcnt ON CHANGE _lKmAcnt := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B009"		//MV_KMPSW
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMPSW" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0075) Size 180,350 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe a senha para acesso ao servidor pop3"
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKmPsw ON CHANGE _lKmPsw := .T. PASSWORD SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B010"		//MV_KMSLVA
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMSLVA" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0076) Size 180,350 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe o diretorio onde serao salvos os e-mail's."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKmSlva Picture "@!" ON CHANGE _lKmSlva := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B011"		//MV_KMCC
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMCC" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0077) Size 180,350 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe os e-mail's que receberao uma copia da mensagem."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKmCc ON CHANGE _lKmCc := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B012"		//MV_KMBCC
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMBCC" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0078) Size 180,350 FONT oFont OF _oPanel1 PIXEL		
		//"Neste parametro informe os e-mail's que receberao uma copia oculta da mensagem."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cKmBcc ON CHANGE _lKmBcc := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B013"		//MV_KMTDIAL
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMTDIAL" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0085) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe o numero de tentativas para discagem na conexao dial-up."
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _nKMtDial Valid(Positivo()) Picture "@E 99"  ON CHANGE _lKMtDial := .T. ;
		SIZE 40,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B014"		//MV_KMWORKF
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_KMWORKF" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0087) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe se os arquivos anexados nos emails, quando maiores que 1 MB, ser„o baixados atravÈs das rotinas do WorkFlow"
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cKMWorkF ITEMS _aKmWorkF ON CHANGE _lKMWorkF := .T. SIZE 40,5 FONT oFont OF _oPanel1 PIXEL
		
	Case nPos == "1B015"		//MV_RELAUTH
		Oculta()		//U_Oculta tela
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_RELAUTH" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0096) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste par‚metro informe se o servidor de emails necessita de autenticaÁ„o"
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSCOMBOBOX _cRelAuth ITEMS _aRelAuth ON CHANGE _lRelAuth := .T. SIZE 40,5 FONT oFont OF _oPanel1 PIXEL

	Case nPos == "1B016"		//MV_RELFROM
		Oculta()		//U_Oculta tela                                               
		@ 007,136 MSPANEL _oPanel1 Size 210,172 OF oDlgMain
		@ 010,070 Say OemToAnsi(STR0023)+"MV_RELFROM" Size 80,8 FONT oFont OF _oPanel1 PIXEL
		@ 035,020 Say OemToAnsi(STR0097) Size 180,350 FONT oFont OF _oPanel1 PIXEL
		//"Neste parametro informe a conta para conex„o no envio de e-mail dos relatorios e arquivos. "
		@ 100,020 Say OemToAnsi(STR0024) Size 30,8 FONT oFont OF _oPanel1 PIXEL
		@ 100-1,055 MSGet _cRelFrom ON CHANGE _lRelFrom := .T. SIZE 150,5 FONT oFont OF _oPanel1 PIXEL

Endcase

Return
#include "apwizard.ch"
#include "fivewin.ch"
#include "KEXAA10.CH"
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KEXAA10  ³ Autor ³Ronaldo Ricardo        ³ Data ³ 28/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de instalacao do KRMS com os parametros iniciais.³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXAA10()                               					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 														      ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ºAlteracao ³ Priscila Prado - 03/01/05                                  º±±
±±º          ³ Inclusao da opcao de recebimento de sinal para NCC         º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXAA10()
Local lRet:=.F.
Local _oRadio1, _oRadio2, _oRadio3, _oRadio4, _oRadio5, _oRadio6, _oRadio7, _oRadio8
Local _oEstado, _oICM, _oISS, _oTesSin,_oTesSai, _oProSin
Local _cComisK := GetMV("MV_COMISK")
Local _nFormas := IIF(cPaisLoc=="BRA",3,5)  //Iif(cPaisLoc=="NIC",5,4)) 
Local _lAllAcesso := .F.
Local _oAllAcesso
Local _cSenha := Space(6)
Local nLinSinal := IIF(cPaisLoc=="BRA",60,75)
Local _lAbanSen := .F.

Private oWizard
Private _cEstado 	:= IIF(Empty(GetMv("MV_ESTADO")),Space(2),Upper(GetMv("MV_ESTADO")))
Private _nICM    	:= 0
Private _nISS    	:= 0
Private _nComikod	:= IIF(GetMV("MV_COMIKOD"),1,2)
Private _nComisC 	:= IIF(GetMV("MV_COMISC"),1,2)
Private _nComisK 	:= IIF(_cComisK=="P",1,IIF(_cComisK=="V",2,3))
Private _nImFisc 	:= VImFisc()
Private _nImpNFVD	:= IIF(Upper(GetMV("MV_IMPNFVD"))=="F",1,2)
Private _cSinaTES	:= GetMV("MV_SINATES") + Space(3-Len(GetMV("MV_SINATES")))
Private _cTESSai	:= _cTESSaiAnt := GetMV("MV_TESSAI") + Space(3-Len(GetMV("MV_TESSAI")))
Private _cSinaPro	:= GetMV("MV_SINAPRO") + Space(15-Len(GetMV("MV_SINATES")))
Private _oCheck1, _oCheck2, _oCheck3, _oCheck4, _oCheck5
Private _lCheck1  := .F., _lCheck2  := .F., _lCheck3  := .F., _lCheck4  := .F. 
Private _lCheck5  := .F.
Private _nNFCup   := IIF(GetMV("MV_FISNOTA"),1,2)
Private _nObrCapt := IIF(GetMV("MV_OBRCAPT"),1,2)
Private _nFiscal  := 2
Private _oSay1, _oSay2, _oSay3, _oSay4, _oSay5, _oSay6, _oSay7, _oSay8, _oSay9, _oSay10

Private _nKDupEnv := IIF(GetMv("MV_KDUPENV"),1,2)

_nICM := IIF(Empty(GetMV("MV_ICMPAD")),0,GetMV("MV_ICMPAD"))
_nISS := IIF(Empty(GetMV("MV_ALIQISS")),0,GetMV("MV_ALIQISS"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e o Administrador que esta acessando a rotina  		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If Len(cMestra) == 0
//  	cMestra := aConfig()[1]
//EndIf

//If Alltrim(cSenha) # Alltrim(cMestra)
If PswAdmin(,,__cUserId) != 0  //Se for o Administrador permite alterar os orcamentos
	MsgInfo(OemToAnsi(STR0001),OemToAnsi(STR0000))
	//"Somente o Administrador pode utilizar o assistente de instalacao!" ### "Atencao!"
	_lAbanSen := ljGetsenha("",@_cSenha)  // Tela de digitacao da senha
	//	If (Alltrim(_cSenha) # Alltrim(cMestra)) .OR. !_lAbanSen
	If PswAdmin("Administrador",_cSenha) != 0 .OR. !_lAbanSen
		If _lAbanSen
			MsgInfo(OemToAnsi(STR0099),OemToAnsi(STR0000))	//"Senha do Administrador invalida!" ### "Atencao!"
		Endif
		Return
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Painel 1 - Tela inicial do Wizard                                 					         ³
//³                                                                   					         ³
//³ STR0002 - Assistente de instalacao													         ³
//³ STR0003 - Configuracao inicial do KRMS                 						        		 ³
//³ STR0004 - Este assistente ira ajuda-lo a configurar o KRMS para inicio das operacoes basicas ³
//³           da loja.																			 ³
//³ STR0005 - Clique em avancar e inicie a configuracao.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE 	WIZARD oWizard;
		TITLE OemToAnsi(STR0002); 
		HEADER OemToAnsi(STR0003); 
		MESSAGE " " ;
		TEXT OemToAnsi(STR0004)+CHR(13)+CHR(13)+OemToAnsi(STR0005) ;
		PANEL NEXT {|| .T.} FINISH {|| .T.}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 2 - Selecao do Estado e da aliquota de ICMS ou TES de saida quando o pais for ³
	//³            diferente de Brasil.                                 					 ³
	//³ STR0006 - Selecao do Estado e ICMS													 ³
	//³ STR0007 - Informe o Estado onde sua Empresa se encontra e a aliquota padrao de ICMS. ³
	//³ STR0100 - Selecao do TES de Saida 													 ³
	//³ STR0104 - Informe o TES de saida.													 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard; 
			HEADER OemToAnsi(Iif(cPaisLoc<>"BRA",STR0100,STR0006)); 			
			MESSAGE OemToAnsi(Iif(cPaisLoc<>"BRA",STR0103,STR0007));				
			PANEL BACK {|| .T.} ;
			NEXT {|| ( A10Val(Iif(cPaisLoc<>"BRA","6","1")) .And. Iif(cPaisLoc<>"BRA",.t.,A10Val("2"))  ),( oWizard:nPanel:=Iif(cPaisLoc<>"BRA",3,2),.T.) };	 
			FINISH {|| A10Sai(lRet)}; 
			EXEC {|| .T.}
	
	@ 010,050 TO 125,235 OF oWizard:oMPanel[2] PIXEL

	If cPaisLoc=="BRA"

		@ 020,057 Say OemToAnsi(STR0008) Of oWizard:oMPanel[2] PIXEL	// "Estado : "
		@ 018,080 MsGet _oEstado VAR _cEstado F3 "12" Valid(NaoVazio() .And.  ExistCpo("SX5","12"+_cEstado) .And. PosICMS()) Size 20,8 Of oWizard:oMPanel[2] PIXEL	//"Estado : "
		
		@ 035,057 Say OemToAnsi(STR0009) Of oWizard:oMPanel[2] PIXEL	// "Aliquota de ICMS : "
		@ 033,105 MsGet _oICM VAR _nICM Valid(NaoVazio() .And. Positivo()) Picture "@E 99.99" Size 20,8 Of oWizard:oMPanel[2] PIXEL

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ STR0010 - O Estado e a aliquota padrao de ICMS serao os mesmos para todas as   ³
		//³           filiais cadastradas (caso existam).        					       ³
		//³ STR0011 - Se voce desejar informar um Estado ou aliquota diferente para alguma ³
		//³           filial entre em contato com o Help Desk. 							   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 060,057 Say OemToAnsi(STR0010)+OemToAnsi(STR0011) Size 170,035 Of oWizard:oMPanel[2] PIXEL
		
      Else

		@ 020,057 Say OemToAnsi(STR0101) Of oWizard:oMPanel[2] PIXEL	// "TES de Saida:"
		@ 018,100 MsGet _oTesSai VAR _cTESSai F3 "SF4" Valid(NaoVazio() .And. ExistCpo("SF4") .And. KVldTESSai(_cTESSai)) Size 15,8 Of oWizard:oMPanel[2] PIXEL
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ STR0102 - Selecione a forma de calculo do imposto IVA que sera utilizado(Incluido ³
		//³           ou Discriminado).          					                          ³
		//³ STR0108 - Para imposto incluido cadastrar a lista de preços ja com o imposto.     ³
		//³ STR0109 - Para imposto discriminado cadastrar a lista de precos sem o imposto.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 035,057 Say OemToAnsi(STR0102+STR0108+STR0109) Size 170,035 Of oWizard:oMPanel[2] PIXEL	
		
      EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 3 - Selecao da aliquota de ISS. 			  ³
	//³                                                   ³
	//³ STR0012 - Aliquota de ISS						  ³
	//³ STR0013 - Informe a aliquota de ISS da sua Cidade ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0012);
			MESSAGE OemToAnsi(STR0013);
			PANEL BACK {|| .T.};
			NEXT {|| A10Val("3") };
			FINISH {|| A10Sai(lRet)}; 
			EXEC {|| .T.}

	@ 010,050 TO 125,235 OF oWizard:oMPanel[3] PIXEL
	
	@ 020,057 Say OemToAnsi(STR0014) Of oWizard:oMPanel[3] PIXEL	// "Aliquota de ISS : "		
	@ 018,100 MsGet _oISS VAR _nISS Valid(NaoVazio() .And. Positivo()) Picture "@E 99.99" Size 20,8 Of oWizard:oMPanel[3] PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ STR0015 - A aliquota de ISS sera a mesma para todas as filiais cadastradas (caso existam). ³
	//³ STR0016 - Se voce desejar informar uma aliquota de ISS diferente para alguma filial entre  ³
	//³           em contato com o Help Desk.													   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 060,057 Say OemToAnsi(STR0015)+OemToAnsi(STR0016) Size 170,035 Of oWizard:oMPanel[3] PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 4 - Selecao do calculo de comissao On-Line. 										³
	//³          										                                        ³
	//³ STR0017 - Calculo da Comissao dos Vendedores       										³
	//³ STR0018 - No KRMS e possivel efetuar o calculo da comissao no momento da venda ou entao ³
	//³           em uma rotina a ser executada posteriormente.									³
	//³ STR0019 - Como voce deseja este calculo? 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard; 
			HEADER OemToAnsi(STR0017); 
			MESSAGE OemToAnsi(STR0018)+OemToAnsi(STR0019);
			PANEL BACK {|| ( oWizard:nPanel:=Iif(cPaisLoc<>"BRA",3,4),.T.)};
			NEXT {|| .T. };
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}
			
	@ 010,050 TO 125,235 OF oWizard:oMPanel[4] PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ STR0020 - "On-line, no momento da venda" 			 ³
	//³ STR0021 - "Posteriormente em rotina a ser executada" ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 020,057 RADIO _oRadio4 VAR _nComiKod 3D SIZE 150,10 PROMPT OemToAnsi(STR0020),OemToAnsi(STR0021) OF oWizard:oMPanel[4] PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 5 - Formas de calculo da comissao									³
	//³          										                            ³
	//³ STR0022 - Formas de Calculo da Comissao       								³
	//³ STR0023 - No KRMS e possivel trabalhar com 3 formas de calculo da comissao. ³
	//³ STR0024 - Como voce ira trabalhar ? 										³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0022); 
			MESSAGE OemToAnsi(STR0023)+CHR(13)+OemToAnsi(STR0024) ;
			PANEL BACK {|| .T.}; 
			NEXT {|| .T. };
			FINISH {|| A10Sai(lRet)} EXEC {|| .T.}

	@ 010,050 TO 125,235 OF oWizard:oMPanel[5] PIXEL
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Textos das opcoes selecionaveis de comissoes           ³
	//³                                                        ³
	//³ STR0025 - Percentual de comissao no produto       	   ³
	//³ STR0026 - Percentual de comissao no vendedor           ³
	//³ STR0027 - Percentual de comissao no produto e vendedor ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 020,057 RADIO _oRadio2 VAR _nComisK 3D ON CHANGE ComisK(_nComisK) SIZE 150,10 PROMPT OemToAnsi(STR0025),OemToAnsi(STR0026),OemToAnsi(STR0027) OF oWizard:oMPanel[5] PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Textos explicativos das opcoes selecionaveis de comissoes           				³
	//³                                                        								³
	//³ STR0028 - A comissao sera calculada com base no percentual de comissao informado em	³
	//³           cada produto/servico.      	   										    ³
	//³ STR0029 - Apenas o percentual de comissao (produto e servico) informado no cadastro ³
	//³           vendedor sera considerado para o calculo.							        ³
	//³ STR0030 - O percentual do cadastro de produto/servico sera somado ao percentual     ³
	//³           informado no cadastro do vendedor. 										³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 060,057 SAY _oSay1 PROMPT OemToAnsi(STR0028) Size 170,020 OF oWizard:oMPanel[5] PIXEL
	@ 060,057 SAY _oSay2 PROMPT OemToAnsi(STR0029) Size 170,020 OF oWizard:oMPanel[5] PIXEL	
	@ 060,057 SAY _oSay3 PROMPT OemToAnsi(STR0030) Size 170,020 OF oWizard:oMPanel[5] PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o que sera exibido no ON CHANGE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ComisK(_nComisK)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 6 - Selecao da comissao para o captador								  ³
	//³          										                              ³
	//³ STR0031 - Comissao para o Captador       									  ³
	//³ STR0032 - No KRMS e possivel calcular a comissao para o captador do envelope. ³
	//³ STR0033 - Voce deseja utilizar este tipo de comissao ?						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0031) MESSAGE OemToAnsi(STR0032)+CHR(13)+OemToAnsi(STR0033) ;
			PANEL BACK {|| .T.}; 
			NEXT {|| .T. }; 
			FINISH {|| A10Sai(lRet)}; 
			EXEC {|| .T.}            
			
	@ 010,050 TO 125,235 OF oWizard:oMPanel[6] PIXEL
	
	@ 020,057 RADIO _oRadio1 VAR _nComisC 3D SIZE 150,10 PROMPT OemToAnsi(STR0034),OemToAnsi(STR0035) OF oWizard:oMPanel[6] PIXEL	//"Sim" ### "Nao"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 7 - Selecao se utiliza impressora fiscal								     ³
	//³          										                                 ³
	//³ STR0036 - Impressora Fiscal       									             ³
	//³ STR0037 - Voce utilizara impressora fiscal (emissao de cupons fiscais) na loja ? ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0036);
			MESSAGE OemToAnsi(STR0037);
			PANEL BACK {|| .T.};
			NEXT {|| IIF(_nFiscal==1,(oWizard:NPanel:=8,.T.),.T.) };
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}
			
	@ 010,050 TO 125,235 OF oWizard:oMPanel[7] PIXEL
	
	@ 020,057 RADIO _oRadio7 VAR _nFiscal 3D ON CHANGE Fiscal(_nFiscal) SIZE 150,10 PROMPT OemToAnsi(STR0034),OemToAnsi(STR0035) OF oWizard:oMPanel[7] PIXEL //"Sim" ### "Nao"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ STR0038 - Para isso e necessario que voce configure os dados da impressora fiscal ³
	//³           ser utilizada no cadastro de 											  ³
	//³ STR0039 - estacoes (Miscelanea --> configuracao --> estacao).					  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 060,057 SAY _oSay4 PROMPT OemToAnsi(STR0038+STR0039)	Size 170,035 OF oWizard:oMPanel[7] PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o que sera exibido no ON CHANGE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Fiscal(_nFiscal)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 8 - Selecao da impressao de Nota Fiscal no final da venda	   ³
	//³          										                       ³
	//³ STR0040 - Impressao de Nota Fiscal       							   ³
	//³ STR0041 - No KRMS e possivel emitir uma Nota Fiscal ao final da venda. ³
	//³ STR0042 - Voce deseja emitir essa Nota Fiscal ? 					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(IIF(cPaisLoc=="SAL",STR0110,STR0040));
			MESSAGE OemToAnsi(IIF(cPaisLoc=="SAL",STR0111,STR0041))+CHR(13)+OemToAnsi(IIF(cPaisLoc=="SAL",STR0112,STR0042));
			PANEL BACK {|| .T.};
			NEXT {|| IIF(_nFiscal==2,(oWizard:NPanel:=9,.T.),.T.) };
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}
	
	@ 010,050 TO 125,235 OF oWizard:oMPanel[8] PIXEL
	
	@ 020,057 RADIO _oRadio3 VAR _nImpNFVD 3D ON CHANGE ImpNFVD(_nImpNFVD) SIZE 150,10 PROMPT OemToAnsi(STR0034),OemToAnsi(STR0035) OF oWizard:oMPanel[8] PIXEL	//"Sim" ### "Nao"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ STR0043 - Lembre-se que para emissao da Nota Fiscal e necessario criar um lay-out de ³
	//³           Nota Fiscal na opcao. 											  		 ³
	//³ STR0044 - Miscelaneas --> Configuracoes ---> Notas Fiscais. Consulte o manual para   ³
	//³           maiores detalhes da rotina.					  						  	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 060,057 SAY _oSay5 PROMPT OemToAnsi(IIF(cPaisLoc=="SAL",STR0113,STR0043)+IIF(cPaisLoc=="SAL",STR0114,STR0044)) Size 170,035 OF oWizard:oMPanel[8] PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o que sera exibido no ON CHANGE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ImpNFVD(_nImpNFVD)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 9 - Selecao de opcao para imprimir Nota Fiscal ou  Cupom ao final da Venda  		   ³
	//³          										                       					   ³
	//³ STR0045 - Nota Fiscal em conjunto com Cupom Fiscal. 									   ³
	//³ STR0046 - Na Venda Balcao voce pode selecionar no final da venda a emissao de Cupom Fiscal ³
	//³           ou Nota Fiscal.       							   							   ³
	//³ STR0047 - Voce deseja que a opcao de Nota Fiscal tambem seja apresentada ?				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(IIF(cPaisLoc=="SAL",STR0115,STR0045));
			MESSAGE OemToAnsi(IIF(cPaisLoc=="SAL",STR0116,STR0046)+IIF(cPaisLoc=="SAL",STR0117,STR0047));
			PANEL BACK {|| IIF(_nFiscal==1,(oWizard:NPanel:=8,.T.),.T.)};
			NEXT {|| .T.};
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}
			
	@ 010,050 TO 125,235 OF oWizard:oMPanel[9] PIXEL

	@ 020,057 RADIO _oRadio5 VAR _nNFCup 3D SIZE 150,10 PROMPT OemToAnsi(STR0034),OemToAnsi(STR0035) OF oWizard:oMPanel[9] PIXEL //"Sim" ### "Nao"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 10 - Selecao de codigo automatico nos cadastros  								   ³
	//³          										                       					   ³
	//³ STR0048 - Codigo Sequencial Automatico 									   				   ³
	//³ STR0049 - No KRMS e possivel que alguns cadastros possuam numeracao sequencial automatica  ³
	//³           no codigo.       							   							   		   ³
	//³ STR0050 - Selecione os cadastros cujos quais voce deseja essa numeracao automatica.		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0048);
			MESSAGE OemToAnsi(STR0049+STR0050);
			PANEL BACK {|| IIF(_nFiscal==2,(oWizard:NPanel:=9,.T.),.T.)};
			NEXT {|| .T. };
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}
			
	@ 010,050 TO 125,235 OF oWizard:oMPanel[10] PIXEL
	
	@ 020,057 CHECKBOX _oCheck1 VAR _lCheck1 PROMPT OemToAnsi(STR0051) SIZE 100,10 OF oWizard:oMPanel[10] PIXEL // Cadastro de Clientes
	@ 030,057 CHECKBOX _oCheck2 VAR _lCheck2 PROMPT OemToAnsi(STR0052) SIZE 100,10 OF oWizard:oMPanel[10] PIXEL // Cadastro de Fornecedores  
	@ 040,057 CHECKBOX _oCheck3 VAR _lCheck3 PROMPT OemToAnsi(STR0053) SIZE 100,10 OF oWizard:oMPanel[10] PIXEL // Cadastro de Vendedores
	@ 050,057 CHECKBOX _oCheck4 VAR _lCheck4 PROMPT OemToAnsi(STR0054) SIZE 100,10 OF oWizard:oMPanel[10] PIXEL // Cadastro de Transportadoras
	@ 060,057 CHECKBOX _oCheck5 VAR _lCheck5 PROMPT IIf(cPaisLoc == "SAL",OemToAnsi(STR0120),OemToAnsi(STR0055)) SIZE 100,10 OF oWizard:oMPanel[10] PIXEL // Ramo de Atividade

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ STR0056 - Marca/Desmarca todos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 110,057 CHECKBOX _oAllAcesso VAR _lAllAcesso PROMPT OemToAnsi(STR0056) SIZE 100,10 PIXEL ON CLICK  (MarkAll(_lAllAcesso,5)) OF oWizard:oMPanel[10] 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 11 - Selecao do tipo de tratamento para o sinal  						   ³
	//³          										                       			   ³
	//³ STR0057 - Recebimento de Sinal 									   				   ³
	//³ STR0058 - No KRMS existem "+Alltrim(Str(_nFormas,1,0))+" formas de receber o sinal ³
	//³           (pagamento antecipado de envelopes). 									   ³
	//³ STR0059 - Selecione a forma que voce deseja trabalhar.		   					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0057);
			MESSAGE OemToAnsi(STR0058)+CHR(13)+OemToAnsi(STR0059) ;
			PANEL BACK {|| .T.};
			NEXT {|| IIF(Str(_nImFisc,1,0)=="1" .and. cPaisLoc=="BRA",(oWizard:NPanel:=12,.T.),.T.) };
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}
			
	@ 010,050 TO 125,235 OF oWizard:oMPanel[11] PIXEL
	
	If cPaisLoc == "BRA"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ STR0060 - Gera credito e nao imprime nada     ³
		//³ STR0061 - Gera orcamento e rateia no item     ³
		//³ STR0062 - Gera orcamento e rateia no desconto ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 020,057 RADIO _oRadio3 VAR _nImFisc 3D ON CHANGE ImFisc(_nImFisc) SIZE 150,10 PROMPT OemToAnsi(STR0060),OemToAnsi(STR0061),OemToAnsi(STR0062) OF oWizard:oMPanel[11] PIXEL 
                        
	Else  

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ STR0063 - Gera venda do sinal                 ³
		//³ STR0060 - Gera credito e nao imprime nada     ³
		//³ STR0061 - Gera orcamento e rateia no item     ³
		//³ STR0062 - Gera orcamento e rateia no desconto ³
		//³ STR0104 - Gera orcamento e subtrai na venda   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 020,057 RADIO oRadio3 VAR _nImFisc 3D ON CHANGE ImFisc(_nImFisc) SIZE 150,10 PROMPT OemToAnsi(STR0063), OemToAnsi(STR0060),OemToAnsi(STR0061),OemToAnsi(STR0062),OemToAnsi(STR0104) OF oWizard:oMPanel[11] PIXEL
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ STR0064 - O valor recebido como sinal do envelope sera descontado no momento da venda do   ³
	//³           mesmo, sem a emissao de 														   ³                                                       
	//³ STR0065 - comprovantes no momento do recebimento do sinal. 								   ³
	//³ STR0066 - Ao receber um sinal sera gerado um orcamento que devera ser quitado no caixa     ³
	//³           emitindo cupom ou nota fiscal. 												   ³
	//³ STR0067 - Na venda do envelope depois da producao o valor do sinal sera rateado no valor   ³
	//³           unitario dos servicos. 														   ³
	//³ STR0068 - Esta opcao deve ser usada se voce deseja ter o comprovante do sinal mas nao pode ³
	//³           ter descontos em servicos. 													   ³
	//³ STR0069 - Ao receber um sinal sera gerado um orcamento que devera ser quitado no caixa     ³
	//³           emitindo cupom ou nota fiscal. 												   ³
	//³ STR0070 - Na venda do envelope depois da producao o valor do sinal sera lancado como       ³
	//³           desconto nos servicos. 														   ³
	//³ STR0071 - Esta opcao deve ser usada se voce deseja ter o comprovante do sinal e pode ter   ³
	//³           descontos em servicos. 														   ³
	//³ STR0072 - O valor recebido como sinal do envelope sera gerado como um item da venda,       ³
	//³           podendo ser impresso na nota fiscal. 											   ³
	//³ STR0073 - Na venda o sinal sera descontado como um item negativo. 						   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ nLinSinal,057 SAY _oSay6  PROMPT OemToAnsi(STR0064+STR0065)         Size 170,045 OF oWizard:oMPanel[11] PIXEL
	@ nLinSinal,057 SAY _oSay7  PROMPT OemToAnsi(IIF(cPaisLoc=="SAL",STR0118,STR0066)+STR0067+STR0068) Size 170,045 OF oWizard:oMPanel[11] PIXEL
	@ nLinSinal,057 SAY _oSay8  PROMPT OemToAnsi(IIF(cPaisLoc=="SAL",STR0118,STR0069)+STR0070+STR0071) Size 170,045 OF oWizard:oMPanel[11] PIXEL
	@ nLinSinal,057 SAY _oSay9  PROMPT OemToAnsi(IIF(cPaisLoc=="SAL",STR0119,STR0072)+STR0073)         Size 170,045 OF oWizard:oMPanel[11] PIXEL			
	@ nLinSinal,057 SAY _oSay10 PROMPT OemToAnsi(STR0069+STR0073+STR0105) Size 170,045 OF oWizard:oMPanel[11] PIXEL			

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o que sera exibido no ON CHANGE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ImFisc(_nImFisc)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 12 - Selecao do TES e do produto do Sinal quando o mesmo gerar orcamento             ³
	//³          										                       			            ³
	//³ STR0074 - TES e Produto do Sinal 									   				        ³
	//³ STR0075 - Se voce vai trabalhar com geracao de orcamento para o sinal e necessario que sejam³
	//³ STR0076 - informados o TES e o produto do sinal (item do cadastro que sera utilizado        ³
	//³           no cupom).																		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0074);
			MESSAGE OemToAnsi(STR0075+STR0076);
			PANEL BACK {|| .T.};
			NEXT {|| (A10Val("4") .And. A10Val("5")) };
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}
			
	@ 010,050 TO 125,235 OF oWizard:oMPanel[12] PIXEL
	
	@ 020,057 Say OemToAnsi(STR0077) Of oWizard:oMPanel[12] PIXEL	//"TES do sinal : "
	@ 018,100 MsGet _oTesSin VAR _cSinaTES F3 "SF4" Valid( KDVerSinal(_cSinaTES) .And. KVldTESSai(_cSinaTES)) Size 15,8 Of oWizard:oMPanel[12] PIXEL
	
	@ 035,057 Say OemToAnsi(STR0078) Of oWizard:oMPanel[12] PIXEL	//"Produto do sinal : "		
	@ 033,100 MsGet _oProSin VAR _cSinaPro F3 "SB1" Valid(NaoVazio() .And. ExistCpo("SB1")) Size 50,8 Of oWizard:oMPanel[12] PIXEL	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 13 - Selecionar se sera obrigatorio a captacao do envelope                 ³
	//³          										                       			  ³
	//³ STR0079 - Captacao Obrigatoria do Envelope 									   	  ³
	//³ STR0080 - Voce pode obrigar que apenas envelopes captados possam ser precificados.³
	//³ STR0081 - Deseja utilizar a captacao obrigatoria ?        						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0079);
			MESSAGE OemToAnsi(STR0080)+CHR(13)+OemToAnsi(STR0081);
			PANEL BACK {|| IIF(Str(_nImFisc,1,0)=="1" .and. cPaisLoc=="BRA",(oWizard:NPanel:=12,.T.),.T.)};
			NEXT {|| .T.};
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}

	@ 010,050 TO 125,235 OF oWizard:oMPanel[13] PIXEL

	@ 020,057 RADIO _oRadio6 VAR _nObrCapt 3D SIZE 150,10 PROMPT OemToAnsi(STR0082),OemToAnsi(STR0035) OF oWizard:oMPanel[13] PIXEL //"Sim (somente envelopes captados serao precificados)" ### "Nao"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 14 - Selecionar se permite a inclusao de envelopes com mesmo numero para   ³
	//³             clientes diferentes 												  ³
	//³          										                       			  ³
	//³ STR0083 - Envelopes Duplicados 									   	  			  ³
	//³ STR0084 - No KRMS e possivel permitir a inclusao de envelopes com mesmo numero    ³
	//³           para clientes diferentes. 											  ³
	//³ STR0085 - Voce deseja trabalhar com envelopes duplicados ?						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0083);
			MESSAGE OemToAnsi(STR0084)+OemToAnsi(STR0085);
			PANEL BACK {|| .T.};
			NEXT {|| .T.};
			FINISH {|| A10Sai(lRet)};
			EXEC {|| .T.}
	
	@ 010,050 TO 125,235 OF oWizard:oMPanel[14] PIXEL
	
	@ 010,050 TO 125,235 OF oWizard:oMPanel[14] PIXEL
	@ 020,057 RADIO _oRadio8 VAR _nKDupEnv 3D SIZE 150,10 PROMPT OemToAnsi(STR0034),OemToAnsi(STR0035) OF oWizard:oMPanel[14] PIXEL //"Sim" ### "Nao"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Painel 15 - Tela de finalizacao do Wizard  					³
	//³          										            ³
	//³ STR0086 - Finalizar 									   	³
	//³ STR0087 - Para confirmar a configuracao clique em Finalizar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	CREATE 	PANEL oWizard;
			HEADER OemToAnsi(STR0086);
			MESSAGE OemToAnsi(STR0087) ;
			PANEL BACK {|| .T.};
			NEXT {|| .T. };
			FINISH {|| lRet:=A10Fim() };
			EXEC {|| .T.}
			
	@ 010,050 TO 125,235 OF oWizard:oMPanel[15] PIXEL
	
	@ 020,057 Say OemToAnsi(STR0088) Size 180,30 Of oWizard:oMPanel[15] PIXEL	//"Parabens! Voce terminou a configuracao inicial do KRMS."
	@ 050,170 BitMap _oBitMap RESNAME "MP8PHOTO.JPG" Size 60,70 Of oWizard:oMPanel[15] PIXEL	 NOBORDER

ACTIVATE WIZARD oWizard CENTERED VALID {|| A10Sai(lRet)}

If lRet	// Caso tenha confirmado selecao muda os parametros
	LjMsgRun(OemToAnsi(STR0089),,{|| A10Grava()})		//"Aguarde efetuando as alteracoes...."
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PosICMS  ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gatilho para atualizar o ICMS apos a selecao do Estado.	  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PosICMS()

Local nPos
Local _cEstICM := GetMV("MV_ESTICM")

nPos 	:= AT(Upper(Alltrim(_cEstado)),_cEstICM)
_nICM := Val(SubStr(_cEstICM,nPos+2,2))

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CImFisc  ³ Autor ³Ronaldo Ricardo        ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta opcoes do parametro MV_IMFISC depedendo do pais.	  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VImFisc()

Local _cImFisc := GetMV("MV_IMFISC")
Local _nRet := 1

If cPaisLoc == "BRA"
	Do Case
		Case _cImFisc == "C"
			_nRet := 1
		Case _cImFisc == "D"
			_nRet := 2
		Case _cImFisc == "E"
			_nRet := 3
	EndCase
Else
	Do Case
		Case _cImFisc == "A" 
			_nRet := 1
		Case _cImFisc == "C"
			_nRet := 2
		Case _cImFisc == "D"
			_nRet := 3
		Case _cImFisc == "E"
			_nRet := 4
		Case _cImFisc == "F"
			_nRet := 5
	EndCase
Endif

Return _nRet

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A10Val   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os campos que estao em branco.						  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A10Val(_cTp)

Do Case
	Case _cTp == "1"
		If Empty(_cEstado)
			MsgInfo(OemToAnsi(STR0090),OemToAnsi(STR0000))	//"Informe o seu Estado" ### "Atencao!"
			Return(.F.)
		EndIf
	Case _cTp == "2"
		If _nICM <= 0
			MsgInfo(OemToAnsi(STR0091),OemToAnsi(STR0000))	//"Informe a aliquota de ICM do seu Estado" ### "Atencao!"
			Return(.F.)		
		EndIf
	Case _cTp == "3"	
		If _nISS <= 0
			MsgInfo(OemToAnsi(STR0092),OemToAnsi(STR0000))	//"Informe a aliquota de ISS da sua Cidade" ### "Atencao!"
			Return(.F.)		
		EndIf
	Case _cTp == "4"
		If Empty(_cSinaTES)
			MsgInfo(OemToAnsi(STR0093),OemToAnsi(STR0000))	//"Informe o TES para o sinal" ### "Atencao!"
			Return(.F.)			
		EndIf
	Case _cTp == "5"	
		If Empty(_cSinaPro)
			MsgInfo(OemToAnsi(STR0094),OemToAnsi(STR0000))	//"Informe o produto do sinal" ### "Atencao!"
			Return(.F.)			
		EndIf
	Case _cTp == "6"
		If Empty(_cTESSai)
			MsgInfo(OemToAnsi(STR0103))	//"Informe o TES de saida" ### "Atencao!"
			Return(.F.)
		EndIf
EndCase

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A10Fim   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagem para confirmar atualizacao da configuracao.        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A10Fim()

If MsgNoYes(OemToAnsi(STR0095),OemToAnsi(STR0000))
	//"Se voce confirmar a execucao todos os dados selecionados serao alterados."+CHR(13)+"Confirma ? " ### "Atencao!"
	Return(.T.)	
EndIf	

Return(.F.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A10Grava ³ Autor ³Ronaldo Ricardo        ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de gravacao.										  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A10Grava()

Local _cImFisc
Local _cEstICM := GetMV("MV_ESTICM")
Local nPos := 0
Local _cVar
Local _aAreaSB1 := SB1->(GetArea())
Local _aAreaSX3 := SX3->(GetArea())
Local nHdl  := -1
Local _cArq := "AJUSTSA1.KRM"
Local _nCont := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc=="BRA"
	PutMv("MV_ESTADO",_cEstado)	//Estado    		  
	PutMv("MV_ICMPAD",_nICM)	//Aliquota de ICMS
Else
	
	PutMv("MV_TESSAI",_cTESSai)

	If cPaisLoc=="CHI" .and. (_cTESSai#_cTESSaiAnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama rotina para relacionar TES de saida com TES de entrada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		KDRelaTES(_cTESSai)
			
	EndIf
	
EndIf	

//Gravar MV_ESTICM
nPos 	:= AT(Upper(Alltrim(_cEstado)),_cEstICM)
_cVar := SubStr(_cEstICM,1,nPos-1)+Upper(Alltrim(_cEstado))+STRZERO(_nICM,2)+SubStr(_cEstICM,nPos+4,Len(_cEstICM))
PutMv("MV_ESTICM",_cVar)

//Gravar ICMS e ISS no cadastro de produtos 
DbSelectArea("SB1")
DbSetOrder(1)
DbGoTop()
While !Eof()
   RecLock("SB1")
   If SB1->B1_PROD $ "S/C/R"
		SB1->B1_ALIQISS:= _nISS
	Else
		SB1->B1_PICM   := _nICM
	EndIf
	MsUnlock()
	SB1->(DbSkip())
End

//Gravar o Estado no cliente padrao
DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xFilial("SA1")+GetMv("MV_ORCLIPD"))
	RecLock("SA1",.F.)
	SA1->A1_EST := _cEstado
	MsUnlock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 3	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_ALIQISS",_nISS)		//Aliquota de ISS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 4	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_COMIKOD",IIF(_nComiKod==1,.T.,.F.))				//Comissao On-Line

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 5	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_COMISK",IIF(_nComisK==1,"P",IIF(_nComisK==2,"V","A")))			//Formas de calculo da comissao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 6	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_COMISC",IIF(_nComisC==1,.T.,.F.))		//Comissao p/ o captador

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 8	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_IMPNFVD",IIF(_nImpNFVD==1,"F","N"))		//Imprime Nota Fiscal

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 9	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_FISNOTA",IIF(_nNFCup==1,.T.,.F.))			//Possibilita selecionar NF ou Cupom ao final da venda

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 10	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//numeracao automatica dos codigos
DbSelectArea("SX3")
DbSetOrder(2)
If _lCheck1 		//Cadastro de cliente
	DbSeek("A1_COD")
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'GetSX8Num("SA1","A1_COD")'
	MsUnlock()
	
	//Acertar codigo inicial no SXF e SXE do cliente por causa do cliente padrao "999999"
//	AcertaSA1()

	//Cria arquivo para marcar que sera necessario acertar a numeracao automatica do SA1
	While _nCont < 3
		_nCont++
		nHdl	:=	FCREATE(_cArq)
		If nHdl # -1 
			Exit
		EndIf
	End
    FWRITE(nHdl,"OK")
    FCLOSE(nHdl)  	
EndIf	

DbSelectArea("SX3")
DbSetOrder(2)
If _lCheck2			//Cadastro de forncedor
	DbSeek("A2_COD")
	RecLock("SX3",.F.)	
	SX3->X3_RELACAO := 'GetSX8Num("SA2","A2_COD")'
	MsUnlock()
EndIf	

DbSelectArea("SX3")
DbSetOrder(2)
If _lCheck3			//Cadastro de vendedor
	DbSeek("A3_COD")
	RecLock("SX3",.F.)	
	SX3->X3_RELACAO := 'GetSX8Num("SA3","A3_COD")'
	MsUnlock()
EndIf	

DbSelectArea("SX3")
DbSetOrder(2)
If _lCheck4			//Cadastro de transportadora
	DbSeek("A4_COD")
	RecLock("SX3",.F.)	
	SX3->X3_RELACAO := 'GetSX8Num("SA4","A4_COD")'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If _lCheck5			//Cadastro de ramo de atividade
	DbSeek("PD3_COD")
	RecLock("SX3",.F.)	
	SX3->X3_RELACAO := 'GetSX8Num("PD3","PD3_COD")'
	MsUnlock()
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 11	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	If _nImFisc == 1
		_cImFisc := "C"
	ElseIf _nImFisc == 2
		_cImFisc := "D"
	ElseIf _nImFisc == 3
		_cImFisc := "E"
	EndIf
Else
	If _nImFisc == 1
		_cImFisc := "A"
	ElseIf _nImFisc == 2
		_cImFisc := "C"		
	ElseIf _nImFisc == 3
		_cImFisc := "D"
	ElseIf _nImFisc == 4
		_cImFisc := "E"
	ElseIf _nImFisc == 5
		_cImFisc := "F"
	EndIf
Endif
PutMv("MV_IMFISC",_cImFisc)			//Recebimento do sinal

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 12	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _cImFisc $ "A/D/E/F"
	PutMv("MV_SINATES",_cSinaTES)			//TES do sinal para orcamento
	PutMv("MV_SINAPRO",_cSinaPro)			//Produto do sinal para orcamento	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 13	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_OBRCAPT",IIF(_nObrCapt==1,.T.,.F.))		//Obrigatoria a captacao de envelope

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do painel 14	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutMv("MV_KDUPENV",IIF(_nKDupEnv==1,.T.,.F.))		//Envelopes duplicados

RestArea(_aAreaSB1)
RestArea(_aAreaSX3)

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AcertaSA1³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Acerta numeracao do SXE e SXF do arquivo SA1.				  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertaSA1()

Local _cCod
Local _nTam 	:= TamSx3("A1_COD")[1]
Local _cFil 	:= xFilial("SA1")
Local _cAlias  := "SA1"
Local _aArea   := GetArea()

//Busca ultimo codigo antes do "999999"
DbSelectArea("SA1")
DbSetOrder(1)
DbGoBottom()
DbSkip(-1)
_cCod := SA1->A1_COD

If Len(Alltrim(_cCod)) < 6
	_cCod := "000001"
Else
	_cCod	:= Soma1(SubStr(_cCod,1,_nTam))
EndIf

//Cria SXE e SXF, caso nao existam
GetSXENum("SA1","A1_COD")

/*
If Select("SXF") <= 0
	USE SXF ALIAS SXF SHARED NEW VIA __LocalDriver
	If NetERR()
		Final(STR0096)		//"Probs. Abertura SXF"
	EndIf
EndIf
*/

//Numero inicial
DbSelectArea("SXF")
DbGoTop()
While !Eof()
	If XF_FILIAL+XF_ALIAS == Padr(xFilial(_cAlias)+x2path(_cAlias),50)+_cAlias
		MsRLock(Recno())	
		Replace XF_FILIAL  with Padr(xFilial(_cAlias)+x2path(_cAlias),50)
		Replace XF_ALIAS   with _cAlias
		Replace XF_TAMANHO with _nTam
		Replace XF_NUMERO  with _cCod		
		DbCommit()
		MsRUnlock(Recno())
		Exit
	EndIf
	DbSkip()
End

/*If Select("SXE") <= 0
	USE SXE ALIAS SXE SHARED NEW VIA __LocalDriver
	If NetERR()
		Final(STR0097)		//"Probs. Abertura SXE"
	EndIf
EndIf
*/

//Proximo numero
_cCod := Soma1(SubStr(_cCod,1,_nTam))
DbSelectArea("SXE")
DbGoTop()
While !Eof()
	If XE_FILIAL+XE_ALIAS == Padr(xFilial(_cAlias)+x2path(_cAlias),50)+_cAlias
		MsRLock(Recno())	
		Replace XE_FILIAL  with Padr(xFilial(_cAlias)+x2path(_cAlias),50)
		Replace XE_ALIAS   with _cAlias
		Replace XE_TAMANHO with _nTam
		Replace XE_NUMERO  with _cCod		
		DbCommit()
		MsRUnlock(Recno())
		Exit
	EndIf
	DbSkip()	
End

RestArea(_aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MarkAll    ³ Autor ³ almeida             ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca todos as permissoes                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MarkAll(lAll,aAcesso)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lAll  - Flag de status do CHECKBOX                         ³±±
±±³          ³ aAcesso  - Array dos acessos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MarkAll(lAll, nCHECKBOX)

Local x

For x := 1 To nCHECKBOX
    cVariavel:="_lCheck"+alltrim(str(X))
    &(cVariavel) := If(lAll,.T.,.F.)
    oVariavel:="_oCheck"+alltrim(str(X))
    &(oVariavel):Refresh()
Next x

Return(nil)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A10Sai   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagem para confirmar saida do assistente.        		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A10Sai(_lConfirma)

If _lConfirma		//Se confimou gravacao sai do assistente
	Return(.T.)		
Else
	If MsgNoYes(OemToAnsi(STR0098),OemToAnsi(STR0000))	//"Confirma saida do assistente ?" ### "Atencao!"
		Return(.T.)	
	EndIf	
EndIf

Return(.F.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ComisK   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 24/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o que sera exibido para o parametro MV_COMISK.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ComisK(_nIt)

If _nIt == 1
	_oSay1:Show()
	_oSay2:Hide()
	_oSay3:Hide()	
ElseIf _nIt == 2
	_oSay1:Hide()
	_oSay2:Show()	
	_oSay3:Hide()
ElseIf _nIt == 3
	_oSay1:Hide()
	_oSay2:Hide()
	_oSay3:Show()	
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fiscal   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 24/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o que sera exibido se utilizar impressora fiscal.	  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fiscal(_nIt)

If _nIt == 1
	_oSay4:Show()	
Else
	_oSay4:Hide()
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpNFVD  ³ Autor ³Ronaldo Ricardo        ³ Data ³ 24/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o que sera exibido para o parametro MV_IMPNFVD.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpNFVD(_nIt)

If _nIt == 1
	_oSay5:Show()	
Else
	_oSay5:Hide()
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ComisK   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 24/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o que sera exibido para o parametro MV_IMFISC.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImFisc(_nIt)

If cPaisLoc == "BRA"
   _nIt++  // Para o Brasil a primeira Opcao eh a "C". Somando 1 ajusta o _nIt para que a selecao seja generica.
Endif

If _nIt == 1
	_oSay6:Hide()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O valor recebido como sinal do envelope sera gerado como um item da venda, podendo ³
	//³ ser impresso na nota fiscal. 	   										           ³
	//³ Na venda o sinal sera descontado como um item negativo.IMFISC(A)     			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_oSay9:Show()			
	_oSay7:Hide()
	_oSay8:Hide()		
	_oSay10:Hide()			
ElseIf _nIt == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O valor recebido como sinal do envelope sera descontado no momento da venda do mesmo ³
	//³ mesmo, sem a emissao de comprovantes no momento do recebimento do sinal.IMFISC(C)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_oSay6:Show()
	_oSay9:Hide()		
	_oSay7:Hide()
	_oSay8:Hide()		
	_oSay10:Hide()		
ElseIf _nIt == 3
	_oSay6:Hide()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ao receber um sinal sera gerado um orcamento que devera ser quitado no caixa emitindo    ³
	//³ cupom ou nota fiscal. 												                     ³
	//³ Na venda do envelope depois da producao o valor do sinal sera rateado no valor unitario  ³
	//³ servicos. 														                         ³
	//³ Esta opcao deve ser usada se voce deseja ter o comprovante do sinal mas nao pode ter     ³
	//³ descontos em servicos. IMFISC(D)													     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_oSay7:Show()	
	_oSay8:Hide()
	_oSay9:Hide()		
	_oSay10:Hide()		
ElseIf _nIt == 4		
	_oSay6:Hide()
	_oSay7:Hide()	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ao receber um sinal sera gerado um orcamento que devera ser quitado no caixa emitindo    ³
	//³ cupom ou nota fiscal. 												   					 ³
	//³ Na venda do envelope depois da producao o valor do sinal sera lancado como desconto      ³
	//³ nos servicos. 														   					 ³
	//³ Esta opcao deve ser usada se voce deseja ter o comprovante do sinal mas nao pode ter     ³
	//³ descontos em servicos. IMFISC(D)													     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_oSay8:Show()
	_oSay9:Hide()		
	_oSay10:Hide()		
ElseIf _nIt == 5
	_oSay6:Hide()
	_oSay7:Hide()	
	_oSay8:Hide()		
	_oSay9:Hide()		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ao receber um sinal sera gerado um orcamento que devera ser quitado no caixa emitindo   ³
	//³ cupom ou nota fiscal. 												   					³
	//³ O valor recebido como sinal do envelope sera gerado como um item da venda, podendo      ³
	//³ ser impresso na nota fiscal. 											                ³
	//³ Esta opcao deve ser usada se voce deseja incluir novos produtos ou servicos no momento  ³
	//³ do recebimento do sinal. IMFISC(F)				   					                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_oSay10:Show()
EndIf

Return





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KDVerSinal³ Autor ³ Marco Aurelio     	³ Data ³ 19.09.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida o TES informado como Sinal e compara o tipo de      ³±±
±±³          ³ imposto usado no TES de saida e no TES do sinal, nao       ³±±
±±³          ³ permitindo que estes sejam diferentes entre si.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KDVerSinal(cTESSai,cSinaTES)      						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do TES de saida							  ³±±
±±³          ³ ExpC2 - Codigo do TES do sinal    						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TKDVerSinal(cTESSai,cSinaTES)
Local lRet      := .f. // Conteudo de retorno
Local cImpSai   := ""  // Tipo de imposto usado no TES de saida
Local cImpSinal := ""  // Tipo de imposto usado no TES de sinal
Local aImpInfo  := {}  // Array com dados sobre o TES

If !Empty(cSinaTES) 

	dbSelectArea("SF4")	// Arquivo de Tipos de Entradas e Saidas
	DbSetOrder(1)		// Ordem: Codigo

	If dbSeek(xFilial("SF4")+cSinaTES)

		If SF4->F4_ESTOQUE == "S"
			MsgInfo(OemToAnsi(STR0107))	// O TES informado no sinal deve ser de serviço...
		Else

			aImpInfo := TESImpInf(cTESSai)
		
			If !Empty(aImpInfo)
				cImpSai := aImpInfo[1][1]
			EndIf
			
			aImpInfo := TESImpInf(cSinaTES)
			
			If !Empty(aImpInfo)
				cImpSinal := aImpInfo[1][1]
			EndIf
			
			If ( cImpSai # cImpSinal )
				MsgInfo(OemToAnsi(STR0106))	//"Tipo de imposto do TES do Sinal não pode ser diferente do usado no TES de Saida..."
			Else
				lRet := .t.
			EndIf
			
		EndIf	
	Else
	   Help(" ",1,"REGNOIS")
    EndIf
Else
	NaoVazio()
EndIf

Return(lRet)

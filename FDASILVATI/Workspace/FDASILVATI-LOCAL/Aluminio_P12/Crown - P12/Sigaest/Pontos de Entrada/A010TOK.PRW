#INCLUDE "RWMAKE.CH"
#INCLUDE "Ap5mail.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ A010TOK  ³ Autor ³ Luiz Cesar            ³ Data ³ 16.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de Entrada na confirmacao do cadastramento do produto³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM / SIGAEST                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³27/04/07³ A validacao fica como alerta e nao bloqueia.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³09/03/09³ Tratamento para latas 16oz.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³J.Francisco ³17/01/11³ Se precisa de valor no campo PIS e Cofins no    ³±±
±±³            ³        ³ Cadastro conforme Grupo BM_A_PCPTA = 'S'        ³±±
±±³            ³        ³ Chamado : 208014 Projeto A024/10                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto³26/09/12³ Se o produto tiver PIS E COFINS DE Pauta exigir ³±±
±±³            ³        ³ o preenchimento dos campos B1_TNATREC(Cod.Nat.  ³±±
±±³            ³        ³ Receita) que gerar informacoes para o SPED PIS  ³±±
±±³            ³        ³ COFINS. Chamado 240297.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³16/10/15³ Chamado 332825. Caso produto for produto acabado³±±
±±³            ³        ³ de lata obrigar a informar o código de embalagem³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³17/03/16³ Chamado 342057 Para PA solicitar o preenchimento³±±
±±³            ³        ³ do campo volume.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³André MRC   ³29/08/16³ Chamado 353522, Projeto A020/15                 ³±±
±±³            ³        ³ Criado validação para envio de email e bloqueio ³±±
±±³            ³        ³ de produto enquando departamento  não preencher ³±±
±±³            ³        ³ todos os campos necessário de validação         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Fabio MRC   ³29/08/16³ Chamado 353522, Projeto A020/15                 ³±±
±±³            ³        ³ Criadas multiplas validacoes para que usuario   ³±±
±±³            ³        ³ nao altere campos que nao forem pertinentes ao  ³±±
±±³            ³        ³ seu setor. Necessario departamento no cadastro  ³±±
±±³            ³        ³ de usuarios estar preenchido corretamente       ³±±
±±³            ³        ³ conforme parametros.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³04/01/17³ Chamado 357723 Validacao campos descricao EIC   ³±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Fabio Santos - MRC   ³09/01/17³ Chamado 357723 						  ³±±
±±Remoção temporária da validação do campos do setor de Controle de       ³±±
±±Qualidade  - Chamado 358032                                             ³±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³21/03/17³ Chamado 361896 - Ajuste na condição do envio de ³±±
±±³            ³        ³ e-mail quando alterado um produtoAjustado       ³±±
±±³            ³        ³ condição de envio                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³20/07/17³ Chamado 358165 - Adicionado validação de campo  ³±±
±±³            ³        ³ da aba complemento de produto referente a       ³±±
±±³            ³        ³ obrigação fiscal de manaus - DIA                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³13/02/18³ Chamado 362811 - Protheus 12. Posicionamento do ³±±
±±³            ³        ³ SB, e mudança na gravação dos campos            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Sidnei Lima ³02/04/18³ Chamado 375176 - Inclusão dos campos restritos à³±±
±±³            ³        ³ Logistica, na Aba Comercial.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Sidnei Lima ³19/04/18³ Chamado 375176 - Inclusão de todos os campos    ³±±
±±³            ³        ³ restritos à Logistica, de todas as  Abas.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function A010TOK()

	LOCAL _bRet		:= .T.
	LOCAL cAssunto	:= "Inclusão/Alteração de Produto"																										//---André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Utilizado no envio de email
	LOCAL cDestino	:= GetMV("CE_WFCOM1") 																													//---André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Utilizado no envio de email
	LOCAL cCopia	:= GetMV("CE_WFPRO1") + "; " + GetMV("CE_WFLOG1") + "; " + GetMV("CE_WFCON1")+ "; " + GetMV("CE_WFFIS1") + "; " + GetMV("CE_WFQUA1")	//---André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Utilizado no envio de email
	LOCAL cFile		:= ""																																	//---André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Utilizado no envio de email
	LOCAL lDisplay	:= .F.																																	//---André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Utilizado no envio de email
	LOCAL cOrigem	:= UsrRetMail( RetCodUsr() )																											//---André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Utilizado no envio de email

	Local cSetor	:= PswRet()[1][12]      																												//---André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Utilizado no envio de email
	Local cTexto	:= "Você só pode alterar campos que são de Responsabilidade de seu setor "+cSetor+"."
	Local cTexto2	:= "Você só pode incluir campos que são de Responsabilidade de seu setor "+cSetor+"."
	Local cTexto3	:= "Setor " +cSetor+ " não autorizado para inclusão/alteração de cadastro"
	Local cTitulo	:= "ATENÇÃO!"
	Local cComl		:= "Comercial"
	Local cFiscal	:= "Fiscal"
	Local cQuali	:= "Controle de Qualidade"
	Local cProd		:= "PCP"
	Local cLogi		:= "Logistica"
	Local cControl	:= "Controladoria"
	Local cTec		:= "Tecnologia"     
	// Eduardo Souza - Correções para o P12
	LOCAL aAreaAnt  := GETAREA()

	PUBLIC cMensagem	:= ""         
	
	
	// posicionamento das tabelas - Eduardo Souza - Correções para o P12
	dbSelectArea("SB1")
	dbSeek(xfilial("SB1")+M->B1_COD)
	

	If Posicione("SBM", 1, xFilial("SBM") + M->B1_GRUPO, "BM_A_PCPTA") == "S"
		IF M->B1_VLR_PIS = 0
			Aviso("PIS DE PAUTA VAZIO", "Campo PIS de Pauta na pasta Impostos", {"OK"} )
			_bRet := .F.
		ENDIF
		IF M->B1_VLR_COF = 0
			Aviso("COFINS DE PAUTA VAZIO", "Campo COFINS Pauta na pasta Impostos", {"OK"} )
			_bRet := .F.
		ENDIF
		//Alberto - 26/09/12- Chamado 240297.Se o produto tiver PIS COFINS de Pauta exigir o preenchimento do campo B1_TNATREC
		If M->B1_TNATREC = " "
			Aviso("TABELA NATUREZA RECEITA", "Campo 'Tab.Nat.Re' na pasta SPED obrigatorio para produtos com PIS COFINS de Pauta. Esse campo é utilizado na geração do SPED Contribuições."+CHR(13)+CHR(10) +"Utilizar os seguintes códigos:"+CHR(13)+CHR(10) +"-Tabela 4311 codigo 758 para LATA DE ALUMINIO PARA CERVEJA DE MALTE."+CHR(13)+CHR(10) +"-Tabela 4311 codigo 707 para LATA DE ALUMINIO PARA REFRIGERANTES,CERVEJAS SEM ALCOOL OU AGUA", {"OK"} )
			_bRet := .F.
		Endif
	Endif

	/*
	// Luiz Cesar - Chamado 357723 - validacao campos EIC
	IF M->B1_TIPO <> "PA" .AND. M->B1_TIPO<>"PI"

		If alltrim(M->B1_VM_I)=""
			Aviso("Descricao ingles", "Campo 'Descricao Ingles' na pasta Outros. Esse campo é utilizado nas importacoes.", {"OK"} )
			_bRet := .F.
		endif

		If alltrim(M->B1_VM_GI)=""
			Aviso("Descricao LI.", "Campo 'Descricao LI' na pasta Outros. Esse campo é utilizado nas importacoes.", {"OK"} )
			_bRet := .F.
		endif

		If alltrim(M->B1_Vm_P)=""
			Aviso("Descricao Portugues", "Campo 'Descricao Portugues' na pasta Outros. Esse campo é utilizado nas importacoes.", {"OK"} )
			_bRet := .F.
		endif

	Endif
	*/

	//Alex Borges - 16/10/15 - Chamado 332825
	//Passado validação para baixo devido ao projeto Otimização e Melhoria Cadastro de Produto
	//_cFilLata := GetMv("CE_FILLATA")
	//If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata
	//	If SBM->BM_A_TIPO = 'L'
	//		If Empty(M->B1_A_TPEMB)
	//			Aviso("TIPO EMBALAGEM", "O campo 'Tipo Embalag' precisa ser preenchido para latas! (aba Logistica)", {"OK"} )
	//	      	_bRet := .F.
	//		EndIf
	//	EndIf
	//EndIf

	//Luiz Cesar - 17/03/16 - Chamado 342057
	//Passado validação para baixo devido ao projeto Otimização e Melhoria Cadastro de Produto
	//If M->B1_TIPO = "PA" .and.  M->B1_A_VOLUM) = ""
	//	Aviso("VOLUME VAZIO", "Quando Produto Tipo Lata, preencher o campo Volume (aba Comercial)", {"OK"} )
	//	_bRet := .F.
	//Endif

	//André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Qdo definido Tp. Arte Promocional deve ser obrigatorio o preenchimento da Dt. Vigência da Arte
	//Tipo de Arte (B1_A_TPART) - {1 - Promocional ; 2 - Regular}
	If M->B1_TIPO = "PA" .AND. M->B1_A_TPART = "1" .AND. Empty( M->B1_A_DTVIG )
		Aviso("ATENÇÃO - A010TOK", "Quando campo Tipo de Arte definido como 'Promocional', preencher o campo Dt. Vigência Arte (aba Comercial)", {"OK"} )
		_bRet := .F.
	Endif

	//André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Verificar se existem confirmações dos departamentos para liberação do produto e envio de email para os departamentos
	If M->B1_TIPO = "PA" .AND. ( INCLUI .OR. ALTERA ) .AND. SBM->BM_A_TIPO = "L" .AND. _bRet .AND.  GetMV("CE_ETAPA3")

		If Altera
			SB1->B1_A_OKCOM	:= "2"		//---{ 1-Sim, 2-Não}
			SB1->B1_A_FIS	:= "2"		//---{ 1-Sim, 2-Não}
			SB1->B1_A_OKQUA	:= "2"		//---{ 1-Sim, 2-Não}
			SB1->B1_A_OKPRO	:= "2"		//---{ 1-Sim, 2-Não}
			SB1->B1_A_OKLOG	:= "2"		//---{ 1-Sim, 2-Não}
		Else        
  			M->B1_A_OKCOM	:= "2"		//---{ 1-Sim, 2-Não}
			M->B1_A_FIS	    := "2"		//---{ 1-Sim, 2-Não}
			M->B1_A_OKQUA	:= "2"		//---{ 1-Sim, 2-Não}
			M->B1_A_OKPRO	:= "2"		//---{ 1-Sim, 2-Não}
			M->B1_A_OKLOG	:= "2"		//---{ 1-Sim, 2-Não}   
		EndIf
		
		//Validando se o setor do usuario pode alterar os campos
		If ALTERA
			cCopia	:=	" "			// Se for alteração só o Comercial recebe  cópia. Fabio Santos - MRC - 17/01/2017
			If cSetor == cComl
				If  		M->B1_CLASFIS 	<>  SB1->B1_CLASFIS	.OR.	M->B1_ORIGEM	<>	SB1->B1_ORIGEM		;
					.OR.  	M->B1_POSIPI 	<>  SB1->B1_POSIPI 	.OR.	M->B1_A_MEMAX	<>	SB1->B1_A_MEMAX		;
					.OR.  	M->B1_A_VEXTE 	<>  SB1->B1_A_VEXTE	.OR.	M->B1_A_L4EST	<>	SB1->B1_A_L4EST		;
					.OR.  	M->B1_A_PLIMP 	<>  SB1->B1_A_PLIMP	.OR.	M->B1_A_BLANQ	<>	SB1->B1_A_BLANQ		;
					.OR.  	M->B1_A_PVINT 	<>  SB1->B1_A_PVINT	.OR.  	M->B1_CRWESP	<>  SB1->B1_CRWESP		;
					.OR.	M->B1_CVINR 	<>	SB1->B1_CVINR	.OR.  	M->B1_A_QTOPO 	<>  SB1->B1_A_QTOPO		;
					.OR.	M->B1_A_PALET	<>	SB1->B1_A_PALET	.OR.  	M->B1_A_FSEPA 	<>  SB1->B1_A_FSEPA		;
					.OR.	M->B1_A_AFSEP	<>	SB1->B1_A_AFSEP	.OR.  	M->B1_A_PAFIL 	<>  SB1->B1_A_PAFIL		;
					.OR.	M->B1_A_TPEMB	<>	SB1->B1_A_TPEMB	.OR.  	M->B1_CONTA		<>  SB1->B1_CONTA
					MSGALERT( cTexto , cTitulo )
					_bRet	:=	.F.
				Endif
			Elseif cSetor == cFiscal
				If  		M->B1_A_NRART	<>	SB1->B1_A_NRART		.OR.	M->B1_A_TPART	<>	SB1->B1_A_TPART	;
					.OR.  	M->B1_A_VOLUM	<>	SB1->B1_A_VOLUM		.OR.	M->B1_TAMANHO	<>	SB1->B1_TAMANHO	;
					.OR.	M->B1_A_GRCLI	<>	SB1->B1_A_GRCLI		.OR.	M->B1_A_TPBEB	<>	SB1->B1_A_TPBEB	;
					.OR.	M->B1_A_QLPAL	<>	SB1->B1_A_QLPAL		.OR.	M->B1_A_QTFIT	<>	SB1->B1_A_QTFIT	;
					.OR.	M->B1_A_MEMAX	<>	SB1->B1_A_MEMAX		.OR.	M->B1_A_VEXTE	<>	SB1->B1_A_VEXTE	;
					.OR.	M->B1_A_L4EST	<>	SB1->B1_A_L4EST		.OR.	M->B1_A_PLIMP	<>	SB1->B1_A_PLIMP	;
					.OR.	M->B1_A_BLANQ	<>	SB1->B1_A_BLANQ		.OR.	M->B1_A_PVINT	<>	SB1->B1_A_PVINT	;
					.OR.	M->B1_QE		<>	SB1->B1_QE			.OR.	M->B1_CRWESP	<>	SB1->B1_CRWESP	;
					.OR.	M->B1_CVINR		<>	SB1->B1_CVINR		.OR.	M->B1_A_QTOPO	<>	SB1->B1_A_QTOPO	;
					.OR.	M->B1_A_PALET	<>	SB1->B1_A_PALET		.OR.	M->B1_A_FSEPA	<>  SB1->B1_A_FSEPA	;
					.OR.	M->B1_A_AFSEP	<>	SB1->B1_A_AFSEP		.OR.	M->B1_A_PAFIL	<>  SB1->B1_A_PAFIL	;
					.OR.	M->B1_A_TPEMB	<>	SB1->B1_A_TPEMB		.OR.	M->B1_CONTA		<>	SB1->B1_CONTA
					MSGALERT( cTexto , cTitulo )
					_bRet	:=	.F.
				Endif
			Elseif cSetor == cQuali
				/*/Removida validação da Qualidade - Fabio Santos - MRC - 09/01/17
				If   		M->B1_CLASFIS	<>	SB1->B1_CLASFIS		.OR.	M->B1_ORIGEM	<>	SB1->B1_ORIGEM	;
					.OR.	M->B1_POSIPI	<>	SB1->B1_POSIPI		.OR.	M->B1_A_NRART	<>	SB1->B1_A_NRART	;
					.OR.  	M->B1_A_TPART	<>	SB1->B1_A_TPART		.OR.	M->B1_A_VOLUM	<>	SB1->B1_A_VOLUM	;
					.OR.	M->B1_TAMANHO	<>	SB1->B1_TAMANHO		.OR.	M->B1_A_GRCLI	<>	SB1->B1_A_GRCLI	;
					.OR.  	M->B1_A_TPBEB	<>	SB1->B1_A_TPBEB		.OR.	M->B1_A_QLPAL	<>	SB1->B1_A_QLPAL	;
					.OR.	M->B1_QE 		<>  SB1->B1_QE			.OR.	M->B1_CRWESP	<>	SB1->B1_CRWESP	;
					.OR.	M->B1_CVINR		<>  SB1->B1_CVINR		.OR.	M->B1_A_QTOPO	<>	SB1->B1_A_QTOPO	;
					.OR.	M->B1_A_PALET	<>	SB1->B1_A_PALET		.OR.  	M->B1_A_FSEPA	<>	SB1->B1_A_FSEPA	;
					.OR.	M->B1_A_AFSEP	<>	SB1->B1_A_AFSEP		.OR.  	M->B1_A_PAFIL	<>  SB1->B1_A_PAFIL	;
					.OR.	M->B1_A_TPEMB	<>	SB1->B1_A_TPEMB		.OR.  	M->B1_CONTA		<>  SB1->B1_CONTA
					MSGALERT( cTexto , cTitulo )
					_bRet	:=	.F.
				Endif
				/*/
				_bRet	:=	.T.
			Elseif cSetor == cProd
				If   		M->B1_CLASFIS	<>	SB1->B1_CLASFIS		.OR.	M->B1_ORIGEM	<>	SB1->B1_ORIGEM	;
					.OR.	M->B1_POSIPI	<>	SB1->B1_POSIPI		.OR.	M->B1_A_NRART	<>	SB1->B1_A_NRART	;
					.OR.	M->B1_A_TPART	<>	SB1->B1_A_TPART		.OR.	M->B1_A_VOLUM	<>  SB1->B1_A_VOLUM	;
					.OR.	M->B1_TAMANHO	<>	SB1->B1_TAMANHO		.OR.	M->B1_A_GRCLI	<>	SB1->B1_A_GRCLI	;
					.OR.	M->B1_A_TPBEB	<>	SB1->B1_A_TPBEB		.OR.	M->B1_A_QLPAL	<>	SB1->B1_A_QLPAL	;
					.OR. 	M->B1_A_QTFIT	<>	SB1->B1_A_QTFIT		.OR.	M->B1_A_MEMAX	<>	SB1->B1_A_MEMAX	;
					.OR.	M->B1_A_VEXTE	<>	SB1->B1_A_VEXTE		.OR.	M->B1_A_L4EST	<>  SB1->B1_A_L4EST	;
					.OR.	M->B1_A_PLIMP	<>	SB1->B1_A_PLIMP		.OR.	M->B1_A_BLANQ	<>	SB1->B1_A_BLANQ	;
					.OR.	M->B1_A_PVINT	<>	SB1->B1_A_PVINT		.OR.	M->B1_A_QTOPO	<>	SB1->B1_A_QTOPO	;
					.OR.	M->B1_A_PALET	<>	SB1->B1_A_PALET		.OR.	M->B1_QE		<>	SB1->B1_QE		;
					.OR.	M->B1_A_FSEPA	<>	SB1->B1_A_FSEPA		.OR.	M->B1_A_AFSEP	<>	SB1->B1_A_AFSEP	;
					.OR.	M->B1_A_PAFIL	<>	SB1->B1_A_PAFIL		.OR.	M->B1_A_TPEMB	<>	SB1->B1_A_TPEMB	;
					.OR.	M->B1_CONTA		<>  SB1->B1_CONTA
					MSGALERT( cTexto , cTitulo )
					_bRet	:=	.F.
				Endif
			Elseif cSetor == cLogi          
    		    //Sidnei Lima ³02/04/18³ Chamado 375176 - Incluído campos da Aba Comercial
                //Sidnei Lima ³19/04/18³ Chamado 375176 - Inclusão de todos os campos restritos à Logistica, de todas as  Abas.	    
				If         M->B1_AFAMAD <> SB1->B1_AFAMAD           .OR.   M->B1_LOCPAD   <>  SB1->B1_LOCPAD;
                    .OR.   M->B1_DESC   <> SB1->B1_DESC             .OR.   M->B1_DESCING  <>  SB1->B1_DESCING;
                    .OR.   M->B1_TIPO   <> SB1->B1_TIPO             .OR.   M->B1_A_GRCLI	<>	SB1->B1_A_GRCLI;	
				    .OR.   M->B1_GRUPO  <> SB1->B1_GRUPO            .OR.   M->B1_A_VOLUM	<>	SB1->B1_A_VOLUM	;                   
				    .OR.   M->B1_QE	   <> SB1->B1_QE	            .OR.   M->B1_UM       <>  SB1->B1_UM;                        
				    .OR.   M->B1_A_QLPAL <>	SB1->B1_A_QLPAL	        .OR.   M->B1_A_QCPAL   <>  SB1->B1_A_QCPAL; 
				    .OR.   M->B1_TAMANHO 	<>	SB1->B1_TAMANHO     .OR.   M->B1_A_TPBEB 	<>	SB1->B1_A_TPBEB;		  	        
				    .OR.   M->B1_A_NRART	<>	SB1->B1_A_NRART	    .OR.   M->B1_A_TPART 	<>	SB1->B1_A_TPART	;	  	       
				    .OR.   M->B1_A_PRVP    <>  SB1->B1_A_PRVP       .OR.   M->B1_LOCALIZ   <>  SB1->B1_LOCALIZ ;       
				    .OR.   M->B1_A_MEMAX	<>	SB1->B1_A_MEMAX	    .OR.   M->B1_A_VEXTE 	<>	SB1->B1_A_VEXTE ;
				    .OR.   M->B1_A_LTSP<>SB1->B1_A_LTSP  	        .OR.   M->B1_A_PLIMP	<>	SB1->B1_A_PLIMP;
				    .OR.   M->B1_A_BLANQ	<>	SB1->B1_A_BLANQ	    .OR.   M->B1_A_QTFIT	<>	SB1->B1_A_QTFIT;
				    .OR.   M->B1_A_PVINT 	<>	SB1->B1_A_PVINT	    .OR.   M->B1_A_L4EST	<>	SB1->B1_A_L4EST;				     
				    .OR.   M->B1_A_QTF2<>SB1->B1_A_QTF2         	.OR.   M->B1_XCORTAM<>SB1->B1_XCORTAM;
                    .OR.   M->B1_XCORATP<>SB1->B1_XCORATP           .OR.   M->B1_XIDILQ<>SB1->B1_XIDILQ;
                    .OR.   M->B1_ESPECIE<>SB1->B1_ESPECIE           .OR.   M->B1_ORIGEM	<>	SB1->B1_ORIGEM;
				    .OR.   M->B1_CLASFIS	<>	SB1->B1_CLASFIS  	.OR.   M->B1_POSIPI 	<>	SB1->B1_POSIPI;
                    .OR.   M->B1_PICMRET<>SB1->B1_PICMRET           .OR.   M->B1_PICM<>SB1->B1_PICM;
                    .OR.   M->B1_TE<>SB1->B1_TE                     .OR.   M->B1_TS<>SB1->B1_TS  ;
                    .OR.   M->B1_IPI<>SB1->B1_IPI                   .OR.   M->B1_CONTSOC<>SB1->B1_CONTSOC;
                    .OR.   M->B1_FORAEST<>SB1->B1_FORAEST           .OR.   M->B1_ALIQISS<>SB1->B1_ALIQISS;                    
                    .OR.   M->B1_PICMENT<>SB1->B1_PICMENT           .OR.   M->B1_GRTRIB<>SB1->B1_GRTRIB;                     
                    .OR.   M->B1_IRRF<>SB1->B1_IRRF                 .OR.   M->B1_CODISS<>SB1->B1_CODISS;
					.OR.   M->B1_IMPZFRC<>SB1->B1_IMPZFRC    		.OR.   M->B1_CTA_ICM<>SB1->B1_CTA_ICM ;
					.OR.   M->B1_CTA_PIS<>SB1->B1_CTA_PIS			.OR.   M->B1_VLR_IPI<>SB1->B1_VLR_IPI;
					.OR.   M->B1_RETINSS<>SB1->B1_RETINSS    		.OR.   M->B1_INSS<>SB1->B1_INSS;
					.OR.   M->B1_PCOFINS<>SB1->B1_PCOFINS			.OR.   M->B1_PCSLL<>SB1->B1_PCSLL;
					.OR.   M->B1_PPIS<>SB1->B1_PPIS					.OR.   M->B1_REDINSS<>SB1->B1_REDINSS;
					.OR.   M->B1_REDIRRF<>SB1->B1_REDIRRF			.OR.   M->B1_TAB_IPI<>SB1->B1_TAB_IPI;
					.OR.   M->B1_VLR_ICM<>SB1->B1_VLR_ICM			.OR.   M->B1_REDPIS<>SB1->B1_REDPIS;
					.OR.   M->B1_REDCOF<>SB1->B1_REDCOF				.OR.   M->B1_CLASSE<>SB1->B1_CLASSE;
					.OR.   M->B1_PIS<>SB1->B1_PIS   				.OR.   M->B1_COFINS<>SB1->B1_COFINS;
					.OR.   M->B1_CSLL<>SB1->B1_CSLL					.OR.   M->B1_FRETISS<>SB1->B1_FRETISS;
					.OR.   M->B1_INT_ICM<>SB1->B1_INT_ICM			.OR.   M->B1_CNAE<>SB1->B1_CNAE;  
					.OR.   M->B1_RETOPER<>SB1->B1_RETOPER			.OR.   M->B1_CALCFET<>SB1->B1_CALCFET;
					.OR.   M->B1_PAUTFET<>SB1->B1_PAUTFET			.OR.   M->B1_A_DCRE<>SB1->B1_A_DCRE;        
					.OR.   M->B1_A_CTP<>SB1->B1_A_CTP				.OR.   M->B1_A_PISCR<>SB1->B1_A_PISCR;
					.OR.   M->B1_A_CRED<>SB1->B1_A_CRED				.OR.   M->B1_VLR_PIS<>SB1->B1_VLR_PIS;
					.OR.   M->B1_FETHAB<>SB1->B1_FETHAB				.OR.   M->B1_PRFDSUL<>SB1->B1_PRFDSUL;
					.OR.   M->B1_VLR_COF<>SB1->B1_VLR_COF   		.OR.   M->B1_FECP<>SB1->B1_FECP;
					.OR.   M->B1_AFETHAB<>SB1->B1_AFETHAB			.OR.   M->B1_PMACNUT<>SB1->B1_PMACNUT;
					.OR.   M->B1_PMICNUT<>SB1->B1_PMICNUT			.OR.   M->B1_ALFECOP<>SB1->B1_ALFECOP;
					.OR.   M->B1_ALFECST<>SB1->B1_ALFECST			.OR.   M->B1_FECOP<>SB1->B1_FECOP;
					.OR.   M->B1_ESCRIPI<>SB1->B1_ESCRIPI   		.OR.   M->B1_RICM65<>SB1->B1_RICM65;
					.OR.   M->B1_CRICMS<>SB1->B1_CRICMS  			.OR.   M->B1_TRIBMUN<>SB1->B1_TRIBMUN;
					.OR.   M->B1_CRDPRES<>SB1->B1_CRDPRES			.OR.   M->B1_AFACS<>SB1->B1_AFACS;
					.OR.   M->B1_AFABOV<>SB1->B1_AFABOV				.OR.   M->B1_TFETHAB<>SB1->B1_TFETHAB;
					.OR.   M->B1_IVAAJU<>SB1->B1_IVAAJU				.OR.   M->B1_FUSTF<>SB1->B1_FUSTF;
					.OR.   M->B1_REGRISS<>SB1->B1_REGRISS			.OR.   M->B1_PRINCMG<>SB1->B1_PRINCMG;
					.OR.   M->B1_CFEM<>SB1->B1_CFEM 				.OR.   M->B1_CFEMS<>SB1->B1_CFEMS;
					.OR.   M->B1_CFEMA<>SB1->B1_CFEMA				.OR.   M->B1_ALFUMAC<>SB1->B1_ALFUMAC;
					.OR.   M->B1_TNATREC<>SB1->B1_TNATREC			.OR.   M->B1_PRN944I<>SB1->B1_PRN944I;
					.OR.   M->B1_FECPBA<>SB1->B1_FECPBA				.OR.   M->B1_DIFCNAE<>SB1->B1_DIFCNAE;
					.OR.   M->B1_DESBSE3<>SB1->B1_DESBSE3			.OR.   M->B1_BASE3<>SB1->B1_BASE3;
					.OR.   M->B1_VLCIF<>SB1->B1_VLCIF				.OR.   M->B1_CRICMST<>SB1->B1_CRICMST;
					.OR.   M->B1_REGESIM<>SB1->B1_REGESIM			.OR.   M->B1_ALFECRN<>SB1->B1_ALFECRN;
					.OR.   M->B1_GRPCST<>SB1->B1_GRPCST				.OR.   M->B1_CEST<>SB1->B1_CEST;                 
					.OR.   M->B1_APROPRI<>SB1->B1_APROPRI			.OR.   M->B1_CONTA 	<>	SB1->B1_CONTA;															  
					.OR.   M->B1_CTA_VAR<>SB1->B1_CTA_VAR			.OR.   M->B1_CTA_VEN<>SB1->B1_CTA_VEN;
					.OR.   M->B1_CTA_ITC<>SB1->B1_CTA_ITC   		.OR.   M->B1_A_TPBLK<>SB1->B1_A_TPBLK;
					.OR.   M->B1_ESTFOR<>SB1->B1_ESTFOR				.OR.   M->B1_EMIN<>SB1->B1_EMIN;
					.OR.   M->B1_ESTSEG<>SB1->B1_ESTSEG				.OR.   M->B1_FORPRZ<>SB1->B1_FORPRZ;
					.OR.   M->B1_PE<>SB1->B1_PE     				.OR.   M->B1_TIPE<>SB1->B1_TIPE;
					.OR.   M->B1_LE<>SB1->B1_LE  					.OR.   M->B1_LM<>SB1->B1_LM;
					.OR.   M->B1_TOLER<>SB1->B1_TOLER				.OR.   M->B1_TIPODEC<>SB1->B1_TIPODEC;
					.OR.   M->B1_PRVALID<>SB1->B1_PRVALID			.OR.   M->B1_EMAX<>SB1->B1_EMAX;
					.OR.   M->B1_PRATEL<>SB1->B1_PRATEL				.OR.   M->B1_CVINR<>	SB1->B1_CVINR;                                  
					.OR.   M->B1_SEGUM<>SB1->B1_SEGUM				.OR.   M->B1_LOJPROC<>SB1->B1_LOJPROC;
					.OR.   M->B1_UCOM<>SB1->B1_UCOM					.OR.   M->B1_TIPCONV<>SB1->B1_TIPCONV;
					.OR.   M->B1_DATREF<>SB1->B1_DATREF				.OR.   M->B1_UREV<>SB1->B1_UREV;
					.OR.   M->B1_FAMILIA<>SB1->B1_FAMILIA			.OR.   M->B1_CONV<>SB1->B1_CONV;
					.OR.   M->B1_PESO<>SB1->B1_PESO					.OR.   M->B1_PROC<>SB1->B1_PROC;
					.OR.   M->B1_PRV1<>SB1->B1_PRV1					.OR.   M->B1_FANTASM<>SB1->B1_FANTASM;
					.OR.   M->B1_CONINI<>SB1->B1_CONINI				.OR.   M->B1_UPRC<>SB1->B1_UPRC;
					.OR.   M->B1_CUSTD<>SB1->B1_CUSTD				.OR.   M->B1_CONTRAT<>SB1->B1_CONTRAT;
					.OR.   M->B1_FORMLOT<>SB1->B1_FORMLOT			.OR.   M->B1_RASTRO<>SB1->B1_RASTRO;
					.OR.   M->B1_COMIS<>SB1->B1_COMIS				.OR.   M->B1_PERINV<>SB1->B1_PERINV;
					.OR.   M->B1_NOTAMIN<>SB1->B1_NOTAMIN			.OR.   M->B1_FABRIC<>SB1->B1_FABRIC;
					.OR.   M->B1_CODOBS<>SB1->B1_CODOBS				.OR.   M->B1_PESOBR<>SB1->B1_PESOBR;
					.OR.   M->B1_IMPORT<>SB1->B1_IMPORT				.OR.   M->B1_TIPOCQ<>SB1->B1_TIPOCQ;
					.OR.   M->B1_SOLICIT<>SB1->B1_SOLICIT			.OR.   M->B1_GRUPCOM<>SB1->B1_GRUPCOM;
					.OR.   M->B1_NUMCQPR<>SB1->B1_NUMCQPR   		.OR.   M->B1_DATASUB<>SB1->B1_DATASUB;
					.OR.   M->B1_REVATU<>SB1->B1_REVATU				.OR.   M->B1_CRWESP 	<>	SB1->B1_CRWESP;
					.OR.   M->B1_IN59<>SB1->B1_IN59					.OR.   M->B1_CRWCRIT<>SB1->B1_CRWCRIT;
					.OR.   M->B1_CRWOBSO<>SB1->B1_CRWOBSO			.OR.   M->B1_CONVDNF<>SB1->B1_CONVDNF;
					.OR.   M->B1_CLASSVE<>SB1->B1_CLASSVE			.OR.   M->B1_QTDSER<>SB1->B1_QTDSER;                  
					.OR.   M->B1_FLAGSUG<>SB1->B1_FLAGSUG			.OR.   M->B1_ITEMCC<>SB1->B1_ITEMCC;
					.OR.   M->B1_MCUSTD<>SB1->B1_MCUSTD				.OR.   M->B1_CLVL<>SB1->B1_CLVL;
					.OR.   M->B1_LOTVEN<>SB1->B1_LOTVEN				.OR.   M->B1_BI<>SB1->B1_BI;
					.OR.   M->B1_UCALSTD<>SB1->B1_UCALSTD			.OR.   M->B1_CPOTENC<>SB1->B1_CPOTENC;
					.OR.   M->B1_POTENCI<>SB1->B1_POTENCI			.OR.   M->B1_USAFEFO<>SB1->B1_USAFEFO;
					.OR.   M->B1_CODRET<>SB1->B1_CODRET				.OR.   M->B1_AGREGCU<>SB1->B1_AGREGCU;
					.OR.   M->B1_FRACPER<>SB1->B1_FRACPER			.OR.   M->B1_GCCUSTO<>SB1->B1_GCCUSTO;
					.OR.   M->B1_CCCUSTO<>SB1->B1_CCCUSTO			.OR.   M->B1_GENERIC<>SB1->B1_GENERIC;
					.OR.   M->B1_DESPIMP<>SB1->B1_DESPIMP			.OR.   M->B1_SELOEN<>SB1->B1_SELOEN;
					.OR.   M->B1_CODANT<>SB1->B1_CODANT				.OR.   M->B1_TPREG<>SB1->B1_TPREG;
					.OR.   M->B1_PARCEI<>SB1->B1_PARCEI				.OR.   M->B1_CODQAD<>SB1->B1_CODQAD;
					.OR.   M->B1_RPRODEP<>SB1->B1_RPRODEP			.OR.   M->B1_VIGENC<>SB1->B1_VIGENC;
					.OR.   M->B1_DTCORTE<>SB1->B1_DTCORTE   		.OR.   M->B1_REFBAS<>SB1->B1_REFBAS;
					.OR.   M->B1_VEREAN<>SB1->B1_VEREAN				.OR.   M->B1_PR43080<>SB1->B1_PR43080;
					.OR.   M->B1_PRDORI<>SB1->B1_PRDORI  			.OR.   M->B1_TPPROD<>SB1->B1_TPPROD;
					.OR.   M->B1_CHASSI<>SB1->B1_CHASSI				.OR.   M->B1_PESBRU<>SB1->B1_PESBRU;
					.OR.   M->B1_CODPROC<>SB1->B1_CODPROC			.OR.   M->B1_MARKUP<>SB1->B1_MARKUP;   
					.OR.   M->B1_VALEPRE<>SB1->B1_VALEPRE			.OR.   M->B1_TIPOBN<>SB1->B1_TIPOBN;
					.OR.   M->B1_GARANT<>SB1->B1_GARANT				.OR.   M->B1_PERGART<>SB1->B1_PERGART;
					.OR.   M->B1_AJUDIF<>SB1->B1_AJUDIF				.OR.   M->B1_RSATIVO<>SB1->B1_RSATIVO;
					.OR.   M->B1_TPDP<>SB1->B1_TPDP 				.OR.   M->B1_MEPLES<>SB1->B1_MEPLES;
					.OR.   M->B1_A_SCRAP<>SB1->B1_A_SCRAP			.OR.   M->B1_PORCPRL<>SB1->B1_PORCPRL;
					.OR.   M->B1_GRPTI<>SB1->B1_GRPTI				.OR.   M->B1_XTPOPER<>SB1->B1_XTPOPER;
					.OR.   M->B1_AFASEMT<>SB1->B1_AFASEMT			.OR.   M->B1_AIMAMT<>SB1->B1_AIMAMT;
					.OR.   M->B1_PAFMD5<>SB1->B1_PAFMD5				.OR.   M->B1_IMPNCM <> SB1->B1_IMPNCM;
					.OR.   M->B1_AFUNDES <> SB1->B1_AFUNDES
					//Fim - Sidnei Lima
                
					MSGALERT( cTexto , cTitulo )
					_bRet	:=	.F.
				Endif
			Elseif cSetor == cControl
				If  		M->B1_CLASFIS	<>	SB1->B1_CLASFIS		.OR.	M->B1_ORIGEM	<>	SB1->B1_ORIGEM	;
					.OR.	M->B1_POSIPI	<>	SB1->B1_POSIPI		.OR.	M->B1_A_TPLAT	<>	SB1->B1_A_TPLAT	;
					.OR.	M->B1_A_NRART	<>	SB1->B1_A_NRART		.OR.	M->B1_A_TPART	<>	SB1->B1_A_TPART	;
					.OR.	M->B1_A_VOLUM	<>	SB1->B1_A_VOLUM		.OR.	M->B1_TAMANHO	<>	SB1->B1_TAMANHO	;
					.OR.	M->B1_A_GRCLI	<>	SB1->B1_A_GRCLI		.OR.	M->B1_A_TPBEB	<>	SB1->B1_A_TPBEB	;
					.OR.  	M->B1_A_QLPAL	<>	SB1->B1_A_QLPAL		.OR.	M->B1_A_QTFIT	<>	SB1->B1_A_QTFIT	;
					.OR.	M->B1_A_MEMAX	<>	SB1->B1_A_MEMAX		.OR.	M->B1_A_VEXTE	<>	SB1->B1_A_VEXTE	;
					.OR.	M->B1_A_L4EST	<>	SB1->B1_A_L4EST		.OR.	M->B1_A_PLIMP	<>	SB1->B1_A_PLIMP	;
					.OR.	M->B1_A_BLANQ	<>	SB1->B1_A_BLANQ		.OR.	M->B1_A_PVINT	<>	SB1->B1_A_PVINT	;
					.OR.	M->B1_QE		<>	SB1->B1_QE			.OR.	M->B1_CRWESP	<>	SB1->B1_CRWESP	;
					.OR.	M->B1_CVINR		<>	SB1->B1_CVINR		.OR.	M->B1_A_QTOPO	<>	SB1->B1_A_QTOPO	;
					.OR.	M->B1_A_PALET	<>	SB1->B1_A_PALET		.OR.	M->B1_A_FSEPA	<>	SB1->B1_A_FSEPA	;
					.OR.	M->B1_A_AFSEP	<>	SB1->B1_A_AFSEP		.OR.	M->B1_A_PAFIL	<>	SB1->B1_A_PAFIL	;
					.OR.	M->B1_A_TPEMB	<>	SB1->B1_A_TPEMB
					MSGALERT( cTexto , cTitulo )
					_bRet	:=	.F.
				Endif
			Else
				MSGALERT( cTexto3 , cTitulo )
				_bRet	:=	.F.
			Endif

		Else

			//SE FOR INCLUSAO
			If cSetor == cComl
				If 		!Empty(M->B1_CLASFIS)	.OR.	!Empty(M->B1_ORIGEM)	;
				.OR.  	!Empty(M->B1_POSIPI)	.OR.	!Empty(M->B1_A_MEMAX)	;
				.OR.  	!Empty(M->B1_A_VEXTE)	.OR.	!Empty(M->B1_A_L4EST)	;
				.OR.  	!Empty(M->B1_A_PLIMP)	.OR.	!Empty(M->B1_A_BLANQ)	;
				.OR.  	!Empty(M->B1_A_PVINT)	.OR.  	!Empty(M->B1_CRWESP)	;
				.OR.	!Empty(M->B1_CVINR)		.OR.  	!Empty(M->B1_A_QTOPO)	;
				.OR.	!Empty(M->B1_A_PALET)	.OR.  	!Empty(M->B1_A_FSEPA)	;
				.OR.	!Empty(M->B1_A_AFSEP)	.OR.  	!Empty(M->B1_A_PAFIL) 	;
				.OR.	!Empty(M->B1_A_TPEMB)	.OR.  	!Empty(M->B1_CONTA)
					MSGALERT( cTexto2 , cTitulo )
					_bRet	:=	.F.
				Endif
			Elseif cSetor == cFiscal
				If 		!Empty(M->B1_A_NRART)	.OR.	!Empty(M->B1_A_TPART)	;
				.OR.  	!Empty(M->B1_A_VOLUM)	.OR.	!Empty(M->B1_TAMANHO)	;
				.OR.	!Empty(M->B1_A_GRCLI)	.OR.	!Empty(M->B1_A_TPBEB)	;
				.OR.	!Empty(M->B1_A_QLPAL)	.OR.	!Empty(M->B1_A_QTFIT)	;
				.OR.	!Empty(M->B1_A_MEMAX)	.OR.	!Empty(M->B1_A_VEXTE)	;
				.OR.	!Empty(M->B1_A_L4EST)	.OR.	!Empty(M->B1_A_PLIMP)	;
				.OR.	!Empty(M->B1_A_BLANQ)	.OR.	!Empty(M->B1_A_PVINT)	;
				.OR.	!Empty(M->B1_QE)		.OR.	!Empty(M->B1_CRWESP)	;
				.OR.	!Empty(M->B1_CVINR)		.OR.	!Empty(M->B1_A_QTOPO)	;
				.OR.	!Empty(M->B1_A_PALET)	.OR.	!Empty(M->B1_A_FSEPA)	;
				.OR.	!Empty(M->B1_A_AFSEP)	.OR.	!Empty(M->B1_A_PAFIL)	;
				.OR.	!Empty(M->B1_A_TPEMB)	.OR.	!Empty(M->B1_CONTA)
					MSGALERT( cTexto2 , cTitulo )
					_bRet	:=	.F.
				Endif
			Elseif cSetor == cQuali
				/*/Removida validação da Qualidade - Fabio Santos - MRC - 09/01/17
				If   	!Empty(M->B1_CLASFIS)	.OR.	!Empty(M->B1_ORIGEM)	;
				.OR.	!Empty(M->B1_POSIPI)	.OR.	!Empty(M->B1_A_NRART)	;
				.OR.  	!Empty(M->B1_A_TPART)	.OR.	!Empty(M->B1_A_VOLUM)	;
				.OR.	!Empty(M->B1_TAMANHO)	.OR.	!Empty(M->B1_A_GRCLI)	;
				.OR.  	!Empty(M->B1_A_TPBEB)	.OR.	!Empty(M->B1_A_QLPAL)	;
				.OR.	!Empty(M->B1_A_QTFIT)	.OR.	!Empty(M->B1_QE)		;
				.OR.	!Empty(M->B1_CRWESP)	.OR.	!Empty(M->B1_CVINR)		;
				.OR.	!Empty(M->B1_A_QTOPO)	.OR.	!Empty(M->B1_A_PALET)	;
				.OR.  	!Empty(M->B1_A_FSEPA)	.OR.	!Empty(M->B1_A_AFSEP)	;
				.OR.  	!Empty(M->B1_A_PAFIL)	.OR.	!Empty(M->B1_A_TPEMB)	;
				.OR.  	!Empty(M->B1_CONTA)
					MSGALERT( cTexto2 , cTitulo )
					_bRet	:=	.F.
				Endif
				/*/
				_bRet	:=	.T.
			Elseif cSetor == cProd
				If   	!Empty(M->B1_CLASFIS)	.OR.	!Empty(M->B1_ORIGEM)	;
				.OR.	!Empty(M->B1_POSIPI)	.OR.	!Empty(M->B1_A_NRART)	;
				.OR.	!Empty(M->B1_A_TPART)	.OR.	!Empty(M->B1_A_VOLUM)	;
				.OR.	!Empty(M->B1_TAMANHO)	.OR.	!Empty(M->B1_A_GRCLI)	;
				.OR.	!Empty(M->B1_A_TPBEB)	.OR.	!Empty(M->B1_A_QLPAL)	;
				.OR. 	!Empty(M->B1_A_QTFIT)	.OR.	!Empty(M->B1_A_MEMAX) 	;
				.OR.	!Empty(M->B1_A_VEXTE)	.OR.	!Empty(M->B1_A_L4EST)	;
				.OR.	!Empty(M->B1_A_PLIMP)	.OR.	!Empty(M->B1_A_BLANQ)	;
				.OR.	!Empty(M->B1_A_PVINT)	.OR.	!Empty(M->B1_A_QTOPO)	;
				.OR.	!Empty(M->B1_A_PALET)	.OR.	!Empty(M->B1_QE)	 	;
				.OR.	!Empty(M->B1_A_FSEPA)	.OR.	!Empty(M->B1_A_AFSEP) 	;
				.OR.	!Empty(M->B1_A_PAFIL)	.OR.	!Empty(M->B1_A_TPEMB)	;
				.OR.	!Empty(M->B1_CONTA)
					MSGALERT( cTexto2 , cTitulo )
					_bRet	:=	.F.
				Endif
			Elseif cSetor == cLogi
				If  	!Empty(M->B1_CLASFIS)	.OR.	!Empty(M->B1_ORIGEM)	;
				.OR.  	!Empty(M->B1_POSIPI)	.OR.  	!Empty(M->B1_A_NRART)	;
				.OR.  	!Empty(M->B1_A_TPART)	.OR.  	!Empty(M->B1_A_VOLUM)	;
				.OR.  	!Empty(M->B1_TAMANHO)	.OR.  	!Empty(M->B1_A_GRCLI)	;
				.OR.  	!Empty(M->B1_A_TPBEB)	.OR.  	!Empty(M->B1_A_QLPAL)	;
				.OR. 	!Empty(M->B1_A_QTFIT)	.OR.  	!Empty(M->B1_A_MEMAX)	;
				.OR.  	!Empty(M->B1_A_VEXTE)	.OR.	!Empty(M->B1_A_L4EST)	;
				.OR.  	!Empty(M->B1_A_PLIMP)	.OR.	!Empty(M->B1_A_BLANQ)	;
				.OR.  	!Empty(M->B1_A_PVINT)	.OR.  	!Empty(M->B1_QE)	 	;
				.OR.  	!Empty(M->B1_CRWESP)	.OR.  	!Empty(M->B1_CVINR)		;
				.OR.  	!Empty(M->B1_CONTA)
					MSGALERT( cTexto2 , cTitulo )
					_bRet	:=	.F.
				Endif
			Elseif cSetor == cControl
				If  	!Empty(M->B1_CLASFIS)	.OR.	!Empty(M->B1_ORIGEM)	;
				.OR.	!Empty(M->B1_POSIPI)	.OR.	!Empty(M->B1_A_TPLAT)	;
				.OR.	!Empty(M->B1_A_NRART)	.OR.	!Empty(M->B1_A_TPART)	;
				.OR.	!Empty(M->B1_A_VOLUM)	.OR.	!Empty(M->B1_TAMANHO)	;
				.OR.	!Empty(M->B1_A_GRCLI)	.OR.	!Empty(M->B1_A_TPBEB)	;
				.OR.  	!Empty(M->B1_A_QLPAL)	.OR.	!Empty(M->B1_A_QTFIT)	;
				.OR.	!Empty(M->B1_A_MEMAX)	.OR.	!Empty(M->B1_A_VEXTE)	;
				.OR.	!Empty(M->B1_A_L4EST)	.OR.	!Empty(M->B1_A_PLIMP)	;
				.OR.	!Empty(M->B1_A_BLANQ)	.OR.	!Empty(M->B1_A_PVINT)	;
				.OR.	!Empty(M->B1_QE)		.OR.	!Empty(M->B1_CRWESP)	;
				.OR.	!Empty(M->B1_CVINR)		.OR.	!Empty(M->B1_A_QTOPO)	;
				.OR.	!Empty(M->B1_A_PALET)	.OR.	!Empty(M->B1_A_FSEPA)	;
				.OR.	!Empty(M->B1_A_AFSEP)	.OR.	!Empty(M->B1_A_PAFIL)	;
				.OR.	!Empty(M->B1_A_TPEMB)
					MSGALERT( cTexto2 , cTitulo )
					_bRet	:=	.F.
				Endif
			Else
				MSGALERT( cTexto3 , cTitulo )
				_bRet	:=	.F.
			Endif
		Endif
		//---validação dos campos - comercial
		If !Empty( M->B1_A_QCPAL ) .AND. !Empty( M->B1_QE ) .AND. !Empty( M->B1_A_TPART ) .AND. !Empty( M->B1_A_VOLUM ) .AND. !Empty( M->B1_TAMANHO ) .AND. !Empty( M->B1_A_GRCLI ) .AND. !Empty( M->B1_A_TPBEB ) .AND. !Empty( M->B1_A_QLPAL )
			If Altera
				SB1->B1_A_OKCOM := "1"
			Else
				M->B1_A_OKCOM := "1"
			EndIf
		Endif

		//---validação dos campos - fiscal
		If !Empty( M->B1_CLASFIS ) .AND. !Empty( M->B1_ORIGEM ) .AND. !Empty( M->B1_POSIPI )
	 		If Altera
		 		SB1->B1_A_FIS := "1"
		 	Else
				M->B1_A_FIS := "1"
		 	EndIf
		Endif

		//---validação dos campos - qualidade
		If !Empty( M->B1_A_MEMAX ) .AND. !Empty( M->B1_A_VEXTE ) .AND. !Empty( M->B1_A_L4EST ) .AND. !Empty( M->B1_A_PLIMP )	.AND. !Empty( M->B1_A_BLANQ ) .AND. !Empty( M->B1_A_PVINT )
			If Altera
				SB1->B1_A_OKQUA := "1"
			Else
				M->B1_A_OKQUA := "1"
			EndIf
		Endif

		//---validação dos campos - producao
		If !Empty( M->B1_QE ) //.AND. !Empty( M->B1_CRWESP ) .AND. !Empty( M->B1_CVINR )
			If Altera
				SB1->B1_A_OKPRO := "1"
			Else
				M->B1_A_OKPRO := "1"
			EndIf
		Endif

		//---validação dos campos - logistica
		If !Empty( M->B1_A_QTOPO ) .AND. !Empty( M->B1_A_PALET ) .AND. !Empty( M->B1_A_FSEPA ) .AND. !Empty( M->B1_A_PAFIL ) .AND. !Empty( M->B1_A_TPEMB ) //.AND. !Empty( M->B1_A_AFSEP )
			If Altera
				SB1->B1_A_OKLOG := "1"
			Else
				M->B1_A_OKLOG := "1"			
			EndIf
		Endif

		//---validação dos campos - controladoria
		If !Empty( M->B1_CONTA )
			If Altera
				SB1->B1_A_OKCON := "1"
			Else
				M->B1_A_OKCON := "1"
			EndIf
		Endif

		//---verificando se todas as areas confirmaram o preenchimento, e caso OK libera produto para utilizacao
		If M->B1_A_OKCOM = "1" .AND. M->B1_A_FIS = "1" .AND. M->B1_A_OKPRO = "1" .AND. M->B1_A_OKLOG = "1" .AND. M->B1_A_OKCON = "1"
			If Altera
				SB1->B1_A_PEND := "Valido"
			Else
			    M->B1_A_PEND := "Valido"
			EndIf
		Else
			If Altera
				SB1->B1_A_PEND := "Pendente"
			Else
				M->B1_A_PEND := "Pendente"
			EndIf
		Endif

		//---montando workflow para envio de email somente na inclusão
		//---André (MRC) - 21/03/2016
		//Chamado: 361896 - Ajuste na condição do envio de e-mail quando alterado um produto
		If _bRet
			fMontaHtml()
			U_fSendEMail( cDestino, cCopia, cAssunto, cMensagem, cFile, lDisplay )
		Endif

	ElseIf M->B1_TIPO != "PA"

		If Empty( M->B1_CONTA ) .AND. Empty( M->B1_ORIGEM ) .AND. Empty( M->B1_POSIPI ) .AND. Empty( M->B1_QE ) .AND. Empty( M->B1_CRWESP ) .AND. Empty( M->B1_A_TPEMB )

			Aviso("ATENÇÃO - A010TOK", "Necessário preencher Conta Contábil, Origem, NCM, Qtd Embalagem e Tp Embalagem", {"OK"} )
			_bRet := .F.

		Endif

		//Andre (MRC) - Chamado : 358165
		//Descric : Adicionado regra de validação da tabela SB5 conforme Obrigação Fiscal DIA (MANAUS)
		If lCopia .AND. FwCodFil() == "01"
			If Altera
				SB5->B5_CODTRAM	:= SPACE( 04 )
			Else
			    M->B5_CODTRAM	:= SPACE( 04 )
			EndIf
			lCopia			:= .F.
		Endif

		If Altera 
			SB5->B5_CODTRAM := StrTran( SB5->B5_CODTRAM, ".", " " )
        Else
        	M->B5_CODTRAM := StrTran( M->B5_CODTRAM, ".", " " )
        EndIf


		//Andre (MRC) - Chamado : 358165
		//Descric : Adicionado regra de validação da tabela SB5 conforme Obrigação Fiscal DIA (MANAUS)
		If M->B1_TIPO $ GetMV("CE_TPDIA") .AND. FwCodFil() == "01" .AND. Empty( M->B5_CODTRAM )

			MsgInfo("Necessário preencher campo : Cod.Trib.AM, da Aba OUTROS do Complemento de Produtopara completar o cadastro"	+ CRLF+CRLF + ;
					"Maior detalhe, acionar Area Fiscal", "ATENÇÃO - A010TOK")

			MsgInfo("Verificar se os campos : Mult.AM.Ou, Mult.AM.SE, Mult.ZF.Ou, Mult.ZF.SE, Mult.AM.4%, "							+ CRLF+CRLF + ;
					"Mult.ZF.4% da Aba OUTROS do Complemento de Produto deve ou não ser preenchido" 								+ CRLF+CRLF + ;
					"Maior detalhe, acionar Area Fiscal", "ATENÇÃO - A010TOK")

			_bRet := .F.

		Endif

	Endif              
	
	// Eduardo Souza - Correções para o P12   
	RESTAREA(aAreaAnt) 

Return( _bRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fMontaHtml³ Autor ³ Andre MRC            ³ Data ³ 08.08.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao criar estrutura do html                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³André MRC   ³08/08/16³ Chamado 353522, Projeto A020/15                 ³±±
±±³            ³        ³ Criação da estrutura do html                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fMontaHtml()

	cMensagem := '<html>'
	cMensagem += '<head>'
	cMensagem += '<meta http-equiv="Content-Type"'
	cMensagem += 'content="text/html; charset=iso-8859-1">'
	cMensagem += '<meta name="GENERATOR" content="Microsoft FrontPage Express 2.0">'
	cMensagem += '<title>Cadastro de Produto Acabado</title>'
	cMensagem += '</head>'
	cMensagem += '<body bgcolor="#FFFFFF">'
	cMensagem += '<img src="http://www.crownembalagens.com.br/imagens/logo.png">'
	cMensagem += '<form action="mailto:%WFMailTo%" method="POST" name="FormCadPro">'
	cMensagem += '    <h2 align="left"><font color="#006600" face="Verdana"><b>Cadastro de Produto Acabado</b></font></h2>'
	cMensagem += '    <table border="1" width="950">'
	cMensagem += '        <tr>'
	cMensagem += '			<td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Emp/Filial</b></font></td>'
	cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Código</b></font></td>'
	cMensagem += '            <td width="400" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Descrição</b></font></td>'
	cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Tipo</b></font></td>'
	cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Grupo de Cliente</b></font></td>'
	cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Tipo de Bebida</b></font></td>'
	cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Comercial</b></font></td>
	cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Fiscal</b></font></td>
	//cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Qualidade</b></font></td>
	cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Produção</b></font></td>
	cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Logística</b></font></td>
	cMensagem += '            <td width="50" bgcolor="#CCCCCC"><font size="2"  face="Verdana"><b>Controladoria</b></font></td>
	cMensagem += '        </tr>'
	cMensagem += '        <tr>'
	cMensagem += '            <td width="50"><font size="2" face="Arial">'+SM0->M0_FILIAL+'</font></td>'
	cMensagem += '            <td width="100"><font size="2" face="Arial">'+M->B1_COD+'</font></td>'
	cMensagem += '            <td width="400"><font size="2" face="Arial">'+M->B1_DESC+'</font></td>'
	cMensagem += '            <td width="50"><font size="2" face="Arialy">'+M->B1_TIPO+'</font></td>'
	cMensagem += '            <td width="50"><font size="2" face="Arial">'+GetAdvFVal("ACY", "ACY_DESCRI", xFilial("ACY") + M->B1_A_GRCLI, 1, "" )+'</font></td>'
	cMensagem += '            <td width="50"><font size="2" face="Arial">'+GetAdvFVal("PBU", "PBU_A_DESP", xFilial("PBU") + M->B1_A_TPBEB, 1, "" )+'</font></td>'
	cMensagem += '            <td width="50"><font size="2" face="Arial">'+IF(M->B1_A_OKCOM = "1","Preenchido","Aguardando Preenchimento")+'</font></td>
	cMensagem += '            <td width="50"><font size="2" face="Arial">'+IF(M->B1_A_FIS = "1","Preenchido","Aguardando Preenchimento")+'</font></td>
	//cMensagem += '            <td width="50"><font size="2" face="Arial">'+IF(M->B1_A_OKQUA = "1","Preenchido","Aguardando Preenchimento")+'</font></td>
	cMensagem += '            <td width="50"><font size="2" face="Arial">'+IF(M->B1_A_OKPRO = "1","Preenchido","Aguardando Preenchimento")+'</font></td>
	cMensagem += '            <td width="50"><font size="2" face="Arial">'+IF(M->B1_A_OKLOG = "1","Preenchido","Aguardando Preenchimento")+'</font></td>
	cMensagem += '            <td width="50"><font size="2" face="Arial">'+IF(M->B1_A_OKCON = "1","Preenchido","Aguardando Preenchimento")+'</font></td>
	cMensagem += '		</tr>'
	cMensagem += '    </table>'
	cMensagem += '</form>'
	cMensagem += '<br><b><i> Até que o produto esteja com seus campos preenchidos, o mesmo ficará bloqueado para uso </b></I>'
	cMensagem += '</p>'
	cMensagem += '<br><b><i> Os responsáveis pelos Departamentos Comercial, Fiscal, Qualidade, Produção, Logística e Controladoria devem proceder com a atualização </b></I>'
	cMensagem += '<br><b><i> para que o produto possa ser disponibilizado a produção. </b></I>'
	cMensagem += '</p>'
	cMensagem += '</p>'
	cMensagem += '<br><b><i> Esse é um e-mail gerado automaticamente pelo sistema, favor não responder. </b></I>'
	cMensagem += '</body>'
	cMensagem += '</html>'
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fSendEMail³ Autor ³ Andre MRC            ³ Data ³ 08.08.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para envio de mensagem por email                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³André MRC   ³08/08/16³ Chamado 353522, Projeto A020/15                 ³±±
±±³            ³        ³ Criado validação para envio de email e bloqueio ³±±
±±³            ³        ³ de produto enquando departamento  não preencher ³±±
±±³            ³        ³ todos os campos necessário de validação         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fSendEMail(cRecebe, cCopia, cAssunto, cMensagem, cFile, lDisplay)
	/*/
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±³Observacao³ cRecebe     e-mail do destinatario (usar , para mais de 1) ³±±
	±±³          ³ cCopia      e-mail com copia para                          ³±±
	±±³          ³ cAssunto    Assunto do e-mail                              ³±±
	±±³          ³ cMensagem   Mensagem do e-mail                          	  ³±±
	±±³          ³ cFile       Arquivo anexado (opcional)                     ³±±
	±±³          ³ lDisplay    .T. Exibe mensagens, .F. nao Exibe             ³±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	/*/

	Local cServer   := Trim(GetMV('MV_RELSERV'))
	Local cAccount  := Trim(GetMV('MV_RELACNT'))
	Local cEnvia    := Trim(GetMV('MV_RELFROM'))
	Local cPassword := Trim(GetMV('MV_RELPSW'))
	Local lAuth     := GetMV('MV_RELAUTH')
	Local nI        := 1
	Local cTos

	CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword Result lConectou

	If lConectou
		If lAuth
			MAILAUTH( cAccount, cPassword )
			csituacao := ""
			GET MAIL ERROR csituacao
			If lDisplay
				Alert( csituacao )
			Endif
			If lDisplay
				Alert("Conectado com servidor - " + cServer)
			Endif
		Else
			cError := ""
			GET MAIL ERROR cError
			If lDisplay
				Alert(cError)
			Endif
		Endif

		If !Empty(cFile)
			SEND MAIL FROM cEnvia;
			TO cRecebe;
			CC cCopia ;
			SUBJECT M->B1_COD+" - "+cAssunto ;
			BODY cMensagem ;
			ATTACHMENT cFile ;
			RESULT lEnviado
		Else
			SEND MAIL FROM cEnvia;
			TO cRecebe;
			CC cCopia ;
			SUBJECT M->B1_COD+" - "+cAssunto;
			BODY cMensagem ;
			RESULT lEnviado
		Endif

		If lEnviado
			If lDisplay
				Alert("Enviado e-mail para "+cRecebe)
			Endif
		Else
			cMensagem := ""
			GET MAIL ERROR cMensagem
			If lDisplay
				Alert(cMensagem)
			Endif
		Endif

		DISCONNECT SMTP SERVER Result lDisConectou

		If lDisConectou
			If lDisplay
				Alert("Desconectado do servidor - " + cServer)
			Endif
		Endif
	Endif
Return

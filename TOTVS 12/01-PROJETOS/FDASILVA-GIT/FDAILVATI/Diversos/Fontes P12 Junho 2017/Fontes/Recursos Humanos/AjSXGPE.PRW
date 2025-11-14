#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±                 
±±ºPrograma    ³AjSXGPE    ºAutor  ³Inovação - RH          º Data ³ 29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ DATA      ³ Chamado     ³  MOTIVO DA ALTERACAO                º±±
±±ºChristiane V³29/07/2015 ³PCDEF-52364  ³Inclusão de when p/o campo R8_TIPOAT.º±±
±±ºChristiane V³31/07/2015 ³PCDEF-53187  ³Alteração na ordem dos campos CTT    º±±
±±ºM. Silveira ³19/08/2015 ³TTAZSD       ³Retirado o inicializador padrao do   º±±
±±º            ³           ³             ³campo RGB_DTREF.                     º±±
±±ºChristiane V³21/08/2015 ³TTEAY2       ³Inclusão da verificação do país antesº±±
±±º            ³           ³             ³dos ajustes dos campos do eSocial.   º±±
±±ºAllyson M   ³04/09/2015 ³TTEWLB       ³Ajuste na validacao do campo 		   º±±
±±º            ³           ³             ³RH_DFERIAS   						   º±±
±±ºAllyson M   ³04/09/2015 ³TTFXF9       ³Ajuste na validacao do campo 		   º±±
±±º            ³           ³             ³RA_TIPOADM   						   º±±
±±ºMariana M   ³23/09/2015 ³TTF970       ³Ajuste na função GPELoad para que o  º±±
±±º            ³           ³             ³sistema ajuste as perguntas “Centro  º±±
±±º            ³           ³             ³Custo De?”, “Centro de Custo Ate?”,  º±±
±±º            ³           ³             ³“Matricula De?” e “Matricula Ate?” doº±±
±±º            ³           ³             ³grupo de perguntas GPM600.		   º±±
±±ºChristiane V³26/11/2015 ³TTSOMM       ³Alteração no grpo de perguntas GPM680º±±
±±ºMariana M   ³02/12/2015 ³TTYOEV       ³Ajuste na função GPELoad para que    º±±
±±º            ³           ³             ³possa ajustar a descrição do tipo de º±±
±±º            ³           ³             ³admissão (tabela 38) 2C – TRABALHADORº±±
±±º            ³           ³             ³RURAL     / TRANSFERENCIA. 		   º±±
±±³Christiane V³03/12/2015 ³TTYBZA       ³Ajuste no help do campo RA_NJUD14.   ³±±
±±³Renan Borges|07/12/2015 |TTTSI7       |Ajuste para utilização do campo      ³±±
±±|			   |	       |             |PA_TOLASAI em módulos diferentes do  ³±±
±±|			   |	       |             |Sigapon como o campo PA_TOLHEX.      ³±±
±±³Cícero Alves|10/12/2015 |TTWWBG       |Ajuste para retirar pergunta repetina³±±
±±|			   |	       |             |no GPER030 						   ³±±
±±³Matheus M.  |19/01/2016 |TTQAXT       |Criação de Consultas Padrão para uso ³±±
±±|			   |	       |             |no eSocial 2.1 Projeto WEB.		   ³±±
±±ºMariana M   ³21/01/2016 ³             ³Ajuste para inclusao do grupo de per-º±±
±±º            ³           ³             ³guntas GP014R                        º±±
±±ºClaudinei S.³04/02/2016 ³TUKZWN       ³Ajuste na função GPELoad para incluirº±±
±±º            ³           ³             ³o pergunte 52 na SEFIP, Atualiza FAP º±±
±±º            ³           ³             ³SEFIP                                º±±
±±ºRenan Borges³26/02/2016 ³TUNQG2       ³Ajuste para no calculo da rescisão   º±±
±±º            ³           ³             ³complementar seja possível informar oº±±
±±º            ³           ³             ³código de RRA e para não gerar os va-º±±
±±º            ³           ³             ³lores de RRA caso não seja informado º±±
±±º            ³           ³             ³o código.                            º±±
±±ºClaudinei S.³29/02/2016 ³TUCD45       ³Alteração na ordem dos campos SRG    º±±
±±ºClaudinei S.³03/03/2016 ³TUCD45       ³Alteração na XXA dos campos da SRG   º±±
±±ºClaudinei S.³07/03/2016 ³TUCD45       ³Alteração no X3_FOLDER da RCE.       º±±
±±ºClaudinei S.³11/03/2016 ³TUSEC0       ³Condicionada a inclusão do RCE_DIASAVº±±
±±º            ³           ³             ³alterado o help RG_DTAVIS, e o seu   º±±
±±º            ³           ³             ³valid.                               º±±
±±ºMarcia Moura³18/03/2016 ³TUTTQ6       ³Ajuste para criacao de nova opcao na º±±
±±º            ³           ³             ³pergunta "projeta aviso previo"      º±±
±±ºClaudinei S.³18/03/2016 ³TUSEC0       ³Restaurados os ajustes removidos na  º±±
±±º            ³           ³             ³alteração anterior por causa da RAIS.º±±
±±ºClaudinei S.³18/03/2016 ³TUSEC0       ³Incluída validação para identificar  º±±
±±º            ³           ³             ³se a base está com o aviso misto.    º±±
±±ºP. Pompeu...³24/03/2016 ³TUORZT       ³Adição de Cons. Espec. usando a RCC  º±±
±±ºFlavio C.   ³05/04/2016 ³TUORQO       ³Alterado pergunte GPER030 - Periodo  º±±
±±ºRenan Borges³12/04/2016 ³TUTXB8       ³Ajuste para carregar campo de data   º±±
±±º            ³           ³             ³aviso e numeros de aviso corretamenteº±±
±±ºVictor A.   ³22/04/2016 ³TUVWOE       ³Ajuste no X3_VALID dos campos de     º±±
±±º            ³           ³             ³verba da tabela SRQ                  º±±
±±ºRenan Borges³25/04/2016 ³TUWJKS       ³Mostrar as descrições dos campos uti-º±±
±±º            ³           ³             ³lizados nas solicitações de férias.  º±±
±±ºGabriel A.  ³11/05/2016 ³TUYNKC       ³Corrigida alteração que estava em    º±±
±±º            ³           ³             ³"loop".                              º±±
±±ºGabriel A.  ³16/05/2016 ³TVBFGR       ³Retirada função GPEA300Inc() da      º±±
±±º            ³           ³             ³consulta padrão RCA01 e exclusão do  º±±
±±º            ³           ³             ³índice 4 da consulta que não existe  º±±
±±º            ³           ³             ³na tabela RCA.                       º±±
±±ºRenan Borges³03/06/2016 ³TVCPUV       ³Ajuste para imprimir DARF corretamen-º±±
±±º            ³           ³             ³te quando há autonomo com o codigo deº±±
±±º            ³           ³             ³recolhimento (0588). Alterado o para-º±±
±±º            ³           ³             ³metro para identificar se é o código º±±
±±º            ³           ³             ³de recolhimento do PLR.              º±±
±±ºGabriel A.  ³06/06/2016 ³TVGKFO       ³Criação de uma pergunta para quebrar º±±
±±º            ³           ³             ³pág. por filial o relatório da folha.º±±
±±ºRaquel Hager³10/06/2016 ³TVJGVA       ³Inclusão da função fSalWhen() na pro-º±±
±±º            ³           ³             ³priedade When do campo RA_SALARIO.   º±±
±±ºAllyson M   ³13/06/2016 ³TVBL05       ³Ajuste na validacao dos campos       º±±
±±º            ³           ³             ³RG_DAVCUM e RG_DAVIND (aviso misto)  º±±
±±ºRaquel Hager³14/06/2016 ³TUYMJA       ³Ajustes na validação de campos da SRAº±±
±±º            ³           ³             ³para permissão de conteúdo em branco º±±
±±º            ³           ³             ³em campos que não sejam obrigatorios.º±±
±±ºRaquel Hager³15/06/2016 ³TUYMJA       ³Correção de ajuste indevido na troca º±±
±±º            ³           ³             ³de conteúdo do campo X3_VALID de cposº±±
±±º            ³           ³             ³da tabela SRA. 					   º±±
±±ºRaquel Hager³15/06/2016 ³TVBQGV       ³Inclusão de valid no cpo RGB_PARCEL  º±±
±±º            ³           ³             ³para impedir parcela 99.             º±±
±±ºRenan Borges³17/06/2016 ³TVGBXY       ³Disponibilizado relatório de resumo  º±±
±±º            ³           ³             ³por competência, sendo possível a im-º±±
±±º            ³           ³             ³pressão para todos os processos em   º±±
±±º            ³           ³             ³uma determinada competência.         º±±
±±ºP. Pompeu...|21/06/2016 |TVLNVO       ³Alterado Pergunte do GPEM080         º±±
±±ºM. Silveira ³22/06/2016 ³TVLQ32       ³Incluida melhoria para permitir gerarº±±
±±º            ³           ³             ³o relatorio da folha para multiplos  º±±
±±º            ³           ³             ³roteiros e processos.                º±±
±±ºRaquel Hager³22/06/2016 ³TUYMJA       ³Correção da posição dos ajustes efetuº±±
±±º            ³           ³             ³ados nos campos da tabela SRA.       º±±
±±ºGabriel A.  ³22/06/2016 ³TVEEVK       ³Ajuste na consulta padrão SRA02A.    º±±
±±ºRaquel Hager³23/06/2016 ³TVDYI9       ³Remoção de ajuste indevido.          º±±
±±ºRenan Borges³24/06/2016 ³TVIRBJ       ³Ajuste para não gerar erro quando cliº±±
±±º            ³           ³             ³car no menu de provisão rateada.     º±±
±±ºGabriel A.  ³27/06/2016 ³TUXPCK       ³Ajuste no valid dos campos RA_RESCRAIº±±
±±º            ³           ³             ³e RA_SITFOLH.                        º±±
±±ºGabriel A.  ³29/06/2016 ³TVIBY6       ³Ajuste na descrição do parâmetro     º±±
±±º            ³           ³             ³MV_DTMDFER.                          º±±
±±ºClaudinei S.³29/06/2016 ³TUTSTS       ³Ajuste no valid, cBox e CHKSQL do    º±±
±±º            ³           ³             ³campo RT_TIPPROV.                    º±±
±±ºRaquel Hager³01/07/2016 ³TUYMJA       ³Ajuste nos campos RA_DEPSF/RA_DEPIR  º±±
±±º            ³           ³             ³p/ não permitir número negativo.     º±±
±±ºClaudinei S.³08/07/2016 ³TVP136/TUQEKD³Ajustados os campos da RGE nas pastasº±±
±±º            ³           ³             ³Merge dos fontes da 12.1.12          º±±
±±ºAllyson M   ³12/07/2016 ³TURHSE       ³Ajuste p/ criação de perguntas p/    º±±
±±º            ³           ³             ³cálculo de VT.                       º±±
±±ºGabriel A.  ³26/07/2016 ³TVRLKW       ³Ajuste para preencher as perguntas   º±±
±±º            ³           ³             ³Agência e Conta do pergunte GPEM080. º±±
±±ºEsther V.   ³01/08/2016 ³   TVOJVI    ³Ajuste no campos RGB_FILIAL para     º±±
±±º            ³           ³             ³USADO e ALTERAVEL para uso pela      º±±
±±º            ³           ³             ³rotina de Lancamento por Verba.      º±±
±±ºGabriel A.  ³04/08/2016 ³TVKOGA       ³Ajuste na validação do campo         º±±
±±º            ³           ³             ³RCM_CATMED.                          º±±
±±ºGabriel A.  ³05/08/2016 ³TVRRY4       ³Inclusão de nova pergunta para ficha º±±
±±º            ³           ³             ³de registro.                         º±±
±±ºRenan Borges³08/08/2016 ³TVNZPK       ³Ajuste no tamanho do campo "Endereço º±±
±±º            ³           ³             ³Internet" da SEFIP para 60, respeitanº±±
±±º            ³           ³             ³do o Layout.                         º±±
±±ºLeandro Dr. ³16/08/2016 ³TVVPXU       ³Inclusão de perguntas p/ identificar º±±
±±º            ³           ³             ³nome e documento do empregador/prep. º±±
±±ºCícero Alves³17/08/2016 ³TVREZ5       ³Alterado inicializador padrão, valid º±±
±±º            ³           ³             ³e pipcture do campo Q3_CARGO e dos   º±±
±±º            ³           ³             ³campos relacionados 				   º±±
±±ºLeandro Dr. ³19/08/2016 ³TVWKLY       ³Inclusão de perguntas p/ utilizacao  º±±
±±º            ³           ³             ³no relatório histórico de afastamentoº±±
±±ºGabriel A.  ³19/08/2016 ³TVJKW8       ³Ajuste na consulta padrão SRVSRF.    º±±
±±ºCícero Alves³29/08/2016 ³TVYFW1       ³Ajuste na validação dos campos	   º±±
±±º            ³           ³             ³RA_DEPSF e RA_DEPIR 				   º±±
±±ºCícero Alves³08/09/2016 ³TVXPEZ       ³Alteração para retirada dos ajustes  º±±
±±º            ³           ³             ³na tabela SX1		 				   º±±
±±ºP. Pompeu...|21/09/2016 |TVTZYD       ³Alterado X3_INIBRW do campo QB_DESCC º±±
±±ºEsther V.   |26/09/2016 |   TWADV2    |Ajuste dos perguntes do GPER106.     º±±
±±ºIsabel N.   ³05/12/2016 ³167711       ³Ajuste no inicializador padrão (campoº±±
±±º            ³           ³             ³Q3_CARGO - RELACAO, VALID, PICTURE)p/º±±
±±º            ³           ³             ³configurador trazer info atualizada  º±±
±±º            ³           ³             ³mesmo saindo e retornando ao sistema.º±±
±±|Renan Borges|29/12/2016 |MRH-1190     |Ajuste para quando funcionário possu-³±±
±±|            |           |             |ir departamento seja permitido sua   ³±± 
±±|            |           |             |transferência para nenhum depart.    ³±±
±±ºMarcelo F.  ³09/01/2017 ³MRH-4506     ³Melhoria para tratar controle autom. ³±±
±±º            ³           ³             ³de matricula por grupo de empresas.  ³±±
±±ºM. Silveira ³03/02/2017 ³MRH-6040     ³Ajuste nos atributos do c. RCE_DESAFAº±±
±±º            ³           ³             ³quando ele esta com tamanho 3.       º±±
±±ºGabriel A.  ³31/03/2017 ³MRH-8376     ³Alteração do pergunte GPR040.        º±±
±±ºM. Silveira ³16/05/2017 ³DRHPONTP-24  ³Inclusao da consulta S126 e perguntasº±±
±±º            ³           ³             ³GPEM671 p/ Integ. financeiro x CMNET.º±±
±±ºCícero Alves³18/05/2017 ³DRHPAG-1859  ³Limpeza dos fontes - retiradas as al-º±±
±±º            ³           ³             ³terações na SX1					   º±±
±±ºCícero Alves³24/05/2017 ³DRHPAG-1861  ³Limpeza dos fontes - retiradas as al-º±±
±±º            ³           ³             ³terações na SX3					   º±±
±±ºCícero Alves³30/05/2017 ³DRHPAG-2460  ³Limpeza dos fontes - retiradas as al-º±±
±±º            ³           ³             ³terações na SXB					   º±±
±±ºCícero Alves³31/05/2017 ³DRHPAG-2458  ³Limpeza dos fontes - retiradas as al-º±±
±±º            ³           ³             ³terações na SX6 e SX7				   º±±
±±ºCícero Alves³31/05/2017 ³DRHPAG-2461  ³Limpeza dos fontes - retiradas as al-º±±
±±º            ³           ³             ³terações na XXA				   º±±
±±ºGabriel A.  ³21/06/2017 ³DRHPAG-3158  ³Alterado apenas para entrar no RPO.  º±±
±±ºCecília C.  ³07/07/2017 ³DRHPAG-3926  ³Ajuste na descrição da 'Data Referên-º±±
±±º            ³           ³             ³cia' dos grupos de perguntas GPR070, º±±
±±º            ³           ³             ³GPR090 e GPM070.                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main function GPELoad() 
	Local lRet   := .T.
	Local aArea 	:= GetArea()
	Local lAviMisto	:= .F. //Identifica se o GPEM040 está atualizado com o aviso prévio misto.
	Local aM040		:= {}	//Array com informações do fonte GPEM040
	Local nRecnoX6  := 0
	Local lDicDB	:= MPDicInDB()

	lRet := fChkConv12()
	If !lRet
		Return
	Endif

	//Verifica se o GPEM040 está atualizado com o aviso prévio misto.
	aM040 := GetApoInfo("GPEM040.PRX")
	lAviMisto := aM040[4] >= CTOD("07/03/2016")
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))

	If cPaisLoc == "BRA"

		If SX3->(DbSeek("MU_NOMEEMP")) .AND. AllTrim(SX3->X3_RELACAO) <> "fDescRCC('S073',SMU->MU_CODFOR,1,2,17,150,.T.)"
			RecLock("SX3",.F.)
			SX3->X3_RELACAO := "fDescRCC('S073',SMU->MU_CODFOR,1,2,17,150,.T.)"
			MsUnLock()
		EndIf

		//Verificar se o ajuste já se encontra na base de dados
		/////////////////RA_LOGRTPD//////////////////// 
		If SX3->(dbSeek("RA_LOGRTPD")) .And. SX3->X3_RELACAO != 'If(Inclui, "", fDescRCC("S054", SRA->RA_LOGRTP, 1, 4, 5, 20))'
			RecLock("SX3",.F.)
			SX3->X3_RELACAO := 'If(Inclui, "", fDescRCC("S054", SRA->RA_LOGRTP, 1, 4, 5, 20))'
			SX3->(msUnlock())

			/////////////////RE0_INDSUS//////////////////// 
			If SX3->(dbSeek("RE0_INDSUS"))
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := '24'
				SX3->(msUnlock())
			EndIf

			/////////////////RA_CATCNH//////////////////// 
			If SX3->(dbseek("RA_CATCNH"))
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := 'G2'
				SX3->(msUnlock())
			EndIf

			/////////////////RA_CATCNH//////////////////// 
			If SX3->(dbseek("RA_UFCNH"))
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := 'G3'
				SX3->(msUnlock())
			EndIf	

			/////////////////RA_RESERVI////////////////////
			If SX3->(dbSeek("RA_RESERVI"))
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := 'G4'
				SX3->(msUnlock())	
			Endif

			/////////////////R8_INDSUS//////////////////// 
			If SX3->(dbseek("R8_IDEOC"))
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := '61'
				SX3->(msUnlock())
			EndIf

			//Campos da CTT que foram criados na P11 e não serão mais utilizados na P12
			If (SX3->(dbSeek("CTT_LOGRTP"))) .AND. X3USO(SX3->X3_USADO)
				RecLock("SX3",.F.)
				If lDicDb
					SX3->X3_USADO := "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       "//
				Else
					SX3->X3_USADO := "€€€€€€€€€€€€€€€"
				EndIf
				SX3->(msUnlock())	
			Endif
			If (SX3->(dbSeek("CTT_LOGRTD"))) .AND. X3USO(SX3->X3_USADO)
				RecLock("SX3",.F.)
				If lDicDb
					SX3->X3_USADO := "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       "
				Else
					SX3->X3_USADO := "€€€€€€€€€€€€€€€"
				EndIf
				SX3->(msUnlock())
			Endif
			If (SX3->(dbSeek("CTT_LOGRDS"))) .AND. X3USO(SX3->X3_USADO)
				RecLock("SX3",.F.)
				If lDicDb
					SX3->X3_USADO := "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       "
				Else
					SX3->X3_USADO := "€€€€€€€€€€€€€€€"
				EndIf
				SX3->(msUnlock())
			Endif
			If (SX3->(dbSeek("CTT_LOGRNR"))) .AND. X3USO(SX3->X3_USADO)
				RecLock("SX3",.F.)
				If lDicDb
					SX3->X3_USADO := "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       "
				Else
					SX3->X3_USADO := "€€€€€€€€€€€€€€€"
				EndIf
				SX3->(msUnlock())
			Endif
			If (SX3->(dbSeek("CTT_COMPL"))) .AND. X3USO(SX3->X3_USADO)
				RecLock("SX3",.F.)
				If lDicDb
					SX3->X3_USADO := "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       "
				Else
					SX3->X3_USADO := "€€€€€€€€€€€€€€€"
				EndIf
				SX3->(msUnlock())
			Endif
			If (SX3->(dbSeek("CTT_DCODMU"))) .AND. X3USO(SX3->X3_USADO)
				RecLock("SX3",.F.)
				If lDicDb
					SX3->X3_USADO := "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       "
				Else
					SX3->X3_USADO := "€€€€€€€€€€€€€€€"
				EndIf
				SX3->(msUnlock())
			Endif
		Endif
		
		// Para casos de Gestao Publica ha os tipos de alteracao EXO e NOM, que nao conseguem ser inseridos na picture 999 anterior.
		If SX3->(dbSeek("RA_TIPOALT"))
			If AllTrim(SX3->X3_PICTURE) != '@!'
				RecLock("SX3", .F.)
				SX3->X3_PICTURE := '@!'
				SX3->(msUnlock())
			Endif
		Endif

		////// RA_DESCCC 
		If SX3->(dbSeek("RA_DESCCC"))
			If "SI3" $ SX3->X3_RELACAO 
				RecLock("SX3",.F.)
				SX3->X3_RELACAO := 'IF(Inclui,"",fDesc("CTT",SRA->RA_CC,"CTT_DESC01",,SRA->RA_FILIAL))'
				SX3->(msUnlock())
			EndIf
		EndIf

		//Alterações de Ordem na tabela CTT
		If SX3->(dbSeek("CTT_TPLOT"))
			IF !SX3->X3_ORDEM == "70" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "70"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_DTPLO"))
			IF !SX3->X3_ORDEM == "71" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "71"
				SX3->(msUnlock())
			Endif
		Endif		
		If SX3->(dbSeek("CTT_NOME"))
			IF !SX3->X3_ORDEM == "72"  
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "72"
				SX3->(msUnlock())
			Endif
		Endif	
		If SX3->(dbSeek("CTT_TIPO"))
			IF !SX3->X3_ORDEM == "73"  
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "73"
				SX3->(msUnlock())
			Endif
		Endif	
		If SX3->(dbSeek("CTT_CEI"))
			IF !SX3->X3_ORDEM == "74"  
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "74"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_TIPO2"))
			IF !SX3->X3_ORDEM == "75"  
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "75"
				SX3->(msUnlock())
			Endif
		Endif	
		If SX3->(dbSeek("CTT_CEI2"))
			IF !SX3->X3_ORDEM == "76"  
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "76"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_ENDER"))
			IF !SX3->X3_ORDEM == "77"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "77"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_BAIRRO"))
			IF !SX3->X3_ORDEM == "78"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "78"
				SX3->(msUnlock())
			Endif
		Endif	
		If SX3->(dbSeek("CTT_CEP"))
			IF !SX3->X3_ORDEM == "79"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "79"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_ESTADO"))
			IF !SX3->X3_ORDEM == "80"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "80"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_CODMUN"))
			IF !SX3->X3_ORDEM == "81"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "81"
				SX3->(msUnlock())
			Endif
		Endif	
		If SX3->(dbSeek("CTT_MUNIC"))
			IF !SX3->X3_ORDEM == "82"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "82"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_FPAS"))
			IF !SX3->X3_ORDEM == "83"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "83"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_CODTER"))
			IF !SX3->X3_ORDEM == "84"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "84"
				SX3->(msUnlock())
			Endif
		Endif		
		If SX3->(dbSeek("CTT_PEREMP"))
			IF !SX3->X3_ORDEM == "85"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "85"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_PERFPA")) 
			IF !SX3->X3_ORDEM == "86"  
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "86"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_PERCAC"))
			IF !SX3->X3_ORDEM == "87"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "87"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_PERRAT"))
			IF !SX3->X3_ORDEM == "88"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "88"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_FAP"))
			IF !SX3->X3_ORDEM == "89"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "89"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_OCORRE"))
			IF !SX3->X3_ORDEM == "90" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "90"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_VALFAT"))
			IF !SX3->X3_ORDEM == "91" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "91"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_RETIDO"))
			IF !SX3->X3_ORDEM == "92" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "92"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_RECFAT"))
			IF !SX3->X3_ORDEM == "93" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "93"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_ICTPAT")) 
			IF !SX3->X3_ORDEM == "94"  
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "94"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_CNAE"))
			IF !SX3->X3_ORDEM == "95"   
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "95"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_TPINCT"))
			IF !SX3->X3_ORDEM == "96" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "96"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_NRINCT"))
			IF !SX3->X3_ORDEM == "97" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "97"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_TPINPR"))
			IF !SX3->X3_ORDEM == "98" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "98"
				SX3->(msUnlock())
			Endif
		Endif
		If SX3->(dbSeek("CTT_NRINPR"))
			IF !SX3->X3_ORDEM == "99" 
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := "99"
				SX3->(msUnlock())
			Endif
		Endif

		If SX3->(dbSeek("RG_IDCMPL"))
			If Upper(Alltrim(SX3->X3_VISUAL)) != "1"
				RecLock("SX3",.F.)
				SX3->X3_VISUAL := "1"
				SX3->(msUnlock())
			EndIf
		EndIf

		If SX3->(dbSeek("RCE_DESAFA")) .And. SX3->X3_TAMANHO == 3
			IF !SX3->X3_FOLDER == "5" 
				RecLock("SX3",.F.)
				SX3->X3_FOLDER := "5"
				SX3->(msUnlock())
			Endif
			IF !Empty(SX3->X3_CBOX) .Or. !Empty(SX3->X3_CBOXSPA) .Or. !Empty(SX3->X3_CBOXENG)
				RecLock("SX3",.F.)
				SX3->X3_CBOX := ""
				SX3->X3_CBOXSPA := ""
				SX3->X3_CBOXENG := ""
				SX3->(msUnlock())
			Endif		
			IF !Empty(SX3->X3_VALID)
				RecLock("SX3",.F.)
				SX3->X3_VALID := ''
				SX3->(msUnlock())
			Endif
		Endif

		//POSICIONAMENTO DOS CAMPOS DO AVISO NO SINDICATO
		If RCE->(ColumnPos( "RCE_PRJAVT")) > 0
			If SX3->(dbSeek("RCE_DIASAV"))
				IF !SX3->X3_FOLDER == "F" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "F"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RCE_PRJAVT"))
				IF !SX3->X3_FOLDER == "F" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "F"
					SX3->(msUnlock())
				Endif
			Endif
		Else
			If SX3->(dbSeek("RCE_DIASAV"))
				IF !SX3->X3_FOLDER == "5" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "5"
					SX3->(msUnlock())
				Endif
			Endif
		Endif

		If lAviMisto
			//ORDEM DOS CAMPOS DO CADASTRO DE AVISO PRÉVIO
			// *** NÃO REMOVER ESTE AJUSTE ATÉ MARÇO/2017 *** //
			If SX3->(dbSeek("RFY_TPAVIS"))
				IF !SX3->X3_ORDEM == "03" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "03"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_DTASVP"))
				IF !SX3->X3_ORDEM == "04" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "04"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_DIASAV"))
				IF !SX3->X3_ORDEM == "05" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "05"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RFY_DAVCUM"))
				IF !SX3->X3_ORDEM == "06" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "06"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_DAVIND"))
				IF !SX3->X3_ORDEM == "07" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "07"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_DTPJAV"))
				IF !SX3->X3_ORDEM == "08" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "08"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_TPRESC"))
				IF !SX3->X3_ORDEM == "09" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "09"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_OBSAV"))
				IF !SX3->X3_ORDEM == "10" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "10"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_TPCAP"))
				IF !SX3->X3_ORDEM == "11" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "11"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_DTCAP"))
				IF !SX3->X3_ORDEM == "12" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "12"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RFY_OBSCAP"))
				IF !SX3->X3_ORDEM == "13" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "13"
					SX3->(msUnlock())
				Endif
			Endif

			//ORDEM DOS CAMPOS DO CALCULO DA RESCISÃO
			If SX3->(dbSeek("RG_TIPORES"))
				IF !SX3->X3_ORDEM == "06" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "06"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DESCTPR"))
				IF !SX3->X3_ORDEM == "07" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "07"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RG_DTAVISO"))
				IF !SX3->X3_ORDEM == "08" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "08"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DAVISO"))
				IF !SX3->X3_ORDEM == "09" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "09"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RG_DAVCUM"))
				IF !SX3->X3_ORDEM == "10" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "10"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DAVIND"))
				IF !SX3->X3_ORDEM == "11" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "11"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DATADEM"))
				IF !SX3->X3_ORDEM == "12" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "12"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DATAHOM"))
				IF !SX3->X3_ORDEM == "13" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "13"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DTGERAR"))
				IF !SX3->X3_ORDEM == "14" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "14"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_MEDATU"))
				IF !SX3->X3_ORDEM == "15" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "15"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DFERVEN"))
				IF !SX3->X3_ORDEM == "16" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "16"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DFERPRO"))
				IF !SX3->X3_ORDEM == "17" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "17"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DFERAVI"))
				IF !SX3->X3_ORDEM == "18" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "18"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_NORMAL"))
				IF !SX3->X3_ORDEM == "19" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "19"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_DESCANS"))
				IF !SX3->X3_ORDEM == "20" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "20"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_SALMES"))
				IF !SX3->X3_ORDEM == "21" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "21"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_SALDIA"))
				IF !SX3->X3_ORDEM == "22" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "22"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RG_SALHORA"))
				IF !SX3->X3_ORDEM == "23" 
					RecLock("SX3",.F.)
					SX3->X3_ORDEM := "23"
					SX3->(msUnlock())
				Endif
			Endif
		Endif

		//Posiciona os campos do histórico de contrato nas pastas
		If RGE->(ColumnPos( "RGE_RESEXT")) > 0
			If SX3->(dbSeek("RGE_NOMEMP"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RGE_CNPJ"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif

			If SX3->(dbSeek("RGE_CODPAI"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif		

			If SX3->(dbSeek("RGE_LOGRAD"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif		

			If SX3->(dbSeek("RGE_NUMERO"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif		

			If SX3->(dbSeek("RGE_COMPL"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_BAIRRO"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_CODPOS"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif		

			If SX3->(dbSeek("RGE_CIDADE"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_ESTPRO"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_TELEFO"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_BENREN"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_TIPREN"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif		

			If SX3->(dbSeek("RGE_FRMTRB"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_CODRET"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_BEDINI"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_PAEXNI"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif		

			If SX3->(dbSeek("RGE_CODNIF"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_DESCIR"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_PERCIR"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif	

			If SX3->(dbSeek("RGE_DEDINS"))
				IF !SX3->X3_FOLDER == "3" 
					RecLock("SX3",.F.)
					SX3->X3_FOLDER := "3"
					SX3->(msUnlock())
				Endif
			Endif		
		Endif

	Endif

	If SX3->( dbSeek("PA_TOLASAI")) .AND. !X3USO(SX3->X3_USADO)
		RECLOCK( "SX3", .F.)
		If lDicDb
			SX3->X3_USADO := "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     "// "€€€€€€€€€€€€€€ "
		Else
			SX3->X3_USADO := "€€€€€€€€€€€€€€ "
		EndIf
		SX3->( MsUnlock() )
	EndIf

	////// RGB_FILIAL
	If SX3->(dbSeek("RGB_FILIAL")).AND. !X3USO(SX3->X3_USADO)
		RECLOCK( "SX3", .F.)
		If lDicDb
			SX3->X3_USADO := "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     "//"€€€€€€€€€€€€€€ "
		Else
			SX3->X3_USADO :="€€€€€€€€€€€€€€ "
		EndIf
		SX3->X3_VISUAL := "A"
		SX3->( MsUnlock() )
	EndIf

	////// RGB_DTREF
	If SX3->(dbSeek("RGB_DTREF"))
		If Empty(SX3->X3_RELACAO) .Or. Upper(AllTrim(SX3->X3_RELACAO)) == 'RCDTREFINIT()'
			RecLock("SX3",.F.)
			SX3->X3_RELACAO := 'cToD("//")'
			SX3->(msUnlock())
		EndIf
	EndIf

	////// Q3_CARGO
	If SX3->(dbSeek("Q3_CARGO"))

		If AllTrim(SX3->X3_RELACAO) == 'GetSX8Num("SQ3","Q3_CARGO")'
			RecLock("SX3",.F.)
			SX3->X3_RELACAO := ''
			SX3->(msUnlock())	
		EndIf

		If AllTrim(SX3->X3_PICTURE) ==  '99999'
			RecLock("SX3",.F.)
			SX3->X3_PICTURE := '@!'
			SX3->(msUnlock())
		EndIf

	EndIf

	////// RA5_CARGO
	If SX3->(dbSeek("RA5_CARGO"))
		If ! AllTrim(SX3->X3_PICTURE) ==  '@!'
			RecLock("SX3",.F.)
			SX3->X3_PICTURE := '@!'
			SX3->(msUnlock())
		EndIf
	EndIf

	////// RA8_CARGO
	If SX3->(dbSeek("RA8_CARGO"))
		If ! AllTrim(SX3->X3_PICTURE) ==  '@!'
			RecLock("SX3",.F.)
			SX3->X3_PICTURE := '@!'
			SX3->(msUnlock())
		EndIf
	EndIf

	////// QG_CODFUN
	If SX3->(dbSeek("QG_CODFUN"))
		If ! AllTrim(SX3->X3_PICTURE) ==  '@!'
			RecLock("SX3",.F.)
			SX3->X3_PICTURE := '@!'
			SX3->(msUnlock())
		EndIf
	EndIf

	////// RJ_CARGO
	If SX3->(dbSeek("RJ_CARGO"))
		If ! AllTrim(SX3->X3_PICTURE) ==  '@!'
			RecLock("SX3",.F.)
			SX3->X3_PICTURE := '@!'
			SX3->(msUnlock())
		EndIf
	EndIf

	////// R8_STATUS
	If SX3->(dbSeek("R8_STATUS"))
		If AllTrim(SX3->X3_VISUAL) !=  'A'
			RecLock("SX3",.F.)
			SX3->X3_VISUAL := 'A'
			SX3->(msUnlock())
		EndIf
	EndIf

	dbSelectArea("SX1")
	dbSetOrder(1)
	If SX1->(dbSeek("GPM013    "+"06"))
		If AllTrim(SX1->X1_CNT01) <> "RA_MAT" 
			RecLock("SX1",.F.) 
			SX1->X1_CNT01   := "RA_MAT"   
			SX1->(MsUnlock()) 
		EndIf
		If SX1->(dbSeek("GPM013    "+"05"))
			RecLock("SX1",.F.) 
			SX1->X1_CNT01   := "RA_FILIAL"   
			SX1->(MsUnlock())
		EndIf
		
		If(SX1->(dbSeek('GPR070    '+"01")))
			If Alltrim(SX1->X1_PERGUNT) <> "Data Ref.Cálc. ?"
				RecLock("SX1",.F.)
				SX1->X1_PERGUNT 		:= "Data Ref.Cálc. ?"
				SX1->(MsUnlock())
			EndIf
		EndIf	
	
		If(SX1->(dbSeek('GPR090    '+"01")))
			If Alltrim(SX1->X1_PERGUNT) <> "Data Ref.Cálc. ?"
				RecLock("SX1",.F.)
				SX1->X1_PERGUNT 		:= "Data Ref.Cálc. ?"
				SX1->(MsUnlock())
			EndIf
		EndIf	
	
		If(SX1->(dbSeek('GPM070    '+"02")))
			If Alltrim(SX1->X1_PERGUNT) <> "Data Ref.Cálc. ?"
				RecLock("SX1",.F.)
				SX1->X1_PERGUNT 		:= "Data Ref.Cálc. ?"
				SX1->(MsUnlock())
			EndIf
		EndIf	
		
	EndIf

	If cPaisLoc == "BRA"

		dbSelectArea("SX5")
		dbSetOrder(1)

		If dbSeek(xFilial()+"38"+"2C")
			If Alltrim(SX5->X5_DESCRI) <> "TRABALHADOR RURAL     / TRANSFERENCIA"
				RecLock("SX5",.F.) 
				SX5->X5_DESCRI := "TRABALHADOR RURAL     / TRANSFERENCIA"
				MsUnlock()
			EndIf
		EndIf

		/*Ajustes pro chamado TUORZT*/
		AjSxRCB()

		dbSelectArea("SX5")
		dbSetOrder(1)

		If dbSeek(xFilial()+"R5"+"A")
			If Upper(Alltrim(SX5->X5_DESCRI)) <> "ANO(S)"
				RecLock("SX5",.F.) 
				SX5->X5_DESCRI := "Ano(s)"
				MsUnlock()
			EndIf
		EndIf

		If dbSeek(xFilial()+"R5"+"D")
			If Upper(Alltrim(SX5->X5_DESCRI)) <> "DIA(S)"
				RecLock("SX5",.F.) 
				SX5->X5_DESCRI := "Dia(s)"
				MsUnlock()
			EndIf
		EndIf
		If dbSeek(xFilial()+"R5"+"H")
			If Upper(Alltrim(SX5->X5_DESCRI)) <> "HORA(S)"
				RecLock("SX5",.F.) 
				SX5->X5_DESCRI := "Hora(s)"
				MsUnlock()
			EndIf
		EndIf
		If dbSeek(xFilial()+"R5"+"M")
			If Upper(Alltrim(SX5->X5_DESCRI)) <> "MES(S)"
				RecLock("SX5",.F.) 
				SX5->X5_DESCRI := "Mes(s)"
				MsUnlock()
			EndIf
		EndIf
	EndIf

	aArea 		:= GetArea()

	If cPaisLoc == "BRA"

		dbSelectArea("SX9")
		dbSetOrder(2)
		SX9->(dbSeek("SRARFO"))
		While SX9->X9_DOM == "RFO" .AND. SX9->X9_CDOM == "SRA"
			If Alltrim(SX9->X9_EXPDOM) == "RFO_CODIGO"
				RecLock("SX9",.F.)
				DbDelete()
				SX9->( MsUnlock() )
			Endif
			dbSkip()
			Loop
		EndDo

		// -> Ajusta validação dos campos de verba da tabela SRQ

	EndIf

	If SX3->(dbSeek("RH_SALMIN")) .And. SX3->X3_USADO != "€€€€€€€€€€€€€€ " 
		RecLock("SX3",.F.)
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " 
		SX3->(msUnlock())
	EndIf

	If SX3->(dbSeek("RH_SALMIND")) .And. SX3->X3_USADO != "€€€€€€€€€€€€€€ " 
		RecLock("SX3",.F.)
		SX3->X3_USADO := "€€€€€€€€€€€€€€ "
		SX3->(msUnlock())
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fChkConv12ºAutor  ³Inovação RH         º Data ³ 32/06/2015  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se foi executado o GPEConv.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fChkConv12()
	Local lRet 		:= .T.
	Local aArea		:= GetArea()
	Local lTemSRA	:= .T.
	Local lTemSRD	:= .T.
	Local lRhConv := SuperGetMV("MV_RHCONV",,.F.)
	Local cOrder:= ''

	if(lRhConv)
		cOrder:= 'RA_FILIAL+RA_PROCES+RA_TNOTRAB+RA_SEQTURN+RA_REGRA+RA_MAT'		
		SRA->(dbSetOrder(RetOrder("SRA",cOrder)))	
		SRA->(dbGoTop())
		lTemSRA := (!SRA->(Eof()) .AND. Empty(SRA->RA_PROCES))	

		cOrder:= 'RD_FILIAL+RD_PROCES+RD_PERIODO+RD_SEMANA+RD_ROTEIR+RD_CC+RD_MAT'		
		SRD->(dbSetOrder(RetOrder("SRD",cOrder)))
		SRD->(dbGoTop())	
		lTemSRD := (!SRD->(Eof()) .AND. Empty(SRD->RD_PERIODO))

		if(lTemSRA .Or. lTemSRD)
			lRet := .F.
			Final("A base deve ser convertida para atender a P12. Verificar a documentação"," referente ao GPECONV disponivel no TDN no link: http://tdn.totvs.com/x/f1SZDg")
		Endif
	endIf

	RestArea(aArea)
Return (lRet)

/*/{Protheus.doc} AjSxRCB
Ajustes necessários pro chamado TUORZT
@author PHILIPE.POMPEU
@since 24/03/2016
@version P12
@return ${return}, ${return_description}
/*/
Static Function AjSxRCB()
	Local aAreas	:= {SXB->(GetArea()),SX3->(GetArea()),GetArea()}
	Local cNomeXB	:= 'S054BR'
	Local lAtualiza := .F.

	If!(SXB->(dbSeek(cNomeXB)))
		lAtualiza := .T.
	EndIf

	If(lAtualiza)
		/*Necessário para que sejam atualizadas todas as filiais de 1x só.*/
		TcSqlExec("UPDATE "+ RetSqlName("RCB") +" SET RCB_PESQ = '1' WHERE RCB_CODIGO IN ('S054','S049') AND RCB_CAMPOS LIKE 'DESCRICAO%' AND D_E_L_E_T_ = '' AND RCB_PESQ <> '1'")
	EndIf

	aEval(aAreas,{|x|RestArea(x)})

Return Nil
#include 'protheus.ch'
#include 'topconn.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTP01  ºAutor  ³Roger Cangianeli    º Data ³  13/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca dinamica da conta, conforme configuracao flexivel    º±±
±±º          ³ no arquivo BBH para contabilizar custo da guia.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Unimed e cooperativas                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este programa fara uma busca de conta conforme a string busca³
//³(cBusca) que será montada. Esta string ira variar conforme a ³
//³combinacao de informacoes que serao avaliadas.               ³
//³Os arquivos estao sempre posicionados no momento do          ³
//³lancamento, portanto somente sera posicionado o arquivo de   ³
//³combinacoes de contas.                                       ³
//³Roger Cangianeli.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Function PLSCTP01(lLog,cAliasCab,cTipCta,cChaCT5,cTipDC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa Parametros:                                            ³
//³MV_PLCT01 --> Classes de Procedimentos para Consultas            ³
//³MV_PLCT04 --> Codigo do RDA para o SUS                           ³
//³MV_PLCT06 --> Codigo de Consultas							     ³	--> modificado, era Grupo de Materiais
//³MV_PLCT11 --> Classes de Procedimentos para HM                   ³
//³MV_PLCT12 --> Locais para Digitação de Guias de Intercâmbio      ³
//³MV_PLCT14 --> Codigo do Tipo de Prestador existente p/Operadoras.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Tabela padrao BR8- CAMPO BR8_CLASSE
Local cCtpl01 := GetNewPar('MV_PLCT01','000001')
Local cCtpl04 := GetNewPar('MV_PLCT04','SUS')
Local cCtpl11 := GetNewPar('MV_PLCT11','000004')
Local cCtpl12 := GetNewPar('MV_PLCT12','0004')
Local cCtpl14 := GetNewPar('MV_PLCT14','OPE')
Local lUnimed := GetNewPar('MV_PLSUNI','0') == '1'
Local aNivPro := {}
Local aCodPro := {}
Local aAreaCT5:= CT5->(GetArea())
Local aAreaBA0:= {}
Local cGruOpe := Space(2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa as variaveis neste ambiente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cRet, cBusca, aArea, cTmp, cPatroc, cTipoBG9
Local cBi3ModPag,cBi3ApoSrg,cBi3TipCon,cBi3Tipo,cBi3CodSeg, cLog, cLog1, cPlano, cBi3TpBen, cTpProc
Local nTmp
Local lAchou, lConsulta
Local cCodPad := BD7->BD7_CODPAD
Local cCodPro := BD7->BD7_CODPRO

Local cCtpl06 := GetNewPar('MV_PLCT06','00010014')
Local cClasse    := ""
Local cBauEst    := ""
Local cBauTipPre := ""
Local cBauCopCre := ""
Local cBauRecPro := ""
Local cCodPla    := Space(4)
Local cGruGen	:= GetNewPar('MV_PLSCTGR','0001')
Local cOpeOri	:= ""
Local cSqlTmp	:= ""
Local cCodRda := ""                         

Default lLog	:= .F.
Default cAliasCab  := 'BD5'
Default cChaCT5	   := '' 
Default cTipDC	   := 'D' 
Default cTipCta := "P"

BFA->(DbSetOrder(2))
BF0->(DbSetOrder(1))
BBH->(DbSetOrder(1)) //BBH_FILIAL+BBH_TPBENE+BBH_TPUNIM+BBH_TPPRES+BBH_MODCOB+BBH_TPATO+BBH_REGPLN+BBH_TPPLN+BBH_PATROC+BBH_CODPRO+BBH_SEGMEN+BBH_GRUOPE
CT5->(DbSetOrder(1))

IF FUNNAME() == 'CTBA080'
	RETURN('1')
EndIf
                          
If IsIncallStack("PLSCTB11")
	cCodRda:=BD6->BD6_CODRDA   
    cCodPad := BD6->BD6_CODPAD
    cCodPro := BD6->BD6_CODPRO
Else
	cCodRda:=BD7->BD7_CODRDA

Endif

// Salva ambiente original
aArea	:= GetArea()


Do Case
	Case cTipCta == "P"
		//custo total
		cCampoCtb := "BBH->BBH_CONTA"
	Case cTipCta == "G"
		//Glosa
		cCampoCtb := "BBH->BBH_CGLOSA"
	Case cTipCta == "R"       
		//Reembolso
		cCampoCtb := "BBH->BBH_CREEMB"
	Case cTipCta == "CC"
		//Copart - Conta credito
		cCampoCtb := "BBH->BBH_CCOCRD"
	Case cTipCta == "CD"       
		//Copart - Conta debito
		cCampoCtb := "BBH->BBH_CCODEB"
	Case cTipCta == "GR"       
		//Reembolso
		cCampoCtb := "BBH->BBH_CGLREE"
EndCase



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³POSICIONAR PRODUTO - BUSCAR BI3           		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(BA1->BA1_CODPLA)
	cPlano	:= BA3->BA3_CODPLA+BA3->BA3_VERSAO
	cCodPla := BA3->BA3_CODPLA
	cOpeOri := BA3->BA3_CODINT
Else
	cPlano	:= BA1->BA1_CODPLA+BA1->BA1_VERSAO
	cCodPla := BA1->BA1_CODPLA
	cOpeOri := BA1->BA1_OPEORI
EndIf


If Select('TRBBI3') > 0
	TRBBI3->(dbCloseArea())
EndIf
cSqlTmp	:= "SELECT BI3_MODPAG, BI3_APOSRG, BI3_TIPCON, BI3_TIPO, BI3_CODSEG, BI3_TPBEN FROM "
cSqlTmp += RetSqlName('BI3')+" WHERE BI3_FILIAL = '"
cSqlTmp	+= xFilial('BI3')+"' AND BI3_CODINT = '"+PLSINTPAD()+"' AND "
csqlTmp	+= "BI3_CODIGO = '"+cCodPla+"' AND BI3_VERSAO = '"+SUBS(cPlano, Len(cCodPla)+1 )
cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
cSqlTmp	:= ChangeQuery(cSqlTmp)
TcQuery cSqlTmp New Alias 'TRBBI3'

cBi3ModPag := TRBBI3->BI3_MODPAG
cBi3ApoSrg := TRBBI3->BI3_APOSRG
cBi3TipCon := TRBBI3->BI3_TIPCON
cBi3Tipo   := TRBBI3->BI3_TIPO
cBi3CodSeg := TRBBI3->BI3_CODSEG
cBi3TpBen  := TRBBI3->BI3_TPBEN

TRBBI3->(dbCloseArea())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DO BENEFICIARIO                                                    ³
//³Verifica conteudo do campo BG9_XTPBEN ( Char(1) ), especifico que indica³
//³o tipo de beneficiario do contrato. As opcoes sao:                      ³
//³1 - BE - Beneficiario Exposto                                           ³
//³2 - ENB - Exposto Nao Beneficiario                                      ³
//³3 - BNE - Beneficiario Nao Exposto                                      ³
//³4 - PS - Prestacao de Servicos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	:= cBi3TpBen			//BI3->BI3_TPBEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DO SERVICO UNIMED                                              ³
//³Este campo analisa condicoes para classificar o tipo de servico,    ³
//³conforme segue:                                                     ³
//³1 - AMBULATORIAL													   ³
//³No caso de guias ambulatoriais, deve-se localizar o procedimento ou ³
//³o seu grupo no cadastro de Natureza de Saude.					   ³
//³2 - INTERNACAO													   ³
//³No caso de guias de internacao, deve-se obedecer as regras abaixo:  ³
//³- Honorario Medico: Todo procedimento pago a Rda PF.				   ³
//³- Exames: Procedimentos classificados cfme natureza de saude		   ³
//³- Terapias: Procedimentos classificados cfme natureza de saude      ³
//³- Material: Procedimentos do grupo '7'							   ³
//³- Medicamento: Procedimentos do grupo '9'						   ³
//³- Outros: Caso nao se enquadre em nenhuma das combinacoes anteriores³
//³                                                                    ³
//³Obs.: Caso o material ou medicamento seja pago para um rda que foi  ³
//³      pago um procedimento, o material ou medicamento deve ser con- ³
//³      tabilizado na mesma conta do procedimento. Regra valida para  ³
//³      guias Ambulatoriais e guias de Internacao.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca := PlTpServ(@cBusca,cCodPad,cCodPro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REDE DE ATENDIMENTO  -   BUSCAR DO BAU           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select('TRBBAU') > 0
	TRBBAU->(dbCloseArea())
EndIf
cSqlTmp := "SELECT BAU_EST, BAU_TIPPRE, BAU_COPCRE, BAU_RECPRO FROM "
cSqlTmp += RetSqlName('BAU')+" WHERE BAU_FILIAL = '"
cSqlTmp	+= xFilial('BAU')+"' AND BAU_CODIGO = '"+cCodRDA
cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
TcQuery cSqlTmp New Alias 'TRBBAU'

cBauEst		:= TRBBAU->BAU_EST
cBauTipPre	:= TRBBAU->BAU_TIPPRE
cBauCopCre	:= TRBBAU->BAU_COPCRE
cBauRecPro	:= TRBBAU->BAU_RECPRO

TRBBAU->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DE PRESTADOR                                                          						³
//³Analisa o vinculo do prestador com a cooperativa e a classe do procedimento						³
//³executado. As opcoes sao:                                                  						³
//³0 - Nulo --> Para atendimento pelo SUS ou Exterior                         						³
//³1 - Proprio/Assalariado --> Para Funcionarios em atendimento a consultas   						³
//³2 - Cooperados --> Para Cooperados em atendimento a consultas              						³
//³3 - Nao Cooperados --> Para Nao Cooperados, qualquer atendimento           						³
//³4 - Rede Propria --> Para Cooperados, qualquer atendimento exceto consultas						³
//³5 - Rede Conveniada --> Para Credenciados, todos atendimentos 								 	³
//³6 - Intec ambio --> Atendimento em Intercambio                              						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	// SUS e Exterior
	Case AllTrim(BAU->BAU_CODIGO) $ cCtpl04 .or. cBauEst == 'EX'
		cBusca	+= '0'
		
		// Intercambio, NAO CONSIDERAR USUARIOS -> Minou, 27/03/06
	Case cBauTipPre $ cCtpl14
		cBusca	+= '6'
		
		// Funcionario e Consultas/Honorarios Medicos
	Case cBauCopCre $ '3' .and. AllTrim(cClasse) $ cCtpl01+'/'+cCtpl11
		cBusca	+= '1'
		
		// Cooperados e Consultas/Honorarios Medicos
	Case cBauCopCre $ '1' .and. AllTrim(cClasse) $ cCtpl01+'/'+cCtpl11
		cBusca	+= '2'
		
		// Funcionarios, Cooperados e Exames/Demais despesas
		// Permitido todas as classes a partir de 19/02/08, por serem classificados na mesma conta
		// 03/09/12 - Inserido tratamento para credenciados em rede própria, por ser mesma classificação
	Case cBauCopCre $ '1/3'  .or. ( cBauCopCre $ '2' .and. cBauRecPro $ '1' ) 
		cBusca	+= '4'
		
		// Credenciados e Consultas/Exames/Demais despesas
		// Permitido todas as classes a partir de 24/10/07, por serem classificados na mesma conta
	Case cBauCopCre $ '2'
		cBusca	+= '5'
		
		// Nao Cooperados - Todas as classes...
	Case cBauCopCre $ '4'
		cBusca	+= '3'
		
		// Outras opcoes
	OtherWise
		cBusca	+= ' '
		
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MODALIDADE DE COBRANCA                                      ³
//³Verifica se a modalidade eh Pre-Pagamento, senao classifica ³
//³direto em demais modalidades.                               ³
//³1 - Pre-Pagamento                                           ³
//³2 - Demais Modalidades                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	+= IIf( AllTrim(cBi3ModPag) $'1', '1', '2' )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DE ATO                                                          ³
//³Analisa os tipos de atos conforme o tipo de vinculo com a operadora. ³
//³Em definicao com a Minou (Tubarao) em 09/02/06, fica estabelecido    ³
//³os seguintes criterios para classificacao contabil dos tipos de atos:³
//³1 - Ato Cooperativo Principal --> Quando a RDA for um Cooperado      ³
//³ou um Funcionario.                                                   ³
//³0 - Ato Cooperativo Auxiliar --> Quando a RDA for um Credenciado.    ³
//³2 - Ato Nao Cooperativo --> Quando a RDA for Nao Cooperado.          ³
//³                                                                     ³
//³ATENCAO: EM CASOS DE INTERCAMBIO, SERA MANTIDO O TIPO DE ATO PROVE-  ³
//³NIENTE DO ARQUIVO DE INTERCAMBIO INFORMADO NA OPERADORA ORIGEM VIA   ³
//³PTU A500, GRAVADO NO CAMPO BD6_CODATO.                               ³
//³                                                                     ³
//³   ** VALIDAR ESTA REGRA COM A OPERADORA QUE FOR IMPLANTAR **        ³
//³                                                                     ³
//³04/09/12- Padronização do tipo de ato conforme o restante do produto.³
//³                                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	// Se não for cooperativas (Unimeds) classifica como Ato Nao Cooperativo
	Case !lUnimed
		cBusca	+= '2'	

	// Intercambio digitado manualmente
	Case cBauTipPre $ cCtpl14 .and. BD6->BD6_CODLDP $ cCtpl12
		Do Case
			Case cBauCopCre $ '1,3'
				cBusca	+= '1'
			Case cBauCopCre $ '2'
				cBusca	+= '0'
			Case cBauCopCre $ '4'
				cBusca	+= '2'
			OtherWise
				cBusca	+= ' '
		EndCase
		// Intercambio
	Case cBauTipPre $ cCtpl14
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclusão de ponto de entrada para definição específica de ³
		//³tratamento a tipo de ato. Envia variável cBusca e espera  ³
		//³retorno desta, classificando o tipo de ato, que pode ser: ³
		//³1 - Ato Cooperativo Principal                             ³
		//³0 - Ato Cooperativo Auxiliar                              ³
		//³2 - Ato Não Cooperativo		                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  Empty(BD6->BD6_CODATO) .and. ExistBlock("PLSCTP20")
			cBusca := ExecBlock("PLSCTP20",.F.,.F., {cBusca} )
		Else
			// Necessário conversão do preenchimento do BD6_CODATO: 1=Ato Cooperativo Principal;2=Ato Cooperativo Acessorio;3=Ato Nao Cooperativo
			cBusca += IIf(BD6->BD6_CODATO == '2', '0', IIf(BD6->BD6_CODATO == '3', '2', BD6->BD6_CODATO) )
		Endif
		// Cooperados e funcionarios OU Credenciados e Recursos Próprios
	Case cBauCopCre $ '1,3' .or. ( cBauCopCre $ '2' .and. cBauRecPro $ '1' )
		cBusca	+= '1'
		// Credenciados
	Case cBauCopCre $ '2'
		cBusca	+= '0'
		// Nao Cooperados
	Case cBauCopCre $ '4'
		cBusca	+= '2'
		// Opcoes nao previstas
	OtherWise
		cBusca	+= ' '
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PLANO REGULAMENTADO                                   ³
//³Analisa se o plano do usuario e regulamentado. Opcoes:³
//³0 - Nao                                               ³
//³1 - Sim                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	+= IIf( cBi3ApoSrg == '1', '1', '0' )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DE PLANO / CONTRATO                                     ³
//³Analisa o tipo de plano / contrato do usuario. As opcoes sao:³
//³1 - Individual / Familiar                                    ³
//³2 - Coletivo Empresarial                                     ³
//³3 - Coletivo por Adesáo                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cBi3Tipo == "1"	//BI3_TIPO => 1=Pessoa Fisica;2=Pessoa Juridica;3=Ambas
	cBusca	+= "1"	// 1 - Individual / Familiar
Else
//	BII->(dbSeek(xFilial("BII")+cBi3TipCon))
	If Select('TRBBII') > 0
		TRBBII->(dbCloseArea())
	EndIf
	cSqlTmp := "SELECT BII_TIPPLA FROM "
	cSqlTmp += RetSqlName('BII')+" WHERE BII_FILIAL = '"
	cSqlTmp	+= xFilial('BII')+"' AND BII_CODIGO = '"+cBi3TipCon
	cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
    cSqlTmp	:= ChangeQuery(cSqlTmp)
	TcQuery cSqlTmp New Alias 'TRBBII'

	cBusca	+= TRBBII->BII_TIPPLA		// 1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao

	TRBBII->(dbCloseArea())
Endif

cPatroc	:= BQC->BQC_PATROC
cTipoBG9:= BG9->BG9_TIPO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PATROCINIO                                              ³
//³Analisa se o plano tem patrocinio ou nao. As opcoes sao:³
//³0 - Sem patrocinio                                      ³
//³1 - Com patrocinio                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Plano tipo Ambos e contrato Pessoa Fisica ou produto Individual/Familiar nunca tera patrocinio
If ( cBi3Tipo == "3" .and. cTipoBG9 == "1" ) .or. cBi3Tipo == '1'
	cBusca	+= "0"
Else
	// Plano coletivo, forca que o campo esteja preenchido ou retorna sem patrocinio
	cBusca	+= IIf( cPatroc == '1', '1', '0' )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SEGMENTACAO                                                ³
//³Segue a segmentacao conforme o cadastro no proprio produto.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	+= cBi3CodSeg

//Tratamento ao Grupo de Operadoras.
//Valido somente para Tipo de Beneficiario igual a
//Exposto Nao Beneficiario (2) ou Prestacao de Servicos (4).
//RC - 06/08/07

DBSelectArea('BBH')
lAchou	:= .F.

If cBi3TpBen $ '2/4'

	If Select('TRBBA0') > 0
		TRBBA0->(dbCloseArea())
	EndIf
	cSqlTmp := "SELECT BA0_GRUOPE FROM "+RetSqlName('BA0')+" WHERE BA0_FILIAL = '"
	cSqlTmp	+= xFilial('BA0')+"' AND BA0_CODIDE = '"+Subs(cOpeOri,1,1)+"' AND BA0_CODINT = '"
	cSqlTmp	+= Subs(cOpeOri,2,3)+"' AND D_E_L_E_T_ = ' ' "
    cSqlTmp	:= ChangeQuery(cSqlTmp)
	TcQuery cSqlTmp New Alias 'TRBBA0'

	cGruOpe	:= TRBBA0->BA0_GRUOPE

	TRBBA0->(dbCloseArea())
	//Procura combinacao com Grupo de Operadora
	If BBH->(DBSeek(xFilial('BBH')+cBusca+cCodPla+cGruOpe, .F.))
		cRet    := If(Empty(&(cCampoCtb)), 'C->'+cBusca, &(cCampoCtb))
		lAchou  := .T.
	Else
		If BBH->(DBSeek(xFilial('BBH')+cBusca+Space(4)+cGruOpe, .F.))
			cRet    := If(Empty(&(cCampoCtb)), 'C->'+cBusca, &(cCampoCtb))
			lAchou  := .T.
		EndIf
	EndIf
	
EndIf

//Se não achou, procura combinacao sem Grupo de Operadora
If !lAchou
	If BBH->(DBSeek(xFilial('BBH')+cBusca+cCodPla, .F.))
		cRet := IIf(Empty(&(cCampoCtb)), 'C->'+cBusca+cCodPla, &(cCampoCtb))
	ElseIf BBH->(DBSeek(xFilial('BBH')+cBusca+Space(4), .F.))
		cRet := IIf(Empty(&(cCampoCtb)), 'C->'+cBusca+cCodPla, &(cCampoCtb))
	Else
		If ' ' $ cBusca
			cRet := 'L->'+cBusca+cCodPla
		Else
			cRet := 'N->'+cBusca+cCodPla
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Solicitado em 29/03/06 incluir verificacao quanto ao campo BQC_CONTAC,³
//³se este estiver preenchido, considera a conta nele cadastrada, caso   ³
//³contrario sera feita a busca nas combinaçoes. Roger Cangianeli.       ³
//³Modificado posicao para gravar log quando retornar conta do contrato, ³
//³conforme solicitacao da Minou em 07/08/06. Roger C.                   ³
//³Mantido nesta posicao devido aos dados do log. 07/08/07. Roger C.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BG9->BG9_TIPO == "2" .and. !Empty(BQC->BQC_CONTAC)		//Pessoa Juridica com conta cadastrada
	cRet := BQC->BQC_CONTAC
EndIf

// Grava em memoria o procedimento     
If IsInCallStack("PLSCTB11")
	cProc	:= BD6->BD6_CODPAD+'/'+BD6->BD6_CODPRO
Else	
	cProc	:= BD7->BD7_CODPAD+'/'+BD7->BD7_CODPRO
Endif
// Aciona gravacao de Log 
If ISINCALLSTACK('PLSCTB11')

	cLog	:= 'Chave:'+cBusca+cCodPla+cGruOpe+'|Conta:'+cRet+'|Imp:'+BD6->BD6_NUMIMP+'|LDP:'+BD6->BD6_CODLDP+'|PEG:'+BD6->BD6_CODPEG+'|Guia:'+BD6->BD6_NUMERO+"|Proc:"+cProc+"|Proc.Contab:"+cCodPro+"|Comp:"+BD6->BD6_MESPAG+"/"+BD6->BD6_ANOPAG

Else
	If cAliasCab == 'BD5'
		cLog	:= 'Chave:'+cBusca+cCodPla+cGruOpe+'|Conta:'+cRet+'|Imp:'+BD5->BD5_NUMIMP+'|LDP:'+BD5->BD5_CODLDP+'|PEG:'+BD5->BD5_CODPEG+'|Guia:'+BD5->BD5_NUMERO+"|Proc:"+cProc+"|Proc.Contab:"+cCodPro+"|Comp:"+BD5->BD5_MESPAG+"/"+BD5->BD5_ANOPAG
	Else
		cLog	:= 'Chave:'+cBusca+cCodPla+cGruOpe+'|Conta:'+cRet+'|Int:'+BE4->BE4_NUMINT+'|LDP:'+BE4->BE4_CODLDP+'|PEG:'+BE4->BE4_CODPEG+'|Guia:'+BE4->BE4_NUMERO+"|Proc:"+cProc+"|Proc.Contab:"+cCodPro+"|Comp:"+BE4->BE4_MESPAG+"/"+BE4->BE4_ANOPAG
	EndIf
	
Endif
cLog	+= '|Classe Proc.:|'+IIf( Empty(cClasse), 'Em branco', cClasse )

// Adicao dos campos Valor, Codigo Novo e Antigo do Usuario, Plano, Grupo Empresa, Contrato e Subcontrato
// conforme solicitacao de Minou em 27/03/06 - Roger / Raquel
// Adicao da cod da natureza que esta na posicao 2 da variavel Cbusca a pedido da minou em 15/06
If !CT5->(CT5_LANPAD+CT5_SEQUEN) == cChaCT5 .and. !Empty(cChaCT5)
	CT5->(MsSeek(xFilial("CT5")+cChaCT5)) 
EndIf

If !Empty(cChaCT5) .and. CT5->(Found())
	cCT5Vlr := CT5->CT5_VLR01
Else
	cCT5Vlr := 'BD7->BD7_VLRPAG'
EndIf
 
cLog1	:= '|Valor:|'+ Stuff( StrZero(&cCT5Vlr,14,2), AT('.',StrZero(&cCT5Vlr,14,2)), 1, ',' )
cLog1	+= '|Matric:'+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
cLog1	+= '|MatAnt:'+BA1->BA1_MATANT
cLog1	+= '|Cod.Plano:'+BI3->BI3_CODIGO+'/'+BI3->BI3_VERSAO
cLog1	+= '|Cod.RDA:'+cCodRDA
cLog1	+= '|Centro de Custo:'+IIF(BA3->BA3_TIPOUS=="1",BI3->BI3_CC,(IIF(EMPTY(BT6->BT6_CC),BI3->BI3_CC,BT6->BT6_CC)))
cLog1	+= '|Cod.Grupo Ct:' +SUBSTRING(cBusca,2,2)

If BG9->BG9_TIPO == "1" //Pessoa Fisica
	cLog1	+= '|Grp.Fis:'+BG9->BG9_CODIGO
Else
	cLog1	+= '|Grp.Emp:'+BG9->BG9_CODIGO+'|Contr:'+BT5->BT5_NUMCON+'/'+BT5->BT5_VERSAO
	cLog1	+= '|Subcont:'+BQC->BQC_SUBCON+'/'+BQC->BQC_VERSUB
EndIf

If Subs(cRet,1,1) $ 'CLN'
	If Subs(cRet,1,1) $ 'C'
		cLog1	+= '|Falta Conta para Combinacao'
	ElseIf Subs(cRet,1,1) $ 'N'
		cLog1	+= '|Falta Combinacao'
	Else
		cLog1	+= '|Combinacao Invalida'
	EndIf
	// Grava log de registro com problema
	PlGrvLog(cLog+cLog1,IIf(cTipDC=="C","CRD/EVT","DEB/EVT") )
ElseIf lLog
	// Grava registro ok
	PlGrvLgB(cLog+cLog1,IIf(cTipDC=="C","CRD/EVT","DEB/EVT") )
EndIf

CT5->(RestArea(aAreaCT5))
RestArea(aArea)
Return(cRet)

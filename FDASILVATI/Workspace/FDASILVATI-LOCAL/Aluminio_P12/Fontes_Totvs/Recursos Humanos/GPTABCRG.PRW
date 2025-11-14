#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FIVEWIN.CH'
  
Static aEfd
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GpTABCRG   ºAutor³ Mauricio Takakura  º Data ³  15/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Enviar informacoes de Tabelas Auxiliares ao cliente        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador ³ Data   ³ BOPS/FNC  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ademar Jr.  ³16/02/10³??????/2010³Tratamento da localizacao Peru.           ³±±
±±³Mauricio T. ³27/03/10³006700/    ³Erro gerado na declaracao de DEFAULT      ³±±
±±³            ³        ³       2010³nos itens do Mexico.            		   ³±±
±±³Erika K.    ³18/05/10³10732/     ³Ajuste de string da tabela S025 (Peru).   ³±±
±±³            ³        ³       2010³                                          ³±±
±±³Christiane V³03/11/10³25090/     ³Ajuste Tab. S024 Portugal, cód. Oficiais  ³±±
±±³	           ³		³       2010³                                          ³±±
±±³Alex        ³04/12/10³           ³Inclusao dos gastos com outras empresas.  ³±±
±±³            ³        ³           ³Localizacao Equador                       ³±±
±±³Tiago Malta ³30/11/10³027152/2010³-Alteracao da funcao Gp310TABPTG, ajustado³±±
±±³            ³        ³           ³a Tab.S021 Portugal e incluido tabela S033³±±
±±³Ademar Jr.  ³07/10/10³024301/2010³-Implementado o tratamento pra HomologNet.³±±
±±³Alessandro  ³03/01/11³26914/2010 ³Implementado tratamento para residentes no³±±
±±³            ³        ³           ³exterior.                                 ³±±
±±³Ademar Jr.  ³21/03/11³029310/2010³-Ajuste Tabela S011 de Portugal, conforme ³±±
±±³            ³        ³           ³ novo modelo.                             ³±±
±±³Ademar Jr.  ³22/03/11³00????/2011³-Compatibilizacao do fonte da Fase 4 com a³±±
±±³            ³        ³           ³ Fase Normal do RH.                       ³±±
±±³Tiago Malta ³27/04/11³009779/2011³Ajuste na Tab. Auxiliar S020 - Venezuela. ³±±
±±³/Ademar Jr. ³        ³           ³                                          ³±±
±±³ 		   ³		³			³                                          ³±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄ¿±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.            			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNC / Chamado  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ademar Jr.  ³21/07/11³00000017542/2011³-Localizacao Colombia-Criado a carga da Ta-³±±
±±³            ³        ³Chamado TDITZ9  ³ bela Auxiliar S030.                       ³±±
±±³L.Trombini  ³17/08/11³00000019483/2011³-Localizacao Argentina - Retirada pesquisa ³±±
±±³            ³        ³Chamado TDNFFT  ³ da tabela Auxiliar S016, pois estava      ³±±
±±³            ³        ³				 ³ realizando a pesquisa na propria tabela.  ³±±
±±³Luis Ricardo³04/10/11³00000015522/2011³Ajuste na carga das tabelas do Brasil para ³±±
±±³Cinalli     ³		³				 ³preencher a Filial da Tabela em Branco.    ³±±
±±³Ademar Jr.  ³05/10/11³00000017679/2011³-COL-Implementado na carga da Tabela S030  ³±±
±±³            ³        ³Chamado TDHI34  ³    os itens 005S, 006S e 007S.            ³±±
±±³Allyson M.  ³08/12/11³00000030952/2011³- Inclusao Tabela S032 do Brasil p/ codigo ³±±
±±³            ³        ³      	   TECLQG³  de movimentacao do homolognet.	   	     ³±±
±±³Allyson M.  ³09/12/11³00000030952/2011³- Correcao nos itens da tabelea S032 do    ³±±
±±³            ³        ³  		   TECLQG³  Brasil.	   	     					     ³±±
±±³Glaucia M.  ³28/12/11³				 ³-Localizacao Argentina - Modelo 2			 ³±±
±±³            ³        ³				 ³ remocao chamada da funcao Gp310TABARG	 ³±±
±±³Ademar Jr.  ³19/03/12³00000033617/2011³-COL-Ajustes na tabela S030, onde foram im-³±±
±±³            ³        ³Chamado TEGDi2  ³    plementado novos itens.                ³±±
±±³            ³07/04/12³00000000276/2012³-COL-Implementado mais item na tabela S030:³±±
±±³            ³        ³Chamado TEHDTY  ³    009S-Base IBC-Pagos No Salariales.     ³±±
±±³Allyson M.  ³23/07/12³00000018094/2012³- Inclusao do item 013 na tabela auxiliar  ³±±
±±³            ³        ³          TFJLCZ³  S019 do Brasil.   					     ³±±
±±³Ademar Jr.  ³11/01/13³Prj.: M12RH02   ³-BRA-Implementado a Tabela S018 (Fornecedo-³±±
±±³            ³        ³Req.: REQ127_001³     res de Beneficios)                    ³±±
±±³Marcelo Far.³15/01/13³Prj.: M12RH02   ³-BRA-Atualizando a Tabela S018 (Fornecedo- ³±±
±±³            ³        ³Req.: REQ127_004³     res de Beneficios)                    ³±±
±±³Emerson Camp³29/05/13³00000012005/2013³-BRA-Inclusao tabela S051 - Tipo de Fatos  ³±±
±±³            ³        ³THFBY2          ³     Relevantes.                           ³±±
±±³Emerson Camp³30/07/13³00000012038/2013³-BRA-Inclusao tabela S053 - Tipo de Estabi-³±±
±±³            ³        ³THFBYP          ³     lidades.                              ³±±
±±³Glaucia M.  ³31/07/13³THFBY2          ³-BRA-Adequacoes eSocial                    ³±±
±±³Emerson Camp³06/08/13³00000012007/2013³-BRA-Inclusao tabela S047 - Tipo de Rubri- ³±±
±±³            ³        ³THFBY3          ³     cas.                                  ³±±
±±³Emerson Camp³19/08/13³00000011996/2013³-BRA-Inclusao tabela S048 - Tipo de Afasta-³±±
±±³            ³        ³THFBXN          ³     mentos.                               ³±±
±±³Glaucia M.  ³06/09/13³00000012029/2013³-BRA - eSocial - Campos SRA - carga tabelas³±±
±±³            ³        ³THFBYI          ³S47, S54 e S55.                            ³±±
±±³Emerson Camp³06/08/13³00000012007/2013³-BRA-Correção tabela S047 - Tipo de Rubri- ³±±
±±³            ³        ³THFBY3          ³     cas.                                  ³±±
±±³Glaucia M.  ³17/09/13³00000024225/2013³-BRA - eSocial - Ajuste na carga de tabela ³±±
±±³            ³        ³THUXM9          ³Estabilidade - S053 e criacao tabela 56.   ³±±
±±³Emerson Camp³23/09/13³00000024156/2013³-BRA-Novo campo para a tabela S032 - Tipo  ³±±
±±³            ³        ³THUVSP          ³     de rescisões                          ³±±  
±±³marcia Moura³27/09/13³THURS4          ³  Correção de um pipe e liberação pacote   ³±± 
±±³Alfredo Med.³30/09/13³Prj.: COL11.8_RH³-COL-Generar automáticamente las tablas    ³±±
±±³            ³        ³Req.: 239604    ³     alfanuméricas S009, S027, S030, S031, ³±± 
±±³            ³        ³				 ³	  S032, S033, S034 y S037 excluir S022	 ³±± 
±±³            ³        ³				 ³	  y S023 para el País COL	 			 ³±± 
±±³Eversom jr  ³03/10/13³Prj:M_RH001     ³-BRA-INCLUSAO: S100,S101,S102,S104,S105,   ³±±
±±³            ³        ³REQ.002097      ³  S106,S107,S108                           ³±±
±±³Alfredo Med.³28/11/13³Prj.: COL11.8_RH³-COL-Borrado y regeneracion de Tablas      ³±±
±±³            ³        ³Req.: 239604    ³     alfanuméricas S009, S027, S030, S031, ³±± 
±±³            ³        ³                ³     S032, S033, S034 y S037  para  COL.	 ³±±  
±±³Fabricio    ³04/12/13³Prj.: M_RH001   ³-GSP-Ajustes para gerar o GpeTab como GSP  ³±±
±±³Amaro       ³        ³Req.: 002098    ³     caso parametro MV_GSPUBL = 3          ³±±
±±³Emerson Camp³02/01/14³00000031829/2013³-BRA-Ajuste na tabela S053 - Tipo de Esta- ³±±
±±³            ³        ³TIC261          ³     bilidades p/ atender fase 2-eSocial.  ³±±
±±³Alessandro S³03/01/14³00000013941/2013³-BRA-INCLUSAO: S057 e tratamento para S054 ³±±
±±³Emerson Camp³07/01/14³00000030986/2013³-BRA-Ajuste na tabela S047 - Tipo de Rubri-³±±
±±³            ³        ³TIBOYU          ³     cas p/ atender fase 2-eSocial.        ³±±
±±³Emerson Camp³13/01/14³00000000803/2014³-BRA-Criano nova categoriA S049 - Catego-  ³±±
±±³            ³        ³TIFBL9          ³     ria de trabalhadores na fase 2-eSocial³±±
±±³Fabricio    ³20/01/14³Prj.: M_RH001   ³-GSP-Criado carga inicial para tabela S112 ³±±
±±³Amaro       ³        ³Req.: 002100    ³                                           ³±± 
±±³Alessandro S³23/01/14³00000031053/2013³Ajuste para correto tratamento na tabela   ³±±
±±³            ³        ³TIBPSG          ³S054 alterando informacoes conforme fase 2 ³±±   
±±³            ³        ³                ³eSocial.                                   ³±±
±±³Alessandro S³29/01/14³00000030986/2013³-BRA-Ajuste na tabela S047 - Rubricas.     ³±±
±±³Glaucia M.  ³05/02/14³TIEFTY          ³-BRA - eSocial - Ajuste na carga de tabela.³±±
±±³Glaucia M.  ³18/02/14³00000004960/2014³-BRA - eSocial - Insercao de condicional   ³±±
±±³            ³        ³TIIL14          ³para cargas.                               ³±±
±±³Ademar Jr.  ³28/02/14³Prj.M_RH001     ³#GSP-Ajuste de tabelas do GSP-MP:          ³±±
±±³            ³        ³Req.002100/2101 ³ A partir da tabela auxiliar S100          ³±±
±±³            ³        ³                ³                                           ³±±
±±³Mariana M.  ³16/06/14³TII100  	     ³Adequação eSocial para base Gestão Publica ³±±
±±³Claudinei S.³01/08/14³TPRLZ6          ³Ajuste que as tabelas S054 e S055 sejam    ³±±
±±³            ³        ³                ³carregadas tambem para quem nao aplicou o  ³±±
±±³            ³        ³                ³pacote do eSocial.                         ³±±
±±³Equipe      ³22/09/14³Prj. M_RH001    ³-GSP-Ajuste para trabalhar conforme neces- ³±±
±±³ RH-GSP     ³        ³                ³ sidade da Gestao Publica (MP-MT).         ³±±
±±³Mariana M.  ³28/10/14³TQWT39  	     ³Ajuste ortográfico na palavra Suspensão da ³±±
±±³            ³        ³                ³tabela S051 – Tipo de Fatos Relevantes	 ³±±
±±³Marcia Moura³26/05/15³ TRVNM7         ³Adapatacao eSocial leiaute 2.0             ³±±
±±³Christiane V³27/05/15³        TII100  ³Adapatacao eSocial leiaute 2.1             ³±±     
±±³Marcia Moura|11/05/16³          TUYNYQ³Adaptacoes´para carga inicial - 1005 a 1080³±±  
±±³Marcia Moura³24/11/2016³MRH-2369        ³Inclusao dos controles para  Audesp         ³±±
±±³Marcia Moura³24/11/2016³MRH-19        ³Inclusao dos controles para  Audesp         ³±±
±±³Oswaldo Leite³15/03/2017³MRH-8761 As tabelas S070,71 e 72 já existiam na V12. Por isto,³±±
±±³                         renomeamos elas para S121,122 e 123                           ³±±
±±³Eduardo Vicent.³03/04/2017³ MRH-8170³ Saneamento eSocial para versao 2.2		     ³±±
±±³Marcia Moura.   ³30/06/2017³ DRHESOCP-532³ Correcao da Tabela S054                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GpTABCRG()

Local cMsgCompl := ""
Private cGsPubl	:= "1"  //1=BRASIL | 2=CAIXA | 3=GESTAO PUBLICA SIGAVDF 
Private lAudesp := .F. // .F.- Nao / .T.- Sim
 
//Verifica se eh Gestao Publica                                 ³
cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGsPubl := "3"
   cMsgCompl := " GSP"
EndIf

lAudesp := SuperGetMv('MV_AUDESP',, .F.)


If cPaisLoc == "PTG"
	Gp310TABPTG()
ElseIf cPaisLoc == "ANG"
	Gp310TABANG()
//ElseIf cPaisLoc == "ARG"
//	Gp310TABARG()
ElseIf cPaisLoc == "COL"
	Gp310TABCOL()
ElseIf cPaisLoc == "VEN"
	Gp310TABVEN()
ElseIf ( cPaisLoc == "MEX" )
	Gp310TABMEX()
ElseIf cPaisLoc == "PER"
	Processa( {|lEnd| Gp310TABPER(), "Cargamento de Tablas... Aguarde!" })
ElseIf cPaisLoc == "EQU"
	Processa( {|lEnd| Gp310TabEQU(), "Cargamento de Tablas... Aguarde!" })
ElseIf cPaisLoc == "BRA"
	Processa( {|lEnd| Gp310TABBRA(), "Carregamento de Tabelas "+cMsgCompl+"... Aguarde!" })
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABPTGºAutor³ Kelly Soares       º Data ³  30/06/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabelas auxiliares padroes.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PORTUGAL                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rogerio     ³14/08/08³151449³Alteracao da GP310PTG p/preencher tabelas ³±±
±±³Melonio     ³        ³151451³padroes de Portugal-Relatorios Anuais.    ³±±
±±³            ³        ³151453³Quadro de Pessoal/Balanco Anual/Mod.10 IRS³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp310TABPTG()

Local aTabela  := {}
Local cFilRCC  := xFilial("RCC")
Local cFilRCB  := xFilial("RCB")
Local cNomeArq :=	""
Local nI		:=	0

DbSelectArea("RCB")
DbSetOrder(3)
lAchou := dbSeek(cFilRCB+'DESCRICAO '+'S011')
If lAchou .And. RCB_TAMAN <= 50
	RecLock("RCB",.F.)
	RCB->RCB_TAMAN := 90
	MsUnLock("RCB")
EndIf

DbSetOrder(1)
If !dbSeek(cFilRCB+'S011')

	cNomeArq := 'S011'
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','01','CODIGO'   ,'CODIGO'      ,'C', 2,0,'@!'      ,'NAOVAZIO()'               ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','02','DESCRICAO','DESCRICAO'   ,'C',90,0,'@!'      ,'NAOVAZIO()'               ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','03','DIASCONTR','VIG.CONTRATO','N', 4,0,'@E 9,999','POSITIVO().AND.NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','04','MINDCONTR','MINIMO  DIAS','N', 4,0,'@E 9,999','POSITIVO().AND.NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','05','MAXDCONTR','MAXIMO DIAS' ,'N', 4,0,'@E 9,999','POSITIVO().AND.NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','06','QTDRENOV' ,'RENOVACOES'  ,'N', 4,0,'@E 9,999','POSITIVO().AND.NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','07','PRAZOMIN' ,'PRAZO MINIMO','N', 4,0,'@E 9,999','POSITIVO()'               ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','08','PRAZOMAX' ,'PRAZO MAXIMO','N', 4,0,'@E 9,999','POSITIVO()'               ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','09','TIPO_QDP' ,'QDR. PESSOAL','C', 1,0,'@!','VAZIO() .OR. If(PERTENCE("12348"),.T.,(Alert("Informe apenas 1,2,3,4,8 ou deixe o campo vazio","Atencao"),.F.))' ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','10','TIPO_BSO' ,'BAL. SOCIAL' ,'C', 1,0,'@!','VAZIO() .OR. If(PERTENCE("123"),.T.,(Alert("Informe apenas 1,2,3 ou deixe o campo vazio","Atencao"),.F.))'       ,'','001'} )
	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Else 
	DbSelectArea("RCB")
	DbSetOrder(3)
	If dbSeek(cFilRCB+'TIPO_QDP')
		If Alltrim(RCB->RCB_CODIGO)=='S011' .And. Alltrim(RCB->RCB_VALID) <> 'VAZIO() .OR. If(PERTENCE("12348"),.T.,(Alert("Informe apenas 1,2,3,4,8 ou deixe o campo vazio","Atencao"),.F.))'
			RecLock('RCB',.F.)
            RCB->RCB_VALID:='VAZIO() .OR. If(PERTENCE("12348"),.T.,(Alert("Informe apenas 1,2,3,4,8 ou deixe o campo vazio","Atencao"),.F.))'
           	MsUnlock()
	    Endif
	Endif
	If dbSeek(cFilRCB+'TIPO_BSO')
		If Alltrim(RCB->RCB_CODIGO)=='S011' .And. Alltrim(RCB->RCB_VALID) <> 'VAZIO() .OR. If(PERTENCE("12348"),.T.,(Alert("Informe apenas 1,2,3 ou deixe o campo vazio","Atencao"),.F.))'
			RecLock('RCB',.F.)
            RCB->RCB_VALID:='VAZIO() .OR. If(PERTENCE("123"),.T.,(Alert("Informe apenas 1,2,3 ou deixe o campo vazio","Atencao"),.F.))'
           	MsUnlock()
	    Endif
	Endif
Endif

DbSelectArea("RCC")
DbSetOrder(1)	//-RCC_FILIAL+RCC_CODIGO+RCC_FIL+RCC_CHAVE+RCC_SEQUEN
lAchou := dbSeek(cFilRCC+'S011')
If lAchou .And. SubStr(RCC_CONTEU,1,2)=="01"
	While !Eof() .And. RCC_FILIAL+RCC_CODIGO==cFilRCC+'S011'
		RecLock("RCC",.F.)
		dbDelete()
		MsUnLock("RCC")
		dbSkip()
	EndDo
	lAchou := .F.
EndIf
If !lAchou
	aTabela	:=	{}
	cNomeArq := 'S011'
																//           1         2         3         4         5         6         7         8         9
																//12123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123412341234123412341234
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','10CONTRATO DE TRABALHO SEM TERMO                                                               0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','11CONTRATO DE TRABALHO PARA PRESTACAO SUBORDINADA DE TELETRABALHO SEM TERMO                    0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','12CONTRATO DE TRABALHO EM COMISSAO DE SERVICO SEM TERMO                                        0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','13CONTRATO DE TRABALHO INTERMITENTE SEM TERMO                                                  0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','14CONTRATO DE TRABALHO POR TEMPO INDETERMINADO PARA CEDENCIA TEMPORARIA                        0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','20CONTRATO DE TRABALHO COM TERMO CERTO                                                         0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','21CONTRATO DE TRABALHO PARA PRESTACAO SUBORDINADA DE TELETRABALHO COM TERMO CERTO              0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','22CONTRATO DE TRABALHO EM COMISSAO DE SERVICO COM TERMO CERTO                                  0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','23CONTRATO DE TRABALHO TEMPORARIO COM TERMO CERTO                                              0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','30CONTRATO DE TRABALHO COM TERMO INCERTO                                                       0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','31CONTRATO DE TRABALHO PARA PRESTACAO SUBORDINADA DE TELETRABALHO COM TERMO INCERTO            0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','32CONTRATO DE TRABALHO EM COMISSAO DE SERVICO COM TERMO INCERTO                                0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','33CONTRATO DE TRABALHO TEMPORARIO COM TERMO INCERTO                                            0   0   0   0   0   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','80OUTRA SITUACAO                                                                               0   0   0   0   0   0'})
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S013')
	cNomeArq := 'S013'
	aTabela	:=	{}
	aAdd( aTabela, { cFilRCB,cNomeArq,'NIVEIS QUALIFICACAO','01','CODIGO'   ,'CODIGO'   ,'C', 1,0,'@!','NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'NIVEIS QUALIFICACAO','02','DESCRICAO','DESCRICAO','C',50,0,'@!','NAOVAZIO()','','001'} )
	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S013')
	aTabela	:=	{}
	cNomeArq := 'S013'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','1PRATICANTES / APRENDIZES'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','2PROFISSIONAIS NAO QUALIFICADOS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','3PROFISSIONAIS SEMI-QUALIFICADOS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','4PROFISSIONAIS ALTAMENTE QUALIFICADOS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','5QUADROS INTERMEDIO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','6QUADROS MEDIOS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','7QUADROS SUPERIORES'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','8DIRIGENTES'})
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S021')
	aTabela := {}
	cNomeArq := 'S021'
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE RESCISAO','01','CODIGO'		,'CODIGO'		,'C',2	,0,'@!','NAOVAZIO()'	,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE RESCISAO','02','DESCRICAO'	,'DESCRICAO'	,'C',100,0,'@!','NAOVAZIO()'	,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE RESCISAO','03','DIUTURNI'	,'DIUTURNIDADE'	,'C',1	,0,'@!','PERTENCE("SN")','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE RESCISAO','04','SUBALIMEN'	,'SUB.ALIMENT.'	,'C',1	,0,'@!','PERTENCE("SN")','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE RESCISAO','05','SUBFERIAS'	,'SUB.FER.PROP'	,'C',1	,0,'@!','PERTENCE("SN")','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE RESCISAO','06','SUBNATAL'	,'SUB.NAT.PROP'	,'C',1	,0,'@!','PERTENCE("SN")','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE RESCISAO','07','INDEMNIZ'	,'INDEMNIZACAO'	,'C',1	,0,'@!','PERTENCE("SN")','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE RESCISAO','08','AVISOPREV'	,'AVISO PREVIO'	,'C',1	,0,'@!','PERTENCE("SN")','','001'} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S021')
	aTabela	:=	{}
	cNomeArq := 'S021'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01CADUCIDADE POR TERMO DO CONTRATO A TERMO CERTO - ARTIGO 388                                         SSSS01N'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02CADUCIDADE POR TERMO DO CONTRATO A TERMO INCERTO - ARTIGO 389                                       SSSS01N'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03CADUCIDADE DO CONTRATO POR MORTE DO EMPREGADOR E EXTINCAO OU ENCERRAMENTO DA EMPRESA - ARTIGO 390   SSSS02N'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04CADUCIDADE DO CONTRATO POR INSOLVENCIA E RECUPERACAO DA EMPRESA - ARTIGO 391                        SSSS04N'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05CADUCIDADE COM A REFORMA DO TRABALHADOR POR VELHICE - ARTIGO 392                                    SSSS  N'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06INICIATIVA DO EMPREGADOR COM JUSTA CAUSA SUBJECTIVA DE DESPEDIMENTO - ARTIGO 396                    SSSS  N'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07INICIATIVA DO EMPREGADOR COM JUSTA CAUSA OBJECTIVA DE DESPEDIMENTO ( COLETIVO ) - ARTIGO 397        SSSS01S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08DESPEDIMENTO POR EXTINCAO DO POSTO DE TRABALHO - ARTIGO 402                                         SSSS06S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','09DESPEDIMENTO POR INADAPTACAO DO TRABALHADOR - ARTIGO 405                                            SSSS07S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','10INICIATIVA DO TRABALHADOR COM JUSTA CAUSA DE RESOLUCAO - ARTIGO 441                                 SSSS  N'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','11POR DENUNCIA - ARTIGO 447                                                                           SSSS  S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','12MUTUO ACORDO                                                                                        SSSS  S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','13REFORMA POR INVALIDEZ                                                                               SSSS  S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','14REFORMA ANTECIPADA                                                                                  SSSS  S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','15PRE-REFORMA                                                                                         SSSS  S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','016','16FALECIMENTO                                                                                         SSSS  S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','017','17ANTECIPACAO DA CESSACAO A TERMO CERTO                                                               SSSS  S'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','018','18ANTECIPACAO DA CESSACAO A TERMO INCERTO                                                             SSSS  S'})


	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)

		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S023')
	aTabela	:=	{}
	cNomeArq := 'S023'
	aAdd( aTabela, {cFilRCB,cNomeArq,'REMUNERACAO DO QUADRO DE PESSOAL','01','CODIGO'   ,'CODIGO'   ,'C',2,0,'@!','NAOVAZIO()','','001'} )
	aAdd( aTabela, {cFilRCB,cNomeArq,'REMUNERACAO DO QUADRO DE PESSOAL','02','DESCRICAO','DESCRICAO','C',40,0,'@!','NAOVAZIO()','','001'} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S023')
	aTabela	:=	{}
	cNomeArq := 'S023'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','01','01SALARIO BASE'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','02','02TRABALHO SUPLEMENTAR'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','03','03PREMIOS E SUBSIDIOS REGULARES'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','04','04PRESTACOES IRREGULARES'})
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S024')
	aTabela	:=	{}
	cNomeArq := 'S024'

	aAdd( aTabela, {cFilRCB,cNomeArq,'PAISES','01','CODIGO'   ,'CODIGO'     ,'C',2,0,'@!','NAOVAZIO()','','002'} )
	aAdd( aTabela, {cFilRCB,cNomeArq,'PAISES','02','DESCRICAO','DESCRICAO'  ,'C',30,0,'@!','NAOVAZIO()','','002'} )
	aAdd( aTabela, {cFilRCB,cNomeArq,'PAISES','03','TPNACION' ,'TIPO NACION','C',2,0,'@!','NAOVAZIO()','S25','002'} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If dbSeek(cFilRCC+'S024')
	If Substr(RCC->RCC_CONTEU, 1, 2) == '01'
	    While RCC->(!Eof()) .And. RCC_CODIGO == 'S024'
			RecLock("RCC",.F.,.T.)
			dbDelete( )
	    	MsUnlock()
	    	RCC->(DBSKIP())
		End
	Endif
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S024')
	aTabela	:=	{}
	cNomeArq := 'S024'

	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','ADAndorra                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','AEEmiratos Árabes Unidos        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','AFAfeganistão                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','AGAntígua e Barbuda             04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','AIAnguila                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','ALAlbânia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','AMArménia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','ANAntilhas Holandesas           04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','AOANGOLA                        02'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','AQAntárctica                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','ARArgentina                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','ASSamoa Americana               04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','ATÁUSTRIA                       01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','AUAustrália                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','AWAruba                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','016','AXIlhas Aland                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','017','AZAzerbaijão                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','018','BABósnia-Herzegovina            04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','019','BBBarbados                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','020','BDBangladesh                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','021','BEBÉLGICA                       01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','022','BFBurkina Faso                  04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','023','BGBULGÁRIA                      01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','024','BHBarém                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','025','BIBurundi                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','026','BJBenim                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','027','BLSão Bartolomeu                04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','028','BMBermudas                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','029','BNBrunei Darussalam             04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','030','BOBolívia (Est.Plurinac.)       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','031','BRBRASIL                        03'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','032','BSBahamas	                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','033','BTButão                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','034','BVIlha Bouvet                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','035','BWBotswana                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','036','BYBielorrússia                  04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','037','BZBelize                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','038','CACanadá                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','039','CCIlhas Cocos (Keeling)         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','040','CDCongo (Rep.Democrática)       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','041','CFCentro-Africana (República)   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','042','CGCongo                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','043','CHSuiça                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','044','CICosta do Marfim               04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','045','CKIlhas Cook                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','046','CLChile                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','047','CMCamarões                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','048','CNChina                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','049','COColômbia                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','050','CRCosta Rica                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','051','CUCuba                          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','052','CVCABO VERDE                    02'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','053','CXIlha Christmas                04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','054','CYCHIPRE                        01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','055','CZREPUBLICA CHECA               01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','056','DEALEMANHA                      01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','057','DJJibuti                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','058','DKDINAMARCA                     01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','059','DMDomínica                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','060','DORepública Dominicana          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','061','DZArgélia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','062','ECEquador                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','063','EEESTONIA                       01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','064','EGEgipto                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','065','EHSara Ocidental                04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','066','EREritreia                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','067','ESESPANHA                       01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','068','ETEtiópia	                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','069','FIFINLANDIA                     01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','070','FJIlhas Fiji                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','071','FKIlhas Falkland (Malvinas)     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','072','FMMicronésia (Estados Federados)04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','073','FOIlhas Faroé                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','074','FRFRANCA                        01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','075','GAGabão                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','076','GBREINO UNIDO                   01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','077','GDGranada	                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','078','GEGeórgia	                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','079','GFGuiana Francesa               04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','080','GGGuernsey                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','081','GHGana                          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','082','GIGibraltar                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','083','GLGronelândia                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','084','GMGâmbia                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','085','GNGuiné                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','086','GPGuadalupe                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','087','GQGuiné Equatorial              04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','088','GRGRECIA                        01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','089','GSGeórgia do Sul                04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','090','GTGuatemala                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','091','GUGuam                          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','092','GWGUINE-BISSAU                  02'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','093','GYGuiana                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','094','HKHong Kong                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','095','HMIlha Heard/Ilhas Mcdonald     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','096','HNHonduras                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','097','HRCroácia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','098','HTHaiti                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','099','HUHUNGRIA                       01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','100','IDIndonésia                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','101','IEIRLANDA                       01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','102','ILIsrael                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','103','IMIlha de Man                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','104','INÍndia                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','105','IOTer. Britânico Oc. Índico     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','106','IQIraque                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','107','IRIrão (República Islâmica)     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','108','ISIslândia                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','109','ITITALIA                        01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','110','JEJersey                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','111','JMJamaica                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','112','JOJordânia                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','113','JPJAPAO                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','114','KEQuénia                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','115','KGQuirguizistão                 04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','116','KHCamboja	                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','117','KIKiribati                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','118','KMComores                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','119','KNSão Cristóvão e Nevis         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','120','KPCoreia (Rep.Popular Democr.)  04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','121','KRCoreia (República da)         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','122','KWKuwait                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','123','KYIlhas Caimão                  04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','124','KZCazaquistão                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','125','LALaos (Rep.Popular Democr.)    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','126','LBLíbano                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','127','LCSanta Lúcia                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','128','LILiechtenstein                 04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','129','LKSri Lanka                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','130','LRLibéria                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','131','LSLesoto                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','132','LTLITUANIA                      01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','133','LULUXEMBURGO                    01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','134','LVLETONIA                       01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','135','LYLíbia (Jamahiriya Árabe)      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','136','MAMarrocos                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','137','MCMónaco                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','138','MDMoldova (República de)        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','139','MEMontenegro                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','140','MFSão Martinho                  04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','141','MGMadagáscar                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','142','MHIlhas Marshall                04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','143','MKMacedónia                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','144','MLMali                          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','145','MMMyanmar                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','146','MNMongólia                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','147','MOMacau                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','148','MPIlhas Marianas do Norte       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','149','MQMartinica                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','150','MRMauritânia                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','151','MSMonserrate                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','152','MTMalta                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','153','MUMaurícias                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','154','MVMaldivas                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','155','MWMalawi                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','156','MXMéxico                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','157','MYMalásia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','158','MZMOCAMBIQUE                    02'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','159','NANamíbia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','160','NCNova Caledónia                04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','161','NENiger                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','162','NFIlha Norfolk                  04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','163','NGNigéria                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','164','NINicarágua                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','165','NLPaíses Baixos                 04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','166','NONoruega                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','167','NPNepal                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','168','NRNauru                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','169','NUNiue                          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','170','NZNova Zelândia                 04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','171','OMOmã                           04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','172','PAPanamá                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','173','PEPeru                          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','174','PFPolinésia Francesa            04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','175','PGPapuásia-Nova Guiné           04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','176','PHFilipinas                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','177','PKPaquistão                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','178','PLPOLONIA                       01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','179','PMSão Pedro e Miquelon          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','180','PNPitcairn                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','181','PRPorto Rico                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','182','PSTerritório Palestiniano Ocup. 04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','183','PTPORTUGAL                      01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','184','PWPalau                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','185','PYParaguai                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','186','QACatar                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','187','REReunião                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','188','ROROMENIA                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','189','RSSérvia                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','190','RURUSSIA                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','191','RWRuanda                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','192','SAArábia Saudita                04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','193','SBIlhas Salomão                 04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','194','SCSeychelles                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','195','SDSudão                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','196','SESUECIA                        01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','197','SGSingapura                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','198','SHSanta Helena                  04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','199','SIESLOVENIA                     01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','200','SJSvalbard e Ilha Jan Mayen     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','201','SKESLOVÁQUIA                    01'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','202','SLSerra Leoa                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','203','SMSão Marino                    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','204','SNSenegal                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','205','SOSomália                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','206','SRSuriname                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','207','STSAO TOME E PRINCIPE           02'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','208','SVEl Salvador                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','209','SYSíria (República Árabe da)    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','210','SZSuazilândia                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','211','TCIlhas Turcas e Caicos         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','212','TDChade                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','213','TFTerritório Franceses do Sul   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','214','TGTogo                          04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','215','THTailândia                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','216','TJTajiquistão                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','217','TKTokelau                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','218','TLTimor Leste                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','219','TMTurquemenistão                04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','220','TNTunísia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','221','TOTonga                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','222','TRTurquia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','223','TTTrindade e Tobago             04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','224','TVTuvalu                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','225','TWTaiwan (Província da China)   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','226','TZTanzânia (República Unida)    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','227','UAUcrânia                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','228','UGUganda                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','229','UMIlhas Menores Distantes EUA   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','230','USESTADOS UNIDOS AMERICA(EUA)   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','231','UYUruguai                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','232','UZUsbequistão                   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','233','VASanta Sé (Cid.Est.Vaticano)   04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','234','VCSão Vicente e Granadinas      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','235','VEVenezuela                     04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','236','VGIlhas Virgens (Britânicas)    04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','237','VIIlhas Virgens (EUA)           04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','238','VNVietname                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','239','VUVanuatu                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','240','WFWallis e Futuna (Ilhas)       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','241','WSSamoa                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','242','YEIémen                         04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','243','YTMayotte                       04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','244','ZAÁfrica do Sul                 04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','245','ZMZâmbia                        04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','246','ZWZimbabwe                      04'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','247','APApátrida                      04'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S025')
	aTabela	:=	{}
	cNomeArq := 'S025'
   	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPO NACIONALIDADE','01','TPNAC '     ,'TP NACIONAL.'  ,'C',2,0,'@!','NAOVAZIO()'    ,'','001'} )
	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPO NACIONALIDADE','02','DESNAC'     ,'DESC.NACION.'  ,'C',30,0,'@!','NAOVAZIO()'    ,'','001'} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S025')
	aTabela	:=	{}
	cNomeArq := 'S025'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01PAISES DA UNIAO EUROPEIA'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02PAISES AFRICANOS DE LINGUA OFICIAL'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03BRASIL'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04OUTROS PAISES'})
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S026')
	aTabela	:=	{}
	cNomeArq := 'S026'
   	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPO RENDIMENTO IRS','001','CODIGO'   ,'CODIGO'   ,'C',003,0,'@!','NAOVAZIO()','',''} )
   	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPO RENDIMENTO IRS','002','DESCRICAO','DESCRICAO','C',100,0,'@!','NAOVAZIO()','',''} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S026')
	aTabela	:=	{}
	cNomeArq := 'S026'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','A  TRABALHO DEPENDENTE'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','B  RENDIMENTOS EMPRESARIAIS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','E  OUTROS RENDIMENTOS DE CAPITAIS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','EE SALDOS CREDORES C/C (ARTIGO 12)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','F  PREDIAIS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','G  INCREMENTOS PATRIMONIAIS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','H  PENSOES'})
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S027')
	aTabela	:=	{}
	cNomeArq := 'S027'
   	aAdd( aTabela, {cFilRCB,cNomeArq,'CLASSIFICACAO IRS','01','CODIGO'   ,'CODIGO'   ,'C',002,0,'@!','NAOVAZIO()','',''} )
   	aAdd( aTabela, {cFilRCB,cNomeArq,'CLASSIFICACAO IRS','02','DESCRICAO','DESCRICAO','C',120,0,'@!','NAOVAZIO()','',''} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S027')
	aTabela	:=	{}
	cNomeArq := 'S027'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','1 RENDIMENTO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','2 RETENCOES'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','3 DESCONTOS OBRIGATORIOS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','4 QUOTIZACOES SINDICAIS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','5 REMUNERACOES NAO SUJEITAS A IRS'})
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S028')
	aTabela	:=	{}
	cNomeArq := 'S028'
   	aAdd( aTabela, {cFilRCB,cNomeArq,'FORMACAO ESCOLAR','01','CODIGO ','CODIGO'  	,'C',  3,0,'@!','NAOVAZIO()','',''} )
   	aAdd( aTabela, {cFilRCB,cNomeArq,'FORMACAO ESCOLAR','02','DESCRICAO','DESCRICAO','C',60,0,'@!','NAOVAZIO()','',''} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S028')
	aTabela	:=	{}
	cNomeArq := 'S028'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','111Nao sabe ler nem escrever'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','112Sabe ler e escrever sem possuir o 1o. Ciclo do Ensino Basico'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','2111o. Ciclo do Ensino Basico (Ensino Primario 4a. classe)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','2121o. Ciclo do Ensino Basico com cursos de Indole Profissional'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','2212o. Ciclo do Ensino Basico (Ensino Preparatorio, Telescola ou antigo 2o. ano do Liceu)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','2222o. Ciclo do Ensino Basico com cursos de Indole Profissional'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','2313o. Ciclo do Ensino Basico (antigo 5o. ano do Liceu, ou 9o. ano unificado)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','232Ensino Tecnico: Curso Geral Comercial'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','2333o. Ciclo do Ensino Basico com cursos de Indole Profissional'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','234Cursos das Escolas Profissionais - Nivel II'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','311Ensino Secundario (12o. ano) ou equivalente com cursos de Indole Profissional'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','312Ensino Secundario Tecnico Complementar'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','313Ensino Secundario Tecnico-Profissional'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','314Cursos das Escolas Profissionais - Nivel III'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','414Formacao de professores/formadores e ciencias da educacao'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','421Artes '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','422Humanidades '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','431Ciencias sociais e do comportamento '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','432Informacao e jornalismo '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','434Ciencias empresariais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','438Direito '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','442Ciencias da vida '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','444Ciencias fisicas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','446Matematica e estatistica '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','452Engenharia e tecnicas afins '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','454Industrias transformadoras '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','458Arquitectura e construcao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','462Agricultura, silvicultura e pescas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','464Ciencias veterinarias '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','472Saude '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','476Servicos sociais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','481Servicos pessoais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','484Servicos de transporte '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','485Proteccao do ambiente '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','486Servicos de seguranca '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','499Desconhecido ou nao especificado '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','514Formacao de professores/formadores e ciencias da educacao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','521Artes '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','522Humanidades '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','531Ciencias sociais e do comportamento '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','532Informacao e jornalismo '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','534Ciencias empresariais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','538Direito '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','542Ciencias da vida '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','544Ciencias fisicas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','546Matematica e estatistica '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','552Engenharia e tecnicas afins '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','554Industrias transformadoras '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','558Arquitectura e construcao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','562Agricultura, silvicultura e pescas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','564Ciencias veterinarias '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','572Saude '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','576Servicos sociais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','581Servicos pessoais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','584Servicos de transporte'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','585Proteccao do ambiente '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','586Servicos de seguranca '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','599Desconhecido ou nao especificado '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','614Formacao de professores/formadores e ciencias da educacao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','621Artes '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','622Humanidades '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','631Ciencias sociais e do comportamento '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','632Informacao e jornalismo '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','634Ciencias empresariais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','638Direito '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','642Ciencias da vida '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','644Ciencias fisicas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','646Matematica e estatistica '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','652Engenharia e tecnicas afins '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','654Industrias transformadoras '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','658Arquitectura e construcao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','662Agricultura, silvicultura e pescas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','664Ciencias veterinarias '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','672Saude '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','676Servicos sociais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','681Servicos pessoais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','684Servicos de transporte'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','685Proteccao do ambiente '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','686Servicos de seguranca '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','699Desconhecido ou nao especificado '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','714Formacao de professores/formadores e ciencias da educacao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','721Artes '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','722Humanidades '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','731Ciencias sociais e do comportamento '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','732Informacao e jornalismo '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','734Ciencias empresariais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','738Direito '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','742Ciencias da vida '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','744Ciencias fisicas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','746Matematica e estatistica '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','752Engenharia e tecnicas afins '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','754Industrias transformadoras '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','758Arquitectura e construcao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','762Agricultura, silvicultura e pescas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','764Ciencias veterinarias '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','772Saude '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','776Servicos sociais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','781Servicos pessoais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','784Servicos de transporte'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','785Proteccao do ambiente '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','786Servicos de seguranca '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','799Desconhecido ou nao especificado '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','814Formacao de professores/formadores e ciencias da educacao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','821Artes '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','822Humanidades '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','831Ciencias sociais e do comportamento '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','832Informacao e jornalismo '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','834Ciencias empresariais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','838Direito '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','842Ciencias da vida '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','844Ciencias fisicas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','846Matematica e estatistica '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','852Engenharia e tecnicas afins '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','854Industrias transformadoras '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','858Arquitectura e construcao '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','862Agricultura, silvicultura e pescas '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','864Ciencias veterinarias '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','872Saude '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','876Servicos sociais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','881Servicos pessoais '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','884Servicos de transporte'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','885Proteccao do ambiente '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','886Servicos de seguranca '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','899Desconhecido ou nao especificado '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With StrZero(nI,3) // aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S029')
	aTabela	:=	{}
	cNomeArq := 'S029'
   	aAdd( aTabela, {cFilRCB,cNomeArq,'PROFISSOES','01','CODIGO'   ,'CODIGO'   ,'C', 3,0,'@!','NAOVAZIO()','',''} )
   	aAdd( aTabela, {cFilRCB,cNomeArq,'PROFISSOES','02','DESCRICAO','DESCRICAO','C',60,0,'@!','NAOVAZIO()','',''} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S033')
	aTabela	:=	{}
	cNomeArq := 'S033'

	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPOS DE INDEMNIZACAO','01','CODINDE'  ,'CODIGO INDEMNIZACAO'      ,'C',2 ,0,'@!'           ,'','','' } )
	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPOS DE INDEMNIZACAO','02','DESCRICAO','DESCRICAO'                ,'C',60,0,'@!'           ,'','','' } )
	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPOS DE INDEMNIZACAO','03','DIASRETRI','DIAS RETRIBUICAO(DIAS)'   ,'N',6 ,2,'@E 999.99'    ,'','','' } )
	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPOS DE INDEMNIZACAO','04','ANTIGSUP' ,'ANTIGUIDADE SUPERIOR(MES)','N',4 ,0,'9999'         ,'','','' } )
	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPOS DE INDEMNIZACAO','05','ANTIGSUPA','ANTIGUIDADE SUPERIOR(ANO)','N',4 ,0,'9999'         ,'','','' } )
	aAdd( aTabela, {cFilRCB,cNomeArq,'TIPOS DE INDEMNIZACAO','06','MINIMOPAG','MINIMO A PAGAR'           ,'N',9 ,2,'@E 999,999.99','','','' } )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S033')
	aTabela	:=	{}
	cNomeArq := 'S033'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01CADUCIDADE DE CONTRATO A TERMO CERTO                          0.00   0   0     0.00'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02POR MORTE DO EMPREGADOR                                       0.00   0   0     0.00'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03EXTINCAO DA PESSOA COLECTIVA                                  0.00   0   0     0.00'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04ENCERRAMENTO DA EMPRESA                                       0.00   0   0     0.00'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05DESPEDIMENTO COLECTIVO                                        0.00   0   0     0.00'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06EXTINCAO DE POSTO DE TRABALHO                                 0.00   0   0     0.00'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07DESPEDIMENTO POR INADAPTACAO                                  0.00   0   0     0.00'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08RESOLUCAO PELO TRABALHADOR                                    0.00   0   0     0.00'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With StrZero(nI,3) // aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABANGºAutor³ Tiago Malta        º Data ³  29/07/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabela auxiliar padrao.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Angola                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp310TABANG()

Local aTabela  := {}
Local cFilRCC  := xFilial("RCC")
Local cFilRCB  := xFilial("RCB")
Local cNomeArq :=	"S001"
Local nI		:=	0

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+cNomeArq)
	aTabela	:=	{}
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01BENGO                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02BENGUELA                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03BIE                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04CABINGA                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05CUANDO-CUBANGO                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06KWANZA-NORTE                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07KWANZA-SUL                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08CUNENE                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','09HUAMBO                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','10HUILA                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','11LUANDA                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','12LUNDA-NORTE                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','13LUNDA-SUL                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','14MALANJE                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','15MOXICO                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','016','16NAMIBE                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','017','17UIGE                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','018','18ZAIRE                         '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABARGºAutor³ Kelly Soares       º Data ³  16/07/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabelas auxiliares padroes.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ARGENTINA                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp310TABARG()

Local aTabela  := {}
Local cFilRCC  := xFilial("RCC")
Local cFilRCB  := xFilial("RCB")
Local cNomeArq :=	""
Local nI		:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S011										                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S011')

	cNomeArq := 'S011'
	aAdd( aTabela, { cFilRCB,cNomeArq,'ESCALA DE VACACIONES','01','CODVAC'		,'CODIGO'		,'C' ,2 ,0 ,'@!'	,'NAOVAZIO()'	,'' ,'001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'ESCALA DE VACACIONES','02','DESCRIC'		,'DESCRIPCION'	,'C' ,20,0 ,'@!'	,''				,'' ,'001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'ESCALA DE VACACIONES','03','ANOATE'		,'ANO ATE'		,'N' ,2 ,0 ,'99'	,'POSITIVO()'	,'' ,'001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'ESCALA DE VACACIONES','04','DIASVAC'		,'DIAS VACAC'	,'N' ,3 ,0 ,'999'	,'POSITIVO()'	,'' ,'001'} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S011')

	aTabela	:=	{}
	cNomeArq := 'S011'

	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01ESCALA LCT           5 14'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','01ESCALA LCT          10 21'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','01ESCALA LCT          20 28'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','01ESCALA LCT          99 35'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S030										                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S030')
	aTabela	:=	{}
	cNomeArq := 'S030'
	aAdd( aTabela, { cFilRCB,cNomeArq,'AFIP IMPUESTO A LAS GANANCIAS','01','CODIGO'		,'CODIGO'		,'C' ,3 ,0 ,'@!'	,'NAOVAZIO()'	,'' ,'001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'AFIP IMPUESTO A LAS GANANCIAS','02','DESCRIC'	,'DESCRIPCION'	,'C' ,65,0 ,'@!'	,'NAOVAZIO()'	,'' ,'001'} )

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S030')
	aTabela	:=	{}
	cNomeArq := 'S030'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','019LIQUIDADAS POR LA ENTIDAD QUE ACTÚA COMO AGENTE DE RETNCIÓN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','027APELIDOS Y NOMBRES O DENOMINACION Y DOMICILIO              '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','035APELIDOS Y NOMBRES O DENOMINACION Y DOMICILIO              '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','043APELIDOS Y NOMBRES O DENOMINACION Y DOMICILIO              '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','078APELIDOS Y NOMBRES O DENOMINACION Y DOMICILIO              '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','094TOTALES DEL RUBRO 1 										   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','116APORTES JUBILATORIOS								           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','124APORTES PARA OBRAS SOCIALES Y COTAS MÉDICO ASISTENCIALES(TOTAL DEL RUBRO 11)'})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','132PRIMAS DE SEGURO PARA EL CASO DE MUERTE (TOTAL DEL RUBRO 12)                '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','140GASTOS DE SEPELIO (TOTAL DEL RUBRO 13)                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','159GASTOS ESTIMATIVOS DE CORREDORES Y VIAJANTES DE COMERCIO (MOVILIDAD, ETC.   '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','167OTRAS DEDUCCIONES(TOTAL DEL RUBRO 15)                      '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','175TOTAL DEL RUBRO 2 (SUMA DE LOS INCISOS A) AL F   		   '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','183RESULTADO NETO(DIFERENCIA ENTRE EL RUBRO 1 Y RUBRO 2)      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','191DONACIONES(HASTA EL LÍMITE DEL 5% DEL RUBRO 3) 			   '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','016','205DIFERENCIA(RUBRO 3 MENOS RUBRO 4)						   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','017','213DEDUCCION ESPECIAL										   '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','018','221GANANCIA NO IMPONIBLE							           '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','019','256CÓNYUGE                                                    '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','020','264HIJOS													   '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','021','272OTRAS CARGAS                                               '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','022','302TOTALES DEL RUBRO 6(SUMA DE LOS INCISOS A) B) Y C))        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','023','310GANACIAS NETAS SUJEITAS A IMPUESTO(DIFERENCIA ENTRE EL RUBRO 5 Y 6)         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','024','329TOTAL DEL IMPUESTO DETERMINADO							   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','025','345RETENCIONES EFECTUADAS EN EL PERIODO FISCAL QUE SE LIQUIDA '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','026','353REGÍMENES DE PROMOCÍON(REBAJA DE IMPUESTO, DIFERIMENTO U OUTROS)            '})
//  AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','027','361TOTALES DEL RUBRO 9(SUMA DE LOS INCISOS A) Y B))           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','028','388A FAVOR D.G.I.                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','029','393A FAVOR BENEFICIARIO                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','030','418a) CUOTAS MEDICO ASISTENCIALES                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','031','426b) CUOTAS MEDICO ASISTENCIALES                             '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','032','434TOTAL DEL RUBRO 11                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','033','507a) PRIMAS DE SEGURO                                        '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','034','515TOTAL DEL RUBRO 12                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','035','604a) GASTOS DE SEPELIO                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','036','612b) GASTOS DE SEPELIO                                       '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','037','620TOTAL DEL RUBRO 13                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','038','701a) DONACIONES                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','039','728b) DONACIONES                                              '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','040','736TOTAL DEL RUBRO 14                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','041','809a) OTRAS DEDUCIONES                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','042','817b) OTRAS DEDUCIONES                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','043','825c) OTRAS DEDUCIONES                                        '})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','044','833TOTAL DEL RUBRO 15(SUMA DE LOS INC. A) B)Y C)              '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AJUSTE NA TABELA S016 - RCB	 - RETIRADA DA PESQUISA 	    								                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "ARG"
	dbSelectArea("RCB")
	dbSetOrder(1)
	If RCB->( dbSeek(cFilRCB+"S016") )
		While RCB->( !Eof() ) .And.(RCB->RCB_FILIAL+RCB->RCB_CODIGO) == cFilRCB+"S016"
		   If RCB->RCB_ORDEM == "01" .and. RCB->RCB_PADRAO <> "      "
		      	RecLock("RCB",.F.)
		     	Replace RCB_PADRAO With "      "
				Replace RCB_PESQ   With "2"
		     	RCB->( MsUnlock() )
		    EndIf
			RCB->( dbSkip()   )
		EndDo
	EndIf
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABCOLºAutor³ Abel Ribeiro       º Data ³  20/11/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabelas auxiliares padroes.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Colombia                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Abel RIbeiro³20/11/08³006123³Criado GP310TABCOL p/preencher tabelas    ³±±
±±³            ³        ³      ³padroes de Colombia, Contratos.           ³±±
±±³Alfredo Med.³30/09/13³239604³Crear tablas alfanuméricas S009,S027,S030 ³±±
±±³            ³        ³      ³S031,S032,S033,S034,S037. excluir S022 y  ³±± 
±±³            ³        ³      ³S023									  ³±± 
±±³Alfredo Med.³28/11/13³239604³Borra y Regenera tablas alfanuméricas 	  ³±±
±±³            ³        ³      ³S009,S027,S030,S031,S032,S033,S034,S037.  ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp310TABCOL()

Local aTabela	:= {}
Local cFilRCC	:= xFilial("RCC")
Local cNomeArq	:=	""
Local nI		:=	0
Local nIni 		:= 0
Local cStr		:= ""

DbSelectArea("RCC")
DbSetOrder(1)

// Se comentan las líneas que crean las tablas S022 y S023  
// como requisito de la especificación COL11.8_RH_239604
/*
If !dbSeek(cFilRCC+'S022')
	aTabela	:=	{}
	cNomeArq := 'S022'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','01TERMINO FIJO 1 AÑO                                 365   1 365   3'})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','02TERMINO FIJO 1 A 3 AÑOS                           1095 3651095 999'})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','003','03TERMINO INDEFINIDO                                  60   1  60   0'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

If !dbSeek(cFilRCC+'S023')
	aTabela	:=	{}
	cNomeArq := 'S023'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','001 NECESIDAD DE CONTINUACÍON'})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','002 NUEVAS ESTRATEGIAS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','003','003 NECESIDAD DE MANO DE OBRA'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif
*/

// borra la información estandar de la tabla S009
If dbSeek(cFilRCC+'S009')
	nIni:=1
	While !Eof() .And. (RCC_FILIAL+RCC_CODIGO == cFilRCC+'S009') .and. nIni <=20
		cStr := Strzero(nIni,3)
		If Alltrim(RCC_SEQUEN) == cStr
			RecLock('RCC',.F.)
			dbDelete()
			RCC->(MsUnLock())
		EndIf
		nIni++
		dbSkip()
	EndDo
EndIf

// crea la tabla S009 Tipos de Entidad
	aTabela	:=	{}
	cNomeArq := 'S009'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','01EPS' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','02ARL' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','003','03AFP' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','004','04AFC' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','005','05Cesantía' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','006','06CCF' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','007','07SENA' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','008','08ICBF' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','009','09ESAP' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','010','10MAN' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','011','11DIAN' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','012','12Sindicato' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','013','13Embargo Alimentos' })
    AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','014','14Embargo Cooperativas' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','015','15Embargos Ejecutivos' })	
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','016','16Medicina Pre-pagada' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','017','17Ticket Alimentos' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','018','18Ticket Gasolina' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','019','19Seguro de Vida' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','020','20Otro tipo' })

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI


// borra la información estandar de la tabla S027
If dbSeek(cFilRCC+'S027')
	nIni:=1
	While !Eof() .And. (RCC_FILIAL+RCC_CODIGO == cFilRCC+'S027') .and. nIni <=15
		cStr := Strzero(nIni,3)
		If Alltrim(RCC_SEQUEN) == cStr
			RecLock('RCC',.F.)
			dbDelete()
			RCC->(MsUnLock())
		EndIf
		nIni++
		dbSkip()
	EndDo
EndIf

// Preenche tabela S027 tipos de Retencao
	aTabela	:=	{}
	cNomeArq := 'S027'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','A Salarios ' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','B Cesantias e intereses de cesantias efectivamente pagadas en el periodo' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','003','C Gastos de Representacion' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','004','D Pensiones de Jubilacion, vejez o invalidez' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','005','E Otros ingresos originados en la relacion laboral' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','006','F Aportes Obligatorios por salud' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','007','G Aportes obligatorios a fondos de pensiones y solidaridad pensional' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','008','H Aporte voluntarios, a fondos de pensiones y cuentas AFC' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','009','I Valor de la Retencion en la fuente salarios y demas pagos laborales' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','010','J Arrendamientos' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','011','K Honorarios, comisiones y servicios' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','012','L Intereses y rendimientos financeiros' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','013','M Enajenacion de activos fijos' })
    AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','014','N Loterias, rifas, apuestas y similares' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','015','O Otros' })

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI


// borra la información estandar de la tabla S030
If dbSeek(cFilRCC+'S030')
	nIni:=1
	While !Eof() .And. (RCC_FILIAL+RCC_CODIGO == cFilRCC+'S030') .and. nIni <=11
		cStr := Strzero(nIni,3)
		If Alltrim(RCC_SEQUEN) == cStr
			RecLock('RCC',.F.)
			dbDelete()
			RCC->(MsUnLock())
		EndIf
		nIni++
		dbSkip()
	EndDo
EndIf

// crea la tabla S030 Tipo Movimiento Trayectoria
	aTabela	:=	{}
	cNomeArq := 'S030'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','01Ingreso                       ING' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','02Retiro                        RET' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','003','03Traslado A otra EPS           TAE' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','004','04Traslado Desde otra EPS       TDE' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','005','05Variacion Salario Permanente  VSP' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','006','08Traslado Desde otra AFP       TDP' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','007','09Traslado A otra AFP           TAP' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','008','10Variacion Salario Transitoria VST' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','009','11Modificacion de Funcion       FUN' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','010','12Modificacion de Cargo         CAR' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','011','13Variacion Centros de Trabajo  VCT' })

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI


// borra la información estandar de la tabla S031
If dbSeek(cFilRCC+'S031')
	nIni:=1
	While !Eof() .And. (RCC_FILIAL+RCC_CODIGO == cFilRCC+'S031') .and. nIni <=9
		cStr := Strzero(nIni,3)
		If Alltrim(RCC_SEQUEN) == cStr
			RecLock('RCC',.F.)
			dbDelete()
			RCC->(MsUnLock())
		EndIf
		nIni++
		dbSkip()
	EndDo
EndIf

// crea la tabla S031 Tipo Ausentismo
	aTabela	:=	{}
	cNomeArq := 'S031'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','AAccidente de Trabajo' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','GLicencia por Enfermedad General' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','003','MLicencia por Maternidad' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','004','PLicencia por Paternidad' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','005','FFaltas' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','006','VVacaciones' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','007','LLicencia no Remunerada' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','008','CComisión de Servicios' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','009','NNo Aplica para SS' })
	
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI


// borra la información estandar de la tabla S032
If dbSeek(cFilRCC+'S032')
	nIni:=1
	While !Eof() .And. (RCC_FILIAL+RCC_CODIGO == cFilRCC+'S032') .and. nIni <=2
		cStr := Strzero(nIni,3)
		If Alltrim(RCC_SEQUEN) == cStr
			RecLock('RCC',.F.)
			dbDelete()
			RCC->(MsUnLock())
		EndIf
		nIni++
		dbSkip()
	EndDo
EndIf

// crea la tabla S032 Calendario
	aTabela	:=	{}
	cNomeArq := 'S032'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','1Comercial (360 días por año/30 días por mes)' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','2Civil (365 días por año / Días Naturales por mes)' })
	
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI

// borra la información estandar de la tabla S033
If dbSeek(cFilRCC+'S033')
	nIni:=1
	While !Eof() .And. (RCC_FILIAL+RCC_CODIGO == cFilRCC+'S033') .and. nIni <=6
		cStr := Strzero(nIni,3)
		If Alltrim(RCC_SEQUEN) == cStr
			RecLock('RCC',.F.)
			dbDelete()
			RCC->(MsUnLock())
		EndIf
		nIni++
		dbSkip()
	EndDo
EndIf

// crea la tabla S033 Tipo Contrato para Formulación
	aTabela	:=	{}
	cNomeArq := 'S033'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','1Término Indefinido Salario Tradicional' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','2Término Indefinido Salario Integral' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','003','3Término Fijo Salario Tradicional' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','004','4Término Fijo Salario Integral' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','005','5Aprendiz Sena Etapa Lectiva' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','006','6Aprendiz Sena Etapa Productiva' })
	
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI


// borra la información estandar de la tabla S034
If dbSeek(cFilRCC+'S034')
	nIni:=1
	While !Eof() .And. (RCC_FILIAL+RCC_CODIGO == cFilRCC+'S034') .and. nIni <=10
		cStr := Strzero(nIni,3)
		If Alltrim(RCC_SEQUEN) == cStr
			RecLock('RCC',.F.)
			dbDelete()
			RCC->(MsUnLock())
		EndIf
		nIni++
		dbSkip()
	EndDo
EndIf
//-Carrega tabela de Acumuladores Auxiliares (S034)
	aTabela	:=	{}
	cNomeArq := 'S034'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','001SPILA-NUMERO DE DIAS COTIZADOS A PENSION           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','002SPILA-NUMERO DE DIAS COTIZADOS A SALUD             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','003','003SPILA-NUMERO DE DIAS COTIZADOS A RIESGOS PROFESIONA'})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','004','004SREFERENTE A RENUMERACAO EXTRAORDINARIA            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','005','005SBASE PARA INDENMIZACION POR EMBARAZO              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','006','006SPILA-NUMERO DE DIAS COTIZADOS A CAJA DE COMPENSAC '})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','007','007SBASE IBC-MES ANTERIOR PARA VACACIONES             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','008','008SPILA-SALARIO BASICO                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','009','009SBASE IBC-PAGOS NO SALARIALES (ART 30 / LEY 1393)  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','010','010SBASE PARA CALCULO DE SUBSIDIO TRANSPORTE          '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		RCC->(MsUnLock())
	Next nI

// borra la información estandar de la tabla S037

If dbSeek(cFilRCC+'S037')
	nIni:=1
	While !Eof() .And. (RCC_FILIAL+RCC_CODIGO == cFilRCC+'S037') .and. nIni <=2
		cStr := Strzero(nIni,3)
		If Alltrim(RCC_SEQUEN) == cStr
			RecLock('RCC',.F.)
			dbDelete()
			RCC->(MsUnLock())
		EndIf
		nIni++
		dbSkip()
	EndDo
EndIf
// crea la tabla S037 “Si o No”
	aTabela	:=	{}
	cNomeArq := 'S037'
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','001','1Si' })
	AAdd(aTabela,{cFilRCC,cNomeArq,'','      ','002','2No' })

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABVENºAutor³ Paulo Leme         º Data ³  04/12/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabela auxiliar padrao.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venezuela                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp310TABVEN()

Local aTabela  := {}
Local cFilRCC  := xFilial("RCC")
Local cFilRCB  := xFilial("RCB")
Local cNomeArq := ""
Local nI	   := 0

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S014')

	cNomeArq := 'S014'
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','01','CODIGO'   ,'CODIGO'      ,'C', 2,0,'@!'      ,'NAOVAZIO()'               ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','02','DESCRICAO','DESCRICAO'   ,'C',50,0,'@!'      ,'NAOVAZIO()'               ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','03','DIASCONTR','VIG.CONTRATO','N', 4,0,'@E 9,999','POSITIVO().AND.NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','04','MINDCONTR','MINIMO  DIAS','N', 4,0,'@E 9,999','POSITIVO().AND.NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','05','MAXDCONTR','MAXIMO DIAS' ,'N', 4,0,'@E 9,999','POSITIVO().AND.NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','06','QTDRENOV' ,'RENOVACOES'  ,'N', 4,0,'@E 9,999','POSITIVO().AND.NAOVAZIO()','','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','07','PRAZOMIN' ,'PRAZO MINIMO','N', 4,0,'@E 9,999','POSITIVO()'               ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','08','PRAZOMAX' ,'PRAZO MAXIMO','N', 4,0,'@E 9,999','POSITIVO()'               ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','09','TIPO_QDP' ,'QDR. PESSOAL','C', 1,0,'@!','VAZIO() .OR. If(PERTENCE("12348"),.T.,(Alert("Informe apenas 1,2,3,4,8 ou deixe o campo vazio","Atencao"),.F.))' ,'','001'} )
	aAdd( aTabela, { cFilRCB,cNomeArq,'TIPOS DE CONTRATOS','10','TIPO_BSO' ,'BAL. SOCIAL' ,'C', 1,0,'@!','VAZIO() .OR. If(PERTENCE("123"),.T.,(Alert("Informe apenas 1,2,3 ou deixe o campo vazio","Atencao"),.F.))'       ,'','001'} )
	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		Replace RCB_VERSAO With aTabela[nI][12]
		MsUnLock()
	Next nI
Else
	DbSelectArea("RCB")
	DbSetOrder(3)
	If dbSeek(cFilRCB+'TIPO_QDP')
		If Alltrim(RCB->RCB_CODIGO)=='S014' .And. Alltrim(RCB->RCB_VALID) <> 'VAZIO() .OR. If(PERTENCE("12348"),.T.,(Alert("Informe apenas 1,2,3,4,8 ou deixe o campo vazio","Atencao"),.F.))'
			RecLock('RCB',.F.)
            RCB->RCB_VALID:='VAZIO() .OR. If(PERTENCE("12348"),.T.,(Alert("Informe apenas 1,2,3,4,8 ou deixe o campo vazio","Atencao"),.F.))'
           	MsUnlock()
	    Endif
	Endif
	If dbSeek(cFilRCB+'TIPO_BSO')
		If Alltrim(RCB->RCB_CODIGO)=='S014' .And. Alltrim(RCB->RCB_VALID) <> 'VAZIO() .OR. If(PERTENCE("12348"),.T.,(Alert("Informe apenas 1,2,3 ou deixe o campo vazio","Atencao"),.F.))'
			RecLock('RCB',.F.)
            RCB->RCB_VALID:='VAZIO() .OR. If(PERTENCE("123"),.T.,(Alert("Informe apenas 1,2,3 ou deixe o campo vazio","Atencao"),.F.))'
           	MsUnlock()
	    Endif
	Endif
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S014')
	aTabela	:=	{}
	cNomeArq := 'S014'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01POR TIEMPO INDETERMINADO', '0','0','0','0','0','0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02POR TIEMPO DETERMINADO',   '0','0','0','0','0','0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03PARA UNA OBRA DETERMINADA','0','0','0','0','0','0'})
//	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04SEM CONTRATO                                         0   0   0   0   0   0'})
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S020')
	aTabela	:=	{}
	cNomeArq := 'S020'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01Remuneração Salario'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02Remuneração Utilidades'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03Remuneração Bonificações'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04Remuneração Gratificação'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05Remuneração Antiguidade'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06Remuneração Outros'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07Imposto Retido'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08Deduções'})
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABMEXºAutor³ Microsiga          º Data ³  04/12/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabela auxiliar padrao.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venezuela                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp310TABMEX()

Local aTabela  	:= {}
Local cFilRCC 	:= xFilial("RCC")
Local cFilRCB  	:= xFilial("RCB")
Local cNomeArq 	:=	""
Local nI		:= 0
Local lInsert	:= .F.

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S020')

	cNomeArq := 'S020'

	AAdd(aTabela,{cFilRCB,cNomeArq,'DECLARACION ANUAL','01','CLAVE'  ,'CLAVE'      ,'C',  4, 0,'@!'	,''				})
	AAdd(aTabela,{cFilRCB,cNomeArq,'DECLARACION ANUAL','02','DESCR'  ,'DESCRIPCION','C',100, 0,'@!'	,''				})
	AAdd(aTabela,{cFilRCB,cNomeArq,'DECLARACION ANUAL','03','PICTURE','PICTURE'    ,'C', 17, 0,'@!'	,''				})
	AAdd(aTabela,{cFilRCB,cNomeArq,'DECLARACION ANUAL','04','TAMANO' ,'TAMANO'     ,'N',  2, 0,'99'	,''				})
	AAdd(aTabela,{cFilRCB,cNomeArq,'DECLARACION ANUAL','05','DECIMAL','DECIMAL'    ,'N',  1, 0,'9' ,''					})

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		MsUnLock()
	Next nI
Endif

DbSelectArea("RCC")
DbSetOrder(1)

If !( dbSeek(cFilRCC+'S020') )
	lInsert := .T.
EndIf

If lInsert

	cNomeArq := "S020"

	//INCLUSOS EM P/ DECLARACAO ANUAL DO ANO DE 2010
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','1A  MONTO DE LAS APORTACIONES VOLUNTARIAS EFECTUADAS                                                    @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','1B  INDIQUE EL PATRON APLICO EL MONTO DE LAS APORTACIONES VOLUNTARIAS EN EL CALCULO DEL IMPUESTO        @!                10'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','1C  MONTO DE LAS APORTACIONES VOLUNTARIAS DEDUCIBLES PARA TRABAJADORES QUE REALIZAN SU DECLARACION      @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','1D  MONTO DE LAS APORTACIONES VOLUNTARIAS DEDUCIBLES APLICADAS POR EL PATRON                            @R 99999999999999140'})

	//ALTERADOS P/ 2010
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','2A  A. TOTAL INGRESOS POR SUELDOS, SALARIOS Y CONCEPTOS ASIMILADOS                                      @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','2B  B. IMPUESTO LOCAL INGRESOS POR SUELDOS, SALARIOS Y EN GENERAL POR LA PREST. SERV.PERS. SUBORD.      @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','2C  C. INGRESOS EXENTOS                                                                                 @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','2D  D. TOTAL DE LAS APORTACIONES VOLUNTARIAS DEDUCIBLES                                                 @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','2E  E. INGRESOS NO ACUMULABLES                                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','2F  F. INGRESOS ACUMULABLES                                                                             @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','2G  G. ISR CONFORME A LA TARIFA ANUAL                                                                   @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','2H  H. SUBSIDIO ACREDITABLE                                                                             @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','2I  I. SUBSIDIO NO ACREDITABLE                                                                          @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','2J  J. SUBSIDIO PARA EL EMPLEO                                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','2K  K. MONTO DEL SUBSIDIO ACREDITABLE FRACCION III                                                      @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','016','2L  L. MONTO DEL SUBSIDIO ACREDITABLE FRACCION IV                                                       @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','017','2M  M. IMPUESTO SOBRE INGRESOS ACUMULABLES                                                              @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','018','2N  N. IMPUESTO SOBRE INGRESOS NO ACUMULABLES                                                           @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','019','2O  O. IMPUESTO SOBRE LA RENTA CAUSADA EN EL EJERCICIO QUE DECLARA                                      @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','020','2P  P. IMPUESTO RETENIDO AL CONTRIBUYENTE                                                               @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','021','3Q  Q. MONTO TOTAL DEL PAGO EN UNA SOLA EXHIBICION                                                      @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','022','3R  R. INGRESOS TOTALES POR PAGO EN PARCIALIDADES                                                       @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','023','3S  S. MONTO DIARIO PERCIBIDO POR JUBILACIONES, PENSIONES O HABERES DE RETIRO EN PARCIALIDADES          @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','024','3T  T. CANTIDAD QUE SE HUBIERA PERCIBIDO EN EL PERIODO DE NO HABER PAGO UNICO POR JUB. PENS. O HAB.RET. @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','025','3U  U. NUMERO DE DIAS (8)                                                                               999               30'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','026','3V  V. INGRESOS EXENTOS                                                                                 @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','027','3W  W. INGRESOS GRAVABLES                                                                               @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','028','3X  X. INGRESOS ACUMULABLES                                                                             @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','029','3Y  Y. INGRESOS NO ACUMULABLES                                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','030','3Z  Z. IMPUESTO RETENIDO                                                                                @R 9999999999999 130'})

	    //ALTERADA SEQUENCIA/DECIMAIS - 2010
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','031','3A  A. MONTO TOTAL PAGADO                                                                               @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','032','3B  B. NUMERO DE ANOS DE SERVICIO DEL TRABAJADOR                                                        99                20'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','033','3C  C. INGRESOS EXENTOS                                                                                 @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','034','3D  D. INGRESOS GRAVADOS                                                                                @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','035','3E  E. INGRESOS ACUMULABLES                                                                             @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','036','3F  F. IMPUESTO CORRESPONDIENTE AL ULTIMO SUELDO MENSUAL ORDINARIO                                      @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','037','3G  G. INGRESOS NO ACUMULABLES                                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','038','3H  H. IMPUESTO RETENIDO                                                                                @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','039','4I  I. INGRESOS ASIMILADOS A SALARIOS                                                                   @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','040','4J  J. IMPUESTOS RETENIDOS DURANTE EL EJERCICIO                                                         @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','041','41K K. VALOR DE MERCADO DE LAS ACCIONES O TITULOS VALOR AL EJERCER LA OPCION                            @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','042','41L L. PRECIO ESTABLECIDO AL OTORGARSE LA OPCION DE INGRESOS EN ACCIONES O TITULOS VALOR                @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','043','41M M. INGRESO ACUMULABLE                                                                               @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','044','41N N. IMPUESTO RETENIDO                                                                                @R 9999999999999 130'})

	//ALTERADA DESCRICAO - 2010 (EXENTO)
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','045','5OE O. SUELDOS, SALARIOS, RAYAS Y JORNALES EXENTO                                                       @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','046','5PE P. GRATIFICACION ANUAL EXENTO                                                                       @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','047','5QE Q. VIATICOS Y GASTOS DE VIAJE EXENTO                                                                @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','048','5RE R. TIEMPO EXTRAORDINARIO EXENTO                                                                     @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','049','5SE S. PRIMA VACACIONAL EXENTO                                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','050','5TE T. PRIMA DOMINICAL EXENTO                                                                           @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','051','5UE U. PARTICIPACION DE LOS TRABAJADORES EN LAS UTILIDADES (PTU) EXENTO                                 @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','052','5VE V. REEMBOLSO DE GASTOS MEDICOS, DENTALES Y HOSPITALARIOS EXENTO                                     @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','053','5WE W. FONDO DE AHORRO EXENTO                                                                           @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','054','5XE X. CAJA DE AHORRO EXENTO                                                                            @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','055','5YE Y. VALES PARA DESPENSA EXENTO                                                                       @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','056','5ZE Z. AYUDA PARA GASTOS DE FUNERAL EXENTO                                                              @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','057','5A1EA1. CONTRIBUCIONES A CARGO DEL TRABAJADOR PAGADAS POR EL PATRON EXENTO                              @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','058','5B1EB1. PREMIO POR PUNTUALIDAD EXENTO                                                                   @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','059','5C1EC1. PRIMA DE SEGURO DE VIDA EXENTO                                                                  @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','060','5D1ED1. SEGURO DE GASTOS MEDICOS MAYORES EXENTO                                                         @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','061','5E1EE1. VALES PARA RESTAURANTE EXENTO                                                                   @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','062','5F1EF1. VALES PARA GASOLINA EXENTO                                                                      @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','063','5G1EG1. VALES PARA ROPA EXENTO                                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','064','5H1EH1. AYUDA PARA RENTA EXENTO                                                                         @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','065','5I1EI1. AYUDA PARA ARTICULOS ESCOLARES EXENTO                                                           @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','066','5J1EJ1. DOTACION O AYUDA PARA ANTEOJOS EXENTO                                                           @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','067','5K1EK1. AYUDA PARA TRANSPORTE EXENTO                                                                    @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','068','5L1EL1. CUOTAS SINDICALES PAGADAS POR EL PATRON EXENTO                                                  @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','069','5M1EM1. SUBSIDIOS POR INCAPACIDAD EXENTO                                                                @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','070','5N1EN1. BECAS PARA TRABAJADORES Y/O SUS HIJOS EXENTO                                                    @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','071','5O1EO1. PAGOS EFECTUADOS POR OTROS EMPLEADORES (2) (3) EXENTO                                           @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','072','5P1EP1. OTROS INGRESOS POR SALARIOS EXENTO                                                              @R 9999999999999 130'})
	//GRAVADO
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','073','5OG O. SUELDOS, SALARIOS, RAYAS Y JORNALES GRAVADO                                                      @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','074','5PG P. GRATIFICACION ANUAL GRAVADO                                                                      @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','075','5QG Q. VIATICOS Y GASTOS DE VIAJE GRAVADO                                                               @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','076','5RG R. TIEMPO EXTRAORDINARIO GRAVADO                                                                    @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','077','5SG S. PRIMA VACACIONAL GRAVADO                                                                         @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','078','5TG T. PRIMA DOMINICAL GRAVADO                                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','079','5UG U. PARTICIPACION DE LOS TRABAJADORES EN LAS UTILIDADES (PTU) GRAVADO                                @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','080','5VG V. REEMBOLSO DE GASTOS MEDICOS, DENTALES Y HOSPITALARIOS GRAVADO                                    @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','081','5WG W. FONDO DE AHORRO GRAVADO                                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','082','5XG X. CAJA DE AHORRO GRAVADO                                                                           @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','083','5YG Y. VALES PARA DESPENSA GRAVADO                                                                      @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','084','5ZG Z. AYUDA PARA GASTOS DE FUNERAL GRAVADO                                                             @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','085','5A1GA1. CONTRIBUCIONES A CARGO DEL TRABAJADOR PAGADAS POR EL PATRON GRAVADO                             @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','086','5B1GB1. PREMIO POR PUNTUALIDAD GRAVADO                                                                  @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','087','5C1GC1. PRIMA DE SEGURO DE VIDA GRAVADO                                                                 @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','088','5D1GD1. SEGURO DE GASTOS MEDICOS MAYORES GRAVADO                                                        @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','089','5E1GE1. VALES PARA RESTAURANTE GRAVADO                                                                  @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','090','5F1GF1. VALES PARA GASOLINA GRAVADO                                                                     @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','091','5G1GG1. VALES PARA ROPA GRAVADO                                                                         @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','092','5H1GH1. AYUDA PARA RENTA GRAVADO                                                                        @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','093','5I1GI1. AYUDA PARA ARTICULOS ESCOLARES GRAVADO                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','094','5J1GJ1. DOTACION O AYUDA PARA ANTEOJOS GRAVADO                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','095','5K1GK1. AYUDA PARA TRANSPORTE GRAVADO                                                                   @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','096','5L1GL1. CUOTAS SINDICALES PAGADAS POR EL PATRON GRAVADO                                                 @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','097','5M1GM1. SUBSIDIOS POR INCAPACIDAD GRAVADO                                                               @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','098','5N1GN1. BECAS PARA TRABAJADORES Y/O SUS HIJOS GRAVADO                                                   @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','099','5O1GO1. PAGOS EFECTUADOS POR OTROS EMPLEADORES (2) (3) GRAVADO                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','100','5P1GP1. OTROS INGRESOS POR SALARIOS GRAVADO                                                             @R 9999999999999 130'})

	    //SEQUENCIA/DECIMAIS
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','101','6Q1 Q1. SUMA DEL INGRESO GRAVADO POR SUELDOS Y SALARIOS                                                 @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','102','6R1 R1. SUMA DEL INGRESO EXENTO POR SUELDOS Y SALARIOS                                                  @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','103','6S1 S1. SUMA DE INGRESOS POR SUELDOS Y SALARIOS                                                         @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','104','6T1 T1. MONTO DEL IMP. LOCAL A LOS ING. POR SUELDOS, SAL.  EN GEN. PREST. SERV.PERS. SUBORDINADO RETENID@R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','105','6U1 U1. IMPUESTO RETENIDO DURANTE EL EJERCICIO                                                          @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','106','6V1 V1. IMPUESTO RETENIDO POR OTRO(S) PATRON(ES) DURANTE EL EJERCICIO                                   @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','107','6W1 W1. SALDO A FAVOR DET. EN EL EJE. QUE DECLARA QUE EL PAT. COMP. DUR. EL SIG. EJ. O SOL. SU DEVOL.   @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','108','6X1 X1. SALDO A FAVOR DEL EJERC. ANTERIOR  NO COMP. DURANTE EL EJ. QUE AMPLARA LA CONSTANCIA            @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','109','6Y1 Y1. SUMA DE LAS CANT. QUE POR CONCEPTO DE CREDITO AL SALARIO LE CORRESP. AL TRABAJADOR              @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','110','6Z1 Z1. CREDITO AL SALARIO ENTREGADO EN EFECTIVO AL TRABAJADOR DURANTE EL EJERCICIO                     @R 9999999999999 130'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','111','6A1 A1. MONTO TOTAL DE INGRESOS OBTENIDOS POR CONCEPTO DE PRESTACIONES  DE PREVISION SOCIAL             @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','112','6B1 B1. SUMA DE INGRESOS EXENTOS POR CONCEPTO DE PRESTACIONES DE PREVISION SOCIAL                       @R 99999999999999140'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','113','6C1 C1. MONTO DEL SUBS. P/ EL EMPLEO ENTREGADO EN EFEC. AL TRABAJ. DURANTE EL EJERC. QUE DECLARA        @R 9999999999999 130'})

	Begin Transaction

		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			Replace RCC_FILIAL With aTabela[nI][01]
			Replace RCC_CODIGO With aTabela[nI][02]
			Replace RCC_FIL    With aTabela[nI][03]
			Replace RCC_CHAVE  With aTabela[nI][04]
			Replace RCC_SEQUEN With aTabela[nI][05]
			Replace RCC_CONTEU With aTabela[nI][06]
			MsUnLock()
		Next nI

	End Transaction

EndIf

DbSelectArea("RCB")
DbSetOrder(1)
If !dbSeek(cFilRCB+'S021')

	cNomeArq := 'S021'

	aTabela	:=	{}
	AAdd(aTabela,{cFilRCB,cNomeArq,'REPRESENTANTE LEGAL','01','NOMBRE','NOMBRE','C', 50, 0,'@!'	,''				})
	AAdd(aTabela,{cFilRCB,cNomeArq,'REPRESENTANTE LEGAL','02','RFC'   ,'RFC'   ,'C', 13, 0,'@!'	,''				})
	AAdd(aTabela,{cFilRCB,cNomeArq,'REPRESENTANTE LEGAL','03','CURP'  ,'CURP'  ,'C', 18, 0,'@!'	,''				})

	For nI := 1 To Len(aTabela)
		RecLock('RCB',.T.)
		Replace RCB_FILIAL With aTabela[nI][01]
		Replace RCB_CODIGO With aTabela[nI][02]
		Replace RCB_DESC   With aTabela[nI][03]
		Replace RCB_ORDEM  With aTabela[nI][04]
		Replace RCB_CAMPOS With aTabela[nI][05]
		Replace RCB_DESCPO With aTabela[nI][06]
		Replace RCB_TIPO   With aTabela[nI][07]
		Replace RCB_TAMAN  With aTabela[nI][08]
		Replace RCB_DECIMA With aTabela[nI][09]
		Replace RCB_PICTUR With aTabela[nI][10]
		Replace RCB_VALID  With aTabela[nI][11]
		MsUnLock()
	Next nI
EndIf

Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABPERºAutor³ Ademar Fernandes   º Data ³  01/02/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabela auxiliar padrao.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Peru                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp310TABPER()

Local cFilRCC	:= xFilial("RCC")
Local cFilRCB	:= xFilial("RCB")
Local aTabela	:= {}
Local cNomeArq	:= ""
Local nI		:= 0
Local cMsgProc	:= "Cargamento de Tablas ..."

ProcRegua(15)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S006  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S006')

	aTabela	:=	{}
	cNomeArq := 'S006'
	//													121234567890123456789012345678901234567890123456789012345678901
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01PERSALUD S.A.ENTIDAD PRESTADORA DE SALUD          20514372251'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02PACIFICO S.A.ENTIDAD PRESTADORA DE SALUD          20431115825'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03RIMAC INTENACIONAL S.A.ENTIDAD PRESTADORA DE SALUD20414955020'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04SERVICIOS PROPRIOS                                0          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05MAPFRE PERU S.A.ENTIDAD PRESTADORA DE SALUD       20517182673'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S013  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S013')

	aTabela	:=	{}
	cNomeArq := 'S013'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01TERMINO INDEFINIDO                                  90   1  90   0'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02TERMINO FIJO ATE 1 AÑOS                            365   1 365   3'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03TERMINO FIJO ATE 2 AÑOS                            730   1 730   5'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04TERMINO FIJO ATE 3 AÑOS                           1095   11095  10'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05TERMINO FIJO ATE 5 AÑOS                           1825   11825 999'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S014  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S014')

	aTabela	:=	{}
	cNomeArq := 'S014'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01A PLAZO INDETERMINADO                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02A TIEMPO PARCIAL                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03POR INICIO O INCREMENTO DE ACTIVIDAD              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04POR NECESIDADES DEL MERCADO                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05POR RECONVERCION EMPRESARIAL                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06OCASIONAL                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07DE SUPLENCIA                       			    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08DE EMERGENCIA     							    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','09PARA OBRA DETERMINADA O SERVICO ESPECIFICO        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','10INTERMITENTE                   				    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','11DE TEMPORADA                  				    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','12DE EXPORTACION NO TRADICIONAL 				    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','13DE EXTRANJERO                 				    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','14ADMINISTRATIVO DE SERVICIOS   				    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','99OTROS                         				    '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S018										                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S018')

	aTabela	:=	{}
	cNomeArq := 'S018'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01AVENIDA                       AVE'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02JIRON                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03CALLE                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04PASAJE                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05ALAMEDA                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06MALECON                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07OVALO                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08PARQUE                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','09PLAZA                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','10CARRETERA                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','11BLOCK                            '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S019										                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S019')

	aTabela	:=	{}
	cNomeArq := 'S019'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01URB. URBANIZACION             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02P.J. PUEBLO JOVEN             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03UNIDAD VECINAL                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04C.H. CONJUNTO HABITACIONAL    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05A.H. ASENTAMENTO HUMANO       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06COO. COOPERATIVA              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07RES. RESIDENCIA               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08Z.I. ZONA INDUSTRIAL          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','09GRU. GRUPO                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','10CAS. CASERIO                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','11FND. FUNDO                    '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S025										                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S025')

	aTabela	:=	{}
	cNomeArq := 'S025'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01RENUNCIA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02RENUNCIA CON INCENTIVOS                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03DESPIDO O DESTITUCION                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04CESE COLECTIVO                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05JUBILACION                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06INVALIDEZ ABSOLUTA PERMANENTE                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07TERMINACION DE LA OBRA O SERVIC.O VENC. DEL PLAZO '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08MUTUO DISENSO                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','09FALLECIMIENTO                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','10SUSPENSION DE LA PENSION                          '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S027										                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S027')

	aTabela	:=	{}
	cNomeArq := 'S027'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','00DOMICILIO FISCAL              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','01CASA MATRIZ                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','02SUCURSAL                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','03AGENCIA                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','04LOCAL COMERCIAL O DE SERVICIOS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','05SEDE PRODUCTIVA               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','06DEPOSITO (ALMACEN)            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','07OFICINA ADMINISTRATIVA        '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S028										                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S028')

	aTabela	:=	{}
	cNomeArq := 'S028'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01DOC. NACIONAL DE IDENTIDAD    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','04CARNE DE EXTRANJERIA          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','06REG. UNICO DE CONTRIBUYENTES  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','07PASAPORTE                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','11PARTIDA DE NACIMIENTO         '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S029  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S029')

	aTabela	:=	{}
	cNomeArq := 'S029'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','19EJECUTIVO                                        								  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','20OBRERO              								                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','21EMPLEADO                                          							  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','22TRABAJADOR PORTUARIO								                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','23PRACTICANTE SENATI        							                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','24PENSIONISTA O CESANTE   								                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','26PENSIONISTA - LEY28320							                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','27CONSTRUCCION CIVIL							                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','28PILOTO Y COPILOTO DE AVIA.COM.                  								  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','29MARITIMO, FLUVIAL O LACUSTRE								                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','30PERIODISTA							                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','31TRAB.DE LA INDUSTRIA DE CUERO           								          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','32MINERO DE MINA DE SOCAVON								                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','36PESCADOR - LEY 28320								                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','37MINERO DE TAJO ABIERTO                           								  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','016','38MINERO DE INDUSTRIA MINERA METALURGICA							              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','017','56ARTISTA - LEY DEL ARTISTA - LEY 28131							   				  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','018','64AGRARIO DEPENDENTE - LEY 27360						             			  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','019','65TRABAJADOR ACTIVIDAD ACUICOLA LEY27460      							 	      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','020','66PESCADOR Y PROCESADOR ARTESANAL INDEPENDENTE							  	      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','021','67REG.ESPECIAL D. LEG.1057                    						      		  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','022','70CONDUCTOR DE LA MICROEMPRESA - SEGURO REGULAR							  		  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','023','82FUNCIONARIO PUBLICO                          						   		   	  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','024','83EMPLEADO DE CONFIANZA  					                    		          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','025','84SERVIDOR PUBLICO - DIRECTIVO SUPERIOR						            		  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','026','85SERVIDOR PUBLICO - EJECUTIVO     						       			          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','027','86SERVIDOR PUBLICO - ESPECIALISTA					                      		  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','028','87SERVIDOR PUBLICO - APOYO                                                		  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','029','88PERSONAL DE LA ADMINISTRACION PUBLICA ASIGNACION ESPECIAL - D.U.126-2001		  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','030','98PERSONA QUE GENERA INGRESOS DE CUARTA - QUINTA CATEGORIA                		  '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S030  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S030')

	aTabela	:=	{}
	cNomeArq := 'S030'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','07EDUCACION SECUNDARIA COMPLETA                    			  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','08EDUCACION TECNICA INCOMPLETA                                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','09EDUCACION TECNICA COMPLETA                            	  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','10EDUCACION SUPERIOR (INSTITUTO SUPERIOR, ETC) INCOMPLETA     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','11EDUCACION SUPERIOR (INSTITUTO SUPERIOR, ETC) COMPLETA       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','12EDUCACION UNIVERSITARIA INCOMPLETA                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','13EDUCACION UNIVERSITARIA COMPLETA					          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','14GRADO DE BACHILLER							              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','15TITULADO                                        		      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','16ESTUDIOS DE MAESTRIA INCOMPLETA					          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','17ESTUDIOS DE MAESTRIA COMPLETA							      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','18GRADO DE MAESTRIA                       					  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','19ESTUDIOS DE DOCTORADO INCOMPLETO	                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','20ESTUDIOS DE DOCTORADO COMPLETO							  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','21GRADO DE DOCTOR                                  			  '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S032  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S032')

	aTabela	:=	{}
	cNomeArq := 'S032'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','02DECRETO LEY 19990 - SISTEMA NACIONAL DE PENSIONES - ONP     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','03DECRETO LEY 20530 - SISTEMA NACIONAL DE PENSIONES           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','09CAJA DE BENEFICIOS DE SEGURIDAD SOCIAL DEL PESCADOR   	  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','10CAJA DE PENSIONES MILITAR                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','11CAJA DE PENSIONES POLICIAL                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','12OTROS REGIMES PENSIONARIOS                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','21SPP INTEGRA                        				          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','22SPP HORIZONTE     							              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','23SPP PROFUTURO                                   		      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','24SPP PRIMA                      					          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','99SIN REGIMEN PENSIONARIO       						      '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S034  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S034')

	aTabela	:=	{}
	cNomeArq := 'S034'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','10ACTIVO O SUBSIDIADO (EPS/SERV.PROPIOS)                 			         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','12BAJA (EPS/SERV.PROPIOS)                              				         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','14SUSPENSION PERFECTA (EPS/SERV.PROPIOS)             				 		 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','18SIN VINCULO LABORAL CON CONCEPTOS PENDIENTES DE LIQUIDAR (EPS/SERV.PROPIOS)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','11ACTIVO SUBSIDIADO                                          				 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','12BAJA                                                  			         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','15SUSPENSION PERFECTA                				          				 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','19SIN VINCULO LABORAL CON CONCEPTOS PENDIENTES DE LIQUIDAR				     '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S035  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S035')

	aTabela	:=	{}
	cNomeArq := 'S035'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','0NINGUNO  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','1CANADA   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','2CHILE    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','3CAN      '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S036  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S036')

	aTabela	:=	{}
	cNomeArq := 'S036'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01S.P. SANCION DISCIPLINARIA                                                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02S.P. EJERCICIO DEL DERECHO DE HUELGA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03S.P. DETENCION DEL TRABAJADOR, SALVO EL CASO DE CONDENA PRIVATIVA DE LA LIBERTAD'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','04S.P. INHABILITACION ADMINISTRATIVA O JUDICIAL POR PERIODO NO SUPERIOR A 3 MESES '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','05S.P. PERMISO O LICENCIA CONCEDIDOS POR EL EMPLEADOR SIN GOCE DE HABER           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','06S.P. CASO FORTUITO O FUERZA MAYOR                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','07S.P. FALTA NO JUSTIFICADA                                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','08S.P. POR TEMPORADA O INTERMITENTE                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','20S.I. ENFERMEDAD O ACCIDENTE (PRIMEROS VEINTE DIAS)                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','21S.I. INCAPACIDAD TEMPORAL (INVALIDEZ, ENFERMEDAD Y ACCIDENTES)                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','22S.I. MATERNIDAD DURANTE EL DESCANSO PRE Y POST NATAL                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','23S.I. DESCANSO VACACIONAL                                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','24S.I. LICENCIA PARA DESEMPENAR CARGO CIVICO Y PARA CUMPLIR CON EL SERVICIO MILITAR OBLIGATORIO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','25S.I. PERMISO Y LICENCIA PARA EL DESEMPENO DE CARGOS SINDICALES                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','26S.I. LICENCIA CON GOCE DE HABER                                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','016','27S.I. DIAS COMPENSADOS POR HORAS TRABAJADAS EN SOBRETIEMPO                       '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TabEQUºAutor³ Erika Kanamori     º Data ³  27/05/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabela auxiliar padrao.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Equador                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp310TabEQU()

Local cFilRCC	:= xFilial("RCC")
Local cFilRCB	:= xFilial("RCB")
Local aTabela	:= {}
Local cNomeArq	:= ""
Local nI		:= 0
Local cMsgProc	:= "Cargamento de Tablas ..."

ProcRegua(15)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S003  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S003')

	aTabela	:=	{}
	cNomeArq := 'S003'
	//													121234567890123456789012345678901234567890123456789012345678901
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','001Arabia                        Arabe                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','002Argentina                     Argentina                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','003Brasil                        Brasilera                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','004Canadá                        Canadiense                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','005Chile                         Chilena                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','006Colombia                      Colombiana                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','007Costa Rica                    Costaricense                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','008Cuba                          Cubana                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','009Ecuador                       Ecuatoriana                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','010Espana                        Espanola                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','011','011Mexico                        Mexicana                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','012','012Paraguay                      Paraguaya                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','013','013Peru                          Peruana                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','014','014Estados Unidos                Estadounidense                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','015','015Venezuela                     Venezolana                    '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S019									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S019')

	aTabela	:=	{}
	cNomeArq := 'S019'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','106 GASTOS DE VIVIENDA'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','107 GASTOS DE EDUCACION'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','108 GASTOS DE SALUD'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','004','109 GASTOS DE VESTIMENTA'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','005','110 GASTOS DE ALIMENTACION'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','006','106OGASTOS DE VIVIENDA OTROS EMPLEADORES'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','007','107OGASTOS DE EDUCACION OTROS EMPLEADORES'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','008','108OGASTOS DE SALUD OTROS EMPLEADORES'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','009','109OGASTOS DE VESTIMENTA OTROS EMPLEADORES'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','010','110OGASTOS DE ALIMENTACION OTROS EMPLEADORES'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S020									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S020')

	aTabela	:=	{}
	cNomeArq := 'S020'
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','001','01COSTA'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','002','02ORIENTE'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC,'      ','003','03SIERRA'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		Replace RCC_FILIAL With aTabela[nI][01]
		Replace RCC_CODIGO With aTabela[nI][02]
		Replace RCC_FIL    With aTabela[nI][03]
		Replace RCC_CHAVE  With aTabela[nI][04]
		Replace RCC_SEQUEN With aTabela[nI][05]
		Replace RCC_CONTEU With aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABBRAºAutor³ Ademar Fernandes   º Data ³  07/10/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabela auxiliar padrao.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Brasil                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp310TABBRA()

Local cFilRCC	:= xFilial("RCC")
Local cFilRCB	:= xFilial("RCB")
Local aTabela	:= {}
Local cNomeArq	:= ""
Local nI		:= 0
Local cMsgProc	:= "Carregamento de Tabelas ..."
Local cFilRCC_Us:= 	Replicate( " ", Len( cFilRCC ) )	 	// A Filial das Tabelas do Brasil devem ter origem compartilhada
                                 
Private cGsPubl	:= "1"  //1=BRASIL | 2=CAIXA | 3=GESTAO PUBLICA SIGAVDF 

cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGsPubl := "3"
EndIf

ProcRegua(6)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S018 - Fornecedores de Beneficios	     		                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S018')

	aTabela	:=	{}
	cNomeArq := 'S018'
	//													                      1         2         3         4         5         6         7         8         9         0         1         2
	//													        123123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','001SODEXO PASS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','002VB SERVICOS                                          VB.INI                        VB.TXT                        VBValida'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','003TICKET ACCOR'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','004VISA VALE'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S019  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S019')

	aTabela	:=	{}
	cNomeArq := 'S019'
	//													                      1         2         3         4         5         6         7         8         9         0         1         2
	//													          123123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','SJ2DESPEDIDA SEM JUSTA CAUSA, PELO EMPREGADOR'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','JC2DESPEDIDA POR JUSTA CAUSA, PELO EMPREGADOR'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','RA2RESCISAO ANTECIPADA, PELO EMPREGADOR, DO CONTRATO DE TRABALHO POR PRAZO DETERMINADO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','FE2RESCISAO DO CONTRATO DE TRABALHO POR FALECIMENTO DO EMPREGADOR INDIVIDUAL SEM CONTINUACAO DA ATIVIDADE DA EMPRESA'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','FE1RESCISAO DO CONTRATO DE TRABALHO POR FALECIMENTO DO EMPREGADOR INDIVIDUAL POR OPCAO DO EMPREGADO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','RA1RESCISAO ANTECIPADA, PELO EMPREGADO, DO CONTRATO DE TRABALHO POR PRAZO DETERMINADO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','SJ1RESCISAO CONTRATUAL A PEDIDO DO EMPREGADO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','FT1RESCISAO DO CONTRATO DE TRABALHO POR FALECIMENTO DO EMPREGADO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','PD0EXTINCAO NORMAL DO CONTRATO DE TRABALHO POR PRAZO DETERMINADO'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','RI2RESCISAO INDIRETA'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','CR0RESCISAO POR CULPA RECIPROCA'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','FM0RESCISAO POR FORCA MAIOR'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','NC0RESCISAO POR NULIDADE DO CONTRATO DE TRABALHO, DECLARADA EM DECISAO JUDICIAL'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI

ElseIf !dbSeek(cFilRCC+'S019'+cFilRCC_Us+Space(6)+'013')
	RecLock('RCC',.T.)
	RCC->RCC_FILIAL := cFilRCC
	RCC->RCC_CODIGO := 'S019'
	RCC->RCC_FIL    := cFilRCC_Us
	RCC->RCC_CHAVE  := Space(6)
	RCC->RCC_SEQUEN := '013'
	RCC->RCC_CONTEU := 'NC0RESCISAO POR NULIDADE DO CONTRATO DE TRABALHO, DECLARADA EM DECISAO JUDICIAL'
	MsUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S020  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S020')

	aTabela	:=	{}
	cNomeArq := 'S020'
	//													                      1         2         3         4         5         6         7         8         9         0         1         2
	//													          123123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','001SALARIO FIXO                                                                                        SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','002GARANTIA                                                                                            SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','003PRODUCAO                                                                                            NSNS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','004HORAS EXTRAS                                                                                        NSSN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','005HORAS TRABALHADAS NO MES                                                                            NSNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','006PERCENTAGEM                                                                                         SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','007COMISSAO                                                                                            SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','008PREMIOS                                                                                             SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','009MULTA ARTIGO 477 PARAGRAFO 8 CLT - ATRASO PAGAMENTO RESCISAO                                        SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','010VIAGENS                                                                                             SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','011GORJETAS                                                                                            SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','012HORAS ADICIONAL NOTURNO                                                                             NSSN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','013INSALUBRIDADE                                                                                       NNSS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','014PERICULOSIDADE                                                                                      NNSS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','015SOBREAVISO                                                                                          NSSN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','016PRONTIDAO                                                                                           NSSN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','017GRATIFICACAO                                                                                        SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','018ADICIONAL TEMPO SERVICO                                                                             NNSS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','019ADICIONAL POR TRANSFERENCIA DE LOCALIDADE DE TRABALHO                                               NNSS'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','020SALARIO FAMILIA NO QUE EXCEDER O VALOR LEGAL OBRIGATORIO                                            SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','021ABONO OU GRATIFICACAO DE FERIAS, DESDE QUE EXCEDENTE A 20 DIAS DO SALARIO, CONCEDIDO EM VIRTUDE D...SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','022DIARIAS PARA VIAGEM, PELO SEU VALOR GLOBAL, QUANDO EXCEDEREM A 50% DA REMUNERACAO DO EMPREGADO, D...SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','023AJUDA DE CUSTO - ARTIGO 470 CLT                                                                     SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','024ETAPAS, NO CASO DOS MARITIMOS                                                                       SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','025LICENCA PREMIO INDENIZADA                                                                           SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','026QUEBRA DE CAIXA                                                                                     SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','027PARTICIPACAO DO EMPREGADO NOS LUCRO OU RESUTADOS DA EMPRESA, PAGA NOS TERMOS DA LEGISLACAO          SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','028INDENIZACAO RECEBIDA A TITULO DE INCENTIVO A DEMISSAO                                               SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','029BOLSA APRENDIZAGEM                                                                                  SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','030ABONOS DESVINCULADOS DO SALARIO                                                                     SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','031GANHOS EVENTUAIS DESVINCULADOS DO SALARIO                                                           SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','032REEMBOLSO CRECHE PAGO EM CONFORMIDADE A LEGISLACAO TRABALHISTA                                      SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','033REEMBOLSO BABA PAGO EM CONFORMIDADE A LEGISLACAO TRABALHISTA E PREVIDENCIARIA                       SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','034GRATIFICACAO SEMESTRAL                                                                              SNNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','035NUMERO DE DIAS TRABALHADOS NO MES                                                                   NSNN'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','036MULTA DO ART. 476-A, PARAGRAFO 5,DA CLT                                                             SNNN'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S021  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S021')

	aTabela	:=	{}
	cNomeArq := 'S021'
														  //               1         2         3         4         5
														  //   12312345678901234567890123456789012345678901234567890
    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','100RENDAS DE PROPRIEDADE IMOBILIARIA                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','110RENDAS DO TRASPORTE INTERNACIONAL                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','120LUCROS E DIVIDENTOS DISTRIBUIDOS                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','130JUROS                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','140ROYALTIES                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','150GANHOS DE CAPITAL                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','160RENDAS DO TRABALHO SEM VINCULO EMPREGATICIO       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','170RENDA DO TRABALHO COM VINCULO EMPREGATICIO        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','180REMUNERACAO DE ADMINISTRADORES                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','190RENDAS DE ARTISTAS E DE ESPORTISTAS               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','200PENSOES                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','210PAGAMENTOS GOVERNAMENTAIS                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','220RENDAS DE PROFESSORES E PESQUISADORES             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','230RENDAS DE ESTUDANTES E APRENDIZES                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','300OUTRAS RENDAS                                     '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S022  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S022')

	aTabela	:=	{}
	cNomeArq := 'S022'
																				  //             1         2         3         4         5         6         7         8
																				  // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','10RETENCAO DO IRRF - ALIQUOTA PADRAO                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','11RETENCAO DO IRRF - ALIQUOTA DA TABELA PROGRESSIVA                                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','12RETENCAO DO IRRF - ALIQUOTA DIFERENCIADA (PAISES TRIBUTACAO FAVORECIDA)          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','13RETENCAO DO IRRF - ALIQUOTA LIMITADA CONFORME CLAUSULA EM CONVENIO               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','30RETENCAO DO IRRF - OUTRAS HIPOTESES                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','40NAO-RETENCAO DO IRRF - ISENCAO ESTABELECIDA EM CONVENIO                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','41NAO-RETENCAO DO IRRF - ISENCAO PREVISTA EM LEI INTERNA                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','42NAO-RETENCAO DO IRRF - ALIQUOTA ZERO PREVISTA EM LEI INTERNA                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','43NAO-RETENCAO DO IRRF - PAGAMENTO ANTECIPADO DO IMPOSTO                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','44NAO-RETENCAO DO IRRF - MEDIDA JUDICIAL                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','50NAO-RETENCAO DO IRRF - OUTRAS HIPOTESES                                          '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S023  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S023')

	aTabela	:=	{}
	cNomeArq := 'S023'
																				  //             1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5
																				  // 1231234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','500A FONTE PAGADORA é MATRIZ DA BENEFICIARIA NO EXTERIOR.                                                                                                                                                                                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','510A FONTE PAGADORA é FILIAL, SUCURSAL OU AGENCIA DE BENEFICIARIA NO EXTERIOR.                                                                                                                                                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','520A FONTE PAGADORA é CONTROLADA OU COLIGADA DA BENEFICIARIA NO EXTERIOR, NA FORMA DOS PARAGRAFOS 1º E 2º DO ART. 243 DA LEI Nº 6404, DE 15 DE DEZEMBRO DE 1976.                                                                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','530A FONTE PAGADORA é CONTROLADORA OU COLIGADA DA BENEFICIARIA NO EXTERIOR, NA FORMA DOS PARAGRAFOR 1º E 2º DO ART. 243 DA LEI Nº 6404, DE 15 DE DEZEMBRO DE 1976.                                                                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','540A FONTE PAGADORA E A BENEFICIARIA NO EXTERIOR ESTAO SOB CONTROLE SOCIETARIO OU ADMINISTRATIVO COMUM OU QUANDO PELO MENOS 10% DO CAPITAL DE CADA UMA , PERTENCER A UMA MESMA PESSOA FISICA OU JURIDICA.                                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','550A FONTE PAGADORA E A BENEFICIARIA NO EXTERIOR TÊM PARTICIPACAO SOCIETARIA NO CAPITAL DE UMA TERCEIRA PESSOA JURIDICA, CUJA SOMA AS CARACTERIZE COMO CONTROLADORAS OU COLIGADAS NA FORMA DOS §§ 1º E 2º DO ART. 243 DA LEI Nº 6.404, DE 15 DE DEZ DE 1976'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','560A FONTE PAGADORA OU A BENEFICIARIA NO EXTERIOR MANTENHA CONTRATO DE EXCLUSIVIDADE COMO AGENTE, DISTRIBUIDOR OU CONCESSIONARIO NAS OPERACOES COM BENS,  SERVICOS E DIREITOS.                                                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','570A FONTE PAGADORA E A BENEFICIARIA MANTÉM ACORDO DE ATUACAO CONJUNTA.                                                                                                                                                                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','900NAO HA RELACAO ENTRE A FONTE PAGADORA E A BENEFICIARIA NO EXTERIOR.                                                                                                                                                                                     '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S024  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S024')

	aTabela	:=	{}
	cNomeArq := 'S024'
																				  //             1         2         3         4         5
																				  // 12312345678901234567890123456789012345678901234567890
    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','105BRASIL                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','013AFEGANISTAO                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','756AFRICA DO SUL                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','017ALBANIA, REPUBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','023ALEMANHA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','037ANDORRA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','040ANGOLA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','041ANGUILLA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','043ANTIGUA BARBUDA                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','047ANTILHAS HOLANDESAS                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','053ARABIA SAUDITA                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','059ARGELIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','063ARGENTINA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','064ARMENIA, REPUBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','065ARUBA                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','073ARZEBAIJAO, REPUBLICA DO                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','069AUSTRALIA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','072AUSTRIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','077BAHAMAS, ILHAS                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','080BAHREIN, ILHAS                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','081BANGLADESH                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','083BARBADOS                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','085BELARUS, REPUBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','087BELGICA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','088BELIZE                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','229BENIN                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','090BERMUDAS                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','097BOLIVIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','098BOSNIA-HERZEGOVINA                                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','101BOTSUANA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','108BRUNEI                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','111BULGARIA, REPUBLICA DA                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','031BURKINA FASO                                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','115BURUNDI                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','119BUTAO                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','127CABO VERDE, REPUBLICA DE                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','145CAMAROES                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038','141CAMBOJA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039','149CANADA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040','151CANARIAS, ILHAS                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041','153CASAQUISTAO, REPUBLICA DO                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042','154CATAR                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043','137CAYMAN, ILHAS                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044','788CHADE                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045','158CHILE                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','046','160CHINA, REPUBLICA POPULAR                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','047','163CHIPRE                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','048','511CHRISTMAS, ILHAS (NAVIDAD)                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','049','741CINGAPURA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','050','165COCOS-KEELING, ILHAS                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','051','169COLOMBIA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','052','173COMORES, ILHAS                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','053','177CONGO                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','054','888CONGO, REPÚBLICA DEMOCRÁTICA DO                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','055','183COOK, ILHAS                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','056','190COREIA, REPUBLICA                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','057','187COREIA, REPUBLICA POPULAR DEMOCRATICA             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','058','193COSTA DO MARFIM                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','059','196COSTA RICA                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','060','198COVEITE                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','061','195CROACIA, REPUBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','062','199CUBA                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','063','998DELEGAÇÃO ESPECIAL DA PALESTINA                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','064','232DINAMARCA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','065','783DJIBUTI                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','066','235DOMINICA, ILHA                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','067','372DUBAI                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','068','237DUBAI                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','069','240EGITO                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','070','687EL SALVADOR                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','071','244EMIRADOS ÁRABES UNIDOS                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','072','243ERITREIA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','073','239EQUADOR                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','074','247ESLOVACA, REPÚBLICA                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','075','246ESLOVÊNIA, REPÚBLICA DA                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','076','245ESPANHA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','077','249ESTADOS UNIDOS                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','078','251ESTÔNIA, REPÚBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','079','253ETIÓPIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','080','255FALKLAND (ILHAS MALVINAS)                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','081','259FEROE, ILHAS                                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','082','263FEZZAN                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','083','870FIDJI                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','084','267FILIPINAS                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','085','271FINLANDIA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','086','161FORMOSA(TAIWAN)                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','087','275FRANCA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','088','281GABAO                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','089','285GAMBIA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','090','289GANA                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','091','291GEORGIA, REPUBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','092','293GIBRALTAR                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','093','297GRANADA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','094','301GRECIA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','095','305GROENLANDIA                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','096','309GUADALUPE                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','097','313GUAM                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','098','317GUATEMALA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','099','337GUIANA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','100','325GUIANA FRANCESA                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','101','329GUINE                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','102','334GUINE-BISSAU                                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','103','331GUINE-EQUATORIAL                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','104','341HAITI                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','105','345HONDURAS                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','106','351HONG KONG                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','107','355HUNGRIA, REPUBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','108','357IEMEM                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','109','361INDIA                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','110','365INDONESIA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','111','367INGLATERRA                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','112','372IRA, REPUBLICA ISLAMICA DO                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','113','369IRAQUE                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','114','375IRLANDA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','115','379ISLANDIA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','116','383ISRAEL                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','117','386ITALIA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','118','388IUGOSLAVIA, REPUBLICA FEDERATIVA DA               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','119','391JAMAICA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','120','399JAPAO                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','121','150JERSEY, ILHA DO CANAL										 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','122','396JOHNSTON, ILHAS                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','123','403JORDANIA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','124','411KIRIBATI                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','125','420LAOS, REPUBLICA POPULAR DEMOCRATICA               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','126','423LEBUAN, ILHAS                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','127','426LESOTO                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','128','427LETONIA, REPUBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','129','431LIBANO                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','130','434LIBERIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','131','438LIBIA                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','132','440LIECHTENSTEIN                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','133','442LITUÂNIA, REPÚBLICA DA                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','134','445LUXEMBURGO                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','135','447MACAU                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','136','449MACEDÔNIA, ANT.REP.IUGOSLAVA                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','137','450MADAGASCAR                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','138','452MADEIRA, ILHA DA                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','139','455MALÁSIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','140','458MALAVI                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','141','461MALDIVAS                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','142','464MALI                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','143','467MALTA                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','144','359MAN, ILHA DE                                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','145','472MARIANAS DO NORTE                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','146','474MARROCOS                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','147','476MARSHALL, ILHAS                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','148','477MARTINICA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','149','485MAURÍCIO                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','150','488MAURITÂNIA                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','151','493MÉXICO                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','152','093MIANMAR (BIRMÂNIA)                                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','153','499MICRONÉSIA                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','154','490MIDWAY, ILHAS                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','155','505MOÇAMBIQUE                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','156','494MOLDOVA, REPÚBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','157','495MÔNACO                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','158','497MONGÓLIA                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','159','498MONTENEGRO                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','160','501MONTSERRAT, ILHAS                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','161','507NAMÍBIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','162','508NAURU                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','163','517NEPAL                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','164','521NICARÁGUA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','165','525NIGER                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','166','528NIGÉRIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','167','531NIUE, ILHA                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','168','535NORFOLK, ILHA                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','169','538NORUEGA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','170','542NOVA CALEDONIA                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','171','548NOVA ZELANDIA                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','172','556OMÃ                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','173','563PACIFICO, ILHAS DO (ADMINIST. DOS EUA)            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','174','566PACIFICO, ILHAS DO (POSSESSAO DOS EUA)            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','175','573PAISES BAIXOS (HOLANDA)                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','176','575PALAU                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','177','580PANAMA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','178','545PAPUA NOVA GUINE                                  '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','179','576PAQUISTAO                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','180','586PARAGUAI                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','181','589PERU                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','182','593PITCAIRN, ILHA DE                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','183','599POLINESIA FRANCESA                                '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','184','603POLONIA, REPUBLICA DA                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','185','611PORTO RICO                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','186','607PORTUGAL                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','187','623QUENIA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','188','625QUIRGUIZ, REPUBLICA DA                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','189','628REINO UNIDO                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','190','640REPUBLICA CENTRO-AFRICANA                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','191','647REPUBLICA DOMINICANA                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','192','660REUNIAO, ILHA                                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','193','670ROMENIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','194','675RUANDA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','195','676RUSSIA, FEDERACAO DA                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','196','685SAARA OCIDENTAL                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','197','677SALOMAO, ILHAS                                    '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','198','690SAMOA                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','199','691SAMOA AMERICANA                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','200','697SAN MARINO                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','201','710SANTA HELENA                                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','202','715SANTA LÚCIA                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','203','678SAINT KITTS E NEVIS                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','204','695SÃO CRISTÓVÃO E NEVES, ILHAS                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','205','700SÃO PEDRO E MIQUELON                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','206','720SÃO TOMÉ E PRÍNCIPE, ILHAS                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','207','705SÃO VICENTE E GRANADINAS                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','208','728SENEGAL                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','209','735SERRA LEOA                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','210','737SERVIA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','211','731SEYCHELLES                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','212','744SÍRIA, REPÚBLICA ÁRABE DA                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','213','748SOMÁLIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','214','750SRI LANKA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','215','754SUAZILÂNDIA                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','216','759SUDÃO                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','217','764SUÉCIA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','218','767SUÍÇA                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','219','770SURINAME                                          '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','220','776TAILÂNDIA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','221','772TADJIQUISTÃO, REPÚBLICA DO                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','222','780TANZÂNIA, REPÚBLICA UNIDA DA                      '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','223','791TCHECA, REPÚBLICA                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','224','782TERRITÓRIO BRITÂNICO NO OCEANO ÍNDICO             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','225','795TIMOR LESTE                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','226','800TOGO                                              '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','227','810TONGA                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','228','805TOQUELAU, ILHAS                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','229','815TRINIDAD E TOBAGO                                 '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','230','820TUNÍSIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','231','823TURCAS E CAICOS, ILHAS                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','232','824TURCOMENISTÃO, REPÚBLICA DO                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','233','827TURQUIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','234','828TUVALU                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','235','831UCRÂNIA                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','236','833UGANDA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','237','845URUGUAI                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','238','847UZBEQUISTÃO, REPÚBLICA DO                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','239','551VANUATU                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','240','848VATICANO, ESTADO DA CIDADE DO                     '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','241','873WAKE, ILHA                                        '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','242','850VENEZUELA                                         '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','243','858VIETNÃ                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','244','863VIRGENS, ILHAS (BRITÂNICAS)                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','245','866VIRGENS, ILHAS(EUA)                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','246','875WALLIS E FUTUNA, ILHAS                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','247','888ZAIRE                                             '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','248','890ZÂMBIA                                            '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','249','665ZIMBABUE                                          '})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S032  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)

DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S032')

	aTabela	:=	{}
	cNomeArq := 'S032'
	//													                      1         2         3         4         5         6         7         8         9         0         1         2
	//													          123123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','M  Mudança de regime estatutário'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','N1 Transferência de empregado para outro estabelecimento da mesma empresa'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','N2 Transferência de empregado para outra empresa que tenha assumido os encargos trabalhistas, sem que tenha havido rescisão de contrato de trabalho'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','O1 Afastamento temporário por motivo de acidente do trabalho, por período superior a 15 dias'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','O2 Novo afastamento temporário em decorrência do mesmo acidente do trabalho'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','O3 Afastamento temporário por motivo de acidente do trabalho, por período igual ou inferior a 15 dias'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','P1 Afastamento temporário por motivo de doença, por período superior a 15 dias'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','P2 Novo afastamento temporário em decorrência da mesma doença, dentro de 60 dias contados da cessação do afastamento anterior'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','P3 Afastamento temporário por motivo de doença, por período igual ou inferior a 15 dias'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','Q1 Afastamento temporário por motivo de licença-maternidade (120 dias)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','Q2 Prorrogação do afastamento temporário por motivo de licença-maternidade'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','Q3 Afastamento temporário por motivo de aborto não criminoso'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','Q4 Afastamento temporário por motivo de licença-maternidade decorrente de adoção ou guarda judicial de criança até 1 (um) ano de idade (120 dias)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','Q5 Afastamento temporário por motivo de licença-maternidade decorrente de adoção ou guarda judicial de criança a partir de 1 (um) ano até 4 (quatro) anos de idade (60 dias)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','Q6 Afastamento temporário por motivo de licença-maternidade decorrente de adoção ou guarda judicial de criança a partir de 4 (quatro) anos até 8 (oito) anos de idade (30 dias)'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','Q7 Prorrogação da duração da licença-maternidade - Programa Empresa Cidadã - Lei no. 11.770/2008'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','R  Afastamento temporário para prestar serviço militar'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','S2 Falecimento'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','S3 Falecimento motivado por acidente de trabalho'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','U1 Aposentadoria por tempo de contribuição ou idade sem continuidade de vínculo empregatício'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','U3 Aposentadoria por invalidez'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','W  Afastamento temporário para exercício de mandato sindical'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','X1 Licença com percepção de salário'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','X2 Licença sem percepção de salário'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','X3 Afastamento por suspensão do contrato de trabalho prevista no art. 476-A da CLT'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','Y  Outros motivos de afastamento temporário'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','Z1 Retorno de afastamento temporário por motivo de licença-maternidade, informado pela movimentação Q1'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','Z2 Retorno de afastamento temporário por motivo de acidente do trabalho, por período superior a 15 dias, informado pela movimentação O1'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','Z3 Retorno de novo afastamento temporário em decorrência do mesmo acidente do trabalho, informado pela movimentação O2'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','Z4 Retorno do afastamento temporário para prestar serviço militar obrigatório, informado pela movimentação R'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','Z6 Retorno de afastamento temporário por motivo de acidente do trabalho, por período igual ou inferior a 15 dias, informado pela movimentação O3'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','Z7 Retorno de afastamento temporário por motivo de doença, por período superior a 15 dias, informado pela movimentação P1'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','Z8 Retorno de novo afastamento temporário em decorrência da mesma doença, dentro de 60 dias contados da cessação do afastamento anterior, informado pela movimentação P2'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','Z9 Retorno de licença com percepção de salário, informado pela movimentação X1'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','Z10Retorno de licença sem percepção de salário, informado pela movimentação X2'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','Z11Retorno da aposentadoria por invalidez, informado pela movimentação U3'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','Z12Retorno do afastamento temporário para exercício de mandato sindical, informado pela movimentação W'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038','Z13Retorno do afastamento temporário por motivo de aborto não criminoso, informado pela movimentação Q3'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039','Z14Retorno da prorrogação do afastamento temporário por motivo de licençamaternidade, informado pela movimentação Q2'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040','Z15Retorno de afastamento temporário por motivo de licença-maternidade, informado pela movimentação Q4'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041','Z16Retorno de afastamento temporário por motivo de licença-maternidade, informado pela movimentação Q5'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042','Z17Retorno de afastamento temporário por motivo de licença-maternidade, informado pela movimentação Q6'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043','Z18Retorno de afastamento temporário por motivo de doença, por período igual ou inferior a 15 dias, informado pela movimentação P3'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044','Z19Retorno do afastamento por suspensão do contrato de trabalho prevista no art. 476-A da CLT, informado pela movimentação X3'})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045','Z20Retorno de afastamento temporário por motivo de licença-maternidade (Programa Empresa Cidadã) - Q7'})

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S047  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEfd := If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.,.F.}), {.F.,.F.,.F.,.F.} )

If aEfd[1]
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S047')         
	
		if aEfd[4]
						aTabela	:=	{}
			cNomeArq := 'S047'
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','1000Salário, vencimento, soldo ou subsídio'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','1002Descanso semanal remunerado - DSR'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','1003Horas extraordinárias'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','1004Horas extraordinárias - Indenização de banco de horas'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','1005Direito de arena'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','1006Intervalos intra e inter jornadas não concedidos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','1007Luvas e premiações'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','1009Salário-família - complemento'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','1010Salário in natura - pagos em bens ou serviços'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','1011Sobreaviso e prontidão'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','1020Férias - gozadas'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','1021Férias - abono ou gratificação de férias superior a 20 dias'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','1022Férias - abono ou gratificação de férias não excedente a 20 dias'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','1023Férias - abono pecuniário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','1024Férias - o dobro na vigência do contrato'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','1040Licença-prêmio'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','1041Licença-prêmio indenizada'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','1050Remuneração de dias de afastamento'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','1080Stock Option'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','1099Outras verbas salariais'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','1201Adicional de função / cargo confiança'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','1202Adicional de insalubridade'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','1203Adicional de periculosidade'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','1204Adicional de transferência'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','1205Adicional noturno'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','1206Adicional por tempo de serviço'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','1207Comissões, porcentagens, produção'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','1208Gueltas ou gorjetas - repassadas por fornecedores ou clientes'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','1209Gueltas ou gorjetas - repassadas pelo empregador'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','1210Gratificação por acordo ou convenção coletiva'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','1211Gratificações'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','1212Gratificações ou outras verbas de natureza permanente'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','1213Gratificações ou outras verbas de natureza transitória'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','1214Adicional de penosidade'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','1215Adicional de unidocência'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','1225Quebra de caixa'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','1230Remuneração do dirigente sindical'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038','1299Outros adicionais'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039','1300PLR - Participação em Lucros ou Resultados'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040','1350Bolsa de estudo - estagiário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041','1351Bolsa de estudo - médico residente'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042','1352Bolsa de estudo ou pesquisa'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043','1401Abono'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044','1402Abono PIS / PASEP'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045','1403Abono legal'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','046','1404Auxílio babá'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','047','1405Assistência médica'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','048','1406Auxílio-creche'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','049','1407Auxílio-educação'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','050','1409Salário-família'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','051','1410Auxílio - Locais de difícil acesso'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','052','1601Ajuda de custo - aeronauta'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','053','1602Ajuda de custo de transferência'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','054','1620Ressarcimento de despesas pelo uso de veículo próprio'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','055','1621Ressarcimento de despesas de viagem, exceto despesas com veículos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','056','1623Ressarcimento de provisão'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','057','1629Ressarcimento de outras despesas'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','058','1651Diárias de viagem - até 50% do salário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','059','1652Diárias de viagem - acima de 50% do salário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','060','1801Alimentação'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','061','1802Etapas (marítimos)'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','062','1805Moradia'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','063','1810Transporte'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','064','2501Prêmios'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','065','2510Direitos autorais e intelectuais'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','066','2801Quarentena remunerada'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','067','2901Empréstimos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','068','2902Vestuário e equipamentos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','069','2920Reembolsos diversos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','070','2930Insuficiência de saldo'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','071','2999Arredondamentos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','072','3501Remuneração por prestação de serviços'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','073','3505Retiradas (pró-labore) de diretores empregados'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','074','3506Retiradas (pró-labore) de diretores não empregados'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','075','3508Retiradas (pró-labore) de proprietários ou sócios'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','076','3509Honorários a conselheiros'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','077','3520Remuneração de cooperado'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','078','4010Complementação salarial de auxílio-doença'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','079','4050Salário maternidade'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','080','4051Salário maternidade - 13° salário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','081','500113º salário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','082','500513° salário complementar'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','083','5501Adiantamento de salário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','084','550413º salário - Adiantamento'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','085','5510Adiantamento de benefícios previdenciários'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','086','6000Saldo de salários na rescisão contratual'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','087','600113º salário relativo ao aviso-prévio indenizado'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','088','600213° salário proporcional na rescisão'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','089','6003Indenização compensatória do aviso-prévio'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','090','6004Férias - o dobro na rescisão'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','091','6006Férias proporcionais'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','092','6007Férias vencidas na rescisão'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','093','6101Indenização compensatória - multa rescisória 20 ou 40% (CF/88)'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','094','6102Indenização do art. 9º lei nº 7.238/84'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','095','6103Indenização do art. 14 da lei nº 5.889, de 8 de junho de 1973'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','096','6104Indenização do art. 479 da CLT'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','097','6105Indenização recebida a título de incentivo a demissão'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','098','6106Multa do art. 477 da CLT'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','099','6107Indenização por quebra de estabilidade'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','100','6129Outras Indenizações'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','101','6901Desconto do aviso-prévio'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','102','6904Multa prevista no art. 480 da CLT'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','103','7001Proventos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','104','7002Proventos - Pensão por morte Civil'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','105','7003Proventos - Reserva'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','106','7004Proventos - Reforma'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','107','7005Pensão Militar'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','108','9200Desconto de Adiantamentos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','109','9201Contribuição Previdenciária'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','110','9203Imposto de renda retido na fonte'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','111','9205Provisão de contribuição previdenciária e IRRF'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','112','9209Faltas ou atrasos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','113','9210DSR s/faltas e atrasos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','114','9213Pensão alimentícia'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','115','921413° salário - desconto de adiantamento'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','116','9216Desconto de vale-transporte'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','117','9217Contribuição a Outras Entidades e Fundos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','118','9218Retenções judiciais'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','119','9219Desconto de assistência médica ou odontológica'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','120','9220Alimentação - desconto'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','121','9221Desconto de férias'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','122','9222Desconto de outros impostos e contribuições'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','123','9223Previdência complementar - parte do empregado'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','124','9224FAPI - parte do empregado'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','125','9225Previdência complementar - parte do servidor'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','126','9226Desconto de férias - abono'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','127','9230Contribuição Sindical - Compulsória'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','128','9231Contribuição Sindical - Associativa'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','129','9232Contribuição Sindical - Assistencial'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','130','9233Contribuição sindical - Confederativa'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','131','9250Seguro de vida - desconto'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','132','9254Empréstimos consignados - desconto'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','133','9255Empréstimos do empregador - desconto'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','134','9258Convênios'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','135','9270Danos e prejuízos causados pelo trabalhador'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','136','9290Desconto de pagamento indevido em meses anteriores'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','137','9299Outros descontos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','138','9901Base de cálculo da contribuição previdenciária'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','139','9902Total da base de cálculo do FGTS'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','140','9903Total da base de cálculo do IRRF'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','141','9904Total da base de cálculo do FGTS rescisório'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','142','9905Serviço militar'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','143','9906Remuneração no exterior'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','144','9908FGTS - depósito'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','145','9910Seguros'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','146','9911Assistência Médica'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','147','9930Salário maternidade pago pela Previdência Social'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','148','993113° salário maternidade pago pela Previdência Social'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','149','9932Auxílio-doença acidentário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','150','9933Auxílio-doença'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','151','9938Isenção IRRF - 65 anos'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','152','9939Outros valores tributáveis'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','153','9950Horas extraordinárias - Banco de horas'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','154','9951Horas compensadas - Banco de horas'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','155','9989Outros valores informativos'})			
		else 
			If aEfd[3]
				aTabela	:=	{}
				cNomeArq := 'S047'      
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','1000Salário, vencimento, soldo ou subsídio.								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','1002Descanso semanal remunerado - DSR									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','1003Horas extraordinárias												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','1004Horas extraordinárias – Indenização de banco de horas				'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','1005Direito de arena														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','1007Luvas e premiações													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','1009Salário-família – complemento										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','1010Salário in natura - pagos em bens ou serviços						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','1011Sobreaviso															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','1020Férias – gozadas														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','1021Férias - abono ou gratificação de férias superior a 20 dias			'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','1022Férias - abono ou gratificação de férias não excedente a 20 dias		'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','1023Férias - abono pecuniário											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','1024Férias - o dobro na vigência do contrato								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','1040Licença-prêmio														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','1041Licença-prêmio indenizada											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','1099Outras verbas salariais												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','1201Adicional de função / cargo confiança								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','1202Adicional de insalubridade											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','1203Adicional de periculosidade											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','1204Adicional de transferência											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','1205Adicional noturno													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','1206Adicional por tempo de serviço										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','1207Comissões, porcentagens, produção									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','1208Gueltas																'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','1209Gorjetas																'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','1210Gratificação por acordo ou convenção coletiva						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','1211Gratificações														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','1213Quebra de caixa														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','1215Adicional de Unidocência												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','1230Remuneração do dirigente sindical									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','1299Outros Adicionais													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','1300PLR – Participação em Lucros ou Resultados							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','1350Bolsa de estudo - estagiário											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','1351Bolsa de estudo – médico residente									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','1352Bolsa de estudo ou pesquisa											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','1401Abono																'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038','1402Abono PIS / PASEP													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039','1403Abono legal															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040','1404Auxílio babá															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041','1405Assistência médica													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042','1406Auxílio-creche														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043','1407Auxílio-educação														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044','1409Salário-família														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045','1410Auxílio – Locais de difícil acesso									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','046','1601Ajuda de custo - aeronauta											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','047','1602Ajuda de custo de transferência										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','048','1620Ressarcimento de despesas pelo uso de veículo do empregado			'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','049','1621Ressarcimento de despesas de viagem, exceto despesas com veículos	'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','050','1629Ressarcimento de outras despesas										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','051','1651Diárias de viagem – até 50% do salário								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','052','1652Diárias de viagem – acima de 50% do salário							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','053','1801Alimentação															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','054','1802Etapas (marítimos)													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','055','1805Moradia																'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','056','1810Transporte															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','057','2501Prêmios																'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','058','2510Direitos Autorais e Intelectuais										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','059','2901Empréstimos															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','060','2902Vestuário e equipamentos												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','061','2920Reembolsos diversos													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','062','2930Insuficiência de saldo												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','063','3501Prestação de serviços                         						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','064','3505Retiradas (pró-labore) de diretores empregados						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','065','3506Retiradas (pró-labore) de diretores não empregados					'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','066','3508Retiradas (pró-labore) de proprietários ou sócios					'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','067','3509Honorários a conselheiros											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','068','3520Remuneração de cooperado												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','069','4010Complementação salarial de auxílio-doença							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','070','4050Salário maternidade													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','071','4051Salário maternidade – 13° salário									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','072','500113º salário															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','073','500513° salário complementar												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','074','5501Adiantamento de salário												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','075','550413º salário - 1ª parcela												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','076','5510Adiantamento de benefícios previdenciários							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','077','6000Saldo de salários na rescisão contratual								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','078','600113º salário relativo ao aviso-prévio indenizado						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','079','600213° salário proporcional na rescisão									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','080','6003Indenização compensatória do aviso-prévio							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','081','6004Férias - o dobro na rescisão											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','082','6006Férias proporcionais													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','083','6007Férias vencidas na rescisão											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','084','6101Indenização compensatória - multa rescisória 20 ou 40% (CF/88)		'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','085','6102Indenização do art. 9º lei nº 7.238/84								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','086','6103Indenização do art. 14 da lei nº 5.889, de 8 de junho de 1973		'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','087','6104Indenização do art. 479 da CLT										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','088','6105Indenização recebida a título de incentivo a demissão.				'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','089','6106Multa do art. 477 da CLT.											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','090','6107Indenização por quebra de estabilidade								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','091','6129Outras Indenizações													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','092','6901Desconto do aviso-prévio												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','093','6904Multa prevista no art. 480 da CLT									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','094','7001Proventos															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','095','9200Desconto de Adiantamentos											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','096','9201Contribuição Previdenciária											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','097','9203Imposto de renda retido na fonte										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','098','9208Atrasos																'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','099','9209Faltas																'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','100','9210DSR s/faltas e atrasos												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','101','9211Faltas e atrasos - estagiários										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','102','9213Pensão alimentícia													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','103','921413° salário – desconto da primeira parcela							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','104','9216Desconto de valetransporte											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','105','9217Contribuição a Outras Entidades e Fundos								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','106','9218Retenções judiciais													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','107','9219Desconto de assistência médica ou odontológica						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','108','9220Alimentação – desconto												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','109','9221Desconto de férias													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','110','9222Desconto de outros impostos e contribuições							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','111','9223Previdência complementar – parte do empregado						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','112','9224FAPI – parte do empregado											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','113','9225Funpresp – parte do servidor											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','114','9230Contribuição Sindical – Compulsória									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','115','9231Contribuição Sindical – Associativa									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','116','9232Contribuição Sindical – Assistencial									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','117','9233Contribuição sindical – Confederativa								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','118','9250Seguro de vida – desconto											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','119','9254Empréstimos consignados – desconto									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','120','9255Empréstimos do empregador – desconto									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','121','9258Convênios															'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','122','9270Danos e prejuízos causados pelo trabalhador							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','123','9290Desconto de pagamento indevido em meses anteriores					'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','124','9299Outros descontos														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','125','9901Base de cálculo da contribuição previdenciária						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','126','9902Total da base de cálculo do FGTS 									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','127','9903Total da base de cálculo do IRRF										'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','128','9904Total da base de cálculo do FGTS rescisório							'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','129','9905Serviço militar														'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','130','9910Seguros																'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','131','9911Assistência Médica													'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','132','9930Salário maternidade pago pela Previdência Social						'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','133','993113° salário maternidade pago pela Previdência Social					'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','134','9932Auxílio-acidente do trabalho											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','135','9938Isenção IRRF – 65 anos												'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','136','9939Outros valores tributáveis											'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','137','9950Horas extraordinárias – Banco de horas								'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','138','9951Horas compensadas – Banco de horas									'})
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','139','9989Outros valores informativos											'})			
			else
				aTabela	:=	{}
				cNomeArq := 'S047'
				If aEfd[2] .Or. cGsPubl == "2" 				         		//             1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001', '1000Salário, vencimento, soldo ou subsídio.																																								  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002', '1002Descanso semanal remunerado - DSR																																								  	      '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003', '1003Horas extraordinárias																																								  					  '})	
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004', '1004Horas extraordinárias - Indenização de banco de horas																																					  '})	
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005', '1005Direito de arena																																												  		  '})	
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006', '1007Luvas e premiações																																											  		  '})	
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007', '1009Salário-família - complemento																																									  		  '})	
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008', '1010Salário in natura - pagos em bens ou serviços																																							  '})	
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009', '1011Sobreaviso																																												  			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010', '1014Bolsa de estudo - estagiário																																									  		  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011', '1099Outras verbas salariais																																										  		  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012', '1201Adicional de função / cargo confiança																																							  		  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013', '1202Adicional de insalubridade																																										  	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014', '1203Adicional de periculosidade																																										  	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015', '1204Adicional de transferência																																										  	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016', '1205Adicional noturno																																								 					  	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017', '1206Adicional por tempo de serviço																													  													  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018', '1207Comissões, porcentagens, produção																																							  			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019', '1208Gueltas								  																																								  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020', '1209Gorjetas																		  																														  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021', '1210Gratificação por acordo ou convenção coletiva																			  																				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022', '1211Gratificações																																					  										  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023', '1212Participação em lucros ou resultados da empresa - PLR											  																										  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024', '1213Quebra de caixa																														  																  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025', '1299Outros Adicionais e Auxílios																																				  							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026', '1401Abono																				  																													  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027', '1402Abono PIS / PASEP																											  																			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028', '1403Abono legal																																						  									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029', '1404Auxílio babá																												  																			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030', '1405Assistência médica																																				  									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031', '1406Auxílio-creche																																											  			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032', '1407Auxílio-educação																																								  						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033', '1408Previdência complementar																																								 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034', '1409Salário-família																																								  						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035', '1410Seguros																																								  								  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036', '1601Ajuda de custo - aeronauta																																							 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037', '1602Ajuda de custo de transferência																																						  				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038', '1603Diárias de viagem - acima de 50% do salário																																							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039', '1604Diárias de viagem - até 50% do salário																																								  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040', '1605Ressarcimento de despesas pelo uso de veículo do empregado																																			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041', '1606Outras indenizações e ressarcimentos																																					   				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042', '1801Alimentação / cesta básica - inscrita no PAT																																							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043', '1802Alimentação / cesta básica - não inscrita no PAT																																						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044', '1803Vale-transporte (lei nº 7.418/85)																																										  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045', '1804Etapas (marítimos)																																								 				   	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','046', '3501Direitos autorais																																								 						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','047', '3503Prestação de serviços - transportador autônomo																																					      '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','048', '3504Prestação de serviços, exceto transportador autônomo																																					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','049', '3505Retiradas (pró-labore) de diretores empregados																																						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','050', '3506Retiradas (pró-labore) de diretores não empregados																																					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','051', '3508Retiradas (pró-labore) de proprietários ou sócios																																						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','052', '3509Vestuário e equipamentos																																							  					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','053', '3510Prêmios																																							   									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','054', '3511Pagamentos a não residentes no país																																						  			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','055', '3512Empréstimos																																															  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','056', '3513Reembolsos diversos																																													  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','057', '4001Auxílio-acidente do trabalho																																											  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','058', '4002Complementação salarial de auxílio-doença																																								  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','059', '4003Licença-prêmio																																														  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','060', '4004Remuneração do dirigente sindical																																								 		  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','061', '4005Salário maternidade																																								 					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','062', '500113º salário - 1ª parcela																																								 			      '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','063', '500213º salário																																								 							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','064', '5501Férias - abono ou gratificação de férias superior a 20 dias																																			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','065', '5502Férias - abono ou gratificação de férias não excedente a 20 dias																																		  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','066', '5503Férias - abono pecuniário																																							   					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','067', '5505Férias - gozadas																																								 						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','068', '5507Férias - o dobro na vigência do contrato																																						   		  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','069', '5509Desconto de férias																																							   						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','070', '600113º salário relativo ao aviso-prévio indenizado																																						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','071', '600213º salário proporcional na rescisão																																									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','072', '6003Aviso-prévio - indenizado																																								 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','073', '6004Férias - o dobro na rescisão																																											  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','074', '6006Férias proporcionais																																							   						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','075', '6007Férias vencidas na rescisão																																							   				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','076', '6009Indenização compensatória - multa rescisória 20 ou 40% (CF/88)																																		  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','077', '6010Indenização do art. 9º lei nº 7.238/84																																							 	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','078', '6011Indenização do art. 14 da lei nº 5.889, de 8 de junho de 1973																																			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','079', '6012Indenização do art. 479 da CLT																																								 		  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','080', '6014Indenização recebida a título de incentivo a demissão.																																				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','081', '6015Multa do art. 477 da CLT.																																								 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','082', '6016Saldo de salários pagos na rescisão																																									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','083', '6017Desconto do aviso-prévio																																								 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','084', '7901Insuficiência de saldo																																								 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','085', '9001Adiantamentos																																								 							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','086', '9201Contribuição Previdenciária mensal																																									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','087', '9202Contribuição previdenciária sobre o 13º salário																																						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','088', '9203Imposto de renda mensal																																								 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','089', '9204Imposto de renda sobre férias																																							   				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','090', '9205Imposto de renda sobre 13º salário																																						   			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','091', '9206Imposto de renda sobre PLR																																							   				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','092', '9207Imposto de renda sobre rendimentos recebidos acumuladamente																																			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','093', '9208Atrasos																																								 							      '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','094', '9209Faltas																																							   									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','095', '9210DSR s/faltas e atrasos																																												  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','096', '9211Contribuição Sindical																																							   						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','097', '9212Convênios																																								 								  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','098', '9213Pensão alimentícia																																								 					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','099', '921413º salário - desconto da primeira parcela																																							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','100', '9215Multa prevista no art. 480 da CLT																																							   			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','101', '9216Desconto de vale-transporte																																								 			  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','102', '9217Contribuição a Outras Entidades e Fundos																																							   	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','103', '9218Retenções judiciais																																								 					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','104', '9219Desconto de assistência médica ou odontológica																																						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','105', '9220Alimentação - desconto																																								 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','106', '9221Desconto de outros impostos e contribuições																																							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','107', '9222Previdência complementar - parte do empregado																																							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','108', '9223Seguro de vida - desconto																																							   					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','109', '9224Empréstimos consignados - desconto																																								 	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','110', '9225Empréstimos do empregador - desconto																																								 	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','111', '9226Danos e prejuízos causados pelo trabalhador																																							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','112', '9290Desconto de pagamento indevido em meses anteriores																																					  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','113', '9299Outros descontos																																							   							  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','114', '9901Base de cálculo da contribuição previdenciária																																						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','115', '9902Base de cálculo do FGTS																																								 				  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','116', '9903Base de cálculo do IRRF																																												  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','117', '9904Base de cálculo do FGTS rescisório																																									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','118', '9905Serviço militar																																								  						  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','119', '9906Horas extraordinárias - Banco de horas																																							 	  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','120', '9907Horas compensadas - Banco de horas																																									  '})
					aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','121', '9989Outros valores informativos																																								 			  '})
				Else
																			//123412345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
				    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','1000Salário                                                                   																															 '})
					//A Rubrica 1001 deixa de existir na Fase 2 e atencao pois ela e utitilizada em teste se a fase 2 foi executada ou nao no fonte GPEM017, nao altere a descricao ou altere e ajsute o GPEM017 
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','1001Vencimento, soldo, subsidio                                                                         																									 '})
					//******************************************************************************************************************************************************************************************
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','1002Descanso semanal remunerado - DSR                                                               																										 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','1003Horas extraordinárias                                     														   																					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','1004Adiantamento salarial                                                             																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','1005Direito de arena                                                            																															 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','1006Etapas (marítimos)                  																																									 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','1007Luvas, direitos de arena e outros similares                  																																			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','1008Outras verbas salariais                                                                 																												 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','1009Salário família - no que exceder do valor legal obrigatório                                                                 																			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','1010Salário in natura - pagos em bens ou serviços                                                                 																						 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','1011Sobreaviso                                                                 																															 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','1012Reembolso de vale transporte                                                                 																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','1013Reembolso do vale alimentação                                                                 																										 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','1014Bolsa de estudo - estagiário                                                                																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','1201Adicional de função / cargo confiança                                                                 																								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','1202Adicional de insalubridade                                                                 																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','1203Adicional de periculosidade                                                                 																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','1204Adicional de transferência                                                                 																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','1205Adicional noturno                                                                 																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','1206Adicional por tempo de serviço                                                                 																										 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','1207Comissões, porcentagens, produção                                                                 																									 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','1208Gueltas                                                                 																																 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','1209Gorjetas                                                                 																																 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','1210Gratificação por acordo ou convenção coletiva                                                                 																						 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','1211Gratificações                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','1212Participações nos lucros ou resultados da empresa                                                                 																					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','1213Quebra de caixa                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','1401Abono                                                                 																																 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','1402Abono PIS / PASEP                                                                 																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','1403Abono legal                                                                 																															 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','1404Auxílio babá                                                                 																															 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','1405Assistência médica                                                                 																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','1406Auxílio creche                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','1407Auxílio educação                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','1408Previdência complementar                                                                 																												 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','1409Salário família                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038','1410Seguros                                                                 																																 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039','1601Ajuda de custo - aeronauta                                                                 																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040','1602Ajuda de custo - única parcela                                                                 																										 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041','1603Diárias de viagem - acima de 50% do salário                                                                 																							 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042','1604Diárias de viagem - até 50% do salário                                                                 																								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043','1605Ressarcimento de despesas pelo uso de veículo do empregado                                                                 																			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044','1801Alimentação / cesta básica - inscrito no PAT                                                                 																							 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045','1802Vale-transporte (lei nº 7.418/85)                                                                 																									 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','046','3501Direitos autorais                                                                 																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','047','3502Fretes e carretos - pagos à pessoa jurídica                                                                 																							 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','048','3503Prestação de serviços - autônomos inscritos na previdência social                                                                 																	 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','049','3504Prestação de serviços - eventuais sem vínculo empregatício                                                                 																			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','050','3505Retiradas (pró labore) de diretores empregados                                                                 																						 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','051','3506Retiradas (pró labore) de diretores não empregados                                                                 																					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','052','3507Retiradas (pró labore) de diretores não empregados sem FGTS                                                                 																			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','053','3508Retiradas (pró labore) de proprietários ou sócios                                                                 																					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','054','3509Vestuário e equipamentos                                                                 																												 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','055','3510Prêmios                                                                 																																 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','056','4001Atestado médico                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','057','4002Auxílio acidente do trabalho                                                                 																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','058','4003Complementação salarial auxílio doença                                                                 																								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','059','4004Licença prêmio                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','060','4005Remuneração do dirigente sindical                                                                 																									 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','061','4006Salário maternidade                                                                 																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','062','4007Salário paternidade                                                                 																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','063','4008Serviço militar                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','064','500113º salário - 1ª parcela                                                                 																												 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','065','500213º salário                                                                 																															 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','066','5501Férias - abono ou gratificação de férias superior a 20 dias                                                                 																			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','067','5502Férias - abono ou gratificação de férias não excedente a 20 dias                                                                 																		 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','068','5503Férias - abono pecuniário                                                                 																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','069','5504Férias - abono pecuniário - 1/3 constitucional                                                                 																						 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','070','5505Férias - gozadas                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','071','5506Férias - gozadas - 1/3 constitucional                                                                 																								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','072','5507Férias - o dobro na vigência do contrato                                                                 																								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','073','5508Férias - o dobro na vigência do contrato - 1/3 constitucional                                                                																			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','074','5509Desconto de férias                                                                 																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','075','600113º salário - relativo ao aviso prévio indenizado                                                                 																					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','076','600213º salário - proporcional na rescisão                                                                 																								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','077','6003Aviso prévio - indenizado                                                                 																								 			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','078','6004Férias - o dobro na rescisão                                                                 																								 			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','079','6005Férias - o dobro na rescisão - 1/3 constitucional                                                                 																					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','080','6006Férias proporcionais                                                                 																								 					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','081','6007Férias vencidas na rescisão                                                                 																								 			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','082','6008Férias vencidas na rescisão - 1/3 constitucional                                                                 																						 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','083','6009Indenização compensatória - multa rescisória 20 ou 40% (CF/88)                                                                 																		 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','084','6010Indenização do art. 9º lei nº 7.238/84                                                                 																								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','085','6011Indenização do art. 14 da lei nº 5.889, de 8 de junho de 1973                                                                 																		 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','086','6012Indenização do art. 479 da CLT                                                                 																								 		 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','087','6013Indenização do art. 480 da  CLT                                                                 																										 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','088','6014Indenização recebida a título de incentivo a demissão.                                                                 																				 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','089','6015Multa do art. 477 da CLT.                                                                 																								 			 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','090','6016Saldo de salários pagos na rescisão                                                                 																							   		 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','091','6017Desconto do aviso prévio                                                                 																								 				 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','092','900113º salário - desconto da 1ª parcela                                                                 																								 	 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','093','9002Atrasos                                                                 																								 								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','094','9003Desconto pagamento indevido - meses anteriores                                                                 																						 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','095','9004DSR s/ faltas e atrasos                                                                 																							   					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','096','9005Faltas                                                                 																							   									 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','097','9201Insuficiência de saldo                                                                 																												 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','098','9202Imposto sindical                                                                 																							   							 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','099','9203Desconto assistencial                                                                 																							 					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','100','9204Desconto confederativo                                                                 																							  					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','101','9205Contribuição associativa                                                                 																							  					 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','102','9206INSS                                                                 																							   										 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','103','9207INSS 13º salário                                                                 																							   							 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','104','9208Imposto de renda                                                                 																							   							 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','105','9209Imposto de renda sobre férias                                                                 																						   				 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','106','9210Imposto de renda sobre 13º salário                                                                 																								 	 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','107','9211Convênios                                                                 																								 							 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','108','9212Pensão alimentícia                                                                 																													 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','109','9213Pensão alimentícia - 13o  Salário                                                                 																							 		 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','110','9214Pensão alimentícia - Férias                                                                 																							   				 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','111','9215Outras Entidades                                                                 																														 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','112','9901Base de cálculo do FGTS	                                                                 																											 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','113','9902Base de cálculo da Previdência Social	                                                                 																								 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','114','9903Base de cálculo do IRRF	                                                                 																							  				 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','115','9904Outros valores informativos	                                                                 																							 			 '})
					/*ATENCAO ALGUMS DESSAS OPCOES FORAM ALTERADAS NA FASE 2 DO ESOCIAL, ANALISE A FUNCAO updRubrSRV() NO FONTE GPEM017*/
				EndIf
			Endif
		Endif
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S048  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S048  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aEfd[1]
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S048')
	
		aTabela	:=	{}
		cNomeArq := 'S048'										//         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20

	    If aEfd[1] .and. aEfd[2] .and. aEfd[3]
		   aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01Acidente/Doença do trabalho'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','02(Descontinuado a partir do Layout 2.2 / Mantido por compatibilidade) Novo afastamento decorrente do mesmo acidente/doença do trabalho dentro de 60 dias'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','03Acidente/Doença não relacionada ao trabalho'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','04(Descontinuado a partir do Layout 2.2 / Mantido por compatibilidade) Novo afastamento decorrente do mesmo acidente/doença não rel.ao trabalho dentro de 60 dias'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','05Afastamento/licença prevista em regime próprio (estatuto), sem remuneração'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','06Aposentadoria por invalidez'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','07Acompanhamento - Licença para acompanhamento de membro da família enfermo'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','08Afastamento do empregado para participar de atividade do Conselho Curador do FGTS - art. 65, §6º, Dec. 99.684/90 (Regulamento do FGTS)'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','10Afastamento/licença prevista em regime próprio (estatuto), com remuneração'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','11Cárcere'})
		   AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','12Cargo Eletivo - Candidato a cargo eletivo - Lei 7.664/1988. art. 25°, parágrafo único - Celetistas em geral'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','13Cargo Eletivo Candidato cargo eletivo - Lei Complementar 64/1990. art. 1°, inciso II, alínea 1 - Servidor público, estatutário ou não, dos órgãos ou entidades da Administração Direta ou Indireta ..'})																					 
			if aEfd[4]
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','14Cessão / Requisição'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','15Gozo de férias ou recesso - Afastamento temporário para o gozo de férias ou recesso'})
        	else
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','14Cessão / Requisição'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','15Gozo de férias ou recesso - Afastamento temporário para o gozo de férias ou recesso'})
			endif
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','16Licença remunerada - Liberalidade da empresa ou Acordo/Convenção Coletiva de Trabalho'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','17Licença Maternidade - 120 dias'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','18Licença Maternidade - a partir de 121 dias até 180 dias'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','19Licença Maternidade - Afastamento temporário por motivo de aborto não criminoso'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','20Licença Maternidade - Afastamento temporário por motivo de licença-maternidade decorrente de adoção ou guarda judicial de criança'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','21Licença não remunerada ou Sem Vencimento'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','22Mandato Eleitoral - Afastamento temporário para o exercício de mandato eleitoral, sem remuneração'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','23Mandato Eleitoral - Afastamento temporário para o exercício de mandato eleitoral, com remuneração'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','24Mandato Sindical - Afastamento temporário para exercício de mandato sindical'})			
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','25Mulher vítima de violência - Lei 11.340/2006 - art. 9º §2o, II - Lei Maria da Penha'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','26Participação de empregado no Conselho Nacional de Previdência Social-CNPS (art. 3º, Lei 8.213/1991)'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','27Qualificação - Afastamento por suspensão do contrato de acordo com o art 476-A da CLT'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','28Representante Sindical - Afastamento pelo tempo que se fizer necessário, quando, na qualidade de representante de entidade sindical, estiver participando de reunião oficial de organismo internacional do qual o Brasil seja membro'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','29Serviço Militar - Afastamento temporário para prestar serviço militar obrigatório'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','30Suspensão disciplinar - CLT, art. 474'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','31Servidor Público em Disponibilidade'})
			if aEfd[4]
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','32Transferência para prestação de serviços no exterior em período superior a 90 dias'})				
			Endif
		Else

		    If aEfd[1] .and. !aEfd[2]
			    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '001','01Acidente de trabalho                                                     																														          '})
			    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '002','02Novo afastamento em decorrência do mesmo acidente de trabalho                                                                   																		  '})
		   		AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '003','03Doença                                                                   																														      	  '})
		 	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '004','04Novo afastamento em decorrência da mesma doença, dentro de 60 dias contados da cessação do afastamento anterior                                                                   					  '})
			   	 AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '005','05Licença paternidade                                                                   																												  '})
			   	 AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '006','06Licença maternidade (120 dias)                                                                   																										  '})
			    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '007','07Licença maternidade - (a partir de 120 dias até 180 dias)                                                                      															              '})
	   			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '008','08Licença maternidade decorrente de adoção ou guarda judicial de criança até 1 (um) ano de idade (120 dias)                                                                  							  '})
			    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '009','09Licença maternidade decorrente de adoção ou guarda judicial de criança a partir de 1 (um) ano até 4 (quatro) anos de idade (60 dias)																	  '})
			    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '010','10Licença maternidade decorrente de adoção ou guarda judicial de criança a partir de 4 (quatro) anos até 8 (oito) anos de idade (60 dias)                                                                 '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '011','11Aborto não criminoso                                                           																														  '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '012','12Prestação de Serviço Militar                                           																														          '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '013','13Exercício de mandato sindical                                                																														      '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '014','14Licença sem Vencimentos                                                   																														      '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '015','15Exercício de mandato eleitoral                                               																														      '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '016','16Participação de curso ou programa de qualificação -  art. 476 A da CLT       																														      '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '017','17Aposentadoria por Invalidez                                                               																											  '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '018','18Gozo de férias                                                                   																														  '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '019','19Cessão de Trabalhador                                                                   																												  '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '020','20Cárcere                                                                   																														      '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ', '021','99Outros Motivos de afastamento temporário                                                                   																							  '})                                                                
			Endif
			If (aEfd[2] .Or. cGsPubl == "2") .and. !aEfd[3]
				aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01Acidente/Doença do trabalho'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','02(Descontinuado a partir do Layout 2.2 / Mantido por compatibilidade)Novo afastamento decorrente do mesmo acidente/doença do trabalho dentro de 60 dias'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','03Acidente/Doença não relacionada ao trabalho'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','04Novo afastamento decorrente do mesmo acidente/doença não rel.ao trabalho dentro de 60 dias'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','05Afastamento/licença prevista em regime próprio (estatuto), sem remuneração'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','06Aposentadoria por invalidez'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','07Acompanhamento - Licença para acompanhamento de membro da família enfermo'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','08Afastamento do empregado para participar de atividade do Conselho Curador do FGTS - art. 65, §6º, Dec. 99.684/90 (Regulamento do FGTS)'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','10Afastamento/licença prevista em regime próprio (estatuto), com remuneração'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','11Cárcere'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','12Cargo Eletivo - Candidato a cargo eletivo - Lei 7.664/1988. art. 25°, parágrafo único - Celetistas em geral'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','13Cargo Eletivo Candidato cargo eletivo - Lei Complementar 64/1990. art. 1°, inciso II, alínea 1 - Servidor público, estatutário ou não, dos órgãos ou entidades da Administração Direta ou Indireta ..'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','14Cessão / Requisição'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','15Gozo de férias ou recesso - Afastamento temporário para o gozo de férias ou recesso'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','16Licença remunerada - Liberalidade da empresa ou Acordo/Convenção Coletiva de Trabalho'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','17Licença Maternidade - 120 dias'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','18Licença Maternidade - a partir de 120 dias até 180 dias'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','19Licença Maternidade - Afastamento temporário por motivo de aborto não criminoso'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','20Licença Maternidade - Afastamento temporário por motivo de licença-maternidade decorrente de adoção ou guarda judicial de criança'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','21Licença não remunerada ou Sem Vencimento'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','22Mandato Eleitoral - Afastamento temporário para o exercício de mandato eleitoral, sem remuneração'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','23Mandato Eleitoral - Afastamento temporário para o exercício de mandato eleitoral, com remuneração'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','24Mandato Sindical - Afastamento temporário para exercício de mandato sindical'})			
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','25Mulher vítima de violência - Lei 11.340/2006 - art. 9º §2o, II - Lei Maria da Penha'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','26Participação de empregado no Conselho Nacional de Previdência Social-CNPS (art. 3º, Lei 8.213/1991)'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','27Qualificação - Afastamento por suspensão do contrato de acordo com o art 476-A da CLT'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','28Representante Sindical - Afastamento pelo tempo que se fizer necessário, quando, na qualidade de representante de entidade sindical, estiver participando de reunião oficial de organismo internacional do qual o Brasil seja membro'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','29Serviço Militar - Afastamento temporário para prestar serviço militar obrigatório'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','30Suspensão disciplinar - CLT, art. 474'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','31Servidor Público em Disponibilidade'})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','32Transferência para prestação de serviços no exterior em período superior a 90 dias'})
			Endif
			
		
		/*ATENCAO ALGUMS DESSAS OPCOES FORAM ALTERADAS NA FASE 2 DO ESOCIAL, ANALISE A FUNCAO updMotAfast() NO FONTE GPEM017*/
		Endif

		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S049  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aEfd[1]
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S049')
	
		aTabela	:=	{}
		cNomeArq := 'S049'
																//            1         2         3         4         5         6         7         8
																//12312345678901234567890123456789012345678901234567890123456789012345678901234567890
		If (aEfd[2] .Or. cGsPubl == "2") .And. !aEfd[3] //leiaue 1.1
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','10101EMPREGADO-GERAL                                                                                 '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','102  EMPREGADO-TRABALHADOR RURAL POR PEQUENO PRAZO DA LEI 11.718/2008                                '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','10307EMPREGADO-APRENDIZ                                                                              '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','10406EMPREGADO-DOMESTICO                                                                             '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','10504EMPREGADO-CONTRATO A TERMO FIRMADO NOS TERMOS DA LEI 9601/98                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','106  EMPREGADO-CONTRATO POR PRAZO DETERMINADO NOS TERMOS DA LEI 6019/74                              '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','10703TRABALHADOR NAO VINCULADO AO RGPS COM DIREITO AO FGTS                                           '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','20102TRABALHADOR AVULSO-PORTUARIO                                                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','20202TRABALHADOR AVULSO-NAO PORTUARIO (INFORMACAO DO SINDICATO)                                      '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','203  TRABALHADOR AVULSO-NAO PORTUARIO (INFORMACAO DO CONTRATANTE)                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','30121SERVIDOR PUBLICO-TITULAR DE CARGO EFETIVO                                                       '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','30220SERVIDOR PUBLICO-OCUPANTE DE CARGO EXCLUSIVO EM COMISSAO                                        '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','30319SERVIDOR PUBLICO-EXERCENTE DE MANDATO ELETIVO                                                   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','30412SERVIDOR PUBLICO-AGENTE PUBLICO                                                                 '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','305  SERVIDOR PUBLICO VINC RPPS IND P/ CONS OU ORG REPRESENTATIVO, REPRES GOV, ORGAO OU ENT ADM PUB. '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','306  SERVIDOR PUBLICO - CONTRATO TEMPORARIO                                                          '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','40126DIRIGENTE SINDICAL-EM RELACAO A REMUNERACAO RECEBIDA NO SINDICATO                               '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','701  CI-AUTONOMO CONTRATADO POR EMPRESAS EM GERAL                                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','70222CI-AUTONOMO CONTRAT POR CI, PF EM GERAL, OU POR M.DIPLOMATICA E REPART CONSULAR C.ESTRANGEIRAS  '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','703  CI-AUTONOMO CONTRATADO POR ENTIDADE BENEFICENTE DE ASSISTENCIA SOCIAL ISENTA DA COTA PATRONAL   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','71115CI-TRANSPORTADOR AUTONOMO CONTR. POR EMPRESAS EM GERAL                                          '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','71223CI-TRANSPORTADOR AUTONOMO CONTR. POR CI, PF GERAL, OU M.DIPLOMAT E REPAR CONSULAR C.ESTRANGEIRAS'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','713  CI-TRANSPORTADOR AUTONOMO CONTR. POR ENTIDADE BENEFICENTE ASSISTENCIA SOCIAL ISENT COTA PATRONAL'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','72105CI-DIRETOR NAO EMPREGADO COM FGTS                                                               '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','72211CI-DIRETOR NAO EMPREGADO SEM FGTS                                                               '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','73117CI-COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA DE TRABALHO            '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','73224CI-COOPERADO QUE PRESTA SERVICOS ENT. BENEFICENTE ASSISTENCIA SOCIAL ISENTA COTA PATRONAL OU PF '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','733  CI-COOPERADO ELEITO PARA DIRECAO DA COOPERATIVA                                                 '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','73418CI-TRANSPORTADOR COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA TRABALHO '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','73525CI-TRANSPORTADOR COOPERADO PRESTA SERV. ENT BENEF. ASSISTENCIA SOC. ISENTA COTA PATRONAL OU PF  '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','736  CI-TRANSPORTADOR COOPERADO ELEITO PARA DIRECAO DA COOPERATIVA                                   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','74113CI-COOPERADO FILIADO A COOPERATIVA DE PRODUCAO                                                  '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','751  CI-MICRO EMPREENDEDOR INDIVIDUAL, QUANDO CONTRATADO POR PJ                                      '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','901  ESTAGIARIO                                                                                      '})
		Endif
		If aEfd[1] .And. !aEfd[3] .And. !aEfd[2]// leiaute 1.0
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','10101EMPREGADO-GERAL                                                                                 '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','102  EMPREGADO-TRABALHADOR RURAL POR PEQUENO PRAZO DA LEI 11.718/2008                                '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','10307EMPREGADO-APRENDIZ                                                                              '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','10406EMPREGADO-DOMESTICO                                                                             '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','10504EMPREGADO-CONTRATO A TERMO FIRMADO NOS TERMOS DA LEI 9601/98                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','106  EMPREGADO-CONTRATO POR PRAZO DETERMINADO NOS TERMOS DA LEI 6019/74                              '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','10703TRABALHADOR NAO VINCULADO AO RGPS COM DIREITO AO FGTS                                           '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','20102TRABALHADOR AVULSO-PORTUARIO                                                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','20202TRABALHADOR AVULSO-NAO PORTUARIO (INFORMACAO DO SINDICATO)                                      '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','203  TRABALHADOR AVULSO-NAO PORTUARIO (INFORMACAO DO CONTRATANTE)                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','30121SERVIDOR PUBLICO-TITULAR DE CARGO EFETIVO                                                       '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','30220SERVIDOR PUBLICO-OCUPANTE DE CARGO EXCLUSIVO EM COMISSAO                                        '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','30319SERVIDOR PUBLICO-EXERCENTE DE MANDATO ELETIVO                                                   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','30412SERVIDOR PUBLICO-AGENTE PUBLICO                                                                 '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','305  SERVIDOR PUBLICO VINC RPPS IND P/ CONS OU ORG REPRESENTATIVO, REPRES GOV, ORGAO OU ENT ADM PUB. '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','40126DIRIGENTE SINDICAL-EM RELACAO A REMUNERACAO RECEBIDA NO SINDICATO                               '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','701  CI-AUTONOMO CONTRATADO POR EMPRESAS EM GERAL                                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','70222CI-AUTONOMO CONTRAT POR CI, PF EM GERAL, OU POR M.DIPLOMATICA E REPART CONSULAR C.ESTRANGEIRAS  '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','703  CI-AUTONOMO CONTRATADO POR ENTIDADE BENEFICENTE DE ASSISTENCIA SOCIAL ISENTA DA COTA PATRONAL   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','71115CI-TRANSPORTADOR AUTONOMO CONTR. POR EMPRESAS EM GERAL                                          '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','71223CI-TRANSPORTADOR AUTONOMO CONTR. POR CI, PF GERAL, OU M.DIPLOMAT E REPAR CONSULAR C.ESTRANGEIRAS'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','713  CI-TRANSPORTADOR AUTONOMO CONTR. POR ENTIDADE BENEFICENTE ASSISTENCIA SOCIAL ISENT COTA PATRONAL'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','72105CI-DIRETOR NAO EMPREGADO COM FGTS                                                               '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','72211CI-DIRETOR NAO EMPREGADO SEM FGTS                                                               '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','73117CI-COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA DE TRABALHO            '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','73224CI-COOPERADO QUE PRESTA SERVICOS ENT. BENEFICENTE ASSISTENCIA SOCIAL ISENTA COTA PATRONAL OU PF '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','733  CI-COOPERADO ELEITO PARA DIRECAO DA COOPERATIVA                                                 '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','73418CI-TRANSPORTADOR COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA TRABALHO '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','73525CI-TRANSPORTADOR COOPERADO PRESTA SERV. ENT BENEF. ASSISTENCIA SOC. ISENTA COTA PATRONAL OU PF  '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','736  CI-TRANSPORTADOR COOPERADO ELEITO PARA DIRECAO DA COOPERATIVA                                   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','74113CI-COOPERADO FILIADO A COOPERATIVA DE PRODUCAO                                                  '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','751  CI-MICRO EMPREENDEDOR INDIVIDUAL, QUANDO CONTRATADO POR PJ                                      '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','901  ESTAGIARIO                                                                                      '})
		EndIf

		If !aEfd[4] .AND. aEfd[3]   // leiaute 2.1  

		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','10101EMPREGADO-GERAL, INCLUSIVE EMPREGADO PÚBLICO DE ADMINISTR DIRETA OU INDIRETA CONTRATADO PELA CLT'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','102  EMPREGADO-TRABALHADOR RURAL POR PEQUENO PRAZO DA LEI 11.718/2008                                '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','10307EMPREGADO-APRENDIZ                                                                              '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','10406EMPREGADO-DOMESTICO                                                                             '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','10504EMPREGADO-CONTRATO A TERMO FIRMADO NOS TERMOS DA LEI 9601/98                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','106  EMPREGADO-CONTRATO POR PRAZO DETERMINADO NOS TERMOS DA LEI 6019/74                              '})
			
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','20102TRABALHADOR AVULSO-PORTUARIO                                                                    '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','20202TRABALHADOR AVULSO-NAO PORTUARIO                                        '})
   
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','30121SERVIDOR PUBLICO-TITULAR DE CARGO EFETIVO                                                       '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','30220SERVIDOR PUBLICO-OCUPANTE DE CARGO EXCLUSIVO EM COMISSAO                                        '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','30319AGENTE POLÍTICO                                                                                 '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','305  SERVIDOR PUBLICO VINC RPPS IND P/ CONS OU ORG REPRESENTATIVO, REPRES GOV, ORGAO OU ENT ADM PUB. '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','306  SERVIDOR PUBLICO - CONTRATO TEMPORARIO                                                          '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','30912AGENTE PUBLICO-OUTROS                                                                           '})
						
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','40126DIRIGENTE SINDICAL-INFORMACAO PRESTADA PELO SINDICATO                                           '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','410  TRABALHADRO CEDIDO - INFORMACAO PRESTADA PELO CONCESSIONARIO                                   '})
			
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','701  Contribuinte individual – Autônomo em geral, exceto se enquadrado em uma das demais categorias de contribuinte individual'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','71115CI-TRANSPORTADOR AUTONOMO                                                                       '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','72105CI-DIRETOR NAO EMPREGADO COM FGTS                                                               '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','72211CI-DIRETOR NAO EMPREGADO SEM FGTS                                                               '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','723  Contribuinte individual – empresários, sócios e membro de conselho de administração ou fiscal   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','73117CI-COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA DE TRABALHO            '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','73418CI-TRANSPORTADOR COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA TRABALHO '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','738  CI-COOPERADO FILIADO A COOPERATIVA DE PRODUTO                                                   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','74113CI-MICRO EMPREENDEDOR INDIVIDUAL, QUANDO CONTRATADO POR PJ                                      '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','751  CI-APOS. QQ REGIME PREV, NOM. MAGISTRADO CLASS. TEMP. JUST. TRAB OU NOMEADO JUSTICA ELEITORAL   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','761  CI-ASSOCIADO ELEITO PARA DIR. DE COOP.. ASSOC ENT. CLASSE DE QQ NATUREZA OU FINALIDADE...       '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','771  CI-MEMBRO DO CONSELHO TUTELAR, NOS TERMOS DA LEI N 8,069 DE 13/07/1990                          '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','781  MINISTRO DE CONFISSAO RELIGIOSA OU MEMBRO DE VIDA CONSAGRADA, DE CONGR. OU DE ORDEM RELIGIOSA   '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','901  ESTAGIARIO                                                                                      '})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','902  MEDICO RESIDENTE                                                                                '})
		Endif
		IF aEfd[4] //leiaute 2.2
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','10101Empregado - Geral, inclusive o empregado público da administração direta ou indireta contratado pela CLT.'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','10201Empregado - Trabalhador Rural por Pequeno Prazo da Lei 11.718/2008'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','10307Empregado - Aprendiz'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','10406Empregado - Doméstico'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','10504Empregado - contrato a termo firmado nos termos da Lei 9601/98'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','106  Trabalhador Temporário - contrato por prazo determinado nos termos da Lei 6019/74'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','201  Trabalhador Avulso Portuário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','20202Trabalhador Avulso Não Portuário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','30121Servidor Público Titular de Cargo Efetivo, Magistrado, Ministro de Tribunal de Contas, Conselheiro de Tribunal de Contas e Membro do Ministério Público'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','30220Servidor Público Ocupante de Cargo exclusivo em comissão'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','30319Agente Político'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','305  Servidor Público indicado para conselho ou órgão representativo, na condição de representante do governo, órgão ou entidade da administração pública.'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','306  Servidor Público Temporário, sujeito a regime administrativo especial definido em lei própria'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','307  Militar efetivo'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','308  Conscrito'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','30912Agente Público - Outros'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','401  Dirigente Sindical - informação prestada pelo Sindicato'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','410  Trabalhador cedido - informação prestada pelo Cessionário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','701  Contribuinte individual - Autônomo em geral, exceto se enquadrado em uma das demais categorias de contribuinte individual'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','71115Contribuinte individual - Transportador autônomo de passageiros'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','712  Contribuinte individual - Transportador autômomo de carga'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','72105Contribuinte individual - Diretor não empregado, com FGTS'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','72211Contribuinte individual - Diretor não empregado, sem FGTS'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','723  Contribuinte individual - empresários, sócios e membro de conselho de administração ou fiscal'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','73117Contribuinte individual - Cooperado que presta serviços por intermédio de Cooperativa de Trabalho'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','73418Contribuinte individual - Transportador Cooperado que presta serviços por intermédio de cooperativa de trabalho'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','738  Contribuinte individual - Cooperado filiado a Cooperativa de Produção'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','741  Contribuinte individual - Micro Empreendedor Individual'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','751  Contribuinte individual - magistrado classista temporário da Justiça do Trabalho ou da Justiça Eleitoral que seja aposentado de qualquer regime previdenciário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','761  Contribuinte individual - Associado eleito para direção de Cooperativa, associação ou entidade de classe de qualquer natureza ou finalidade, bem como o síndico ou administrador eleito para exercer atividade de direção condominial, desde que recebam remuneração'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','771  Contribuinte individual - Membro de conselho tutelar, nos termos da Lei nº 8.069, de 13 de julho de 1990'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','781  Ministro de confissão religiosa ou membro de vida consagrada, de congregação ou de ordem religiosa'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','901  Estagiário'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','902  Médico Residente'})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','903  Bolsista, nos termos da lei 8958/1994'})
		Endif
		
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S051  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aEfd[1]
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S051')
	
		aTabela	:=	{}
		cNomeArq := 'S051'
																//             1         2         3         4         5         6         7         8
																// 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	   	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01ADVERTENCIA                                                                      '})
		AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','02SUSPENSAO                                                                        '})
		AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','03APOSENTADORIA                                                                    '})
		AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','09OUTROS                                                                           '})
	
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
EndIf	
	
If aEfd[1]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S053  									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S053')
	
		aTabela	:=	{}
		cNomeArq := 'S053'
		If aEfd[2] .Or. cGsPubl == "2" 
																	//            1         2         3         4         5         6         7         8         9        10														
															  		//123123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','S01MEMBRO DA CIPA                                                                                      07'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','S02GESTANTE                                                                                            04'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','S03DIRIGENTE SINDICAL                                                                                  02'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','S04NAO OPTANTES PELO FGTS(ESTABILIDADE DECENAL)                                                        99'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','S05ACIDENTE DE TRABALHO                                                                                01'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','S06EMPREGADO APOSENTADO                                                                                99'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','S07REPRESENTANTES DOS EMPREGADOS NA COMISSAO DE CONCILIACAO PREVIA                                     99'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','S08PRESTACAO DE SERVICO MILITAR                                                                        05'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','S09CONVENCAO COLETIVA DE TRABALHO                                                                      06'})
		Else
																	//            1         2         3         4         5         6         7         8         9        10														
																	//12312345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','S01MEMBRO DA CIPA                                                                                      2'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','S02GESTANTE                                                                                            5'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','S03DIRIGENTE SINDICAL                                                                                  3'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','S04NAO OPTANTES PELO FGTS(ESTABILIDADE DECENAL)                                                        9'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','S05ACIDENTE DE TRABALHO                                                                                1'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','S06EMPREGADO APOSENTADO                                                                                9'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','S07REPRESENTANTES DOS EMPREGADOS NA COMISSAO DE CONCILIACAO PREVIA                                     9'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','S08PRESTACAO DE SERVICO MILITAR                                                                        6'})
			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','S09CONVENCAO COLETIVA DE TRABALHO                                                                      7'})
		EndIf
	
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S054  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)
	
DbSelectArea("RCC")
DbSetOrder(1)	//-RCC_FILIAL+RCC_CODIGO+RCC_FIL+RCC_CHAVE+RCC_SEQUEN
	
lAchou := RCC->(dbSeek(cFilRCC+'S054'))
	
If lAchou .And. ( (Subs(RCC->RCC_CONTEU, 1, 2) == "01" .And. aEfd[2]) .OR. (Subs(RCC->RCC_CONTEU, 1, 4) == "AERA" .And. aEfd[3]).or. (Subs(RCC->RCC_CONTEU, 1, 4) == "AER " .And. aEfd[4]) .or.;
					(Subs(RCC->RCC_CONTEU, 32,2) == "  " .And. aEfd[4])	)//Existe tabela porem desatualizada
	While !Eof() .And. RCC_FILIAL+RCC_CODIGO==cFilRCC+'S054'
		RecLock("RCC",.F.)
		dbDelete()
		MsUnLock("RCC")
		dbSkip()
	EndDo
	lAchou := .F.
EndIf
	
If !lAchou
	aTabela	:=	{}
	cNomeArq := 'S054'
        if aEfd[4]
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','001','A   AREA                |A.|A |AR|                     '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','002','AC  ACESSO              |AC.|AC |                     '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','003','ACA ACAMPAMENTO         |ACA.|ACA |                        '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','004','ACL ACESSO LOCAL        |ACL.|ACL |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','005','AD  ADRO                |AD.|AD |                         '})  
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','006','AE  AREA ESPECIAL       |AE.|AE |                     '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','007','AER AEROPORTO           |AER.|AER |                     '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','008','AL  ALAMEDA             |AL.|AL |                     '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','009','AMD AV MARGINAL DIREITA |AMD.|AMD |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','010','AME AV MARGINA ESQUERDA |AME.|AME |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','011','AN  ANEL VIARIO         |AN. |AN  |                  '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','012','ANT ANTIGA ESTRADA      |ANT. |ANT |                 '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','013','ART ARTERIA             |ART.|ART |                    '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','014','AT  ALTO                |AT. |AT  |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','015','ATL ATALHO              |ATL.|ATL |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','016','AV  AVENIDA             |AV.|AV |                        '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','017','AVC AVENIDA CONTORNO    |AVC.|AVC |                      '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','018','AVM AVENIDA MARGINAL    |AVM.|AVM |                        '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','019','AVV AVENIDA VELHA       |AVV.|AVV |                        '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','020','BAL BALNEARIO           |BAL.|BAL |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','021','BC  BECO                |BC. |BC  |                        '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','022','BCO BURACO              |BCO.|BCO |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','023','BEL BELVEDERE           |BEL.|BEL |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','024','BL  BLOCO               |BL.|BL |                    '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','025','BLO BALAO               |BLO.|BLO |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','026','BLS BLOCOS              |BLS.|BLS |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','027','BLV BULEVAR             |BLV.|BLV |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','028','BSQ BOSQUE              |BSQ.|BSQ |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','029','BVD BOULEVARD           |BVD.|BVD |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','030','BX  BAIXA               |BX.|BX |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','031','C   CAIS                |C.|C.  |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','032','CAL CALCADA             |CALC.|CAL.|CALC |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','033','CAM CAMINHO             |CAM.|CAM |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','034','CAN CANAL               |CAN.|CAN |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','035','CH  CHACARA             |CHAC.|CHAC |CH.|CH |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','036','CHA CHAPADAO            |CHA.|CHA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','037','CIC CICLOVIA            |CIC.|CIC |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','038','CIR CIRCULAR            |CIR.|CIR |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','039','CJ  CONJUNTO            |CONJ.|CONJ |CJ.|CJ |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','040','CJM CONJUNTO MUTIRAO    |CJM.|CJM |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','041','CMP COMPLEXO VIARIO     |CMP.|CMP |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','042','COL COLONIA             |COL.|COL |                         '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','043','COM COMUNIDADE          |COM.|COM |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','044','CON CONDOMINIO          |CON.|CON |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','045','COR CORREDOR            |COR.|COR |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','046','CPO CAMPO               |CPO.|CPO |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','047','CRG CORREGO             |CRG.|CRG |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','048','CTN CONTORNO            |CTN.|CTN |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','049','DSC DESCIDA             |DSC.|DSC |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','050','DSV DESVIO              |DSV.|DSV |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','051','DT  DISTRITO            |DT.|DT |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','052','EB  ENTRE BLOCO         |EB.|EB |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','053','EIM EST INTERMUNICIPAL  |EIM.|EIM |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','054','ENS ENSEADA             |ENS.|ENS |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','055','ENT ENTRADA PARTICULAR  |ENT.|ENT |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','056','EQ  ENTRE QUADRA        |EQ.|EQ |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','057','ESC ESCADA              |ESC.|ESC |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','058','ESD ESCADARIA           |ESD.|ESD |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','059','ESE ESTRADA ESTADUAL    |ESE.|ESE |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','060','ESI ESTRADA VICINAL     |EST.|EST |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','061','ESL ESTRADA DE LIGACAO  |ESL.|ESL |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','062','ESM ESTRADA MUNICIPAL   |ESM.|ESM |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','063','ESP ESPLANADA           |ESP.|ESP |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','064','ESS ESTRADA DE SERVIDAO |ESS.|ESS |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','065','EST ESTRADA             |ESTR.|ESTR |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','066','ESV ESTRADA VELHA       |ESV.|ESV |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','067','ETA ESTRADA ANTIGA      |ETA.|ETA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','068','ETC ESTACAO             |EST.|EST |ETC |ETC.|                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','069','ETD ESTADIO             |ETD.|ETD |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','070','ETN ESTANCIA            |ETN.|ETN |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','071','ETP ESTRADA PARTICULAR  |ETP.|ETP |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','072','ETT ESTACIONAMENTO      |ETT.|ETT |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','073','EVA EVANGELICA          |EVA.|EVA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','074','EVD ELEVADA             |EVD.|EVD |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','075','EX  EIXO INDUSTRIAL     |EX.|EX |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','076','FAV FAVELA              |FAV.|FAV |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','077','FAZ FAZENDA             |FAZ.|FAZ |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','078','FER FERROVIA            |FER.|FER |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','079','FNT FONTE               |FNT.|FNT |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','080','FRA FEIRA               |FRA.|FRA |                      '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','081','FTE FORTE               |FTE.|FTE |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','082','GAL GALERIA             |GAL.|GAL |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','083','GJA GRANJA              |GJA.|GJA |                    '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','084','HAB NUCLEO HABITACIONAL |HAB.|HAB |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','085','IA  ILHA                |IA.|IA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','086','IND INDETERMINADO       |IND.|IND |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','087','IOA ILHOTA              |IOA.|IOA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','088','JD  JARDIM              |JD.|JD |                             '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','089','JDE JARDINETE           |JDE.|JDE |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','090','LD  LADEIRA             |LD.|LD |                      '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','091','LGA LAGOA               |LGA.|LGA |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','092','LGO LAGO                |LG.|LG |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','093','LOT LOTEAMENTO          |LOT.|LOT |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','094','LRG LARGO               |LRG.|LRG |                   '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','095','LT  LOTE                |LT.|LT |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','096','MER MERCADO             |MER.|MER |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','097','MNA MARINA              |MNA.|MNA |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','098','MOD MODULO              |MOD.|MOD |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','099','MRG PROJECAO            |MRG.|MRG |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','100','MRO MORRO               |MRO.|MRO |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','101','MTE MONTE               |MTE.|MTE |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','102','NUC NUCLEO              |NUC.|NUC |                     '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','103','NUR NUCLEO RURAL        |NUR.|NUR |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','104','OUT OUTEIRO             |LIN.|MGM.|PSG.|PR.|SQ.|                        '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','105','PAR PARALELA            |PAR.|PAR |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','106','PAS PASSEIO             |PAS.|PAS |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','107','PAT PATIO               |PAT.|PAT |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','108','PC  PRACA               |PC.|PC |                      '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','109','PCE PRACA DE ESPORTES   |PCE.|PCE |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','110','PDA PARADA              |PDA.|PDA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','111','PDO PARADOURO           |PDO.|PDO |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','112','PNT PONTA               |PNT.|PNT |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','113','PR  PRAIA               |PR.|PR |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','114','PRL PROLONGAMENTO       |PRL.|PRL |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','115','PRM PARQUE MUNICIPAL    |PRM.|PRM |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','116','PRQ PARQUE              |PRQ.|PRQ |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','117','PRR PARQUE RESIDENCIAL  |PRR.|PRR |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','118','PSA PASSARELA           |PSA.|PSA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','119','PSG PASSAGEM            |PSG.|PSG |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','120','PSP PASSAGEM DE PEDESTRE|PSP.|PSP |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','121','PSS PASSAGEM SUBTERRANEA|PSS.|PSS |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','122','PTE PONTE               |PTE.|PTE |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','123','PTO PORTO               |PTO.|PTO |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','124','Q   QUADRA              |Q.|Q |                          '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','125','QTA QUINTA              |QTA.|QTA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','126','QTS QUINTAS             |QTS.|QTS |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','127','R   RUA                 |R.|R |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','128','RI  RUA INTEGRACAO      |RI.|RI |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','129','RL  RUA DE LIGACAO      |RL.|RL |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','130','RP  RUA PARTICULAR      |RP.|RP |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','131','RV  RUA VELHA           |RV.|RV |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','132','RAM RAMAL               |RAM.|RAM |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','133','RCR RECREIO             |RCR.|RCR |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','134','REC RECANTO             |REC.|REC |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','135','RER RETIRO              |RER.|RER |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','136','RES RESIDENCIAL         |RES.|RES |                      '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','137','RET RETA                |RET.|RET |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','138','RLA RUELA               |RLA.|RLAA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','139','RMP RAMPA               |RMP.|RMP |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','140','ROA RODO ANEL           |ROA.|ROA |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','141','ROD RODOVIA             |ROD.|ROD |                        '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','142','ROT ROTULA              |ROT.|ROT |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','143','RPE RUA DE PEDESTRE     |RPE.|RPE |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','144','RPR MARGEM              |RPR.|RPR |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','145','RTN RETORNO             |RTN.|RTN |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','146','RTT ROTATORIA           |RTT.|RTT |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','147','SEG SEGUNDA AVENIDA     |SEG.|SEG |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','148','SIT SITIO               |SIT.|SIT |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','149','SRV SERVIDAO            |SRV.|SRV |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','150','ST  SETOR               |ST.|ST |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','151','SUB SUBIDA              |SUB.|SUB |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','152','TCH TRINCHEIRA          |TCH.|TCH |                       '})  
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','153','TER TERMINAL            |TER.|TER |                       '})  
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','154','TR  TRECHO              |TR.|TR |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','155','TRV TREVO               |TRV.|TRV |                        '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','156','TUN TUNEL               |TUN.|TUN |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','157','TV  TRAVESSA            |TV.|TV |                      '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','158','TVP TRAVESSA PARTICULAR |TVP.|TVP |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','159','TVV TRAVESSA VELHA      |TVV.|TVV |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','160','UNI UNIDADE             |UNI.|UNI |                       '})  
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','161','V   VIA                 |V.|V |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','162','VC  VIA COLETORA        |VC.|VC |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','163','VL  VIA LOCAL           |VL.|VL |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','164','VAC VIA DE ACESSO       |VAC.|VAC |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','165','VAL VALA                |VAL.|VAL |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','166','VCO VIA COSTEIRA        |VCO.|VCO |                       '})  
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','167','VD  VIADUTO             |VD.|VD |                      '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','168','VE  VIA EXPRESSA        |VE.|VE |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','169','VER VEREDA              |VER.|VER |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','170','VEV VIA ELEVADO         |VEV.|VEV |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','171','VL  VILA                |VL.|VL |                      '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','172','VLA VIELA               |VLA.|VLA |                      '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','173','VLE VALE                |VLE.|VLE |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','174','VLT VIA LITORANEA       |VLT.|VLT |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','175','VPE VIA DE PEDESTRE     |VPE.|VPE |                       '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','176','VRT VARIANTE            |VRT.|VRT |                       '}) 
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','177','ZIG ZIGUE-ZAGUE         |ZIG.|ZIG |                       '})
        else


			If aEfd[3]  //Se for Fase 2 do eSocial ou se nao tiver aplicado o pacote do e-social
	   			AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','AER AEROPORTO           |AER.|AER |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','AL  ALAMEDA             |AL.|AL |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','A   AREA                |A.|A |                       '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','BAL BALNEARIO           |BAL.|BAL |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','BL  BLOCO               |BL.|BLO |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','AV  AVENIDA             |AV.|AV |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','CPO CAMPO               |CPO.|CPO |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','CH  CHACARA             |CHAC.|CHAC |CH.|CH |         '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','COL COLONIA             |COL.|COL |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','CONDCONDOMINIO          |COND.|COND |                 '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','CJ  CONJUNTO            |CONJ.|CONJ |CJ.|CJ |         '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','DT  DISTRITO            |DT.|DT |DISTR.|DISTR |       '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','ESP ESPLANADA           |ESP.|ESP |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','ETC ESTACAO             |EST.|EST |ETC |ETC.|         '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','EST ESTRADA             |ESTR.|ESTR |                 '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','FAV FAVELA              |FAV.|FAV |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','FAZ FAZENDA             |FAZ.|FAZ |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','FRA FEIRA               |FRA.|FRA |                   '}) 
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','GAL GALERIA             |GAL.|GAL |                   '}) 
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','GJA GRANJA              |GJA.|GJA |                   '}) 
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','JD  JARDIM              |JD.|JD |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','LD  LADEIRA             |LD.|LD |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','LGO LAGO                |LG.|LG |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','LGA LAGOA               |LGA.|LGA |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','LRG LARGO               |LRG.|LRG |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','LOT LOTEAMENTO          |LOT.|LOT |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','MRO MORRO               |MRO.|MRO |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','NUC NUCLEO              |NUC.|NUC |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','O   OUTROS              |LIN.|MGM.|PSG.|PR.|SQ.|      '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','PRQ PARQUE              |PRQ.|PRQ |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','PSA PASSARELA           |PSA.|PSA |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','PAT PATIO               |PAT.|PAT |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','PC  PRACA               |PC.|PC |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','PR  PRAIA               |PR.|PR |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','Q   QUADRA              |Q.|Q |                       '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','REC RECANTO             |REC.|REC |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','RES RESIDENCIAL         |RES.|RES |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038','ROD RODOVIA             |ROD.|ROD |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039','R   RUA                 |R.|R |                       '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040','ST  SETOR               |ST.|ST |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041','SIT SITIO               |SIT.|SIT |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042','TV  TRAVESSA            |TV.|TV |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043','TRC TRECHO              |TRC.|TRC |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044','TRV TREVO               |TRV.|TRV |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045','VLE VALE                |VLE.|VLE |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','046','VER VEREDA              |VER.|VER |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','047','V   VIA                 |V.|V |                       '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','048','VD  VIADUTO             |VD.|VD |                     '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','049','VLA VIELA               |VLA.|VLA |                   '})
				AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','050','VL  VILA                |VL.|VL |                     '})		
			ELSE	
				If aEfd[2]  //Se for Fase 2 do eSocial ou se nao tiver aplicado o pacote do e-social
				   	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','AERAEROPORTO           |AER.|AER |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','AL ALAMEDA             |AL.|AL |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','A  AREA                |A.|A |                       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','AV AVENIDA             |AV.|AV |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','CPOCAMPO               |CPO.|CPO |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','CH CHACARA             |CHAC.|CHAC |CH.|CH |         '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','COLCOLONIA             |COL.|COL |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','CONCONDOMINIO          |COND.|COND |                 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','CJ CONJUNTO            |CONJ.|CONJ |CJ.|CJ |         '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','DT DISTRITO            |DT.|DT |DISTR.|DISTR |       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','ESPESPLANADA           |ESP.|ESP |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','ETCESTACAO             |EST.|EST |ETC |ETC.|         '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','ESTESTRADA             |ESTR.|ESTR |                 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','FAVFAVELA              |FAV.|FAV |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','FAZFAZENDA             |FAZ.|FAZ |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','FRAFEIRA               |FRA.|FRA |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','JD JARDIM              |JD.|JD |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','LD LADEIRA             |LD.|LD |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','LG LAGO                |LG.|LG |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','LGALAGOA               |LGA.|LGA |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','LRGLARGO               |LRG.|LRG |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','LOTLOTEAMENTO          |LOT.|LOT |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','MROMORRO               |MRO.|MRO |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','NUCNUCLEO              |NUC.|NUC |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','O  OUTROS              |LIN.|MGM.|PSG.|PR.|SQ.|      '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','PRQPARQUE              |PRQ.|PRQ |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','PSAPASSARELA           |PSA.|PSA |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','PATPATIO               |PAT.|PAT |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','PC PRACA               |PC.|PC |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','Q  QUADRA              |Q.|Q |                       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','RECRECANTO             |REC.|REC |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','RESRESIDENCIAL         |RES.|RES |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','RODRODOVIA             |ROD.|ROD |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','R  RUA                 |R.|R |                       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','ST SETOR               |ST.|ST |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','SITSITIO               |SIT.|SIT |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','TV TRAVESSA            |TV.|TV |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038','TR TRECHO              |TRC.|TRC |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039','TRVTREVO               |TRV.|TRV |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040','VLEVALE                |VLE.|VLE |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041','VERVEREDA              |VER.|VER |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042','V  VIA                 |V.|V |                       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043','VD VIADUTO             |VD.|VD |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044','VLAVIELA               |VLA.|VLA |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045','VL VILA                |VL.|VL |                     '})		
				Else //Fase 1 eSocial
																		//12312345678901234567890123456789012345678901234567890123456789012345678901234567890
				    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01AEROPORTO           |AER.|AER |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','02ALAMEDA             |AL.|AL |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','03AREA                |A.|A |                       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','04AVENIDA             |AV.|AV |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','05CAMPO               |CPO.|CPO |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','06CHACARA             |CHAC.|CHAC |                 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','07COLONIA             |COL.|COL |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','08CONDOMINIO          |COND.|COND |                 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','09CONJUNTO            |CONJ.|CONJ |                 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','10DISTRITO            |DT.|DT |DISTR.|DISTR |       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','11ESPLANADA           |ESP.|ESP |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','12ESTACAO             |EST.|EST |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','13ESTRADA             |ESTR.|ESTR |                 '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','14FAVELA              |FAV.|FAV |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','15FAZENDA             |FAZ.|FAZ |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','16FEIRA               |FRA.|FRA |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','17JARDIM              |JD.|JD |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','18LADEIRA             |LD.|LD |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','19LAGO                |LG.|LG |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','20LAGOA               |LGA.|LGA |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','21LARGO               |LRG.|LRG |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','23LOTEAMENTO          |LOT.|LOT |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','25MORRO               |MRO.|MRO |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','26NUCLEO              |NUC.|NUC |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','27OUTROS              |ASSENTAMENTO|ACAMPAMENTO|    '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','28PARQUE              |PRQ.|PRQ |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','30PASSARELA           |PSA.|PSA |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','31PATIO               |PAT.|PAT |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','32PRACA               |PC.|PC |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','34QUADRA              |Q.|Q |                       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','35RECANTO             |REC.|REC |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','36RESIDENCIAL         |RES.|RES |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','37RODOVIA             |ROD.|ROD |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','38RUA                 |R.|R |                       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','39SETOR               |ST.|ST |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','40SITIO               |SIT.|SIT |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','42TRAVESSA            |TV.|TV |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','038','43TRECHO              |TRC.|TRC |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','039','44TREVO               |TRV.|TRV |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','040','45VALE                |VLE.|VLE |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','041','46VEREDA              |VER.|VER |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','042','47VIA                 |V.|V |                       '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','043','48VIADUTO             |VD.|VD |                     '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','044','49VIELA               |VLA.|VLA |                   '})
					AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','045','50VILA                |VL.|VL |                     '})		
				EndIf
			Endif
		Endif

	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S055  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(cMsgProc)
	
DbSelectArea("RCC")
DbSetOrder(1)
If !dbSeek(cFilRCC+'S055')
	
	aTabela	:=	{}
	cNomeArq := 'S055'
															//             1         2         3         4         5         6         7         8
														   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01SEPARADORES LOGRADOURO E NUMERO    |, |NR.|NR |KM|LOTE|CASA|BLOC|'})
	
	For nI := 1 To Len(aTabela)
		RecLock('RCC',.T.)
		RCC->RCC_FILIAL := aTabela[nI][01]
		RCC->RCC_CODIGO := aTabela[nI][02]
		RCC->RCC_FIL    := aTabela[nI][03]
		RCC->RCC_CHAVE  := aTabela[nI][04]
		RCC->RCC_SEQUEN := aTabela[nI][05]
		RCC->RCC_CONTEU := aTabela[nI][06]
		MsUnLock()
	Next nI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S056  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


If !aEfd[4] // Se for a primeira vez que esta rodando sempre criar no leiate 1.1 
	aTabela  :=	{}
	cNomeArq := 'S056'

	//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20
	//112345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','101 - Rescisão com justa causa, por iniciativa do empregador;                                                                   																		   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','202 - Rescisão sem justa causa, por iniciativa do empregador;                                                              											 								   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','303 - Rescisão antecipada do contrato a termo;	 								                                                                                                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','404 - Rescisão por culpa recíproca ou força maior;	 								                                                                                                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','505 - Rescisão por término do contrato a termo;	 								                                                                                                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','606 - Rescisão sem justa causa do contrato de trabalho do empregado doméstico, por iniciativa do empregador;	 								                                                           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','707 - Rescisão do contrato de trabalho por iniciativa do empregado;	 								                                                                                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','808 - Rescisão a pedido do empregado ou por iniciativa do empregador, com justa causa, no caso de empregado não optante, com menos de um ano de serviço;	 								               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','909 - Rescisão do contrato de trabalho por morte do empregado;	 								                                                                                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','A10 - Rescisão do contrato de trabalho por morte do empregado por acidente do trabalho;	 								                                                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','B11 - Transferência de empregado para outra empresa do mesmo grupo empresarial que tenha assumido os encargos trabalhistas, sem que tenha havido rescisão de contrato de trabalho;	 				   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','C12 - Transferência de empregado para outra empresa que tenha assumido os encargos trabalhistas por motivo de sucessão, sem que tenha havido rescisão de contrato de trabalho;	 					   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','D13 - Rescisão por encerramento da empresa, de seus estabelecimentos ou supressão de parte de suas atividades;	 								                                                       '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','E14 - Rescisão por Término da Cessão;	 								                                                                                                                                   '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','F15 - Declaração de nulidade do contrato de trabalho por infringência ao inciso II do art. 37 da Constituição Federal, quando mantido o direito ao salário;	 								           '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','G16 - Reforma de Militar para Reserva;	 								                                                                                                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','H17 - Rescisão Indireta do Contrato de Trabalho, reconhecida pela Justiça do Trabalho;	 								                                                                               '})
	AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','I18 - Aposentadoria Compulsória;                    								                                                                                                                       '})
Else
	aTabela	 :=	{}
	cNomeArq := 'S056'
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','101 - Rescisão com justa causa, por iniciativa do empregador '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','202 - Rescisão sem justa causa, por iniciativa do empregador '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','303 - Rescisão antecipada do contrato a termo por iniciativa do empregador '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','404 - Rescisão antecipada do contrato a termo por iniciativa do empregado '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','505 - Rescisão por culpa recíproca '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','606 - Rescisão por término do contrato a termo '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','707 - Rescisão do contrato de trabalho por iniciativa do empregado '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','808 - Rescisão do contrato de trabalho por interesse do(a) empregado(a), nas hipóteses previstas nos arts. 394 e 483, § 1º da CLT '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','909 - Rescisão por falecimento do empregador individual ou empregador doméstico por opção do empregado '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','A10 - Rescisão por falecimento do empregado '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','B11 - Transferência de empregado para empresa do mesmo grupo empresarial que tenha assumido os encargos trabalhistas, sem que tenha havido rescisão do contrato de trabalho '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','C12 - Transferência de empregado da empresa consorciada para o consórcio que tenha assumido os encargos trabalhistas, e vice-versa, sem que tenha havido rescisão do contrato de trabalho '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','D13 - Transferência de empregado de empresa ou consórcio, para outra empresa ou consórcio que tenha assumido os encargos trabalhistas por motivo de sucessão (fusão, cisão ou incorporação), sem que tenha havido rescisão do contrato de trabalho '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','E14 - Rescisão do contrato de trabalho por encerramento da empresa, de seus estabelecimentos ou supressão de parte de suas atividades ou falecimento do empregador individual ou empregador doméstico sem continuação da atividade '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','F15 - Demissão de Aprendizes por Desempenho Insuficiente ou Inadaptação '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','G16 - Declaração de nulidade do contrato de trabalho por infringência ao inciso II do art. 37 da Constituição Federal, quando mantido o direito ao salário '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','H17 - Rescisão Indireta do Contrato de Trabalho '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','I18 - Aposentadoria Compulsória (somente para categorias de trabalhadores 301 a 309) '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','J19 - Aposentadoria por idade (somente para categorias de trabalhadores 301 a 309) '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','K20 - Aposentadoria por idade e tempo de contribuição (somente categorias 301 a 309) '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','L21 - Reforma Militar (somente para categorias de trabalhadores 301 a 309) '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','M22 - Reserva Militar (somente para categorias de trabalhadores 301 a 309) '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','N23 - Exoneração (somente para categorias de trabalhadores 301 a 309) '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','O24 - Demissão (somente para categorias de trabalhadores 301 a 309) '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','P25 - Vacância para assumir outro cargo efetivo (somente para categorias de trabalhadores 301 a 309) '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','Q26 - Rescisão do contrato de trabalho por paralisação temporária ou definitiva da empresa, estabelecimento ou parte das atividades motivada por atos de autoridade municipal, estadual ou federal '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','R27 - Rescisão por motivo de força maior '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','S28 - Término da Cessão/Requisição '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','T29 - Redistribuição '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','U30 - Mudança de Regime Trabalhista '})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','V31 - Reversão de Reintegração'})
	aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','W32 - Extravio de Militar'})
	 

Endif

If aEfd[1]
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S056')
	
												//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20
																//112345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
																		
	    /*ATENCAO ALGUMS DESSAS OPCOES FORAM ALTERADAS NA FASE 2 DO ESOCIAL, ANALISE A FUNCAO updDeslSRV() NO FONTE GPEM017*/
	    
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S066  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAudesp
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S066')
	
		aTabela	:=	{}
		cNomeArq := 'S066'

	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','Profissional de Saude                             1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','Professor                                         2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','Militar                                           3'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','Demais                                            4'})
			
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)                                                             
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S067')
	
		aTabela	:=	{}
		cNomeArq := 'S067'

	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','Sem Alfabetizacao                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','Alfabetizacao                                     2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','Ensino Basico                                     3'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','Ensino Basico incompleto                          4'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','Ensino Medio                                      5'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','Ensino Tecnico                                    6'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','Ensino Superior                                   7'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','Especializacao                                    8'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','Mestrado                                          9'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','Doutorado                                         10'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','Pos-Doutorado                                     11'})
			
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)                                                             
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf

	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S068')
	
		aTabela	:=	{}
		cNomeArq := 'S068'

	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','Efetivo                                           1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','Efetivo em comissao                               2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','Temporario                                        3'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','Aposentado                                        4'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','Exclusivamente em comissao                        5'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','Estavel                                           6'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','Efetivo/Indicado                                  7'})
			
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)                                                             
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf

	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S069')
	
		aTabela	:=	{}
		cNomeArq := 'S069'

	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','Concurso Publico                                  1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','Tempo Determinado                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','Livre Provimento                                  3'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','Eleicao/Indicacao                                 4'})
			
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)                                                             
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf


	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S121')
	
		aTabela	:=	{}
		cNomeArq := 'S121'

	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','Criacao de Cargo                                  1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','Extincao de Cargo                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','Aumento de Vaga                                   3'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','Reducao de Vaga                                   4'})
			
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)                                                             
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf


	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S122')
	
		aTabela	:=	{}
		cNomeArq := 'S122'

	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','Constituicao Estadual                             1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','Constituicao Federal                              2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','Decreto                                           3'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','Emenda Constitucional                             4'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','Instrucoes                                        5'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','Lei                                               6'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','Lei complementar                                  7'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','Portaria                                          8'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','Regimento Interno                                 9'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','Decreto Lei                                       10'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','Atos de Mesa                                      11'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','Lei Organica                                      12'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','Estatuto                                          13'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','Emenda Constitucional                             14'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','Resolucao                                         15'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','Medida Provisoria                                 16'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','Acordo Coletivo de Trabalho                       17'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','Convencao                                         18'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','Ordem de Servico                                  19'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','Convenio                                          20'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','Parecer                                           21'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','Ata de Assembleia                                 22'})

			
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)                                                             
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf

	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S123')
	
		aTabela	:=	{}
		cNomeArq := 'S123'

	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','Nao se Aplica                                     0'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','Legislativa                                       1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','Judiciaria                                        2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','Essencial a justica                               3'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','Administracao                                     4'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','Defesa Nacional                                   5'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','Seguranca Publica                                 6'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','Relacoes Exteriores                               7'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','Assistencia Social                                8'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','Previdencia Social                                9'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','Saude                                             10'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','Trabalho                                          11'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','Educacao                                          12'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','Cultura                                           13'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','Direitos de Cidadania                             14'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','Urbanismo                                         15'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','Habitacao                                         16'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','Saneamento                                        17'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','Gestao Ambiental                                  18'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','Ciencia e Tecnologia                              19'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','Agricultura                                       20'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','Organizacao Agraria                               21'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','Industria                                         22'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','Comercio e Servicos                               23'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','Comunicacoes                                      24'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','Energia                                           25'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','Transporte                                        26'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','Desportos e Lazer                                 27'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','Encargos Especiais                                28'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','Reserva de Contingencia                           99'})

			 
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)                                                             
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf


	
	
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Tabela S057  									                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aEfd[2] .Or. cGsPubl == "2" 
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S057')
	
		aTabela	:=	{}
		cNomeArq := 'S057'
		If aEfd[4] // leiaute 2.2
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','001','01CLASSIFICAÇÃO DA ATIVIDADE ECONÔMICA EXERCIDA PELA PESSOA JURÍDICA PARA FINS DE ATRIBUIÇÃO DE CÓDIGO FPAS.'})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','002','02OBRA DE CONSTRUÇÃO CIVIL - EMPREITADA PARCIAL OU SUBEMPREITADA. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','003','03PESSOA FÍSICA TOMADORA DE SERVIÇOS PRESTADOS MEDIANTE CESSÃO DE MÃO DE OBRA, EXCETO CONTRATANTE DE COOPERATIVA. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','004','04PESSOA JURÍDICA TOMADORA DE SERVIÇOS PRESTADOS MEDIANTE CESSÃO DE MÃO DE OBRA, EXCETO CONTRATANTE DE COOPERATIVA, NOS TERMOS DA LEI 8.212/1991. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','005','05PESSOA JURÍDICA TOMADORA DE SERVIÇOS PRESTADOS POR COOPERADOS POR INTERMÉDIO DE COOPERATIVA DE TRABALHO, EXCETO AQUELES PRESTADOS A ENTIDADE BENEFICENTE/ISENTA. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','006','06ENTIDADE BENEFICENTE/ISENTA TOMADORA DE SERVIÇOS PRESTADOS POR COOPERADOS POR INTERMÉDIO DE COOPERATIVA DE TRABALHO. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','007','07PESSOA FÍSICA TOMADORA DE SERVIÇOS PRESTADOS POR COOPERADOS POR INTERMÉDIO DE COOPERATIVA DE TRABALHO. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','008','08OPERADOR PORTUÁRIO TOMADOR DE SERVIÇOS DE TRABALHADORES AVULSOS. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','009','09CONTRATANTE DE TRABALHADORES AVULSOS NÃO PORTUÁRIOS POR INTERMÉDIO DE SINDICATO. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','010','10EMBARCAÇÃO INSCRITA NO REGISTRO ESPECIAL BRASILEIRO - REB NÃO PREENCHER. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','011','21CLASSIFICAÇÃO DA ATIVIDADE ECONÔMICA OU OBRA PRÓPRIA DE CONSTRUÇÃO CIVIL DA PESSOA FÍSICA.'})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','012','24EMPREGADOR DOMÉSTICO NÃO PREENCHER. '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','013','90ATIVIDADES DESENVOLVIDAS NO EXTERIOR POR TRABALHADOR VINCULADO AO REGIME GERAL DE PREVIDÊNCIA SOCIAL (EXPATRIADOS). '})
			AADD(ATABELA,{CFILRCC,CNOMEARQ,CFILRCC_US,'      ','014','91ATIVIDADES DESENVOLVIDAS POR TRABALHADOR ESTRANGEIRO VINCULADO A REGIME DE PREVIDÊNCIA SOCIAL ESTRANGEIRO. '})
		elseif aEfd[3] // leiaute 2.1
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01SETOR, DEPARTAMENTO, ETC. DE QUALQUER ESTABELECIMENTO DO CONTRIBUINTE (MATRIZ OU FILIAL), INCLUSIVE ADMINISTRACAO, NO CASO DE COOPERATIVA DE TRABALHO, E DEPENDENCIAS DO PROPRIO TRABALHADOR (TRABALHO REMOTO).             '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','02OBRA DE CONSTRUCAO CIVIL (EMPREITADA PARCIAL OU SUBEMPREITADA)                                                                                                                                                              '})
			aAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','03PESSOA FÍSICA TOMADORA DE SERVICOS PRESTADOS MEDIANTE CESSÃO DE MAO DE OBRA, EXCETO CONTRATANTE DE COOPERATIVA                                                                                                              '})		    
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','04PESSOA JURIDICA TOMADORA DE SERVICOS PRESTADOS MEDIANTE CESSAO DE MAO DE OBRA, EXCETO CONTRATANTE DE COOPERATIVA, NOS TERMOS DA LEI 8.212/1991                                                                              '})	  
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','05PESSOA JURIDICA TOMADORA DE SERVICOS PRESTADOS POR COOPERADOS POR INTERMEDIO DE COOPERATIVA DE TRABALHO, EXCETO AQUELES PRESTADOS A ENTIDADE BENEFICENTE/ISENTA;                                                            '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','06ENTIDADE BENEFICENTE/ISENTA TOMADORA DE SERVICOS PRESTADOS POR COOPERADOS POR INTERMEDIO DE COOPERATIVA DE TRABALHO;                                                                                                        '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','07PESSOA FISICA TOMADORA DE SERVIÇOS PRESTADOS POR COOPERADOS POR INTERMEDIO DE COOPERATIVA DE TRABALHO                                                                                                                       '})
 		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','08OPERADOR PORTUARIO                                                                                                                                                                                                          '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','09EMPRESA CONTRATANTE DE AVULSOS NAO PORTUARIOS POR INTERMEDIO DO SINDICATO;                                                                                                                                                  '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','10EMBARCACAO INSCRITA NO REGISTRO ESPECIAL BRASILEIRO (REB);                                                                                                                                                                  '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','21ESTABELECIMENTO RURAL OU URBANO DE PESSOA FISICA (ESCRITÓRIO, CONSULTÓRIO, CARTÓRIO ETC) E OBRA PRÓPRIA DE CONSTRUÇÃO CIVIL                                                                                                 '})
   		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','24RESIDÊNCIA/OUTROS DO EMPREGADOR DOMÉSTICO                                                                                                                                                                                   '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','90LOTACAO FORA DO PAIS.                                                                                                                                                                                                       '})

		else
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01SETOR, DEPARTAMENTO, ETC. DE QUALQUER ESTABELECIMENTO DO CONTRIBUINTE (MATRIZ OU FILIAL), INCLUSIVE ADMINISTRACAO, NO CASO DE COOPERATIVA DE TRABALHO, E DEPENDENCIAS DO PROPRIO TRABALHADOR (TRABALHO REMOTO).             '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','02OBRA PROPRIA - PESSOA JURIDICA.                                                                                                                                                                                             '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','03OBRA DE CONSTRUCAO CIVIL (EMPREITADA PARCIAL OU SUBEMPREITADA)                                                                                                                                                              '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','04TOMADOR DE SERVICO - CESSAO DE MAO DE OBRA, INCLUSIVE CONTRATANTE DE COOPERATIVA DE TRABALHO (PJ)                                                                                                                           '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','05TOMADOR DE SERVICO - TRABALHO TEMPORARIO - SUBSTITUICAO DE PESSOAL;                                                                                                                                                         '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','06TOMADOR DE SERVICO - TRABALHO TEMPORARIO - SERVICOS EXTRAORDINARIOS;                                                                                                                                                        '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','07PRESTACAO DE SERVICO A PESSAS FISICAS POR COOPERADOS POR INTERMEDIO DE COOPERATIVA DE TRABALHO                                                                                                                              '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','08OPERADOR PORTUARIO                                                                                                                                                                                                          '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','09EMPRESA CONTRATANTE DE AVULSOS NAO PORTUARIOS POR INTERMEDIO DO SINDICATO;                                                                                                                                                  '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','10EMBARCACAO INSCRITA NO REGISTRO ESPECIAL BRASILEIRO (REB);                                                                                                                                                                  '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','11SETOR, DEPTO, ETC. DE QUALQUER ESTABELECIMENTO DO CONTRIBUINTE (MATRIZ OU FILIAL) QUE POSSUA CODIGO DE  FPAS/TERCEIROS DIFERENTE DO FPAS/TERCEROS PRINCIPAL DO ESTABELECIMENTO (INDICADO NA TABELA DE ESTABELECIMENTO/OBRAS)'})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','21ESCRITORIO, CONSULTORIO, ETC. -  PESSOA FISICA;                                                                                                                                                                             '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','22OBRA PROPRIA - PESSOA FISICA;                                                                                                                                                                                               '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','23ESTABELECIMENTO RURAL - PESSOA FISICA;                                                                                                                                                                                      '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','24RESIDENCIA/OUTROS DO EMPREGADOR DOMESTICO                                                                                                                                                                                   '})
		    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','90LOTACAO FORA DO PAIS.                                                                                                                                                                                                       '})
		endif
			
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)                                                             
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
EndIf



If cGsPubl == '3'	//-Brasil Gestao Publica
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S100 									                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S100')
	
		aTabela	:=	{}
		cNomeArq := 'S100'
																//             1         2         3         4         5         6         7         8
															   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','001ATO - PGJ                     ATO                 PGJ  1 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','002ATO ADMINISTRATIVO - PGJ      ATO ADM             PGJ  2 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','003PORTARIA - PGJ                PORTARIA            PGJ  1 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','004PORTARIA - DG                 PORTARIA            DG   1 '})
	    
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S101 									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S101')
	
		aTabela	:=	{}
		cNomeArq := 'S101'
																//             1         2         3         4         5         6         7         8
															   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01NOMECAO                       001001VDFM030|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','02EXONERACAO                    001001GPEM040|VDFM180|VDFM030|VDFA210                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','03DEMISSAO                      001001GPEM040|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','04PROMOCAO                      001001VDFM180|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','05REMOCAO                       001001GPEA180|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','06ALTERACAO JORNADA DE TRABALHO 002002PONA161|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','07APOSENTADORIAS(MEMBROS E SERV)001001GPEM040|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','08DESIGNACAO (MEMBROS)          003003VDFA010|VDFA210|VDFM030                                                                                                                                         2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','09RELATOCAO (SERVIDORES)        004004GPEA180|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','10FERIAS(MEMBROS E SERVIDORES)  004003GPEA051|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','11ABONO DE PERMANENCIA          003003VDFA110|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','12LISTA DE ANTIGUIDADE DE MEMBRO003003VDFM210|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','13PENSAO POR MORTE              001001GPEA010|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','14LUTO OFICIAL(MEMBROS)         003003GPEM040|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','15LICENCA-PREMIO                003003GPEA051|VDFA210                                                                                                                                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','16DISPENSA ELEITORAL DE SERVIDOR004004GPEA051|VDFA210                                                                                                                                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','17HORARIO ESPECIAL PARA ESTUDANT004004PONA161|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','18LICENCA P/ TRATAMENTO DE SAUDE004003GPEA241|VDFA210                                                                                                                                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','19LICENCA GESTANTE              004003GPEA241|VDFA210                                                                                                                                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','20LICENCA PARA CASAMENTO        004003GPEA241|VDFA210                                                                                                                                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','21LICENCA PATERNIDADE           004003GPEA241|VDFA210                                                                                                                                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','22LICENCA P/ INTERESSES PARTICUL004003GPEA241|VDFA210                                                                                                                                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','23LICENCA POR LUTO              004003GPEA241|VDFA210                                                                                                                                                 1'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','24CREDENCIAMENTO DE ESTAGIARIOS 001001VDFM030|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','25TORNAR SEM EFEITO A NOMEACAO  001001GPEA010|VDFM030|VDFA210                                                                                                                                         2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','26VITALICIAMENTO                001001GPEA010|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','27AVERBACAO TEMPO SERVICO       003003VDFA100|VDFA210                                                                                                                                                 2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','28SUBSTITUICAO                  003003GPEA241|VDFA070|VDFA210                                                                                                                                         2'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','29NOMEACAO                      001001VDFA010|GPEA010|VDFM180|VDFA210                                                                                                                                 2'})
	    
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S104 									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S104')
	
		aTabela	:=	{}
		cNomeArq := 'S104'
																//             1         2         3         4         5         6         7         8
															   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','580EM 30 DIAS DEVERA APRESENTAR O PRIMEIRO RELATORIO DO ESTAGIO PROBATORIO   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','395EM 30 DIAS DEVERA APRESENTAR O SEGUNDO RELATORIO DO ESTAGIO PROBATORIO    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','210EM 30 DIAS DEVERA APRESENTAR O TERCEIRO RELATORIO DO ESTAGIO PROBATORIO   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','60 EM 60 DIAS DEVERA APRESENTAR O QUARTO RELATORIO DO ESTAGIO PROBATORIO     '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','30 EM 30 DIAS DEVERA APRESENTAR O QUARTO RELATORIO DO ESTAGIO PROBATORIO     '})
	    
	    
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S105 									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S105')
	
		aTabela	:=	{}
		cNomeArq := 'S105'
																//             1         2         3         4         5         6         7         8
															   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','1CEDIDO COM ONUS E COM REPASSE        '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','2CEDIDO COM ONUS E SEM REPASSE        '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','3CEDIDO SEM ONUS                      '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','4A DISPOSICAO COM ONUS E COM REPASSE  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','5A DISPOSICAO COM ONUS E SEM REPASSE  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','6A DISPOSICAO SEM ONUS                '})
	    
	    
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S106 									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S106')
	
		aTabela	:=	{}
		cNomeArq := 'S106'
		c0072 := fGetCodFol("0072") //VERBA DE FÉRIAS
		c1332 := fGetCodFol("1332") //LICENÇA PREMIO
		c1335 := fGetCodFol("1335") //FÉRIAS COMPENSATÓRIAS
		c0891 := fGetCodFol("0891") //FÉRIAS ESTAGIÁRIO
		
		c0072 := If(Empty(c0072),SPACE(3),c0072)
		c1332 := If(Empty(c1332),SPACE(3),c1332)
		c1335 := If(Empty(c1335),SPACE(3),c1335)
		c0891 := If(Empty(c0891),SPACE(3),c0891)
																//             1         2         3         4         5         6         7         8
															   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	                     										//DISPENSA ELEITORAL                                232A95A95*236***************           2*0  0  0
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','DISPENSA ELEITORAL                                232      *236***************           2*0  0  0  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','CONCURSO DE ESTAGIARIO                            122      *236***************           2*0  0  0  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','SERVICOS EXTRAS AOS FINS DE SEMANA E HORA FORA EXP101      *236***************           2*0  0  0  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','PLANTOES                                          101      *236***************           2*0  0  0  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','FERIAS COMPENSATORIAS - MEMBRO                    112' + c1335 + c1335 + '01*****************           2*0  0  0  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','PERIODO DE RECESSO - SERVIDOR/ESTAG               132' + c1335 + c1335 + '*23*56****EG*******           2*2  0  0  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','FERIAS ORDINARIAS - MEMBROS                       012' + c0072 + c0072 + '01*****************           2*2 12 60  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','FERIAS REGULAMENTARES - SERVIDORES                012' + c0072 + c0072 + '*23456*************           2*2 12 30  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','LICENCA PREMIO                                    011' + c1332 + c1332 + '01235**************           2*2 60 90  '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','RECESSO - FERIAS ESTAGIARIO                       002' + c0891 + c0891 + '**********EG*******           2*2 12 30  '})
	    
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S107 									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S107')
	
		aTabela	:=	{}
		cNomeArq := 'S107'
																//             1         2         3         4         5         6         7         8
															   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','11 GOZO REMANESCENTE                                  0 0 01 0 0    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','12 90 DIAS DE GOZO                                   90 0 01 090    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','13 60 DIAS DE GOZO                                   60 0 01 060    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','14 60 DIAS DE GOZO COM 30 INDENIZADOS                6030 01 090    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','15 30 DIAS DE GOZO                                   30 0 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','16 30 DIAS DE GOZO COM 30 INDENIZADOS                3030 01 060    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','17 30 DIAS DE GOZO COM 60 INDENIZADOS                3060 01 090    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','18 30 DIAS INDENIZADOS                                030 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','19 60 DIAS INDENIZADOS                                060 01 060    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','11090 DIAS INDENIZADOS                                090 01 090    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','21 GOZO REMANESCENTE                                  0 0 01 0 0    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','22 30 DIAS DE GOZO + 30 INDENIZADADOS                3030 01 060    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','23 15 DIAS DE GOZO + 15 INDENIZADADOS                1515 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','24 20 DIAS DE GOZO + 10 INDENIZADADOS                2010 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','25 15 DIAS DE GOZO + 15 DIAS DE GOZO OPORTUNO        15 0151 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','26 20 DIAS DE GOZO + 10 INDENIZADADOS                2010 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','27 10 DIAS GOZO + 10 DIAS GOZO + 10 DIAS INDENIZADOS 1010 011030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','28 15 DIAS DE GOZO                                   15 0 01 015    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','29 15 DIAS DE ABONO                                   015 01 015    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','21010 DIAS DE GOZO                                   10 0 01 010    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','31 GOZO REMANESCENTE                                  0 0 01 0 0    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','022','32 30 DIAS DE GOZO                                   30 0 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','023','33 15 DIAS DE GOZO + 15 DIAS DE GOZO                 15 0 011530    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','024','34 15 DIAS DE GOZO + 15 ABONO (INDENIZADO)           1515 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','025','35 20 DIAS DE GOZO + 10 ABONO (INDENIZADO)           2010 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','026','36 10 DIAS GOZO + 10 DIAS GOZO + 10 DIAS ABONO(INDEN)1010 011030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','027','37 15 DIAS DE GOZO                                   15 0 01 015    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','028','38 15 DIAS DE ABONO                                   015 01 015    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','029','39 10 DIAS DE GOZO                                   10 0 01 010    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','030','41 18 DIAS DE GOZO                                   18 0 01 018    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','031','42 9 DIAS DE GOZO + 9 DIAS DE GOZO                    9 0 01 918    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','032','43 9 DIAS DE GOZO                                     9 0 01 0 9    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','033','51 10 DIAS GOZO + 10 DIAS GOZO + 10 DIAS OPORTUNO    10 01011030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','034','52 15 DIAS DE GOZO + 15 DIAS DE GOZO                 15 0 011530    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','035','53 20 DIAS DE GOZO + 10 DIAS DE GOZO                 20 0 011030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','036','54 30 DIAS DE GOZO                                   30 0 01 030    '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','037','55 10 DIAS DE GOZO                                   10 0 01 010    '})
	        
	    
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S108  									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S108')
	
		aTabela	:=	{}
		cNomeArq := 'S108'
																//             1         2         3         4         5         6         7         8
															   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','*23****************            50.0021001231 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','01*****************            50.0020120807 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','01*****************           100,0021001231 '})
	
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S112  									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S112')
	
		aTabela	:=	{}
		cNomeArq := 'S112'
																//             1         2         3         4         5         6         7         8
															   // 12312345678901234567890123456789012345678901234567890123456789012345678901234567890
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','001SBASE PARA O TETO DO RENDIMENTO'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','002SBASE DE 13.SALARIO PARA CALCULO COMO MEDIA'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','003SBASE PARA CALCULO DE 13.SALARIO'})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','004SSOMA DAS VERBAS PARA LICENCA PREMIO (ROT.250)'})
	
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Tabela S046  									                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(cMsgProc)
	
	DbSelectArea("RCC")
	DbSetOrder(1)
	If !dbSeek(cFilRCC+'S046') 
	
		aTabela	:=	{}
		cNomeArq := 'S046'
	  
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','001','01AFASTAMENTO TEMPORARIO POR MOTIVO DE ACIDENTE DO TRABALHO, POR PERIODO SUPERIOR A 15 DIAS.                                                                                                              1Z2 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','002','P1AFASTAMENTO TEMPORARIO POR MOTIVO DE DOENCA, POR PERIODO SUPERIOR A 15 DIAS.                                                                                                                            1Z5 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','003','Q1AFASTAMENTO TEMPORARIO POR MOTIVO DE LICENCA-MATERNIDADE (120 DIAS).                                                                                                                                    1Z1 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','004','Q2PRORROGACAO DO AFASTAMENTO TEMPORARIO POR MOTIVO DE LICENCA-MATERNIDADE.                                                                                                                                1Z1 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','005','Q3AFASTAMENTO TEMPORARIO POR MOTIVO DE ABORTO NAO CRIMINOSO.                                                                                                                                              1Z1 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','006','Q4AFASTAMENTO TEMPORARIO POR MOTIVO DE LICENCA-MATERNIDADE DECORRENTE DE ADOCAO OU GUARDA JUDICIAL DE CRIANCA ATE (UM) ANO DE IDADE (120 DIAS).                                                           1Z1 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','007','Q5AFASTAMENTO TEMPORARIO POR MOTIVO DE LICENCA-MATERNIDADE DECORRENTE DE ADOCAO OU GUARDA JUDICIAL DE CRIANCA A PARTIR DE 1(UM) ANO ATE 4(QUATRO) ANOS DE IDADE (60 DIAS).                                1Z1 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','008','Q6AFASTAMENTO TEMPORARIO POR MOTIVO DE LICENCA-MATERNIDADE DECORRENTE DE ADOCAO OU GUARDA JUDICIAL DE CRIANCA DE 4 (QUATRO) ATE 8 (OITO) ANOS DE IDADE (30 DIAS).                                         1Z1 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','009','R AFASTAMENTO TEMPORARIO PARA PRESTAR SERVICO MILITAR.                                                                                                                                                    1Z4 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','010','U3APOSENTADORIA POR INVALIDEZ.                                                                                                                                                                            1Z5 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','011','W AFASTAMENTO TEMPORARIO PARA EXERCICIO DE MANDATO SINDICAL.                                                                                                                                              1Z5 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','012','X LICENCA SEM VENCIMENTOS.                                                                                                                                                                                1Z5 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','013','Y OUTROS MOTIVOS DE AFASTAMENTO TEMPORARIO.                                                                                                                                                               1Z5 '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','014','H RESCISAO, COM JUSTA CAUSA, POR INICIATIVA DO EMPREGADOR.                                                                                                                                                2   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','015','I1RESCISAO, SEM JUSTA CAUSA, POR INICIATIVA DO EMPREGADOR.                                                                                                                                                2   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','016','I2RESCISAO POR CULPA RECIPROCA OU FORCA MAIOR.                                                                                                                                                            2   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','017','I3RESCISAO POR TERMINO DO CONTRATO A TERMO.                                                                                                                                                               2   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','018','I4RESCISAO, SEM JUSTA CAUSA, DO CONTRATO DE TRABALHO DO EMPREGADO DOMESTICO, POR INICIATIVA DO EMPREGADOR.                                                                                                2   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','019','J RESCISAO DO CONTRATO DE TRABALHO POR INICIATIVA DO EMPREGADO.                                                                                                                                           2   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','020','K RESCISAO A PEDIDO DO EMPREGADO OU POR INICIATIVA DO EMPREGADOR, COM JUSTA CAUSA, NO CASO DE EMPREGADO NAO OPTANTE, COM MENOS DE UM ANO DE SERVICO.                                                      2   '})
	    AAdd(aTabela,{cFilRCC,cNomeArq,cFilRCC_Us,'      ','021','L OUTROS MOTIVOS DE RESCISAO DO CONTRATO DE TRABALHO.                                                                                                                                                     2   '})
	    
	
		For nI := 1 To Len(aTabela)
			RecLock('RCC',.T.)
			RCC->RCC_FILIAL := aTabela[nI][01]
			RCC->RCC_CODIGO := aTabela[nI][02]
			RCC->RCC_FIL    := aTabela[nI][03]
			RCC->RCC_CHAVE  := aTabela[nI][04]
			RCC->RCC_SEQUEN := aTabela[nI][05]
			RCC->RCC_CONTEU := aTabela[nI][06]
			MsUnLock()
		Next nI
	EndIf 
	
EndIf
Return

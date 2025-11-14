#INCLUDE "Rwmake.ch"
#INCLUDE "SIGA.CH"
#INCLUDE "KEXA020A.CH"
#INCLUDE "FONT.CH"    
  
#INCLUDE "COLORS.CH"
#INCLUDE "VKEY.CH"

#DEFINE _PICTURE	16

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA020  º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ FUNCAO QUE INCLUI, ALTERA E CANCELA OS ENVELOPES.          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ Ronaldo Ricardo - 20/10/2000                               º±±
±±º          ³ -  Foi retirada a verificacao da sequencia da loja quando  º±±
±±º          ³    a precificacao for chamada pela rotina KEXA030 (Guia de º±±
±±º          ³    envelopes a terceiros).								  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Ronaldo Ricardo - 26/10/2000                               º±±
±±º          ³ -  Foi liberada a digitacao da loja do cliente.  		  º±±
±±º          ³ -  Nao aceitar data prevista retroativa.                   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Ronaldo Ricardo - 29/10/2000                               º±±
±±º          ³ -  Foi acertado filtro na saida da precificacao.		      º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Ronaldo Ricardo - 30/10/2000                               º±±
±±º          ³ -  Foi incluido verificacao no estorno e precificacao 	  º±±
±±º          ³ de envelopes ja faturados/cancelados.					  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Kelly Christine Lopes - 07/11/00 - Solic. Anderson         º±±
±±º          ³ - Caso seja escolhido para precificar um envelope ja preci-º±±
±±º          ³ ficado, aparece uma msg informando que o envelope  ja  foi º±±
±±º          ³ precificado e se deseja continuar ou nao.                  º±±
±±º          ³ - Permite  Captar  um  Novo  Envelope quando  o  parametro º±±
±±º          ³ MV_SEQLOJA == PF.                                          º±±
±±º          ³ - Quando for acionada a Precificacao atraves do Kexa030.prwº±±
±±º          ³ (Envelopes para Terceiros), nao e permitido incluir um no- º±±
±±º          ³ vo envelope.                                               º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Kelly Christine Lopes - 11/11/2000 - Solic. Anderson       º±±
±±º          ³ - Na Captacao do Envelope nao sera considerado o Parametro º±±
±±º          ³ MV_SEQLOJA, ou seja, independente do Parametro, sera possi-º±±
±±º          ³ vel sempre Captar um Envelope.                             º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Marcos Farineli - 18/11/2000 - Paulo Felix verificando NC  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Almeida         - 24/01/2000 - Criado o Paramentro         º±±
±±º          ³                   MV_ENTRVIA entrada pelo Cliente ou Env.  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Almeida         - 24/01/2000 - Reabilitado o Paramentro    º±±
±±º          ³                   MV_CLIPAD e MV_LOJAPAD                   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Almeida         - 24/01/2000 - Elimina Brindes na caso de  º±±
±±º          ³                   Reprecificacao ou Cancelamento da Precif º±±
±±º          ³                   podendo ser reprecificado.               º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Almeida         - 27/01/2000 - Criacao Emissao de Cupom    º±±
±±º          ³                   durante o processo de autenticacao do    º±±
±±º          ³                   Envelope.                                º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Kelly Christine Lopes - 08/02/01                           º±±
±±º          ³ Somente podera ser incluido Sinal quando nao for para o    º±±
±±º          ³ Cliente Padrao (Cliente <> "999999").                      º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Mauricio Canalle - 02/05/01                                º±±
±±º          ³ Cancelamento de pedido de venda qdo cencelado o envelope   º±±
±±º          ³ Deleta registros do C5, C6 e C9                            º±±
±±º          ³                                                            º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Almeida          - 04/05/01                                º±±
±±º          ³ - Criada funcao TrataSinal                                 º±±
±±º          ³ - Desmembramento do KEXA020 em A,B,C,D                     º±±
±±º          ³   Sendo que KEXA020A - Captacao, Precificacao              º±±
±±º          ³             KEXA020B - Gera as Formas de Pagamento         º±±
±±º          ³             KEXA020C - Emissao Cupom Nao Fiscal            º±±
±±º          ³             KEXA020D - Emissao Cupom Fiscal                º±±
±±º          ³             KEXA020E - Autenticacao                        º±±
±±º          ³             KEXA020F - Impressao etiqueta da precificacao  º±±
±±º          ³                                                            º±±
±±º          ³ Para os que forem mecher e importante observar a sequencia º±±
±±º          ³ em que os fatos ocorrem na Funcao Registra                 º±±
±±º          ³ Sendo       1 - Pego o sinal                               º±±
±±º          ³             2 - Gravo o Financeiro                         º±±
±±º          ³             3 - Gravo o Envelope                           º±±
±±º          ³             4 - Emite a Autenticacao                       º±±
±±º          ³                                                            º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Mauricio Canalle - 22/05/01                                º±±
±±º          ³ Inclusao da funcao Tela_Convenio para exibir uma tela de   º±±
±±º          ³ digitacao dos dados do cliente convenio A1_CONVENI == "S"  º±±
±±º          ³ e gravar no PA1_DESC1 e PA1_DESC2 					      º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Ronaldo - 11/01/01 - Solicitacao aprovada pela Retes       º±±
±±º          ³ Foi criado o parametro MV_MUDAF11 que altera a funcionali  º±±
±±º          ³ dade do F11 com itens para funcionar igual ao F11 sem      º±±
±±º          ³ itens.													  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Ronaldo - 02/05/02 - Inclusao da verificacao do digito ve- º±±
±±º          ³ rificador no numero envelope (A1_KUSADV) e tambem da veri- º±±
±±º          ³ ficacao se o envelope foi gerado no PC3 (A1_ENVGER).       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Ronaldo - 06/05/02 - Inclusao do ponto de entrada KEXP020  º±±
±±º          ³ apos a gravacao do PA1.									  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Fongaro - 18/02/03 - Quando esta gerando uma captacao com  º±±
±±º          ³ sinal de um envelope estornado, estava perdendo o posicio- º±±
±±º          ³ namemtp do SA1 e gerando os titulos com os campos          º±±
±±º          ³ E1_CLIENTE, E1_LOJA, e E1_NOMCLI em branco.   			  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Fongaro - 28/02/03 - Foi criado o parametro MV_KOBROLO p/  º±±
±±º          ³ verificar se eh obrigatorio preencher o codigo do "rolo"   º±±
±±º          ³ utilizado.                                                 º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Fabio Fongaro - 29/05/03                                   º±±
±±º          ³ - Quando for estornar a precificacao, limpar o campo       º±±
±±º          ³ PA2_ROLO                                                   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Vanderlei Piasse - 22/04/04                                º±±
±±º          ³ Inclusao da observacao da captacao do envelope na finaliza º±±
±±º          ³ cao da venda de acordo com o parametro MV_KOBSENV.         º±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Priscila Prado   - 16/08/04                                º±±
±±º          ³ Inclusao da mensagem "Nao foi possivel cancelar o financei-º±±
±±º          ³ ro" como na versao 508, quando estornar um envelope com    º±±
±±º          ³ sinal em uma data posterior a da capitacao.                º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Priscila Prado   - 13/12/04                                º±±
±±º          ³ Troca o nome do cliente para Efectivo qdo for Nicaragua    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Fabio Fongaro - 19/07/05 - Bops 83660                      º±±
±±º          ³ Chamada da Função KProcName para verificar se foi chamado  º±±
±±º          ³ o atalho para Precificacao/Estorno de Precificacao         º±±
±±º          ³ do Envelope                                                º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Machima - 04/08/05                                         º±±
±±º          ³ Troca da variavel cNomeFuncao por cFunName(local) porque a º±±
±±º          ³ funcao GRAPA1PA2 pode ser chamada de outras rotinas        º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Danilo  - 13/02/06                                         º±±
±±º          ³ Incluido no FunName na chamda do Ponto de Entrada KEXP020  º±±
±±º          ³ a rotina KEXA162                                           º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Danilo  - 14/09/06                                         º±±
±±º          ³ Na funcao ATUFINAN, soma o campo AE_DIAS a emissao caso a  º±±
±±º          ³ forma de pagamento seja CC ou CD.                          º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Danilo  - 20/10/06                                         º±±
±±º          ³ Na funcao GRAPA1PA2, verifica se a origem da chamada no    º±±
±±º          ³ KRMSATALHO eh realmente da Precificao, antes de gravar o   º±±
±±º          ³ status como "P".                                           º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Danilo  - 10/05/07                                         º±±
±±º          ³ Na funcao GRAPA1PA2, grava a data da precificao caso real- º±±
±±º          ³ mente tenha sido chamado da funcao do menu a Precificacao. º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function KEXA020(cTipo,cNumenv,cEnvCli,cEnvLoj)

Local    _aAllAreas:= GetAllArea()
Local    _aTeclas  := GetTecla()
Local    lRet      := .F.
Local    cParImFisc:= IIf(cPaisLoc <> "BRA","A|B|C|D|E|F","A|B|C|D|E")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel para verificar se foi chamado o atalho para³
//³ Precificacao/Estorno de Precificacao do Envelope    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _lPrecAtalho := KProcName("Precificacao")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica que a FunName sera igual a KEXA160 se o atalho ³
//³ de precificação for chamado                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private  cNomeFuncao := ALLTRIM(Upper(FunName()))

cNomeFuncao := IIf(_lPrecAtalho,"KEXA160",cNomeFuncao)

//Private  aArea   := GetArea()  //Ronaldo
Private  cRespon   := Space(40)
Private  cVend     := Space(6)
Private  cCodcli   := PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])
Private  cLoja     := PadR(GetNewPar("MV_LOJAPAD","01"),2)
Private  cNome     := NomeCliPad(cCodCli,cLoja)
Private  cTel      := space(15)
Private  cTitulo   := Space(40)
Private  cEnvelope := Space(10)
Private  lGMatriz  := .F.       // Define se os itens gerados pela matriz serao gravados.
Private  nGMatriz  := 0          // Valor do Sinal sem o valor acumulado pela Matriz       
Private  lObsEnv   := GetMV("MV_KOBSENV",,.F.)
Private npValISS   := 0         //Compatibilizacao com LOJA010
Private lpTPAbISS  := ( GetMV("MV_TPABISS",,"1") == "2" )  //Compatibilizacao com LOJA010
Private lVlrFSD	   := .T.	  // Indica se o valor do frete sera lancado no total da venda (Por default sempre serah)                                 

If ! cPaisLoc == "BRA"		
	Private lNFManual    := .F.  //Determina se a NF e manual ou normal
EndIf

// Verifica se sera cadastrado Observacao para o envelope captado.
If lObsEnv
   Private cObs    := ""
EndIf

If cPaisLoc == "BRA"  // Cria variaveis para a tela de cliente convenio
	Private  cDscConv1 := CriaVar("PA1_DESC1")
	Private  cDscConv2 := CriaVar("PA1_DESC2")
EndIf

Private  cEnvant   := Space(10)
Private  cCliAnt   := Space(6)
Private  cStatus   := Space(1)
Private  cStaAnt   := Space(1)
Private  cDatCap   := GetMv("MV_DATCAP")
Private  cCadCli   := GetMV("MV_CADCLI")
Private  cSinal    := GetMV("MV_SINAL")
Private	cSinalObr := GetNewPar("MV_OBRSINA", "N")
Private	cUserObr  := GetNewPar("MV_USRSINA", "Administrador")
Private  dDtainc   := CriaVar("PA1_DTAINC")
Private  dDtapre   := CriaVar("PA1_DTAPRE")
Private  nSinal    := 0
Private  cNumOrca  := CriaVar("E1_NUM")
Private  nMoedaCor := 1
Private  nTaxa     := 0
Private  ntotal    := 0
Private  nCheque   := 0
Private  aCampos   := {}
Private  aHeader   := {}
Private  aCols     := {}
Private  cFilfar   := Space(2)
Private  cFilfa2   := Space(2)
Private  cTotal    := "0.000.000,00"
Private  cTipoi    := cTipo
Private  cNumEnvi  := cNumEnv
Private  cCodMot   := "01"
Private  cServCla  := GetMv("MV_SERVCLA")
Private  cSeqLoja  := GetMv("MV_SEQLOJA")
Private  cNumCar   := Space(19)
Private  cNumMAq   := Space(6)
Private  cAdmin    := Space(3)
Private  cEnvAnt   := Space(10)
Private  cEnvAntP  := Space(10)
Private  cCodOpe   := Space(6)
Private  cCodMaq   := Space(6)
Private  cPrefEnv  := GetMV("MV_PREFENV")
Private  cNomVend  := ""
Private  lItens    := .F.
Private  lPF7      := .F.
Private  lTela1    := .F.
Private  lVerifi   := .T.
Private  lVeriMa   := .T.
Private  lVerif8   := .T.
Private  lVeriDa   := .T.
Private  lVeriCo   := .T.
Private  lVeriSi   := .T.
Private  lVeriEn   := .T.
Private  lVeriNo   := .T.
Private  lVeriPre  := .T.
Private  lTela     := .T.
Private  lPrimVez  := .T.
Private  lOk       := .F.
Private  lEncPrec  := .F.
Private  lEncCan   := .F.
Private  lF11      := .F.
Private  lF12      := .F.
Private  lTeclaF7  := .F.
Private  lNumMAq   := .F.
Private  nTotal    := CRIAVAR("PA2_VRUNIT")
Private  nI        := 0
Private  nY        := 1
Private  nTotSin   := 0
Private  nDinheiro := 0
Private  nCarCre   := 0
Private  nCarDeb   := 0
Private  nResto    := 0
Private  nLin      := 0
Private  nCanTer   := 0
Private  aCanc     := {}
Private  aCheTer   := {}
Private  aEnvelope := {}
Private  aStru     := {}
Private  aCampos   := {}
Private  mObs      := CriaVar("B1_OBS")
Private  oGet
Private  bFilPA1 := {|| Nil}
Private  cCond,aIdxPA1 := {}
Private  Ctp
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ratear o Valor                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private  nValor       := 0
Private  nValorTot    := 0
Private  cPromFat     := GetNewPar("MV_PROMFAT","N")    //Aplica promocao para clientes com faturamento em batch
Private  aRet		    := {}
Private  oDlgLoja   
Private  AntcCodCli   := cCodCli             //  Estou utilizando estas variaveis para
Private  AntcLoja     := cLoja               //  guardar o conteudo da tecla F11
Private  AntcTel      := cTel
Private  AntcNome     := cNome
// Entrada por Envelope ou por Cliente, se vier do KEXA030 sempre sera Verdadeiro, porem
// os campos serao desabilitados na funcao Contr_Tela()
Private  lEntrVia     := IIF(cNomeFuncao$("KEXA030A"),.T.,GETMV("MV_ENTRVIA"))
Private  oDataInc,oVend,oNomVend,oCliente,oLoja,oNome,oTelefone,oEnvelope,oDataPre,oValSinal
Private  nNinicial    := 0
Private 	cEncPrec     := ""
Private  _lMudaF11    := GetNewPar("MV_MUDAF11",.F.)		//Parametro que altera a funcionalidade do F11 com itens para funcionar igual ao F11 sem itens
Private  aItens       := {}
Private _lNaoGer := .T.


// Limpa variavel para calculo do _nVTotPg - calculo de troco para ticket
nPago         := 0 

If cPaisLoc <> "BRA"		//Chile e Mexico e Guatemala
	lFiscal := .F.
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAPTACAO  (Parâmetros utilizados no tratamento do Sinal)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_SINATES        -               Contem o Tes que sera utilizado pelo Sinal                                           ³
//³MV_SINAPRO        -               Contem o Produto  que será utilizado pelo Sinal                                      ³
//³MV_IMFISC         -               Define o que será gravado e o que será impresso no recebimento                       ³
//³                                  Qualquer um dos casos o financeiro e gerado E1,E5,SEF                                ³
//³                                  Abaixo relacionamos as formas deste parâmetro.                                       ³
//³                                                                                                                       ³
//³                                                                                                                       ³
//³                                  MV_IMFISC    "A"  (Ourtros Paises )                                                  ³                                                                                                              ³
//³                                      Gravando SL1,SL2,SL4, SF2,SD2 / Imprime Docto Fiscal                             ³
//³                                                                                                                       ³
//³                                      Logo e efetuada todas as gravações como se estivesse efetuando                   ³
//³                                      Uma venda gravando SL1,SL2,SL4, SF2,SD2.     Tanto que para                      ³
//³                                      Manter a integridade do sistema utilizamos rotinas de gravação                   ³
//³                                      Utilizado pela venda Balcão.                                                     ³
//³                                      O produto  e tes  do mesmo sera definido pelo MV_SINATES                         ³
//³                                      E MV_SINATES.                                                                    ³
//³                                                                                                                       ³
//³                                  MV_IMFISC    "B"  (Brasil - Impressora NAO Fiscal)                                   ³
//³                                      Nada e Gravado / Imp.  compr. Não Fiscal.	         									  ³
//³                                                                                                                       ³
//³                                      Não e efetuada a gravação de nenhum arquivo mas permite                          ³
//³                                      Imprimir o cupom em uma impressora fiscal utilizando                             ³
//³                                      A opção da impressora de Não Fiscal.                                             ³
//³                                                                                                                       ³
//³                                                                                                                       ³
//³                                   MV_IMFISC    "C"  (Qualquer Pais)                                                   ³
//³                                                                                                                       ³
//³                                      Nada e Gravado /  Nada e Impresso                                                ³
//³                                                                                                                       ³
//³                                                                                                                       ³
//³                                   MV_IMFISC    "D"  (Qualquer Pais - Somente Gera Orcamento)                          ³            ³
//³                                                                                                                       ³
//³                                      Grava SL1,SL2 (Orçamento) / Nada e Impresso.                                     ³
//³                                                                                                                       ³
//³                                      Neste momento e gerado SL1,SL2 (Orçamento) mas nada                              ³
//³                                      E  impresso, pois o usuário efetuara o pagamento no Caixa.                       ³
//³                                      O  Cliente se dirigira ate o caixa com o numero do orçamento.                    ³
//³                                      obs. Neste caso o financeiro somente e gerado no recebimento                     ³
//³                                      do caixa.                                                                        ³
//³                                      O valor do Sinal entrara rateado no valor do item.                               ³
//³                                                                                                                       ³
//³                                      Neste caso e importante observar se caso o cliente for fatbat                    ³                                                        ³
//³                                      o Parametro ira trabalhar igual ao parametro "A" recebento na       				  ³
//³                                      Captacao  e gerando ncc. para a venda balcao.                                    ³
//³                                                                                                                       ³
//³                                   MV_IMFISC     "E"  (Qualquer Pais - Somente Gera Orcamento)                         ³            ³
//³                                                                                                                       ³
//³                                      Grava SL1,SL2 (Orçamento) / Nada e Impresso.                                     ³
//³                                                                                                                       ³
//³                                      Neste momento e gerado SL1,SL2 (Orçamento) mas nada                              ³
//³                                      E  impresso, pois o usuário efetuara o pagamento no Caixa.                       ³
//³                                      O  Cliente se dirigira ate o caixa com o numero do orçamento.                    ³
//³                                      obs. Neste caso o financeiro somente e gerado no recebimento                     ³
//³                                      do caixa.                                                                        ³
//³                                                                                                                       ³
//³                                      O valor do sinal entrara rateado no valor de desconto.                           ³
//³                                                                                                                       ³
//³                                      Neste caso e importante observar se caso o cliente for fatbat                    ³                                                             ³
//³                                      o Parametro ira trabalhar igual ao parametro "A" recebento na       				  ³
//³                                      Captacao  e gerando ncc. para a venda balcao.                                    ³
//³                                                                                                                       ³
//³                                                                                                                       ³
//³                                   MV_IMFISC     "F"  (Localizacoes - Somente Gera Orcamento)                          ³           
//³                                                                                                                       ³
//³                                      Grava SL1,SL2 (Orçamento) / Nada e Impresso.                                     ³
//³                                                                                                                       ³
//³                                      Neste momento e gerado SL1,SL2 (Orçamento) mas nada                              ³
//³                                      E  impresso, pois o usuário efetuara o pagamento no Caixa.                       ³
//³                                      O  Cliente se dirigira ate o caixa com o numero do orçamento.                    ³
//³                                      obs. Neste caso o financeiro somente e gerado no recebimento                     ³
//³                                      do caixa.                                                                        ³
//³                                                                                                                       ³
//³                                      O valor do sinal entrara como item negativo na Venda.                            ³
//³                                                                                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
//
PRIVATE  cIMFISC      := GETMV("MV_IMFISC")  
// 
//

Private  nCheck 	    := Iif(lFiscal,2,1)
Private  lCheck 	    := .F.
Private  lCheck3      := .F.
Private  oTotal
Public   aNovoValor   := {}

If cNomeFuncao $("KEXA030A")
	cCodCli   := cEnvCli
	cLoja	    := cEnvLoj
	cEnvelope := cNumEnvi
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao a Impressao do Cupom           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(ALLTRIM(cIMFISC) $ cParImFisc) 
	
	 //	#DEFINE STR0164 "Favor Informar o Parametro MV_IMFISC com A,B,C,D ou E."                                                                                                                                                                                                                                                                                                                                                                                                                                              
	 //	#DEFINE STR0165 "Sendo (A) utiliza impressora fiscal; "
	 //	#DEFINE STR0166 "      (B) Utiliza Impressora Nao Fiscal"
	 //	#DEFINE STR0167 "      (C) Nao utiliza impressora. "
	 //	#DEFINE STR0215 "      (D) Nao utiliza impressora. Gera Orcamento "
	 //	#DEFINE STR0219 "      (E) Nao utiliza impressora. Gera Orcamento "
	 //	#DEFINE STR0241 "      (F) Nao utiliza impressora. Gera Orcamento "	(Mex)
	
	 MsgInfo(IIf(cPaisLoc <> "BRA",OemtoAnsi(STR0163),OemtoAnsi(STR0241))+chr(13)+;     
	 OemtoAnsi(STR0164)+chr(13)+;
	 OemtoAnsi(STR0165)+chr(13)+;
	 OemtoAnsi(STR0166)+chr(13)+;
	 OemtoAnsi(STR0214)+chr(13)+;
	 OemtoAnsi(STR0218)+chr(13)+;
	 IIf(cPaisLoc <> "BRA",OemtoAnsi(STR0240),""))	
	  
	 GetAllArea(_aAllAreas)
	 GetTecla(_aTeclas)
	
	 Return .F.                                       	  
EndIf

If cSinal = "S"   // Trabalha com Sinal
	If cImFisc == "A" .AND. cPaisLoc == "BRA"
		//   #DEFINE STR0203 "O parametro MV_IMFISC = A esta Incorreto pois opcao A ainda nao esta disponviel para o Brasil"
		MsgInfo(STR0202)
		
		GetAllArea(_aAllAreas)
		GetTecla(_aTeclas)		
		
		Return(.F.)
	EndIf
	
	If cImFisc == "B" .AND. cPaisLoc <> "BRA"			//Chile e Mexico e Guatemala
		//   #DEFINE STR0204 "O parametro MV_IMFISC = B esta Incorreto a Opcao A ainda nao esta disponviel para paises"
		//   #DEFINE STR0205 "diferentes do Brasil pois imprime um Cupom nao Fiscal mas em Impressora Fiscal."
		MsgInfo(STR0203+chr(13)+STR0204)

		GetAllArea(_aAllAreas)
		GetTecla(_aTeclas)		
		
		Return(.F.)
	EndIf
    
	If cImFisc == "F" .AND. cPaisLoc == "BRA"
		//"O parametro MV_IMFISC = F esta Incorreto porque esta opcao nao e valida!"					
		MsgInfo(STR0242)

		GetAllArea(_aAllAreas)
		GetTecla(_aTeclas)		
		
		Return(.F.)
	EndIf
EndIf


If  !cNomeFuncao $ "KEXA030A"
	Set Key VK_F7  to TeclaF7()
	Set Key VK_F8  to TeclaF8()
	Set Key VK_F9  to TeclaF9()
EndIf
Set Key VK_F10 to TeclaF10()

If  !cNomeFuncao $ ("KEXA160|KEXA161|KEXA030A")		//cNomeFuncao#"KEXA160"
	Set Key VK_F11 to TeclaF11()
EndIf            
Set Key VK_F12 to TeclaF12()

If  cTipoi     == "R"
	cTitulo := OemtoAnsi(STR0001)
	LRET:=IniTela()
ElseIf cTipoi == "P"
	TelaMaq()
	If !lNumMaq .OR. !lOk
	
		GetAllArea(_aAllAreas)
		GetTecla(_aTeclas)	
		
		Return
	EndIf
	cTitulo := OemtoAnsi(STR0002)
	LRET:=IniTela()
ElseIf cTipoi == "C"
	LRET:=IniTela()
	If cNomeFuncao $("KEXA160,KEXA030A,KEXA161")
		cTitulo := OemtoAnsi(STR0038)
	Else
		cTitulo := OemtoAnsi(STR0003)
	EndIf
Else
	MsgAlert(OemtoAnsi(STR0020))

	GetAllArea(_aAllAreas)
	GetTecla(_aTeclas)
		
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controla Acesso aos Get's da Tela                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
lVeriSi  := IIf(cSinal#"S",.F.,.T.)   // Controla Sinal
lVeriMa  := IIf(cSinal#"S",.F.,.T.)   // Controla Sinal

Contr_Tela()

If lRet
	If cTipoi $("R")   // Captacao
		@ 66,71    To 550,716 Dialog oDlgLoja Title OemToAnsi(cTitulo)
		@ 5,4      To 46,319  Title OemToAnsi(STR0004)
		@ 50,4     To 91,319  Title OemToAnsi(STR0005)
		@ 96,4     To 187,319 Title OemToAnsi(STR0006)
		@ 210,4    To 240,319
		@ 15,9     Say OemToAnsi(STR0007)  Size 38,8
		@ 32,9     Say OemToAnsi(STR0010)  Size 41,8
		@ 15,120   Say OemToAnsi(STR0009)  Size 36,8
		@ 61,9     Say OemToAnsi(STR0011)  Size 28,8
		@ 61,230   Say OemToAnsi(STR0012)  Size 29,8
		@ 61,95    Say OemToAnsi(STR0013)  Size 40,8
		@ 78,9     Say OemToAnsi(STR0014)  Size 36,8
		@ 78,114   Say OemToAnsi(STR0008)  Size 36,8
		@ 197,9    Say OemToAnsi(STR0016)  Size 29,8
		@ 78,225   Say OemToAnsi(STR0015)  Size 22,8
		@ 196,130  Say OemToAnsi(STR0039)  Size 22,8
      
      If cPaisLoc <> "BRA"		//Chile e Mexico
   		@ 196,165  Say nTotal       PICTURE PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) COLOR CLR_HRED SIZE 50,15      Object oTotal
      Else		//Brasil
	    	@ 196,165  Say nTotal       PICTURE "@E 9,999,999.99" COLOR CLR_HRED SIZE 50,15      Object oTotal
      EndIf
      
		@ 216,19   Say OemToAnsi(STR0078) size 130,8
		@ 216,195  Say OemToAnsi(STR0079) size 100,8
		@ 226,19   Say OemToAnsi(STR0158) size 130,8 //F7 - Visualiza Envelopes (sem itens) Captados
		@ 13,51    Get dDtainc      Picture "@E 99/99/99" Size 35,10   When lVeriDa Object oDataInc Valid NaoVazio()
		@ 13,164   Get cRespon      Picture "@!"          Size 148,10                   When .F.
		@ 30,51    Get cVend        Picture "@!" F3 "SA3" Size 35,10   Valid ValidVend() When lVerif8   Object oVend
		@ 30,90    Get cNomVend     Picture "@!"          Size 140,10                   When .F.  Object oNomVend
		@ 59,40    Get cCodCli      Picture "@!" F3 "SA1" Size 30,10   Valid NomeCli(cCodCli) When lVeriCo Object oCliente
		@ 59,74    Get cLoja        Picture "@!"          Size 15,10   Valid NomeCli(cCodCli+cLoja) when lVeriCo  Object oLoja
		@ 59,120   Get cNome        Picture "@!" Size 100,10           Valid ValidNome()      When lVerino   Object oNome
		@ 59,260   Get cTel         Picture "999999999999999" Size 50,10           When lVerifi         Valid ValidTel()                 Object oTelefone
		@ 76,40    Get cEnvelope    Picture "@E 9999999999" Size 50,10 Valid ValEnvelope()   When lVeriEn   Object oEnvelope
		@ 76,156   Get dDtaPre      Picture "@E 99/99/99" Size 35,10  Valid DataPrev("R") When lVeripre          Object oDataPre

      If cPaisLoc <> "BRA"		//Chile - Mexico - Guatemala
			@ 76,260  	Get nSinal       Picture PesqPict("PA1","PA1_SINAL",,1) Size 50,10 	When lVeriMa Object oValSinal      
      Else		//Brasil
			@ 76,260  	Get nSinal       Picture "@E 9,999,999.99" Size 50,10 	When lVeriMa Object oValSinal
      EndIf

		If cTipoi == "R" .OR. cTipoi == "P"
			@ 102,6 TO 185,317       MULTILINE MODIFY DELETE VALID ValMult() Object oGet
		Else
			@ 102,6 TO 185,317       MULTILINE Object oGet
		EndIf

		@ 195,39   Get cStatus      Size 50,10 When .F.
		@ 194,253  BmpButton Type 1 Action TeclaF12()
		@ 194,291  BmpButton Type 2 Action PergEnvel()
		Activate    Dialog oDlgLoja  CENTERED Valid .T.

	Else              // Cancela e Precifica

		@ 66,71    To 575,716 Dialog oDlgLoja Title OemToAnsi(cTitulo)
		@ 5,4      To 46,319  Title OemToAnsi(STR0004)
		@ 50,4     To 114,319  Title OemToAnsi(STR0005)
		@ 118,4    To 217,319 Title OemToAnsi(STR0006)
		@ 239,4    To 254,319

		@ 15,9     Say OemToAnsi(STR0007)  Size 38,8
		@ 32,9     Say OemToAnsi(STR0010)  Size 41,8
		@ 15,120   Say OemToAnsi(STR0009)  Size 36,8
		@ 61,9     Say OemToAnsi(STR0011)  Size 28,8
		@ 61,230   Say OemToAnsi(STR0012)  Size 29,8
		@ 61,95    Say OemToAnsi(STR0013)  Size 40,8
		@ 78,9     Say OemToAnsi(STR0014)  Size 36,8
		@ 78,114   Say OemToAnsi(STR0008)  Size 36,8
		@ 223,9    Say OemToAnsi(STR0016)  Size 29,8
		@ 78,225   Say OemToAnsi(STR0015)  Size 22,8
		@ 95,9     Say OemToAnsi(STR0079)  Size 30,8
		@ 95,220   Say OemToAnsi(STR0080)  Size 30,8
		@ 223,130  Say OemToAnsi(STR0039)  Size 22,8
		@ 243,9    Say OemToAnsi(STR0157) size 100,8

      If cPaisLoc <> "BRA"			 //Chile e Mexico e Guatemala
   		@ 223,165  Say nTotal    Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) COLOR CLR_HRED SIZE 50,15 Object oTotal
	   Else		//Brasil
	    	@ 223,165  Say nTotal    Picture "@E 9,999,999.99" COLOR CLR_HRED SIZE 50,15      Object oTotal
      EndIf
      
		@ 13,51    Get dDtainc      Picture "@E 99/99/99" Size 35,10  When lVeriDa           Object oDataInc Valid NaoVazio()
		@ 13,164   Get cRespon      Picture "@!"          Size 148,10 When .F.
		@ 30,51    Get cVend        Picture "@!"   F3 "SA3"              Size 35,10  Valid ValidVend()      When lVerif8  Object oVend
		@ 30,90    Get cNomVend     Picture "@!"          Size 140,10 When .F.Object oNomVend
		@ 59,40    Get cCodCli      Picture "@!"   F3 "SA1" Size 30,10  Valid NomeCli(cCodCli) When lVeriCo Object oCliente
		@ 59,74    Get cLoja        Picture "@!"          Size 15,10    Valid NomeCli(cCodCli+cLoja) .AND. Tela_Convenio() when lVeriCo  Object oLoja
		@ 59,120   Get cNome        Picture "@!" Size 100,10            Valid ValidNome()      When lVerino   Object oNome
		@ 59,260   Get cTel         Picture "999999999999999"     Size 50,10             When lVerifi   Valid ValidTel()      Object oTelefone

		If cTipoI == "C" .AND. !cNomeFuncao $ "KEXA030A"
			If cNomeFuncao $ ("KEXA160|KEXA161")
				@ 76,40    Get cEnvelope    Picture "@E 9999999999" Size 50,10 Valid ValEnvelope()   When lVeriEn   Object oEnvelope F3 "K42"
			Else
				@ 76,40    Get cEnvelope    Picture "@E 9999999999" Size 50,10 Valid ValEnvelope()   When lVeriEn   Object oEnvelope F3 "K40"
			EndIf
		Else
			@ 76,40    Get cEnvelope    Picture "@E 9999999999" Size 50,10 Valid ValEnvelope()   When lVeriEn   Object oEnvelope
		EndIf
		@ 76,156   Get dDtaPre      Picture "@E 99/99/99" Size 35,10  Valid DataPrev("P") When lVeripre          Object oDataPre
      If cPaisLoc <> "BRA"			//Chile e Mexico
			@ 76,260   Get nSinal       Picture PesqPict("PA1","PA1_SINAL",,1) Size 50,10  When .F.  Object oValSinal  //Valid IIF(nSinal>0,ValSinal(),)		
      Else			//Brasil
			@ 76,260   Get nSinal       Picture "@E 9,999,999.99" Size 50,10  When .F.  Object oValSinal  
		EndIf	
		//Valid IIF(nSinal>0,ValSinal(),)		
		//	   When lVeriSi Object oValSinal  //Valid IIF(nSinal>0,ValSinal(),)

		@ 93,40    Get cCodOpe      Picture "@!"  Size 151,10 When .F.  Object oCodOpe
		@ 93,260   Get cCodMaq      Picture "@!"  Size 30,10    when .F.
		If cTipoi == "R" .OR. cTipoi == "P"
			@ 127,6 TO 215,317       MULTILINE MODIFY DELETE VALID ValMult() Object oGet
		Else
			@ 127,6 TO 215,317       MULTILINE Object oGet
		EndIf
		oGet:oBrowse:bDelete :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.)}		
		@ 222,39   Get cStatus      Size 50,10 When .F.
		@ 221,253  BmpButton Type 1 Action (IiF(VALTELA(),Registra(),))
		@ 221,291  BmpButton Type 2 Action PergEnvel()
		
		Activate    Dialog oDlgLoja  CENTERED Valid .T.
	EndIf
Else
	cStaAnt	:= Space(1)
EndIf

RetIndex("PB8")
RetIndex("SE1")
RetIndex("SE5")
RetIndex("SEF")

If  cNomeFuncao $("KEXA160")
	If lFilPA1
		cCond := "PA1->PA1_FLGSTA == 'R' .OR. PA1->PA1_FLGSTA == 'P' .AND. "
		cCond += ".T."
		bFilPA1 := {|| FilBrowse("PA1",aIdxPA1,@cCond) }
		Eval(bFilPA1)
	EndIf
EndIf

GetAllArea(_aAllAreas)
GetTecla(_aTeclas)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ IniTela  º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ INICIALIZACAO DA TELA.                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IniTela()
Local cBusca := "",_nIt,_nVl
Local _lOK := .F.
Local _lReaproveita := .F.

cEncPrec     := "" // Controla alteracao do Numero do Envelope

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se eh a primeira vez que passa pela rotina .     ³
//³Se nao for prim. vez e for Precificacao, procura envelope.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoi $("C")   //.AND. lPrimVez
	lVerifi  := .F.
	lVeriDa  := .F.
	lVeriF8  := .F.
	lVeriCo  := .F.
	lVeriNo  := .F.
	//lVeriSi  := .F.
	//lVeriPre := .F.
	lVerifi  := .F.
	If cTipoi=="C"
		lVeriMa := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criar os campos de cabecalho do  MULTILINE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader  := {}
aCols    := {}
lItens   := .F.

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("PA2_QUANT")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PA2_PRODUT")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PA2_TIPO")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PA2_MARCA")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PA2_VRUNIT")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
AADD(aHeader,{OemtoAnsi(STR0019),OemtoAnsi(STR0081),"@!",15,0,,,"C",})
DbSeek("PA2_BRINDE")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
If Len(TamSX3("PA2_ROLO")) <> 0
	DbSeek("PA2_ROLO")
	AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acerta ponteiro da tabela PA1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If  !Empty(cNumEnvi)

	 // Caso Seja um Novo Envelope
	 DbSelectArea("PA1")
	 DbSetOrder(1)

    If lEntrVia     // .T. Entra apenas com os dados do Cliente  e Envelope
       cBusca := xFilial("PA1")+cNumEnvi+cCodCli+cLoja
    else
       cBusca := xFilial("PA1")+cNumEnvi
    EndIf

	 If !DbSeek(cBusca)

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Caso o Envelope nao existe (Envelope Novo)               ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                      
		If !lEntrVia
			cCodcli      := PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])
			cLoja        := PadR(GetNewPar("MV_LOJAPAD","01"),2)
			cNome        := NomeCliPad(cCodCli,cLoja)
			cTel         := space(15)
			oCliente:Refresh()
			oLoja:Refresh()
			oNome:Refresh()
			oTeleFone:Refresh()
		EndIf

		lVeriSi:=IIf(cSinal#"S",.F.,.T.)

		If cCodCli == PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])	
		   lVeriSi  := .F.                        // Controla Sinal
		EndIf

		If cTipoi#"P"
			MsgAlert(OemtoAnsi(STR0018))
			Return(.F.)
		ElseIf cTipoI == "P"
			If  cTipoI <> SUBS(cSeqLoja,1,1) .AND. SUBS(cSeqLoja,1,1) <> "R" .AND.;
				!Empty(SUBS(cSeqLoja,1,1)) .AND. !cNomeFuncao $ "KEXA030A"
				MsgAlert(OemtoAnsi(STR0082))
				cEnvelope := Space(10)
				oEnvelope:Refresh()
				SetFocus(oEnvelope:hWnd)
				lVeriMA := .F.
				Return(.F.)
			EndIf
		Else
			MsgAlert(OemtoAnsi(STR0035))
			cEnvelope := Space(10)
			Return(.F.)
		EndIf
		
	 Else// Caso esteja ja Cadastrado e  Cancelamento ou Precificacao

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Caso Exista e esteja Solicitando um cancelado            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		lVeriSi := .F.        
		If cTipoi == "C"      // Caso Cancelamento.
			
         If !lEntrVia .AND. !cNomeFuncao $ "KEXA030A"      // O envelope esta entrado pelo Envelope MV_ENTRVIA
			   VEnvDup()
			EndIf
			
			DbSelectArea("PA1")
			DbSetOrder(1)
			DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)

			If !cNomeFuncao $ "KEXA030A"
						
				If PA1->PA1_FLGSTA == "C"
					MsgAlert(OemtoAnsi(STR0034))
					Return(.F.)
				ElseIf PA1->PA1_FLGSTA == "A"
	           	//#DEFINE STR0199 "Envelope esta com Status de Faltante para utilizar"
	          	//#DEFINE STR0200 "o mesmo e necessario retira-lo de Envelopes Faltantes"
					MsgAlert(OemtoAnsi(STR0198)+chr(13)+OemtoAnsi(STR0199))
					Return(.F.)
				ElseIf PA1->PA1_FLGSTA == "F"
					MsgAlert(OemtoAnsi(STR0159))  //"Este envelope nao pode ser cancelado, porque ja foi faturado."
					Return(.F.)
				ElseIf PA1->PA1_FLGSTA$"E/U/O/I/N/T/D/Q"
	            //#DEFINE STR0201 "Este envelope nao pode ser cancelado...Status Atual "
					MsgAlert(OemtoAnsi(STR0200)+PA1->PA1_FLGSTA)
					Return(.F.)
				ElseIf PA1->PA1_FLGSTA == "P"
					DbSelectArea("PA2")
					DbSetOrder(1)
					If DbSeek(xFilial("PA2") + PA1->PA1_ENVELO + PA1->PA1_CODCLI + PA1->PA1_LOJA)
						If PA2->PA2_QUANT > 0 .AND. !cNomeFuncao $ ("KEXA160|KEXA161") .AND. !cNomeFuncao $ "KEXA030A"
							MsgAlert(OemtoAnsi(STR0036))
							Return(.F.)
						EndIf
					EndIf
				ElseIf cNomeFuncao $ ("KEXA160|KEXA161")
					If PA1->PA1_FLGSTA == "R"
						MSgAlert(OemtoAnsi(STR0083))
						cEnvelope := Space(10)
						oEnvelope:Refresh()
						SetFocus(oEnvelope:hWnd)
						Return(.F.)
					EndIf
				EndIf
			
			Else
				//Acerto para permitir estornar a precificacao somente para envelopes que
				//foram precificados pela propria rotina de guia para terceiros - KEXA030
				DbSelectArea("PA5")
				DbSetOrder(1)
				If DbSeek(xFilial("PA5")+cEnvelope+cCodCli+cLoja)
					While 	!PA5->(Eof()) .AND. PA5->PA5_FILIAL == xFilial("PA5") .AND. ;
							PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == cEnvelope + cCodCli + cLoja
                  
                  		DbSkip()
               		End
              		DbSkip(-1)
               	
	      			If PA5->PA5_STATUS == "F"
						MsgAlert(OemtoAnsi(STR0160)) //"Este envelope nao pode ser cancelado, porque ja foi faturado."
						Return(.F.)
	      			ElseIf PA5->PA5_STATUS $ "E/N"
	      				While !PA5->(Eof()) .AND. PA5->PA5_STATUS $ "E/N" .AND. PA5->PA5_FILIAL == xFilial("PA5") .AND. ;
		      				PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == cEnvelope+cCodCli+cLoja
		      			   DbSkip(-1)
		      			End   
	      				If 	PA5->PA5_STATUS <> "P" .AND. PA5->PA5_FILIAL == xFilial("PA5") .AND. ;
							PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == cEnvelope+cCodCli+cLoja
							
							MsgAlert(OemtoAnsi(STR0235))	//"Nao e possivel estornar um envelope que nao foi precificado"
							Return(.F.)
						
						Else

							While 	!PA5->(Eof()) .AND. PA5->PA5_FILIAL == xFilial("PA5") .AND. ;
									PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == cEnvelope+cCodCli+cLoja .AND. !BOF()
							   
								If PA5->PA5_STATUS == "E"
									_lOK := .T.
									Exit
								EndIf
								
								DbSkip(-1)
						
							End
							If !_lOk
								MsgAlert(OemtoAnsi(STR0236))	//"Nao e possivel estornar um envelope que nao foi precificado"							
								Return(.F.)
							EndIf	
	      				EndIf
	      			EndIf
				EndIf
			EndIf
			lEncCan   := .T.
		Else

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³Caso Exista e esteja Precificando/Captando(alterando)    ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			// Precificacao
         If !lEntrVia       // O envelope esta entrado pelo Envelope MV_ENTRVIA
			   VEnvDup()
			EndIf
			
			_lReaproveita := .F.			
			
			DbSelectArea("PA1")
			DbSetOrder(1)
			DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
			If PA1->PA1_FLGSTA == "C"  // Este Envelope ja esta Cancelado.
				//Modificacao para a versao 7.10 - Quando um envelope estiver cancelado e nao tiver sido incluido pela
				//captacao sera possivel reaproveita-lo diretamente na precificacao
				If cTipoI == "P"
					DbSelectArea("PA5")
					DbSetOrder(1)
					DbSeek(xFilial("PA5")+cEnvelope+cCodCli+cLoja)
					While !PA5->(Eof()) .AND. (PA5->PA5_FILIAL+PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA) == (xFilial("PA5")+cEnvelope+cCodCli+cLoja)
						//Se o envelope ja foi captado nao e possivel incluir pela precificacao
						If PA5->PA5_STATUS == "R"
						   MsgInfo(OemToAnsi(STR0239),OemToAnsi(STR0144))	
						   //"Envelope cancelado. Utilize a captacao para reaproveita-lo!" ### "Atencao!"
						   Return(.F.)
						EndIf
						PA5->(DbSkip())
					End
					//Busca o envelope para poder reaproveita-lo
					DbSelectArea("PA1")
					DbSetOrder(1)
					If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
						DbSelectArea("PA2")
						DbSetOrder(1)
						If DbSeek(xFilial("PA2")+Alltrim(PA1->PA1_ENVELO)+cCodCli+cLoja)
							While PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND. PA2->PA2_CLIENT == PA1->PA1_CODCLI  .AND. PA2->PA2_LOJA == PA1->PA1_LOJA ;
							      .AND. PA2->PA2_FILIAL == PA1->PA1_FILIAL .AND. !PA2->(Eof())
								RecLock("PA2",.F.)
								dbDelete()
								MsUnlock()
								dbSkip()
							End
						EndIf
						DbSelectArea("PA1")
						RecLock("PA1",.F.)
						dbDelete()
						MsUnlock()
						nSinal   := 0
						lEncPrec := .F.						
						cStaAnt	:= Space(1)						
						_lReaproveita := .T.
					EndIf
				Else
					MsgAlert(OemtoAnsi(STR0034))
					Return(.F.)
				EndIf
			ElseIf  PA1->PA1_FLGSTA == "A"
           	//#DEFINE STR0199 "Envelope esta com Status de Faltante para utilizar"
          	//#DEFINE STR0200 "o mesmo e necessario retira-lo de Envelopes Faltantes"
				MsgAlert(OemtoAnsi(STR0198)+chr(13)+OemtoAnsi(STR0199))
				Return(.F.)
		  ElseIf PA1->PA1_FLGSTA$"T/U/D/O/I/N/Q"
            //#DEFINE STR0202 "Este envelope nao pode ser Precificado...Status Atual "
				MsgAlert(OemtoAnsi(STR0201)+PA1->PA1_FLGSTA)
				Return(.F.)
			ElseIf	PA1->PA1_FLGSTA == "F"
				MsgAlert(OemtoAnsi(STR0160))  //"Este envelope nao pode ser precificado, porque ja foi faturado."
				Return(.F.)
			ElseIf	PA1->PA1_FLGSTA == "P"
				If	!MsgYesNo(OemToAnsi(STR0122))	// "Este Envelope ja foi Precificado. Deseja precifica-lo novamente? "
					Return(.F.)
				EndIf

				Elim_Brind()	// Elimina Brindes caso confirmado e Reprecificacao
            lPrimVez	:=	.F.
         ElseIf PA1->PA1_FLGSTA $ "E" .AND. !(cNomeFuncao $("KEXA030A"))   
				//#DEFINE STR0230 "Este envelope esta com a situacao = "
				//#DEFINE STR0231 "Somente pode ser precificado na guia de remessa !"
         	MsgAlert(STR0229+PA1->PA1_FLGSTA+CHR(13)+STR0230)
         	Return(.F.)
			Else
				lVeriSi  := .F.
			EndIf

			If !_lReaproveita
				lEncPrec  := .T.
			EndIf

         // Atraves desta variavel e possivel validar se o usuario tentou alterar o
         // numero do envelope caso a mesma esteja preenchida a alteracao do numero
         // do envelope nao e valida
			cEncPrec  := cEnvelope


		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acerta ponteiro da tabela PA2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("PA2")
DbSetOrder(1)
If DbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
	If lEncCan  .OR. lEncPrec
		lItens   := .T.
		cEnvAnt  := PA2->PA2_ENVELO
		cCliAnt  := PA2->PA2_CLIENT
		cLojAnt  := PA2->PA2_LOJA
		cFilfar  := PA2->PA2_FILIAL
	EndIf
EndIf
    
nTotal:=0

If lItens  .AND. cTipoi#"R"   // Entra Precificados e Estornados
	While !PA2->(Eof()) .AND. cEnvAnt == PA1->PA1_ENVELO .AND. cCliAnt == PA2->PA2_CLIENT .AND. cLojAnt == PA2->PA2_LOJA  ;
		.AND. PA2->PA2_FILIAL == PA1->PA1_FILIAL
		
		AADD(aCols,Array(Len(aHeader)+1))
		nLin := Len(aCols)
		aCols[nLin,Len(aHeader)+1] := .F.
		
		DbSelectArea("PA2")
		aCols[nLin,2] := PA2->PA2_PRODUT
		aCols[nLin,1] := PA2->PA2_QUANT
		aCols[nLin,3] := PA2->PA2_TIPO
		aCols[nLin,4] := PA2->PA2_MARCA
		aCols[nLin,5] := PA2->PA2_VRUNIT
		aCols[nLin,6] := ALLTRIM(STR(aCols[nLin,1] * aCols[nLin,5],11,2))
		aCols[nLin,7] := ""
		If Len(TamSX3("PA2_ROLO")) <> 0		
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
			If SB1->B1_PROD == "C" .AND. cTipoI $ "P" .AND. !cNomeFuncao $ "KEXA030A" // apenas se for precificacao
				aCols[nLin,8] := InfRolo()
			EndIf
		EndIf
				
		nTotal := nTotal + Val(aCols[nLin,6])
		
		DbSelectArea("PA2")
		Reclock("PA2",.F.)
		PA2->PA2_ITEM  := STRZERO(nLin,2)
		MsUnlock()
		
		DbSkip()
		
		cEnvAnt    :=  PA2->PA2_ENVELO
		nLin++
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica promocao para clientes com faturamento em batch³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  cNomeFuncao$("KEXA160|KEXA161") .AND. cTipoi$"RP"          // CASO NAO SEJA NEM CAPTACAO NEM PRECIFICACAO
		
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+PA1->PA1_CODCLI+PA1->PA1_LOJA)
			If Upper(Alltrim(cPromFat)) == "S" .AND. Upper(Alltrim(SA1->A1_FATBAT)) == "S"  .AND.;
				(cTipoi == "R"  .OR. cTipoi == "P")  // somente capitacao e precificacao.

					_nIt := nLin - 1
					
					oGet:ForceRefresh()
					
					If cTipoi == "P" .AND. PA1->PA1_FLGSTA == "P"
										
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Busca o preco de tabela para nao se aplicar desconto sobre ³
						//³a promocao                                                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea("SB0")
						DbSetOrder(1)
						If DbSeek(xFilial("SB0") + aCols[_nIt,2])   //Verifica se possui preco cadastrado
						
							nValUni := VERTAB(2)	// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
													// 1 - Retorna o numero da Tabela que esta sendo utilizada
													// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
													
						Else
							nValUni := 0
						EndIf	

					Else
						nValUni := aCols[_nIt,5]
					EndIf
										
					If (nValUni == 0) .AND. !LjGetPreco(OemToAnsi(STR0246),OemToAnsi(STR0247) + aCols[_nIt,2] , @nValUni, "SALARIOS",)
						Return(.F.)
					EndIf

					nTotal  := 0
					
					aRet := KEXA640(aCols[_nIt,2],aCols[_nIt,1],PA1->PA1_CODCLI,PA1->PA1_LOJA,nValUni,.T.)
					If aRet[1,1] == "D" .OR. aRet[1,1] == "V"
						aCols[_nIt,5] := aRet[1,2]
					ElseIf aRet[1,1] == "B"
						N := Len(aCols)
						AADD(aCols,Array(Len(aHeader)+1))
						nLin := Len(aCols)
						aCols[nLin,Len(aHeader)+1] := .F.
						aCols[nLin,2] := aRet[1,3]    //PA2->PA2_PRODUT
						aCols[nLin,1] := aRet[1,4]    //PA2->PA2_QUANT
						aCols[nLin,3] := Space(3)     //PA2->PA2_TIPO
						aCols[nLin,4] := Space(3)     //PA2->PA2_MARCA
						aCols[nLin,5] := aRet[1,2]   //PA2->PA2_VRUNIT
						nTotal         := aCols[nLin,1] * aCols[nLin,5]
						aCols[nLin,6] := ALLTRIM(STR(nTotal,11,2))
						aCols[nLin,7] := StrZero(_nIt,2)   //Posicao do produto que originou o brinde
						nLin := N
					EndIf
					aCols[_nIt,6] := ALLTRIM(STR(aCols[_nIt,1] * aCols[_nIt,5],11,2))
			EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Recalculo do total³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotal := 0
		For _nVl := 1 to Len(aCols)
			nTotal := nTotal + Val(aCols[_nVl,6])
		Next _nVl
		ObjectMethod(oTotal,"SetText(nTotal)")
			
	EndIf
				
		
	End
	

	
Else
	aCols := {}
	AADD(aCols,Array(Len(aHeader)+1))
	nLin         := Len(aCols)
	aCols[nLin,Len(aHeader)+1] := .F.
	aCols[1,1]  := 0
	aCols[1,2]  := Space(15)
	aCols[1,3]  := Space(3)
	aCols[1,4]  := Space(3)
	If Len(TamSX3("PA2_ROLO")) <> 0	
		aCols[1,8]  := Space(10)
	EndIf
EndIf

                    //ER1 - Anexo 1
If !lPrimVez .AND. oGet <> Nil
   AjustaoGet(@nNinicial) // Necessita da variavel nNinicial
   oGet:ForceRefresh()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao da Tela		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRespon           := Subs(cUsuario,7,13)
cCodOpe           := Subs(cUsuario,7,13)
If cNomeFuncao $ ("KEXA160|KEXA161")
	cStatus        := OemtoAnsi(STR0084)
	//lVeriSi        := .F.
Else
	If cTipoi == "R"
		cStatus     := OemtoAnsi(STR0085)
	ElseIf cTipoi == "P"
		cStatus     := OemtoAnsi(STR0084)
	Else
		cStatus     := OemtoAnsi(STR0086)
	EndIf
EndIf

If  lEncCan .OR. lEncPrec
	dDtainc    := PA1->PA1_DTAINC
	dDtaPre    := PA1->PA1_DTAPRE
	cVend      := PA1->PA1_VEND
	DbSelectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3")+PA1->PA1_VEND)
	cNomVend   := SA3->A3_NOME
	cCodCli    := PA1->PA1_CODCLI
	cTel       := PA1->PA1_TELCLI
	cNome      := PA1->PA1_NOMCLI
	cEnvelope  := PA1->PA1_ENVELO
	nSinal     := PA1->PA1_SINAL
	cStaAnt    := PA1->PA1_FLGSTA
	If lObsEnv
	    cObs       := Rtrim(PA1->PA1_OBSENV)
	EndIf
	//cCodMaq    := PA1->PA1_MAQUIN
EndIf

If cTipoi == ("R") .OR. (cTipoI == "P" .AND. !lEncPrec .AND. !lPrimVez)
	dDtainc       := dDataBase
	dDtapre       := dDataBase
	If Empty(cVend)
		// Abaixo, incluido espaco no Get para Permitir Incluir um Vendedor com ate
		// 6 caracteres, quando o MV_VENDPAD possuir um codigo de menos caracteres.
		// Kelly Christine - 02/02/01
		cVend         := GetMv("MV_VENDPAD") + Space(6-Len(GetMv("MV_VENDPAD")))
		DbSelectArea("SA3")
		DbSetOrder(1)
		DbSeek(xFilial("SA3")+cVEND)
		cNomVend      := SA3->A3_NOME
	EndIf
	lVeriPre      := .T.
	lVerif8       := .F.
	lVerida       := .F.
	lVerifi       := .T.
	lVeriNo       := .T.
	lVeriMa       := IIf(cSinal#"S",.F.,.T.)
	If !lF11
		If  cCadCli  ==   "N"
			cCodcli      := PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])		
			cLoja        := PadR(GetNewPar("MV_LOJAPAD","01"),2)
			lVeriCo      := .F.
			lVeriNo      := .T.
		Else
			If Empty(cCodCli)
    	  	   cCodcli      := PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])		
	    	   cLoja        := PadR(GetNewPar("MV_LOJAPAD","01"),2)
			EndIf
			lVeriCo    := .T.
			lVeriNo    := .T.
		EndIf
	EndIf
	If cSinal#"S" //.OR. cTipoi=="P"
		lVeriSi    := .F.
	EndIf
EndIf

If (lEncPrec .OR. lEncCan) .AND. !lPrimVez
	//   oGet:ForceRefresh()
	//oGet:Refresh()
	//oGet:oBrowse:SetFocus()
ElseIf cTipoi=="P" .AND. !lPrimVez .AND. !lEncPrec
	If Empty(cNome)
	   cCodcli      := PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])		
	   cLoja        := PadR(GetNewPar("MV_LOJAPAD","01"),2)
	   cNome        := NomeCliPad(cCodCli,cLoja)
	   cTel         := "0" + Space(TamSX3("A1_TEL")[1]-1)
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controla Acesso aos Get's da Tela                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
Contr_Tela()

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+cCodCli+cLoja)

  
Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Cancela_M º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cancela o Envelope e Permite que o usuario digite o Motivo º±±
±±º          ³ do Cancelamento                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Cancela_M()
Local  aArea   := GetArea()
Local  nReg    := Recno()
Local  oCandlg
Local  lRetTela:= .F.
Local  lMotCan := .F. 

//Set Key VK_F11 to ConfMot()
//Set Key VK_F12 to ConfMot()
@ 173,111 To 340,407 Dialog oCandlg Title OemToAnsi(OemtoAnsi(STR0021))
@ 3,4 To 51,140 Title OemToAnsi(OemtoAnsi(STR0022))
@ 54,4 To 81,140
@ 63,10 Say OemtoAnsi(STR0023)Size 16,8
@ 13,9 Get mObs Size 123,32 MEMO Object oMemo
@ 62,34 Get cCodMot Size 15,10 F3 "K1"
@ 61,63 BmpButton Type 1 Action  (IIF(ConfMot(),(lMotCan:=.T.,lRetTela:=.T.,Close(oCandlg)),))
@ 60,101 BmpButton Type 2 Action (lMotCan:=.F.,lRetTela:=.T.,Close(oCandlg))

Activate Dialog oCandlg  CENTERED  Valid lRetTela

DbSelectArea("PA1")
DbSetOrder(1)
RestArea(aArea)
Dbgoto(nReg)

Return(lMotCan)
  



Static Function ConfMot()

If Empty(cCodMot) .OR. Empty(mObs)
	MsgAlert(OemtoAnsi(STR0024))
	Return(.F.)
EndIf

DbSelectArea("PA1")
DbSetOrder(1)
Reclock("PA1",.F.)
Replace PA1_CODMOT  With cCodMot
MSMM(,45,,mObs,1,4,.T.,"PA1","PA1_OBS")
MsUnlock()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TeclaF7  º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³  FUNCAO DE ATALHO DA TECLA F10.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TeclaF7()
Local ni:=0

//If lPF7
//	Return
//EndIf

If Len(aEnvelope) == 0
	MsgAlert(OemtoAnsi(STR0086))
Else
   TelaEnv() 
EndIf

lPF7 := .F.

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TeclaF8  º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ FUNCAO DE ATALHO DA TECLA F8.                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TeclaF8()

If cDatCap#"S"
	lVeriDa  := .T.
EndIf
lVerif8     := .T.
SetFocus(oDataInc:hWnd)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TeclaF9  º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³  FUNCAO DE ATALHO DA TECLA F9.                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TeclaF9()

SetFocus(oCliente:hWnd)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TeclaF10 º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³  FUNCAO DE ATALHO DA TECLA F10.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TeclaF10()

oGet:oBrowse:SetFocus()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TeclaF11 º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³  FUNCAO DE ATALHO DA TECLA F11.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TeclaF11()
Local lEnctAcols := .F.
Local _nY
Local nI
AntcCodCli   := cCodCli   // Gravo o conteudo da tela.
AntcLoja     := cLoja
AntcTel      := cTel
AntcNome     := cNome


lF11         := .T.
cRetVar      := ReadVar()

If !Valtela()
	Return()
EndIf

If Subs(cretVar,1,6) == "M->PA2" .OR. Alltrim(UPPER(cretVar)) == "M->TOTAL"
	Return()
EndIf

If cTipoI == "C"
	//Registra()
	Return
EndIf

For  nI :=1  to  Len(aCols)      
     If aCols[nI,Len(aHeader)+1] == .F. // Verifico se existe pelo menos 
        lEnctAcols:=.T.                   // um acols que nao esteja deletado
     EndIf   
Next nI

// Caso tecle F11 e tenha itens efetuo similar ao F12 e nao gero a matriz ou gero a matriz se estiver ativo o _lMudaF11
If (Len(aCols) == 1 .AND. Empty(aCols[1,2]) .AND. cTipoI <> "P") .OR. !lEnctAcols .OR. _lMudaF11

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Informa a observacao da captacao do envelope.   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lObsEnv .AND. cTipoi <> "C"
      KObsEnv()
   EndIf

	AADD(aEnvelope,{strzero(val(cEnvelope),10),dDtaInc,dDtaPre,cRespon,cVend,cCodCli,cNome,cTel,nSinal,cLoja,If(lObsEnv,cObs,"")})

	//Se alterou a funcionalidade do F11 adiciona os itens na matriz aItens	
   If _lMudaF11	
   	For _nY := 1 to Len(aCols)
   		If aCols[_nY,Len(aHeader)+1] == .F. .AND. !Empty(aCols[_nY,2])
            //acols := {quantidade,produto,tipo,marca,valor unitario,total,brinde}
		   	AADD(aItens,{strzero(val(cEnvelope),10),cCodCli,cLoja,aCols[_nY,1],aCols[_nY,2],aCols[_nY,3],aCols[_nY,4],aCols[_nY,5],aCols[_nY,6],aCols[_nY,7]})
		   EndIf
	   Next _nY
		aCols := {}
		AADD(aCols,Array(Len(aHeader)+1))
		nLin         := Len(aCols)
		aCols[nLin,Len(aHeader)+1] := .F.
		aCols[1,1]  := 0
		aCols[1,2]  := Space(15)
		aCols[1,3]  := Space(3)
		aCols[1,4]  := Space(3)
		If Len(TamSX3("PA2_ROLO")) <> 0		
			aCols[1,8]  := Space(10)
		EndIf		
		N            := Len(aCols)
		oGet:ForceRefresh()		
   EndIf
   
	cEnvelope := Space(10)
	nSinal    := 0
   nPago         := 0 // Limpa variavel para calculo do _nVTotPg - calculo de troco para ticket
	SetFocus(oEnvelope:hWnd)
Else
	If Registra()
		SetFocus(oEnvelope:hWnd)
	EndIf	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TeclaF12 º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Esta funcao finaliza a Venda.                              º±±
±±º          ³ Nada mais e que uma tecla de atalho para o registra        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TeclaF12()


Local   ni   := 0

lF11         := .F.
lF12         := .T.
cRetVar      := ReadVar()

If !Valtela()
	Return()
EndIf

If Subs(cretVar,1,6) == "M->PA2" .OR. Alltrim(UPPER(cretVar)) == "M->TOTAL"
	Return()
EndIf

If Len(aEnvelope)<> 0
	If !Empty(cEnvelope)
		For nI:=1 to Len(aEnvelope)
         // Apenas seguranca para garantir que nao existam envelopes duplicados.
			If Alltrim(aEnvelope[nI,1]) == Alltrim(cEnvelope) .AND. aEnvelope[nI,6] == cCodCli .AND. aEnvelope[nI,10] == cLoja
				MsgAlert(OemtoAnsi(STR0105)+ Alltrim(cEnvelope) + OemtoAnsi(STR0106))
				cEnvelope := Space(10)  
				oEnvelope:Refresh()
				Return(.F.)
			EndIf
		Next nI
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Envelope.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Registra()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KObsEnv   º Autor ³ Vanderlei Piasse   º Data ³  22/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Abre uma janela para digitacao da observacao na captacao   º±±
±±º          ³ do envelope e caso o parametro MV_KOBSENV = .T.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabio Fonga-³19.07.05³083660³Declaraçao Variavel Local para Observação ³±±
±±³ro          ³        ³      ³da Captacao do envelope.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


/*/
Static Function KObsEnv()

Local _oObs
Local _oObsEnv

If (cTipoi == "R" .OR. (cTipoi == "P" .AND. !lEncPrec))
   cObs := ""
EndIf

@ 268,277 To 391,800 Dialog _oObsEnv Title OemToAnsi(STR0249) // Observacao na captacao do envelope.
@ 2,3 To 45,260 Title OemToAnsi(STR0022)
_oObs:= TMultiGet():New(  8, 10, {|u|If(Pcount()>0,cObs:=u,cObs) },;
       _oObsEnv, 245, 030, NIL, .F.,;
       NIL, NIL, NIL, .T.,;
       NIL, .F., {||.T.}, .F.,;
       .F., NIL, NIL,;
       NIL, .F., NIL, NIL)

@ 48,004 SAY OemToAnsi(STR0250) // (Limite máximo de 100 caracteres)
@ 48,230 BmpButton Type 1 Action (If(ValidaObs(),Close(_oObsEnv),))

Activate Dialog _oObsEnv CENTERED

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidaObs º Autor ³ Vanderlei Piasse   º Data ³  19/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o numero de caracteres digitados na observacao da   º±±
±±º          ³ captacao do envelope.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidaObs()

Local lRet := .T.

If Len(cObs) > 100
   lRet := If(MsgYesNo(OemToAnsi(STR0251)),.T.,.F.) //O limite máximo de 100 caracteres foi ultrapassado, Deseja gravar?
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValTela  º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a Tela de Inclusao de Envelopes                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValTela()

Local aArea := GetArea()
Local ni    := 0
Local nX    := 0
Local lEnctAcols :=.F.
Local lUsaRolo   := GetNewPar("MV_KUSAROL",.F.)
Local lObrRolo   := GetNewPar("MV_KOBROLO",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida quantidade de itens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !KDVerItens()
	Return(.F.)
EndIf	

cEnvelope := STRZero(Val(cEnvelope),10)                      

If cTipoI <> "C" .AND. !VerExist(cEnvelope,cCodCli,cLoja)

	//Verifica se pode precificar um envelope que nao existe pelo parametro MV_OBRCAPT
	If cTipoI == "P" .AND. GetNewPar("MV_OBRCAPT",.F.) .AND. lEntrVia
		MsgAlert(OemToAnsi(STR0236)+CHR(13)+OemToAnsi(STR0237),OemToAnsi(STR0144))
		//"Nao e permitido incluir envelope diretamente pela precificacao." ### "Utilize a captacao." ### "Atencao!"
		Return(.F.)		
	EndIf

	//Nao grava o envelope se o parametro MV_KDUPENV nao permitir incluir envelope que ja existam no sistema
	If !KDupEnv(cEnvelope) .AND. ( lEntrVia .OR. (!lEntrVia .AND. cTipoi <> "P") )
	   MsgInfo(OemToAnsi(STR0238),OemToAnsi(STR0144))	
	   //"O envelope "+cEnvelope+" ja existe. Nao e possivel incluir envelopes com mesmo numero." ### "Atencao!"
	   Return(.F.)
	EndIf
		
	//BelColor
	If !VerDig(cEnvelope,cCodCli,cLoja)
		MsgBox(OemToAnsi(STR0226),OemToAnsi(STR0144))
		//"Digito Verificador Invalido!" ## "Atencao!"
		Return(.F.)
	EndIf
	
	//BelColor
	If !EnvGer(cEnvelope,cCodCli,cLoja)
		MsgBox(OemToAnsi(STR0227)+CHR(13)+OemtoAnsi(STR0228),OemToAnsi(STR0144))
		//"Este Envelope nao foi gerado para o cliente." ### "Nao podera ser incluido!" ### "Atencao!"
		Return(.F.)
	EndIf
EndIf

If cTipoI <> "C"
	If !Empty(cEncPrec) 
		If Alltrim(cEncPrec) <> Alltrim(cEnvelope)
		   //"O envelope "  ###  " ja foi registrado"
			MsgAlert(OemToAnsi(STR0105)+cEnvelope+OemtoAnsi(STR0106)) 
			RestArea(aArea)
			Return(.F.)
		EndIf
	Else
		DbSelectArea("PA1")
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja) .AND. cTipoi == "R"
		   //"O envelope "  ###  " ja foi registrado"
			MsgAlert(OemToAnsi(STR0107)+cEnvelope+OemtoAnsi(STR0108)) 
			RestArea(aArea)
			Return(.F.)	
		EndIf
	EndIf
EndIf

If Val(cEnvelope) <= 0
   //"Numero do Envelope Invalido!"
	MsgAlert(OemToAnsi(STR0195)) 
	RestArea(aArea)
	Return(.F.)
EndIf

// Controla alteracao do Numero do Envelope 
// No caso  em que o usuario esta editando
// um envelope.(Precificando/Registrando etenta
// alterando o conteudo deste envelope

If cEncPrec#"" .AND. cEncPrec#cEnvelope
   //"Este envelope ja esta registrado portando nao pode ter o numero alterado"))
   cEnvelope:=cEncPrec
	MsgAlert(OemToAnsi(STR0197))        
   SetFocus(oEnvelope:hWnd)
  	RestArea(aArea) 
  	Return(.F.)
EndIf                                    

DbSelectArea("SA1")
DbSetOrder(1)
If !DbSeek(xFilial("SA1")+cCodCli+cLoja)
	MsgAlert (OemtoAnsi(STR0156))
	RestArea(aArea)
	Return(.F.)
EndIf

// ER3
DbSelectArea("SA3")
DbSetOrder(1)
If !DbSeek(xFilial("SA3")+cVend)
   //  #DEFINE STR0190 "Vendedor nao Cadastrado..."
	MsgAlert (OemtoAnsi(STR0189))
	RestArea(aArea)
	Return(.F.)
EndIf	                
	
If Empty(dDtainc)
	MsgAlert (OemtoAnsi(STR0025))
	Return(.F.)
EndIf

If Empty(dDtapre)
	MsgAlert (OemtoAnsi(STR0026))
	Return(.F.)
Else
	If DTOS(dDtaPre) < DTOS(dDtainc)
		MsgAlert (OemtoAnsi(STR0027))
		Return(.F.)
	EndIf
EndIf

If cTipoI == "R" .AND. BloqueiaSinal()   // captacao
  	SetFocus(oValSinal:hWnd)
   Return(.F.)
EndIf

If Empty(cVend)
	MsgAlert (OemtoAnsi(STR0028))
	Return(.F.)
ElseIf Empty(cCodCli)
	MsgAlert (OemtoAnsi(STR0161))
	Return(.F.)
ElseIf Empty(cLoja)
	MsgAlert (OemtoAnsi(STR0162))
	Return(.F.)
ElseIf Empty(cNome)
	MsgAlert (OemtoAnsi(STR0029))
	Return(.F.)
ElseIf Empty(cTel)
	MsgAlert (OemtoAnsi(STR0031))
	Return(.F.)
ElseIf Empty(cEnvelope)
	MsgAlert (OemtoAnsi(STR0042))
	Return(.F.)
ElseIf nSinal < 0
	MsgAlert (OemtoAnsi(STR0032))
	Return(.F.)
EndIf

If cNomeFuncao $ ("KEXA160|KEXA161")
	
	If len(aCols)=0                  // Caso acols Esteja Vazio
		MsgAlert (OemtoAnsi(STR0033))
		Return(.F.)
   EndIf
 
	
	// Verifica se todos os campos obrigatorios foram preenchidos
	// 1-Qtde / 2-Produto 
	lTela:=.T.                       
   lEnctAcols:=.F.
	For  nI :=1  to  Len(aCols)      
		If (Empty(aCols[nI,1]) .OR. Empty(aCols[nI,2])) .AND.;
			aCols[nI,Len(aHeader)+1] == .F. 
			lTela:=.F.
		EndIf
      If aCols[nI,Len(aHeader)+1] == .F. // Verifico se existe pelo menos 
         lEnctAcols:=.T.                   // um acols que nao esteja deletado
      EndIf   
	Next nI
	              
	
	If !lTela  .OR. !lEnctAcols
		MsgAlert (OemtoAnsi(STR0033))
		Return(.F.)
	EndIf
	
	
EndIf

If cTipoI == "R"

	lTela:=.T.                       
	If Len(aCols) <> 0
		For  nX :=1  to  Len(aCols)      
			//Verifica se existem itens com quantidade mais sem produto ou
			//com produto mais sem quantidade
			// 1-Qtde / 2-Produto 
			If aCols[nX,Len(aHeader)+1] == .F. .AND. ;
				((!Empty(aCols[nX,1]) .AND. Empty(aCols[nX,2])) .OR.;
				(!Empty(aCols[nX,2]) .AND. Empty(aCols[nX,1])))
				lTela:=.F.
			EndIf
		Next nX
	
		If !lTela
			MsgAlert (OemtoAnsi(STR0196))		//"Faltam informacoes sobre produto ou quantidade!"
			aCols[n,Len(aHeader)+1] := .T.
			Return(.F.)
		EndIf
   EndIf
   
EndIf

If cTipoI == "P"

   //	 #DEFINE STR0210 "Envelope nao pode ser precificado com valor 0 (Zero)"
	If nTotal <= 0
		MsgAlert (OemtoAnsi(STR0209))
		Return(.F.)
	EndIf
	
	If Empty(cCodOpe)
		MsgAlert (OemtoAnsi(STR0074))
		Return(.F.)
	EndIf
	
	If Empty(cCodMaq)
		MsgAlert (OemtoAnsi(STR0075))
		Return(.F.)
	EndIf
	
	DbSelectArea("PB8")
	DbSetOrder(2)
	DbGotop()
	DbSeek(xFilial("PB8")+cCodMaq+DTOS(dDataBase),.F.)
	
	If cTipoi == "P" .AND. (DTOS(PB8->PB8_DATA) <> DTOS(dDataBase) .OR. PB8->PB8_NUMMAQ <> cCodMaq)
		MsgAlert (OemtoAnsi(STR0076))
		Return(.F.)
	EndIf

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se eh obrigatorio o preenchimento do campo de rolo para os itens ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If !(cNomeFuncao $ ("KEXA030A")) .AND. lUsaRolo .AND. lObrRolo
    	lTela:=.T.                       
      If LEN(aCols) <> 0
		   FOR nX :=1  TO LEN(aCols)
		       // Nao considera itens excluidos
		       If aCols[nX][LEN(aHeader)+1]
		          LOOP
		       EndIf                           
		       // Procura o Produto no SB1 para verificar o tipo de servico
		       If SB1->(DbSeek( xFilial("SB1") + aCols[nX][ASCAN(aHeader,{|x| "PA2_PRODUT" $ x[2]})] ))
		          If SB1->B1_PROD == "C" .AND. Len(TamSX3("PA2_ROLO")) <> 0
		             If EMPTY(aCols[nX][ASCAN(aHeader,{|x| "PA2_ROLO" $ x[2]})])
		                lTela := .F.
		                EXIT
		             EndIf
		          EndIf
		       EndIf
		   NEXT nX
		   
		   If !lTela
            MsgAlert(STR0234) // "E obrigatorio informar qual rolo de papel esta sendo utilizado"
            Return(.F.)
         EndIf
      EndIf
   EndIf
EndIf


If lF11 .AND. Len(aCols) == 1 .AND. Empty(aCols[1,2]) .AND. cTipoI <> "P"
	If Empty(cEnvelope)
		MsgAlert(OemtoAnsi(STR0042))
		Return(.F.)
	EndIf

	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
		   // Neste caso nao existe produto digitado
		   // Esta Rotina estava Reaproveitando os envelopes Cancelados
         // aqui
			If PA1->PA1_FLGSTA == "C"
				DbSelectArea("PA2")
				DbSetOrder(1)
				If DbSeek(xFilial("PA2")+Alltrim(PA1->PA1_ENVELO)+cCodCli+cLoja)
					While !PA2->(Eof()) .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO  .AND. PA2->PA2_CLIENT == PA1->PA1_CODCLI  .AND. PA2->PA2_LOJA == PA1->PA1_LOJA ;
					      .AND. PA2->PA2_FILIAL == PA1->PA1_FILIAL
						RecLock("PA2",.F.)
						dbDelete()
						MsUnlock()
						dbSkip()
					End
				EndIf
				DbSelectArea("PA1")
				RecLock("PA1",.F.)
				dbDelete()
				MsUnlock()
    		Else

				MsgAlert(OemtoAnsi(STR0107) + cEnvelope + OemtoAnsi(STR0108))
				Return(.F.)
	    	EndIf
	Else
		If Len(aEnvelope) > 0
			For nI:=1 to Len(aEnvelope)
				If Alltrim(aEnvelope[nI,1]) == Alltrim(cEnvelope) .AND. aEnvelope[nI,6] == cCodCli .AND. aEnvelope[nI,10] == cLoja
					MsgAlert(OemtoAnsi(STR0107) + Alltrim(cEnvelope) + OemtoAnsi(STR0108))
					Return(.F.)
				EndIf
			Next nI
		EndIf
	EndIf
Else
	If cTipoI <> "P"
		If Empty(cEnvelope) .AND. Len(aEnvelope) == 0
			MsgAlert(OemtoAnsi(STR0042))
			Return(.F.)
		EndIf
		If cTipoI == "C"
			Return(.T.)
		EndIf
		DbSelectArea("PA1")
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
			MsgAlert(OemtoAnsi(STR0107) + cEnvelope + OemtoAnsi(STR0108))
			Return(.F.)
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValEnvelopº Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a Tela de Inclusao de Envelopes                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValEnvelope()

Local ni       :=0
Local lEstorno := .T.
Local lret     := .T.  
Local nRet     := 0    //TI1469 - PAULO FELIX
//lPrimVez  := .T.
lEncPrec  := .F.
lItens    := .F.

If Empty(cEnvelope) .AND. !cNomeFuncao $ "KEXA030A"
	//  MsgAlert(OemtoAnsi(STR0042)
	Return(.T.)
EndIf

If Val(cEnvelope) <= 0
	MsgAlert(OemToAnsi(STR0196))		//"Numero do Envelope nao pode ser negativo!"
	Return(.F.)
EndIf

//nNumeric := Val(cEnvelope)
//cEnv := AllTrim(OemtoAnsi(STR(nNumeric))
cEnvelope := STRZero(Val(cEnvelope),10)

If cTipoI <> "C" .AND. !VerExist(cEnvelope,cCodCli,cLoja)

	//Verifica se pode precificar um envelope que nao existe pelo parametro MV_OBRCAPT
	If cTipoI == "P" .AND. GetNewPar("MV_OBRCAPT",.F.) .AND. lEntrVia
		MsgAlert(OemToAnsi(STR0236)+CHR(13)+OemToAnsi(STR0237),OemToAnsi(STR0144))
		//"Nao e permitido incluir envelope diretamente pela precificacao." ### "Utilize a captacao." ### "Atencao!"
		Return(.F.)		
	EndIf

	//Nao grava o envelope se o parametro MV_KDUPENV nao permitir incluir envelope que ja existam no sistema
	If !KDupEnv(cEnvelope) .AND. ( lEntrVia .OR. (!lEntrVia .AND. cTipoi <> "P") )
		MsgInfo(OemToAnsi(STR0238),OemToAnsi(STR0144))	
		//"O envelope "+cEnvelope+" ja existe. Nao e possivel incluir envelopes com mesmo numero." ### "Atencao!"
		Return(.F.)
	EndIf
	
	//BelColor
	If !VerDig(cEnvelope,cCodCli,cLoja)
		MsgBox(OemToAnsi(STR0227),OemToAnsi(STR0144))
		//"Digito Verificador Invalido!" ## "Atencao!"
		Return(.F.)
	EndIf
	
	//BelColor
	If !EnvGer(cEnvelope,cCodCli,cLoja)
		MsgBox(OemToAnsi(STR0228)+CHR(13)+OemtoAnsi(STR0229),OemToAnsi(STR0144))
		//"Este Envelope nao foi gerado para o cliente." ### "Nao podera ser incluido!" ### "Atencao!"
		Return(.F.)
	EndIf
EndIf

If cTipoI == "R"
	// TI1469 - PAULO FELIX
	// Verifica se o envelope existe no array aEnvelope
	If LEN(aEnvelope) > 0
		If aScan(aEnvelope, { |x| ALLTRIM(x[1]) == ALLTRIM(cEnvelope)}) <> 0 .AND. ;
			aScan(aEnvelope, { |x| ALLTRIM(x[6]) == ALLTRIM(cCodCli)}) <> 0   .AND. ;
			aScan(aEnvelope, { |x| ALLTRIM(x[10]) == ALLTRIM(cLoja)}) <> 0
			MsgBox(OemtoAnsi(STR0107) + ALLTRIM(cEnvelope) + OemtoAnsi(STR0108), OemtoAnsi(STR0114), "ALERT")
			Return(.F.)
		EndIf
	EndIf
	
	//   If SUBS(cSeqLoja,1,1) <> "R" .AND. !Empty(SUBS(cSeqLoja,1,1)) // .AND. !cNomeFuncao $ "KEXA030A"
	//      MsgAlert(OemtoAnsi(STR0106)
	//      Return(.F.)
	//   EndIf
EndIf

If cTipoi $ ("C,P")
	DbSelectArea("PA1")
	DbSetOrder(1)
	If !DbSeek(xFilial("PA1")+cEnvelope)  .AND. cTipoI == "C"
		MsgAlert(OemtoAnsi(STR0035))
		Return(.F.)
	EndIf
	cNumEnvi  := cEnvelope
	lPrimVez  := .F.
	lRet      := IniTela()  
   
   // ER7 
//   lVeriSi  := IIf(cSinal#"S",.F.,.T.)   // Controla Sinal
//   lVeriMa  := IIf(cSinal#"S",.F.,.T.)   // Controla Sinal
   Contr_Tela()
Else
	If Empty(cEnvelope)
		MsgAlert(OemtoAnsi(STR0042))
		Return(.F.)
	EndIf

	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
		   // Esta Rotina estava Reaproveitando os envelopes Cancelados
         // aqui
		If PA1->PA1_FLGSTA == "C"
			DbSelectArea("PA2")
			DbSetOrder(1)
			If DbSeek(xFilial("PA2")+Alltrim(PA1->PA1_ENVELO)+cCodCli+cLoja)
				While !PA2->(Eof()) .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND. PA2->PA2_CLIENT == PA1->PA1_CODCLI  .AND. PA2->PA2_LOJA == PA1->PA1_LOJA ;
					      .AND. PA2->PA2_FILIAL == PA1->PA1_FILIAL
					RecLock("PA2",.F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				End
			EndIf
			DbSelectArea("PA1")
			RecLock("PA1",.F.)
			dbDelete()
			MsUnlock()
			IniTela()
		Else

			MsgAlert(OemtoAnsi(STR0107) + cEnvelope + OemtoAnsi(STR0108))
			Return(.F.)
		EndIf
	ElseIf Len(aEnvelope) > 0
		For nI:=1 to Len(aEnvelope)
			If aEnvelope[nI,1] == cEnvelope .AND. aEnvelope[nI,6] == cCodCli .AND. aEnvelope[nI,10] == cLoja
				MsgAlert(OemtoAnsi(STR0107) + Alltrim(cEnvelope) + OemtoAnsi(STR0108))
				Return(.F.)
			EndIf
		Next nI
		IniTela()
	ElseIf cTipoI#"R"
		IniTela()

      // ER7 
//      lVeriSi  := IIf(cSinal#"S",.F.,.T.)   // Controla Sinal
//      lVeriMa  := IIf(cSinal#"S",.F.,.T.)   // Controla Sinal
      Contr_Tela()
	EndIf
EndIf

If lRet
   ObjectMethod(oTotal,"SetText(nTotal)")
EndIf

Return(lret)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidNome º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o Nome do Vendedor                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidNome()
	
If cCodCli == PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1]) .AND. Empty(cNome) .AND. !lF11
	cNome := NomeCliPad(cCodCli,cLoja)
	oNome:Refresh()
EndIf

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidVend º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o Nome do Vendedor                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidVend()

DbSelectArea("SA3")
DbSetOrder(1)
If !DbSeek(xFilial("SA3")+cVend)
	Return(.F.)
Else
	cNomVend := SA3->A3_NOME
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NomeCli   º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza o nome do Cliente na tela de entrada de envelopes º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NomeCli(cCodCli)

Local lRet2 := .T. 

/*
If cCodCli == PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])
   lVeriSi  := .F.                        // Controla Sinal
   lVeriMa  := .F.                        // Controla Sinal
Else
   lVeriSi  := IIf(cSinal#"S",.F.,.T.)   // Controla Sinal
   lVeriMa  := IIf(cSinal#"S",.F.,.T.)   // Controla Sinal
EndIf
*/

If SA1->A1_COD+SA1->A1_LOJA == cCodCli+cLoja  .AND. !lF11
	cNome:=SA1->A1_NOME
	oNome:Refresh() 
	If cCodCli == PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1]) .AND. !lF11
		If Empty(cTel)
			cTel  := "0" + Space(TamSX3("A1_TEL")[1]-1)
			oTelefone:Refresh()
		EndIf	
	ElseIf !Empty(SA1->A1_TEL)
		cTel  := SA1->A1_TEL
		oTelefone:Refresh()
	EndIf
Else
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+cCodCli)   
		If !lF11
			cLoja := SA1->A1_LOJA
			oLoja:Refresh()
			cNome := SA1->A1_NOME
			oNome:Refresh()
		EndIf
		If cCodCli == PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1]) .AND. !lF11
			If Empty(cTel)
				cTel  := "0"  + Space(TamSX3("A1_TEL")[1]-1)
				oTelefone:Refresh()
			EndIf	
		Else
			If !Empty(SA1->A1_TEL)  
				If !lF11
					cTel  := SA1->A1_TEL
					oTelefone:Refresh()
				EndIf
			Else
				If !lF11
				   If Empty(cTel) 
						cTel  := "0"  + Space(TamSX3("A1_TEL")[1]-1)
						oTelefone:Refresh()
					EndIf
				EndIf
			EndIf
		EndIf
//		SetFocus(oTelefone:hWnd)
	Else
		MsgAlert(OemtoAnsi(STR0157))
		Return(.F.)
	EndIf
EndIf

If lF11
	cCodCli   := AntcCodCli   // Gravo o conteudo da tela.
	cLoja     := AntcLoja
	cTel      := AntcTel
	cNome     := AntcNome
	oNome:Refresh()
	oLoja:Refresh()
	oTelefone:Refresh()
	lF11      :=.F.
EndIf

If Empty(cCodCli)
	MsgAlert(OemtoAnsi(STR0157))
	Return(.F.)
EndIf

If cTipoi == "P" .AND. !Empty(cEnvelope)
	lRet2:=ValEnvelope()
	Return(lRet2)
EndIf

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DataPrev  º Autor ³ Ronaldo Ricardo    º Data ³  27/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida data prevista													  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DataPrev(Ctp)

If cTp == "R"
	If (dDtaPre >= dDtainc) .AND. NaoVazio()
		Return(.T.)
	Else
		MsgAlert (OemtoAnsi(STR0027))
		Return(.F.)
	EndIf
ElseIf cTp == "P"
	If (dDtaPre >= dDtainc)
		Return(.T.)
	Else
		MsgAlert (OemtoAnsi(STR0027))
		Return(.F.)
	EndIf
EndIf

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValMulti  º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza o nome do Cliente na tela de entrada de envelopes º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValMult()

Local ni:=0

If Empty(aCols[N,2]) .AND. aCols[N,Len(aHeader)+1] == .F.
   // #DEFINE STR0043 "O campo de Codigo do Produto e obrigatorio."
	MsgAlert(OemtoAnsi(STR0043))
	Return(.F.)
EndIf
// ErB           
// Trata Reprecificacao                     
// Durante o Processo de Reprecificacao nao pode alterar o Produto
// nem deletar o mesmo.
If cTipoi = "P" .AND. PA1->PA1_FLGSTA = "P" 
	DbSelectArea("PA2")
	DbSetOrder(1)
	If DbSeek(xFilial("PA2") + cEnvelope + cCodCli + cLoja + STRZERO(n,2))
      If aCols[N,Len(aHeader)+1]  // Item foi deletado
         aCols[N,Len(aHeader)+1]:=.F.
         oGet:oBrowse:Refresh()
         //#DEFINE STR0191 "Durante o Processo de Reprecificacao nao pode haver exclusao de itens"
         MsgInfo(OemtoAnsi(STR0190))
         Return(.F.)       
       EndIf
   
      If aCols[N,2]#PA2->PA2_PRODUT  
         aCols[N,2]:=PA2->PA2_PRODUT
         //#DEFINE STR0192 "O Codigo do Produto nao pode ser alterada durante o processo de Reprecificacao"
         MsgInfo(OemtoAnsi(STR0191))
         Return(.F.)
      EndIf   
   EndIf        
EndIf

// Posiciona SB1/SBO
// ER1
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+aCols[N,2])
		
DbSelectArea("SB0")
DbSetOrder(1)
DbSeek(xFilial("SB0")+aCols[N,2])

For	nI := 1 To Len(aCols)
	If aCols[N,Len(aHeader)+1] == .F.
		aCols[nI,6]	:= ALLTRIM(STR(aCols[nI,1]*aCols[nI,5],11,2)) // Recalcula o Total por Produto
	EndIf
Next nI

nTotal := 0
For nI := 1  to Len(aCols)
	If !Empty(aCols[nI,6]) .AND. aCols[nI,Len(aHeader)+1] == .F.
		nTotal  := nTotal + Val(aCols[nI,6])
	EndIf
Next nI

oGet:nMax:=Len(aCols)+1
ObjectMethod(oTotal,"SetText(nTotal)")

Return(.T.)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATUFINAN  º Autor ³ CLEBER DE L. SOUZA º Data ³  03/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Atualiza o total da divisao do sinal entre as formas de     º±±
±±º          ³ pagamento.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ATUFINAN()

Local   nParc      := 0											// Numero de parcelas											
Local   cNatureza  := ""										// Natureza
Local   nValorTx   := 0											// Valor da Taxa
Local   ni         := 0											// Contador de Loop
Local   nDecs	   := 0											// Decimais
Local   nRndMoed1  := MsDecimais(1)								// Moeda
Local   nTaxaMoeda := 1											// Taxa
Local   lCxEstrang := .F.										// Cotacao extrangeira
Local   nMoedaBco  := 0											// Moeda de Banco
Local   nRndBco	   := 0											// Banco
Local   aCaixaFin  := {}										// Caixa financeiro
Local   _nRecnoSE1              								// Recno do Se1
Local   nTamSAE	   := TamSx3("AE_COD")[1]						// Tamanho do campo
Local   nDiasSae   := 0											// Dias para virada

If ALLTRIM(cIMFISC) == "A"  .AND. LEN(ACOLS)#0  // Utiliza Impressora Fiscal
	cNumOrca:=SL1->L1_NUM
Else
	cNumOrca:=GetSx8Num("SE1","E1_NUM")
	ConfirmSx8()
EndIf

For nI :=1 to Len(aFormas)

    If cPaisLoc <> "BRA"			//Chile e Mexico
	   lCxEstrang := .F.			
	   If aFormas[nI][11] > 1
   		  lCxEstrang := .T.
	      VerifCaixa(aFormas[nI][11],xNumCaixa())
	   EndIf
   	   nDecs := MsDecimais(aFormas[nI][11])	
    EndIf   
	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posicionando no SA1, porque estava perdendo a posicao.  (Fongaro-18/02/2003) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+cCodCli+cLoja)

	DbSelectArea( "SX5" )
	DbSeek( xFilial("SX5")+"24"+PADR(alltrim(aFormas[nI,3]),6))
	cNatureza := If(Empty(SX5->X5_DESCRI),GetMV("MV_NATSIN"),SX5->X5_DESCRI)
  
	DbSelectArea("SE1")
	Reclock("SE1",.T.)
	SE1->E1_FILIAL   := xFilial("SE1")
	SE1->E1_PREFIXO  := cPrefEnv
	SE1->E1_SERIE    := cPrefEnv
	SE1->E1_NUM      := cNumOrca
	
	nValorTx:=0
	
	If alltrim(aFormas[nI,3]) $ "CC|CD|VA|CO"
		DbSelectArea("SAE")                               // Grava em Aberto - Calcula a Taxa Financeira
		DbSetOrder(1)                                     // CC,VA,CO
		DbSeek(xFilial("SAE")+SUBSTR(aFormas[nI,4],1,3))
		nValorTx := iif(SAE->AE_TAXA > 0,aFormas[nI,2]*SAE->AE_TAXA/100,0)
		SE1->E1_NOMCLI    	:= SAE->AE_DESC
		SE1->E1_CLIENTE     	:= SAE->AE_COD  
		SE1->E1_LOJA			:=	"01"		
		If cPaisLoc <> "BRA"			//Chile e Mexico
			SE1->E1_VALOR       	:= Round(aFormas[nI,2]-nValorTx,nDecs)
			SE1->E1_SALDO      	:= Round(aFormas[nI,2]-nValorTx,nDecs)
		Else			//Brasil
			SE1->E1_VALOR       	:= aFormas[nI,2]-nValorTx
			SE1->E1_SALDO      	:= aFormas[nI,2]-nValorTx			
		EndIf
	elseIF alltrim(aFormas[nI,3]) == GetMv("MV_SIMB1")   // Grava Baixado
		SE1->E1_NOMCLI    	:=	SA1->A1_NREDUZ          
		SE1->E1_CLIENTE     	:=	SA1->A1_COD 
		SE1->E1_LOJA			:=	SA1->A1_LOJA	
		If cPaisLoc <> "BRA"			//Chile e Mexico
			SE1->E1_VALOR       	:=	Round(aFormas[nI][2],nDecs)
		Else			//Brasil
			SE1->E1_VALOR       	:= aFormas[nI,2]
		EndIf
		SE1->E1_SALDO       	:= 0
		SE1->E1_BAIXA       	:= dDataBase
	else
		SE1->E1_NOMCLI    	:=	SA1->A1_NREDUZ
		SE1->E1_CLIENTE     	:=	SA1->A1_COD
		SE1->E1_LOJA			:=	SA1->A1_LOJA	
		If cPaisLoc <> "BRA"			//Chile e Mexico
			SE1->E1_VALOR  	   :=	Round(aFormas[nI][2],nDecs)	
			SE1->E1_SALDO     	:=	Round(aFormas[nI][2],nDecs)
		Else		//Brasil
			SE1->E1_VALOR  	   :=	aFormas[nI,2]
			SE1->E1_SALDO     	:=	aFormas[nI,2]
		EndIf
	EndIf

	If cPaisLoc <> "BRA"			//Chile e Mexico
		SE1->E1_VLRREAL := Round(aFormas[nI][2],nDecs) 
		SE1->E1_VLCRUZ  := Round(xMoeda(aFormas[nI][2],aFormas[nI][11],1,SE1->E1_EMISSAO,nRndMoed1+1,If(nMoedaCor == aFormas[nI][11],nTaxaMoeda,0)),nRndMoed1)
		SE1->E1_MOEDA   := aFormas[nI,11]		
	Else			//Brasil
      SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
		SE1->E1_VLRREAL  := aFormas[nI,2]
		SE1->E1_MOEDA    := 1		
	EndIf

   SE1->E1_VALLIQ      := SE1->E1_VALOR
	SE1->E1_STATUS      :=Iif(SE1->E1_SALDO>0.01,"A","B") 
	
	If alltrim(aFormas[nI,3]) <> GetMv("MV_SIMB1")   // Grava Baixado
      nParc := nParc + 1
		SE1->E1_PARCELA     := IIf(GetMv("MV_1DUP")=="1",STR(nParc,1),Chr(nParc+64))
	EndIf
		
	SE1->E1_PORTADO  	   := xNumCaixa()
	If !lCxEstrang
		SE1->E1_AGEDEP  := "."
	Else
		SE1->E1_AGEDEP  := GetMV("MV_SIMB"+AllTrim(Str(aFormas[nI][11])))
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja Cartao de Credito ou Debito, verifica o campo³
	//³AE_DIAS para somar a emissao ao gerar o SE1            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aFormas[nI][3] $ "CC/CD"
		DbSelectArea("SAE")
		DbSetOrder(1)	
		If DbSeek(xFilial("SAE") + Alltrim(SubStr(aFormas[nI][4],1,nTamSAE)) )
			nDiasSae := SAE->AE_DIAS
		EndIf
	EndIf
	
	SE1->E1_CONTA    	:= "."
	SE1->E1_VENCTO   	:= (aFormas[nI,1] + nDiasSae)
	SE1->E1_VENCREA  	:= DataValida((aFormas[nI,1] + nDiasSae),.T.)
	SE1->E1_EMISSAO  	:= dDataBase
	SE1->E1_EMIS1	  	:= dDataBase
	SE1->E1_TIPO     	:= aFormas[nI,3]
	SE1->E1_VENCORI  	:= aFormas[nI,1]
	SE1->E1_SITUACA  	:= "0"
	SE1->E1_ORIGEM   	:= "KEXA020"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Renicializa para zero o proximo Loop³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDiasSae := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SE1->E1_NATUREZ := cNatureza                              ³
	//³Foi retirada a alteracao acima feita em 08/01/2002 para   ³
	//³buscar a natureza pela forma de pagto informada na tabela ³
	//³24 para retornar a natureza conforme o conteudo do        ³
	//³parametro MV_NATSIN - Ronaldo                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SE1->E1_NATUREZ  	:= GetMV("MV_NATSIN")		//OemToAnsi(STR0095)
	SE1->E1_ENVELO   	:= cEnvelope
	SE1->E1_VEND1		:=	cVend
	MsUnLock()
    _nRecnoSE1          := SE1->(Recno())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza Saldo do Cliente - Kelly Christine³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//	O Saldo Pendente somente e' atualizado para Pagamentos que NAO foram feitos em Dinheiro.
	If	SE1->E1_TIPO	<>	ALLTRIM(GetMv("MV_SIMB1"))	
		AtuSldCli(SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_VALOR)
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacao do SE5 para os titulos que ja vem baixado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ALLTRIM(aFormas[nI,3]) == GetMv("MV_SIMB1")
	
		nMoedaBco := 1
   	    nRndBco   := 1
	
		If cPaisLoc <> "BRA"			//Chile e Mexico
			If !Empty(SE1->E1_PORTADO)
				SA6->(DbSetOrder(1))
				If SA6->(DbSeek( xFilial("SA6")+SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA))
					nMoedaBco := Max(SA6->A6_MOEDA,1)
					nRndBco := MsDecimais(nMoedaBco)
				EndIf
			EndIf
		EndIf
	
		DbSelectArea("SE5")
		RecLock("SE5",.T.)
		SE5->E5_FILIAL  := xFilial("SE5")
		SE5->E5_DATA    := aFormas[nI,1]
		SE5->E5_TIPO    := aFormas[nI,3]
		SE5->E5_NATUREZ := GetMV("MV_NATSIN")		//OemtoAnsi(STR0095)
		SE5->E5_BANCO   := xNumCaixa()
		If cPaisLoc <> "BRA"			//Chile e Mexico
			SE5->E5_AGENCIA := SE1->E1_AGEDEP			
			SE5->E5_MOEDA   := StrZero(nMoedaBco,2)					
			SE5->E5_VALOR   := Round(xMoeda(aFormas[nI][2],aFormas[nI][11],nMoedaBco,dDataBase,nRndBco+1),nRndBco)
			SE5->E5_VLMOED2 := SE1->E1_VALOR
		Else			//Brasil
			SE5->E5_MOEDA   := aFormas[nI,3]
			SE5->E5_AGENCIA := "."			
			SE5->E5_VALOR   := aFormas[nI,2]			
		EndIf
		SE5->E5_CONTA   := "."
		SE5->E5_RECPAG  := "R"
		SE5->E5_HISTOR  := OemtoAnsi(STR0059)
		SE5->E5_TIPODOC := "CS"
		SE5->E5_PREFIXO := cPrefEnv
		SE5->E5_NUMERO  := SE1->E1_NUM
		SE5->E5_PARCELA := SE1->E1_PARCELA
		If aFormas[nI,3] $ ("CH,"+GetMv("MV_SIMB1"))
			SE5->E5_CLIFOR  := SE1->E1_CLIENTE
			SE5->E5_LOJA    := SE1->E1_LOJA
		Else
			SE5->E5_CLIFOR  := SAE->AE_COD
			SE5->E5_LOJA    := "01"
		EndIf
		SE5->E5_DTDIGIT := dDataBase
		SE5->E5_MOTBX   := "NOR"
		SE5->E5_SEQ     := "01"
		SE5->E5_DTDISPO := dDataBase
		MsUnlock()
		If aFormas[nI,3] == GetMv("MV_SIMB1")
			AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"+")
		EndIf
	ElseIf cPaisLoc <> "BRA"	
	   xNumCaixa()
	   aCaixaFin  := {SA6->A6_COD,SA6->A6_AGENCIA,SA6->A6_NUMCON}
	   //Baixa automatica dos titulos a vista, de acordo com a condicao de pagamento
	   BaixAutSE1(SE4->E4_CODIGO,{_nRecnoSE1},aCaixaFin)		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for cheque, gera SEF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aFormas[nI,3] == "CH"
		DbSelectArea("SEF")
		Reclock("SEF",.T.)
		SEF->EF_FILIAL  := xFilial("SEF")
		SEF->EF_PREFIXO := cPrefEnv
		SEF->EF_TITULO  := SE1->E1_NUM
		SEF->EF_PARCELA := IIf(GetMv("MV_1DUP")=="1",STR(NI,1),Chr(NI+64))
		SEF->EF_TIPO    := "CH"
                SEF->EF_NUM     := aFormas[nI,5]
                SEF->EF_BANCO   := aFormas[nI,4]
		SEF->EF_AGENCIA := aFormas[nI,6]
		If cPaisLoc <> "BRA"			//Chile e Mexico
			SEF->EF_VALOR   :=	Round(aFormas[nI,2],nDecs)
		Else			//Brasil
			SEF->EF_VALOR   := aFormas[nI,2]
		EndIf
		SEF->EF_DATA    := aFormas[nI,1]
		SEF->EF_CONTA   := aFormas[nI,7]
		SEF->EF_CART    := "R"
		SEF->EF_RG      := aFormas[nI,8]
		SEF->EF_TEL     := aFormas[nI,9]
		SEF->EF_VENCTO  := DataValida(aFormas[nI,1],.T.)
		SEF->EF_TERCEIR := aFormas[nI,10]
		MsUnlock()
	EndIf
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gero uma NCC do valor do Sinal p/ o Cliente que por sua vez e diferente do Cliente padrao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros             ³
//³1 - "1" gera NCC Aberta³
//³2 - Natureza           ³
//³3 - Historico          ³
//³4 - Origem             ³
//³5 - Envelope           ³
//³6 - Valor do Sinal     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao deixa o E1_ENVELO em branco do cliente faturamento ³
//³em batch, para que o sistema possa cancelar a NCC      ³
//³quando o envelope for cancelado.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aEnvelope)<> 0 .AND. lGMatriz                           
   For ni = 1 TO LEN(aEnvelope)
       KGERANCC("1",GetMv("MV_NATSIN"),STR0186,"KEXA020",aEnvelope[nI,1],aEnvelope[nI,9],SE1->E1_NUM,SE1->E1_SERIE)
   Next ni
EndIf

If !(cIMFISC $ "A|F") 
   KGERANCC("1",GetMv("MV_NATSIN"),STR0187,"KEXA020",cEnvelope,nGMatriz,SE1->E1_NUM,SE1->E1_SERIE)
EndIf

Return                     


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuTot    º Autor ³ CLEBER DE L. SOUZA º Data ³  03/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Atualiza o total da divisao do sinal entre as formas de     º±±
±±º          ³ pagamento.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CanFin()
Local   aNccItens  := {}
Local   nSaldoNcc  := 0 
Local lTit := .F.
Local i

Private nTaxaMoeda := 1

// O PA1_FLGACU e utilizado para verificar o caso em que e gravado
// varios envelopes atraves de um unico utilizando a matriz aenvelope
// logo tenho varios envelopes e somente um envelope com o sinal o
// envelope que carrega o sinal traz o PA1_FLGACU = .F.

If nSinal <= 0  .OR. PA1->PA1_FLGACU == .T.
   Return(NIL)
EndIf   


DbSelectArea("SE1")
//DbSetOrder(17)
DbOrderNickName("KEXSE13")
If DbSeek(xFilial("SE1")+PA1->PA1_ENVELO) 
	While !SE1->(Eof()) .AND. SE1->E1_FILIAL == xFilial("SE1") .AND. SE1->E1_ENVELO == PA1->PA1_ENVELO
	
			If SE1->E1_CLIENTE = PA1->PA1_CODCLI .AND. SE1->E1_LOJA = PA1->PA1_LOJA .AND. ;
				SE1->E1_ENVELO = PA1->PA1_ENVELO .AND. SE1->E1_EMISSAO == dDataBase
			   
		        lTit := .T.
		        
				If ALLTRIM(SE1->E1_TIPO) == "NCC"
					aadd(aNccItens,{.T.,SE1->E1_SALDO,SE1->E1_NUM,SE1->E1_EMISSAO,SE1->(Recno())})
					nSaldoNcc := nSaldoNcc + SE1->E1_SALDO
				EndIf
			EndIf
			SE1->(dbSkip())
	End
EndIf

If !lTit
	AVISO(OemToAnsi(STR0103),OemToAnsi(STR0060),{"OK"})   // Não foi possivel cancelar o financeiro, pois a entrada não foi feita nesta data.
EndIf

If nSaldoNcc  == 0
   Return(nil)
EndIf
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina chamada pela kexa261.prw             ³
//³Sangria Simplificada.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Kx261Sang(nSaldoNcc)
	// Efetua a Baixa de Todas as Ncc's
	For i := 1 to Len(aNccItens)
		If aNccItens[i][1] 
           // Efetua a Baixa do Credito do SE1  - (LANCA CREDITO CONTRA NCC)
         SE1->(dbgoto(aNccItens[i][5]))
			CreditoSE1(nSaldoNcc,nSaldoNcc,"A",aNccItens)
                                            				   //  [1] Valor do Credito
                                                         //  [2] Valor Total da Venda
	                                                      //  [3] "A" APPENDA "CR" NO SE1 
                                                         //  [4] Matriz com as Ncc Usadas
		EndIf
	Next i

Else

   // Libera o uso da ncc do envelope.
   For i := 1 to Len(aNccItens)
		 If aNccItens[i][1] 
          SE1->(dbgoto(aNccItens[i][5]))
		 	 Reclock("SE1",.F.)
			 SE1->E1_ENVELO := ""
			 MsUnlock()
		 EndIf
 	Next i

	//	#DEFINE STR0224 "Nao foi efetuado o estorno da Nota de Credito do Cliente"
	//	#DEFINE STR0225 "o cliente continuara com o credito que podera ser utilizado"
	//	#DEFINE STR0226 "na proxima compra"

   MsgInfo(STR0223+chr(13)+;
           STR0224+chr(13)+;
           STR0225)
  
EndIf

Return(nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VEnvDup  º Autor ³ CLEBER DE L. SOUZA º Data ³  03/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se existem envelopes com o mesmo numero.           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VEnvDup()

Local cFiltro,cTrabPA1,dIndexPA1

DbSelectArea("PA1")
Private cEnvAntP  := PA1->PA1_ENVELO
cEnvelope := PA1->PA1_ENVELO
cCodCli   := PA1->PA1_CODCLI
cLoja     := PA1->PA1_LOJA
cStaAnt   := PA1->PA1_FLGSTA
cFilfa2   := PA1->PA1_FILIAL

dbSkip()
If !EOF()
	If cEnvAntP == PA1->PA1_ENVELO       // .AND. cFilfa2 == PA1->PA1_FILIAL
		aCampos    := {}
		DbSelectArea("PA1")
		AADD(aCampos,{"PA1_ENVELO",OemtoAnsi(STR0108)})
		AADD(aCampos,{"PA1_NOMCLI",OemtoAnsi(STR0109)})
		AADD(aCampos,{"PA1_LOJA"  ,OemtoAnsi(STR0205)})
		AADD(aCampos,{"PA1_TELCLI",OemtoAnsi(STR0110)})   // Nao precisa por Picture
		AADD(aCampos,{"PA1_DTAPRE",OemtoAnsi(STR0111)})
		AADD(aCampos,{"PA1_DTAINC",OemtoAnsi(STR0112)})
		cFiltro  := "PA1->PA1_ENVELO == cEnvAntP" //  .AND. cFilfa2 == PA1->PA1_FILIAL"
		cTrabPA1 := CriaTrab(nil,.F.)
		DbSelectArea("PA1")
		_aAreaPPP := PA1->(GetArea())
		dIndexPA1 :="PA1->PA1_FILIAL+DTOS(PA1->PA1_DTAPRE)"
		IndRegua("PA1",cTrabPA1,dIndexPA1,,cFiltro,OemtoAnsi(STR0113) )
		dbgotop()
		_nQtdEnv := 0
		While !EOF()
		   _nQtdEnv++
		   dbSkip()
		End
		dbgotop()   
		If _nQtdEnv > 0
		   @ 229,121 To 412,672 Dialog dupdlg Title OemtoAnsi(STR0116)
		   @ 1,3 To 71,267
		   @ 6,8 TO 66,262 BROWSE "PA1" FIELDS aCampos
		   //   @ 74,231 BmpButton Type 2 Action
		   @ 74,231 BmpButton Type 1 Action Close(dupdlg)
		   //   @ 74,186 BmpButton Type 1 Action Close(dupdlg)
		   Activate Dialog dupdlg CENTERED Valid .T.
		EndIf
		cEnvelope := PA1->PA1_ENVELO
		cCodCli   := PA1->PA1_CODCLI
		cLoja     := PA1->PA1_LOJA
		cStaAnt   := PA1->PA1_FLGSTA
	   DbSetOrder(1)
	   SET FILTER TO
	   RestArea(_aAreaPPP)
	   #IFNDEF TOP
	      RetIndex("PA1")
	      PA1->(DbGoTop())
	   #EndIf   
	EndIf
	DbSelectArea("PA1")
	DbSetOrder(1)
	DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValMaq() º Autor ³ Marcos Farineli    º Data ³  03/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se a maquina esta aberta e sugere redigitacao      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValMaq(cNumMaq)

Local Ni        := 0
Local aAreaMaq  := GetArea() // Guarda as variaveis de ambiente
Local lExisAber := .F.
Local dDiaAnt   := dDataBase - 1
Local nRIni     := 0
Local nIIni   	 := 0
Local cFech     := ""
lOk             := .T.

If Empty(cNumMaq)
	Return(lOk)
EndIf

DbSelectArea("PB7")
DbSetOrder(1)
If !DbSeek(xFilial("PB7")+cNumMaq)
	lOk := .F.
   //   #DEFINE STR0193 "Maquina nao Cadastrada"
	MsgAlert(OemtoAnsi(STR0192))
Else
	DbSelectArea("PB8")
	DbSetOrder(2)
	If !DbSeek(xFilial("PB8")+cNumMaq+Dtos(dDataBase))
		lOk := .F.
		MsgAlert(OemToAnsi(STR0150),OemToAnsi(STR0144))
   Else
      If !EMPTY(PB8->PB8_REFECH)
         // #DEFINE STR0194 "Esta maquina ja esta fechada nesta data"
         // #DEFINE STR0195 "Utilize outra Maquina.."
       	MsgAlert(OemtoAnsi(STR0193)+chr(13)+;
       	         OemtoAnsi(STR0194))
   		lOk := .F.
      EndIf
	EndIf
EndIf

RestArea(aAreaMaq)  // Retorna o ambiente

Return(lOk)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValMaq() º Autor ³ Marcos Farineli    º Data ³  03/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se a maquina esta aberta e sugere redigitacao      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PergEnvel()

Local cFiltro,cTrabPA1,cIndexPA1

If cTipoi $("C,P")
	Close(oDlgLoja)
EndIf

If Len(aEnvelope) > 0
	If  MsgBox(OemtoAnsi(STR0115) + CHR(13) + OemtoAnsi(STR0116),OemtoAnsi(STR0117),"YESNO")
		Close(oDlgLoja)
	EndIf
Else
	Close(oDlgLoja)
EndIf

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidTel  º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o Nome do Vendedor                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidTel()

If Empty(cTel)
	cTel := "0"  + Space(TamSX3("A1_TEL")[1]-1)
 	oTelefone:Refresh()
EndIf

Return(.T.)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TelaEnv  º Autor ³ Almeida            º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta uma tela com todos os envelopes                      º±±
±±º          ³ Objetivo e apenas demonstrar para usuario os envelopes     º±±
±±º          ³ que seram incluidos sem itens.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TelaEnv ()

Local nTotSin := 0
Local lRet       := .T.
Local bVK_F7      := SetKey(VK_F7)
Local bVK_F8      := SetKey(VK_F8)
Local bVK_F9      := SetKey(VK_F9)
Local bVK_F10     := SetKey(VK_F10)
Local bVK_F11     := SetKey(VK_F11) 
Local bVK_F12     := SetKey(VK_F12) 
Local nI      

Set Key VK_F7  to 
Set Key VK_F8  to 
Set Key VK_F9  to 
Set Key VK_F10 to 
Set Key VK_F11 to 
Set Key VK_F12 to 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta ESTRutura do arquivo de trabalho.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSTRu   := {}
AADD(aSTRu,{"ENVELOPE","C",10,0})
AADD(aSTRu,{"NOME"    ,"C",30,0})
AADD(aSTRu,{"TELEFONE","C",15,0})
AADD(aSTRu,{"DATPREV" ,"D",8,0})
AADD(aSTRu,{"DATINCL" ,"D",8,0})
AADD(aSTRu,{"SINAL"   ,"C",16,0}) // ,"@E 9,999,999.99"

cArqTrab := CriaTrab(aSTRu,.T.)
dbUseArea( .T.,, cArqTrab, "TRB", If(.F. .OR. .F., !.F., NIL), .F. )
DbSelectArea("TRB")

For nI:=1 to Len(aEnvelope)
	Reclock("TRB",.T.)
	TRB->ENVELOPE   := aEnvelope[nI,1]
	TRB->NOME       := aEnvelope[nI,7]
	TRB->TELEFONE   := aEnvelope[nI,8]
	TRB->DATPREV    := aEnvelope[nI,3]
	TRB->DATINCL    := aEnvelope[nI,2]
	TRB->SINAL      := Transform(aEnvelope[nI,9],PesqPict("PA1","PA1_SINAL"))  //"@E 9,999,999,999.99"
	nTotSin         += aEnvelope[nI,9]
	MsUnlock()
Next nI                              

If lF12 .AND. _VerEnv()
	If	Reclock("TRB",.T.)
		TRB->ENVELOPE   := cEnvelope
		TRB->NOME       := cNome
		TRB->TELEFONE   := cTel
		TRB->DATPREV    := dDtaPre
		TRB->DATINCL    := dDataBase  
		TRB->SINAL      :=  Transform(nGMatriz,PesqPict("PA1","PA1_SINAL"))  //"@E 9,999,999,999.99"
		nTotSin          += nGMatriz
		MsUnlock()
	EndIf
EndIf



TRB->(dbGoTop())
AADD(aCampos,{"ENVELOPE",OemtoAnsi(STR0094)})
AADD(aCampos,{"NOME"    ,OemtoAnsi(STR0095)})
AADD(aCampos,{"TELEFONE",OemtoAnsi(STR0096)})
AADD(aCampos,{"DATPREV" ,OemtoAnsi(STR0097)})
AADD(aCampos,{"DATINCL" ,OemtoAnsi(STR0098)})
AADD(aCampos,{"SINAL"   ,OemtoAnsi(STR0099)})


If _lMudaF11	//Se alterou a funcionalidade do F11 muda tambem o cabecalho da tela
	@ 138,106 To 387,757 Dialog envdlg Title OemToAnsi(STR0220)	//"Envelopes Digitados."
Else
	@ 138,106 To 387,757 Dialog envdlg Title OemToAnsi(STR0100)	//"Envelopes Digitados sem Itens Informados."
EndIf	
@ 4,7 To 105,314
@ 9,12 TO 100,309 BROWSE "TRB" FIELDS aCampos
@ 111,80 Say OemToAnsi(STR0101) Size 16,8
@ 110,102 Get nTotSin Picture PesqPict("PA1","PA1_SINAL") Size 40,10 When .F.  //"@E 9,999,999.99" 
@ 108,235 BmpButton Type 1 Action (lRet:=.T.,Close(envdlg))
@ 108,276 BmpButton Type 2 Action (lRet:=.F.,Close(envdlg))
Activate Dialog envdlg CENTERED Valid .T.

DbSelectArea("TRB")
TRB->(dbCloseArea())
FERASE(cArqTrab)

DbSelectArea("PA1")

SetKey(VK_F7,bVK_F7) 
SetKey(VK_F8,bVK_F8)
SetKey(VK_F9,bVK_F9) 
SetKey(VK_F10,bVK_F10)
SetKey(VK_F11,bVK_F11)
SetKey(VK_F12,bVK_F12)

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TelaMaq   º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o Nome do Vendedor                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TelaMaq()

@ 268,277 To 391,586 Dialog mkwMaq Title OemToAnsi(STR0152)
@ 2,3 To 40,152
@ 17,17 Say OemToAnsi(STR0153) Size 78,8
@ 17,95 Get cCodMaq Picture "@!"  Size 29,10  F3 "K26"  Valid VALMaq(cCodMaq)
@ 45,120 BmpButton Type 1 Action Close(mkwMaq)

Activate Dialog mkwMaq CENTERED

If !Empty(cCodMaq)
	lNumMaq := .T.
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Elim_Brind ³ Autor ³ Almeida               ³ Data ³ 18/12/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Elimina Brindes na Reprecificacao e no Cancelamento          ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 	                      				                ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Elim_Brind()

DbSelectArea("PA2")
DbSetOrder(1)
DbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
Do while !eof() .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO  .AND.;
	PA2->PA2_CLIENT == PA1->PA1_CODCLI  .AND.;
	PA2->PA2_LOJA   == PA1->PA1_LOJA .AND. PA2->PA2_FILIAL == PA1->PA1_FILIAL
	
	If !Empty(PA2_BRINDE) 	//PA2_BRINDE == "B"
		RecLock("PA2",.F.)
		dbDelete()
		MsUnlock()
	EndIf
	
	PA2->(Dbskip())
	
End

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Contr_Tela ³ Autor ³ Almeida               ³ Data ³ 18/12/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Controla Acesso aos Get's da Tela.                           ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 	                      				            ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Contr_Tela()

lVeriF8  := .F.                        // Desabilita Vendedor
lVeriDa  := .F.                        // Data                       

If lEntrVia                   // O apenas digita o numero do envelope MV_ENTRVIA
   Do Case                    // E Cliente
      Case  cTipoi = "P"      // Precificacao
            lVeriCo  := .T.   // Loja e CLiente
            lVeriNo  := .T.   // Nome do Cliente
            lVerifi  := .T.   // Telefone
 
      Case  cTipoi = "R"      // Captacao
            lVeriCo  := .T.   // Loja e Cliente
            lVeriNo  := .T.   // Nome do Cliente
            lVerifi  := .T.   // Telefone

      Case  cTipoi ="C"        // Cancelamento
            lVeriCo  := .T.   // Loja e Cliente
            lVeriNo  := .F.   // Nome do Cliente
            lVerifi  := .F.   // Telefone
            lVeriMa  := .F.   // Nao existe sinal no Cancelamento
      
   Endcase
   
   //Se for chamado pelo KEXA030 desabilita todas os campos
   If cNomeFuncao$("KEXA030A")
      lVeriCo  := .F.   // Loja e Cliente
      lVeriNo  := .F.   // Nome do Cliente
      lVerifi  := .F.   // Telefone
      lVeriMa  := .F.   // Nao existe sinal no Cancelamento
		lVeriEn  := .F.   // Numero do Envelope
		lVeripre := .F.   // Data Prevista
   EndIf
   
Else    // de Acordo com o parametro MV_ENTRVIA nesta etapa o cliente e loja perdem acesso.
        // Inibi cliente  e Loja
   Do Case 
      Case  cTipoi = "P"       // Precificacao
            lVeriCo  := .F.   // Loja e CLiente
            lVeriNo  := .F.   // Nome do Cliente
            lVerifi  := .F.   // Telefone 
            If !lEncPrec
               cTel     := "0"  + Space(TamSX3("A1_TEL")[1]-1)
            EndIf
      Case  cTipoi = "R"      // Captacao
            lVeriCo  := .T.   // Loja e Cliente
            lVeriNo  := .T.   // Nome do Cliente
            lVerifi  := .T.   // Telefone

      Case  cTipoi = "C"
            lVeriCo  := .F.   // Loja e Cliente
            lVeriNo  := .F.   // Nome do Cliente
            lVerifi  := .F.   // Telefone
            lVeriMa  := .F.   // Nao existe sinal no Cancelamento
   Endcase
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Canc_Pedido³ Autor ³ Mauricio              ³ Data ³ 02/5/01  ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Deleta SC5, SC6, SC9 no ato do cancelamento do envelope      ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 	              							        			 ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Canc_Pedido()
Local cArea := Alias(), cPedido := ""

DbSelectArea("SC6")
DbSetOrder(9)
If DbSeek(xFilial("SC6")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
  
   cPedido := SC6->C6_NUM
  
   While SC6->C6_FILIAL == xFilial("SC6") .AND. SC6->C6_ENVELO == PA1->PA1_ENVELO  .AND.;
         SC6->C6_CLI == PA1->PA1_CODCLI .AND. SC6->C6_LOJA == PA1->PA1_LOJA .AND. !SC6->(Eof())
         
      RecLock("SC6",.F.)
      dbDelete()
      MsUnlock() 
         
      SC6->(Dbskip())
   End               
   
   DbSelectArea("SC5")
   DbSetOrder(1)         
   If DbSeek(xFilial("SC5")+cPedido)
   
      RecLock("SC5",.F.)
      dbDelete()
      MsUnlock() 
   
   EndIf

   DbSelectArea("SC9")
   DbSetOrder(2)   
   If DbSeek(xFilial("SC9")+PA1->PA1_CODCLI+PA1->PA1_LOJA+cPedido)
      While !SC9->(Eof()) .AND. SC9->C9_FILIAL == xFilial("SC9") .AND. SC9->C9_PEDIDO == cPedido .AND.;
            SC9->C9_CLIENTE == PA1->PA1_CODCLI .AND. SC9->C9_LOJA == PA1->PA1_LOJA                
            
         RecLock("SC9",.F.)
         dbDelete()
         MsUnlock()             
            
         SC9->(Dbskip())
      End 
   EndIf
EndIf

DbSelectArea(cArea)

Return (NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GRAPA1PA2 º Autor ³ Almeida            º Data ³  03/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua a gravacao do PA1 e PA2                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRAPA1PA2(lGOpcao)

Local nI  	      := 0													//Contador de For
Local _nI		  := 0													//Contador de For
Local _nCont      := 0													//Contador
Local _nEnv       := ""    												//Numero de envelopes
Local _cDbFilter  := "" 												//Guarda o filtro do PA1
Local __aIndPA1   := {} 												//Array para guardar a posicao do PA1 no filtro
Local lPrecAtalho := KProcName("Captacao,Precificacao") 			    //Qual a funcao chamda do KRMSATALHO
Local cFunName    := ALLTRIM(Upper(FunName())) 						//FunName igual ao KEXA160
Local lFunPrecif  := KProcName("Precificacao")
Local nY

cFunName := IIf(lPrecAtalho,"KEXA160",cFunName)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Guarda o filtro da tabela PA1, quando habilitado no ³
//³ mBrowse                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("PA1")
_cDbFilter := dbFilter()
If _cDbFilter <> "{||}" .AND. LEN(_cDbFilter) > 0
	dbClearFilter()
	aEval(__aIndPA1,{|x| Ferase(x[1]+OrdBagExt())})
EndIf

If !lGOpcao 
	DbSelectArea("PA1")
	If cTipoi == "R" .OR. !lEncPrec
		If DbSeek(xFilial("PA1") + cEnvelope + cCodCli + cLoja)	
			If cTipoi == "R"
				If nSinal > 0 .AND. _lNaoGer
					MsgAlert(OemToAnsi(STR0231+CHR(13)+STR0232+cEnvelope))
					//#DEFINE STR0232 "O envelope "+cEnvelope+" esta sendo precificado em outra estacao."
					//#DEFINE STR0233 "Verifique os procedimentos para cancelar o sinal do envelope "
				Else
					_lNaoGer := .T.
					MsgAlert(OemToAnsi(STR0233))
					//"Este envelope esta sendo precificado em outra estacao. Verifique!"
				EndIf    
				
				// Retorna o filtro caso exista
				If _cDbFilter <> "{||}" .AND. LEN(_cDbFilter) > 0
						__aIndPA1  := {}
						bFiltraBrw := {|| FilBrowse("PA1",@__aIndPa1,@_cDbFilter)}
						Eval(bFiltraBrw)
				EndIf

				Return(.F.)
			EndIf		
			Reclock("PA1",.F.)		
		Else
			Reclock("PA1",.T.)
		EndIf
	Else
		DbSeek(xFilial("PA1") + cEnvelope + cCodCli + cLoja)
		DbSetOrder(1)
		Reclock("PA1",.F.)
	EndIf	
	Replace PA1_FILIAL    With xFilial("PA1")
	Replace PA1_ENVELO    With cEnvelope
	Replace PA1_DTAINC    With dDtaInc
	Replace PA1_DTAPRE    With dDtaPre
	Replace PA1_RESPON    With cRespon
	Replace PA1_VEND      With cVend
	Replace PA1_CODCLI    With cCodCli
	Replace PA1_LOJA      With cLoja
	Replace PA1_NOMCLI    With cNome
	Replace PA1_TELCLI    With cTel
	Replace PA1_SINAL     With nGMatriz

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava a observacao na captacao do envelope.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lObsEnv
       Replace PA1_OBSENV With cObs
    EndIf
   
	// O cImfisc = "A" atende somente outros paises pois la o sinal e considerado uma venda.
	// O cImfisc = "D" atende ao Brasil pois o sinal e neste caso e considerado um Orcamento.                                             

    If ALLTRIM(cIMFISC) $ "D|E|F|A" .AND. cTipoi == "R" .AND.;            // Estou gravando neste campo o Numero do 
      !(Upper(Alltrim(SA1->A1_FATBAT)) $ "S") .AND. PA1->PA1_SINAL > 0  // Orcamento somente durante a captacao.
  	   PA1->PA1_NUM   := SL1->L1_NUM                                     // E somente ha orcamento par clientes fatbat == "N"
 	EndIf   	
	
	If cFunName $ ("KEXA160|KEXA161") .AND. (lFunPrecif .OR. !lPrecAtalho)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso seja Precificado e o Valor >=  ao Sinal   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Replace PA1_FLGSTA    With "P"
		Replace PA1_DTPREC    With dDataBase		//Data da Precificacao
		//EndIf
		Replace PA1_OPERAD    With cCodOpe
		Replace PA1_MAQUIN    With cCodMaq

		//Grava numero do lote se vier da precificao em lote - Belcolor		
		If cFunName == "KEXA161"
			Replace PA1_NUMLOT    With cNumLote
		EndIf
		
		If cPaisLoc == "BRA"   // Dados do cliente convenio
		   Replace PA1_DESC1 With cDscConv1
  		   Replace PA1_DESC2 With cDscConv2
		EndIf		
	Else
		Replace PA1_FLGSTA    With cTipoI
	EndIf
	Replace PA1_FLGACU    With .F.
	MsUnlock()

	//Ponto de entrada apos a gravacao do PA1 - Solicitacao da BELCOLOR	
	If ExistBlock("KEXP020") .AND. cFunName $ "KEXA010|KEXA160"
		ExecBlock("KEXP020",.F.,.F.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao da Tabela PA2 ( Itens do Envelope)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("PA2")
	DbSetOrder(1)
	
	_nCont := 0
	
	For nY := 1  to  Len(aCols)
		If !aCols[nY,Len(aHeader)+1] .AND. !Empty(aCols[nY,1])
//			If cTipoi == "R"
//				Reclock("PA2",.T.)
//			Else
				DbSelectArea("PA2")
				DbSetOrder(1)
				If DbSeek(xFilial("PA2") + cEnvelope + cCodCli + cLoja + STRZERO(nY,2))
					Reclock("PA2",.F.)
				Else
					Reclock("PA2",.T.)
				EndIf
//			EndIf  
			
			PA2->PA2_FILIAL   :=  xFilial("PA2")
			PA2->PA2_ENVELO   :=  cEnvelope
			PA2->PA2_ITEM     :=  STRZERO(++_nCont,2)
			PA2->PA2_PRODUT   :=  aCols[nY,2]
			PA2->PA2_QTDANT   :=  PA2->PA2_QUANT
			PA2->PA2_QUANT    :=  aCols[nY,1]
			PA2->PA2_TIPO     :=  aCols[nY,3]
			PA2->PA2_MARCA    :=  aCols[nY,4]
			PA2->PA2_VRUNIT   :=  aCols[nY,5]
			PA2->PA2_CLIENT   :=  PA1->PA1_CODCLI
			PA2->PA2_LOJA     :=  PA1->PA1_LOJA
			PA2->PA2_RTSINA   :=  IIF(Len(aNovoValor)=0,0,aNovoValor[NY])
			PA2->PA2_BRINDE   :=  aCols[nY,7]
			If Len(TamSX3("PA2_ROLO")) <> 0			
				PA2->PA2_ROLO     :=  aCols[nY,8]
			EndIf
						
			// O cImfisc = "A" atende somente outros paises pois la o sinal e considerado uma venda.
			// O cImfisc = "D" atende ao Brasil pois o sinal e neste caso e considerado um Orcamento.                                             

  			If ALLTRIM(cIMFISC) ==  "A"  .AND. cTipoi = "R"  // Caso Impressora Fiscal gravo a Nf.
   			   PA2->PA2_NOTA   := SL1->L1_DOC                // e somente na Captacao
	   		   PA2->PA2_SERIE  := SL1->L1_SERIE
		    EndIf
			 
			MsUnlock()
		Else
			DbSelectArea("PA2")
			DbSetOrder(1)
			If DbSeek(xFilial("PA2") + cEnvelope + cCodCli + cLoja + STRZERO(nY,2))
				RecLock("PA2",.F.)
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next nY
	PA2->(DbSkip())	
	
	// Caso haja outros registros para este envelope serao deletados.
	While !Eof() .AND. PA2->PA2_FILIAL = xFilial("PA2") .AND. ;
		  PA2->PA2_ENVELO == cEnvelope  .AND. ;
		  PA2->PA2_CLIENT == cCodCli    .AND. ;
		  PA2->PA2_LOJA == cLoja
		  
		RecLock("PA2",.F.)
		dbDelete()
		MsUnlock()
		PA2->(DbSkip())
	End
	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Registra controle de auditoria                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*   
   DbSelectArea("PA5")
   RecLock("PA5",.T.)

   Replace    PA5_FILIAL  With  xFilial("PA5") 
   Replace    PA5_DATA    With  dDataBase
   Replace    PA5_ENVELO  With  PA1->PA1_ENVELO
   Replace    PA5_CLIENT  With  PA1->PA1_CODCLI
   Replace    PA5_LOJA    With  PA1->PA1_LOJA
   If  cFunName $("KEXA160,KEXA030A,KEXA161")
	   Replace PA5_STATUS  With  PA1->PA1_FLGSTA
  Else
    	Replace PA5_STATUS  With  cTipoi
   EndIf
   Replace    PA5_RESPON  With  PA1->PA1_RESPON
   MsUnlock()
*/
	If cFunName $("KEXA160,KEXA030A,KEXA161")
		GravaPA5(dDataBase      ,PA1->PA1_ENVELO   ,PA1->PA1_FLGSTA   ,SubStr(cUsuario,7,13)   ,;
		           PA1->PA1_CODCLI,PA1->PA1_LOJA     ,xFilial("PA5")    ,Time()                   )
	Else
		GravaPA5(dDataBase      ,PA1->PA1_ENVELO   ,cTipoi        ,SubStr(cUsuario,7,13)   ,;
		           PA1->PA1_CODCLI,PA1->PA1_LOJA     ,xFilial("PA5"),Time()                   )
	EndIf		
Else	
	For nI := 1 to Len(aEnvelope)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacao do PA1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("PA1",.T.)
		Replace PA1_FILIAL    With xFilial("PA1")
		Replace PA1_ENVELO    With aEnvelope[nI,1]
		Replace PA1_DTAINC    With aEnvelope[nI,2]
		Replace PA1_DTAPRE    With aEnvelope[nI,3]
		Replace PA1_RESPON    With aEnvelope[nI,4]
		Replace PA1_VEND      With aEnvelope[nI,5]
		Replace PA1_CODCLI    With aEnvelope[nI,6]
		Replace PA1_LOJA      With aEnvelope[nI,10]
		Replace PA1_NOMCLI    With aEnvelope[nI,7]
		Replace PA1_TELCLI    With aEnvelope[nI,8]
		Replace PA1_SINAL     With aEnvelope[nI,9]
		Replace PA1_FLGSTA    With cTipoI
		Replace PA1_FLGACU    With .T.

	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Grava a observacao na captacao do envelope.    ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If lObsEnv
		   Replace PA1_OBSENV With aEnvelope[nI,11]
        EndIf
      
   	    // O cImfisc = "A" atende somente outros paises pois la o sinal e considerado uma venda.
	    // O cImfisc = "D" atende ao Brasil pois o sinal e neste caso e considerado um Orcamento.                                             

	    If ALLTRIM(cIMFISC) $ "D|E|F|A" .AND. cTipoi == "R" .AND.;          // Estou gravando neste campo o Numero do 
   	       !(Upper(Alltrim(SA1->A1_FATBAT)) $ "S") .AND. PA1->PA1_SINAL > 0  // Orcamento somente durante a captacao.
  		   PA1->PA1_NUM   := SL1->L1_NUM                                  // E somente ha orcamento par clientes fatbat == "N"
 		EndIf   

		MsUnlock()

		//Ponto de entrada apos a gravacao do PA1 - Solicitacao da BELCOLOR	
		If ExistBlock("KEXP020") .AND. cFunName == "KEXA010"
			ExecBlock("KEXP020",.F.,.F.)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacao do PA5.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		GravaPA5(dDataBase      ,aEnvelope[nI,1]   ,cTipoi        ,aEnvelope[nI,4]   ,;
		           aEnvelope[nI,6],aEnvelope[nI,10]  ,xFilial("PA5"),Time()            )
		
	Next nI	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se foi alterada a funcionalidade do F11 e grava os itens da matriz ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If _lMudaF11 .AND. Len(aItens) > 0		
		For _nI := 1 to Len(aItens)			
			If _nEnv <> aItens[_nI,1]+aItens[_nI,2]+aItens[_nI,3]
				_nCont := 0
				_nEnv  := aItens[_nI,1]+aItens[_nI,2]+aItens[_nI,3]
			EndIf			
			_nCont := _nCont + 1			
			RecLock("PA2",.T.)
			PA2->PA2_FILIAL   :=  xFilial("PA2")
			PA2->PA2_ENVELO   :=  aItens[_nI,1]
			PA2->PA2_ITEM     :=  STRZERO(_nCont,2)
			PA2->PA2_PRODUT   :=  aItens[_nI,5]
			PA2->PA2_QTDANT   :=  PA2->PA2_QUANT
			PA2->PA2_QUANT    :=  aItens[_nI,4]
			PA2->PA2_TIPO     :=  aItens[_nI,6]
			PA2->PA2_MARCA    :=  aItens[_nI,7]
			PA2->PA2_VRUNIT   :=  aItens[_nI,8]
			PA2->PA2_CLIENT   :=  aItens[_nI,2]
			PA2->PA2_LOJA     :=  aItens[_nI,3]
			//PA2->PA2_RTSINA   :=  IIF(Len(aNovoValor)=0,0,aNovoValor[NY])
			PA2->PA2_BRINDE   :=  aItens[_nI,10]
			MsUnlock()			
		Next _nI		
	EndIf	
EndIf

// Retorna o filtro caso exista
If _cDbFilter <> "{||}" .AND. LEN(_cDbFilter) > 0
	__aIndPA1  := {}
	bFiltraBrw := {|| FilBrowse("PA1",__aIndPa1,@_cDbFilter)}
	Eval(bFiltraBrw)
EndIf


Return (.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tela_Convenioº    ³ Mauricio Canalle   º Data ³  22/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe tela para digitacao dos dados do cliente conveniado  º±±
±±º          ³ A1_CONVENI == "S", e grava PA1_DESC1 e PA1_DESC2           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Tela_Convenio()
Local lRet, VarGet1, VarGet2 

// Exibe tela apenas se BRASIl, PRECIFICACAO e CLIENTE CONVENIO         
If cPaisLoc == "BRA" .AND. cTipoi == "P" .AND. SA1->A1_CONVENI == "S"
	VarGet1 := cDscConv1
	VarGet2 := cDscConv2

	@ 101,224 To 240,520 Dialog oDlg1 Title OemToAnsi(STR0206)
	@ 001,002 To 045,145 
	
	@ 010,007 Get VarGet1 Picture "@!" Size 130,10
	@ 025,007 Get VarGet2 Picture "@!" Size 130,10

	@ 051,045 BmpButton Type 1 Action (lRet:=.T.,Close(oDlg1))
	@ 051,095 BmpButton Type 2 Action (lRet:=.F.,Close(oDlg1))

	Activate Dialog oDlg1 CENTERED

	If lRet
	   cDscConv1 := varGet1
	   cDscConv2 := varGet2	   
    EndIf
EndIf

If cPaisLoc == "BRA" .AND. cTipoi == "P" .AND. SA1->A1_CONVENI <> "S"
   cDscConv1 := Space(Len(PA1->PA1_DESC1))
   cDscConv2 := Space(Len(PA1->PA1_DESC2))
EndIf

Return .T. 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ Registra º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ FUNCAO DE GRAVACAO DO ENVELOPE.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Registra()
Local cCodSin     := GetMV("MV_SINAPRO") + Space(15-Len(GetMV("MV_SINAPRO")))
Local cNumOrcam   := Space(TamSX3("L1_NUM")[1])   //Numero do orcamento do sinal
Local UltimoStatus:= ""
Local nCount      := 0
Local nVlrItem    := 0
Local nValIcm     := 0
Local nValorImps  := 0
Local nX
Local aTesImpInf  := {}
Local lGravaCan   := .F.
Local lDevolvido  := .F.
Local lSinalOK    := .F.   //Controla se o recebimento do sinal foi feito com sucesso
Local lCliFatBat  := .F.   //Controla se eh cliente faturamento em batch
Local _y
  
cEnvelope := STRZero(Val(cEnvelope),10)
aNovoValor := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Informa a observacao da captacao do envelope.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lObsEnv .AND. cTipoi <> "C"
   KObsEnv()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe uma matriz gerada por F11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lGMatriz     := .F.     // Responsavel pela gravacao da Matriz
nGMatriz     := nSinal   // Valor do Sinal nao considerando a Matriz

If Len(aEnvelope) <> 0
	Consist()
EndIf

If len(aEnvelope) <> 0
	
	If _lMudaF11	//Se alterou a funcionalidade do F11 muda tambem a pergunta
		lGMatriz:=MsgBox(OemtoAnsi(STR0219),OemtoAnsi(STR0105),"YESNO")		//"Deseja Salvar Envelopes Informados??"	 	
	Else
		lGMatriz:=MsgBox(OemtoAnsi(STR0102),OemtoAnsi(STR0105),"YESNO")		//"Deseja Salvar Envelopes sem Itens Informados??"
	EndIf
	
	If lGMatriz
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Abre tela com os dados da matriz e aguarda  Confirmacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !TelaEnv()
			nSinal:=nGMatriz
			Return(.F.)
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua a soma do valor da tela com os valores da Matriz ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For _y = 1 to len(aEnvelope)
				nSinal := nSinal + aEnvelope[_y][9]
			Next _y
		EndIf
	EndIf
EndIf


If cTipoi == "R"  .OR. cTipoi == "P"

	If cTipoi == "R"
		//Verificar se o envelope ja foi incluido por outra estacao, atraves da captacao ou da precificacao	
		If DbSeek(xFilial("PA1") + cEnvelope + cCodCli + cLoja)
		   //"O envelope "  ###  " ja foi registrado"			
			MsgAlert(OemtoAnsi(STR0107)+ Alltrim(cEnvelope) + OemtoAnsi(STR0108))	
			Return(.F.)
		EndIf
	EndIf

	//Executa verificacao se a captacao e obrigatoria ou se pode incluir envelopes com mesmo numero para
	//clientes diferentes quando for precificacao e MV_ENTRVIA = .F.	
	If cTipoi == "P" .AND. !lEntrVia
		DbSelectArea("PA1")
		DbSetOrder(1)
		If !DbSeek(xFilial("PA1") + cEnvelope + cCodCli + cLoja) 
			If GetNewPar("MV_OBRCAPT",.F.) .OR. !KDupEnv(cEnvelope)
				MsgAlert(OemToAnsi(STR0236)+CHR(13)+OemToAnsi(STR0237),OemToAnsi(STR0144))
				//"Nao e permitido incluir envelope diretamente pela precificacao." ### "Utilize a captacao." ### "Atencao!"
				Return(.F.)
			EndIf
		EndIf
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se tem sinal se o parametro esta ativo e se    ³
	//³estou vindo da Captacao.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nSinal  > 0  .AND.   lVeriSi  .AND. !cNomeFuncao $ "KEXA030A"
		DbSelectArea("PA1")
		DbSetOrder(1)
		If	DbSeek(xFilial("PA1") + cEnvelope + cCodCli + cLoja)
			MsgAlert(OemToAnsi(STR0234))
			//"Este envelope esta sendo precificado em outra estacao. Verifique!"
			Return(.F.)
		EndIf
		lSinalOK  := TrataSinal( @cNumOrcam   ,@lCliFatBat )	
		If !lSinalOK   // Efetua a Captacao do Sinal e Gravacao do Financeiro
			nSinal  := nGMatriz
			Return(.F.)
		EndIf
	EndIf
	
	// Na Precificacao recalcula o valor rateado
	// o mesmo entrara na venda balcao como sendo um desconto.
	
	If nSinal > 0  .AND.  ALLTRIM(cIMFISC) $ "D|E"  .AND. cTipoI == "P"
		aNovoValor := RateaValor()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a gravacao de PA1 e PA2              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	GRAPA1PA2(.F.)       //  .F. Efetua a Gravacao dos Itens da Tela
	
	If len(aEnvelope) <> 0 .AND. lGMatriz
		GRAPA1PA2(.T.)    //  .T. Efetua a gravacao da Matriz
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mensagem do numero do orcamento do sinal na captacao   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
    If lSinalOK    .AND. cTipoi == "R"     .AND. ALLTRIM(cIMFISC) $ "D|E|F" .AND. ;
       !lCliFatBat .AND. !Empty(cNumOrcam)
       
       Kx020DMsgOrc( cNumOrcam )
    EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Etapa de Cancelamento.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Else		
	If !Valtela()     // Valida os dados da Tela
		Return(.F.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consistencia - somente pode ser Cancelado envelope com Status   ³
	//³P - Precificado, N - Retorno de Terceiros e R - Registrado      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(PA1->PA1_FLGSTA$("P/R/N")) .AND. !cNomeFuncao $ "KEXA030A"		//somente verificar status se nao for do KEXA030
		//  #DEFINE STR0188 "Envelope com Status diferente de P (Precificado), N (Retorno de Terceiros) ou R (Registrado)"
		//  #DEFINE STR0189 "NAO pode ser Cancelado..."
		MsgInfo(OemtoAnsi(STR0187)+chr(13)+OemtoAnsi(STR0188))
		Return(.F.)
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso esteja Cancelando pela Precificacao ou Env.Terceiros       ³
	//³Nao cancela o financeiro devido o sinal somente intrar pela     ³
	//³Captacao KEXA010.                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cNomeFuncao $("KEXA160,KEXA030A,KEXA161")   // Precificacao e Envio a Terceiros
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Procura o ultimo Status no Historico do Envelope                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("PA5")
		DbSetOrder(1)
		DbSeek(xFilial("PA5")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		
		UltimoStatus:=""
		While !Eof() .AND. (PA5->PA5_FILIAL+PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA) == (PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
			If PA5->PA5_STATUS == "R"  .OR. PA5->PA5_STATUS == "I"
				UltimoStatus:=PA5->PA5_STATUS  // Indica que passo pela Capitacao logo nao posso
			EndIf                              // Cancelar direto.
			dbSkip()
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o este envelope tenha sido CAPTADO E                       ³
		//³PRECIFICADO PELA PRECIFICACAO ja cancelo o envelope totalmente  ³
		//³desta forma o usuario nao necessita passar pela Captacao para   ³
		//³Estornar.                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		// Conclusao a Janela de Mensagem so Abre no final do cancelamento.
		If UltimoStatus=="" .AND. !cNomeFuncao $ "KEXA030A"    // No Historio PA5 Nao ocorreu o Status R
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Esta funcao permite que o usuario digite o .³
			//³motivo do cancelamento                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Cancela_M()
				//	#DEFINE STR0209 "O Cancelamento do Envelpe nao foi efetuado..
				MsgInfo(STR0208)
				If !cNomeFuncao $ ("KEXA160|KEXA161|KEXA030A")     //cNomeFuncao#"KEXA160"
					Set Key VK_F11 to TeclaF11()
				EndIf
				Set Key VK_F12 to TeclaF12()
				Return (.F.)
			EndIf
			
			lGravaCan := .T.	//Marca que o envelope foi cancelado para gravar na saida da rotina por causa do filtro no PA1
			
			// Nao cancela o Financeiro devido se o usuario
			// Captou o envelope pela precificacao nao foi gerado
			// financeiro devido a captacao somente estar disponivel
			// pela Captacao.
			
		Else
			
			DbSelectArea("PA1")
			RecLock("PA1",.F.)
			//Verifica se nao e cancelamento da precificacao pela guia de terceiros			
			Replace PA1->PA1_FLGSTA  with  "R"
			Replace PA1->PA1_DTPREC  with CTOD("  /  /  ")		//Apaga data de precificacao
			MsUnlock()
			
			// Elimina Brindes caso confirmado e Reprecificacao
			// Pois pode ser reprecificado.
			Elim_Brind()
			
		EndIf
		
		// Gera Historico no PA5
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³Registra controle de auditoria                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*	   
	   DbSelectArea("PA5")
	   RecLock("PA5",.T.)

	   Replace    PA5_FILIAL  With  xFilial("PA5") 
	   Replace    PA5_DATA    With  dDataBase
	   Replace    PA5_ENVELO  With  PA1->PA1_ENVELO
	   Replace    PA5_CLIENT  With  PA1->PA1_CODCLI
	   Replace    PA5_LOJA    With  PA1->PA1_LOJA
	   Replace    PA5_STATUS  With  Iif(UltimoStatus=="","C","R")
	   Replace    PA5_RESPON  With  PA1->PA1_RESPON
	   MsUnlock()
*/

		//Verifica se nao e cancelamento da precificacao pela guia de terceiros
		GravaPA5(dDataBase,PA1->PA1_ENVELO,Iif(UltimoStatus=="" .AND. !cNomeFuncao $ "KEXA030A","C","R"),SubStr(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())	   

		// Cancela pedido se existir
		Canc_pedido()
		
		DbSelectArea("PA2")
		DbSetOrder(1)
		If DbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
			cEnvAnt  :=  PA2->PA2_ENVELO
			cCliAnt  :=  PA2->PA2_CLIENT
			cLojAnt  :=  PA2->PA2_LOJA
			cFilfa2  :=  PA2->PA2_FILIAL
			While !PA2->(Eof()) .AND. cEnvAnt  ==  PA1->PA1_ENVELO  .AND. cCliAnt == PA1->PA1_CODCLI .AND. cLojAnt == PA1->PA1_LOJA  ;
				.AND. PA2->PA2_FILIAL == PA1->PA1_FILIAL
				Reclock("PA2",.F.)
				PA2->PA2_QTDANT  := PA2->PA2_QUANT
				PA2->PA2_QUANT   := 0
				PA2->PA2_VRUNIT  := 0
				
				// Controle de rolos - cancela a informacao de rolo
				If LEN(TAMSX3("PA2_ROLO")) > 0
				   PA2->PA2_ROLO    := ""
				EndIf
				
				MsUnlock()
				dbSkip()
				cEnvAnt  :=  PA2->PA2_ENVELO
				cCliAnt  :=  PA2->PA2_CLIENT
				cLojAnt  :=  PA2->PA2_LOJA
			End
			MsgAlert(OemtoAnsi(STR0040))
		Else
			MsgAlert(OemtoAnsi(STR0041))
		EndIf
		
		
	Else  // Cancelamento sendo efetuado pela Captacao
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Esta funcao permite que o usuario digite o .³
		//³motivo do cancelamento                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Cancela_M()
			//	#DEFINE STR0209 "O Cancelamento do Envelpe nao foi efetuado..
			MsgInfo(STR0209)
			If !cNomeFuncao $ ("KEXA160|KEXA161|KEXA030A")		//cNomeFuncao#"KEXA160"
				Set Key VK_F11 to TeclaF11()
			EndIf
			Set Key VK_F12 to TeclaF12()
			Return(.F.)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cancelamento do Financeiro                  ³
		//³Verificando se houve captacao do Sinal      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If PA1->PA1_SINAL <> 0
  				
			DO CASE
				
				CASE cIMFISC == "A"                 // Cupom Fiscal outros paises

					DbSelectArea("SL1")
					DbSetOrder(1)
					If DbSeek(xFilial("SL1")+PA1->PA1_NUM)

					   	If AllTrim(SL1->L1_STATUS) == "D"
							lDevolvido := .T.				
						Else
	
						   	DbSelectArea("SL2")
							DbSetOrder(1)
						   
						   	DbSeek(xFilial("SL2")+PA1->PA1_NUM)
			               
							While SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+PA1->PA1_NUM
			
								If 	(	SL2->L2_PRODUTO+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV ==; 
										cCodSin+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA ) .AND.;
									(	SL2->L2_STATUS == "D"	)
				
									lDevolvido := .T.				
									
									Exit
									
								EndIf
								
								dbSkip()
								
							End
			            
			  			EndIf
			  			
						If lDevolvido
							MsgAlert(STR0252) // "Orçamento do sinal já foi devolvido, não há necessidade de se efetuar a sangria."
						Else
	
							If MsgYesNo(STR0207)					//#DEFINE STR0208 "O Envelope possue sinal deseja efetuar Sangria do Caixa"
		
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Rotina chamada pela kexa261.prw             ³
								//³Sangria Simplificada.                       ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !Kx261Sang(PA1->PA1_SINAL)      // Utilizado no Chile
									//	#DEFINE STR0209 "O Cancelamento do Envelpe nao foi efetuado..
									MsgInfo(STR0209)
									If !cNomeFuncao $ ("KEXA160|KEXA161|KEXA030A")		//cNomeFuncao#"KEXA160"
										Set Key VK_F11 to TeclaF11()
									EndIf
									Set Key VK_F12 to TeclaF12()
									Return(.F.)
								EndIf
								
							EndIf
							
						EndIf
					
					EndIf
					
					DbSelectArea("PA1")
					
				CASE ALLTRIM(cIMFISC) $ "D|E|F"  .AND. !(Upper(Alltrim(SA1->A1_FATBAT)) $ "S")  //Se nao for cliente faturamento em batch
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste caso foi gerado um um orcamento para ajustar o financeiro³
					//³e necessario saber se ja foi pago o sinal ou seja o orcamento  ³
					//³virou uma nota fiscal ou cupom fiscal. Neste caso o cliente    ³
					//³ira pagar o imposto de qualquer maneira visto ja ter gerado    ³
					//³a nota fiscal.                                                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					DbSelectArea("SL1")
					DbSetOrder(1)
					If DbSeek(xFilial("SL1")+PA1->PA1_NUM)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Neste caso o orcamento ainda esta em aberto.                     ³
						//³Nao houve o recebimento do valor do sinal. Portanto basta deletar³
						//³os itens do orcamento (SL2) e o proprio Orcamento (SL1).         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
						If Empty( SL1->L1_DOC )

							DbSelectArea("SL2")
							DbSetOrder(1)
							If DbSeek(xFilial("SL2")+SL1->L1_NUM)
   							   While !Eof() .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL1->L1_NUM == SL2->L2_NUM
                                  If  cEnvelope $ SL2->L2_DESCRI
							          RecLock("SL2",.F.)
								      dbDelete()
								      MsUnlock() 
                                  EndIf 
							      SL2->(DBSKIP())
							   End        
							EndIf
                        

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Neste momento verifico se tenho algum outro item do ³
							//³envelope e refazo a numeracao dos itens.            ³
							//³Caso o SL2 esteja vazio deleto o SL1.               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

							DbSelectArea("SL2")
							DbSetOrder(1)
							If !(DbSeek(xFilial("SL2")+SL1->L1_NUM))
								DbSelectArea("SL1")
								RecLock("SL1",.F.)
								dbDelete()
								MsUnlock()
						    Else     
						       nCount:=0
                               nVrTot:=0
   							   While !Eof() .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == SL1->L1_NUM
                                  nCount   := nCount   + 1
                                  nVlrItem := nVlrItem + SL2->L2_VLRITEM
                                  If cPaisLoc == "BRA"
                                     nValIcm  := nValIcm  + SL2->L2_VALICM
                                  Else
                                     aTesImpInf  := TesImpInf(SL2->L2_TES)
                                     nValorImps  := 0
                                     For nX := 1 to Len(aTesImpInf)
                                        If aTesImpInf[nX][3] == "1"
                                           nValorImps  += SL2->(FieldGet(FieldPos("L2_"+Substr(aTesImpInf[nX][2],4,7))))
                                        EndIf                                           
                                     Next nX
                                  EndIf   
                                 
  								  RecLock("SL2",.F.)
								  SL2->L2_ITEM:=STRZERO(nCount,2)
								  MsUnlock()    
								  SL2->(DBSKIP())
                               End

						       RecLock("SL1",.F.)
                               SL1->L1_VLRLIQ := nVlrItem
                               If cPaisLoc == "BRA"
                                  SL1->L1_VLRTOT := nVlrItem                               
                                  SL1->L1_VALICM := nValIcm
                               Else
                                  SL1->L1_VALMERC := nVlrItem                               
                                  SL1->L1_VLRTOT  := nVlrItem + nValorImps                                                                 
                                  SL1->L1_VALBRUT := nVlrItem + nValorImps                                                                                                   
                               EndIf   
						   	   MsUnlock()    
                            EndIf 
	   				    
	   				    Else // O cliente ja Pagou o valor do sinal
							

						   	If AllTrim(SL1->L1_STATUS) == "D"
								lDevolvido := .T.				
							Else

							   	DbSelectArea("SL2")
								DbSetOrder(1)
							   
							   	DbSeek(xFilial("SL2")+PA1->PA1_NUM)
				               
								While SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+PA1->PA1_NUM
				
									If 	(	SL2->L2_PRODUTO+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV ==; 
											cCodSin+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA ) .AND.;
										(	SL2->L2_STATUS == "D"	)
					
										lDevolvido := .T.				
										
										Exit
										
									EndIf
									
									dbSkip()
									
								End
				            
				  			EndIf
				  			
							If lDevolvido
								MsgAlert(STR0252) // "Orçamento do sinal já foi devolvido, não há necessidade de se efetuar a sangria."
							Else
							
								DbSelectArea("PA1")
								 
								// #DEFINE STR0216 "O Envelope possue sinal deseja efetuar Sangria do Caixa"
	    						// #DEFINE STR0217 "caso contrario sera gerado uma Nota de Credito p/ o Cliente"
	    						
	    						//Se o pais for El Salvador apenas sera exibida a mensagem para que a venda
	    						//deste sinal seja devolvida.
	                            If cPaisLoc == "SAL"
	                            	DbSelectArea("SL1")
	                            	DbSetOrder(1)
	                            	////// Tem que verificar o SL2 se o SL1 nao foi devolvido totalmente
	                            	If DbSeek(xFilial("SL1")+PA1->PA1_NUM) .AND. !Empty(SL1->L1_DOC) .AND. Alltrim(SL1->L1_STATUS) <> "D"
										AVISO(OemToAnsi(STR0105),OemToAnsi(STR0245)+SL1->L1_NUM,{"OK"})
										//"Atenção" ### "Certifique-se de efetuar a devolução total da venda do orçamento No. : "	 
	                            	EndIf
	                            Else
									If MsgYesNo(STR0215+CHR(13)+STR0216)
										
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Rotina chamada pela kexa261.prw             ³
										//³Sangria Simplificada.                       ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If !Kx261Sang(PA1->PA1_SINAL)
											MsgInfo(STR0209)						//	#DEFINE STR0209 "O Cancelamento do Envelpe nao foi efetuado..
											If !cNomeFuncao $ ("KEXA160|KEXA161|KEXA030A")		//cNomeFuncao#"KEXA160"
												Set Key VK_F11 to TeclaF11()
							 			EndIf
											Set Key VK_F12 to TeclaF12()
											Return(.F.)
										EndIf
										
									Else
										
		                        //	#DEFINE STR0218 "Confirma Geracao da Ncc"
										If MsgYesNo(STR0217)
		
		                        	        KGERANCC("1",GetMv("MV_NATSIN"),STR0187,"KEXA020","",nSinal,SL1->L1_NUM,SL1->L1_SERIE)
											
										Else
											
											MsgInfo(STR0209)							//	#DEFINE STR0209 "O Cancelamento do Envelpe nao foi efetuado..
											
											If !cNomeFuncao $ ("KEXA160|KEXA161|KEXA030A")		//cNomeFuncao#"KEXA160"
												Set Key VK_F11 to TeclaF11()
											EndIf
											Set Key VK_F12 to TeclaF12()
											Return(.F.)
										EndIf
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
					
					DbSelectArea("PA1")
					
				CASE cIMFISC $ "B|C"  // Cupom Fiscal Brasil
					
					  CanFin()

				CASE cIMFISC $ "D|E|F" .AND. (Upper(Alltrim(SA1->A1_FATBAT)) $ "S") 
					  // Caso IMFISC $ "D|E|F" e for cliente com faturamento em batch
					  // cancelo o financeiro
					
					  CanFin()
					
			Endcase
			
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Coloca como Cancelado o Envelope            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("PA1")
		DbSetOrder(1)
		DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
		RecLock("PA1",.F.)
		Field->PA1->PA1_FLGSTA:="C"
		MsUnlock()
		
		// Gera Historico no PA5
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³Registra controle de auditoria                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*	   
	   DbSelectArea("PA5")
	   RecLock("PA5",.T.)

	   Replace    PA5_FILIAL  With  xFilial("PA5") 
	   Replace    PA5_DATA    With  dDataBase
	   Replace    PA5_ENVELO  With  PA1->PA1_ENVELO
	   Replace    PA5_CLIENT  With  PA1->PA1_CODCLI
	   Replace    PA5_LOJA    With  PA1->PA1_LOJA
	   Replace    PA5_STATUS  With  "C"
	   Replace    PA5_RESPON  With  PA1->PA1_RESPON
	   MsUnlock()
*/
		GravaPA5(dDataBase,PA1->PA1_ENVELO,"C",SubStr(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())	   
		
		If !cNomeFuncao $ ("KEXA160|KEXA161|KEXA030A")		//cNomeFuncao#"KEXA160"
			Set Key VK_F11 to TeclaF11()
		EndIf
		Set Key VK_F12 to TeclaF12()
		
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua Baixa ou Estorno no Estoque e nos Contadores MiniLab - Kelly ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((cTipoi=="P" .OR. cTipoi=="C") .AND.cNomeFuncao $ ("KEXA160|KEXA161") .AND. cStaAnt <> "N")
	KEXA450(cStaAnt,PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,cTipoi)
EndIf

If ExistBlock("KEXA310")
	// Chamada para integracao entre LOJA e faturamento - M Farineli
	KEXA310(PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,cTipoi)
EndIf


aEnvelope:={}
aItens   :={}
// Efetua a Autenticacao
// O aCols somente pode ser limpo apos a autenticacao
IIF(cTipoi == "P",KEXA020E(),)

//Acerta o status do envelope quando mudar para "Cancelado" por causa do filtro no PA1
If lGravaCan
	DbSelectArea("PA1")
	DbSetOrder(1)
	DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
	RecLock("PA1",.F.)
	Field->PA1->PA1_FLGSTA:="C"
	Field->PA1->PA1_DTPREC:=CTOD("  /  /  ")			//Apaga data de precificacao
	MsUnlock()
EndIf

If cTipoi == "R"  .OR. cTipoi == "P"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Limpa campos e acerta o FOCU do Cursor         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols := {}
	AADD(aCols,Array(Len(aHeader)+1))
	nLin         := Len(aCols)
	aCols[nLin,Len(aHeader)+1] := .F.
	aCols[1,1]  := 0
	aCols[1,2]  := Space(15)
	aCols[1,3]  := Space(3)
	aCols[1,4]  := Space(3)
	If Len(TamSX3("PA2_ROLO")) <> 0	
		aCols[1,8] := Space(10)
	EndIf	
	N            := Len(aCols)
	oGet:ForceRefresh()
	oGet:Refresh()
	
	If cTipoi == "R"
		nPago         := 0 // Limpa variavel para calculo do _nVTotPg - calculo de troco para ticket
		nSinal        := 0
		aCols[1,1]   := 0
		cEnvelope     := Space(10)
		nTotal        := 0
		ObjectMethod(oTotal,"SetText(nTotal)")
		SetFocus(oCliente:hWnd)
	Else
		nPago         := 0 // Limpa variavel para calculo do _nVTotPg - calculo de troco para ticket
		nSinal        := 0
		lVeriEn       := .T.
		lVeriMa       := IIf(cSinal#"S",.F.,.T.)
		cEnvelope     := space(10)
		dDtaPre       := ctod("  /  /  ")
		dDtaInc       := ctod("  /  /  ")
		cVend         := Space(6)		//""
		cNomVend      := ""
		
		If cPaisLoc == "BRA"
			cDscConv1 := Space(Len(PA1->PA1_DESC1))
			cDscConv2 := Space(Len(PA1->PA1_DESC2))
		EndIf
		
		//       cCodCli       := space(6)
		//       cLoja         := Space(2)
		nTotal        := 0
		ObjectMethod(oTotal,"SetText(nTotal)")
		oEnvelope:Refresh()
		oDataInc:Refresh()
		oDataPre:Refresh()
		oCliente:refresh()
		oNomVend:Refresh()
		oCodOpe:Refresh()
		//  IIF(lEntrVia,,SetFocus(oEnvelope:hWnd)) //  almeida
	EndIf
	
	If !lF11
		If cTipoi <> "P"
			cNome         := Space(40)
			cTel          := space(15)
		EndIf
		//  If cCodCli#"999999"
		//cCodCli       := Space(6)
		//cLoja         := Space(2)
		//  EndIf
	EndIf
	
Else   // Cancelamento
	
	If !lPrimVez .AND. cNomeFuncao $ "KEXA030A"
		Close(oDlgLoja)
		//      RestArea(aArea)   //Ronaldo
	EndIf
	cNumEnvi := Space(10)
	lPrimvez := .T.
   nPago         := 0 // Limpa variavel para calculo do _nVTotPg - calculo de troco para ticket
	nSinal        := 0
	lVeriEn       := .T.
	cNomVend      := ""
	cVend         := Space(6)		//""
	cNome         := ""
	cTel          := space(15)
	cCodCli       := space(6)
	cLOja         := Space(2)
	cCodMaq       := ""
	cEnvelope     := space(10)
	dDtaInc       := ctod("  /  /  ")
	dDtaPre       := ctod("  /  /  ")
	nTotal        := 0
	ObjectMethod(oTotal,"SetText(nTotal)")
	aCols         := {}
	lEncCan       := .F.
	oGet:ForceRefresh()
	oGet:Refresh()
	oEnvelope:Refresh()
	oDataInc:Refresh()
	oDataPre:Refresh()
	oVend:Refresh()
	oNome:Refresh()
	oTeleFone:Refresh()
	oNomVend:Refresh()
	oCliente:Refresh()
	// IIF(lEntrVia,,SetFocus(oEnvelope:hWnd)) //  almeida
	IniTela()
EndIf

If cTipoi=="P"
	lPrimVez  := .T.
	lEncPrec  := .F.
	lItens    := .F.
EndIf

If cNomeFuncao $ "KEXA030A" .AND. cTipoi == "P"
	Close(oDlgLoja)
	//   RestArea(aArea)   //Ronaldo
	Return(.T.)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apos ter teclado em um F12 neste ponto remonta a tela e libera F12  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lF11
	cCodcli      := PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])
	cLoja        := PadR(GetNewPar("MV_LOJAPAD","01"),2)
	cNome        := NomeCliPad(cCodCli,cLoja)
	cTel         := space(15)
	oCliente:Refresh()
	oLoja:Refresh()
	oNome:Refresh()
	oTeleFone:Refresh()
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle do Foco dependendo do tipo Percificacao ou Captacao        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoi="R"
	do Case
		Case lF11
			SetFocus(oEnvelope:hWnd)
		Case lF12
			SetFocus(oCliente:hWnd)
		otherwise
			SetFocus(oCliente:hWnd)
	Endcase
Else
	IIF(lEntrVia,SetFocus(oCliente:hWnd),SetFocus(oEnvelope:hWnd)) //  almeida
EndIf

lF11     := .F.
lF12     := .F.

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TrataSinalº Autor ³ Almeida            º Data ³  03/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina responsavel pela gravacao e Impressao dos dados     º±±
±±º          ³ relativos ao Sinal                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 - numero do orcamento do sinal                       º±±
±±º          ³ ExpL2 - cliente faturamento em batch                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TrataSinal(  cNumOrcam   ,lCliFatBat  )

Local aArea       := GetArea()
Local lRet        := .T.
Local bVK_F7      := SetKey(VK_F7)
Local bVK_F8      := SetKey(VK_F8)
Local bVK_F9      := SetKey(VK_F9)
Local bVK_F10     := SetKey(VK_F10)
Local bVK_F11     := SetKey(VK_F11) 
Local bVK_F12     := SetKey(VK_F12) 
Local _y
Local aCopEnvel   := AClone(aEnvelope)
Local _nP,nExcl   := 0

Private aHeaderAnt   := aClone(aHeader)
Private aColsAnt     := aClone(aCols)
Private Nant         := N
Private aFormas      := {}


Set Key VK_F7  to 
Set Key VK_F8  to 
Set Key VK_F9  to 
Set Key VK_F10 to 
Set Key VK_F11 to 
Set Key VK_F12 to 


nCheck 	    := Iif(lFiscal,2,1)
lCheck 	    := .F.
lCheck3      := .F.

If alltrim(cImFisc) $ "D|E|F" 

   // Trato se irei abrir ou nao a tela de recebimento
   // no caso do parametro "D|E 
   // Para este caso vai depender do fatbat do cliente
   // se for igual a "S" gero uma Ncc caso contrario gero
   // SL1 e SL2 orcamento.
   lCliFatBat := (SA1->A1_FATBAT == "S")
   If lCliFatBat 
		oGet:oBrowse:lDisablePaint := .T.
		// A t e n c a o
		// Esta funcao Abre Tela para determinar as formas de Pagamento.
		// O seu retorno e atraves de uma matriz
		aFormas      := KEXA020B(nSinal,100,300,@cTel)
		//-----
		aHeader   := aClone(aHeaderAnt)
		aCols     := aClone(aColsAnt)
		N         := Nant
        oGet:oBrowse:lDisablePaint := .F.
  
  		If Len(aFormas) == 0  // Esta solicitando a saida
  	  	   lRet:=.F.
  		EndIf

   EndIf
   
ELSE

   // Para outras situacoes diferentes de A e B 
   // ou seja diferentes de E e D.
   // sempre tera a tela aberta. 
 
 	oGet:oBrowse:lDisablePaint := .T.
	// A t e n c a o
	// Esta funcao Abre Tela para determinar as formas de Pagamento.
	// O seu retorno e atraves de uma matriz
	aFormas      := KEXA020B(nSinal,100,300,@cTel)
	//-----
	aHeader   := aClone(aHeaderAnt)
	aCols     := aClone(aColsAnt)
	N            := Nant
	oGet:oBrowse:lDisablePaint := .F.

   If Len(aFormas) == 0  // Esta solicitando a saida
      lRet:=.F.
   EndIf

EndIf

If lRet 

   Do Case 
      
      Case cImFisc == "A"  
          
           nCheck := nCheck+1   // Adaptar para venda Balcao 

            //Remonta a matriz a Envelope para nao gravar sinal zerado
				For _nP := Len(aEnvelope) To 1 STEP -1
					If aEnvelope[_nP,9] == 0
						ADel(aEnvelope,_nP)	
						nExcl := nExcl + 1				
					EndIf
				Next _nP
				If nExcl > 0
					Asize(aEnvelope,(Len(aEnvelope)-nExcl)) 	//Remonta o tamanho da Matriz			
				EndIf
      
				DbSelectArea("SA1")
				DbSetOrder(1)
				DbSeek(xFilial("SA1")+cCodCli+cLoja)
				
                KEXA020D(aFormas)  // Efetua a Gravacao de todos os Arquivos
                                 // Inclusivo do Financeiro
                                 // Efetua a Impressao da Nota fiscal ou Cupom Fiscal           
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³ O programa de Troco neste ponto esta sendo chamado pelo      ³
			  //³ ponto de entrada KEXFA30.			                            ³  
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Case cImFisc == "B" 
      
           ATUFINAN()           // Atualiza o Financeiro 
                                 // No caso brasil gero uma Ncc

			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³ Programa Responsavel pela Troco na Venda Rapida              ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  IIf(cPaisloc <> "BRA",KEXA710(),)           
			  // Imprime um Cupom Nao Fiscal 			  
           KEXA020C(aFormas)  

      Case cImFisc == "C"  
      
           ATUFINAN()           // Grava o Financeiro  
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³ Programa Responsavel pela Troco na Venda Rapida              ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  IIf(cPaisloc <> "BRA",KEXA710(),)           

      Case ALLTRIM(cImFisc) $ "D|E|F"  
            

           // Nao sera gravado financeiro pois toda a gravacao sera efetuada 
           // durante o pagamento do orgamento.
           // Efetua a Gravacao ate certo ponto somente SL1/SL2
           // Nada e Impresso

           //Remonta a matriz a Envelope para nao gravar sinal zerado
		   For _nP := Len(aEnvelope) To 1 STEP -1
		      If aEnvelope[_nP,9] == 0
			     ADel(aEnvelope,_nP)	
				 nExcl := nExcl + 1				
              EndIf
           Next _nP
		   If nExcl > 0
		      Asize(aEnvelope,(Len(aEnvelope)-nExcl)) 	//Remonta o tamanho da Matriz			
		   EndIf
                                         
           If Upper(Alltrim(SA1->A1_FATBAT)) == "S"
	          ATUFINAN()    // Atualiza o Financeiro 
                            // No caso brasil gero uma Ncc
           Else            
			  //Acertar gravacao do campo L1_IMPRIME
			  //nCheck := IIF(lFiscal,1,2)
              nCheck := If( Str(GetMV("MV_LOJAOPI"),1,0)$ "234" , GetMV("MV_LOJAOPI") , 2 )            
              DbSelectArea("SA1")
			  DbSetOrder(1)
			  DbSeek(xFilial("SA1")+cCodCli+cLoja)
			  
              KEXA020D(  aFormas    ,@cNumOrcam  )   // Gero um Orcamento.
              
			  //Volta nCheck para o valor original
			  nCheck := IIF(lFiscal,2,1)               
           EndIf			            
   Endcase  
EndIf       

SetKey(VK_F7,bVK_F7) 
SetKey(VK_F8,bVK_F8)
SetKey(VK_F9,bVK_F9) 
SetKey(VK_F10,bVK_F10)
SetKey(VK_F11,bVK_F11)
SetKey(VK_F12,bVK_F12)

RestArea(aArea)

aEnvelope := AClone(aCopEnvel)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BloqueiaSinal ºAutor  ³Sergio Morilo   º Data ³  02/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao executada para verificar se a captacao sem sinal deveº±±
±±º          ³ou nao ser bloqueada, atraves do conteudo do parametro      º±±
±±º          ³MV_OBRSINA e MV_USRSINA.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BloqueiaSinal()
   Local lRet := .F.
   
   If cSinalObr $ "SP"
      //
      // se o sinal for obrigatorio (S=Sim sempre ou P=Pede senha para liberar entrada sem sinal)
      // obrigara a digitacao de sinal. Caso o parametro seja N (nao bloqueia), nada vai ser feito.
      //
      If nSinal <= 0
         If cSinalObr == "S"      // bloqueia direto
            MsgBox(STR0210, STR0211, "Alert")
            lRet := .T.
         Else                     // pede senha para liberar gravacao
            MsgBox(STR0212, STR0212, "Atert")
            If PedeSenha()
               lRet := .F.
            Else
               lRet := .T.
            EndIf
         EndIf
      EndIf
   EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PedeSenha ºAutor  ³Sergio Morilo       º Data ³  02/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para solicitar senha para liberacao de captacao de   º±±
±±º          ³sinal com senha (MV_OBRSINA=P).                             º±±
±±º          ³Criada sobre a funcao LJSenha, do Sigaloja.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PedeSenha()
   Local lRet			:= .T.        
   Local lUserFinded := .F.
   Local aUsuario  	:= {}
   Local aReg		 	:= {}
   Local aUsrSinal 	:= {}
   Local cAcessAnt 	:= cAcesso
   Local cNome,cString,cUserFinded,nY
   Local cNivelLoja      
   Local cSenhaLoja := ""
   Local _lAbanSen  := .F.
   
   cSenhaAnt   := cSenha
   cUserFinded := ""
   
   //
   // filtra os usuarios que podem liberar a captacao do sinal, de acordo com o parametro
   // MV_USRSINA.
   //
   For nY := 1 To Len(cUserObr)
      If Substr(cUserObr,nY,1) == ";"   // separacao do nome do usuario
         aAdd(aUsrSinal,Alltrim(cUserFinded))
         cUserFinded := ""
      Else
         cUserFinded += Substr(cUserObr,nY,1)
      EndIf
   Next nY
   
   If !Empty(Alltrim(cUserFinded))           
      aAdd(aUsrSinal,Alltrim(cUserFinded))
   EndIf
   
   If Len(aUsrSinal) == 0
      aAdd(aUsrSinal,"Administrador")
   EndIf
   
//   If Len(cMestra) == 0
//   	cMestra := aConfig()[1]
//	EndIf

	_lAbanSen := LJGetSenha("",@cSenhaLoja)
	PswOrder(3)
//	If _lAbanSen .AND. (cMestra == cSenhaLoja .OR. PswSeek(cSenhaLoja))	//Encontrou(@aRegistro) .OR. cMestra == cSenhaLoja
	If _lAbanSen .AND. (PswAdmin("Administrador",cSenhaLoja) == 0 .OR. PswSeek(cSenhaLoja))	//Encontrou(@aRegistro) .OR. cMestra == cSenhaLoja
	   For nY := 1 To Len(aUsrSinal)
			If SenhaOk(cSenhaLoja,@aUsuario,aUsrSinal[nY])
			   lUserFinded := .T.
			   Exit
			EndIf
	   Next nY
	   
		lRet := lUserFinded
	Else
		If _lAbanSen
			// Senha Inv lida / Aten‡„o
			MsgStop(OemToAnsi(STR0213),OemToAnsi(STR0212))
		EndIf	
  	   lRet := .F.
	EndIf
   
   cAcesso := cAcessAnt
   cSenha  := cSenhaAnt
Return lRet


/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ RateaValor ³ Autor ³ Almeida               ³ Data ³ 03/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Rateia o valor do sinal para que o mesmo possa ser utilizado ³ ±±
±±³          ³ como desconto. Somente e utilizada esta funcao para o param. ³ ±±
±±³          ³ MV_IMFISC == "D"                                             ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RateaValor()

Local nSomaAcols:=0
Local _y        :=0
Local cont      :=0
Local Acopia    :=Aclone(acols)
Local i         :=0
Local nPos      :=0
Local nMaxDesc  :=0
/*/
item 01    10.00  --> 10.00/17  --> 0.59% --> 10 * 0.59% -->  5,90
item 02    05.00  -->  5.00/17  --> 0.29% --> 10 * 0.29% -->  2,90
item 03    02.00  -->  2.00/17  --> 0.12% --> 10 * 0.12% -->  1,20
------                                              -----
17.00                                              10.00
/*/

aNovoValor :={}
nValor     := 0
nValorTot  := 0

// Elimina os Itens Deletados da Matriz para nao atrabalhar nos calculos

aCols:={}
For _y = 1 to len(Acopia)
	If !Acopia[_y][Len(aHeader)+1]  
		AADD(aCols,Array(Len(aHeader)+1))
		nPos:=len(acols)
		for i= 1 to Len(aHeader)+1
			aCols[nPos][i]:=Acopia[_y][i]
		Next i
	EndIf
Next _y

For _y = 1 to len(Acols)
	If !Empty(Acols[_Y][6]) .AND. !aCols[_y][Len(aHeader)+1]
		nSomaAcols := nSomaAcols + Val(Acols[_Y][6])
	EndIf
Next _y

If nSomaAcols == 0
	Return(aNovoValor)
EndIf

nRateio := nSinal          

If nsinal > 0  .AND.  nSomaAcols > nSinal
	If len(Acols) > 1
		For _y= 1 to len(Acols) 
          
          If cPaisLoc == "BRA"
             nMaxDesc:= NoRound((Acols[_Y][5]-0.01) * Acols[_Y][1],2) // Valor Total-0.01 x Quantidade
          Else
             nMaxDesc:= aCols[_Y][5] * aCols[_Y][1]    
          EndIf
          nValor  := 0          
		  If nRateio <> 0
		     If nRateio > nMaxDesc
		   	    nValor  := nMaxDesc
			    nRateio := nRateio - nMaxDesc
		   	 ElseIF nRateio <= nMaxDesc
		   	    nValor  := nRateio
			    nRateio := 0
		   	 EndIf
          EndIf
	 	  AADD(aNovoValor,nValor)
		Next _y
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Constatado a diferenca tendo lancar em um unico item        ³
		//³toda a diferenca. Com certaza sera um item de maior valor   ³
		//³com o Intuido de deletar este Item. Este item sera deletado ³
		//³na Venda Balcao.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If nRateio <> 0
		   For _y= 1 to len(Acols) 
              nMaxDesc:= ((Acols[_Y][5] * Acols[_Y][1]) - ((Acols[_Y][5]-0.01) * Acols[_Y][1])) 
                         
              If nRateio <= nMaxDesc 
                 aNovoValor[_y]:=aNovoValor[_y]+nRateio 
                 exit
              EndIf
         Next _y    
      EndIf
	EndIf
Else
	For _y= 1 to len(Acols)
		AADD(aNovoValor,0)
	Next _y
EndIf

Return(aNovoValor)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_VerEnv   º Autor ³ Almeida / Ronaldo  º Data ³  18/09/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este funcao de validacao foi duplicada para checar apenas  º±±
±±º          ³ os Envelopes que podem ser visualizados pelo <F7>.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _VerEnv()

Local ni       :=0							// Contador de For
Local lret     := .T.  						// Retorno da funcao
Local aArea    := PA1->(GetArea())			// GetArea do AP1

If Val(cEnvelope) <= 0
//	MsgAlert(OemToAnsi(STR0196))		//"Numero do Envelope nao pode ser negativo!"
	Return(.F.)
EndIf

cEnvelope := STRZero(Val(cEnvelope),10)

If cTipoI == "R"
	// Verifica se o envelope existe no array aEnvelope
	If LEN(aEnvelope) > 0
		If aScan(aEnvelope, { |x| ALLTRIM(x[1]) == ALLTRIM(cEnvelope)}) <> 0 .AND. ;
			aScan(aEnvelope, { |x| ALLTRIM(x[6]) == ALLTRIM(cCodCli)}) <> 0   .AND. ;
			aScan(aEnvelope, { |x| ALLTRIM(x[10]) == ALLTRIM(cLoja)}) <> 0
			Return(.F.)
		EndIf
	EndIf
EndIf

If Empty(cEnvelope)
	Return(.F.)
EndIf

DbSelectArea("PA1")
DbSetOrder(1)
If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
	Return(.F.)
ElseIf Len(aEnvelope) > 0
	For nI:=1 to Len(aEnvelope)
		If aEnvelope[nI,1] == cEnvelope .AND. aEnvelope[nI,6] == cCodCli .AND. aEnvelope[nI,10] == cLoja
			Return(.F.)
		EndIf
	Next nI
EndIf

RestArea(aArea)

Return(lret)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Consist  º Autor ³ Kelly / Ronaldo    º Data ³  21/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Quando duas ou mais estacoes estao efetuando captacao de   º±±
±±º          ³ envelopes simultaneamente, pode acontecer por um erro ope- º±±
±±º          ³ racional de ser captado o mesmo envelope em dois Remotes.  º±±
±±º          ³ O objetivo desta rotina e consistir a existencia de enve-  º±±
±±º          ³ lopes tambem antes da gravacao.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Consist()

Local aArea 	:= GetArea()							// GetArea
Local nDel  	:= 0									// Numero deletado
Local nExcl 	:= 0									// Se executa funcao
Local nExclItem := 0									// Se executa o item
Local nX		:= 0									// Contador de For		
Local nY		:= 0									// Contador de For

For nX := Len(aEnvelope) To 1 STEP -1 

	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+aEnvelope[nX][1]+aEnvelope[nX][6]+aEnvelope[nX][10])
	   
	 	//Deleta os itens
		For nY := Len(aItens) To 1 STEP -1 
			If aItens[nY][1]+aItens[nY][2]+aItens[nY][3] == aEnvelope[nX][1]+aEnvelope[nX][6]+aEnvelope[nX][10]
				ADel(aItens,nY)
				nExclItem := nExclItem + 1
			EndIf
		Next nY
		If nExclItem > 0
			Asize(aItens,(Len(aItens)-nExclItem)) 	//Remonta o tamanho da Matriz
		EndIf
		nExclItem := 0
				
		MsgAlert(OemtoAnsi(STR0221)+aEnvelope[nX][1]+OemToAnsi(STR0222))		
		
		ADel(aEnvelope,nX)		// Deleta o Envelope Cancelado do Array
		nExcl := nExcl + 1

	EndIf
	
Next nX

If nExcl > 0
	Asize(aEnvelope,(Len(aEnvelope)-nExcl)) 	//Remonta o tamanho da Matriz
EndIf

// Restaura Ambiente
RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³VerExist  ºAutor  ³Ronaldo			 º Data ³  06/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para verificar se o envelope ja existe para o clienteº±±
±±º          ³impedindo assim a verificacao do digito verificador.		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerExist(cEnvelope,cCodCli,cLoja)

Local lRet := .F.

DbSelectArea("PA1")
DbSetOrder(1)
If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
	lRet := .T.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³NomeCliPadºAutor  ³Kelly Christine     º Data ³  02/01/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o Nome do Cliente. Esta alteracao de Melhoria foi   º±±
±±º          ³efetuada porque alguns clientes entraram em contato com o   º±±
±±º          ³Help Desk solicitando que a gravacao do Nome do Cliente     º±±
±±º          ³Padrao seja o mesmo, tanto na Captacao de Envelopes quanto  º±±
±±º          ³na Precificacao, para o parametro MV_ENTVIA = .F.           º±±
±±º          ³Antes, para envelopes incluidos na Captacao, o Nome do Cli- º±±
±±º          ³ente Padrao era o conteudo do campo SA1->A1_NOME, e para os º±±
±±º          ³envelopes incluidos pela Precificacao, o Nome do Cliente    º±±
±±º          ³Padrao era sempre a Frase "CONSUMIDOR FINAL".               º±±
±±º          ³Com esta alteracao, ambas as rotinas utilizarao somente o   º±±
±±º          ³conteudo do campo SA1->A1_NOME.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Especifico KODAK EXPRESS                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function NomeCliPad(cCodCli,cLoja)

DbSelectArea("SA1")
If 	DbSeek(xFilial("SA1")+cCodCli+cLoja)
	cNome	:=	Alltrim(SA1->A1_NOME)+ Space(40 - Len(Alltrim(SA1->A1_NOME)))
Else
	If cPaisLoc $ "SAL|NIC"	//Troca o nome do cliente para Efectivo somente para El Salvador e Nicaragua
		cNome	:=	OemtoAnsi(STR0243) + Space(40 - Len(STR0243))	
	Else
      If cPaisLoc <> "GUA" // Guatemala
		   cNome	:=	OemtoAnsi(STR0107) + Space(40 - Len(STR0107))
      Else
		   cNome	:=	OemtoAnsi(STR0248) + Space(40 - Len(STR0248))
      EndIf
	EndIf
EndIf

Return(cNome)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KDVerItens ³ Autor ³ Marco Aurelio        	 ³ Data ³ 26.02.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se a quantidade de itens informada, na Captacao ou na    ³±±
±±³          ³ Precificacao, nao ultrapassa o limite estabelecido para o       ³±±
±±³          ³ formulario de NF quando se tratar de uma venda com sinal.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KDVerItens()    											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KDVerItens()

Local nMaxItens := GetMv("MV_SER"+GetMv("MV_LOJANF"),.F.,GetMV("MV_NUMITEN"))		// Maximo de itens na nota fiscal
Local nInd      := 0																// Contador de laco For/Next
Local nTotItens := 0																// Totalizador de itens do envelope
Local lRet      := .T. 																// Conteudo de retorno

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao para controlar o numero de itens que serao gerados para impressao ³
//³de uma NF quando se tratar de uma venda com sinal.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_KBLOQV",,.F.) .AND. !Empty(GetMv("MV_LOJANF")) .AND. cIMFISC$"AF" .AND. !Empty(nSinal)
       
	nTotItens := 1
	
 	For nInd:=1 To Len(aCols)
	 	nTotItens += Iif(!aCols[nInd,Len(aHeader)+1] .AND. !Empty(aCols[nInd,2]),1,0)
	Next nInd
	
	If nTotItens > nMaxItens	

		MsgAlert(OemtoAnsi(STR0244))
		
		lRet := .F.
		
	EndIf
		
EndIf
 
Return lRet
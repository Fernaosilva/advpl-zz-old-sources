#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "APWIZARD.CH"

#DEFINE _CRLF	Chr(13) + Chr(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…cao    ³ COLXCFG  ³ Autor ³ Rafael Duram Santos ³ Data ³ 21/10/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Wizard para configuração do ambiente TOTVS Colaboração     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function COLXCFG()

Local  cNomeCfp		:=	"COLXCFG"

// Configurações TOTVS Colaboração:
Private nAmbCTec	:= GetNewPar("MV_AMBCTEC",2) 	// Define qual ambiente da NeoGrid o TSS deve utilizar para o recebimento de CT-e (1=Producao; 2=Homologacao)              
Private nAmbICol	:= GetNewPar("MV_AMBICOL",2) 	// Define qual ambiente da NeoGrid o TSS deve utilizar para o recebimento de NF-e (1=Producao; 2=Homologacao) 
Private cConfAll	:= GetNewPar("MV_CONFALL","N")	// Habilita a confirmacao de todos os documentos recebidos do TOTVS Colaboracao. S = Sim ou N = Nao            
Private cDocSCol	:= GetNewPar("MV_DOCSCOL","0")	// Define os tipos de documentos que o TSS deve transmitir para o Colaboracao (0=TODOS;1=NFe;2=CTe;3=NFSe)
Private nRetCol	:= GetNewPar("MV_NRETCOL",10)	// Informar a quantidade de registros que deseja retornar a cada solicitacao do TSS com a NeoGrid.	
Private cPassCol	:= GetNewPar("MV_PASSCOL","")	// Informar a senha TOTVS Colaboracao.               
Private cSpedCol	:= GetNewPar("MV_SPEDCOL","S")	// Informar se utiliza TOTVS Colaboracao.            	
Private cSpedUrl	:= GetNewPar("MV_SPEDURL","")	// URL de comunicacao com o TSS                       	
Private cUserCol	:= GetNewPar("MV_USERCOL","")	// Informar o usuario TOTVS Colaboracao.             

// Geração automática (somente para COMXCOL):
Private nComCol1	:= GetNewPar("MV_COMCOL1",0)  				//Configura a geração automática dos documentos (0-Não gera, 1-A Classificar, 2-Classificado)
Private cComCol2	:= GetNewPar("MV_COMCOL2","N#D#C#O#T#B")	//Tipos de documento que terão geração automática (N=Compra, D=Devol, C=Compl, O=Bonif, T=Cte, B=Benef.)
Private nComColD	:= GetNewPar("MV_COMCOLD",66)				//Tipos de modelo que deverão ser baixados pelo TOTVS Colaboração (1=Todos,2=NF-e,3=CT-e)

// Configuração ERP:
Private lPcNfe	:= GetNewPar("MV_PCNFE",.F.)	// Define se é obrigatória a amarração de pedidos de compra à Nota fiscal.
Private cRestNfe	:= GetNewPar("MV_RESTNFE","N")	// Utilizado no Mata120i para verificar se a NFE permite vinculo com o pedido
Private cTesPcNf	:= GetNewPar("MV_TESPCNF","")	// Utilizado no Mata140i para verificar as TES que não são obrigatórias o vínculo com Pedido pelo campo A5_TESBP

// Configuração M-Messenger:
Private cEmConta	:= GetNewPar("MV_EMCONTA","")  // Indica qual conta utilizada para envio de e-mails	
Private cEmSenha	:= GetNewPar("MV_EMSENHA","")  // Indica qual a senha da conta utilizada para envio
Private cRelServ	:= GetNewPar("MV_RELSERV","")  // Nome do Servidor de Envio de E-mail

// Parâmetros Beneficiamento/Devolução:
Private cXmlCfBn	:= GetNewPar("MV_XMLCFBN","")   // CFOPs de remessa (saída) aplicados ao processo de beneficiamento.
Private cXmlCfDv	:= GetNewPar("MV_XMLCFDV","")   // CFOPs de remessa (saída) aplicados ao processo de devolução.

// Parâmetros Conhecimento de Transporte (CT-e):
Private cXmlCpCt	:= GetNewPar("MV_XMLCPCT","")  // Identifica o código da cond. de pagamento que ser utilizada na geração de documentos de transporte (CT-e)
Private cXmlTeCt	:= GetNewPar("MV_XMLTECT","")  // Identifica o tipo de entrada que deve ser utilizado para geração de documentos de transporte (CT-e)
Private cXmlPfCt	:= GetNewPar("MV_XMLPFCT","")  // Identifica o código do produto de frete que ser utilizado na geração de documentos de transporte (CT-e)


// Acerta conteudo de parametros para posicionamento correto no objeto TComboBox
// Ex: Para itens com valor '0' selecionar o item 1 do TComboBox

If !(ValType(nAmbCTec) == 'N' .And. nAmbCTec >= 1 .And. nAmbCTec <= 2)
	nAmbCTec := 2 // Caso o conteudo seja invalido posionar no item padrao
Endif

If !(ValType(nAmbICol) == 'N' .And. nAmbICol >= 1 .And. nAmbICol <= 2)
	nAmbICol := 2 // Caso o conteudo seja invalido posionar no item padrao
Endif

If !(ValType(cConfAll) == 'C' .And. cConfAll $ "S/N")
	cConfAll := "N" // Caso o conteudo seja invalido posionar no item padrao
Endif

If ValType(cDocSCol) == 'C' .And. cDocSCol $ "0/1/2/3/4"
	cDocSCol := cValToChar(Val(cDocSCol)+1) // Soma 1 para selecionar os itens de 1 a 5 do ComboBox 
Else
	cDocSCol := "1" // Caso o conteudo seja invalido posionar no item padrao
Endif

If !(ValType(cSpedCol) == 'C' .And. cSpedCol $ "S/N")
	cSpedCol := "S" // Caso o conteudo seja invalido posionar no item padrao
Endif

If ValType(nComCol1) == 'N' .And. nComCol1 >= 0 .And. nComCol1 <= 2 // Valida conteudo do parametro
	nComCol1++
Else
	nComCol1 := 1 // Caso o conteudo seja invalido posionar no item padrao
Endif

If !(ValType(nComColD) == 'N' .And. nComColD >= 1 .And. nComColD <= 3) .Or. nComColD = 66 // Valida conteudo do parametro
	nComColD := 1 // Caso o conteudo seja invalido posionar no item padrao
Endif

If !(ValType(lPcNfe) == "L")
	lPcNfe := .F.
Endif

If !(ValType(cRestNfe) == 'C' .And. cConfAll $ "S/N")
	cRestNfe := "N" // Caso o conteudo seja invalido posionar no item padrao
Endif


If !ColabMtWiz(cNomeCfp) // Monta textos e paineis
	Return .F.
Endif

Return .T.



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |ColabMtWiz³ Autor ³Rafael Duram Santos    ³ Data ³21.10.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                    MONTAGEM DO WIZARD                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Funcao que monta o Wizard em tela para processamento.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> .T. se o wizard foi finalizado com sucesso ou .F. se³±±
±±³          ³ foi cancelado.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ColabMtWiz (cNomWiz)
Local	aTxtApre	:=	{}
Local	aPaineis	:=	{}
Local	aItens1	:=	{}
Local	aItens2	:=	{}
Local	cTitObj1	:=	""
Local	cTitObj2	:=	""
Local	lRet		:=	.T.
Local 	aAplicUpd	:= VerifApUpd()
Local  lPassExcl	:= .F. // Verifica se a senha está exclusiva
Local  cPcNfe		:= Iif(lPcNfe,".T.",".F.")


DbSelectArea("SX6")
DbSetOrder(1)
If MsSeek(FWCodFil()+"MV_PASSCOL")
	lPassExcl := .T.
Endif




aAdd (aTxtApre, "Configurador do TOTVS Colaboração")
aAdd (aTxtApre, "")	
aAdd (aTxtApre, "Preencha os campos necessários para configuração do TOTVS Colaboração.")
aAdd (aTxtApre, "Para criação dos parâmetros do TOTVS Colaboração é necessário a aplicação de alguns updates: U_UPDCOM19, NFEP11R1 (NFE11R102 e NFE11R105)."+_CRLF;
					+_CRLF+Padr("U_UPDCOM19              ",30)+"		"+aAplicUpd[1];
					+_CRLF+Padr("NFEP11R1 Item: NFE11R102",30)+"	"+aAplicUpd[2];
					+_CRLF+Padr("NFEP11R1 Item: NFE11R105",30)+"	"+aAplicUpd[3])
//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 0³
//ÀÄÄÄÄÄÄÄÄÙ	
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Configuração TOTVS Colaboração")
aAdd (aPaineis[nPos], {})
//
cTitObj1	:=	"Ambiente Neogrid para recebimento CT-e";			cTitObj2	:=	"Ambiente Neogrid para recebimento NF-e"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
 
aItens1	:=	{};														aItens2	:=	{}
aAdd (aItens1, "1=Producao");										aAdd (aItens2, "1=Producao")
aAdd (aItens1, "2=Homologacao");									aAdd (aItens2, "2=Homologacao")
//
aAdd (aPaineis[nPos][3], {3,cValToChar(nAmbCTec),,,,aItens1,,});aAdd (aPaineis[nPos][3], {3,cValToChar(nAmbICol),,,,aItens2,,})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Confirma todos os documentos Colaboracao";		cTitObj2	:=	"Tipos de documentos que o TSS deve transmitir"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
aItens1	:=	{};														aItens2	:=	{}
aAdd (aItens1, "S=Sim");												aAdd (aItens2, "0=Todos")
aAdd (aItens1, "N=Nao");												aAdd (aItens2, "1=NFe")
																		aAdd (aItens2, "2=CTe")
																		aAdd (aItens2, "3=NFSe")
																		aAdd (aItens2, "4=Somente Recebimento")
aAdd (aPaineis[nPos][3], {3,cConfAll,,,,aItens1,,});				aAdd (aPaineis[nPos][3], {3,cDocSCol,,,,aItens2,,})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Utiliza TOTVS Colaboração"											
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})					
aItens1	:=	{}																												
aAdd (aItens1, "S=Sim")												
aAdd (aItens1, "N=Nao")								
aAdd (aPaineis[nPos][3], {3,cSpedCol,,,,aItens1,,})						
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
																		aAdd (aPaineis[nPos][3], {0,"",,,,,,})												


cTitObj1	:=	"URL de comunicação com TSS";						cTitObj2	:=	"Quantidade de registros por importação do TSS"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

cTitObj1	:=	Replicate ("X", 50);									cTitObj2	:=	"@E 9999"
aAdd (aPaineis[nPos][3], {2,cSpedUrl,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {2,cValToChar(nRetCol),cTitObj2,1,,,,4})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	"Usuario TOTVS Colaboração";						cTitObj2	:=	"Senha TOTVS Colaboração"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
cTitObj1	:=	Replicate ("X", 50);									cTitObj2	:=	Replicate ("X", 50)
aAdd (aPaineis[nPos][3], {2,cUserCol,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {2,cPassCol,cTitObj2,1,,,,20,,,,,.T.})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Senha exclusiva"				
aAdd (aPaineis[nPos][3], {4,cTitObj1,,,,,lPassExcl,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,})

//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 1³
//ÀÄÄÄÄÄÄÄÄÙ	
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Geração automática (somente para COMXCOL)")
aAdd (aPaineis[nPos], {})
//
cTitObj1	:=	"Geração automática dos documentos"	   			
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aItens1	:=	{}
aAdd (aItens1, "0=Não gera")
aAdd (aItens1, "1=A Classificar")
aAdd (aItens1, "2=Classificado")
//
aAdd (aPaineis[nPos][3], {3,cValToChar(nComCol1),,,,aItens1,,});aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Tipos de modelos a serem baixados"	   			
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aItens1	:=	{}
aAdd (aItens1, "1=Todos")
aAdd (aItens1, "2=NF-e")
aAdd (aItens1, "3=CT-e")
//
aAdd (aPaineis[nPos][3], {3,cValToChar(nComColD),,,,aItens1,,});aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})



cTitObj1	:=	"Tipos de Documento para geração automática"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//


//
cTitObj1	:=	"N=Compra, D=Devol, C=Compl, O=Bonif, T=Cte,"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})

cTitObj1	:=	"B=Benef.0-Não gera"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})

cTitObj1	:=	Replicate ("X", 50);									cTitObj2	:=	"Ex: N#D#C#O#T#B"
aAdd (aPaineis[nPos][3], {2,cComCol2,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//

//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 2³
//ÀÄÄÄÄÄÄÄÄÙ
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Configurações ERP:")
aAdd (aPaineis[nPos], {})
//
cTitObj1	:=	"Obrigatoriedade de amarração de pedidos a NF"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//

cTitObj1	:=	Replicate ("X", 40);									cTitObj2	:=	"Ex: .T. ou .F."
aAdd (aPaineis[nPos][3], {2,cPcNfe,cTitObj1,1,,,,40});			aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})		 

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Verifica se o pedido está bloqueado"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aItens1	:=	{}														
aAdd (aItens1, "S=Sim")										
aAdd (aItens1, "N=Nao")
								
aAdd (aPaineis[nPos][3], {3,cRestNfe,,,,aItens1,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"TES que não precisam de vínculo com pedido"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50);									cTitObj2	:=	"Ex: 001/002/003"							
aAdd (aPaineis[nPos][3], {2,cTesPcNf,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})			
	
//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 3³
//ÀÄÄÄÄÄÄÄÄÙ
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informacoes solicitadas.")
aAdd (aPaineis[nPos], "Configuração M-Messenger")
aAdd (aPaineis[nPos], {})
//
cTitObj1	:=	"Conta para envio de e-mails"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50)
aAdd (aPaineis[nPos][3], {2,cEmConta,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//

cTitObj1	:=	"Senha para envio de e-mails"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50)
aAdd (aPaineis[nPos][3], {2,cEmSenha,cTitObj1,1,,,,50,,,,,.T.});aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	"Servidor para envio de e-mails"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50)
aAdd (aPaineis[nPos][3], {2,cRelServ,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 4³
//ÀÄÄÄÄÄÄÄÄÙ
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informacoes solicitadas.")
aAdd (aPaineis[nPos], "Beneficiamento/Devolução")
aAdd (aPaineis[nPos], {})
//

cTitObj1	:=	"CFOPs de saída que são de Beneficiamento"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50);									cTitObj2	:=	"Ex: 5102*5902*6101"							
aAdd (aPaineis[nPos][3], {2,cXmlCfBn,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"CFOPs de saída que são de Devolução"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50);									cTitObj2	:=	"Ex: 5102*5902*6101"							
aAdd (aPaineis[nPos][3], {2,cXmlCfDv,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})


//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 5³
//ÀÄÄÄÄÄÄÄÄÙ
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informacoes solicitadas.")
aAdd (aPaineis[nPos], "Conhecimento de Transporte (CT-e)")
aAdd (aPaineis[nPos], {})
//

cTitObj1	:=	"Condição de Pagamento (CT-e)"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50)																
aAdd (aPaineis[nPos][3], {2,cXmlCpCt,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {0,"",,,,,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Tipo de Entrada (CT-e)"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50)						
aAdd (aPaineis[nPos][3], {2,cXmlTeCt,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {0,"",,,,,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})

cTitObj1	:=	"Código do produto de frete (CT-e)"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	Replicate ("X", 50)						
aAdd (aPaineis[nPos][3], {2,cXmlPfCt,cTitObj1,1,,,,50});		aAdd (aPaineis[nPos][3], {0,"",,,,,,})


lRet	:=	xColWizard (aTxtApre, aPaineis, cNomWiz)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³xColWizard³ Autor ³Rafael Duram Santos    ³ Data ³21.10.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gravo os dados inseridos nos objetos no txt (.WIZ).         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet (.T.)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC -> Nome do arquivo a ser importado para um array.      ³±±
±±³          ³ExpA -> Array contendo o conteudo da importacao do TXT.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function xColWizard (aTxtApre, aPaineis, cNomeWizard)

Local 	aArea 		:=	GetArea()
Local	nInd  		:=	0
Local	nInd2 		:=	0
Local	cTexto		:=	""
//
Local	oFont
Local	oWizard
Local	cObjVar		:=	""
Local	cVar		:=	""
Local 	aVarPaineis	:=	{}
Local	nLinha		:=	0
Local	nColuna		:=	10
Local	nTamCmpDlg	:=	115
Local	lMarkCB		:=	.F.
Local	aIniWiz		:=	{}
Local	lIniWiz		:=	.T.
Local	lFim		:=	.F.
Local	nObject		:=	0
Local	lRet		:=	.T.
Local	lGetRdOnly	:=	.F.
Local	cGet1		:=	""
Local	bProcura	:=	{||}      
Local	cAlsF3		:=	""
Local	lInitPad	:= .F.
Local	bValidGet	:=	{||}
Local	aFunParGet	:=	{}
Local  lPass		:= .F.
Local  lCheck		:= .F.

	
	
Define FONT oFont NAME "Arial" SIZE 0, -11 BOLD

Define WIZARD oWizard ;
TITLE SubStr (aTxtApre[1], 1, 80);
HEADER SubStr (aTxtApre[2], 1, 80);
MESSAGE SubStr (aTxtApre[3], 1, 80);
TEXT aTxtApre[4];
NEXT {|| .T.};
FINISH {|| .T.}

For nInd := 1 To Len (aPaineis)
	CREATE PANEL oWizard  ;
	HEADER aPaineis[nInd][1];
	MESSAGE aPaineis[nInd][2];
	BACK {||.T.} ;
	NEXT {|| .T.}; 
	FINISH {|| lFim := .T.}

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Esta array aVarPaineis contem as variaveis objetos dos componentes de cada painel . Sua estrutura e a seguinte:³
	//³1-{<conteudo atribuido ao componente atraves da dialog>,<variavel do objeto componente>}                       ³
	//³2-...                                                                                                          ³
	//³3-...                                                                                                          ³
	//³.                                                                                                              ³
	//³.                                                                                                              ³
	//³OBS: As linhas do array indicam cada componente do respectivo painel.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	aAdd (aVarPaineis, {})
	//
	nLinha	:=	0
	nColuna	:=	10
	nObject	:=	0
	//
	For nInd2 := 1 To Len (aPaineis[nInd][3])
		If (nInd2%2==0)
			nColuna	:=	nTamCmpDlg+20
		Else
			nColuna	:=	10
			nLinha	+=	10
		EndIf
		//
       nTpObj		:=	Iif (aPaineis[nInd][3][nInd2][1]==Nil, 0, aPaineis[nInd][3][nInd2][1])					//Tipo do objeto = 1=SAY, 2=MSGET, 3=COMBOBOX, 4=CHECKBOX, 5=LISTBOX, 6=RADIO       (OBRIGATORIO)
       cTitObj		:=	Iif (aPaineis[nInd][3][nInd2][2]==Nil, "", OemToAnsi (aPaineis[nInd][3][nInd2][2]))	//Titulo do objeto, quando tiver. Ex: SAY(Caption), CHECKBOX.						(G=OPCIONAL, E=OBRIGATORIO)
       cPctObj		:=	Iif (aPaineis[nInd][3][nInd2][3]==Nil, "", aPaineis[nInd][3][nInd2][3])					//Picture quando for necessario. Ex: MSGET.											(G=OPCIONAL, E=OBRIGATORIO)
       cTpContObj	:=	Iif (aPaineis[nInd][3][nInd2][4]==Nil, "", aPaineis[nInd][3][nInd2][4])					//Tipo de conteudo do objeto. Ex: 1=Caracter, 2=Numerico, 3=Data.					(G=OPCIONAL, E=OBRIGATORIO)
       nDecObj		:=	Iif (aPaineis[nInd][3][nInd2][5]==Nil, 0, aPaineis[nInd][3][nInd2][5])					//Numero de casas decimais do objeto MSGET caso seja numerico.						(G=OPCIONAL, E=OBRIGATORIO)
       aItObj		:=	Iif (aPaineis[nInd][3][nInd2][6]==Nil, {}, aPaineis[nInd][3][nInd2][6])					//Itens de selecao dos objetos. Ex: COMBOBOX, LISTBOX, RADIO.					    (G=OPCIONAL, E=OBRIGATORIO)
       lMarkCB		:=	Iif (aPaineis[nInd][3][nInd2][7]==Nil, .F., aPaineis[nInd][3][nInd2][7])				//Opcao de selecao do item quando CHECKBOX. Determina se iniciara marcado ou nao.	(G=OPCIONAL, E=OBRIGATORIO)
       nNumIntObj	:=	Iif (aPaineis[nInd][3][nInd2][8]==Nil, 0, aPaineis[nInd][3][nInd2][8])					//Numero de casas inteiras quando o conteudo do objeto MSGET for numerico.			(G=OPCIONAL, E=OBRIGATORIO)
       //
       //--------------------------------------------------
       //Tratamento para casos em que eh passada posicao 9
       //--------------------------------------------------
       If (Len (aPaineis[nInd][3][nInd2])>=9) .And. !aPaineis[nInd][3][nInd2][9]==Nil
	    	lGetRdOnly	:=	aPaineis[nInd][3][nInd2][9][1]
          	cTitObj		:=	aPaineis[nInd][3][nInd2][9][2]
          	If Len(aPaineis[nInd][3][nInd2][9]) >= 3
         		lInitPad := aPaineis[nInd][3][nInd2][9][3]
          	Else
	          	lInitPad := aPaineis[nInd][3][nInd2][9][1]
          	EndIf           	
       Else
	    	lGetRdOnly	:=	.F.
      	EndIf
       //--------------------------------------------------
		//Tratamento para casos em que eh passada posicao 10
		//--------------------------------------------------
       If (Len (aPaineis[nInd][3][nInd2])>=10) .And. !aPaineis[nInd][3][nInd2][10]==Nil
			lGetFile	:=	aPaineis[nInd][3][nInd2][10]
		Else
			lGetFile	:=	.F.
		EndIf
		//--------------------------------------------------
		//Tratamento para casos em que eh passada posicao 11
		//--------------------------------------------------
		If (Len (aPaineis[nInd][3][nInd2])>=11) .And. !aPaineis[nInd][3][nInd2][11]==Nil
			cAlsF3	:=	aPaineis[nInd][3][nInd2][11]
		Else
			cAlsF3	:=	""
		EndIf
		//--------------------------------------------------
		//Tratamento para casos em que eh passada posicao 12
		//
		//Utilizado para validar o conteudo dos campos da wizard. Devera ser enviado dentro de um array o nome da funcao que
		//sera utilizada para realizar a validacao e os parametros necessarios para processar esta funcao.
		//Exemplo de utilizacao: SPEDFISCAL (SpedMntWiz)
		//--------------------------------------------------
		If (Len (aPaineis[nInd][3][nInd2])>=12) .And. !aPaineis[nInd][3][nInd2][12]==Nil
			aFunParGet	:=	aPaineis[nInd][3][nInd2][12]
		Else
			aFunParGet	:=	{}
			bValidGet	:=	{||}
		EndIf
		
		//--------------------------------------------------
		//Tratamento para casos em que eh passada posicao 13 - lPassword
		//--------------------------------------------------
		If (Len (aPaineis[nInd][3][nInd2])>=13) .And. !aPaineis[nInd][3][nInd2][13]==Nil
			lPass	:=	aPaineis[nInd][3][nInd2][13]
		Else
			lPass	:=	.F.
		EndIf
		
		//--------------------------------------------------
		//Tratamento para casos em que eh passada posicao 14 - lCheckBox
		//--------------------------------------------------
		If (Len (aPaineis[nInd][3][nInd2])>=14) .And. !aPaineis[nInd][3][nInd2][14]==Nil
			lCheck	:=	aPaineis[nInd][3][nInd2][14]
		Else
			lCheck	:=	.F.
		EndIf
		cStrIniWiz	:=	cTitObj
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se ja exisitir um .WIZ criado anteriormente carrego-o para exibicao e alteracao conforma necessidade.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		If (lIniWiz) .And. (nTpObj>=2 .And. nTpObj<=6)	//Somente objetos que geram txt.
       	//Contador somente dos objetos que irao gerar o txt para que se possa recupera-lo na ordem de exibicao dos objetos de cada painel.
	    	nObject++
	    	//No caso de CHECKBOX nao posso armazenar "" e sim logico.
	    	If (nTpObj==4)
				aAdd (aVarPaineis[nInd], {Iif (nTpObj==4, lMarkCB, ""),})
	    	Else
		   		aAdd (aVarPaineis[nInd], {"",})
	  		EndIf
			
			//Caso venha conteudo a ser utilizado pelo wizard devo desconsiderar os valores de antes e assumir sempre o default passado como parametro
	    	If (lInitPad) .And. !(Empty (cTitObj)) .And. nTpObj==2
				cStrIniWiz	:=	cTitObj
			EndIf
		ElseIf	(lIniWiz) .And. (nTpObj>=0 .And. nTpObj<=1)	//Somente objetos que NAO geram txt.
		   	aAdd (aVarPaineis[nInd], {"",})
		     	
		ElseIf !(lIniWiz) .And. (nTpObj>=0 .And. nTpObj<=6)	//Caso nao tenha um .WIZ anterior, carrego os objetos normalmente e no padrao. (Branco ou logicos).

			If (lGetRdOnly) .And. !(Empty (cTitObj)) .And. nTpObj==2
				cStrIniWiz	:=	cTitObj
			EndIf
				aAdd (aVarPaineis[nInd], {Iif (nTpObj==4, lMarkCB, ""),})
           EndIf
			//
			//Quando o tipo de objeto for SAY, devo tratar comente como informativo, ou seja, somente para exibicao na dialog.
			If (nTpObj==1)
				aVarPaineis[nInd][nInd2][2]	:=	TSay ():New (nLinha, nColuna, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+ Str (nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), oWizard:oMPanel[nInd+1],,,.F.,.F.,.F., .T., CLR_BLUE,, nTamCmpDlg, 10, .F., .F., .F., .F., .F.)
				aVarPaineis[nInd][nInd2][2]:cCaption	:=	cTitObj
			
				//Quando o tipo de objeto for tipo MSGET devo tratar os casos de terem conteudo como Caracter, Numerico ou Data.
			ElseIf (nTpObj==2)
				If (cTpContObj==1)	//Caracter
					If (lIniWiz)
						aVarPaineis[nInd][nInd2][1]	:=	cStrIniWiz + IIf(nNumIntObj > Len(cStrIniWiz),Space(nNumIntObj - Len(cStrIniWiz)),"")
					Else
						aVarPaineis[nInd][nInd2][1]	:=	Iif (!Empty (cTitObj), cTitObj, Space (nNumIntObj))
					EndIf
                
				ElseIf (cTpContObj==2)	//Numerico
					If (lIniWiz)
						aVarPaineis[nInd][nInd2][1]	:=	Val (cStrIniWiz)
					ElseIf (nDecObj==0)
						aVarPaineis[nInd][nInd2][1]	:=	Val (Replicate ("0", nNumIntObj))					
					Else
						aVarPaineis[nInd][nInd2][1]	:=	Val (Replicate ("0", nNumIntObj)+"."+Replicate ("0", nDecObj))
					EndIf
				
				ElseIf (cTpContObj==3)	//Data
					If (lIniWiz)
						aVarPaineis[nInd][nInd2][1]	:=	SToD (cStrIniWiz)
					Else
						aVarPaineis[nInd][nInd2][1]	:=	CToD ("  /  /  ")
					EndIf
					
				EndIf
				
				//Verifica se utiliza validacao do conteudo do campo na wizard. Executa bloco de codigo conforme funcao e parametros enviados
				If !Empty(aFunParGet)
					aFunparGet[2]	:=	Iif ( ValType(aFunparGet[2])=="N",	Str(aFunparGet[2]),	aFunparGet[2] )
					aAdd(aFunParGet,Alltrim ( Iif ( ValType(cTpContObj)=="N",Str(cTpContObj),cTpContObj) ) )
					bValidGet	:=	& ( '{|| ' + aFunParGet[1] + '(' + aFunParGet[2] + ',' + aFunParGet[3] + ', aVarPaineis['+Str(nInd)+']['+Str(nInd2)+']' + ') }' )
				Endif
				//aVarPaineis[nInd][nInd2][1] := cTitObj
				aVarPaineis[nInd][nInd2][2]	:=	TGet ():New (nLinha, nColuna, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+ Str (nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), oWizard:oMPanel[nInd+1], nTamCmpDlg-Iif (lGetFile, 30, 0), 9, cPctObj,bValidGet,,,,,, .T.,,,,,,,lGetRdOnly,lPass,cAlsF3)
				
				If lGetFile
					bProcura	:=	&('{|| aVarPaineis['+Str (nInd)+']['+str(nInd2)+'][1] := cGetFile ("", OemToAnsi ("Procurar"),,,,12345), Iif (Empty (aVarPaineis['+Str (nInd)+']['+str(nInd2)+'][1]), aVarPaineis['+Str (nInd)+']['+str(nInd2)+'][1] := Space (115), Nil)}')
					TButton ():New (nLinha, nColuna+nTamCmpDlg-30, OemToAnsi ('STR0104'), oWizard:oMPanel[nInd+1], bProcura, 30, 12,,, .F., .T., .F.,, .F.,,, .F.)
				EndIf

			ElseIf (nTpObj==3)		//Quando o objeto for do tipo COMBOBOX 
				If (lIniWiz)
					aVarPaineis[nInd][nInd2][1]	:=	cStrIniWiz
				EndIf
				aVarPaineis[nInd][nInd2][2]	:=	TCombobox ():New (nLinha, nColuna, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+ Str (nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), aItObj, nTamCmpDlg, 10, oWizard:oMPanel[nInd+1],,,,,,.T.)
				If cTitObj $ "1/2/3/4/5"
					aVarPaineis[nInd][nInd2][2]:Select(Val(cTitObj))
				Elseif cTitObj $ "S"
					aVarPaineis[nInd][nInd2][2]:Select(1)
				Elseif cTitObj $ "N"
					aVarPaineis[nInd][nInd2][2]:Select(2)
				Endif
			ElseIf (nTpObj==4)		//Quando o objetvo for do tipo CHECKBOX devo converter caso exista um .WIZ para booleano. 
				
		  		//
			 	aVarPaineis[nInd][nInd2][2]	:=	TCheckBox ():New (nLinha, nColuna, cTitObj, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+Str (nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), oWizard:oMPanel[nInd+1], nTamCmpDlg, 10,,,,, CLR_BLUE,,,.T.)
			
			ElseIf (nTpObj==6)
				If (lIniWiz)
					aVarPaineis[nInd][nInd2][1]	:=	Val (cStrIniWiz)
				EndIf
				aVarPaineis[nInd][nInd2][2]	:=	TRadMenu ():New (nLinha, nColuna, aItObj, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), oWizard:oMPanel[nInd+1],,,,,,,, nTamCmpDlg, 10,,,, .T.)
			EndIf	
		Next (nInd2)
	Next (nInd)
	//
	Activate WIZARD oWizard Centered
	//
	//lFim indica se o botao fim foi pressionado. .T.=Sim ou .F.=Nao.
	If (lFim)
		GravaParam (cNomeWizard, aVarPaineis, aPaineis)
	Else
		lRet	:=	.F.
	EndIf
	//
	RestArea(aArea)
Return (lRet)


// Funcao de gravacao do arquivo .CFP
Static Function GravaParam(cNomeWizard, aVarPaineis, aPaineis)

	Local	lRet			:=	.T.
	Local	cConteudo		:=	""
	Local	cFile			:=	cNomeWizard+".CFP"
	Local	cArqBkp			:=	StrTran	(cFile,	".CFP",	".#FP")
	Local	nInd			:=	0
	Local	nInd2			:=	0
	Local	nQtdCasasInt	:=	0
	Local	nQtdCasasDec	:=	0
	Local	nTipObj			:=	0
	Local	nCtdObj			:=	1
	Local	nPadR			:=	0
	Local  aWizard		:= {}
	//
	If (File (cFile))
		If File (cArqBkp)
			FErase (cArqBkp)
		Endif
		FRename (cFile, cArqBkp)
	Endif
	nHandle	:=	MsFCreate (cFile)
	//
	For nInd := 1 To Len (aVarPaineis)
		//
		nCtdObj		:=	1
		cConteudo	:=	"{PAINEL"+StrZero (nInd, 3)+"}"+Chr (13)+Chr (10)
		FWrite (nHandle, cConteudo, Len (cConteudo))
		//
		For nInd2 := 1 To Len (aVarPaineis[nInd])
			nQtdCasasInt	:=	aPaineis[nInd][3][nInd2][8]
			nQtdCasasDec	:=	Iif(aPaineis[nInd][3][nInd2][5]<>NIL,aPaineis[nInd][3][nInd2][5],0)
			nTipObj			:=	aPaineis[nInd][3][nInd2][1]
			//
			//Tratamento para gravacao de objetos com retorno logigos, tipo CHECKBOX
			If (ValType (aVarPaineis[nInd][nInd2][1])=="L")
				If (aVarPaineis[nInd][nInd2][1])
					cConteudo	:=	"T"+Chr (13)+Chr (10)
				Else
					cConteudo	:=	"F"+Chr (13)+Chr (10)
				EndIf
				nPadR	:=	1
				
			//Tratamento da gravacao do objeto GET com conteudo do tipo DATA
			ElseIf (ValType (aVarPaineis[nInd][nInd2][1])=="D")
				cConteudo	:=	DToS (aVarPaineis[nInd][nInd2][1])+Chr (13)+Chr (10)
				nPadR		:=	8
				
			//tratamento da gravacao do objeto GET com conteudo NUMERICO+CASAS DECIMAIS.
			ElseIf (ValType (aVarPaineis[nInd][nInd2][1])=="N")
				If nTipObj==6
					cConteudo	:=	StrZero (aVarPaineis[nInd][nInd2][1], 3, 0)+Chr (13)+Chr (10)
					nPadR	:=	3
				ElseIf (nQtdCasasDec==0)
					cConteudo	:=	StrZero (aVarPaineis[nInd][nInd2][1], nQtdCasasInt, 0)+Chr (13)+Chr (10)
					nPadR	:=	nQtdCasasInt				
				Else
					cConteudo	:=	StrZero (aVarPaineis[nInd][nInd2][1], nQtdCasasInt+nQtdCasasDec+1, nQtdCasasDec)+Chr (13)+Chr (10)	//O 1 eh por causa do ponto Ex: 99.99
					nPadR	:=	nQtdCasasInt+nQtdCasasDec+1
				EndIf
								
			Else
				//Tratamento do objeto GET para conteudos CARACTER onde devera menter a quantidade de casas na gravacao para que nao
				//	ocasione problema de truncagem no momendo da recuperacao das informacoes para exibicao no CFP.
				If (nQtdCasasInt<>Nil .And. nQtdCasasInt>0)
					cConteudo	:=	SubStr (aVarPaineis[nInd][nInd2][1], 1, nQtdCasasInt)+Chr (13)+Chr (10)
					nPadR		:=	nQtdCasasInt
				Else
					cConteudo	:=	aVarPaineis[nInd][nInd2][1]+Chr (13)+Chr (10)
					nPadR		:=	Len (aVarPaineis[nInd][nInd2][1])
				EndIf

			EndIf
			//
			If (nTipObj>1)
				cConteudo	:=	"{OBJ"+StrZero (nCtdObj++, 3)+";"+AllTrim (StrZero (nPadR, 3))+"}"+cConteudo
				FWrite (nHandle, cConteudo, Len (cConteudo))
			EndIf
		Next (nInd2)
	Next (nInd)
	//
	If (nHandle>=0)
		FClose (nHandle)
	Endif

// Coletagem dos campos atraves do array aWizard
xColLeWiz(cNomeWizard,@aWizard,.T.)


// Atualização de parâmetros Painel 1

PutMV("MV_AMBCTEC",aWizard[1,1])
PutMV("MV_AMBICOL",aWizard[1,2])
PutMV("MV_CONFALL",aWizard[1,3])
PutMV("MV_DOCSCOL",aWizard[1,4])
PutMV("MV_SPEDCOL",aWizard[1,5])
PutMV("MV_SPEDURL",aWizard[1,6])
PutMV("MV_NRETCOL",aWizard[1,7])


If aWizard[1,10] $ "T" // Senha exclusiva
	DbSelectArea("SX6")
	DbSetOrder(1)
	If MsSeek(FWCodFil()+"MV_PASSCOL")
		PutMV("MV_USERCOL",aWizard[1,8])
		PutMV("MV_PASSCOL",aWizard[1,9])
	Else
		Reclock("SX6",.T.)
		SX6->X6_FIL		:= FWCodFil()
		SX6->X6_VAR		:= "MV_USERCOL"
		SX6->X6_TIPO		:= "C"
		SX6->X6_DESCRIC	:= "Informar o usuário TOTVS Colaboração"
		SX6->X6_DSCSPA	:= "Informar el usuario TOTVS Colaboración"
		SX6->X6_DSCENG	:= "Inform the user TOTVS Collaboration"
		SX6->X6_PROPRI	:= "S"
		SX6->X6_PYME		:= "S"
		SX6->X6_CONTEUD	:= aWizard[1,8]				
		SX6->(MsUnlock())
		
		Reclock("SX6",.T.)
		SX6->X6_FIL		:= FWCodFil()
		SX6->X6_VAR		:= "MV_PASSCOL"
		SX6->X6_TIPO		:= "C"
		SX6->X6_DESCRIC	:= "Informar a senha TOTVS Colaboração"
		SX6->X6_DSCSPA	:= "Informar la seña TOTVS Colaboración"
		SX6->X6_DSCENG	:= "Inform the password TOTVS Collaboration"
		SX6->X6_PROPRI	:= "S"
		SX6->X6_PYME		:= "S"
		SX6->X6_CONTEUD	:= aWizard[1,9]				
		SX6->(MsUnlock())			
	Endif
Else // Senha compartilhada
	DbSelectArea("SX6")
	DbSetOrder(1)
	//Deleta parametros exclusivos, caso tenha optado pela senha compartilhada
	If MsSeek(FWCodFil()+"MV_USERCOL")
		Reclock("SX6",.F.)
		SX6->(DbDelete())
		SX6->(MsUnlock())
	Endif	
	If MsSeek(FWCodFil()+"MV_PASSCOL")
		Reclock("SX6",.F.)
		SX6->(DbDelete())
		SX6->(MsUnlock())
	Endif
	PutMV("MV_USERCOL",aWizard[1,8])
	PutMV("MV_PASSCOL",aWizard[1,9])
Endif


// Atualização de parâmetros Painel 2

PutMV("MV_COMCOL1",aWizard[2,1])

If GetNewPar("MV_COMCOLD",66)<>66
	PutMV("MV_COMCOLD",aWizard[2,2])
Endif

PutMV("MV_COMCOL2",aWizard[2,3])

// Atualização de parâmetros Painel 3

PutMV("MV_PCNFE"  ,aWizard[3,1])
PutMV("MV_RESTNFE",aWizard[3,2])
PutMV("MV_TESPCNF",aWizard[3,3])


// Atualização de parâmetros Painel 4

PutMV("MV_EMCONTA",aWizard[4,1])
PutMV("MV_EMSENHA",aWizard[4,2])
PutMV("MV_RELSERV",aWizard[4,3])


// Atualização de parâmetros Painel 5

PutMV("MV_XMLCFBN",aWizard[5,1])
PutMV("MV_XMLCFDV",aWizard[5,2])

// Atualização de parâmetros Painel 6

PutMV("MV_XMLCPCT",aWizard[6,1])
PutMV("MV_XMLTECT",aWizard[6,2])
PutMV("MV_XMLPFCT",aWizard[6,3])

Return lRet


// Funcao de verificacao da aplicacao dos Updates TOTVS Colaboração
Static Function VerifApUpd()

Local aVerAplic := {}

// Verifica aplicacao do U_UPDCOM19
If SC7->(FieldPos("C7_TPCOLAB")) > 0 .And. SC7->(FieldPos("C7_IDTSS")) > 0
	Aadd(aVerAplic,"Aplicado")
Else
	Aadd(aVerAplic,"Não aplicado ou desatualizado")
Endif

// Verifica aplicacao do NFE11R102
If !Empty(GetNewPar("MV_SPEDCOL",""))
	Aadd(aVerAplic,"Aplicado")
Else
	Aadd(aVerAplic,"Não aplicado ou desatualizado")
Endif

// Verifica aplicacao do NFE11R105
If !Empty(GetNewPar("MV_AMBICOL",""))
	Aadd(aVerAplic,"Aplicado")
Else
	Aadd(aVerAplic,"Não aplicado ou desatualizado")
Endif

Return aVerAplic


// Leitura do arquivo wizard para montagem do array aWizard
Function xColLeWiz (cArqIni, aIniWiz, lSubStr)
	Local 		cIni		:=	cArqIni+".CFP"
	Local 		nI			:=	0
	Local 		nJ			:=	0
	Local		lRet		:=	.T.
	Local		nPadR		:=	0
	//
	Default	lSubStr	:=	.F.
	//
	If !File (cIni)
		lRet	:=	.F.
	Else
		FT_FUse(cIni)
		FT_FGoTop()
		While ( !FT_FEof() )
			cLinha := FT_FReadLn()
			If ("PAINEL"$cLinha)
				aAdd (aIniWiz, {})
			Else
				aAdd (aIniWiz[Len (aIniWiz)], cLinha)
			EndIf
			FT_FSkip()
		Enddo		
		FT_FUse()	
	Endif
	//
	If (lSubStr)
		For nJ := 1 To Len (aIniWiz)
			For nI := 1 To Len (aIniWiz[nJ])			
				If (SubStr (aIniWiz[nJ][nI], 8, 1)==";")
					nPadR	:=	Val (SubStr (aIniWiz[nJ][nI], 9, 3))
					aIniWiz[nJ][nI]	:=	SubStr (aIniWiz[nJ][nI], 13, nPadR)
				Else
					aIniWiz[nJ][nI]	:=	SubStr (aIniWiz[nJ][nI], 9)
				EndIf
			Next (nI)
		Next (nJ)
	EndIf
Return (lRet)

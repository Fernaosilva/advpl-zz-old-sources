#INCLUDE "Protheus.ch"
#INCLUDE "ApWizard.ch" 
#INCLUDE "GCPA005.ch" 

#DEFINE REMANESCENTE	13
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA005 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para controle do fluxo do Edital                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GCPA005(cAlias,nRecNo,nOpc)
Local cPasso      := CO1->CO1_PASSO  // controla o passo do processo de edital
Local cVersao     := Alltrim(CO1->CO1_VERSAO) // Versao do Edital
Local cTelaPasso  := ""  // indica qual tela de passo mostrar
Local aRet        := {}  // array com com o conteudo da funcao parambox
Local aParametros := {}  // array com os parametros para funcao parambox
Local aResumo     := {}  // array com os dados para mostrar na tela de resumo
						 // aResumo = {1=nTela, 2=cTexto, 3=bBloco_Preechimento, 4=cConteudo}
Local aMsgs       := {} 
Local lOk         := .F.
Local cTexto      := ""
Local cProxPasso  := cPasso  // proximo passo, inicia com o mesmo do atual
Local nPanel      := 1   // variavel para controle de quantidade e panels no wizard
Local cTitulo     := STR0001  + Alltrim(CO1->CO1_CODEDT) //"Andamento do Edital - Controle: "
Local cTit1       := STR0002 +If(Empty(CO1->CO1_CODEDT),STR0003, Alltrim(CO1->CO1_CODEDT))+STR0004+Alltrim(CO1->CO1_NUMPRO) + Iif(Empty(cVersao),"",STR0005+cVersao) //"Nr. Licitação: " ## "Inexistente"##"   Nr. Processo: "##"   Versao: "
Local cTit2       := STR0006 //"Preecha as informações abaixo." 
Local bVoltar     := {|| .F.}  // codeblock para executar no botao voltar
Local bAvancar    := {|| .F.}  // codeblock para executar no botao avancar
Local bFinalizar  := {|| .F.}  // codeblock para executar no botao finalizar
Local bConfirmar  := {|| .F.}  // codeblock para executar no botao finalizar (configurar por passo)
Local cEtapa      := CO1->CO1_ETAPA
Local cEtapaGera  := CO1->CO1_COPC
Local cDescEtapa  := ""                         
Local lContrato   := .F.  // se gera contrato
Local lPedCompra  := .F.  // se gera pedido de compra
Local lPedVenda   := .F.  // se gera pedido de venda
Local lPedManu    := .F.  // se gera pedido manual
Local lTermoHomo  := .F.  // se vai gerar termo de homologacao
Local lDespacho   := .F.
Local lExtrHomo   := .F.
Local lGanhador   := .F.
Local lGravaCO1   := .F.
Local lRetorno	  := .F. 
Local lTermo      := .F.   
Local lRe		  := .T.
Local lAtaSRP	  := .F.
Local aRetorno    := {.F.,""}
Local aGrvCO1     := {}
Local aGrvCO7     := {}
Local cCO7Acao    := ""
Local cCO7Obs001  := ""
Local cCO7Obs002  := ""
Local cCO7Obs003  := ""
Local cCO7Obs004  := ""
Local cCO7Obs005  := ""
Local cCO7Obs006  := ""
Local cAltDatEtapa:= GetMv("MV_GCPALDT") 
Local bPublicacao 
Local oPanel
Local oMemo
Local nX       
Local lUser		  := .F.
Local lPrjCni := FindFunction("ValidaCNI") .And. ValidaCNI()                                                    
Local cPerArea:= GetMv("MV_GCPPARE") //SuperGetMv("MV_GCPPARE",,.F.) 

Private aParamBox   := {}  // array com os arrays para montar os parambox
                          // aParamBox = {1=aParam_Parambox, 2=aRet_Parambox , 3=bBotao_Voltar, 4=bBotao_Avancar, 5=aArray_Resumo, 6=lParambox(usa ou nao parambox)}
Private aPanels     := {}  // array contendo pilha com a sequencia de telas usada ( funcao GCP05Next e GCP05Back )
Private cResumo     := ""  // texto para apresentar na tela de resumo do wizard com os dados preechidos
Private nBack       := 1   // variavel para qual tela voltar
Private nNext       := 0   // variavel para qual tela avancar
Private lPrgExt     := .F.
Private lPC         := .F.
Private cMsgDatas   := ""  // mensagem de alerta de datas
Private	aGanhadores := {}  // array com os codigos dos fornecedores ganhadores (segundo item do array)
Private	aFracassados:= {}  // array com a situacao dos itens fracassados
Private bGanhador   := {|| .T.}  // bloco para chamar tela de ganhadores
Private cTxtFor     := If(CO1->CO1_MODALI=="LL",STR0007,STR0008)//"Clientes"##"Fornecedores"
Private bFuncoes    := {|| GCP05LDat("04",dDataBase,@cMsgDatas) }  // bloco para execucao de funcoes
Private bSemFunc    := {|| Empty(cMsgDatas:="")}   // bloco para zerar os campos das funcoes
Private oWizard          // objeto do wizard
Private dDataOri    := dDataBase
Private lRemanescente := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Atualiza os arquivos de HELP                                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX5->(MsSeek(xFilial("SX5") + "LE"+ cEtapa ))
cDescEtapa := Alltrim( SX5->(X5Descri()) )

IncHelp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Verifica se pode utilizar a função "Prorrogacao do Edital" para edital que nao e SRP ³                                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IsInCallStack("GCPA05SRP") .And. (CO1->CO1_SRP = "2" .Or. CO1->CO1_SRP = "N")  
	Help("",1,"GCPA005SRP",,'Edital não é um SRP. Utilize a função "Andamento" do Edital',4,1)  
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Verifica se o Edital SRP esta vencido, nao permitindo utilizar a funcao "Andamento" ³                                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(IsInCallStack("GCPA05SRP")) 
	If CO1->CO1_ETAPA == "AP"    
		Help(" ",1,"GCP05SRP") // "Não é possível utilizar nesta etapa
		Return
	EndIf
Else
	If CO1->CO1_ETAPA == "AP"
		cPasso 		:= "76"
		cTelaPasso	:= "76"	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Verifica se pode classificar o edital                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == REMANESCENTE

	GCP05AjSX6()

	If	Empty(SuperGetMV("MV_REMADT",," "))
		Help("",1,"GCP05REMADT",,STR0245,4,1)	//"Parâmetro MV_REMADT não informado."
		Return(.F.)
	EndIf

	If	Empty(SuperGetMV("MV_REMFOR",," "))
		Help("",1,"GCP05REMFOR",,STR0246,4,1)	//"Parâmetro MV_REMFOR não informado."
		Return(.F.)
	EndIf

	If CO1->CO1_ETAPA $ "PE,CE,AC,AD,AS,ED,GP,HO,JR,PB,PX,TP,AP,PR,MP" 
		Help(" ",1,"GCP05RV")// "Não é possível utilizar o processo de Remanescente nessa etapa."
		lRe := .F.
	Else
		lRemanescente := .T.
		
		lRe := GCPA05VlRe(CO1->CO1_CODEDT,CO1->CO1_NUMPRO)
	Endif    
	
	If lRe
		GCPA05Rem(cAlias,nRecNo,nOpc,lRemanescente)
		
		Return  
	Else
		Return (.F.)    
	EndIf

Else
	//-- nao permite classificacao de edital ja encerrado ou pedido de compras gerado
	//-- Inserido Status de Edital Cancelado -> "CE"
	If CO1->CO1_ETAPA $ "PR,PE,PC,FV,CO,PM,CE"  
		Help(" ",1,"GCP05ETP")// "Somente edital em aberto poderá ser classificado"
		Return
	Endif                               
Endif                                       

dbSelectArea("CO2")
dbSetOrder(2)
dbSeek(xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO)

If Eof()
	Help(" ",1,"GCP05EOF")// "Não foram lançados produtos para este Edital. Ele não pode ser classificado."
	Return
Endif                                                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³por Eduardo Dias em 01 de Marco de 2012 - Validacao Etapa X Usuario  ³
//³Valida se o usuário logado tem permissão para dar andamento na etapa ³
//³em que encontra-se o edital                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPerArea 
	dbSelectArea("CO4")
	dbSetOrder(3) //CO4_USU1
	dbSeek(xFilial("CO4")+RetCodUsr())      
	
	While CO4->(!EOF()) .And. CO4->(CO4_FILIAL+CO4_USU1) == xFilial("CO4")+RetCodUsr()
		If !(CO1->CO1_ETAPA $ CO4->CO4_ETAPAS)     
			lUser := .F.		
		Else
			lUser := .T.		
			Exit
		EndIf
		CO4->(dbSkip())	
	End     
	
	If lUser 
		dbSelectArea("CO4")
		dbSetOrder(4) //CO4_USU2
		dbSeek(xFilial("CO4")+RetCodUsr())      
		                   
		While CO4->(!EOF()) .And. CO4->(CO4_FILIAL+CO4_USU2) == xFilial("CO4")+RetCodUsr()
			If !(CO1->CO1_ETAPA $ CO4->CO4_ETAPAS)    
				lUser := .F.		
			Else
				lUser := .T.		
				Exit
			EndIf
			CO4->(dbSkip())	
		End     
  	EndIf

	If !lUser 
		Help(" ",1,"GCP05NOAN")
		Return
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Carrega parametros para montagens das telas do wizard confome o passo                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Empty(cPasso)
	cPasso := "01"
Endif 

cTelaPasso := cPasso

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada intervir no andamento do edital  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
If (ExistBlock("GCPA05CO"))
	lRet := ExecBlock("GCPA05CO",.F.,.F.,{cPasso})   
	If Valtype(lRet) == "L" .And. !lRet 
		Return
	EndIf
EndIf

//-- controle para uso de telas iguais em passos diferentes
If cPasso == "10"
	cTelaPasso := "03"

ElseIf cPasso == "14"
	cTelaPasso := "03"

ElseIf cPasso == "17"
	cTelaPasso := "03"

ElseIf cPasso == "21"
	cTelaPasso := "03"

ElseIf cPasso == "27"
	cTelaPasso := "03"

ElseIf cPasso == "31" .And. CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "AA"
	cPasso := "43" // Mostra tela de Sistema registro de preço -> "40"
	cTelaPasso := "43" // Mostra tela de Sistema registro de preço -> "40"  
ElseIF cPasso == "01" .and. CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR"
	cPasso := "29"
	cTelaPasso := "29"                                             

ElseIF cPasso == "45"
	cTelaPasso := "44"

ElseIF cPasso == "49"
	cTelaPasso := "15" //"03" Solicitacao CNI

ElseIF cPasso == "50"
	cTelaPasso := "18"

ElseIF cPasso == "52"
	cTelaPasso := "03" 
	
ElseIF cPasso == "53"
	cTelaPasso := "18"

ElseIF cPasso == "55"
	cTelaPasso := "03" 
	
ElseIF cPasso == "56"
	cTelaPasso := "18"

ElseIF cPasso == "57"
	cTelaPasso := "03" 
	
ElseIF cPasso == "58"
	cTelaPasso := "18"

ElseIF cPasso == "59"
	cTelaPasso := "54"
	
ElseIF cPasso == "60"
	cTelaPasso := "03" 
	
ElseIF cPasso == "61"
	cTelaPasso := "18"	
Endif
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Verifica se para a etapa atual, solicita a alteracao da database                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CO1->CO1_ETAPA $ cAltDatEtapa
	If !GCPA05DtClas() // Se cancelado a tela de data do andamento, saira da tela.
		Return
	EndIf
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Aprovacao - Rubrica Juridico e Indica comissao                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTelaPasso == "01"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_RUBRIC=="S",.T.,.F.))  // rubrica juridico
	AAdd(aRet,CO1->CO1_DTRUBR)  // data rubrica
	AAdd(aRet,If(CO1->CO1_COMISS=="S",.T.,.F.)) 	// indicado comissao
	AAdd(aRet,CO1->CO1_DTCOMI)	 // data comissao
	AAdd(aRet,If(CO1->CO1_VALREQ=="S",.T.,.F.)) 	// validacao requisitante
	AAdd(aRet,CO1->CO1_DVLREQ)	 // data val. requisitante
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0009,aRet[1],60,,.F.}) //"Rubrica jurídico"
	AAdd(aParametros,{1,STR0010,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data rubrica"
	AAdd(aParametros,{5,STR0011,aRet[3],60,,.F.})//"Indicado comissão"
	AAdd(aParametros,{1,STR0012,aRet[4],"@D","Valdtdig(aRet[4])","","",50,.F.})//"Data indicação"	
	AAdd(aParametros,{5,STR0154,aRet[5],60,,.F.})//"Validacao Requisitante"
	AAdd(aParametros,{1,STR0155,aRet[6],"@D","Valdtdig(aRet[6])","","",50,.F.})//"Data Validacao"	  
	AAdd(aParametros,{1,STR0149,aRet[7],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0009 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Rubrica jurídico" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0010 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data rubrica"
	AAdd(aResumo,{2, STR0011 + ": ", {|xRet| If(xRet[3]==.T.,STR0013,STR0014)}, "" })//"Indicado comissão"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0012 + ": ", {|xRet| DtoC(xRet[4])}, "" })//"Data indicação"
	AAdd(aResumo,{2, STR0154 + ": ", {|xRet| If(xRet[5]==.T.,STR0013,STR0014)}, "" })//"Validacao Requisitante"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0155 + ": ", {|xRet| DtoC(xRet[6])}, "" })//"Data Validacao"
	AAdd(aResumo,{2, STR0149 + ": ", {|xRet| AllTrim(xRet[7]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // aprovacao
	AAdd(aRet,CO1->CO1_DTAPRO)	 // data aprovacao
	AAdd(aRet, Space(200) )      // observacoes     	
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0015,aRet[1],{STR0013,STR0014},50,"",.F.})//"Chancela do edital pela autoridade competente"
	AAdd(aParametros,{1,STR0016,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da chancela"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0015 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Chancela do edital pela autoridade competente"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0016 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da chancela"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Exige caucao e/ou contrato                                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "02"
	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	If !CO1->CO1_MODALI == "PG"
		AAdd(aRet,If(CO1->CO1_CAUCAO=="S",.T.,.F.))  // paticipar
		AAdd(aRet,If(CO1->CO1_CONTRA=="S",.T.,.F.))  // contrato
		AAdd(aRet, Space(200) ) 					 // observacoes     
	Else
		AAdd(aRet,If(CO1->CO1_CONTRA=="S",.T.,.F.))  // contrato
		AAdd(aRet, Space(200) ) 					 // observacoes	
	EndIf

	//-- array com a configuracao do parambox
	If !CO1->CO1_MODALI == "PG"
		AAdd(aParametros,{5,STR0223,aRet[1],120,,.F.}) //"Exige garantia para participar da licitação"
		AAdd(aParametros,{5,STR0224,aRet[2],120,,.F.}) //"Exige garantia de contrato"
		AAdd(aParametros,{1,STR0149,aRet[3], "","","","",150,.F.})//"Obs"               	
	Else 
		AAdd(aParametros,{5,STR0224,aRet[1],120,,.F.}) //"Exige garantia de contrato"
		AAdd(aParametros,{1,STR0149,aRet[2], "","","","",150,.F.})//"Obs"               		
	EndIf
	
    //-- array com os dados para tela de resumo
	If !CO1->CO1_MODALI == "PG"	
		AAdd(aResumo,{1, STR0223 + ": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Exige garantia para participar da licitação"
		AAdd(aResumo,{1, STR0224 + ": ", {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Exige garantia de contrato"
		AAdd(aResumo,{1, STR0149 + ": " , {|xRet| xRet[3] }, "" })//"Obs"	
	Else
		AAdd(aResumo,{1, STR0224 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Exige garantia de contrato"
		AAdd(aResumo,{1, STR0149 + ": " , {|xRet| xRet[2] }, "" })//"Obs"		
	EndIf
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T.}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao	                                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "03"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cTipDat := ""
	If cPasso == "03"
		cTipDat := "01"
	Endif	
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	If ! Empty(cTipDat)
		bPublicacao := {|| GCP05LDat(cTipDat,aParamBox[1,2][2],@cMsgDatas) }
	Else
		bPublicacao := {|| .T. } 
	Endif	
	
	//-- array com o retorno do parambox
	AAdd(aRet,0) // Etapa
	AAdd(aRet,CtoD(""))  // data publicacao
	AAdd(aRet,Space(200)) // Jornais
	If CO1->CO1_PASSO != "21" 
		If cPasso == "10"
			aAdd(aRet,"  :  ")
		Else
			AAdd(aRet,CtoD(""))   // data de abertura do edital
		EndIf
	End
	If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")  
		If cPasso == "10"
			AAdd(aRet,Space(200)) // observacao
		Else
			AAdd(aRet, "  :  ")   // hora de abertura do edital
		EndIf
	End                            
	AAdd(aRet,Space(200)) // observacao
	           
	//-- array com a configuracao do parambox
	//FSW - Verificação de tipo de Modalidade
	If CO1->CO1_PASSO != "21"             
		If cPasso == "10"
			AAdd(aParametros,{9, STR0019 + STR0261 ,aRet[1],,})
		ElseIf !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")   
			AAdd(aParametros,{9, STR0019 + cDescEtapa ,aRet[1],,}) //"Etapa: "
        Else
	        AAdd(aParametros,{9, STR0019 + STR0099 ,aRet[1],,}) //"Etapa: "
        End
		AAdd(aParametros,{1, STR0020,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data Publicação"
		AAdd(aParametros,{1, STR0022,aRet[3],"@!","","","",130,.F.})//"Jornais"
			
		If CO1->CO1_MODALI $ "CC,CV,TP"
			AAdd(aParametros,{1, STR0248,aRet[4],"@D","Valdtdig(aRet[4])","","",60,.F.})//"Data Evento"
			AAdd(aParametros,{1, STR0249,aRet[5],"@R 99:99","GCP02Hr()","","",50,.F.})//"Hora Evento" - Incluso a validacao da hora GCP02Hr() no Wizard
			AAdd(aParametros,{1, STR0021,aRet[6],"@!","","","",130,.F.})//"Observação"	
		Else
			If cPasso != "10"
				AAdd(aParametros,{1, STR0151,aRet[4],"@D","Valdtdig(aRet[4])","","",60,.F.})//"Publ. do extrat. de contrat."
			EndIf
			If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")  
				AAdd(aParametros,{1, STR0260,aRet[5],"@R 99:99","GCP02Hr()","","",50,.F.})// "Hora Publicação" 
				AAdd(aParametros,{1, STR0021,aRet[6],"@!","","","",130,.F.})//"Observação"			
			Else
				AAdd(aParametros,{1, STR0021,aRet[5],"@!","","","",130,.F.})//"Observação"			
			End
		EndIf
	Else     
		AAdd(aParametros,{9, STR0019 + cDescEtapa ,aRet[1],,}) //"Etapa: "
		AAdd(aParametros,{1, STR0020,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data Publicação"
		AAdd(aParametros,{1, STR0022,aRet[3],"@!","","","",130,.F.})//"Jornais"
		AAdd(aParametros,{1, STR0169,aRet[4],"@R 99:99","GCP02Hr()","","",50,.F.})//"Hr. Abertura Licitacao"
		AAdd(aParametros,{1, STR0021,aRet[5],"@!","","","",130,.F.})//"Observação"
	EndIf
	//FSW
    //-- array com os dados para tela de resumo                                       
	If CO1->CO1_PASSO != "21"
		If cPasso == "10"
			AAdd(aResumo,{1, STR0019 + STR0261 , {|xRet| Alltrim(xRet[1])}, "" })//"Etapa: "
		Else               
	    	AAdd(aResumo,{1, STR0019 +": " , {|xRet| Alltrim(xRet[1])}, "" })//"Etapa: "	
	    EndIf
		AAdd(aResumo,{1, STR0020 +": " , {|xRet| DtoC(xRet[2])}, "" })//"Data Publicação"
		AAdd(aResumo,{1, STR0022 +": " , {|xRet| Alltrim(xRet[3])}	, "" })//"Jornais"
		If CO1->CO1_MODALI $ "CC,CV,TP"
			AAdd(aResumo,{1, STR0248 +": " , {|xRet| DtoC(xRet[4])}		, "" }) //"Dt. Abertura Licitacao"
			AAdd(aResumo,{1, STR0249 +": " , {|xRet| xRet[5]}			, "" })//"Hr. Abertura Licitacao"
			AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[6])}	, "" })//"Observação"
		Else
			If cPasso != "10"
				AAdd(aResumo,{1, STR0151 +": " , {|xRet| DtoC(xRet[4])}		, "" })//"Dt. Abertura Edital"
				If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")  
					AAdd(aResumo,{1, STR0260 +": " , {|xRet| xRet[5]}			, "" })//"Hr. Abertura Edital"
					AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[6])}	, "" })//"Observação"       
				Else
					AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[5])}	, "" })//"Observação"       			
				End
			Else
				AAdd(aResumo,{1, STR0260 +": " , {|xRet| xRet[4]}			, "" })//"Hora Publicao"
				AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[5])}	, "" })//"Observação"
			EndIf
		End	
	Else
	    AAdd(aResumo,{1, STR0019 +": " , {|xRet| Alltrim(xRet[1])}, "" })//"Etapa: "
		AAdd(aResumo,{1, STR0020 +": " , {|xRet| DtoC(xRet[2])}, "" })//"Data Publicação"
		AAdd(aResumo,{1, STR0022 +": " , {|xRet| Alltrim(xRet[3])}	, "" })//"Jornais"	
		AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[4])}	, "" })//"Observação" 		
	Endif
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {2} /*aCampo*/, {CtoD("")} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, bPublicacao /*bFuncaoT*/, bPublicacao /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP03() }
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Impugnou ou questionou ate a data - PREGAO                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "04"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes    := {|| GCP05LDat("04",dDataBase,@cMsgDatas) }
	bSemFunc    := {|| Empty(cMsgDatas:="")}
	
	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // rubrica juridico
	AAdd(aRet,.F.) 	// indicado comissao
	AAdd(aRet,Space(200))   // observacoes     	
               
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0023,aRet[1],70,,.F.}) //"Impugnou"
	AAdd(aParametros,{5,STR0024,aRet[2],70,,.F.}) //"Questionou até a data" 
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0023 + ": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Impugnou"#"Sim" # "Não"
	AAdd(aResumo,{1, STR0024 + ": ", {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Questionou até a data" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1,2} /*aCampo*/, {.T.,.T.} /*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) } 
		
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}   
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,1)   // acao
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0025,aRet[1],{STR0026,STR0027,STR0028,STR0029},100,,.F.})//"Qual ação"##"Revoga"##"Retorna para alteração do edital"##"Revoga / Contratação direta"##"Continua na próxima etapa"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0025 + ": " , {|xRet| Eval({|x,y| x[y]},{STR0026,STR0027,STR0028,STR0029},xRet[1])}, "" })//"Qual ação"##"Revoga"##"Retorna para alteração do edital"##"Revoga / Contratação direta"##"Continua na próxima etapa"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {3} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/ , /*bFuncaoT*/, /*bFuncaoF*/ ) }  
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Impugnou ou questionou ate a data - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "05"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes  := {|| GCP05LDat("04",dDataBase,@cMsgDatas) }
	bSemFunc   := {|| Empty(cMsgDatas:="")}
	
	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // rubrica juridico
	AAdd(aRet,.F.) 	// indicado comissao
	AAdd(aRet,Space(200))   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0023,aRet[1],70,,.F.}) //"Impugnou"
	AAdd(aParametros,{5,STR0024,aRet[2],70,,.F.}) //"Questionou até a data" 
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0023 + ": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Impugnou"#"Sim" # "Não"
	AAdd(aResumo,{1, STR0024 + ": ", {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Questionou até a data" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"

	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1,2} /*aCampo*/, {.T.,.T.} /*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) } 
		
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,1)   // acao
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0025,aRet[1],{STR0026,STR0027,STR0028,STR0029},100,,.F.})//"Qual ação"##"Revoga"##"Retorna para alteração do edital"##"Revoga / Contratação direta"##"Continua na próxima etapa"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0025 + ": " , {|xRet| Eval({|x,y| x[y]},{STR0026,STR0027,STR0028,STR0029},xRet[1])}, "" })//"Qual ação"##"Revoga"##"Retorna para alteração do edital"##"Revoga / Contratação direta"##"Continua na próxima etapa"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Impugnou ou questionou ate a data - LEILAO VENDAS                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "06"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes  := {|| GCP05LDat("04",dDataBase,@cMsgDatas) }
	bSemFunc   := {|| Empty(cMsgDatas:="")}
	
	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // rubrica juridico
	AAdd(aRet,.F.) 	// indicado comissao
	AAdd(aRet,Space(200))   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0023,aRet[1],70,,.F.}) //"Impugnou"
	AAdd(aParametros,{5,STR0024,aRet[2],70,,.F.}) //"Questionou até a data" 
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0023 + ": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Impugnou"#"Sim" # "Não"
	AAdd(aResumo,{1, STR0024 + ": ", {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Questionou até a data" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1,2} /*aCampo*/, {.T.,.T.} /*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) } 
		
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,1)   // acao
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0025,aRet[1],{STR0026,STR0027,STR0028,STR0029},100,,.F.})//"Qual ação"##"Revoga"##"Retorna para alteração do edital"##"Revoga / Contratação direta"##"Continua na próxima etapa"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0025 + ": " , {|xRet| Eval({|x,y| x[y]},{STR0026,STR0027,STR0028,STR0029},xRet[1])}, "" })//"Qual ação"##"Revoga"##"Retorna para alteração do edital"##"Revoga / Contratação direta"##"Continua na próxima etapa"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Houve Recurso - PREGAO                                                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "07"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParametros := {}
	aRet        := { 1 }
	aResumo     := {}
	aGanhadores := {}
	lGanhador  := .T.
	bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[2,2],.T.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT)}

	dbSelectArea("CO2")
	CO2->(dbSetOrder(2)) //CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO
	CO2->(dbSeek(xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
	CO3->(dbSetOrder(1)) //CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO+CO3_TIPO+CO3_CODIGO+CO3_LOJA
	While CO2->(!EOF()) .And. CO2->(CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO) == xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO    
		If CO2_FRACAS != "S" .And. !CO3->(dbSeek(xFilial("CO3")+CO2->CO2_CODEDT+CO2->CO2_NUMPRO+CO2->CO2_CODPRO))
			aRet[1] := 2
			Exit
		EndIf
		aRet[1]  := 1 
		CO2->(dbSkip())
	EndDo
	
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,cTxtFor+STR0030,cTxtFor+STR0031))//" informados."##" não informados."
	AAdd(aParametros,STR0032) //"Executa procedimento de pregão."
	AAdd(aParametros,STR0033) //"Registra sessão pregão."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+ STR0030+ " :" , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })// " informados."
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 6 /*nPanelF*/, bGanhador/*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	AAdd(aRet,Space(200))  // observacoes
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{4, STR0034 +": ", {|xRet| Alltrim(xRet[1])}, "" }) //"Ganhador"
	AAdd(aResumo,{4, STR0149 +": ", {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes  := {|| GCP05LDat("02",dDataBase,@cMsgDatas) }
	bSemFunc   := {|| Empty(cMsgDatas:="")}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // houve recurso
	AAdd(aRet,Space(200))  // observacoes     	
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0035,aRet[1],{STR0013,STR0014},50,,.F.})//"Houve recurso"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0036 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Recurso: "
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })		  //"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 6 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Quarto Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,2)   // acao
	AAdd(aRet,Space(200))   // observacoes

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0025,aRet[1],{STR0026,STR0037,STR0029},130,,.F.}) // STR0036 //"Qual ação"##"Revoga"##"Retorna ao procedimento de pregão"##"Gera Pedido de Compra / Serviço"     
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0025 + ": " , {|xRet| Eval({|x,y| x[y]},{STR0026,STR0037,STR0029 },xRet[1])}, "" }) //STR0036 //"Qual ação"##"Revoga"##"Retorna ao procedimento de pregão"##"Gera Pedido de Compra / Serviço"     
	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 4 /*nPanel*/, {1} /*aCampo*/, {3} /*aConteudo*/, 1 /*nTipo*/, 5 /*nPanelT*/, 6 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }  
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_COPC $ " P",1,2))  // gerar
	AAdd(aRet,Space(200))   // observacoes     		

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0052,aRet[1],{STR0053,STR0054},80,,.F.,Empty(CO1->CO1_COPC)})//"Gerar"##"Pedido de Compra / Serviço"##"Contrato"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0052+": " , {|xRet| If(xRet[1]==1,STR0053,STR0054)}, "" })//"Gerar"##"Pedido de Compra / Serviço"##"Contrato"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 5 /*nPanel*/, {1} /*aCampo*/, {3} /*aConteudo*/, 1 /*nTipo*/, 6 /*nPanelT*/, 6 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP07() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Analisar se houve reuniao de diretoria - PREGAO                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "08"

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³	Primeiro Panel                   ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	aParametros := {}
   	aRet        := {}
   	aResumo     := {}

   	//-- array com o retorno do parambox
   	AAdd(aRet,If(CO1->CO1_RD=="S",1,2))   // houve reuniao de diretoria

   	//-- array com a configuracao do parambox
   	AAdd(aParametros,If(aRet[1]==1,STR0038,STR0039))//"Tem reunião de diretoria."##"Não tem reunião de diretoria."

       //-- array com os dados para tela de resumo
   	AAdd(aResumo,{1, STR0040 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Reunião de diretoria: "

   	//-- acoes dos botoes Voltar e Avancar
   	bVoltar     := {|| .F. }
   	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }

   	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³	Segundo Panel                    ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	aParametros := {}
   	aRet        := {}
   	aResumo     := {}

   	//-- array com o retorno do parambox
   	AAdd(aRet,CtoD(""))   // data da reuniao de diretoria

   	//-- array com a configuracao do parambox
   	AAdd(aParametros,{1,STR0041 ,aRet[1],"@D","Valdtdig(aRet[1])","","",50,.F.}) //"Data reunião diretoria"

       //-- array com os dados para tela de resumo
   	AAdd(aResumo,{2, STR0041 + ": " , {|xRet| DtoC(xRet[1])}, "" })//"Data reunião diretoria"
   	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"

   	//-- acoes dos botoes Voltar e Avancar
   	bVoltar     := {|| GCP05Back() }
   	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {CtoD("")} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }

   	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³	Terceiro Panel                   ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	aParametros := {}
   	aRet        := {}
   	aResumo     := {}

   	//-- array com o retorno do parambox
   	AAdd(aRet,1)   // emitir despacho

   	//-- array com a configuracao do parambox
   	AAdd(aParametros,{3,STR0042,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir despacho e homologação"

       //-- array com os dados para tela de resumo
   	AAdd(aResumo,{3, STR0042 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir despacho e homologação"

   	//-- acoes dos botoes Voltar e Avancar
   	bVoltar     := {|| GCP05Back() }
   	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 5 /*nPanelT*/, 5 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }

   	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Quarto Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // emitir termo de homologacao
	AAdd(aRet, .F.)	
	AAdd(aRet, cTod("")/*CO1->CO1_DTADJU*/)		
	AAdd(aRet,Space(200))   // observacoes
	AAdd(aRet,.F.)   // RATIFICO
	AAdd(aRet, cTod("")/*CO1->CO1_DTRATI*/)
	
	//-- array com a configuracao do parambox
	If !CO1->CO1_MODALI == "PG" .Or. !(AllTRim(CO1->CO1_TIPO) $ "PE") // Se for a modalidade Pregao, deve apresentar a descricao Publicar resultado ao inves de Emitir termo 
		AAdd(aParametros,{3,STR0043,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir termo de homologação"
	Else                                                                                                 
		AAdd(aParametros,{3,STR0160,aRet[1],{STR0013,STR0014},50,,.F.}) //"Publicação do Resultado"
	EndIf
	AAdd(aParametros,{5,STR0152,aRet[2],70,,.F.}) //"Adjudicação"	
	AAdd(aParametros,{1,STR0153,aRet[3],"@D","Valdtdig(aRet[3])","","",50,.F.})//"Dt. Adjudicacao"	
	AAdd(aParametros,{1,STR0149,aRet[4],"","","","",150,.F.}) //Obs

   //// FSW
   //
   IF CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DR"
      AAdd(aParametros,{5,STR0174,aRet[5],70,,.F.}) //"Ratifico"
      AAdd(aParametros,{1,STR0175,aRet[6],"@D","Valdtdig(aRet[6])","","",50,.F.})//"Dt. do Ratifico"
   ENDIF
   //
   //// FSW

    //-- array com os dados para tela de resumo
	If !CO1->CO1_MODALI == "PG" .Or. !(AllTRim(CO1->CO1_TIPO) $ "PE,CE")  // Se for a modalidade Pregao, deve apresentar a descricao Publicar resultado ao inves de Emitir termo 
		AAdd(aResumo,{4, STR0043 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir termo de homologação"
	Else
		AAdd(aResumo,{4, STR0181 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Publicação do resultado"#"Emitir termo de homologação"	Alterado o STR0043
	EndIf
	AAdd(aResumo,{4, STR0152 +": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Adjudicacao"
	AAdd(aResumo,{4, STR0153 +": " , {|xRet| DTOC(xRet[3]) }, "" }) //"Dt. Adjudicacao"
	AAdd(aResumo,{4, STR0149 +": " , {|xRet| AllTrim(xRet[4]) }, "" })//"Obs"
	
   //// FSW
   //
   IF CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DR"
      AAdd(aResumo,{4, STR0174 +": " , {|xRet| If(xRet[5]==.T.,STR0013,STR0014)}, "" })//"Ratifico"
      AAdd(aResumo,{4, STR0175 +": " , {|xRet| DTOC(xRet[6]) }, "" }) //"Dt. do Ratifico"
   ENDIF
   //
   //// FSW

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 4 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 5 /*nPanelT*/, 5 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP08() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Foi homologado - PREGAO                                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "09"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // foi homologado
	AAdd(aRet,Space(200))   // observacoes

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0044,aRet[1],{STR0013,STR0014},50,,.F.}) //"Foi homologado"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0045, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Homologado: " 
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // emitir extrato de homologacao
	AAdd(aRet,Space(200))   // observacoes     	
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0046,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir extrato de homologação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0046 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Emitir extrato de homologação"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP09() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao - PREGAO - cTelaPasso 10 = cTelaPasso 03                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ElseIf cTelaPasso == "10"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Publicacao assinada - PREGAO                                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "11"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}                    
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_CAUCAO == "S",1,2))   // fornecedores preenchidos
	
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,STR0047,STR0048))//"Exige caução para contrato"##"Não exige caução para contrato"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0049, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Caução para contrato: "
	
	//-- acoes dos botoes Voltar e Avancar
 	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // publicacao assinada
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0050,aRet[1],{STR0013,STR0014},50,,.F.})//"Caucao recolhida"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1,STR0050 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Caucao recolhida"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // publicacao assinada
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0051,aRet[1],{STR0013,STR0014},50,,.F.}) //"Contrato assinado"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0051 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Contrato assinado"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 5 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Quarto Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	aGanhadores := {}
	bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[6,2],.F.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_COPC $ " P",1,2))  // gerar
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox   
	If CO1->CO1_MODALI $ "PG,CC" .And. !lPrjCni //Sistema de Registro de Preço. Somente para Pregão e Concorrencia //MetroRec
		AAdd(aParametros,{3,STR0052,aRet[1],{STR0053,STR0054/*,STR0182*/},80,,.F.,Empty(CO1->CO1_COPC)})//"Gerar"##"Pedido de Compra / Serviço"##"Contrato""Sistema Registro de Preço"
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	Else
		AAdd(aParametros,{3,STR0052,aRet[1],{STR0053,STR0054},80,,.F.,Empty(CO1->CO1_COPC)})//"Gerar"##"Pedido de Compra / Serviço"##"Contrato""Sistema Registro de Preço"
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	End
	
    //-- array com os dados para tela de resumo
	If CO1->CO1_MODALI $ "PG,CC" .And. !lPrjCni //Sistema de Registro de Preço. Somente para Pregão e Concorrencia //MetroRec
		AAdd(aResumo,{1, STR0070+": " , {|xRet| Eval({|x,y| x[y]},{STR0053,STR0054/*,STR0182*/},xRet[1])}, "" })//STR0077 "Recurso Fracassado. Ação: " ##"Revoga"##"Retorna para abertura técnica"##"Revoga / Contratação direta"##"Continua na próxima etapa"	"Sistema Registro de Preço"
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	Else
		AAdd(aResumo,{1, STR0070+": " , {|xRet| Eval({|x,y| x[y]},{STR0053,STR0054},xRet[1])}, "" })//STR0077 "Recurso Fracassado. Ação: " ##"Revoga"##"Retorna para abertura técnica"##"Revoga / Contratação direta"##"Continua na próxima etapa"
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	End
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 4 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 6 /*nPanelT*/, 6 /*nPanelF*/, bGanhador /*bFuncaoT*/, bGanhador /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Quinto Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	aGanhadores := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // houve negociacao
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0055,aRet[1],{STR0013,STR0014},50,,.F.})//"Houve negociação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0056 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Negociação: "
	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 5 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 7 /*nPanelT*/, 7 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }

	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Sexto Panel                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador "
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{4, STR0034 + ": ", {|xRet| Alltrim(xRet[1])}, "" })//"Ganhador: "
	AAdd(aResumo,{4, STR0149 + ": " ,{|xRet| AllTrim(xRet[2])}, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 6 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 7 /*nPanelT*/, 7 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP11() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Analisa documentacao deserta - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "12"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("CO3")
	dbSetOrder(1)
	dbSeek(xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO)
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,If(CO3->(Eof()),2,1))   // fornecedores preenchidos
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+ STR0030+ " :" , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })// " informados."
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,cTxtFor+STR0030,cTxtFor+STR0031))//" informados."##" não informados."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+STR0030 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //" informados."
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // publicacao assinada
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0057,aRet[1],{STR0013,STR0014},50,,.F.})//"Documentação deserta"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0057 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Documentação deserta"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,1)   // acao
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0025,aRet[1],{STR0026,STR0027,STR0028},130,,.F.})//"Qual ação"##"Revoga"##"Retorna para alteração do edital"##"Revoga / Contratação direta"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0025 + ": "  , {|xRet| Eval({|x,y| x[y]},{STR0026,STR0028,STR0028},xRet[1])}, "" }) //"Qual ação"##"Revoga"##"Retorna para alteração do edital"##"Revoga / Contratação direta"
	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {3} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP12() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Analise pre-qualificacao - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "13"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // pre-qualificacao
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	

	If CO1->CO1_MODALI $ 'TP, CC' .Or. AllTRim(CO1->CO1_TIPO) $ "TC"
		AAdd(aParametros,{3,STR0170,aRet[1],{STR0013,STR0014},50,,.F.})//"Habilitação"
	ElseIf CO1->CO1_MODALI == 'CV'
		AAdd(aParametros,{3,STR0258,aRet[1],{STR0256,STR0257},80,,.F.})//Inversao de fases
	Else
 		AAdd(aParametros,{3,STR0058,aRet[1],{STR0013,STR0014},50,,.F.})//"Pré-qualificação"
	EndIf

	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	//FSW
	If CO1->CO1_MODALI $ 'TP, CC'
		AAdd(aResumo,{1, STR0170 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Habilitação"
	ElseIf CO1->CO1_MODALI == 'CV'
		AAdd(aResumo,{1, STR0258 +": " , {|xRet| If(xRet[1]==2,STR0013,STR0014)}, "" }) //"Inversão de fases"
	Else
 		AAdd(aResumo,{1, STR0058 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Pré-qualificação"
	EndIf
	//FSW
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // ja abriu pre-qualificacao
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	//FSW
	If CO1->CO1_MODALI $ 'TP, CV, CC'
   		AAdd(aParametros,{3,STR0171,aRet[1],{STR0013,STR0014},50,,.F.})//"Abertura de envelope de Habilitação"
 	Else
		AAdd(aParametros,{3,STR0059,aRet[1],{STR0013,STR0014},50,,.F.})//"Já abriu pré-qualificação"
	EndIf
	//FSW
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	//FSW
	If CO1->CO1_MODALI $ 'TP, CV, CC'
   		AAdd(aResumo,{2, STR0171 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Abertura de envelope de Habilitação"
 	Else
		AAdd(aResumo,{2, STR0060, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Abriu pré-qualificação: "
	EndIf
	//FSW
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_TIPO $ "TP",1,2))  // tecnica preco Considera o que foi informado no edital
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	If CO1->CO1_MODALI $ 'TP, CV, CC'
		AAdd(aParametros,{3,STR0061,aRet[1],{STR0013,STR0014},50,,.F.,.T.})//"É técnica preço"
	Else	
		AAdd(aParametros,{3,STR0061,aRet[1],{STR0013,STR0014},50,,.F.,!Empty(CO1->CO1_TIPO)})//"É técnica preço"
	EndIf
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0062 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Técnica preço: "
	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Recurso ou inabilitacao - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "15"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes  := {|| GCP05LDat("02",dDataBase,@cMsgDatas) }
	bSemFunc   := {|| Empty(cMsgDatas:="")}
	
	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // recurso ate a data
	AAdd(aRet,.F.) 	// inabilitacao total
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0063,aRet[1],70,,.F.})//"Recurso até a data"
	AAdd(aParametros,{5,STR0064,aRet[2],70,,.F.})//"Inabilitação total"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0063 + ": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Recurso até a data"
	AAdd(aResumo,{2, STR0064 + ": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" })//"Inabilitação total"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1,2} /*aCampo*/, {.T.,.T.} /*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,1)   // acao
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
    If CO1->CO1_MODALI $ 'TP, CV, CC' // Solicitacao CNI
		AAdd(aParametros,{3,STR0065,aRet[1],{STR0066,STR0216,STR0069},130,,.F.})//"Recurso Fracassado. Qual ação" ##"Revoga"##"Retorna para abertura de documentos"##""Retorna a escolha do vencedor"##"Continua na próxima etapa"
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
    Else
		AAdd(aParametros,{3,STR0065,aRet[1],{STR0066,STR0067,STR0068,STR0069},130,,.F.})//"Recurso Fracassado. Qual ação" ##"Revoga"##"Retorna para abertura de documentos"##"Revoga / Contratação direta"##"Continua na próxima etapa"
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	    
    EndIf

    //-- array com os dados para tela de resumo    
    If CO1->CO1_MODALI $ 'TP, CV, CC' // Solicitacao CNI
		AAdd(aResumo,{1, STR0070 , {|xRet| Eval({|x,y| x[y]},{STR0066,STR0216,STR0069},xRet[1])}, "" })//"Recurso Fracassado. Ação: " ##"Revoga"##"Retorna para abertura de documentos"##"Retorna a escolha do vencedor"##"Continua na próxima etapa"
		AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"    
    Else
		AAdd(aResumo,{1, STR0070 , {|xRet| Eval({|x,y| x[y]},{STR0066,STR0067,STR0068,STR0069},xRet[1])}, "" })//"Recurso Fracassado. Ação: " ##"Revoga"##"Retorna para abertura de documentos"##"Revoga / Contratação direta"##"Continua na próxima etapa"
		AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	EndIf    
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	If	!lPrjCni .And. CO1->CO1_MODALI == "CC"

		//-- Terceiro Panel
		aParametros := {}
		aRet        := {}
		aResumo     := {}
	
		//-- array com o retorno do parambox
		AAdd(aRet,1)   // emitir termo de homologacao
	
		AAdd(aParametros,{3,STR0043,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir termo de homologação"
	
		AAdd(aResumo,{4, STR0043 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir termo de homologação"
	
		//-- acoes dos botoes Voltar e Avancar
		bVoltar     := {|| GCP05Back() }
		bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
		
		AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	

	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Tecnica, tecnica preco ou pre-qualific. - PREGAO,CONVITE,CONCORRENCIA,TOMADA DE PRECOS,CONCURSO              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "16"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_MODALI=="CS",1,2))   // concurso
	
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,STR0071,STR0072))//"O edital é concurso."##"O edital não é concurso."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0073, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Concurso: "
		
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)   // tecnica, tecnica de preco ou pre-qualificada
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0074,aRet[1],{STR0013,STR0014},50,,.F.})//"Técnica, técnica preço ou pré-qualificada"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0074 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Técnica, técnica preço ou pré-qualificada"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_PREQUA=="S",1,2))  // pre-qualificacao
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0058,aRet[1],{STR0013,STR0014},50,,.F.})//"Pré-qualificação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0058 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Pré-qualificação"
	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Recurso ou desclassificacao total - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "18"
          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes  := {|| GCP05LDat("02",dDataBase,@cMsgDatas) }
	bSemFunc   := {|| Empty(cMsgDatas:="")}
	
	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // recurso ate a data
	AAdd(aRet,.F.) 	// desclassificacao total
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox

	If !CO1->CO1_MODALI == "TP" .Or. !(AllTRim(CO1->CO1_TIPO) $ "TC")
	    If CO1->CO1_MODALI $ 'TP, CV, CC' .And. CO1->CO1_passo <> '53' 
			AAdd(aParametros,{5,STR0075,aRet[1],70,,.F.})//"Recurso até a data"
			AAdd(aParametros,{5,STR0064,aRet[2],70,,.F.})//"Inabilitação total"	    
	    Else
			AAdd(aParametros,{5,STR0075,aRet[1],70,,.F.})//"Recurso até a data"
			AAdd(aParametros,{5,STR0076,aRet[2],70,,.F.})//"Desclassificação total"
		EndIf
	Else     
		If CO1->CO1_MODALI $ 'TP, CV, CC' .And. CO1->CO1_passo <> '53' 
			AAdd(aParametros,{5,STR0075,aRet[1],70,,.F.})//"Recurso até a data"
			AAdd(aParametros,{5,STR0064,aRet[2],70,,.F.})//"Inabilitação total"	    
	    Else
			AAdd(aParametros,{5,STR0158,aRet[1],150,,.F.})//"Recurso até a data" //Impugnação / Recurso até a data 
			AAdd(aParametros,{5,STR0159,aRet[2],70,,.F.})//"Desclassificação total" / Escoimar
		EndIf
    EndIf	
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0075 +": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" })//"Recurso até a data"
	AAdd(aResumo,{2, STR0076 +": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" })//"Desclassificação total"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
                                                                               
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}

	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1,2} /*aCampo*/, {.T.,.T.} /*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Pre-qualificacao - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "19"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  
	AAdd(aRet,Space(200))   // observacoes

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0058,aRet[1],{STR0013,STR0014},50,,.F.})//"Pré-qualificação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0058 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Pré-qualificação"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Homologacao ajudiacao - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "20"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := { 1 }
	aResumo     := {}
	aGanhadores := {}
	lGanhador  := .T.
	bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[2,2],.T.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }

	dbSelectArea("CO2")
	CO2->(dbSetOrder(2)) //CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO
	CO2->(dbSeek(xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
	CO3->(dbSetOrder(1)) //CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO+CO3_TIPO+CO3_CODIGO+CO3_LOJA
	While CO2->(!EOF()) .And. CO2->(CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO) == xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO    
		If CO2_FRACAS != "S" .And. !CO3->(dbSeek(xFilial("CO3")+CO2->CO2_CODEDT+CO2->CO2_NUMPRO+CO2->CO2_CODPRO))
			aRet[1] := 2
			Exit
		EndIf
		aRet[1]  := 1 
		CO2->(dbSkip())
	EndDo
		
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,cTxtFor+STR0030,cTxtFor+STR0031))//" informados."##" não informados."
	AAdd(aParametros,STR0078)//"Homologação adjudicação."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+ STR0030+ " :" , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })// " informados."
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, bGanhador /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0034 +": ", {|xRet| Alltrim(xRet[1])}, "" }) //"Ganhador"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"

	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP20() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Assinou - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "22"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_CAUCAO == "S",1,2))   // fornecedores preenchidos
	
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,STR0047,STR0048))//"Exige caução para contrato"##"Não exige caução para contrato"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0049, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Caução para contrato: "
	
	//-- acoes dos botoes Voltar e Avancar
 	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // publicacao assinada
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0050,aRet[1],{STR0013,STR0014},50,,.F.})//"Caucao recolhida"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1,STR0050 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Caucao recolhida"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // assinou
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0051,aRet[1],{STR0013,STR0014},50,,.F.}) //"Contrato assinado"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0051 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Contrato assinado"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 6 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Quarto Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	aGanhadores := {}
	bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[5,2],.F.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_COPC $ " P",1,2))  // gerar
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox      
	If CO1->CO1_MODALI $ "PG,CC" .And. !lPrjCni //Sistema de Registro de Preço. Somente para Pregão e Concorrencia //MetroRec	
		AAdd(aParametros,{3,STR0052,aRet[1],{STR0053,STR0054/*,STR0182*/},80,,.F.,Empty(CO1->CO1_COPC)})//"Gerar"##"Pedido de Compra / Serviço"##"Contrato"## Sistema Registro de Preço
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	Else
		AAdd(aParametros,{3,STR0052,aRet[1],{STR0053,STR0054},80,,.F.,Empty(CO1->CO1_COPC)})//"Gerar"##"Pedido de Compra / Serviço"##"Contrato"
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	End
	
    //-- array com os dados para tela de resumo
	If CO1->CO1_MODALI $ "PG,CC" .And. !lPrjCni //Sistema de Registro de Preço. Somente para Pregão e Concorrencia //MetroRec	
		AAdd(aResumo,{2, STR0052+": " , {|xRet| Eval({|x,y| x[y]},{STR0053,STR0054/*,STR0182*/},xRet[1])}, "" })//STR0077 "Recurso Fracassado. Ação: " ##"Revoga"##"Retorna para abertura técnica"##"Revoga / Contratação direta"##"Continua na próxima etapa"	
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	Else
		AAdd(aResumo,{2, STR0052+": " , {|xRet| Eval({|x,y| x[y]},{STR0053,STR0054},xRet[1])}, "" })//STR0077 "Recurso Fracassado. Ação: " ##"Revoga"##"Retorna para abertura técnica"##"Revoga / Contratação direta"##"Continua na próxima etapa"	
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	End
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 4 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 5 /*nPanelT*/, 5 /*nPanelF*/, bGanhador /*bFuncaoT*/, bGanhador /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Quinto Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0034 +": ", {|xRet| Alltrim(xRet[1])}, "" }) //"Ganhador"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 5 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 7 /*nPanelT*/, 7 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Sexto Panel                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // negociacao
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0055,aRet[1],{STR0013,STR0014},50,,.F.})//"Houve negociação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0056 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Negociação: "
	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 6 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 7 /*nPanelT*/, 7 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP22() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "23"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)  

	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,STR0079 )//"Abertura comercial."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, "" , {|xRet| If(xRet[1]==1,"","")}, "" })
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,0)  // Etapa
	AAdd(aRet,CtoD(""))  // data publicacao
	AAdd(aRet,Space(200)) // jornais
	AAdd(aRet,Space(200)) // observacao
	
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{9, STR0019 + cDescEtapa ,aRet[1],,}) //"Etapa: "	
	AAdd(aParametros,{1, STR0020,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data Publicação"
	AAdd(aParametros,{1, STR0022,aRet[3],"@!","","","",130,.F.})//"Jornais"       
	AAdd(aParametros,{1, STR0021,aRet[4],"@!","","","",130,.F.})//"Observação"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0020 +": " , {|xRet| DtoC(xRet[2])}, "" })//"Data Publicação"
	AAdd(aResumo,{1, STR0022 +": "      , {|xRet| Alltrim(xRet[3])}, "" })//"Jornais"
	AAdd(aResumo,{1, STR0021 +": "      , {|xRet| Alltrim(xRet[4])}, "" })//"Observação"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {2} /*aCampo*/, {CtoD("")} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP23() }
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Recurso ou desclassificacao total - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "24"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes  := {|| GCP05LDat("02",dDataBase,@cMsgDatas) }
	bSemFunc   := {|| Empty(cMsgDatas:="")}

	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // recurso ate a data
	AAdd(aRet,.F.) 	// desclassificacao total
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0075,aRet[1],70,,.F.})//"Recurso até a data"
	AAdd(aParametros,{5,STR0076,aRet[2],70,,.F.})//"Desclassificação total"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0075 +": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" })//"Recurso até a data"
	AAdd(aResumo,{2, STR0076 +": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" })//"Desclassificação total"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1,2} /*aCampo*/, {.T.,.T.} /*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,1)   // acao

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0025,aRet[1],{STR0026,STR0080,STR0081},130,,.F.})//"Qual ação"##"Revoga"##"Retorna para abertura comercial"##"Encaminha para homologação adjudicação"

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0025 + ": "  , {|xRet| Eval({|x,y| x[y]},{STR0026,STR0080,STR0081},xRet[1])}, "" })//"Qual ação"##"Revoga"##"Retorna para abertura comercial"##"Encaminha para homologação adjudicação"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Documentacao deserta - LEILAO VENDAS 																		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "25"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)  // publicacao assinada
	AAdd(aRet,Space(200))   // observacoes     	
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0057,aRet[1],{STR0013,STR0014},50,,.F.})//"Documentação deserta"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0057 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Documentação deserta"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	aGanhadores := {}
	lGanhador  := .T.
	bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[3,2],.T.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,1)   // acao
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0025 + ": ",aRet[1],{STR0026,STR0082},130,,.F.})//"Qual ação"##"Revoga"##"Gera contrato de venda"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0025 + ": ", {|xRet| Eval({|x,y| x[y]},{STR0026,STR0082},xRet[1])}, "" })//"Qual ação"##"Revoga"##"Gera contrato de venda"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {2} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 4 /*nPanelF*/, bGanhador /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0034 +": ", {|xRet| Alltrim(xRet[1])}, "" }) //"Ganhador"
	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP25() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Homologacao adjudicacao - LEILAO VENDAS                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "26"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea("CO3")
	dbSetOrder(1)
	dbSeek(xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO)
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	aGanhadores := {}
	lGanhador  := .T.
	bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[2,2],.T.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }

	//-- array com o retorno do parambox
	AAdd(aRet,If(CO3->(Eof()),2,1))   // fornecedores preenchidos
	AAdd(aRet,1)  
   
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,cTxtFor+STR0030,cTxtFor+STR0031))//" informados."##" não informados."
	AAdd(aParametros,STR0078)//"Homologação adjudicação."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+STR0030 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //" informados."	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, bGanhador/*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0034 +": ", {|xRet| Alltrim(xRet[1])}, "" }) //"Ganhador"
	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP26() }



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao - cTelaPasso 27 = cTelaPasso 03                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ElseIf cTelaPasso == "27"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Assinou - LEILAO													                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "28"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_CAUCAO == "S",1,2))   // fornecedores preenchidos
	
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,STR0047,STR0048))//"Exige caução para contrato"##"Não exige caução para contrato"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0049, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Caução para contrato: "
	
	//-- acoes dos botoes Voltar e Avancar
 	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // publicacao assinada
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0050,aRet[1],{STR0013,STR0014},50,,.F.})//"Caucao recolhida"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1,STR0050 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Caucao recolhida"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	aGanhadores := {}
	bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[4,2],.F.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // assinou
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0051,aRet[1],{STR0013,STR0014},50,,.F.}) //"Contrato assinado"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0051 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Contrato assinado"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 5 /*nPanelF*/, bGanhador/*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Quarto Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{3, STR0034 +": ", {|xRet| Alltrim(xRet[1])}, "" }) //"Ganhador"
   	AAdd(aResumo,{3, STR0052 +": " , {|xRet| STR0083}, "" })//"Gerar"##"Contrato de Venda"
   	AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 4 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 6 /*nPanelT*/, 6 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Quinto Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // negociacao
	AAdd(aRet,Space(200))   // observacoes

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0055,aRet[1],{STR0013,STR0014},50,,.F.})//"Houve negociação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{4, STR0056 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Negociação: "
	AAdd(aResumo,{4, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 5 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 6 /*nPanelT*/, 6 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})                                             
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Sexto Panel                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)  // gerar
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0052,aRet[1],{STR0177,STR0083},80,,.F.})//"Gerar"##"Pedido de Venda"##"Contrato de Venda"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0052+": " , {|xRet| If(xRet[1]==1,STR0177,STR0083)}, "" })//"Gerar"##"Pedido de Venda"##"Contrato de Venda"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 6 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 7 /*nPanelT*/, 7 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP28() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Qualificação - DISPENSA LICITACAO (POR VALOR / EMERGENCIAL ) 							                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ElseIf cTelaPasso == "29"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,2)  // pre-qualificacao
	AAdd(aRet,2)  // documentacao
	AAdd(aRet,Space(200))   // observacoes     		

	//-- array com a configuracao do parambox

   	//// FSW
	DO CASE
		CASE CO1->CO1_MODALI == "DL"
        	IF AllTRim(CO1->CO1_TIPO) == "DR"
          		AAdd(aParametros,{3,STR0173,aRet[1],{STR0013,STR0014},50,,.F.})//"HABILITACAO"
			ELSE
				AAdd(aParametros,{3,STR0058,aRet[1],{STR0013,STR0014},50,,.F.})//"Pré-qualificação"
			ENDIF
    	OTHERWISE
  	    	AAdd(aParametros,{3,STR0058,aRet[1],{STR0013,STR0014},50,,.F.})//"Pré-qualificação"
	ENDCASE

	AAdd(aParametros,{3,STR0138,aRet[2],{STR0013,STR0014},50,,.F.})//"Documentação"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo

    DO CASE
    	CASE CO1->CO1_MODALI == "DL"
      		IF AllTRim(CO1->CO1_TIPO) == "DR"
            	AAdd(aResumo,{1, STR0173 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"HABILITACAO"
        	ELSE
	        	AAdd(aResumo,{1, STR0058 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Pré-qualificação"
        	ENDIF
    	OTHERWISE
        	AAdd(aResumo,{1, STR0058 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Pré-qualificação"
	ENDCASE

	AAdd(aResumo,{1, STR0138 +": " , {|xRet| If(xRet[2]==1,STR0013,STR0014)}, "" })//"Documentacao"
	AAdd(aResumo,{1, STR0149 +": ", {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao	                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "30"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,0) // Etapa
	AAdd(aRet,2)
	If !CO1->CO1_MODALI == "DL" .Or. !(AllTRim(CO1->CO1_TIPO) $ "DV")  	
	AAdd(aRet,CtoD(""))  // data publicacao
	AAdd(aRet,Space(200)) // observacao
	AAdd(aRet,Space(200)) // Jornais	
	Else
		AAdd(aRet,Space(200)) // observacao
		AAdd(aRet,Space(200)) // Jornais	
	EndIf
           
	//-- array com a configuracao do parambox
                                                                         
	If !CO1->CO1_MODALI == "DL" .Or. !(AllTRim(CO1->CO1_TIPO) $ "DV") 
		AAdd(aParametros,{9, STR0019 + cDescEtapa ,aRet[1],,}) //"Etapa: "		
		AAdd(aParametros,{3, STR0137,aRet[2],{STR0013,STR0014},60,,.F.}) //"Foi Publicado"
		AAdd(aParametros,{1, STR0020,aRet[3],"@D","Valdtdig(aRet[3])","",,50,.F.})//"Data Publicação"
		AAdd(aParametros,{1, STR0021,aRet[4],"@!","","",,130,.F.})//"Observação"
		AAdd(aParametros,{1, STR0022,aRet[5],"@!","","",,130,.F.})//"Jornais"
	Else
		AAdd(aParametros,{9, STR0019 + STR0162,aRet[1],,}) //"Etapa: " // "PUBLICAÇÃO DO CONTRATO / EXTRATO"
		AAdd(aParametros,{3, STR0137,aRet[2],{STR0013,STR0014},60,,.F.}) //"Foi Publicado"
		AAdd(aParametros,{1, STR0021,aRet[3],"@!","","",,130,.F.})//"Observação"
    EndIf
	
    //-- array com os dados para tela de resumo
	If !CO1->CO1_MODALI == "DL" .Or. !(AllTRim(CO1->CO1_TIPO) $ "DV") 
		AAdd(aResumo,{2, STR0137 +": "		, {|xRet| If(xRet[2]==1,STR0013,STR0014)}, "" }) //"Foi Publicado" #"Sim" # "Não"
		AAdd(aResumo,{1, STR0021 +": "		, {|xRet| Alltrim(xRet[4])}, "" })//"Observação"
		AAdd(aResumo,{1, STR0020 +": " 		, {|xRet| DtoC(xRet[3])}, "" })//"Data Publicação"
		AAdd(aResumo,{1, STR0022 +": "		, {|xRet| Alltrim(xRet[5])}, "" })//"Jornais"
    Else 
		AAdd(aResumo,{2, STR0137 +": "		, {|xRet| If(xRet[2]==1,STR0013,STR0014)}, "" }) //"Foi Publicado" #"Sim" # "Não"
		AAdd(aResumo,{1, STR0021 +": "		, {|xRet| Alltrim(xRet[3])}, "" })//"Observação"
    EndIf
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {2}/*aCampo*/, {1}/*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_RUBRIC=="S",.T.,.F.))  // rubrica juridico
	AAdd(aRet,CO1->CO1_DTRUBR)  // data rubrica
	AAdd(aRet,Space(200))   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0009,aRet[1],60,,.F.}) //"Rubrica jurídico"
	AAdd(aParametros,{1,STR0010,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data rubrica"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0009 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Rubrica jurídico" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0010 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data rubrica"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // aprovacao
	AAdd(aRet,CO1->CO1_DTAPRO)	 // data aprovacao
	AAdd(aRet,Space(200))   // observacoes     		
	
	//-- array com a configuracao do parambox
	If !CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) $ !"DV" 
		AAdd(aParametros,{3,STR0156,aRet[1],{STR0013,STR0014},50,"",.F.})//"Chancela do edital pela autoridade competente"
		AAdd(aParametros,{1,STR0157,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da chancela"
		AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	
	
	    //-- array com os dados para tela de resumo
		AAdd(aResumo,{2, STR0156 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Chancela do edital pela autoridade competente"#"Sim" # "Não"
		AAdd(aResumo,{2, STR0157 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da chancela"
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	
	
		//-- acoes dos botoes Voltar e Avancar
		bVoltar     := {|| GCP05Back() }
		bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
		
		AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.} )
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	Ultimo Panel                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
		bConfirmar  := {|| lOk := GCP05VP30() }
	Else
		bConfirmar  := {|| lOk := GCP05VP30() }	
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Qualificação - DISPENSA LICITACAO (POR INEXIGIBILIDADE / ADESAO DE ATA DE REGISTRO DE PRECO ) 							                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "31"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,2)  // documentacao
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0138,aRet[1],{STR0013,STR0014},50,,.F.})//"Documentação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0138 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Documentacao"
	AAdd(aResumo,{1, STR0137 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	gera pedidos                                                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "32"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParametros := {}
	aRet        := { 1 }
	aResumo     := {}
	aGanhadores := {}
	lGanhador  := .T.
	bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[2,2],.T.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }

	dbSelectArea("CO2")
	CO2->(dbSetOrder(2)) //CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO
	CO2->(dbSeek(xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
	CO3->(dbSetOrder(1)) //CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO+CO3_TIPO+CO3_CODIGO+CO3_LOJA
	While CO2->(!EOF()) .And. CO2->(CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO) == xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO    
		If CO2_FRACAS == "S" .And. !CO3->(dbSeek(xFilial("CO3")+CO2->CO2_CODEDT+CO2->CO2_NUMPRO+CO2->CO2_CODPRO))
			aRet[1] := 2
			Exit
		EndIf
		aRet[1]  := 1 
		CO2->(dbSkip())
	EndDo

	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,cTxtFor+STR0030,cTxtFor+STR0031))//" informados."##" não informados."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+ STR0030+ " :" , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })// " informados."
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 4 /*nPanelF*/, bGanhador/*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	AAdd(aRet,Space(200))   // observacoes     	
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{4, STR0034 +": ", {|xRet| Alltrim(xRet[1])}, "" }) //"Ganhador"
	AAdd(aResumo,{4, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_COPC $ " P",1,2))  // gerar
	AAdd(aRet,Space(200))   // observacoes     		

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0052,aRet[1],{STR0053,STR0054},80,,.F.,Empty(CO1->CO1_COPC)})//"Gerar"##"Pedido de Compra / Serviço"##"Contrato"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0052+": " , {|xRet| If(xRet[1]==1,STR0053,STR0054)}, "" })//"Gerar"##"Pedido de Compra / Serviço"##"Contrato"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .t. }

ElseIf cTelaPasso == "33"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_RUBRIC=="S",.T.,.F.))  // rubrica juridico
	AAdd(aRet,CO1->CO1_DTRUBR)  // data rubrica
	AAdd(aRet,Space(200))   // observacoes     		
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0009,aRet[1],60,,.F.}) //"Rubrica jurídico"
	AAdd(aParametros,{1,STR0010,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data rubrica"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0009 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Rubrica jurídico" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0010 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data rubrica"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !(CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR") // FSW
	
		aParametros := {}
		aRet        := {}
		aResumo     := {}
		
		//-- array com o retorno do parambox
		AAdd(aRet,1)  // aprovacao
		AAdd(aRet,CO1->CO1_DTAPRO)	 // data aprovacao
		AAdd(aRet,Space(200))   // observacoes     		
		
		//-- array com a configuracao do parambox
		AAdd(aParametros,{3,STR0156,aRet[1],{STR0013,STR0014},50,"",.F.})//"Chancela do edital pela autoridade competente"
		AAdd(aParametros,{1,STR0157,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da chancela"
		AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	
	    //-- array com os dados para tela de resumo
		AAdd(aResumo,{2, STR0156 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Chancela do edital pela autoridade competente"#"Sim" # "Não"
		AAdd(aResumo,{2, STR0157 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da chancela"
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	
	
		//-- acoes dos botoes Voltar e Avancar
		bVoltar     := {|| GCP05Back() }
		bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
		
		AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.} )
	
	EndIf	         
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

ElseIf cTelaPasso == "34"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
   	aRet        := {}
	aResumo     := {}
		
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // Tem Contrato / "Check da Justificativa"
	AAdd(aRet,ctod("  /  /  "))	 // data elaboracao
	AAdd(aRet,Space(200))   // observacoes     		
	
	//-- array com a configuracao do parambox                            
	If !(CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO $ "DE,DI") //!(CO1->CO1_MODALI == "DL" .And. CO1->CO1_TIPO == "DE" .Or. CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO == "DI")
		AAdd(aParametros,{3,STR0139,aRet[1],{STR0013,STR0014},50,"",.F.})//"Tem Contrato"
		AAdd(aParametros,{1,STR0140,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data Elaboração"
		AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	Else                                                            
		If CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO == "DI"
			AAdd(aParametros,{3,STR0190,aRet[1],{STR0013,STR0014},50,"",.F.})//"Justificativa da Inexigibilidade" 	
			AAdd(aParametros,{1,STR0140,aRet[2],"@D","Vldtjus(aRet[2])","","",50,.F.}) //"Data Elaboração"
			AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
		Else
			AAdd(aParametros,{3,STR0191,aRet[1],{STR0013,STR0014},50,"",.F.})//"Justificativa da Dispensa"
			AAdd(aParametros,{1,STR0140,aRet[2],"@D","Vldtjus(aRet[2])","","",50,.F.}) //"Data Elaboração"
			AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})		
		EndIf
	End


    //-- array com os dados para tela de resumo               
   	If !(CO1->CO1_MODALI == "DL" .And. CO1->CO1_TIPO == "DE" .Or. CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO == "DI")
		AAdd(aResumo,{2, STR0139 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Tem Contrato"#"Sim" # "Não"
		AAdd(aResumo,{2, STR0140 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data Elaboração"
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	
	Else   
		If CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO == "DI"
			AAdd(aResumo,{2, STR0190 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Tem Contrato"#"Sim" # "Não"
			AAdd(aResumo,{2, STR0140 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data Elaboração"
			AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	
		Else
			AAdd(aResumo,{2, STR0191 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Tem Contrato"#"Sim" # "Não"
			AAdd(aResumo,{2, STR0140 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data Elaboração"
			AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"			
		EndIf
	End

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.} )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao ratifico                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "35"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,0) // Etapa
	AAdd(aRet,2) //"Publicação Ratifico" 
	AAdd(aRet,CO1->CO1_DTRATI)  // data publicacao
	AAdd(aRet,Space(200)) // observacao
	AAdd(aRet,Space(200)) // Jornais
           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{9, STR0019 + cDescEtapa ,aRet[1],,}) //"Etapa: "	
	AAdd(aParametros,{3, STR0141,aRet[2],{STR0013,STR0014},60,,.F.}) //"Publicação Ratifico"
	AAdd(aParametros,{1, STR0020,aRet[3],"@D","Valdtdig(aRet[3])","",,50,.F.})//"Data Publicação"
	AAdd(aParametros,{1, STR0021,aRet[4],"@!","","",,130,.F.})//"Observação"
	AAdd(aParametros,{1, STR0022,aRet[5],"@!","","",,130,.F.})//"Jornais"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0141 +": "		, {|xRet| If(xRet[2]==1,STR0013,STR0014)}, "" }) //"Foi Publicado" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0020 +": " 		, {|xRet| DtoC(xRet[3])}, "" })//"Data Publicação"
	AAdd(aResumo,{1, STR0021 +": "		, {|xRet| Alltrim(xRet[4])}, "" })//"Observação"
	AAdd(aResumo,{1, STR0022 +": "		, {|xRet| Alltrim(xRet[5])}, "" })//"Jornais"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {2}/*aCampo*/, {1}/*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP35() }

ElseIf cTelaPasso == "36"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParametros := {}
	aRet        := { 1 }
	aResumo     := {}
	aGanhadores := {}
	If CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV"
		bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[2,2],.F.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }
	Else
		bGanhador   := {|| GCPA008(@aGanhadores,@aFracassados,@aParambox[2,2],.T.,CO1->CO1_NUMPRO,CO1->CO1_CODEDT) }
	Endif
	dbSelectArea("CO2")
	CO2->(dbSetOrder(2)) //CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO
	CO2->(dbSeek(xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
	CO3->(dbSetOrder(1)) //CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO+CO3_TIPO+CO3_CODIGO+CO3_LOJA
	While CO2->(!EOF()) .And. CO2->(CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO) == xFilial("CO2")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO    
		If CO2_FRACAS == "S" .And. !CO3->(dbSeek(xFilial("CO3")+CO2->CO2_CODEDT+CO2->CO2_NUMPRO+CO2->CO2_CODPRO))
			aRet[1] := 2
			Exit
		EndIf
		aRet[1]  := 1 
		CO2->(dbSkip())
	EndDo

	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,cTxtFor+STR0030,cTxtFor+STR0031))//" informados."##" não informados."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+ STR0030+ " :" , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })// " informados."
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 4 /*nPanelF*/, bGanhador/*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,"") // nome ganhador
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1,STR0034,aRet[1],"@!","","",".F.",130,.F.}) //"Ganhador"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{4, STR0034 +": ", {|xRet| Alltrim(xRet[1])}, "" }) //"Ganhador"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {""} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Terceiro Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_COPC $ " P",1,2))  // gerar
	AAdd(aRet,Space(200))   // observacoes     		

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0052,aRet[1],{STR0053,STR0054},80,,.F.,Empty(CO1->CO1_COPC)})//"Gerar"##"Pedido de Compra / Serviço"##"Contrato"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0052+": " , {|xRet| If(xRet[1]==1,STR0053,STR0054)}, "" })//"Gerar"##"Pedido de Compra / Serviço"##"Contrato"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .t. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao ratifico                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "37"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,2) //"Publicação EXTRATO" 
	AAdd(aRet,CO1->CO1_DTEXTR)  // data publicacao
	AAdd(aRet,Space(200)) // observacao
	AAdd(aRet,Space(200)) // Jornais
           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3, STR0142,aRet[1],{STR0013,STR0014},60,,.F.}) //"Publicação Extrato"
	AAdd(aParametros,{1, STR0020,aRet[2],"@D","Valdtdig(aRet[2])","",,50,.F.})//"Data Publicação"
	AAdd(aParametros,{1, STR0021,aRet[3],"@!","","",,130,.F.})//"Observação"
	AAdd(aParametros,{1, STR0022,aRet[4],"@!","","",,130,.F.})//"Jornais"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0142 +": "		, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Foi Publicado" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0020 +": " 		, {|xRet| DtoC(xRet[2])}, "" })//"Data Publicação"
	AAdd(aResumo,{1, STR0021 +": "		, {|xRet| Alltrim(xRet[3])}, "" })//"Observação"
	AAdd(aResumo,{1, STR0022 +": "		, {|xRet| Alltrim(xRet[4])}, "" })//"Jornais"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1}/*aCampo*/, {1}/*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Parecer Juridico                                                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "38"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_RUBRIC=="S",.T.,.F.))  // rubrica juridico
	AAdd(aRet,CO1->CO1_DTRUBR)  // data rubrica
	AAdd(aRet,Space(200))   // observacoes     		
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0009,aRet[1],60,,.F.}) //"Rubrica jurídico"
	AAdd(aParametros,{1,STR0010,aRet[2],"@D","Vldtjus(aRet[2])","","",50,.F.})//"Data rubrica"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0009 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Rubrica jurídico" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0010 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data rubrica"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP38() }
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Assinatura competencia                                                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "39"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // aprovacao
	AAdd(aRet,CO1->CO1_DTAPRO)	 // data aprovacao
	AAdd(aRet,Space(200))   // observacoes     		
	
	//-- array com a configuracao do parambox
	If!(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA")
		AAdd(aParametros,{3,STR0156,aRet[1],{STR0013,STR0014},50,"",.F.})//"Chancela do edital pela autoridade competente"
		AAdd(aParametros,{1,STR0157,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da chancela"
		AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	                                     
	Else
		AAdd(aParametros,{3,STR0214,aRet[1],{STR0013,STR0014},50,"",.F.})//"Elaboração do contrato pelo jurídico"#"Sim" # "Não"
		AAdd(aParametros,{1,STR0215,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da elaboração"
		AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	                                     
	End                                                   

    //-- array com os dados para tela de resumo
	If!(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA")
		AAdd(aResumo,{2, STR0156 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Chancela do edital pela autoridade competente"#"Sim" # "Não"
		AAdd(aResumo,{2, STR0157 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da chancela"
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	
	Else
		AAdd(aResumo,{2, STR0214 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Elaboração do contrato pelo jurídico"#"Sim" # "Não"
		AAdd(aResumo,{2, STR0215 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da elaboração"
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"		
	End

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.} )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³      	Ultimo Panel             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Ata Registro de Preco                                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "40"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // Ata
	AAdd(aRet,CO1->CO1_DTATA)	 // ata         
	AAdd(aRet,Space(200))   // observacoes     		
		
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0143,aRet[1],{STR0013,STR0014},50,"",.F.})//"Ata Registro de Preco"
	AAdd(aParametros,{1,STR0144,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da Ata Registro de Preco"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0143 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Ata Registro de Preco"
	AAdd(aResumo,{2, STR0144 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da Ata Registro de Preco"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.} )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Gerenciador aceitou                       														                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "41"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("CO3")
	dbSetOrder(1)
	dbSeek(xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO)
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,If(CO3->(Eof()),2,1))   // fornecedores preenchidos
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+ STR0030+ " :" , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })// " informados."
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,cTxtFor+STR0030,cTxtFor+STR0031))//" informados."##" não informados."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+STR0030 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //" informados."
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // publicacao assinada
	AAdd(aRet,Space(200))   // observacoes     		

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0145,aRet[1],{STR0013,STR0014},50,,.F.})//"Gerenciador Concorda"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0145 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Gerenciador Concorda"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {2} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .t. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Fornecedor aceitou                       														                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "42"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("CO3")
	dbSetOrder(1)
	dbSeek(xFilial("CO3")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO)
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,If(CO3->(Eof()),2,1))   // fornecedores preenchidos
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+ STR0030+ " :" , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })// " informados."
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,cTxtFor+STR0030,cTxtFor+STR0031))//" informados."##" não informados."
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, cTxtFor+STR0030 , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //" informados."
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // publicacao assinada
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0146,aRet[1],{STR0013,STR0014},50,,.F.})//"Fornecedor Concorda"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0146 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Fornecedor Concorda"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {2} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .t. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Qualificação - DISPENSA LICITACAO (POR INEXIGIBILIDADE / ADESAO DE ATA DE REGISTRO DE PRECO )              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "43"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,2)  // documentacao
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0138,aRet[1],{STR0013,STR0014},50,,.F.})//"Documentação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0138 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Documentacao"
	AAdd(aResumo,{1, STR0137 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao - Envelope documentacao - FSW                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "44"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // Envelope Publicacao
	AAdd(aRet,CtoD(""))  // Data Documentacao
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0163,aRet[1],80,,.F.}) //Envelope Publicacao
	AAdd(aParametros,{1,STR0164,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data Documentacao"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.}) // "Obs"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0163 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Envelope Publicacao" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0164 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data Documentacao"
	AAdd(aResumo,{1, STR0149 + ": ", {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .t. }                                                 
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao- FSW                                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "46"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bPublicacao := {|| .T. } 
	
	
	//-- array com o retorno do parambox
	AAdd(aRet,0) // Etapa
	AAdd(aRet,CtoD(""))   // data de abertura do edital
	AAdd(aRet, "  :  ")   // hora de abertura do edital
	AAdd(aRet,Space(200)) // observacao
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{9, STR0019 + cDescEtapa,aRet[1],,})
	AAdd(aParametros,{1, STR0248 + cDescEtapa,aRet[2],"@D","Valdtdig(aRet[2])","","",60,.F.})//"Dt. Abertura Edital"
	AAdd(aParametros,{1, STR0249 + cDescEtapa,aRet[3],"@R 99:99","GCP02Hr()","","",50,.F.})//"Hr. Abertura Edital"
	AAdd(aParametros,{1, STR0021,aRet[4],"@!","","","",130,.F.})//"Observação"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0248 + cDescEtapa +": " , {|xRet| DtoC(xRet[2])}		, "" })//"Dt. Abertura Edital"
	AAdd(aResumo,{1, STR0249 + cDescEtapa +": " , {|xRet| xRet[3]}			, "" })//"Hr. Abertura Edital"
	AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[4])}	, "" })//"Observação"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {2} /*aCampo*/, {CtoD("")} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, bPublicacao /*bFuncaoT*/, bPublicacao /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})


	If	!lPrjCni .And. CO1->CO1_MODALI == "CC"
		//-- Segundo Panel
		aParametros := {}
		aRet        := {}
		aResumo     := {}
	
		//-- array com o retorno do parambox
		AAdd(aRet,1)   // emitir extrato de homologacao
		AAdd(aRet,Space(200))   // observacoes     	
		
		//-- array com a configuracao do parambox
		AAdd(aParametros,{3,STR0046,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir extrato de homologação"
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
		
	    //-- array com os dados para tela de resumo
		AAdd(aResumo,{2, STR0046 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Emitir extrato de homologação"
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
		
		//-- acoes dos botoes Voltar e Avancar
		bVoltar     := {|| GCP05Back() }
		bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
		
		AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP03() }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Analisar se houve reuniao de diretoria - PREGAO                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "47"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // Tem Contrato
	AAdd(aRet,ctod("  /  /  "))	 // data elaboracao
	AAdd(aRet,Space(200))   // observacoes     		
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0139,aRet[1],{STR0013,STR0014},50,"",.F.})//"Tem Contrato"
	AAdd(aParametros,{1,STR0140,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data Elaboração"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0139 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Tem Contrato"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0140 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data Elaboração"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1,2} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.} )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 2	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // emitir termo de homologacao
	AAdd(aRet, .F.)	
	AAdd(aRet, cTod("")/*CO1->CO1_DTADJU*/)		
 	AAdd(aRet,.F.)   // RATIFICO
	AAdd(aRet, cTod("")/*CO1->CO1_DTRATI*/)
	AAdd(aRet,Space(200))   // observacoes
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0043,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir termo de homologação"
	AAdd(aParametros,{5,STR0152,aRet[2],70,,.F.}) //"Adjudicação"	
	AAdd(aParametros,{1,STR0153,aRet[3],"@D","Valdtdig(aRet[3])","","",50,.F.})//"Dt. Adjudicacao"	
	AAdd(aParametros,{5,STR0174,aRet[4],70,,.F.}) //"Ratifico"
	AAdd(aParametros,{1,STR0175,aRet[5],"@D","Valdtdig(aRet[5])","","",50,.F.})//"Dt. do Ratifico"
	AAdd(aParametros,{1,STR0149,aRet[6],"","","","",150,.F.}) //Obs
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0043 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir termo de homologação"	Alterado o STR0043
	AAdd(aResumo,{1, STR0152 +": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Adjudicacao"
	AAdd(aResumo,{1, STR0153 +": " , {|xRet| DTOC(xRet[3]) }, "" }) //"Dt. Adjudicacao"
	AAdd(aResumo,{1, STR0174 +": " , {|xRet| If(xRet[4]==.T.,STR0013,STR0014)}, "" })//"Ratifico"
    AAdd(aResumo,{1, STR0175 +": " , {|xRet| DTOC(xRet[5]) }, "" }) //"Dt. do Ratifico"
	AAdd(aResumo,{1, STR0149 +": " , {|xRet| AllTrim(xRet[6]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP47() }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao- FSW                                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "48"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bPublicacao := {|| .T. } 
	
	
	//-- array com o retorno do parambox
	AAdd(aRet,CtoD(""))   // data de abertura do edital
	AAdd(aRet, "  :  ")   // hora de abertura do edital
	AAdd(aRet,Space(200)) // observacao
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{1, STR0151,aRet[1],"@D","Valdtdig(aRet[1])","","",60,.F.})//"Dt. Abertura Edital"
	AAdd(aParametros,{1, STR0150,aRet[2],"@R 99:99","GCP02Hr()","","",50,.F.})//"Hr. Abertura Edital"
	AAdd(aParametros,{1, STR0021,aRet[3],"@!","","","",130,.F.})//"Observação"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0151 +": " , {|xRet| DtoC(xRet[1])}		, "" })//"Dt. Abertura Edital"
	AAdd(aResumo,{1, STR0150 +": " , {|xRet| xRet[2]}			, "" })//"Hr. Abertura Edital"
	AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[3])}	, "" })//"Observação"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {CtoD("")} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, bPublicacao /*bFuncaoT*/, bPublicacao /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP03() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao - Envelope documentacao - FSW                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "51"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // Envelope Publicacao
	AAdd(aRet,CtoD(""))  // Data Documentacao
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0166,aRet[1],80,,.F.}) //Envelope Proposta Tecnica
	AAdd(aParametros,{1,STR0164,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data Documentacao"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.}) // "Obs"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0166 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Envelope Publicacao" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0164 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data Documentacao"
	AAdd(aResumo,{1, STR0149 + ": ", {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .t. }                                                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao - Envelope documentacao - FSW                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "54"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // Envelope Publicacao
	AAdd(aRet,CtoD(""))  // Data Documentacao
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0167,aRet[1],80,,.F.}) //Envelope Proposta Comercial
	AAdd(aParametros,{1,STR0164,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data Documentacao"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.}) // "Obs"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0167 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Envelope Publicacao" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0164 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data Documentacao"
	AAdd(aResumo,{1, STR0149 + ": ", {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .t. }                                                 
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao - Envelope documentacao - FSW                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Elseif cTelaPasso == "62"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // pre-qualificacao       
	AAdd(aRet,2)  // documentacao
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0058,aRet[1],{STR0013,STR0014},50,,.F.})//"Pré-qualificação" 
	AAdd(aParametros,{3,STR0138,aRet[2],{STR0013,STR0014},50,,.F.})//"Documentação"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0058 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Pré-qualificação" 
	AAdd(aResumo,{1, STR0138 +": " , {|xRet| If(xRet[2]==1,STR0013,STR0014)}, "" })//"Documentacao"
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "DV")
		aParametros := {}
		aRet        := {}
		aResumo     := {}
		
		//-- array com o retorno do parambox
		AAdd(aRet,1)  // ja abriu pre-qualificacao
		AAdd(aRet,Space(200))   // observacoes     	
	
		//-- array com a configuracao do parambox
		AAdd(aParametros,{3,STR0059,aRet[1],{STR0013,STR0014},50,,.F.})//"Já abriu pré-qualificação"
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
		
	    //-- array com os dados para tela de resumo
		AAdd(aResumo,{2, STR0060, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Abriu pré-qualificação: "
		AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
		
		//-- acoes dos botoes Voltar e Avancar
		bVoltar     := {|| GCP05Back() }
		bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
		
		AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }                                                                            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao	                                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "63"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cTipDat := ""
	If cPasso == "03"
		cTipDat := "01"
	Endif	
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	If ! Empty(cTipDat)
		bPublicacao := {|| GCP05LDat(cTipDat,aParamBox[1,2][2],@cMsgDatas) }
	Else
		bPublicacao := {|| .T. } 
	Endif	
	
	//-- array com o retorno do parambox
	AAdd(aRet,0) // Etapa   
	AAdd(aRet,2)
	AAdd(aRet,CtoD(""))  // data publicacao
	AAdd(aRet,Space(200)) // Jornais
	AAdd(aRet,Space(200)) // observacao
	           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{9, STR0019 + cDescEtapa,aRet[1],,})                                          
	AAdd(aParametros,{3, STR0137,aRet[2],{STR0013,STR0014},60,,.F.}) //"Foi Publicado"	
	AAdd(aParametros,{1, STR0020,aRet[3],"@D","Valdtdig(aRet[3])","","",50,.F.})//"Data Publicação"
	AAdd(aParametros,{1, STR0022,aRet[4],"@!","","","",130,.F.})//"Jornais"
	AAdd(aParametros,{1, STR0021,aRet[5],"@!","","","",130,.F.})//"Observação"
	
    //-- array com os dados para tela de resumo      
	AAdd(aResumo,{2, STR0137 +": " , {|xRet| If(xRet[2]==1,STR0013,STR0014)}, "" }) //"Foi Publicado"     
	AAdd(aResumo,{1, STR0020 +": " , {|xRet| DtoC(xRet[3])}, "" })//"Data Publicação"
	AAdd(aResumo,{1, STR0022 +": " , {|xRet| Alltrim(xRet[4])}	, "" })//"Jornais"
	AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[5])}	, "" })//"Observação"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back()}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {3} /*aCampo*/, {CtoD("")} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, bPublicacao /*bFuncaoT*/, bPublicacao /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	   Segundo Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bPublicacao := {|| .T. }
		
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // aprovacao
	AAdd(aRet,CO1->CO1_DTAPRO)	 // data aprovacao
	AAdd(aRet,Space(200))   // observacoes     		
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0211,aRet[1],{STR0013,STR0014},50,"",.F.})//"Assinatura do Jurídico"
	AAdd(aParametros,{1,STR0204,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da Assinatura"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0211 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Assinatura do Jurídico" 
	AAdd(aResumo,{2, STR0204 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da Assinatura" 
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back()}
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }                                                                                                                                                                                 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.} )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP03() }


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Houve Recurso - PREGAO                                                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "64"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes  := {|| GCP05LDat("02",dDataBase,@cMsgDatas) }
	bSemFunc   := {|| Empty(cMsgDatas:="")}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // houve recurso
	AAdd(aRet,Space(200))  // observacoes     	
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0035,aRet[1],{STR0013,STR0014},50,,.F.})//"Houve recurso"
	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0035 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Recurso: "
	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })		  //"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	                      
	//-- array com o retorno do parambox
	AAdd(aRet,2)   // acao
	AAdd(aRet,Space(200))   // observacoes

	//-- array com a configuracao do parambox
	If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "DV")
		AAdd(aParametros,{3,STR0025,aRet[1],{STR0026,STR0037,STR0036,STR0029},130,,.F.})//"Qual ação"##"Revoga"##"Retorna ao procedimento de pregão"##"Gera Pedido de Compra / Serviço"     
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	Else
		AAdd(aParametros,{3,STR0025,aRet[1],{STR0026,STR0213,STR0036,STR0029},130,,.F.})//"Qual ação"##"Revoga"##"Retorna ao procedimento de Dispensa por Valor"##"Gera Pedido de Compra / Serviço"     
		AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})	
	End

    //-- array com os dados para tela de resumo               
	If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "DV")    
		AAdd(aResumo,{3, STR0025 + ": " , {|xRet| Eval({|x,y| x[y]},{STR0026,STR0037,STR0036,STR0029 },xRet[1])}, "" }) //"Qual ação"##"Revoga"##"Retorna ao procedimento de pregão"##"Gera Pedido de Compra / Serviço"     
		AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	Else
		AAdd(aResumo,{3, STR0025 + ": " , {|xRet| Eval({|x,y| x[y]},{STR0026,STR0213,STR0036,STR0029 },xRet[1])}, "" }) //"Qual ação"##"Revoga"##"Retorna ao procedimento de Dispensa por Valor"##"Gera Pedido de Compra / Serviço"     
		AAdd(aResumo,{3, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"	
	End
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {3} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }  
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }
                         
ElseIf cTelaPasso == "65"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeio Panel continuacao Adesão a Ata ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // emitir termo de homologacao
	AAdd(aRet, .F.)	
	AAdd(aRet, cTod("")/*CO1->CO1_DTADJU*/)		
	AAdd(aRet,Space(200))   // observacoes
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0043,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir termo de homologação"
	AAdd(aParametros,{5,STR0152,aRet[2],70,,.F.}) //"Adjudicação"	
	AAdd(aParametros,{1,STR0153,aRet[3],"@D","Valdtdig(aRet[3])","","",50,.F.})//"Dt. Adjudicacao"	
	AAdd(aParametros,{1,STR0149,aRet[4],"","","","",150,.F.}) //Obs

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{4, STR0043 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir termo de homologação"
	AAdd(aResumo,{4, STR0152 +": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Adjudicacao"
	AAdd(aResumo,{4, STR0153 +": " , {|xRet| DTOC(xRet[3]) }, "" }) //"Dt. Adjudicacao"
	AAdd(aResumo,{4, STR0149 +": " , {|xRet| AllTrim(xRet[4]) }, "" })//"Obs"

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. } 
	
ElseIf cTelaPasso == "66"

 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // emitir termo de homologacao
	AAdd(aRet, .F.)	
	AAdd(aRet, cTod("")/*CO1->CO1_DTADJU*/)		
 	AAdd(aRet,.F.)   // RATIFICO
	AAdd(aRet, cTod("")/*CO1->CO1_DTRATI*/)
	AAdd(aRet,Space(200))   // observacoes
	AAdd(aRet, cTod("")) // Data homologacao 
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0043,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir termo de homologação"
	AAdd(aParametros,{5,STR0152,aRet[2],70,,.F.}) //"Adjudicação"	
	AAdd(aParametros,{1,STR0153,aRet[3],"@D","Valdtdig(aRet[3])","","",50,.F.})//"Dt. Adjudicacao"	
	AAdd(aParametros,{5,STR0174,aRet[4],70,,.F.}) //"Ratifico"
	AAdd(aParametros,{1,STR0175,aRet[5],"@D","Valdtdig(aRet[5])","","",50,.F.})//"Dt. do Ratifico"
	AAdd(aParametros,{1,STR0149,aRet[6],"","","","",150,.F.}) //Obs   
	If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "AA")
		AAdd(aParametros,{1,STR0212,aRet[7],"@D","Valdtdig(aRet[7])","","",50,.F.})// "Data da Homologação"
	Else
  		AAdd(aParametros,{1,STR0204,aRet[7],"@D","Valdtdig(aRet[7])","","",50,.F.})// "Data da Assinatura"
	End
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0043 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir termo de homologação"	Alterado o STR0043
	AAdd(aResumo,{1, STR0152 +": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Adjudicacao"
	AAdd(aResumo,{1, STR0153 +": " , {|xRet| DTOC(xRet[3]) }, "" }) //"Dt. Adjudicacao"
	AAdd(aResumo,{1, STR0174 +": " , {|xRet| If(xRet[4]==.T.,STR0013,STR0014)}, "" })//"Ratifico"
    AAdd(aResumo,{1, STR0175 +": " , {|xRet| DTOC(xRet[5]) }, "" }) //"Dt. do Ratifico"
	AAdd(aResumo,{1, STR0149 +": " , {|xRet| AllTrim(xRet[6]) }, "" })//"Obs"
	If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "AA")
	    AAdd(aResumo,{1, STR0212 +": " , {|xRet| DTOC(xRet[7]) }, "" }) //"Data da Homologação"
    Else
	    AAdd(aResumo,{1, STR0204 +": " , {|xRet| DTOC(xRet[7]) }, "" }) //"Dt. da Assinatura"    
    End
    	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao ratifico                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "67"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,2) //"Publicação EXTRATO" 
	AAdd(aRet,CO1->CO1_DTEXTR)  // data publicacao
	AAdd(aRet,Space(200)) // observacao
	AAdd(aRet,Space(200)) // Jornais
           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3, STR0142,aRet[1],{STR0013,STR0014},60,,.F.}) //"Publicação Extrato"
	AAdd(aParametros,{1, STR0020,aRet[2],"@D","Valdtdig(aRet[2])","",,50,.F.})//"Data Publicação"
	AAdd(aParametros,{1, STR0021,aRet[3],"@!","","",,130,.F.})//"Observação"
	AAdd(aParametros,{1, STR0022,aRet[4],"@!","","",,130,.F.})//"Jornais"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0142 +": "		, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Foi Publicado" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0020 +": " 		, {|xRet| DtoC(xRet[2])}, "" })//"Data Publicação"
	AAdd(aResumo,{1, STR0021 +": "		, {|xRet| Alltrim(xRet[3])}, "" })//"Observação"
	AAdd(aResumo,{1, STR0022 +": "		, {|xRet| Alltrim(xRet[4])}, "" })//"Jornais"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1}/*aCampo*/, {1}/*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao	                                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "68"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bPublicacao := {|| .T. }
		
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // aprovacao
	AAdd(aRet,CO1->CO1_DTAPRO)	 // data aprovacao
	AAdd(aRet,Space(200))   // observacoes     		
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0211,aRet[1],{STR0013,STR0014},50,"",.F.})//"Assinatura do Jurídico"
	AAdd(aParametros,{1,STR0204,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da Assinatura"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0211 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Assinatura do Jurídico" 
	AAdd(aResumo,{2, STR0204 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da Assinatura" 
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	

	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back()}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1}/*aCampo*/, {1}/*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }

	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }
	
ElseIf cTelaPasso == "69"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                          
	                                     
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bPublicacao := {|| .T. }
		
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // rubrica juridico
	AAdd(aRet,CO1->CO1_DTAPRO)	 // data rubrica
	AAdd(aRet,Space(200))   // observacoes     		
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0009,aRet[1],{STR0013,STR0014},50,"",.F.})//"Assinatura do Jurídico"
	AAdd(aParametros,{1,STR0010,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data rubrica"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})	

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0009 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Rubrica jurídico" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0010 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da rubrica" 
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"	

	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back()}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1}/*aCampo*/, {1}/*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }

	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

ElseIf cTelaPasso == "70"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cTipDat := ""
	If cPasso == "03"
		cTipDat := "01"
	Endif	
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	If ! Empty(cTipDat)
		bPublicacao := {|| GCP05LDat(cTipDat,aParamBox[1,2][2],@cMsgDatas) }
	Else
		bPublicacao := {|| .T. } 
	Endif	
	
	//-- array com o retorno do parambox
	AAdd(aRet,0) // Etapa
	AAdd(aRet,CtoD(""))  // data publicacao
	AAdd(aRet,Space(200)) // Jornais
	AAdd(aRet,Space(200)) // observacao
	           
	//-- array com a configuracao do parambox           
	AAdd(aParametros,{9, STR0019 + cDescEtapa ,aRet[1],,}) //"Etapa: "
	AAdd(aParametros,{1, STR0020,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data Publicação"
	AAdd(aParametros,{1, STR0022,aRet[3],"@!","","","",130,.F.})//"Jornais"
	AAdd(aParametros,{1, STR0021,aRet[4],"@!","","","",130,.F.})//"Observação"									

    //-- array com os dados para tela de resumo                                       
              
    AAdd(aResumo,{1, STR0019 +": " , {|xRet| Alltrim(xRet[1])}, "" })//"Etapa: "
	AAdd(aResumo,{1, STR0020 +": " , {|xRet| DtoC(xRet[2])}, "" })//"Data Publicação"
	AAdd(aResumo,{1, STR0022 +": " , {|xRet| Alltrim(xRet[3])}	, "" })//"Jornais"   
	AAdd(aResumo,{1, STR0021 +": " , {|xRet| Alltrim(xRet[4])}	, "" })//"Observação"  
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {2} /*aCampo*/, {CtoD("")} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, bPublicacao /*bFuncaoT*/, bPublicacao /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP03() }     

ElseIf cTelaPasso == "71"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeio Panel continuacao Adesão a Ata ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // emitir termo de homologacao
	AAdd(aRet, .F.)	
	AAdd(aRet, cTod("")/*CO1->CO1_DTADJU*/)		
	AAdd(aRet,Space(200))   // observacoes
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0043,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir termo de homologação"
	AAdd(aParametros,{5,STR0152,aRet[2],70,,.F.}) //"Adjudicação"	
	AAdd(aParametros,{1,STR0153,aRet[3],"@D","Valdtdig(aRet[3])","","",50,.F.})//"Dt. Adjudicacao"	
	AAdd(aParametros,{1,STR0149,aRet[4],"","","","",150,.F.}) //Obs

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{4, STR0043 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir termo de homologação"
	AAdd(aResumo,{4, STR0152 +": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Adjudicacao"
	AAdd(aResumo,{4, STR0153 +": " , {|xRet| DTOC(xRet[3]) }, "" }) //"Dt. Adjudicacao"
	AAdd(aResumo,{4, STR0149 +": " , {|xRet| AllTrim(xRet[4]) }, "" })//"Obs"

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. } 

ElseIf cTelaPasso == "72"

 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // emitir termo de homologacao
	AAdd(aRet, .F.)	
	AAdd(aRet, cTod("")/*CO1->CO1_DTADJU*/)		
 	AAdd(aRet,.F.)   // RATIFICO
	AAdd(aRet, cTod("")/*CO1->CO1_DTRATI*/)
	AAdd(aRet,Space(200))   // observacoes
	AAdd(aRet, cTod("")) // Data homologacao 
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0043,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir termo de homologação"
	AAdd(aParametros,{5,STR0152,aRet[2],70,,.F.}) //"Adjudicação"	
	AAdd(aParametros,{1,STR0153,aRet[3],"@D","Valdtdig(aRet[3])","","",50,.F.})//"Dt. Adjudicacao"	
	AAdd(aParametros,{5,STR0174,aRet[4],70,,.F.}) //"Ratifico"
	AAdd(aParametros,{1,STR0175,aRet[5],"@D","Valdtdig(aRet[5])","","",50,.F.})//"Dt. do Ratifico"
	AAdd(aParametros,{1,STR0149,aRet[6],"","","","",150,.F.}) //Obs   
	If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "AA")
		AAdd(aParametros,{1,STR0212,aRet[7],"@D","Valdtdig(aRet[7])","","",50,.F.})// "Dt. da homologacao"
	Else
  		AAdd(aParametros,{1,STR0204,aRet[7],"@D","Valdtdig(aRet[7])","","",50,.F.})// "Data da Assinatura"
	End
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0043 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir termo de homologação"	Alterado o STR0043
	AAdd(aResumo,{1, STR0152 +": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" }) //"Adjudicacao"
	AAdd(aResumo,{1, STR0153 +": " , {|xRet| DTOC(xRet[3]) }, "" }) //"Dt. Adjudicacao"
	AAdd(aResumo,{1, STR0174 +": " , {|xRet| If(xRet[4]==.T.,STR0013,STR0014)}, "" })//"Ratifico"
    AAdd(aResumo,{1, STR0175 +": " , {|xRet| DTOC(xRet[5]) }, "" }) //"Dt. do Ratifico"
	AAdd(aResumo,{1, STR0149 +": " , {|xRet| AllTrim(xRet[6]) }, "" })//"Obs"
	If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "AA")
	    AAdd(aResumo,{1, STR0212 +": " , {|xRet| DTOC(xRet[7]) }, "" }) //"Dt. da Homologacao"
    Else
	    AAdd(aResumo,{1, STR0204 +": " , {|xRet| DTOC(xRet[7]) }, "" }) //"Dt. da Assinatura"    
    End
    	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Informa data de publicacao ratifico                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "73"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}

	//-- array com o retorno do parambox
	AAdd(aRet,2) //"Publicação EXTRATO" 
	AAdd(aRet,CO1->CO1_DTEXTR)  // data publicacao
	AAdd(aRet,Space(200)) // observacao
	AAdd(aRet,Space(200)) // Jornais
           
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3, STR0142,aRet[1],{STR0013,STR0014},60,,.F.}) //"Publicação Extrato"
	AAdd(aParametros,{1, STR0020,aRet[2],"@D","Valdtdig(aRet[2])","",,50,.F.})//"Data Publicação"
	AAdd(aParametros,{1, STR0021,aRet[3],"@!","","",,130,.F.})//"Observação"
	AAdd(aParametros,{1, STR0022,aRet[4],"@!","","",,130,.F.})//"Jornais"
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0142 +": "		, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Foi Publicado" #"Sim" # "Não"
	AAdd(aResumo,{1, STR0020 +": " 		, {|xRet| DtoC(xRet[2])}, "" })//"Data Publicação"
	AAdd(aResumo,{1, STR0021 +": "		, {|xRet| Alltrim(xRet[3])}, "" })//"Observação"
	AAdd(aResumo,{1, STR0022 +": "		, {|xRet| Alltrim(xRet[4])}, "" })//"Jornais"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1}/*aCampo*/, {1}/*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }
                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Recurso ou desclassificacao total - PREGAO, CONVITE, CONCORRENCIA, TOMADA DE PRECOS, CONCURSO                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "74"
          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}
	bFuncoes  := {|| GCP05LDat("02",dDataBase,@cMsgDatas) }
	bSemFunc   := {|| Empty(cMsgDatas:="")}
	
	//-- array com o retorno do parambox
	AAdd(aRet,.F.)  // recurso ate a data
	AAdd(aRet,.F.) 	// desclassificacao total
	AAdd(aRet,Space(200))   // observacoes     	

	//-- array com a configuracao do parambox

	AAdd(aParametros,{5,STR0023,aRet[1],150,,.F.})//"Impugnou"
	AAdd(aParametros,{5,STR0024,aRet[2],70,,.F.})//"Questionou até a data"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0023 +": " , {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" })//"Impugnou"
	AAdd(aResumo,{2, STR0024 +": " , {|xRet| If(xRet[2]==.T.,STR0013,STR0014)}, "" })//"Questionou até a data"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1,2} /*aCampo*/, {.T.,.T.} /*aConteudo*/, 2 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }

	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }
 
// SRP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	SRP - Aprovacao - Rubrica Juridico e Indica comissao - Pregão \ Menor Preço                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "75"                                               

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Inicio do Panel                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}                       
	bFuncoes    := {|| GCP05LDat("09",dDataBase,@cMsgDatas) }
	bSemFunc    := {|| Empty(cMsgDatas:="")}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If((CO1->CO1_SRP=="N" .Or. CO1->CO1_SRP=="2"),.F.,.T.))  // rubrica juridico 
	AAdd(aRet,cTod("")/*CO1->CO1_DTSRP*/) // data rubrica
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0201,aRet[1],120,,.F.}) //"Pertence ao Sistema de Registro de Preço"
	AAdd(aParametros,{1,STR0202,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data da regulamentação"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0201 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Pertence ao Sistema de Registro de Preço" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0202 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data da regulamentação"
	AAdd(aResumo,{2, STR0149 + ": ", {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_RUBRIC=="N",.F.,.T.))  // rubrica juridico
	AAdd(aRet,cTod("")/*CO1->CO1_DTRUBR*/)  // data rubrica
	AAdd(aRet,If(CO1->CO1_COMISS=="S",.T.,.F.)) 	// indicado comissao
	AAdd(aRet,CO1->CO1_DTCOMI)	 // data comissao
	AAdd(aRet,If(CO1->CO1_VALREQ=="S",.T.,.F.)) 	// validacao requisitante
	AAdd(aRet,CO1->CO1_DVLREQ)	 // data val. requisitante
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0009,aRet[1],60,,.F.}) //"Rubrica jurídico"
	AAdd(aParametros,{1,STR0010,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data rubrica"
	AAdd(aParametros,{5,STR0011,aRet[3],60,,.F.})//"Indicado comissão"
	AAdd(aParametros,{1,STR0012,aRet[4],"@D","Valdtdig(aRet[4])","","",50,.F.})//"Data indicação"	
	AAdd(aParametros,{5,STR0154,aRet[5],60,,.F.})//"Validacao Requisitante"
	AAdd(aParametros,{1,STR0155,aRet[6],"@D","Valdtdig(aRet[6])","","",50,.F.})//"Data Validacao"	  
	AAdd(aParametros,{1,STR0149,aRet[7],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0009 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Rubrica jurídico" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0010 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data rubrica"
	AAdd(aResumo,{2, STR0011 + ": ", {|xRet| If(xRet[3]==.T.,STR0013,STR0014)}, "" })//"Indicado comissão"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0012 + ": ", {|xRet| DtoC(xRet[4])}, "" })//"Data indicação"
	AAdd(aResumo,{2, STR0154 + ": ", {|xRet| If(xRet[5]==.T.,STR0013,STR0014)}, "" })//"Validacao Requisitante"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0155 + ": ", {|xRet| DtoC(xRet[6])}, "" })//"Data Validacao"
	AAdd(aResumo,{2, STR0149 + ": ", {|xRet| AllTrim(xRet[7]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() } //.F. }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // aprovacao
	AAdd(aRet,CO1->CO1_DTAPRO)	 // data aprovacao
	AAdd(aRet, Space(200) )      // observacoes     	
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0015,aRet[1],{STR0013,STR0014},50,"",.F.})//"Chancela do edital pela autoridade competente"
	AAdd(aParametros,{1,STR0016,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da chancela"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0015 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Chancela do edital pela autoridade competente"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0016 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da chancela"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }    
	
	// SRP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	SRP - Prorrogacao                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "76"                                               

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Inicio do Panel                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If((CO1->CO1_SRP=="N" .Or. CO1->CO1_SRP=="2"),.F.,.T.))  // Prorrogação do SRP 
	AAdd(aRet,cTod("")/*CO1->CO1_DTSRP*/) // data prorrogação
	AAdd(aRet, CO1->CO1_QTDSRP)
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0205,aRet[1],180,,.F.}) //"Prorrogação autorizada pela autoridade máxima do órgão ou entidade"
	AAdd(aParametros,{1,STR0206,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data da prorrogação"
    AAdd(aParametros,{1,"Qtd de dias a prorrogar",aRet[3],"@E 999","","","",3,.F.})
	AAdd(aParametros,{1,STR0149,aRet[4],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0205 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Prorrogação autorizada pela autoridade máxima do órgão ou entidade" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0206 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data da prorrogação"
	AAdd(aResumo,{2, "Quantidade de dias a prorrogar" + ": ", {|xRet| Str(xRet[3])}, "" })//"Data da prorrogação"
	AAdd(aResumo,{2, STR0149 + ": ", {|xRet| AllTrim(xRet[4]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }    


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	SRP - Aprovacao - Rubrica Juridico e Indica comissao - Pregão \ Menor Preço                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "77"                                               

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Inicio do Panel                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

 	aParametros := {}
	aRet        := {}
	aResumo     := {}   
	bFuncoes    := {|| GCP05LDat("09",dDataBase,@cMsgDatas) }
	bSemFunc    := {|| Empty(cMsgDatas:="")}
		
	//-- array com o retorno do parambox
	AAdd(aRet,If((CO1->CO1_SRP=="N" .Or. CO1->CO1_SRP=="2"),.F.,.T.))  // Pertence ao SRP
	AAdd(aRet,CO1->CO1_DTSRP)  // data do SRP                   
	AAdd(aRet,If((CO1->CO1_SRPCC=="S" .Or. CO1->CO1_SRPCC=="1"),.T.,.F.))  // Autorizado pelo competente do SRP
	AAdd(aRet,CO1->CO1_DTSRPC)  // data SRP	
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0201,aRet[1],120,,.F.}) //"Pertence ao Sistema de Registro de Preço"
	AAdd(aParametros,{1,STR0202,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data da regulamentação"
	AAdd(aParametros,{5,STR0203,aRet[3],120,,.F.}) //"Assinado pela autoridade máxima da instituição"
	AAdd(aParametros,{1,STR0204,aRet[4],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data da assinatura"
	AAdd(aParametros,{1,STR0149,aRet[5],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0201 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Pertence ao Sistema de Registro de Preço" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0202 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data da regulamentação"
	AAdd(aResumo,{2, STR0203 + ": ", {|xRet| If(xRet[3]==.T.,STR0013,STR0014)}, "" }) //"Assinado pela autoridade máxima da instituição" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0204 + ": ", {|xRet| DtoC(xRet[4])}, "" })//"Data da assinatura"	
	AAdd(aResumo,{2, STR0149 + ": ", {|xRet| AllTrim(xRet[5]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| .F. }
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 2 /*nPanelF*/, bFuncoes /*bFuncaoT*/, bSemFunc /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If(CO1->CO1_RUBRIC=="S",.T.,.F.))  // rubrica juridico
	AAdd(aRet,CO1->CO1_DTRUBR)  // data rubrica
	AAdd(aRet,If(CO1->CO1_COMISS=="S",.T.,.F.)) 	// indicado comissao
	AAdd(aRet,CO1->CO1_DTCOMI)	 // data comissao
	AAdd(aRet,If(CO1->CO1_VALREQ=="S",.T.,.F.)) 	// validacao requisitante
	AAdd(aRet,CO1->CO1_DVLREQ)	 // data val. requisitante
	AAdd(aRet, Space(200) )   // observacoes     	
	                
	//-- array com a configuracao do parambox
	AAdd(aParametros,{5,STR0009,aRet[1],60,,.F.}) //"Rubrica jurídico"
	AAdd(aParametros,{1,STR0010,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.})//"Data rubrica"
	AAdd(aParametros,{5,STR0011,aRet[3],60,,.F.})//"Indicado comissão"
	AAdd(aParametros,{1,STR0012,aRet[4],"@D","Valdtdig(aRet[4])","","",50,.F.})//"Data indicação"	
	AAdd(aParametros,{5,STR0154,aRet[5],60,,.F.})//"Validacao Requisitante"
	AAdd(aParametros,{1,STR0155,aRet[6],"@D","Valdtdig(aRet[6])","","",50,.F.})//"Data Validacao"	  
	AAdd(aParametros,{1,STR0149,aRet[7],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0009 + ": ", {|xRet| If(xRet[1]==.T.,STR0013,STR0014)}, "" }) //"Rubrica jurídico" #"Sim" # "Não"
	AAdd(aResumo,{2, STR0010 + ": ", {|xRet| DtoC(xRet[2])}, "" })//"Data rubrica"
	AAdd(aResumo,{2, STR0011 + ": ", {|xRet| If(xRet[3]==.T.,STR0013,STR0014)}, "" })//"Indicado comissão"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0012 + ": ", {|xRet| DtoC(xRet[4])}, "" })//"Data indicação"
	AAdd(aResumo,{2, STR0154 + ": ", {|xRet| If(xRet[5]==.T.,STR0013,STR0014)}, "" })//"Validacao Requisitante"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0155 + ": ", {|xRet| DtoC(xRet[6])}, "" })//"Data Validacao"
	AAdd(aResumo,{2, STR0149 + ": ", {|xRet| AllTrim(xRet[7]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() } //.F. }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {.T.} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aParametros := {}
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,1)  // aprovacao
	AAdd(aRet,CO1->CO1_DTAPRO)	 // data aprovacao
	AAdd(aRet, Space(200) )      // observacoes     	
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0015,aRet[1],{STR0013,STR0014},50,"",.F.})//"Chancela do edital pela autoridade competente"
	AAdd(aParametros,{1,STR0016,aRet[2],"@D","Valdtdig(aRet[2])","","",50,.F.}) //"Data da chancela"
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.})

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{2, STR0015 + ": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" })//"Chancela do edital pela autoridade competente"#"Sim" # "Não"
	AAdd(aResumo,{2, STR0016 + ": " , {|xRet| DtoC(xRet[2])}, "" })//"Data da chancela"
	AAdd(aResumo,{2, STR0149 + ": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"

	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 3 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 4 /*nPanelT*/, 4 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := .T. }    

//srp new
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Publicacao assinada - PREGAO                                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTelaPasso == "78"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Primeiro Panel                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}                    
	aRet        := {}
	aResumo     := {}
	
	//-- array com o retorno do parambox
	AAdd(aRet,If((CO1->CO1_SRP == "S" .Or. CO1->CO1_SRP == "1"),1,2))   // fornecedores preenchidos
//	AAdd(aRet,Space(200))   // observacoes     	
	
	//-- array com a configuracao do parambox - usado para mensagens, nao usa parambox
	AAdd(aParametros,If(aRet[1]==1,"Edital pertence a um Sistema de Registro de Preço","Não Pertence ao Sistema de Registro de Preço"))//STR0047"Exige caução para contrato"##"Não exige caução para contrato"
//	AAdd(aParametros,{1,STR0149,aRet[2],"","","","",150,.F.})
	
    //-- array com os dados para tela de resumo
	AAdd(aResumo,{1, STR0244, {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Edital pertence a um Sistema de Registro de Preço:"
//	AAdd(aResumo,{1, STR0149 + ": " , {|xRet| AllTrim(xRet[2]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
 	bVoltar     := {|| .F.}
	bAvancar    := {|| GCP05Next( 1 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 2 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, /*bFuncaoF*/ ) } 
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.F.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Segundo Panel                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aParametros := {}
	aRet        := {}
	aResumo     := {}          
	bFuncoes  := {|| GCP05VP78() } //GCP05LDat

	//-- array com o retorno do parambox
	AAdd(aRet,1)   // emitir Ata SRP
	AAdd(aRet, cTod("")/*CO1->CO1_DTADJU*/)		
	AAdd(aRet,Space(200))   // observacoes
	
	//-- array com a configuracao do parambox
	AAdd(aParametros,{3,STR0225,aRet[1],{STR0013,STR0014},50,,.F.}) //"Emitir a Ata do Sistema de Registro de Preço"
	AAdd(aParametros,{1,STR0226,aRet[2],"@D","","","",50,.F.})//"Dt. da emissão da Ata"	
	AAdd(aParametros,{1,STR0149,aRet[3],"","","","",150,.F.}) //Obs

    //-- array com os dados para tela de resumo
	AAdd(aResumo,{4,STR0225 +": " , {|xRet| If(xRet[1]==1,STR0013,STR0014)}, "" }) //"Emitir a Ata do Sistema de Registro de Preço"
	AAdd(aResumo,{4, STR0226 +": " , {|xRet| DTOC(xRet[2]) }, "" }) //"Dt. da emissão da Ata"
	AAdd(aResumo,{4, STR0149 +": " , {|xRet| AllTrim(xRet[3]) }, "" })//"Obs"
	
	//-- acoes dos botoes Voltar e Avancar
	bVoltar     := {|| GCP05Back() }
	bAvancar    := {|| GCP05Next( 2 /*nPanel*/, {1} /*aCampo*/, {1} /*aConteudo*/, 1 /*nTipo*/, 3 /*nPanelT*/, 3 /*nPanelF*/, /*bFuncaoT*/, bFuncoes/*bFuncaoF*/ ) }
	
	AAdd(aParamBox,{aParametros,aRet,bVoltar,bAvancar,aResumo,.T.})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Ultimo Panel                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- acao do botao Finalizar - Chama funcao para validar a finalizacao do Wizard
	bConfirmar  := {|| lOk := GCP05VP78() }


EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Cria objeto Wizard                                                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//-- acoes dos botoes Voltar e Avancar
bVoltar  := aParamBox[1,3]
bAvancar := aParamBox[1,4]
                               
oWizard := APWizard():New(cTit1, If(aParamBox[1,6],cTit2,""), cTitulo, "", bAvancar, bFinalizar, .T., , , .T.)

oWizard:oFinish:cCaption := "Con&firmar"
oWizard:oFinish:cTitle   := "Con&firmar"

oPanel := oWizard:GetPanel(nPanel)

If aParamBox[1,6]
	//-- chamada da funcao parambox()
	ParamBox(aParamBox[1,1],"",@aParamBox[1,2],,,.T.,80,3,oPanel)
Else
	//-- mostra mensagens          
	aMsgs  := aParamBox[1,1]
	cTexto := "" 
	For nX:=1 To Len(aMsgs)
		cTexto += aMsgs[nX] +chr(13)+chr(10) +chr(13)+chr(10)
	Next
	@ 20,20 SAY cTexto SIZE 200,50 OF oPanel PIXEL
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se tiver mais de um panel cria os novos panel's                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nX:=2 To Len(aParamBox)
	
	nPanel ++
	
	//-- acoes dos botoes Voltar e Avancar e Finalizar
	bVoltar    := aParamBox[nX,3]
	bAvancar   := aParamBox[nX,4]
	bFinalizar := {|| .F. }
	                                                  
	//-- cria novo panel
	oWizard:NewPanel( cTit1, cTit2, bVoltar, bAvancar, bFinalizar, .T., )
	oPanel := oWizard:GetPanel(nPanel)
	
	If Len( aParamBox[nX,2] ) == 1
		Aadd( aParamBox[nX,2], aParamBox[nX,2,1] )	
	EndIf
	//-- chamada da funcao parambox()
	ParamBox(aParamBox[nX,1],"",@aParamBox[nX,2],,,.T.,80,3,oPanel)
	
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Cria ultimo panel com o resumo dos parametros informados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nPanel ++

//-- acao do botao Voltar
bVoltar    := {|| GCP05Back() }

//-- cria novo panel
oWizard:NewPanel( cTit1, STR0084, bVoltar, bAvancar, bConfirmar, .T., )//"Resumo das informações."
oPanel := oWizard:GetPanel(nPanel)
                                                             
//-- monta Get com o texto com o resumo dos parametros informados
@ 5,5 GET oMemo VAR cResumo MEMO SIZE 275,122 OF oPanel PIXEL
oMemo:lReadOnly := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Mostra objeto Wizard                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oWizard:Activate( .T.,,, )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Faz a gravacao das informacoes conforme as respostas ( parambox )                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lOk
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 01                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPasso == "01"
	
		//-- segunda tela
		aRet       := aParamBox[1,2]
		lRubrica   := aRet[1]
		lComissao  := aRet[3]
		cRubrica   := Iif(aRet[1],"S","N")
		dRubrica   := aRet[2]
		cComissao  := Iif(aRet[3],"S","N")
		dComissao  := aRet[4]
		cValRequis := Iif(aRet[5],"S","N")
		dDtValReq  := aRet[6]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[7]

		//-- primeiro tela
		aRet       := aParamBox[2,2]
		nAprovacao := aRet[1]
		dAprovacao  := aRet[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet[3]

		//-- define proximo passo

		cProxPasso := "02"
		
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo //"Passo: "
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_COMISS" , cComissao   },;
					  	{"CO1_RUBRIC" , cRubrica    },;
					  	{"CO1_DTCOMI" , dComissao   },;
					  	{"CO1_DTRUBR" , dRubrica    },;
					  	{"CO1_DTAPRO" , dAprovacao  },;
					  	{"CO1_PASSO"  , cProxPasso  },;
						{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_VALREQ" , cValRequis  },;
						{"CO1_DVLREQ" , dDtValReq   },;
						{"CO1_DESETA" , cDescEtapa  }}
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 02                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "02"
		
		//-- primeira tela
		If !(CO1->CO1_MODALI == "PG")
			aRet       := aParamBox[1,2]
			cCaucao    := Iif(aRet[1]== .T.,"S","N")
			cContrato  := Iif(aRet[2]== .T.,"S","N")
			cEtapa 	   := "PB"
			cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
			cCO7Obs001 := STR0092 + cPasso + " - " + aRet[3]
		Else
			aRet       := aParamBox[1,2]   
			cCaucao	   := ""	
			cContrato  := Iif(aRet[1]== .T.,"S","N")
			cEtapa 	   := "PB"
			cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
			cCO7Obs001 := STR0092 + cPasso + " - " + aRet[2]		
		EndIf
		

		//-- define proximo passo
		If !(CO1->CO1_MODALI == "DL" .and. (AllTRim(CO1->CO1_TIPO) == "DV") .Or. CO1->CO1_MODALI == "PG")  		
			cProxPasso := "03"                                              
		Else
			cProxPasso := "70"		
		End
			                
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_PASSO"  , cProxPasso },;
					  	{"CO1_CAUCAO" , cCaucao    },;
						{"CO1_ETAPA"  , cEtapa     },;
						{"CO1_DESETA" , cDescEtapa },;
						{"CO1_CAUCAO" , cContrato  },;
						{"CO1_CONTRA" , cContrato  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 03                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "03"
		
		//-- primeira tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cEtapa     := "PB"    // publicacao
		cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
		dDtAberEdi := aRet[4]
		If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")  
			cHrAberEdi := aRet[5]
			cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]
	    End
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[5]
		                         		
		//-- define proximo passo
		If AllTrim(CO1->CO1_MODALI) == "PG"
			cProxPasso := "04"
			cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
		ElseIf AllTrim(CO1->CO1_MODALI) $ "CV/CC/TP/CS"
			cProxPasso := "74" //"05" - CNI
			cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
		ElseIf AllTrim(CO1->CO1_MODALI) $ "LL/DL"
			cProxPasso := "06"
			cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
		Endif

		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1            

		If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")  		
			aGrvCO1 := {	{"CO1_DTPUBL", dDataPub   },;
							{"CO1_ETAPA" , cEtapa     },;
							{"CO1_DESETA", cDescEtapa },;
							{"CO1_DTEDIT", dDtAberEdi },;
							{"CO1_HREDIT", cHrAberEdi },;
							{"CO1_PASSO" , cProxPasso }}
		Else
			aGrvCO1 := {	{"CO1_DTPUBL", dDataPub   },;
							{"CO1_ETAPA" , cEtapa     },;
							{"CO1_DESETA", cDescEtapa },;
							{"CO1_DTEDIT", dDtAberEdi },;
							{"CO1_PASSO" , cProxPasso }}
		End
		
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 04                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "04" 
		
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		cImpugnou  := Iif(aRet1[1]==.T.,"S","N")
		cQuestion  := Iif(aRet1[2]==.T.,"S","N")
		nDecisao   := aRet2[1]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]

		//-- define proximo passo
		If cImpugnou == "N" .And. cQuestion == "N"
			//Troca a Etapa e vai para o proximo passo
			cEtapa     := "PX"
			cDescEtapa := STR0093 //"PREGAO"
			cProxPasso := "07"
		Else
			If nDecisao == 1			// Encerrar
				cEtapa     := "PR" 
				cDescEtapa := STR0094 //"PROCESSO REVOGADO"
			ElseIf nDecisao == 2		// Volta para Edital
				cEtapa     := "ED"
				cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
				cVersao    := Soma1(cVersao,3)
				cProxPasso := "01"
			ElseIf nDecisao == 3		// Pedido de Compra
				cEtapa     := "PM"
				cDescEtapa := STR0095 //"CONTRATACAO DIRETA"
				lPedManu   := .T.
			Else						//Troca a Etapa e vai para o proximo passo
				cEtapa     := "PX"
				cDescEtapa := STR0093 //"PREGAO"
				cProxPasso := "07"
			EndIf
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_VERSAO" , cVersao     },;
						{"CO1_PASSO"  , cProxPasso  }}
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 05                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "05"		 
		
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		cImpugnou  := Iif(aRet1[1]==.T.,"S","N")
		cQuestion  := Iif(aRet1[2]==.T.,"S","N")
		nDecisao   := aRet2[1]
	    cEtapa     := "PB"
		cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]
		
		//-- define proximo passo
		If cImpugnou == "N" .And. cQuestion == "N"
		    cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
			cProxPasso := "13"
		Else
			If nDecisao == 1  // Encerrar
				//cEtapa     := "PE"
				cEtapa     := "PR"
				cDescEtapa := STR0085//"PROCESSO REVOGADO"
			ElseIf nDecisao == 2  // Volta para Edital
			    cEtapa     := "ED"
				cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
				cVersao    := Soma1(cVersao,3)
				cProxPasso := "01"
			ElseIf nDecisao == 3  // Volta para Publicação
			    cEtapa     := "PB"
				cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
				cVersao    := Soma1(cVersao,3)
				cProxPasso := "03"
			ElseIf nDecisao == 4  // Abertura de documentacao
				cEtapa     := "AD"
				cDescEtapa := STR0096 //"ABERTURA DOCUMENTACAO"
				cProxPasso := "12"
			EndIf
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_VERSAO" , cVersao     },;
						{"CO1_PASSO"  , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 06                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "06"	 
		
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		cImpugnou  := Iif(aRet1[1]==.T.,"S","N")
		cQuestion  := Iif(aRet1[2]==.T.,"S","N")
		nDecisao   := aRet2[1]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]
		
		//-- define proximo passo
		If cImpugnou == "S" .Or. cQuestion == "S"
			If nDecisao == 1  // Encerrar
				cEtapa := "PE"
				cDescEtapa := STR0085//"PROCESSO REVOGADO"
			ElseIf nDecisao == 2  // Volta para Edital
				cEtapa     := "ED" // Edital
				cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
				cVersao    := Soma1(cVersao,3)
				cProxPasso := "01"
			Else
			    cEtapa     := "PB"
				cDescEtapa := STR0088//"EDITAL DISPONIVEL"
				cProxPasso := "25" // proxima etapa - verifica deserta
			EndIf
		Else
		    cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
			cProxPasso := "25" // proxima etapa - verifica deserta
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_VERSAO" , cVersao     },;
						{"CO1_PASSO"  , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 07                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "07"		 

		aRet1      := aParamBox[2,2]
		aRet2      := aParamBox[3,2]
		aRet3      := aParamBox[4,2]
		aRet4	   := aParamBox[5,2] 
		cGera	   := aRet4[1]
		cRecurso   := Iif(aRet2[1]== 1,"S","N")
		nDecisao   := aRet3[1]
		lGanhador  := aGanhadores[3]
		lPedOk     := UPPER(ALLTRIM(aRet1[1])) == "GANHADORES OK"   
		lPedNo     := UPPER(ALLTRIM(aRet1[1])) == "GANHADORES REVOGADOS"
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]
		cCO7Obs003 := STR0092 + cPasso + " - " + aRet3[2]						

		If lGanhador
		If cRecurso == "S"
			If nDecisao == 1		// Encerrar
				cEtapa     := "PR"
					cDescEtapa := "" //Irá respeitar descrição no SX5
			ElseIf nDecisao == 2	// Pregao externo, volta para o Passo 7
				cProxPasso := cPasso
			ElseIf nDecisao == 3	// Pedido de Compra    
				If lPedOk
					If cGera == 1  //Pedido de Compra    
						cEtapa     := "PC" // pedido de compra
						cEtapaGera  := "P"
						cDescEtapa := STR0097 //"PEDIDO DE COMPRA / SERVICO"
						lGanhador  := .T.
						lPedCompra := .T.					
					ElseIf cGera == 2 // Contrato
						cEtapa     := "CO" // contrato
						cEtapaGera  := "C"
						cDescEtapa := STR0098 //"CONTRATO"
						lGanhador  := .T.
						lContrato  := .T.					
					EndIf
				ElseIf lPedNo // Processo Revogado deve parar andamento         
					cEtapa     := "PR" 
					cDescEtapa := STR0094 //"PROCESSO REVOGADO"		
				EndIf
			Else					// proxima etapa
				cEtapa     := "PX"
				cDescEtapa := STR0093 //"PREGAO"
				cProxPasso := "08"
			EndIf
		Else
			cEtapa     := "PX"
			cDescEtapa := STR0093 //"PREGAO"
			cProxPasso := "08"
		EndIf
		Else     
			cEtapa     := "PE"
			cDescEtapa := "" //Irá respeitar descrição no SX5
		EndIf

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 + cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_COPC"  , cEtapaGera  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 08                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "08"
		
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		aRet3      := aParamBox[3,2]
		aRet4      := aParamBox[4,2]
		
		cReuniaoD  := Iif(aRet1[1]== 1,"S","N")
		cDespacho  := Iif(aRet3[1]== 1,"S","N")
		cTermoHomo := Iif(aRet4[1]== 1,"S","N")
		cAdjudicac := Iif(aRet4[2]==.T.,"S","N")
		dDtAdjudic := aRet4[3]
      	dDtRatific := aRet4[6] // FSW
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet4[4]
		
		If cReuniaoD == "S"
			If cDespacho == "S"
				lDespacho := .T.
			EndIf
		Else
			If cTermoHomo == "S"
				lTermoHomo := .T.
			EndIf
		EndIf

		cEtapa     := "HO"		
		cDescEtapa := STR0247	//"HOMOLOGAÇÃO"
		cProxPasso := "09"
		
	    IF CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR" // FSW
   			cEtapa     := "PB"
   			cDescEtapa := STR0141 //"PUBLICACAO RATIFICO"
			cProxPasso := "35"
		EndIf

		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_DTADJU", dDtAdjudic  },;
						{"CO1_DTRATI", dDtRatific  },; // FSW
						{"CO1_RD"    , cReuniaoD   }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 09                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "09"
		
		aRet1      := aParamBox[1,2]
		aRet2 	   := aParamBox[2,2]
		cHomologa  := Iif(aRet2[1]== 1,"S","N")
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]
		
		If CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW   
			cEtapa     := "GP"			
			cDescEtapa := STR0147 //"GERAR PEDIDO / CONTRATO"
			cProxPasso := "36"  // GERAR PEDIDO / CONTRATO
		Else    
			If cHomologa == "S"		//Emite o Relatorio e Troca a Etapa
				lExtrHomo  := .T.
			End
			cEtapa	   := "PB"  
			cDescEtapa := STR0099 //"PUBLICACAO DA HOMOLOGACAO"
			cProxPasso := "10"
		Endif


		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 10                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "10"	 
		
		aRet1		:= aParamBox[1,2]
		dDataPub	:= aRet1[2]   
		If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")  
			cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[6]
		Else
			cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[5]		
		End
		
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")
			cEtapa     := "AS"
			cDescEtapa := STR0103 //"ASSINATURA DO CONTRATO"
			cProxPasso := "11"
		Else
			cDescEtapa := STR0043 //"Emitir termo de homologação"
			cEtapa     := "HO"	
			cProxPasso := "66"		
		End
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTPUBL", dDataPub   },;
						{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_PASSO" , cProxPasso }}
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 11                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "11"		 
		
		aRet1		:= aParamBox[3,2]
		aRet2		:= aParamBox[4,2]
		aRet3       := aParamBox[5,2]
		aRet4       := aParamBox[6,2]
		cPubAssina	:= Iif(aRet1[1]== 1,"S","N")
		cNegocia	:= Iif(aRet3[1]== 1,"S","N")
		cGerar      := aRet2[1]  
		lPedOk     	:= UPPER(ALLTRIM(aRet4[1])) == "GANHADORES OK"
		cCO7Obs001  := STR0092 + cPasso + " - " + aParamBox[2,2][2]
		cCO7Obs002  := STR0092 + cPasso + " - " + aParamBox[3,2][2]
		cCO7Obs003  := STR0092 + cPasso + " - " + aParamBox[4,2][2]
		cCO7Obs004  := STR0092 + cPasso + " - " + aParamBox[6,2][2]

		If cPubAssina == "S"
			If lPedOk
				If lPrjCni
					If cGerar == 1 // pedido de compra
						cEtapa    	:= "PC"
						cDescEtapa	:= STR0097 //"PEDIDO DE COMPRA / SERVICO"
						lGanhador	:= .T.
						lPedCompra	:= .T.
						cEtapaGera	:= "P"
					Else //Contrato
						cEtapa     	:= "CO"  // contrato
						cDescEtapa	:= STR0098 //"CONTRATO"
						lGanhador 	:= .T.
						lContrato 	:= .T.
						cEtapaGera	:= "C"
					EndIf				
				Else
					If cGerar == 1 // pedido de compra
						If AllTrim(CO1->CO1_SRP) == "S" .Or. AllTrim(CO1->CO1_SRP) == "1" 
							cEtapa     := "SR"//"AP" 
							cDescEtapa := STR0227 //"Ata de Sistema Registro de Preço"   
							cEtapaGera := "P" 
							lGanhador	:= .T.							
							lPedCompra  := .T.
							cProxPasso := "78"
						Else	
							cEtapa      := "PC"
							cDescEtapa  := STR0097 //"PEDIDO DE COMPRA / SERVICO"
							cEtapaGera  := "P"
							lGanhador	:= .T.
							lPedCompra  := .T.
						EndIf
					ElseIf cGerar == 2 	// contrato 
						If AllTrim(CO1->CO1_SRP) == "S" .Or. AllTrim(CO1->CO1_SRP) == "1"
							cEtapa     := "SR"//"AP" 
							cDescEtapa := "" //"CONTRATO"   
							cEtapaGera := "C"
							cProxPasso := "78"
							lGanhador	:= .F.
							lContrato  	:= .T.							
						Else
							cEtapa     	:= "CO"  // contrato
							cEtapaGera	:= "C"
							cDescEtapa 	:= STR0098 //"CONTRATO"
							lGanhador	:= .F.
							lContrato  	:= .T.
						EndIf  
					Endif
				EndIf
			Else
				cEtapa      := "PE"
				cDescEtapa := "" //Irá respeitar descrição no SX5
			EndIf
		Else
			If cNegocia == "S"
				cEtapa     := "HO"
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "20"
			Else
				cEtapa     := "PE"
				cDescEtapa := "" //Irá respeitar descrição no SX5
			EndIf
		EndIf
		
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_PASSO" , cProxPasso },;
						{"CO1_COPC"  , cEtapaGera }}
								
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 12                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "12"		 
		
		aRet2      := aParamBox[2,2]
		aRet3      := aParamBox[3,2]
		cDeserta   := Iif(aRet2[1]== 1,"S","N")
		nDecisao   := aRet3[1]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet3[2]
		
		If cDeserta == "S"
			//-- define proximo passo
			If nDecisao == 1  // Encerrar
				cEtapa     := "PE"
				cDescEtapa := "" //Irá respeitar descrição no SX5
			ElseIf nDecisao == 2  // Volta para Edital
				cEtapa     := "ED"
				cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
				cVersao    := Soma1(cVersao,3)
				cProxPasso := "01"
			ElseIf nDecisao == 3  // Pedido manual
				cEtapa     := "PM"
				cDescEtapa := STR0095 //"CONTRATACAO DIRETA"
				lPedManu   := .T.
			Else
				cProxPasso := "14" // proxima etapa
				cDescEtapa := STR0104 // "PUBLICACAO DA HABILITACAO"
			EndIf
		Else
			cProxPasso := "14" // proxima etapa
			cDescEtapa := STR0104 // "PUBLICACAO DA HABILITACAO"
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_VERSAO" , cVersao     },;
						{"CO1_PASSO"  , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 13                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "13"		 
		
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		aRet3      := aParamBox[3,2]
		cPreQuali  := If(aRet1[1]==1,"S","N")
		cJaAbriu   := If(aRet2[1]==1,"S","N")
		cTecPreco  := If(aRet3[1]==1,"S","N")
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]
		cCO7Obs003 := STR0092 + cPasso + " - " + aRet3[2]
		
		//-- define proximo passo
		If cJaAbriu == "S" .Or. cPreQuali == "N" // ja abriu
			If cTecPreco == "S"  // tem tecnica preco
				If CO1->CO1_MODALI == 'CV' .And. cPreQuali == "S"
					cEtapa 		:= "AD"
					cDescEtapa	:= STR0259
				Else
					cEtapa     := "TP"
					cDescEtapa := STR0105 //"TECNICA / TECNICA PRECO"
				EndIf
				cTecPre	   := "S"
				//FSW
				If CO1->CO1_MODALI $ 'TP, CC' .Or. CO1->CO1_MODALI == 'CV'.And. cPreQuali == "S"
					cProxPasso := "44" // abertura tecnica
				ElseIf CO1->CO1_MODALI == 'CV' .And. cPreQuali == "N"
					cProxPasso := "51" //Tecnica e preco
					If CO1->(FieldPos("CO1_INVFAS")) > 0
						CO1->CO1_INVFAS := .T.
					EndIf
				else
					cProxPasso := "17" // abertura tecnica 
				EndIf
				//FSW
			Else // nao tem tecnica preco
				If CO1->CO1_MODALI == 'CV' .And. cPreQuali == "S"
					cEtapa 		:= "AD"
					cDescEtapa	:= STR0259
				Else
					cEtapa 		:= "AC"
					cDescEtapa	:= STR0106 //"ABERTURA COMERCIAL"
					If CO1->(FieldPos("CO1_INVFAS")) > 0
						CO1->CO1_INVFAS := .T.
					EndIf
				EndIf	
				cTecPre	   := "N"
				//FSW
				If CO1->CO1_MODALI $ 'TP, CC' .Or. CO1->CO1_MODALI == 'CV' .And. cPreQuali == "S"
					cProxPasso := "45" // abertura tecnica
				ElseIf CO1->CO1_MODALI == 'CV' .And. cPreQuali == "N"
					cProxPasso := "54" // abertura comercial.
				Else
					cProxPasso := "23" // abertura comercial
				EndIf
			Endif
		Else  // nao abriu
			cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
			cProxPasso := "13"
			cTecPre	   := " "			
		Endif
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_TECPRE", cTecPre		}}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 14                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "14"		 
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]
		                         
		//-- define proximo passo
		cEtapa     := "AD"			
		cDescEtapa := STR0100 // "HABILITACAO"
		cProxPasso := "15"
		
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_DTPUBL", dDataPub   },;						
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 15                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "15"		 
	
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		If	!lPrjCni .And. CO1->CO1_MODALI == "CC"
			aRet3      := aParamBox[3,2]
			cTermoHomo := Iif(aRet3[1]== 1,"S","N")
		EndIf

		cRecurso   := If(aRet1[1]==.T.,"S","N")
		cInabilit  := If(aRet1[2]==.T.,"S","N")
		nDecisao   := aRet2[1]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]
		                         
		//-- define proximo passo
		If cRecurso == "S" .Or. cInabilit == "S"  // se recurso ate a data ou inabilitacao total
			If nDecisao == 1  // encerrar
				cEtapa     := "PE"
				cDescEtapa := "" //Irá respeitar descrição no SX5
			ElseIf nDecisao == 2  //Retorna para escolha do vencedor
				cEtapa     := "HO"
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "20"				
			ElseIf nDecisao == 3  // Proxima etapa
				If CO1->CO1_MODALI $ 'TP, CV, CC'                   
				   	cDescEtapa := STR0172 //"PUBLICACAO EXTRATO DE CONTRATO"
		        	cProxPasso := "46" //"46"  // publicacao - Solicitação CNI        	
					cEtapa     := "PB"		
				Else                                 
					cEtapa     := "PM"
					cDescEtapa := STR0095 //"CONTRATACAO DIRETA"
					lPedManu   := .T.
				EndIf
			Else
				cEtapa     := "AD"
				cDescEtapa := STR0100 // "HABILITACAO"
				cProxPasso := "16"  // tecnica preco
			Endif	
		Else
			If CO1->CO1_MODALI $ 'TP, CV, CC' 
			   	cDescEtapa := STR0172 //"PUBLICACAO EXTRATO DE CONTRATO"
	        	cProxPasso := "46" //"46"  // publicacao - Solicitação CNI        	
				cEtapa     := "PB"			

				If !lPrjCni .And. CO1->CO1_MODALI=="CC" .And. cTermoHomo == "S"
					lTermoHomo := .T.
				EndIf

			Else
				cEtapa     := "AD"
				cDescEtapa :=  STR0100 // "HABILITACAO"
				cProxPasso := "16"  // tecnica preco
			EndIf
		Endif		
		
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 16                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "16"
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		aRet3      := aParamBox[3,2]
		cConcurso  := If(aRet1[1]==1,"S","N")
		cTecPreco  := If(aRet2[1]==1,"S","N")
		cPreQuali  := If(aRet3[1]==1,"S","N")
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet3[2]
		                         
		//-- define proximo passo
		If cTecPreco == "S"  // se tecnica preco
			cEtapa     := "TP"
			cDescEtapa := STR0101 //"ABERTURA DA TECNICA"
			cProxPasso := "17"  // abertura tecnica
		Else
			If cConcurso == "S"  // se concurso	
				cEtapa     := "HO"
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "20"  // homolocacao
			Else  // se nao for concurso                   
				If cPreQuali == "S" .And. CO1->CO1_PREQUA != "S"// pre-qualificado	
					cEtapa     := "ED"  // Edital
					cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
					cVersao    := Soma1(cVersao,3)
					cProxPasso := "01"  // edital
					cPreQuali  := "S"                   
				Else  // nao e' pre-qualificado	
					cEtapa     := "AC"
					cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
					cProxPasso := "23"  // abertura comercial
				Endif
			Endif
		Endif			
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_PASSO"  , cProxPasso  },;
						{"CO1_VERSAO" , cVersao     },;
						{"CO1_PREQUA" , cPreQuali   }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 17                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "17"
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		IF !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")
			cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]		
		Else
			cCO7Obs001 := STR0092 + cPasso + " - " + aRet[5]				
		End
	                         
		//-- define proximo passo                                          
		cEtapa     := "TP"			
		cDescEtapa := STR0107+ STR0221 //"CLASSIFICACAO"
		cProxPasso := "18"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_DTPUBL", dDataPub   },;						
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 18                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "18"	 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]		
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]		
		                         
		//-- define proximo passo
		If cRecurso == "S" .Or. cDesclass == "S"  // se recurso ate a data ou desclassificacao total
			If nDecisao == 1  // encerrar
				cEtapa     := "PE"
				cDescEtapa := "" //Irá respeitar descrição no SX5
			ElseIf nDecisao == 2  // tecnica preco
				cEtapa     := "TP"			
				cDescEtapa := STR0107+ STR0221 //"CLASSIFICACAO"
				cProxPasso := "18"
			ElseIf nDecisao == 3  // pedido manual
					cEtapa     := "PM"
					cDescEtapa := STR0095 //"CONTRATACAO DIRETA"
					lPedManu   := .T.
			ElseIf nDecisao == 4  // Continua na proxima etapa Chancela do Edital -- 
				cEtapa     := "HO"
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "20"  // homolocacao					
			Else
				If CO1->CO1_MODALI == "CS"
					cEtapa     := "HO"
					cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
					cProxPasso := "20"  // homolocacao
				Else
					If CO1->CO1_PREQUA == "S"
						cEtapa     := "AC"
						cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
						cProxPasso := "23"  // abertura comercial
					Else
						cEtapa     := "TP"			
						cDescEtapa := STR0107+"-Habilitação" //"CLASSIFICACAO"
						cProxPasso := "19"  // verifica concurso
					EndIf
				EndIf
			Endif	
		Else
			If CO1->CO1_MODALI == "CS" .Or. CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" 
				cEtapa     := "HO"
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "20"  // homolocacao
			Else
				If CO1->CO1_PREQUA == "S"
					cEtapa     := "AC"
					cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
					cProxPasso := "23"  // abertura comercial
				Else
					cEtapa     := "TP"			
					cDescEtapa := STR0107+"-Habilitação" //"CLASSIFICACAO"
					cProxPasso := "19"  // verifica concurso
				EndIf
			EndIf
		Endif		
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 19                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "19"	 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		cPreQuali  := If(aRet1[1]==1,"S","N")
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[2]
		                         
		//-- define proximo passo

		If cPreQuali == "S" // pre-qualificado	
			cEtapa     := "ED"  // Edital
			cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
			cVersao    := Soma1(cVersao,3)
			cProxPasso := "01"  // edital
			cPreQuali  := "S"                   
		Else  // nao e' pre-qualificado	
			cEtapa     := "AC"
			cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
			cProxPasso := "23"  // abertura comercial
		Endif

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_PASSO"  , cProxPasso  },;
						{"CO1_VERSAO" , cVersao     },;
						{"CO1_PREQUA" , cPreQuali   }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 20                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "20"		 
		
		//-- dados da tela
		aRet2      := aParamBox[2,2]
		cGanhador  := aRet2[1]
		lGanhador  := aGanhadores[3]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[2]
		                         
		//-- define proximo passo
		cEtapa     := "PB"
		//FSW
		If CO1->CO1_MODALI $ 'TP, CV, CC'
        	cDescEtapa := STR0172 //"PUBLICACAO EXTRATO DE CONTRATO"
        	cProxPasso := "15" // publicacao - Solicitação CNI
  		ElseIf CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "DV" 
			cEtapa     := "GP"			
			cDescEtapa := STR0147 //"GERAR PEDIDO / CONTRATO"
			cProxPasso := "36"
  		Else
			cDescEtapa := STR0099 //"PUBLICACAO DA HOMOLOGACAO"
			cProxPasso := "21"  // publicacao
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_PASSO"  , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 21                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "21"		 
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		If CO1->CO1_PASSO != "21"
			cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]
		Else
			cCO7Obs001 := STR0092 + cPasso + " - " + aRet[4]		
		End
		                         
		//-- define proximo passo
		If CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW
			cEtapa     := "HO"
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "64"  // homolocacao
		Else
			cEtapa     := "AS"
			cDescEtapa := STR0103 //"ASSINATURA DO CONTRATO"
			cProxPasso := "22"
		Endif			
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTPUBL", dDataPub   },;
						{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 22                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "22"	 
		
		//-- dados da tela
		aRet1       := aParamBox[3,2]
		aRet2       := aParamBox[4,2]
		aRet3       := aParamBox[5,2]
		aRet4       := aParamBox[6,2]
		cAssinou    := If(aRet1[1]==1,"S","N")
		cGerar      := aRet2[1]
		lPedOk     	:= UPPER(ALLTRIM(aRet3[1])) == "GANHADORES OK"
		cNegociacao := If(aRet4[1]==1,"S","N")
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[2]
		cCO7Obs002  := STR0092 + cPasso + " - " + aRet2[2]
		cCO7Obs003  := STR0092 + cPasso + " - " + aRet3[2]
		cCO7Obs004  := STR0092 + cPasso + " - " + aRet4[2]
		                         
		//-- define proximo passo
		If cAssinou == "S" // se assinou
			If lPedOk
				If lPrjCni
					If cGerar == 1 // pedido de compra
						cEtapa     	:= "PC"
						cDescEtapa	:= STR0097 //"PEDIDO DE COMPRA / SERVICO"
						lGanhador	:= .T.
						lPedCompra	:= .T.
						cEtapaGera	:= "P"
					Else //Contrato
						cEtapa     	:= "CO"  // contrato
						cDescEtapa	:= STR0098 //"CONTRATO"
						lGanhador 	:= .T.
						lContrato 	:= .T.
						cEtapaGera	:= "C"
					EndIf					
				Else
					If cGerar == 1   // pedido de compra
						If AllTrim(CO1->CO1_SRP) == "S" .Or. AllTrim(CO1->CO1_SRP) == "1" 
							cEtapa     := "SR"//"AP" 
							cDescEtapa := STR0227 //"Ata de Sistema Registro de Preço"   
							cEtapaGera := "P" 
							lGanhador	:= .T.							
							lPedCompra  := .T.
							cProxPasso := "78"
						Else				
							cEtapa     := "PC" // pedido de compra
							cEtapaGera := "P"
							cDescEtapa := STR0097 //"PEDIDO DE COMPRA / SERVICO"
							lGanhador  := .T.
							lPedCompra := .T.
						EndIf
					ElseIf cGerar == 2	 // contrato
						If AllTrim(CO1->CO1_SRP) == "S" .Or. AllTrim(CO1->CO1_SRP) == "1" 
							cEtapa     := "SR"//"AP" 
							cDescEtapa := STR0227 //"Ata de Sistema Registro de Preço"   
							cEtapaGera := "P" 
							lGanhador	:= .T.							
							lPedCompra  := .T.
							cProxPasso := "78"
						Else		
							cEtapa     := "CO" // contrato
							cEtapaGera := "C"
							cDescEtapa := STR0098 //"CONTRATO"
							lGanhador  := .T.
							lContrato  := .T.                                                      			
						EndIf
					Endif	
				EndIf
			Else
				cEtapa     := "PE"
				cDescEtapa := "" //Irá respeitar descrição no SX5
			EndIf
		Else // se nao assinou
			If cNegociacao == "S" // houve negociacao	
				cEtapa     := "HO" // Homologacao
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "20"  // homolocacao
			Else // nao houve negociacao
				cEtapa     := "PE" // encerra
				cDescEtapa := "" //Irá respeitar descrição no SX5
			Endif
		Endif			

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_PASSO"  , cProxPasso  },;
						{"CO1_COPC"   , cEtapaGera  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 23                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "23"
		
		//-- dados da tela
		aRet2      := aParamBox[2,2]
		dDataPub   := aRet2[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[4]
		                         
		//-- define proximo passo
		cEtapa     := "AC"			
		cDescEtapa := STR0107+"-Recurso ou desclassificação total" //"CLASSIFICACAO"
		cProxPasso := "24"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_DTPUBL", dDataPub   },;
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 24                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "24"
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		cRecurso   := If(aRet1[1]==.T.,"S","N")
		cDesclass  := If(aRet1[2]==.T.,"S","N")
		nDecisao   := aRet2[1]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]
		                         
		//-- define proximo passo
		If cRecurso == "S" .Or. cDesclass == "S"  // se recurso ate a data ou desclassificacao total
			If nDecisao == 1  // encerrar
				cEtapa     := "PE" // processo encerrado
				cDescEtapa := "" //Irá respeitar descrição no SX5
			ElseIf nDecisao == 2  // abertura comercial
				cEtapa     := "AC"  // abertura comercial
				cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
				cProxPasso := "23"  // abertura comercial
			Else
				cEtapa     := "HO"  // homologacao
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "20"  // homologacao
			Endif	
		Else
			cEtapa     := "HO"  // homologacao
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "20"  // homologacao
		Endif		
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 25                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "25"		 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		aRet3      := aParamBox[3,2]
		cDeserta   := If(aRet1[1]==1,"S","N")
		nDecisao   := aRet2[1]
		lPedOk     := UPPER(ALLTRIM(aRet3[1])) == "GANHADORES OK"
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]
		cCO7Obs003 := STR0092 + cPasso + " - " + aRet3[2]
		                         
		//-- define proximo passo
		If cDeserta == "S"  // se documentacao deseta
			If nDecisao == 1  // encerrar
				cEtapa     := "PE" // processo encerrado
				cDescEtapa := "" //Irá respeitar descrição no SX5
			ElseIf nDecisao == 2  // pedido de venda
                If lPedOk
					cEtapa     := "FV"  // pedido de venda
					cEtapaGera := "F"
					cDescEtapa := STR0108 //"FATURAMENTO / VENDAS"
					lGanhador  := .T.
					lPedVenda  := .T.
				Else
					cEtapa     := "PE" // processo encerrado
					cDescEtapa := "" //Irá respeitar descrição no SX5
				EndIf
			Endif	
		Else
			cEtapa     := "HO"  // homologacao
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "26"  // homologacao
		Endif		
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_COPC"  , cEtapaGera  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 26                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "26"		 
		
		//-- dados da tela
		aRet2      := aParamBox[2,2]
		cGanhador  := aRet2[1]
		lGanhador  := .T.
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[2]
		                         
		//-- define proximo passo
		cEtapa     := "PB"
		cDescEtapa := STR0099 //"PUBLICACAO DA HOMOLOGACAO"
		cProxPasso := "27"  // publicacao

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_PASSO"  , cProxPasso  }}


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 27                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "27"		 
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cEtapa     := "AS"
		cDescEtapa := STR0103 //"ASSINATURA DO CONTRATO"
		If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")  		
			cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]
		Else
		    cCO7Obs001 := STR0092 + cPasso + " - " + aRet[5]
		End
		                         
		//-- define proximo passo
		cProxPasso := "28"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTPUBL", dDataPub   },;
						{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_PASSO" , cProxPasso }}


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 28                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "28"	 
		
		//-- dados da tela
		aRet1       := aParamBox[3,2]
		aRet2       := aParamBox[2,2]                  
		aRet3       := aParamBox[4,2]
		aRet4       := aParamBox[5,2]
		aRet5		:= aParamBox[6,2]
		cAssinou    := If(aRet1[1]==1,"S","N")
		lPedOk     	:= UPPER(ALLTRIM(aRet3[1])) == "GANHADORES OK"
		cNegociacao := If(aRet4[1]==1,"S","N")
		cGerar      := aRet5[1]  
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet2[2]
		cCO7Obs002  := STR0092 + cPasso + " - " + aRet1[2]
		cCO7Obs003  := STR0092 + cPasso + " - " + aRet3[2]		
		cCO7Obs004  := STR0092 + cPasso + " - " + aRet5[2]
		                         
		//-- define proximo passo
		If cAssinou == "S" // se assinou
			If lPedOk
				If cGerar == 1 // pedido de compra
					cEtapa      := "FV"
					cEtapaGera  := "F"
					cDescEtapa  := STR0108 //"FATURAMENTO / VENDAS"
					lGanhador   := .T.
					lPedVenda   := .T.
				Else	// contrato 
					cEtapa     := "CO"  // contrato
					cEtapaGera  := "C"
					cDescEtapa := STR0098 //"CONTRATO"
					lGanhador  := .T.
					lContrato  := .T.
				Endif					
			Else
				cEtapa     := "PE"
				cDescEtapa := "" //Irá respeitar descrição no SX5
			EndIf
		Else // se nao assinou
			If cNegociacao == "S" // houve negociacao	
				cEtapa     := "HO" // Homologacao
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "26"  // homolocacao
			Else // nao houve negociacao
				cEtapa     := "PE" // encerra
				cDescEtapa := "" //Irá respeitar descrição no SX5
			Endif
		Endif			

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_PASSO"  , cProxPasso  },;
						{"CO1_COPC"   , cEtapaGera  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 29                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "29"		 
		
		aRet1      := aParamBox[1,2]
		cPreQuali  := If(aRet1[1]==1,"S","N") 
		cDocumento := If(aRet1[2]==1,"S","N") 
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[3]		
		
		//-- define proximo passo
		cEtapa     := "PB"
		cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
		cProxPasso := "30" 

      	IF CO1->CO1_MODALI $ "DL,IN" .AND. AllTRim(CO1->CO1_TIPO) == "DR" // FSW
      		cProxPasso := "32"
      	ELSEIf CO1->CO1_TIPO == "DE" .Or. CO1->CO1_TIPO == "DI" //VERIFICAR INEXIGIBILIDADE CHANCELA EDITAL
			If cDocumento == "S" // se tiver documento
				cEtapa     := "JR"
				cDescEtapa := STR0009 //"Rubrica jurídico"
				cProxPasso := "69" 
			Else  // nao e' se for pre-qualificada
				cEtapa     := "ED"			
				cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
				cProxPasso := "29" 
			End
     	EndIf 
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {		{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 30                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "30"		 
		
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		
		cPublica   := If(aRet1[2]==1,"S","N")
		dPublica   := aRet1[3]
		cRubrica   := If(aRet2[1]==.T.,"S","N")
		dRubrica   := aRet2[2]
		
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[4]		          
		cCO7Obs002  := STR0092 + cPasso + " - " + aRet2[3]

		If !(lDispensa := CO1->CO1_MODALI == "DL" .And. AllTrim(CO1->CO1_TIPO) $ "DV")
			aRet3      := aParamBox[3,2]
		cChancela	  := If(aRet3[1]==1,"S","N")
		dChancela  := aRet3[2]               
		cCO7Obs003  := STR0092 + cPasso + " - " + aRet3[3]		
		EndIf
		
		//-- define proximo passo
		If cPublica == "S" // se foi publicada
			If lDispensa .Or. cChancela == "S" // competencia
					cEtapa     := "GP"
					cDescEtapa := STR0147 //"GERAR PEDIDO / CONTRATO"
					cProxPasso := "32" 
				EndIf
		Else  // nao foi publicada
			If lDispensa .Or. cChancela == "S"
				cEtapa     := "GP"			
				cDescEtapa := STR0147 //"GERAR PEDIDO / CONTRATO"
				cProxPasso := "32" 
			Else
				cEtapa     := "PB"
				If !(lDispensa := CO1->CO1_MODALI == "DL" .And. AllTrim(CO1->CO1_TIPO) $ "DV")
				cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
				Else
					cDescEtapa := STR0162 //"PUBLICAÇÃO DO CONTRATO / EXTRATO"
				EndIf	
				cProxPasso := "30" 			
				If CO1->CO1_TIPO == "DE"
					cProxPasso := "33"
				EndIf 
			EndIf
		Endif
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_RUBRIC" , If(lDispensa," ",cRubrica)    },;
					  		{"CO1_DTRUBR" , If(lDispensa,SToD(''),dRubrica)   },;
					  		{"CO1_DTAPRO" , If(lDispensa,SToD(''),dChancela)  },;
					  		{"CO1_DTPUBL" , If(lDispensa,SToD(''),dPublica)   },;
					  		{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 31                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "31"		 
		
		aRet1      := aParamBox[1,2]
		cDocumento := If(aRet1[1]==1,"S","N")   
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[2]
		
		//-- define proximo passo
		If CO1->CO1_TIPO == "DE" .Or. CO1->CO1_TIPO == "DI"
			If cDocumento == "S" // se tiver documento
				cEtapa     := "JR"
				cDescEtapa := STR0009 //"Rubrica jurídico"
				cProxPasso := "69"  
			Else  // nao e' se for pre-qualificada
				cEtapa     := "ED"			
				cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
				cProxPasso := "31" 
			End                  
		End
		
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 32                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "32"		 

		aRet1      := aParamBox[2,2]
		aRet2      := aParamBox[3,2]
		lGanhador  := .T.
		lPedOk     := UPPER(ALLTRIM(aRet1[1])) == "GANHADORES OK"
		lPedNo     := UPPER(ALLTRIM(aRet1[1])) == "GANHADORES REVOGADOS"		
		cGerar     := aRet2[1]
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[2]
		cCO7Obs002  := STR0092 + cPasso + " - " + aRet2[2]		
		
		If lPedOk
			If cGerar == 1   // pedido de compra
				cEtapa     := "PC" // pedido de compra
				cEtapaGera  := "P"
				cDescEtapa := STR0097 //"PEDIDO DE COMPRA / SERVICO"
				lGanhador  := .T.
				lPedCompra := .T.
			Else	 // contrato
				cEtapa     := "CO" // contrato
				cEtapaGera  := "C"
				cDescEtapa := STR0098 //"CONTRATO"
				lGanhador  := .T.
				lContrato  := .T.
			Endif
		 	If	CO1->CO1_MODALI == "DL" .And. AllTrim(CO1->CO1_TIPO) == "DV" 
				cDescEtapa := STR0043 //"Emitir termo de homologação"
				cEtapa     := "HO"	
				cProxPasso := "66"		
			EndIf	
		ElseIf lPedNo // Processo Revogado deve parar andamento         
			cEtapa     := "PR" 
			cDescEtapa := STR0094 //"PROCESSO REVOGADO"		
		EndIf
		
		IF lPedOk		
	      	IF CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR" // FSW
				cEtapa     := "JR"
				cDescEtapa := STR0009 //"Rubrica Juridico"
				cProxPasso := "33"
				If	cGerar == 1	//pedido de compra
					cEtapaGera  := "P"
				Else			//contrato
					cEtapaGera  := "C"
				EndIf
			EndIf
		Endif
		                 
				
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 + cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_COPC"  , cEtapaGera  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 33                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "33"		 

		cChancela	:= ""
		dChancela	:= CTOD("") 
		
		aRet1		:= aParamBox[1,2]
		cRubrica	:= If(aRet1[1]==.T.,"S","N")
		dRubrica 	:= aRet1[2]
		cCO7Obs001	:= STR0092 + cPasso + " - " + aRet1[3]

		IF !(CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR") // FSW
			aRet2		:= aParamBox[2,2]
			cChancela	:= If(aRet2[1]==1,"S","N")
			dChancela	:= aRet2[2]
			cCO7Obs002  := STR0092 + cPasso + " - " + aRet2[3]
		Endif
		
		//-- define proximo passo
		IF !(CO1->CO1_MODALI $ "DL,IN" .AND. AllTRim(CO1->CO1_TIPO) == "DE")		
			If cRubrica == "S" //Rubrica juridico
				If cChancela == "S" // competencia
					cEtapa     := "AS"
					cDescEtapa := STR0148 //"Assinaturas"
					cProxPasso := "34" 
				EndIf
			Else  // nao foi publicada
				cEtapa     := "PB"
				cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
				cProxPasso := "30" 			
				If CO1->CO1_TIPO == "DE" .Or. CO1->CO1_TIPO == "DI"
					cEtapa     := "JR"
					cDescEtapa := STR0009 //"Rubrica jurídico"
					cProxPasso := "33"
				EndIf 
			EndIf
	
	     	IF CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR" 
				cDescEtapa := STR0043 //"Emitir termo de homologação"
				cEtapa     := "HO"	
				cProxPasso := "47" 
			EndIf
		Else
			If cRubrica == "S" //Rubrica juridico
				cEtapa     := "AS"
				cDescEtapa := STR0148 //"Assinaturas"
				cProxPasso := "34" 
			Else  // nao foi publicada
				cEtapa     := "PB"
				cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
				cProxPasso := "30" 			
				If CO1->CO1_TIPO == "DE" .Or. CO1->CO1_TIPO == "DI"
					cEtapa     := "JR"
					cDescEtapa := STR0009 //"Rubrica jurídico"
					cProxPasso := "33"
				EndIf 
			EndIf
	
	     	IF CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR" 
				cDescEtapa := STR0043 //"Emitir termo de homologação"
				cEtapa     := "HO"	
				cProxPasso := "47" 
			EndIf		
		End

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTAPRO" , dChancela   },;
					  		{"CO1_DTRUBR" , dRubrica   },;
					  		{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 34                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "34"		 
		
		cEtapa     := "PB"
		cDescEtapa := STR0141 //"PUBLICACAO RATIFICO"
		cProxPasso := "35"       
		cCO7Obs001  := STR0092 + cPasso + " - " + aParamBox[1,2][3]
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 35                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "35"		 
		
		aRet1      := aParamBox[1,2]
		cPublica   := If(aRet1[2]==1,"S","N")
		dPublica   := aRet1[3]
		cEtapa     := "GP"			
		cDescEtapa := STR0147 //"GERAR PEDIDO / CONTRATO"
		cProxPasso := "36" 
		
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[4]		
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

      If CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR" // FSW
		cEtapa 	   := "PB"
		cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
		cProxPasso := "48"
      ElseIf CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO $ "DE,DI"
      	If cPublica == "S"
			cEtapa     := "GP"			
			cDescEtapa := STR0147 //"GERAR PEDIDO / CONTRATO"
			cProxPasso := "36"      	
      	Else
			cEtapa 	   := "PB"
			cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
			cProxPasso := "35"      	
      	End	
      Endif

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTRATI", dPublica    },;
							{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_DTPUBL", dPublica    },;
							{"CO1_PASSO" , cProxPasso  }}
							


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 36                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "36"		 

		aRet1      := aParamBox[2,2]
		aRet2      := aParamBox[3,2]
		lGanhador  := !Empty(aGanhadores)
		lPedOk     := UPPER(ALLTRIM(aRet1[1])) == "GANHADORES OK"
		lPedNo     := UPPER(ALLTRIM(aRet1[1])) == "GANHADORES REVOGADOS"				
		cGerar     := aRet2[1]                        
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[2]
		If	lGanhador
			cCO7Obs002 := STR0092 + cPasso + " - " + aGanhadores[2,1,8]
		EndIf
		If lPedOk
			If cGerar == 1   // pedido de compra
				cEtapa     := "EC" // pedido de compra
				cEtapaGera  := "P"
				cDescEtapa := STR0097 //"PEDIDO DE COMPRA / SERVICO"
				cProxPasso := "37" 
				lGanhador  := .T.
				lPedCompra := .T.
				If CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW
					cEtapa     := "HO"
					cEtapaGera  := "P"	
					cDescEtapa := STR0043 //"Emitir termo de homologação"
					cProxPasso := "66"						
				ElseIf CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA"
					cEtapa     := "HO"
					cEtapaGera  := "P"
					cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
					cProxPasso := "39" 
				ElseIf (CO1->CO1_MODALI == "IN") .Or. (CO1->CO1_MODALI=="DL" .And. CO1->CO1_TIPO=="DE")
					cEtapa     := "PB" // Nao Publicado
			   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
					cProxPasso := "37"
				EndIf
			Else	 // contrato
				cEtapa     := "EC" 
				cDescEtapa := STR0098 //"CONTRATO"
				cEtapaGera := "C"
				cProxPasso := "37" 
				lGanhador  := .T.
				lContrato  := .T.
				If CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW
					cEtapa     := "HO" 
					cDescEtapa := STR0098 //"CONTRATO"   
					cEtapaGera := "C"
					cProxPasso := "72"  					
				ElseIf CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA"
					cEtapa     := "HO"
					cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
					cEtapaGera := "C"
					cProxPasso := "39" 
				ElseIf (CO1->CO1_MODALI == "IN") .Or. (CO1->CO1_MODALI=="DL" .And. CO1->CO1_TIPO=="DE")
					cEtapa     := "PB" // Nao Publicado
			   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
					cProxPasso := "37"
				EndIf
			Endif	
		ElseIf lPedNo // Processo Revogado deve parar andamento
  			cEtapa     := "PR" 
			cDescEtapa := STR0094 //"PROCESSO REVOGADO"		
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 + cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_COPC"  , cEtapaGera  },;
						{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 37                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "37"		 
		
		aRet1      := aParamBox[1,2]
		cPublica   := If(aRet1[1]==1,"S","N")
		dPublica   := aRet1[2]
		cEtapa     := If(CO1->CO1_ETAPA=="EC","PC","CO")			
		cDescEtapa := If(CO1->CO1_ETAPA=="EC",STR0097,STR0098)
		
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[3]
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		If	CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "AA"
			If cPublica == "S" // Publicado SIM
				If CO1->CO1_COPC == "P"
					cEtapa     := "PC"
					cDescEtapa := "" //Irá respeitar descrição no SX5
				Else
					cEtapa     := "CO"
					cDescEtapa := "" //Irá respeitar descrição no SX5          					
				EndIf					
			Else 
				cEtapa     := "PB" // Nao Publicado
		   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
				cProxPasso := "37"
			End          
		ElseIf CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO $ "DE,DI"
			If cPublica == "S" // Publicado SIM
				If CO1->CO1_COPC == "P"
					cDescEtapa := STR0043 //"Emitir termo de homologação"
					cEtapa     := "HO"	
					cProxPasso := "65"
				Else
					cDescEtapa := STR0043 //"Emitir termo de homologação"
					cEtapa     := "HO"	
					cProxPasso := "71"									
				EndIf									
			Else                        
				cEtapa     := "PB" // Nao Publicado
		   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
				cProxPasso := "37"			
			End          
		ElseIf CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW
			If cPublica == "S" // Publicado SIM
				If CO1->CO1_COPC == "P"
					cEtapa     := "PC"
					cDescEtapa := "" //Irá respeitar descrição no SX5
				Else
					cEtapa     := "CO"
					cDescEtapa := "" //Irá respeitar descrição no SX5          					
				EndIf					
			Else 
				cEtapa     := "PB" // Nao Publicado
		   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
				cProxPasso := "37"
			End          
		EndIf

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTEXTR", dPublica    },;
							{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 38                                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "38"		 
		
		aRet1      := aParamBox[1,2]
		cRubrica   := If(aRet1[1]==.T.,"S","N")
		dRubrica   := aRet1[2]		
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[3]
		
		If cRubrica == "S" //Rubrica juridico
			cEtapa     := "AS"
			cDescEtapa := STR0139 //"Tem Contrato"
			cProxPasso := "34" 
			If CO1->CO1_TIPO == "AA"  
				cEtapa     := "GP"			
				cDescEtapa := STR0147 //"GERAR PEDIDO / CONTRATO"
				cProxPasso := "36" // Pedido de compre e "36"
			EndIf 
		Else  // nao foi publicada
			cEtapa     := "JR"
			cDescEtapa := STR0009 //"Edital"
			cProxPasso := "38" 			
		Endif
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_RUBRIC" , cRubrica    },;
					  		{"CO1_DTRUBR" , dRubrica    },;
					  		{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 39                                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "39"		 
		
		aRet1      := aParamBox[1,2]
		cChancela  := If(aRet1[1]==1,"S","N")
		dChancela  := aRet1[2]
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[3]
		
		//-- define proximo passo
		If cChancela == "S" // competencia
			If CO1->CO1_TIPO <> "AA"
				cEtapa     := "PB"
			EndIf
			cDescEtapa := STR0141 //"PUBLICACAO DO EDITAL"
			cProxPasso := "35" 
			If  CO1->CO1_TIPO == "AA"
				cDescEtapa := STR0043 //"Emitir termo de homologação"
				cEtapa     := "HO"	
				cProxPasso := "66"
			EndIf  
		Else  // nao foi publicada
			If CO1->CO1_TIPO <> "AA"
				cEtapa     := "AS"
			EndIf
			cDescEtapa := STR0148 //"Tem Contrato"
			cProxPasso := "39" 	
		EndIf
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		if CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DR" // FSW
   			cEtapa     := "PC"
   			cEtapaGera := "P"
			cDescEtapa := STR0097 //"PEDIDO DE COMPRA / SERVICO"
			lPedCompra := .T.
	      endif


		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTAPRO" , dChancela   },;
					  		{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  },;
							{"CO1_COPC"  , cEtapaGera  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 40                                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "40"		 
		
		aRet1      := aParamBox[1,2]
		cAta  	  := If(aRet1[1]==1,"S","N")
		dDAta      := aRet1[2]
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[3]		
		
		//-- define proximo passo
		If cAta == "S" 
			cEtapa     := "ED"			
			cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
			cProxPasso := "43" 
		Else  // nao foi publicada
			cEtapa     := "ED"
			cDescEtapa := STR0143 //"Ata Registro Preco"
			cProxPasso := "40"
		EndIf
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTATA" , dData       },;
					  		{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 41                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "41"		 
		
		aRet2      := aParamBox[2,2]
		cAceite    := Iif(aRet2[1]== 1,"S","N")
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[2]
		
		If cAceite == "N"
			//-- define proximo passo
			// Encerrar
			cEtapa     := "PE"
			cDescEtapa := "" //Irá respeitar descrição no SX5
		Else
			cEtapa     := "ED"
			cProxPasso := "42" // proxima etapa
			cDescEtapa := STR0146 
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_PASSO"  , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 42                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "42"		 
		
		aRet2      := aParamBox[2,2]
		cAceite    := Iif(aRet2[1]== 1,"S","N")
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[2]
		
		If cAceite == "N"
			cEtapa     := "PE"
			cDescEtapa := "" //Irá respeitar descrição no SX5
		Else
			cEtapa     := "JR"
			cProxPasso := "38" 
			cDescEtapa := STR0009 
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_DESETA" , cDescEtapa  },;
						{"CO1_PASSO"  , cProxPasso  }}
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 43                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "43"		 
		
		aRet1      := aParamBox[1,2]
		cDocumento := If(aRet1[1]==1,"S","N")   
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[2]
		
		//-- define proximo passo
		If cDocumento == "S" // se tiver documento
			cEtapa     := "ED"
			cDescEtapa := STR0145 //"Gerenciador Concorda"
			cProxPasso := "41" 
		Else  // nao e' se for pre-qualificada
			cEtapa     := "ED"			
			cDescEtapa := STR0086//"ELABORACAO DO EDITAL"
			cProxPasso := "43" 
		Endif
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 44 - FSW                                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "44"		 

		aRet1      := aParamBox[1,2]
		
		//-- Primeira tela
		cEnvelope   := Iif(aRet1[1],"S","N")
		dEnvelope   := aRet1[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]

		//-- define proximo passo
		If CO1->CO1_MODALI == 'CV'
			cEtapa 		:= "AD"
			cDescEtapa	:= STR0259
		Else
			cEtapa     := "TP"
			cDescEtapa := STR0105 //"TECNICA / TECNICA PRECO"
		EndIf
		cProxPasso := "50" //alteração CNI "49" 

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;						
						{"CO1_PASSO" , cProxPasso },;
						{"CO1_ENV"	 , cEnvelope  },;
					  	{"CO1_DTENV" , dEnvelope  }}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 45 - FSW                                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "45"		 

		aRet1      := aParamBox[1,2]

		//-- Primeira tela
		cEnvelope   := Iif(aRet1[1],"S","N")
		dEnvelope   := aRet1[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]


		//-- define proximo passo
		If CO1->CO1_MODALI == 'CV'
			cEtapa 		:= "AD"
			cDescEtapa	:= STR0259
		Else	                                        
			cEtapa     := "TP"
			cDescEtapa := STR0105 //"TECNICA / TECNICA PRECO"
		EndIf
		cProxPasso := "50" //alteração CNI "49" 
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;						
						{"CO1_PASSO" , cProxPasso },;
						{"CO1_ENV"	 , cEnvelope  },;
					  	{"CO1_DTENV" , dEnvelope  }}
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 46 - FSW                                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "46"		 
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[4]
		If	!lPrjCni .And. CO1->CO1_MODALI == "CC"
			aRet2      := aParamBox[2,2]
			cHomologa  := Iif(aRet2[1]== 1,"S","N")
			If	cHomologa == "S"
				lExtrHomo  := .T.
			EndIf
		EndIf
		//-- define proximo passo
		cEtapa     := "AS"
		cDescEtapa := STR0103 //"ASSINATURA DO CONTRATO"
		cProxPasso := "22"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTPUBL", dDataPub   },;
						{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 47                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "47"
		
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		cTermoHomo := Iif(aRet1[1]== 1,"S","N")
		cAdjudicac := Iif(aRet2[2]==.T.,"S","N")
		dDtAdjudic := aRet2[3]    
    	cRatific   := Iif(aRet2[4]==.T.,"S","N") // FSW
	    dDtRatific := aRet2[5]                   // FSW
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[6]
		
		If cTermoHomo == "S"
			lTermoHomo := .T.
		EndIf

	 	if CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW
			cEtapa     := "HO"
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "09"  // homolocacao		
		ElseIf CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA"
			cEtapa     := "PE"
			cDescEtapa := "" //Irá respeitar descrição no SX5		
		Else
			cEtapa     := "PB"
	   		cDescEtapa := STR0141 //"PUBLICACAO RATIFICO"
			cProxPasso := "35"
		Endif

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_DTADJU", dDtAdjudic  },;
						{"CO1_DTRATI", dDtRatific  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 48 - FSW                                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	ElseIf cPasso == "48"		 
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[1]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[3]
		                         
		//-- define proximo passo
        If !(CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "DV")
        	If	CO1->CO1_COPC == "P"
				cEtapa     := "PC" // pedido de compra
				cDescEtapa := STR0097 //"PEDIDO DE COMPRA / SERVICO"
			Else
				cEtapa		:= "CO"
				cDescEtapa := STR0098
			EndIf
    	Else
			cEtapa	   := "PB"  
			cDescEtapa := STR0099 //"PUBLICACAO DA HOMOLOGACAO"
			cProxPasso := "66"
		End
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTPUBL", dDataPub   },;
						{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa }}
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 49                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "49"
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[3]		
	                         
		//-- define proximo passo
		cEtapa     := "TP"			
		cDescEtapa := STR0107+ STR0221 //Recurso ou desclassificação total" //"CLASSIFICACAO"
		cProxPasso := "50"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;						
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 50                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "50"	 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]		

		If CO1->CO1_MODALI == 'CV' .And. CO1->(FieldPos("CO1_INVFAS")) > 0 .And. CO1->CO1_INVFAS == .T.
			cEtapa     := "HO"
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "20"
		ElseIf CO1->CO1_TECPRE == "S"
			cEtapa     := "TP"			
			cDescEtapa := STR0105 //"TECNICA / TECNICA PRECO"
			cProxPasso := "51"  // verifica tecnica  ANALISAR
		Else
			If CO1->CO1_MODALI == 'CV'
				cEtapa 		:= "AC"
				cDescEtapa	:= STR0079
			Else
				cEtapa     := "TP"			
				cDescEtapa := STR0105 //"TECNICA / TECNICA PRECO"
			EndIf
			cProxPasso := "54"  // verifica tecnica
		EndIf

		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 51 - FSW                                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "51"		 

		aRet1      := aParamBox[1,2]
		
		//-- Primeira tela
		cTecnica	:= Iif(aRet1[1],"S","N")
		dTecnica	:= aRet1[2]
		cCO7Obs001	:= STR0092 + cPasso + " - " + aRet1[3]

		//-- define proximo passo
		cEtapa     := "TP"
		cDescEtapa := STR0105 //"TECNICA / TECNICA PRECO"
		cProxPasso := "52" 

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;						
						{"CO1_PASSO" , cProxPasso },;
						{"CO1_TEC"	 , cTecnica   },;
					  	{"CO1_DTTEC" , dTecnica   }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 52                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "52"
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]		
	                         
		//-- define proximo passo
		cEtapa     := "TP"			
		cDescEtapa := STR0107+ STR0221 //Recurso ou desclassificação total" //"CLASSIFICACAO"
		cProxPasso := "53"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_DTPUBL", dDataPub   },;						
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 53                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "53"	 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]		
		                         
		//-- define proximo passo
		cEtapa     := "AC"			
		cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
		cProxPasso := "54"  // verifica tecnica
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 54 - FSW                                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "54"		 

		aRet1      := aParamBox[1,2]
		
		//-- Primeira tela
		cComercial	:= Iif(aRet1[1],"S","N")
		dComercial	:= aRet1[2]
		cCO7Obs001	:= STR0092 + cPasso + " - " + aRet1[3]

		//-- define proximo passo
		cEtapa     := "AC"	
		cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
		cProxPasso := "55" 

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;						
						{"CO1_PASSO" , cProxPasso },;
						{"CO1_COM"	 , cComercial },;
					  	{"CO1_DTCOM" , dComercial }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 55                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "55"
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]		
	                         
		//-- define proximo passo
		If CO1->CO1_MODALI $ 'TP, CV, CC'  
			cEtapa     := "HO"
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "20"
		Else
			cEtapa     := "AC"			
			cDescEtapa := STR0107+ STR0221 //Recurso ou desclassificação total" //"CLASSIFICACAO"
			cProxPasso := "56"
		EndIf
		
		If CO1->CO1_MODALI == "CV" .And. CO1->(FieldPos("CO1_INVFAS")) > 0 .And. CO1->CO1_INVFAS == .T. 
			cEtapa		:= "AD"
			cDescEtapa	:= STR0259
			cProxPasso	:= "45"		
		EndIf
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_DTPUBL", dDataPub   },;						
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 56                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "56"	 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]            
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]		
		                         
		//-- define proximo passo
		cEtapa     := "HO"
		cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
		cProxPasso := "20"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}
                                         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 57                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "57"
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]		
	                         
		//-- define proximo passo
		cEtapa     := "AC"			
		cDescEtapa := STR0107+ STR0221 //Recurso ou desclassificação total" //"CLASSIFICACAO"
		cProxPasso := "58"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_DTPUBL", dDataPub   },;						
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 58                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "58"	 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		cRecurso   := If(aRet1[1]==.T.,"S","N")
		cDesclass  := If(aRet1[2]==.T.,"S","N")
		nDecisao   := aRet2[1]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]		
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]		
		                         
		//-- define proximo passo
		If cRecurso == "S" .Or. cDesclass == "S"  // se recurso ate a data ou desclassificacao total
			If nDecisao == 1  // encerrar
				cEtapa     := "PE"
				cDescEtapa := STR0085//"PROCESSO REVOGADO"
			ElseIf nDecisao == 2  // abertura comercial
				cEtapa     := "AC"
				cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
				cProxPasso := "45"  // abertura comercial
			ElseIf nDecisao == 3  // pedido manual
				cEtapa     := "PM"
				cDescEtapa := STR0095 //"CONTRATACAO DIRETA"
				lPedManu   := .T.
			Else
				cEtapa     := "AC"			
				cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
				cProxPasso := "59"  // verifica tecnica
			Endif	
		Else
			cEtapa     := "AC"			
			cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
			cProxPasso := "59"  // verifica tecnica
		Endif		
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 59 - FSW                                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "59"		 

		aRet1      := aParamBox[1,2]
		
		//-- Primeira tela
		cComercial	:= Iif(aRet1[1],"S","N")
		dComercial	:= aRet1[2]
		cCO7Obs001	:= STR0092 + cPasso + " - " + aRet1[3]

		//-- define proximo passo
		cEtapa     := "AC"	
		cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
		cProxPasso := "60" 

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;						
						{"CO1_PASSO" , cProxPasso },;
						{"CO1_COM"	 , cComercial },;
					  	{"CO1_DTCOM" , dComercial }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 60                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "60"
		
		//-- dados da tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[6]		
	                         
		//-- define proximo passo
		cEtapa     := "AC"			
		cDescEtapa := STR0107+ STR0221 //Recurso ou desclassificação total" //"CLASSIFICACAO"
		cProxPasso := "61"
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_DTPUBL", dDataPub   },;						
						{"CO1_PASSO" , cProxPasso }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 61                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "61"	 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		cRecurso   := If(aRet1[1]==.T.,"S","N")
		cDesclass  := If(aRet1[2]==.T.,"S","N")
		nDecisao   := aRet2[1]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]		
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet2[2]		
		                         
		//-- define proximo passo
		If cRecurso == "S" .Or. cDesclass == "S"  // se recurso ate a data ou desclassificacao total
			If nDecisao == 1  // encerrar
				cEtapa     := "PE"
				cDescEtapa := STR0085//"PROCESSO REVOGADO"
			ElseIf nDecisao == 2  // tecnica preco
				cEtapa     := "AC"
				cDescEtapa := STR0106 //"ABERTURA COMERCIAL"
				cProxPasso := "59"  // Proposta Comercial
			ElseIf nDecisao == 3  // pedido manual
				cEtapa     := "PM"
				cDescEtapa := STR0095 //"CONTRATACAO DIRETA"
				lPedManu   := .T.
			Else
				cEtapa     := "HO"
				cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
				cProxPasso := "20"
			Endif	
		Else
			cEtapa     := "HO"
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "20"
		Endif		
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 62                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "62"		 
		
		aRet1      := aParamBox[1,2] 
		If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "DV")
			aRet2      := aParamBox[2,2]
		EndIf
		cPreQuali  := If(aRet1[1]==1,"S","N")
		If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "DV")
			cJaAbriu   := If(aRet2[1]==1,"S","N")
	    EndIf
		cCO7Obs001 := STR0092 + cPasso + " - " + cValtoChar(aRet1[2])
		If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "DV")
			cCO7Obs002 := STR0092 + cPasso + " - " + cValtoChar(aRet2[2])
		EndIf
			
		//-- define proximo passo                                 
		If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "DV")
			If cPreQuali == "S" // se for pre-qualificada
				If cJaAbriu == "S" // ja abriu
					cEtapa     := "PB"			
					cDescEtapa := STR0176 //"Publicação da Abertura Pré-Qualificação"
					cProxPasso := "63" // Publicação da Abertura Pré-Qualificação				
				Else  // nao abriu
					cEtapa     := "AD"			
					cDescEtapa := STR0096 //"ABERTURA DOCUMENTACAO"
					cProxPasso := "12" // analisar deserta
				Endif
			Else  // nao e' se for pre-qualificada
				cEtapa     := "AD"			
				cDescEtapa := STR0096 //"ABERTURA DOCUMENTACAO"
				cProxPasso := "12" // analisar deserta
			Endif
		Else
			cEtapa     := "PB"			
			cDescEtapa := STR0222 
			cProxPasso := "68" // Publicação da Abertura Pré-Qualificação
		EndIf	
		
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 63                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "63"
		
		//-- primeira tela
		aRet       := aParamBox[1,2]                                                         
		aRet2	   := aParamBox[2,2]
		If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO) == "DV"
			dDataPub   := aRet[2]
		Else
		   	dDataPub   := aRet[3]
		End
		cEtapa     := "PB"    // publicacao
		cDescEtapa := STR0176 //"PUBLICACAO DO EDITAL"
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[4]
		                         		
		//-- define proximo passo  
		If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO) == "DV"		
			cDescEtapa := STR0107+ STR0221 //Recurso ou desclassificação total" //"CLASSIFICACAO"
			cProxPasso := "18"
		Else                         
			cDescEtapa := STR0107+ STR0221 //Recurso ou desclassificação total" //"CLASSIFICACAO"
			cProxPasso := "18"
		EndIf
		
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_PASSO" , cProxPasso }}
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 64                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "64"		 

		aRet2      := aParamBox[1,2]
		aRet3      := aParamBox[2,2]
		cRecurso   := Iif(aRet2[1]== 1,"S","N")
		nDecisao   := aRet3[1]
		lGanhador  := .T.
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet3[2]

		If cRecurso == "S"
			If nDecisao == 1		// Encerrar
				cEtapa     := "PE"
				cDescEtapa := STR0085//"PROCESSO REVOGADO"
			ElseIf nDecisao == 2	// Pregao externo, volta para o Passo 7
				cProxPasso := cPasso
			ElseIf nDecisao == 3	// Pedido de Compra
				If lPedOk 
					cEtapa     := "PC"
					cEtapaGera := "P"
					cDescEtapa := STR0097 //"PEDIDO DE COMPRA / SERVICO"
					lPedCompra := .T.
				Else
					cEtapa     := "PE"
					cDescEtapa := STR0085//"PROCESSO REVOGADO"
				EndIf
			Else					// proxima etapa
		    	If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO) == "DV"	
					cDescEtapa := STR0043 //"Emitir termo de homologação"
					cEtapa     := "HO"	
					cProxPasso := "47"                                     
			    Else
				    cDescEtapa := STR0043 //"Emitir termo de homologação"
					cEtapa     := "HO"	
					cProxPasso := "66"
				End
			End
		Else
		    If !(CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO) == "DV"	
				cDescEtapa := STR0043 //"Emitir termo de homologação"
				cEtapa     := "HO"	
				cProxPasso := "47"
			Else
				cDescEtapa := STR0043 //"Emitir termo de homologação"
				cEtapa     := "HO"	
				cProxPasso := "66"
			End
		EndIf

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 + cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_COPC"  , cEtapaGera  }}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 47                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "65"
		
		aRet1      := aParamBox[1,2]
		cTermoHomo := Iif(aRet1[1]== 1,"S","N")
		cAdjudicac := Iif(aRet1[2]==.T.,"S","N")
		dDtAdjudic := aRet1[3]    
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[4]
		
		If cTermoHomo == "S"
			lTermoHomo := .T.
		EndIf
		
	 	If CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DE" // 
			cEtapa     := "PC"
			cDescEtapa := "" //Irá respeitar descrição no SX5				
		ElseIf CO1->CO1_MODALI $ "DL,IN" .AND. AllTRim(CO1->CO1_TIPO) == "DI" 
			cEtapa     := "PC"
			cDescEtapa := "" //Irá respeitar descrição no SX5							 	
		ElseIf CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA"
			cEtapa     := "HO"
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "36" // Pedido de compre e "36" 
		EndIf
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_DTADJU", dDtAdjudic  }}
 		
    ElseIf cPasso == "66"
    
		aRet1      := aParamBox[1,2]
		cTermoHomo := Iif(aRet1[1]== 1,"S","N")
		cAdjudicac := Iif(aRet1[2]==.T.,"S","N")
		dDtAdjudic := aRet1[3]    
    	cRatific   := Iif(aRet1[4]==.T.,"S","N") // FSW
	    dDtRatific := aRet1[5]                   // FSW
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[6]
	    dDtRatific := aRet1[7]                   // FSW
	    		
		If cTermoHomo == "S"
			lTermoHomo := .T.
		EndIf
		
	 	if CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW
			cEtapa     := "PB"
	   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO" 
			cProxPasso := "37"		
		ElseIf CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA"
			cEtapa     := "PB"
	   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO" 
			cProxPasso := "37"		
		Else
			cEtapa     := "PB"
	   		cDescEtapa := STR0141 //"PUBLICACAO RATIFICO"
			cProxPasso := "35"
		Endif
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_DTADJU", dDtAdjudic  },;
						{"CO1_DTRATI", dDtRatific  }}  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 67                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "67"		 
		
		aRet1      := aParamBox[1,2]
		cPublica   := If(aRet1[1]==1,"S","N")
		dPublica   := aRet1[2]
		cEtapa     := If(CO1->CO1_ETAPA=="EC","PC","CO")			
		cDescEtapa := If(CO1->CO1_ETAPA=="EC",STR0097,STR0098)
		
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[3]
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		If CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "AA" // 
			If cPublica == "S" // Publicado SIM
				cEtapa     := "CO"
				cDescEtapa := "" //Irá respeitar descrição no SX5
			Else 
				cEtapa     := "PB" // Nao Publicado
		   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
				cProxPasso := "37"
			End          
		ElseIf CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO == "DE" .Or. CO1->CO1_TIPO == "DI"
			If cPublica == "S" // Publicado SIM
				cDescEtapa := STR0043 //"Emitir termo de homologação"
				cEtapa     := "HO"	
				cProxPasso := "65"					
			Else                        
				cEtapa     := "PB" // Nao Publicado
		   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
				cProxPasso := "37"			
			End
		EndIf

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTEXTR", dPublica    },;
						{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 68                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "68"
		
		//-- primeira tela
		aRet       := aParamBox[1,2]                                                         
		dDataPub   := aRet[2]

		cEtapa     := "JR"    // publicacao
		cDescEtapa := STR0009 //"PUBLICACAO DO EDITAL"
		                         		
		//-- define proximo passo  
        If !(CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV")
			cDescEtapa := STR0107+ "-Recurso ou desclassificação total" //"CLASSIFICACAO"
			cProxPasso := "18"
		Else
			cEtapa     := "HO"
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "20"  // homolocacao		   
        End
	
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_PASSO" , cProxPasso }}						

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 69                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "69"
		
		//-- primeira tela
		aRet        := aParamBox[1,2]                                                         
		dDataPub    := aRet[2]
		cRubrica	:= If(aRet[1]==1,"S","N")
		dRubrica 	:= aRet[2]
		cCO7Obs001	:= STR0092 + cPasso + " - " + aRet[3]
		                         		
		//-- define proximo passo  
        If !(CO1->CO1_MODALI $ "DL,IN" .AND. (AllTRim(CO1->CO1_TIPO) == "DE" .Or. AllTRim(CO1->CO1_TIPO) == "DI"))
			cDescEtapa := STR0107+ "-Recurso ou desclassificação total" //"CLASSIFICACAO"
			cProxPasso := "18"
		Else
			If cRubrica == "S" //Rubrica juridico
				cEtapa     := "AS"
				cDescEtapa := STR0009 //"Rubrica jurídico"
				cProxPasso := "34" 
			Else  // nao foi publicada
				cEtapa     := "JR"
				cDescEtapa := STR0009 //"Rubrica jurídico"
				cProxPasso := "69"
			EndIf		
        End
	
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;   
						{"CO1_DTRUBR", dRubrica  },;
						{"CO1_PASSO" , cProxPasso }}													
                         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 70                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "70"
	
		//-- primeira tela
		aRet       := aParamBox[1,2]
		dDataPub   := aRet[2]
		cEtapa     := "PB"    // publicacao
		cDescEtapa := STR0087 //"PUBLICACAO DO EDITAL"
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet[4]
		                         		
		//-- define proximo passo
		If AllTrim(CO1->CO1_MODALI) == "PG"
			cProxPasso := "04"
			cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
		ElseIf AllTrim(CO1->CO1_MODALI) $ "CV/CC/TP/CS"
			cProxPasso := "05"
			cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
		ElseIf AllTrim(CO1->CO1_MODALI) $ "LL/DL"
			cProxPasso := "06"
			cEtapa     := "PB"
			cDescEtapa := STR0088//"EDITAL DISPONIVEL"
		Endif

		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1            
		
		aGrvCO1 := {	{"CO1_DTPUBL", dDataPub   },;
						{"CO1_ETAPA" , cEtapa     },;
						{"CO1_DESETA", cDescEtapa },;
						{"CO1_PASSO" , cProxPasso }}				                 			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	Controle de fluxo para o Passo 71                                                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	ElseIf cPasso == "71"
		
		aRet1      := aParamBox[1,2]
		cTermoHomo := Iif(aRet1[1]== 1,"S","N")
		cAdjudicac := Iif(aRet1[2]==.T.,"S","N")
		dDtAdjudic := aRet1[3]    
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[4]
		
		If cTermoHomo == "S"
			lTermoHomo := .T.
		EndIf
		
	 	If CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DE" // 
			cEtapa     := "CO"
			cDescEtapa := "" //Irá respeitar descrição no SX5				
		ElseIf CO1->CO1_MODALI $ "DL,IN" .AND. AllTRim(CO1->CO1_TIPO) == "DI" 
			cEtapa     := "CO"
			cDescEtapa := "" //Irá respeitar descrição no SX5							 	
		ElseIf CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA"
			cEtapa     := "HO"
			cDescEtapa := STR0102 //"HOMOLOGACAO / ADJUDICACAO"
			cProxPasso := "36" // Pedido de compre e "36" 
		EndIf
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_DTADJU", dDtAdjudic  }}
	

    ElseIf cPasso == "72" //66
    
		aRet1      := aParamBox[1,2]
		cTermoHomo := Iif(aRet1[1]== 1,"S","N")
		cAdjudicac := Iif(aRet1[2]==.T.,"S","N")
		dDtAdjudic := aRet1[3]    
    	cRatific   := Iif(aRet1[4]==.T.,"S","N") // FSW
	    dDtRatific := aRet1[5]                   // FSW
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[6]
	    dDtRatific := aRet1[7]                   // FSW
	    		
		If cTermoHomo == "S"
			lTermoHomo := .T.
		EndIf
		
	 	if CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW
			cEtapa     := "PB"
	   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO" 
			cProxPasso := "73"		
		ElseIf CO1->CO1_MODALI == "DL" .AND. CO1->CO1_TIPO == "AA"
			cEtapa     := "PB"
	   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO" 
			cProxPasso := "73"		
		Else
			cEtapa     := "PB"
	   		cDescEtapa := STR0141 //"PUBLICACAO RATIFICO"
			cProxPasso := "35"
		Endif
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  },;
						{"CO1_DTADJU", dDtAdjudic  },;
						{"CO1_DTRATI", dDtRatific  }}  
                      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 37                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "73"		 
		
		aRet1      := aParamBox[1,2]
		cPublica   := If(aRet1[1]==1,"S","N")
		dPublica   := aRet1[2]
		cEtapa     := If(CO1->CO1_ETAPA=="EC","PC","CO")			
		cDescEtapa := If(CO1->CO1_ETAPA=="EC",STR0097,STR0098)
		
		cCO7Obs001  := STR0092 + cPasso + " - " + aRet1[3]
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		If CO1->CO1_MODALI == "DL" .and. AllTRim(CO1->CO1_TIPO) == "AA" 
			If cPublica == "S" // Publicado SIM
				If CO1->CO1_COPC == 'P'
					cEtapa     := "PC"
					cDescEtapa := "" //Irá respeitar descrição no SX5          
				Else
					cEtapa     := "CO"
					cDescEtapa := "" //Irá respeitar descrição no SX5          					
				EndIf
			Else 
				cEtapa     := "PB" // Nao Publicado
		   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
				cProxPasso := "37"
			End          
		ElseIf CO1->CO1_MODALI $ "DL,IN" .And. CO1->CO1_TIPO $ "DE,DI"
			If cPublica == "S" // Publicado SIM     
				If CO1->CO1_COPC == 'P'
					cDescEtapa := STR0043 //"Emitir termo de homologação"
					cEtapa     := "HO"	
					cProxPasso := "65"					
				Else
					cDescEtapa := STR0043 //"Emitir termo de homologação"
					cEtapa     := "HO"	
					cProxPasso := "71"									
				EndIf
			Else                        
				cEtapa     := "PB" // Nao Publicado
		   		cDescEtapa := STR0142 //"PUBLICACAO EXTRATO"
				cProxPasso := "37"			
			End          
		ElseIf CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) == "DV" // FSW
				cEtapa     := "CO"
				cDescEtapa := "" //Irá respeitar descrição no SX5			
		EndIf

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_DTEXTR", dPublica    },;
							{"CO1_ETAPA" , cEtapa      },;
							{"CO1_DESETA", cDescEtapa  },;
							{"CO1_PASSO" , cProxPasso  }}
                                                         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 74 CNI                                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "74"	 
		
		//-- dados da tela
		aRet1      := aParamBox[1,2]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[3]		
		                         
		//-- define proximo passo
	    cEtapa     := "PB"
		cDescEtapa := STR0088//"EDITAL DISPONIVEL"
		cProxPasso := "13"
	
		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo

		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_ETAPA" , cEtapa      },;
						{"CO1_DESETA", cDescEtapa  },;
						{"CO1_PASSO" , cProxPasso  }}

	ElseIf cPasso == "75"
	                    
	
		//-- segunda tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		aRet3	   := aParamBox[3,2]

		//-- Inicial
		cSRP	   := Iif(aRet1[1],"S","N")
		dDtSRP	   := aRet1[2]
		lRubrica   := aRet2[1]
		lComissao  := aRet2[3]
		cRubrica   := Iif(aRet2[1],"S","N")
		dRubrica   := aRet2[2]
		cComissao  := Iif(aRet2[3],"S","N")
		dComissao  := aRet2[4]
		cValRequis := Iif(aRet2[5],"S","N")
		dDtValReq  := aRet2[6]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[7]

		//-- primeiro tela
		nAprovacao := aRet3[1]
		dAprovacao  := aRet3[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet3[3]

		//-- define proximo passo

		If aRet1[1] 
			cProxPasso := "02"
		Else 
			cProxPasso := "  "
		EndIf

		
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo //"Passo: "
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_SRP"	  ,	cSRP		},;
						{"CO1_DTSRP"  , dDtSRP	    },;
						{"CO1_COMISS" , cComissao   },;
					  	{"CO1_RUBRIC" , cRubrica    },;
					  	{"CO1_DTCOMI" , dComissao   },;
					  	{"CO1_DTRUBR" , dRubrica    },;
					  	{"CO1_DTAPRO" , dAprovacao  },;
					  	{"CO1_PASSO"  , cProxPasso  },;
						{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_VALREQ" , cValRequis  },;
						{"CO1_DVLREQ" , dDtValReq   },;
						{"CO1_DESETA" , cDescEtapa  }}

	ElseIf cPasso == "76" // SRP - Prorrogacao
	                    
		//-- primeiro tela
		aRet1      := aParamBox[1,2]
		cSRPPro	   := Iif(aRet1[1],"Sim","Não")
		dDtSRPPro  := aRet1[2]
		nQtdPro	   := aRet1[3]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[4]


		//-- define proximo passo

		cProxPasso := CO1->CO1_BKPASS
		cEtapa	   := "SR" //CO1->CO1_BKETAP
		cDescEtapa := STR0088//"EDITAL DISPONIVEL"
	
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo //"Passo: "
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_SRPAUT" ,	cSRPPro		},; //"CO1_SRP"
						{"CO1_DTSRPA" , dDtSRPPro   },; //"CO1_DTSRP"
					  	{"CO1_PASSO"  , cProxPasso  },;
						{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_QTDSRP" , nQtdPro     },;
						{"CO1_DESETA" , cDescEtapa  }}


	ElseIf cPasso == "77"
	                    
	
		//-- primeira tela
		aRet1      := aParamBox[1,2]
		aRet2      := aParamBox[2,2]
		aRet3	   := aParamBox[3,2]
		cSRP	   := Iif(aRet1[1],"S","N")
		dDtSRP	   := aRet1[2]				
		cSRPCC		:= Iif(aRet1[3],"S","N")
		dDtSRPCC   := aRet1[4]   
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[5]
		lRubrica   := aRet2[1]
		lComissao  := aRet2[3]
		cRubrica   := Iif(aRet2[1],"S","N")
		dRubrica   := aRet2[2]
		cComissao  := Iif(aRet2[3],"S","N")
		dComissao  := aRet2[4]
		cValRequis := Iif(aRet2[5],"S","N")
		dDtValReq  := aRet2[6]
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet2[7]

		//-- primeiro tela
		nAprovacao := aRet3[1]
		dAprovacao  := aRet3[2]
		cCO7Obs002 := STR0092 + cPasso + " - " + aRet3[3]
                                                         

		//-- define proximo passo

		If aRet1[1] .And. aRet1[3]
			cProxPasso := "02"
		Else 
			cProxPasso := "  "
		EndIf
	
		//-- modela texto da acao (resumo)
	    cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo //"Passo: "
		
		//-- define Array para Gravar CO1
		aGrvCO1 := {	{"CO1_SRP"	  ,	cSRP		},;
						{"CO1_DTSRP"  , dDtSRP	    },;
						{"CO1_COMISS" , cComissao   },;
					  	{"CO1_RUBRIC" , cRubrica    },;
					  	{"CO1_DTCOMI" , dComissao   },;
					  	{"CO1_DTRUBR" , dRubrica    },;
					  	{"CO1_DTAPRO" , dAprovacao  },;
					  	{"CO1_PASSO"  , cProxPasso  },;
						{"CO1_ETAPA"  , cEtapa      },;
						{"CO1_VALREQ" , cValRequis  },;
						{"CO1_DVLREQ" , dDtValReq   },;
						{"CO1_DESETA" , cDescEtapa  }}
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Controle de fluxo para o Passo 78                                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cPasso == "78"
		
		aRet1		:= aParamBox[2]
		cAtaSRP := Iif(aRet1[2,1]== 1,"S","N")
		dDtSRP := aRet1[2,2]    
		cCO7Obs001 := STR0092 + cPasso + " - " + aRet1[2,3]
		
		If cAtaSRP == "S"
			lAtaSRP := .T.
		EndIf             
		
		If CO1->CO1_COPC = "P"    
			cEtapa		:= "PC"
			cDescEtapa	:= "" //Irá respeitar descrição no SX5						
		Else
			cEtapa     := "CO"
			cDescEtapa := "" //Irá respeitar descrição no SX5						
		EndIf

		//-- modela texto da acao (resumo)
		cCO7Acao := STR0092 +cPasso + chr(13)+chr(10)+ cResumo
		
		//-- define Array para Gravar CO1
		If CO1->CO1_DTSRP > aRet1[2,2]
			aGrvCO1 := {	{"CO1_ETAPA" , cEtapa       },;
							{"CO1_DESETA", cDescEtapa   },;
							{"CO1_PASSO" , cProxPasso	},;
							{"CO1_DTSRP" , dDtSRP		}}
		Else
			aGrvCO1 := {	{"CO1_ETAPA" , cEtapa       },;
							{"CO1_DESETA", cDescEtapa   },;
							{"CO1_PASSO" , cProxPasso	},;
							{"CO1_DTSRPA" , dDtSRP		}}		
		EndIf						

	EndIf

	lGravaCO1 := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Gravacao dos Ganhadores -  ******* ATENCAO *******                                                           ³
	//³	                           ESTA ROTINA DEVE SER EXECUTADAS ANTES DA GERACAO DOS                              ³
	//³	                           PEDIDOS DE VENDA, COMPRA E DA GERACAO DOS CONTRATOS                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGanhador
		MsgRun(STR0110,,{|| GCP08Grava(aGanhadores)}) //"Gravando ganhadores..."
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Gera pedido de venda                                                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lPedVenda
		MsgRun(STR0111,,{|| aRetorno := GCPA010()})//"Gerando pedido de venda..."
		lGravaCO1 := aRetorno[1]
		cCO7Acao  += aRetorno[2]+chr(13)+chr(10)
    Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Gera pedido de compra                                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lPedCompra
		MsgRun(STR0112,,{|| aRetorno := GCPA011(cEtapa)})//"Gerando Pedido de Compra / Serviço..."
		If Valtype(aRetorno) == "U"
			lGravaCO1 := .F.
		Else
			lGravaCO1 := aRetorno[1]
			cCO7Acao  += aRetorno[2]+chr(13)+chr(10)
			If aRetorno[1]
				GCP05RestSC()
			EndIf
		EndIf
		
    Endif
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Gera contrato                                                                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lContrato
		MsgRun(STR0113,,{|| aRetorno := GCPA013()})//"Gerando Contrato..."
		If Valtype(aRetorno) == "U"
			lGravaCO1 := .F.  
		Else
			lGravaCO1 := aRetorno[1]
			cCO7Acao  += aRetorno[2]+chr(13)+chr(10)
			If aRetorno[1]
				GCP05RestSC()
			EndIf
		EndIf
	Endif

	//-- Restaura marcacao do vencedor
	If lGanhador .And. CO1->CO1_MODALI $ "DL*IN" .And. CO1->CO1_TIPO # "DV" .And. !aRetorno[1]
		CO3->(dbSetOrder(1))
		CO3->(dbSeek(xFilial("CO3")+CO1->(CO1_CODEDT+CO1_NUMPRO)))
		While !CO3->(EOF()) .And. CO3->(CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO) == xFilial("CO3")+CO1->(CO1_CODEDT+CO1_NUMPRO)
			If CO3->CO3_CLASS == '1' .And. CO3->CO3_CLAANT = '1'
				RecLock("CO3",.F.)
				CO3->CO3_CLASS  := "X"
				CO3->CO3_CLAANT := " "
				CO3->(MsUnlock())
			EndIf

			CO3->(dbSkip())
		End
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Estorna solicitacoes de compra envolvidas (Pedido manual)                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lPedManu
		MsgRun(STR0114,,{|| aRetorno := GCPA015()})//"Atualizando solicitações de compra..."
		lGravaCO1 := aRetorno[1]
		cCO7Acao  += aRetorno[2]+chr(13)+chr(10)
    Endif
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Imprime o Termo de Homologacao                                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTermoHomo
		MsgRun(STR0115,,{|| lRetorno := GCPR004()})//"Gerando Termo de Homologação..."
		//Grava passo somente se o Termo foi gerado
		lGravaCO1:= lRetorno
	ElseIf (ExistBlock("G05TERMH"))  // ponto de entrada para que possa gerar o termo em outra etapa
		lTermo := ExecBlock("G05TERMH",.F.,.F.)
		If Valtype(lTermo) == "L"
			lTermoHomo := lTermo
			If lTermoHomo == .T.
				MsgRun(STR0115,,{|| lRetorno := GCPR004()})//"Gerando Termo de Homologação..."
				//Grava passo somente se o Termo foi gerado
				lGravaCO1:= lRetorno
			EndIf
		EndIf		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Imprime o Despacho                                                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDespacho
		MsgRun(STR0116,,{|| lRetorno := GCPR005()})//"Gerando Despacho..."
		MsgRun(STR0117,,{|| lRetorno := lRetorno .And. GCPR006()})//"Gerando Homologação para PRD..."
		//Grava passo somente se o Termo foi gerado
		lGravaCO1:= lRetorno
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Imprime o Ata de Registro de Prelo
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAtaSRP
		MsgRun(STR0243,,{|| lRetorno := GCPR008(CO1->CO1_NUMPRO,CO1->CO1_CODEDT)}) //"Gerando Ata de Registro de Preço"
		//Grava passo somente se o Termo foi gerado
		lGravaCO1:= lRetorno
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Imprimeo despacho de Homologacao                                                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExtrHomo
		MsgRun(STR0118,,{|| lRetorno := GCPR003(CO1->CO1_NUMPRO,CO1->CO1_CODEDT)}) //"Gerando Extrato de Homologação"
		//Grava passo somente se o Termo foi gerado
		lGravaCO1:= lRetorno
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Grava edital e historico ( CO1, CO7 )                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- se tiver aviso de data 
	If ! Empty(cMsgDatas)
		cCO7Acao += cMsgDatas+chr(13)+chr(10)
	Endif

	If lGravaCO1

		aGrvCO7 := {	{"CO7_CODEDT", CO1->CO1_CODEDT},;
						{"CO7_NUMPRO", CO1->CO1_NUMPRO},;       
						{"CO7_VERSAO", CO1->CO1_VERSAO},;
						{"CO7_DTMOV" , dDataBase},;
						{"CO7_HRMOV" , Time()},;
						{"CO7_CODUSU", Upper(Alltrim(Substr(cUsuario,7,15)))},;
						{"CO7_MOVATU", cEtapa},;
						{"CO7_DESATU", Tabela("LE",CO1->CO1_ETAPA,.F.)},;
						{"CO7_OBS001", cCO7Obs001 },;
						{"CO7_OBS002", cCO7Obs002 },;
						{"CO7_OBS003", cCO7Obs003 },;                                                             	
						{"CO7_OBS004", cCO7Obs004 },;
						{"CO7_OBS005", cCO7Obs005 },;
						{"CO7_OBS006", cCO7Obs006 },;
						{"CO7_ACAO"  , cCO7Acao},;
						{"CO7_PASATU", cProxPasso}}
		GCPA006(aGrvCO7, aGrvCO1)		
	Endif
Endif

//Retorna a Data Original do sistema
dDatabase := dDataOri
//Excluida chamada da rotina GCPA02MAN pois processos revogados ou encerrados não podem ter alteração
// Inserido Status de Edital Cancelado
If lGravaCO1 .And. cEtapa == "PE" .Or. cEtapa == "PR" .OR. cEtapa == "CE"
	GCPA02Man( "CO1", CO1->(Recno()), 4, .T.)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05Next ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para controlar qual o proximo panel a ser exibido   º±±
±±º          ³ no Wizard.                                                 º±±
±±º          ³                                                            º±±
±±º          ³ Parametros:                                                º±±
±±º          ³ ===========                                                º±±
±±º          ³ nPanel = numero do panel atual                             º±±
±±º          ³ aCampo = posicao do campo a ser analisado dentro do aRet() º±±
±±º          ³ aConteudo = conteudo a ser comparado com o aCampo          º±±
±±º          ³ nPanelT = numero do panel caso a comparacao seja verdadeiraº±±
±±º          ³ nPanelF = numero do panel caso a comparacao seja falsa     º±±
±±º          ³ bFuncaoT = bloco para validar o passo se nPanelT           º±±
±±º          ³ bFuncaoF = bloco para validar o passo se nPanelF           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCP05Next( nPanel, aCampo, aConteudo, nTipo, nPanelT, nPanelF, bFuncaoT, bFuncaoF)

Local aRet    := aParamBox[nPanel,2]
Local aResumo := aParamBox[nPanel,5]
Local aTexto  := {}
Local lRet    := .T.
Local lCond	  := .T.
Local nX,nY,nPos
Default bFuncaoT := {|| .T. }
Default bFuncaoF := {|| .T. }
Default nTipo := 1

nPanelT := nPanelT - 1      
nPanelF := nPanelF - 1

//-- controle dos panels que foram acessados
AAdd(aPanels,nPanel)
                                            
//-- de acordo com a escolha vai para um determinado panel
If nTipo == 1//Define se a comparacao dos campos funcionara com AND ou OR
	lCond:= .T.
	For nX:= 1 To Len(aCampo)
		If aRet[aCampo[nX]]!=aConteudo[nX]
			lCond:= .F.
		EndIf
	Next nX
Else
	lCond:= .F.
	For nX:= 1 To Len(aCampo)
		If aRet[aCampo[nX]]==aConteudo[nX]
			lCond:= .T.
		EndIf
	Next nX
EndIf

If lCond == .T.
	nNext := nPanelT
Else
	nNext := nPanelF
EndIf
oWizard:nPanel := nNext                

//-- de acordo com a escolha executa um determinado codeblock
If lCond== .T.
	lRet := Eval(bFuncaoT)
Else
	lRet := Eval(bFuncaoF)
EndIf

//-- processa o conteudo das variaveis para o resumo
For nX:=1 To Len(aResumo)
	aResumo[nX,4] := Eval(aResumo[nX,3],aRet)
Next nX                                     


//-- monta o texto do resumo somente com as variaveis dos panels pelo qual passou
cResumo := ""

For nX:=1 To Len(aParamBox)
	nPos := AScan(aPanels,nX)
	If nPos > 0
		aTexto := aParamBox[nX,5]
		For nY:=1 To Len(aTexto)                           
			If ! Empty(aTexto[nY,2])
				cResumo += Alltrim(aTexto[nY,2]) + " " + Alltrim(aTexto[nY,4]) + chr(13)+chr(10)
			Endif
		Next nY
	Endif
Next nX


Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05Back ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para controlar qual o panel anterior a ser exibido  º±±
±±º          ³ no Wizard.                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05Back()

Local nIt := Len(aPanels)

nBack := aPanels[nIt] + 1

oWizard:nPanel := nBack

If nBack > 1
	ADel(aPanels,nIt)
	ASize(aPanels,nIt-1)
Endif

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP03 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 03 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP03()

Local lRet      := .T.
Local aRet1     := aParamBox[1,2]
Local dDtPublic := aRet1[2]

If Empty(dDtPublic)
	Help(" ",1,"GCP05PUBLI")// "Data da Publicação não informada."
	lRet := .F.
Endif

Return(lRet)     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP07 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 07 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP07()

Local lRet      := .T.
Local aRet1     := aParamBox[1,2]
Local aRet2     := aParamBox[2,2]
Local aRet4     := aParamBox[4,2]
Local nFornec   := aRet1[1]
Local nOpcao    := aRet4[1]
Local cGanhador := aRet2[1]

If nFornec==2
	Help(" ",1,"GCP05EFOR")// "Para continuar é necessário informar os fornecedores/clientes para os produtos do edital."
	lRet := .F.
Else
	If (nOpcao == 2 .Or. nOpcao == 3 .Or. nOpcao == 4) .And. Empty(cGanhador)
		Help(" ",1,"GCP05NGAN")// "Ganhador não informado."
		lRet := .F.
	Endif
EndIf
	
Return(lRet)     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP08 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 08 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP08()

Local lRet    := .T.
Local aRet1   := aParamBox[1,2]
Local aRet2   := aParamBox[2,2]
Local nRD     := aRet1[1]
Local dData   := aRet2[1]

If nRD == 1   // teve reuniao
	If Empty(dData)
		Help(" ",1,"GCP05REU")// "Data da reunião de diretoria deve ser informada."
		lRet := .F.
	Endif
Endif

Return(lRet)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP09ºAutor  ³   Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 09 do Wizard      º±±
±±º          ³                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP09()

Local lRet    := .T.
Local aRet1   := aParamBox[1,2]
Local nOpcao  := aRet1[1]

If nOpcao == 2 
	Help(" ",1,"GCP051HOM")// "Impossível continuar o processo: Emitir extrato de homologação = Não."
	lRet := .F.
Endif

Return(lRet)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP11 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 11 do Wizard       º±±
±±º          ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP11()

Local lRet      := .T.
Local aRet1     := aParamBox[3,2]
Local aRet2     := aParamBox[6,2]
Local nOpcao    := aRet1[1]         
Local cGanhador := aRet2[1]

If nOpcao==1 .And. Empty(cGanhador)
	Help(" ",1,"GCP051GAN")//"Ganhador não informado."
	lRet := .F.
EndIf

Return(lRet)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP12 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 12 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP12()

Local lRet      := .T.
Local aRet1     := aParamBox[1,2]
Local aRet2     := aParamBox[2,2]
Local aRet3     := aParamBox[3,2]
Local nFornec   := aRet1[1]                      
Local cDeserta  := Iif(aRet2[1]== 1,"S","N")
Local nOpcao    := aRet3[1]

If nFornec==2 .And. (cDeserta == "N" .Or. nOpcao==4)
	Help(" ",1,"GCP05PART")//"Para continuar é necessário informar os participantes para os produtos do edital."
	lRet := .F.
Endif

Return(lRet)     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP20 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 20 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP20()

Local lRet      := .T.
Local aRet2     := aParamBox[2,2]
Local cGanhador := aRet2[1]

If Empty(cGanhador)
	Help(" ",1,"GCP052GAN")//"Ganhador não informado."
	lRet := .F.
Endif

Return(lRet)     
              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP22 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 22 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP22()

Local lRet      := .T.
Local aRet1     := aParamBox[3,2]
Local aRet3     := aParamBox[5,2]
Local nOpcao    := aRet1[1]         
Local cGanhador := aRet3[1]

If nOpcao==1 .And. Empty(cGanhador)
	Help(" ",1,"GCP053GAN")//"Ganhador não informado."
	lRet := .F.
EndIf

Return(lRet)     



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP23 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 23 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP23()

Local lRet      := .T.
Local aRet2     := aParamBox[2,2]
Local dDtPublic := aRet2[2]

If Empty(dDtPublic)
	Help(" ",1,"GCP05PUBLI")// "Data da Publicação não informada."
	lRet := .F.
Endif

Return(lRet)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP25 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 25 do Wizard      º±±
±±º          ³                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP25()

Local lRet      := .T.
Local aRet1     := aParamBox[1,2]
Local aRet2     := aParamBox[2,2]
Local aRet3     := aParamBox[3,2]
Local nOpcao1	:= aRet1[1]         
Local nOpcao2	:= aRet2[1]         
Local cGanhador	:= aRet3[1]

If nOpcao1==1 .And. nOpcao2==2 .And. Empty(cGanhador)
	Help(" ",1,"GCP054GAN")//"Ganhador não informado."
	lRet := .F.
Endif

Return(lRet)     



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP26 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 26 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP26()

Local lRet      := .T.
Local aRet1     := aParamBox[1,2]
Local aRet2     := aParamBox[2,2]
Local nFornec   := aRet1[1]
Local cGanhador := aRet2[1]

If nFornec == 1

	If Empty(cGanhador)
		Help(" ",1,"GCP055GAN")//"Ganhador não informado."
		lRet := .F.
	Endif
Else
	Help(" ",1,"GCP052FOR")//"Para continuar é necessário informar os Fornecedores/Clientes para os produtos do edital."
	lRet := .F.
Endif

Return(lRet)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP28 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 22 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP28()

Local lRet      := .T.
Local aRet1     := aParamBox[3,2]
Local aRet3     := aParamBox[4,2]
Local cAssinou    := If(aRet1[1]==1,"S","N")
Local cGanhador := aRet3[1]

If cAssinou=="S" .And. Empty(cGanhador)
	Help(" ",1,"GCP056GAN")//"Ganhador não informado."
	lRet := .F.
EndIf

Return(lRet)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP30 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 30 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP30()

Local lRet      := .T.
Local aRet1     := aParamBox[1,2]
Local aRet2     := aParamBox[2,2]
Local	cPublica   := If(aRet1[2]==1,"S","N")
Local dDtPublic := aRet1[3]
Local	cRubrica   := If(aRet2[1]==.T.,"S","N")

If !CO1->CO1_MODALI == "DL" .Or. !(AllTRim(CO1->CO1_TIPO) $ "DV") 
	If Empty(dDtPublic) .and. cPublica == "S"
	Help(" ",1,"GCP05PUBLI")// "Data da Publicação não informada."
	lRet := .F.
	Endif    

	If cPublica == "S" .and. cRubrica <> "S"
	Help(" ",1,"GCP05RUBRI")// "Rubrica do Juridico Obrigatoria."
	lRet := .F.
	Endif
EndIf

Return(lRet)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP35 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 35 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP35()

Local lRet      := .T.
Local aRet1     := aParamBox[1,2]
Local	cPublica  := If(aRet1[2]==1,"S","N")
Local dDtPublic := aRet1[3]                                                 
Local bFinalizar  := {|| .F.}  // codeblock para executar no botao finalizar
                                                        
If cPublica <> "S"
	Help(" ",1,"GCP05RATI")// "Data da Publicação não informada."
	oWizard:oDlg:End()
//	APWizard():End()              		
//	oWizard := APWizard():New( "", "", "" , "", "", bFinalizar, .T., , , .T.)
	lRet := .F. //bFinalizar //{|| bFinalizar .T.} //.F.
Endif

If Empty(dDtPublic) .and. cPublica == "S"
	Help(" ",1,"GCP05PUBLI")// "Data da Publicação não informada."
	lRet := .F.
Endif

Return(lRet)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP38 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 38 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP38()

Local lRet      := .T.
Local aRet1     := aParamBox[1,2]
Local	cRubrica   := If(aRet1[1]==.T.,"S","N")

If cRubrica <> "S"
	Help(" ",1,"GCP05RUBRI")// "Rubrica do Juridico Obrigatoria."
	lRet := .F.
Endif


Return(lRet)     
                 
                 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05VP47 ºAutor  ³ Totvs             º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 08 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05VP47()

Local lRet    := .T.
Local aRet1   := aParamBox[1,2]
Local nEmitir2 := aRet1[1]

If nEmitir2 == 2 
	Help(" ",1,"GCP05DESP")// "Impossível continuar o processo: Emitir despacho e homologação = Não."
	lRet := .F.
Endif

Return(lRet)     
                          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP05LDat ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para verificar limite de datas e dar alerta         º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GCP05LDat(cTipoLim,dDataAtu,cMsgData)
                        
Local aAliasAnt := GetArea()
Local nDias     := 0

Local cMsg      := ""
Local lRet      := .T.

cMsgData := ""

dbSelectArea("CO8")
dbSetOrder(1)

//If CO8->(dbSeek(xFilial("CO8")+CO1->CO1_MODALI+cTipoLim))
CO8->(dbSeek(xFilial("CO8")+CO1->CO1_MODALI+CO1->CO1_TIPO+cTipoLim))

nDias := CO8->CO8_DIAS
	
If cTipoLim == "01" // publicacao
	dDtReal := DataValida(CO1->CO1_DTABER+nDias)
	If dDataAtu < dDtReal
		cMsg := STR0119+Alltrim(Str(nDias))+STR0120+DtoC(CO1->CO1_DTABER)+STR0121+DtoC(dDataAtu) //"Minimo de publicidade: "##" dia(s). Data de inicio do processo: "##", data de publicação: "
	Endif	

ElseIf cTipoLim == "02"  // recurso
	dDtReal := DataValida(CO1->CO1_DTPUBL+nDias)
	If dDataAtu < dDtReal
		cMsg := STR0122+Alltrim(Str(nDias))+STR0123+DtoC(CO1->CO1_DTPUBL)+STR0124+DtoC(dDataAtu)//"Prazo para recurso: "##" dia(s). Última publicação: "##", data do recurso: "
	Endif	
ElseIf cTipoLim == "04"  // impugnacao
	dDtReal := DataValida(CO1->CO1_DTPUBL+nDias)
	//-- chamado TFAIOH
	If dDataAtu > dDtReal
		cMsg := STR0125+Alltrim(Str(nDias))+STR0126+DtoC(CO1->CO1_DTPUBL)+STR0127+DtoC(dDataAtu)//"Prazo para impugnação: "##" dia(s). Última publicação: "##", data da impugnação: "
	Endif	
ElseIf cTipoLim == "05"  // publicacao para tecnica
	dDtReal := DataValida(CO1->CO1_DTPUBL+nDias)
	If dDataAtu < dDtReal
		cMsg := STR0133+Alltrim(Str(nDias))+STR0126+DtoC(CO1->CO1_DTPUBL)+STR0127+DtoC(dDataAtu)//"Prazo para publicacao para tecnica: "##" dia(s). Última publicação: "##", data da impugnação: "
	Endif	
ElseIf cTipoLim == "06"  // publicacao para tecnica preco
	dDtReal := DataValida(CO1->CO1_DTPUBL+nDias)
	If dDataAtu < dDtReal
		cMsg := STR0134+Alltrim(Str(nDias))+STR0126+DtoC(CO1->CO1_DTPUBL)+STR0127+DtoC(dDataAtu)//"Prazo para publicacao tecnica de preco: "##" dia(s). Última publicação: "##", data da impugnação: "
	Endif	
ElseIf cTipoLim == "07"  // publicacao para menor preco
	dDtReal := DataValida(CO1->CO1_DTPUBL+nDias)
	If dDataAtu < dDtReal
		cMsg := STR0135+Alltrim(Str(nDias))+STR0126+DtoC(CO1->CO1_DTPUBL)+STR0127+DtoC(dDataAtu)//"Prazo para publicacao para menor preco: "##" dia(s). Última publicação: "##", data da impugnação: "
	Endif	
ElseIf cTipoLim == "08"  // audiencia
	dDtReal := DataValida(CO1->CO1_DTPUBL+nDias)
	If dDataAtu < dDtReal
		cMsg := STR0136+Alltrim(Str(nDias))+STR0126+DtoC(CO1->CO1_DTPUBL)+STR0127+DtoC(dDataAtu)//"Prazo para audiencia: "##" dia(s). Última publicação: "##", data da impugnação: "
	Endif	  
ElseIf cTipoLim == "09" // SRP
	If CO1->CO1_MODALI == "CC" .And. aParambox[1][2][1] == .T.
		If Vazio(aParambox[1][2][2]) .Or. aParambox[1][2][3] == .F. .Or. Vazio(aParambox[1][2][4])        
			cMsg := STR0219 //"É obrigatório informar a data e a assinatura da autoridade máxima"
		EndIf                        
	ElseIf CO1->CO1_MODALI == "PG" .And. aParambox[1][2][1] == .T.
		If Vazio(aParambox[1][2][2])        
			cMsg := STR0220 //"É obrigatório informar a Data da Assinatura pela autoridade máxima"
		EndIf	
	EndIf	
EndIf

If ! Empty(cMsg)
	cMsgData := cMsg
	Help("",1,"GCP05LDAT",,cMsg,1,0)
	lRet := .F.
Endif	

RestArea(aAliasAnt)
	
Return(lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA05DtClasºAutor  ³ Totvs                 º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para controle do fluxo do Edital                        º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GCPA05DtClas()

Local aParametros := {}
Local aRet        := {}
Local lOk         := .F.
Local cEtapa      := CO1->CO1_ETAPA
Local cDescEtapa  := ""
Local cTit1     := STR0128+If(Empty(CO1->CO1_CODEDT),STR0129, Alltrim(CO1->CO1_CODEDT))+STR0130+Alltrim(CO1->CO1_NUMPRO)//"Nr. Licitação: "##"Inexistente"##"   Nr. Processo: "
Local cTit2     := ""
SX5->(MsSeek(xFilial("SX5") + "LE"+ cEtapa ))
cDescEtapa := Alltrim( SX5->(X5Descri()) )

cTit2 := STR0131+Alltrim(cDescEtapa) //"Etapa: "

//-- array com o retorno do parambox
AAdd(aRet,cTit2)   // qual e' a data
AAdd(aRet,dDatabase)   // qual e' a data
           
//-- array com a configuracao do parambox
AAdd(aParametros,{9,cTit2,,,})
AAdd(aParametros,{1,STR0132,aRet[2],"@D","","","",60,.F.})//"Data do andamento"

//-- chamada da funcao parambox()
If !CO1->CO1_MODALI == "DL" .Or. !(AllTRim(CO1->CO1_TIPO) $ "DV") 
	While .t.

		lOk := ParamBox(aParametros,cTit1,@aRet,,,.T.,80,3)

		If lOk
			If Valdtdig(aRet[2])
				Exit
			EndIf
		Else
			Exit
		EndIf
	Enddo  
Else
	lOk := .T.
EndIf

If lOk .AND. !Empty(aRet[1])
	dDataOri  := dDatabase
	dDatabase := aRet[2]
EndIf

Return lOk


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Valdtdig    ºAutor  ³ Eduardo Dias          º Data ³  26/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para validar a Data digitada no SRP, prazo do Edital e  º±±
±±º          ³ prazo minimo para que possa iniciar a licitacao                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Valdtdig( dData )
Local lRet 		:= .T.
Local lSistemaS 	:= .F.
Local dDataReal 	:= CTOD("//")
Local aFeriados	:= {}
Local nDiaPub
Local nMesPub
Local nAnoPub
Local nDiaS
Local nMesS
Local nAnoS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição dis feriados nacional³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aFeriados,"0101") // Definicoes para a Enchoice      
aAdd(aFeriados,"0421") //
aAdd(aFeriados,"0501") //
aAdd(aFeriados,"0907") //
aAdd(aFeriados,"1012") //
aAdd(aFeriados,"1102") //
aAdd(aFeriados,"1115") //
aAdd(aFeriados,"1225") //

If CO1->CO1_REGRA == "002"
	lSistemaS := .T.
EndIf


IF ! Empty( dData )
	// Caso nao informado o tipo de limite verificar a partir da data da publicacao do edital
	// ou a data de abertura do edital
	IF ! Empty(CO1->CO1_DTPUBL)
		dDataReal := CO1->CO1_DTPUBL
	ELSE	
		dDataReal := CO1->CO1_DTABER
	ENDIF		          
	
	If dData < dDataReal
			Help(" ",1,"GCP05DTIN")// "Data Invalida"
			lRet := .F.
	EndIf      
	 
	If CO1->CO1_TPPRAZ == "1"
		If CO1->(CO1_DTABER + CO1_PRAZO) < dData
			//Help (" ",1,"GCP05VIGE")
			MsgAlert (STR0217)//"A Data informada deve ser menor do que o periodo de vigencia")
			lRet := .F.
		EndIf
	Else

		dDataVenc:= MonthSum(CO1->CO1_DTABER,CO1->CO1_PRAZO)
       					
		If(dData > dDataVenc)		
			MsgAlert (STR0217) //"A Data informada deve ser menor do que o periodo de vigencia"
			lRet := .F.			 
		EndIf
	EndIf
ENDIF 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a data para a realização do evento Pregao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet .And. CO1->(CO1_MODALI == "PG" .And. CO1_PASSO $ "04")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³Calcula o periodo util para cada publicacao³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If !lSistemaS
		nDiaPub := Day(dDataReal)
		nMesPub := Month(dDataReal)
		nAnoPub := Year(dDataReal)
	
		nDiaS := Day(dDataReal+10)
		nMesS := Month(dDataReal+10)
		nAnoS := Year(dDataReal+10)
	
		If aScan(aFeriados,{|x| Str(nMesPub,2)+Str(nDiaPub,2) <= x .And. x <= Str(nMesS,2)+Str(nDiaS,2)}) > 0
			dDataReal := LastDay(dDataReal+11,3)
			If dData < dDataReal
				MsgAlert (STR0228 + DTOC( dDataReal) + STR0229) // "O edital PREGÃO so poderá iniciar dia " #   " em diante. Conforme a Lei 10.520/2002 do Art. 4, inc. V"
				lRet := .F.
				Return
			EndIf
		Else    
			If CDow(dDataReal) $ "Thursday | Friday"        
				dDataReal := LastDay(dDataReal+12,3) //+13,3
			Else
				dDataReal := LastDay(dDataReal+10,3) //+11,3
			EndIf
			If dData < dDataReal
				MsgAlert (STR0228 + DTOC( dDataReal) + STR0229)// "O edital PREGÃO so poderá iniciar dia " #   " em diante. Conforme a Lei 10.520/2002 do Art. 4, inc. V"
				lRet := .F.
				Return
			EndIf
		EndIf
	Else
		dDataReal := LastDay(dDataReal+8, 3)
		If dData < dDataReal
			MsgAlert(STR0250 + DTOC(dDataReal) + STR0251) //"O Edital modalidade pregao so podera ter inicio a partir de "##/##/##", conforme regulamento de licitacoes e contratos do Sistema S." 
			lRet := .F.
		EndIf
	EndIf	                                                                                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a data para a realização do evento Concorrencia  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ElseIf lRet .And. CO1->CO1_MODALI == "CC" .And. CO1->CO1_PASSO $ "74"
	If !lSistemaS
		If CO1->CO1_TIPO $ "TP*MT"
			// 45 dias corrido para a Modalidade: Conconrrencia e Tipo: TP ou MT
			nDataIniCC := dDataReal+45 
			If dData < nDataIniCC
				MsgAlert ( STR0230 + DTOC(nDataIniCC) + STR0231) //"O edital CONCORRÊNCIA so poderá iniciar dia "  #" em diante. Conforme a Lei 8.883/2004 do Art. 21, § 2º, inc. I \ b"
				lRet := .F.
				Return
			EndIf  
		Else	 
			// 30 dias corrido para a Modalidade: Conconrrencia e Tipo: '  '	       
			nDataIniCC := dDataReal+30		
			If dData < nDataIniCC
				MsgAlert ( STR0230 + DTOC(nDataIniCC) + STR0232) //"O edital CONCORRÊNCIA so poderá iniciar dia "  #  " em diante. Conforme a Lei 8.883/2004 do Art. 21, § 2º, inc. I \ a"
				lRet := .F.
				Return
			EndIf	
		EndIf
	Else
		dDataReal := LastDay(dDataReal+15,3)
		If dData < dDataReal
			MsgAlert(STR0252 + DTOC(dDataReal) + STR0251) //"O edital modalidade concorrencia so podera ter inicio a partir de "##/##/##", conforme regulamento de licitacoes e contratos do Sistema S." 
			lRet := .F.
		EndIf
	EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a data para a realização do evento Concurso  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf lRet .And. CO1->(CO1_MODALI == "CS" .And. CO1_PASSO $ "74")
	
	If !lSistemaS
		nDataIniCC := dDataReal+45
		If dData < nDataIniCC
			MsgAlert (STR0233 + DTOC(nDataIniCC) + STR0234) //"O edital CONCURSO so poderá iniciar dia "  #  " em diante. Conforme a Lei 8.883/2004 do Art. 21, parágrafo 2º e inciso I \ a"
			lRet := .F.
			Return
		EndIf
	Else
		dDataReal := LastDay(dDataReal+15,3)
		If dData < dDataReal
			MsgAlert(STR0253 + DTOC(dDataReal) + STR0251) //"O edital modalidade concurso so podera ter inicio a partir de "##/##/##", conforme regulamento de licitacoes e contratos do Sistema S." 
			lRet := .F.
		EndIf
	EndIf
		   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a data para a realização do evento Tomada de Preco  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
ElseIf lRet .And. CO1->(CO1_MODALI == "TP" .And. CO1_PASSO $ "74")
	If CO1->CO1_TIPO $ "TP*MT"
		nDataIniCC := dDataReal+30 //30 Dias corrido		
		If dData < nDataIniCC
			MsgAlert (STR0235 + DTOC(nDataIniCC) + STR0236) //"O edital TOMADA DE PREÇO so poderá iniciar dia " # " em diante. Conforme a Lei 8.883/2004 do Art. 21, § 2º, inciso II \ b"
			lRet := .F.
			Return
		EndIf	
	Else
		nDataIniCC := dDataReal+15 //15 Dias corrido
		If dData < nDataIniCC
			MsgAlert (STR0235 + DTOC(nDataIniCC) + STR0237) //"O edital TOMADA DE PREÇO so poderá iniciar dia " # " em diante. Conforme a Lei 8.883/2004 do Art. 21, § 2º, inciso III"
			lRet := .F.
			Return
		EndIf		
	EndIf	        
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a data para a realização do evento Leilao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
ElseIf lRet .And. CO1->(CO1_MODALI == "LL" .And. CO1_PASSO $ "06") 
	If !lSistemaS
		nDataIniCC := dDataReal+15
		If dData < nDataIniCC
			MsgAlert (STR0238 + DTOC(nDataIniCC) + STR0237) //"O edital LEILÃO so poderá iniciar dia " # " em diante. Conforme a Lei 8.883/2004 do Art. 21, § 2º, inciso III"
			lRet := .F.
			Return
		EndIf
	Else
		dDataReal := LastDay(dDataReal+15,3)
		If dData < dDataReal
			MsgAlert(STR0254 + DTOC(dDataReal) + STR0251) //"O edital modalidade leilao so podera ter inicio a partir de "##/##/##", conforme regulamento de licitacoes e contratos do Sistema S." 
			lRet := .F.
		EndIf
	EndIf		 
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a data para a realização do evento Convite ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
ElseIf lRet .And. CO1->(CO1_MODALI == "CV" .And. CO1_PASSO $ "74")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o periodo util para cada publicacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	
	nDiaPub := Day(dDataReal)
	nMesPub := Month(dDataReal)
	nAnoPub := Year(dDataReal)

	If !lSistemaS
		nDiaS := Day(dDataReal+7)
		nMesS := Month(dDataReal+7)
		nAnoS := Year(dDataReal+7)
	
		If aScan(aFeriados,{|x| Str(nMesPub,2)+Str(nDiaPub,2) <= x .And. x <= Str(nMesS,2)+Str(nDiaS,2)}) > 0
			dDataReal := LastDay(dDataReal+8,3)
			If dData < dDataReal
				MsgAlert (STR0240 + DTOC( dDataReal) + STR0241) //"O edital CONVITE so poderá iniciar dia " # " em diante. Conforme a Lei 8.883/2004 do Art. 21, § 2º, inciso IV"
				lRet := .F.
				Return
			EndIf
		Else
			dDataReal := LastDay(dDataReal+7,3)   
			If dData < dDataReal
				MsgAlert (STR0240 + DTOC( dDataReal) + STR0241) //"O edital CONVITE so poderá iniciar dia " # " em diante. Conforme a Lei 8.883/2004 do Art. 21, § 2º, inciso IV"
				lRet := .F.
				Return
			EndIf
		EndIf
	Else
		If Dow(dDataReal +2) == 7
			If aScan(aFeriados,{|x| Str(nMesPub,2)+Str(nDiaPub+1,2) == x .Or. x == Str(nMesPub,2)+Str(nDiaPub+4,2)}) > 0
				dDataReal := Lastday(dDataReal+5,3)
			Else
				dDataReal := LastDay (dDataReal+4,3) 
			EndIf	
		ElseIf Dow(dDataReal +2) == 1		
			If aScan(aFeriados,{|x| Str(nMesPub,2)+Str(nDiaPub+3,2) == x .Or. x == Str(nMesPub,2)+Str(nDiaPub+4,2)}) > 0
				dDataReal := Lastday(dDataReal+5,3)
			Else
				dDataReal := LastDay(dDataReal+4,3)	
			EndIf
		Else
			If aScan(aFeriados,{|x| Str(nMesPub,2)+Str(nDiaPub+1,2) == x .Or. x == Str(nMesPub,2)+Str(nDiaPub+2,2)}) > 0
				dDataReal := Lastday(dDataReal+3,3)
			Else	
				dDataReal := Lastday(dDataReal+2,3)
			EndIf	
		EndIf
		If dData < dDataReal
			MsgAlert(STR0255 + DTOC(dDataReal) + STR0251) //"O edital modalidade convite so podera ter inicio a partir de "##/##/##", conforme regulamento de licitacoes e contratos do Sistema S." 
			lRet := .F.
		EndIf
	EndIf
EndIf                                                              
   
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GCP05VP78 º Autor ³ Eduardo Dias       º Data ³  19/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar a confirmacao do passo 78 do Wizard    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GCP05VP78()

Local lRet      := .T.
//Local aRet1     := aParamBox[2,1,2,3]  
Local dDtPublic := aParamBox[2,2,2] //aRet2[2]

If Empty(dDtPublic)
	Help(" ",1,"GCP05PUBLI")// "Data da Publicação não informada."
	lRet := .F.
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Vldtjus     ºAutor  ³ Eduardo Dias          º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para validar a Data de Justificativa. A Data de         º±±
±±º          ³  Justificativa deve ser menor que a Data de abertura do edital   º±±                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Vldtjus( dData )
Local lRet := .T.  
Local dDatAbe := CO1->CO1_DTABER
                
If dData > CO1->CO1_DTABER  
	MsgAlert (STR0192+(DTOC(dDatAbe ))+STR0193) //("A Data deve ser menor do que "+DTOC(dDatAbe )+". Data da abertura do edital")	
	lRet := .F.
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VldChan     ºAutor  ³ Eduardo Dias          º Data ³  03/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para validar a Data da Chancela do edital. A Data da    º±±
±±º          ³ Chancela nao pode ser superior ao prazo de vigencia informado    º±± 
±±ºDescricao ³ no Edital                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VldChan( dData )
Local lRet := .T.  
Local dDatAbe := CO1->CO1_DTABER
                
If dData > CO1->CO1_DTABER  
	MsgAlert (STR0192+(DTOC(dDatAbe ))+STR0193) //("A Data deve ser menor do que "+DTOC(dDatAbe )+". Data da abertura do edital")	
	lRet := .F.
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IncHelp     ºAutor  ³ Totvs                 º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para incluir helps                                      º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
 
Static Function IncHelp()
Local cKey  := "PGCP05RUBRI" 
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

//Cadastra help de problema
AAdd(aHelpPor,STR0184) //"Falta Rubrica do Juridico."

AAdd(aHelpEng,STR0184) //"Falta Rubrica do Juridico."

AAdd(aHelpSpa,STR0184) //"Falta Rubrica do Juridico."

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

//Cadastra help de solução
cKey  := "SGCP05RUBRI"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor,STR0185) //"Rubrica do Juridico Obrigatoria."

AAdd(aHelpEng,STR0185) //"Rubrica do Juridico Obrigatoria."

AAdd(aHelpSpa,STR0185) //"Rubrica do Juridico Obrigatoria."

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

cKey  := "PGCP05RATI" 
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

//Cadastra help de problema
AAdd(aHelpPor,STR0186) //"Publicação Ratifico é obrigatória"

AAdd(aHelpEng,STR0186) //"Publicação Ratifico é obrigatória"

AAdd(aHelpSpa,STR0186) //"Publicação Ratifico é obrigatória"

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

//Cadastra help de solução
cKey  := "SGCP05RATI"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor,STR0187) //"Verificar a Publicação."

AAdd(aHelpEng,STR0187) //"Verificar a Publicação."

AAdd(aHelpSpa,STR0187) //"Verificar a Publicação."

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

//CData Invalida
cKey  := "PGCP05DTIN" 
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

//Cadastra help de problema
AAdd(aHelpPor,STR0188) //"Data Invalida"

AAdd(aHelpEng,STR0188) //"Data Invalida"

AAdd(aHelpSpa,STR0188) //"Data Invalida"

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

//Cadastra help de solução
cKey  := "SGCP05DTIN"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor,STR0189) //"Verificar a data digitada."

AAdd(aHelpEng,STR0189) //"Verificar a data digitada."

AAdd(aHelpSpa,STR0189) //"Verificar a data digitada."

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)
                         
//Sem premissão para dar andamento no edital
cKey  := "PGCP05NOAN"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

//Cadastra help de problema
AAdd(aHelpPor,STR0194) //"Usuario nao tem permissao para dar andamento nessa etapa do edital"
AAdd(aHelpPor,STR0195) //"Usuario nao tem permissao para dar andamento nessa etapa do edital"

AAdd(aHelpEng,STR0194) //"Usuario nao tem permissao para dar andamento nessa etapa do edital"
AAdd(aHelpEng,STR0195) //"Usuario nao tem permissao para dar andamento nessa etapa do edital"

AAdd(aHelpSpa,STR0194) //"Usuario nao tem permissao para dar andamento nessa etapa do edital"
AAdd(aHelpSpa,STR0195) //"Usuario nao tem permissao para dar andamento nessa etapa do edital"

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

//Cadastra help de solução
cKey  := "SGCP05NOAN"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor,STR0196) //"O andamento deve ser feito por um usuario que possua este privilegio"
AAdd(aHelpPor,STR0197) //"O andamento deve ser feito por um usuario que possua este privilegio"

AAdd(aHelpEng,STR0196) //"O andamento deve ser feito por um usuario que possua este privilegio"
AAdd(aHelpEng,STR0197) //"O andamento deve ser feito por um usuario que possua este privilegio"

AAdd(aHelpSpa,STR0196) //"O andamento deve ser feito por um usuario que possua este privilegio"
AAdd(aHelpSpa,STR0197) //"O andamento deve ser feito por um usuario que possua este privilegio"

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)
                

//Não existe participante disponivel para atender o edital remanescente
cKey  := "PGCP05NOFO"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

//Cadastra help de problema
AAdd(aHelpPor,STR0198) //Nao ha itens com saldo e/ou particioantes
AAdd(aHelpPor,STR0199) //para inicio do processo remanescente.

AAdd(aHelpEng,STR0198) //Nao ha itens com saldo e/ou particioantes
AAdd(aHelpEng,STR0199) //para inicio do processo remanescente.

AAdd(aHelpSpa,STR0198) //Nao ha itens com saldo e/ou particioantes
AAdd(aHelpSpa,STR0199) //para inicio do processo remanescente.

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

//Cadastra help de solução
cKey  := "SGCP05NOFO"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor,STR0200) //"Deve Incluir um novo edital"
AAdd(aHelpEng,STR0200) //"Deverá Incluir um novo edital."
AAdd(aHelpSpa,STR0200) //"Deverá Incluir um novo edital."

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)
                                        
//edu
//Não existe participante disponivel para atender o edital remanescente
cKey  := "PGCP05SRP"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

//Cadastra help de problema
AAdd(aHelpPor,STR0207) //"Este Edital pertence à um Sistema de"
AAdd(aHelpPor,STR0208) //"Registro de Preço que se expirou"
AAdd(aHelpPor,STR0242) //" Lei 8.666/2001 Art. 15, § 3, Inc. III"

AAdd(aHelpEng,STR0207) //"Este Edital pertence à um Sistema de"
AAdd(aHelpEng,STR0208) //"Registro de Preço que se expirou"e.
AAdd(aHelpEng,STR0242) //" Lei 8.666/2001 Art. 15, § 3, Inc. III"

AAdd(aHelpSpa,STR0207) //"Este Edital pertence à um Sistema de"
AAdd(aHelpSpa,STR0208) //"Registro de Preço que se expirou"
AAdd(aHelpSpa,STR0242) //" Lei 8.666/2001 Art. 15, § 3, Inc. III"

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

//Cadastra help de solução
cKey  := "SGCP05SRP"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor,STR0209) //"O SRP poderá ser prorrogado atraves"
AAdd(aHelpPor,STR0210) //"da rotina Prorroga Edital SRP"

AAdd(aHelpEng,STR0209) //"O SRP poderá ser prorrogado atraves"
AAdd(aHelpEng,STR0210) //"da rotina Prorroga Edital SRP"

AAdd(aHelpSpa,STR0209) //"O SRP poderá ser prorrogado atraves"
AAdd(aHelpSpa,STR0210) //"da rotina Prorroga Edital SRP"

PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa)

Return
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA05VlRe  ºAutor  ³ Andre Anjos		   º Data ³  18/04/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se ha item no edital com saldo para remanescente e com  º±±
±±º			 ³ fornecedores ainda nao utilizados.								º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GCPA05VlRe(cEdit,cNumPro)
Local lRet      := .T.
Local cQuery	:= ""

cQuery += "SELECT CO3.R_E_C_N_O_ CO3RECNO FROM " +RetSqlName("CO3") +" CO3 "

Do Case
Case CO1->CO1_COPC == "P"
	cQuery += "JOIN " +RetSQLName("SC7") + " SC7 ON SC7.D_E_L_E_T_ <> '*' AND "
	If SC7->(FieldPos("C7_FISCORI")) == 0
		cQuery += "SC7.C7_FILIAL = '" +xFilial("SC7") +"' AND "
	Else
		cQuery += "CASE SC7.C7_FISCORI WHEN '" +Space(FWSizeFilial()) +"' THEN SC7.C7_FILIAL "
		cQuery += "ELSE SC7.C7_FISCORI END = '" +xFilial("SC7") +"' AND "		
	EndIf
	cQuery += "SC7.C7_CODED = '" +cEdit +"' AND SC7.C7_NUMPR = '" +cNumPro +"' AND SC7.C7_PRODUTO = CO3.CO3_CODPRO AND "
	cQuery += "SC7.C7_RESREM <> 'S' "
Case CO1->CO1_COPC == "F"
	cQuery += "JOIN " +RetSQLName("SC5") + " SC5 ON SC5.D_E_L_E_T_ <> '*' AND SC5.C5_FILIAL = '" +xFilial("SC5") +"' AND "
	cQuery += "SC5.C5_CODED = '" +cEdit +"' AND SC5.C5_NUMPR = '" +cNumPro +"' AND SC5.C5_RESREM <> 'S' "
	
	cQuery += "JOIN " +RetSQLName("SC6") + " SC6 ON SC6.D_E_L_E_T_ <> '*' AND SC6.C6_FILIAL = '" +xFilial("SC6") +"' AND "
	cQuery += "SC6.C6_NUM = SC5.C5_NUM AND SC6.C6_PRODUTO = CO3.CO3_CODPRO "
Case CO1->CO1_COPC == "C"
	cQuery += "JOIN " +RetSQLName("CN9") + " CN9 ON CN9.D_E_L_E_T_ <> '*' AND "
	If CN9->(FieldPos("CN9_FILORI")) == 0
		cQuery += "CN9.CN9_FILIAL = '" +xFilial("CN9") +"' AND "
	Else
		cQuery += "CN9.CN9_FILORI = '" +xFilial("CN9") +"' AND "
	EndIf
	cQuery += "CN9.CN9_CODED = '" +cEdit +"' AND CN9.CN9_NUMPR = '" +cNumPro +"' AND "
	cQuery += "CN9.CN9_REVATU = '" +Space(TamSX3("CN9_REVATU")[1]) +"' AND CN9.CN9_RESREM <> 'S' "
	
	cQuery += "JOIN " +RetSQLName("CNB") + " CNB ON CNB.D_E_L_E_T_ <> '*' AND "
	If CNB->(FieldPos("CNB_FILORI")) == 0
		cQuery += "CNB.CNB_FILIAL = '" +xFilial("CNB") +"' AND "
	Else
		cQuery += "CNB.CNB_FILORI = '" +xFilial("CNB") +"' AND "
	EndIf
	cQuery += "CNB.CNB_CONTRA = CN9.CN9_NUMERO AND CNB.CNB_REVISA = CN9.CN9_REVISA AND CNB.CNB_PRODUT = CO3.CO3_CODPRO "
EndCase

cQuery += "WHERE CO3.D_E_L_E_T_ <> '*' AND CO3.CO3_FILIAL = '" +xFilial("CO3") +"' AND "
cQuery += "CO3.CO3_CODEDT = '" +cEdit +"' AND CO3.CO3_NUMPRO = '" +cNumPro +"' AND "
cQuery += "CO3.CO3_CLASS = 'X' AND CO3.CO3_CLAANT = ' ' "
cQuery += "GROUP BY CO3.R_E_C_N_O_ "

Do Case
Case CO1->CO1_COPC == "P"
	cQuery += "HAVING SUM(SC7.C7_QUANT - SC7.C7_QUJE) > 0"
Case CO1->CO1_COPC == "F"
	cQuery += "HAVING SUM(SC6.C6_QTDVEN - SC6.C6_QTDENT) > 0"
Case CO1->CO1_COPC == "C"
	cQuery += "HAVING SUM(CNB.CNB_SLDREC) > 0"
EndCase

cQuery := ChangeQuery(cQuery) 
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery),"CO3TMP", .T., .F. )
If Empty(CO3TMP->CO3RECNO)
	Help(" ",1,"GCP05NOFO")// "Não existe participante disponivel"
  	lRet := .F.
EndIf
CO3TMP->(dbCloseArea())

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA05Rem   ºAutor  ³ Vinicius Parreira     º Data ³  17/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Inicia processo de Remanescente                                 º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GCPA05Rem(cAlias,nRecNo,nOpc,lRemanescente,aGanhadores)

Local aGrvCO1  := {}
Local aGrvCO7  := {}
Local cCO7Acao := ""
Local cMotivo  := Space(200)
Local aRet     := {}
Local aParam   := {}
Local lOk      := .F.  
Local lRet  
Local nX                
Local nY
Local bCampo 	:= {|nField| FieldName(nField)}
	       
	//-- array com o retorno do parambox
	AAdd(aRet,1)
	//-- array com a configuracao do parambox
	AAdd(aParam,{3,STR0178,aRet[1],{STR0179,STR0180},100,,.F.}) //
	
	//-- chamada da funcao parambox()
	lOk := ParamBox(aParam,"",@aRet,,,.T.,100,3)//"Motivo do Cancelamento"
	
	If !lOk
		Help("",1,"GCP05RCAN") //"Processo de Remanescente cancelado."
		Return
	Elseif aRet[1]==2    
		GCPA02Enc()
		Return
	Endif

	if ! GCPA02Scm(cAlias,nRecNo,nOpc)
		Help("",1,"GCP05RCAN") //"Processo de Remanescente cancelado."
		Return
	EndIf
		
	CO1->(dbSetOrder(1)) //CO1_FILIAL+CO1_CODEDT+CO1_NUMPRO
	lGrava :=!(CO1->(dbSeek(xFilial("CO1")+CO1->(CO1_CODEDT+CO1_NUMPRO))))
	RecLock("CO1",lGrava)
	For nX := 1 to CO1->(FCount())
		If "FILIAL" $ CO1->(FieldName(nX))
			CO1->(FieldPut(nX,xFilial("CO1")))
		Else
			CO1->(FieldPut(nX,CO1->&(Eval(bCampo,nX) )))
		EndIf
	Next nX
	//Inicia o andamento por passo especifico.
	If (CO1->CO1_MODALI == "DL" .Or.  CO1->CO1_MODALI == "IN") .AND. AllTRim(CO1->CO1_TIPO) $ "DE"
		CO1->CO1_PASSO := "29"
	ElseIf (CO1->CO1_MODALI == "DL" .Or. CO1->CO1_MODALI == "IN") .AND. AllTRim(CO1->CO1_TIPO) $ "DI/AA"
		CO1->CO1_PASSO := "31"  
	Elseif CO1->CO1_MODALI == "DL" .AND. AllTRim(CO1->CO1_TIPO) $ "DV"
		CO1->CO1_PASSO := "62"	
	Else
		CO1->CO1_PASSO := ""
	EndIf
	//Inicia campos do Edital
	CO1->CO1_ETAPA  := "ED"
	CO1->CO1_REMAN := .T.
	cDeserta := STR0086 //"ELABORACAO DO EDITAL"
	CO1->CO1_DTPUBL := CTOD("//")
	CO1->CO1_COMISS	:= "N"
	CO1->CO1_DTCOMI := CTOD("//")
	CO1->CO1_RUBRIC := "N"
	CO1->CO1_DTRUBR := CTOD("//")
	CO1->CO1_DTAPRO := CTOD("//")
 	CO1->CO1_VALREQ := "N"
	CO1->CO1_DVLREQ := CTOD("//")
	CO1->CO1_DTADJU := CTOD("//")
	CO1->CO1_DTRATI := CTOD("//")
	CO1->CO1_DTAPRO := CTOD("//")
	CO1->CO1_COM 	:= "N"
	CO1->CO1_DTCOM  := CTOD("//")
	CO1->CO1_TEC 	:= "N"
	CO1->CO1_DTTEC  := CTOD("//")
	CO1->CO1_ENV 	:= "N"
	CO1->CO1_DTENV  := CTOD("//")
	MsUnlock()

	CO3->(dbSetOrder(1))
	CO3->(dbSeek(xFilial("CO3")+CO1->(CO1_CODEDT+CO1_NUMPRO)))
	While !CO3->(EOF()) .And. CO3->(CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO) == xFilial("CO3")+CO1->(CO1_CODEDT+CO1_NUMPRO)
		RecLock("CO3",.F.)
		CO3->CO3_CLASS := If(CO3->CO3_CLAANT == '1',"","X")
		CO3->(MsUnLocK())
		
		CO3->(dbSkip())
	End

	cCO7Acao := STR0016 + CO1->CO1_PASSO + chr(13)+chr(10)//"Passo: "
	cCO7Acao += STR0086 + chr(13)+chr(10)//"ELABORACAO DO EDITAL"
	
	aGrvCO1 := {	{"CO1_ETAPA" , "ED"      }}  // processo encerrado
	aGrvCO7 := {	{"CO7_CODEDT", CO1->CO1_CODEDT},;
					{"CO7_NUMPRO", CO1->CO1_NUMPRO},;
					{"CO7_DTMOV" , dDataBase},;
					{"CO7_HRMOV" , Time()},;
					{"CO7_CODUSU", Upper(Alltrim(Substr(cUsuario,7,15)))},;
					{"CO7_MOVATU", CO1->CO1_ETAPA},;
					{"CO7_DESATU", Tabela("LE",CO1->CO1_ETAPA,.F.)},;
					{"CO7_ACAO"  , cCO7Acao },;
					{"CO7_PASATU", CO1->CO1_PASSO}}
					
	GCPA006(aGrvCO7, aGrvCO1)                               

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GCPA05SRP ºAutor  ³  Eduardo Dias      º Data ³  10/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prorrogacao de Edital de Sistema de Registro de Preço      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCPA05SRP()

GCPA005()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP05AjSX6 
Cria parametros usados nas revisoes automaticas quando efetuado o processo remanescente dos contratos

@author Alex Egydio
@since 06/05/2013
@version P11.80
/*/
//-------------------------------------------------------------------
Function GCP05AjSX6()
DbSelectArea("SX6")
DbSetOrder(1)
If	SX6->( ! DbSeek(xFilial("SX6")+"MV_REMADT") )
	RecLock("SX6",.T.)
	SX6->X6_FIL     :=  xFilial("SX6")
	SX6->X6_VAR     := "MV_REMADT"
	SX6->X6_TIPO    := "C"
	SX6->X6_CONTEUD := " "
	SX6->X6_CONTSPA := " "
	SX6->X6_CONTENG := " "
	SX6->X6_PROPRI  := "S"
	SX6->X6_PYME    := "N"
	SX6->X6_DESCRIC := "Codigo do tipo de revisao de aditivo de contrato "
	SX6->X6_DSCSPA  := "Codigo do tipo de revisao de aditivo de contrato "
	SX6->X6_DSCENG  := "Codigo do tipo de revisao de aditivo de contrato "
	SX6->X6_DESC1   := "quando revisado pelo processo remanescente SIGAGCP"
	SX6->X6_DSCSPA1 := "quando revisado pelo processo remanescente SIGAGCP"
	SX6->X6_DSCENG1 := "quando revisado pelo processo remanescente SIGAGCP"
	SX6->X6_DESC2   := ""
	SX6->X6_DSCSPA2 := ""
	SX6->X6_DSCENG2 := ""
	MsUnlock()
EndIf

If	SX6->( ! DbSeek(xFilial("SX6")+"MV_REMFOR") )
	RecLock("SX6",.T.)
	SX6->X6_FIL     :=  xFilial("SX6")
	SX6->X6_VAR     := "MV_REMFOR"
	SX6->X6_TIPO    := "C"
	SX6->X6_CONTEUD := " "
	SX6->X6_CONTSPA := " "
	SX6->X6_CONTENG := " "
	SX6->X6_PROPRI  := "S"
	SX6->X6_PYME    := "N"
	SX6->X6_DESCRIC := "Codigo do tipo de revisao de troca do fornecedor"
	SX6->X6_DSCSPA  := "Codigo do tipo de revisao de troca do fornecedor"
	SX6->X6_DSCENG  := "Codigo do tipo de revisao de troca do fornecedor"
	SX6->X6_DESC1   := "quando revisado pelo processo remanescente SIGAGCP"
	SX6->X6_DSCSPA1 := "quando revisado pelo processo remanescente SIGAGCP"
	SX6->X6_DSCENG1 := "quando revisado pelo processo remanescente SIGAGCP"
	SX6->X6_DESC2   := ""
	SX6->X6_DSCSPA2 := ""
	SX6->X6_DSCENG2 := ""
	MsUnlock()
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP05RestSC 
Restaura SCs vinculadas a itens revogados do Edital, ao finalizar licitação

@author Jose Delmondes
@since 28/05/2014
@version P11.80
/*/
//-------------------------------------------------------------------
Function GCP05RestSC()
Local lPrjCni := FindFunction("ValidaCNI") .And. ValidaCNI() 
Local cFilCO2 := xFilial("CO2")
Local cFilSC1 := xFilial("SC1")
Local aArea	:= GetArea()
Local aAreaCO2:= CO2->(GetArea())

dbSelectArea("SC1")
dbSetOrder(8)
dbSelectArea("CO2")
dbSetOrder(1)

If CO2->(dbSeek(cFilCO2+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
	While CO2->CO2_CODEDT == CO1->CO1_CODEDT .And. CO2->CO2_NUMPRO == CO1->CO1_NUMPRO
		If CO2->CO2_FRACAS == "S"
			While SC1->(dbSeek(cFilSC1+CO1->CO1_CODEDT+CO1->CO1_NUMPRO+CO2->CO2_CODPRO))
				RecLock("SC1",.F.)
				SC1->C1_CODED:= ''
				SC1->C1_NUMPR:= ''
				SC1->C1_MODAL:= ''
				SC1->C1_TPMOD:= ''
				SC1->C1_COTACAO	:= ''
				SC1->(MsUnLock()) 
				
				If lPrjCni
					RSTSCLOG("EDT",2,/*cUser*/)
				EndIf
			End			
		EndIf
		CO2->(dbSkip())
	End
EndIf

RestArea(aAreaCO2)
RestArea(aArea)

Return

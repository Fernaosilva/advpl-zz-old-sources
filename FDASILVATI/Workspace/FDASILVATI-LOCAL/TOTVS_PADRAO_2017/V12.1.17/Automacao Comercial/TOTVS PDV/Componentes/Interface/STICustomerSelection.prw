#Include 'Protheus.ch'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWEVENTVIEWCONSTS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "POSCSS.CH"
#INCLUDE "STPOS.CH"
#INCLUDE "STICUSTOMERSELECTION.CH"

Static aRecno 		:= {}
Static oGetSearch	:= Nil	// TGet Cancelamento de Item

//-------------------------------------------------------------------
/*{Protheus.doc} STICustomerSelection
Funcao responsavel por chamar a troca do painel atual pelo painel de selecao de clientes.

@author Vendas CRM
@since 26/04/2013
@version 11.80

*/
//-------------------------------------------------------------------

Function STICustomerSelection()
Local oTotal  		:= STFGetTot() 					// Recebe o Objeto totalizador
Local nTotalVend	:= oTotal:GetValue("L1_VLRTOT") // Valor total da venda

If nTotalVend > 0
	STFMessage(ProcName(),"STOP",STR0005)       // "Não será possivel alterar o cliente pois a venda já foi iniciada."
	STFShowMessage(ProcName())
Else
	STIChangeCssBtn('oBtnClient')
	STIExchangePanel( { || STIPanCustomerSelection() } )
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} STIPanCustomerSelection
Funcao responsavel pela criacao do Painel de selecao de clientes.

@author Vendas CRM
@since 26/04/2013
@version 11.80
@return oMainPanel - Objeto contendo o painel principal de selecao de clientes.
*/
//-------------------------------------------------------------------

Function STIPanCustomerSelection()
Local oPanItCancel		:= Nil 							// Painel Cancelamento de Venda
Local oPanBtnSale  		:= Nil							// Painel de Botões da Venda
Local oPanelMVC  		:= STIGetPanel()				// Objeto do Panel onde a interface de selecao de clientes sera criada
Local oMainPanel 		:= TPanel():New(00,00,"",oPanelMVC,,,,,,oPanelMVC:nWidth/2,(oPanelMVC:nHeight)/2) // Painel de Get de Consulta

Local oLblCab			:= Nil							// Objeto do label "Seleção de Cliente"

/*/
	Get Combo de Busca
/*/
Local oLblList			:= Nil
Local oGetList			:= Nil							// TComboBox Escolha do campo a ser utilizado na busca
Local cGetList			:= ""							// Variável do Get


Local oLblCPFList		:= Nil							// Label do ComboBox
Local oGetCPFList		:= Nil							// TComboBox Escolha do campo a ser utilizado na busca
Local cGetCPFList		:= ""							// Variável do Get

/*/
	Get de Busca
/*/
Local oLblSearch		:= Nil							// Label do ComboBox
Local cGetCustomer		:= Space(40)					// Variável do Get
Local nGetVerPerc		:= oMainPanel:nHeight/2 * 0.1	// Percentual da Posição Vertical do Get
Local nGetHorPerc		:= oMainPanel:nWidth/2 * 0.5	// Percentual da Posição Horizontal do Get
Local nGetHeiPerc		:= 0.03							// Percentual de Altura do Get

/*/
	Botão "Selecionar Cliente"
/*/
Local oButton			:= Nil							// Botao "Selecionar Cliente"
Local nBtnWidPerc		:= 0.25			   				// Percentual de Largura do Botão "Selecionar Cliente"
Local nBtnHeiPerc		:= 0.08			  		 		// Percentual de Altura do Botão "Selecionar Cliente"
Local nBtnVerPerc		:= 0.8			   				// Percentual da Posição Vertical do Botão "Selecionar Cliente"
Local nBtnHorPerc		:= 0.65			 		  		// Percentual da Posição Horizontal do Botão "Selecionar Cliente"
Local lBusca			:= .F.								//Variavel de Habilitacao de Busca
/*
	Posicoes do oCustomerPanel
*/
Local nCustPanHor		:= 15						// Posicao horizontal de oCustomerPanel
Local nCustPanVer		:= oMainPanel:nHeight/2 * 0.3	// Posicao vertical de oCustomerPanel

Local oListFont 		:= TFont():New("Courier New") 	// Fonte utilizada no listbox
Local oCustomerPanel	:= Nil 							// Objeto do panel onde será criado o Browse com as informacoes do cliente.

Local bConfirm			:= { || iIf(!FindFunction("STWValCustomer") .Or. STWValCustomer(oGetList,aRecno), IIF(lBusca, STIFilCustomerData(oGetList),Nil) ,Nil)}
Local oButPesq			:= Nil 					//Botao pesquisar 
Local oButCan				:= Nil 					//Botao cancelar 
Local lMobile 			:= STFGetCfg("lMobile", .F.)		//Smart Client Mobile
Local bFind             := { || IIF( !STIAddFilter( cGetCustomer , oGetList , @lBusca , lFindAll ),oGetSearch:SetFocus(),Iif(oGetList:Len() > 1,oGetList:SetFocus(),oButton:SetFocus()))} //Bloco de codigo pesquisar

/*/
	Objetos
/*/

oLblCab:= TSay():New(POSVERT_CAB,POSHOR_1,{||STR0001},oMainPanel,,,,,,.T.,,,,)       // Seleção de Cliente
oLblCab:SetCSS( POSCSS (GetClassName(oLblCab), CSS_BREADCUMB )) 

oLblSearch := TSay():New(POSVERT_LABEL1,POSHOR_1, {|| STR0006 }, oMainPanel,,,,,,.T.)  // "Pesquisar Cliente:  Código / Nome / Loja / CPF/CNPJ"

oGetSearch:= TGet():New(POSVERT_GET1,POSHOR_1,{|u| If(PCount()>0,(lBusca := .F., cGetCustomer:=u),cGetCustomer)},;
						oMainPanel,120 ,ALTURAGET,"@!",,,,,,,.T.,,,,,,,,,,"cGetCustomer")
						
//Botao pesquisar para versao mobile
If ValType(lMobile) == "L" .AND. lMobile
	oButPesq	:= TButton():New(	POSVERT_GET1,POSHOR_1+130,"",oMainPanel,, ;
									20,20,,,,.T.,,,,{||.T.})
	oButPesq:SetCSS( POSCSS (GetClassName(oButPesq), CSS_BTN_LUPA )) 
Else

	oGetSearch:bLostFocus := bFind
	
EndIf							
						
oGetSearch:SetCSS( POSCSS (GetClassName(oGetSearch), CSS_GET_NORMAL )) 
oGetSearch:bLostFocus := { || IIF( !lBusca .AND. !STIAddFilter(cGetCustomer,oGetList, @lBusca),oGetSearch:SetFocus(),Nil)}
oLblSearch:SetCSS( POSCSS (GetClassName(oLblSearch), CSS_LABEL_FOCAL )) 

oLblList := TSay():New(POSVERT_LABEL2,POSHOR_1, {||STR0007}, oMainPanel,,,,,,.T.)       // Nome / Código / Loja / CPF/CNPJ
oLblList:SetCSS( POSCSS (GetClassName(oLblList), CSS_LABEL_FOCAL )) 

oGetList := TListBox():Create(oMainPanel, POSVERT_GET2, POSHOR_1, {|u| If(PCount()>0,cGetList:=u,cGetList)}, , LARG_LIST_CONSULT , ALT_LIST_CONSULT,,,,,.T.,,bConfirm,oListFont)
oGetList:SetCSS( POSCSS (GetClassName(oGetList), CSS_LISTBOX )) 

oButton	:= TButton():New(	POSVERT_BTNFOCAL,POSHOR_BTNFOCAL,STR0004,oMainPanel,bConfirm, ;   // Selecionar Cliente
							LARGBTN,ALTURABTN,,,,.T.)

oButCan	:= TButton():New(	POSVERT_BTNFOCAL,POSHOR_1,STR0022,oMainPanel,{|| STIRegItemInterface() }, ;  //"Cancelar"
							LARGBTN,ALTURABTN,,,,.T.,,,,{||.T.})
oButCan:SetCSS( POSCSS (GetClassName(oButCan), CSS_BTN_NORMAL )) 							


oButton:SetCSS( POSCSS (GetClassName(oButton), CSS_BTN_FOCAL ))  

oGetSearch:SetFocus()

If GetFocus() <> oGetSearch:HWND
    oGetSearch:SetFocus()
Endif 

Return oMainPanel

//-------------------------------------------------------------------
/*{Protheus.doc} STIAddFilter
Responsavel pela criaçao do filtro que sera passado ao Browse, com base nas informacoes digitadas pelo cliente.

@param cGetCustomer   - String digitada pelo usuario utilizada para pesquisar o cliente.
@param cGetList      - Campo que será utilizado para pesquisa.
@param aFieldsSearch  - Array contendo os titulos e IDs dos campos utilizados para pesquisa.
@param oProductPanel - Panel do Owner do Browse que sera criado pela STICreateBrowse.
@author Vendas CRM
@since 26/04/2013
@version 11.80
*/
//-------------------------------------------------------------------

Static Function STIAddFilter(cGetCustomer,oGetList, lBusca)
Local aArea			:= GetArea()
Local nSec1, nSec2
Local nCont			:= 0
Local aInfoItem 	:= {}
Local lMinGetSize	:= .F.
Local aCustomers	:= {}
Local nLimit		:= SuperGetMV("MV_LJQTDPL",,20)  //Quantidade limite de pesquisa de cliente TOTVS PDV
Local cFilter 		:= "" 	// Filtro que será utilizado para pesquisar o cliente desejado.
Local lRet			:= .T.
Local aRetCli		:= {} //Retorno da consulta de cliente por CGC
Local lLike 		:= .T.
Local nLenA1Cod 	:= TamSx3("A1_COD")[1]
Local cGetCustBKP 	:= ""
Local cMsgAlert 	:= ""
Local lBuscaLocal 	:= .T.
Local lPesqRetag	:= SuperGetMV("MV_LJPESPC",,.F.) .And. FindFunction('STBGetCust') //Pesquisa cliente direto no Banco de Dados da Retaguarda (Melhoria de Performance)
Local lPesqAtuRet := SuperGetMV("MV_LJPEATU",,0) > 0 //Pesquisa e atualiza de acordo com a retaguarda
Local lFindOnlyRet := SuperGetMV("MV_LJPEATU",,0) == 2 //Pesquisa somente na retaguara, local desabilitado padrao false
Local cKeySeek 		:= ""

STFMessage(ProcName(),"STOP",STR0020) //"Pesquisando cliente. Aguarde..."
STFShowMessage(ProcName())

CursorWait()

cGetCustBKP  := cGetCustomer
cGetCustomer := AllTrim(cGetCustomer)

//Se existir Asterisco na informacao digitada, busca pelo conceito "LIKE"
If lPesqRetag
	If "*" $ cGetCustomer
		lLike := .T.
		cGetCustomer := Replace(cGetCustomer,"*","") //Retira o Asterisco
	Else
		lLike := .F.
	EndIf
EndIf

lMinGetSize	 := Len(cGetCustomer) >= 3

If !lMinGetSize
	If SubStr(cGetCustomer,1,1) $ "0123456789" //Se o primeiro digito começar com número (Codigo/CPF/CNPJ), então permite digitar menos que 3 caracteres para fazer a busca
		lMinGetSize := .T.
	EndIf
EndIf

nSec1 := Seconds()
aRecno := {}

//Pesquisa e atualiza direto da retaguarda
If lPesqAtuRet
	lPesqRetag	:= .T.
	lLike 		:= .T. //sempre considera Like
EndIf

If !Empty(cGetCustomer)
	If lMinGetSize
		DbSelectArea("SA1")

		If !(SubStr(cGetCustomer,1,1) $ "0123456789") .OR. lPesqAtuRet
			
			//Tenta encontrar pelo Nome do Cliente
			If lLike
				
				If lPesqRetag
					
					CursorArrow()
					STFMessage(ProcName(),"STOP",STR0021) //"Pesquisando cliente no Servidor. Aguarde..."
					STFShowMessage(ProcName())
					CursorWait()
					
					lBuscaLocal := .F.
					
					//Performance - Faz a busca na base da retaguarda, pois o LIKE no banco da Retaguarda, a consulta é mais rápida.
					aRetCli := STBGetCust(xFilial("SA1"),cGetCustBKP,nLimit)
					If ValType(aRetCli) != "A" 
						lBuscaLocal := !lFindOnlyRet
						LjGrvLog( "Cliente", "Não conseguiu Pesquisar na retaguarda " )	
					ElseIf Len(aRetCli) > 0
						SA1->(DbSetOrder(1))
						
						For nCont:=1 To Len(aRetCli)
						
							If nCont == nLimit
								Exit
							EndIf
																			
							If !lPesqAtuRet
								//Somente Pesquisa sem atualizacao de base							
								If SA1->( DbSeek(xFilial("SA1")+aRetCli[nCont][1]+aRetCli[nCont][2]))
									aAdd(aRecno,SA1->(Recno()))
									aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
								EndIf							
							Else

								If SA1->( DbSeek(xFilial("SA1")+aRetCli[nCont][1]+aRetCli[nCont][2]) )
									//Atualiza algumas informacoes importantes do cliente.	
									If Len(aRetCli[nCont]) >= 4 .AND. aRetCli[nCont][4] <> SA1->A1_MSBLQL 
										LjGrvLog( "Cliente",  "Atualiza campo de bloqueio" )											
										STFSaveTab( "SA1" , {{"A1_MSBLQL", AllTrim( aRetCli[nCont][4] ) }} )
									EndIf
								Else
									//Inclui Cliente no PDV
									LjGrvLog( "Cliente",  "Cliente não encontrado no PDV sera incluído. " + aRetCli[nCont][1] + aRetCli[nCont][2] )
									STBFindClient( aRetCli[nCont][1] + aRetCli[nCont][2] , 2 , .F. , "TX" ) 									
								EndIf
								
								//Apos inclusao/alteracao valida novamente
								If SA1->( DbSeek(xFilial("SA1")+aRetCli[nCont][1]+aRetCli[nCont][2]))
									aAdd(aRecno,SA1->(Recno()))
									aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
								EndIf	
								
							EndIf
								
						Next nCont
						nCont := 0
					EndIf
				
				EndIf
				
				If lFindOnlyRet
					//Somente na retaguarda
					LjGrvLog( "Cliente", STR0023 + " MV_LJPEATU = 2" )	
					STFMessage(ProcName(),"STOP",STR0023 + " MV_LJPEATU = 2") //"Pesquisa somente na retaguarda habilitada verifique" "MV_LJPEATU = 2"
					STFShowMessage(ProcName())
				ElseIf lBuscaLocal 

					LjGrvLog( "Cliente","Pesquisa local" )	
					CursorArrow()
					STFCleanInterfaceMessage()
					STFMessage(ProcName(),"STOP",STR0020) //"Pesquisando cliente. Aguarde..."
					STFShowMessage(ProcName())
					CursorWait()
					
					cFilter 	:= "'" + cGetCustomer + "' $ AllTrim(SA1->A1_NOME) .AND. (SA1->A1_MSBLQL <> '1')"
		
					SA1->(DbSetOrder())
					If SA1->(!EOF())
						SA1->(DbGoTo(SA1->(LastRec())+1))
					EndIf
					SA1->(DbSetFilter({ || &cFilter }, cFilter))
					SA1->(DbSkip(-1))
		
					While SA1->(!BOF())
		
						nCont++
						aAdd(aRecno,SA1->(Recno()))
						aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
						If nCont == nLimit
							Exit
						EndIf
						SA1->(DbSkip(-1))
					EndDo
					SA1->(DbClearFilter())
					
				EndIf
			
			Else
				
				SA1->(DbSetOrder(2)) //A1_FILIAL + A1_NOME + A1_LOJA
				SA1->(DbSeek(xFilial("SA1")+cGetCustomer))
				While SA1->(!EOF()) .AND. SA1->A1_FILIAL+SubStr(SA1->A1_NOME,1,Len(cGetCustomer)) == xFilial("SA1")+cGetCustomer .AND. (SA1->A1_MSBLQL <> '1')
					nCont++
					aAdd(aRecno,SA1->(Recno()))
					aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
					If nCont == nLimit
						Exit
					EndIf
					SA1->(DbSkip())
				EndDo
				
			EndIf
			
			//1º.) Tenta encontrar pelo CPF/CNPJ
			If Len(aCustomers) == 0 .And. Len(cGetCustomer) >= 11
				SA1->(DbSetOrder(3))
				If DbSeek(xFilial("SA1")+cGetCustomer)
					If SA1->A1_MSBLQL <> '1'
						aAdd(aRecno,SA1->(Recno()))
						aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
					EndIf
				EndIf
			EndIf	
			
			//2º.) Tenta encontrar pelo Código de Cliente
			If Len(aCustomers) == 0 .And. Len(cGetCustomer) <= nLenA1Cod 
				SA1->(DbSetOrder(1))
				cKeySeek := xFilial("SA1")+PadR(cGetCustomer,nLenA1Cod)
				If SA1->( DbSeek(cKeySeek) )
					If SA1->A1_MSBLQL <> '1'
						aAdd(aRecno,SA1->(Recno()))
						aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
					EndIf
				EndIf
				
				If Len(aCustomers) == 0
					cKeySeek := xFilial("SA1")+PadL(cGetCustomer,nLenA1Cod,"0")
					If SA1->( DbSeek(cKeySeek) ) //Tenta Buscar com Zeros a esquerda
						If SA1->A1_MSBLQL <> '1'
							aAdd(aRecno,SA1->(Recno()))
							aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
						EndIf
					EndIf
				EndIf
				
				If Len(aCustomers) > 0 //Faz o LOOP para verificar se tem o mesmo codigo de cliente em mais de uma LOJA (A1_LOJA)
					SA1->(DbSkip())
					While SA1->(!EOF()) .And. SA1->A1_FILIAL+SA1->A1_COD == cKeySeek .And. (SA1->A1_MSBLQL <> '1')
						nCont++
						aAdd(aRecno,SA1->(Recno()))
						aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
						If nCont == nLimit
							Exit
						EndIf
						SA1->(DbSkip())
					EndDo
				EndIf
				
			EndIf
			
		Else
			
			//1º.) Tenta encontrar pelo CPF/CNPJ
			If Len(cGetCustomer) >= 11
				SA1->(DbSetOrder(3))
				If DbSeek(xFilial("SA1")+cGetCustomer)
					While SA1->A1_FILIAL + SA1->A1_CGC = xFilial("SA1") + cGetCustomer .And. (SA1->A1_MSBLQL <> '1')
						aAdd(aRecno,SA1->(Recno()))
					   aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
						SA1->(DbSkip())
					End
				EndIf
			EndIf		
			
			//2º.) Tenta encontrar pelo Código de Cliente
			If Len(aCustomers) == 0 .And. Len(cGetCustomer) <= nLenA1Cod
				SA1->(DbSetOrder(1))
				cKeySeek := xFilial("SA1")+PadR(cGetCustomer,nLenA1Cod)
				If SA1->( DbSeek(cKeySeek) )
					If SA1->A1_MSBLQL <> '1'
						aAdd(aRecno,SA1->(Recno()))
						aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
					EndIf
				EndIf
				
				If Len(aCustomers) == 0
					cKeySeek := xFilial("SA1")+PadL(cGetCustomer,nLenA1Cod,"0")
					If SA1->( DbSeek(cKeySeek) ) //Tenta Buscar com Zeros a esquerda
						If SA1->A1_MSBLQL <> '1'
							aAdd(aRecno,SA1->(Recno()))
							aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
						EndIf
					EndIf
				EndIf
				
				If Len(aCustomers) > 0 //Faz o LOOP para verificar se tem o mesmo codigo de cliente em mais de uma LOJA (A1_LOJA)
					SA1->(DbSkip())
					While SA1->(!EOF()) .And. SA1->A1_FILIAL+SA1->A1_COD == cKeySeek .And. (SA1->A1_MSBLQL <> '1')
						nCont++
						aAdd(aRecno,SA1->(Recno()))
						aAdd(aCustomers,AllTrim(SA1->A1_NOME)+" / "+AllTrim(SA1->A1_COD)+" / "+AllTrim(SA1->A1_LOJA)+" / "+AllTrim(SA1->A1_CGC))
						If nCont == nLimit
							Exit
						EndIf
						SA1->(DbSkip())
					EndDo
				EndIf
				
			EndIf
			
			
			
		EndIf
	Else
		lRet := .F.
		cMsgAlert := STR0008 // "É necessário digitar pelo menos 3 caracteres."
	EndIf
EndIf


nSec2 := Seconds()-nSec1

Conout("-------------------------")
ConOut(Str(nSec2))
LjGrvLog( "Cliente",  "Tempo Pesquisa: " + AllTrim(Str(nSec2)) )	
Conout("-------------------------")

oGetList:SetArray(aCustomers)

If lMinGetSize
	If Len(aCustomers) > 0
		lBusca := .T.
		oGetList:GoTop()
	ElseIf FindFunction('STBFindClient') .AND. SubStr(cGetCustomer,1,1) $ "0123456789" //validação para aceitar apenas CPF ou CNPJ
	
		STFMessage(ProcName(),"YESNO",STR0018) //Cliente não encontrado na base local. Deseja realizar a busca no servidor?
		   
		If STFShowMessage(ProcName())
			aRetCli := STBFindClient(cGetCustomer,,,"TX") //Faz a busca do cliente pelo CGC
			If Len(aRetCli[1]) > 0
				oGetList:SetArray(aRetCli[1])// NOME / COD / LOJA / CGC
				aRecno := aRetCli[2] //Recno da busca
				aCustomers := aRetCli[1]
				lBusca := .T.
				oGetList:GoTop()
			EndIf
		EndIf	
	Else
		cMsgAlert := STR0019 // Usuário não encontrado. Tente buscar pelo CPF/CNPJ.
	EndIf

	If Len(aCustomers) == 0
		cMsgAlert := STR0009 // Nenhum cliente encontrado.
		lRet := .F.
		oGetList:SetFocus()
	Else
		If Len(aCustomers) == nLimit
			cMsgAlert := STR0010+' '+AllTrim(Str(Len(aCustomers)))+' '+STR0011 // "O resultado foi limitado a "..." clientes. Refine sua busca se for necessário."
		ElseIf Len(aCustomers) == 1
			cMsgAlert := STR0012 // "1 cliente foi encontrado."
		Else
			cMsgAlert := STR0013+' '+AllTrim(Str(Len(aCustomers)))+' '+STR0014 // "Foram encontrados " ... " clientes."
		EndIf

		oGetList:SetFocus()
	EndIf
EndIf

RestArea(aArea)

STFCleanInterfaceMessage()

If !Empty(cMsgAlert)
	STFMessage(ProcName(),"STOP",cMsgAlert) //Exibe mensagem de alerta ao usuário
	STFShowMessage(ProcName())
EndIf


CursorArrow()

Return lRet

//-------------------------------------------------------------------
/* {Protheus.doc} STIFilCustomerData
Funcao responsavel por setar os dados do cliente selecionado na tabela SL1, além de carregar um model com as informações do cliente

@author leandro.dourado
@since 26/04/2013
@version 11.80
*/
//-------------------------------------------------------------------

Function STIFilCustomerData(oGetList)

Local oModelCli := Nil			// Model do cliente selecionado
Local nPos		:= oGetList:GetPos()
Local nRecno	:= IIF(Len(aRecno) > 0, aRecno[nPos], 0)
Local cCNPJ := ""		//Cnpj do cliente
Local cNome := ""		//Nome do cliente
Local cEnd  := ""		//Endereco do cliente
Local lEmitNfce		:= Iif(FindFunction("LjEmitNFCe"), LjEmitNFCe(), .F.) // Sinaliza se utiliza NFC-e
Local nCallCPF		:= SuperGetMV("MV_LJDCCLI",,0)	//O momento onde será mostrado o CPF na tela
Local lUtilizaCPF	:= .F.	//Faz a pergunta se utiliza CPF caso não for NFC-e

If nPos > 0 .AND. nPos <= Len(aRecno)
	nRecno	:= aRecno[nPos]
	SA1->(DbGoTo(nRecno))

	oModelCli := STWCustomerSelection(SA1->A1_COD+SA1->A1_LOJA)
	STDSPBasket("SL1","L1_CLIENTE"	,oModelCli:GetValue("SA1MASTER","A1_COD"))
	STDSPBasket("SL1","L1_LOJA"		,oModelCli:GetValue("SA1MASTER","A1_LOJA"))
	STDSPBasket("SL1","L1_TIPOCLI"	,oModelCli:GetValue("SA1MASTER","A1_TIPO"))
		
	cCNPJ := oModelCli:GetValue("SA1MASTER","A1_CGC")
	cNome := oModelCli:GetValue("SA1MASTER","A1_NOME")
	cEnd  := oModelCli:GetValue("SA1MASTER","A1_END")
	
	If ExistFunc("STISCnpjRec")
		STISCnpjRec( cCNPJ ) //Seta o Cpf/CNPJ do cliente para ser utilizado no Panel de Recebimento de Titulo
		
		//Responsável por setar codigo do cliente e codigo da loja para o recebimento de titulo
		If ExistFunc("STWSCliLoj")
			STWSCliLoj(oModelCli:GetValue("SA1MASTER","A1_COD"), oModelCli:GetValue("SA1MASTER","A1_LOJA"))
		EndIf
		
	EndIf
	
	STFMessage(ProcName(),"STOP",STR0015)  // "Cliente Selecionado"
	STFShowMessage(ProcName())
	aRecno := {}
	
	If !FindFunction("STIPosGOpc") .Or. !( STIPosGOpc() $ "10|11" )
		If (nCallCPF = 0 .OR. nCallCPF = 1)	//O CPF mostrará antes do lancto. dos itens
			If !Empty(cCNPJ)
				STFMessage("STICLICNPJ", "YESNO", STR0017 ) //"Deseja utilizar o CPF do cliente selecionado para impressão do Comprovante de Venda?"
				lUtilizaCPF := STFShowMessage("STICLICNPJ")
			EndIf
			If !lUtilizaCPF		//Se não utilizar o CPF, limpo também o nome e o endereço
				cCNPJ 	:= ""
				cNome	:= ""
				cEnd	:= ""
			EndIf
			STD7CPFOverReceipt(cCNPJ,cNome,cEnd)		//Armazeno nas variáveis de impressão do Cupom Fiscal
		EndIf
		STDSPBasket("SL1","L1_CGCCLI",cCNPJ)			//Guarda CPF do cliente, permite alterar/limpa na tela padrão de CPF
	EndIf
	
	If FindFunction("STISCnpjRec") .And. ( FindFunction("STIPosGOpc") .And. (STIPosGOpc() == "10" .Or. STIPosGOpc() == "11") )
		If STIPosGOpc() == "10"
			STIPanelReceb('R') //"Recebimento de Titulo"
		ElseIf STIPosGOpc() == "11"
			STIPanelReceb('E') //"Estorno de Titulo"
		EndIf
	Else
		STIRegItemInterface()
	EndIf

Else
	STFMessage(ProcName(),"STOP",STR0016)  // "Nenhum cliente foi selecionado."
	STFShowMessage(ProcName())
	oGetSearch:SetFocus()
EndIf

Return

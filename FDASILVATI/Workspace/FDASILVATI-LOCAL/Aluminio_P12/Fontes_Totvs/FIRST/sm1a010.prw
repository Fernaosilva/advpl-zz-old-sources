#INCLUDE "sm1a010.ch"   
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

#DEFINE NQTD_CSV 55 //Quantidade de campos no CSV
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1A010  ³ Autor ³ Edson / Marcelo       ³ Data ³ 27-12-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Cadastro de Pessoas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1A010()
Local aRotina := menudef()
Private cForceTipo := "P"

Return MBrowse("SA1",STR0003,aRotina)  //"Cadastro de Produtos"

Static Function menudef()
Local aRotina := {}

Aadd(aRotina,{STR0058, "AxPesqui",1})  //"Pesquisar"
Aadd(aRotina,{STR0059, "M1A010AxP",2}) //"Visualizar"
Aadd(aRotina,{STR0039, "M1A010AxP",3}) //"Incluir"   
Aadd(aRotina,{STR0046, "M1A010AxP",4}) //"Alterar"
Aadd(aRotina,{STR0060, "M1A010Exc",5}) //"Excluir"
Aadd(aRotina,{STR0061, "AxPrint",7})   //"Imprimir"
Aadd(aRotina,{STR0030, "M1A010Imp",2}) //"Imp. Contatos"
Aadd(aRotina,{STR0053, "M1A010Txt",3}) //"Importar"
Aadd(aRotina,{STR0113, "M1A010ImpA",2}) //"Imp. Relação Vend. X Reg."
Aadd(aRotina,{STR0126, "SM4C210",2}) //"Impressão de Etiquetas"

Return aRotina


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010AxP ºAutor  ³Daniel Matos        º Data ³  23/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina que chama o AxPrepare para Inclusao e Alteracao.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1A010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010AxP(cAlias,cTitle,nOpcx)
Local aAreaOld   := GetArea()
Local aCposBlock := {}
Local aCpos      := {}
Local nAxPrepare := 0      
Local nXi        := 0
Local nXj        := 0
Local nPosBanco  := 0
Local nPosAgenc  := 0
Local nPosConta  := 0
Local nPosPes    := 0
Local cFunName   := ""
Local oUser      := SmUserUtil():New()
Local cVend      := oUser:GetVend()
Local nRadio     := 1
Local oDlg
Local oRadio

Private aButtons   := {}
Private aHeadCta   := {}
Private aColsCta   := {}
Private cNomArq:="",cNomArq1:="",cNomArq2:=""
Private cFilSA1    := ""
Private cA1Pessoa  := ""
Private cForceTipo := "P"

Aadd(aButtons,{"BudGet",{||IncContas(M->A1_PESSOA,M->A1_NOME)},"Contas"}) 

If IsInCallStack({"SM1A010","SM2A240"})
	Aadd(aButtons,{"MDILERDA",{||SM2M090(cNomArq,cNomArq1,cNomArq2,"F")},"Produto"})
EndIf

If IsInCallStack({"SM2A240"})
	Aadd(aButtons,{"MDILERDA",{||ConPessoa(,"E","SA1")},"Histórico"})
EndIf

If IsInCallStack({"SM2A230", "SM4M400"})
	Aadd(aButtons,{"MDILERDA",{||ConPessoa(,"S","SA1")},"Histórico"})
EndIf

If IsInCallStack({"SM2A230","SM2A240","SM2A250","SM2A260","SM4M400","SM1A010"})
	SA1->( DbClearFilter() )
	
	cFunName := ""
	If IsInCallStack({"SM2A230","SM4M400"})
		cFunName := "SM2A230"
		cForceTipo := "C"
	ElseIf IsInCallStack("SM2A240")
		cFunName := "SM2A240"
		cForceTipo := "F"
	ElseIf IsInCallStack("SM2A250")
		cFunName := "SM2A250"
		cForceTipo := "V"
	ElseIf IsInCallStack("SM2A260")
		cFunName := "SM2A260"
		cForceTipo := "T"
	ElseIf IsInCallStack("SM1A010")
		cFunName := "SM1A010"
	EndIf
	
	aCposBlock := GetFields(cFunName, .T.)

	aCpos      := GetFields(cFunName, .F., nOpcx)		
EndIf

If nOpcx == 3 .Or. nOpcx == 4	//-- Inclui ou Altera
	If nOpcx == 3 .And. GetMV("MV_NUMAUTP", .F., "N") == "S" .And. IsInCallStack("SM1A010")
		DEFINE MSDIALOG oDlg FROM 0,0 TO 140,302 PIXEL
		
		@ 003, 003 GROUP oGroup TO 60, 150 PROMPT STR0145 OF oDlg PIXEL
		@ 012, 015 RADIO oRadio VAR nRadio ITEMS STR0054, STR0055, STR0056, STR0146 OF oGroup SIZE 060, 010 PIXEL
		DEFINE SBUTTON FROM 45,090 TYPE 2 ACTION ( oDlg:End(), cForceTipo := "#") ENABLE OF oDlg
		DEFINE SBUTTON FROM 45,120 TYPE 1 ACTION ( oDlg:End(), cForceTipo := SubStr("CFVT", nRadio, 1)) ENABLE OF oDlg
		
		ACTIVATE MSDIALOG oDlg CENTER
	EndIf 

	If cForceTipo != "#"
		If nOpcx == 3 .And. IsInCallStack("SM2A250") .And. !(oUser:lAdmin .Or. !oUser:IsSellerUsr())
			Help(2,"",STR0127 + AllTrim(Upper(cVend)),) // "O seu usuario ja esta vinculado com o   vendedor: "
		Else		
			nAxPrepare:=AxPrepare(cAlias,cTitle,nOpcx,aCposBlock,aCpos ,aButtons,,'M1A010TOK('+AllTrim(Str(nOpcx))+')',,)
			
			If !Empty(cA1Pessoa)
				Reclock("SA1", .F.)
				SA1->A1_PESSOA := cA1Pessoa
				MsUnlock()
			EndIf
			
			// Atualiza os parâmetros com o último código
			If nOpcx == 3 .And. nAxPrepare == 1
				// Atualiza o parâmetro com o último código de cliente
				If IsInCallStack({"SM2A230","SM4M400"}) // Cliente
					GrvSX6Emp(cEmpAnt,"MV_NUMAUTC",SA1->A1_PESSOA)
				// Atualiza o parâmetro com o último código de fornecedor
				ElseIf IsInCallStack("SM2A240") // Fornecedor
					GrvSX6Emp(cEmpAnt,"MV_NUMAUTF",SA1->A1_PESSOA)
				// Atualiza o parâmetro com o último código de vendedor
				ElseIf IsInCallStack("SM2A250") // Vendedor
					GrvSX6Emp(cEmpAnt,"MV_NUMAUTV",SA1->A1_PESSOA)
				// Atualiza o parâmetro com o último código de transportadora
				ElseIf IsInCallStack("SM2A260")
					GrvSX6Emp(cEmpAnt,"MV_NUMAUTT",SA1->A1_PESSOA)
				EndIf
			EndIf				
		EndIf

		// Excuta a integração de CLIENTES com o Mobilidade(UMov.me) 
		Sm010Integra("SA1", {Recno()}, GetMV("MV_UMOVMAN"))
	EndIf
	
ElseIf nOpcx == 2
	nAxPrepare:=AxPrepare(cAlias,cTitle,2,aCposBlock, aCpos,aButtons,,,,)
EndIf

//Se houver arquivo de trabalho, atualiza tabela SA5, apaga arquivo e índices referentes
If Select("TRB") > 0
	If nAxPrepare > 0 .And. (nOpcx == 3 .Or. nOpcx == 4)	//-- Inclui ou Altera
		M2A090Inc(SA1->A1_PESSOA,"F")	
	EndIf

	dbSelectArea("TRB")
	dbCloseArea()

	Ferase(cNomArq+GetDBExtension())
	Ferase(cNomArq1+OrdBagExt())
	Ferase(cNomArq2+OrdBagExt())
EndIf 
                                                    
If nOpcx == 3 .Or. nOpcx == 4
	If !Empty(aColsCta) 
		nPosBanco	:= aScan(aHeadCta,{|x|Alltrim(x[2])=="AZ_BANCO"})
		nPosAgenc	:= aScan(aHeadCta,{|x|Alltrim(x[2])=="AZ_AGENCIA"})
		nPosConta	:= aScan(aHeadCta,{|x|Alltrim(x[2])=="AZ_CONTA"})
		nPosPes  	:= aScan(aHeadCta,{|x|Alltrim(x[2])=="AZ_PESSOA"})

		dbSelectArea("SAZ")
		dbSetOrder(1)
		
		If Len(aColsCta) == 1 
			dbSetOrder(3)
		Else
			dbSetOrder(1)
		Endif	
	
		For nXi := 1 To Len(aColsCta)           
			If !aColsCta[nXi][Len(aHeadCta)+1] 
	
				If Len(aColsCta) == 1 
					SAZ->(dbSeek(xFilial('SAZ') + aColsCta[nXi][nPosPes]))					
				Else
					SAZ->(dbSeek(xFilial('SAZ')+aColsCta[nXi][nPosBanco]+aColsCta[nXi][nPosAgenc]+aColsCta[nXi][nPosConta] + aColsCta[nXi][nPosPes]))				
	            Endif
	            
				RecLock('SAZ',SAZ->(Eof()))
				
				For nXj := 1 To Len(aHeadCta)
				    If aHeadCta[nXj][2] # 'AZ_FILIAL'
						FieldPut(FieldPos(aHeadCta[nXj][2]),aColsCta[nXi][nXj])			    
					EndIf
				Next
				SAZ->AZ_FILIAL := xFilial('SAZ')
				SAZ->(MsUnlock())
			Else 
				If Len(aColsCta) == 1 
					SAZ->(dbSeek(xFilial('SAZ') + aColsCta[nXi][nPosPes]))					
				Else
					SAZ->(dbSeek(xFilial('SAZ')+aColsCta[nXi][nPosBanco]+aColsCta[nXi][nPosAgenc]+aColsCta[nXi][nPosConta] + aColsCta[nXi][nPosPes]))				
	            Endif

//				SAZ->(dbSeek(xFilial('SAZ')+aColsCta[nXi][nPosBanco]+aColsCta[nXi][nPosAgenc]+aColsCta[nXi][nPosConta] + aColsCta[nXi][nPosPes]))

				If SAZ->(!Eof())        
					RecLock("SAZ",.F.,.T.)
					SAZ->(dbDelete()) 
					SAZ->(MsUnlock()) 	
				EndIf
			EndIf
		Next
	EndIf                      
Endif
	
aHeadCta := {}
aColsCta := {}

If IsInCallStack({"SM2A230","SM2A240","SM2A250","SM2A260"}) .And. !Empty(cFilSA1)
	SA1->(dbSetFilter({|| &cFilSA1 },cFilSA1))
	SA1->(dbGoTop())
EndIf

If IsInCallStack("SM4M400")
	cFilSA1 := "LEFT(A1_PESSOA,1) == 'C' .And. A1_CLIENTE == 'S' .And. (A1_VENDE1 == '" + cVend + "' .Or. A1_VENDE2 == '" + cVend + "' .Or. A1_VENDE3 == '" + cVend + "')"
	SA1->(dbSetFilter({|| &cFilSA1 },cFilSA1))
	SA1->(dbGoTop())
EndIf
RestArea(aAreaOld)


Return Nil



/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A010Exc³ Autor ³ Edson Maricate         ³ Data ³23.01.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de exclusao do cadastro de pessoas.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2A010Exc(ExpC1,ExpC1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpC1 = Titulo da rotina   								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010Exc(cAlias,cTitle,nOpcx)
Local cPessoa	:= SA1->A1_PESSOA    
Local cFilSaz	:= xFilial("SAZ")
Local nRecno  := Recno()
Local lCliente:= (A1_CLIENTE == "S")
Local lUMovMe := (A1_UMOVME == "1") 

If !Empty(SA1->A1_UMOVID)
	SmHelp(2, "Exclusão", "Este cadastro não pode ser excluido, pois possui integração com Mobilidade.", "Altere o cadastro para inativo.")
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	If SmCanDel(.T.,{	{"SC7",3,.T.},;
						{"SC5",3,.T.},;
						{"SF2",2,.T.},;
						{"SE1",2,.T.},;
						{"SE2",2,.T.},;
						{"SE2",2,.T.},;
						{"SA5",1,.T.},;
						{"SF1",2,.T.},;
						{"AB6",2,.T.},;
						{"SA2",1,.T.} },SA1->A1_PESSOA,"SA1")
	
								
		If AxPrepare(cAlias,cTitle,5) > 0
			// Excuta a integração de CLIENTES com o Mobilidade(UMov.me) 
			If lCliente .And. FieldPos("A1_UMOVME") > 0 .And. lUMovMe
				Sm010Integra("SA1", {nRecno}, GetMV("MV_UMOVMAN"))
			EndIf
		
			dbSelectArea("SA2")
			dbSetOrder(1)
			If dbSeek(xFilial("SA2")+cPessoa)
				RecLock("SA2",.F.,.T.)
				dbDelete()
				MsUnlock()
			EndIf    
			
			dbSelectArea("SAZ")
			dbSetOrder(3)
			dbSeek(cFilSaz+cPessoa)
			While SAZ->(!Eof()) .And. cFilSaz == SAZ->AZ_FILIAL .And.SAZ->AZ_PESSOA == cPessoa
				RecLock("SAZ",.F.,.T.)
				SAZ->(dbDelete())
				SAZ->(MsUnlock())
				
				SAZ->(dbSkip())
			EndDo
				
		EndIf
	EndIf
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	If SmCanDel(.T.,{	{"SC7",3,.T.},;
						{"SC5",3,.T.},;
						{"SF2",2,.T.},;
						{"SE1",2,.T.},;
						{"SE2",2,.T.},;
						{"SE2",2,.T.},;
						{"SF1",2,.T.},;
						{"SA5",1,.T.},;
						{"AB6",2,.T.},;
						{"SA2",1,.T.}},SA1->A1_PESSOA,"SA1")
								
		If AxPrepare(cAlias,cTitle,5) > 0
			// Excuta a integração de CLIENTES com o Mobilidade(UMov.me) 
			If lCliente .And. FieldPos("A1_UMOVME") > 0 .And. lUMovMe
				Sm010Integra("SA1", {nRecno}, GetMV("MV_UMOVMAN"))
			EndIf
			
			dbSelectArea("SA2")
			dbSetOrder(1)
			While dbSeek(xFilial("SA2")+cPessoa)
				RecLock("SA2",.F.,.T.)
				dbDelete()
				MsUnlock()
			End
		EndIf
	EndIf
EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1A010TudoOk()³ Autor ³ Raphae Zampieri   ³ Data ³19.09.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verificacao do campo de Comissao de Vendedor                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1A010TudoOk()											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo						  			  ³±±
±±³			 ³ ExpC1 = Titulo da rotina   								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/               
Function M1A010TudoOk()
Local lRet := .T.
Local nComissao := M->A1_COMISS           

If M->A1_VEND == "N" .And. nComissao != 0        
	Help(2,"",STR0087,STR0088)
	lRet := .F.
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CriaSFH   ³ Autor ³ Fernando Machima      ³ Data ³ 15/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa p/ carga automatica de EmpresasxZ.Fiscais(Loc.ARG)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CriaSFH()								                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CriaSFH()

LOCAL nOpc     := 0
LOCAL nPercIsento := 0

LOCAL aArea    := GetArea()
LOCAL aImposit := {}

LOCAL cCliente
LOCAL cNome
LOCAL cZonaFisc
LOCAL cRegime
LOCAL cCuit

LOCAL oDlg
LOCAL oChkBox1
LOCAL oChkBox2
LOCAL oReducIBP
LOCAL oReducIB2
LOCAL oSayIBP
LOCAL oSayIB2

LOCAL lRecolhe := .F.

If cPaisLoc == "ARG" .And. M->A1_VEND == "N"  //Valido para Cliente e Fornecedor
   cCliente := M->A1_PESSOA
   cNome    := M->A1_NOME
   cZonaFisc:= M->A1_EST
   cRegime  := M->A1_TIPO
   cCuit    := M->A1_CGC
   
   Do Case
	    Case M->A1_TIPO = "1"
		     cRegime := OemToAnsi(STR0004)  //"Responsavel Inscrito"
	    Case M->A1_TIPO = "2"
		     cRegime := OemToAnsi(STR0005)  //"Responsavel Nao Inscrito"
	    Case M->A1_TIPO = "3"
		     cRegime := OemToAnsi(STR0007)  //"Isento"
	    Case M->A1_TIPO = "4"
		     cRegime := OemToAnsi(STR0010)  //"Cliente do Exterior"		     
	    Case M->A1_TIPO = "5"
		     cRegime := OemToAnsi(STR0008)  //"Consumidor Final"
	    Case M->A1_TIPO = "6"
		     cRegime := OemToAnsi(STR0009)  //"Nao Categorizado"   
	    Case M->A1_TIPO = "7"
		     cRegime := OemToAnsi(STR0006)  //"Monotributo"		     
   End Case
   
   //Busca as configuracoes atuais
   DbSelectArea("SFH")
   DbSetOrder(1)   
   If DbSeek(xFilial("SFH")+M->A1_PESSOA+"IBP"+"CF")
      If M->A1_CLIENTE == "S"
         lRecolhe    := SFH->FH_AGENTE == "2"
      Else
         lRecolhe  := SFH->FH_AGENTE == "1"      
      EndIf   
      nPercIsento := SFH->FH_PERCENT      
   EndIf  
   AADD( aImposit, { "IBP", OemToAnsi(STR0011), lRecolhe, nPercIsento } )  //"Recolhe Ingr.Brutos RG.672/95 CF (IBP) "
   lRecolhe    := .F.
   nPercIsento := 0
   If DbSeek(xFilial("SFH")+M->A1_PESSOA+"IB2"+"BA")
      If M->A1_CLIENTE == "S"
         lRecolhe    := SFH->FH_AGENTE == "2"
      Else
         lRecolhe  := SFH->FH_AGENTE == "1"      
      EndIf   
      nPercIsento := SFH->FH_PERCENT      
   EndIf     
   AADD( aImposit, { "IB2", OemToAnsi(STR0012), lRecolhe, nPercIsento } )  //"Recolhe Ingr.Brutos RG. 38/95 BA (IB2)"

   DEFINE MSDIALOG oDlg FROM 001,001  TO 275,500 TITLE OemToAnsi(STR0022)  PIXEL    //"Posicao Impositiva de Cliente"         
   
  @ 000, 002 TO 050, 248 OF oDlg PIXEL
	
  @ 010, 010 SAY OemToAnsi(STR0015)+Trim(cCliente)+" - "+Upper(Trim(cNome)) OF oDlg SIZE 220,9 PIXEL   //"Cliente  : "
  @ 020, 010 SAY OemToAnsi(STR0016)+Upper(Trim(cRegime)) OF oDlg SIZE 220,9 PIXEL                      //"Regime   : "
  @ 030, 010 SAY OemToAnsi(STR0017)+Trim(cCuit) OF oDlg SIZE 220,9 PIXEL                               //"CUIT     : "
  @ 040, 010 SAY OemToAnsi(STR0018)+cZonaFisc OF oDlg SIZE 220,9 PIXEL                                 //"Estado   : "

  @ 060, 002 TO 110, 248 OF oDlg PIXEL
	
  @ 063, 010 SAY OemToAnsi(STR0019)+Substr(cNome,1,20) OF oDlg SIZE 240,9 PIXEL    //"Selecione os impostos abaixo que devem ser recolhidos pela pessoa: "
  @ 075, 030 CHECKBOX oChkBox1 VAR aImposit[1,3] PROMPT aImposit[1,2] ON CHANGE M1ChObjects(aImposit[1,3],"IBP",oReducIBP,oReducIB2,@aImposit) OF oDlg SIZE 110,9 PIXEL
  @ 075, 150 SAY oSayIBP VAR STR0025 OF oDlg SIZE 100,9 PIXEL   //"Percentual isencao"
  @ 075, 200 GET oReducIBP VAR aImposit[1,4] PICTURE "@R 999.99" VALID (aImposit[1,4] >= 0 .And. aImposit[1,4] <= 100) SIZE 25,09 OF oDlg PIXEL  
  @ 095, 030 CHECKBOX oChkBox2 VAR aImposit[2,3] PROMPT aImposit[2,2] ON CHANGE M1ChObjects(aImposit[2,3],"IB2",oReducIBP,oReducIB2,@aImposit) OF oDlg SIZE 110,9 PIXEL
  @ 095, 150 SAY oSayIB2 VAR STR0025 OF oDlg SIZE 100,9 PIXEL     //"Percentual isencao"
  @ 095, 200 GET oReducIB2 VAR aImposit[2,4] PICTURE "@R 999.99" VALID (aImposit[2,4] >= 0 .And. aImposit[2,4] <= 100) SIZE 25,09 OF oDlg PIXEL  
    
  @ 119, 160 BUTTON OemToAnsi(STR0020) SIZE 35 ,15 ACTION (nOpc := 1,oDlg:End()) OF oDlg PIXEL   //"Confirma"
  @ 119, 195 BUTTON OemToAnsi(STR0021) SIZE 35 ,15 ACTION  oDlg:End() OF oDlg PIXEL              //"Cancela"

  M1ChObjects(.F.,"IBP|IB2",oReducIBP,oReducIB2,@aImposit)
   	
  ACTIVATE DIALOG oDlg CENTERED
    
  If nOpc == 1
     SM1GravaVinc(aImposit)  
  EndIf
EndIf

RestArea(aArea)

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SM1GravaVin³ Autor ³ Fernando Machima      ³ Data ³ 15/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Vinculo Empresas x Zonas Fiscais(Loc.ARG)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SM1GravaVinc(ExpA1)  					                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com os dados de recolhimento                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM1GravaVinc(aImposit)

LOCAL nX
Local cFilSFH := xFilial("SFH")
	
DbSelectArea("SFH")
DbSetOrder(1)
DbSeek(xFilial("SFH")+M->A1_PESSOA,.F.) 
    
If Found()
	While SFH->FH_FILIAL == cFilSFH .AND. SFH->FH_PESSOA == M->A1_PESSOA
		RecLock("SFH",.F.)
		dbDelete()
		dbCommit()
		MsUnLock()
		dbSkip()
	EndDo
EndIf
	
For nX := 1 To Len(aImposit)
	RecLock("SFH",.T.)
	SFH->FH_FILIAL  := xFilial("SFH")
	SFH->FH_APERIB  := "1"
	SFH->FH_PESSOA  := M->A1_PESSOA
	SFH->FH_NOME    := M->A1_NOME
	If M->A1_CLIENTE == "S"   //Cliente
		SFH->FH_AGENTE  := IIf(aImposit[nX,3],"2","1")
	Else
		SFH->FH_AGENTE  := IIf(aImposit[nX,3],"1","2")
	EndIf
	SFH->FH_ZONFIS  := IIf(nX == 1,"CF","BA")
	SFH->FH_IMPOSTO := aImposit[nX,1]
	SFH->FH_ISENTO  := "2"
	SFH->FH_PERCENT := aImposit[nX,4]
	SFH->FH_PERCIBI := "1"
	dbCommit()
	MsUnLock()
Next nX

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1VLDTipo  ³ Autor ³Marcelo / Wagner       ³ Data ³ 27/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida do Tipo no contexto                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1VLDTipo()  					                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1VLDTipo()
Local lRet := .T.
Local cTipoPes  := ""

If cPaisLoc $ "PAR|COS|PER"
   cTipoPes  := " 3"      
ElseIf cPaisLoc $ "CHI|COL|DOM"
   cTipoPes  := " 4"   
ElseIf cPaisLoc $ "EUA|VEN"
   cTipoPes  := " 5"
ElseIf cPaisLoc $ "BRA|URU|POR"  
   cTipoPes  := " 7"
ElseIf cPaisLoc $ "ARG|EQU|PAN|BOL|SAL|MEX"  
   cTipoPes  := " 8"
EndIf

If M->A1_CLIENTE == "N" .And. M->A1_FORNEC == "N" .And. M->A1_VEND == "S" .And. !(M->A1_TIPO $ cTipoPes)
	Help(2,"M1TIPOINV",STR0023,STR0024) //"O tipo não se aplica a este contexto."###"Informe o tipo corretamente"
	lRet := .F.
EndIf

Return(lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1VldCadastro()³ Autor ³Marcelo / Wagner       ³ Data ³ 27/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se existe pelo menos uma pessoa cadastrada com a opção   ³±± 
±±           ³ sim.              										       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1VldCadastro()  					                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1VldCadastro()
Local lRet := .T.

If M->A1_CLIENTE == "N" .And. M->A1_FORNEC == "N" .And. M->A1_VEND == "N" .And. M->A1_ETRANSP == "N" 
	Help(2,"TipoPessoa",STR0085,STR0086) //"Não há pelo menos um tipo de pessoa     selecionada com a opção Sim."###"Selecione um Cliente, Vendedor e/ou     Fornecedor com a opção Sim."
	lRet := .F.
EndIf

Return(lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1VLDAdmFin³ Autor ³Thiago Cachello        ³ Data ³ 18/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a Identificacao e os campos do Folder Adm. Financeira³±±
±±³			 ³ (Loja). Incorporacao da tabela SAJ na SA1. 	   			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1VLDAdmFin()  					                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1VLDAdmFin()
Local lRet := .T.

dbSelectArea("SA1")
    
// verifica se existe os campos migrados da tabela SAJ para SA1
If FieldPos("A1_TIPOADM") > 0 .And. FieldPos("A1_VENCTO") > 0 .And. FieldPos("A1_TAXA") > 0 .And. FieldPos("A1_DIAS") > 0
	// verifica se a identificacao selecionada foi do tipo '4=Adm.Financeira'
	If M->A1_IDENT == "4"
		// verifica se o 'Tipo Admin.' nao foi selecionado
		If !Pertence("3456",M->A1_TIPOADM)
			MsgAlert(OemToAnsi(STR0080))
			lRet := .F.
		EndIf
	Else
		// se a identificacao for diferente do tipo '4' nao permite o preenchimento dos campos no Folder Adm.Financeira
		If Pertence("3456",M->A1_TIPOADM) .Or. M->A1_VENCTO > 0 .Or. M->A1_TAXA > 0 .Or. M->A1_DIAS > 0
			Help(2,"M1ADMFIN",STR0081,STR0082) // "Código de identificação inválido para habilitação dos campos na opção Adm. Financeira."||"Apague o conteúdo dos campos na opção Adm. Financeira ou configure a identificação igual a (4=Adm.Financeira)."		
			lRet := .F.				
		EndIf	
	EndIf  	
EndIf

Return(lRet)
	
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1ChObjects³ Autor ³Fernando Machima       ³ Data ³ 08/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Habilita/Desabilita os objetos para edicao do percentual de ³±±
±±³          ³ isencao                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1ChObjects()  					                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1ChObjects(lHabilitar,aOpcao,oReducIBP,oReducIB2,aImposit)

If lHabilitar
   If "IBP" $ aOpcao
      oReducIBP:Enable()          
   EndIf   
   If "IB2" $ aOpcao
      oReducIB2:Enable()          
   EndIf   
Else   
   If "IBP" $ aOpcao
      If !aImposit[1,3]
         oReducIBP:Disable()          
         aImposit[1,4]  := 0
      Else
         oReducIBP:Enable()                
      EndIf   
   EndIf   
   If "IB2" $ aOpcao
      If !aImposit[2,3]
         oReducIB2:Disable()          
         aImposit[2,4]  := 0         
      Else                            
         oReducIB2:Enable()                
      EndIf   
   EndIf   
EndIf
oReducIBP:Refresh()
oReducIB2:Refresh()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010Imp ºAutor  ³Paulo Carnelossi    º Data ³  26/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Importacao de Arquivos OutLook (*.CSV) Pasta Contatos       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010Imp()

Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local aBtnMarca
Local aSmallCpos
Local aAuxText

Local oDlg, oDlg1
Local oWnd		:= GetMainWnd()

Local lOk
Local lContinua := .T.

Local nX,nZ
Local nMode := VM_UPDATE
Local nOpc  := 4
Local nCpo  
Local nPosAnt
Local nPosAtu
Local nLinMax

Local cCodigo
Local cCampo
Local cArqCSV := Space(40)
// := cGetFile(STR0031, STR0032) //"Arquivo Comma Separated Value (*.CSV) |*.CSV","Escolha o Arquivo de Contatos OutLook"

Local oCbx 	
Local cIdioma := ""
Local lErrorFile := .F.

Private cLinha := ""

Private oGetDados
Private aHeader

DEFINE MSDIALOG oDlg1 FROM 096,042 TO 343,520 TITLE OemToAnsi(STR0048) PIXEL //"Integracao com MS-OutLook"
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	
@ 1,1 SAY STR0029+".  "+STR0049 of oDlg  //"Importacao arquivo de Contatos do OutLook."Os contatos serao importados do arquivo selecionado."
@ 3,05 Get cArqCSV Size 175,10 When .F.

@ 030,025 TO 055,225 LABEL OemToAnsi(STR0050) PIXEL    //"Arquivo Selecionado"

@ 060,025 TO 090,225 LABEL OemToAnsi(STR0064) PIXEL
@ 070,040 MSCOMBOBOX oCbx 	VAR cIdioma ITEMS {STR0065,STR0066} Size 88,10 PIXEL

@ 100,040 BUTTON STR0051 		SIZE 55 ,15   		FONT oDlg1:oFont  OF oDlg1 PIXEL ACTION (cArqCSV := cGetFile(STR0031, STR0032,,,.T.)) //"Arquivo Comma Separated Value (*.CSV) |*.CSV","Escolha o Arquivo de Contatos OutLook"
@ 100,100 BUTTON STR0053 		SIZE 55 ,15   		FONT oDlg1:oFont  OF oDlg1 PIXEL ACTION (lContinua := .T.,ODlg1:End())
@ 100,160 BUTTON STR0052 		SIZE 55 ,15   		FONT oDlg1:oFont  OF oDlg1 PIXEL ACTION (lContinua := .F.,ODlg1:End())     		//'Cancela
ACTIVATE MSDIALOG oDlg1 CENTERED


If lContinua .And.Empty(cArqCSV)
   HELP(2,"ARQINV",STR0033,STR0034) //"Arquivo Invalido.","Escolha o Arquivo Correto.")

ElseIf lContinua
	oReader := BufferedReader():New(cArqCSV)
Else
   HELP(2,"ABRARQ",STR0035,STR0036) //"Falha na abertura do arquivo.", "Verifique se o mesmo não está em uso."
EndIf

If lContinua

/*
	// referencia dos campos do outlook a serem importados
	aOutLook 	:= { "COMPANY" ;
					,"FIRST NAME" ;
					,"MIDDLE NAME" ;
					,"LAST NAME" ;
					,"BUSINESS STREET" ;
					,"BUSINESS CITY" ;
					,"BUSINESS POSTAL CODE" ;
					,"BUSINESS STATE" ;
					,"BUSINESS PHONE" ;
					,"E-MAIL ADDRESS" }
*/
					
	aAuxText := {}
	cSeparador := ","
	
	While ! oReader:EndOfStream()
	
		cLinha := oReader:ReadLine()
		AADD(aAuxText,{})
		nPosAtu := 0
		While (nPosAtu := At(cSeparador, cLinha)) > 0
		
			cString := Substr(cLinha, 1,nPosAtu-1)
			While Subs(cString,1,1) == '"' .And. Subs(cString,Len(cString),1) != '"'
				cString += Subs(cLinha, nPosAtu,1)
				nPosAtu++                 
				If nPosAtu > (len(cLinha)+1)
					lErrorFile := .T.
					Exit
				EndIf
			End
			If lErrorFile
				Exit
			Endif
			cString := STRTRAN(cString,'"','')
			aAdd(aAuxText[Len(aAuxText)],cString)
			cLinha  := Subs(cLinha, nPosAtu + 1) //Corta o elemento adicionado ao array
		End
		If lErrorFile
			Exit
		Endif
		cString := STRTRAN(cLinha,'"','') // ultimo elemento 
	    aAdd(aAuxText[Len(aAuxText)],cString)
	
	  	//aAdd(aAuxText, FT_FREADLN())
	  
	End
	
	oReader:Close()
	
	If lErrorFile
		Alert( STR0067 )
		lOk := .F.
	Else
	    //monta aheader para montar getdados
	    dbSelectArea("SA1")
	    aHeader := {}
	   
	    AADD(aHeader,{ 	STR0037,;     	//FieldDic(cCampo,SD_FTITLE,"SA1") //"Grava"
						"XX_GRAVA",;  	//FieldDic(cCampo,SD_FFIELD,"SA1")
	                   	"",;        	//FieldDic(cCampo,SD_FPICTURE,"SA1")
						1,;           	//FieldDic(cCampo,SD_FSIZE,"SA1")
						0,;				//FieldDic(cCampo,SD_FDECIMAL,"SA1")
	                    FieldFunction({{nMode,"M1A010xMarca()"}},nMode),;
						"",;
						"C",;				//FieldDic(cCampo,SD_FTYPE,"SA1")
						"",;				//FieldDic(cCampo,SD_FCONPAD,"SA1")
						"",;
						"",; 				//FieldDic(cCampo,SD_FCOMBOBOX,"SA1")
				      	"x",;				//FieldDic(cCampo,SD_FINITPAD,"SA1")
				        .F.,;				//FieldDic(cCampo,SD_FREQUIRED,"SA1")
						.F.,;				//FieldDic(cCampo,SD_FVISUAL,"SA1")
						"",;				//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SA1"),nMode)
				        {};				//AClone(FieldDic(cCampo,SD_FTRIGGER,"SA1"))
					} )
	
		AADD(aHeader,{ 	STR0038,;     	//FieldDic(cCampo,SD_FTITLE,"SA1")//"Status"
						"XX_STATUS",;  //FieldDic(cCampo,SD_FFIELD,"SA1")
	                   	"",;        	//FieldDic(cCampo,SD_FPICTURE,"SA1")
						7,;           	//FieldDic(cCampo,SD_FSIZE,"SA1")
						0,;				//FieldDic(cCampo,SD_FDECIMAL,"SA1")
	                    "",;           //FieldFunction({{nMode,"IncAlt()"}},nMode),;
						"",;
						"C",;				//FieldDic(cCampo,SD_FTYPE,"SA1")
						"",;				//FieldDic(cCampo,SD_FCONPAD,"SA1")
						"",;
						"",; 				//FieldDic(cCampo,SD_FCOMBOBOX,"SA1")
				      	STR0039,;		//FieldDic(cCampo,SD_FINITPAD,"SA1") //"Incluir"
				        .F.,;				//FieldDic(cCampo,SD_FREQUIRED,"SA1")
						.T.,;				//FieldDic(cCampo,SD_FVISUAL,"SA1")
						"",;				//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SA1"),nMode)
				        {};				//AClone(FieldDic(cCampo,SD_FTRIGGER,"SA1"))
					} )
	
		AADD(aHeader,{ 	STR0040,;      //FieldDic(cCampo,SD_FTITLE,"SA1") //"Change"
						"XX_CHANGE",;  //FieldDic(cCampo,SD_FFIELD,"SA1")
	                   	"",;        	//FieldDic(cCampo,SD_FPICTURE,"SA1")
						5,;           	//FieldDic(cCampo,SD_FSIZE,"SA1")
						0,;				//FieldDic(cCampo,SD_FDECIMAL,"SA1")
	                    "",;           //FieldFunction({{nMode,"IncAlt()"}},nMode),;
						"",;
						"C",;				//FieldDic(cCampo,SD_FTYPE,"SA1")
						"",;				//FieldDic(cCampo,SD_FCONPAD,"SA1")
						"",;
						"",; 				//FieldDic(cCampo,SD_FCOMBOBOX,"SA1")
				      	"",;				//FieldDic(cCampo,SD_FINITPAD,"SA1")
				        .F.,;				//FieldDic(cCampo,SD_FREQUIRED,"SA1")
						.T.,;				//FieldDic(cCampo,SD_FVISUAL,"SA1")
						"",;				//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SA1"),nMode)
				        {};				//AClone(FieldDic(cCampo,SD_FTRIGGER,"SA1"))
					} )
	
	
	    For nx :=1 TO Fcount()
	
			cCampo := FieldName(nX)
            If FieldDic(cCampo,SD_FUSED,"SA1") // Verifica se o campo não é VLD_NOTUSED
				AADD(aHeader,{ 	FieldDic(cCampo,SD_FTITLE,"SA1"),;
								FieldDic(cCampo,SD_FFIELD,"SA1"),;
			                   	FieldDic(cCampo,SD_FPICTURE,"SA1"),;
								FieldDic(cCampo,SD_FSIZE,"SA1"),;
								FieldDic(cCampo,SD_FDECIMAL,"SA1"),;
		                        FieldFunction(FieldDic(cCampo,SD_FVALID,"SA1"),nMode),;
								"",;
								FieldDic(cCampo,SD_FTYPE,"SA1"),;
								FieldDic(cCampo,SD_FCONPAD,"SA1"),;	
								"",;
							    FieldDic(cCampo,SD_FCOMBOBOX,"SA1"),;	
						    	FieldDic(cCampo,SD_FINITPAD,"SA1"),;
						        .F.,;//FieldDic(cCampo,SD_FREQUIRED,"SA1"),;
								If(cCampo=="A1_PESSOA",.T.,FieldDic(cCampo,SD_FVISUAL,"SA1")),;
								FieldFunction(FieldDic(cCampo,SD_FWHEN,"SA1"),nMode),;
						        AClone(FieldDic(cCampo,SD_FTRIGGER,"SA1"));
							} )
			EndIf
	    Next
	   
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o calculo automatico de dimensoes de objetos     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSize := MsAdvSize(,.F.,400)
		aObjects := {} 
		
		AAdd( aObjects, { 100, 100 , .T., .T. } )
		
		aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
		aPosObj := MsObjSize( aInfo, aObjects, .T. )
		nLinMax := 0
	
		DEFINE MSDIALOG oDlg TITLE STR0029 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //Cadastro de Orcamentos por Exercicio
	
			oDlg:lMaximized := .F.	
		
			oGetDados	:= MsGetDados():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],aHeader,nOpc,,,"M1A010LOk","M1A010TdOK",,,,,,,,,)
			                           
	
			nLinMax := 0
			oGetDados:aCols := {}
	        // se for idioma em ingles
			If left(cIdioma,1) == "1"
				// referencia do campo da tabela SA1 com o campo do outlook
				aSmallCpos  := { 	 {"A1_NOME"  ,{|chv|M1A010Nome(chv)}} ;
									,{"A1_END"   ,"BUSINESS STREET"} ;
									,{"A1_MUN"   ,"BUSINESS CITY"} ;
									,{"A1_CEP"   ,"BUSINESS POSTAL CODE"} ;
									,{"A1_EST"   ,"BUSINESS STATE"} ;
									,{"A1_FONE"  ,"BUSINESS PHONE"} ;
									,{"A1_EMAIL" ,"E-MAIL ADDRESS" } }
			Else
				// referencia do campo da tabela SA1 com o campo do outlook
				aSmallCpos  := { 	 {"A1_NOME"  ,{|chv|M1A010Nome(chv)}} ;
									,{"A1_END"   ,"RUA DO ENDEREÇO COMERCIAL"} ;
									,{"A1_MUN"   ,"CIDADE DO ENDEREÇO COMERCIAL"} ;
									,{"A1_CEP"   ,"CEP DO ENDEREÇO COMERCIAL"} ;
									,{"A1_EST"   ,"ESTADO DO ENDEREÇO COMERCIAL"} ;
									,{"A1_FONE"  ,"TELEFONE COMERCIAL"} ;
									,{"A1_EMAIL" ,"ENDEREÇO DE CORREIO ELETRÔNICO"} }
			EndIf
			
		    //desconsidera linha 1 pois e Header do Arquivo
	        aAuxHead := aAuxText[1]
	        /*
	        aAuxHead := {"COMPANY",;   				// 1o Campo : Companhia
	                     "FIRST NAME",;				// 2o Campo : 1o Nome
	                     "MIDDLE NAME",;    			// 3o Campo : Nome do Meio
	                     "LAST NAME",;     			// 4o Campo : Sobrenome
	                     "BUSINESS STREET",;			// 5o Campo : Endereco Comercial
	                     "BUSINESS CITY",; 			// 6o Campo : Cidade do Endereco Comercial
	                     "BUSINESS POSTAL CODE",;	// 7o Campo : Codigo postal comercial
	                     "BUSINESS STATE",;			// 8o Campo : Estado
	                     "BUSINESS PHONE"}			// 9o Campo : Telefone
	        */
			For nX := 2 TO Len(aAuxText)
				
				cChave1 := ""
				cChave2 := ""
				                                    
				// companhia
				M1A010AuxCpo(aAuxText[nX], aAuxHead,Iif( left(cIdioma,1) == "1", "COMPANY" ,"EMPRESA" ), @cChave1)
				
				M1A010AuxCpo(aAuxText[nX], aAuxHead,Iif( left(cIdioma,1) == "1", "FIRST NAME" ,"NOME" ), @cChave2)
				cChave2 := If(Empty(cChave2),"",cChave2 + Space(1))
				M1A010AuxCpo(aAuxText[nX], aAuxHead,Iif( left(cIdioma,1) == "1", "MIDDLE NAME" ,"SEGUNDO NOME" ), @cChave2)
				cChave2 := If(Empty(cChave2),"",cChave2 + Space(1))
				M1A010AuxCpo(aAuxText[nX], aAuxHead,Iif( left(cIdioma,1) == "1", "LAST NAME" ,"SOBRENOME" ), @cChave2)
			
		        dbSelectArea("SA1")
		        dbSetOrder(2)
		      
		        If ! Empty(cChave1) .And. SA1->(dbSeek(xFilial("SA1")+cChave1))
		      	
					M1A010Alt(cChave1,cChave2,aSmallCpos,aAuxText[nX], aAuxHead)
					nLinMax += 2
		         
				Else
								
					If ! Empty(cChave2) .And. SA1->(dbSeek(xFilial("SA1")+cChave2))
					
			       	   M1A010Alt(cChave1,cChave2,aSmallCpos,aAuxText[nX], aAuxHead)
			       	   nLinMax += 2
					Else
					   M1A010Inc(cChave1,cChave2,aSmallCpos,aAuxText[nX], aAuxHead)
					   nLinMax += 1					
			        EndIf		      
		        EndIf
		        dbSelectArea("SA1")
			    dbSetOrder(1)  
			       
			Next
			oGetDados:nMax := nLinMax //para nao permitir inclusao de novas linhas
			
			aBtnMarca := {{"LBOK"   ,{||M1A010xMarca()} ,STR0041  ,STR0062 } ;  //"Marca/desmarca o item posicionado" ,Item
						 ,{"PEDIDO" ,{||M1A010AllMark()} ,STR0042 ,STR0063 } }  //"Marca/desmarca todos os itens" ,Todos
					
		ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{||lOk:=.T.,Iif(M1A010TdOk(),oDlg:End(),lOk := .F.)},{||oDlg:End()},,aBtnMarca) ,,oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT )
	EndIf
EndIf

If lOk
	For nZ := 1 to Len(oGetDados:aCols)
	   
		If oGetDados:aCols[nZ][Len(oGetDados:aCols[nZ])] ;
		  .Or. Empty(oGetDados:aCols[nZ][1])
			Loop   // nao considerar deletados
		EndIf		   
	
		dbSelectArea("SA1")
		dbSetOrder(1)
		If oGetDados:aCols[nZ][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="XX_GRAVA"})] == "x"
			If oGetDados:aCols[nZ][2] == "Incluir"
				//incrementar codigo (A1_PESSOA)
				While .T.
					cCodigo := M1a010Cli()
					If ! dbSeek(xFilial("SA1")+cCodigo)
						Exit
					EndIf   
				End
				oGetDados:aCols[nZ][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="A1_PESSOA"})] := cCodigo
				RecLock("SA1",.T.)
			   	SA1->A1_FILIAl := xFilial("SA1")
			Else
				// alteracao
			    dbSelectArea("SA1")
			    dbSetOrder(1)
				If oGetDados:aCols[nZ][2] == "Alterar" .And. oGetDados:aCols[nZ][3] == "PARA:" .And. ;
					dbSeek(xFilial("SA1")+oGetDados:aCols[nZ][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="A1_PESSOA"})])
					RecLock("SA1",.F.)
				Else
					Exit
				EndIf	
				
			EndIf
			//Replace dos Campos - desconsidera as 3 primeiras colunas (X|Incluir/Altera|Para:)
			For nX := 4 to Len(aHeader)
				cCampo  := aHeader[nX][2]
				&cCampo := oGetDados:aCols[nZ][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])==cCampo})]
			Next
			dbCommit()
			MsUnLock()	
		EndIf		
	Next
EndIf
   
Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010LOk ºAutor  ³Microsiga           º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se campos foram preenchidos corretamente ao sair     º±±
±±º          ³da linha posicionada.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Getdados AP6                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010LOk()
Local lRet := .T.
Local nX, cCampo
For nX := 1 to Len(oGetDados:aCols[oGetDados:nAT])-1
   
   If oGetDados:aCols[oGetDados:nAT][Len(oGetDados:aCols[oGetDados:nAT])]
      Exit  // nao considera os deletados
   EndIf   
   
   If oGetDados:aCols[oGetDados:nAT][1] == "x"

		cCampo := oGetDados:aHeader[nX][2]
		If Substr(cCampo,1,3) != "A1_"
	   	Loop
		EndIf
		If FieldDic(cCampo,SD_FREQUIRED,"SA1") .AND. ;
			Empty(oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])==cCampo})])
			Help(2,"GETOBG",STR0026 + oGetDados:aHeader[nX][1] + STR0027,STR0028) //"O campo obrigatório "###" não foi preenchido."###"Preencha o campo indicado."
			Exit
			lRet := .F.
	   EndIf
	   
	EndIf   
	
Next

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010TdOk  ºAutor  ³                    º Data ³    /  /     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                              º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010TdOk()
Local lRet := .T.
Local lEnd := .F.
Local nX,nZ, cCampo

For nZ := 1 to Len(oGetDados:aCols)
	If oGetDados:aCols[nZ][Len(oGetDados:aCols[nZ])]
		Loop   // nao considerar deletados
	EndIf	
	For nX := 1 to Len(oGetDados:aCols[nZ])-1
		If oGetDados:aCols[nZ][1] == "x"
	
			cCampo := oGetDados:aHeader[nX][2]
			If Substr(cCampo,1,3) != "A1_"
		   		Loop
			EndIf
			If FieldDic(cCampo,SD_FREQUIRED,"SA1") ;
			  .AND. Empty(oGetDados:aCols[nZ][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])==cCampo})])
				
				Help(2,"GETOBG",STR0026 + oGetDados:aHeader[nX][1] + STR0027,STR0028) //"O campo obrigatório "###" não foi preenchido."###"Preencha o campo indicado."
				lRet := .F.
				lEnd := .T.
				Exit
				
		    EndIf
		EndIf   
	Next
	If lEnd
	   Exit
	EndIf   
Next


Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010xMarcaºAutor  ³Paulo Carnelossi    º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca ou Desmarca item para Gravacao                          º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GetDados AP6                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1A010xMarca()
Local lRet := .F.  
If oGetDados != NIL

	If oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="XX_GRAVA"})] $ "x; "
		lRet := .T.
      
		If Empty(oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="XX_GRAVA"})])
			If oGetDados:aCols[oGetDados:nAT][3] == STR0045 //"DE:"
				Help(2,"LINVIS", STR0043, STR0044) //"Esta Linha serve apenas para visualizacao.","Nao devera ser utilizada para marcar."
			Else   
				oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="XX_GRAVA"})] := "x"
				oGetDados:refresh()
			EndIf   
		Else
			oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="XX_GRAVA"})] := " "
			oGetDados:refresh()
		EndIf        

	EndIf

EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010AllMarkºAutor  ³Paulo Carnelossi    º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca ou Desmarca todos os itens para Gravacao                 º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GetDados AP6                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1A010AllMark()
Local lRet := .F.  
Local nY

If oGetDados != NIL
   
	For nY := 1 TO Len(oGetDados:aCols)

		lRet := .T.
      
		If Empty(oGetDados:aCols[nY][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="XX_GRAVA"})])
			If oGetDados:aCols[nY][3] != STR0045 //"DE:"
				oGetDados:aCols[nY][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="XX_GRAVA"})] := "x"
			EndIf   
		Else
			oGetDados:aCols[nY][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="XX_GRAVA"})] := " "
		EndIf        

	Next
	oGetDados:refresh()
   
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010RtCpºAutor  ³Paulo Carnelossi    º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Conteudo do Campo OutLook (.CSV)                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GetDados AP6                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1A010RtCp(aSmallCpos, aText, aHead, cString)
Local cCampo
DEFAULT cString := ""

cCampo := aSmallCpos[2]

If ValType(cCampo) == "B"
   cString := Eval(aSmallCpos[2],cString)
Else
	cString := ""
	M1A010AuxCpo(aText, aHead, cCampo, @cString)
	
	If (M1A010Upper( cCampo ) == "BUSINESS STATE" .or. M1A010Upper( cCampo ) == "ESTADO DO ENDEREÇO COMERCIAL" ).And. Len(Trim(cString)) > 2  // estado-descri
	   lEst := .F.
	   SA8->(dbGotop())
	   While SA8->(! EOF())
	      If Trim(SA8->A8_DESCRI) == TRIM(Upper(cString))
	        	cString := SA8->A8_SIGLA
	        	lEst := .T.
	      EndIf	
	   	SA8->(dbSkip())
		End
		If ! lEst  // se nao encontrou estado inicializa vazio
			cString := ""
		EndIf
	EndIf
EndIf

Return cString


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010AuxCpoºAutor  ³Paulo Carnelossi    º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna campo conforme header do arquivo Outlook (.CSV)       º±±
±±º          ³lido e armazenado no array                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1A010AuxCpo(aText, aHead, cCampo, cString)
Local nPos, nPosDet, nZ

DEFAULT cString := ""

nPos := Ascan(aHead, { |x| M1A010Upper( x ) == M1A010Upper( cCampo ) } )

If nPos > 0 .And. nPos <= Len(aText)
   If ! Empty(aText[nPos])
   	cString += TRIM(aText[nPos])
   EndIf
EndIf

Return cString

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010NomeºAutor  ³Paulo Carnelossi    º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Nome (Razao Social ou Nome do Vendedor)             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Funcao M1A010RtCp()                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010Nome(cChv)
Return(cChv)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010Inc ºAutor  ³Paulo Carnelossi    º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Incluir linha na GetDados com Status Inclusao restaurando   º±±
±±º          ³os dados do arquivo Outlook .CSV                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Montar Getdados AP6                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1A010Inc(cChave1,cChave2,aSmallCpos,aAuxText, aAuxHead)
Local nPos, nY
Local cCpo, cCampo, cString
Local xVlrPad, cType

aAdd(oGetDados:aCols,Array(Len(aHeader)+1))
nPos := LEN(oGetDados:aCols)
      	
oGetDados:aCols[nPos][1] := "x"   
oGetDados:aCols[nPos][2] := STR0039 //"Incluir"   
oGetDados:aCols[nPos][3] := Space(5)

For ny := 1 TO Len(aSmallCpos)
   cCpo    := aSmallCpos[ny][1]
   cCampo  := aSmallCpos[ny][2]
   If ValType(cCampo) == "B"
      cString := If(Empty(cChave1), cChave2, cChave1)
   Else
      cString := ""
   EndIf	
   M1A010RtCp(aSmallCpos[nY],aAuxText, aAuxHead, @cString)
   oGetDados:aCols[Len(oGetDados:aCols)][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="A1_PESSOA"})] := Repl("*", 6)
   oGetDados:aCols[Len(oGetDados:aCols)][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])==cCpo})] := Padr(cString,FieldDic(cCpo,SD_FSIZE,"SA1"))
   oGetDados:aCols[Len(oGetDados:aCols)][Len(aHeader)+1] := .F.
Next	

For nY := 4 TO Len(aHeader)
	cCampo := aHeader[nY][2]
	nPos   := ASCAN(aSmallCpos, {|x|x[1] == cCampo } )
	If cCampo != "A1_PESSOA" .And. nPos == 0  // se nao encontrado carrega com valor padrao
	   xVlrPad := FieldDic(cCampo,SD_FINITPAD,"SA1")
	   cType   := FieldDic(cCampo,SD_FTYPE,"SA1")
	   If cType == "C"
			If Empty(xVlrPad)
				xVlrPad := Space(FieldDic(cCampo,SD_FSIZE,"SA1"))
			EndIf
	   ElseIf cType == "D"
			If xVlrPad == ''
				xVlrPad := Ctod("")
			EndIf				
	   ElseIf cType == "L"
		   If xVlrPad == ''
		   	   xVlrPad := .F.
		   EndIf	
	   ElseIf cType == "N"
		   If xVlrPad == ''
		   	   xVlrPad := 0
		   ElseIf ValType(xVlrPad) == "C"
		       xVlrPad := Val(xVlrPad)	   
		   EndIf	
	   EndIf
	   oGetDados:aCols[Len(oGetDados:aCols)][nY] := xVlrPad
    EndIf
Next	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010Alt ºAutor  ³Paulo Carnelossi    º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Restaura o registro posicionado para alteracao              º±±
±±º          ³atualizando com os dados do arquivo Outlook .CSV            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Montar GetDados AP6                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1A010Alt(cChave1,cChave2,aSmallCpos,aAuxText, aAuxHead)
Local nPos, nY
Local cCpo, cCampo, cString

aAdd(oGetDados:aCols,Array(Len(aHeader)+1))
nPos := LEN(oGetDados:aCols)
	      	
oGetDados:aCols[nPos][1] := " "   
oGetDados:aCols[nPos][2] := STR0046  //"Alterar"
oGetDados:aCols[nPos][3] := STR0045  //"DE:"   
For nY := 4 TO Len(aHeader)
	cCampo := aHeader[nY][2]
	oGetDados:aCols[Len(oGetDados:aCols)][nY] := &cCampo
	oGetDados:aCols[Len(oGetDados:aCols)][Len(aHeader)+1] := .F.
Next	
			
aAdd(oGetDados:aCols,Array(Len(aHeader)+1))
nPos := LEN(oGetDados:aCols)
	      	
oGetDados:aCols[nPos][1] := "x"   
oGetDados:aCols[nPos][2] := STR0046 //"Alterar"   
oGetDados:aCols[nPos][3] := STR0047 //"PARA:"   
For nY := 4 TO Len(aHeader)
	cCampo := aHeader[nY][2]
	oGetDados:aCols[Len(oGetDados:aCols)][nY] := &cCampo
	oGetDados:aCols[Len(oGetDados:aCols)][Len(aHeader)+1] := .F.
Next	
				
For ny := 1 TO Len(aSmallCpos)
	cCpo    := aSmallCpos[ny][1]
	cCampo  := aSmallCpos[ny][2]
	If ValType(cCampo) == "B"
   		cString := If(Empty(cChave1), cChave2, cChave1)
   	Else
    	cString := ""
   	EndIf	
	M1A010RtCp(aSmallCpos[nY],aAuxText, aAuxHead, @cString)
	oGetDados:aCols[Len(oGetDados:aCols)][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])==cCpo})] := Padr(cString,FieldDic(cCpo,SD_FSIZE,"SA1"))
	oGetDados:aCols[Len(oGetDados:aCols)][Len(aHeader)+1] := .F.
Next	

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010Cli ºAutor  ³Paulo Carnelossi    º Data ³  30/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna proximo codigo de pessoa                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Rotina de Gravacao                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1A010Cli()
Local cCodigo
Local nRecno := RECNO()

dbGoBottom()
cCodigo := A1_PESSOA
dbGoto(nRecno)

Return Soma1(cCodigo, Len(A1_PESSOA))

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4010Legen  ³ Autor ³ Edson Maricate      ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1A010Legen(nReg)
Local uRetorno := .T.
Local aLegenda := {}

aLegenda := {	{"BR_AZUL"	   , STR0054},;	 //"Cliente"
              	{"BR_VERMELHO" , STR0055},;	 //"Fornecedor"
		     	{"BR_AMARELO"	, STR0056}} 	//"Vendedor"
			
If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {||SA1->A1_IDENT=="1"}	, aLegenda[1][1]})
	Aadd(uRetorno, { {||SA1->A1_IDENT=="2"}	, aLegenda[2][1]})
	Aadd(uRetorno, { {||SA1->A1_IDENT=="3"}	, aLegenda[3][1]})
Else
	BrwLegenda(STR0003, STR0057, aLegenda) //"Pedido de Vendas"###"Legenda"
Endif

Return uRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010Upper  ºAutor  ³Reynaldo Miyashita  º Data ³    /  /2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte os caracteres acentuados de minusculo para maiusculo  º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1A010Upper( cString )

	cString := Upper(cString)
	
	cString := strtran( cString ,"ç","Ç")
	cString := strtran( cString ,"á","Á")
	cString := strtran( cString ,"é","É")
	cString := strtran( cString ,"í","Í")
	cString := strtran( cString ,"ó","Ó")
	cString := strtran( cString ,"ú","Ú")
	cString := strtran( cString ,"â","Â")
	cString := strtran( cString ,"ê","Ê")
	cString := strtran( cString ,"î","Î")
	cString := strtran( cString ,"ô","Ô")
	cString := strtran( cString ,"û","Û")
	cString := strtran( cString ,"ã","Ã")
	cString := strtran( cString ,"õ","Õ")

Return( cString ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010VLDCOMIS  ºAutor  ³Fabio Alves Silva  º Data ³ 25/04/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tratamento da comissão na Baixa e na Emissão.					  º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   

/*Function M1A010VLDCOMIS(lSoma)
Local lRet := .F.       
     
lRet := Positivo()
      
If lRet       

	If !ENTRE(0,100.00)       
	    lRet := .F.		
		Aviso(STR0070,STR0068,{"OK"})
	EndIf
	
EndIf
     
If lRet .AND. lSoma
     
	If M->A1_COMEMIS + M->A1_COMBX == 100
		lRet := .T.
	Else
		Help(2,"PERINV",STR0068 ,STR0069)
		lRet := .F.
	EndIf

EndIf
	
Return(lRet)  */

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010Txt ºAutor  ³Thiago Cachello     º Data ³  16/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Importacao de Arquivo. (Clientes, Vendedores e Fornecedores)º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALL8                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010Txt()
Local oDlg
Local oCombo                  
Local cLine
Local cArq		 := SPACE(100)
Local cCombo	 := ''
Local lContinua  := .T.
Local lErrorFile := .F.
Local nZ		 := 0
Local nI		 := 0
Local nFileHandle:= 0
Local aCombo	 := {'Arquivos CSV'}
Local aTable	 := {}

Private oMainWnd := GetMainWnd()

DEFINE MSDIALOG oDlg FROM 107,99  TO 400,520 TITLE STR0071 Of oMainWnd PIXEL //"Importação de Dados"
   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

   @ 0,0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 100,200 NOBORDER When .F. PIXEL

   @ 8 ,53 SAY "" of oDlg SIZE 80,9 PIXEL FONT oBold //""
   @ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
   @ 20, 53 SAY STR0073 SIZE 160,200 Of oDlg PIXEL //"Esta rotina tem o objetivo de importar um arquivo de cadastro de Clientes, Vendedores e Fornecedores."
   @ 56, 53 SAY STR0051 Of oDlg PIXEL  //"Arquivo"
   @ 56, 80 MSGET cArq Picture '@' Of oDlg PIXEL SIZE 80,9
   @ 56,160 BUTTON STR0058 SIZE 30 ,11   FONT oDlg:oFont ACTION (cArq:=cGetFile(STR0031, STR0074,,,.T.))  OF oDlg PIXEL  //"Procurar"
   @ 75, 53 SAY STR0072 Of oDlg PIXEL  //"Formato"
   @ 75, 80 MSCOMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 76 ,50 OF oDlg PIXEL 

   @130,155 BUTTON STR0020 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .T.,oDlg:End())  OF oDlg PIXEL  //"Confirma"
   @130,117 BUTTON STR0021 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .F.,oDlg:End())  OF oDlg PIXEL  //"Cancela"
	
ACTIVATE MSDIALOG oDlg CENTERED

If lContinua .And. Empty(cArq)                                                          
   HELP(2,"ARQINV",STR0033,STR0034) //"Arquivo Invalido.","Escolha o Arquivo Correto."

ElseIf lContinua
	oReader := BufferedReader():New(cArq)
	nX := 0                                                                                                  	
	oWriter := BufferedWriter():New(Substr(cArq,1,Len(cArq)-4)+"_x.csv") // abre o novo arquivo _x.csv para gravacao	      
	
	While !oReader:EndOfStream() 
	                                  	
		lConf   := .T.	                                                                                             
		//compoe cada linha do arquivo
		cLine   := oReader:ReadLine()
		//compoe a string para gravar no arquivo _x.csv
		cResStr := cLine
		//adiciona ; no final de cada linha
		cLine   := cLine+";"
		                                                 
		//indica o cabecalho do arquivo portanto esse linha sera pulada					
		If Substr(cLine,1,22) == "X_NOME;X_IDENTIFICACAO"		
			oWriter:Write(cResStr) // grava no arquivo _x.csv o cabecalho												                         													  
			oWriter:Write(Chr(13) + Chr(10)) // nova linha  
			Loop	
		EndIf        
	    
		AADD(aTable,{})		
		nPosAtu := 0
		nY      := 0 //numero da coluna			
		//compoe cada string da linha separando pelo delimitador ;
		//While (nPosAtu := At(";", cLine)) > 0
		While nY <= NQTD_CSV
			nPosAtu := At(";", cLine)
			cString := AllTrim(Substr(cLine, 1,nPosAtu-1))
			
			if nPosAtu > 0
				While Subs(cString,1,1) == '"' .And. Subs(cString,Len(cString),1) != '"'
					cString += Subs(cLine, nPosAtu,1)
					nPosAtu++                 
					If nPosAtu > (len(cLine)+1)
						lErrorFile := .T.
						Exit
					EndIf
				End
				If lErrorFile
					Exit
				Endif
				cString := STRTRAN(cString,'"','')                                   	           
			Else 
				cString := ""
			EndIf		
			nY++
			Do Case // validacao das colunas obrigatorias
				//Thiago: Validação de unicidade de código
				Case nY == 1 //Validando para não importar com registro com mesmo código
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SA1")
						If (DbSeek(xFilial("SA1")+cString))
							cString := "Valor nao definido ou inconsistente"
						EndIf
					EndIf
				Case nY == 2 .Or. nY == 10 .Or. nY == 12 .Or. nY == 14 .Or. nY == 4 .Or. nY == 5 .Or. nY == 6 // validacao dos campos Nome, Endereco, Bairro, Municipio, Cliente, Fornecedor e Vendedor
					If Empty(cString)
						cString := "Valor nao definido ou inconsistente"
					EndIf
				Case nY == 8 // validacao do CNPJ/CPF
					If !(CGC(cString, "", .F.)) .And. !Empty(cString) 
						cString := "Valor nao definido ou inconsistente"
					EndIf                         
				Case nY == 9 // validacao do campo Tipo
					If !(Val(cString) >= 1 .And. Val(cString) <= 7) .And. !Empty(cString)
						cString := "Valor nao definido ou inconsistente"
					EndIf
				Case nY == 11 // validacao do CEP
					If !Empty(cString) //Não é um campo obrigatório, porem deve ser tratado para não ser gravado incorretamente
						cString := StrTran(cString, "-", "")
						If !IsNumeric(cString) //Caso seja um CEP invalido, ainda assim
							cString := ""
						EndIf
					EndIf
				Case nY == 15 // validacao do campo Estado
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SA8")
						DbSetOrder(1)
						If !(DbSeek(xFilial("SA8")+cString)) 	 
							cString := "Valor nao definido ou inconsistente"
						EndIf
					Else
						cString := "Valor nao definido ou inconsistente"
					EndIf
				Case nY == 25 // validacao do campo Tabela de Preco
					If !(Val(cString) >= 1 .And. Val(cString) <= 3) .And. !Empty(cString)
						cString := "Valor nao definido ou inconsistente"
					EndIf					
				Case nY == 17 // validacao do campo Comissao
					cString := Transform(Val(cString),"@E 99.99") 
					lComis  := IIF(Val(cString) > 0,.T.,.F.)				  
				Case nY == 32 // validacao do campo ativo
					If Empty(cString) .Or. ( Val(cString) <>  1 .And. Val(cString) <>  2 )
						cString := "1"
					EndIf
				Case nY == 37 // validacao do campo Estado
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SA8")
						DbSetOrder(1)
						If !(DbSeek(xFilial("SA8")+cString)) 	 
							cString := "Valor nao definido ou inconsistente"
						EndIf
					EndIf
				Case nY == 45 // validacao do campo Estado
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SA8")
						DbSetOrder(1)
						If !(DbSeek(xFilial("SA8")+cString)) 	 
							cString := "Valor nao definido ou inconsistente"
						EndIf
					EndIf
				Case nY == 49 .OR. nY == 52 .OR. nY == 53 // validacao do se existe vendedor
					cString = RTrim(cString) //Para espaços à direita não prejudicarem a validação
					If !Empty(cString)						
						If (nY > 49 .and. (aTable[Len(aTable)][49] == cString;
								.Or. Empty(aTable[Len(aTable)][49]))); //Se for o segundo ou terceiro vendedor, checar se é igual ao primeiro ou se o primeiro não está em branco
							.Or. ;
							(nY > 52 .and. (aTable[Len(aTable)][52] == cString;
								.Or. Empty(aTable[Len(aTable)][52]))) //Se for o terceiro vendedor, checar se não é igual ao segundo
							cString := "Valor nao definido ou inconsistente"
						
						Else
							//Busca estado valido
							DbSelectArea("SA1")
							DbSetOrder(1)
							If !(DbSeek(xFilial("SA1")+cString)) 	 
								cString := "Valor nao definido ou inconsistente"
							EndIf
						EndIf
					EndIf    
				Case nY == 50 //validação se existe transportadora
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SA1")
						If !(DbSeek(xFilial("SA1")+cString))
							cString := "Valor nao definido ou inconsistente"
						EndIf
					EndIf	
				Case nY == 51 //validação se existe condicao de pagamento
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SE6")
						If !(DbSeek(xFilial("SE6")+cString))
							cString := "Valor nao definido ou inconsistente"
						EndIf
					EndIf					
			End Case 			
			aAdd(aTable[Len(aTable)],cString) //adiciona ao array		
			cLine := Subs(cLine, nPosAtu + 1) //Corta o elemento adicionado ao array
		End
		
		If lErrorFile
			Exit
		Endif		
		
		nX++ // posicao do array
		         
		// verifica se existe inconsistencia no array
		For nI := 1 To Len(aTable[nx])
	 		If aTable[nX][nI] == "Valor nao definido ou inconsistente"
	 		    lConf := .F.
	 			Exit
	 		EndIf 
		Next
		        
		// caso nao existir inconsistencia executa a gravacao   
		If lConf 
			Begin transaction
			//abre a tabela SA1 para gravacao
			RecLock("SA1",.T.)		  
	              
			// Dados Cadastrais
			SA1->A1_FILIAL	:= xFilial("SA1")
			SA1->A1_PESSOA	:= Transform(aTable[nX][1],"@!")
			SA1->A1_NOME		:= Transform(aTable[nX][2],"@!")
			SA1->A1_IDENT		:= aTable[nX][3] 		 
			SA1->A1_CLIENTE	:= Transform(aTable[nX][4],"@!")
			SA1->A1_FORNEC	:= Transform(aTable[nX][5],"@!")
			SA1->A1_VEND		:= Transform(aTable[nX][6],"@!")		  	  		 
			SA1->A1_TPCGC		:= Transform(aTable[nX][7],"@!") 		  		  		 			
			SA1->A1_CGC		:= aTable[nX][8]
			SA1->A1_TIPO		:= aTable[nX][9]
			SA1->A1_END		:= Transform(aTable[nX][10],"@!")
			SA1->A1_CEP		:= aTable[nX][11]
			SA1->A1_BAIRRO	:= Transform(aTable[nX][12],"@!")			 		  	  		 	 		
			SA1->A1_MUN		:= Transform(aTable[nX][14],"@!") 		  		  		 
			SA1->A1_EST		:= Transform(aTable[nX][15],"@!")
			SA1->A1_INSCR		:= aTable[nX][16]
			SA1->A1_COMISS	:= Val(Transform(aTable[nX][17],"@E 99.99"))						
			SA1->A1_INSCRM	:= Transform(aTable[nX][18],"@!")
			SA1->A1_FAX		:= aTable[nX][19] 			
			SA1->A1_FONE		:= aTable[nX][20] 		  		 
			SA1->A1_CELULAR	:= aTable[nX][21] 	  	 
			SA1->A1_EMAIL		:= Transform(aTable[nX][22],"@!")
			SA1->A1_HPAGE		:= aTable[nX][23] 	  		 
			SA1->A1_FTP		:= Transform(aTable[nX][24],"@!")
			SA1->A1_TABELA	:= aTable[nX][25] 	  	 
			SA1->A1_NREDUZ	:= Transform(aTable[nX][26],"@!")			
			SA1->A1_CONTATO	:= aTable[nX][27] 	  	 		
			SA1->A1_OBSERV	:= Transform(aTable[nX][28],"@!")
			SA1->A1_COD_MUN	:= aTable[nX][29]			
			SA1->A1_PAIS		:= aTable[nX][30]						
			SA1->A1_REGIAO	:= Transform(aTable[nX][31],"@!")
			SA1->A1_ATIVO		:= aTable[nX][32]
			SA1->A1_TABELA	:= "001"
			SA1->A1_VENDE1	:= Transform(aTable[nX][49],"@!")
			SA1->A1_TRANSP	:= aTable[nX][50]			
			SA1->A1_COND		:= Transform(aTable[nX][51],"@!")
			//Thiago: Inserida avaliação condicional para não gerar erro
			//Com arquivos no layout antigo
			if Len(aTable[nX]) > 51
				SA1->A1_VENDE2	:= Transform(aTable[nX][52],"@!")
			Endif
			if Len(aTable[nX]) > 52
				SA1->A1_VENDE3	:= Transform(aTable[nX][53],"@!")
			Endif
			if Len(aTable[nX]) > 53
				SA1->A1_ENFE	:= Transform(aTable[nX][54],"@!")
			Endif
			if Len(aTable[nX]) > 54
				SA1->A1_TPFRETE	:= Transform(aTable[nX][55],"@!")
			Endif
			dbCommit()	
			MsUnLock()

			// Inclui endereço de cobrança
			If !Empty(aTable[nX][33])
				RecLock("SA2",.T.)		  
		              
				// Dados Cadastrais
				SA2->A2_FILIAL  := xFilial("SA2")
				SA2->A2_PESSOA	:= Transform(aTable[nX][1],"@!")  // Código do cliente
				SA2->A2_TIPO	:= "1"            // Tipo endereço de cobrança
				SA2->A2_SEQUEN  := "001"		  // Sequencia (sempre como 001)
				SA2->A2_END		:= Transform(aTable[nX][33],"@!") // Endereço
				SA2->A2_CEP		:= aTable[nX][34] // CEP
				SA2->A2_BAIRRO	:= Transform(aTable[nX][35],"@!") // Bairro
				SA2->A2_MUN		:= Transform(aTable[nX][36],"@!") // Municipio
				SA2->A2_EST		:= aTable[nX][37] // Estado
				SA2->A2_FONE	:= aTable[nX][38] // Fone
				SA2->A2_CONTATO	:= aTable[nX][39] // Contato
				SA2->A2_EMAIL	:= Transform(aTable[nX][40],"@!") // e-mail
					
				dbCommit()				
				MsUnLock()				
			EndIf

			// Inclui endereço de entrega
			If !Empty(aTable[nX][41])
				RecLock("SA2",.T.)		  
		              
				// Dados Cadastrais
				SA2->A2_FILIAL  := xFilial("SA2")
				SA2->A2_PESSOA	:= Transform(aTable[nX][1],"@!")  // Código do cliente
				SA2->A2_TIPO	:= "2"            // Tipo endereço de entrega
				SA2->A2_SEQUEN  := "001"		  // Sequencia (sempre como 001)
				SA2->A2_END		:= Transform(aTable[nX][41],"@!") // Endereço
				SA2->A2_CEP		:= aTable[nX][42] // CEP
				SA2->A2_BAIRRO	:= Transform(aTable[nX][43],"@!") // Bairro
				SA2->A2_MUN		:= Transform(aTable[nX][44],"@!") // Municipio
				SA2->A2_EST		:= aTable[nX][45] // Estado
				SA2->A2_FONE	:= aTable[nX][46] // Fone
				SA2->A2_CONTATO	:= aTable[nX][47] // Contato
				SA2->A2_EMAIL	:= Transform(aTable[nX][48],"@!") // e-mail
					
				dbCommit()				
				MsUnLock()				
			EndIf
			
			End Transaction			
		Else // caso existir inconsistencia executa a gravacao no _x.csv
			For nI := 1 To Len(aTable[nx])
				cResStr := aTable[nX][nI] + If(nI==Len(aTable[nx]),"",";")			
				oWriter:Write(cResStr) // grava no arquivo _x.csv a linha inconsistente												                         									
			Next														                         													  
			oWriter:Write(Chr(13) + Chr(10)) // nova linha                
		EndIf        
		
	End

	oWriter:Close() // finaliza o arquivo _x.csv de gravacao
	oReader:Close()
	
	cCaminho := HtmlFName(Substr(cArq,1,Len(cArq)-4)+"_x.csv")
	
	DEFINE MSDIALOG oDlg FROM 150,220 TO 388,640 TITLE STR0071 PIXEL
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	                                                         
	@ 1,2 SAY STR0075 of oDlg  //"Esta rotina gerou o seguinte arquivo em:"
	@ 2,2 SAY Substr(cCaminho,1,51) of oDlg FONT oBold // Arquivo
	@ 3,2 SAY Substr(cCaminho,52,Len(cCaminho)) of oDlg FONT oBold // Arquivo	
	@ 4,2 SAY STR0076 of oDlg  //"Utilize este arquivo para simples conferência ou no caso de correção da(s)"
	@ 5,2 SAY STR0077 of oDlg  //"linha(s)  inválida(s).  Use como referência o(s) campo(s)  com o conteú do"
	@ 6,2 SAY STR0078 of oDlg  //"'Valor nao definido ou inconsistente' para identificação dos erros."                         
	
	@100,157 BUTTON STR0079 SIZE 35 ,10   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL //'<< Ok >>'
	
	ACTIVATE MSDIALOG oDlg //CENTERED		
EndIf
   
Return( .T. ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IE        ³ Autor ³Fabio Alves Silva      ³ Data ³09/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de validacao do digito verificador da IE             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: Indica se a Inscricao estadual eh valida              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da Inscricao estadual                         ³±±
±±³          ³ExpL2: Unidade Federativa                                   ³±±
±±³          ³ExpL3: Indica se o help devera ser demonstrado         (OPC)³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#DEFINE TCD_UF     01
#DEFINE TCD_TAM    02
#DEFINE TCD_FATF   03
#DEFINE TCD_DVXROT 04
#DEFINE TCD_DVXMD  05
#DEFINE TCD_DVXTP  06
#DEFINE TCD_DVYROT 07
#DEFINE TCD_DVYMD  08
#DEFINE TCD_DVYTP  09
#DEFINE TCD_DIG14  10
#DEFINE TCD_DIG13  11
#DEFINE TCD_DIG12  12
#DEFINE TCD_DIG11  13
#DEFINE TCD_DIG10  14
#DEFINE TCD_DIG09  15
#DEFINE TCD_DIG08  16
#DEFINE TCD_DIG07  17
#DEFINE TCD_DIG06  18
#DEFINE TCD_DIG05  19
#DEFINE TCD_DIG04  20
#DEFINE TCD_DIG03  21
#DEFINE TCD_DIG02  22
#DEFINE TCD_DIG01  23
#DEFINE TCD_CRIT   24

Function IE(cIE,cUF,lHelp)

Local aPesos   := {}
Local aDigitos := {}
Local aCalculo := {}
Local aMi      := {}
Local nX       := 0
Local nY       := 0
Local nDVX     := 0
Local nDVY     := 0
Local nPUF     := 0
Local nPPeso   := 0
Local nSomaS   := 0
Local cDigito  := ""
Local cDVX     := ""
Local cDVY     := ""
Local lRetorno := .T.
Local cIEOrig  := cIE

DEFAULT lHelp := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o codigo da Inscricao Estadual                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIE := AllTrim(cIE)
cIE := StrTran(cIE,".","")
cIE := StrTran(cIE,"/","")
cIE := StrTran(cIE,"-","")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Tabela de Calculo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cIEOrig) .And. Empty(cIE) .And. !Empty(cUF)
	lRetorno := .F.
EndIf
If !Empty(cIE) .And. !"ISENT"$cIE .And. lRetorno
	aadd(aCalculo,{"AC",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","=1","09","09","09","09","09","09","DVX",{||Len(cIE)==09}})
	aadd(aCalculo,{"AC",13,00,"E ",11,"P02","E ",11,"P01","--","=0","=1","09","09","09","09","09","09","09","09","09","DVX","DVY",{||Len(cIE)==13}})
	aadd(aCalculo,{"AL",09,00,"BD",11,"P01","  ",00,"   ","--","--","--","--","--","=2","=4","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"AP",09,00,"CE",11,"P01","  ",00,"   ","--","--","--","--","--","=0","=3","09","09","09","09","09","09","DVX",{||cIE<="030170009"}})
	aadd(aCalculo,{"AP",09,01,"CE",11,"P01","  ",00,"   ","--","--","--","--","--","=0","=3","09","09","09","09","09","09","DVX",{||cIE>="030170010".And.cIE<="030190229"}})
	aadd(aCalculo,{"AP",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","=3","09","09","09","09","09","09","DVX",{||cIE>="030190230"}})
	aadd(aCalculo,{"AM",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"BA",08,00,"E ",10,"P02","E ",10,"P03","--","--","--","--","--","--","09","09","09","09","09","09","DVY","DVX",{||SubStr(cIE,1,1)$"0123458" .AND. Len( cIE )==8}})
	aadd(aCalculo,{"BA",08,00,"E ",11,"P02","E ",11,"P03","--","--","--","--","--","--","09","09","09","09","09","09","DVY","DVX",{||SubStr(cIE,1,1)$"679".AND. Len( cIE )==8}})
	aadd(aCalculo,{"BA",09,00,"E ",10,"P02","E ",10,"P03","--","--","--","--","--","09","09","09","09","09","09","09","DVY","DVX",{||SubStr(cIE,2,1)$"0123458" .AND. Len( cIE )==9}})	
	aadd(aCalculo,{"BA",08,00,"E ",11,"P02","E ",11,"P03","--","--","--","--","--","09","09","09","09","09","09","09","DVY","DVX",{||SubStr(cIE,2,1)$"679".AND. Len( cIE )==9}})
	aadd(aCalculo,{"CE",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"DF",13,00,"E ",11,"P02","E ",11,"P01","--","=0","=7","=345","09","09","09","09","09","09","09","09","DVX","DVY",{|| Len(cIE)==12 .OR. (Len(cIE)==13 .AND. SubStr(cIE,3,1)  $ "345")}})		
	aadd(aCalculo,{"DF",13,00,"E ",11,"P02","E ",11,"P01","--","=0","=7","09","09","09","09","09","09","09","09","09","DVX","DVY",{|| Len(cIE)==13 .AND. !SubStr(cIE,3,1)  $ "345"}})		
	aadd(aCalculo,{"ES",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","09","09","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"GO",09,01,"F ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=015","09","09","09","09","09","09","DVX",{||cIE>="101031050".And.cIE<="101199979"}})
	aadd(aCalculo,{"GO",09,00,"F ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=015","09","09","09","09","09","09","DVX",{||!(cIE>="101031050".And.cIE<="101199979")}})
	aadd(aCalculo,{"MA",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=2","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"MT",11,00,"E ",11,"P01","  ",00,"   ","--","--","--","09","09","09","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"MS",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=2","=8","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"MG",13,00,"AE",10,"P10","E ",11,"P11","--","09","09","09","09","09","09","09","09","09","09","09","DVX","DVY",{||SubStr(cIE,1,1)<>"P"}})
	aadd(aCalculo,{"MG",09,00,"  ",00,"P09","  ",00,"   ","--","--","--","--","--","=P","=R","09","09","09","09","09","09","09",{||SubStr(cIE,1,1)=="P"}})
	aadd(aCalculo,{"PA",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=5","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"PB",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=6","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"PR",10,00,"E ",11,"P09","E ",11,"P08","--","--","--","--","09","09","09","09","09","09","09","09","DVX","DVY",{||.T.}})
	aadd(aCalculo,{"PE",14,01,"E ",11,"P07","  ",00,"   ","=1","=8","19","09","09","09","09","09","09","09","09","09","09","DVX",{||Len(cIE)==14}})
	aadd(aCalculo,{"PE",09,00,"E ",11,"P02","E ",11,"P01","--","--","--","--","--","09","09","09","09","09","09","09","DVX","DVY",{||Len(cIE)==9}})				
	aadd(aCalculo,{"PI",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=9","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"RJ",08,00,"E ",11,"P08","  ",00,"   ","--","--","--","--","--","--","=1789","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"RN",09,00,"BD",11,"P01","  ",00,"   ","--","--","--","--","--","=2","=0","09","09","09","09","09","09","DVX",{||Len(cIE)==9}})
	aadd(aCalculo,{"RN",10,00,"BD",11,"P11","  ",00,"   ","--","--","--","--","=2","=0","09","09","09","09","09","09","09","DVX",{||Len(cIE)==10}})
	aadd(aCalculo,{"RS",10,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","09","09","09","09","09","09","09","09","09","DVX",{||Len(cIE)==10}})
	aadd(aCalculo,{"RO",09,01,"E ",11,"P04","  ",00,"   ","--","--","--","--","--","19","09","09","09","09","09","09","09","DVX",{||Len(cIE)==9}})
	aadd(aCalculo,{"RO",14,01,"E ",11,"P01","  ",00,"   ","09","09","09","09","09","09","09","09","09","09","09","09","09","DVX",{||Len(cIE)==14}})
	aadd(aCalculo,{"RR",09,00,"D ",09,"P05","  ",00,"   ","--","--","--","--","--","=2","=4","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"SC",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","09","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"SP",12,00,"D ",11,"P12","D ",11,"P13","--","--","09","09","09","09","09","09","09","09","DVX","09","09","DVY",{||SubStr(cIE,1,1)<>"P"}})
	aadd(aCalculo,{"SP",13,00,"D ",11,"P12","  ",00,"   ","--","=P","09","09","09","09","09","09","09","09","DVX","09","09","09",{||SubStr(cIE,1,1)=="P"}})
	aadd(aCalculo,{"SE",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","09","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"TO",11,00,"E ",11,"P06","  ",00,"   ","--","--","--","=2","=9","09","=1239","09","09","09","09","09","09","DVX",{||.T.}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem da Tabela de Pesos                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aPesos,{06,05,04,03,02,09,08,07,06,05,04,03,02,00}) //01
	aadd(aPesos,{05,04,03,02,09,08,07,06,05,04,03,02,00,00}) //02
	aadd(aPesos,{06,05,04,03,02,09,08,07,06,05,04,03,00,02}) //03
	aadd(aPesos,{00,00,00,00,00,00,00,00,06,05,04,03,02,00}) //04
	aadd(aPesos,{00,00,00,00,00,01,02,03,04,05,06,07,08,00}) //05
	aadd(aPesos,{00,00,00,09,08,00,00,07,06,05,04,03,02,00}) //06
	aadd(aPesos,{05,04,03,02,01,09,08,07,06,05,04,03,02,00}) //07
	aadd(aPesos,{08,07,06,05,04,03,02,07,06,05,04,03,02,00}) //08
	aadd(aPesos,{07,06,05,04,03,02,07,06,05,04,03,02,00,00}) //09
	aadd(aPesos,{00,01,02,01,01,02,01,02,01,02,01,02,00,00}) //10
	aadd(aPesos,{00,03,02,11,10,09,08,07,06,05,04,03,02,00}) //11
	aadd(aPesos,{00,00,01,03,04,05,06,07,08,10,00,00,00,00}) //12
	aadd(aPesos,{00,00,03,02,10,09,08,07,06,05,04,03,02,00}) //13
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao dos digitos da inscricao estadual                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPUF := aScan(aCalculo,{|x| x[TCD_UF] == cUF .And. Eval(x[TCD_CRIT])})
	If nPUF <> 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Validacao do Tamanho da inscricao estadual                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case 
			Case aCalculo[nPUF][2] <> Len(cIE) .And. cUF == "TO"
				cIE := SubStr(cIe,1,2)+"01"+SubStr(cIe,3)
		EndCase
		nY := TCD_DIG01+1
		For nX := Len(cIE) To 1 STEP - 1
			cDigito := SubStr(cIE,nX,1)	
			nY--
			Do Case
			Case SubStr(aCalculo[nPUF][nY],1,2)=="DV"
				If IsAlpha(cDigito) .Or. IsDigit(cDigito)
					If SubStr(aCalculo[nPUF][nY],1,3)=="DVX"
						cDVX := cDigito
					Else
						cDVY := cDigito
					EndIf
				Else
					lRetorno := .F.
				EndIf
			Case SubStr(aCalculo[nPUF][nY],1,2)=="--"
				lRetorno := .F.
				Exit
			Case SubStr(aCalculo[nPUF][nY],1,1)=="="
				If !cDigito $ SubStr(aCalculo[nPUF][nY],2)
					lRetorno := .F.
					Exit
				EndIf
			OtherWise
				If !(cDigito >= SubStr(aCalculo[nPUF][nY],1,1) .And. cDigito <= SubStr(aCalculo[nPUF][nY],2,1))
					lRetorno := .F.
					Exit
				EndIf
			EndCase
			aadd(aDigitos,cDigito)
		Next nX
	Else
		lRetorno := .F.		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculo do digito verificador DVX                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno
		nPPeso := Val(SubStr(aCalculo[nPUF][TCD_DVXTP],2))
		nSomaS := 0
		aMI    := {}
		For nX := 1 To Len(aDigitos)
			aadd(aMi,Val(aDigitos[nX])*aPesos[nPPeso][15-nX])
			nSomaS += Val(aDigitos[nX])*aPesos[nPPeso][15-nX]
		Next nX	
		If "A"$aCalculo[nPUF][TCD_DVXROT]
			For nX := 1 To Len(aMi)				
				nSomaS += Int(aMi[nX] / 10)
			Next nX
		EndIf
		If "B"$aCalculo[nPUF][TCD_DVXROT]
			nSomaS *= 10
		EndIf
		If "C"$aCalculo[nPUF][TCD_DVXROT]
			nSomaS += 5+4*aCalculo[nPUF][TCD_FATF]
		EndIf
		If "D"$aCalculo[nPUF][TCD_DVXROT]
			nDVX := Mod(nSomaS,aCalculo[nPUF][TCD_DVXMD])
		EndIf
		If "E"$aCalculo[nPUF][TCD_DVXROT]
			nDVX := aCalculo[nPUF][TCD_DVXMD]-Mod(nSomaS,aCalculo[nPUF][TCD_DVXMD])
		EndIf
		If "F"$aCalculo[nPUF][TCD_DVXROT]
			nDVX := aCalculo[nPUF][TCD_DVXMD]-Mod(nSomaS,aCalculo[nPUF][TCD_DVXMD])
			If nDVX == 11
				nDVX := 0
			EndIf
			If nDVX == 10
				nDVX := aCalculo[nPUF][TCD_FATF]
			EndIf
		EndIf
		If nDVX == 10
			nDVX := 0
		EndIf
		If nDVX == 11
			nDVX := aCalculo[nPUF][TCD_FATF]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo do digito verificador DVY                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aCalculo[nPUF][TCD_DVYROT])
			nPPeso := Val(SubStr(aCalculo[nPUF][TCD_DVYTP],2))
			nSomaS := 0
			aMi    := {}
			For nX := 1 To Len(aDigitos)
				aadd(aMi,Val(aDigitos[nX])*aPesos[nPPeso][15-nX])
				nSomaS += Val(aDigitos[nX])*aPesos[nPPeso][15-nX]
			Next nX	
			If "A"$aCalculo[nPUF][TCD_DVYROT]
				For nX := 1 To Len(aMi)				
					nSomaS += Int(aMi[nX] / 10)
				Next nX
			EndIf
			If "B"$aCalculo[nPUF][TCD_DVYROT]
				nSomaS *= 10
			EndIf
			If "C"$aCalculo[nPUF][TCD_DVYROT]
				nSomaS *= 5+4*aCalculo[nPUF][TCD_FATF]
			EndIf
			If "D"$aCalculo[nPUF][TCD_DVYROT]
				nDVY := Mod(nSomaS,aCalculo[nPUF][TCD_DVYMD])
			EndIf
			If "E"$aCalculo[nPUF][TCD_DVYROT]
				nDVY := aCalculo[nPUF][TCD_DVYMD]-Mod(nSomaS,aCalculo[nPUF][TCD_DVYMD])
			EndIf
			If nDVY == 10
				nDVY := 0
			EndIf
			If nDVY == 11
				nDVY := aCalculo[nPUF][TCD_FATF]
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificacao dos digitos calculados                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Val(cDVX) <> nDVX .Or. Val(cDVY) <> nDVY
			lRetorno := .F.
		EndIf
	EndIf
EndIf
If !lRetorno .And. lHelp
   HELP(2,"IE",STR0083,STR0084)
EndIf
Return(lRetorno) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010VlDC      ºAutor  ³Fluvio        º Data ³  02/29/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida campo Limite de Credito.                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1A010VlDC()
Local lRet := .T.
Local aPswRet

If IsAdmin(cUsuario())
	cVerPemite := "S"
Else
	aPswRet    := PswRet()
	
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		aPswRet    := aPswRet[2]
	EndIf
	cVerPemite := If(Len(aPswRet) >= 5, Substr(aPswRet[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",2,3),1),"N")
EndIf	

If M->A1_CREDITO <> "S" .And. M->A1_LIMCRED <> 0
	lRet := .F.
	Help(2,"Limite de Crédito",STR0089,STR0090)
	M->A1_LIMCRED := 0
Endif	        

If M->A1_LIMCRED > 0 .And. M->A1_LIMCRED <> SA1->A1_LIMCRED .And. cVerPemite != "S"
	lRet := .F.
	Help(2,"Limite de Crédito",STR0091,STR0092)
	M->A1_LIMCRED := SA1->A1_LIMCRED
EndIf

Return(lRet)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010CONCºAutor  ³Fluvio              º Data ³  02/29/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida campo Consiste Credito.                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                        
Function M1A010CONC()
Local lRet := .T.
Local aPswRet    := PswRet()

//Se está com novo patch de lib
If FindFunction("FWPoliceLoad")
	aPswRet    := aPswRet[2]
EndIf

If IsAdmin(cUsuario())
	cVerPemite := "S"
Else
	cVerPemite := If(Len(aPswRet) >= 5, Substr(aPswRet[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",2,3),1),"N")
EndIf

If cVerPemite <> "S" //permissao
	If Inclui // SE INCLUI E O USUARIO NAO TIVER PERMISSAO, E SEMPRE NAO
		If M->A1_CREDITO != "N"
			lRet := .F.
			Help(2,"Limite de Crédito",STR0091,STR0092)
		Endif
	ElseIf M->A1_CREDITO <> SA1->A1_CREDITO 
		lRet := .F.
		Help(2,"Limite de Crédito",STR0091,STR0092)
	Endif
EndIf

Return(lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncContas ºAutor  ³Rafael Almeida      º Data ³  13/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro de contas de favorecido                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                        
Function IncContas(cCodPes,cNomPes)
/**********************************
*
*
***/      
Local aAreaOld	:= GetArea()  
Local aCmpEdit	:= {}
Local aIndex 	:= {}
Local aHeadAux	:= {}     
Local aColsAux	:= {}
Local nOpc		:= Iif(Inclui .Or. Altera,3,2)   
Local nXi		:= 1
Local oDialog          
Local cIndexKey := ""
Local cCpoChave := "" 
Local cCampo 	:= "" 
Local cIniPad	:= ""   
Local cTipo		:= "D" 
Local oWnd		:= GetMainWnd()

Default cCodPes	:= ""
Default cNomPes	:= ""

Private oGetContas    
Private nOpcao := 0

If Empty(cCodPes)
	MsgStop(OemToAnsi("Preencha o campo código no cadastro de pessoas!"))
	Return Nil
EndIf                                                            

dbSelectArea('SAZ')
cIndexKey := SAZ->(IndexKey())
aIndex := StrTokArr(cIndexKey,"+")
cCpoChave := aIndex[2]	

For nXi := 1 to fCount()     
	cCampo := FieldName(nXi)
	If !(cCampo $ 'AZ_FILIAL')
		If !(cCampo $ 'AZ_PESSOA/AZ_NOMFAVO')

			Aadd(aCmpEdit,cCampo)
	
			Aadd(aHeadAux,{	FieldDic(cCampo,SD_FTITLE,'SAZ'),;
					FieldDic(cCampo,SD_FFIELD,'SAZ'),;
					Iif(Left(FieldDic(cCampo,SD_FPICTURE,'SAZ'),1)<>"F",FieldDic(cCampo,SD_FPICTURE,'SAZ'),&(FieldDic(cCampo,SD_FPICTURE,'SAZ'))),;
					FieldDic(cCampo,SD_FSIZE,'SAZ'),;
					FieldDic(cCampo,SD_FDECIMAL,'SAZ'),;
					Iif(cTipo=="T".And.cCpoChave==cCampo,FieldDicT(cCampo,2,'SAZ'),FieldFunction(FieldDic(cCampo,SD_FVALID,'SAZ'),VM_INSERT)),;
					"",;
					FieldDic(cCampo,SD_FTYPE,'SAZ'),;
					FieldDic(cCampo,SD_FCONPAD,'SAZ'),;              
					"",;
					FieldDic(cCampo,SD_FCOMBOBOX,'SAZ'),;    
					FieldDic(cCampo,SD_FINITPAD,'SAZ'),;
					.F.,;
					FieldDic(cCampo,SD_FVISUAL,'SAZ'),;
					FieldFunction(FieldDic(cCampo,SD_FWHEN,'SAZ'),VM_INSERT),;
					AClone(FieldDic(cCampo,SD_FTRIGGER,'SAZ'))})
		Else
			cIniPad := Iif(cCampo $ 'AZ_PESSOA',cCodPes,cNomPes)  
			
			Aadd(aHeadAux,{	FieldDic(cCampo,SD_FTITLE,'SAZ'),;
				FieldDic(cCampo,SD_FFIELD,'SAZ'),;
				Iif(Left(FieldDic(cCampo,SD_FPICTURE,'SAZ'),1)<>"F",FieldDic(cCampo,SD_FPICTURE,'SAZ'),&(FieldDic(cCampo,SD_FPICTURE,'SAZ'))),;
				FieldDic(cCampo,SD_FSIZE,'SAZ'),;
				FieldDic(cCampo,SD_FDECIMAL,'SAZ'),;
				Iif(cTipo=="T".And.cCpoChave==cCampo,FieldDicT(cCampo,2,'SAZ'),FieldFunction(FieldDic(cCampo,SD_FVALID,'SAZ'),VM_INSERT)),;
				"",;
				FieldDic(cCampo,SD_FTYPE,'SAZ'),;
				FieldDic(cCampo,SD_FCONPAD,'SAZ'),;              
				"",;
				FieldDic(cCampo,SD_FCOMBOBOX,'SAZ'),;    
				'"'+cIniPad+'"',;
				.F.,;
				FieldDic(cCampo,SD_FVISUAL,'SAZ'),;
				FieldFunction(FieldDic(cCampo,SD_FWHEN,'SAZ'),VM_INSERT),;
				AClone(FieldDic(cCampo,SD_FTRIGGER,'SAZ'))})
		EndIf
	EndIf
		
Next 

RegToMemory('SAZ',.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(.T.,.F.,200)
aObjects := {} 

AAdd( aObjects, { 40, 100 , .T., .F. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )
nLinMax := 0
	
DEFINE MSDIALOG oDialog TITLE OemToAnsi("Contas de Favorecidos") From aSize[7],0 to aSize[6]/2,aSize[5]/2 of oWnd PIXEL //Cadastro de Favorecidos
oDialog:lMaximized := .F.	

//                              nTop,        nLeft,        nBottom,       nRight,           uAlias,  nMode, aAlter, aNotUsed   ,cLinhaOk         ,cTudoOk          ,cIniCpos,lDeleta ,nFreeze  ,lEmpty        ,nMax,cFieldOk,cSuperDel    ,cDelOk,oWnd
oGetContas := MsGetDados():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,4]/2,aPosObj[1,4]/2,	aHeadAux,nOpc,aCmpEdit,,"FContaOk(1)","FContaOk(2)",, Iif(Inclui .Or. Altera,.T.,.F.),,,,,,,)

If !Empty(aColsCta)
	oGetContas:aCols:= aClone(aColsCta)
Else
    oGetContas:aCols := MontaAcols(aHeadAux,cCodPes,cNomPes)
EndIf

oGetContas:Refresh()  
aColsAux := oGetContas:aCols 

If nOpcao == 1
	oDialog:End()    
EndIf

ACTIVATE MSDIALOG oDialog ON INIT ( Enchoicebar( oDialog, { || Iif(FContaOk(2),oDialog:End(),nOpcao := 0) }, { || oDialog:End() } ) ,,oGetContas:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT )

If nOpcao == 1
	aHeadCta := aHeadAux
	aColsCta := aColsAux
EndIf

RestArea(aAreaOld)

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaAcols ºAutor  ³Rafael Almeida     º Data ³  13/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta aCols do cadastro de contas de favorecido.            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
Static Function MontaAcols(aHead,cCodPes,cNomPes)
/************************************************
*
*
***/                
Local aAreaOld 	:= GetArea()
Local aCols 	:= {} 
Local cChave  	:= ""
Local nIndice 	:= 0
Local nTamChave	:= 0 
Local nCont		:= 0

Default aHead	:= {}            
Default cCodPes := ""
Default cNomPes := ""

dbSelectArea('SAZ')
dbSetOrder(3)
cChave  	:= xFilial("SAZ")+cCodPes
nIndice 	:= SAZ->(IndexOrd())
nTamChave	:= Len(cChave)

SAZ->(dbSeek(cChave))
If SAZ->(!Eof())
 	cChavAuxi := Left(&(('SAZ')->(IndexKey())),nTamChave)
	While !Eof() .And. cChavAuxi == cChave
		Aadd(aCols,Array(Len(aHead)+1))
		For nCont := 1 To Len(aHead)
			If ( aHead[nCont][10] <> "V" )
				aCols[Len(aCols),nCont] := ('SAZ')->(FieldGet(FieldPos(aHead[nCont][2])))
			EndIf
		Next nCont
		aCols[Len(aCols),Len(aHead)+1] := .F.
		dbSelectArea('SAZ')
		dbSkip()
 		cChavAuxi := Left(&(('SAZ')->(IndexKey())),nTamChave)
	EndDo                              
Else
	aadd(aCols,Array(Len(aHead)+1))
	For nCont := 1 To Len(aHead)
		If ( aHead[nCont][10] <> "V" )   
			If (aHead[nCont][2] $ 'AZ_PESSOA/AZ_NOMFAVO')   
				aCols[Len(aCols),nCont] :=&(aHead[nCont][12])
			Else
				aCols[Len(aCols),nCont] := CriaVar('SAZ',aHead[nCont][2],.T.)
			EndIf
		EndIf
	Next nCont
	aCols[Len(aCols),Len(aHead)+1] := .F.  
	
EndIf
RestArea(aAreaOld)

Return aCols


Function FContaOk(nTipo)
/*************************
*
*
***/
Local lRetorno := .T.                      
Local nXi := 0
Local nXj := 0               
Local nLinAtu	:= oGetContas:nAt
Local nPosBanco	:= aScan(oGetContas:aHeader,{|x|Alltrim(x[2])=="AZ_BANCO"})
Local nPosAgenc	:= aScan(oGetContas:aHeader,{|x|Alltrim(x[2])=="AZ_AGENCIA"})
Local nPosConta	:= aScan(oGetContas:aHeader,{|x|Alltrim(x[2])=="AZ_CONTA"})
Local nTamAHead	:= Len(oGetContas:aHeader)
Local cBanco	:= oGetContas:aCols[nLinAtu][nPosBanco]
Local cAgencia	:= oGetContas:aCols[nLinAtu][nPosAgenc]
Local cConta 	:= oGetContas:aCols[nLinAtu][nPosConta]       

Default nTipo := 0

If nTipo == 1
	For nXi :=  1 To Len(oGetContas:aCols)
		If !oGetContas:aCols[nXi][Len(oGetContas:aHeader)+1]
			If	Upper(AllTrim(oGetContas:aCols[nXi][nPosBanco])) == Upper(AllTrim(cBanco)).And.;
				Upper(AllTrim(oGetContas:aCols[nXi][nPosAgenc])) == Upper(AllTrim(cAgencia)).And.;
				Upper(AllTrim(oGetContas:aCols[nXi][nPosConta])) == Upper(AllTrim(cConta)).And.;
				nLinAtu <> nXi .And. (oGetContas:aCols[nXi][nTamAHead+1] == .F.)
				
				If 	(oGetContas:aCols[nXi][nTamAHead+1] == .F.)
					MsgStop("Conta já cadastrada!")
					Return .F.
				EndIf	
			EndIf 
			    
			If	(Empty(oGetContas:aCols[nLinAtu][nPosBanco]).Or.;
				Empty(oGetContas:aCols[nLinAtu][nPosAgenc]) .Or.;
				Empty(oGetContas:aCols[nLinAtu][nPosConta])).And.;   
				!oGetContas:aCols[nLinAtu][Len(oGetContas:aHeader)+1]           
			
				MsgStop("Os campos de Banco, Agencia, Conta são obrigatórios!")  
				Return .F.
			EndIf       			
		EndIf
	Next                                         
Else                      
	For nXi := 1 To Len(oGetContas:aCols)
		If !oGetContas:aCols[nXi][Len(oGetContas:aHeader)+1]
			For nXj := 1  To Len(oGetContas:aCols)            
				If !oGetContas:aCols[nXj][Len(oGetContas:aHeader)+1]
					If 	oGetContas:aCols[nXi][nPosBanco] == oGetContas:aCols[nXj][nPosBanco] .And.;
						oGetContas:aCols[nXi][nPosAgenc] == oGetContas:aCols[nXj][nPosAgenc] .And.;
						oGetContas:aCols[nXi][nPosConta] == oGetContas:aCols[nXj][nPosConta] .And.;
						nXi <> nXj       
		
						MsgStop("Existem contas duplicadas: "+oGetContas:aCols[nXi][nPosBanco]+"/"+oGetContas:aCols[nXi][nPosAgenc]+;
						"/"+oGetContas:aCols[nXi][nPosConta] )  
						Return .F.					
					Endif
				EndIf
			Next		            
			If	Empty(oGetContas:aCols[nXi][nPosBanco]).Or.;
				Empty(oGetContas:aCols[nXi][nPosAgenc]) .Or.;
				Empty(oGetContas:aCols[nXi][nPosConta])              
			
				MsgStop("Os campos de Banco, Agencia, Conta são obrigatórios!")  
				Return .F.		
			EndIf       			
		EndIf		
	Next
EndIf

nOpcao := 1

Return lRetorno 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA010Cont  ºAutor  ³Rafael Almeida     º Data ³  13/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida dados da getdados do cadastro de contas de favorecidoº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
Function FA010Cont()
/***************************
*
*
***/
Local aAreaOld	:= GetArea() 

Local cFilSe8	:= xFilial("SE8")

Local nXi 		:= 1
Local nXj 		:= 1
Local nPosBanco	:= aScan(aHeadCta,{|x|Alltrim(x[2])=="AZ_BANCO"})
Local nPosAgenc	:= aScan(aHeadCta,{|x|Alltrim(x[2])=="AZ_AGENCIA"})
Local nPosConta	:= aScan(aHeadCta,{|x|Alltrim(x[2])=="AZ_CONTA"})

dbSelectArea('SAZ')                  
dbSetOrder(1)

dbSelectArea("SE8")
dbSetOrder(1)

For nXi := 1 To Len(aColsCta)
	If (aColsCta[nXi][Len(aHeadCta)+1] == .F.) 
		SAZ->(dbSeek(xFilial('SAZ')+aColsCta[nXi][nPosBanco]+aColsCta[nXi][nPosAgenc]+aColsCta[nXi][nPosConta]))
		RecLock('SAZ',SAZ->(Eof()))
		For nXj := 1 To Len(aHeadCta)
		    If aHeadCta[nXj][2] # 'AZ_FILIAL'
				FieldPut(FieldPos(aHeadCta[nXj][2]),aColsCta[nXi][nXj])
	        Else
				SAZ->AZ_FILIAL := xFilial('SAZ') 
			EndIf
		Next
		SAZ->(MsUnlock())
	Else 
		If SmCanDel(.T.,{	{"SE5",2,.T.},;
							{"SE1",1,.F.,{|| SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA == SAZ->AZ_BANCO+SAZ->AZ_AGENCIA+SAZ->AZ_CONTA }},;
							{"SEP",1,.F.,{|| SEP->EP_BANCO+SEP->EP_AGENCIA+SEP->EP_CONTA == SAZ->AZ_BANCO+SAZ->AZ_AGENCIA+SAZ->AZ_CONTA }},;
							{"SE2",1,.F.,{|| SE2->E2_BANCO+SE2->E2_AGENCIA+SE2->E2_CONTA == SAZ->AZ_BANCO+SAZ->AZ_AGENCIA+SAZ->AZ_CONTA }} },SAZ->AZ_BANCO+SAZ->AZ_AGENCIA+SAZ->AZ_CONTA, "SAZ")
	
			SAZ->(dbSeek(xFilial('SAZ')+aColsCta[nXi][nPosBanco]+aColsCta[nXi][nPosAgenc]+aColsCta[nXi][nPosConta]))
			If SAZ->(!Eof())        
				RecLock("SAZ",.F.,.T.)
				SAZ->(dbDelete()) 
				SAZ->(MsUnlock()) 	
			
				SE8->(dbSeek(cFilSe8+aColsCta[nXi][nPosBanco]+aColsCta[nXi][nPosAgenc]+aColsCta[nXi][nPosConta]))
				While !SE8->( Eof() ) .And. cFilSe8 == SE8->E8_FILIAL .And. SAZ->AZ_BANCO+SAZ->AZ_AGENCIA+SAZ->AZ_CONTA == SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA
					RecLock("SE8",.F.,.T.)
					SE8->( dbDelete() ) 
					SE8->( MsUnlock() ) 
					SE8->( dbSkip() ) 
				EndDo 
			EndIf

		EndIf
	EndIf
	
Next        

aHeadCta := {}
aColsCta := {}

RestArea(aAreaOld)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010TOK ºAutor  ³Fluvio              º Data ³  11/17/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação da inclusão e alteração.                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM1A010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010TOK(nOpc, oMdl)
Local lRet       := .T.           
Local cCgc       := ""
Local cIni

If type("cForcetipo") == "U"
	cForcetipo := "P"
EndIf

DbSelectArea("SA1")
DbSetOrder(1)

If nOpc == 3 .Or. nOpc == 4 //Inclusão ou alteração
	If lRet .And. (!Empty(oMdl) .Or. IsInCallStack({"SM1A010","SM2A230","SM4M400"}))
		If M->A1_VEND  == "S" .And. Empty(M->A1_ALBAIXA+M->A1_ALEMISS)
			Help(2,"",STR0097,STR0098)//"Campos %Pg.Emis e %Pg.Baix não preenchidos","A soma dos campos %Pg.Emis e %Pg.Baix deve ser igual a 100."
			lRet := .F.
		EndIf
		
		// Valida se os vendedores são iguais
		If lRet 
			lRet := VldVendMov(M->A1_VENDE1,M->A1_VENDE2,M->A1_VENDE3)
		EndIf
	
		If lRet 
			lRet := VldVendMov(M->A1_VENDE2,M->A1_VENDE3, M->A1_VENDE1)
		EndIf
	
		If lRet 
			lRet := VldVendMov(M->A1_VENDE3, M->A1_VENDE1, M->A1_VENDE2)
		EndIf
	EndIf
	
	//A validação só será efetuada para os vendedores caso o campo A1_CLIENTE ou A1_FOENC forem iguais a S=SIM.
	If lRet .And. !(M->A1_VEND == "S" .And. M->A1_FORNEC == "N" .And. M->A1_CLIENTE == "N")
		IF (Empty(M->A1_PAIS) .Or. M->A1_PAIS != "1058") .And. (M->A1_EST != "EX" .Or. M->A1_COD_MUN != "99999")
			Help(2,"",STR0142,STR0128)
			lRet := .F.
		EndIf
			
		IF lRet .And. (M->A1_CALCSUF == "S") .And. Empty(M->A1_SUFRAMA)
			Help(2,"",STR0129,STR0130)
			lRet := .F.
		EndIf	
		
		cCgc := JustChars(M->A1_CGC, "0123456789")
		IF lRet .And. !(M->A1_EST == "EX") .And. GetMv("MV_OBRICGC")== "1"
			If Empty(cCgc) .Or. Empty(M->A1_TPCGC)
				Help(2,"",STR0131,STR0132)
				lRet := .F.
			EndIf
		EndIf	
		lRet := lRet .And. ValidEnd(M->A1_END)
	
	
		If lRet .And. (Empty(M->A1_END) .Or. Empty(M->A1_BAIRRO) .Or. Empty(M->A1_MUN) .Or. Empty(M->A1_EST)) ;
			.And. !SmMVCYesNo(oMdl, "Para transmissão de NFe/NFSe, todos os campos de endereço precisam estar preenchidos." ;
						+" Você pode completar o cadastro posteriormente, Deseja prosseguir?")
			//
			SmHelp(2,"BANCO","Nem todos os campos de endereço foram preenchidos", "Para envio de NFe/NFSe, todos os campos de endereço devem ser informados") // "Defina um layout do boleto para o banco padrão do sistema.","Preencha o campo Arquivo de Layout do boleto")
			lRet := .F.
		EndIf
	EndIf	
	
	If lRet .And. IsInCallStack({"SM1A010","SM2A230","SM2A240","SM2A250","SM2A250","SM2A260"})
		lRet := CGC(M->A1_CGC)
		If lRet .And. AllTrim(Upper(M->A1_EST)) == "EX" .And. AllTrim(Upper(M->A1_PAIS)) == "1058"
			Help(2,"Pais",STR0143+CHR(13)+CHR(10)+STR0144,"") //"Verifica o campo 'Cod Pais'." #### "O Estado esta informado como 'EX' com o codigo de País '1058'."
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. !M1VldCadastro()
		lRet := .F.
	EndIf
	
	If lRet .And. SA1->(DbSeek(xFilial("SA1")+M->A1_PESSOA)) .And. nOpc == 3
		// Atualiza o parâmetro com o último código de cliente
		If cForcetipo == "C" .Or. IsInCallStack({"SM2A230","SM4M400"}) // Cliente
			cIni := GetMV("MV_NUMAUTC")	
		// Atualiza o parâmetro com o último código de fornecedor
		ElseIf cForcetipo == "F" .Or. IsInCallStack("SM2A240") // Fornecedor
			cIni := GetMV("MV_NUMAUTF")	
		// Atualiza o parâmetro com o último código de vendedor
		ElseIf cForcetipo == "V" .Or. IsInCallStack("SM2A250") // Vendedor
			cIni := GetMV("MV_NUMAUTV")	
		// Atualiza o parâmetro com o último código de transportadora
		ElseIf cForcetipo == "T" .Or. IsInCallStack("SM2A260")
			cIni := GetMV("MV_NUMAUTT")	
		EndIf
	
		If Empty(cIni)
			Help(2, "JAGRAVADO", STR0093, STR0094)
			lRet := .F.
		Else
			M->A1_PESSOA := Soma1(cIni)
			While M->A1_PESSOA != cIni .And. SA1->(DbSeek(xFilial("SA1")+M->A1_PESSOA))
				M->A1_PESSOA := Soma1(M->A1_PESSOA)
			End
			
			If M->A1_PESSOA == cIni
				Help(2, "JAGRAVADO", STR0093, STR0094)
				lRet := .F.
			ElseIf Empty(oMdl)
				cA1Pessoa := M->A1_PESSOA
			Else
				oMdl:SetValue("SA1MASTER", "A1_PESSOA", M->A1_PESSOA)
			EndIf
		EndIf
	EndIf
		
	//Validação de município/estado
	If lRet .And. !Empty(M->A1_MUN) .And. !Empty(A1_EST)
		cCod 		:= POSICIONE("CC2",2, M->(A1_MUN + A1_EST),"CC2_CODMUN")
		
		If (cCod <> M->A1_COD_MUN .Or. Empty(cCod))
			SmHelp(2,"cityState", "Os dados de município e estado estão incorretos.","Preencha-os novamente.")
			lRet := .F.
		EndIf
	EndIf
	
	//Validação de Inscrição Estadual
	If lRet
		lRet := IE(M->A1_INSCR,M->A1_EST)
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1a010Cep ºAutor  ³Wellington A Santos º Data ³  23/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o tamanho do cep                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM1A010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1a010Cep()
Local lRet := .T.

If ! ( Len(AllTrim(M->A1_CEP)) == 8 ) .And. !Empty(M->A1_CEP)
	HELP(2,"CEPINVALIDO",STR0095,STR0096)//Cep Invalido# Digite todos carecteres do cep
	lRet := .F.
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A010ImpA ºAutor  ³David Moraes       º Data ³  24/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatório por agrupamento Vendedor X Região				    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1A010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A010ImpA()
Local cPerg      := "M1A010"
Local aPerg      := 	{;
						{cPerg,"01",STR0099,STR0099,STR0099,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SAL"},;
						{cPerg,"02",STR0100,STR0100,STR0100,"mv_ch2","C",06,0,0,"G","","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAL"},;
						{cPerg,"03",STR0101,STR0101,STR0101,"mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SAV"},;
						{cPerg,"04",STR0102,STR0102,STR0102,"mv_ch4","C",06,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAV"},;
						{cPerg,"05",STR0103,STR0103,STR0103,"mv_ch5","C",06,0,0,"G","","mv_par05","","","",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA9"},;
						{cPerg,"06",STR0104,STR0104,STR0104,"mv_ch6","C",06,0,0,"G","","mv_par06","","","","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA9"},;
						{cPerg,"07",STR0105,STR0105,STR0105,"mv_ch7","N",01,0,1,"C","","mv_par07","Vendedor","Vendedor","Vendedor","","","Região","Região","Região","","","","","","","","","","","","","","","","",""};
						}

CreateSX1(aPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0106)//"Relatório apenas em formato Personalizável. Verifique o parâmetro MV_TREPORT."
ElseIf GetMv("MV_TREPORT", , 2) == 3 .Or. GetMv("MV_TREPORT", , 2) == 2  
	If  FindFunction("TRepInUse") .And. TRepInUse() 
		Pergunte(cPerg,.T.)

		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()

	Else
		Alert(STR0106)//"Relatório apenas em formato Personalizável. Verifique o parâmetro MV_TREPORT."
	EndIf
EndIf


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  25/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSec1
Local oSec11
Local cAlias     := "SA1"

oReport:= TReport():New("SM1A010",STR0109, If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport)},STR0109,,,,,.F.)//"Relatório Vendedor X Região"
oReport:SetLandscape()//Paisagem

oSec1 := TRSection():New(oReport,STR0108,{cAlias},,,,,,.F.)//Cabeçalho
oSec1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
oSec1:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSec1,"cQuebra"  ,cAlias,RetTitle("A1_REGIAO"),PesqPict("SA1","A1_REGIAO"  ),TamSX3("A1_REGIAO" )[1],/*lPixel*/,)//"Regiao"
TRCell():New(oSec1,"cDescri"  ,cAlias,RetTitle("A9_DESCRI"),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]  ,/*lPixel*/,)//"Descrição"

oSec11 := TRSection():New(oSec1,STR0107,{cAlias},,,,,,.T.)//Lista
oSec11:SetLineStyle(.F.)//Define se imprime as células da seção em linhas

TRCell():New(oSec11,"cPessoa"  ,cAlias,STR0110              ,PesqPict("SA1","A1_PESSOA"  ),TamSX3("A1_PESSOA" )[1]+5 ,/*lPixel*/,{||SA1->A1_PESSOA})//"Cliente"
TRCell():New(oSec11,"cRazao"   ,cAlias,STR0111              ,PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]-60  ,/*lPixel*/,{||SA1->A1_NOME})//"Razão Social"
TRCell():New(oSec11,"cCGC"     ,cAlias,RetTitle("A1_CGC"   ),PesqPict("SA1","A1_CGC"     ),TamSX3("A1_CGC" )[1]      ,/*lPixel*/,{||SA1->A1_CGC})//"CGC"
TRCell():New(oSec11,"cEnd"     ,cAlias,RetTitle("A1_END"   ),PesqPict("SA1","A1_END"     ),TamSX3("A1_END" )[1]-10   ,/*lPixel*/,{||SA1->A1_END})//"Endereço"
TRCell():New(oSec11,"cBairro"  ,cAlias,RetTitle("A1_BAIRRO"),PesqPict("SA1","A1_BAIRRO"  ),TamSX3("A1_BAIRRO" )[1]   ,/*lPixel*/,{||SA1->A1_BAIRRO})//"Bairro"
TRCell():New(oSec11,"cMun"     ,cAlias,RetTitle("A1_MUN"   ),PesqPict("SA1","A1_MUN"     ),TamSX3("A1_MUN" )[1]-5    ,/*lPixel*/,{||SA1->A1_MUN})//"Municipio"
TRCell():New(oSec11,"cEst"     ,cAlias,RetTitle("A1_EST"   ),PesqPict("SA1","A1_EST"     ),TamSX3("A1_EST" )[1]      ,/*lPixel*/,{||SA1->A1_EST})//"Estado"
TRCell():New(oSec11,"cTel"     ,cAlias,RetTitle("A1_FONE"  ),PesqPict("SA1","A1_FONE"    ),TamSX3("A1_FONE" )[1]+10  ,/*lPixel*/,{||SA1->A1_FONE})//"Telefone"
TRCell():New(oSec11,"cQuebra"  ,cAlias,RetTitle("A1_VENDE1"),PesqPict("SA1","A1_VENDE1"  ),TamSX3("A1_VENDE1" )[1]   ,/*lPixel*/,)//"A1_VENDE1"
TRCell():New(oSec11,"cNome"    ,cAlias,RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]-60  ,/*lPixel*/,)//"Descricão"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³David Moraes      º Data ³ 25/09/12    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local aAreaSA1   := {}
Local cIndSA1    := ""//Cria um indice temporário
Local cFilter    := ""
Local cQuebra    := ""
Local cAgrup     := ""
Local cNomArq    := ""

DbSelectArea("SA1")
cFilter    :=  " SA1->A1_FILIAL == '" + xFilial("SA1") + "' .And. "
cFilter    +=  " SA1->A1_PESSOA >= '" + MV_PAR01 + "' .And. SA1->A1_PESSOA <= '" + MV_PAR02 + "' .And."
cFilter    +=  " SA1->A1_VENDE1 >= '" + MV_PAR03 + "' .And. SA1->A1_VENDE1 <= '" + MV_PAR04 + "' .And."
cFilter    +=  " SA1->A1_REGIAO >= '" + MV_PAR05 + "' .And. SA1->A1_REGIAO <= '" + MV_PAR06 + "' .And."
cFilter    +=  " SA1->A1_CLIENTE== 'S' "    

If mv_par07 == 1
	cIndSA1 := "A1_FILIAL+A1_VENDE1"
Else
	cIndSA1 := "A1_FILIAL+A1_REGIAO"
EndIf

cNomArq := Left(CriaTrab('',.F.),7) + 'a'

IndRegua("SA1",cNomArq,cIndSA1,,cFilter,STR0112)  //"Selecionando Registros..."
cIndSA1 := RetIndex("SA1")
#IFNDEF TOP
	DbSetIndex(cNomArq + OrdBagExt())
#ENDIF
DbSetOrder(cIndSA1 + 1)

SetRegua(LastRec())
SA1->(DbGoTop())

If MV_PAR07 == 1//Vendedor
	oSec1:Cell("cQuebra"):SetTitle("Vendedor")//"Vendedor"
	cAgrup     := "SA1->(A1_FILIAL+A1_VENDE1)"
Else
	cAgrup     := "SA1->(A1_FILIAL+A1_REGIAO)"
EndIf

oSec1:Cell("cDescri"):SetTitle("")

While SA1->(!EOF())

	oSec1:Init()
	If MV_PAR07 == 1//Vendedor
		oSec1:Cell("cQuebra"  ):SetValue(SA1->A1_VENDE1)

       //Foi necessário utilizar o GetArea() e RestArea() junto com o POSICIONE(), 
       //porque a funcao POSICIONE() nao possui GetArea() e RestArea() para restaurar a área de trabalho.
		aAreaSA1	:= GetArea()		
		oSec1:Cell("cDescri"  ):SetValue(POSICIONE("SA1",1,SA1->A1_VENDE1,"A1_NOME"))
		RestArea(aAreaSA1)

		oSec11:Cell("cQuebra" ):SetTitle(RetTitle("A1_REGIAO"))
		oSec11:Cell("cNome"   ):SetTitle(RetTitle("A9_DESCRI"))
	Else
		oSec1:Cell("cQuebra"  ):SetValue(SA1->A1_REGIAO)
		oSec1:Cell("cDescri"  ):SetValue(POSICIONE("SA9",1,SA1->A1_REGIAO,"A9_DESCRI"))		
	EndIf

	oSec1:PrintLine()
	oSec1:Finish()

	cQuebra := &cAgrup

	oSec11:Init()
	While SA1->(!EOF()) .And. cQuebra == &cAgrup
	
		If MV_PAR07 == 1//Vendedor
			oSec11:Cell("cQuebra"    ):SetValue(SA1->A1_REGIAO)
			oSec11:Cell("cNome"      ):SetValue(POSICIONE("SA9",1,SA1->A1_REGIAO,"A9_DESCRI"))
		Else
			oSec11:Cell("cQuebra"    ):SetValue(SA1->A1_VENDE1)
			
			//Foi necessário utilizar o GetArea() e RestArea() junto com o POSICIONE(), 
        	//porque a funcao POSICIONE() nao possui GetArea() e RestArea() para restaurar a área de trabalho.
			aAreaSA1	:= GetArea()
			oSec11:Cell("cNome"      ):SetValue(POSICIONE("SA1",1,SA1->A1_VENDE1,"A1_NOME"))
			RestArea(aAreaSA1)			
		EndIf

		oSec11:PrintLine()

		If MV_PAR07 == 1//Vendedor		
			cAgrup     := "SA1->(A1_FILIAL+A1_VENDE1)"
		Else
			cAgrup     := "SA1->(A1_FILIAL+A1_REGIAO)"
		EndIf
		
		SA1->(DbSkip())
	EndDo
	oSec11:Finish()

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq + OrdBagExt())
	fErase(cNomArq + OrdBagExt())
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFields
Pega os campos que podem ser editados da tabela SA1

@author Felipe Leno / Wilson Jorge Tedokon
@since 03/01/2013

/*/
//-------------------------------------------------------------------
Static Function GetFields(cFunName, lBlock, nOpcx)
Local aArea      := GetArea()
Local nI         := 0
Local aRet       := {}

For nI:= 1 To SA1->(FCount())
	//Verifica cada campo se pode ser editado, caso possa, adiciona no array
	If lBlock
		If (CanNotEdit(SA1->(FieldName(nI)), cFunName))
			Aadd(aRet,SA1->(FieldName(nI)))			
		EndIf
	Else
		If (SA1->A1_ICSHOP == "1" .And. nOpcx != 3) 
			If !DisField(FieldName(nI))	
				Aadd(aRet,SA1->(FieldName(nI)))
			EndIf
		Else
			Aadd(aRet,SA1->(FieldName(nI)))
		EndIf
	EndIf
Next

RestArea(aArea)

Return aRet

//Campos que deverão ser desabilitados
Static Function DisField(cField)
Local nX
Local lRet := .F.
Local aBlk := {"A1_NOME",;
				 "A1_TPCGC",;
				 "A1_CGC",;
				 "A1_TIPO",;
				 "A1_CEP",;
				 "A1_END",;
				 "A1_BAIRRO",;
				 "A1_REGIAO",;
				 "A1_MUN",;
				 "A1_EST",;
				 "A1_COD_MUN",;
				 "A1_PAIS",;
				 "A1_ATIVO",;
				 "A1_ATVCSHP",;
				 }

For nX := 1 To Len(aBlk)
	If (cField == aBlk[nX]) .And. !Empty(AllTrim(SA1->&(cField)))
		lRet := .T.
		Exit
	EndIf
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CanNotEdit
Verifica se um campo da SA1 pode ser editado.

@author Felipe Leno / Wilson Jorge Tedokon
@since 03/01/2013

/*/
//-------------------------------------------------------------------
Static Function CanNotEdit(cName, cFunName)
Local aBlockeds := {}
Local nI        := 1
Local lRet      := .F.

If cFunName == "SM1A010" // Pessoa
	aBlockeds := {"A1_CODUSER",;
					"A1_DESCAPR"}
ElseIf cFunName == "SM2A230" // Cliente
	aBlockeds := {"A1_CLIENTE",;
					"A1_FORNEC",;
					"A1_VEND",;
					"A1_ETRANSP",;
					"A1_ALEMISS",;
					"A1_ALBAIXA",;
					"A1_CODUSER",;
					"A1_DESCAPR",;
					"A1_CODANTT"}
ElseIf cFunName == "SM2A240" // Fornecedor
	aBlockeds := {"A1_CLIENTE",;
					"A1_FORNEC",;
					"A1_VEND",;
					"A1_ETRANSP",;
					"A1_TABELA",;
					"A1_COMISS",;
					"A1_CREDITO",;
					"A1_LIMCRED",;
					"A1_VENDE1",;
					"A1_VENDE2",;
					"A1_VENDE3",;
					"A1_VENCIM",;
					"A1_COMCLI",;
					"A1_ALEMISS",;
					"A1_ALBAIXA",;
					"A1_CODUSER",;
					"A1_DESCAPR",;
					"A1_CODANTT"}
ElseIf cFunName == "SM2A250" // Vendedor
	aBlockeds := {"A1_CLIENTE",;
					"A1_FORNEC",;
					"A1_VEND",;
					"A1_ETRANSP",;
					"A1_TABELA",;
					"A1_TIPO",;
					"A1_RAMOATV",;
					"A1_CTADEB",;
					"A1_CTACRED",;
					"A1_SUFRAMA",;
					"A1_CODSIAF",;
					"A1_TIPORUR",;
					"A1_GRPTRIB",;
					"A1_SIMPLES",;
					"A1_REGESIM",;
					"A1_PERCATM",;
					"A1_CALCSUF",;
					"A1_CREDITO",;
					"A1_LIMCRED",;
					"A1_VENDE1",;
					"A1_VENDE2",;
					"A1_VENDE3",;
					"A1_COND",;
					"A1_VENCIM",;
					"A1_TRANSP",;
					"A1_COMCLI",;
					"A1_CODANTT"}
ElseIf cFunName == "SM2A260" // Transportadora
	aBlockeds := {"A1_CLIENTE",;
					"A1_FORNEC",;
					"A1_VEND",;
					"A1_ETRANSP",;
					"A1_TABELA",;
					"A1_TIPO",;
					"A1_RAMOATV",;
					"A1_CTADEB",;
					"A1_CTACRED",;
					"A1_SUFRAMA",;
					"A1_CODSIAF",;
					"A1_TIPORUR",;
					"A1_GRPTRIB",;
					"A1_SIMPLES",;
					"A1_REGESIM",;
					"A1_PERCATM",;
					"A1_CALCSUF",;
					"A1_COMISS",;
					"A1_CREDITO",;
					"A1_LIMCRED",;
					"A1_VENDE1",;
					"A1_VENDE2",;
					"A1_VENDE3",;
					"A1_COND",;
					"A1_VENCIM",;
					"A1_TRANSP",;
					"A1_COMCLI",;
					"A1_ALEMISS",;
					"A1_ALBAIXA",;
					"A1_CODUSER",;
					"A1_DESCAPR"}
EndIf

While !lRet .And. nI<=Len(aBlockeds)
	//Se campo estiver presente no array, será impossibilitado de alterar
	lRet := AllTrim(cName)==aBlockeds[nI]

	nI++
EndDo

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M1A010IniP
Inicializador padrão 

@author Wilson Jorge Tedokon
@since 13/01/2013

/*/
//-------------------------------------------------------------------
Function M1A010IniP(cCpo)
Local cRet       := ""
Local nRotina    := 0 //0 - Pessoas, 1 - Clientes, 2 - Fornecedor, 3 - Vendedor, 4 - Transportadora

If Type("cForceTipo") == "U" .Or. Empty(cForcetipo)
	cForceTipo := "P"
EndIf

If cForceTipo == "C" .Or. IsInCallStack({"SM2A230", "SM4M400", "SMMVCCLI"}) // Cliente
	nRotina := 1
ElseIf cForceTipo == "F" .Or. IsInCallStack("SM2A240") // Fornecedor
	nRotina := 2	
ElseIf cForceTipo == "V" .Or. IsInCallStack("SM2A250") // Vendedor
	nRotina := 3	
ElseIf cForceTipo == "T" .Or. IsInCallStack("SM2A260")
	nRotina := 4	
EndIf

If cCpo == "A1_PESSOA"
	If nRotina == 1 //IsInCallStack({"SM2A230", "SM4M400", "SMMVCCLI"}) // Cliente
		cRet := SmNextSeq("MV_NUMAUTC", "SA1")
	ElseIf nRotina == 2 //IsInCallStack("SM2A240") // Fornecedor
		cRet := SmNextSeq("MV_NUMAUTF", "SA1")	
	ElseIf nRotina == 3 //IsInCallStack("SM2A250") // Vendedor
		cRet := SmNextSeq("MV_NUMAUTV", "SA1")	
	ElseIf nRotina == 4 //IsInCallStack("SM2A260") //Transportadora
		cRet := SmNextSeq("MV_NUMAUTT", "SA1")	
	EndIf	
ElseIf nRotina != 0
	If cCpo == "A1_CLIENTE"
		cRet := IIF(nRotina == 1, "S", "N")
	ElseIf cCpo == "A1_FORNEC"
		cRet := IIF(nRotina == 2, "S", "N")
	ElseIf cCpo == "A1_VEND"
		cRet := IIF(nRotina == 3, "S", "N")
	ElseIf cCpo == "A1_ETRANSP"
		cRet := IIF(nRotina == 4, "S", "N")
	EndIf
EndIf

cCalcCode := cRet

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DescMun
Realiza o gatilho da descrição do município (ao preencher o seu código) caso a tabela CC2 não esteja vazia. 

@author Rafael Santos Machado
@since 23/01/2014

/*/
//-------------------------------------------------------------------

Function DescMun(cCodMun, cEst, DescMunBkp)
Local cRet
Default cCodMun := M->A1_COD_MUN
Default cEst := M->A1_EST
Default DescMunBkp := M->A1_MUN

dbSelectArea("CC2")
cCodMun := Right(Alltrim(cCodMun), 5)

IF(CC2->(RECCOUNT() > 0)) .And. cCodMun != "99999"
	cRet := POSICIONE("CC2", 1, cEst + cCodMun, "CC2_MUN")
Else
	cRet:= DescMunBkp
EndIf

dbCloseArea()

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaEX
Cria o Estado EX - EXTERIOR na tabela SA8, caso o mesmo não exista 

@author Rafael Santos Machado
@since 24/01/2014

/*/
//-------------------------------------------------------------------

Function CriaEX()

dbSelectArea("SA8")

If !(DbSeek(xFilial("SA8")+"EX"))
	RecLock("SA8",.T.)
	SA8->A8_FILIAL  := xFilial("SA8")
	SA8->A8_SIGLA   := "EX"
	SA8->A8_DESCRI  := "EXTERIOR"
	MsUnLock()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaMunPad
Cria o município padrão 99999 para utilização em Estados EX 

@author Rafael Santos Machado
@since 24/01/2014

/*/
//-------------------------------------------------------------------

Function CriaMunPad()

IF(CC2->(RECCOUNT() > 0))
	dbSelectArea("CC2")
	dbSetOrder(1)
	If Empty(POSICIONE("CC2",1,"EX99999","CC2_MUN"))
		RecLock("CC2",.T.)
		CC2->CC2_EST    := "EX"
		CC2->CC2_CODMUN := "99999"
		CC2->CC2_MUN    := "EXTERIOR"
		MsUnLock()
	EndIf
EndIf

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} ValidEnd
Função que valida o preenchimento do campo A1_END 

@author Rafael Santos Machado
@since 24/01/2014

/*/
//-------------------------------------------------------------------

Function ValidEnd(cEnd)
Local aEnd
Local nQuant
Local cPos2
Local cPos3
Local lRet       := .T.

If !Empty(cEnd)
	aEnd := STRTOKARR(cEnd, ",")
	nQuant := Len(aEnd)
	
	IF lRet .And. (nQuant == 1 .Or. nQuant > 3)
		Help(2,"",STR0134,STR0135)
		lRet := .F.
	EndIf
	
	If nQuant > 1
		cPos2 := Alltrim(aEnd[2])
		IF lRet .And. Empty(cPos2)
			Help(2,"",STR0136,STR0137)
			lRet := .F.
		EndIf
	EndIf	
	
	If nQuant = 3
		cPos3 := Alltrim(aEnd[3])
		IF lRet .And. Empty(cPos3)
			Help(2,"",STR0138,STR0139)
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidSuf
Função que valida o preenchimento do campo A1_SUFRAMA

@author Rafael Santos Machado
@since 24/01/2014

/*/
//-------------------------------------------------------------------

Function ValidSuf()
Local lRet       := .T.

/* É necessário verificar quais são os Estados beneficiados pelo SUFRAMA.

IF lRet .And. !Empty(M->A1_SUFRAMA) .And. M->A1_EST != "AM"
	Help(2,"",STR0140,STR0141)
	lRet := .F.
EndIf
*/

Return lRet

Function SmTrgTpPes(cField, cValue)
Local cRet := M->A1_PESSOA

If Empty(cRet) .And. cValue == "S"
	If cField == "A1_CLIENTE"
		cForceTipo := "C"
	ElseIf cField == "A1_FORNEC"
		cForceTipo := "F"
	ElseIf cField == "A1_ETRANSP"
		cForceTipo := "T"
	ElseIf cField == "A1_VEND"
		cForceTipo := "V"
	EndIf
	cRet := M1A010IniP("A1_PESSOA")
EndIf

Return cRet

Function SmIniTpPes(cField)
Local cRet := "N"

If !IsInCallStack("ImportPost")
	If (cField == "A1_CLIENTE" .And. cForceTipo == "C") ;
		.Or. (cField == "A1_VEND" .And. cForceTipo == "V") ;
		.Or. (cField == "A1_FORNEC" .And. cForceTipo $ "F") ;
		.Or. (cField == "A1_ETRANSP" .And. cForceTipo == "T")
		//
		cRet := "S"
	EndIf
EndIf

Return cRet
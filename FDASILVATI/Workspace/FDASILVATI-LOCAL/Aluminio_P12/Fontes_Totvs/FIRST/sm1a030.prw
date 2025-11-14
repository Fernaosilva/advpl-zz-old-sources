#INCLUDE "sm1a030.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWMVCDEF.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1A030  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 28-12-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Cadastro de Categorias              ³±±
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
Function SM1A030( lManutCall , nCallOpcx )

Local aRotina 	:= menudef()
Local aPerg 	:= {;
					{"M1A030","01","Gera Cat. Superior?","Gera Cat. Superior?","Gera Cat. Superior?","mv_ch1","N",01,0,1,"C","","mv_par01","Automatica","Automatica","Automatica","","","Digitada","Digitada","Digitada","","","","","","","","","","","","","","","","",""},; //"Gera CC Superior   ?"
					{"M1A030","02","Cadastro em Arvore ?","Cadastro em Arvore ?","Cadastro em Arvore ?","mv_ch2","N",01,0,1,"C","","mv_par02","Sim","Sim","Sim","","","Nao","Nao","Nao","","","Perguntar","Perguntar","Perguntar","","","","","","","","","","","",""}}
Local bCodeF12  := Nil	                                  
Local bBlock	:= Nil
Local lRet 		:= .T.

Local cMascara := GetMv("MV_MASCNAT")
Local nxI, nCont := 0

Default lManutCall := .F.

CreateSX1(aPerg)
Pergunte("M1A030",.F.)

bCodeF12 := SetKey( VK_F12 )
SetKey(VK_F12,{|a,b|AcessaPerg("M1A030",.T.)})

If nCallOpcx <> Nil
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nCallOpcx,2 ] + "(a,b,c,d,e) }" )
	lRet := Eval( bBlock, Alias(), STR0009) 	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros						³
	//³ mv_par01		// Gera CC  Sup? Autom/Digit	  	        ³
	//³ mv_par02		// Cadastro em arvore (Nao/Sim/Perguntar)	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//³ mv_par02		// Formula CC Sup							³
	
	For nxI := 1 To Len(AllTrim(cMascara))
		nCont += Val(Substr(cMascara,nxI,1))
	Next
	
	If nCont > Len(SED->ED_CODCAT)
		Help(2,"MASCARA",STR0010,STR0011+AllTrim(Str(Len(SED->ED_CODCAT)))+".")	//"Mascara muito grande"###"Tamanho da mascara no parâmetro MV_MASCNAT é maior que o campo de Codigo da Categoria Financeira. Tamanho nao pode ser maior que "
	EndIf

	//Abre o Video de Treinamento da rotina
	M1A030Video(.F.)
	
	If mv_par02 == 3
		If MsgYesNo(STR0012)	//"Usa cadastro em arvore ?"
			SMTree("SED", {|x| M1A030Video(x)})
			SET KEY VK_F12 to
			//MBrowse("SED",STR0003,aRotina,,,,,M1A030Leg())
		Endif
	ElseIf mv_par02 == 1
		SMTree("SED", {|x| M1A030Video(x)})
		SET KEY VK_F12 to
		//MBrowse("SED",STR0003,aRotina,,,,,M1A030Leg())
	Endif
	
	MBrowse("SED",STR0003,aRotina,,,,,M1A030Leg()) //"Cadastro de Categorias	
EndIf

SetKey( VK_F12, bCodeF12 )

Return ( lRet )

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0004, "AxPesqui",1})   						//"Pesquisar"
Aadd(aRotina,{STR0005, "AxPrepare",2})  					    //"Visualizar"
Aadd(aRotina,{STR0006, "m1a030Mnt",3}) 					    //"Incluir"
Aadd(aRotina,{STR0007, "m1a030Mnt",4}) 					    //"Alterar"
Aadd(aRotina,{STR0008, "M1A030Exc",5}) 					    //"Excluir"
Aadd(aRotina,{STR0009, "AxPrint",7})    						//"Imprimir"
aAdd(aRotina,{ "Legenda","M1A030Leg", 0 , 6} ) 				//"Legenda"
Aadd(aRotina,{ STR0018,"SM1030Perg",8}) 					//"Parâmetros" 
aAdd(aRotina,{STR0019, "M1A030Video(.T.)", 3}) 				//"Vídeo de Treinamento"  

return aRotina

Function m1a030Mnt(cAlias, cTitle, nOpcx, cCatSup, cTPCART, cCTADEB, cCTACRED)
Local oLic   := SmGetLicense()
Local oModel := FWLoadModel("SM1A030MVC")
Local oCab
Local lRet
oModel:SetOperation(nOpcx)

lRet := oModel:Activate()

#IFDEF TOP
	If lRet .And. !Empty(cCatSup) .And. nOpcx == MODEL_OPERATION_INSERT .And. oLic:nProdId == 18
		oCab := oModel:GetModel("SEDMASTER")
		lRet := oCab:SetValue("ED_CATSUP", cCatSup)
		lRet := lRet .And. oCab:SetValue("ED_TPCART", cTPCART)
		lRet := lRet .And. oCab:SetValue("ED_CTADEB", cCTADEB)
		lRet := lRet .And. oCab:SetValue("ED_CTACRED", cCTACRED)
	EndIf
#ENDIF

If !lRet
	SmHelp(2, "operationDenied", oModel:aErrorMessage[6], oModel:aErrorMessage[7], oModel:aErrorMessage[4])
EndIf

lRet := lRet .And. FWExecView(SmOpcDesc(nOpcx), "SM1A030MVC", nOpcx, , , , , , , , , oModel)

Return lRet

/*/{Protheus.doc} a030TdOk
Pós-validaçãoo da categoria

@return	boolena, se a categoria pode ser salva	

@author		Jonatas Martins
@since		03/10/2016
/*/
Function a030TdOk(nOpcx, oModel)
Local aAreas := GetAreas({"SED"})
Local oLic   := SmGetLicense()
Local oCab
Local lAux, cAux
Local lRet := .T.
Local cSQL

If nOpcx != MODEL_OPERATION_DELETE
	Default oModel := FWModelActive()
	oCab := oModel:GetModel("SEDMASTER")
	If ValType(oModel) == "O" .AND. oModel:GetId() == "SM1A030MVC"
		M->ED_CATSUP := oCab:GetValue("ED_CATSUP")
		M->ED_TPCART := oCab:GetValue("ED_TPCART")
	EndIf
	If !Empty(M->ED_CATSUP)
		lAux := Posicione("SED", 1, M->ED_CATSUP, "ED_TPCART") $ "17"
		If (M->ED_TPCART $ "17") != lAux
			If lAux
				cAux := "Para categorias pais de Receita, a categoria filha deve ser '" + GetCmbDsc("SED", "ED_TPCART", "1") + "' ou '" +  GetCmbDsc("SED", "ED_TPCART", "7") + "'"
			Else
				cAux := "Para categorias pais de Despesa, a categoria filha não pode ser '" + GetCmbDsc("SED", "ED_TPCART", "1") + "' e nem '" +  GetCmbDsc("SED", "ED_TPCART", "7") + "'"
			EndIf
			SmHelp(2, "invalidType", "Tipo inválido para a categoria", cAux, "ED_TPCART") //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Nosso Numero foi informado corretamente."
			lRet := .F.
		EndIf
	EndIf
	If lRet .And. nOpcx == MODEL_OPERATION_INSERT
		#IFDEF TOP
			If Empty(M->ED_CATSUP) .And. oLic:nProdId == 18
				cCod := SmSQLGet("SED", "MAX(ED_CODCAT)", "LEN(LTRIM(RTRIM(ED_CODCAT))) = 2")
				If Empty(cCod)
					cCod := "01"
				Else
					cCod := Soma1(Alltrim(cCod))
					If cCod == "01"
						SmHelp(2, "operationDenied", "Operação não permitida", "Limite de categorias raíz atingido")
						lRet := .F.
					EndIf
				Endif
				lRet := lRet .And. oCab:LoadValue("ED_CODCAT", cCod)
			EndIf
		#ENDIF
		If lRet .And. Empty(oCab:GetValue("ED_CODCAT"))
			SmHelp(2, "invalidValue", "Valor inválido", "Informe um código para a categoria", "ED_CODCAT")
			lRet := .F.
		EndIf
	EndIf
EndIf

RestAreas(aAreas)

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1A030Exc³ Autor ³ Edson Maricate         ³ Data ³23.01.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Exclusao do cadastro de categorias              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1A030Exc(ExpC1,ExpC1,ExpN2)								        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									        ³±±
±±³			 ³ ExpC1 = Titulo da rotina   								        ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A030Exc(cAlias,cTitle,nOpcx)

Return m1a030Mnt(cAlias, cTitle, nOpcx)

Function M1A030Leg(cAlias, nReg, nOpc, nTipo)
Local aLegenda	:= {}
Local aRes		:= {}
Local uRetorno	:= .T.
Local nX		:= 0

aLegenda := {	{"BR_VERDE", 	STR0015 },; //"Categorias de Receita"
				{"BR_VERMELHO", STR0016 },;	//"Categorias de Despesa"
				{"BR_PRETO", 	STR0017 } }	//"Depreciação/Apropriação/Provisão"

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}

	aAdd(uRetorno,{ {|| SED->ED_TPCART $ '1/7'		}, aLegenda[1][1] } )	//"Categorias de Receita"
	aAdd(uRetorno,{ {|| SED->ED_TPCART $ '2/3/4/5/6'}, aLegenda[2][1] } )	//"Categorias de Despesa"
	aAdd(uRetorno,{ {|| SED->ED_TPCART $ '8/9/0'	}, aLegenda[3][1] } )	//"Depreciação/Apropriação/Provisão"
Else
	BrwLegenda(STR0003, "Legenda" , aLegenda) //"Contas a Receber"###"Legenda"
EndIf

uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)

Return uRetorno


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M1A030Sup ³ Autor ³ Simone Mie Sato       ³ Data ³ 02/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera o c¢digo do                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M1A030Sup(cCodigo)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Valida‡„o do SX3 do Campo ED_CODCAT                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do CATEGORIA FINANCEIRA    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1A030Sup(cCodigo)
Local nEndereco
Local nEnd1,nEnd2
Local cMemMvs := Sv020Mem()		// Funcao que salva os mv_par??

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada a funcao que gera o cta superior             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("M1A030",.F.)

If mv_par01 != 3					// Automatico / Formula
	If mv_par01 == 1				// Automatico -> Formula Siga
		M->ED_CATSUP := CatSup(cCodigo)
	EndIf
EndIf

Sv020Mem(cMemMvs)

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbCCSup  ³ Autor ³ Simone Mie Sato       ³ Data ³ 02.10.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Codigo do Centro de Custo Superior                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbCCSup(cCodigo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cCod                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Centro de Custo                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CatSup(cCodigo)
Local aAreas    := GetAreas({"SED"})
Local nTamCC	:= TamSX3("ED_CODCAT")[1]
Local cCod , nCont

cCodigo := Alltrim(cCodigo)

dbSelectArea("SED") 
dbSetOrder(1)
For nCont := 1 to Len(cCodigo)
	cCod  := padr(Substr(cCodigo,1, Len(cCodigo)-nCont),nTamCC)
	If MsSeek(xFilial("SED")+cCod,.f.)
		cCod := SED->ED_CODCAT
		Exit
	EndIf
Next

RestAreas(aAreas)

Return cCod


//-------------------------------------------------------------------
/*/{Protheus.doc} M1A030Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Janaina Jesus
@since 06/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M1A030Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0003, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/BuLGOqSu5pw"},;
			{"SHARE","http://www.youtube.com/watch?v=BuLGOqSu5pw"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SM1030Perg
Chama o pergunte (F12) na rotina de Categorias Financeiras.

@author		Jonatas Martins
@since		03/12/2015
@version	11.8	
/*/
//-------------------------------------------------------------------
Function SM1030Perg()

Local oDados	:= SmRestContent() 
Local lRet		:= .T.	
Local cPerg		:= "M1A030"

If Empty(oDados) 
	Eval( {|a,b|AcessaPerg("M1A030",.T.)} ) 
Else
	lRet := RestPerRec()
Endif

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} RestPerRec
Função utilizada para obter os parametros do cadastro de 
Categorias Financeiras para o serviço Rest.

@author		Jonatas Martins
@since		03/12/2015
@version	11.8
/*/
//-------------------------------------------------------------------
Static Function RestPerRec()

Local lRet   := .T.
Local cResp  := ""

Pergunte("M1A030", .F.)

cResp += '{'
	cResp += ' "typeHigherCategory":' + SmTrimJson(MV_PAR01)
	cResp += ',"enableTree":' + SmTrimJson(MV_PAR02)
cResp += '}'

SmRestResponse(cResp)

Return ( lRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} M1A030Put
Função de PUT dos perguntes M1A030

@param		Nenhum
@Return		Nenhum

@author		Jonatas Martins
@since		03/12/2015
@version	11.8
/*/
//-------------------------------------------------------------------
Function M1A030Put()

Local lRet   	:= .T.
Local aJson  	:= SmRestContent()
Local cMensagem	:= ""
Local nA		:= 0
 
lRet := WritePergunte("M1A030", { aJson[#"typeHigherCategory"], aJson[#"enableTree"] } ,@cMensagem, @nA)

If !lRet
	Help(2,"Parametros", cMensagem + " " + FieldPar(nA), "") //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Nosso Numero foi informado corretamente."
EndIf

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} FieldPar
Função de para código da mensagem vs json

@param		Nenhum
@return		Nenhum

@author		Jonatas Martins
@since		03/12/2015
@version	11.8
/*/
//-------------------------------------------------------------------
Static Function FieldPar(nA)
Local cRet := ""

If nA == 1
	cRet := "typeHigherCategory"
ElseIf nA == 2
	cRet := "enableTree"
EndIf

Return ( cRet )

//-------------------------------------------------------------------
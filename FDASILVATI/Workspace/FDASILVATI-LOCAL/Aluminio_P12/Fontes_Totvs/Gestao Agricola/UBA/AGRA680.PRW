#INCLUDE "AGRA680.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"


//-----------------------------------------------------------
/*/{Protheus.doc} AGRA680
IMPORTACAO DE LABORATORIAL HVI

@param: Nil
@author: Aecio Ferreira Gomes
@since: 22/08/2012
@Uso: UBA
/*/
//-----------------------------------------------------------
Function AGRA680()

	/* VARIAVEIS LOCAIS*/
	Local aCoors 			:= FWGetDialogSize( oMainWnd )
	Local oSize	 		:= FWDefSize():New(.T.)
	Local oFWL				:= FwLayer():New()
	Local oWnd1			:= Nil
	Local oWnd2			:= Nil

	/* VARIAVEIS PRIVADAS*/
	Private DIRHVI 		:= "HVI\"
	Private DIRLIDO		:= "LIDO\"
	Private DIRERRO		:= "ERRO\"
	Private cGetSafra	:= Space(TAMSX3("NN1_ANO")[1]+TAMSX3("NN1_SEQ")[1])
	Private cGetLayout	:= Space(TAMSX3("DX1_CODIGO")[1])
	Private cGetPath	:= ""
	Private aStruLay 	:= {} // Armazena estrutura do Layout
	Private aCpoKey 	:= {} // Armazena o campo chave do Layout
	Private nProc 		:= 0
	Private nImp		:= 0
	Private oSay		:= Nil
	Private oBrowse		:= Nil
	//Caso não exista, os diretorios padroes serao criados
	If !ExistDir(DIRHVI)
		MakeDir(DIRHVI)
		MakeDir(DIRHVI+DIRLIDO)
		MakeDir(DIRHVI+DIRERRO)
	EndIf

	//Dimenssiona a area do container principal
	oSize:AddObject("oLbx",100,100,.T.,.T.)
	oSize:SetWindowSize({aCoors[1],aCoors[2],aCoors[3],aCoors[4]})
	oSize:lProp 	:= .T.
	oSize:Process()

	/* Cria a Dialog - "Resultado Laboratorial HVI" */
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0001)	FROM oSize:aWindSize[1], oSize:aWindSize[2];
	TO oSize:aWindSize[3], oSize:aWindSize[4] PIXEL

	oDlg:lEscClose := .F.

	oFWL:init( oDlg, .T. )
	//Divide a area da Dialog em colunas
	oFWL:addCollumn( "ESQ", 65, .F.)
	oFWL:addCollumn( "DIR", 35, .F.)

	//Recupera o Panel das colunas
	oPnl1 := oFWL:getColPanel("ESQ")
	oPnl3 := oFWL:getColPanel("DIR")

	//Acidiona janelas a direita
	oFWL:addWindow( "DIR" , "Wnd1", STR0002, 40, .F., .T.) //"Pesquisa arquivos"
	oFWL:addWindow( "DIR" , "Wnd2", STR0003, 60, .F., .T.) //"Importação de arquivos"

	//Monta o Browse onde serao visualizados os registros importados
	oBrowse := FWMBrowse():New()
	oBrowse:SetOwner( oPnl1 )
	oBrowse:SetAlias('DX7')
	oBrowse:SetDescription( STR0004 ) //"Resultado Laboratorial de HVI"
	oBrowse:DisableDetail()
	oBrowse:SetWalkThru(.F.)
	oBrowse:SetSeek(.F.)
	oBrowse:AddButton(STR0034 /* Sair */,{||oDlg:End()},,,,,,'10')
	oBrowse:Activate()

	//Recupera o Panel das janelas
	oWnd1 := oFWL:getWinPanel( "DIR", "Wnd1")
	oWnd2 := oFWL:getWinPanel( "DIR", "Wnd2")

	//Adiciona os componentes na janela da parte superior da coluna a direita
	A680PATH(@oWnd1,@oWnd2)

	//Adiciona os componentes na janela da parte inferior da coluna a direita
	A680LISTBX(@oWnd2)

	ACTIVATE MSDIALOG oDlg CENTERED

Return NIL

//-----------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Padrao da Rotina

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina Title STR0035	/*Visualizar*/	Action 'VIEWDEF.AGRA680' 	OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title STR0036	/* Excluir  */	Action 'VIEWDEF.AGRA680'	OPERATION 5 ACCESS 0
Return aRotina

//-----------------------------------------------------------
/*/{Protheus.doc} ModelDef
Retorna o modelo de Dados da rotina

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function ModelDef()

	Local oModel   	:= Nil
	Local oStruDX7 	:= FwFormStruct( 1, "DX7" ) // Resultado Laboratorial HVI

	oModel := MpFormModel():New( 'AGRA680',/*bPre*/,/*bPos*/,/*bGrav*/, /*bCancel*/ )
	oModel:SetDescription( STR0005 ) //'Modelo de dados do Resultado Laboratorial HVI'

	oModel:AddFields( 'DX7MASTER', /*cOwner*/, oStruDX7 )
	oModel:GetModel( 'DX7MASTER' ):SetDescription( STR0006 ) //'Dados do Resultado Laboratorial de HVI'

Return oModel

//-----------------------------------------------------------
/*/{Protheus.doc} ViewDef
Retorna a View (tela) da rotina

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function ViewDef()

	Local oView		:= Nil
	Local oModel	:= FwLoadModel( "AGRA680" )
	Local oStruDX7 	:= FwFormStruct( 2, "DX7" ) // Resultado Laboratorial HVI
	Local nX		:= 0

	oView := FwFormView():New()
	oView:SetModel( oModel )
	oView:AddField( 'VIEW_DX7', oStruDX7, 'DX7MASTER' )
	oView:CreateHorizontalBox( 'TOTAL', 100 )
	oView:SetOwnerView( 'VIEW_DX7', 'TOTAL' )

	//Agrupamento de campos
	oStruDX7:AddGroup( 'GRUPO1', STR0037, '', 1 )
	oStruDX7:AddGroup( 'GRUPO2', STR0038, '', 2 )

	For nX:=1 To Len(oStruDX7:AFIELDS)
		If oStruDX7:AFIELDS[nX,1] $ "DX7_FILIAL|DX7_SAFRA|DX7_ETIQ|DX7_LAB|DX7_UNI|DX7_NMLAB"
			oStruDX7:SetProperty( oStruDX7:AFIELDS[nX,1] , MVC_VIEW_GROUP_NUMBER, 'GRUPO1' ) // Dados da Fardo
		Else
			oStruDX7:SetProperty( oStruDX7:AFIELDS[nX,1] , MVC_VIEW_GROUP_NUMBER, 'GRUPO2' ) // Classificação HVI
		EndIf
	Next

Return oView

//-----------------------------------------------------------
/*/{Protheus.doc} A680PATH
Monta tela para permitir pesquisar os arquivos para importação

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function A680PATH(oWnd1,oWnd2)

	Local bSel			:= {|| }
	Local cRootPath 	:= GetSrvProfString("RootPath","")
	Local nX	 		:= 0
	Local nOpcA	 	:= 0
	Local lRet			:= .T.
	Local oSize	 	:= FWDefSize():New(.F.)

	oSize:AddObject("PANEL",100,100,.T.,.T.)
	oSize:SetWindowSize({0,0,oWnd1:NHEIGHT,oWnd1:NWIDTH})
	oSize:lProp		:= .T.
	oSize:aMargins	:= {0,0,0,0}
	oSize:Process()

	bSel := {|| cGetPath := cGetFile( "" , OemToAnsi(STR0007) , 1 ,; //"Selecione o caminho onde estão localizados os arquivos"
	cRootPath +"\" +DIRHVI , .F. ,  nOR( GETF_LOCALHARD, GETF_RETDIRECTORY ))}
	@ oSize:AposObj[1,1]+4, oSize:AposObj[1,2] SAY oLayout PROMPT OemToAnsi("Safra") SIZE 025, 07 OF oWnd1 PIXEL
	@ oSize:AposObj[1,1]+2, oSize:AposObj[1,2]+020 MSGET oGetSafra VAR cGetSafra 	SIZE TamSX3("NN1_ANO")[1]+TamSX3("NN1_SEQ")[1]*4+5, 10  F3 "NN1";
	VALID A680VldSF() OF oWnd1 PIXEL

	@ oSize:AposObj[1,1]+19, oSize:AposObj[1,2] SAY oLayout PROMPT OemToAnsi(STR0008) SIZE 025, 07 OF oWnd1 PIXEL			 //"Layout"
	@ oSize:AposObj[1,1]+17, oSize:AposObj[1,2]+020 MSGET oGetLayout VAR cGetLayout 	SIZE TamSX3("DX1_CODIGO")[1]*4+5, 10  F3 "DX1";
	VALID ((nProc:=0,nImp:=0),A680LAYOUT(cGetLayout)) OF oWnd1 PIXEL

	@ oSize:AposObj[1,1]+34, oSize:AposObj[1,2] SAY oPath PROMPT OemToAnsi("Path:") 	SIZE 025, 07 OF oWnd1 PIXEL
	@ oSize:AposObj[1,1]+32, oSize:AposObj[1,2]+20 MSGET oGetPath VAR cGetPath 	SIZE oSize:AposObj[1,4]-40, 07 OF oWnd1 PIXEL WHEN .F.
	@ oSize:AposObj[1,1]+32, oSize:AposObj[1,4]-17 BUTTON oBtnSel PROMPT OemToAnsi("Path") Action((nProc:=0,nImp:=0),Eval(bSel)) 	SIZE 017, 010 OF oWnd1 PIXEL

	// Cria barra de botoes 
	DEFINE BUTTONBAR oBar SIZE 25,25  3D BOTTOM OF oWnd1
	TButton():New ( 35, oSize:AposObj[1,2], STR0009, oBar, {|| A680GETARQ(@oWnd2),(nProc:=0,nImp:=0)}, 35, 10,,,, .T.,, STR0010) //"Buscar"###"Buscar arquivos"

	nProc:=0
	nImp:=0
Return

//-----------------------------------------------------------
/*/{Protheus.doc} A680VldSF
Validação da Safra

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function A680VldSF()

	Local lRet := .T.

	NN1->(dbSetOrder(1))
	If !NN1->(DbSeek(xFilial("NN1")+cGetSafra))
		lRet := .F.
		Help("",1,"REGNOIS",,,1)
	EndIf

Return(lRet)

//-----------------------------------------------------------
/*/{Protheus.doc} A680LAYOUT
Validação do Layout

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function A680LAYOUT()

	Local aArea 	:= DX2->(GetArea())
	Local lRet		:= .T.
	aStruLay 		:= {}

	dbSelectArea("DX2")
	dbSetOrder(1) //Filial+Layout+campo
	If dbSeek(xFilial("DX2")+cGetLayout)
		While !Eof()  .And. Alltrim(DX2_LAYOUT) == Alltrim(cGetLayout)
			If DX2->DX2_CAMPO $ 'DX7_LAB|DX7_UNI|DX7_NMLAB'
				Loop
			EndIf

			SX3->(dbSetOrder(2)) //X3_CAMPO
			SX3->(dbSeek(DX2->DX2_CAMPO))

			If Alltrim(DX2->DX2_CAMPO) == "DX7_ETIQ"
				aCpoKey := {DX2->DX2_CAMPO,DX2->DX2_INICIO,DX2->DX2_TAM,DX2->DX2_COLUNA}
			Else
				AADD(aStruLay,{DX2->DX2_CAMPO,DX2->DX2_INICIO,DX2->DX2_TAM,DX2->DX2_COLUNA,SX3->X3_TIPO,DX2->DX2_OPE,DX2->DX2_FORM,DX2->DX2_MIN,DX2->DX2_MAX})
			EndIf

			dbSkip()
		End

		If Empty(aCpoKey)
			lRet := .F.
			Help(,,STR0039,,STR0040,1,0)
		EndIf
	Else
		aStruLay := {}
		lRet := .F.
		Help(,,"REGNOIS",,"",1,0)
	EndIf

	RestArea(aArea)
Return(lRet)

//-----------------------------------------------------------
/*/{Protheus.doc} A680LISTBX
Monta list Box para apresentar os arquivos encontrados

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function A680LISTBX(oWnd2)

	Local aFile 	:= {}
	Local aVetor	:= {}
	Local nX 		:= 0
	Local lRet  	:= .T.

	Static oOk    	:= LoadBitmap( GetResources(), "LBOK" )
	Static oNo    	:= LoadBitmap( GetResources(), "LBNO" )
	Static oBar		:= Nil
	Static oLbx		:= Nil

	//Coordenadas da area total da Dialog
	oSize:= FWDefSize():New(.F.)
	oSize:AddObject("oLbx",100,100,.T.,.T.)
	oSize:SetWindowSize({0,0,oWnd2:NHEIGHT,oWnd2:NWIDTH})
	oSize:lProp 	:= .T.
	oSize:aMargins := {0,0,0,0}
	oSize:Process()

	aVetor := {{.F.,"","",""}}

	@ oSize:aPosObj[1,1],oSize:aPosObj[1,2] LISTBOX oLbx FIELDS HEADER " ", STR0011, STR0012, STR0013; //"Arquivo"###"Tamanho"###"Ultima Alteração"
	SIZE oSize:aPosObj[1,4]-1,oSize:aPosObj[1,3]-40 OF oWnd2 PIXEL

	oLbx:SetArray(aVetor)
	oLbx:bLine := {|| {IIF(aVetor[oLbx:nAt,1],oOk,oNo),;
	aVetor[oLbx:nAt,2],;
	aVetor[oLbx:nAt,3],;
	aVetor[oLbx:nAt,4]}}

	//Apresenta calculos de peso total dos Fardos selecionados e quantidade de itens do romaneio na tela
	oSay:= TSay():New(oSize:aPosObj[1,3]-30,oSize:AposObj[1,2],{|| Transform( STR0014, "@!" )},oWnd2,,,,,,.T.,,,84,25) //"Arquivos Processados:"
	oSay:= TSay():New(oSize:aPosObj[1,3]-30,oSize:AposObj[1,2]+84,{||  Alltrim(Transform( nProc, '@E 999') )},oWnd2,,,,,,.T.,,,12,25)
	oSay:= TSay():New(oSize:aPosObj[1,3]-20,oSize:AposObj[1,2],{|| Transform( STR0015, "@!" )},oWnd2,,,,,,.T.,,,84,25) //"Registros Importados:"
	oSay:= TSay():New(oSize:aPosObj[1,3]-20,oSize:AposObj[1,2]+84,{|| Alltrim(Transform( nImp, '@E 99999') )},oWnd2,,,,,,.T.,,,20,25)

	//Cria barra de botoes 
	DEFINE BUTTONBAR oBar SIZE 25,25  3D BOTTOM OF oWnd2
	TButton():New ( 35, oSize:AposObj[1,2], STR0016, oBar, {|| Processa({|| A680IMPORT(oWnd2) },STR0017)} , 35, 10,,,, .T.,, STR0017) //"Importar"###"Importar Arquivos"

	oLbx:AARRAY:={}
Return

//-----------------------------------------------------------
/*/{Protheus.doc} A680GETARQ
Retorna os arquivos encontrados no Diretorio      

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function A680GETARQ(oWnd2)

	Local aFile 	:= {}
	Local aVetor	:= {}
	Local nX 		:= 0
	Local lRet  	:= .T.
	Local lMark		:= .T.

	lRet := !Empty(cGetPath)

	If !ExistDir(cGetPath + "\ERRO")
		MakeDir(cGetPath + "\ERRO")
	Endif
	If !ExistDir(cGetPath + "\LIDO")
		MakeDir(cGetPath + "\LIDO")
	EndIf

	If lRet
		aFiles := Directory(cGetPath+"*.TXT")

		For nX := 1 To Len(aFiles)
			AADD(aVetor,{.F.,aFiles[nX,1],aFiles[nX,2],aFiles[nX,3]})
		Next

		If Len( aVetor ) == 0
			oLbx:SetArray( aVetor )
			lRet := .F.
		Endif
	EndIf

	If lRet
		oLbx:SetArray( aVetor )
		oLbx:bLine := {|| {IIF(aVetor[oLbx:nAt,1],oOk,oNo),;
		aVetor[oLbx:nAt,2],;
		aVetor[oLbx:nAt,3],;
		aVetor[oLbx:nAt,4]}}
	EndIf

	oLbx:BLDBLCLICK 	:= {|| If(!Empty(oLbx:AARRAY), aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1],oLbx:Refresh())}
	oLbx:BHEADERCLICK	:= {|| A680MarkTd(@lMark) }
	oLbx:Refresh()
Return

//-----------------------------------------------------------
/*/{Protheus.doc} A680IMPORT
Faz a importação dos resultados de HVI

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function A680IMPORT(oWnd2)

	Local aAreaDX7  	:= DX7->(GetArea())
	Local aLinha		:= {}
	Local oModel		:= FwLoadModel( "AGRA680" )
	Local cConteudo		:= ""
	Local cLinha		:= ""
	Local nX			:= 0
	Local nX1			:= 0
	Local eX			:= 0
	Local lX			:= 0
	Local cFile			:= ""
	Local lRet			:= .T.
	Local lErro			:= .F.
	Local cEtiqueta		:= ""
	Local cSeparador	:= ""
	Local cAux1 		:= ''
	Local cAux2 		:= ''
	Local nCont  		:= 0
	Local lPart1 		:= .T.
	Local lSci 			:= .T.
	Local lLimite		:= .T.
	Local aLimite		:= {}
	Local nHvi			:= 0
	Local nTotHvi		:= 0
	Local nLinha		:= 0
	Local aNimp			:= {}
	Local aClassif      := {}
	Local lDiverg       := .F. 
	nImp  := 0
	nProc := 0

	nArquivo := Len(oLbx:AARRAY)

	//Valida estrutura do Layout
	If Empty(aStruLay) .And. Empty(aCpoKey)
		lRet := .F.
		Help(,,STR0018,,STR0019,1,0) //"ATENÇÃO!"###"A estrutura do Layout está vazia"
	EndIf

	//Posiciona no resgitro do Laboratorio
	If !DX1->(DBSeek(xFilial("DX1")+cGetLayOut))
		lRet := .F.
		Help(,,STR0018,,STR0020,1,0) //"ATENÇÃO!"###"Código de Layout invalido"
	EndIf

	If !Empty(DX1->DX1_SPRDOR)
		If DX1->DX1_SPRDOR == "1"
			cSeparador := ","
		Else
			cSeparador := ";"
		EndIf
	EndIf

	DXI->(dbSetOrder(1)) // DXI_FILIAL+DXI_SAFRA+DXI_ETIQ
	DX7->(dbSetOrder(1)) // DX7_FILIAL+DX7_SAFRA+DX7_ETIQ+DX7_LAB+DX7_UNI

	ProcRegua(nArquivo)

	If lRet
		For nX1 := 1 To Len(oLbx:AARRAY)

			If !oLbx:AARRAY[nX1,1]
				Loop
			EndIf

			nProc++

			cFile		:= oLbx:AARRAY[nX1,2]
						
			If (File(cGetPath + cFile))
				FT_FUse(cGetPath + cFile)
				nTotHvi := FT_FLASTREC()
				ProcRegua(FT_FLASTREC())
				FT_FGotop()
				While(!FT_FEof())
					IncProc(STR0029 + cFile + " -> " + alltrim(STR(nlinha)) + "/" + alltrim(Str(nTotHvi))) //"Lendo arquivo..."
					nLinha++
					cLinha	:= AllTrim(FT_FReadLN())

					If Empty(cLinha)
						FT_FSkip()
						Loop
					EndIf

					//Ulitiliza separador para dividir as colunas do Layout
					If !Empty(cSeparador)
						aLinha := StrTokArr(cLinha,cSeparador)
						If Empty(aLinha)
							FT_FSkip()
							Loop
						EndIf
						If Len(aLinha) >= aCpoKey[4]
							cEtiqueta := aLinha[aCpoKey[4]] // aCpoKey[4] - Coluna do Layout dividida pelo separador
							cEtiqueta := Substr(cEtiqueta,aCpoKey[2],aCpoKey[3]) //aCpoKey[2]- Coluna inicial de leitura / aCpoKey[3] - Tamanho do texto
							cEtiqueta := Padr(cEtiqueta,TamSX3("DX7_ETIQ")[1],'')

							If !DXI->(DbSeek(xFilial("DXI")+cGetSafra+cEtiqueta))
								aadd(aNimp,cEtiqueta)
								FT_FSkip()
								Loop
							EndIf
						Else
							FT_FSkip()
							Loop
						EndIf
					Else
						cEtiqueta := SubStr(cLinha,aCpoKey[2],aCpoKey[3])
						//cEtiqueta := Padr(cEtiqueta,TamSX3("DX7_ETIQ")[1],'')
						If !DXI->(DbSeek(xFilial("DXI")+cGetSafra+cEtiqueta))
							aadd(aNimp,cEtiqueta)
							FT_FSkip()
							Loop		
						EndIf
					EndIf
					// posiciona e troca cEtiqueta para corte com 19 posições
					//Flavio BF em 02/09/2015
					DXI->(DbSeek(xFilial("DXI")+cGetSafra+cEtiqueta))
					cEtiqueta := DXI->DXI_ETIQ
					//Inativa importações anteriores
					dbSelectArea( "DX7" )
					DX7->(dbSetOrder(2))
					DbGotop()
					DX7->(DbSeek(xFilial("DX7")+cGetSafra+cEtiqueta+"1")) //Importacao de HVI Ativa
					While( !DX7->(Eof()).and.   DX7_FILIAL = xFilial("DX7") .and. DX7_SAFRA = cGetSafra.and. DX7_ETIQ  = cEtiqueta)
						RecLock( "DX7", .F. )
						DX7->DX7_ATIVO := "2"
						DX7->(MsUnLock())
						DX7->(DbSkip())
					End
					
					//oModel:DeActivate()
					//Restaura Indice e continua importação
					DX7->(dbSetOrder(1)) // DX7_FILIAL+DX7_SAFRA+DX7_ETIQ+DX7_LAB+DX7_UNI
					DbGotop()
					If !DX7->(DbSeek(xFilial("DX7")+cGetSafra+cEtiqueta+DX1->DX1_LAB+DX1->DX1_UNI)) //Filial+cSafra+etiqueta+laboratorio+Unidade
						oModel:SetOperation( 3 )
					Else
						oModel:SetOperation( 4 )
					EndIf
					
					If lRet := oModel:Activate()
					
						If AGRIFDBSEEK("DXK",cGetSafra+cEtiqueta,2,.F.)
									
							While !Eof()                   .And. ;
								DXK->DXK_SAFRA = cGetSafra .And. ;
								DXK->DXK_ETIQ  = cEtiqueta
								
								If AGRIFDBSEEK("DXJ",DXK->DXK_CODROM,1,.F.)
									While !Eof()                    .And. ; 
										DXJ->DXJ_CODIGO = DXK->DXK_CODROM 
																			
										If DXJ->DXJ_TIPO = '2' .And. DXJ->DXJ_SAFRA  = DXK->DXK_SAFRA	
											If Len(aClassif) > 0
												
												If Ascan(aClassif,{|x| x[1] = DXJ->DXJ_CODIGO}) <= 0
													Aadd(aClassif,{DXJ->DXJ_CODIGO})
												Endif
											Else
												Aadd(aClassif,{DXJ->DXJ_CODIGO})
											Endif	
										Endif
										dbSkip()
									EndDo
								Endif
								dbSelectArea("DXK")
								dbSkip()
							EndDo
						Endif
					
						oModel:SetValue( 'DX7MASTER', 'DX7_FILIAL'	, xFilial("DX7")	)
						oModel:SetValue( 'DX7MASTER', 'DX7_SAFRA'	, cGetSafra		 	)
						oModel:SetValue( 'DX7MASTER', 'DX7_ETIQ'	, cEtiqueta		 	)
						oModel:SetValue( 'DX7MASTER', 'DX7_FARDO'	, substr( cEtiqueta , 14 , 6 ) 		 	)
						oModel:SetValue( 'DX7MASTER', 'DX7_PRENSA'	, substr( cEtiqueta , 13 , 1 ) 		 	)
						oModel:SetValue( 'DX7MASTER', 'DX7_LAB'		, DX1->DX1_LAB 	 	)
						oModel:SetValue( 'DX7MASTER', 'DX7_UNI'		, DX1->DX1_UNI 	 	)
						oModel:SetValue( 'DX7MASTER', 'DX7_NMLAB'	, Posicione("SA2", 1, DX1->(DX1_LAB+DX1_UNI), "A2_NREDUZ"))
						oModel:SetValue( 'DX7MASTER', 'DX7_ATIVO' 	, "1"              )
						oModel:SetValue( 'DX7MASTER', 'DX7_DATU' 	, dDataBase)
						oModel:SetValue( 'DX7MASTER', 'DX7_HORA' 	, Substr( Time(), 1, 5 ))
						oModel:SetValue( 'DX7MASTER', 'DX7_USUATU'	, cUserName)
												
						//nHvi
						For nx := 1 To Len(aStruLay)

							If aStruLay[nX,4] <= 0
								lRet := .F.
								Loop
							EndIf

							If !Empty(cSeparador) 
								If aStruLay[nX,4] <= Len(aLinha)
									cConteudo := aLinha[aStruLay[nX,4]]
									If aStruLay[nX,5] == "N"
										cAux := StrTran(cConteudo,',','.')
										cConteudo := cAux
									Endif
	
									If !Empty(aStruLay[nX,6]) .AND. !Empty(aStruLay[nX,7])
										cAux1 := 0
	
										Do Case
											Case aStruLay[nX,6] == "+"
											cAux1 := VAL(cConteudo) + VAL(alltrim(aStruLay[nX,7]))
											Case aStruLay[nX,6] == "-"
											cAux1 := VAL(cConteudo) - VAL(alltrim(aStruLay[nX,7]))
											Case aStruLay[nX,6] == "*"
											cAux1 := VAL(cConteudo) * VAL(alltrim(aStruLay[nX,7]))
											Case aStruLay[nX,6] == "/"
											cAux1 := VAL(cConteudo) / VAL(alltrim(aStruLay[nX,7]))
										EndCase
										cConteudo := CVALTOCHAR(cAux1)
									EndIf
	
									uConteudo := Converte(aStruLay[nX,5], cConteudo)
									oModel:SetValue('DX7MASTER',aStruLay[nX,1],uConteudo)
								Else
									lDiverg := .T.
								Endif	
							Else
								cConteudo := SubStr(cLinha,aStruLay[nX,2],aStruLay[nX,3])
								//joga valor para variavel cConteudo
								If aStruLay[nX,5] == "N"
									cAux := StrTran(cConteudo,',','.')
									cConteudo := cAux
								Endif
								If !Empty(aStruLay[nX,6]) .AND. !Empty(aStruLay[nX,7])
									cAux1 := 0

									Do Case
										Case aStruLay[nX,6] == "+"
										cAux1 := VAL(cConteudo) + VAL(alltrim(aStruLay[nX,7]))
										Case aStruLay[nX,6] == "-"
										cAux1 := VAL(cConteudo) - VAL(alltrim(aStruLay[nX,7]))
										Case aStruLay[nX,6] == "*"
										cAux1 := VAL(cConteudo) * VAL(alltrim(aStruLay[nX,7]))
										Case aStruLay[nX,6] == "/"
										cAux1 := VAL(cConteudo) / VAL(alltrim(aStruLay[nX,7]))
									EndCase
									cConteudo := CVALTOCHAR(cAux1)
								EndIf
								uConteudo := Converte(aStruLay[nX,5], cConteudo)
								oModel:SetValue('DX7MASTER',aStruLay[nX,1],uConteudo)
							EndIf
							//VALIDAR LIMITES DE VALORES
							If ((aStruLay[nX,8] > 0 .and. uConteudo < aStruLay[nX,8]) .or. (aStruLay[nX,9] > 0 .and. uConteudo > aStruLay[nX,9]))
								lLimite := .F.
								aadd(aLimite,{cEtiqueta,aStruLay[nX,1],uConteudo})
							Endif
							IF alltrim(aStruLay[nX,1]) == "DX7_SCI"
								lSci := .F.
							EndIf
						Next

						If (( lRet := oModel:VldData() ) .and. lLimite) 
							//Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
							oModel:CommitData()
							
							// Formula de SCI Fixa
							If lSci
								DX7->(dbSetOrder(1)) // DX7_FILIAL+DX7_SAFRA+DX7_ETIQ+DX7_LAB+DX7_UNI
								If DX7->(DbSeek(xFilial("DX7")+cGetSafra+cEtiqueta+DX1->DX1_LAB+DX1->DX1_UNI)) //Filial+cSafra+etiqueta+laboratorio+Unidade
									If ((((2.9*DX7->(DX7_RES))-(9.32*DX7->(DX7_MIC))+(1.94*DX7->(DX7_FIBRA))+(4.8*DX7->(DX7_UI))+(0.65*DX7->(DX7_RD)))-412.7) > 0)
										RecLock( "DX7", .F. )
										DX7->(DX7_SCI) := (((2.9*DX7->(DX7_RES))-(9.32*DX7->(DX7_MIC))+(1.94*DX7->(DX7_FIBRA))+(4.8*DX7->(DX7_UI))+(0.65*DX7->(DX7_RD)))-412.7)
										DX7->(MsUnLock())
									Endif
								EndIf
							EndIF

						EndIf
						lLimite := .T. // retorna valor padrao de validação de limites
					EndIf

					If !lRet
						//Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
						aErro := oModel:GetErrorMessage()
						AutoGrLog( STR0021	+ ' [' + AllToChar( cGetLayout ) 	+ ']' ) //"Layout:"
						AutoGrLog( STR0011	+ ' [' + AllToChar( cFile	) 		+ ']' ) //"Arquivo"
						AutoGrLog( STR0022	+ ' [' + Alltrim(AllToChar( FT_FRecno ( ) ))	+ ']' ) //"Linha:"
						AutoGrLog( STR0023	+ ' [' + AllToChar( 'AGRA680' ) 	+ ']' ) //"Programa:"
						AutoGrLog( STR0024	+ ' [' + AllToChar( aErro[2] ) 		+ ']' ) //"Id do campo de origem: "
						AutoGrLog( STR0025 	+ ' [' + AllToChar( aErro[3] ) 		+ ']' ) //"Id do formulário de erro: "
						AutoGrLog( STR0026	+ ' [' + AllToChar( aErro[4] ) 		+ ']' ) //"Id do campo de erro: "
						AutoGrLog( STR0027	+ ' [' + AllToChar( aErro[5] ) 		+ ']' ) //"Id do erro: "
						AutoGrLog( STR0028	+ ' [' + AllToChar( aErro[6] ) 		+ ']' ) //"Mensagem do erro: "
						AutoGrLog( CRLF	)
						lErro := .T.
					Else
						nImp++
					EndIf
					//Desativa o Model
					oModel:DeActivate()	
					FT_FSkip()
				End

				If lErro
					//Move arquivo para pasta de Erros
					Copy File &(cGetPath+cFile) To &(cGetPath+DIRERRO+cFile)
					FErase(cGetPath+cFile)
				Else
					//Move arquivo para pasta dos processados
					Copy File &(cGetPath+cFile) To &(cGetPath+DIRLIDO+cFile)
					FErase(cGetPath+cFile)
				EndIf

			EndIf

		Next nX1
		
		If Len(aClassif) > 0
			AtuClassif(aClassif,cGetSafra)
		Endif	
		
	EndIf

	If lErro
		MostraErro(cGetPath+DIRERRO)
	EndIf
	
	If lDiverg
		AutoGrLog(STR0041) //"Importante: Foram encontradas divergências entre os dados definidos 
					// no layout informando e no arquivo importado. Por favor, confira os resultados esperados."
	Endif
	
	//Exibe resumo de HVI Importados e nao encontrados
	AutoGrLog(STR0030 + alltochar(nTotHvi)) //"HVI Processados : "
	AutoGrLog(STR0031 + alltochar(nImp - len(aLimite))) //"HVI Importados : "
	// checa se houve descarte por validação de limites e exibe no log
	if Len(aLimite) > 0
		AutoGrLog(STR0033 + ': ' + alltochar(len(aLimite)) ) 
		For lX := 1 to Len(aLimite)
			AutoGrLog(alltochar(aLimite[lX,1]) + ' , ' + alltrim(alltochar(aLimite[lX,2])) + ' , ' + alltochar(aLimite[lX,3])) // etiqueta + campo de limite + valor alem do limite
		next
	Endif
	AutoGrLog(STR0032 + alltochar(nTotHvi - nImp)) //"Etiquetas Nao Localizadas : "
	For eX := 1 to Len(aNimp)
		AutoGrLog(alltochar(aNimp[eX])) //"Nao Localizadas : "
	next
	MostraErro()		
	A680GETARQ(@oWnd2)
	oBrowse:updateBrowse()
	RestArea(aAreaDX7)
Return

//-----------------------------------------------------------
/*/{Protheus.doc} A680MarkTd
Marca/Desmaca Todos

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA680
/*/
//-----------------------------------------------------------
Static Function A680MarkTd(lMark)
	Local nX := 0

	For nX := 1 To Len(oLbx:AARRAY)
		If lMark
			oLbx:AARRAY[nX,1] := .T.
		Else
			oLbx:AARRAY[nX,1] := .F.
		EndIf
	Next nX

	oLbx:Refresh()
	lMark := !lMark
Return

//--------------------------------------------------------------
/*/{Protheus.doc} Converte
Converte o conteudo importado conforme o tipo informado(N ou D).

@param: Nil
@author: Aecio Ferreira Gomes
@since: 07/06/2013
@Uso: AGRA680
/*/
//--------------------------------------------------------------
Static Function Converte(cTipo,cConteudo)

	Local uRet := cConteudo

	Do Case

		Case cTipo == "N"
		uRet := Val(cConteudo)
		Case cTipo == "D"
		uRet := cTod(cConteudo)
	EndCase

Return uRet

//--------------------------------------------------------------
/*/{Protheus.doc} AtuClassif
Atualiza o status do romaneio de classificação relacionado aos
registros de HVI

@param: Nil
@author: Bruna Fagundes Rocio
@since: 22/12/2015
@Uso: AGRA680
/*/
//--------------------------------------------------------------
Static Function AtuClassif(aClassif, cSafra)
	Local nX    := 0
	Local cTipo := "2" //Romaneio tipo HVI
	Local nDXK  := 0
	Local nDX7  := 0
	
	For nX := 1 to Len(aClassif)
		
		If AGRIFDBSEEK("DXJ",aClassif[nX][1],1,.F.)
		
			While !Eof()                    .And. ; 
				DXJ->DXJ_CODIGO = aClassif[nX][1]
		
				If DXJ->DXJ_SAFRA = cSafra .And. ;
				   DXJ->DXJ_TIPO  = cTipo
			
					nDXK := 0
					nDX7 := 0
				
					If AGRIFDBSEEK("DXK",aClassif[nX][1]+cSafra,1,.F.)
						While !Eof()                          .And. ;
							DXK->DXK_CODROM = DXJ->DXJ_CODIGO .And. ;
							DXK->DXK_SAFRA  = DXJ->DXJ_SAFRA
							
							nDXK++
							
							If AGRIFDBSEEK("DX7",cSafra+DXK->DXK_ETIQ,2,.F.)
								nDX7++
							Endif
							
							dbSelectArea("DXK")
							DXK->(dbSkip())
						EndDo
						
						dbSelectArea("DXJ")
					Endif
					
					If nDXK > 0 .And. nDX7 > 0
					
						If nDXK = nDX7
							If RecLock("DXJ",.F.)
								DXJ->DXJ_STATUS = "6" //Hvi Total
								msUnlock()
							Endif
						Else
							If RecLock("DXJ",.F.)
								DXJ->DXJ_STATUS = "5" //Hvi Parcial
								msUnlock()
							Endif
						Endif
					
					Endif
				Endif
				dbSkip()
			EndDo		
		Endif
	Next nX
Return .T.

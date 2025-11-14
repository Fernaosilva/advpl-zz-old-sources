#include "CCTA010.CH"
#include "protheus.ch"

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณCCTA010   ณAutor  ณFabio Rogerio Pereira  ณ Data ณ25.04.2002 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณRotina de atualizacao do cadastro de Producao de Equipes     ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณNenhum                                                       ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ                                                             ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณEsta rotina permite as operacoes de pesquisa, visualizacao,  ณฑฑ
ฑฑณ          ณinclusao, alteracao e exclusao da Producao de Equipes        ณฑฑ
ฑฑณ          ณutilizados no Gerenciamento da execucao do Projeto.          ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Generico                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function CCTA010(nCallOpcx)
Local nPos
Private cCadastro := OemToAnsi(STR0001) //"Cadastro de Producao de Equipes"
Private aRotina := MenuDef()

ChkTemplate("CCT")

If AMIIn(44)
	If nCallOpcx<>Nil
		nPos := Ascan(aRotina,{|x| x[4]== nCallOpcx})
		If ( nPos # 0 )
			bBlock := &( "{ |x,y,z,k| " + aRotina[ nPos,2 ] + "(x,y,z,k) }" )
			Eval( bBlock,Alias(),LA8->(Recno()),nPos)
		EndIf
	Else
		mBrowse( 6, 1,22,75,"LA8")
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณCCTA010Dlgบ Autor ณFabio Rogerio Pereiraบ Data ณ  19/04/02  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Producao de Equipes.						   	  					บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CCTA010		                                              	บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function CCTA010Dlg(cAlias,nReg,nOpc)
Local oDlg
Local aSize     := MsAdvSize( .T., .F., 400 )
Local aInfo     := {}						
Local aObjects  := {}						
Local aPosObj   := {}						
Local nOpcA     := 0
Local nX			 := 0
Local bCampo    := {|nCPO| Field(nCPO) }

Local aFolderTit := {"Produtos", "Recursos"}
Local nStyle := 0
Local i := 0
Local j := 0
Local ny := 0
Local aAddSV  := {}

PRIVATE oGD[2]
PRIVATE oFolder
PRIVATE aHeaderSV	:= {{},{}}
PRIVATE aColsSV		:= {{},{}}
PRIVATE aSavN		:= {1,1}

Private aCols   := {}
Private aHeader := {}
Private aGets   := {}
Private aTela   := {}
Private oGet		//Objeto private para poder ser atualizado nos pontos de entrada dos gatilhos
Private oEnch		//Objeto private para poder ser atualizado nos pontos de entrada dos gatilhos

Do Case
	Case nOpc == 3
		nStyle := GD_INSERT + GD_UPDATE + GD_DELETE
	Case ALTERA
		nStyle := GD_INSERT + GD_UPDATE + GD_DELETE
	Otherwise
		nStyle := 0
EndCase

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDivide a tela entre os objetos.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd( aObjects, { 100, 100, .T., .T.} )
AAdd( aObjects, { 100, 100, .T., .T.} )
	
aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPosObj  := MsObjSize( aInfo, aObjects, .T., .F. )

RegToMemory("LA8",IIf(nOpc == 3,.T.,.F.))

// campos do produto que serใo exibidos
aAdd(aAddSV, {;
"LA9_PRODUT", "LA9_DESCRI", "LA9_A",      "LA9_UMA", "LA9_B", "LA9_UMB",;
"LA9_C",      "LA9_UMC",    "LA9_D",      "LA9_UMD",    "LA9_E",      "LA9_UME",    "LA9_F", "LA9_UMF", "LA9_G", "LA9_UMG", "LA9_H",;
"LA9_UMH",    "LA9_I",      "LA9_UMI",    "LA9_J",      "LA9_UMJ",    "LA9_K",      "LA9_UMK",     "LA9_L", "LA9_UML", "LA9_M", "LA9_UMM",;
"LA9_N",      "LA9_UMN",    "LA9_P",      "LA9_UMP",    "LA9_Q",      "LA9_UMQ",    "LA9_R",      "LA9_UMR", "LA9_S", "LA9_UMS", "LA9_T",;
"LA9_UMT",    "LA9_U",      "LA9_UMU",    "LA9_PRODUC", "LA9_QUANT",  "LA9_HRPROD", "LA9_HRIMPR", "LA9_TIPO", "LA9_FORMUL",;
"LA9_FEXTEN"})

// campos do recurso que serใo exibidos
aAdd(aAddSV, {;
"LA9_RECURS", "LA9_DESCRI", "LA9_A",      "LA9_UMA", "LA9_B", "LA9_UMB",;
"LA9_C",      "LA9_UMC",    "LA9_D",      "LA9_UMD",    "LA9_E",      "LA9_UME",    "LA9_F", "LA9_UMF", "LA9_G", "LA9_UMG", "LA9_H",;
"LA9_UMH",    "LA9_I",      "LA9_UMI",    "LA9_J",      "LA9_UMJ",    "LA9_K",      "LA9_UMK",     "LA9_L", "LA9_UML", "LA9_M", "LA9_UMM",;
"LA9_N",      "LA9_UMN",    "LA9_P",      "LA9_UMP",    "LA9_Q",      "LA9_UMQ",    "LA9_R",      "LA9_UMR", "LA9_S", "LA9_UMS", "LA9_T",;
"LA9_UMT",    "LA9_U",      "LA9_UMU",    "LA9_PRODUC", "LA9_QUANT",  "LA9_HRPROD", "LA9_HRIMPR", "LA9_TIPO", "LA9_FORMUL",;
"LA9_FEXTEN"})

dbSelectArea("SX3")
SX3->(dbSetOrder(2))

For i := 1 To Len(aAddSV)
	For j := 1 To Len(aAddSV[i])
		If SX3->(dbSeek(aAddSV[i][j]))
			Aadd(aHeaderSV[i],{Trim(x3titulo()), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_f3, x3_context, x3_cbox, x3_relacao} )
		EndIf
	Next
Next

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 TO aSize[6],aSize[5] PIXEL OF oMainWnd 
	Zero()
	oEnch:= MsMGet():New("LA8", nReg, nOpc,,,,,aPosObj[1],,,,,,oDlg,,.T.,.F.,,.T. )
	
	oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aFolderTit,{},oDlg,,,, .T., .T.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])
	oFolder:bSetOption:={|nFolder| A010SetOption(nFolder,oFolder:nOption,@aCols,@aHeader,@aColsSV,@aHeaderSV,@aSavN,@oGD) }

	// produto
	aHeader := aClone(aHeaderSV[1])
	
	If nOpc == 3
		CreateEmpty(aCols, aHeader)
	Else
		dbSelectArea("LA9")
		dbSetOrder(1)
		If MsSeek(xFilial("LA9") + LA8->LA8_CODIGO)
			While !LA9->(Eof()) .And. (LA9->LA9_CODIGO == LA8->LA8_CODIGO) .And. (xFilial("LA9") == LA9->LA9_FILIAL)
        
				If Empty(LA9->LA9_RECURS)
				
					// produto
					aAdd(aColsSV[1], Array(Len(aHeaderSV[1]) + 1))
	
					For ny := 1 to Len(aHeaderSV[1])
						If aHeaderSV[1][ny][10] != "V"
							aColsSV[1][Len(aColsSV[1])][ny] := LA9->(FieldGet(FieldPos(aHeaderSV[1][ny][2])))
						Else

							// campos virtuais
							Do Case
								Case AllTrim(aHeaderSV[1][ny][2]) == "LA9_DESCRI"
									aColsSV[1][Len(aColsSV[1])][ny] := ReadValue("SB1", 1, xFilial("SB1") + LA9->LA9_PRODUT, "B1_DESC")
								Otherwise
									aColsSV[1][Len(aColsSV[1])][ny] := CriaVar(aHeaderSV[1][ny][2])
							EndCase
						EndIf
			
						aColsSV[1][Len(aColsSV[1])][Len(aHeaderSV[1])+1] := .F.
					Next
				Else
				
					// recurso
					aAdd(aColsSV[2], Array(Len(aHeaderSV[2]) + 1))
	
					For ny := 1 to Len(aHeaderSV[2])
						If aHeaderSV[2][ny][10] != "V"
							aColsSV[2][Len(aColsSV[2])][ny] := LA9->(FieldGet(FieldPos(aHeaderSV[2][ny][2])))
						Else

							// campos virtuais
							Do Case
								Case AllTrim(aHeaderSV[2][ny][2]) == "LA9_DESCRI"
									aColsSV[2][Len(aColsSV[2])][ny] := ReadValue("AE8", 1, xFilial("AE8") + LA9->LA9_RECURS, "AE8_DESCRI")
									
								Otherwise
									aColsSV[2][Len(aColsSV[2])][ny] := CriaVar(aHeaderSV[2][ny][2])
							EndCase
						EndIf
			
						aColsSV[2][Len(aColsSV[2])][Len(aHeaderSV[2])+1] := .F.
					Next
        EndIf

				LA9->(dbSkip())				
			End
		EndIf
		
	EndIf

	oGD[1]:= MsNewGetDados():New(2,2,2,2,nStyle,"T_CCTA010LinOk", "T_CCTA010TudOk","",,,120,/*fieldok*/,/*superdel*/,/*delok*/,oFolder:aDialogs[1], aHeaderSV[1], aColsSV[1])
	oGD[1]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oGD[1]:oBrowse:Refresh(.T.)

	// recurso
	aHeader := aClone(aHeaderSV[2])
	
	If nOpc == 3
		CreateEmpty(aCols, aHeader)
	Else
		/*Preenche(aHeaderSV, aColsSV, 2,;
			{"LA9",;
			 1,;
			 xFilial("LA9") + LA8->LA8_CODIGO,;
			 {|| (LA9->LA9_CODIGO == LA8->LA8_CODIGO) .And. (xFilial("LA9") == LA9->LA9_FILIAL)};
			}, {|cField| Alert(cField)})*/

		If Empty(aColsSV[2])
			CreateEmpty(aCols, aHeaderSV[2])		
		Else
			aCols := aClone(aColsSV[2])
		EndIf
	EndIf
	
	oGD[2]:= MsNewGetDados():New(2,2,2,2,nStyle,"T_CCT2010LinOk","T_CCT2010TudOk","",,,120,/*fieldok*/,/*superdel*/,/*delok*/,oFolder:aDialogs[2], aHeaderSV[2], aColsSV[2])	
	oGD[2]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oGD[2]:oBrowse:Refresh(.T.)

	aHeader := aClone(aHeaderSV[1])
	aCols		:= aClone(aColsSV[1])
	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:= 1, IIf(Obrigatorio(aGets,aTela) .And. oGD[1]:TudoOk(),oDlg:End(),nOpcA:= 0)},{||oDlg:End()}) 

// se confirmou, grava/deleta os dados.
If nOpcA == 1
	CCTA010Grava(nOpc)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณCCTA010Linบ Autor ณFabio Rogerio Pereiraบ Data ณ  23/04/02  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao da linha								    	  									บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CCTA010		                                              	บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function CCTA010LinOk(nx)
	Local lRet	    := MaCheckCols(aHeader,aCols,n)
	Local aArea     := GetArea()
	Local nPosProd  := aScan(aHeader,{|x| AllTrim(x[2])=="LA9_PRODUT"})
	Local nPosFormu := aScan(aHeader,{|x| AllTrim(x[2])=="LA9_FORMUL"})
	Local nPosFexte := aScan(aHeader,{|x| AllTrim(x[2])=="LA9_FEXTEN"})
	Local nPosQuant := aScan(aHeader,{|x| AllTrim(x[2])=="LA9_QUANT"})
	Default nx      := oGD[1]:nAt
	
	If lRet

	 	If nPosProd > 0 .And. nPosFormu > 0 .And. nPosFexte > 0 .And. nPosQuant > 0
		 	If Empty(aCols[n][nPosProd]) .Or. (Empty(aCols[n][nPosFormu]) .And. Empty(aCols[n][nPosFexte]) .And. aCols[n][nPosQuant] <= 0)
				lRet := .F.
				Help(" ", 1, "CCT0101")
			EndIf
		EndIf
	EndIf
	RestArea(aArea)
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณCCTA010Tudบ Autor ณFabio Rogerio Pereiraบ Data ณ  19/04/02  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Producao de Equipes.						   	  					บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CCTA010		                                              	บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function CCTA010TudOk()
Local lRet	:= .T.        
Local nX    := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidacao Final. Verifica se os produtos e as formulas foram preenchidas.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(oGD[1]:Acols)
	If !oGD[1]:Acols[nx][Len(oGD[1]:Acols[nx])]
		If !T_CCTA010LinOK(nX)
			lRet := .F.
			Exit
		EndIf
	EndIf
Next

	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณCCTA010Tudบ Autor ณFabio Rogerio Pereiraบ Data ณ  19/04/02  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Producao de Equipes.						   	  					บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CCTA010		                                              	บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function CCTA010Grava(nOpc)
Local nI      := 0
Local nPos    := 0
Local nPTipo  := 0
Local nPProduc:= 0
Local i				:= 0
Local bCampo

Local nPProduto := aScan(oGD[1]:aHeader,{|x| AllTrim(x[2]) == "LA9_PRODUT"})				
Local nPRecurso := aScan(oGD[2]:aHeader,{|x| AllTrim(x[2]) == "LA9_RECURS"})				

Begin Transaction

	If nOpc == 5 //EXCLUSAO
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe for exclusao executa a delecao dos registros.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("LA9")
		DbSetOrder(1)
		DbSeek(xFilial("LA9")+LA8->LA8_CODIGO)
		While !Eof() .And. (LA9->LA9_FILIAL == xFilial("LA9")) .And. (LA9->LA9_CODIGO == LA8->LA8_CODIGO)
			Reclock( "LA9" ,.F.,.T.)
			DbDelete()
			MsUnlock()
			DbSkip()
		End
			
		DbSelectArea("LA8")
		Reclock( "LA8" ,.F.,.T.)
		DbDelete()
		MsUnlock()
	Else
		If nOpc == 4 //ALTERACAO
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSe for alteracao apaga os produtos para incluir novamente.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			DbSelectArea("LA9")
			DbSetOrder(1)
			DbSeek(xFilial("LA9")+M->LA8_CODIGO)
			While !Eof() .And. (xFilial("LA9") == LA9->LA9_FILIAL) .And. (M->LA8_CODIGO == LA9->LA9_CODIGO)
				RecLock("LA9",.F.,.T.)
				DbDelete()
				MsUnlock()
				DbSkip()
			End
		EndIf
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava o cabecalho da producao de equipes (LA8).ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpc <> 3
			RecLock("LA8",.F.) 
		Else
			RecLock("LA8",.T.) 
		Endif           
		    
		For nI:=1 To FCount()
			If ( FieldName(nI) == "LA8_FILIAL" )
				FieldPut(nI, xFilial("LA8"))
			ElseIf ( FieldName(nI) == "LA8_PRODUC" )
			
				nPTipo  := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_TIPO"})
				nPProduc:= aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_PRODUC"})				
				nPos    := aScan(aCols,{|x| AllTrim(x[nPTipo]) == "1"})
				
				FieldPut(nI, IIf(nPos > 0,aCols[nPos,nPProduc],0))
			Else
				FieldPut(nI, M->&(FieldName(nI)))
			EndIf
		Next nI
		

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava os produtos da producao de equipe.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI:=1 To Len(oGD[1]:aCols)
			If !oGD[1]:Acols[ni][Len(oGD[1]:Acols[ni])] .And. !Empty(oGD[1]:Acols[ni][nPProduto])

				DbSelectArea("LA9")
				Reclock("LA9",.T.)
				bCampo := {|nCPO| Field(nCPO) }
				
				Replace LA9->LA9_FILIAL  With xFilial("LA9")
				Replace LA9->LA9_CODIGO  With M->LA8_CODIGO
				
				For i := 1 To LA9->(FCount())
					If (EVAL(bCampo,i) <> "LA9_FILIAL") .And. (EVAL(bCampo,i) <> "LA9_CODIGO")
						nPos:= Ascan(aHeaderSV[1],{|x| EVAL(bCampo,i) $ x[2]})
						
						If (nPos > 0)
							Replace LA9->&(EVAL(bCampo,i)) With FGet(aHeaderSV[1], oGD[1]:Acols[ni], EVAL(bCampo,i))
						EndIf
					EndIf
				Next i
				
				MsUnlock()
			EndIf	
		Next nI
		
		For nI:=1 To Len(oGD[2]:aCols)
			If !oGD[2]:Acols[ni][Len(oGD[2]:Acols[ni])].And. !Empty(oGD[2]:Acols[ni][nPRecurso])
				DbSelectArea("LA9")
				Reclock("LA9",.T.)
				bCampo := {|nCPO| Field(nCPO) }
				
				Replace LA9->LA9_FILIAL  With xFilial("LA9")
				Replace LA9->LA9_CODIGO  With M->LA8_CODIGO
				
				For i := 1 To LA9->(FCount())
					If (EVAL(bCampo,i) <> "LA9_FILIAL") .And. (EVAL(bCampo,i) <> "LA9_CODIGO")
						nPos:= Ascan(aHeaderSV[2],{|x| EVAL(bCampo,i) $ x[2]})
						
						If (nPos > 0)
							Replace LA9->&(EVAL(bCampo,i)) With FGet(aHeaderSV[2], oGD[2]:Acols[ni], EVAL(bCampo,i))//GDFieldGet(EVAL(bCampo,i),nI)
						EndIf
					EndIf
				Next i
				
				MsUnlock()
			EndIf	
		Next nI		
	EndIf
End Transaction

Return

Static Function A010SetOption(nFolder,nOldFolder,aCols,aHeader,aColsSV,aHeaderSV,aSavN,oGD,oGraph)
           
If nOldFolder <= Len(aHeaderSV) .And. !Empty(aHeaderSV[nOldFolder])

	// salva o conteudo da GetDados se existir
	aColsSV[nOldFolder]		:= aClone(aCols)
	aHeaderSV[nOldFolder]	:= aClone(aHeader)
	aSavN[nOldFolder]		:= oGD[nFolder]:nAt
	oGD[nOldFolder]:oBrowse:lDisablePaint	:= .T.	
EndIf

If nFolder!=Nil.And.nFolder <= Len(aHeaderSV) .And. !Empty(aHeaderSV[nFolder])
	oGD[nFolder]:oBrowse:lDisablePaint	:= .F.

	// restaura o conteudo da GetDados se existir
	aCols	:= aClone(aColsSV[nFolder])
	aHeader := aClone(aHeaderSV[nFolder])
	oGD[nFolder]:nAt := aSavN[nFolder]
	oGD[nFolder]:oBrowse:Refresh()
	nGDAtu	:= nFolder
EndIf

Return

Static Function CreateEmpty(aCols, aHeader)
	Local ni := 0
	
	aCols := Array(1, Len(aHeader) + 1)

	For nI:= 1 To Len(aHeader)
		aCols[1, ni] := CriaVar(aHeader[ni, 2], .T.)      		
	Next
	
	aCols[1, Len(aHeader) + 1] := .F.
Return
		
Static Function FGet(aHeader, aCols, cFieldName)
	Local nPos := aScan(aHeader,{|x| AllTrim(x[2])==cFieldName})
	Local cValue := ""
	
	If nPos > 0 .And. nPos <= Len(aCols)
		cValue := aCols[nPos] 
	EndIf
Return cValue

Template Function CCT2010LinOk(nx)
	Local lRet	    := MaCheckCols(aHeader,aCols,n)
	Local aArea     := GetArea()
	Local nPosRec  := aScan(aHeader,{|x| AllTrim(x[2])=="LA9_RECURS"})
	Local nPosFormu := aScan(aHeader,{|x| AllTrim(x[2])=="LA9_FORMUL"})
	Local nPosFexte := aScan(aHeader,{|x| AllTrim(x[2])=="LA9_FEXTEN"})
	Local nPosQuant := aScan(aHeader,{|x| AllTrim(x[2])=="LA9_QUANT"})
	Default nx      := oGD[2]:nAt
	
	If lRet

		If nPosRec > 0 .And. nPosFormu > 0 .And. nPosFexte > 0 .And. nPosQuant > 0
			If Empty(aCols[n][nPosRec]) .Or. (Empty(aCols[n][nPosFormu]) .And. Empty(aCols[n][nPosFexte]) .And. aCols[n][nPosQuant] <= 0)
				lRet := .F.
				Help(" ", 1, "CCT0101")
			EndIf
		EndIf
	EndIf
	RestArea(aArea)
Return lRet

Template Function CCT2010TudOk()
Local lRet	:= .T.        
Local nX    := 0

For nX := 1 to Len(oGD[2]:Acols)
	If !oGD[2]:Acols[nx][Len(oGD[2]:Acols[nx])]
		If !T_CCT2010LinOK(nX)
			lRet := .F.
			Exit
		EndIf
	EndIf
Next
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMenuDef   ณ Autor ณ Ana Paula N. Silva     ณ Data ณ08/12/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Utilizacao de menu Funcional                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณArray com opcoes da rotina.                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณParametros do array a Rotina:                               ณฑฑ
ฑฑณ          ณ1. Nome a aparecer no cabecalho                             ณฑฑ
ฑฑณ          ณ2. Nome da Rotina associada                                 ณฑฑ
ฑฑณ          ณ3. Reservado                                                ณฑฑ
ฑฑณ          ณ4. Tipo de Transao a ser efetuada:                        ณฑฑ
ฑฑณ          ณ		1 - Pesquisa e Posiciona em um Banco de Dados     ณฑฑ
ฑฑณ          ณ    2 - Simplesmente Mostra os Campos                       ณฑฑ
ฑฑณ          ณ    3 - Inclui registros no Bancos de Dados                 ณฑฑ
ฑฑณ          ณ    4 - Altera o registro corrente                          ณฑฑ
ฑฑณ          ณ    5 - Remove o registro corrente do Banco de Dados        ณฑฑ
ฑฑณ          ณ5. Nivel de acesso                                          ณฑฑ
ฑฑณ          ณ6. Habilita Menu Funcional                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MenuDef()
Local aRotina   := {	{ Oemtoansi(STR0002),"AxPesqui", 0 , 1},; // "Pesquisar" //"Pesquisar"
							 	{ Oemtoansi(STR0003),"T_CCTA010Dlg", 0 , 2},; // "Visualizar" //"Visualizar"
								{ Oemtoansi(STR0004),"T_CCTA010Dlg", 0 , 3},; //"Incluir" //"Incluir"
								{ Oemtoansi(STR0005),"T_CCTA010Dlg", 0 , 4},; //"Alterar" //"Alterar"
								{ Oemtoansi(STR0006),"T_CCTA010Dlg", 0 , 5} } //"Excluir" //"Excluir"
Return(aRotina)
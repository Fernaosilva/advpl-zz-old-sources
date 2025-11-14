#INCLUDE "sm4a010.ch"
#INCLUDE "protheus.CH"
#INCLUDE "SDIC.CH"

#define K_Visualizar 	2   //   Visualizar
#define K_Incluir		3   //   Incluir
#define K_Alterar 		4   //   Alterar
#define K_Excluir		5   //   Excluir

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³sm4a010   ºAutor  ³Paulo Carnelossi    º Data ³  30/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela Inicial do Configurador de Layout                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM4A010()

PRIVATE aRotina 	:= menudef()	

If IsAdmin(cUsuario())
	// carrega os campos para layout
	dbSelectArea("SAF")
	If FieldPos("AF_LAYOUT") == 0
	   M1A160CriaCpo()
	EndIf
	Popular_SAF()
	
	dbSelectArea("SAD")
	If FieldPos("AD_BOLETO") == 0
	   M4A010CriaCpo()
	EndIf
	SAD->(dbSetOrder(1))
	mBrowse("SAD",STR0007,aRotina,,,,,)  //"Configurador de Layout para Impressao"
EndIf

Return

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ STR0001,	STR0002		,1})  //"Pesquisar"###"AxPesqui"
Aadd(aRotina,{ STR0003,	"M4A010Dlg"	,2})  //"Visualizar"
Aadd(aRotina,{ STR0004,	"M4A010Dlg"	,3})  //"Incluir"
Aadd(aRotina,{ STR0005,	"M4A010Dlg"	,4})  //"Alterar"
Aadd(aRotina,{ STR0006,	"M4A010Dlg"	,5})  //"Excluir"
Aadd(aRotina,{ STR0022,	"ImpRegua"	,3})	   //"Imprime Regua"

return aRotina		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4A010Dlg ºAutor  ³Paulo Carnelossi    º Data ³  30/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Manutencao do Configurador de Layout de Notas Fiscais       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4A010Dlg(cAlias,nReg,nOpc)
Local oDlg, nX, nZ
Local oWnd
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local aBtn
Local oFontAutor
Local oFont
Local lOk := .F.
Local nY, cCampo, nPos
Local lRet := .T.

Private oGet, aCols, aHeader := {}
Private aGetDados 	:= {,,}
Private aCampos   	:= {{},{},{}}
Private lVazio    	:= .T.
Private cTpLayoutAnt := ""
Private aGradeLimpa  := {.F., .F., .F.}
Private nRecnoSAD		:= If(nOpc==K_Incluir,0,SAD->(Recno()))
Private aRecnoSAE    := {{},{},{}}
Private nOpcx := nOpc

dbSelectArea("SAD")
aBtn := {}
If nOpc == K_Incluir .Or. nOpc == K_Alterar
	aAdd(aBtn, 	{"LBOK"   		,{||M4A010Incl()}		, STR0008, STR0004 })  //"Incluir Campo Padrao"###"Incluir"
	aAdd(aBtn, 	{"PEDIDO"   	,{||M4A010Boleto(nOpc)}	, "Formatacao do Boleto Bancario", "Boleto" })
EndIf

DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-017 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 000,-014 BOLD

//monta aheader para montar getdados
dbSelectArea("SAE")
M4A010MontaHeader(aHeader)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.,400)
aObjects := {} 

AAdd( aObjects, { 300, 60, .t., .f.} )
AAdd( aObjects, { 290, 93, .T., .T. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

aFolders := {STR0009, STR0010, STR0011} //"Cabecalho"###"Detalhe"###"Rodape"
DEFINE MSDIALOG oDlg TITLE STR0012 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL  //"Configuracao de Layout"

	oDlg:lMaximized := .F.	
	
	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3]+25,aPosObj[1,4],"SAD",nOpc,,,,,)  //,aNotUsed,aChangeField,lColumn,oWnd,lFolder	

	oFolder := TFolder():New(aPosObj[2,1]+25,aPosObj[2,2],aFolders,{},oDlg,,,,.T.,.F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,4]-aPosObj[2,3],)
	
	For nX := 1 TO Len(aGetDados)
		aGetDados[nX] := MsGetDados():New( aPosObj[2,1]-45,aPosObj[2,2],aPosObj[2,3]-75,aPosObj[2,4]-5,aHeader,nOpc,,,"M4A010LOk","M4A010TdOK",,,,,,,,"M4M12ODEL",oFolder:aDialogs[nX])
		aGetDados[nX]:oBrowse:bGotFocus	:= {||If(nOpc==K_Incluir,A010CabOk(oMsmGet),.T.) }
		aGetDados[nX]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	Next
	
	If nOpc == K_Incluir
		GradeLimpa()
	Else
		AltLayout(SAD->AD_COD,SAD->AD_TLAYOUT)
	EndIf	

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||lOk:=.T.,Iif(oMsmGet:ChkRequired() .AND. M4A010TdOk(nOpc),oDlg:End(),lOk := .F.)},{||oDlg:End()},,aBtn),oMsmget:oBox:Align := CONTROL_ALIGN_TOP,oFolder:Align := CONTROL_ALIGN_ALLCLIENT)

If lOk .And. nOpc == K_Incluir
	
	dbSelectArea("SAD")
	RecLock("SAD", .T.)
	SAD->AD_FILIAL 	 := xFilial("SAD")
	SAD->AD_COD 	 := M->AD_COD
	SAD->AD_DESCRI	 := M->AD_DESCRI
	SAD->AD_TLAYOUT  := M->AD_TLAYOUT
	SAD->AD_NROLIN   := M->AD_NROLIN
	SAD->AD_LINDET   := M->AD_LINDET
	SAD->AD_LINPAG   := M->AD_LINPAG
	If M->AD_TLAYOUT == "3" .And. ! Empty(M->AD_BOLETO)
		SAD->AD_BOLETO  := M->AD_BOLETO
	EndIf	
	MsUnLock()
	
	dbSelectArea("SAE")
	For nX := 1 TO 3 //Cabecalho-detalhe-rodape
		If ! Empty(aCampos[nX])
	 		For nZ := 1 TO Len(aGetDados[nX]:aCols)
	 			If ! (nZ > len(aCampos[nX]))
		 			If ! Empty(aCampos[nX][nZ])
				 		If ! aGetDados[nX]:aCols[nZ][Len(aHeader)+1]
				 			If !dbSeek(xFilial("SAE")+M->AD_COD+Str(nX,1)+aCampos[nX][nZ][2])
								RecLock("SAE", .T.)
							Else
								RecLock("SAE", .F.)
							EndIf
							SAE->AE_FILIAL	:= xFilial("SAE")
							SAE->AE_COD 	:= M->AD_COD
							SAE->AE_TIPO 	:= Str(nX,1)
							SAE->AE_CAMPO   := aCampos[nX][nZ][1]
							SAE->AE_ORDEM   := aCampos[nX][nZ][2]
							SAE->AE_ALIAS	:= aCampos[nX][nZ][3]
							SAE->AE_DESCCPO := aGetDados[nX]:acols[nZ][1]
							SAE->AE_LINHA   := aGetDados[nX]:acols[nZ][2]
							SAE->AE_COLUNA  := aGetDados[nX]:acols[nZ][3]
							SAE->AE_LINFIM	:= aGetDados[nX]:acols[nZ][4]
							SAE->AE_COLFIM  := aGetDados[nX]:acols[nZ][5]
							MsUnLock()
						Endif
					Endif
				EndIf
			Next nZ
	 	EndIf
	Next nX

ElseIf lOk .And. nOpc == K_Alterar
	//bloco para gravacao da edicao 
	dbSelectArea("SAD")
	dbGoto(nRecnoSAD)
	RecLock("SAD", .F.)
	SAD->AD_COD 	 := M->AD_COD
	SAD->AD_DESCRI	 := M->AD_DESCRI
	SAD->AD_TLAYOUT  := M->AD_TLAYOUT
	SAD->AD_NROLIN   := M->AD_NROLIN
	SAD->AD_LINDET   := M->AD_LINDET
	SAD->AD_LINPAG   := M->AD_LINPAG
	If M->AD_TLAYOUT == "3" .And. ! Empty(M->AD_BOLETO)
		SAD->AD_BOLETO  := M->AD_BOLETO
	EndIf	
	MsUnLock()
	
	dbSelectArea("SAE")
	For nX := 1 TO 3 //Cabecalho-detalhe-rodape
		If ! Empty(aCampos[nX])
		 	For nZ := 1 TO Len(aGetDados[nX]:aCols)
		 		If ! Empty(aCampos[nX][nZ])
			 		If ! aGetDados[nX]:aCols[nZ][Len(aHeader)+1]
			 			If nZ <= Len(aRecnoSAE[nX])
				 		   dbGoto(aRecnoSAE[nX][nZ])
							RecLock("SAE", .F.)    //EDICAO 
						Else
							RecLock("SAE", .T.)  //NOVO REGISTRO
						EndIf
						SAE->AE_FILIAL	:= xFilial("SAD")
						SAE->AE_COD 	:= M->AD_COD
						SAE->AE_TIPO 	:= Str(nX,1)
						SAE->AE_CAMPO  := aCampos[nX][nZ][1]
						SAE->AE_ORDEM  := aCampos[nX][nZ][2]
						SAE->AE_ALIAS	:= aCampos[nX][nZ][3]
						SAE->AE_DESCCPO:= aGetDados[nX]:acols[nZ][1]
						SAE->AE_LINHA  := aGetDados[nX]:acols[nZ][2]
						SAE->AE_COLUNA := aGetDados[nX]:acols[nZ][3]
						SAE->AE_LINFIM	:= aGetDados[nX]:acols[nZ][4]
						SAE->AE_COLFIM := aGetDados[nX]:acols[nZ][5]
						MsUnLock()
					Else
						If nZ <= Len(aRecnoSAE[nX])
				 			dbGoto(aRecnoSAE[nX][nZ])
							RecLock("SAE", .F.)
			            	dbDelete()
							MsUnLock()
						EndIf	
					EndIf
				EndIf
			Next nZ
	 	EndIf
	Next nX
	
ElseIf lOk .And. nOpc == K_Excluir
	//bloco para gravacao exclusao
	dbSelectArea("SAE")
	For nX := 1 TO 3 //Cabecalho-detalhe-rodape
		If ! Empty(aRecnoSAE[nX])
		 	For nZ := 1 TO Len(aGetDados[nX]:aCols)
				If ! Empty(aRecnoSAE[nX][nZ])
					dbGoto(aRecnoSAE[nX][nZ])
					RecLock("SAE", .F.)
					dbDelete()
					MsUnLock()
				EndIf
		 	Next nZ
		EndIf
	Next nX

	dbSelectArea("SAD")
	dbGoto(nRecnoSAD)
	RecLock("SAD", .F.)
	dbDelete()
	MsUnLock()

EndIf

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4A010LOk ºAutor  ³Paulo Carnelossi    º Data ³  04/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³para futuras implementacoes linha ok da grade               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4A010LOk()
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4A010TdOKºAutor  ³Paulo Carnelossi    º Data ³  04/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ tratamento se houve alteracao na combo de tipo de layout   º±±
±±º          ³ se deve ou nao alterar a grade                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4A010TdOK( nOpc )
Local lRetorno := .T.

	// Incluir - Tipo de layout foi alterado	
	If ( nOpc == K_Incluir ) .AND. ( cTpLayoutAnt != M->AD_TLAYOUT )
		aGetDados[1]:oBrowse:SetFocus()
		lRetorno := .F.
	EndIf

Return( lRetorno )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M12ODEL ºAutor  ³Paulo Carnelossi    º Data ³  04/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Somente permite excluir linhas da grade inclusao/alteracao  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M12ODEL()
Return(If(nOpcx==5.OR.nOpcx==2, .F., .T.))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A010CabOk ³ Autor ³ Edson Maricate        ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa  as validacoes da Enchoice                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A010CabOk(oMsmGet)
Local lRet 	  := .T.

If !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
Else
	If cTpLayoutAnt != M->AD_TLAYOUT
		aGetDados[1]:oBrowse:SetFocus()
	EndIf	
	//IncLayout()
	AltLayout(M->AD_COD,M->AD_TLAYOUT)//por Daniel Matos
EndIf 

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncLayout ºAutor  ³Paulo Carnelossi    º Data ³  04/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui linhas na grade para alteracao baseado em SAF        º±±
±±º          ³CADASTRO DE CAMPOS PARA IMPRESSAO NO LAYOUT                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IncLayout()
Local cCampo, cOrdem, cAlias
Local aLinhas       := { 0, 0 , 0}

If !lVazio
	If cTpLayoutAnt != M->AD_TLAYOUT
   		If Aviso(STR0013,STR0014, {STR0015, STR0016}) == 1 //"Atencao"###"O tipo do layout foi alterado. Exclui as linhas da Grade Atual ?"###"Sim"###"Nao"
	   		GradeLimpa()
			lVazio := .T.
			AltLayout(M->AD_COD,M->AD_TLAYOUT)//por Daniel Matos
		EndIf
	EndIf	
EndIf

If lVazio
	dbSelectArea("SAF")
	dbSetOrder(2)
	dbGotop()
	cTpLayoutAnt := M->AD_TLAYOUT
	lVazio := .F.
	
	While SAF->(!Eof() .And. AF_FILIAL == xFilial("SAF")) 
	
		If SAF->AF_LAYOUT != cTpLayoutAnt //.Or. Empty(SAF->AF_ALIAS)
	   		SAF->(dbSkip())
			Loop
		EndIf	
		
		cCampo := SAF->AF_CAMPO
		cOrdem := SAF->AF_ORDEM
		cAlias := SAF->AF_ALIAS

		If ! aGradeLimpa[Val(SAF->AF_TIPO)]
			aAdd(aGetDados[Val(SAF->AF_TIPO)]:aCols,Array(Len(aHeader)+1))
		Else	
			aGradeLimpa[Val(SAF->AF_TIPO)] := .F.
		EndIf	
		
		aGetDados[Val(SAF->AF_TIPO)]:aCols[Len(aGetDados[Val(SAF->AF_TIPO)]:aCols)][1] := SAF->AF_DESCCPO
		aGetDados[Val(SAF->AF_TIPO)]:aCols[Len(aGetDados[Val(SAF->AF_TIPO)]:aCols)][2] := 0
		aGetDados[Val(SAF->AF_TIPO)]:aCols[Len(aGetDados[Val(SAF->AF_TIPO)]:aCols)][3] := 0
		aGetDados[Val(SAF->AF_TIPO)]:aCols[Len(aGetDados[Val(SAF->AF_TIPO)]:aCols)][4] := 0
		aGetDados[Val(SAF->AF_TIPO)]:aCols[Len(aGetDados[Val(SAF->AF_TIPO)]:aCols)][5] := 0
		aGetDados[Val(SAF->AF_TIPO)]:aCols[Len(aGetDados[Val(SAF->AF_TIPO)]:aCols)][6] := ""
		aGetDados[Val(SAF->AF_TIPO)]:aCols[Len(aGetDados[Val(SAF->AF_TIPO)]:aCols)][Len(aHeader)+1] := .F.
		aLinhas[Val(SAF->AF_TIPO)]++
		aGetDados[Val(SAF->AF_TIPO)]:nMax := aLinhas[Val(SAF->AF_TIPO)]
	
		aAdd(aCampos[Val(SAF->AF_TIPO)], {cCampo, cOrdem, cAlias})
		
		SAF->(dbSkip())
		
	End
	
	dbSelectArea("SAF")
	dbSetOrder(1)
	
	dbSelectArea("SAD")
	aGetDados[1]:refresh()
	aGetDados[2]:refresh()
	aGetDados[3]:refresh()

EndIf

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AltLayout ºAutor  ³Paulo Carnelossi    º Data ³  04/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui linhas na grade para alteracao baseado em SAE        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AltLayout(cCod,cTpLay)
Local aLinhas       := { 0, 0 , 0}

dbSelectArea("SAE")
dbSetOrder(1)

If lVazio    

	GradeLimpa()

	If dbSeek(xFilial("SAE")+cCod)
		cTpLayoutAnt := cTpLay
		
		While SAE->(!Eof() .And. AE_COD == cCod .And. AE_FILIAL == xFilial("SAD"))
		
			cCampo := SAE->AE_CAMPO
			cOrdem := SAE->AE_ORDEM
			cAlias := SAE->AE_ALIAS
	
			If ! aGradeLimpa[Val(SAE->AE_TIPO)]
				aAdd(aGetDados[Val(SAE->AE_TIPO)]:aCols,Array(Len(aHeader)+1))
			Else	
				aGradeLimpa[Val(SAE->AE_TIPO)] := .F.
			EndIf	
			
			aGetDados[Val(SAE->AE_TIPO)]:aCols[Len(aGetDados[Val(SAE->AE_TIPO)]:aCols)][1] := SAE->AE_DESCCPO
			aGetDados[Val(SAE->AE_TIPO)]:aCols[Len(aGetDados[Val(SAE->AE_TIPO)]:aCols)][2] := SAE->AE_LINHA
			aGetDados[Val(SAE->AE_TIPO)]:aCols[Len(aGetDados[Val(SAE->AE_TIPO)]:aCols)][3] := SAE->AE_COLUNA
			aGetDados[Val(SAE->AE_TIPO)]:aCols[Len(aGetDados[Val(SAE->AE_TIPO)]:aCols)][4] := SAE->AE_LINFIM
			aGetDados[Val(SAE->AE_TIPO)]:aCols[Len(aGetDados[Val(SAE->AE_TIPO)]:aCols)][5] := SAE->AE_COLFIM
			aGetDados[Val(SAE->AE_TIPO)]:aCols[Len(aGetDados[Val(SAE->AE_TIPO)]:aCols)][6] := ""
			aGetDados[Val(SAE->AE_TIPO)]:aCols[Len(aGetDados[Val(SAE->AE_TIPO)]:aCols)][Len(aHeader)+1] := .F.
			aLinhas[Val(SAE->AE_TIPO)]++
			aGetDados[Val(SAE->AE_TIPO)]:nMax := aLinhas[Val(SAE->AE_TIPO)]
			aGetDados[Val(SAE->AE_TIPO)]:refresh()
		
			aAdd(aCampos[Val(SAE->AE_TIPO)], {cCampo, cOrdem, cAlias})
			aAdd(aRecnoSAE[Val(SAE->AE_TIPO)], SAE->(Recno()))
	
			SAE->(dbSkip())
			
		End
		
		lVazio := .F.
	Else
		IncLayout()//por Daniel Matos
	EndIf
Else
	IncLayout()//por Daniel Matos
EndIf

dbSelectArea("SAD")

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4A010InclºAutor  ³Paulo Carnelossi    º Data ³  04/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui uma linha na grade com campos padrao (sem alias)     º±±
±±º          ³utilizando consulta padrao SAF                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4A010Incl()
Local nX

If ConPad1(,,,"SAF")
   If SAF->(!Eof())
    	nX := Val(SAF->AF_TIPO) 
    	If ! Empty( aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][1] )
			aAdd(aGetDados[nX]:aCols ,Array(Len(aHeader)+1))
		EndIf
		aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][1] := SAF->AF_DESCCPO
		aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][2] := 0
		aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][3] := 0
		aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][4] := 0
		aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][5] := 0
		aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][6] := ""
		aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][Len(aHeader)+1] := .F.
		aGetDados[nX]:nMax += 1
		aGetDados[nX]:refresh()
		aAdd(aCampos[nx], { SAF->AF_CAMPO, SAF->AF_ORDEM, SAF->AF_ALIAS})
	EndIf
EndIf	

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GradeLimpaºAutor  ³Paulo Carnelossi    º Data ³  04/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta uma grade com apenas 1 linha em branco                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GradeLimpa()
Local nX
aGradeLimpa  := {.T., .T., .T.}

For nX := 1 TO 3 //Cabecalho-detalhe-rodape
	aGetDados[nX]:aCols := {}
	aAdd(aGetDados[nX]:aCols,Array(Len(aHeader)+1))
	aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][1] := ""
	aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][2] := 0
	aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][3] := 0
	aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][4] := 0
	aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][5] := 0
	aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][6] := ""
	aGetDados[nX]:aCols[Len(aGetDados[nX]:aCols)][Len(aHeader)+1] := .F.
	aGetDados[nX]:nMax := 1
	aGetDados[nX]:refresh()
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4A010MontaHeaderºAutor ³Paulo Carnelossiº Data ³ 05/04/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta Header para utilizacao nas grades (getdados)          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4A010MontaHeader(aHeader)
Local nMode := VM_UPDATE

aHeader := {}

AADD(aHeader,{ 	STR0017,;////FieldDic(cCampo,SD_FTITLE,"SE1"),; //"Conteudo"
				"XX_CONTEUDO",;//FieldDic(cCampo,SD_FFIELD,"SE1"),;
               	"@!",;//FieldDic(cCampo,SD_FPICTURE,"SE1"),;
				30,;//FieldDic(cCampo,SD_FSIZE,"SE1"),;
				0,;//FieldDic(cCampo,SD_FDECIMAL,"SE1"),;
               	FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FVALID,"SE1"),nMode),;
				"",;
				"C",;//FieldDic(cCampo,SD_FTYPE,"SE1"),;
				"",;//FieldDic(cCampo,SD_FCONPAD,"SE1"),;	
				"",;
			 	"",;//FieldDic(cCampo,SD_FCOMBOBOX,"SE1"),;	
	      	  	"",;//FieldDic(cCampo,SD_FINITPAD,"SE1"),;
	        	.F.,;//FieldDic(cCampo,SD_FREQUIRED,"SE1"),;
				.T.,;//FieldDic(cCampo,SD_FVISUAL,"SE1"),;
				FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SE1"),nMode),;
	        	{};//AClone(FieldDic(cCampo,SD_FTRIGGER,"SE1"));
			} )
	
AADD(aHeader,{ 	STR0018,;////FieldDic(cCampo,SD_FTITLE,"SE1"),; //"Linha Inicial"
				"XX_LINHA",;//FieldDic(cCampo,SD_FFIELD,"SE1"),;
               	"999",;//FieldDic(cCampo,SD_FPICTURE,"SE1"),;
				3,;//FieldDic(cCampo,SD_FSIZE,"SE1"),;
				0,;//FieldDic(cCampo,SD_FDECIMAL,"SE1"),;
               	FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FVALID,"SE1"),nMode),;
				"",;
				"N",;//FieldDic(cCampo,SD_FTYPE,"SE1"),;
				"",;//FieldDic(cCampo,SD_FCONPAD,"SE1"),;	
				"",;
			 	"",;//FieldDic(cCampo,SD_FCOMBOBOX,"SE1"),;	
	      	  	"",;//FieldDic(cCampo,SD_FINITPAD,"SE1"),;
	        	.F.,;//FieldDic(cCampo,SD_FREQUIRED,"SE1"),;
				.F.,;//FieldDic(cCampo,SD_FVISUAL,"SE1"),;
				FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SE1"),nMode),;
	        	{};//AClone(FieldDic(cCampo,SD_FTRIGGER,"SE1"));
			} )

AADD(aHeader,{ 	STR0019,;////FieldDic(cCampo,SD_FTITLE,"SE1"),; //"Coluna Inicial"
				"XX_COLUNA",;//FieldDic(cCampo,SD_FFIELD,"SE1"),;
               	"999",;//FieldDic(cCampo,SD_FPICTURE,"SE1"),;
				3,;//FieldDic(cCampo,SD_FSIZE,"SE1"),;
				0,;//FieldDic(cCampo,SD_FDECIMAL,"SE1"),;
               	FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FVALID,"SE1"),nMode),;
				"",;
				"N",;//FieldDic(cCampo,SD_FTYPE,"SE1"),;
				"",;//FieldDic(cCampo,SD_FCONPAD,"SE1"),;	
				"",;
			 	"",;//FieldDic(cCampo,SD_FCOMBOBOX,"SE1"),;	
	      	  	"",;//FieldDic(cCampo,SD_FINITPAD,"SE1"),;
	        	.F.,;//FieldDic(cCampo,SD_FREQUIRED,"SE1"),;
				.F.,;//FieldDic(cCampo,SD_FVISUAL,"SE1"),;
				FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SE1"),nMode),;
	        	{};//AClone(FieldDic(cCampo,SD_FTRIGGER,"SE1"));
			} )

AADD(aHeader,{ 	STR0020,;////FieldDic(cCampo,SD_FTITLE,"SE1"),; //"Linha Final"
				"XX_LINHA",;//FieldDic(cCampo,SD_FFIELD,"SE1"),;
               	"999",;//FieldDic(cCampo,SD_FPICTURE,"SE1"),;
				3,;//FieldDic(cCampo,SD_FSIZE,"SE1"),;
				0,;//FieldDic(cCampo,SD_FDECIMAL,"SE1"),;
               	FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FVALID,"SE1"),nMode),;
				"",;
				"N",;//FieldDic(cCampo,SD_FTYPE,"SE1"),;
				"",;//FieldDic(cCampo,SD_FCONPAD,"SE1"),;	
				"",;
			 	"",;//FieldDic(cCampo,SD_FCOMBOBOX,"SE1"),;	
	      	  	"",;//FieldDic(cCampo,SD_FINITPAD,"SE1"),;
	        	.F.,;//FieldDic(cCampo,SD_FREQUIRED,"SE1"),;
				.F.,;//FieldDic(cCampo,SD_FVISUAL,"SE1"),;
				FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SE1"),nMode),;
	        	{};//AClone(FieldDic(cCampo,SD_FTRIGGER,"SE1"));
			} )

AADD(aHeader,{ 	STR0021,;////FieldDic(cCampo,SD_FTITLE,"SE1"),; //"Coluna Final"
				"XX_COLUNA",;//FieldDic(cCampo,SD_FFIELD,"SE1"),;
               	"999",;//FieldDic(cCampo,SD_FPICTURE,"SE1"),;
				3,;//FieldDic(cCampo,SD_FSIZE,"SE1"),;
				0,;//FieldDic(cCampo,SD_FDECIMAL,"SE1"),;
               	FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FVALID,"SE1"),nMode),;
				"",;
				"N",;//FieldDic(cCampo,SD_FTYPE,"SE1"),;
				"",;//FieldDic(cCampo,SD_FCONPAD,"SE1"),;	
				"",;
			 	"",;//FieldDic(cCampo,SD_FCOMBOBOX,"SE1"),;	
	      	  	"",;//FieldDic(cCampo,SD_FINITPAD,"SE1"),;
	        	.F.,;//FieldDic(cCampo,SD_FREQUIRED,"SE1"),;
				.F.,;//FieldDic(cCampo,SD_FVISUAL,"SE1"),;
				FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SE1"),nMode),;
	        	{};//AClone(FieldDic(cCampo,SD_FTRIGGER,"SE1"));
			} )

AADD(aHeader,{ 	"",;////FieldDic(cCampo,SD_FTITLE,"SE1"),;
				"XX_FANTASMA",;//FieldDic(cCampo,SD_FFIELD,"SE1"),;
              	"@!",;//FieldDic(cCampo,SD_FPICTURE,"SE1"),;
				5,;//FieldDic(cCampo,SD_FSIZE,"SE1"),;
				0,;//FieldDic(cCampo,SD_FDECIMAL,"SE1"),;
               	FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FVALID,"SE1"),nMode),;
				"",;
				"C",;//FieldDic(cCampo,SD_FTYPE,"SE1"),;
				"",;//FieldDic(cCampo,SD_FCONPAD,"SE1"),;	
				"",;
		 	    "",;//FieldDic(cCampo,SD_FCOMBOBOX,"SE1"),;	
	      	  	"",;//FieldDic(cCampo,SD_FINITPAD,"SE1"),;
        		.F.,;//FieldDic(cCampo,SD_FREQUIRED,"SE1"),;
				.T.,;//FieldDic(cCampo,SD_FVISUAL,"SE1"),;
				FieldFunction({},nMode),;//FieldFunction(FieldDic(cCampo,SD_FWHEN,"SE1"),nMode),;
        		{};//AClone(FieldDic(cCampo,SD_FTRIGGER,"SE1"));
			} )

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4A010Boleto     ºAutor ³Paulo Carnelossiº Data ³   .  .    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Configuracao do boleto bancario                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4A010Boleto(nOpc)
Local nOpcBol := 0
Local oDlg, oObjGet ,oCbx ,oCbxCpy
Local cSex, cCol, cPas, cEqu
Local aItCopia := {"S-Sim","N-Nao"}
Local nPos := 0

If M->AD_TLAYOUT == "3"
   
   cSex := Substr(M->AD_BOLETO, 1, 1)
   cCol := Substr(M->AD_BOLETO, 2, 1)
   cPas := Substr(M->AD_BOLETO, 3, 3)
   cEqu := Substr(M->AD_BOLETO, 6, 1)
	   
	nPos := aScan( aItCopia ,{|cItem| left(cItem,1) == left(cEqu,1) })
	IF nPos > 0  
		cEqu := aItCopia[nPos]
	EndIf
	
	DEFINE MSDIALOG oDlg FROM 36,1 TO 220,330 TITLE "Configuracao da Impressao de Boletos" PIXEL
	@ 020, 018 SAY "Medidas em 1/6 ou 1/8 (6/8)"  SIZE 78, 7 OF oDlg PIXEL 
	@ 018, 111 MSCOMBOBOX oCbx 	VAR cSex  ITEMS {"6","8"} SIZE 30, 08 OF oDlg PIXEL
	@ 031, 018 SAY "Colunas do Formulario" SIZE 78, 07 OF oDlg PIXEL
	@ 029, 111 MSCOMBOBOX oCbx 	VAR cCol  ITEMS {"1","2"} SIZE 30, 08 OF oDlg PIXEL
	@ 042, 018 SAY "Distancia entre Colunas"   SIZE 78, 7 OF oDlg PIXEL
	@ 041, 111 MSGET oObjget Var cPas  SIZE 30, 08 OF oDlg PIXEL Picture "999" When cCol == "2"
	@ 054, 018 SAY "2a.Coluna e Copia da 1a.?" SIZE 78, 7 OF oDlg PIXEL
	@ 052, 111 MSCOMBOBOX oCbxCpy 	VAR cEqu  ITEMS aItCopia When cCol == "2" SIZE 30, 08 OF oDlg PIXEL
	@ 014, 109 TO 065, 142 LABEL ""    OF oDlg  PIXEL
	
	DEFINE SBUTTON FROM 072, 073 TYPE 1 ENABLE OF oDlg Action (nOpcBol:=1,oDlg:End())
	DEFINE SBUTTON FROM 072, 108 TYPE 2 ENABLE OF oDlg Action (nOpcBol:=0,oDlg:End())
    
	ACTIVATE MSDIALOG oDlg Centered          

/*  ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    ³ 001 = Medidas em 1/6" ou 1/8" (6/8)                          ³
    ³ 002 = Colunas do Formulario (1/2)                            ³
    ³ 003 = Distancia entre colunas                                ³
    ³ 006 = Segunda Coluna e copia da primeira?                    ³
    ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
    
	If nOpcBol == 1
	                  
		cEqu := left(cEqu,1)
		If cCol != "2"
			cPas := ""
			cEqu := ""
		EndIf         
		
		M->AD_BOLETO := Padr(cSex,1)+Padr(cCol,1)+Padr(cPas,3)+Padr(cEqu,1)

	EndIf

Else
   Alert("Rotina Disponivel apenas para tipo de layout 3-Boleto Bancario")
EndIf

Return
 
Function M4A010CriaCpo()
Local aNewStru, cNewArq, nRegistros, nRegNew, lContinua := .T.
Local cDirAtu := GetSmlString("MainDataDir","")

If Empty(cDirAtu)
	cDirAtu := "\DATA\"
EndIf	

dbSelectArea("SAD")
dbGoTop()
nRegistros := 0
While ! Eof() .And. SAD->AD_FILIAL == xFilial("SAD")
	nRegistros++
	dbSkip()
End	

aNewStru := dbStruct()
cNewArq := "SADIMP.BKP"
dbCreate(cNewArq, aNewStru, 'DBFCDXADS')
dbUseArea(.t.,'DBFCDXADS',cNewArq,cNewArq, .F., .F.)
dbSelectArea(cNewArq)
Append From &("SAD")

dbGoTop()
nRegNew := 0
While ! Eof() .And. SAD->AD_FILIAL == xFilial("SAD")
	nRegNew++
	dbSkip()
End	

If nRegistros != nRegNew
   lContinua := .F.
EndIf
   
dbCloseArea()

If lContinua
	dbSelectArea("SAD")
	dbCloseArea()
	Ferase(cDirAtu+"SAD"+GetDBExtension())
	Ferase(cDirAtu+"SAD"+OrdBagExt())
	
	ChkFile("SAD",.T.)
	Append From &("SADIMP.BKP") VIA 'DBFCDXADS'
	dbCloseArea()
	
EndIf	  

dbSelectArea("SAD")
dbGoTop()

Return 

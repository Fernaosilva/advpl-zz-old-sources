// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 20     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "OFIOM390.ch"
#Include "Protheus.ch"
#INCLUDE "AP5MAIL.CH"

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Andre Luis Almeida
    @since  16/10/2017
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "006976_1"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOM390 ³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Conf.Itens da NF Entrada (Digitada/Importada) por Cod.Barra³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOM390(cConfNF)
//variaveis controle de janela
Local aObjects      := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local aSizeAut      := MsAdvSize(.f.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nCntTam       := 0
Local lRet          := .t.
Local cAprRepr      := "" // 1-Aprova / 2-Reprova
Local ni            := 0
Local cAliasSQL     := "SQLVR6"
Local cQuery        := ""
Local cEmailDiv     := ""
//
Private nTpSaida    := 0
Private overd       := LoadBitmap( GetResources() , "BR_VERDE"    )
Private overm       := LoadBitmap( GetResources() , "BR_VERMELHO" )
Private oamar       := LoadBitmap( GetResources() , "BR_AMARELO"  )
Private oazul       := LoadBitmap( GetResources() , "BR_AZUL"     )
Private oOkTik      := LoadBitmap( GetResources() , "LBTIK"       )
Private oNoTik      := LoadBitmap( GetResources() , "LBNO"        )
Private nQtd        := 1
Private cCod        := space(TamSX3("B1_CODITE")[1])
Private aNFs        := {}
Private aIte        := {}
Private aIteTot     := {}
Private lConBar     := .f.
Private lMarcar     := .f.
Private lProbConf   := .f.
Private cNFNro      := space(TamSX3("F1_DOC")[1])
Private cNFSer      := space(TamSX3("F1_SERIE")[1])
Private cFor        := space(TamSX3("A2_COD")[1])
Private cFoL        := space(TamSX3("A2_LOJA")[1])
Private cNomFor     := space(50)
Private nDias       := 30
Private lVAI_APRCON := ( VAI->(FieldPos("VAI_APRCON")) <> 0 ) // Usuario Aprova Conferencia? 
Private cPictQUANT  := SD1->(X3PICTURE("D1_QUANT"))

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                                                        //
// Parametro para controlar comportamento da rotina de conferencia: XYZ, onde:                                                            //
//                                                                                                                                        //
// X = Traz os Itens na Tela e indica se o item ja esta conferido (legenda/cores)        -->   0 = Nao            /   1 = Sim (default)   //
// Y = Mostra o campo de Qtde de Itens na propria tela de digitacao do codigo de barras  -->   0 = Nao            /   1 = Sim (default)   //
// Z = Utiliza Controle de Aprovação da Conferencia de Itens de Entrada                  -->   0 = Nao (default)  /   1 = Sim             //
//                                                                                                                                        //
Private cTpConf := GetNewPar("MV_MIL0091","110")                                                                                          // 
//                                                                                                                                        //
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Default cConfNF   := ""

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("D1_CONBAR") .and. DbSeek("VIA_CONBAR") // Item NF Entrada - Digitada / Importada
	lConBar := .t.
EndIf

VAI->(dbSetOrder(4))
VAI->(MsSeek(xFilial("VAI")+__cUserID)) // Posiciona no VAI do usuario logado

If Empty(cConfNF)

	FS_NFS(0)

	// Configura os tamanhos dos objetos
	aObjects := {}
	AAdd( aObjects, { 0, 020 , .T. , .F. } ) 	//Cabecalho
	AAdd( aObjects, { 0,   0 , .T. , .T. } )  	//list box
	
	aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
	aPos  := MsObjSize (aInfo, aObjects,.F.)
	
	DEFINE MSDIALOG oNFs FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE (STR0001+IIf(lVAI_APRCON.and.VAI->VAI_APRCON=="1"," - "+STR0026,"")) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS
	oNFs:lEscClose := .F.
	
	@ aPos[2,1]+001,aPos[2,2]+2 LISTBOX oLbNFs FIELDS HEADER "",STR0017,STR0018,STR0027,STR0019;  // NF / Data / Status / Fornecedor
	COLSIZES 10,50,50,100,150 SIZE aPos[2,4]-5,aPos[2,3]-aPos[2,1]-14 OF oNFs PIXEL ON DBLCLICK FS_DBLNF(oLbNFs:nAt)
	oLbNFs:SetArray(aNFs)
	oLbNFs:bLine := { || {IIf(aNFs[oLbNFs:nAt,1],oOkTik,oNoTik),;
	left(aNFs[oLbNFs:nAt,2],9)+"-"+substr(aNFs[oLbNFs:nAt,2],10,3),;
	aNFs[oLbNFs:nAt,3] ,;
	aNFs[oLbNFs:nAt,11] ,;
	left(aNFs[oLbNFs:nAt,4],6)+"-"+substr(aNFs[oLbNFs:nAt,4],7,100) }}
	If substr(cTpConf,3,1) == "0" // NAO tem Controle de Aprovação da Conferencia de Itens de Entrada
		oLbNFs:bHeaderClick := {|oObj,nCol| IIf( nCol==1 , FS_TIKTOT() , .t. ) , }
	EndIf
	
	DEFINE SBUTTON FROM aPos[2,3]-010,aPos[2,4]-055 TYPE 1 ACTION (lRet:=.f.,IIf(FS_VALTIK(),oNFs:End(),.t.)) ENABLE OF oNFs PIXEL
	DEFINE SBUTTON FROM aPos[2,3]-010,aPos[2,4]-026 TYPE 2 ACTION oNFs:End() ENABLE OF oNFs PIXEL
	
	@ aPos[2,3]-010,aPos[2,2]+010 BITMAP oPOkTik RESOURCE "LBTIK" NOBORDER SIZE 10, 10 OF oNFs PIXEL
	@ aPos[2,3]-010,aPos[2,2]+020 SAY STR0028 OF oNFs SIZE 130,08 PIXEL COLOR CLR_BLACK // NF(s) selecionada(s)
	
	@ aPos[2,3]-010,aPos[2,2]+160 BITMAP oPNoTik RESOURCE "LBNO" NOBORDER SIZE 10, 10 OF oNFs PIXEL
	@ aPos[2,3]-010,aPos[2,2]+170 SAY STR0029 OF oNFs SIZE 130,08 PIXEL COLOR CLR_BLACK // NF(s) não selecionada(s)

	@ aPos[1,1]+001,aPos[1,2]+2 TO aPos[1,3]+01,aPos[1,4]-02 LABEL STR0016 OF oNFs PIXEL COLOR CLR_BLUE
	
	@ aPos[1,1]+008,aPos[1,2]+007 SAY STR0020 SIZE 30,08 OF oNFs PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+022 MSGET oDias VAR nDias PICTURE "99999" SIZE 25,08 OF oNFs PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+008,aPos[1,2]+050 SAY (STR0017+":") SIZE 30,08 OF oNFs PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+060 MSGET oNFNro VAR cNFNro F3 "SF1VEI" VALID FS_FORNEC(1) SIZE 40,08 OF oNFs PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+105 MSGET oNFSer VAR cNFSer VALID FS_FORNEC(1) SIZE 10,08 OF oNFs PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+008,aPos[1,2]+130 SAY STR0010 SIZE 30,08 OF oNFs PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+160 MSGET oFor VAR cFor F3 "SA2" VALID FS_FORNEC(2) SIZE 40,08 OF oNFs PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+200 MSGET oFoL VAR cFoL VALID FS_FORNEC(2) SIZE 10,08 OF oNFs PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+220 MSGET oNomFor VAR cNomFor SIZE 100,08 OF oNFs PIXEL COLOR CLR_BLUE WHEN .f.
	@ aPos[1,1]+007,aPos[1,4]-060 BUTTON oOk PROMPT STR0015 OF oNFs SIZE 55,10 PIXEL ACTION FS_NFS(1) // OK - Pesquisar NFs 
	
	ACTIVATE MSDIALOG oNFs CENTER
	If !lRet
		If FS_PESQ()
			
			// Configura os tamanhos dos objetos
			aPosObj := {}
			aPosObjApon := {}
			aInfo := {}
			aObjects := {}
			AAdd( aObjects, { 0,   0 , .T. , .T. } ) 	//Cabecalho
			AAdd( aObjects, { 0,  25 , .T. , .F. } )  	//list box
			
			aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
			aPos  := MsObjSize (aInfo, aObjects,.F.)
			
			DEFINE MSDIALOG oConfBarra FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE (STR0001+IIf(lVAI_APRCON.and.VAI->VAI_APRCON=="1"," - "+STR0026+" - "+STR0017+": "+aNFs[1,7]+"-"+aNFs[1,8]+" "+aNFs[1,9]+"-"+substr(aNFs[1,4],7,100),"")) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS
			oConfBarra:lEscClose := .F.

			If lVAI_APRCON .and. VAI->VAI_APRCON == "1" // Aprovacao
			
				@ aPos[1,1]+001,aPos[1,2]+2 LISTBOX oLbIte FIELDS HEADER "",STR0003,STR0004,STR0005,STR0021,STR0006,STR0030;  // Status / Grupo / Cod.Item / Descricao / Locacao / Qtd.Conferencia / Qtd.Original
					COLSIZES 10,25,60,70,55,55,55 SIZE aPos[1,4]-5,aPos[1,3]-aPos[1,1]-2 OF oConfBarra PIXEL
					oLbIte:SetArray(aIte)
					oLbIte:bLine := { || { &(aIte[oLbIte:nAt,11]) , aIte[oLbIte:nAt,2] , aIte[oLbIte:nAt,3] , aIte[oLbIte:nAt,4] , aIte[oLbIte:nAt,9] , FG_AlinVlrs(Transform(aIte[oLbIte:nAt,5],cPictQUANT)) , FG_AlinVlrs(Transform(aIte[oLbIte:nAt,6],cPictQUANT)) }}

				@ aPos[2,1]+002,aPos[2,2]+010 BITMAP oPAmar RESOURCE "BR_AMARELO" NOBORDER SIZE 10, 10 OF oNFs PIXEL
				@ aPos[2,1]+002,aPos[2,2]+020 SAY STR0032 OF oNFs SIZE 150,08 PIXEL COLOR CLR_BLACK // Item nao conferido
				@ aPos[2,1]+014,aPos[2,2]+010 BITMAP oPAzul RESOURCE "BR_AZUL" NOBORDER SIZE 10, 10 OF oNFs PIXEL
				@ aPos[2,1]+014,aPos[2,2]+020 SAY STR0033 OF oNFs SIZE 150,08 PIXEL COLOR CLR_BLACK // Item nao existente na NF

				@ aPos[2,1]+002,aPos[2,2]+140  BITMAP oPVerd RESOURCE "BR_VERDE" NOBORDER SIZE 10, 10 OF oNFs PIXEL
				@ aPos[2,1]+002,aPos[2,2]+150  SAY STR0034 OF oNFs SIZE 150,08 PIXEL COLOR CLR_BLACK // Item conferido corretamente
				@ aPos[2,1]+014,aPos[2,2]+140  BITMAP oPVerm RESOURCE "BR_VERMELHO" NOBORDER SIZE 10, 10 OF oNFs PIXEL
				@ aPos[2,1]+014,aPos[2,2]+150 SAY STR0035 OF oNFs SIZE 150,08 PIXEL COLOR CLR_BLACK // Item com divergencia

				@ aPos[2,1]+008,aPos[2,4]-225 BUTTON oApro PROMPT STR0036 OF oConfBarra SIZE 65,10 PIXEL ACTION IIf( MsgYesNo(STR0039,STR0009) , ( cAprRepr := "1" , oConfBarra:End() ) , .t. ) 
				@ aPos[2,1]+008,aPos[2,4]-155 BUTTON oRepr PROMPT STR0037 OF oConfBarra SIZE 65,10 PIXEL ACTION IIf( MsgYesNo(STR0040,STR0009) , ( cAprRepr := "2" , oConfBarra:End() ) , .t. ) 
				@ aPos[2,1]+008,aPos[2,4]-085 BUTTON oImpr PROMPT STR0038 OF oConfBarra SIZE 40,10 PIXEL ACTION FS_IMPRIMIR() 
				@ aPos[2,1]+008,aPos[2,4]-040 BUTTON oSair PROMPT STR0013 OF oConfBarra SIZE 40,10 PIXEL ACTION ( oConfBarra:End() )
			
			Else
			
				If substr(cTpConf,2,1) == "0" // NAO Mostra Qtde do Item na Tela - Abre nova janela
					@ aPos[2,1]+008,aPos[2,2]+020 SAY STR0008 SIZE 50,08 OF oConfBarra PIXEL COLOR CLR_BLUE
					@ aPos[2,1]+007,aPos[2,2]+050 MSGET oCod VAR cCod PICTURE "@!" VALID IIf(!Empty(cCod),(FS_DIG(),.f.),oSair:SetFocus()) SIZE 55,08 OF oConfBarra PIXEL COLOR CLR_BLUE
				Else // substr(cTpConf,2,1) == "1" // Mostra Qtde do Item na Tela
					@ aPos[2,1]+008,aPos[2,2]+113 SAY STR0008 SIZE 50,08 OF oConfBarra PIXEL COLOR CLR_BLUE
					@ aPos[2,1]+007,aPos[2,2]+142 MSGET oCod VAR cCod PICTURE "@!" VALID IIf(!Empty(cCod),(FS_DIG(),.f.),oSair:SetFocus()) SIZE 55,08 OF oConfBarra PIXEL COLOR CLR_BLUE
				EndIf
				
				If substr(cTpConf,1,1) == "0" // NAO Mostra Itens
					@ aPos[1,1]+001,aPos[1,2]+2 LISTBOX oLbIte FIELDS HEADER STR0003,STR0004,STR0005,STR0021,STR0006;  // Grupo / Cod.Item / Descricao / Locacao / Qtd.Conferencia
					COLSIZES 25,60,70,55,55 SIZE aPos[1,4]-5,aPos[1,3]-aPos[1,1]-2 OF oConfBarra PIXEL ON DBLCLICK  FS_ALTQTD(oLbIte:nAt,.f.)
					oLbIte:SetArray(aIte)
					oLbIte:bLine := { || { aIte[oLbIte:nAt,2] , aIte[oLbIte:nAt,3] , aIte[oLbIte:nAt,4] , aIte[oLbIte:nAt,9] , FG_AlinVlrs(Transform(aIte[oLbIte:nAt,5],cPictQUANT)) }}
				Else // substr(cTpConf,1,1) == "1" // Mostra Itens
					@ aPos[1,1]+001,aPos[1,2]+2 LISTBOX oLbIte FIELDS HEADER "",STR0003,STR0004,STR0005,STR0021,STR0006;  // Status / Grupo / Cod.Item / Descricao / Locacao / Qtd.Conferencia
					COLSIZES 10,25,60,70,55,55 SIZE aPos[1,4]-5,aPos[1,3]-aPos[1,1]-2 OF oConfBarra PIXEL ON DBLCLICK FS_ALTQTD(oLbIte:nAt,.f.)
					oLbIte:SetArray(aIte)
					oLbIte:bLine := { || {IIf(aIte[oLbIte:nAt,1],overd,overm), aIte[oLbIte:nAt,2] , aIte[oLbIte:nAt,3] , aIte[oLbIte:nAt,4] , aIte[oLbIte:nAt,9] , FG_AlinVlrs(Transform(aIte[oLbIte:nAt,5],cPictQUANT)) }}
					@ aPos[2,1]+002,aPos[2,2]+300  BITMAP oPVerd RESOURCE "BR_VERDE" NOBORDER SIZE 10, 10 OF oNFs PIXEL
					@ aPos[2,1]+002,aPos[2,2]+310  SAY STR0034 OF oNFs SIZE 150,08 PIXEL COLOR CLR_BLACK // Item conferido corretamente
					@ aPos[2,1]+014,aPos[2,2]+300  BITMAP oPVerm RESOURCE "BR_VERMELHO" NOBORDER SIZE 10, 10 OF oNFs PIXEL
					@ aPos[2,1]+014,aPos[2,2]+310 SAY STR0035 OF oNFs SIZE 150,08 PIXEL COLOR CLR_BLACK // Item com divergencia
				EndIf

				@ aPos[2,1]+007,aPos[2,4]-60 BUTTON oSair PROMPT STR0041 OF oConfBarra SIZE 40,10 PIXEL ACTION IIf( FS_SAIR() .and. ( nTpSaida==0 .or. nTpSaida==1 ) , oCod:SetFocus() , oConfBarra:End() ) // OK

				If substr(cTpConf,2,1) == "1" // Mostra Qtde do Item na Tela
					@ aPos[2,1]+008,aPos[2,2]+20 SAY STR0007 SIZE 40,08 OF oConfBarra PIXEL COLOR CLR_BLUE
					@ aPos[2,1]+007,aPos[2,2]+37 MSGET oQtd VAR nQtd VALID (nQtd>=0) PICTURE cPictQUANT SIZE 50,08 OF oConfBarra PIXEL COLOR CLR_BLUE
				EndIf

			EndIf
			
			ACTIVATE MSDIALOG oConfBarra
			
			If lVAI_APRCON .and. VAI->VAI_APRCON == "1" // Aprovacao

				If cAprRepr == "1" // Aprova
				
					BEGIN TRANSACTION
												
						// Libera para dar Entrada na NF mesmo com divergencia  
						cQuery := "SELECT VR6.R_E_C_N_O_ RECVR6 FROM " + RetSqlName("VR6") + " VR6 "
						cQuery += "WHERE VR6.VR6_FILIAL='"+ xFilial("VR6")+ "' AND "
						cQuery += "VR6.VR6_NUMNFI='"+aNFs[1,07]+"' AND VR6.VR6_SERNFI='"+aNFs[1,08]+"' AND VR6.VR6_CODFOR='"+aNFs[1,09]+"' AND VR6.VR6_LOJFOR='"+aNFs[1,10]+"' AND "
						cQuery += "VR6.VR6_STATUS='0' AND VR6.D_E_L_E_T_=' '"
						dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSQL, .T., .T. )
						Do While !( cAliasSQL )->( Eof() )
							DbSelectArea("VR6")
							DbGoTo(( cAliasSQL )->RECVR6)
							RecLock("VR6",.f.)
								VR6->VR6_STATUS := "1" // Status Aprovação (0=Pendente/1=Aprovado/2=Reprovado)
								VR6->VR6_DATAPR := dDataBase // Data da Aprovacao da Conferencia
								VR6->VR6_USRAPR := __cUserID // Codigo do Usuario que Aprovou a Conferencia
							MsUnLock()
							DbSelectArea(cAliasSQL)
							( cAliasSQL )->(DbSkip())
						EndDo
						( cAliasSQL )->( dbCloseArea() )
						
						If aNFs[1,5] == "SF1" // NF Entrada - Digitada
						
							DbSelectArea("SD1")
							DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
							If DbSeek(xFilial("SD1")+aNFs[1,2]+left(aNFs[1,4],TamSx3("D1_FORNECE")[1]+TamSx3("D1_LOJA")[1]))
								while D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA == xFilial("SD1")+aNFs[1,2]+left(aNFs[1,4],TamSx3("D1_FORNECE")[1]+TamSx3("D1_LOJA")[1])
									DbSelectArea("SD1")
									RecLock("SD1",.F.)
									SD1->D1_CONBAR := "1"
									MsUnlock()
									DBSkip()
								EndDo
							EndIf
						
						Else // aNFs[ni,5] == "VI0" // NF Entrada - Importada

							DbSelectArea("VIA")
							DbSetOrder(1)
							If DbSeek(xFilial("VIA")+aNFs[1,6]+right(aNFs[1,2],TamSx3("VIA_SERNFI")[1])+left(aNFs[1,2],TamSx3("VIA_NUMNFI")[1]))
								Do While !Eof() .and. VIA->VIA_FILIAL == xFilial("VIA") .and. ( ( VIA->VIA_CODMAR + VIA->VIA_SERNFI + VIA->VIA_NUMNFI ) == ( aNFs[1,6]+right(aNFs[1,2],TamSx3("VIA_SERNFI")[1])+left(aNFs[1,2],TamSx3("VIA_NUMNFI")[1]) ) )
									DbSelectArea("VIA")
									RecLock("VIA",.F.)
									VIA->VIA_CONBAR := "1"
									MsUnlock()
									DbSkip()
								EndDo
							EndIf

						EndIf
						
					END TRANSACTION

				ElseIf cAprRepr == "2" // Reprova

					cQuery := "SELECT VR6.R_E_C_N_O_ RECVR6 FROM " + RetSqlName("VR6") + " VR6 "
					cQuery += "WHERE VR6.VR6_FILIAL='"+ xFilial("VR6")+ "' AND "
					cQuery += "VR6.VR6_NUMNFI='"+aNFs[1,07]+"' AND VR6.VR6_SERNFI='"+aNFs[1,08]+"' AND VR6.VR6_CODFOR='"+aNFs[1,09]+"' AND VR6.VR6_LOJFOR='"+aNFs[1,10]+"' AND "
					cQuery += "VR6.VR6_STATUS='0' AND VR6.D_E_L_E_T_=' '"
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSQL, .T., .T. )
					Do While !( cAliasSQL )->( Eof() )
						DbSelectArea("VR6")
						DbGoTo(( cAliasSQL )->RECVR6)
						RecLock("VR6",.f.)
							VR6->VR6_STATUS := "2" // Status Aprovação (0=Pendente/1=Aprovado/2=Reprovado)
							VR6->VR6_DATAPR := dDataBase // Data da Reprovacao da Conferencia
							VR6->VR6_USRAPR := __cUserID // Codigo do Usuario que Reprovou a Conferencia
						MsUnLock()							
						DbSelectArea(cAliasSQL)
						( cAliasSQL )->(DbSkip())
					EndDo
					( cAliasSQL )->( dbCloseArea() )

				EndIf
			
			Else
			
				If substr(cTpConf,3,1) == "1" .and. nTpSaida == 2 // Tem Controle de Aprovação da Conferencia de Itens de Entrada - Gerar
					For	ni := 1 to len(aIte)
						DbSelectArea("VR6")
						RecLock("VR6",.t.)
						VR6->VR6_FILIAL := xFilial("VR6")
						VR6->VR6_CODIGO := GetSXENum("VR6","VR6_CODIGO")
						VR6->VR6_STATUS := IIf(lProbConf,"0","1") // Status Aprovação (0=Pendente/1=Aprovado/2=Reprovado)
						VR6->VR6_TIPO   := IIf(aNFs[01,05]=="SF1","1","2") // Tipo (1=SF1/2=VIA)
						VR6->VR6_NUMNFI := aNFs[01,07]    // Nro NF
						VR6->VR6_SERNFI := aNFs[01,08]    // Serie NF
						VR6->VR6_CODFOR := aNFs[01,09]    // Código Fornecedor
						VR6->VR6_LOJFOR := aNFs[01,10]    // Loja Fornecedor
						VR6->VR6_SEQITE := aIte[ni,10]    // Item Sequencial (SD1->D1_ITEM)
						VR6->VR6_CODSB1 := aIte[ni,08]    // Codigo do Item (B1_COD)
						VR6->VR6_QTDORI := aIte[ni,06]    // Qtde Original do Item
						VR6->VR6_QTDCON := aIte[ni,05]    // Qtde Conferida do Item
						VR6->VR6_DATCON := dDataBase      // Data da Conferencia
						VR6->VR6_USRCON := __cUserID      // Codigo do Usuario que Conferiu
						If !lProbConf // Nao tem problema - Aprovar automaticamente
							VR6->VR6_DATAPR := dDataBase // Data da Aprovacao Conferencia
							VR6->VR6_USRAPR := __cUserID // Codigo do Usuario que Aprovou a Conferencia
						EndIf
						MsUnLock()
						ConfirmSX8()
						If lProbConf // Tem problema de Conferencia
							If aIte[ni,5] <> aIte[ni,6]
								SB1->(DbSetOrder(1))
								SB1->(DbSeek(xFilial("SB1")+aIte[ni,08]))
								cEmailDiv += "<tr>"
								cEmailDiv += "<td width=25%><font size=3 face='verdana,arial' Color=#0000cc>"+SB1->B1_GRUPO+" "+SB1->B1_CODITE+"</font></td>"
								cEmailDiv += "<td width=50%><font size=3 face='verdana,arial' Color=#0000cc>"+SB1->B1_DESC+"</font></td>"
								If aIte[ni,6] == 0
									cEmailDiv += "<td width=25%><font size=3 face='verdana,arial' Color=#0000cc>"+STR0033+"</font></td>"
								Else
									cEmailDiv += "<td width=25%><font size=3 face='verdana,arial' Color=#0000cc>"+STR0035+"</font></td>"
								EndIf
								cEmailDiv += "</tr>"
							EndIf
						EndIf
					Next
					If lProbConf
						For ni := 1 to len(aIteTot)
							nPos := IIf(!Empty(aIteTot[ni,7]),aScan(aIte,{|x| Alltrim(x[7]) == Alltrim(aIteTot[ni,7]) }),0) // CODIGO DE BARRAS
							If nPos == 0
								nPos := aScan(aIte,{|x| Alltrim(x[8]) == Alltrim(aIteTot[ni,8]) }) // CODIGO SB1
								If nPos == 0
									nPos := aScan(aIte,{|x| Alltrim(x[3]) == Alltrim(aIteTot[ni,3]) }) // CODIGO DO ITEM
							        If nPos == 0
										DbSelectArea("VR6")
										RecLock("VR6",.t.)
										VR6->VR6_FILIAL := xFilial("VR6")
										VR6->VR6_CODIGO := GetSXENum("VR6","VR6_CODIGO")
										VR6->VR6_STATUS := "0"            // Status Aprovação (0=Pendente/1=Aprovado/2=Reprovado)
										VR6->VR6_TIPO   := IIf(aNFs[01,05]=="SF1","1","2") // Tipo (1=SF1/2=VIA)
										VR6->VR6_NUMNFI := aNFs[01,07]    // Nro NF
										VR6->VR6_SERNFI := aNFs[01,08]    // Serie NF
										VR6->VR6_CODFOR := aNFs[01,09]    // Código Fornecedor
										VR6->VR6_LOJFOR := aNFs[01,10]    // Loja Fornecedor
										VR6->VR6_SEQITE := aIteTot[ni,10] // Item Sequencial (SD1->D1_ITEM)
										VR6->VR6_CODSB1 := aIteTot[ni,08] // Codigo do Item (B1_COD)
										VR6->VR6_QTDORI := aIteTot[ni,06] // Qtde Original do Item
										VR6->VR6_QTDCON := 0              // Qtde Conferida do Item
										VR6->VR6_DATCON := dDataBase      // Data da Conferencia
										VR6->VR6_USRCON := __cUserID      // Codigo do Usuario que Conferiu
										MsUnLock()
										ConfirmSX8()
										SB1->(DbSetOrder(1))
										SB1->(DbSeek(xFilial("SB1")+aIteTot[ni,08]))
										cEmailDiv += "<tr>"
										cEmailDiv += "<td width=25%><font size=3 face='verdana,arial' Color=#0000cc>"+SB1->B1_GRUPO+" "+SB1->B1_CODITE+"</font></td>"
										cEmailDiv += "<td width=50%><font size=3 face='verdana,arial' Color=#0000cc>"+SB1->B1_DESC+"</font></td>"
										cEmailDiv += "<td width=25%><font size=3 face='verdana,arial' Color=#0000cc>"+STR0032+"</font></td>"
										cEmailDiv += "</tr>"
									EndIf
								EndIf
							EndIf
						Next
					Else // Nao tem problema na Conferencia - Liberar automaticamente para dar Entrada na NF
						If aNFs[1,5] == "SF1" // NF Entrada - Digitada
							DbSelectArea("SD1")
							DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
							If DbSeek(xFilial("SD1")+aNFs[1,2]+left(aNFs[1,4],TamSx3("D1_FORNECE")[1]+TamSx3("D1_LOJA")[1]))
								while D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA == xFilial("SD1")+aNFs[1,2]+left(aNFs[1,4],TamSx3("D1_FORNECE")[1]+TamSx3("D1_LOJA")[1])
									DbSelectArea("SD1")
									RecLock("SD1",.F.)
									SD1->D1_CONBAR := "1"
									MsUnlock()
									DBSkip()
								EndDo
							EndIf
						Else // aNFs[ni,5] == "VI0" // NF Entrada - Importada
							DbSelectArea("VIA")
							DbSetOrder(1)
							If DbSeek(xFilial("VIA")+aNFs[1,6]+right(aNFs[1,2],TamSx3("VIA_SERNFI")[1])+left(aNFs[1,2],TamSx3("VIA_NUMNFI")[1]))
								Do While !Eof() .and. VIA->VIA_FILIAL == xFilial("VIA") .and. ( ( VIA->VIA_CODMAR + VIA->VIA_SERNFI + VIA->VIA_NUMNFI ) == ( aNFs[1,6]+right(aNFs[1,2],TamSx3("VIA_SERNFI")[1])+left(aNFs[1,2],TamSx3("VIA_NUMNFI")[1]) ) )
									DbSelectArea("VIA")
									RecLock("VIA",.F.)
									VIA->VIA_CONBAR := "1"
									MsUnlock()
									DbSkip()
								EndDo
							EndIf
						EndIf
					EndIf
				EndIf
			
			EndIf
			
			If lProbConf .and. !Empty(cEmailDiv) // Tem problema de Divergencia
				FS_EMAIL(cEmailDiv)
				cEmailDiv := ""
			EndIf
			
			If ExistBlock("OM390DOK")
				ExecBlock("OM390DOK",.f.,.f.,{cAprRepr,aNFs,aIte}) // PE apos Aprovação / Reprovacao
				//
				// cAprRepr - 1=Aprovação / 2=Reprovação
				//
				// aNFS - NF Selecionada
				//     aNFs[1,05] = Arquivo Origem ( VI0 - Importacao / SF1 - Pre Nota Entradas )
				//     aNFs[1,07] = Nro NF
				//     aNFs[1,08] = Serie NF
				//     aNFs[1,09] = Codigo Fornecedor
				//     aNFs[1,10] = Loja Fornecedor
				//
				// aIte - Itens da NF
				//     aIte[n,02] = Grupo (B1_GRUPO)
				//     aIte[n,03] = CodIte (B1_CODITE)
				//     aIte[n,04] = Descrição (B1_DESC)
				//     aIte[n,05] = Qtde.Conferida
				//     aIte[n,06] = Qtde.Original
				//     aIte[n,07] = Codigo de Barras (B1_CODBAR)
				//     aIte[n,08] = Codigo (B1_COD)
				//
			EndIf
			
			OFIOM390()
			
		EndIf
	EndIf
Else
	If lConBar             
		// NF Entrada - Digitada
		DbSelectArea("SD1")
		DbSetOrder(1)
		If DbSeek(xFilial("SD1")+cConfNF)
			Do While !Eof() .and. SD1->D1_FILIAL == xFilial("SD1") .and. ( ( SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA ) == cConfNF )
				lRet := IIf(SD1->D1_CONBAR=="0",.f.,.t.)
				If !lRet
					Return lRet
				Endif
				DbSkip()
			EndDo
		Endif               
		// NF Entrada - Importada
		DbSelectArea("VIA") 
		DbSetOrder(3)
		If DbSeek(xFilial("VIA")+cConfNF)
			Do While !Eof() .and. VIA->VIA_FILIAL == xFilial("VIA") .and. ( ( VIA->VIA_CODMAR + VIA->VIA_NUMNFI + VIA->VIA_SERNFI + VIA->VIA_CODFOR + VIA_LOJFOR ) == cConfNF )
				lRet := IIf(VIA->VIA_CONBAR=="0",.f.,.t.)
				If !lRet
					Return lRet
				Endif
				DbSkip()
			EndDo
		EndIf
	EndIf
EndIf
Return(lRet)
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_IMPRIMIR³ Autor ³ Andre Luis Almeida  ³ Data ³ 22/12/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao da Conferencia com Divergencia                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_IMPRIMIR()
Local cTitulo := STR0031+" - "+STR0017+": "+aNFs[1,7]+"-"+aNFs[1,8]+" "+aNFs[1,9]+"-"+substr(aNFs[1,4],7,100) // Divergencia na Conferencia de Itens de Entrada
Local aImpCab := {}
Local aImpIte := {}
Local cLegend := ""
Local ni      := 0
aAdd(aImpCab,{STR0003,"C", 30,"@!"}) // Grupo
aAdd(aImpCab,{STR0004,"C", 45,"@!"}) // Cod.Item
aAdd(aImpCab,{STR0005,"C",100,"@!"}) // Descricao
aAdd(aImpCab,{STR0021,"C", 40,"@!"}) // Locacao
aAdd(aImpCab,{STR0006,"N", 45,"@E 99999"+substr(cPictQUANT,4)}) // Qtd.Conferencia
aAdd(aImpCab,{STR0030,"N", 45,"@E 99999"+substr(cPictQUANT,4)}) // Qtd.Original
aAdd(aImpCab,{STR0042,"C", 60,"@!"}) // Observacao
For ni := 1 to len(aIte)
	cLegend := ""
	Do Case
		Case aIte[ni,11] == "oAmar" // Item nao conferido
			cLegend := STR0032 // Item nao conferido
		Case aIte[ni,11] == "oAzul" // Item nao existia na NF
			cLegend := STR0033 // Item nao existente na NF
		Case aIte[ni,11] == "oVerd" // Quantidade conferida 
			cLegend := STR0034 // Item conferido corretamente
		Case aIte[ni,11] == "oVerm" // Divergencia na conferencia 
			cLegend := STR0035 // Item com divergencia
	EndCase
	aAdd(aImpIte,{ aIte[ni,2] , aIte[ni,3] , aIte[ni,4] , aIte[ni,9] , aIte[ni,5] , aIte[ni,6] , cLegend })
Next
//
FGX_VISINT("OFIOM390", cTitulo , aImpCab , aImpIte , .f. )
//
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_FORNEC³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validação da NF / Código e Loja do Fornecedor              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_FORNEC(nTp)
Local lRet := .f.
If nTp == 1 // Nro  NF / Serie
	If Empty(cNFNro)
		cNFSer := space(TamSX3("F1_SERIE")[1])
		lRet := .t.
	Else
		If SF1->F1_DOC+SF1->F1_SERIE <> cNFNro+cNFSer
			DbSelectArea("SF1")
			DbSetOrder(1)
			DbSeek(xFilial("SF1")+cNFNro+cNFSer)
		EndIf
		nDias := ( dDataBase - SF1->F1_DTDIGIT )
		cFor := SF1->F1_FORNECE
		cFoL := SF1->F1_LOJA
		lRet := FS_FORNEC(2)
	EndIf
Else // nTp == 2 // Fornecedor / Loja
	cNomFor := space(50)
	If Empty(cFor)
		cFoL := space(TamSX3("A2_LOJA")[1])
		lRet := .t.
	Else
		DbSelectArea("SA2")
		DbSetOrder(1)
		If DbSeek(xFilial("SA2")+cFor+Alltrim(cFoL))
			cFoL := SA2->A2_LOJA
			cNomFor := SA2->A2_NOME
			lRet := .t.
		EndIf
	EndIf
EndIf
oNomFor:Refresh()
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_DBLNF ³ Autor ³  Andre Luis Almeida   ³ Data ³ 07/12/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Duploclique no ListBox de NF                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_DBLNF(nLinha)
If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
	aEval( aNFs , { |x| x[1] := .f. } )
	aNFs[nLinha,1] := .t.
	oLbNFs:Refresh()
Else // substr(cTpConf,3,1) == "0" // NAO tem Controle de Aprovação da Conferencia de Itens de Entrada
	aNFs[nLinha,1] := !aNFs[nLinha,1]
EndIf
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_NFS   ³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Preenche Vetor (aNFs) com as Notas Fiscais                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_NFS(nt)
Local cAliasSQL := "SQLSF1VI0"
Local cQuery    := ""
Local cStatNFs  := ""
Local cSerieNF  := ""
aNFs := {}
////////////////////
// ENTRADA SF1    //
////////////////////
cQuery := "SELECT SF1.F1_FORNECE , SF1.F1_LOJA , SF1.F1_DOC , SF1.F1_SERIE , SF1."+ FGX_MILSNF("SF1",3, "F1_SERIE") +" , SF1.F1_DTDIGIT , SA2.A2_NOME "
cQuery += "FROM " + RetSqlName("SF1") + " SF1 "
cQuery += "JOIN " + RetSqlName("SA2") + " SA2 ON ( SA2.A2_FILIAL='"+ xFilial("SA2")+ "' AND SA2.A2_COD=SF1.F1_FORNECE AND SA2.A2_LOJA=SF1.F1_LOJA AND SA2.D_E_L_E_T_=' ' ) "
cQuery += "WHERE "
cQuery += "SF1.F1_FILIAL='"+ xFilial("SF1")+ "' AND SF1.F1_DTDIGIT >= '"+dtos(dDatabase-nDias)+"' AND SF1.F1_DTDIGIT <= '"+dtos(dDatabase)+"' AND "
cQuery += "SF1.F1_STATUS = ' ' AND "
If !Empty(cNFNro+cNFSer)
	cQuery += "SF1.F1_DOC ='"+cNFNro+"' AND SF1.F1_SERIE = '"+cNFSer+"' AND "
Endif
If !Empty(cFor+cFoL)
	cQuery += "SF1.F1_FORNECE ='"+cFor+"' AND SF1.F1_LOJA = '"+cFoL+"' AND "
Endif
cQuery += "SF1.D_E_L_E_T_=' ' "
If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
	If lVAI_APRCON .and. VAI->VAI_APRCON == "1" // Aprovacao
		cQuery += "AND EXISTS ( SELECT VR6.VR6_CODIGO FROM "+RetSqlName("VR6")+" VR6 WHERE VR6.VR6_FILIAL='"+xFilial("VR6")+"' AND VR6.VR6_NUMNFI=SF1.F1_DOC AND VR6.VR6_SERNFI=SF1.F1_SERIE AND VR6.VR6_CODFOR=SF1.F1_FORNECE AND VR6.VR6_LOJFOR=SF1.F1_LOJA AND VR6.VR6_STATUS='0' AND VR6.D_E_L_E_T_=' ' ) "
	Else
		cQuery += "AND NOT EXISTS ( SELECT VR6.VR6_CODIGO FROM "+RetSqlName("VR6")+" VR6 WHERE VR6.VR6_FILIAL='"+xFilial("VR6")+"' AND VR6.VR6_NUMNFI=SF1.F1_DOC AND VR6.VR6_SERNFI=SF1.F1_SERIE AND VR6.VR6_CODFOR=SF1.F1_FORNECE AND VR6.VR6_LOJFOR=SF1.F1_LOJA AND VR6.VR6_STATUS IN ('0','1') AND VR6.D_E_L_E_T_=' ' ) "
	EndIf
EndIf
cQuery += "ORDER BY SF1.F1_DTDIGIT "
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSQL, .T., .T. )
Do While !( cAliasSQL )->( Eof() )
	cSerieNF := ( cAliasSQL )->&(FGX_MILSNF("SF1", 3, "F1_SERIE"))
	cStatNFs := ""
	If lVAI_APRCON .and. VAI->VAI_APRCON == "1"
		cStatNFs := STR0043 // Conferir
	Else
		If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
			cStatNFs := FM_SQL("SELECT VR6_STATUS FROM "+RetSqlName("VR6")+" WHERE VR6_FILIAL='"+xFilial("VR6")+"' AND VR6_NUMNFI='"+( cAliasSQL )->F1_DOC+"' AND VR6_SERNFI='"+cSerieNF+"' AND VR6_CODFOR='"+( cAliasSQL )->F1_FORNECE+"' AND VR6_LOJFOR='"+( cAliasSQL )->F1_LOJA+"' AND VR6_STATUS='2' AND D_E_L_E_T_=' '")
			If cStatNFs == "2"
				cStatNFs := STR0044 // Conferencia Rejeitada
			Else
				cStatNFs := ""
			EndIf
		Else
			cStatNFs := ""
		EndIf
	EndIf
	Aadd(aNFs,{.f.,( cAliasSQL )->F1_DOC    +cSerieNF  ,Transform(stod(( cAliasSQL )->F1_DTDIGIT),"@D"),( cAliasSQL )->F1_FORNECE+( cAliasSQL )->F1_LOJA   +" "+( cAliasSQL )->A2_NOME,"SF1",""                       ,( cAliasSQL )->F1_DOC    ,cSerieNF  ,( cAliasSQL )->F1_FORNECE,( cAliasSQL )->F1_LOJA   ,cStatNFs})
	DbSelectArea(cAliasSQL)
	( cAliasSQL )->(DbSkip())
EndDo
( cAliasSQL )->( dbCloseArea() )
////////////////////
// IMPORTACAO VI0 //
////////////////////
cQuery := "SELECT VI0.VI0_CODFOR , VI0.VI0_LOJFOR , VI0.VI0_NUMNFI , VI0.VI0_SERNFI , VI0."+ FGX_MILSNF("VI0",3, "VI0_SERNFI") +" , VI0.VI0_DTAFAT , SA2.A2_NOME , VI0.VI0_CODMAR "
cQuery += "FROM " + RetSqlName("VI0") + " VI0 "
cQuery += "JOIN " + RetSqlName("SA2") + " SA2 ON ( SA2.A2_FILIAL='"+ xFilial("SA2")+ "' AND SA2.A2_COD=VI0.VI0_CODFOR AND SA2.A2_LOJA=VI0.VI0_LOJFOR AND SA2.D_E_L_E_T_=' ' ) "
cQuery += "WHERE "
cQuery += "VI0.VI0_FILIAL='"+ xFilial("VI0")+ "' AND VI0.VI0_DTAFAT >= '"+dtos(dDatabase-nDias)+"' AND VI0.VI0_DTAFAT <= '"+dtos(dDatabase)+"' AND "
If !Empty(cNFNro+cNFSer)
	cQuery += "VI0.VI0_NUMNFI ='"+cNFNro+"' AND VI0.VI0_SERNFI = '"+cNFSer+"' AND "
Endif
If !Empty(cFor+cFoL)
	cQuery += "VI0.VI0_CODFOR ='"+cFor+"' AND VI0.VI0_LOJFOR = '"+cFoL+"' AND "
Endif
cQuery += "VI0.D_E_L_E_T_=' ' "
cQuery += "AND NOT EXISTS ( SELECT SF1.F1_DOC FROM "+RetSqlName("SF1")+" SF1 WHERE SF1.F1_FILIAL='"+xFilial("SF1")+"' AND SF1.F1_DOC=VI0.VI0_NUMNFI AND SF1.F1_SERIE=VI0.VI0_SERNFI AND SF1.F1_FORNECE=VI0.VI0_CODFOR AND SF1.F1_LOJA=VI0.VI0_LOJFOR AND SF1.D_E_L_E_T_=' ' ) "
If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
	If lVAI_APRCON .and. VAI->VAI_APRCON == "1" // Aprovacao
		cQuery += "AND EXISTS ( SELECT VR6.VR6_CODIGO FROM "+RetSqlName("VR6")+" VR6 WHERE VR6.VR6_FILIAL='"+xFilial("VR6")+"' AND VR6.VR6_NUMNFI=VI0.VI0_NUMNFI AND VR6.VR6_SERNFI=VI0.VI0_SERNFI AND VR6.VR6_CODFOR=VI0.VI0_CODFOR AND VR6.VR6_LOJFOR=VI0.VI0_LOJFOR AND VR6.VR6_STATUS='0' AND VR6.D_E_L_E_T_=' ' ) "
	Else
		cQuery += "AND NOT EXISTS ( SELECT VR6.VR6_CODIGO FROM "+RetSqlName("VR6")+" VR6 WHERE VR6.VR6_FILIAL='"+xFilial("VR6")+"' AND VR6.VR6_NUMNFI=VI0.VI0_NUMNFI AND VR6.VR6_SERNFI=VI0.VI0_SERNFI AND VR6.VR6_CODFOR=VI0.VI0_CODFOR AND VR6.VR6_LOJFOR=VI0.VI0_LOJFOR AND VR6.VR6_STATUS IN ('0','1') AND VR6.D_E_L_E_T_=' ' ) "
	EndIf
EndIf
cQuery += "ORDER BY VI0.VI0_DTAFAT "
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSQL, .T., .T. )
Do While !( cAliasSQL )->( Eof() )
	cSerieNF := ( cAliasSQL )->&(FGX_MILSNF("VI0", 3, "VI0_SERNFI"))
	cStatNFs := ""
	If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
		If lVAI_APRCON .and. VAI->VAI_APRCON == "1"
			cStatNFs := STR0043 // Conferir
		Else
			cStatNFs := FM_SQL("SELECT VR6_STATUS FROM "+RetSqlName("VR6")+" WHERE VR6_FILIAL='"+xFilial("VR6")+"' AND VR6_NUMNFI='"+( cAliasSQL )->VI0_NUMNFI+"' AND VR6_SERNFI='"+cSerieNF+"' AND VR6_CODFOR='"+( cAliasSQL )->VI0_CODFOR+"' AND VR6_LOJFOR='"+( cAliasSQL )->VI0_LOJFOR+"' AND VR6_STATUS='2' AND D_E_L_E_T_=' '")
			If cStatNFs == "2"
				cStatNFs := STR0044 // Conferencia Rejeitada
			Else
				cStatNFs := ""
			EndIf
		EndIf
	Else
		cStatNFs := ""
	EndIf
	Aadd(aNFs,{.f.,( cAliasSQL )->VI0_NUMNFI+cSerieNF,Transform(stod(( cAliasSQL )->VI0_DTAFAT),"@D"),( cAliasSQL )->VI0_CODFOR+( cAliasSQL )->VI0_LOJFOR+" "+( cAliasSQL )->A2_NOME,"VI0",( cAliasSQL )->VI0_CODMAR,( cAliasSQL )->VI0_NUMNFI,cSerieNF,( cAliasSQL )->VI0_CODFOR,( cAliasSQL )->VI0_LOJFOR,cStatNFs})
	DbSelectArea(cAliasSQL)
	( cAliasSQL )->(DbSkip())
EndDo
( cAliasSQL )->( dbCloseArea() )
DbSelectArea("SF1")
If len(aNFs) == 0
	Aadd(aNFs,{.f.,"","","","","","","","","",""})
EndIf
aSort(aNFs,1,,{|x,y| x[2] > y[2] })
If nt # 0
	oLbNFs:SetArray(aNFs)
	oLbNFs:bLine := { || {IIf(aNFs[oLbNFs:nAt,1],oOkTik,oNoTik),;
	left(aNFs[oLbNFs:nAt,2],9)+"-"+substr(aNFs[oLbNFs:nAt,2],10,3),;
	aNFs[oLbNFs:nAt,3] ,;
	aNFs[oLbNFs:nAt,11] ,;
	left(aNFs[oLbNFs:nAt,4],6)+"-"+substr(aNFs[oLbNFs:nAt,4],7,100) }}
	oLbNFs:SetFocus()
	oLbNFs:Refresh()
EndIf
lMarcar := .f.
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_PESQ  ³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa Itens da NF Entrada		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_PESQ()
Local nPos      := 0
Local ni        := 0
Local lRet      := .f.
Local aAux      := {}
Local nAux      := 0
Local cAux      := ""
Local cQuery    := ""
Local cAliasSQL := "SQLVR6"
//
aIte := {}
For ni := 1 to len(aNFs)
	If aNFs[ni,1]
		aAdd(aAux,aClone(aNFs[ni]))
	EndIf
Next
aNFs := aClone(aAux)
If lVAI_APRCON .and. VAI->VAI_APRCON == "1" // Aprovacao
	cQuery := "SELECT VR6.VR6_CODSB1 , VR6.VR6_QTDCON , VR6.VR6_QTDORI FROM " + RetSqlName("VR6") + " VR6 "
	cQuery += "WHERE VR6.VR6_FILIAL='"+ xFilial("VR6")+ "' AND "
	cQuery += "VR6.VR6_NUMNFI='"+aNFs[1,7]+"' AND VR6.VR6_SERNFI='"+aNFs[1,8]+"' AND VR6.VR6_CODFOR='"+aNFs[1,9]+"' AND VR6.VR6_LOJFOR='"+aNFs[1,10]+"' AND "
	cQuery += "VR6.VR6_STATUS='0' AND VR6.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSQL, .T., .T. )
	Do While !( cAliasSQL )->( Eof() )
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1")+( cAliasSQL )->VR6_CODSB1))
		SB5->(DbSetOrder(1))
		SB5->(DbSeek(xFilial("SB5")+SB1->B1_COD))
		Do Case
			Case ( cAliasSQL )->VR6_QTDCON == 0 // Item nao conferido
				cAux := "oAmar"
			Case ( cAliasSQL )->VR6_QTDORI == 0 // Item nao existia na NF
				cAux := "oAzul"
			Case ( cAliasSQL )->VR6_QTDCON == ( cAliasSQL )->VR6_QTDORI // Quantidade conferida 
				cAux := "oVerd"
			Case ( cAliasSQL )->VR6_QTDCON <> ( cAliasSQL )->VR6_QTDORI // Divergencia na conferencia 
				cAux := "oVerm"
			OtherWise
				cAux := "oNoTik" // Sem legenda
		EndCase
		Aadd(aIte,{.f.,SB1->B1_GRUPO,SB1->B1_CODITE,SB1->B1_DESC,( cAliasSQL )->VR6_QTDCON,( cAliasSQL )->VR6_QTDORI,SB1->B1_CODBAR,SB1->B1_COD,FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2"),"X"+aNFs[1,5],cAux})
		DbSelectArea(cAliasSQL)
		( cAliasSQL )->(DbSkip())
	EndDo
	( cAliasSQL )->( dbCloseArea() )
Else
	For ni := 1 to len(aNFs)
		lRet := .t.
		If aNFs[ni,5] == "SF1" // NF Entrada - Digitada
			DbSelectArea("SD1")
			DbSetOrder(1)
			If DbSeek(xFilial("SD1")+aNFs[ni,2]+left(aNFs[ni,4],TamSx3("D1_FORNECE")[1]+TamSx3("D1_LOJA")[1]))
				Do While !Eof() .and. SD1->D1_FILIAL == xFilial("SD1") .and. ( ( SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA ) == ( aNFs[ni,2]+left(aNFs[ni,4],TamSx3("D1_FORNECE")[1]+TamSx3("D1_LOJA")[1]) ) )
					If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
						nAux := 0
					Else					
						nAux := IIf(lConBar,IIf(IIf(SD1->D1_CONBAR=="0",.f.,.t.),SD1->D1_QUANT,0),0)
					EndIf
					nPos := aScan(aIte,{|x| x[8] == SD1->D1_COD })
					If nPos == 0
						DbSelectArea("SB1")
						DbSetOrder(1)
						DbSeek( xFilial("SB1")+SD1->D1_COD)
						DbSelectArea("SB5")
						DbSetOrder(1)
						DbSeek( xFilial("SB5")+SB1->B1_COD)
						DbSelectArea("SD1")
						Aadd(aIte,{.f.,SB1->B1_GRUPO,SB1->B1_CODITE,SB1->B1_DESC,nAux,SD1->D1_QUANT,SB1->B1_CODBAR,SB1->B1_COD,FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2"),SD1->D1_ITEM,""})
						If substr(cTpConf,3,1) <> "1" // NAO tem Controle de Aprovação da Conferencia de Itens de Entrada
							aIte[len(aIte),1] := IIf(lConBar,IIf(SD1->D1_CONBAR=="0",.f.,.t.),.f.)
						EndIf
					Else
						aIte[nPos,5] += nAux
						aIte[nPos,6] += SD1->D1_QUANT
					EndIf
					DbSkip()
				EndDo
			EndIf
		Else // aNFs[ni,5] == "VI0" // NF Entrada - Importada
			DbSelectArea("VE4")
			DbSetOrder(1)
			DbSeek( xFilial("VE4") + aNFs[ni,6] )
			DbSelectArea("VIA")
			DbSetOrder(1)
			If DbSeek(xFilial("VIA")+aNFs[ni,6]+right(aNFs[ni,2],TamSx3("VIA_SERNFI")[1])+left(aNFs[ni,2],TamSx3("VIA_NUMNFI")[1]))
				Do While !Eof() .and. VIA->VIA_FILIAL == xFilial("VIA") .and. ( ( VIA->VIA_CODMAR + VIA->VIA_SERNFI + VIA->VIA_NUMNFI ) == ( aNFs[ni,6]+right(aNFs[ni,2],TamSx3("VIA_SERNFI")[1])+left(aNFs[ni,2],TamSx3("VIA_NUMNFI")[1]) ) )
					DbSelectArea("SB1")
					DbSetOrder(7)
					DbSeek( xFilial("SB1") + VE4->VE4_GRUITE + VIA->VIA_CODITE )
					If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
						nAux := 0
					Else
						nAux := IIf(lConBar,IIf(IIf(VIA->VIA_CONBAR=="0",.f.,.t.),VIA->VIA_QTDFAT,0),0)
					EndIf
					nPos := aScan(aIte,{|x| x[8] == SB1->B1_COD })
					If nPos == 0
						DbSelectArea("SB5")
						DbSetOrder(1)
						DbSeek( xFilial("SB5")+SB1->B1_COD)
						Aadd(aIte,{.f.,SB1->B1_GRUPO,SB1->B1_CODITE,SB1->B1_DESC,nAux,VIA->VIA_QTDFAT,SB1->B1_CODBAR,SB1->B1_COD,FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2"),"VIA",""})
						If substr(cTpConf,3,1) <> "1" // NAO tem Controle de Aprovação da Conferencia de Itens de Entrada
							aIte[len(aIte),1] := IIf(lConBar,IIf(VIA->VIA_CONBAR=="0",.f.,.t.),.f.)
						EndIf
					Else
						aIte[nPos,5] += nAux
						aIte[nPos,6] += VIA->VIA_QTDFAT
					EndIf
					DbSelectArea("VIA")
					DbSkip()
				EndDo
			EndIf
		EndIf
	Next
	aIteTot := aClone(aIte)
	If substr(cTpConf,1,1) == "0" // NAO Mostra Itens
		aIte := {}
		If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
			If aNFs[1,11] == STR0044 // Conferencia Rejeitada
				For ni := 1 to len(aIteTot)
					cQuery := "SELECT R_E_C_N_O_ FROM "+RetSqlName("VR6")+" WHERE VR6_FILIAL='"+xFilial("VR6")+"' AND "
					cQuery += "VR6_NUMNFI='"+aNFs[1,7]+"' AND VR6_SERNFI='"+aNFs[1,8]+"' AND VR6_CODFOR='"+aNFs[1,9]+"' AND VR6_LOJFOR='"+aNFs[1,10]+"' AND "
					cQuery += "VR6_STATUS='2' AND VR6_CODSB1='"+aIteTot[ni,8]+"' AND VR6_QTDCON<>0 AND VR6_QTDCON="+Alltrim(str(aIteTot[ni,6]))+" AND D_E_L_E_T_=' '"
					If FM_SQL(cQuery) > 0
						Aadd(aIte,aClone(aIteTot[ni]))
						aIte[len(aIte),5] := aIte[len(aIte),6]
					EndIf					
				Next
			EndIf
		EndIf
	EndIf
EndIf
//
If len(aIte) == 0
	Aadd(aIte,{.f.,"","","",0,0,"","","","","oNoTik"})
Else
	aSort(aIte,1,,{|x,y| x[2]+x[3] < y[2]+y[3] })
EndIf
//
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_DIG   ³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seleciona Registro de ListBox dos Itens               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_DIG()
Local nPos := 0
Local ni   := 0
Local lAtu := .f.
Local lOk  := .t.
If !Empty(cCod)
	nPos := aScan(aIte,{|x| Alltrim(x[7]) == Alltrim(cCod) }) // CODIGO DE BARRAS
	If nPos == 0
		nPos := aScan(aIte,{|x| Alltrim(x[8]) == Alltrim(cCod) }) // CODIGO ( B1_COD )
	EndIf
	If nPos == 0
		nPos := aScan(aIte,{|x| Alltrim(x[3]) == Alltrim(cCod) }) // CODIGO DO ITEM ( B1_CODITE )
	EndIf
	If nPos == 0 .and. substr(cTpConf,1,1) == "0" // NAO Mostra Itens
		If len(aIte) == 1 .and. Empty(aIte[1,2]+aIte[1,3]+aIte[1,4])
			aIte := {} // Zerar Vetor quando tem uma linha em branco
		EndIf	
		nPos := aScan(aIteTot,{|x| Alltrim(x[7]) == Alltrim(cCod) }) // CODIGO DE BARRAS
		If nPos == 0
			nPos := aScan(aIteTot,{|x| Alltrim(x[8]) == Alltrim(cCod) }) // CODIGO ( B1_COD )
		EndIf
		If nPos == 0
			nPos := aScan(aIteTot,{|x| Alltrim(x[3]) == Alltrim(cCod) }) // CODIGO DO ITEM ( B1_CODITE )
		EndIf
		If nPos > 0
			Aadd(aIte,aIteTot[nPos])
			nPos := len(aIte)
		EndIf
		If nPos > 0
			aIte[nPos,1] := .t.
		EndIf
	EndIf
	If nPos == 0
		If substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
			If !FG_POSSB1("cCod","SB1->B1_COD","")
				lOk := .f.
			EndIf
			cCod := left(cCod+space(30),TamSX3("B1_CODITE")[1])
			If lOk
				SB1->(DbSetOrder(1))
				SB1->(DbSeek(xFilial("SB1")+Alltrim(cCod)))
				SB5->(DbSetOrder(1))
				SB5->(DbSeek(xFilial("SB5")+SB1->B1_COD))
				Aadd(aIte,{.f.,SB1->B1_GRUPO,SB1->B1_CODITE,SB1->B1_DESC,0,0,SB1->B1_CODBAR,SB1->B1_COD,FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2"),"X"+aNFs[1,5],""})
				nPos := len(aIte)
			EndIf
		EndIf
	EndIf
	If nPos > 0
		oLbIte:nAt := nPos
		lAtu := aIte[nPos,1]
		aIte[nPos,1] := .f.
		If nQtd > 0
			If substr(cTpConf,2,1) == "0" // NAO Mostra Qtde do Item na Tela - Abre nova janela
				FS_ALTQTD(nPos,.t.)
			Else // substr(cTpConf,2,1) == "1" // Mostra Qtde do Item na Tela
				aIte[nPos,5] += nQtd
			EndIf
			If aIte[nPos,5] == aIte[nPos,6]
				aIte[nPos,1] := .t.
			EndIf
		Else
			aIte[nPos,5] := 0
		EndIf
		If lConBar .and. ( lAtu # aIte[nPos,1] )
			If substr(cTpConf,3,1) == "0" // NAO tem Controle de Aprovação da Conferencia de Itens de Entrada
				For ni := 1 to len(aNFs)
					If aNFs[ni,1]
						If aNFs[ni,5] == "SF1" // NF Entrada - Digitada
							DbSelectArea("SD1")
							DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
							If DbSeek(xFilial("SD1")+aNFs[ni,2]+left(aNFs[ni,4],TamSx3("D1_FORNECE")[1]+TamSx3("D1_LOJA")[1])+aIte[nPos,8])
								while D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD == xFilial("SD1")+aNFs[ni,2]+left(aNFs[ni,4],TamSx3("D1_FORNECE")[1]+TamSx3("D1_LOJA")[1])+aIte[nPos,8]
									DbSelectArea("SD1")
									RecLock("SD1",.F.)
									SD1->D1_CONBAR := IIf(aIte[nPos,1],"1","0")
									MsUnlock()
									DBSkip()
								enddo
							EndIf
						Else // aNFs[ni,5] == "VI0" // NF Entrada - Importada
							DbSelectArea("VIA")
							DbSetOrder(1)
							If DbSeek(xFilial("VIA")+aNFs[ni,6]+right(aNFs[ni,2],TamSx3("VIA_SERNFI")[1])+left(aNFs[ni,2],TamSx3("VIA_NUMNFI")[1]))
								Do While !Eof() .and. VIA->VIA_FILIAL == xFilial("VIA") .and. ( ( VIA->VIA_CODMAR + VIA->VIA_SERNFI + VIA->VIA_NUMNFI ) == ( aNFs[ni,6]+right(aNFs[ni,2],TamSx3("VIA_SERNFI")[1])+left(aNFs[ni,2],TamSx3("VIA_NUMNFI")[1]) ) )
									If aIte[nPos,3] == VIA->VIA_CODITE
										DbSelectArea("VIA")
										RecLock("VIA",.F.)
										VIA->VIA_CONBAR := IIf(aIte[nPos,1],"1","0")
										MsUnlock()
									EndIf
									DbSkip()
								EndDo
							EndIf
						EndIf
					EndIf
				Next
			EndIf
		EndIf
	Else
		MsgAlert(STR0012+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0008+" "+Alltrim(cCod),STR0009) // Item nao encontrado na NF
		If len(aIte) == 0
			Aadd(aIte,{.f.,"","","",0,0,"","","","",""})
		EndIf
	EndIf
	cCod := space(TamSX3("B1_CODITE")[1])
	If substr(cTpConf,1,1) == "0" // NAO Mostra Itens
		oLbIte:SetArray(aIte)
		oLbIte:bLine := { || { aIte[oLbIte:nAt,2] , aIte[oLbIte:nAt,3] , aIte[oLbIte:nAt,4] , aIte[oLbIte:nAt,9] , FG_AlinVlrs(Transform(aIte[oLbIte:nAt,5],cPictQUANT)) }}
	Else // substr(cTpConf,1,1) == "1" // Mostra Itens
		oLbIte:SetArray(aIte)
		oLbIte:bLine := { || {IIf(aIte[oLbIte:nAt,1],overd,overm), aIte[oLbIte:nAt,2] , aIte[oLbIte:nAt,3] , aIte[oLbIte:nAt,4] , aIte[oLbIte:nAt,9] , FG_AlinVlrs(Transform(aIte[oLbIte:nAt,5],cPictQUANT)) }}
	EndIf
	oLbIte:SetFocus()
	oLbIte:Refresh()
EndIf
nQtd := 1
If substr(cTpConf,2,1) == "1" // Mostra Qtde do Item na Tela
	oQtd:Refresh()
EndIf
oCod:Refresh()
oCod:SetFocus()
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_SAIR  ³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Trata a saída da rotina					              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_SAIR()
Local ni    := 0
//
lProbConf := .f.
nTpSaida  := 0
//
If len(aIteTot) <> len(aIte)
	lProbConf := .t.
Else
	For ni := 1 to len(aIte)
		If !Empty(aIte[ni,3]) .and. !aIte[ni,1]
			lProbConf := .t.
			Exit
		EndIf
	Next
EndIf
If substr(cTpConf,3,1) == "0" // NAO tem Controle de Aprovação da Conferencia de Itens de Entrada
	//
	nTpSaida := 2 // Finaliza a conferencia mesmo com divergencia
	//
	If lProbConf // Tem problema na Conferencia
		nTpSaida := Aviso( STR0009 , STR0045+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
							"A - "+STR0046+CHR(13)+CHR(10)+;
							"B - "+STR0048;
							, { "A" , "B" } , 2 )
	EndIf
Else // substr(cTpConf,3,1) == "1" // Tem Controle de Aprovação da Conferencia de Itens de Entrada
	//
	nTpSaida := 2 // Grava solicitacao de Aprovacao mesmo sem problemas na Conferencia
	//
	If lProbConf // Tem problema na Conferencia
		nTpSaida := Aviso( STR0009 , STR0045+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
							"A - "+STR0046+CHR(13)+CHR(10)+;
							"B - "+STR0047+CHR(13)+CHR(10)+;
							"C - "+STR0049;
							, { "A" , "B"  , "C" } , 2 )
	EndIf
EndIf
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_TIKTOT³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seleciona todos os Registros do ListBox das NF's       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_TIKTOT()
Local ni := 0
lMarcar := !lMarcar
For ni := 1 to Len(aNFs)
	aNFs[ni,1] := lMarcar
Next
oLbNFs:Refresh()
oLbNFs:SetFocus()
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_ALTQTD³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera a quantidade na Base e ListBox                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ALTQTD(nLinha,lSomarQtd) // Altera a BASE e LISTBOX
Local nConteud := aIte[nLinha,5]

If lSomarQtd .and. substr(cTpConf,2,1) == "0" // NAO Mostra Qtde do Item na Tela - Abre nova janela
	nConteud := 1
EndIf

dbSelectArea("SB1")
dbSetOrder(7)
dbSeek(xFilial("SB1")+aIte[nLinha,2]+aIte[nLinha,3])

if ExistBlock("OFM390LOC")
	ExecBlock("OFM390LOC",.f.,.f.)
Endif

DEFINE MSDIALOG oAltReg TITLE (  Alltrim(aIte[nLinha,2]+" "+aIte[nLinha,3])) From 5,08 to 08,30 of oMainWnd
@ 006,017 MSGET oConteud VAR nConteud PICTURE cPictQUANT VALID (nConteud>=0 .and. oAltReg:End()) SIZE 53,08 OF oAltReg PIXEL COLOR CLR_BLUE
@ 040,007 BUTTON oX PROMPT ("") OF oAltReg SIZE 01,01 PIXEL ACTION oAltReg:End()
ACTIVATE MSDIALOG oAltReg CENTER

If substr(cTpConf,2,1) == "0" // NAO Mostra Qtde do Item na Tela - Abre nova janela
	If nConteud > 0
		If lSomarQtd
			aIte[nLinha,5] += nConteud // Somar Qtde Digitada
		Else
			aIte[nLinha,5] := nConteud // Atribuir Qtde Digitada
		EndIf
	Else
		aIte[nLinha,5] := 0 // Zerar Qtde
	EndIf
	aIte[nLinha,1] := .f.
	If aIte[nLinha,5] == aIte[nLinha,6]
		aIte[nLinha,1] := .t.
	EndIf
Else // substr(cTpConf,2,1) == "1" // Mostra Qtde do Item na Tela
	cCod := aIte[nLinha,3]
	nQtd := 0
	FS_DIG()
	cCod := aIte[nLinha,3]
	nQtd := nConteud
	FS_DIG()
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_VALTIK³ Autor ³  Rafael Goncalves     ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se foi selecionado alguma nota fiscal               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VALTIK()
Local lRet:=.f.
Local ni := 0
For ni := 1 to Len(aNFs)
	If aNFs[ni,1]
		lRet := .t.
		Exit
	EndIF
Next
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_EMAIL ³ Autor ³ Andre Luis Almeida    ³ Data ³ 20/12/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Enviar EMAIL quando ha divergencia na Conferencia          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_EMAIL(cEmailDiv)
Local lOk := .f., lSendOK := .f.
Local cError := ""
Local cMailConta := GETMV("MV_EMCONTA") // Usuario/e-mail de envio
Local cMailServer:= GETMV("MV_RELSERV") // Server de envio
Local cMailSenha := GETMV("MV_EMSENHA") // Senha e-mail de envio
Local lAutentica := GetMv("MV_RELAUTH",,.f.)          // Determina se o Servidor de E-mail necessita de Autenticacao
Local cUserAut   := Alltrim(GetMv("MV_RELAUSR",," ")) // Usuario para Autenticacao no Servidor de E-mail
Local cPassAut   := Alltrim(GetMv("MV_RELAPSW",," ")) // Senha para Autenticacao no Servidor de E-mail
Local cEmail	 := GetNewPar("MV_MIL0092","") 		  // E-mail destinatario
Private cTitulo  := STR0031 // Divergencia na Conferencia de Itens de Entrada
Private cMensagem := ""
If !Empty(cEmail)
	If ExistBlock("OM390MAI") // Ponto de Entrada para formatacao do email
		ExecBlock("OM390MAI",.f.,.f.,{cEmailDiv}) // Parametro --> Detalhes dos Itens com divergencia na Conferencia
	Else // HTML Padrao //
		cMensagem+= "<center><table border=0 width=90%><tr>"
		If !Empty( GetNewPar("MV_ENDLOGO","") )
			cMensagem+= "<td width=20%><img src='" + GetNewPar("MV_ENDLOGO","") + "'></td>"
		EndIf
		cMensagem+= "<td align=center width=90%><font size=3 face='verdana,arial' Color=#0000cc><b>"
		cMensagem+= FWFilialName()+"<br></font></b>"
		cMensagem+= "</td></tr></table><hr width=90%>"
		cMensagem+= "<font size=3 face='verdana,arial' Color=black><b>"+cTitulo+"<br></font></b><hr width=90%><br>"
		cMensagem+= "<table border=0 width=90%><tr>"
		cMensagem+= "<td width=10%><font size=3 face='verdana,arial' Color=black>"+STR0017+":"+"</font></td>" // NF
		cMensagem+= "<td width=20%><font size=3 face='verdana,arial' Color=#0000cc><b>"+aNFs[1,07]+"-"+aNFs[1,08]+"</b></font></td>"
		cMensagem+= "<td width=20%><font size=3 face='verdana,arial' Color=black>"+STR0019+":"+"</font></td>" // Fornecedor
		cMensagem+= "<td width=50%><font size=3 face='verdana,arial' Color=#0000cc><b>"+left(aNFs[1,4],6)+"-"+substr(aNFs[1,4],7,50)+"</b></font></td>"
		cMensagem+= "</tr></table><br>"
		cMensagem+= "<table border=0 width=90%>"
		cMensagem+= "<tr>"
		cMensagem+= "<td width=25%><font size=3 face='verdana,arial' Color=black>"+STR0050+"</font></td>" // Item
		cMensagem+= "<td width=50%><font size=3 face='verdana,arial' Color=black>"+STR0005+"</font></td>" // Descricao
		cMensagem+= "<td width=25%><font size=3 face='verdana,arial' Color=black>"+STR0051+"</font></td>" // Tipo
		cMensagem+= "</tr>"
		cMensagem+= cEmailDiv
		cMensagem+= "</table></center>"
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Envia e-mail do Evento 003                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cMailConta) .And. !Empty(cMailServer) .And. !Empty(cMailSenha)
		// Conecta uma vez com o servidor de e-mails
		CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk
		If lOk
			lOk := .f.
			If lAutentica
				If !MailAuth(cUserAut,cPassAut)
					MsgStop(STR0052,STR0009) // Erro no envio de e-mail.
					DISCONNECT SMTP SERVER
				Else
					lOk := .t.
				EndIf
			Else
				lOk := .t.
			EndIf
			If lOk
				// Envia e-mail com os dados necessarios
				SEND MAIL FROM cMailConta to Alltrim(cEmail) SUBJECT (cTitulo) BODY cMensagem FORMAT TEXT RESULT lSendOk
				If !lSendOk
					//Erro no Envio do e-mail
					GET MAIL ERROR cError
					MsgStop(STR0052,STR0009) // Erro no envio de e-mail.
				EndIf
				// Desconecta com o servidor de e-mails
				DISCONNECT SMTP SERVER
			EndIf
		Else
			MsgStop((STR0053+" "+chr(13)+chr(10)+cMailServer),STR0009) // Nao foi possivel conectar no servidor de e-mail.
		EndIf
	EndIf
EndIf
Return(.t.)
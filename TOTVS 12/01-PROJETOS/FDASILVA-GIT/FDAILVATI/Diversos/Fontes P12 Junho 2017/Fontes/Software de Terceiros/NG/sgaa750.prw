#INCLUDE "protheus.ch"
#INCLUDE "SGAA750.CH"

#DEFINE _nVERSAO 02 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750()
Composição da Carga para Transporte   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAA750()
	//--------------------------------------------
	//³Guarda conteudo e declara variaveis padroes ³
	//---------------------------------------------
	Local aNGBEGINPRM 	:= NGBEGINPRM(_nVERSAO)
		
	Private aRotina 	:= MenuDef()
	Private cCadastro 	:= OemToAnsi(STR0001) //"Composição da Carga para Transporte"
	Private aLimpa := {{"TF0_LOJREC"},{"TF0_NOMREC"},{"TF0_CIDREC"},{"TF0_ENDREC"},{"TF0_ESTREC"},{"TF0_TELREC"},{"TF0_LICREC"},{"TF0_TES"},{"TF0_PREVEN"}}
	
	If !NGCADICBASE("TF0_CODCOM","D","TF0",.F.)
		If !NGINCOMPDIC("UPDSGA31","THYWO2",.F.)
			Return .F.
		EndIf
	EndIf

	// INCLUSÃO FUNÇÃO QUE ATUALIZA TABELA SZU COM PESOS BALANCA RODOVIARIA - 14/07/2011	
    // CSGAM001()  //descomentado dia 21/11/11
	dbSelectArea( "TF0" )
	dbSetOrder( 01 )
	mBrowse( 6, 1,22,75,"TF0",,,,,,SGAA750COR())
	
	//----------------------------------------
	// Retorna conteudo de variaveis padroes
	//----------------------------------------
	NGRETURNPRM(aNGBEGINPRM)

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750IN()
Composição da Carga para Transporte 

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAA750IN(cAlias, nReg, nOpcao)

	Local oDlg, oEnchoice
	Local nY, nX
	// INCLUSÃO PESO LIQUIDO DA BALANCA RODOVIARIA - 14/07/2011	
	Local aChoice  := {"TF0_CODCOM","TF0_CODRES","TF0_DESCRE","TF0_DTCOMP","TF0_HRCOMP",;
								"TF0_PESOTO","TF0_PESOBA","TF0_UNIDAD","TF0_DESEST","TF0_UNIBAL","TF0_PESOL","NOUSER"}
	Local aPos     := {0,0,65,0}
	Local lInverte := .F.
	Local lConfirma:= .F.
	Local lNoFolder:= .T.
	Local cMarca   := GetMark()
	Local aTF0     := {}
	Local oTempDIS, oTempSEL
	
	Private cTRBDIS, cTRBSEL
	Private aDBF150   := {}
	Private AVETINR   := {}
	Private cCadastro := STR0001 //"Composição de Carga para Transporte"
	
	Private aSize := MsAdvSize(,.f.,430)
	
	Private cData_Hora_SZU := 0   // Incluido dia 19/07/11   - balança rodoviaria
	Private nCod_Comp_SZU  := 0   // Incluido dia 19/07/11   - balança rodoviaria
	Private cCodRes_SZU    := 0   // Incluido dia 19/07/11   - balança rodoviaria
	//Declara variaveis INCLUI, ALTERA, VISUAL, EXCLUI
	aRotSetOpc( cAlias , nReg , nOpcao , .F. )
	
	//Carrega na memoria variaveis
	dbSelectArea(cAlias)
	dbSelectArea(1)
	RegtoMemory(cAlias,INCLUI)
	
	//Cria estrutura do MsSelect
	aAdd(aTF0,{ "TRB_OK"	   	, Nil ," ",})
	aAdd(aTF0,{ "TRB_CODFMR"	, Nil ,RetTitle("TF5_CODFMR")})
	aAdd(aTF0,{ "TRB_PESOTO"	, Nil ,RetTitle("TF0_PESOTO")})
	
	aAdd(aDBF150,{ "TRB_OK"		, "C" ,2, 0 })
	aAdd(aDBF150,{ "TRB_CODFMR"	, "C" ,TAMSX3("TF5_CODFMR")[1], 0 })
	aAdd(aDBF150,{ "TRB_PESOTO"	, "N" ,TAMSX3("TF0_PESOBA")[1], TAMSX3("TF0_PESOBA")[2] })
	
	cTRBDIS := GetNextAlias()
	cTRBSEL := GetNextAlias()

	//Cria TRB utilizando estrutura acima
	oTempDIS := FWTemporaryTable():New( cTRBDIS, aDBF150 )
	oTempDIS:AddIndex( "1", {"TRB_CODFMR"} )
	oTempDIS:Create()
	
	oTempSEL := FWTemporaryTable():New( cTRBSEL, aDBF150 )
	oTempSEL:AddIndex( "1", {"TRB_CODFMR"} )
	oTempSEL:Create()

	If !INCLUI
		If ALTERA
			If M->TF0_STATUS != "1"
				MsgStop(STR0002) //"Não é possível alterar Composições com status diferente de 'Em laboração'"
				Return .F.
			EndIf
		EndIf
		If nOpcao == 5
			If M->TF0_STATUS <> "1" .AND. M->TF0_STATUS <> "2"
				MsgStop(STR0003) //"Não é possível excluir Composições com status diferente de 'Em laboração' e 'Expedição'"
				Return .F.
			Endif
		Endif
		SGAA750RES()
	EndIf
	
	DEFINE DIALOG oDlg FROM aSize[7],0 To aSize[6],aSize[5] TITLE cCadastro Of oMainWnd COLOR CLR_BLACK,CLR_WHITE Pixel
		
		//Painel de fundo
		oPnlAll := TPanel():New(0,0,,oDlg,,,,,CLR_WHITE,0,10,.F.,.F.)
		oPnlAll:Align := CONTROL_ALIGN_ALLCLIENT
			
			//Painel para os campos na parte superior
			oPnlTop := TPanel():New(0,0,,oPnlAll,,,,,CLR_WHITE,0,100,.F.,.F.)
			oPnlTop:Align := CONTROL_ALIGN_TOP
			
				oEnchoice := MsmGet():New(cAlias, nReg, nOpcao,,,,aCHOICE,aPos,,3,,,,oPnlTop,,,,,lNoFolder)
				oEnchoice:oBox:Align := CONTROL_ALIGN_ALLCLIENT
			
			//Painel de fundo para Legenda e os Marks
			oPnlBTTOM := TPanel():New(0,0,,oPnlAll,,,,,CLR_WHITE,0,10,.F.,.F.)
			oPnlBTTOM:Align := CONTROL_ALIGN_ALLCLIENT
				
				//Painel superior para Legenda
				oPnlLEG := TPanel():New(0,0,,oPnlBTTOM,,,,,CLR_WHITE,0,10,.F.,.F.)
				oPnlLEG:Align := CONTROL_ALIGN_TOP
			
					TSay():New(0,000,{||'Disponíveis'} ,oPnlBTTOM,,,,,,.T.,CLR_HBLUE,CLR_WHITE,200,20)
					TSay():New(0,200,{||'Selecionados'},oPnlBTTOM,,,,,,.T.,CLR_HBLUE,CLR_WHITE,200,20)
				
				//Painel para o Mark
				oPnlMARK := TPanel():New(0,0,,oPnlBTTOM,,,,,CLR_WHITE,0,10,.F.,.F.)
				oPnlMARK:Align := CONTROL_ALIGN_ALLCLIENT
				
					oMarkDis := MsSelect():New(cTRBDIS,"TRB_OK",,aTF0,@lInverte,@cMarca,{0,0,50,187},,,oPnlMARK,,)
						oMarkDis:oBrowse:Align := CONTROL_ALIGN_LEFT
						oMarkDis:oBrowse:bAllMark    := { || SGAA750INV(cMarca,cTRBDIS) }
					
					//Painel dos botoes
					oPnlBtn := TPanel():New(0,0,,oPnlMARK,,,,,CLR_WHITE,13,0,.F.,.F.)
						oPnlBtn:Align := CONTROL_ALIGN_LEFT
		
						@ 165 ,0 BTNBMP oBtnNext Resource "PGNEXT" Size 29,29 Pixel Of oPnlBtn Noborder Pixel Action fTrocaFMR(cTRBDIS,cTRBSEL,.T.) WHEN INCLUI .Or. ALTERA
						@ 195 ,0 BTNBMP oBtnNext Resource "PGPREV" Size 29,29 Pixel Of oPnlBtn Noborder Pixel Action fTrocaFMR(cTRBSEL,cTRBDIS,.F.) WHEN INCLUI .Or. ALTERA
				
					oMarkSel := MsSelect():New(cTRBSEL,"TRB_OK",,aTF0,@lInverte,@cMarca,{0,0,50,200},,,oPnlMARK,,)
						oMarkSel:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
						oMarkSel:oBrowse:bAllMark := { || SGAA750INV(cMarca,cTRBSEL) }
	
	ACTIVATE MsDIALOG oDlg ON INIT EnchoiceBar(@oDlg,{|| lConfirma := .T.,If(ValTudOK(oEnchoice),oDlg:End(),lConfirma := .F.)},{|| lConfirma := .F.,oDlg:End()}) CENTERED
	
	If lConfirma
		If INCLUI .Or. ALTERA
			If INCLUI
				ConfirmSX8()
			EndIf
			dbSelectArea("TF0")
			RecLock("TF0",INCLUI)
			For nY := 1 To Fcount()
				nX := "M->" + FieldName(nY)
			
				If "_FILIAL"$Upper(nX)
					FieldPut(nY, xFilial('TF0'))
				Else
					FieldPut(nY, &nX.)
				EndIf
			Next nY
			TF0->TF0_DTALTE := dDataBase
			TF0->TF0_HRALTE := Substr(Time(),1,5)
			TF0->TF0_STATUS := "1"
			// INCLUSÃO PESO LIQUIDO E PESO BRUTO DA BALANCA RODOVIARIA - 14/07/2011	
		 	//	TF0->TF0_PBRUTO := M->TF0_PESOBA
		  	//	TF0->TF0_PESOL  := M->TF0_PESOL  
			//	cData_Hora_SZU  := SZU->ZDT_SIST
            nCod_Comp_SZU   := M->TF0_CODCOM          // variavel que guarda o cod da composição para update na SZU010 31/10/11 
            cCodRes_SZU     := M->TF0_CODRES
			MsUnLock()
			
			// Quando for alteração tem que limpar o codigo composição antes de gravar o novo! 
			//	CSGAM002(2)  // função que faz update (limpa) na SZU010 31/10/11       
			//	CSGAM002(1)  // função que faz update (grava) na SZU010 31/10/11   
			
			dbSelectArea("TF3")
			dbSetOrder(1)
			dbSeek(xFilial("TF3")+M->TF0_CODCOM)
			While !Eof() .And. TF3->TF3_FILIAL+TF3->TF3_CODCOM == xFilial("TF3")+M->TF0_CODCOM
				RecLock("TF3")
				dbDelete()
				MsUnLock()
				dbSkip()
			EndDo
			
			dbSelectArea(cTRBSEL)
			dbGoTop()
			While !Eof()
				RecLock("TF3",.T.)
				TF3->TF3_FILIAL := xFilial("TF3")
				TF3->TF3_CODCOM := M->TF0_CODCOM
				TF3->TF3_CODFMR := (cTRBSEL)->TRB_CODFMR
				MsUnLock()
				dbSelectArea(cTRBSEL)
				dbSkip()
			EndDo
		ElseIf EXCLUI
			lRet := .T.
			//Exclui pedido de venda caso exista
			
 			//Aqui Exclusão da gravação do status na balança - falta trecho de codigo ou funçao   17/07/11   
            nCod_Comp_SZU   := M->TF0_CODCOM
            cCodRes_SZU     := M->TF0_CODRES   
 			// 	CSGAM002(2)  // Função que faz update limpando a SZU010 19/07/11  //descomentado dia 21/11/11
			If !Empty(M->TF0_NUM)
				lRet := .F.
				dbSelectArea("SC6")
				dbSetOrder(1)
				If dbSeek(xFilial("SC6")+M->TF0_NUM+"01"+M->TF0_CODRES)
					dbSelectArea("SC9")
					dbSetOrder(1)
					If dbSeek(xFilial("SC9")+M->TF0_NUM+"01"+"01"+M->TF0_CODRES)
						a460Estorna()
					Endif
				Endif
				GeraPedVend(5)
			Endif
			If lRet
				dbSelectArea("TF0")
				dbSetOrder(1)
				If dbSeek(xFilial("TF0")+M->TF0_CODCOM)
					RecLock("TF0",.F.)
					dbDelete()
					MsUnLock()
				EndIf
				
				dbSelectArea(cTRBSEL)
				dbGoTop()
				While !Eof()
					dbSelectArea("TF3")
					dbSetOrder(1)
					If dbSeek(xFilial("TF3")+M->TF0_CODCOM+(cTRBSEL)->TRB_CODFMR)
						RecLock("TF3",.F.)
						dbDelete()
						MsUnLock()
					EndIf
					dbSelectArea(cTRBSEL)
					dbSkip()
				EndDo
			Endif
		EndIf
	Else
		If INCLUI
			RollBackSX8()
		EndIf
	EndIf
	
	//Deleta tabelas temporarias
	oTempDIS:Delete()
	oTempSEL:Delete()
		
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} ValTudOK()
Composição da Carga para Transporte

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  lRet
/*/
//---------------------------------------------------------------------
Static Function ValTudOK(oEnchoice)

	Local lRet 		:= .T.
	//	Local aAreaSEL 	:= (cTRBSEL)->(GetArea())
	
	If !Obrigatorio( oEnchoice:aGets , oEnchoice:aTela )
		Return .F.
	EndIf
 /*	
	dbSelectArea(cTRBSEL)
	dbGoTop()
	If Eof()
		MsgStop(STR0004,STR0005) //"Deverá ser selecionado pelo menos uma FMR." - "ATENÇÃO"
		lRet := .t.
	EndIf
	RestArea(aAreaSEL) */
	
Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750RES()
Composição da Carga para Transporte   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAA750RES()
	
	Local cQuery
	Local cCodRes
	
	If Type("cPrograma") != "C" .Or. cPrograma = "SGAA750"
		Return .t.
	EndIf

	cCodRes := M->TF0_CODRES
	
	dbSelectArea("TAX")
	dbSetOrder(1)
	If !dbSeek(xFilial("TAX")+cCodRes)
		HELP(" ",1,"REGNOIS")
		Return .F.
	EndIf	
	
	M->TF0_PESOTO := 0
	dbSelectArea(cTRBSEL)
	dbGoTop()
	While !Eof()
		dbDelete()
		dbSkip()
	EndDo
	
	If !INCLUI		
		cQuery := " SELECT TF3_CODFMR AS TRB_CODFMR,TB0_QTDE AS TRB_PESOTO FROM " + RetSqlName("TF3") + " TF3"
		cQuery += " INNER JOIN "+RetSqlName("TF5")+" TF5 ON ((TF5_STATUS = '3' OR TF5_STATUS = '7') AND TF5_CODFMR = TF3_CODFMR "
		cQuery += " AND TF5.D_E_L_E_T_ = '' AND TF5_FILIAL = "+ValToSql(xFilial("TF5"))+") "
		cQuery += " INNER JOIN "+RetSqlName("TB0")+" TB0 ON TB0_CODOCO = TF5_CODOCO AND TB0_FILIAL = "+ValToSql(xFilial("TB0"))
		cQuery += " WHERE TF3_FILIAL = "+ValToSql(xFilial("TF3"))+" AND TF3_CODCOM = "+ValToSql(M->TF0_CODCOM)+" AND TF3.D_E_L_E_T_ = '' "
		
		SqlToTrb(cQuery,aDBF150,cTRBSEL)
			
		dbSelectArea(cTRBSEL)
		dbGoTop()
		While !Eof()
			M->TF0_PESOTO += (cTRBSEL)->TRB_PESOTO
			dbSkip()
		EndDo
	EndIf

	dbSelectArea(cTRBDIS)
	dbGoTop()
	While !Eof()
		dbDelete()
		dbSkip()
	EndDo
	
	cQuery := " SELECT TF5_CODFMR AS TRB_CODFMR,TB0_QTDE AS TRB_PESOTO FROM " + RetSqlName("TF5") + " TF5"
	cQuery += " INNER JOIN "+RetSqlName("TB0")+" TB0 ON TB0_CODOCO = TF5_CODOCO AND TB0_FILIAL = "+ValToSql(xFilial("TB0"))
	cQuery += " WHERE TF5_FILIAL = "+ValToSql(xFilial("TF5"))+" AND TF5_CODRES = "+ValToSql(cCodRes)
	cQuery += "    AND TF5_CODFMR NOT IN ( SELECT TF3_CODFMR FROM " + RetSqlName("TF3") + " TF3"
	cQuery += "                            INNER JOIN " + RetSqlName("TF0") + " TF0 ON (TF0_CODCOM = TF3_CODCOM AND TF0.D_E_L_E_T_ = ''"
	cQuery += "                            AND TF0_STATUS <> '4') "
	cQuery += "                            WHERE TF0_CODRES = " + ValToSql(cCodRes) + " AND TF3.D_E_L_E_T_ = '')"
	cQuery += "    AND TF5.D_E_L_E_T_ = '' AND TB0.D_E_L_E_T_ = '' "
	
	SqlToTrb(cQuery,aDBF150,cTRBDIS)

	(cTRBSEL)->(dbGoTop())
	(cTRBDIS)->(dbGoTop())
	If INCLUI
		oMarkDis:oBrowse:Refresh()
		oMarkSel:oBrowse:Refresh()
	EndIf
	lRefresh := .T.
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750INV()
Inverte  marcacoes     

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  Nil
/*/
//---------------------------------------------------------------------
Static Function SGAA750INV(cMARCA,cTRB)

	Local nRecno
	
	dbSelectArea(cTRB)
	nRecno := Recno()
	DbGoTop()
	While !Eof()
	   (cTRB)->TRB_OK := If(!Empty((cTRB)->TRB_OK) ," ",cMARCA)
	   DbSkip()
	EndDo
	
	DbGoTo(nRecno)
	lREFRESH := .T.
	
Return Nil  
//---------------------------------------------------------------------
/*/{Protheus.doc} fTrocaFMR()
Inverte  marcacoes     

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function fTrocaFMR(cTRBDe,cTRBPara,lSoma)

	dbSelectArea(cTRBDe)
	dbGoTop()
	While !Eof()
		If !Empty((cTRBDe)->TRB_OK)
			dbSelectArea(cTRBPara)
			RecLock(cTRBPara,.T.)
			(cTRBPara)->TRB_OK     := (cTRBDe)->TRB_OK
			(cTRBPara)->TRB_CODFMR := (cTRBDe)->TRB_CODFMR
			(cTRBPara)->TRB_PESOTO := (cTRBDe)->TRB_PESOTO
			MsUnLock()
			M->TF0_PESOTO := M->TF0_PESOTO +If(lSoma,+(cTRBDe)->TRB_PESOTO,-(cTRBDe)->TRB_PESOTO)
			dbSelectArea(cTRBDe)
			dbDelete()
		EndIf
		dbSkip()
	EndDo

	oMarkDis:oBrowse:Refresh()
	oMarkSel:oBrowse:Refresh()
	lRefresh := .T.
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750COR()
Define a cor do semaforo em cima do Status da Composicao    

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function SGAA750COR()

	Local aCores := {;
							{"TF0->TF0_STATUS == '1'" , 'BR_VERMELHO' },;
							{"TF0->TF0_STATUS == '2'" , 'BR_AMARELO'  },;
							{"TF0->TF0_STATUS == '3'" , 'BR_VERDE' 	  },;
							{"TF0->TF0_STATUS == '4'" , 'BR_PRETO' 	  }}
Return aCores
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750LEG()
Cria uma janela contendo a legenda da mBrowse   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAA750LEG()
	BrwLegenda(cCadastro,"Legenda",{	{"BR_VERMELHO","Em Elaboracao"		},;
										{"BR_AMARELO" ,"Pedido NF/Expedição"},;
										{"BR_VERDE"   ,"Finalizado"			},;
										{"BR_PRETO"   ,"Cancelado"			}})
												
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750CON()
Confirma a composição para gerar MTR.  

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAA750CON(cAlias, nRecno, nOpcao)

	Local nOpca, nY, nX, nC, nTipVei, nPlaca
	Local aSize    := MsAdvSize(,.f.,430)
	Local aInfo    := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
	Local aObjects := { {050,050,.t.,.t.},{100,100,.t.,.t.}}
	Local aPosObj  := MsObjSize(aInfo, aObjects,.t.)
	Local cKey     := TF0->TF0_CODCOM
	Local cGETWHILE:= "TF4->TF4_FILIAL = xFilial('TF4') .And. TF4->TF4_CODCOM = M->TF0_CODCOM"
	Local cLINOK   := "SGA750OK()"
	Local cTUDOK   := "AllwaysTrue()"
	Local lExistTF4
	Local aArea,i

	Private aTrocaF3 := {}
	Private aLimpa := {{"TF0_LOJREC"},{"TF0_NOMREC"},{"TF0_CIDREC"},{"TF0_ENDREC"},{"TF0_ESTREC"},{"TF0_TELREC"},{"TF0_LICREC"},{"TF0_TES"},{"TF0_PREVEN"}}
	Private aLimpaNF := {{"TF0_FORNNF"},{"TF0_LOJANF"},{"TF0_NOMDES"}}
	RegtoMemory("TF0",.F.)
	If M->TF0_STATUS == "4"
		Inclui := .F.
		Altera := .F.
		nOpcao := 2
	Else
		SetAltera()
	Endif
	//Se for primeira alteracao inicializa variaveis
	If M->TF0_STATUS == "1" .and. Empty(M->TF0_ORIGEM)
		aArea := GetArea()
		M->TF0_TPRECE := "1"
		//Preenche campo Memo com informacoes do residuo
	/*	dbSelectArea("TAX")
		dbSetOrder(1)
		If dbSeek(xFilial("TAX")+M->TF0_CODRES)
			cMemo := "Nome Embarque: " + AllTrim(TAX->TAX_NEMBAR) + CHR(10) + CHR(13)
			cMemo += "Nº Onu: " + AllTrim(TAX->TAX_NRONU) + " - " + AllTrim(NGSEEK("ZA3",TAX->TAX_NRONU,1,"ZA3_DESCRI")) + CHR(10) + CHR(13)
			cMemo += "Classe Risco: " + AllTrim(TAX->TAX_CRISCO) + " - " + AllTrim(NGSEEK("ZA5",TAX->TAX_CRISCO,1,"ZA5_DESCRI")) + CHR(10) + CHR(13)
			M->TF0_MENNOT := cMemo
		Endif
		RestArea(aArea)         */
	End
	aHEADER := {} //CABECGETD("TF4", {"TF4_CODCOM"})
	aCOLS   := {} //MAKEGETD("TF4", cKey ,aHEADER, cGETWHILE)

	cQuery := "SELECT * FROM " + RetSqlName("TF4") + " TF4 WHERE TF4.TF4_FILIAL = '"+xFilial('TF4')+"' AND TF4.TF4_CODCOM = '" +TF0->TF0_CODCOM + "' AND TF4.D_E_L_E_T_ = ' ' "
	
	FillGetDados( nOpcao, "TF4", 1, xFilial("TF4")+M->TF0_CODCOM, {|| "TF4->TF4_FILIAL+TF4->TF4_CODCOM"}, {|| .T.},{'TF4_CODCOM'},,,cQuery)

	If Empty(aCOLS)
		aCOLS := BLANKGETD(aHEADER)
	EndIf

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL	
		oEnchoice := Msmget():New(cAlias, nRecno, nOpcao ,,,,,aPosObj[1],,3)

		If M->TF0_STATUS <> "1"
			For i:=1 to Len(oEnchoice:aGets)
				If M->TF0_STATUS <> "2"
					oEnchoice:aEntryCtrls[i]:lReadOnly := .T.
				Else
					If "TF0_MENNOT" $ Upper(oEnchoice:aGets[i])
						oEnchoice:aEntryCtrls[i]:lReadOnly := .T.
					Endif
				Endif
			Next i
		Endif
		//Troca F3 da Tela
		nPos := aScan(oEnchoice:aGets,{|x| "TF0_FORNNF" $ Trim(Upper(x))  })
		
		If nPos > 0
			If M->TF0_TPDEST == "2"
				oEnchoice:aEntryCtrls[nPos]:cF3 := "SA1"
			Else
				oEnchoice:aEntryCtrls[nPos]:cF3 := "FOR"
			Endif
		Endif

		oGet  := MSGetDados():New(13,1,aSize[6]/4,aSize[5],If(M->TF0_STATUS != "1",2,3),cLINOK,cTUDOK,"",.T., , , ,300, , , , ,oEnchoice:oBox:aDialogs[3])
		oGet:oBrowse:Align := CONTROL_ALIGN_BOTTOM
		oGet:oBrowse:Refresh()
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,If(!ValManifesto(oEnchoice),nOpca := 0,oDlg:End())},;
																	{||oDlg:End()},AlignObject(oDlg,{oEnchoice:oBox},1))
	
	If nOpca == 1 .and. nOpcao != 2     // Se passou pela crítica (ValManisfesto) e se não é cancelado entra no IF. 17/07/11
		dbSelectArea(cAlias)
		RecLock(cAlias,.F.)
		For nY := 1 To FCount()
			nC := "M->" + FieldName(nY)
			FieldPut(nY, &nC.)
		Next nY
		TF0->TF0_DTALTE := dDataBase
		TF0->TF0_HRALTE := Substr(Time(),1,5)
		MsUnLock()
		
 //Inclusão da gravação do Cod. Composição  - balança rodoviaria    17/07/11  
 	   //	CSGAM002(1)  // função que faz update na SZU010 19/07/11    //desbloqueado dia 31/10/11  Neste ponto é depois do manifesto pronto!!!
		dbSelectArea("TF4")
		dbSetOrder(1)
		dbSeek(xFilial("TF4")+M->TF0_CODCOM)
		nTipVei := gdFieldPos("TF4_TIPVEI")
		nPlaca  := gdFieldPos("TF4_PLACA")
		While !Eof() .And. xFilial("TF4")+M->TF0_CODCOM == TF4->TF4_FILIAL+TF4->TF4_CODCOM
			If aScan(aCols,{|x| x[nTipVei]+[nPlaca] == TF4->TF4_TIPVEI+TF4->TF4_PLACA}) == 0
				RecLock("TF4",.F.)
				dbDelete()
				MsUnLock()
			EndIf
			dbSkip()
		EndDo
		
		For nY := 1 to Len(aCols)
			If !Empty(aCols[nY][1])
				For nX := 1 To Len(aHeader)
					nC   := "M->" + aHeader[nX][2]
					&nC. := aCols[nY][nX]
				Next nX
				M->TF4_FILIAL := xFilial("TF4")
				M->TF4_CODCOM := M->TF0_CODCOM
				
				lExistTF4 := dbSeek(xFilial("TF4")+M->TF4_CODCOM+M->TF4_TIPVEI+M->TF4_PLACA)
				
				If !aTail(aCols[nY])
					
					RecLock("TF4",!lExistTF4)
					For nX := 1 To TF4->(FCount())
						nC := "M->" + TF4->(FieldName(nX))
						FieldPut(nX, &nC.)
					Next nX
				Else
					If lExistTF4
						RecLock("TF4",.F.)
						dbDelete()
						MsUnLock()
					EndIf
				EndIf
			EndIf
		Next nY
	EndIf
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} GeraPedVend()
Gera Pedido de Venda para o Manifesto     

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function GeraPedVend(nOpcao)
	Local cOldMod := cModulo
	Local nOldMod := nModulo
	Local cPedido := If(nOpcao == 5,M->TF0_NUM,GetSxeNum("SC5","C5_NUM"))
	//Varivaeis para gravacao do memo
	Local cMemoMsg:= "", i, aCposMem := {}, nTam := If((TAMSX3("C5_MENNOTA")[1]) < 1, 60, (TAMSX3("C5_MENNOTA")[1]))

	cModulo := "FAT"
	nModulo := 5
	lMsErroAuto := .T.
	lMSHelpAuto := .T. // para mostrar os erros na tela
	
	RollBAckSx8()
	aCab := {}
	aAdd(aCab,{"C5_NUM"		,cPedido       						,Nil}) // Nro.do Pedido
	aAdd(aCab,{"C5_TIPO"	,If(M->TF0_TPDEST == "1","B","N") 	,Nil}) //Tipo de Pedido - "C"-Compl.Preco
	aAdd(aCab,{"C5_CLIENTE"	,M->TF0_FORNNF ,Nil}) //Cod. Cliente
	aAdd(aCab,{"C5_LOJACLI"	,M->TF0_LOJANF ,Nil}) //Loja Cliente
	aAdd(aCab,{"C5_TRANSP"	,M->TF0_CDTRAN ,Nil}) //Transportadora
	aAdd(aCab,{"C5_TIPOCLI"	,"F"           ,Nil}) //Tipo Cliente
	aAdd(aCab,{"C5_CONDPAG"	,M->TF0_CONPAG ,Nil})
	aAdd(aCab,{"C5_MOEDA"	,1             ,Nil})
	aAdd(aCab,{"C5_EMISSAO"	,dDatabase     ,Nil})
	aAdd(aCab,{"C5_DESC1"	,0             ,Nil})
	aAdd(aCab,{"C5_INCISS"	,"N"           ,Nil})
	aAdd(aCab,{"C5_TIPLIB" 	,"1"           ,Nil})
	aAdd(aCab,{"C5_LIBEROK"	," "           ,Nil})
	aAdd(aCab,{"C5_TPCARGA"	,"2"           ,Nil})
	aAdd(aCab,{"C5_MENPAD"	,M->TF0_MENPAD ,Nil})
	aAdd(aCab,{"C5_ESPECI1"	,M->TF0_ESPEC1 ,Nil})
	aAdd(aCab,{"C5_VOLUME1"	,M->TF0_VOLUM1 ,Nil})
	aAdd(aCab,{"C5_PESOL"	,M->TF0_PESOL  ,Nil})
	aAdd(aCab,{"C5_PBRUTO"	,M->TF0_PBRUTO ,Nil})

	M->TF0_MENNOT += CHR(10) + CHR(13) + "Nº Manifesto: " + AllTrim(M->TF0_NUMMTR)
	//Retira caracteres de quebra de linha
	cMemoMsg := StrTran(M->TF0_MENNOT,CHR(10)," ")
	cMemoMsg := StrTran(cMemoMsg,CHR(13),"")
	//Deixa somente com o tamanho a gravar
	cMemoMsg := SubStr(cMemoMsg,1,nTam)

	aAdd(aCab,{"C5_MENNOTA" , cMemoMsg,Nil})
	//Ponto de entrada para gravar os campos de Memo do cliente
	If ExistBlock("CMB150MEM")
		aCposMem := ExecBlock("CMB150MEM",.F.,.F.)
		For i:=1 to Len(aCposMem)
			aAdd(aCab,aCposMem[i])
		Next i
	Endif
	
	aItens := {}
	aReg   := {}
	cItem  := "01"
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+M->TF0_CODRES)
	aAdd(aReg,{"C6_NUM"     ,cPedido       ,Nil}) // Pedido
	aAdd(aReg,{"C6_ITEM"    ,cItem         ,Nil}) // Item sequencial
	aAdd(aReg,{"C6_PRODUTO" ,SB1->B1_COD   ,Nil}) // Cod.Item
	aAdd(aReg,{"C6_UM"      ,SB1->B1_UM    ,Nil}) // Unidade
	aAdd(aReg,{"C6_QTDVEN"  ,M->TF0_PESOBA ,Nil}) // Quantidade
	aAdd(aReg,{"C6_QTDLIB"  ,M->TF0_PESOBA ,Nil}) // Quantidade
	aAdd(aReg,{"C6_PRCVEN"  ,If(M->TF0_TPRECE == "1",0.01,M->TF0_PREVEN) ,Nil}) // Preco Unit.
	aAdd(aReg,{"C6_PRUNIT"  ,If(M->TF0_TPRECE == "1",0.01,M->TF0_PREVEN) ,Nil}) // Preco Unit.
	aAdd(aReg,{"C6_VALOR"   ,If(M->TF0_TPRECE == "1",Round(0.01*M->TF0_PESOBA,2),Round(M->TF0_PREVEN*M->TF0_PESOBA,2)),Nil}) // Valor Tot.
	aAdd(aReg,{"C6_TES"     ,M->TF0_TES    ,Nil})  // Tipo de Saida ...
	aAdd(aReg,{"C6_LOCAL"   ,SB1->B1_LOCPAD,Nil})  // Almoxarifado
	aAdd(aReg,{"C6_ENTREG"  ,dDataBase     ,Nil})  // Dt.Entrega
	aAdd(aReg,{"C6_TPOP"    ,"F"           ,Nil})
	aAdd(aReg,{"C6_DESCONT" ,0             ,Nil})
	aAdd(aReg,{"C6_COMIS1"  ,0             ,Nil})
	aAdd(aReg,{"C6_QTDEMP"  ,M->TF0_PESOBA ,Nil})
	aAdd(aReg,{"C6_QTDLIB"  ,0             ,Nil})
	
	aAdd(aItens,aClone(aReg))

	/*lMSErroAuto := .T.
	//lMSHelpAuto := .F. // para mostrar os erros na tela
	//ASORT(aItens,,, { |x, y| x[2,2] < y[2,2] })
	//lMSErroAuto := !Mata410(aCab, aItens, 3)
	MSExecAuto({|x,y,z| Mata410(x,y,z)}, aCab, aItens, 3) //Opção para Inclusão
	*/
	lMSErroAuto := .F.
	lMSHelpAuto := .F. // para mostrar os erros na tela
	ASORT(aItens,,, { |x, y| x[2,2] < y[2,2] })
	lMSErroAuto := !AVMata410(aCab, aItens, nOpcao)	

	If lMsErroAuto
		Mostraerro()
	EndIf
	
	If !lMSErroAuto
		If __lSX8
			ConfirmSX8()
		EndIf
		If nOpcao <> 5
			M->TF0_NUM := SC5->C5_NUM
			Processa({ |lEnd| SGAFMRHIST("7") })
			If ExistBlock("CMBA1501")
				ExecBlock("CMBA1501",.F.,.F.)
			Endif
		Endif
	EndIf		
		
	cModulo := cOldMod
	nModulo := nOldMod

Return !lMSErroAuto
//---------------------------------------------------------------------
/*/{Protheus.doc} ValManifesto()
Valida alteracao do Manifesto      

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function ValManifesto(oEnchoice)
	
	Local nX
	Local lVeiculo 	:= .F.
	Local nPeso 	:= 0.00, nMTRPeso := 0.00

	If !Obrigatorio(oEnchoice:aGets,oEnchoice:aTela)
		Return .F.
	EndIf
	
/*	If M->TF0_STATUS != "4"
		If Empty(M->TF0_TIPO)
			Help(1," ","OBRIGAT2",,RetTitle("TF0_TIPO"),3,0)
			Return .F.
		ElseIf Empty(M->TF0_CODTIP)
			Help(1," ","OBRIGAT2",,RetTitle("TF0_CODTIP"),3,0)
			Return .F.
		Endif
	Endif    */
	nTipVei := gdFieldPos("TF4_TIPVEI")
	nPlaca  := gdFieldPos("TF4_PLACA")
	For nX := 1 To Len(aCols)
		If !aTail(aCols[nX]) .And. !Empty(aCols[nX][nTipVei]) .And. !Empty(aCols[nX][nPlaca])
			lVeiculo := .T.
			Exit
		EndIf
	Next nX

  	If !lVeiculo
		MsgSTop(STR0006,STR0005) //"Informe os Veículos utilizados pelo Manifesto." - "ATENÇÃO"
		Return .F.
	EndIf
	//Verfifica se está dentro do limite de peso
	If M->TF0_STATUS == "2"
		For nX := 1 To Len(aCols)
			If !aTail(aCols[nX]) .And. !Empty(aCols[nX][nTipVei]) .And. !Empty(aCols[nX][nPlaca])
				dbSelectArea("DA3")
				dbSetOrder(3)
				If dbSeek(xFilial("DA3")+aCols[nX][nPlaca])
					nPeso += DA3->DA3_CAPACM
				Endif
			EndIf
		Next nX
		nMTRPeso := M->TF0_PESOBA
		If M->TF0_UNIBAL == "2"
			nMTRPeso := M->TF0_PESOBA/1000
		ElseIf M->TF0_UNIBAL == "3"
			dbSelectArea("TAX")
			dbSetOrder(1)
			If dbSeek(xFilial("TAX")+M->TF0_CODRES)
				If Empty(TAX->TAX_DENSID)
					nMTRPeso := 0
				Else
					nMTRPeso := ((TAX->TAX_DENSID*M->TF0_PESOBA)/1000)
				Endif
			Else
				nMTRPeso := 0
			Endif
		Endif
		If nMTRPeso > 0
			If nMTRPeso > nPeso
				MsgStop(STR0007,STR0005)  //"O peso da balança do MTR é maior que a capacidade total permitida para os veículos cadastrados."
				Return .F.
			Endif
		Endif
	Endif
	If M->TF0_STATUS == "4"
		MsgStop(STR0008,STR0005) //"O status Cancelado se aplica somente quando o pedido de venda é cancelado. Favor informar um status válido."
		Return .F.
	Endif
	If M->TF0_STATUS != "1" .and. M->TF0_STATUS != "4"//Finalizacao ou Devolucao
		
		If M->TF0_STATUS == "3" //Devolucao
			If Empty(M->TF0_DTRTRA) .Or. Empty(M->TF0_DTEGER) .Or. Empty(M->TF0_DTEREC)
				MsgStop(STR0009)//"Para Devolver o MTR, deverão ser informados as Datas de Recebimento e Entrega nos Folders: Gerador, Trasportador e Receptor"
				Return .F.
			EndIf
		EndIf
		
		If Empty(M->TF0_PREVEN)
			MsgSTop(STR0010) //"Preencha o campo de Preço de Venda do Resíduo."
			Return .F.
		ElseIf Empty(M->TF0_CONPAG)
			MsgStop(STR0011)  //"Preencha o campo de Condição de Pagamento."
			Return .F.
		ElseIf Empty(M->TF0_TES)
			MsgStop(STR0012)  //"Preencha o campo de Tipo de Saída."
			Return .F.
		ElseIf Val(M->TF0_TES) < 501
			MsgStop(STR0013)  //"Favor informar uma TES de saída.(Maior que 500)"
			Return .F.
		ElseIf Empty(M->TF0_NUM)
			If !MsgYesNo(STR0014+CRLF+STR0015) //"Será gerado Pedido de Nota Fiscal, não sendo possível fazer alterações após confirmação." - "Desejas continuar?"
				Return .F.
			Else
				If !GeraPedVend(3) //Gera Pedido de Nota Fiscal
					Return .F.
				EndIf
			EndIf
		EndIf
	EndIf
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750PRV()
Retorna o preco de venda do produto    

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  cPreco
/*/
//---------------------------------------------------------------------
Function SGAA750PRV()

	Local cPreco := TF0->TF0_PREVEN
	
	If Empty(cPreco)
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+M->TF0_CODRES)
		cPreco := SB1->B1_CUSTD
	EndIf

Return cPreco
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750MTR()
Confirma a composição para gerar MTR   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  cReturn
/*/
//---------------------------------------------------------------------
Function SGAA750MTR(cCampo)

	If INCLUI
		cReturn := NGSEEKSM0(SM0->M0_CODIGO+SM0->M0_CODFIL,{cCampo})[1]
	Else
		cReturn := NGSEEKSM0(TF0->TF0_EMPGER+TF0->TF0_FILGER,{cCampo})[1]
	EndIf
	
Return cReturn
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750SXB()
Confirma a composição para gerar MTR   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  nOpc == 1
/*/
//---------------------------------------------------------------------
Function SGAA750SXB(cReadVar)

	Local oDlg, oMark                 
	Local nOpc 		:= 0
	Local nX
	Local lRet 		:= .F.
	Local lInverte  := .F.
	Local cMarca   	:= GetMark()
	Local aDBF	   	:= {}, aMark := {}
	Local cTRBSXB  	:= GetNextAlias()
	Local oTempTRB
	
	Default cReadVar := ReadVar()
	
	Private aVETINR  :={}
	
	If "TF0_ORIGEM" $ cReadVar
		aDescSXB := SGAA750Info("TF0_ORIGEM")
		cTitulo  := OemToAnsi("Origem")
		cVirtual := "M->TF0_DESORI"
	ElseIf "TF0_PROCED" $ cReadVar
		aDescSXB := SGAA750Info("TF0_PROCED")
		cTitulo  := OemToAnsi("Procedência")
		cVirtual := "M->TF0_DESPRO"
	ElseIf "TF0_CODTRA" $ cReadVar
		aDescSXB := SGAA750Info("TF0_CODTRA")
		cTitulo  := OemToAnsi(STR0057) //"Tratamento/Disposição"
		cVirtual := "M->TF0_DESTRA"
	Else
		Return .F.
	EndIf
	
	Define MsDialog oDlg Title cTitulo From 009,000 To 025,053 Of oMainWnd
	
		aAdd(aDBF,{ "TRB_OK"       , "C" ,02, 0 })
		aAdd(aDBF,{ "TRB_CODIGO"   , "C" ,03, 0 })
		aAdd(aDBF,{ "TRB_DESCRI"   , "C" ,25, 0 })
				
		oTempTRB := FWTemporaryTable():New( cTRBSXB, aDBF )
		oTempTRB:AddIndex( "1", {"TRB_CODIGO"} )
		oTempTRB:Create()
		
		aAdd(aMark,{"TRB_OK"       ,NIL," ",})
		aAdd(aMark,{"TRB_CODIGO"   ,NIL,"Codigo",})
		aAdd(aMark,{"TRB_DESCRI"   ,NIL,cTitulo,})
		
		For nX := 1 to Len(aDescSXB)
			RecLock(cTRBSXB,.T.)

			(cTRBSXB)->TRB_OK      := If(&(ReadVar()) == aDescSXB[nX,1], cMarca , '' )
			(cTRBSXB)->TRB_CODIGO  := aDescSXB[nX,1]
			(cTRBSXB)->TRB_DESCRI  := aDescSXB[nX,2]
			MsUnLock(cTRBSXB)	    	   	
		Next nX
		(cTRBSXB)->(dbGoTop())
		
		oMark := MsSelect():New(cTRBSXB,"TRB_OK",,aMark,@lInverte,@cMarca,{12,0,200,200})
			oMark:oBrowse:lHasMark = .F.
			oMark:oBrowse:lCanAllMark := .F.
			oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
			oMark:bMark := { || SGAA750Mrk(oMark,cMarca,lInverte,cTRBSXB) }
	
	Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{|| nOpc := 1,oDlg:End()},{||oDlg:End()}) Centered
	
	If nOpc == 1 .and. (Inclui .or. Altera) .and. TF0->TF0_STATUS != "3" .and. TF0->TF0_STATUS != "4"
		dbSelectArea(cTRBSXB)
		dbGoTop()
		Do While !Eof()
		   If !Empty((cTRBSXB)->TRB_OK)
				&(ReadVar()) := (cTRBSXB)->TRB_CODIGO
			  	Exit
		   EndIf
		   dbSkip()
		EndDo
	EndIf
	oTempTRB:Delete()
		
Return nOpc == 1
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750Mrk()
Retorna array contando os dados da Origem,Procedencia,
Tratamento/Disposicao do MTR  

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function SGAA750Mrk(oMark,cMarca,lInverte,cTRBSXB)
	
	If IsMark("TRB_OK",cMarca,lInverte)	
	   nRecno := Recno()
	
	   dbSelectArea(cTRBSXB)
	   dbGotop()
	   Do While !Eof()
	   	If !Empty( (cTRBSXB)->TRB_OK )
	     	   RecLock(cTRBSXB,.f.)
	   	   (cTRBSXB)->TRB_OK := Space(02)
	   	   MsUnLock(cTRBSXB)
	   	EndIf	
	   	dbskip()
	   EndDo       
	
	   dbGoTo(nRecno)
		RecLock(cTRBSXB,.f.)
	   (cTRBSXB)->TRB_OK := cMarca
	   MsUnLock(cTRBSXB)
	   oMark:oBrowse:Refresh()
	EndIf
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA750Info()
Retorna array contando os dados da Origem,Procedencia,
Tratamento/Disposicao do MTR     

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  aDescSXB
/*/
//---------------------------------------------------------------------
Function SGAA750Info(cReadVar)

	Local aDescSXB := {}
	
	If cReadVar == "TF0_ORIGEM"
		aDescSXB := {		{"001",STR0016	},; //"Processo"
							{"002", "ETDI"	},;
							{"003", "ETE"	},;
							{"004", "ETA"	},;
							{"005", STR0017	},; //"Cx. Gordura"
							{"006", STR0018	},; //"Fora do Processo"
							{"007", STR0019	}}  //"Separador de Água e Óleo"
	ElseIf cReadVar == "TF0_PROCED" //Procedencia
		aDescSXB := {	{"001", STR0020},;  //"Industrial"
							{"002", STR0021	},; //"Restaurante"
							{"003", STR0022	},; //"Comercial"
							{"004", STR0023	},;	//"Hospital"   
							{"005", STR0024	},;	//"Residencial"  
							{"006", STR0025	},;	//"Shopping/Mercados"
							{"007", STR0026	}}	//"Clube/Hotéis" 
	ElseIf cReadVar == "TF0_CODTRA"
		aDescSXB := {		{"001", STR0027	},;	//"Aterro Sanitário"
							{"002", STR0028	},;	//"Aterro Industrial"
							{"003", STR0029	},;	//"Tratamento Biol./Fis-Qui."
							{"004",	STR0030 },;	//"Co-processamento"
							{"005", STR0031	},;	//"Reciclagem"
							{"006", STR0032	},;	//"Incorporação"
							{"007", STR0033	},;	//"Incineração"
							{"008", STR0034	}}	//"Estocagem"
	EndIf
	
Return aDescSXB
//---------------------------------------------------------------------
/*/{Protheus.doc} SGARELMTR()
Funcao que retorna a descricao de acordo com campo 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  cDesc
/*/
//---------------------------------------------------------------------
Function SGARELMTR(cReadVar)

	Local cDesc := ""
	Local nPos
	Local aDescSXB
	
	If !INCLUI
		aDescSXB := SGAA750Info(cReadVar)
		nPos := aSCAN(aDescSXB,{|aArray| aArray[1] == &cReadVar})
		If nPos > 0
			cDesc := aDescSXB[nPos][2]
		EndIf
		If cReadVar == "TF0_CODTRA"
			If M->TF0_CODTRA == "001" .or. M->TF0_CODTRA == "002"
				M->TF0_TIPO := "4"
			ElseIf M->TF0_CODTRA == "003" .or. M->TF0_CODTRA == "007"
				M->TF0_TIPO := "1"
			ElseIf M->TF0_CODTRA == "004" .or. M->TF0_CODTRA == "005" .or. M->TF0_CODTRA == "006"
				M->TF0_TIPO := "2"
			ElseIf M->TF0_CODTRA == "008"
				M->TF0_TIPO := "6"
			Endif
			M->TF0_CODTIP := Space(TAMSX3("TF0_CODTIP")[1])
			M->TF0_DESTIP := Space(TAMSX3("TF0_DESTIP")[1])
		Endif
	EndIf

Return cDesc
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAVALMTR()
Funcao que retorna a descricao de acordo com campo 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAVALMTR(cReadVar)

	Local cDesc := ""
	Local nPos
	Local aDescSXB
	
	aDescSXB := SGAA750Info(cReadVar)
	nPos := aSCAN(aDescSXB,{|aArray| aArray[1] == &(ReadVar())})
	If nPos == 0
		HELP(" ",1,"REGNOIS")
		Return .F.
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAFILTB5()
Filtra Receptores somente do tipo Fornecedor
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  lRet
/*/
//---------------------------------------------------------------------
Function SGAFILTB5()

	Local aArea		:= GetArea()
	Local lRet 		:= .T.	
	Local cFornec   := TB5->TB5_FORNEC
	Local cLoja     := TB5->TB5_LOJA
	Local cAliasQry := GetNextAlias()
	
	If IsInCallStack("CMB3R040")
		lRet := NGIFDICIONA("TC4",xFilial("TC4")+"1"+cFornec+cLoja+TB5->TB5_CODLAM,1)
	ElseIf IsInCallStack("SGAA750")	
		lRet := NGIFDICIONA("TC4",xFilial("TC4")+"1"+cFornec+cLoja+TB5->TB5_CODLAM+M->TF0_CODRES,1) .AND. TB5->TB5_STATUS == "1"
		
		If	lRet			
			cQuery := " SELECT COUNT(*) AS TOTAL"
			cQuery += " FROM " + RetSqlName("TB5") + " TB5"
			cQuery += " WHERE TB5.TB5_FILIAL = '" + xFilial("TB5") + "'"
			cQuery += " AND TB5.TB5_TPRECE   = '1'"
			cQuery += " AND TB5.TB5_FORNEC   = '" + cFornec + "'"
			cQuery += " AND TB5.TB5_LOJA     = '" + cLoja + "'"
			cQuery += " AND TB5.TB5_STATUS   = '2'"
			cQuery += " AND TB5.D_E_L_E_T_  <> '*' "
			
			cQuery := ChangeQuery(cQuery)			
			MPSysOpenQuery( cQuery , cAliasQry )
			
			If (cAliasQry)->TOTAL > 0
				lRet := .F.
			Endif
			
			(cAliasQry)->(dbCloseArea())
		EndIf
	Else
		lRet := NGIFDICIONA("TC4",xFilial("TC4")+"1"+cFornec+cLoja+TB5->TB5_CODLAM+M->TF0_CODRES,1) .AND. TB5->TB5_STATUS == "1"
	Endif
	
	RestArea(aArea)
	
Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAFIL2TB5()
Filtra Receptores somente do tipo Cliente 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  lRet
/*/
//---------------------------------------------------------------------
Function SGAFIL2TB5()
	Local aArea := GetArea()
	Local lRet  := NGIFDICIONA("TC4",xFilial("TC4")+"2"+TB5->TB5_FORNEC+TB5->TB5_LOJA+TB5->TB5_CODLAM+M->TF0_CODRES,1) .AND. TB5->TB5_STATUS == "1"
	RestArea(aArea)
Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750DOT()
Realiza a impressao (MS Word) do Manifesto de Residuo (MTR)
que está selecionado na alias, ou através de parâmetro.
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  lRet
/*/
//---------------------------------------------------------------------
Function SGA750DOT()

	Local cExtDot  := ".DOT"
	Local cArqDot  := "SGAA750"  // Nome do arquivo modelo do Word (Tem que ser .DOT)
	Local cPathDot := Alltrim(GetMv("MV_DIRACA")) // Path do arquivo modelo do Word
	Local cPathEst := Alltrim(GetMv("MV_DIREST")) // PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHO
	Local cRootPath
	Local cBarraRem := If(GetRemoteType() == 2,"/","\") //estacao com sistema operacional unix = 2
	Local cBarraSrv := If(isSRVunix(),"/","\") //servidor eh da familia Unix (linux, solaris, free-bsd, hp-ux, etc.)
	Local nCont, nX
	
	If Empty(TF0->TF0_NUMMTR)
		ShowHelpDlg(STR0005,{STR0035+CRLF+STR0036},2,{STR0037},1)  //"Informe-os clicando em Manifesto."
		Return .F.
	EndIf
	If TF0->TF0_STATUS == "4"
		ShowHelpDlg(STR0005,{STR0038,STR0039},2)
		Return .F.	
	Endif
	dbSelectArea("SC5")
	dbSetOrder(1)
	If dbSeek(xFilial("SC5")+TF0->TF0_NUM) .and. !Empty(TF0->TF0_NUM)
		If Empty(SC5->C5_NOTA)
			ShowHelpDlg(STR0005,{STR0040+CRLF+STR0041},2,{STR0042,STR0043},2)
			Return .F.
		Endif
	Else
		ShowHelpDlg(STR0005,{STR0044+CRLF+STR0045},2,{STR0046,STR0047},2)
		Return .F.
	Endif
	cLogo := SGA750LOGO()
	cPathBmp := If(Substr(cPathDot,len(cPathDot),1) != cBarraSrv,cBarraSrv,"") + cLogo
	cPathDot += If(Substr(cPathDot,len(cPathDot),1) != cBarraSrv,cBarraSrv,"") + cArqDot
	cPathEst += If(Substr(cPathEst,len(cPathEst),1) != cBarraRem,cBarraRem,"")

	oWord := OLE_CreateLink('tMsOleWord97')//Cria link com o Word

	cTmpWord := OLE_GetProperty( oWord, '209' )
	OLE_CloseLink(oWord) //Fecha link
	If Valtype(cTmpWord) == "C"
		If "12" $ cTmpWord
			cExtDot := ".dotm"
		Endif
	Endif
	cArqDot  += cExtDot
	cPathDot += cExtDot
	
	//Cria diretorio se nao existir
	MontaDir(cPathEst)
	
	//Se existir .dot na estacao, apaga!
	If File( cPathEst + cArqDot )
		Ferase( cPathEst + cArqDot )
	EndIf
	If !File(cPathDot)
		ShowHelpDlg(STR0005,{STR0048 + cArqDot + STR0049+CRLF+STR0050},2,{STR0051},1)					
		OLE_CloseLink(oWord) //Fecha o documento
		Return
	EndIf
	
	CpyS2T(cPathDot,cPathEst,.T.) 	// Copia do Server para o Remote, eh necessario
	// para que o wordview e o proprio word possam preparar o arquivo para impressao e
	// ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da
	// estacao , por exemplo C:\WORDTMP
	//cArqBmp := SGA750LOGO()
	
	__copyfile(cPathBmp,cPathEst+cLogo)
	cLogo := cPathEst+cLogo
	//-------------------------------------------------------
	// Variaveis utilizadas para parametros                        
	// MV_PAR01     Tipo de Impressao (Em Disco, Via Spool)         
	// MV_PAR02     Arquivo Saida                                   
	//-------------------------------------------------------
	Private cPerg := 'CMB150'
	Private aPerg := {}
	
	If !Pergunte(cPerg,.T.)
		Return .F.
	EndIf
	
	cNUMMTR   := TF0->TF0_NUMMTR
	cArqSaida := ""
	For nX := 1 To Len(cNUMMTR)
		If IsDigit(SubStr(cNUMMTR, nX, 1)) .Or. IsAlpha(SubStr(cNUMMTR, nX, 1))
			cArqSaida += SubStr(cNUMMTR, nX, 1)
		Endif
	Next
	
	//Variaveis utilizadas na integracao com macros do Word
	lImpress	 := MV_PAR01 != 1	//Verifica se a saida sera em Tela ou Impressora
	cArqSaida := If(Empty(MV_PAR02),"MTR_"+cArqSaida,AllTrim(MV_PAR02))
	
	oWord := OLE_CreateLink('tMsOleWord97')//Cria link com o Word
	If lImpress //Impressao via Impressora
		OLE_SetProperty(oWord,oleWdVisible,  .F.)
		OLE_SetProperty(oWord,oleWdPrintBack,.T.)
	Else //Impressao na Tela(Arquivo)	
		OLE_SetProperty(oWord,oleWdVisible,  .F.)
		OLE_SetProperty(oWord,oleWdPrintBack,.F.)
	EndIf
	
	cType := "SGAA750| *.DOT"
	OLE_NewFile(oWord,cPathEst + cArqDot) //Abrindo o arquivo modelo automaticamente
	
	//Seta as variaveis fixas no documento Word 
	dbSelectArea("TF0")
	/*MTR*/
	OLE_SetDocumentVar(oWord,"cCodigo",TF0->TF0_NUMMTR)
	OLE_SetDocumentVar(oWord,"cCodRes",+AllTrim(TF0->TF0_CODRES)+" - "+NGSEEK("SB1",TF0->TF0_CODRES,1,"B1_DESC"))
	OLE_SetDocumentVar(oWord,"cNumRes",TF0->TF0_CODRES)
	cQuantid := Transform(TF0->TF0_PESOBA,"@E 999,999.99")
	If TF0->TF0_UNIBAL = "1"
		cQuantid += " T"
	ElseIf TF0->TF0_UNIBAL = "2"
		cQuantid += " Kg"
	ElseIf TF0->TF0_UNIBAL = "3"
		cQuantid += " M³"
	EndIf
	OLE_SetDocumentVar(oWord,"cQntdRes",cQuantid)
	
	/*GERADOR*/
	OLE_SetDocumentVar(oWord,"cEmpGerador",NGSEEKSM0(TF0->TF0_EMPGER+TF0->TF0_FILGER,{"M0_NOMECOM"})[1])
	OLE_SetDocumentVar(oWord,"cEndGerador",NGSEEKSM0(TF0->TF0_EMPGER+TF0->TF0_FILGER,{"M0_ENDCOB"})[1])
	OLE_SetDocumentVar(oWord,"cCidGerador",NGSEEKSM0(TF0->TF0_EMPGER+TF0->TF0_FILGER,{"M0_CIDCOB"})[1])
	OLE_SetDocumentVar(oWord,"cUFGerador",NGSEEKSM0(TF0->TF0_EMPGER+TF0->TF0_FILGER,{"M0_ESTCOB"})[1])
	OLE_SetDocumentVar(oWord,"cTelGerador",NGSEEKSM0(TF0->TF0_EMPGER+TF0->TF0_FILGER,{"M0_TEL"})[1])
	OLE_SetDocumentVar(oWord,"cLicGerador",TF0->TF0_LICGER)
	OLE_SetDocumentVar(oWord,"cRespGerador",NGSEEK("QAA",TF0->TF0_RESPEX,1,"QAA_NOME"))
	OLE_SetDocumentVar(oWord,"cCargGerador",NGSEEK("QAC",NGSEEK("QAA",TF0->TF0_RESPEX,1,"QAA_CODFUN"),1,"QAC_DESC"))
	OLE_SetDocumentVar(oWord,"cAssGerador",NGSEEK("QAA",TF0->TF0_RESPEX,1,"QAA_NOME"))
	//OLE_SetDocumentVar(oWord,"cClasse",TF0->TF0_ENTCLA+" "+TF0->TF0_NUMENT)
	OLE_SetDocumentVar(oWord,"cClasse","")
	OLE_SetDocumentVar(oWord,"cDtGerador","____/____/____")
	
	/*TRANSPORTADOR*/
	OLE_SetDocumentVar(oWord,"cEmpTrans",NGSEEK("SA4",TF0->TF0_CDTRAN,1,"A4_NOME"))
	OLE_SetDocumentVar(oWord,"cEndTrans",NGSEEK("SA4",TF0->TF0_CDTRAN,1,"A4_END"))
	OLE_SetDocumentVar(oWord,"cCidTrans",NGSEEK("SA4",TF0->TF0_CDTRAN,1,"A4_MUN"))
	OLE_SetDocumentVar(oWord,"cUFTrans",NGSEEK("SA4",TF0->TF0_CDTRAN,1,"A4_EST"))
	OLE_SetDocumentVar(oWord,"cTelTrans",NGSEEK("SA4",TF0->TF0_CDTRAN,1,"A4_TEL"))
	OLE_SetDocumentVar(oWord,"cLicTrans",NGSEEK("SA4",TF0->TF0_CDTRAN,1,"A4_CODLAM"))
	OLE_SetDocumentVar(oWord,"cRespTrans",TF0->TF0_RESPTR)
	OLE_SetDocumentVar(oWord,"cMotTrans",NGSEEK("DA4",TF0->TF0_CODMOT,1,"DA4->DA4_NOME"))
   
	dbSelectArea("TF4")
	dbSetOrder(1)
	dbSeek(xFilial("TF4")+TF0->TF0_CODCOM)
	cCertif := cPlaca := ""
	While !Eof() .And. xFilial("TF4") == TF4->TF4_FILIAL .And. TF4->TF4_CODCOM = TF0->TF0_CODCOM
		cTipVei := NGRETSX3BOX("TF4_TIPVEI",TF4->TF4_TIPVEI)
		cCRLV := ""
		If TF4->TF4_TIPVEI == "1" //Caminhao
			dbSelectArea("TEL")
			dbSetOrder(1)
			If dbSeek(xFilial("TEL")+TF4->TF4_PLACA)
				cCRLV := TEL->TEL_CRLV
			EndIf
		ElseIf TF4->TF4_TIPVEI == "2" //Cavalo
			dbSelectArea("TFD")
			dbSetOrder(1)
			If dbSeek(xFilial("TFD")+TF4->TF4_PLACA)
				cCRLV := TFD->TFD_CRLV
			EndIf
		ElseIf TF4->TF4_TIPVEI == "3" //Carreta
			dbSelectArea("TFE")
			dbSetOrder(1)
			If dbSeek(xFilial("TFE")+TF4->TF4_PLACA)
				cCRLV := TFE->TFE_CRLV
			EndIf		
		EndIf
		cPlaca  += TF4->TF4_PLACA + " - " + cTipVei + "@"
		cCertif += cCRLV + " - " + cTipVei + "@"
		
		dbSelectArea("TF4")
		dbSkip()
	EndDo
	SGA750TEXT(Substr(cPlaca,1,Len(cPlaca)-1),2,5,4,3)
	SGA750TEXT(Substr(cCertif,1,Len(cCertif)-1),2,6,4,3)
	
	OLE_SetDocumentVar(oWord,"cAssTrans",NGSEEK("DA4",TF0->TF0_CODMOT,1,"DA4->DA4_NOME"))
	OLE_SetDocumentVar(oWord,"cDtTransp","____/____/____")
	
	If TF0->TF0_TPRECE == "2"
		cTabela := "1"
	Else
		cTabela := "2"
	Endif
	/*RECEPTOR*/
	OLE_SetDocumentVar(oWord,"cEmpRecep",NGSEEK("SA"+cTabela,TF0->TF0_FORREC+TF0->TF0_LOJREC,1,"A"+cTabela+"_NOME"))
	OLE_SetDocumentVar(oWord,"cEndRecep",NGSEEK("SA"+cTabela,TF0->TF0_FORREC+TF0->TF0_LOJREC,1,"A"+cTabela+"_END"))
	OLE_SetDocumentVar(oWord,"cCidRecep",NGSEEK("SA"+cTabela,TF0->TF0_FORREC+TF0->TF0_LOJREC,1,"A"+cTabela+"_MUN"))
	OLE_SetDocumentVar(oWord,"cUFRecep",NGSEEK("SA"+cTabela,TF0->TF0_FORREC+TF0->TF0_LOJREC,1,"A"+cTabela+"_EST"))
	OLE_SetDocumentVar(oWord,"cTelRecep",NGSEEK("SA"+cTabela,TF0->TF0_FORREC+TF0->TF0_LOJREC,1,"A"+cTabela+"_TEL"))
	OLE_SetDocumentVar(oWord,"cLicRecep",NGSEEK("TB5",TF0->TF0_TPRECE+TF0->TF0_FORREC+TF0->TF0_LOJREC,1,"TB5_CODLAM"))
	OLE_SetDocumentVar(oWord,"cRespRecep",TF0->TF0_RESPRE)
	OLE_SetDocumentVar(oWord,"cCargRecep",TF0->TF0_CARGRR)
	OLE_SetDocumentVar(oWord,"cAssRecep",TF0->TF0_RESPRE)
	OLE_SetDocumentVar(oWord,"cDtReceptor","____/____/____")
	
	
	//Acondicionamento
	aAcond := SGARETACOND()
	cTexto1 := ""
	cTexto2 := ""
	For nX := 1 To Len(aAcond)
		cTexto1 := "(X) " + AllTrim(NGSEEK("TB6",aAcond[nX],1,"TB6->TB6_DESCRI"))
		SGA750TEXT(cTexto1,2,6,1,1)
	Next nX
	
	//SGA750TEXT(cTexto2,2,6,2,1)
	
	//Estado Fisico
	NGDBAREAORDE("SX3",02)
	dbSeek("TAX_ESTADO")
	#IFDEF SPANISH
		cCombo := SX3->X3_CBOXSPA
	#ELSE
		#IFDEF ENGLISH
			cCombo := SX3->X3_CBOXENG
		#ELSE
			cCombo := SX3->X3_CBOX
		#ENDIF
	#ENDIF
	cEstado := NGSEEK("TAX",TF0->TF0_CODRES,1,"TAX_ESTADO")
	aVet := RetSx3Box(cCombo,0,0,1,'1')
	cTexto1 := ""
	For nCont := 1 To Len(aVet)-1
		cTexto1 += If(cEstado == aVet[nCont,2],"(X) ","( ) ")+aVet[nCont,3] + " " //If(nCont >= Len(aVet)-1,"","@")
	Next nCont
	//SGA750TEXT(cTexto1,1,4,1,1)
	OLE_SetDocumentVar(oWord,"cEstFisico",cTexto1)
	
	//Origem
	aVet := SGAA750Info("TF0_ORIGEM")
	cTexto1 := ""
	cTexto2 := ""
	For nCont := 1 To Len(aVet)
		If nCont % 2 > 0 .And. Len(aVet[nCont,2]) < 12
			cTexto1 += If(TF0->TF0_ORIGEM	== aVet[nCont,1],"(X) ","( ) ")+aVet[nCont,2] + If(nCont >= Len(aVet),"","@")
		Else
			cTexto2 += If(TF0->TF0_ORIGEM	== aVet[nCont,1],"(X) ","( ) ")+aVet[nCont,2] + If(nCont >= Len(aVet),"","@")
		EndIf	
	Next nCont
	SGA750TEXT(cTexto1,2,3,3,1)
	SGA750TEXT(cTexto2,2,3,4,1)
	
	//Procedencia
	aVet := SGAA750Info("TF0_PROCED")
	cTexto1 := ""
	cTexto2 := ""
	For nCont := 1 To Len(aVet)
		If nCont % 2 > 0
			cTexto1 += If(TF0->TF0_PROCED == aVet[nCont,1],"(X) ","( ) ")+aVet[nCont,2] + If(nCont >= Len(aVet)-1,"","@")
		Else
			cTexto2 += If(TF0->TF0_PROCED == aVet[nCont,1],"(X) ","( ) ")+aVet[nCont,2] + If(nCont >= Len(aVet)-1,"","@")
		EndIf
	Next nCont
	SGA750TEXT(cTexto1,2,6,2,1)
	SGA750TEXT(cTexto2,2,6,3,1)
	
	//Tratamento/Disposicao
	aVet := SGAA750Info("TF0_CODTRA")
	cTexto1 := ""
	cTexto2 := ""
	For nCont := 1 To Len(aVet)
		If nCont % 2 > 0
			cTexto1 += If(TF0->TF0_CODTRA == aVet[nCont,1],"(X) ","( ) ")+aVet[nCont,2] + If(nCont >= Len(aVet)-1,"","@")
		Else
			cTexto2 += If(TF0->TF0_CODTRA == aVet[nCont,1],"(X) ","( ) ")+aVet[nCont,2] + If(nCont >= Len(aVet)-1,"","@")
		EndIf
	Next nCont
	SGA750TEXT(cTexto1,2,6,4,1)
	SGA750TEXT(cTexto2,2,6,5,1)
	
	If File(cLogo)
		//Insere o Logo da Empresa no cabecalho
		OLE_SetDocumentVar(oWord,"cVar",cLogo)
		OLE_ExecuteMacro(oWord,"Insere_Logo")
		OLE_SetDocumentVar(oWord,"cVar","")
	EndIf

	OLE_ExecuteMacro(oWord,"Atualiza") //Executa a macro que atualiza os campos do documento
	OLE_ExecuteMacro(oWord,"Begin_Text") //Posiciona o cursor no inicio do documento
	
	cRootPath := GetPvProfString( GetEnvServer(), "RootPath", "ERROR", GetADV97() )
	cRootPath := IF( RIGHT(cRootPath,1) == cBarraSrv,SubStr(cRootPath,1,Len(cRootPath)-1), cRootPath)		
	
	If lImpress //Impressao via Impressora
		OLE_SetProperty( oWord, '208', .F. )
		OLE_PrintFile( oWord, "ALL",,, 1 )
	Else //Impressao na Tela(Arquivo)
		OLE_ExecuteMacro(oWord,"Maximiza_Tela")
		OLE_SetProperty(oWord,oleWdVisible,.t.)
		
		If DIRR570(cRootPath+cBarraSrv+"SPOOL"+cBarraSrv)
			OLE_SaveAsFile(oWord,cRootPath+cBarraSrv+"SPOOL"+cBarraSrv+cArqSaida,,,.f.,oleWdFormatDocument)
		Else
			OLE_SaveAsFile(oWord,cPathEst+cArqSaida,,,.f.,oleWdFormatDocument)
		Endif
		MsgInfo(STR0056) //"Alterne para o programa do Ms-Word para visualizar o documento ou clique no botao para fechar."
	EndIF
	OLE_CloseLink(oWord) //Fecha o documento
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGARETACOND()
Executa Macro para impressao do Texto no Doc 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  aAcond
/*/
//---------------------------------------------------------------------
Static Function SGARETACOND()

	Local aAcond := {}
	
	dbSelectArea("TF3")
	dbSetOrder(1)
	dbSeek(xFilial("TF3")+TF0->TF0_CODCOM)
	While !Eof() .And. xFilial("TF3")+TF0->TF0_CODCOM == TF3->TF3_FILIAL+TF3->TF3_CODCOM
		dbSelectArea("TF8")
		dbSetOrder(1)
		dbSeek(xFilial("TF8")+TF3->TF3_CODFMR)
		While !Eof() .And. xFilial("TF8")+TF3->TF3_CODFMR == TF8->TF8_FILIAL+TF8->TF8_CODFMR
			If aSCAN(aAcond,{|x| x == TF8->TF8_ACONDI}) == 0
				aAdd(aAcond,TF8->TF8_ACONDI)
			EndIf
			dbSelectArea("TF8")
			dbSkip()
		EndDo
		
		dbSelectArea("TF3")
		dbSkip()		
	EndDo
	
Return aAcond
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750TEXT()
Executa Macro para impressao do Texto no Doc  
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  aAcond
/*/
//---------------------------------------------------------------------
Static Function SGA750TEXT(cTexto,nHV,nLin,nCol,nTBL)

	Local nCont, cLIN, cCOL, cTBL, cVar
	
	For nCont := 0 To 3
		cLIN := AllTrim(STR(nLin))
		cCOL := AllTrim(STR(nCol))
		cTBL := AllTrim(STR(nTBL+(nCont*4)))
		cVar := cTexto+"#"+cLIN+"#"+cCOL+"#"+cTBL
		OLE_SetDocumentVar(oWord,"cVar",cVar)
		If nHV == 1
			OLE_ExecuteMacro(oWord,"Cria_TextoH")
		ElseIf nHV == 2
			OLE_ExecuteMacro(oWord,"Cria_TextoV")
		EndIf
	Next nCont

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Parametros do array a Rotina:                               
							1. Nome a aparecer no cabecalho                           
							2. Nome da Rotina associada                                
							3. Reservado                                               
							4. Tipo de Transa‡„o a ser efetuada:                       
							1 - Pesquisa e Posiciona em um Banco de Dados           
							2 - Simplesmente Mostra os Campos                      
							3 - Inclui registros no Bancos de Dados                 
							4 - Altera o registro corrente                         
							5 - Remove o registro corrente do Banco de Dados      
							5. Nivel de acesso                                         
							6. Habilita Menu Funcional 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  aRotina
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina :=	{  		{ "Pesquisar"	, "AxPesqui" 	, 0 , 1	 },;
								{ "Visualizar"	, "SGAA750IN" 	, 0 , 2	 },;
								{ "Incluir"		, "SGAA750IN" 	, 0 , 3	 },;
								{ "Alterar"		, "SGAA750IN" 	, 0 , 4	 },;
								{ "Excluir"		, "SGAA750IN" 	, 0 , 5,3},;
								{ "Manifesto"  	, "SGAA750CON" 	, 0 , 6	 },;
								{ "Relatório"  	, "SGA750DOT"   , 0 , 7	 },;
								{ "Legenda"    	, "SGAA750LEG"	, 0 , 8	 }}
									
Return aRotina
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750LOGO()
etorna o caminho utilizado pelo sistema para localizar a 
imagem de logotipo da empresa. -Obs: O nome do arquivo de logotipo e': 
LGLR99.BMP, sendo 99 o numero da empresa corrente.   
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  (cLogo)
/*/
//---------------------------------------------------------------------
Static Function SGA750LOGO()

	Local cBARRAS    := If(isSRVunix(),"/","\")
	Local cRootPath  := Alltrim(GetSrvProfString("RootPath",cBARRAS))
	Local cStartPath := AllTrim(GetSrvProfString("StartPath",cBARRAS))
	Private cDirExe  := cRootPath+cStartPath 
	Private cLogo
	cLogo := cStartPath+"LGRL"+SM0->M0_CODIGO+SM0->M0_CODFIL+".BMP" // Empresa+Filial
	If !File(cLogo)
		If File(cStartPath+"LGRL"+SM0->M0_CODIGO+".BMP")	
			cLogo := "LGRL"+SM0->M0_CODIGO+".BMP" // Empresa
		Endif
	Endif

Return (cLogo)
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAExistMTR()

Verifica se o Numero do MTR ja existe 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  lRet
/*/
//---------------------------------------------------------------------
Function SGAExistMTR(cNumMTR,nRecno)

	Local aAreaTF0	 := TF0->(GetArea())
	Local lRet 	   	 := .T.
	
	Default cNumMTR := &(ReadVar())
	Default nRecno  := TF0->(Recno())
	
	dbSelectArea("TF0")
	dbSetOrder(3)
	If dbSeek(xFilial("TF0")+cNumMTR) .And. nRecno <> Recno()
		Help(" ",1, "JAGRAVADO")
		lRet := .F.
	EndIf
	
	RestArea(aAreaTF0)
	
Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} SGATF4WHEN()

Altera Consulta Generica do Veiculo de acordo com o Tipo
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGATF4WHEN()
	Local cTipoVei := gdFieldGet("TF4_TIPVEI")
	
	If Empty(cTipoVei)
		MsgStop(STR0053) //"Informe primeiramente o Tipo de Veículo."
		Return .F.
	EndIf

	If cTipoVei = "1" //Caminhao
		aTrocaF3 := {{"TF4_PLACA","TELTF0"}}
	ElseIf cTipoVei = "2" //Cavalo
		aTrocaF3 := {{"TF4_PLACA","TFDTF0"}}
	ElseIf cTipoVei = "3" //Carreta
		aTrocaF3 := {{"TF4_PLACA","TFETF0"}}
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAVALTF4()

Valida Veiculo de acordo com o Tipo 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  aScanX(aCols,{|aArray,nPos| aArray[nTipoVei]+aArray[nPLACA] == cTipoVei+cPLACA .And. nPos != n}) > 0
/*/
//---------------------------------------------------------------------
Function SGAVALTF4()

	Local cPLACA
	Local cTipoVei := gdFieldGet("TF4_TIPVEI")
	Local cReadVar := ReadVar()
	
	If "TF4_PLACA" $ cReadVar
		If cTipoVei = "1" //Caminhao
			cTable := "TEL"
		ElseIf cTipoVei = "2" //Cavalo
			cTable := "TFD"
		ElseIf cTipoVei = "3" //Carreta
			cTable := "TFE"
		EndIf
	  /*
		If !ExistCpo(cTable,M->TF4_PLACA)
			Return .F.
		EndIf
		       */
		//Verifica se o veiculo ja foi informado
		If JaExistVei(cTipoVei,M->TF4_PLACA)
			Help(" ",1, "JAGRAVADO")
			Return .F.
		EndIf
		
	ElseIf "TF4_TIPVEI" $ cReadVar
		cPLACA := gdFieldGet("TF4_PLACA")
		If !Empty(cPLACA) .And. cTipoVei != M->TF4_TIPVEI
			gdFieldPut("TF4_PLACA",Space(Len(TF4->TF4_PLACA)))
			gdFieldPut("TF4_NOMVEI",Space(30))
		EndIf
	EndIf
Return .T.

Static Function JaExistVei(cTipoVei,cPLACA)
	Local nTipoVei := gdFieldPos("TF4_TIPVEI")
	Local nPLACA   := gdFieldPos("TF4_PLACA")

Return aScanX(aCols,{|aArray,nPos| aArray[nTipoVei]+aArray[nPLACA] == cTipoVei+cPLACA .And. nPos != n}) > 0
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750STAT()

Valida Status do MTR  
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGA750STAT()

	If TF0->TF0_STATUS != "1" .And. M->TF0_STATUS = "1"
		MsgStop(STR0054) //"Operação não permitida, pois já houve inclusão de Pedido de Nota Fiscal."
		Return .F.	
	EndIf
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750MOT()

Valida campo Motorista, de acordo com a Transportadora 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGA750MOT()

	dbSelectArea("DA4")
	dbSetOrder(1)
	If !dbSeek(xFilial("DA4")+M->TF0_CODMOT) .Or. DA4->DA4_STATUS != "1" .Or. DA4->DA4_TRANSP != M->TF0_CDTRAN
		HELP(" ",1,"REGNOIS")
		Return .F.
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAREC750()

Processa gatilhos do campo Receptor 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAREC750()

	Local cCodLao := TB5->TB5_CODLAM

	If SGVALFOR(3,M->TF0_FORREC,"M->TF0_LOJREC",,,M->TF0_TPRECE, .T., cCodLao)
		dbSelectArea("TC4")
		dbSetOrder(1)
		If !dbSeek(xFilial("TC4")+M->TF0_TPRECE+M->TF0_FORREC+M->TF0_LOJREC+cCodLao+M->TF0_CODRES)
			MsgStop(STR0055,STR0005) //"O Receptor não tem licenciamento para este resíduo."
			Return .F.
		Endif
		If M->TF0_TPRECE == "2"
			M->TF0_LICREC := cCodLao
			dbSelectArea("SA1")
			dbSetOrder(1)
			If dbSeek(xFilial("SA1")+TB5->TB5_FORNEC+TB5->TB5_LOJA)
				M->TF0_NOMREC := SA1->A1_NOME
				M->TF0_CIDREC := SA1->A1_MUN
				M->TF0_ENDREC := SA1->A1_END
				M->TF0_ESTREC := SA1->A1_EST
				M->TF0_TELREC := SA1->A1_TEL
			Endif
		Else
			M->TF0_LICREC := cCodLao
			dbSelectArea("SA2")
			dbSetOrder(1)
			If dbSeek(xFilial("SA2")+TB5->TB5_FORNEC+TB5->TB5_LOJA)
				M->TF0_NOMREC := SA2->A2_NOME
				M->TF0_CIDREC := SA2->A2_MUN
				M->TF0_ENDREC := SA2->A2_END
				M->TF0_ESTREC := SA2->A2_EST
				M->TF0_TELREC := SA2->A2_TEL
			Endif
		Endif
		dbSelectArea("SB1")
		dbSetOrder(1)
		If dbSeek(xFilial("SB1")+M->TF0_CODRES)
			M->TF0_TES		:= SB1->B1_TS
			If M->TF0_TPRECE == "2"
				M->TF0_PREVEN	:= SB1->B1_PRV1
			Else
				M->TF0_PREVEN	:= SB1->B1_CUSTD
			Endif
		Endif
	Else
		Return .F.
	Endif

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750WREC()

WHen do campo TF0_FORREC 
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGA750WREC()
Return SGA280LIMPA("TF0_TPRECE","SA2",aLimpa,,.F.,"TF0_FORREC") .and. TF0->TF0_STATUS == "1"
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAFMRHIST()

Grava histórico na FMR  
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAFMRHIST(cStatus)

	Local i

	dbSelectArea("TF3")
	dbSetOrder(1)
	dbSeek(xFilial("TF3")+M->TF0_CODCOM)
	ProcRegua(TF3->(RecCount()))
	While !eof() .and. TF3->TF3_FILIAL+TF3->TF3_CODCOM == xFilial("TF3")+M->TF0_CODCOM
		IncProc()
		//Campos de Histórico
		dDtHist := dDataBase
		cHora	:= Time()
		cUsHist	:= cUserName
		dbSelectArea("TF5")
		dbSetOrder(1)
		If dbSeek(xFilial("TF5")+TF3->TF3_CODFMR)
			RecLock("TF5",.F.)
			TF5->TF5_STATUS := cStatus
			MsUnlock("TF5")
			dbSelectArea("TF5")
			//Grava Histórico
			dbSelectArea("TF9")
			RecLock("TF9",.T.)
			For i:=1 to FCount()
				If "_FILIAL"$Upper(FieldName(i))
					FieldPut(i, xFilial("TF9"))
				Elseif "_DTALT"$Upper(FieldName(i))
					FieldPut(i, dDtHist)
				Elseif "_HRALT"$Upper(FieldName(i))
					FieldPut(i, cHora)
				Elseif "_USUALT"$Upper(FieldName(i))
					FieldPut(i, cUsHist)					
				Else
					FieldPut(i, &("TF5->TF5"+Substr(FieldName(i),4)))
				Endif
			Next i
			MsUnlock("TF9")
			dbSelectArea("TF8")
			dbSetOrder(1)
			dbSeek(xFilial("TF8")+TF5->TF5_CODFMR)
			While !eof() .and. TF8->TF8_FILIAL+TF8->TF8_CODFMR == xFilial("TF8")+TF5->TF5_CODFMR
				dbSelectArea("TFA")
				RecLock("TFA",.T.)
				For i:=1 to FCount()
					If "_FILIAL"$Upper(FieldName(i))
						FieldPut(i, xFilial("TFA"))
					Elseif "_DTALT"$Upper(FieldName(i))
						FieldPut(i, dDtHist)
					Elseif "_HRALT"$Upper(FieldName(i))
						FieldPut(i, cHora)
					Elseif "_USUALT"$Upper(FieldName(i))
						FieldPut(i, cUsHist)					
					Else
						FieldPut(i, &("TF8->TF8"+Substr(FieldName(i),4)))
					Endif
				Next i				
				MsUnlock("TFA")
				dbSelectArea("TF8")
				dbSkip()
			End
			dbSelectArea("TF6")
			dbSetOrder(1)
			dbSeek(xFilial("TF6")+TF5->TF5_CODFMR)
			While !eof() .and. TF6->TF6_FILIAL+TF6->TF6_CODFMR == xFilial("TF6")+TF5->TF5_CODFMR
				dbSelectArea("TFB")
				RecLock("TFB",.T.)
				For i:=1 to FCount()
					If "_FILIAL"$Upper(FieldName(i))
						FieldPut(i, xFilial("TFB"))
					Elseif "_DTALT"$Upper(FieldName(i))
						FieldPut(i, dDtHist)
					Elseif "_HRALT"$Upper(FieldName(i))
						FieldPut(i, cHora)
					Elseif "_USUALT"$Upper(FieldName(i))
						FieldPut(i, cUsHist)
					Else
						FieldPut(i, &("TF6->TF6"+Substr(FieldName(i),4)))
					Endif
				Next i
				MsUnlock("TFB")
				dbSelectArea("ZA9")
				dbSkip()
			End				
		End
		dbSelectArea("TF3")
		dbSkip()
	End
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750CANC()

Cancela MTR e retorna FMR para armazem e gera novo MTR
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGA750CANC()

	Local aArea := GetArea(),i
	Local aAreaTF3 := GetArea()
	
	dbSelectArea("TF0")
	dbSetOrder(4)
	If dbSeek(xFilial("TF0")+SC5->C5_NUM)
		//Cancela MTR
		RecLock("TF0",.F.)
		TF0->TF0_STATUS := "4"
		MsUnlock("TF0")
		M->TF0_CODCOM := TF0->TF0_CODCOM//Declara variavel para historico
		//Volta FMRs para Armazem
		Processa({ |lEnd| SGAFMRHIST("3") })
		If !IsInCallStack("SGAA750IN")
			dbSelectArea("TF0")
			cCodCom := GETSXENUM("TF0","TF0_CODCOM")
			dbSelectArea("TF3")
			dbSetOrder(1)
			dbSeek(xFilial("TF3")+TF0->TF0_CODCOM)
			While !eof() .and. TF3->TF3_FILIAL+TF3->TF3_CODCOM == xFilial("TF3")+TF0->TF0_CODCOM
				aAreaTF3 := GetArea()
				RegToMemory("TF3",.F.)
				dbSelectArea("TF3")
				RecLock("TF3",.T.)
				For i:=1 to FCount()
					If "_FILIAL"$Upper(FieldName(i))
						FieldPut(i, xFilial("TF3"))
					Elseif "_CODCOM"$Upper(FieldName(i))
						FieldPut(i, cCodCom)
					Else
						FieldPut(i, &("M->"+FieldName(i)))
					Endif
				Next i
				MsUnlock("TF3")
				RestArea(aAreaTF3)
				dbSelectArea("TF3")
				dbSkip()
			End
			dbSelectArea("TF0")
			RegToMemory("TF0",.F.)
			RecLock("TF0",.T.)
			For i:=1 to FCount()
				If "_FILIAL"$Upper(FieldName(i))
					FieldPut(i, xFilial("TF3"))
				Elseif "_CODCOM"$Upper(FieldName(i))
					FieldPut(i, cCodCom)
				Elseif "_NUMMTR"$Upper(FieldName(i))
					FieldPut(i, &("M->"+FieldName(i)))
				Elseif "_NUM"$Upper(FieldName(i))
					FieldPut(i, Space(Len(TF0->TF0_NUM)))
				ElseIf "_STATUS"$Upper(FieldName(i))
					FieldPut(i, "1")
				Else
					FieldPut(i, &("M->"+FieldName(i)))
				Endif	
			Next i
			MsUnlock("TF0")
			ConfirmSX8()
		Endif
	Endif
	RestArea(aArea)
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750OK()

Limpa a Getdados quando incluida uma nova linha     
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGA750OK()

	dbSelectArea("TF4")
	dbGoBottom()
	dbSkip()
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAREL750()
Relacao dos campos virtuais de receptor e destinatario      
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  cRet
/*/
//---------------------------------------------------------------------
Function SGAREL750(cChave,cGatilho,cCond)

	Local cTab := "SA2"
	Local cRet := ""

	If cCond == "2"
		cTab := "SA1"
	Endif
	dbSelectArea(cTab)
	dbSetOrder(1)
	If dbSeek(xFilial(cTab)+cChave)
		Return &(cTab+"->"+Substr(cTab,2,2)+"_"+cGatilho)
	Endif
	
Return cRet
//---------------------------------------------------------------------
/*/{Protheus.doc} SGADEST750()
Valida código de destinação da NF       
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  cRet
/*/
//---------------------------------------------------------------------
Function SGADEST750()

	If M->TF0_TPDEST <> "2"
		If ExistCpo("SA2",M->TF0_FORNNF+M->TF0_LOJANF)
			dbSelectArea("SA2")
			dbSetOrder(1)
			If dbSeek(xFilial("SA2")+M->TF0_FORNNF+M->TF0_LOJANF)
				M->TF0_NOMDES := SA2->A2_NOME
			Endif
		Else
			Return .F.
		Endif                                         
	Else
		If ExistCpo("SA1",M->TF0_FORNNF+M->TF0_LOJANF)
			dbSelectArea("SA1")
			dbSetOrder(1)
			If dbSeek(xFilial("SA1")+M->TF0_FORNNF+M->TF0_LOJANF)
				M->TF0_NOMDES := SA1->A1_NOME
			Endif
		Endif
	Endif
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAVLTP750()
Troca F3 do Destino da NF        
   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGAVLTP750()

	Local nPos,i

	nPos := aScan(oEnchoice:aGets,{|x| "TF0_FORNNF" $ Trim(Upper(x))  })
	
	If nPos > 0
		If M->TF0_TPDEST == "2"
			oEnchoice:aEntryCtrls[nPos]:cF3 := "SA1"
		Else
			oEnchoice:aEntryCtrls[nPos]:cF3 := "FOR"
		Endif
		For i:=1 to Len(aLimpaNF)
			//Limpa Variaveis
			If ValType(&("M->"+aLimpaNF[i][1])) == "C"
				&("M->"+aLimpaNF[i][1]) := Space(Len(&("M->"+aLimpaNF[i][1])))
			ElseIf ValType(&("M->"+aLimpaNF[i][1])) == "N"
				&("M->"+aLimpaNF[i][1]) := 0
			Endif
		Next i
	Endif
	
	//Atualiza a tela
	lRefresh := .T.

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} SGA750VAL()
Validacao dos campos 

@author  Roger Rodrigues
@since   14/01/11
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Function SGA750VAL()

	If M->TF0_TPRECE <> "2"
		If ExistCpo("SA2",M->TF0_FORREC)
			dbSelectArea("SA2")
			dbSetOrder(1)
			If dbSeek(xFilial("SA2")+M->TF0_FORREC)
				M->TF0_LOJREC := SA2->A2_LOJA
				M->TF0_NOMREC := SA2->A2_NOME
				M->TF0_ENDREC := SA2->A2_END
				M->TF0_CIDREC := SA2->A2_MUN
				M->TF0_ESTREC := SA2->A2_EST
				M->TF0_TELREC := SA2->A2_TEL
			Endif
		Else
			Return .F.
		Endif                                         
	Else
		If ExistCpo("SA1",M->TF0_FORREC)
			dbSelectArea("SA1")
			dbSetOrder(1)
			If dbSeek(xFilial("SA1")+M->TF0_FORREC+M->TF0_LOJREC)
				M->TF0_NOMREC := SA1->A1_NOME
				M->TF0_ENDREC := SA1->A1_END
				M->TF0_CIDREC := SA1->A1_MUN
				M->TF0_ESTREC := SA1->A1_EST
				M->TF0_TELREC := SA1->A1_TEL
			Endif
		Endif
	EndIf
		
Return .T.
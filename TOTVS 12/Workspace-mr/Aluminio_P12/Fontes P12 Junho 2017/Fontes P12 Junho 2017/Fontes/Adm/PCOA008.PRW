#INCLUDE "PCOA008.ch"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPCOA008   บAutor  ณJair Ribeiro        บ Data ณ  11/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cadastro de Unidade Orcamentaria                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPCO                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PCOA008()

	If AliasInDic("AMF") .And. AliasInDic("AMY") .And. AliasInDic("AMP")
		Private aRotina := MenuDef()
									
		DbSelectArea("AMF")
		AMF->(DbSetOrder(1))
		mBrowse( 6,1,22,75,"AMF")
	Else
		Help("   ",1,"NOPCOA008",,STR0012+CRLF+STR0013,3,0) // "As tabelas AMF, AMY e AMP nao estao no dicionario." ### "Para acessar essa funcionalidade, execute o compatibilizador U_UPDPCO."
	EndIF
	
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPcoCadUOrcบAutor  ณJair Ribeiro        บ Data ณ  11/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cadastro de Unidade Orcamentaria                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPCO                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PcoCadUOrc(cAlias,nReg,nOpc)
	Local nlI 			:= 0
 	Local alDms  		:= FWGetDialogSize(oMainWnd)
	Local lRet			:= .T.

   	Private oDlg		:= Nil
    Private oMsGet		:= Nil
	Private aTela[0][0]
	Private aGets[0]

	If !PCOA008Usr()
		Aviso(STR0006,STR0007,{STR0008}) //"Aten็ใo"###"Usuแrio sem acesso para manuten็ใo do cadastro de Unidade Or็amentแria"###"OK"
	Else
	    
		If nOpc == 5 // Excluir
		
			AMY->(DbSetOrder(5)) // AMY_FILIAL+AMY_CODUNI
			If AMY->(DbSeek(xFilial("AMY")+AMF->AMF_CODIGO))
				Aviso(STR0006,STR0011,{STR0008}) 		//"Aten็ใo"###"Unidade nใo pode ser excluํda! Unidade vinculada a projeto Orcamentario"###"OK"
				lRet := .F.
			EndIf
						
			AMP->(DbSetOrder(5)) // AMP_FILIAL+AMP_CODUNI
			If AMP->(DbSeek(xFilial("AMP")+AMF->AMF_CODIGO))
				Aviso(STR0006,STR0010,{STR0008})	//"Aten็ใo"###"Unidade nใo pode ser excluํda! Unidade vinculada a projeto do Planejamento"###"OK"
				lRet := .F.
			EndIf

		EndIf
		
		If lRet
			oDlg := MSDialog():New(alDms[1],alDms[2],alDms[3],alDms[4],STR0009,,,,,,,,,.T.) //"Unidades Orcamentarias"
			
				RegToMemory("AMF",.T.)
				If nOpc != 3
				    For nlI := 1 To FCount()
	   			       	M->&(FieldName(nlI)) := &("AMF->"+(FieldName(nlI)))
					Next nlI
				EndIf
				
				oMsGet :=	Msmget():New("AMF",0,nOpc,,,,,{015,003,365,362},,,oDlg,,.T.,,,.T.)
				
				oMsGet:oBox:Align := CONTROL_ALIGN_ALLCLIENT
				
			oDlg:Activate(,,,.T.,,,EnchoiceBar(oDlg,{|| Eval({|| Iif(Obrigatorio(aGets,aTela),(PcoGrvUn(nOpc),oDlg:End()),.F.)})},{||oDlg:End()})) //EnchoiceBar(oDlg,{|| PcoGrvUn(nOpc),oDlg:End()},{||oDlg:End()}))
		EndIf
	EndIf
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |PcoGrvUn  บAutor  ณMicrosiga           บ Data ณ  11/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a manipulacao no banco                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPCO                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PcoGrvUn(nOpc)
	Local aCampos	:= {}
	Local aValCpo	:= {}
	Local nlI		:= 0
	Local AreaAMY	:= AMY->(GetArea())
	Local AreaAMP	:= AMP->(GetArea())

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("AMF"))
	While SX3->(!EOF() .AND. X3_ARQUIVO == "AMF" )
		IF X3Uso(SX3->X3_USADO)
			aAdd(aCampos,SX3->X3_CAMPO)
		Endif
		SX3->(DbSkip())
	Enddo
	SX3->(DbCloseArea())
	
	If nOpc == 3 .or. nOpc == 4 .and. Obrigatorio(aGets,aTela)
		For nlI:=1 to Len(aCampos)
			Aadd(aValCpo,M->&(aCampos[nlI]))
	   	Next nlI
		If nOpc == 3
			If RecLock("AMF",.T.)
				AMF->AMF_FILIAL	:= xFilial("AMF")
				For nlI:=1 to Len(aCampos)
					FieldPut(FieldPos(aCampos[nlI]),aValCpo[nlI])	
				Next
				AMF->(MsUnlock())
			EndIf		
		Else
			AMF->(DbSetOrder(1)	)
			If AMF->(DbSeek(xFilial("AMF")+M->AMF_CODIGO))
				If RecLock("AMF",.F.)
					AMF->AMF_FILIAL	:= xFilial("AMF")
					For nlI:=1 to Len(aCampos)
						FieldPut(FieldPos(aCampos[nlI]),aValCpo[nlI])	
					Next
					AMF->(MsUnlock())
				EndIf
			EndIf	
		EndIf
	ElseIf nOpc == 5	
		If RecLock("AMF",.F.,.T.)
			AMF->(DbDelete())
			AMF->(MsUnLock())
		EndIf
	EndIf
	RestArea(AreaAMY)	
	RestArea(AreaAMP)	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPCOA008UsrบAutor  ณJair Ribeiro        บ Data ณ  11/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica os usuarios que tem acesso para efetuar alteracoesบฑฑ
ฑฑบ          ณ referentes a unidade                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPCO		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PCOA008Usr()
	Local lRet	:= .F.
	Local aUser	:= Separa(SuperGetMv("MV_PCOUNI",,"000000;000001"),";")	
	If aScan(aUser,{|x| Alltrim(x) == RetCodUsr()}) != 0
		lRet := .T.
	EndIf
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDef  บAutor  ณ Pedro Pereira Lima บ Data ณ  09/28/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()
Local aRotina := {{STR0001	,"AxPesqui"		,0,1},; //"Pesquisar"
	    	        	{STR0002	,"PcoCadUOrc"	,0,2},; //"Visualizar"
	        	     	{STR0003	,"PcoCadUOrc"	,0,3},; //"Incluir"
		           	{STR0004	,"PcoCadUOrc"	,0,4},; //"Alterar"
	    	         {STR0005	,"PcoCadUOrc"	,0,5}}  //"Excluir"
	    	         		
Return aRotina
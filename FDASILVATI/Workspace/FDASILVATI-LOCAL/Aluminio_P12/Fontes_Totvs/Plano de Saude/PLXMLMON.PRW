#INCLUDE "TOTVS.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "PLSMGER.CH"  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Versao TISS       												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE TISVERS GetNewPar("MV_TISSMON","3.02.01") 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define de pastas	  													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static cDirRaiz	  := PLSMUDSIS( GetNewPar("MV_TISSDIR","\TISS\") )
Static cDirEnv 	  := PLSMUDSIS( cDirRaiz+"Monitoramento\Envio\" )
Static cDirRet    := PLSMUDSIS( cDirRaiz+"Monitoramento\Retorno\" ) 
Static cDirErr    := PLSMUDSIS( cDirRaiz+"Monitoramento\Erro\" )
Static cDirSchema := PLSMUDSIS( cDirRaiz+"schemas\" )
Static cTISSMoni  := "tissMonitoramentoV"+StrTran(TISVERS,".","_")+".XSD" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |PLXMLMON  ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gerencia Rotina XML de Monitoramento			              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLXMLMON()
LOCAL nOpca		:= 0
LOCAL nI 		:= 1
LOCAL nJ 		:= 1
LOCAL lRet		:= .f.
LOCAL oDlg		:= nil
LOCAL oDlgReg	:= nil
LOCAL aButtons	:= {}
LOCAL aSize 	:= {}
LOCAL aObjects 	:= {}
LOCAL aInfo		:= {}
LOCAL aPosObj	:= {}
LOCAL bOK      	:= {|| nOpca := 1, oDlg:End() }
LOCAL bCancel  	:= {|| nOpca := 2, oDlg:End() }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ PRIVATE static esta com problema
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PRIVATE _lEnd		:= .f.
PRIVATE _oProcess	:= nil
PRIVATE _oBrwBZ3	:= nil
PRIVATE _aColsBZ3	:= {}
PRIVATE bBotao01	:= {|| PLSATMON(),PLSCOLMO(),eval(_oBrwBZ3:oBrowse:bChange)}
PRIVATE bBotao02	:= {|| lRet := PLSEXCMO()	,IIf(lRet,PLSCOLMO(),nil),eval(_oBrwBZ3:oBrowse:bChange)} 
PRIVATE bBotao03	:= {|| PLRETMON(),PLSCOLMO(),eval(_oBrwBZ3:oBrowse:bChange)}
PRIVATE _aHeaderBZ3 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Parametros de tela
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aSize := MsAdvSize(.T.,.F.,400)
aAdd( aObjects, { 090, 080, .T., .T. } )
aInfo	:= { aSize[1], aSize[2], aSize[3], aSize[4], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects, .T. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Botoes da tela
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aadd(aButtons,{"Gerar XML"			, bBotao01        ,"Gerar XML"    })
aadd(aButtons,{"Retorno XML"		, bBotao03		  ,"Retorno XML"  })
aadd(aButtons,{"Visualiza XML"		,{|| PLSBZ3CONH()},"Visualiza XML"})
aadd(aButtons,{"Imprime Retorno"	,{||	nPos := aScan(_oBrwBZ3:aHeader,{|x|AllTrim(x[2])=="BZ3_NOMARQ"} ),;
                                            iif(nPos > 0 .and. !Empty(_oBrwBZ3:aCols[_oBrwBZ3:nAt,nPos]) , nRec := _oBrwBZ3:aCols[ _oBrwBZ3:nAt, Len(_aHeaderBZ3)] , nRec := 0 ),;
											iif(nRec > 0,BZ3->(DbGoTo(nRec)),0) ,;
											iif(nRec >0, PLSREMON(),0)  },"Imprime Retorno"  })
aadd(aButtons,{"Excluir"			, bBotao02		  ,"Excluir"      })
aadd(aButtons,{"Legenda"			,{|| PLSXMLEG()  },"Legenda"	  })


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Montando dados do para arquivo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
dbSelectArea('BZ3')
BZ3->(dbClearFilter())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta aheader
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ 
If BZ3->(FieldPos("BZ3_TIPARQ")) > 0
	Store Header "BZ3" TO _aHeaderBZ3 For ( allTrim(SX3->X3_CAMPO) $ "BZ3_IMG,BZ3_STATUS,BZ3_TIPARQ,BZ3_NOMARQ,BZ3_SEQUEN,BZ3_CODINT,BZ3_PROCRE,BZ3_NUMCRI,'BZ3_DATAMV',BZ3_CODUSR" )
	aSeque:= {'BZ3_IMG','BZ3_STATUS','BZ3_TIPARQ','BZ3_NOMARQ','BZ3_SEQUEN','BZ3_CODINT','BZ3_PROCRE','BZ3_NUMCRI','BZ3_DATAMV','BZ3_CODUSR'}
Else
	Store Header "BZ3" TO _aHeaderBZ3 For ( allTrim(SX3->X3_CAMPO) $ "BZ3_IMG,BZ3_STATUS,BZ3_NOMARQ,BZ3_SEQUEN,BZ3_CODINT,BZ3_PROCRE,BZ3_NUMCRI,'BZ3_DATAMV',BZ3_CODUSR" )
	aSeque:= {'BZ3_IMG','BZ3_STATUS','BZ3_NOMARQ','BZ3_SEQUEN','BZ3_CODINT','BZ3_PROCRE','BZ3_NUMCRI','BZ3_DATAMV','BZ3_CODUSR'}
Endif
aNewHead := {}
For nI :=1 To Len(aSeque)
	If (nJ := aScan(_aHeaderBZ3,{|x| aSeque[nI] $ x[2]})) > 0
	      aadd(aNewHead,_aHeaderBZ3[nJ])
	Endif
Next
//Adiciona Recno
aadd(aNewHead, {"Recno", "BZ3_NOMARQ", "",10,4,"","€€€€€€€€€€€€€€ ","N",NIL,""})

_aHeaderBZ3 := aClone(aNewHead)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta acols
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
processa( {|| PLSCOLMO() })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Montando tela
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
DEFINE MSDIALOG oDlg TITLE "Monitoramento - Arquivos enviados a ANS" FROM aSize[7],0 TO aSize[6],aSize[5] of oMainWnd PIXEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Montando tela - da grid
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oPanel		 := tPanel():New(0,0,,oDlg,,,,,,0,0)
oPanel:align := CONTROL_ALIGN_ALLCLIENT

DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-010 BOLD
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ MarkBrowse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
_oBrwBZ3 := msNewGetDados():New(aPosObj[1,1]+13, aPosObj[1,2], aPosObj[1,3]-2, aPosObj[1,4],0, /*"LinOk"*/, /*"TudOk"*/,,,,4096,,,,oPanel,_aHeaderBZ3, _aColsBZ3)
_oBrwBZ3:bChange := {||_oBrwBZ3:Refresh()}
_oBrwBZ3:nAt := {|| _oBrwBZ3:nAt,oDlg:Refresh() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ativa tela
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,aButtons) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

return(nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCOLMO  ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processa acols											  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSCOLMO()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ processa
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
processa( {|| PLSACOLS() }, "Monitoramento", "Selecionando Arquivos...", .t.) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSACOLS  ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza acols											  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSACOLS()
LOCAL nX 		:= 0
LOCAL nI		:= 0
LOCAL nPosSeq 	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ selecionando registros
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BZ3->( dbGoTop() )
BZ3->( dbSetorder(1) )

_aColsBZ3 := {}

cQuery := ""
    lQuery := .T.
    IIF(Select("QRYBZ3")>0,QRYBZ3->(DbCloseArea()),Nil)
    cAliasBZ3 := "QRYBZ3"
                                                  
    cQuery := "SELECT * "
    cQuery += " FROM "
    cQuery += RetSqlName("BZ3")+ " BZ3 "
    cQuery += " WHERE "

  	cQuery += "BZ3_FILIAL = '"+xFilial("BZ3")+"' AND "
cQuery += "BZ3_CODINT = '"+PLSINTPAD() +"' AND "
    cQuery += "BZ3.D_E_L_E_T_ = ' ' "
    cQuery += "ORDER BY BZ3_NOMARQ DESC"

    PlsQuery(cQuery,cAliasBZ3)
//nPosSequen := aScan(_aHeaderBZ3,{|x|AllTrim(x[2]) $ "BZ3_SEQUEN"} )
//nPosNomArq := aScan(_aHeaderBZ3,{|x|AllTrim(x[2]) $ "BZ3_NOMARQ"} )
i:=0
_aHeaderBZ3[Len(_aHeaderBZ3), 2] := "R_E_C_N_O_" // atualiza titulo do campo para nao validar o SX3
While !(cAliasBZ3)->(Eof())
	i++
	BZ3->(MsGoto((cAliasBZ3)->R_E_C_N_O_))
	/*If  Len(_aColsBZ3) > 0 //.and. lOnlyAdd
		If aScan(_aColsBZ3,{|x|AllTrim(x[nPosSequen])==Alltrim(BZ3->BZ3_SEQUEN) .and. } )  > 0  // Verifica se o registro selecionado pra ser submetido nao esta no grid ja
			dbSelectArea(cAliasBZ3)
			dbSkip()
			Loop
		EndIf
	EndIf*/
	Aadd(_aColsBZ3,Array(Len(_aHeaderBZ3)+1))

	For nX := 1 To Len(_aHeaderBZ3)
		If ( _aHeaderBZ3[nX,10] !=  "V" )
			_aColsBZ3[Len(_aColsBZ3)][nX] := (cAliasBZ3)->(FieldGet(FieldPos(_aHeaderBZ3[nX,2])))
		Elseif Alltrim(_aHeaderBZ3[nX,2]) == "BZ3_IMG"
			_aColsBZ3[Len(_aColsBZ3)][nX] := PLSACOR()
		Else
			_aColsBZ3[Len(_aColsBZ3)][nX] := CriaVar(_aHeaderBZ3[nX,2],.T.)
		EndIf
	Next nX
	_aColsBZ3[Len(_aColsBZ3)][Len(_aHeaderBZ3)+1] := .F.

	dbSelectArea(cAliasBZ3)
	dbSkip()

EndDo

If Empty(_aColsBZ3)
    nPosSequen := aScan(_aHeaderBZ3,{|x|AllTrim(x[2])=="R_E_C_N_O_"} )
    i:=0
    _aHeaderBZ3[Len(_aHeaderBZ3), 2] := "BZ3_STATUS" // atualiza titulo do campo para nao validar o SX3

	BZ3->(MsGoto(0))
	Store COLS Blank "BZ3" TO _aColsBZ3 FROM _aHeaderBZ3

    nPosSequen := aScan(_aHeaderBZ3,{|x|AllTrim(x[2])=="BZ3_STATUS"} )
    i:=0
    _aHeaderBZ3[Len(_aHeaderBZ3), 2] := "R_E_C_N_O_" // atualiza titulo do campo para nao validar o SX3
EndIf

(cAliasBZ3)->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Atualiza browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ValType(_oBrwBZ3) == 'O'
	_oBrwBZ3:setArray(_aColsBZ3)
	_oBrwBZ3:Refresh()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSXMLEG  ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legenda										 			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSXMLEG
//'1=Em processamento;2=Processado Retorno com Critica;3=Processado Retorno sem Critica;4=Rejeitado'
LOCAL aCdCores 	:= {	{ 'BR_CINZA' 		 ,"Em processamento"},;
						{ 'BR_LARANJA_OCEAN' ,"Processado Retorno com Critica"},;
						{ 'BR_VERDE' 		 ,"Processado Retorno sem Critica"},;
						{ 'BR_VERMELHO' 	 ,"Rejeitado"}  }

BrwLegenda("Importação de XML","Status",aCdCores)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSACOR   ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cor na linha do browse conforme status (Relacao do campo)  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSACOR()
LOCAL cCor := 'BR_CINZA'
//'1=Em processamento;2=Enviado-'BR_LARANJA_OCEAN';2=Processado Retorno sem Critica - 'BR_VERDE';3=Processado Retorno com Critica-'BR_VERMELHO''
Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Em processamento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Case BZ3->BZ3_STATUS =='1'
		cCor := 'BR_CINZA'
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Processado Retorno com Critica
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Case BZ3->BZ3_STATUS =='2'
		cCor := 'BR_LARANJA_OCEAN'
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Processado Retorno sem Critica
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Case BZ3->BZ3_STATUS =='3'
		cCor := 'BR_VERDE'
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Processado e rejeitado        
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Case BZ3->BZ3_STATUS =='4'
		cCor := 'BR_VERMELHO'
EndCase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cCor)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLRETMON  ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorno XML Monitoramento								  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLRETMON()
LOCAL nI			:= 0
LOCAL cDirOri 	   	:= ""
LOCAL aArquivos	   	:= {}
LOCAL aLista	   	:= {}
LOCAL lRet			:= .T.    // variavel de retorno para verificar se foram selecionados os xmls ou nao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Selecionar arquivos xml
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !ExistDir(cDirRet)
	If MakeDir( cDirRet ) <> 0
		conout("Diretorio não encontrado e não foi possivel cria-lo ["+cDirRet+"]")
		lRet := .F.
		Return(lRet)
	EndIf
EndIf

aArquivos := directory(cDirRet+"*.XTR")

//p973cest()
If len(aArquivos) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Monta lista de arquivos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For nI := 1 to len(aArquivos)
		aadd(aLista,{aArquivos[nI][1],DtoC(aArquivos[nI][3]),aArquivos[nI][4],AllTrim(transform(aArquivos[nI][2]/1000,"@E 999,999,999.99"))+" KB",.F.})
  	next
  	aLista := aSort(aLista,,, { |x,y| x[2] < y[2] })
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Validação dos arquivos  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	_oProcess := msNewProcess():new( {|_lEnd| PLSMONPRO(cDirRet,aLista) },"Importando Arquivo","Verificando estrutura!",.T.)
	_oProcess:Activate()
ElseIf !empty(cDirRet)
	msgAlert('Pasta ['+cDirRet+'] não contem arquivo de Retorno ou operação cancelada')
	lRet := .F.
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSMONPRO ³Autor  ³ Totvs					      ³ Data ³ 17.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³																	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSMONPRO(cDirFiles,aRet)
Local nX     := 0
Local lRet   := .F.
Local lXMlOK := .F.
Local nPos	 := aScan(_oBrwBZ3:aHeader,{|x|AllTrim(x[2])=="BZ3_NOMARQ"} )
Local cSequen:= _oBrwBZ3:aCols[_oBrwBZ3:nAt,nPos] 
Local cNomeArq := ""
Default aRet := {}

For nX := 1 to Len(aRet)
	If Alltrim(cSequen) == Substr(aRet[nX][1],1,16)
		cNomeArq:= aRet[nX][1] 
		lXMlOK := .T.
		Exit
	Endif
Next

If lXMlOK
	If lRet:= ProcFile(cNomeArq,cDirFiles)
    	MsgInfo("Arquivo de Retorno Processado!")
    Endif
Else
    MsgInfo("Nao encontrado Arquivo de Retorno com nome:"+cSequen)	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSEXCMO  ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui arquivo											  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSEXCMO()
LOCAL aArea   := GetArea()
LOCAL lRet	  := .F.
LOCAL nPos	  := aScan(_oBrwBZ3:aHeader,{|x|AllTrim(x[2])=="BZ3_NOMARQ"} )
LOCAL cSequen := _oBrwBZ3:aCols[_oBrwBZ3:nAt,nPos] 
LOCAL nRecno  := _oBrwBZ3:aCols[ _oBrwBZ3:nAt, Len(_aHeaderBZ3)]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se algum registro foi selecionado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nPos > 0 .and. !Empty(cSequen)
	If MsgYesNo("Confirma a exclusão do registro posicionado?")
		processa( {|| lRet := PLSMANBZ3(K_Excluir,nRecno) }, "Monitoramento", "Excluindo registro...", .f.)
	EndIf
Else
	MsgAlert("Selecione pelo menos um registro!")
endIf
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSMANBZ3 ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui 													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSMANBZ3(nOpc,nRecno)
LOCAL cFile 	:= ""
LOCAL cExten 	:= ""
LOCAL cQryBD5	:= ""
LOCAL cQryBE4	:= ""
LOCAL lRet 	    := .F.
LOCAL cArqXML   := ""
LOCAL nI        := 0

BZ3->( DbSetOrder(1) )
dbSelectArea("BZ3")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Exclusao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nOpc == K_Excluir .and. nRecno > 0

	BZ3->( dbGoTo(nRecno) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³Somente Exclui se o Status estiver como 1 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If BZ3->BZ3_STATUS == "1" 
		
		cArqXML := Alltrim(BZ3->BZ3_NOMARQ)
				
		cQryBD5 := "SELECT R_E_C_N_O_ REGISTRO FROM "+ RetSqlName('BD5')
		cQryBD5 += "WHERE BD5_FILIAL = '"+xFilial("BD5")+"' AND " 
		If BD5->(FieldPos("BD5_LOTMOE")) > 0
			cQryBD5 += "(BD5_LOTMOP = '"+cArqXML+"' OR BD5_LOTMOF = '"+cArqXML+"' OR BD5_LOTMOE = '"+cArqXML+"')" 
		Else
			cQryBD5 += "(BD5_LOTMOP = '"+cArqXML+"' OR BD5_LOTMOF = '"+cArqXML+"')" 
		Endif
		cQryBD5 += " AND D_E_L_E_T_ = ' ' " 
		cQryBD5 := ChangeQuery( cQryBD5 )
		IIF(Select("QRYBD5")>0,QRYBD5->(DbCloseArea()),Nil)
		DbUseArea(.T., "TopConn", TCGenQry(,,cQryBD5), "QRYBD5", .F., .F.)
        
		QRYBD5->(DbGoTop())
		While QRYBD5->(!EOF())
			BD5->(DbSelectArea("BD5"))
			BD5->(DbGoto(QRYBD5->REGISTRO))
			BD5->(RecLock("BD5", .F. ))
			If BD5->BD5_LOTMOP = cArqXML
				BD5->BD5_LOTMOP:= ""
			Endif
			If BD5->BD5_LOTMOF = cArqXML
				BD5->BD5_LOTMOF:= ""
			Endif
			If BD5->(FieldPos("BD5_LOTMOE")) > 0 .And. BD5->BD5_LOTMOE = cArqXML
				BD5->BD5_LOTMOE:= ""
			Endif
			BD5->(MsUnlock())
			QRYBD5->(DbSkip())
		End Do
		BD5->(DbCloseArea())
		
		If Select("QRYBD5") > 0
			QRYBD5->(DbCloseArea())
		Endif
	
		cQryBE4 := "SELECT R_E_C_N_O_ REGISTRO FROM "+ RetSqlName('BE4')
		cQryBE4 += "WHERE BE4_FILIAL = '"+xFilial("BE4")+"' AND "
		If BE4->(FieldPos("BE4_LOTMOE")) > 0
			cQryBE4 += "(BE4_LOTMOP = '"+cArqXML+"' OR BE4_LOTMOF = '"+cArqXML+"' OR BE4_LOTMOE = '"+cArqXML+"')" 
		Else
			cQryBE4 += "(BE4_LOTMOP = '"+cArqXML+"' OR BE4_LOTMOF = '"+cArqXML+"')" 
		Endif
		cQryBE4 += " AND D_E_L_E_T_ = ' ' " 
		cQryBE4 := ChangeQuery( cQryBE4 )
		IIF(Select("QryBE4")>0,QryBE4->(DbCloseArea()),Nil)
		DbUseArea(.T., "TopConn", TCGenQry(,,cQryBE4), "QryBE4", .F., .F.)
        
		QRYBE4->(DbGoTop())
		While QRYBE4->(!EOF())
			BE4->(DbSelectArea("BE4"))  
			BE4->(DbGoto(QRYBE4->REGISTRO))
			BE4->(RecLock("BE4", .F. ))
			If BE4->BE4_LOTMOP = cArqXML 
				BE4->BE4_LOTMOP:= ""
			Endif
			If BE4->BE4_LOTMOF = cArqXML 
				BE4->BE4_LOTMOF:= ""
			Endif
			If BE4->(FieldPos("BE4_LOTMOE")) > 0 .And. BE4->BE4_LOTMOE = cArqXML 
				BE4->BE4_LOTMOE:= ""
			Endif
			BE4->(MsUnlock())
			QRYBE4->(DbSkip())
		End Do
		BE4->(DbCloseArea())
		
		If Select("QRYBE4") > 0
			QRYBE4->(DbCloseArea())
		Endif
	
		BZ3->(DbSeek(xFilial('BZ3')+cArqXML))		
		BZ3->( recLock("BZ3",.F.))
		BZ3->(dbDelete())
		BZ3->( msUnLock() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Estou deletando ele do banco de conhecimento
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		SplitPath( cArqXML,,, @cFile, @cExten )
		
		aExten:= {".XTE",".XTR"}
		
		For nI:= 1 To Len(aExten)
			
			cExten:= aExten[nI]
				
			If FindFunction( "MsMultDir" ) .And. MsMultDir()
				cDirDocs := MsRetPath( cFile+cExten )
			Else
				cDirDocs := MsDocPath()
			Endif
		
			If file(PLSMUDSIS(cDirDocs + "\" + cArqXML))
				fErase(PLSMUDSIS(cDirDocs + "\" + cArqXML))
			Endif
		
			ACB->(DbSetOrder(2))
			while ACB->(MsSeek(xFilial('ACB')+Upper( Alltrim(cFile) + cExten )))
				AC9->(DbSetORder(1))
				while AC9->(MsSeek(xFilial("AC9")+ACB->ACB_CODOBJ))
					AC9->(RecLock( "AC9", .F. ))
					AC9->(DbDelete())
					AC9->( MsUnlock() )
				Enddo
				ACB->(RecLock( "ACB", .F. ))
				ACB->(DbDelete())
				ACB->( MsUnlock() )
			Enddo
		Next				
		
		If File(cDirEnv+Alltrim(cFile)+".XTE")
			fErase(cDirEnv+Alltrim(cFile)+".XTE")
		endIf
	    
	    lRet := .T.
	Else
		MsgStop("Nao é permitido a exclusão de Arquivo com Retorno processado!")
	Endif	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Fim da funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Programa  ³PLSBZ3CONH ³ Autor ³ Totvs		     ³ Data ³ 12.09.2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Banco de Conhecimento							    	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSBZ3CONH()
LOCAL aArea := getArea()
LOCAL nPosSeq	:= aScan(_oBrwBZ3:aHeader,{|x|AllTrim(x[2])=="BZ3_NOMARQ"} )
LOCAL cSequen	:= _oBrwBZ3:aCols[_oBrwBZ3:nAt,nPosSeq]
Private aRotina := {}
// AROTINA UTILIZADO NA TELA DO CONHEC. =====================
AaDd( aRotina, { "Visualizar", 			"MsDocument", 0, 2 } ) //"Visualizar"
AaDd( aRotina, { "Visualizar", 			"MsDocument", 0, 2 } ) //"Visualizar"
AaDd( aRotina, { "Visualizar", 			"MsDocument", 0, 2 } ) //"Visualizar"
aAdd( aRotina, { "Conhecimento",		"MsDocument", 0, 3, 0, NIL } )
//=========================================================
If !Empty(cSequen)
	BZ3->(DbSetOrder(1))
	If BZ3->(MsSeek(xFilial("BZ3") + cSequen))
		cCadastro := "Conhecimento XML Monitoramento"
		MsDocument( "BZ3", BZ3->( RecNo() ), 4 )
	EndIf
Else
	msgAlert("Registro posicionado com arquivo invalido!")
EndIf
RestArea(aArea)
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ProcFile  ³Autor  ³ Totvs				          ³ Data ³ 22.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processa a importacao do XML										³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcFile(cFileMONI,cDirOri)
LOCAL ni,nj,nPos,nk:= 0
LOCAL nErros	  := 0
LOCAL oXml        := NIL
LOCAL cNameSpace  := ""
LOCAL cNameEleme  := ""
LOCAL cNumOpe     := ""
LOCAL cRegErros   := ""
LOCAL cNumPres    := ""
LOCAL cRegInc     := ""
LOCAL cErro  	  := ""
LOCAL cAviso 	  := ""
LOCAL cNomArq 	  := ""
LOCAL cTipArq 	  := "" 
LOCAL cTotArq     := ""
LOCAL aMatXMsg	  := {}
LOCAL lRet	 	  := .T.
LOCAL cCodInt	  := PLSIntPad()

oXml := XmlParserFile(cDirRet+cFileMONI,"_",@cErro,@cAviso)
aDados := classDataArr(oXml)

nPos 		:= ( At("_",SubStr( aDados[Len(aDados),1],2 ) )+1 )
cNameSpace 	:= Upper( SubStr( aDados[Len(aDados),1],1,nPos ) )
cNameEleme 	:= Upper( SubStr( aDados[Len(aDados),1],(nPos+1) ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura bruta															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oObjXml := XmlChildEx(oXml,cNameSpace+cNameEleme)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Mensagem														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If XmlNodeExist(oObjXml,cNameSpace+"MENSAGEM")
	If ValType( &( "oObjXml:"+cNameSpace+"MENSAGEM" ) ) == "O"
		aMatXMsg := { "MENSAGEM",PLSMONSTR( PLSAJMAT(cNameSpace, classDataArr( &( "oObjXml:"+cNameSpace+"MENSAGEM" ) ) ) ,Len(cNameSpace) )[1] }
	EndIf
EndIf 

aMensagem:= aMatXMsg[2,2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conteudo da Mensagem               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipArq := IIf((aMensagem[1])=="RESUMOPROCESSAMENTO","PRE","REJ") 
For ni:=2 to Len(aMensagem)
	If aMensagem[ni,1] == "CP_ARQUIVOPROCESSADOPELAANS"
		cTotArq := aMensagem[ni,2]
	Endif
	
	If aMensagem[ni,1] == "CP_NOMEARQUIVO"
		cNomArq := aMensagem[ni,2]
	Endif 
	
	If aMensagem[ni,1] == "REGISTROSREJEITADOS"
		For nj:= 2 to Len(aMensagem[ni])
			// Verifica Erro
			If aMensagem[ni,nj,1] == "ERROSGUIA"
				For nk:= 2 to Len(aMensagem[ni,nj])
					If aMensagem[ni,nj,nk,1] == "CP_CODIGOERRO"
						nErros++
						Exit
					Endif
				Next
			Endif
			// Verifica Guia
			If aMensagem[ni,nj,1] == "CP_NUMEROGUIAOPERADORA"
				cNumOpe:= aMensagem[ni,nj,2]
				BD5->(DbSetOrder(1)) //BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO 
				BE4->(DbSetOrder(1)) //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO                                                                                     
				If BD5->(DbSeek(xFilial("BD5")+cCodInt+cNumOpe))
                	BD5->(RecLock("BD5",.F.))
					BD5->BD5_LOTMOP:= ""
					BD5->BD5_LOTMOF:= ""
					BD5->(MsUnlock())
                ElseIf BE4->(DbSeek(xFilial("BE4")+cCodInt+cNumOpe))
		            BE4->(RecLock("BE4",.F.))
					BE4->BE4_LOTMOP:= ""
					BE4->BE4_LOTMOF:= ""
					BE4->(MsUnlock())
                Endif
			Endif 
			If aMensagem[ni,nj,1] == "CP_NUMEROGUIAPRESTADOR"
				cNumPres:= aMensagem[ni,nj,2]
			Endif
   		Next
	Endif 
	
	If aMensagem[ni,1] == "RESUMOPROCESSAMENTOTOTAIS"
		For nj:= 2 to Len(aMensagem[ni])
			// Verifica Erro
			If aMensagem[ni,nj,1] == "CP_REGISTROSCOMERROS"
				cRegErros:= aMensagem[ni,nj,2]
			Endif
			If aMensagem[ni,nj,1] == "CP_REGISTROSINCLUIDOS"
				cRegInc:= aMensagem[ni,nj,2]
			Endif
		Next
	Endif 		
Next 
			 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava os dados na tabela BZ3  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
    BZ3->( dbSetorder(1) )
    If BZ3->( msSeek( xFilial("BZ3")+cNomArq))
    	If BZ3->BZ3_PROCRE == '0'
	    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Grava na Banco de Conhecimento
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			PLSINCONH(cDirOri+cFileMONI, "BZ3", xFilial("BZ3") +BZ3->BZ3_NOMARQ)
			BZ3->(RecLock("BZ3", .F. ))
			If cTipArq == "REJ"
				BZ3->BZ3_STATUS:="4"
				// Limpo as guias enviadas
				cArqXML := Alltrim(BZ3->BZ3_NOMARQ)
				cQryBD5 := "SELECT R_E_C_N_O_ REGISTRO FROM "+ RetSqlName('BD5')
				cQryBD5 += "WHERE BD5_FILIAL = '"+xFilial("BD5")+"' AND "
				cQryBD5 += "(BD5_LOTMOP = '"+cArqXML+"' OR BD5_LOTMOF = '"+cArqXML+"')" 
				cQryBD5 += " AND D_E_L_E_T_ = ' ' " 
				cQryBD5 := ChangeQuery( cQryBD5 )
				IIF(Select("QRYBD5")>0,QRYBD5->(DbCloseArea()),Nil)
				DbUseArea(.T., "TopConn", TCGenQry(,,cQryBD5), "QRYBD5", .F., .F.)
			        
				QRYBD5->(DbGoTop())
				While QRYBD5->(!EOF())
					BD5->(DbSelectArea("BD5"))
					BD5->(DbGoto(QRYBD5->REGISTRO))
					BD5->(RecLock("BD5", .F. ))
					If BD5->BD5_LOTMOP = cArqXML
						BD5->BD5_LOTMOP:= ""
					Endif
					If BD5->BD5_LOTMOF = cArqXML
						BD5->BD5_LOTMOF:= ""
					Endif
					BD5->(MsUnlock())
					QRYBD5->(DbSkip())
				End Do
				BD5->(DbCloseArea())
				
				If Select("QRYBD5") > 0
					QRYBD5->(DbCloseArea())
				Endif
			
				cQryBE4 := "SELECT R_E_C_N_O_ REGISTRO FROM "+ RetSqlName('BE4')
				cQryBE4 += "WHERE BE4_FILIAL = '"+xFilial("BE4")+"' AND "
				cQryBE4 += "(BE4_LOTMOP = '"+cArqXML+"' OR BE4_LOTMOF = '"+cArqXML+"')" 
				cQryBE4 += " AND D_E_L_E_T_ = ' ' " 
				cQryBE4 := ChangeQuery( cQryBE4 )
				IIF(Select("QryBE4")>0,QryBE4->(DbCloseArea()),Nil)
				DbUseArea(.T., "TopConn", TCGenQry(,,cQryBE4), "QryBE4", .F., .F.)
			        
				QRYBE4->(DbGoTop())
				While QRYBE4->(!EOF())
					BE4->(DbSelectArea("BE4"))  
					BE4->(DbGoto(QRYBE4->REGISTRO))
					BE4->(RecLock("BE4", .F. ))
					If BE4->BE4_LOTMOP = cArqXML 
						BE4->BE4_LOTMOP:= ""
					Endif
					If BE4->BE4_LOTMOF = cArqXML 
						BE4->BE4_LOTMOF:= ""
					Endif
					BE4->(MsUnlock())
					QRYBE4->(DbSkip())
				End Do
				BE4->(DbCloseArea())
				
				If Select("QRYBE4") > 0
					QRYBE4->(DbCloseArea())
				Endif	
			ElseIf nErros == 0
				BZ3->BZ3_STATUS:="3"
			Else
				BZ3->BZ3_STATUS:="2"
			Endif
			BZ3->BZ3_PROCRE := "1"
			BZ3->BZ3_NUMCRI := nErros
			BZ3->BZ3_DATAMV := dDataBase
			BZ3->BZ3_CODUSR := cUserName //USRFULLNAME(RETCODUSR())
			BZ3->(MsUnlock())
		Else
			lRet := .F.
			Msgalert("Erro: Já processado Arquivo de retorno: "+BZ3->BZ3_NOMARQ)	
		Endif
  	Else
		lRet := .F.
		Msgalert("Erro: Não encontrado nenhum Arquivo de Envio com o mesmo nome do Arquivo Retorno: "+cFileMONI)
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento de erro														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oXml := nil
oObjXml := nil
DelClassIntF()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return lRet 

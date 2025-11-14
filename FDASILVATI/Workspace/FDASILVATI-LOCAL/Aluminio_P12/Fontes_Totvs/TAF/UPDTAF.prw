#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDTAF.CH"

#DEFINE _CRLF	Chr( 13 ) + Chr( 10 )

//------------------------------------------------------------------------
/*/{Protheus.doc} UPDTAF
Compatibilizador de tabelas e campos TAF

@author 	 Evandro dos Santos Oliveira	
@since 	 	 01.07.2015
@version 	 1.0

@return 	 Nil		
@obs		 Versão 11.80  	
/*/
//----------------------------------------------------------------------- 
Main Function UPDTAF()

MsgRun( STR0188 , STR0189 , {|| StartUpdTAF()} )	//"Aguarde, carregando lista de atualizações..." ## "TOTVS Automação Fiscal"

Return

Static Function StartUpdTAF

Local aEmpresas  	:= {}
Local aListUpd   	:= {}
Local aTitulos   	:= {' ', 'Id.', STR0113 , STR0106 , STR0114 } 
Local aColSize	:= {3,20,195,25,20}
	
Local cLog			:= ''
Local cTxtIntro  	:= ''
	
Local lMarcaItem 	:= .T.

Local nListUpd	:= 0
Local oFont 		:= TFont():New(,,14,.T.) 
	
Local oDlgUpd
Local oListUpd
Local obtn1
Local obtn2
Local obtn3
Local obtn4
Local obtn5
Local oNo        	:= LoadBitMap(GetResources(),"LBNO")
Local oOk        	:= LoadBitMap(GetResources(),"LBOK")
Local cVerRpo		:= Substr(GetRpoRelease(),1,2)
	
Private aDados   	:= {}
Private nUpdate	:= 0   
	
If cVerRpo == "12"
	blockUpd12()
Else
	// Ignora os registros deletados no sigamat.emp
	SET DELETED ON
	
	cTxtIntro := "<table width='100%' border=0.5>"
	cTxtIntro += "<tr>"
	cTxtIntro += "<td colspan='2'><font face='Tahoma' size='+1'>" + STR0001 + "</font></td>"
	cTxtIntro += "<td></td>"
	cTxtIntro += "</tr>
	cTxtIntro += "<tr>"
	cTxtIntro += "<td colspan='2'><font face='Tahoma' color='#FF0000' size='+1'>"+ STR0002 +"<b>"+ STR0003 +"</b><br>"
	cTxtIntro += STR0004
	cTxtIntro += "<br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>"
	cTxtIntro += "</font></td>"
	cTxtIntro += "</tr>
	cTxtIntro += "</table>
	
	If ( lOpen := MyOpenSm0Ex() )
				
		//-- Obtem as Empresas para processamento...
		SM0->(dbGotop())
		While !SM0->(Eof())
	  		If Ascan(aEmpresas,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no array se a empresa for diferente
				Aadd(aEmpresas,{.T.,;
								M0_CODIGO,;
								M0_CODFIL,;
								M0_FILIAL,;
								Recno() })
			EndIf		
			SM0->(dbSkip())			
		EndDo	
	
		SM0->(DbGoTop())
		RpcSetType(3) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		nModulo := 84 
		lMsFinalAuto := .F.				
		
		//-- Obtem a lista de Updates disponiveis para execucao:
		aListUpd   := FDescUpd()
		
		cMsgTitle := STR0005
	
		DEFINE MSDIALOG oDlgUpd; 
		TITLE cMsgTitle; 
		FROM 00,00 TO 500,700 PIXEL
		
		TSay():New(002,005,{|| cTxtIntro },oDlgUpd,,,,,,.T.,,,340,200,,,,.T.,,.T.)
		
		oListUpd := TWBrowse():New(	40,07,335,162,,aTitulos,aColSize,oDlgUpd,,,,,,,,,,,,,"ARRAY",.T.)
		oListUpd:bLDblClick := {|| aListUpd[oListUpd:nAt,1] := !aListUpd[oListUpd:nAt,1], oListUpd:Refresh()}
		oListUpd:SetArray( aListUpd )
		oListUpd:bLine      := {|| {If(aListUpd[oListUpd:nAt,1], oOk, oNo),;
								   		aListUpd[oListUpd:nAT,2],;
										aListUpd[oListUpd:nAT,3],;
										aListUpd[oListUpd:nAT,4],;
										aListUpd[oListUpd:nAT,5] } }
	
	
		oBtn1 := TButton():New( 210,005, STR0006 , oDlgUpd,; //Marca/Desmarca Pendentes
						{|| aEval(aListUpd,{|aElem| aElem[1] := If(aElem[4] == STR0016 , lMarcaItem, .F.)}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() },; //Pendente 
						075,015,,oFont,,.T.,,,,,,)
		
	    oBtn2 := TButton():New( 210,140, STR0007 , oDlgUpd,; //Marca/Desmarca Todos
						{|| aEval(aListUpd,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() },; 
						075,015,,oFont,,.T.,,,,,,)


		oBtn3 := TButton():New( 210,270, STR0008 , oDlgUpd,; //Selecionar Empresas
						{|| aEmpresas := TAFSelSM0(@aEmpresas) },; 
						075,015,,oFont,,.T.,,,,,,)
		

		oBtn4 := TButton():New( 230,005, STR0009 , oDlgUpd,; //'Processar...'
						{|| RpcClearEnv(), MsgRun(STR0011, STR0189 ,{||TAFProcUpd( aListUpd, aEmpresas )}), oDlgUpd:End()},; //Aguarde o termino do Processamento ## "TOTVS Automação Fiscal" 
						075,015,,oFont,,.T.,,,,,,)

		oBtn5 := TButton():New( 230,140, STR0010 , oDlgUpd,; //Cancelar
						{|| RpcClearEnv(), oDlgUpd:End()},; 
						075,015,,oFont,,.T.,,,,,,)	
		
		//Altera o estilo dos botões
		oBtn1:SetCss("color:black }")
		oBtn2:SetCss("color:black }")
		oBtn3:SetCss("color:black }")
		oBtn4:SetCss("color:black }")
		oBtn5:SetCss("color:black }")
		
		ACTIVATE MSDIALOG oDlgUpd CENTERED
	
	EndIf
EndIf
	
Return()

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFProcUpd
PROCESSA A ATUALIZACAO DO AMBIENTE

@author  - Evandro dos Santos Oliveira
@since 	  - 01.07.2011
@version - 1.0

@param		aListUpd	- Lista de Campos a serem criados/atualizados.
			aEmpresas	- Lista de empresas selecionadas para atualizar. 
			
@return	Nil	 		
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function TAFProcUpd( aListUpd, aEmpresas )

Local nAux       := 0
Local nEmpresa   := 0

Local aEstrutSIX := {}
Local aEstrutSX2 := {}
Local aEstrutSX3 := {}
Local aEstrutSX5 := {}
Local aEstrutSX7 := {}
Local aEstrutSXA := {}
Local aEstrutSXB := {}
Local aEstrutSX6 := {}
Local aEstrutSX1 := {}
Local aEstrutSX9 := {}

Local aSX2       := {}
Local aSIX       := {}
Local aSX3       := {}
Local aSX5       := {}
Local aSX7       := {}
Local aSXA       := {}
Local aSXB       := {}
Local aSX6       := {}
Local aSX9       := {}
Local aExcFun    := {}
Local aAtualiza  := {{},{},{},{},{},{},{},{},{},{},{},{}}
Local aArqUpd    := {}

Local cLog		 := ''

Local lDelInd    := .F.

Local i          := 0
Local j          := 0
Local aOrdem	:= {}
Local aExistSX6 := {}
Local lExistSX6 := .F.

Private aTarefas   := {}
Private aResumo    := {}

aEstrutSX2 := {"X2_CHAVE"	, "X2_PATH"		, "X2_ARQUIVO"	, "X2_NOME"		, "X2_NOMESPA"	, "X2_NOMEENG"	,"X2_DELET"		, "X2_MODO"		,;
			  	 "X2_TTS"	 	,  "X2_ROTINA"	, "X2_PYME"		,  "X2_UNICO", "X2_MODOUN" , "X2_MODOEMP"	}

aEstrutSIX := {	"INDICE"		, "ORDEM"		, "CHAVE"		, "DESCRICAO"	, "DESCSPA"		, "DESCENG"		, "PROPRI"		, "F3"			,;
					"NICKNAME"		, "SHOWPESQ"}

aEstrutSX3 := {	"X3_ARQUIVO"	, "X3_ORDEM"		, "X3_CAMPO"		, "X3_TIPO"		, "X3_TAMANHO"	, "X3_DECIMAL"	, "X3_TITULO"		, "X3_TITSPA"	,;
		  			"X3_TITENG" 	, "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	, "X3_PICTURE"	, "X3_VALID"		, "X3_USADO"		, "X3_RELACAO",;
					"X3_F3"		, "X3_NIVEL"		, "X3_RESERV"		, "X3_CHECK"		, "X3_TRIGGER"	, "X3_PROPRI"		, "X3_BROWSE"		, "X3_VISUAL"	,;
					"X3_CONTEXT"	, "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"		, "X3_CBOXSPA"	, "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"	,;
					"X3_INIBRW"	, "X3_GRPSXG"		, "X3_FOLDER"		, "X3_PYME"		, "X3_ORTOGRA"	, "X3_IDXFLD"}

aEstrutSX5 := {	"X5_TABELA"	, "X5_CHAVE"	, "X5_DESCRI"	, "X5_DESCSPA"	, "X5_DESCENG"}

aEstrutSX7 := {	"X7_CAMPO"	, "X7_SEQUENC"	, "X7_REGRA"	, "X7_CDOMIN"	, "X7_TIPO"		, "X7_SEEK"		, "X7_ALIAS"	, "X7_ORDEM"	,;
					"X7_CHAVE"	, "X7_PROPRI"		, "X7_CONDIC" }

aEstrutSXA := { "XA_ALIAS"	, "XA_ORDEM"	, "XA_DESCRIC"	, "XA_DESCSPA"	, "XA_DESCENG"	, "XA_PROPRI"	}

aEstrutSXB := { 	"XB_ALIAS"	, "XB_TIPO"		, "XB_SEQ"		, "XB_COLUNA"	, "XB_DESCRI"	, "XB_DESCSPA"	, "XB_DESCENG"	, "XB_CONTEM"	,;
					"XB_WCONTEM" }

aEstrutSX6 := {	"X6_FIL"		, "X6_VAR"		, "X6_TIPO"		, "X6_DESCRIC"	, "X6_DSCSPA"		, "X6_DSCENG"		, "X6_DESC1"		, "X6_DSCSPA1",;
					"X6_DSCENG1"	, "X6_DESC2"	, "X6_DSCSPA2"	, "X6_DSCENG2"	, "X6_CONTEUD"	, "X6_CONTSPA"	, "X6_CONTENG"	, "X6_PROPRI"	,;
					"X6_PYME"		, "X6_VALID"	, "X6_INIT"		, "X6_DEFPOR"		, "X6_DEFSPA"		, "X6_DEFENG" 	}
				
				
aEstrutSX1	:= { 	"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
					"X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2",;
					"X1_DEFENG2",	"X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSP4",;
					"X1_DEFENG4","X1_CNT04",	"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP",;
					"X1_PICTURE","X1_IDFIL" }
					
aEstrutSX9 := {	"X9_DOM"		, "X9_IDENT"		, "X9_CDOM"		, "X9_EXPDOM"	, "X9_EXPCDOM"		, "X9_PROPRI"		, "X9_LIGDOM"		, "X9_LIGCDOM",;
					"X9_CONDSQL"	, "X9_USEFIL"	, "X9_ENABLE"	, "X9_VINFIL"	, "X9_CHVFOR"}					

				
For nEmpresa := 1 To Len(aEmpresas)

	If aEmpresas[nEmpresa,1]
		lOpen := MyOpenSm0Ex()
		If lOpen
			SM0->(DbGoTo(aEmpresas[nEmpresa,5]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 44 
			lMsFinalAuto := .F.			

			aTarefas   := {}
			aSX1	    := {}	
			aSX2       := {}
			aSIX       := {}
			aSX3       := {}
			aSX5       := {}
			aSX7       := {}
			aSX9       := {}			
			aSXB       := {}
			aAtualiza  := {{},{},{},{},{},{},{},{},{},{},{},{}}
			aOrdem     := {}
			
			//Validação para verificar se foi executado o UPDDISTR
			If !TAFAlsInDic("CH8",,.T.) 
				AAdd(aAtualiza[12],"Não foi executado UPDDISTR para a empresa: "+aEmpresas[nEmpresa,2]+". Empresa não será processada")	
				AAdd(aResumo, {aEmpresas[nEmpresa,2] + ' - ' + aEmpresas[nEmpresa,3] + ': ' + aEmpresas[nEmpresa,4], aAtualiza} )						
				RpcClearEnv()
				loop
			Endif	 
			
			//INICIO DAS ATUALIZACOES
			For nAux := 1 To Len(aListUpd)
				If aListUpd[nAux,1]
			

					aTarefas := TAFAltSxs(aListUpd[nAux,2], @aOrdem)

			
			       For i := 1 To Len(aTarefas[1]) //-- SX2
			       	AAdd( aSX2, aTarefas[1,i] )
			       Next
			
			       For i := 1 To Len(aTarefas[2]) //-- SIX
			       	AAdd( aSIX, aTarefas[2,i] )
			       Next
			
					For i := 1 To Len(aTarefas[3]) //-- SX3
						AAdd( aSX3, aTarefas[3,i] )
					Next
			
			       For i := 1 To Len(aTarefas[4]) //-- SX5
			       	AAdd( aSX5, aTarefas[4,i] )
			       Next
			        
			       For i := 1 To Len(aTarefas[5]) //-- SX6
			       	AAdd( aSX6, aTarefas[5,i] )
			       Next
			        
					For i := 1 To Len(aTarefas[6]) //-- SX7
			       	AAdd( aSX7, aTarefas[6,i] )
			       Next
			        
					For i := 1 To Len(aTarefas[7]) //-- SXA
			       	AAdd( aSXA, aTarefas[7,i] )
			       Next
					
					For i := 1 To Len(aTarefas[8]) //-- SXB	
			       	AAdd( aSXB, aTarefas[8,i] )
			       Next					

					For i := 1 To Len(aTarefas[9]) //-- SX1
			       	AAdd( aSX1, aTarefas[9,i] )
			       Next					
			
					For i := 1 To Len(aTarefas[10]) //-- SX9
			       	AAdd( aSX9, aTarefas[10,i] )
			       Next	


				EndIf
			Next
			
			//PROCESSA ATUALIZACOES - SX2
			For i := 1 To Len(aSX2)
				If !SX2->(MsSeek(aSX2[i,1]))
					RecLock("SX2",.T.)
				Else
					RecLock('SX2',.F.)
				EndIf
				For j:=1 To Len(aSX2[i])
					If SX2->(FieldPos(aEstrutSX2[j])) > 0
						SX2->(FieldPut(FieldPos(aEstrutSX2[j]),aSX2[i,j]))
					EndIf
				Next j

				SX2->(dbCommit())
				SX2->(MsUnLock())
				
				If Len(aSX2[i]) > 11
					If !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), ' ', '' ) == StrTran( Upper( AllTrim( aSX2[i,12]  ) ), ' ', '' ) )
						If MSFILE( RetSqlName( aSX2[i,1] ),RetSqlName( aSX2[i,1] ) + '_UNQ'  )
							TcInternal(60,RetSqlName(aSX2[i,1]) + "|" + RetSqlName(aSX2[i,1]) + "_UNQ") //Exclui sem precisar baixar o TOP
						Endif	
					EndIf
				EndIf

				AAdd(aAtualiza[1], aSX2[i] )
	
			Next i
			
			aSX2 := {}
			
			//ATUALIZANDO O SX3 
			SX3->(DbSetOrder(2))	
			For i := 1 To Len(aSX3)
				If !Empty(aSX3[i,1])
					If !SX3->(dbSeek(Padr(aSX3[i,3],LEN(SX3->X3_CAMPO))))
						If AScan(aArqUpd, aSX3[i,1]) == 0
							aAdd(aArqUpd,aSX3[i,1])
						EndIf
						RecLock("SX3",.T.)
					Else
						If AScan(aArqUpd, aSX3[i,1]) == 0
							aAdd(aArqUpd,aSX3[i,1])
						EndIf
						RecLock("SX3",.F.)
					EndIf
					For j:=1 To Len(aSX3[i])
						If SX3->(FieldPos(aEstrutSX3[j])) > 0 .And. aSX3[i,j] != NIL
							SX3->(FieldPut(FieldPos(aEstrutSX3[j]),aSX3[i,j]))
						EndIf
					Next j
					SX3->(dbCommit())
					SX3->(MsUnLock())

					AAdd( aAtualiza[3], aSX3[i] )
					
				EndIf
				
			Next i
			
			aSX3 := {}
			
			//PROCESSA ATUALIZACOES - SIX
			SIX->(DbSetOrder(1))
			For i := 1 To Len(aSIX)
				
				//exceção para EXCLUSÃO de índices, neste caso devo validar a chave do índice a ser excluído antes de prosseguir
				if len( aSIX[ i ] ) >= 11 .and. !empty( aSIX[ i , 1 ] ) .and. !empty( aSIX[ i , 3 ] ) .and. aSIX[ i , 11 ]
				
					If SIX->( msSeek( aSIX[ i , 1 ] + aSIX[ i , 2 ] ) ) .and. upper( allTrim( SIX->CHAVE ) ) == upper( alltrim( aSIX[ i , 3 ] ) )
					
						RecLock( "SIX" , .F. )
						SIX->( dbDelete() )
    					MsUnLock()
						
						If AScan( aArqUpd, aSIX[i,1] ) == 0
							aAdd(aArqUpd,aSIX[i,1])
						EndIf
						
						If lDelInd
							TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
						Endif
						
						AAdd( aAtualiza[2], aSIX[i] )
					
					endif
				
				elseif !Empty(aSIX[i,1])
					If !SIX->(MsSeek(aSIX[i,1]+aSIX[i,2]))
						RecLock("SIX",.T.)
						lDelInd := .F.
					Else
						RecLock("SIX",.F.)
						lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
					EndIf
					
					If UPPER(AllTrim(SIX->CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
						If AScan( aArqUpd, aSIX[i,1] ) == 0
							aAdd(aArqUpd,aSIX[i,1])
						EndIf
						For j := 1 To Len(aSIX[i])
							If SIX->(FieldPos(aEstrutSIX[j])) > 0
								SIX->(FieldPut(FieldPos(aEstrutSIX[j]),aSIX[i,j]))
							EndIf
						Next j
						SIX->(dbCommit())
						SIX->(MsUnLock())
			
						If lDelInd
							TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
						Endif	

						AAdd( aAtualiza[2], aSIX[i] )

					EndIf
				EndIf
			Next i
			
			aSIX := {}
			
			__SetX31Mode(.F.)
			For i := 1 To Len(aArqUpd)
				If Select(aArqUpd[i]) > 0
					DbSelectArea(aArqUpd[i])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[i])
				If __GetX31Error()
					MsgAlert(__GetX31Trace())
					Aviso(STR0118,STR0119+ aArqUpd[i] + STR0120,{"OK"},2) //Atencao!###Ocorreu um erro desconhecido durante a atualizacao da tabela : ###. Verifique a integridade do dicionario e da tabela.###
				EndIf
			Next i

			//ATUALIZANDO O SX5 
			SX5->(DbSetOrder(1)) //--X5_FILIAL+X5_TABELA+X5_CHAVE
			For i := 1 To Len(aSX5)
				If !Empty(aSX5[i,1])
					If !SX5->(Msseek(xFilial('SX5') + PadR(aSX5[i,1],Len(SX5->X5_TABELA)) + PadR(aSX5[i,2],Len(SX5->X5_CHAVE))))
						RecLock("SX5",.T.)
						SX5->X5_FILIAL := xFilial('SX5')
					Else	
						RecLock("SX5",.F.)
					Endif	
					For j :=1 To Len(aSX5[i])
						If !Empty(SX5->(FieldName(FieldPos(aEstrutSX5[j]))))
							SX5->(FieldPut(FieldPos(aEstrutSX5[j]),aSX5[i,j]))
						EndIf
					Next j
					SX5->(dbCommit())
					SX5->(MsUnLock())
					
					AAdd( aAtualiza[4], aSX5[i] )					
					
				EndIf
			Next i
			
			aSX5 := {}
			
			//ATUALIZANDO O SX7 
			SX7->(DbSetOrder(1))	
			For i := 1 To Len(aSX7)
				If !Empty(aSX7[i][1])
					If !SX7->(Msseek( PadR(aSX7[i,1],Len(SX7->X7_CAMPO)) + aSX7[i,2] ))
						RecLock("SX7",.T.)
					Else	
						RecLock("SX7",.F.)
					Endif	
					For j :=1 To Len(aSX7[i])
						If !Empty(SX7->(FieldName(FieldPos(aEstrutSX7[j]))))
							SX7->(FieldPut(FieldPos(aEstrutSX7[j]),aSX7[i,j]))
						EndIf
					Next j
					SX7->(dbCommit())
					SX7->(MsUnLock())
					
					AAdd( aAtualiza[5], aSX7[i] )
					
				EndIf
			Next i
			
			aSX7 := {}
			
			//ATUALIZANDO O SXA 
			SXA->(DbSetOrder(1))
			For i := 1 To Len(aSXA)
				If !Empty(aSXA[i,1])
					If !SXA->(MsSeek( aSXA[i,1] + aSXA[i,2]))
						RecLock("SXA",.T.)
					Else	
						RecLock("SXA",.F.)
					Endif	
					For j :=1 To Len(aSXA[i])
						If !Empty(SXA->(FieldName(FieldPos(aEstrutSXA[j]))))
							SXA->(FieldPut(FieldPos(aEstrutSXA[j]),aSXA[i,j]))
						EndIf
					Next j
					SXA->(dbCommit())
					SXA->(MsUnLock())
					
					AAdd( aAtualiza[6], aSXA[i] )
					
				EndIf
			Next i	

			aSXA := {}

			//ATUALIZANDO O SXB 
			SXB->(DbSetOrder(1)) //--XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
			For i := 1 To Len(aSXB)
				If !Empty(aSXB[i,1])
					If !SXB->(MsSeek( PadR(aSXB[i,1],Len(SXB->XB_ALIAS)) + aSXB[i,2] + aSXB[i,3] + aSXB[i,4] ))
						RecLock("SXB",.T.)
					Else	
						RecLock("SXB",.F.)
					Endif	
					For j :=1 To Len(aSXB[i])
						If !Empty(SXB->(FieldName(FieldPos(aEstrutSXB[j]))))
							SXB->(FieldPut(FieldPos(aEstrutSXB[j]),aSXB[i,j]))
						EndIf
					Next j
					SXB->(dbCommit())
					SXB->(MsUnLock())
					
					AAdd( aAtualiza[7], aSXB[i] )
					
				EndIf
			Next i	

			aSXB := {}
			
			//--Rotinas de ajuste de base apos criacao de tabelas, campos e indices.
	        If Type("aTarefas[8]") == "A"
				For i := 1 To Len(aExcFun)
					cMesg := &(AllTrim(aExcFun[i]) + '()' )
					AAdd( aAtualiza[8], aExcFun[i] + ' - ' + cMesg )
				Next i
			EndIf

			//PROCESSA ATUALIZACOES - SX6
			SX6->(DbSetOrder(1))
			For i := 1 To Len(aSX6)
				If !SX6->(MsSeek(aSX6[i,1]+aSX6[i,2]))
					RecLock("SX6",.T.)
					lExistSX6 := .F.
				Else
					RecLock('SX6',.F.)
					lExistSX6 := .T.
				EndIf
				For j:=1 To Len(aSX6[i])
					If SX6->(FieldPos(aEstrutSX6[j])) > 0						
						If lExistSX6 .And. alltrim(Upper(aEstrutSX6[j])) == "X6_CONTEUD"
							AAdd( aExistSX6,{SX6->X6_FIL ,SX6->X6_VAR ,SX6->X6_TIPO ,STR0121,"","","","","",STR0122,"","",SX6->X6_CONTEUD} )
						Else					
							SX6->(FieldPut(FieldPos(aEstrutSX6[j]),aSX6[i,j]))
						EndIf
					EndIf
				Next j
				SX6->(dbCommit())
				SX6->(MsUnLock())
				If lExistSX6 
					AAdd(aAtualiza[9], aExistSX6[i] )
				Else
					AAdd(aAtualiza[9], aSX6[i] )
				EndIf
			Next i

			aSX6 := {}
			
			//ATUALIZANDO O SX1 
			SX1->(DbSetOrder(1))	
			For i := 1 To Len(aSX1)
				If !Empty(aSX1[i][1])
					If !SX1->(Msseek( PadR(aSX1[i,1],Len(SX1->X1_GRUPO)) + aSX1[i,2] ))
						RecLock("SX1",.T.)
					Else	
						RecLock("SX1",.F.)
					Endif	
					For j :=1 To Len(aSX1[i])
						If !Empty(SX1->(FieldName(FieldPos(aEstrutSX1[j]))))
							SX1->(FieldPut(FieldPos(aEstrutSX1[j]),aSX1[i,j]))
						EndIf
					Next j
					SX1->(dbCommit())
					SX1->(MsUnLock())
					
					AAdd( aAtualiza[10], aSX1[i] )
					
				EndIf
			Next i
			
			aSX1 := {}
			
			//ATUALIZANDO O SX9
			SX9->(DbSetOrder(2))
			For i := 1 To Len(aSX9)
				If !Empty(aSX9[i][1])
					If !SX9->(dbSeek(aSX9[i,1]+aSX9[i,2]+aSX9[i,3]+aSX9[i,4]))
						If AScan(aArqUpd, aSX9[i,1]) == 0
							aAdd(aArqUpd,aSX9[i,1])
						End
						RecLock("SX9",.T.)
					Else	
						If AScan(aArqUpd, aSX9[i,1]) == 0
							aAdd(aArqUpd,aSX9[i,1])
						End
						RecLock("SX9",.F.)
					Endif	
					
					For j :=1 To Len(aSX9[i])
						If !Empty(SX9->(FieldName(FieldPos(aEstrutSX9[j])))) .AND. aSX9[i,j] != NIL
							SX9->(FieldPut(FieldPos(aEstrutSX9[j]),aSX9[i,j]))
						EndIf
					Next j
					SX9->(dbCommit())
					SX9->(MsUnLock())
						
					AAdd( aAtualiza[11], aSX9[i] )					
				EndIf
			Next i	
			
			aSX9 := {}
			
			RpcClearEnv()			
			AAdd(aResumo, {aEmpresas[nEmpresa,2] + ' - ' + aEmpresas[nEmpresa,3] + ': ' + aEmpresas[nEmpresa,4], aAtualiza} )

		EndIf
	EndIf
Next

cLog := TAFViewLog( aResumo)

Return Nil


//------------------------------------------------------------------------
/*/{Protheus.doc} TAFAltSxs
Retorna Array com as informações que devem ser alteradas nos SX's


@author 	- Evandro dos Santos Oliveira
@since 	 	- 01/07/2015
@version 	- 1.0 

@param		cUpdate - Nome do Update que deve ser executado.
			aOrdem	 - Array com a tabela e proxima ordem do campo 

@return	Nil
@obs		
/*/
//-------------------------------------------------------------------------
Function TAFAltSxs(cUpdate, aOrdem)

Local aRet	:=	{ {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

/*
+--------------------------------------+
|   Estrutura do Array aRet:         	|
|											|
|	aRet[01] - Array com os dados SX2	|
|	aRet[02] - Array com os dados SIX	|
|	aRet[03] - Array com os dados SX3 	|
|	aRet[04] - Array com os dados SX5 	|
|	aRet[05] - Array com os dados SX6 	|
|	aRet[06] - Array com os dados SX7 	|
|	aRet[07] - Array com os dados SXA 	|
|	aRet[08] - Array com os dados SXB 	|
|	aRet[09] - Array com os dados SX1  |
|	aRet[10] - Array com os dados SX9  |
+--------------------------------------+
*/

aRet[1] := TAFAtuSX2( cUpdate )
aRet[2] := TAFAtuSIX( cUpdate )
aRet[3] := TAFAtuSX3( cUpdate, @aOrdem )
aRet[4] := TAFAtuSX5( cUpdate )
aRet[5] := TAFAtuSX6( cUpdate )
aRet[6] := TAFAtuSX7( cUpdate )
aRet[7] := TAFAtuSXA( cUpdate )
aRet[8] := TAFAtuSXB( cUpdate )
aRet[9] := TAFAtuSX1( cUpdate )
aRet[10] := TAFAtuSX9(cUpdate)	

//-- Atualizacao dos Helps
TAFAtuHlp( cUpdate )

Return( aRet )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSX2
Retorna os dados para atualizacao do SX2 conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSX2		Array com dados para atualizacao do SX2
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSX2( cUpdate )

Local aSX2		:=	{}
Local cPath	:=	""
Local cNome	:=	""

Do Case

	Case "TAF1180/0005" $ cUpdate

		cNome := SubStr( Posicione( "SX2", 1, "CAT", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAT", "X2_PATH" )

		AAdd( aSX2, {	"CAT",;								//Chave
						cPath,;								//Path
						"CAT" + cNome,;						//Nome do Arquivo
						"Dem. Result. Líq. Per. Fiscal",;	//Nome Port
						"",;									//Nome Esp
						"",;									//Nome Ing
						0,;										//Delete
						"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;									//TTS
						"",;									//Rotina
						"S" } )								//Pyme
						
	Case "TAF1180/0027" $ cUpdate

		cNome := SubStr( Posicione( "SX2", 1, "T26", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "T26", "X2_PATH" )

		AAdd( aSX2, {	"T26",;								    //Chave
						cPath,;								    //Path
						"T26" + cNome,;						    //Nome do Arquivo
						"Tributos Envolvidos no Planej.",;	    //Nome Port
						"",;									//Nome Esp
						"",;									//Nome Ing
						0,;										//Delete
						"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;									//TTS
						"",;									//Rotina
						"S" } )								    //Pyme

	Case "TAF1180/0034" $ cUpdate

		cNome := SubStr( Posicione( "SX2", 1, "T27", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "T27", "X2_PATH" )

		aAdd( aSX2, {	"T27",;								//Chave
						cPath,;								//Path
						"T27" + cNome,;						//Nome do Arquivo
						"Dec. Info. Oper. Relev. (DIOR)",;	//Nome Port
						"",;									//Nome Esp
						"",;									//Nome Ing
						0,;										//Delete
						"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;									//TTS
						"",;									//Rotina
						"S" } )								//Pyme

		cNome := SubStr( Posicione( "SX2", 1, "T28", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "T28", "X2_PATH" )
		
		aAdd( aSX2, {	"T28",;							//Chave
						cPath,;							//Path
						"T28" + cNome,;					//Nome do Arquivo
						"Tributos Vinculados a DIOR",;	//Nome Port
						"",;								//Nome Esp
						"",;								//Nome Ing
						0,;									//Delete
						"E",;								//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;								//TTS
						"",;								//Rotina
						"S" } )							//Pyme

		cNome := SubStr( Posicione( "SX2", 1, "T29", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "T29", "X2_PATH" )
		
		aAdd( aSX2, {	"T29",;								//Chave
						cPath,;								//Path
						"T29" + cNome,;						//Nome do Arquivo
						"Informacoes Periodo Anterior",;	//Nome Port
						"",;									//Nome Esp
						"",;									//Nome Ing
						0,;										//Delete
						"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;									//TTS
						"",;									//Rotina
						"S" } )								//Pyme

	Case "TAF1180/0047" $ cUpdate

		cNome := SubStr( Posicione( "SX2", 1, "CH5", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CH5", "X2_PATH" )

		aAdd( aSX2, {	"CH5",;															//Chave
						cPath,;															//Path
						"CH5" + cNome,;													//Nome do Arquivo
						"Plano de Contas Referencial",;									//Nome Port
						"Plan de Cuentas Referencial",;									//Nome Esp
						"Referential Accounts Plan",;									//Nome Ing
						0,;																	//Delete
						"E",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CH5_FILIAL+CH5_ID+CH5_IDCTAR+CH5_CODCUS+CH5_ANOCAL" } )	//Unique

		cNome := SubStr( Posicione( "SX2", 1, "CHH", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CHH", "X2_PATH" )

		aAdd( aSX2, {	"CHH",;															//Chave
						cPath,;															//Path
						"CHH" + cNome,;													//Nome do Arquivo
						"Subcontas Correlatas",;											//Nome Port
						"Subcuentas Correlatas",;										//Nome Esp
						"Correlated Subaccounts",;										//Nome Ing
						0,;																	//Delete
						"E",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CHH_FILIAL+CHH_ID+CHH_CODGRU+CHH_ANOCAL" } )					//Unique
	Case "TAF1180/0052" $ cUpdate
		cNome := SubStr( Posicione( "SX2", 1, "CAT", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAT", "X2_PATH" )
		aAdd( aSX2, {	"T0M",;															//Chave
						cPath,;															//Path
						"T0M" + cNome,;													//Nome do Arquivo
						"DEMONSTRATIVO DO LIVRO CAIXA ",;											//Nome Port
						"DEMONSTRATIVO DO LIVRO CAIXA",;										//Nome Esp
						"DEMONSTRATIVO DO LIVRO CAIXA",;										//Nome Ing
						0,;																	//Delete
						"E",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"T0M_DATA+T0M_NUMDOC+T0M_HIST" } )					//Unique

	Case "TAF1180/0056" $ cUpdate
		cNome := SubStr( Posicione( "SX2", 1, "CAX", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAX", "X2_PATH" )
		aAdd( aSX2, {	"CAX",;															//Chave
						cPath,;															//Path
						"CAX" + cNome,;													//Nome do Arquivo
						"Tipo de Combustivel Veicular  ",;								//Nome Port
						"Tipo de Combustible Vehicular ",;								//Nome Esp
						"Type of Car Fuel              ",;								//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAX_FILIAL+CAX_ID",; 											//Unique
						"C",;
						"C" } )											
		cNome := SubStr( Posicione( "SX2", 1, "CAJ", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAJ", "X2_PATH" )
		aAdd( aSX2, {	"CAJ",;															//Chave
						cPath,;															//Path
						"CAJ" + cNome,;													//Nome do Arquivo
						"Tipo de Veiculo               ",;								//Nome Port
						"Tipo de Vehiculo              ",;								//Nome Esp
						"Type of Vehicle               ",;								//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAJ_FILIAL+CAJ_ID",;											//Unique
						"C",;
						"C" } )											
						
	/*	cNome := SubStr( Posicione( "SX2", 1, "CAR", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAR", "X2_PATH" )
		aAdd( aSX2, {	"CAR",;															//Chave
						cPath,;															//Path
						"CAR" + cNome,;													//Nome do Arquivo
						"Metodo Avaliacao Estoque Final",;								//Nome Port
						"Metodo evaluacion stock final ",;								//Nome Esp
						"Eval Method End Inventory     ",;								//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"TAFA314",;														//Rotina
						"S",;																//Pyme
						"CAR_FILIAL+CAR_ID+CAR_INDAVA",; 									//Unique
						"C",;
						"C" } )*/											
						
		cNome := SubStr( Posicione( "SX2", 1, "CAL", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAL", "X2_PATH" )
		aAdd( aSX2, {	"CAL",;															//Chave
						cPath,;															//Path
						"CAL" + cNome,;													//Nome do Arquivo
						"Cor do Veiculo                ",;								//Nome Port
						"Color de Vehiculo             ",;								//Nome Esp
						"Color of Vehicle              ",;								//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAL_FILIAL+CAL_ID" ,;											//Unique
						"C",;
						"C" } )																
						
	Case "TAF1180/0058" $ cUpdate
		cNome := SubStr( Posicione( "SX2", 1, "CAX", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAX", "X2_PATH" )
		aAdd( aSX2, {	"CAX",;															//Chave
						cPath,;															//Path
						"CAX" + cNome,;													//Nome do Arquivo
						"Tipo de Combustivel Veicular  ",;								//Nome Port
						"Tipo de Combustible Vehicular ",;								//Nome Esp
						"Type of Car Fuel              ",;								//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;															//Rotina
						"S",;																//Pyme
						"CAX_FILIAL+CAX_ID",; 											//Unique
						"C",;
						"C" } )											
		cNome := SubStr( Posicione( "SX2", 1, "CAJ", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAJ", "X2_PATH" )
		aAdd( aSX2, {	"CAJ",;															//Chave
						cPath,;															//Path
						"CAJ" + cNome,;													//Nome do Arquivo
						"Tipo de Veiculo               ",;								//Nome Port
						"Tipo de Vehiculo              ",;								//Nome Esp
						"Type of Vehicle               ",;								//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAJ_FILIAL+CAJ_ID",;											//Unique
						"C",;
						"C" } )											
						
	/*	cNome := SubStr( Posicione( "SX2", 1, "CAR", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAR", "X2_PATH" )
		aAdd( aSX2, {	"CAR",;															//Chave
						cPath,;															//Path
						"CAR" + cNome,;													//Nome do Arquivo
						"Metodo Avaliacao Estoque Final",;								//Nome Port
						"Metodo evaluacion stock final ",;								//Nome Esp
						"Eval Method End Inventory     ",;								//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;														//Rotina
						"S",;																//Pyme
						"CAR_FILIAL+CAR_ID+CAR_INDAVA",; 									//Unique
						"C",;
						"C" } )	*/										
						
		cNome := SubStr( Posicione( "SX2", 1, "CAL", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAL", "X2_PATH" )
		aAdd( aSX2, {	"CAL",;															//Chave
						cPath,;															//Path
						"CAL" + cNome,;													//Nome do Arquivo
						"Cor do Veiculo                ",;								//Nome Port
						"Color de Vehiculo             ",;								//Nome Esp
						"Color of Vehicle              ",;								//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAL_FILIAL+CAL_ID" ,;											//Unique
						"C",;
						"C" } )	

	Case "TAF1180/0059" $ cUpdate
		cNome := SubStr( Posicione( "SX2", 1, "C5G", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "C5G", "X2_PATH" )
		aAdd( aSX2, {	"C5G",;															//Chave
						cPath,;															//Path
						"C5G" + cNome,;													//Nome do Arquivo
						"Ap. Crdto Extemp. Doc.Fiscais ",;								//Nome Port
						"Ap. Crdto Extemp. Doc.Fiscales",;								//Nome Esp
						"Tax Doc.Unt.Crd.Calc.         ",;										//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"C5G_FILIAL+C5G_ID+C5G_CDPAR+C5G_CODMOD+C5G_SER+C5G_NUMDOC+DTOS(C5G_DTOPER)"	} )								
	Case "TAF1180/0063" $ cUpdate
		cNome := SubStr( Posicione( "SX2", 1, "CAR", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAR", "X2_PATH" )
		aAdd( aSX2, {	"CAR",;															//Chave
						cPath,;															//Path
						"CAR" + cNome,;													//Nome do Arquivo
						"Metodo Avaliacao Estoque Final",;								//Nome Port
						"Metodo evaluacion stock final ",;								//Nome Esp
						"Eval Method End Inventory     ",;								//Nome Ing
						0,;																	//Delete
						"E",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAR_FILIAL+CAR_ID+CAR_INDAVA",; 								//Unique
						"E",;
						"E" } )
		cNome := SubStr( Posicione( "SX2", 1, "CHB", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CHB", "X2_PATH" )
		aAdd( aSX2, {	"CHB",;															//Chave
						cPath,;															//Path
						"CHB" + cNome,;													//Nome do Arquivo
						"Partidas do Lancamento",;										//Nome Port
						"Partidas do Lancamento",;										//Nome Esp
						"Partidas do Lancamento",;										//Nome Ing
						0,;																	//Delete
						"E",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CHB_FILIAL+CHB_ID+CHB_CODCTA+CHB_CODCUS+CHB_NUMARQ" } )	//Unique
	
	Case "TAF1180/0066" $ cUpdate
		cNome := SubStr( Posicione( "SX2", 1, "CHH", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CHH", "X2_PATH" )
		aAdd( aSX2, {	"CHH",;															//Chave
						cPath,;															//Path
						"CHH" + cNome,;													//Nome do Arquivo
						"Subcontas Correlatas",;											//Nome Port
						"Subcuentas Correlatas",;										//Nome Esp
						"Correlated Subaccounts",;										//Nome Ing
						0,;																	//Delete
						"E",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CHH_FILIAL+CHH_ID+CHH_CNTCOR+CHH_ANOCAL" } )					//Unique
						
	Case "TAF1180/0071" $ cUpdate
		cNome := SubStr( Posicione( "SX2", 1, "C4E", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "C4E", "X2_PATH" )
		aAdd( aSX2, {	"C4E",;															//Chave
						cPath,;															//Path
						"C4E" + cNome,;													//Nome do Arquivo
						"PIS/Cofins diferida per. Ant. ",;								//Nome Port
						"PIS/Cofins aplazada por. Ant. ",;								//Nome Esp
						"Prev. Per. Deferred PIS/Cofins",;								//Nome Ing
						0,;																	//Delete
						"E",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;														      	//Rotina
						"S",;																//Pyme
						"C4E_FILIAL+C4E_ID" } )											//Unique						
						
	Case "TAF1180/0074" $ cUpdate
		
		cNome := SubStr( Posicione( "SX2", 1, "CAJ", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAJ", "X2_PATH" )
		aAdd( aSX2, {	"CAJ",;															//Chave
						cPath,;															//Path
						"CAJ" + cNome,;													//Nome do Arquivo
						"Tipo de Veiculo",;												//Nome Port
						"Tipo de Vehiculo",;												//Nome Esp
						"Type of Vehicle",;												//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;														     	//Rotina
						"S",;																//Pyme
						"CAJ_FILIAL+CAJ_ID",;											//Unique
						"C",;
						"C" } )	
	
		cNome := SubStr( Posicione( "SX2", 1, "CAX", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAX", "X2_PATH" )
		aAdd( aSX2, {	"CAX",;															//Chave
						cPath,;															//Path
						"CAX" + cNome,;													//Nome do Arquivo
						"Tipo de Combustivel Veicular",;								//Nome Port
						"Tipo de Combustible Vehicular",;								//Nome Esp
						"Type of Car Fuel",;												//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAX_FILIAL+CAX_ID",;											//Unique
						"C",;
						"C" } )	

		cNome := SubStr( Posicione( "SX2", 1, "CAL", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAL", "X2_PATH" )
		aAdd( aSX2, {	"CAL",;															//Chave
						cPath,;															//Path
						"CAL" + cNome,;													//Nome do Arquivo
						"Cor do Veiculo",;												//Nome Port
						"Color de Vehiculo",;											//Nome Esp
						"Color of Vehicle",;												//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAL_FILIAL+CAL_ID",;											//Unique
						"C",;
						"C" } )	

		cNome := SubStr( Posicione( "SX2", 1, "CAK", "X2_ARQUIVO" ), 4, 5 )
		cPath := Posicione( "SX2", 1, "CAK", "X2_PATH" )
		aAdd( aSX2, {	"CAK",;															//Chave
						cPath,;															//Path
						"CAK" + cNome,;													//Nome do Arquivo
						"Especie de Veiculo",;											//Nome Port
						"Especie de Vehiculo",;											//Nome Esp
						"Class of Vehicle",;												//Nome Ing
						0,;																	//Delete
						"C",;																//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;																//TTS
						"",;																//Rotina
						"S",;																//Pyme
						"CAK_FILIAL+CAK_ID",;											//Unique
						"C",;
						"C" } )	
	
	EndCase

Return( aSX2 )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSIX
Retorna os dados para atualizacao do SIX conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSIX		Array com dados para atualizacao do SX2
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSIX(cUpdate)

Local aSIX := {}
	
Do Case
	
	Case "TAF1180/0006" $ cUpdate
 
 /*		aadd(aSIX,{"CFQ",; 													//Indice
					"2",;                  									//Ordem
					"CFQ_FILIAL+DTOS(CFQ_PERIOD)+CFQ_TIPEXT+CFQ_PAIS",;	//Chave
					"Periodo + Tipo + Pais",; 								//Descricao Port.
					"",;														//Descricao Spa.
					"",;														//Descricao Eng.
					"S",;														//Proprietario
					"",; 														//F3
					"",; 														//NickName
					"S"})														//ShowPesq  */
					
	Case "TAF1180/0008" $ cUpdate
 
 		aadd(aSIX,{"C86",; 													//Indice
					"3",;                  									//Ordem
					"C86_FILIAL+C86_DESCRI",;								//Chave
					"Desc.Tp.Bair",;			 								//Descricao Port.
					"",;														//Descricao Spa.
					"",;														//Descricao Eng.
					"S",;														//Proprietario
					"",; 														//F3
					"",; 														//NickName
					"S"})														//ShowPesq
					
					
	Case "TAF1180/0016" $ cUpdate
 
 		aadd(aSIX,{"CFQ",; 																				//Indice
					"2",;                  																//Ordem
					"CFQ_FILIAL+DTOS(CFQ_PERIOD)+CFQ_TIPEXT+CFQ_PAIS+CFQ_FORMA+CFQ_NATOPE ",;		//Chave
					"Periodo + Tipo",;			 														//Descricao Port.
					"Periodo + Tipo",;																	//Descricao Spa.
					"Period + Type",;																		//Descricao Eng.
					"S",;																					//Proprietario
					"",; 																					//F3
					"",; 																					//NickName
					"S"})																					//ShowPesq

	Case "TAF1180/0021" $ cUpdate

		aAdd( aSIX, {	"CFR",;														//Indice
						"2",;															//Ordem
						"CFR_FILIAL+DTOS(CFR_PERIOD)+CFR_CODCTA+CFR_TRIBUT",;	//Chave
						"Período + Cód Conta + Tributo",;							//Descricao Port.
						"Período + Cód Cuenta + Tributo",;							//Descricao Spa.
						"Period + Account Code + Tax",;								//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq
	
	Case "TAF1180/0027" $ cUpdate

		aAdd( aSIX, {	"T26",;														//Indice
						"1",;													    //Ordem
						"T26_FILIAL+T26_ID",;										//Chave
						"Id",;														//Descricao Port.
						"Id",;														//Descricao Spa.
						"Id",;														//Descricao Eng.
						"S",;														//Proprietario
						"",;														//F3
						"",;														//NickName
						"S" } )														//ShowPesq
						
		aAdd( aSIX, {	"T26",;														//Indice
						"2",;													    //Ordem
						"T26_FILIAL+T26_CODIGO",;									//Chave
						"Código",;													//Descricao Port.
						"Código",;													//Descricao Spa.
						"Código",;													//Descricao Eng.
						"S",;														//Proprietario
						"",;														//F3
						"",;														//NickName
						"S" } )														//ShowPesq
						
		aAdd( aSIX, {	"T26",;														//Indice
						"3",;													    //Ordem
						"T26_FILIAL+T26_DESCRI",;									//Chave
						"Descrição",;												//Descricao Port.
						"Descrição",;												//Descricao Spa.
						"Descrição",;												//Descricao Eng.
						"S",;														//Proprietario
						"",;														//F3
						"",;														//NickName
						"S" } )														//ShowPesq

	Case  "TAF1180/0028" $ cUpdate
	
		aAdd( aSIX, {	"CFK",;																											//Indice
						"2",;																												//Ordem
						"CFK_FILIAL+DTOS(CFK_PERIOD)+CFK_IDBENF+CFK_IDINDP+CFK_ATOCON+DTOS(CFK_VIGINI)+DTOS(CFK_VIGFIM)",;	//Chave
						"Períod + ID Benef Fis + ID Ind Proj + Ato Conces. + Ini Vigencia + Fim Vigencia",;						//Descricao Port.
						"Periodo + ID Benef Fis + ID Ind Proye + Acto Conce + Ini Vigencia + Fin Vigencia",;		   			//Descricao Spa.
						"Period  + Tax Ben. ID + Proj Ind ID + Dealer Act + Effectv St + Effectv End",;					  		//Descricao Eng.
						"S",;																												//Proprietario
						"",;																												//F3
						"",;																												//NickName
						"S" } )																											//ShowPesq

	Case "TAF1180/0034" $ cUpdate

		aAdd( aSIX, {	"T27",;					//Indice
						"1",;						//Ordem
						"T27_FILIAL+T27_ID",;	//Chave
						"ID",;						//Descricao Port.
						"",;						//Descricao Spa.
						"",;						//Descricao Eng.
						"S",;						//Proprietario
						"",;						//F3
						"",;						//NickName
						"S" } )					//ShowPesq

		aAdd( aSIX, {	"T27",;											//Indice
						"2",;												//Ordem
						"T27_FILIAL+DTOS(T27_PERIOD)+T27_NUMDOS",;	//Chave
						"Período + Núm e-Dossiê",;						//Descricao Port.
						"",;												//Descricao Spa.
						"",;												//Descricao Eng.
						"S",;												//Proprietario
						"",;												//F3
						"",;												//NickName
						"S" } )											//ShowPesq

		aAdd( aSIX, {	"T28",;											//Indice
						"1",;												//Ordem
						"T28_FILIAL+T28_ID+T28_IDCODT+T28_ANOTRB",;	//Chave
						"ID + ID Cod Trib + Ano Tributo",;				//Descricao Port.
						"",;												//Descricao Spa.
						"",;												//Descricao Eng.
						"S",;												//Proprietario
						"",;												//F3
						"",;												//NickName
						"S" } )											//ShowPesq

		aAdd( aSIX, {	"T28",;									//Indice
						"2",;										//Ordem
						"T28_FILIAL+T28_IDCODT+T28_ANOTRB",;	//Chave
						"ID Cod Trib + Ano Tributo",;			//Descricao Port.
						"",;										//Descricao Spa.
						"",;										//Descricao Eng.
						"S",;										//Proprietario
						"",;										//F3
						"",;										//NickName
						"S" } )									//ShowPesq

		aAdd( aSIX, {	"T29",;					//Indice
						"1",;						//Ordem
						"T29_FILIAL+T29_ID",;	//Chave
						"ID",;						//Descricao Port.
						"",;						//Descricao Spa.
						"",;						//Descricao Eng.
						"S",;						//Proprietario
						"",;						//F3
						"",;						//NickName
						"S" } )					//ShowPesq

		aAdd( aSIX, {	"T29",;												//Indice
						"2",;													//Ordem
						"T29_FILIAL+DTOS(T29_PERIOD)+DTOS(T29_DTLUCL)",;	//Chave
						"Período + Dt Apur Luc",;							//Descricao Port.
						"",;													//Descricao Spa.
						"",;													//Descricao Eng.
						"S",;													//Proprietario
						"",;													//F3
						"",;													//NickName
						"S" } )												//ShowPesq

	Case "TAF1180/0035" $ cUpdate

		aAdd( aSIX, {	"CEM",;					//Indice
						"2",;						//Ordem
						"CEM_FILIAL+DTOS(CEM_PERIOD)+CEM_PAIS+CEM_PESSOA+CEM_NOMEMP+CEM_IDQUAL",;	//Chave
						"Periodo + Cod.Pais + Fisica/Jurid + Nome/Empres + ID.Qualific",;						//Descricao Port.
						"",;						//Descricao Spa.
						"",;						//Descricao Eng.
						"S",;						//Proprietario
						"",;						//F3
						"",;						//NickName
						"S" } )					//ShowPesq

	Case "TAF1180/0041" $ cUpdate
	
		aAdd( aSIX, {	"C8R",;						//Indice
						"6",;						//Ordem
						"C8R_FILIAL+C8R_DESRUB",;	//Chave
						"Filial + Desc.Rub",;		//Descricao Port.
						"",;						//Descricao Spa.
						"",;						//Descricao Eng.
						"S",;						//Proprietario
						"",;						//F3
						"",;						//NickName
						"S" } )						//ShowPesq
						
	Case "TAF1180/0045" $ cUpdate
	
		aAdd( aSIX, {	"C46",;					//Indice
						"3",;					//Ordem
						"C46_FILIAL+C46_ID",;	//Chave
						"",;					//Descricao Port.
						"",;					//Descricao Spa.
						"",;					//Descricao Eng.
						"",;					//Proprietario
						"",;					//F3
						"",;					//NickName
						"",;					//ShowPesq
						.T. } )					//Indica que o indice deve ser excluido ( preciso passar ORDEM e CHAVE obrigatoriamente )
		
		aAdd( aSIX, {	"C49",;					//Indice
						"6",;					//Ordem
						"C49_FILIAL+C49_ID",;	//Chave
						"",;					//Descricao Port.
						"",;					//Descricao Spa.
						"",;					//Descricao Eng.
						"",;					//Proprietario
						"",;					//F3
						"",;					//NickName
						"",;					//ShowPesq
						.T. } )					//Indica que o indice deve ser excluido ( preciso passar ORDEM e CHAVE obrigatoriamente )

	Case "TAF1180/0046" $ cUpdate
	
		aAdd( aSIX, {	"C9V",;						//Indice
						"9",;						//Ordem
						"C9V_FILIAL+C9V_NOME+C9V_ATIVO",;		//Chave
						"Filial + Nome",;		//Descricao Port.
						"",;						//Descricao Spa.
						"",;						//Descricao Eng.
						"S",;						//Proprietario
						"",;						//F3
						"",;						//NickName
						"S" } )						//ShowPesq

	Case "TAF1180/0047" $ cUpdate

		aAdd( aSIX, { "CH5",;														//Indice
						"1",;															//Ordem
						"CH5_FILIAL+CH5_ID+CH5_IDCTAR+CH5_CODCUS+CH5_ANOCAL",;	//Chave
						"ID + ID Cta Ref + C. de Custo + Ano Calend.",;			//Descricao Port.
						"ID + ID Cta Ref + C. de Costo",;							//Descricao Spa.
						"ID + Ref Acct ID + Cost Center",;							//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq

		aAdd( aSIX, { "CH5",;														//Indice
						"2",;															//Ordem
						"CH5_FILIAL+CH5_IDCTAR+CH5_CODCUS+CH5_ANOCAL",;			//Chave
						"ID Cta Ref + C. de Custo + Ano Calend.",;				//Descricao Port.
						"ID Cta Ref + C. de Costo",;								//Descricao Spa.
						"Ref Acct ID + Cost Center",;								//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq

		aAdd( aSIX, { "CH5",;														//Indice
						"3",;															//Ordem
						"CH5_FILIAL+CH5_ID+CH5_ANOCAL",;							//Chave
						"ID + Ano Calend.",;											//Descricao Port.
						"",;															//Descricao Spa.
						"",;															//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq
		/* Marcado como comentário pois o "TAF1180/0066" já corrige o problema 
		aAdd( aSIX, { "CHH",;														//Indice
						"1",;															//Ordem
						"CHH_FILIAL+CHH_ID+CHH_CODGRU+CHH_ANOCAL",;				//Chave
						"ID + Cod. Grupo + Ano Calend.",;							//Descricao Port.
						"ID + Cod. Grupo",;											//Descricao Spa.
						"ID + Cod. Group",;											//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq

		aAdd( aSIX, { "CHH",;														//Indice
						"2",;															//Ordem
						"CHH_FILIAL+CHH_CODGRU+CHH_ANOCAL",;						//Chave
						"Cod. Grupo + Ano Calend.",;								//Descricao Port.
						"Cod. Grupo",;												//Descricao Spa.
						"Cod. Group",;												//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq
		*/
		aAdd( aSIX, { "CHH",;														//Indice
						"4",;															//Ordem
						"CHH_FILIAL+CHH_ID+CHH_ANOCAL",;							//Chave
						"ID + Ano Calend.",;											//Descricao Port.
						"",;															//Descricao Spa.
						"",;															//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq
	Case "TAF1180/0052" $ cUpdate
		aAdd( aSIX, { "T0M",;														//Indice
						"1",;															//Ordem
						"T0M_FILIAL+T0M_ID",;							//Chave
						"ID",;											//Descricao Port.
						"ID",;															//Descricao Spa.
						"ID",;															//Descricao Eng.
						"U",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq
		aAdd( aSIX, { "T0M",;														//Indice
						"2",;															//Ordem
						"T0M_FILIAL+T0M_DATA+T0M_NUMDOC+T0M_HIST",;							//Chave
						"Dt. Ent. Sai+Num Document+Historico",;											//Descricao Port.
						"Dt. Ent. Sai+Num Document+Historico",;															//Descricao Spa.
						"Dt. Ent. Sai+Num Document+Historico",;															//Descricao Eng.
						"U",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq
		aAdd( aSIX, { "CFY",;														//Indice
						"3",;															//Ordem
						"CFY_FILIAL+CFY_NIF+CFY_CNPJ",;           								//Chave
						"NIF+CNPJ Invest.",;											//Descricao Port.
						"NIF+CNPJ Invest.",;											//Descricao Spa.
						"NIF+CNPJ Invest.",;											//Descricao Eng.
						"U",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )														//ShowPesq

	Case "TAF1180/0063" $ cUpdate
		aAdd( aSIX, { "CGM",;														//Indice
						"2",;															//Ordem
						"CGM_FILIAL+DTOS(CGM_PERIOD)+DTOS(CGM_INCSOC)+CGM_PAIS+CGM_QUASOC+CGM_CPFCNP",;           								//Chave
						"Periodo + Dt Inc Soc + Pais + Qualif Socio + CNPJ ou CPF",;		//Descricao Port.
						"Periodo + Dt Inc Soc + Pais + Qualif Socio + CNPJ ou CPF",;		//Descricao Spa.
						"Periodo + Dt Inc Soc + Pais + Qualif Socio + CNPJ ou CPF",;		//Descricao Eng.
						"U",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )
		
	Case "TAF1180/0065" $ cUpdate
		aAdd( aSIX, { "CGH",;														//Indice
						"2",;															//Ordem
						"CGH_FILIAL+DTOS(CGH_PERIOD)+CGH_CNPJ+CGH_IDCNAE ",;           								//Chave
						"Periodo + CNPJ Estab + CNAE",;		//Descricao Port.
						"Periodo + RCPJ Estab + CNAE",;		//Descricao Spa.
						"Period + Site CrpTxRg + CNAE",;		//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"" } )
						
	Case "TAF1180/0066" $ cUpdate
		aAdd( aSIX, { "CHH",;														//Indice
						"1",;															//Ordem
						"CHH_FILIAL+CHH_ID+CHH_CNTCOR+CHH_ANOCAL",;           	//Chave
						"ID + Conta + Ano",;		//Descricao Port.
						"ID + Cuenta + Ano",;		//Descricao Spa.
						"ID + Account + Year",;		//Descricao Eng.
						"S",;															//Proprietario
						"",;															//F3
						"",;															//NickName
						"S" } )
						
	Case "TAF1180/0070" $ cUpdate
	
		aAdd( aSIX, {	"T04",;										//Indice
						"6",;										//Ordem
						"T04_FILIAL+T04_DESCRI+T04_CODIGO",;		//Chave
						"",;										//Descricao Port.
						"",;										//Descricao Spa.
						"",;										//Descricao Eng.
						"",;										//Proprietario
						"",;										//F3
						"",;										//NickName
						"",;										//ShowPesq
						.T. } )										//Indica que o indice deve ser excluido ( preciso passar ORDEM e CHAVE obrigatoriamente )

	Case "TAF1180/0078" $ cUpdate
		aAdd( aSIX, {	"C8R",;										//Indice
						"7",;										//Ordem
						"C8R_FILIAL+C8R_CODRUB+C8R_DTINI+C8R_IDTBRU+C8R_ATIVO",;		//Chave
						"",;										//Descricao Port.
						"",;										//Descricao Spa.
						"",;										//Descricao Eng.
						"",;										//Proprietario
						"",;										//F3
						"",;										//NickName
						""})										//ShowPesq
						 

		aAdd( aSIX, {	"C8R",;										//Indice
						"8",;										//Ordem
						"C8R_FILIAL+C8R_CODRUB+C8R_DTINI+C8R_DTFIN+C8R_IDTBRU+C8R_ATIVO",;		//Chave
						"",;										//Descricao Port.
						"",;										//Descricao Spa.
						"",;										//Descricao Eng.
						"",;										//Proprietario
						"",;										//F3
						"",;										//NickName
						""})										//ShowPesq

	EndCase

Return( aSIX )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSX3
Retorna os dados para atualizacao do SX3 conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSX3		Array com dados para atualizacao do SX3
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSX3( cUpdate, aOrdem )

Local aSX3	:=	{}
Local cTraco := '+" - "+'

Do Case

	Case "TAF1180/0002" $ cUpdate

		aAdd( aSX3, {	"CAX",;							//Arquivo
						"02",;								//Ordem
						"CAX_ID",;							//Campo
						"C",;								//Tipo
						6,;									//Tamanho
						0,;									//Decimal
						"ID",;								//Titulo
						"ID",;								//Titulo SPA
						"ID",;								//Titulo ENG
						"Identificador do Registro",;	//Descricao
						"Identificador de Registro",;	//Descricao SPA
						"Record Identifier",;			//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'GetSx8Num("CAX","CAX_ID")',;	//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"V",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

	Case "TAF1180/0004" $ cUpdate				
		Aadd(aSX3,{	"CEP",;							//Arquivo
						"05",;								//Ordem
						"CEP_DCTA",;							//Campo
						"C",;								//Tipo
						220,;									//Tamanho
						0,;				   					//Decimal
						"Descr Cta B ",;								//Titulo
						"Descr Cta B ",;								//Titulo SPA
						"B Acc Descr ",;								//Titulo ENG
						"Descr Conta Contrapartida",;	//Descricao
						"Descr Cuenta Parte B     ",;	//Descricao SPA
						"Account Descr Part B     ",;			//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'Iif(!INCLUI .and. !Empty(CEP->CEP_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEP->CEP_IDCTA,"CFR_DCODCT"),"")                      ',;	//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"V",;								//VISUAL
						"V",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME			
						
			Aadd(aSX3,{	"CET",;							//Arquivo
						"10",;								//Ordem
						"CET_DCTACP",;							//Campo
						"C",;								//Tipo
						220,;									//Tamanho
						0,;				   					//Decimal
						"Desc Cta Con",;								//Titulo
						"Descr Cta Contrapartida  ",;								//Titulo SPA
						"Desc Cta Con",;								//Titulo ENG
						"Descr Conta Parte B      ",;	//Descricao
						"Descr Cta Contrapartida  ",;	//Descricao SPA
						"Account Descr Part B     ",;			//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'Iif(!INCLUI .and. !Empty(CET->CET_IDCTAC),Posicione("CFR",1,xFilial("CFR")+CET->CET_IDCTAC,"CFR_DCODCT"),"")                    ',;	//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"’A",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"V",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME		
															
			Aadd(aSX3,{	"CET",;							//Arquivo
						"05",;								//Ordem
						"CET_DCTA",;							//Campo
						"C",;								//Tipo
						220,;									//Tamanho
						0,;				   					//Decimal
						"Desc Cta Lan",;								//Titulo
						"Desc Cta Ast",;								//Titulo SPA
						"",;								//Titulo ENG
						"Descr. Conta Lancamento  ",;	//Descricao
						"Descr. Cuenta asiento    ",;	//Descricao SPA
						"",;			//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'Iif(!INCLUI .and. !Empty(CET->CET_IDCTA),Posicione("CFR",1,xFilial("CFR")+CET->CET_IDCTA,"CFR_DCODCT"),"")                      ',;	//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"V",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME	
						
			Aadd(aSX3,{	"CHS",;							//Arquivo
						"05",;								//Ordem
						"CHS_DCTA",;							//Campo
						"C",;								//Tipo
						220,;									//Tamanho
						0,;				   					//Decimal
						"Desc Cta Lan",;								//Titulo
						"Desc Cta Ast",;								//Titulo SPA
						"",;								//Titulo ENG
						"Descr. Conta Lancamento  ",;	//Descricao
						"Descr. Cuenta asiento    ",;	//Descricao SPA
						"",;			//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'Iif(!INCLUI .and. !Empty(CHS->CHS_IDCTA),Posicione("CFR",1,xFilial("CFR")+CHS->CHS_IDCTA,"CFR_DCODCT"),"")',;	//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"V",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME
						
			Aadd(aSX3,{	"CEV",;							//Arquivo
						"05",;								//Ordem
						"CEV_DCTA",;							//Campo
						"C",;								//Tipo
						220,;									//Tamanho
						0,;				   					//Decimal
						"Desc Cta Lan",;								//Titulo
						"Desc Cta Ast",;								//Titulo SPA
						"",;								//Titulo ENG
						"Descr. Conta Lancamento  ",;	//Descricao
						"Descr. Cuenta asiento    ",;	//Descricao SPA
						"",;			//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'Iif(!INCLUI .and. !Empty(CEV->CEV_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEV->CEV_IDCTA,"CFR_DCODCT"),"")',;	//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"V",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME														
						
	Case "TAF1180/0005" $ cUpdate

		aAdd( aSX3, {	"CHD",;																						//Arquivo
						"18",;																							//Ordem
						"CHD_TIPESC",;																				//Campo
						"C",;																							//Tipo
						1,;																								//Tamanho
						0,;																								//Decimal
						"Tp Escrit",;																					//Titulo
						"Tp.Contab.",;																				//Titulo SPA
						"Reg Type",;																					//Titulo ENG
						"Tipo de Escrituração",;																		//Descricao
						"Tipo de contabilidad",;																		//Descricao SPA
						"Registration Type",;																		//Descricao ENG
						"@!",;																							//Picture
						"Pertence(' 12')",;																			//VALID
						"€€€€€€€€€€€€€€ ",;																			//USADO
						"",;																							//RELACAO
						"",;																							//F3
						1,;																								//NIVEL
						"„€",;																							//RESERV
						"",;																							//CHECK
						"",;																							//TRIGGER
						"",;																							//PROPRI
						"S",;																							//BROWSE
						"A",;																							//VISUAL
						"R",;																							//CONTEXT
						"",;																							//OBRIGAT
						"",;																							//VLDUSER
						"1=Livro Caixa ou Sem Escrituração ou Não obrigadas a entregar a ECD;2=Contábil",;	//CBOX
						"",;																							//CBOX SPA
						"",;																							//CBOX ENG
						"",;																							//PICTVAR
						"",;																							//WHEN
						"",;																							//INIBRW
						"",;																							//SXG
						"",;																							//FOLDER
						"S" } )																						//PYME

		aAdd( aSX3, {	"CHF",;																															//Arquivo
						"14",;																																//Ordem
						"CHF_MTDCTL",;																													//Campo
						"C",;																																//Tipo
						1,;																																	//Tamanho
						0,;																																	//Decimal
						"Método Ctl",;																													//Titulo
						"Metodo Ctl",;																													//Titulo SPA
						"Control Mode",;																													//Titulo ENG
						"Método de Controle",;																											//Descricao
						"Metodo de control",;																											//Descricao SPA
						"Control Mode",;																													//Descricao ENG
						"@!",;																																//Picture
						'Pertence(" 123456")',;																											//VALID
						"€€€€€€€€€€€€€€ ",;																												//USADO
						"",;																																//RELACAO
						"",;																																//F3
						1,;																																	//NIVEL
						"…€",;																																//RESERV
						"",;																																//CHECK
						"",;																																//TRIGGER
						"",;																																//PROPRI
						"S",;																																//BROWSE
						"A",;																																//VISUAL
						"R",;																																//CONTEXT
						"",;																																//OBRIGAT
						"",;																																//VLDUSER
						"1=Contr.;2=Contr.,art.169;3=Não contr.,art.169;4=Não contr.,s/ajustes;5=Sem contr.;6=Contr.subcta em 01/01/2015",;	//CBOX
						"",;																																//CBOX SPA
						"",;																																//CBOX ENG
						"",;																																//PICTVAR
						"",;																																//WHEN
						"",;																																//INIBRW
						"",;																																//SXG
						"",;																																//FOLDER
						"S" } )																															//PYME

		aAdd( aSX3, {	"CH6",;							//Arquivo
						"04",;								//Ordem
						"CH6_CODIGO",;					//Campo
						"C",;								//Tipo
						5,;									//Tamanho
						0,;									//Decimal
						"Código",;							//Titulo
						"Codigo",;							//Titulo SPA
						"Code",;							//Titulo ENG
						"Código de Lancamento ECF",;	//Descricao
						"Codigo de Asiento ECF",;		//Descricao SPA
						"ECF Transaction Code",;			//Descricao ENG
						"@!",;								//Picture
						"xFunVld(2)",;					//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"CGM",;																//Arquivo
						"17",;																	//Ordem
						"CGM_QUALEG",;														//Campo
						"C",;																	//Tipo
						2,;																		//Tamanho
						0,;																		//Decimal
						"Qlf Rep Leg",;														//Titulo
						"Clf Rep Leg",;														//Titulo SPA
						"Leg Rep Qlf",;														//Titulo ENG
						"Qual. Representante Legal",;										//Descricao
						"Cal. Representante Legal",;										//Descricao SPA
						"Legal Representative Qual",;										//Descricao ENG
						"@!",;																	//Picture
						'Pertence("  |01|02|03|04|05|06")',;								//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"01=Procurador;02=Curador;03=Mãe;04=Pai;05=Tutor;06=Outro",;	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME
						
	Case "TAF1180/0010" $ cUpdate		
	
			aAdd( aSX3, {	"CM4",;															//Arquivo
						"04",;																	//Ordem
						"CM4_TRABAL",;														//Campo
						"C",;																	//Tipo
						6,;																		//Tamanho
						0,;																		//Decimal
						"Id.Trab.",;															//Titulo
						"Id.Trab.",;															//Titulo SPA
						"Worker Id",;															//Titulo ENG
						"Id. do Trabalhador",;												//Descricao
						"Id. del trabajador",;												//Descricao SPA
						"Worker Ind",;														//Descricao ENG
						"@!",;																	//Picture
						'XFUNVldCmp("C9V",,,,2,) .And. XFUNVldUni("CM4",2, M->CM4_TRABAL+DTOS(M->CM4_DTAVIS)+DTOS(M->CM4_DTINI)+ DTOS(M->CM4_DTFIM))',;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"C9VA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME
						
			aAdd( aSX3, {	"CM4",;															//Arquivo
						"05",;																	//Ordem
						"CM4_DTRABA",;														//Campo
						"C",;																	//Tipo
						220,;																	//Tamanho
						0,;																		//Decimal
						"Nome do Trab",;														//Titulo
						"Nombre Trab.",;														//Titulo SPA
						"Work Name",;															//Titulo ENG
						"Nome do Trabalhador",;												//Descricao
						"Nombre del trabajador",;											//Descricao SPA
						"Worker Name",;														//Descricao ENG
						"@!",;																	//Picture
						'',;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"XFUNRelac(48,'CM4_TRABAL')",;										//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"V",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME
						
	Case "TAF1180/0011" $ cUpdate
	
			aAdd( aSX3, {	"C3M",;															//Arquivo
						"07",;																	//Ordem
						"C3M_DCODMO",;														//Campo
						"C",;																	//Tipo
						220,;																	//Tamanho
						0,;																		//Decimal
						"Descr Modelo",;														//Titulo
						"Descr Modelo",;														//Titulo SPA
						"Model  Descr",;														//Titulo ENG
						"Descricao do Modelo",;												//Descricao
						"Descripcion del Modelo",;											//Descricao SPA
						"Model Description",;												//Descricao ENG
						"@!",;																	//Picture
						'',;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"XFUNRelac(44,'C3M_CODMOD')",;										//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"V",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME
					
			aAdd( aSX3, {	"C20",;															//Arquivo
						"04",;																	//Ordem
						"C20_DCODMO",;														//Campo
						"C",;																	//Tipo
						220,;																	//Tamanho
						0,;																		//Decimal
						"Descr Modelo",;														//Titulo
						"Descr Modelo",;														//Titulo SPA
						"Template Des",;														//Titulo ENG
						"Descr. Modelo Doc. Fis.",;												//Descricao
						"Descr. Modelo Doc. Fis.",;											//Descricao SPA
						"Tax Doc Template Desc.",;												//Descricao ENG
						"@!",;																	//Picture
						'',;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"XFUNRelac(44,'C20_CODMOD')",;										//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"",;																	//BROWSE
						"V",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME					

	Case "TAF1180/0012" $ cUpdate
	
			aAdd( aSX3, {	"C1E",;															//Arquivo
						"05",;																	//Ordem
						"C1E_CODFIL",;														//Campo
						"C",;																	//Tipo
						40,;																	//Tamanho
						0,;																		//Decimal
						"Cod Filial",;														//Titulo
						"Cod Sucursal",;														//Titulo SPA
						"Branch Code",;														//Titulo ENG
						"Cod Filial",;														//Descricao
						"Cod Sucursal",;														//Descricao SPA
						"Branch Code",;														//Descricao ENG
						"@!",;																	//Picture
						"",;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME


	Case "TAF1180/0013" $ cUpdate
	
			aAdd( aSX3, {	"CFV",;															//Arquivo
						"17",;																	//Ordem
						"CFV_TXJUR",;															//Campo
						"N",;																	//Tipo
						16,;																	//Tamanho
						2,;																		//Decimal
						"Juros",;																//Titulo
						"Interes",;															//Titulo SPA
						"Inter",;																//Titulo ENG
						"Valor total dos juros",;											//Descricao
						"La cantidad total de interes",;									//Descricao SPA
						"Total amount of interest",;										//Descricao ENG
						"@E 9,999,999,999,999.99",;											//Picture
						"",;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME
						
	Case "TAF1180/0014" $ cUpdate
	
		Aadd(aSX3,{	"CHD",;							//Arquivo
						"24",;								//Ordem
						"CHD_OPTRTT",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;				   					//Decimal
						"Op Ext RTT",;					//Titulo
						"Op.Ext.RTT",;					//Titulo SPA
						"RTT Ext Tax",;					//Titulo ENG
						"Optante Extincao RTT",;			//Descricao
						"Optante extincion RTT",;		//Descricao SPA
						"RTT Extinction Taxpayer",;		//Descricao ENG
						"@!",;								//Picture
						"Pertence(' 12')",;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"„€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=Sim;2=Nao",;					//CBOX
						"1=Si;2=No",;						//CBOX SPA
						"1=Yes;2=No",;					//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME

		Aadd(aSX3,{	"CHD",;							//Arquivo
						"25",;								//Ordem
						"CHD_DIFFCO",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;				   					//Decimal
						"Dif FCONT",;						//Titulo
						"Dif FCONT",;						//Titulo SPA
						"Dif FCONT",;						//Titulo ENG
						"Dif entre Cont Soc e FCON",;	//Descricao
						"Dif entre Cont Soc y FCON",;	//Descricao SPA
						"Dif betw Con Soc and FCON",;	//Descricao ENG
						"@!",;								//Picture
						"Pertence(' 12')",;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"„€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=Sim;2=Nao",;					//CBOX
						"1=Si;2=No",;						//CBOX SPA
						"1=Yes;2=No",;					//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME

						

	Case "TAF1180/0015" $ cUpdate
	
		Aadd(aSX3,{	"CFQ",;							//Arquivo
						"03",;								//Ordem
						"CFQ_PERIOD",;				  	//Campo
						"D",;								//Tipo
						8,;									//Tamanho
						0,;					   				//Decimal
						"Periodo",;						//Titulo
						"Periodo",;						//Titulo SPA
						"Period",;							//Titulo ENG
						"Periodo",;						//Descricao
						"Periodo",;						//Descricao SPA
						"Period",;							//Descricao ENG
						"",;								//Picture
						"XFUNVld(2)",;					//VALID
						"€€€€€€€€€€€€€€",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;				   					//NIVEL
						"…€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME

		Aadd(aSX3,{	"CFQ",;										//Arquivo
						"04",;											//Ordem
						"CFQ_TIPEXT",;			  					//Campo
						"C",;											//Tipo
						1,;												//Tamanho
						0,;					   							//Decimal
						"Tipo",;										//Titulo
						"Tipo",;										//Titulo SPA
						"Type",;										//Titulo ENG
						"Tipo",;										//Descricao
						"Tipo",;										//Descricao SPA
						"Type",;										//Descricao ENG
						"@!",;											//Picture
						'XFUNVld(2) .And. PERTENCE(" 12")',;		//VALID
						"€€€€€€€€€€€€€€",;							//USADO
						"",;											//RELACAO
						"",;	   										//F3
						1,;				   								//NIVEL
						"…€",;											//RESERV - Não obrigatório
						"",;											//CHECK
						"",;											//TRIGGER
						"",;											//PROPRI
						"S",;											//BROWSE
						"A",;											//VISUAL
						"R",;											//CONTEXT
						"",;											//OBRIGAT
						"",;											//VLDUSER
						"1=Rendimentos Recebidos;2=Pagamentos",;	//CBOX
						"",;											//CBOX SPA
						"",;											//CBOX ENG
						"",;											//PICTVAR
						"",;											//WHEN
						"",;											//INIBRW
						"",;											//SXG
						"",;											//FOLDER
						"S"})											//PYME

		Aadd(aSX3,{	"CFQ",;										//Arquivo
						"05",;											//Ordem
						"CFQ_PAIS",;				  					//Campo
						"C",;											//Tipo
						6,;												//Tamanho
						0,;						   						//Decimal
						"Pais",;										//Titulo
						"Pais",;										//Titulo SPA
						"Country",;									//Titulo ENG
						"Pais",;										//Descricao
						"Pais",;										//Descricao SPA
						"Country",;									//Descricao ENG
						"@!",;											//Picture
						'XFUNVldCmp("C08",3) .And. XFUNVld(2)',;	//VALID
						"€€€€€€€€€€€€€€",;							//USADO
						"",;											//RELACAO
						"C08",;										//F3
						1,;				   								//NIVEL
						"…€",;											//RESERV - Não obrigatório
						"",;											//CHECK
						"S",;											//TRIGGER
						"",;											//PROPRI
						"S",;											//BROWSE
						"A",;											//VISUAL
						"R",;											//CONTEXT
						"",;											//OBRIGAT
						"",;											//VLDUSER
						"",;											//CBOX
						"",;											//CBOX SPA
						"",;											//CBOX ENG
						"",;											//PICTVAR
						"",;											//WHEN
						"",;											//INIBRW
						"",;											//SXG
						"",;											//FOLDER
						"S"})											//PYME
						
		Aadd(aSX3,{	"CFQ",;										//Arquivo
						"08",;											//Ordem
						"CFQ_NATOPE",;				  				//Campo
						"C",;											//Tipo
						6,;												//Tamanho
						0,;				   								//Decimal
						"Nat Operacao",;								//Titulo
						"Mod Operacio",;								//Titulo SPA
						"Oper Type",;									//Titulo ENG
						"Natureza de Operacao",;	  		  			//Descricao
						"Modalidad de Operacion",;					//Descricao SPA
						"Operation Type ",;							//Descricao ENG
						"@!",;											//Picture
						'XFUNVldCmp("C1N",3) .And. XFUNVld(2)',;	//VALID
						"€€€€€€€€€€€€€€",;							//USADO
						"",;											//RELACAO
						"C1N",;	   									//F3
						1,;				   								//NIVEL
						"…€",;											//RESERV - Não obrigatório
						"",;											//CHECK
						"S",;											//TRIGGER
						"",;											//PROPRI
						"S",;											//BROWSE
						"A",;											//VISUAL
						"R",;											//CONTEXT
						"",;											//OBRIGAT
						"",;											//VLDUSER
						"",;											//CBOX
						"",;											//CBOX SPA
						"",;											//CBOX ENG
						"",;											//PICTVAR
						"",;											//WHEN
						"",;											//INIBRW
						"",;											//SXG
						"",;											//FOLDER
						"S"})											//PYME

	Case "TAF1180/0018" $ cUpdate		
	
			aAdd( aSX3, {	"CMC",;															//Arquivo
						"04",;																	//Ordem
						"CMC_TRABAL",;														//Campo
						"C",;																	//Tipo
						6,;																		//Tamanho
						0,;																		//Decimal
						"Id.Trab.",;															//Titulo
						"Id.Trab.",;															//Titulo SPA
						"Worker Id",;															//Titulo ENG
						"Id. do Trabalhador",;												//Descricao
						"Id. del trabajador",;												//Descricao SPA
						"Worker Ind",;														//Descricao ENG
						"@!",;																	//Picture
						'XFUNVldCmp("C9V",,,,2,) .And. XFUNVldUni("CMC",2, M->CMC_TRABAL+DTOS(M->CMC_DTFATO)+M->CMC_TPFATO)',; 		//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"C9VA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME
						
			aAdd( aSX3, {	"CMC",;															//Arquivo
						"05",;																	//Ordem
						"CMC_DTRABA",;														//Campo
						"C",;																	//Tipo
						220,;																	//Tamanho
						0,;																		//Decimal
						"Nome do Trab",;														//Titulo
						"Nombre Trab.",;														//Titulo SPA
						"Work Name",;															//Titulo ENG
						"Nome do Trabalhador",;												//Descricao
						"Nombre del trabajador",;											//Descricao SPA
						"Worker Name",;														//Descricao ENG
						"@!",;																	//Picture
						'',;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"XFUNRelac(48,'CMC_TRABAL')",;										//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"V",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME

	Case "TAF1180/0020" $ cUpdate		
	
			aAdd( aSX3, {	"CAQ",;															//Arquivo
						"04",;																	//Ordem
						"CAQ_CODCTA",;														//Campo
						"C",;																	//Tipo
						19,;																	//Tamanho
						0,;																		//Decimal
						"Cód. Conta",;														//Titulo
						"Cod. Cuenta",;														//Titulo SPA
						"Acc Code",;															//Titulo ENG
						"Codigo Conta Referencial",;										//Descricao
						"Codigo Cuenta Referencia",;										//Descricao SPA
						"Referential Account Code",;										//Descricao ENG
						"@!",;																	//Picture
						'xFunVldCmp("CHA",2,xTafBldKey())',; 								//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CAQ->CAQ_IDCODC)",;										//RELACAO
						"CHA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'Posicione("CHA",2,xTafBldKey(),"CHA_CODIGO")',;					//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME
						
			aAdd( aSX3, {	"CAT",;															//Arquivo
						"04",;																	//Ordem
						"CAT_CODCTA",;														//Campo
						"C",;																	//Tipo
						19,;																	//Tamanho
						0,;																		//Decimal
						"Cód. Conta",;														//Titulo
						"Cod. Cuenta",;														//Titulo SPA
						"Acc Code",;															//Titulo ENG
						"Codigo Conta Referencial",;										//Descricao
						"Codigo Cuenta Referencia",;										//Descricao SPA
						"Referential Account Code",;										//Descricao ENG
						"@!",;																	//Picture
						'xFunVldCmp("CHA",2,xTafBldKey())',; 								//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CAT->CAT_IDCODC)",;										//RELACAO
						"CHA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'',;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME		
						
			aAdd( aSX3, {	"CH5",;															//Arquivo
						"04",;																	//Ordem
						"CH5_CTAREF",;														//Campo
						"C",;																	//Tipo
						19,;																	//Tamanho
						0,;																		//Decimal
						"Conta Ref.",;														//Titulo
						"Cuenta Ref.",;														//Titulo SPA
						"Ref. Account",;														//Titulo ENG
						"Conta Referencial",;												//Descricao
						"Cuenta de referencia",;												//Descricao SPA
						"Referential Account",;												//Descricao ENG
						"@!",;																	//Picture
						'xFunVldCmp("CHA",2,xTafBldKey())',; 								//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CH5->CH5_IDCTAR)",;										//RELACAO
						"CHA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'Posicione("CHA",1,xFilial("CHA")+CHA->CHA_IDCTAR,"CHA_CODIGO")',;	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME		
						
			aAdd( aSX3, {	"CAE",;															//Arquivo
						"06",;																	//Ordem
						"CAE_CTAREF",;														//Campo
						"C",;																	//Tipo
						19,;																	//Tamanho
						0,;																		//Decimal
						"Conta Ref.",;														//Titulo
						"Cuenta Ref.",;														//Titulo SPA
						"Ref. Account",;														//Titulo ENG
						"Conta Referencial",;												//Descricao
						"Cuenta de referencia",;												//Descricao SPA
						"Referential Account",;												//Descricao ENG
						"@!",;																	//Picture
						'xFunVldCmp("CHA",2,xTafBldKey())',; 								//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CAE->CAE_IDCTAR)",;										//RELACAO
						"CH5",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'Posicione("CHA",1,xFilial("CHA")+CAE->CAE_IDCTAR,"CHA_CODIGO")',;	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME	
						
			aAdd( aSX3, {	"CAG",;															//Arquivo
						"06",;																	//Ordem
						"CAG_CTAREF",;														//Campo
						"C",;																	//Tipo
						19,;																	//Tamanho
						0,;																		//Decimal
						"Conta Ref.",;														//Titulo
						"Cuenta Ref.",;														//Titulo SPA
						"Ref. Account",;														//Titulo ENG
						"Conta Referencial",;												//Descricao
						"Cuenta de referencia",;												//Descricao SPA
						"Referential Account",;												//Descricao ENG
						"@!",;																	//Picture
						'xFunVldCmp("CHA",2,xTafBldKey())',; 								//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CAG->CAG_IDCTAR)",;										//RELACAO
						"CH5",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'Posicione("CHA",1,xFilial("CHA")+CAG->CAG_IDCTAR,"CHA_CODIGO")',;	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME			
						
			aAdd( aSX3, {	"CEH",;															//Arquivo
						"03",;																	//Ordem
						"CEH_CODCTA",;														//Campo
						"C",;																	//Tipo
						19,;																	//Tamanho
						0,;																		//Decimal
						"Cod. Conta",;														//Titulo
						"Cod. Cuenta",;														//Titulo SPA
						"Account Code",;														//Titulo ENG
						"Codigo Conta Referencial",;										//Descricao
						"Codigo Cuenta Referencial",;										//Descricao SPA
						"Reference Account Code",;											//Descricao ENG
						"@!",;																	//Picture
						'XFUNVldCmp("CHA",2,PadR( "P100",TamSX3( "CHA_CODREG" )[1])+M->CEH_CODCTA)',; //VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CEH->CEH_IDCODC)",;										//RELACAO
						"CHA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'Posicione("CHA",1,xFilial("CHA")+CEH->CEH_IDCODC,"CHA_CODIGO")',;	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME	
						
			aAdd( aSX3, {	"CHE",;															//Arquivo
						"03",;																	//Ordem
						"CHE_CODCTA",;														//Campo
						"C",;																	//Tipo
						19,;																	//Tamanho
						0,;																		//Decimal
						"Cod. Conta",;														//Titulo
						"Cod. Cuenta",;														//Titulo SPA
						"Account Code",;														//Titulo ENG
						"Codigo Conta Referencial",;										//Descricao
						"Codigo Cuenta Referencial",;										//Descricao SPA
						"Reference Account Code",;											//Descricao ENG
						"@!",;																	//Picture
						'xFunVldCmp("CHA",2,PadR("P150",TamSX3("CHA_CODREG")[1])+M->CHE_CODCTA)',; //VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CHE->CHE_IDCODC)",;										//RELACAO
						"CHA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'Posicione("CHA",1,xFilial("CHA")+CHE->CHE_IDCODC,"CHA_DESCRI")',;	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME	
						
			aAdd( aSX3, {	"CEZ",;															//Arquivo
						"04",;																	//Ordem
						"CEZ_CODCTA",;														//Campo
						"C",;																	//Tipo
						50,;																	//Tamanho
						0,;																		//Decimal
						"Cod. Conta",;														//Titulo
						"Cod. Cuenta",;														//Titulo SPA
						"Account Code",;														//Titulo ENG
						"Codigo Conta Referencial",;										//Descricao
						"Codigo Cuenta Referencial",;										//Descricao SPA
						"Reference Account Code",;											//Descricao ENG
						"@!",;																	//Picture
						'xFunVldCmp("CHA",2,xTafBldKey())',; 								//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CEZ->CEZ_IDCODC)",;										//RELACAO
						"CHA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'Posicione("CHA",1,xFilial("CHA")+CEZ->CEZ_IDCODC,"CHA_CODIGO")',;	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME	
			
			aAdd( aSX3, {	"CHG",;															//Arquivo
						"04",;																	//Ordem
						"CHG_CODIGO",;														//Campo
						"C",;																	//Tipo
						19,;																	//Tamanho
						0,;																		//Decimal
						"Codigo",;																//Titulo
						"Codigo",;																//Titulo SPA
						"Code",;																//Titulo ENG
						"Codigo",;																//Descricao
						"Codigo",;																//Descricao SPA
						"Code",;																//Descricao ENG
						"@!",;																	//Picture
						'xFunVldCmp("CHA",2,xTafBldKey())',; 								//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAFIniPad(CHG->CHG_IDCODC)",;										//RELACAO
						"CHA",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						'Posicione("CHA",1,xFilial("CHA")+CHG->CHG_IDCODC,"CHA_CODIGO")',;	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME	

	Case "TAF1180/0021" $ cUpdate

		aAdd( aSX3, {	"CFR",;																								//Arquivo
						"03",;																									//Ordem
						"CFR_PERIOD",;																						//Campo
						"D",;																									//Tipo
						8,;																										//Tamanho
						0,;																										//Decimal
						"Período",;																							//Titulo
						"Período",;																							//Titulo SPA
						"Period",;																								//Titulo ENG
						"Período",;																							//Descricao
						"Período",;																							//Descricao SPA
						"Period",;																								//Descricao ENG
						"",;																									//Picture
						'xFunVldUni("CFR",2,DToS(M->CFR_PERIOD)+FwFldGet("CFR_CODCTA")+FwFldGet("CFR_TRIBUT"))',;	//VALID
						"€€€€€€€€€€€€€€ ",;																					//USADO
						"",;																									//RELACAO
						"",;																									//F3
						1,;																										//NIVEL
						"…€",;																									//RESERV
						"",;																									//CHECK
						"",;																									//TRIGGER
						"",;																									//PROPRI
						"S",;																									//BROWSE
						"A",;																									//VISUAL
						"R",;																									//CONTEXT
						"",;																									//OBRIGAT
						"",;																									//VLDUSER
						"",;																									//CBOX
						"",;																									//CBOX SPA
						"",;																									//CBOX ENG
						"",;																									//PICTVAR
						"",;																									//WHEN
						"",;																									//INIBRW
						"",;																									//SXG
						"",;																									//FOLDER
						"S" } )																								//PYME

		aAdd( aSX3, {	"CFR",;																								//Arquivo
						"04",;																									//Ordem
						"CFR_CODCTA",;																						//Campo
						"C",;																									//Tipo
						60,;																									//Tamanho
						0,;																										//Decimal
						"Cód Conta",;																							//Titulo
						"Cód Cuenta",;																						//Titulo SPA
						"Account Code",;																						//Titulo ENG
						"Código da Conta",;																					//Descricao
						"Código cuenta parte B",;																			//Descricao SPA
						"Account Code Part B",;																				//Descricao ENG
						"@!",;																									//Picture
						'xFunVldUni("CFR",2,DToS(FwFldGet("CFR_PERIOD"))+M->CFR_CODCTA+FwFldGet("CFR_TRIBUT"))',;	//VALID
						"€€€€€€€€€€€€€€ ",;																					//USADO
						"",;																									//RELACAO
						"",;																									//F3
						1,;																										//NIVEL
						"…€",;																									//RESERV
						"",;																									//CHECK
						"",;																									//TRIGGER
						"",;																									//PROPRI
						"S",;																									//BROWSE
						"A",;																									//VISUAL
						"R",;																									//CONTEXT
						"",;																									//OBRIGAT
						"",;																									//VLDUSER
						"",;																									//CBOX
						"",;																									//CBOX SPA
						"",;																									//CBOX ENG
						"",;																									//PICTVAR
						"",;																									//WHEN
						"",;																									//INIBRW
						"",;																									//SXG
						"",;																									//FOLDER
						"S" } )																								//PYME

		aAdd( aSX3, {	"CFR",;						//Arquivo
						"05",;							//Ordem
						"CFR_DCODCT",;				//Campo
						"C",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Descr Conta",;				//Titulo
						"Descr Cuenta",;				//Titulo SPA
						"Acc Descr",;					//Titulo ENG
						"Descr. Conta Parte B",;		//Descricao
						"Descr. Cuenta parte B",;	//Descricao SPA
						"Account Descr. Part B",;	//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"CFR",;													//Arquivo
						"07",;														//Ordem
						"CFR_REGECF",;											//Campo
						"C",;														//Tipo
						1,;															//Tamanho
						0,;															//Decimal
						"Registro ECF",;											//Titulo
						"Registro ECF",;											//Titulo SPA
						"ECF Record",;											//Titulo ENG
						"Registro ECF",;											//Descricao
						"Registro ECF",;											//Descricao SPA
						"ECF Record",;											//Descricao ENG
						"@!",;														//Picture
						'Pertence(" 123456")',;									//VALID
						"€€€€€€€€€€€€€€ ",;										//USADO
						"",;														//RELACAO
						"",;														//F3
						1,;															//NIVEL
						"„€",;														//RESERV
						"",;														//CHECK
						"S",;														//TRIGGER
						"",;														//PROPRI
						"S",;														//BROWSE
						"A",;														//VISUAL
						"R",;														//CONTEXT
						"",;														//OBRIGAT
						"",;														//VLDUSER
						"1=M300A;2=M300B;3=M300C;4=M350A;5=M350B;6=M350C",;	//CBOX
						"1=M300A;2=M300B;3=M300C;4=M350A;5=M350B;6=M350C",;	//CBOX SPA
						"1=M300A;2=M300B;3=M300C;4=M350A;5=M350B;6=M350C",;	//CBOX ENG
						"",;														//PICTVAR
						"",;														//WHEN
						"",;														//INIBRW
						"",;														//SXG
						"",;														//FOLDER
						"S" } )													//PYME

		aAdd( aSX3, {	"CFR",;																								//Arquivo
						"12",;																									//Ordem
						"CFR_TRIBUT",;																						//Campo
						"C",;																									//Tipo
						1,;																										//Tamanho
						0,;																										//Decimal
						"Tributo",;																							//Titulo
						"Tributo",;																							//Titulo SPA
						"Tax",;																								//Titulo ENG
						"Tributo",;																							//Descricao
						"Tributo",;																							//Descricao SPA
						"Tax",;																								//Descricao ENG
						"@!",;																									//Picture
						'xFunVldUni("CFR",2,DToS(FwFldGet("CFR_PERIOD"))+FwFldGet("CFR_CODCTA")+M->CFR_TRIBUT)',;	//VALID
						"€€€€€€€€€€€€€€ ",;																					//USADO
						"",;																									//RELACAO
						"",;																									//F3
						1,;																										//NIVEL
						"…€",;																									//RESERV
						"",;																									//CHECK
						"",;																									//TRIGGER
						"",;																									//PROPRI
						"S",;																									//BROWSE
						"A",;																									//VISUAL
						"R",;																									//CONTEXT
						"",;																									//OBRIGAT
						"",;																									//VLDUSER
						"1=Imposto de Renda Pessoa Jurídica;2=Contribuição Social sobre o Lucro Líquido",;			//CBOX
						"1=Impuesto de Renta Persona Juridica;2=Contribucion Social sobre la Ganancia Neta",;		//CBOX SPA
						"1=Corporate Income Tax;2=Social Contribution over Net Income",;								//CBOX ENG
						"",;																									//PICTVAR
						"",;																									//WHEN
						"",;																									//INIBRW
						"",;																									//SXG
						"",;																									//FOLDER
						"S" } )																								//PYME

		aAdd( aSX3, {	"CFR",;						//Arquivo
						"13",;							//Ordem
						"CFR_VLSALD",;				//Campo
						"N",;							//Tipo
						16,;							//Tamanho
						2,;								//Decimal
						"Sal. Inicial",;				//Titulo
						"Sal. Inicial",;				//Titulo SPA
						"Initial Bal",;				//Titulo ENG
						"Saldo Inicial",;				//Descricao
						"Saldo Inicial",;				//Descricao SPA
						"Initial Balance",;			//Descricao ENG
						"@E 9,999,999,999,999.99",;	//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

	Case "TAF1180/0022" $ cUpdate	
		
		aAdd( aSX3, {	"CAQ",;						//Arquivo
						"09",;							//Ordem
						"CAQ_SALFIN",;				//Campo
						"N",;							//Tipo
						16,;							//Tamanho
						2,;								//Decimal
						"Saldo Fin.",;				//Titulo
						"Saldo Fin.",;				//Titulo SPA
						"End Bal.",;					//Titulo ENG
						"Saldo Final",;				//Descricao
						"Saldo Final",;				//Descricao SPA
						"Final Balance",;				//Descricao ENG
						"@E 9,999,999,999,999.99",;	//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME
		
		aAdd( aSX3, {	"CAT",;						//Arquivo
						"07",;							//Ordem
						"CAT_SALFIN",;				//Campo
						"N",;							//Tipo
						16,;							//Tamanho
						2,;								//Decimal
						"Saldo Final",;				//Titulo
						"Saldo Final",;				//Titulo SPA
						"End Bal.",;					//Titulo ENG
						"Saldo Final",;				//Descricao
						"Saldo Final",;				//Descricao SPA
						"Final Balance",;				//Descricao ENG
						"@E 9,999,999,999,999.99",;	//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME
						
		aAdd( aSX3, {	"CAQ",;						//Arquivo
						"07",;							//Ordem
						"CAQ_SALINI",;				//Campo
						"N",;							//Tipo
						16,;							//Tamanho
						2,;								//Decimal
						"Saldo Ini.",;				//Titulo
						"Saldo Ini.",;				//Titulo SPA
						"Start Bal.",;				//Titulo ENG
						"Saldo Inicial",;				//Descricao
						"Saldo Inicial",;				//Descricao SPA
						"Start Balance",;				//Descricao ENG
						"@E 9,999,999,999,999.99",;	//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME
						
	Case "TAF1180/0023" $ cUpdate

		aAdd( aSX3, {	"CAY",;							 //Arquivo
						"18",;								 //Ordem
						"CAY_TXJUR",;						 //Campo
						"N",;								 //Tipo
						16,;								 //Tamanho
						2,;									 //Decimal
						"Taxa Juros",;					 //Titulo
						"Tasa Interes",;					 //Titulo SPA
						"Inter Rate",;					 //Titulo ENG
						"Taxa dos Juros",;				 //Descricao
						"Tasa de los Intereses",;		 //Descricao SPA
						"Interest Rate",;					 //Descricao ENG
						"@E 9,999,999,999,999.99",;		 //Picture
						"",;	                         //VALID
						"€€€€€€€€€€€€€€ ",;				 //USADO
						"",;								 //RELACAO
						"",;								 //F3
						1,;									 //NIVEL
						"„€",;								 //RESERV
						"",;								 //CHECK
						"",;								 //TRIGGER
						"",;								 //PROPRI
						"S",;								 //BROWSE
						"A",;								 //VISUAL
						"R",;								 //CONTEXT
						"",;								 //OBRIGAT
						"",;								 //VLDUSER
						"",;								 //CBOX
						"",;								 //CBOX SPA
						"",;								 //CBOX ENG
						"",;								 //PICTVAR
						"",;								 //WHEN
						"",;								 //INIBRW
						"",;								 //SXG
						"",;								 //FOLDER
						"S" } )							 //PYME

		aAdd( aSX3, {	"CAY",;							 //Arquivo
						"19",;								 //Ordem
						"CAY_TXJMIN",;					 //Campo
						"N",;								 //Tipo
						16,;								 //Tamanho
						2,;									 //Decimal
						"Tx Juros Min",;					 //Titulo
						"Ts Int  Min",;					 //Titulo SPA
						"Min Inter Rt",;					 //Titulo ENG
						"Taxa de Juros Minima",;			 //Descricao
						"Tasa de Interes Minima",;		 //Descricao SPA
						"Min. Interest Rate",;			 //Descricao ENG
						"@E 9,999,999,999,999.99",;		 //Picture
						"",;	                         //VALID
						"€€€€€€€€€€€€€€ ",;				 //USADO
						"",;								 //RELACAO
						"",;								 //F3
						1,;									 //NIVEL
						"„€",;								 //RESERV
						"",;								 //CHECK
						"",;								 //TRIGGER
						"",;								 //PROPRI
						"S",;								 //BROWSE
						"A",;								 //VISUAL
						"R",;								 //CONTEXT
						"",;								 //OBRIGAT
						"",;								 //VLDUSER
						"",;								 //CBOX
						"",;								 //CBOX SPA
						"",;								 //CBOX ENG
						"",;								 //PICTVAR
						"",;								 //WHEN
						"",;								 //INIBRW
						"",;								 //SXG
						"",;								 //FOLDER
						"S" } )							 //PYME

		aAdd( aSX3, {	"CAY",;							 //Arquivo
						"20",;								 //Ordem
						"CAY_TXJMAX",;					 //Campo
						"N",;								 //Tipo
						16,;								 //Tamanho
						2,;									 //Decimal
						"Tx Juros Max",;					 //Titulo
						"Ts Int Max",;					 //Titulo SPA
						"Max Inter Rt",;					 //Titulo ENG
						"Taxa de Juros Maxima",;			 //Descricao
						"Tasa de Interes Maxima",;		 //Descricao SPA
						"Max. Interest Rate",;			 //Descricao ENG
						"@E 9,999,999,999,999.99",;		 //Picture
						"",;	                         //VALID
						"€€€€€€€€€€€€€€ ",;				 //USADO
						"",;								 //RELACAO
						"",;								 //F3
						1,;									 //NIVEL
						"„€",;								 //RESERV
						"",;								 //CHECK
						"",;								 //TRIGGER
						"",;								 //PROPRI
						"S",;								 //BROWSE
						"A",;								 //VISUAL
						"R",;								 //CONTEXT
						"",;								 //OBRIGAT
						"",;								 //VLDUSER
						"",;								 //CBOX
						"",;								 //CBOX SPA
						"",;								 //CBOX ENG
						"",;								 //PICTVAR
						"",;								 //WHEN
						"",;								 //INIBRW
						"",;								 //SXG
						"",;								 //FOLDER
						"S" } )							 //PYME
						


	Case "TAF1180/0024" $ cUpdate	
		
		aAdd( aSX3, {	"CHR",;						//Arquivo
						"04",;							//Ordem
						"CHR_CODLAN",;				//Campo
						"C",;							//Tipo
						6,;								//Tamanho
						0,;								//Decimal
						"Cod Lcto",;					//Titulo
						"Cod Ganan",;					//Titulo SPA
						"Entry Code",;				//Titulo ENG
						"Codigo de Lancamento",;		//Descricao
						"Codigo de registro",;		//Descricao SPA
						"Entry Code",;				//Descricao ENG
						"@!",;							//Picture
						'xFunVldCmp("CH8",2,xTafBldKey())',;			//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						'Iif(!INCLUI .and. !Empty(CHR->CHR_IDCODL),Posicione("CH8",1,xFilial("CH8")+CHR->CHR_IDCODL,"CH8_CODIGO"),"")',;							//RELACAO
						"CH8",;						//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"S",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"V",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME
						
	Case "TAF1180/0025" $ cUpdate

		aAdd( aSX3, {	"CGV",;							//Arquivo
						"23",;								//Ordem
						"CGV_INDEST",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;									//Decimal
						"Ind Aval Est",;					//Titulo
						"Ind Eval Sto",;					//Titulo SPA
						"Ind Eval Stk",;					//Titulo ENG
						"Indic. Avaliacao Estoques",;	//Descricao
						"Indic. Evaluacion Stocks",;	//Descricao SPA
						"Indic Stock Evaluation",;		//Descricao ENG
						"@",;								//Picture
						'Pertence(" 123")',;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"1",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=Custo Medio Ponderado;2=PEPS;3=Arbitramento",;	//CBOX
						"1=Costo Promedio Ponderado;2=PEPS;3=Arbitraje",;	//CBOX SPA
						"1=Weighted Estim Cost;2=PEPS;3=Calculation",;		//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME						
				
			
	Case "TAF1180/0026" $ cUpdate

		aAdd( aSX3, {	"CAF",;							//Arquivo
						"07",;								//Ordem
						"CAF_VLRSLF",;					//Campo
						"N",;								//Tipo
						16,;								//Tamanho
						2,;									//Decimal
						"Vl.Saldo Fin",;					//Titulo
						"Vl. Saldo Fin",;					//Titulo SPA
						"Final Bal Vl",;					//Titulo ENG
						"Valor Saldo Final ",;			//Descricao
						"Valor Saldo Final",;			//Descricao SPA
						"Final Balance Value",;			//Descricao ENG
						"@E 9,999,999,999,999.99",;		//Picture
						'',;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME						

	Case "TAF1180/0027" $ cUpdate

		aAdd( aSX3, {	"T26",;							//Arquivo
						"01",;								//Ordem
						"T26_FILIAL",;					//Campo
						"C",;								//Tipo
						FWGetTamFilial,;					//Tamanho
						0,;									//Decimal
						"Filial",;							//Titulo
						"Filial",;							//Titulo SPA
						"Filial",;							//Titulo ENG
						"Filial",;							//Descricao
						"Filial",;							//Descricao SPA
						"Filial",;							//Descricao ENG
						"",;								//Picture
						'',;								//VALID
						"€€€€€€€€€€€€€€€",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T26",;							//Arquivo
						"02",;								//Ordem
						"T26_ID",;							//Campo
						"C",;								//Tipo
						36,;								//Tamanho
						0,;									//Decimal
						"ID",;							    //Titulo
						"ID",;						  	 	//Titulo SPA
						"ID",;							    //Titulo ENG
						"Identificador do Registro",;	//Descricao
						"Identificador do Registro",;	//Descricao SPA
						"Register Identifier",;			//Descricao ENG
						"",;								//Picture
						'',;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME	

		aAdd( aSX3, {	"T26",;							//Arquivo
						"03",;								//Ordem
						"T26_CODIGO",;					//Campo
						"C",;								//Tipo
						2,;									//Tamanho
						0,;									//Decimal
						"Código",;						    //Titulo
						"Código",;					  	 	//Titulo SPA
						"Código",;						    //Titulo ENG
						"Codigo do Tributo",;			//Descricao
						"Codigo do Tributo",;			//Descricao SPA
						"Tribute Code",;					//Descricao ENG
						"@!",;								//Picture
						'',;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME			

		aAdd( aSX3, {	"T26",;							//Arquivo
						"04",;								//Ordem
						"T26_DESCRI",;					//Campo
						"C",;								//Tipo
						220,;								//Tamanho
						0,;									//Decimal
						"Descricao",;						//Titulo
						"Descricao",;					  	//Titulo SPA
						"Descricao",;						//Titulo ENG
						"Descricao do Tributo",;			//Descricao
						"Descricao do Tributo",;			//Descricao SPA
						"Tribute Description",;			//Descricao ENG
						"@!",;								//Picture
						'',;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME				

	Case "TAF1180/0028" $ cUpdate

		aAdd( aSX3, {	"CFK",;											//Arquivo
						"13",;												//Ordem
						"CFK_PERIOD",;									//Campo
						"D",;												//Tipo
						8,;													//Tamanho
						0,;													//Decimal
						"Período",;										//Titulo
						"Periodo",;										//Titulo SPA
						"Period",;											//Titulo ENG
						"Período",;										//Descricao
						"Periodo",;										//Descricao SPA
						"Period",;											//Descricao ENG
						"",;												//Picture
						'xFunVld(2,.F.)',;								//VALID
						"€€€€€€€€€€€€€€ ",;								//USADO
						"",;												//RELACAO
						"",;												//F3
						1,;													//NIVEL
						"…€",;												//RESERV
						"",;												//CHECK
						"",;												//TRIGGER
						"",;												//PROPRI
						"S",;												//BROWSE
						"A",;												//VISUAL
						"R",;												//CONTEXT
						"",;												//OBRIGAT
						"",;												//VLDUSER
						"",;												//CBOX
						"",;												//CBOX SPA
						"",;												//CBOX ENG
						"",;												//PICTVAR
						"",;												//WHEN
						"",;												//INIBRW
						"",;												//SXG
						"",;												//FOLDER
						"S" } )

	Case "TAF1180/0030" $ cUpdate

		aAdd( aSX3, {	"CAR",;																																				//Arquivo
						"03",;																																					//Ordem
						"CAR_INDAVA",;																																		//Campo
						"C",;																																					//Tipo
						1,;																																						//Tamanho
						0,;																																						//Decimal
						"Aval. Estoq.",;																																		//Titulo
						"Eval. Stock",;																																		//Titulo SPA
						"Invent. Eval",;																																		//Titulo ENG
						"Avaliação Estoque",;																																//Descricao
						"Evaluacion Stock",;																																	//Descricao SPA
						"Inventory Evaluation",;																																//Descricao ENG
						"@!",;																																					//Picture
						'Pertence(" 12345678")',;																															//VALID
						"€€€€€€€€€€€€€€ ",;																																	//USADO
						"",;																																					//RELACAO
						"",;																																					//F3
						1,;																																						//NIVEL
						"…€",;																																					//RESERV
						"",;																																					//CHECK
						"",;																																					//TRIGGER
						"",;																																					//PROPRI
						"S",;																																					//BROWSE
						"A",;																																					//VISUAL
						"R",;																																					//CONTEXT
						"",;																																					//OBRIGAT
						"",;																																					//VLDUSER
						"1=Custo Médio Ponderado;2=PEPS;3=Arbitramento;4=Custo Específico;5=Valor Realizável Líq;6=Inventário Periódico;7=Outros;8=Não há",;	//CBOX
						"",;																																					//CBOX SPA
						"",;																																					//CBOX ENG
						"",;																																					//PICTVAR
						"",;																																					//WHEN
						"",;																																					//INIBRW
						"",;																																					//SXG
						"",;																																					//FOLDER
						"S" } )																																				//PYME

		aAdd( aSX3, {	"CFY",;																																		//Arquivo
						"06",;																																			//Ordem
						"CFY_INDCTL",;																																//Campo
						"C",;																																			//Tipo
						1,;																																				//Tamanho
						0,;																																				//Decimal
						"Ind Controle",;																																//Titulo
						"Ind Control",;																																//Titulo SPA
						"Control Ind",;																																//Titulo ENG
						"Indicador de Controle",;																													//Descricao
						"Indicador de control",;																														//Descricao SPA
						"Control Indicator",;																														//Descricao ENG
						"@!",;																																			//Picture
						'Pertence(" 123456789")',;																													//VALID
						"€€€€€€€€€€€€€€ ",;																															//USADO
						"",;																																			//RELACAO
						"",;																																			//F3
						1,;																																				//NIVEL
						"…€",;																																			//RESERV
						"",;																																			//CHECK
						"",;																																			//TRIGGER
						"",;																																			//PROPRI
						"S",;																																			//BROWSE
						"A",;																																			//VISUAL
						"R",;																																			//CONTEXT
						"",;																																			//OBRIGAT
						"",;																																			//VLDUSER
						"1=Cont Direta;2=Cont Ind;3=Equip Cont;4=Colig Reg Compet;5=Filial;6=Col Regime Caixa;7=Join Venture;8=Partnership;9=Trust",;	//CBOX
						"",;																																			//CBOX SPA
						"",;																																			//CBOX ENG
						"",;																																			//PICTVAR
						"",;																																			//WHEN
						"",;																																			//INIBRW
						"",;																																			//SXG
						"",;																																			//FOLDER
						"S" } )																																		//PYME

		aAdd( aSX3, {	"CGV",;							//Arquivo
						"22",;								//Ordem
						"CGV_REGAPU",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;									//Decimal
						"Reg.Apuração",;					//Titulo
						"Reg.Calculo",;					//Titulo SPA
						"Calc Regstr",;					//Titulo ENG
						"Regime Apuração Receitas",;	//Descricao
						"Regimen Calculo Ingresos",;	//Descricao SPA
						"Income Calculation System",;	//Descricao ENG
						"@!",;								//Picture
						'Pertence("12")',;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=Caixa;2=Competência",;		//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"CGM",;				//Arquivo
						"14",;					//Ordem
						"CGM_PERTOT",;		//Campo
						"N",;					//Tipo
						8,;						//Tamanho
						4,;						//Decimal
						"Perc Total",;		//Titulo
						"Porc. Total",;		//Titulo SPA
						"Total Perc",;		//Titulo ENG
						"Percentual Total",;	//Descricao
						"Porcentaje Total",;	//Descricao SPA
						"Total Percentage",;	//Descricao ENG
						"@E 999.9999",;		//Picture
						"",;					//VALID
						"€€€€€€€€€€€€€€ ",;	//USADO
						"",;					//RELACAO
						"",;					//F3
						1,;						//NIVEL
						"€€",;					//RESERV
						"",;					//CHECK
						"",;					//TRIGGER
						"",;					//PROPRI
						"S",;					//BROWSE
						"A",;					//VISUAL
						"R",;					//CONTEXT
						"",;					//OBRIGAT
						"",;					//VLDUSER
						"",;					//CBOX
						"",;					//CBOX SPA
						"",;					//CBOX ENG
						"",;					//PICTVAR
						"",;					//WHEN
						"",;					//INIBRW
						"",;					//SXG
						"",;					//FOLDER
						"S" } )				//PYME

		aAdd( aSX3, {	"CGM",;					//Arquivo
						"15",;						//Ordem
						"CGM_PERVOT",;			//Campo
						"N",;						//Tipo
						8,;							//Tamanho
						4,;							//Decimal
						"Perc Votante",;			//Titulo
						"Porc Votante",;			//Titulo SPA
						"Voter Perc",;			//Titulo ENG
						"Percentual Votante",;	//Descricao
						"Porcentaje Votante",;	//Descricao SPA
						"Voter Percentage",;		//Descricao ENG
						"@E 999.9999",;			//Picture
						"",;						//VALID
						"€€€€€€€€€€€€€€ ",;		//USADO
						"",;						//RELACAO
						"",;						//F3
						1,;							//NIVEL
						"€€",;						//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"S",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;						//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S" } )					//PYME

	Case "TAF1180/0031" $ cUpdate

		aAdd( aSX3, {	"C2J",;																			//Arquivo
						"03",;																				//Ordem
						"C2J_CRC",;																		//Campo
						"C",;																				//Tipo
						15,;																				//Tamanho
						0,;																					//Decimal
						"CRC",;																			//Titulo
						"CRC",;																			//Titulo SPA
						"CRC",;																			//Titulo ENG
						"CRC",;																			//Descricao
						"CRC",;																			//Descricao SPA
						"CRC",;																			//Descricao ENG
						"@!",;																				//Picture
						"",;																				//VALID
						"€€€€€€€€€€€€€€ ",;																//USADO
						"",;																				//RELACAO
						"",;																				//F3
						1,;																					//NIVEL
						"„€",;																				//RESERV
						"",;																				//CHECK
						"",;																				//TRIGGER
						"",;																				//PROPRI
						"S",;																				//BROWSE
						"A",;																				//VISUAL
						"R",;																				//CONTEXT
						"",;																				//OBRIGAT
						"",;																				//VLDUSER
						"",;																				//CBOX
						"",;																				//CBOX SPA
						"",;																				//CBOX ENG
						"",;																				//PICTVAR
						"",;																				//WHEN
						"",;																				//INIBRW
						"",;																				//SXG
						"",;																				//FOLDER
						"S" } )																			//PYME

		aAdd( aSX3, {	"C2J",;																			//Arquivo
						"09",;																				//Ordem
						"C2J_CPF",;																		//Campo
						"C",;																				//Tipo
						11,;																				//Tamanho
						0,;																					//Decimal
						"CPF",;																			//Titulo
						"RPF",;																			//Titulo SPA
						"CPF",;																			//Titulo ENG
						"CPF",;																			//Descricao
						"RPF",;																			//Descricao SPA
						"CPF",;																			//Descricao ENG
						"@R 999.999.999-99 ",;															//Picture
						'XFUNNWFunc("XFUNVldPJF",,1)  .OR. VAZIO()',;									//VALID
						"€€€€€€€€€€€€€€ ",;																//USADO
						"",;																				//RELACAO
						"",;																				//F3
						1,;																					//NIVEL
						"„€",;																				//RESERV
						"",;																				//CHECK
						"",;																				//TRIGGER
						"",;																				//PROPRI
						"S",;																				//BROWSE
						"A",;																				//VISUAL
						"R",;																				//CONTEXT
						"",;																				//OBRIGAT
						"",;																				//VLDUSER
						"",;																				//CBOX
						"",;																				//CBOX SPA
						"",;																				//CBOX ENG
						"",;																				//PICTVAR
						"",;																				//WHEN
						"",;																				//INIBRW
						"",;																				//SXG
						"",;																				//FOLDER
						"S" } )																			//PYME

		aAdd( aSX3, {	"C2J",;																			//Arquivo
						"07",;																				//Ordem
						"C2J_CNPJ",;																		//Campo
						"C",;																				//Tipo
						14,;																				//Tamanho
						0,;																					//Decimal
						"CNPJ",;																			//Titulo
						"RPF",;																			//Titulo SPA
						"CNPJ",;																			//Titulo ENG
						"CNPJ",;																			//Descricao
						"RPF",;																			//Descricao SPA
						"CNPJ",;																			//Descricao ENG
						"@R 99.999.999/9999-99",;														//Picture
						'XFUNNWFunc("XFUNVldPJF",,2)  .OR. VAZIO()',;									//VALID
						"€€€€€€€€€€€€€€ ",;																//USADO
						"",;																				//RELACAO
						"",;																				//F3
						1,;																					//NIVEL
						"„€",;																				//RESERV
						"",;																				//CHECK
						"",;																				//TRIGGER
						"",;																				//PROPRI
						"S",;																				//BROWSE
						"A",;																				//VISUAL
						"R",;																				//CONTEXT
						"",;																				//OBRIGAT
						"",;																				//VLDUSER
						"",;																				//CBOX
						"",;																				//CBOX SPA
						"",;																				//CBOX ENG
						"",;																				//PICTVAR
						"",;																				//WHEN
						"",;																				//INIBRW
						"",;																				//SXG
						"",;																				//FOLDER
						"S" } )																			//PYME

	Case "TAF1180/0032" $ cUpdate
	
		Aadd(aSX3,{	"CEH",;							//Arquivo
						"06",;								//Ordem
						"CEH_SALINI",;					//Campo
						"N",;								//Tipo
						16,;								//Tamanho
						2,;				   					//Decimal
						"Saldo Ini.",;					//Titulo
						"Saldo Ini.",;					//Titulo SPA
						"Ini Balance",;					//Titulo ENG
						"Saldo Inicial",;					//Descricao
						"Saldo Inicial",;					//Descricao SPA
						"Initial Balance",;				//Descricao ENG
						"@E 9,999,999,999,999.99",;		//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"„€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME

		Aadd(aSX3,{	"CEH",;							//Arquivo
						"08",;								//Ordem
						"CEH_SALFIN",;					//Campo
						"N",;								//Tipo
						16,;								//Tamanho
						2,;				   					//Decimal
						"Saldo Fin.",;					//Titulo
						"Saldo Fin.",;					//Titulo SPA
						"Fin Bal",;						//Titulo ENG
						"Saldo Final",;					//Descricao
						"Saldo Final",;					//Descricao SPA
						"Final Bal.",;					//Descricao ENG
						"@E 9,999,999,999,999.99",;		//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"„€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME


	Case "TAF1180/0033" $ cUpdate
	
		Aadd(aSX3,{	"CGQ",;							//Arquivo
						"05",;								//Ordem
						"CGQ_QUOTIS",;					//Campo
						"N",;								//Tipo
						12,;								//Tamanho
						0,;				   					//Decimal
						"Qt Quotistas",;					//Titulo
						"Ct Cuotistas",;					//Titulo SPA
						"Quotahldr Qt",;					//Titulo ENG
						"Quant. De Quotistas",;			//Descricao
						"Cant. De Cuotistas",;			//Descricao SPA
						"Quotaholder Quantity",;			//Descricao ENG
						"@E 999,999,999,999",;			//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME

		Aadd(aSX3,{	"CGQ",;							//Arquivo
						"06",;								//Ordem
						"CGQ_QUOTA",;						//Campo
						"N",;								//Tipo
						12,;								//Tamanho
						0,;				   					//Decimal
						"Qtd Quotas",;					//Titulo
						"Ctd Cuotas",;					//Titulo SPA
						"Qty Quotas",;					//Titulo ENG
						"Quantidade de Quotas",;			//Descricao
						"Cantidad de Cuotas",;			//Descricao SPA
						"Quota Quantity",;				//Descricao ENG
						"@E 999,999,999,999",;			//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME

	Case "TAF1180/0034" $ cUpdate

		aAdd( aSX3, {	"T27",;				//Arquivo
						"01",;					//Ordem
						"T27_FILIAL",;		//Campo
						"C",;					//Tipo
						FWGetTamFilial,;		//Tamanho
						0,;						//Decimal
						"Filial",;				//Titulo
						"",;					//Titulo SPA
						"",;					//Titulo ENG
						"Filial",;				//Descricao
						"",;					//Descricao SPA
						"",;					//Descricao ENG
						"",;					//Picture
						"",;					//VALID
						"€€€€€€€€€€€€€€€",;	//USADO
						"",;					//RELACAO
						"",;					//F3
						1,;						//NIVEL
						"€€",;					//RESERV
						"",;					//CHECK
						"",;					//TRIGGER
						"",;					//PROPRI
						"S",;					//BROWSE
						"A",;					//VISUAL
						"R",;					//CONTEXT
						"",;					//OBRIGAT
						"",;					//VLDUSER
						"",;					//CBOX
						"",;					//CBOX SPA
						"",;					//CBOX ENG
						"",;					//PICTVAR
						"",;					//WHEN
						"",;					//INIBRW
						"033",;				//SXG
						"",;					//FOLDER
						"S" } )				//PYME

		aAdd( aSX3, {	"T27",;							//Arquivo
						"02",;								//Ordem
						"T27_ID",;							//Campo
						"C",;								//Tipo
						36,;								//Tamanho
						0,;									//Decimal
						"ID",;								//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Identificador do Registro",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'TAFGeraID("TAF")',;				//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"085",;							//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T27",;																			//Arquivo
						"03",;																				//Ordem
						"T27_PERIOD",;																	//Campo
						"D",;																				//Tipo
						8,;																					//Tamanho
						0,;																					//Decimal
						"Período",;																		//Titulo
						"",;																				//Titulo SPA
						"",;																				//Titulo ENG
						"Período",;																		//Descricao
						"",;																				//Descricao SPA
						"",;																				//Descricao ENG
						"",;																				//Picture
						'xFunVldUni("T27",2,DToS(M->T27_PERIOD)+FwFldGet("T27_NUMDOS"),.F.)',;	//VALID
						"€€€€€€€€€€€€€€ ",;																//USADO
						"",;																				//RELACAO
						"",;																				//F3
						1,;																					//NIVEL
						"…€",;																				//RESERV
						"",;																				//CHECK
						"",;																				//TRIGGER
						"",;																				//PROPRI
						"S",;																				//BROWSE
						"A",;																				//VISUAL
						"R",;																				//CONTEXT
						"",;																				//OBRIGAT
						"",;																				//VLDUSER
						"",;																				//CBOX
						"",;																				//CBOX SPA
						"",;																				//CBOX ENG
						"",;																				//PICTVAR
						"",;																				//WHEN
						"",;																				//INIBRW
						"",;																				//SXG
						"",;																				//FOLDER
						"S" } )																			//PYME

		aAdd( aSX3, {	"T27",;																			//Arquivo
						"04",;																				//Ordem
						"T27_NUMDOS",;																	//Campo
						"C",;																				//Tipo
						32,;																				//Tamanho
						0,;																					//Decimal
						"Núm e-Dossiê",;																	//Titulo
						"",;																				//Titulo SPA
						"",;																				//Titulo ENG
						"Número do e-Dossiê",;															//Descricao
						"",;																				//Descricao SPA
						"",;																				//Descricao ENG
						"@!",;																				//Picture
						'xFunVldUni("T27",2,DToS(FwFldGet("T27_PERIOD"))+M->T27_NUMDOS,.F.)',;	//VALID
						"€€€€€€€€€€€€€€ ",;																//USADO
						"",;																				//RELACAO
						"",;																				//F3
						1,;																					//NIVEL
						"„€",;																				//RESERV
						"",;																				//CHECK
						"",;																				//TRIGGER
						"",;																				//PROPRI
						"S",;																				//BROWSE
						"A",;																				//VISUAL
						"R",;																				//CONTEXT
						"",;																				//OBRIGAT
						"",;																				//VLDUSER
						"",;																				//CBOX
						"",;																				//CBOX SPA
						"",;																				//CBOX ENG
						"",;																				//PICTVAR
						"",;																				//WHEN
						"",;																				//INIBRW
						"",;																				//SXG
						"",;																				//FOLDER
						"S" } )																			//PYME

		aAdd( aSX3, {	"T27",;							//Arquivo
						"05",;								//Ordem
						"T27_DTINAT",;					//Campo
						"D",;								//Tipo
						8,;									//Tamanho
						0,;									//Decimal
						"Data Ini Ato",;					//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Data de Início de Ato",;		//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"",;								//Picture
						'xFunVldDt(,"T27_DTFNAT")',;	//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"06",;							//Ordem
						"T27_DTFNAT",;				//Campo
						"D",;							//Tipo
						8,;								//Tamanho
						0,;								//Decimal
						"Dt Fn Ato",;					//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Data Final de Ato",;		//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"",;							//Picture
						'xFunVldDt("T27_DTINAT")',;	//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;																						//Arquivo
						"07",;																							//Ordem
						"T27_ANOINI",;																				//Campo
						"C",;																							//Tipo
						4,;																								//Tamanho
						0,;																								//Decimal
						"Ano Inicial",;																				//Titulo
						"",;																							//Titulo SPA
						"",;																							//Titulo ENG
						"Ano-calendário Inicial",;																	//Descricao
						"",;																							//Descricao SPA
						"",;																							//Descricao ENG
						"9999",;																						//Picture
						'Iif(!Empty(FwFldGet("T27_ANOFIN")),M->T27_ANOINI <= FwFldGet("T27_ANOFIN"),.T.)',;	//VALID
						"€€€€€€€€€€€€€€ ",;																			//USADO
						"",;																							//RELACAO
						"",;																							//F3
						1,;																								//NIVEL
						"…€",;																							//RESERV
						"",;																							//CHECK
						"",;																							//TRIGGER
						"",;																							//PROPRI
						"S",;																							//BROWSE
						"A",;																							//VISUAL
						"R",;																							//CONTEXT
						"",;																							//OBRIGAT
						"",;																							//VLDUSER
						"",;																							//CBOX
						"",;																							//CBOX SPA
						"",;																							//CBOX ENG
						"",;																							//PICTVAR
						"",;																							//WHEN
						"",;																							//INIBRW
						"",;																							//SXG
						"",;																							//FOLDER
						"S" } )																						//PYME

		aAdd( aSX3, {	"T27",;																						//Arquivo
						"08",;																							//Ordem
						"T27_ANOFIN",;																				//Campo
						"C",;																							//Tipo
						4,;																								//Tamanho
						0,;																								//Decimal
						"Ano Final",;																					//Titulo
						"",;																							//Titulo SPA
						"",;																							//Titulo ENG
						"Ano-calendário Final",;																		//Descricao
						"",;																							//Descricao SPA
						"",;																							//Descricao ENG
						"9999",;																						//Picture
						'Iif(!Empty(FwFldGet("T27_ANOINI")),M->T27_ANOFIN >= FwFldGet("T27_ANOINI"),.T.)',;	//VALID
						"€€€€€€€€€€€€€€ ",;																			//USADO
						"",;																							//RELACAO
						"",;																							//F3
						1,;																								//NIVEL
						"…€",;																							//RESERV
						"",;																							//CHECK
						"",;																							//TRIGGER
						"",;																							//PROPRI
						"S",;																							//BROWSE
						"A",;																							//VISUAL
						"R",;																							//CONTEXT
						"",;																							//OBRIGAT
						"",;																							//VLDUSER
						"",;																							//CBOX
						"",;																							//CBOX SPA
						"",;																							//CBOX ENG
						"",;																							//PICTVAR
						"",;																							//WHEN
						"",;																							//INIBRW
						"",;																							//SXG
						"",;																							//FOLDER
						"S" } )																						//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"09",;							//Ordem
						"T27_INDODB",;				//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Oper Dep Bra",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Oper Partes Dep Brasil",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"",;							//Picture
						'Pertence(" 12")',;			//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"1=Sim;2=Não",;				//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;							//Arquivo
						"10",;								//Ordem
						"T27_INDODE",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;									//Decimal
						"Oper Dep Ext",;					//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Oper Partes Dep Exterior",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"",;								//Picture
						'Pertence(" 12")',;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=Sim;2=Não",;					//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"11",;							//Ordem
						"T27_INDOER",;				//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Oper Dep Res",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Oper Dep Ext Residentes",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"",;							//Picture
						'Pertence(" 12")',;			//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"1=Sim;2=Não",;				//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"12",;							//Ordem
						"T27_INDOIB",;				//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Oper Ind Bra",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Oper Partes Ind Brasil",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"",;							//Picture
						'Pertence(" 12")',;			//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"1=Sim;2=Não",;				//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;							//Arquivo
						"13",;								//Ordem
						"T27_INDOIE",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;									//Decimal
						"Oper Ind Ext",;					//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Oper Partes Ind Exterior",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"",;								//Picture
						'Pertence(" 12")',;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=Sim;2=Não",;					//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"14",;							//Ordem
						"T27_INDOID",;				//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Oper Ind Res",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Oper Ind Ext Residentes",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"",;							//Picture
						'Pertence(" 12")',;			//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"1=Sim;2=Não",;				//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"15",;							//Ordem
						"T27_INDGAF",;				//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Ger Ativ Fis",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Geração de Ativo Fiscal",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"",;							//Picture
						'Pertence(" 12")',;			//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"1=Sim;2=Não",;				//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;							//Arquivo
						"16",;								//Ordem
						"T27_INDRSO",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;									//Decimal
						"Reorg Soc",;						//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Reorganização Societária",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"",;								//Picture
						'Pertence(" 12")',;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=Sim;2=Não",;					//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T27",;							//Arquivo
						"17",;								//Ordem
						"T27_INDGPT",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;									//Decimal
						"Ger Pas Terc",;					//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Geração Passivo Terceiros",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"",;								//Picture
						'Pertence(" 12")',;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=Sim;2=Não",;					//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T27",;																																				//Arquivo
						"18",;																																					//Ordem
						"T27_INDBGP",;																																		//Campo
						"C",;																																					//Tipo
						1,;																																						//Tamanho
						0,;																																						//Decimal
						"Ben Ger Pas ",;																																		//Titulo
						"",;																																					//Titulo SPA
						"",;																																					//Titulo ENG
						"Beneficiários Ger Pas Ter",;																														//Descricao
						"",;																																					//Descricao SPA
						"",;																																					//Descricao ENG
						"",;																																					//Picture
						'Pertence(" 123")',;																																	//VALID
						"€€€€€€€€€€€€€€ ",;																																	//USADO
						"",;																																					//RELACAO
						"",;																																					//F3
						1,;																																						//NIVEL
						"…€",;																																					//RESERV
						"",;																																					//CHECK
						"",;																																					//TRIGGER
						"",;																																					//PROPRI
						"S",;																																					//BROWSE
						"A",;																																					//VISUAL
						"R",;																																					//CONTEXT
						"",;																																					//OBRIGAT
						"",;																																					//VLDUSER
						"1=Beneficiários finais identificados;2=Beneficiários finais não identificados;3=Beneficiários finais identificados e não identif",;	//CBOX
						"",;																																					//CBOX SPA
						"",;																																					//CBOX ENG
						"",;																																					//PICTVAR
						"",;																																					//WHEN
						"",;																																					//INIBRW
						"",;																																					//SXG
						"",;																																					//FOLDER
						"S" } )																																				//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"19",;							//Ordem
						"T27_INDRBT",;				//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Red Bas Trib",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Redução Base Tributária",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"",;							//Picture
						'Pertence(" 12")',;			//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"1=Sim;2=Não",;				//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME
		
		aAdd( aSX3, {	"T27",;					//Arquivo
						"20",;						//Ordem
						"T27_INDRAT",;			//Campo
						"C",;						//Tipo
						1,;							//Tamanho
						0,;							//Decimal
						"Red Ativos",;			//Titulo
						"",;						//Titulo SPA
						"",;						//Titulo ENG
						"Redução de Ativos",;	//Descricao
						"",;						//Descricao SPA
						"",;						//Descricao ENG
						"",;						//Picture
						'Pertence(" 12")',;		//VALID
						"€€€€€€€€€€€€€€ ",;		//USADO
						"",;						//RELACAO
						"",;						//F3
						1,;							//NIVEL
						"…€",;						//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"S",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"1=Sim;2=Não",;			//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S" } )					//PYME

		aAdd( aSX3, {	"T27",;							//Arquivo
						"21",;								//Ordem
						"T27_PERCRA",;					//Campo
						"N",;								//Tipo
						6,;									//Tamanho
						2,;									//Decimal
						"Perc Red At",;					//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Percentual Redução Ativos",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"@E 999.99",;						//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"22",;							//Ordem
						"T27_DSCSUM",;				//Campo
						"M",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Desc Sumária",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Descrição Sumária Fatos",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"23",;							//Ordem
						"T27_FUNJUR",;				//Campo
						"M",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Fund Jur",;					//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Fundamentação Jurídica",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;						//Arquivo
						"24",;							//Ordem
						"T27_JSTSUM",;				//Campo
						"M",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Just Sumária",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Justificativa Sumária",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T27",;										//Arquivo
						"25",;											//Ordem
						"T27_STATUS",;								//Campo
						"C",;											//Tipo
						1,;												//Tamanho
						0,;												//Decimal
						"Status Reg",;								//Titulo
						"",;											//Titulo SPA
						"",;											//Titulo ENG
						"Status do Registros",;						//Descricao
						"",;											//Descricao SPA
						"",;											//Descricao ENG
						"@!",;											//Picture
						'Pertence(" 01")',;							//VALID
						"€€€€€€€€€€€€€€€",;							//USADO
						"",;											//RELACAO
						"",;											//F3
						1,;												//NIVEL
						"€€",;											//RESERV
						"",;											//CHECK
						"",;											//TRIGGER
						"",;											//PROPRI
						"N",;											//BROWSE
						"A",;											//VISUAL
						"R",;											//CONTEXT
						"",;											//OBRIGAT
						"",;											//VLDUSER
						"0=Registro Válido;1=Registro Inválido",;	//CBOX
						"",;											//CBOX SPA
						"",;											//CBOX ENG
						"",;											//PICTVAR
						"",;											//WHEN
						"",;											//INIBRW
						"079",;										//SXG
						"",;											//FOLDER
						"S" } )										//PYME

		aAdd( aSX3, {	"T28",;				//Arquivo
						"01",;					//Ordem
						"T28_FILIAL",;		//Campo
						"C",;					//Tipo
						FWGetTamFilial,;		//Tamanho
						0,;						//Decimal
						"Filial",;				//Titulo
						"",;					//Titulo SPA
						"",;					//Titulo ENG
						"Filial",;				//Descricao
						"",;					//Descricao SPA
						"",;					//Descricao ENG
						"",;					//Picture
						"",;					//VALID
						"€€€€€€€€€€€€€€€",;	//USADO
						"",;					//RELACAO
						"",;					//F3
						1,;						//NIVEL
						"€€",;					//RESERV
						"",;					//CHECK
						"",;					//TRIGGER
						"",;					//PROPRI
						"S",;					//BROWSE
						"A",;					//VISUAL
						"R",;					//CONTEXT
						"",;					//OBRIGAT
						"",;					//VLDUSER
						"",;					//CBOX
						"",;					//CBOX SPA
						"",;					//CBOX ENG
						"",;					//PICTVAR
						"",;					//WHEN
						"",;					//INIBRW
						"033",;				//SXG
						"",;					//FOLDER
						"S" } )				//PYME

		aAdd( aSX3, {	"T28",;							//Arquivo
						"02",;								//Ordem
						"T28_ID",;							//Campo
						"C",;								//Tipo
						36,;								//Tamanho
						0,;									//Decimal
						"ID",;								//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Identificador do Registro",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€€",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"€€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"085",;							//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T28",;																															//Arquivo
						"03",;																																//Ordem
						"T28_CODTRB",;																													//Campo
						"C",;																																//Tipo
						2,;																																	//Tamanho
						0,;																																	//Decimal
						"Cód Tributo",;																													//Titulo
						"",;																																//Titulo SPA
						"",;																																//Titulo ENG
						"Código do Tributo",;																											//Descricao
						"",;																																//Descricao SPA
						"",;																																//Descricao ENG
						"@!",;																																//Picture
						'xFunVldCmp("T26",2)',;																											//VALID
						"€€€€€€€€€€€€€€ ",;																												//USADO
						'Iif(!INCLUI .and. !Empty(T28->T28_IDCODT),Posicione("T26",1,xFilial("T26")+T28->T28_IDCODT,"T26_CODIGO"),"")',;	//RELACAO
						"T26",;																															//F3
						1,;																																	//NIVEL
						"…€",;																																//RESERV
						"",;																																//CHECK
						"S",;																																//TRIGGER
						"",;																																//PROPRI
						"S",;																																//BROWSE
						"A",;																																//VISUAL
						"V",;																																//CONTEXT
						"",;																																//OBRIGAT
						"",;																																//VLDUSER
						"",;																																//CBOX
						"",;																																//CBOX SPA
						"",;																																//CBOX ENG
						"",;																																//PICTVAR
						"",;																																//WHEN
						'Posicione("T26",1,xFilial("T26")+T28->T28_IDCODT,"T26_CODIGO")',;															//INIBRW
						"",;																															//SXG
						"",;																																//FOLDER
						"S" } )																															//PYME

		aAdd( aSX3, {	"T28",;																															//Arquivo
						"04",;																																//Ordem
						"T28_DCODTR",;																													//Campo
						"C",;																																//Tipo
						220,;																																	//Tamanho
						0,;																																	//Decimal
						"Desc Tributo",;																													//Titulo
						"",;																																//Titulo SPA
						"",;																																//Titulo ENG
						"Descrição do Tributo",;																											//Descricao
						"",;																																//Descricao SPA
						"",;																																//Descricao ENG
						"@!",;																																//Picture
						"",;																											//VALID
						"€€€€€€€€€€€€€€ ",;																												//USADO
						'Iif(!INCLUI .and. !Empty(T28->T28_IDCODT),Posicione("T26",1,xFilial("T26")+T28->T28_IDCODT,"T26_DESCRI"),"")',;	//RELACAO
						"T26",;																															//F3
						1,;																																	//NIVEL
						"„€",;																																//RESERV
						"",;																																//CHECK
						"",;																																//TRIGGER
						"",;																																//PROPRI
						"N",;																																//BROWSE
						"V",;																																//VISUAL
						"V",;																																//CONTEXT
						"",;																																//OBRIGAT
						"",;																																//VLDUSER
						"",;																																//CBOX
						"",;																																//CBOX SPA
						"",;																																//CBOX ENG
						"",;																																//PICTVAR
						"",;																																//WHEN
						'Posicione("T26",1,xFilial("T26")+T28->T28_IDCODT,"T26_DESCRI")',;															//INIBRW
						"",;																															//SXG
						"",;																																//FOLDER
						"S" } )																															//PYME

		aAdd( aSX3, {	"T28",;					//Arquivo
						"05",;						//Ordem
						"T28_IDCODT",;			//Campo
						"C",;						//Tipo
						36,;						//Tamanho
						0,;							//Decimal
						"ID Cód Trib",;			//Titulo
						"",;						//Titulo SPA
						"",;						//Titulo ENG
						"ID Código do Tributo",;	//Descricao
						"",;						//Descricao SPA
						"",;						//Descricao ENG
						"",;						//Picture
						"",;						//VALID
						"€€€€€€€€€€€€€€ ",;		//USADO
						"",;						//RELACAO
						"",;						//F3
						1,;							//NIVEL
						"…€",;						//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"N",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;						//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"085",;					//SXG
						"",;						//FOLDER
						"S" } )					//PYME

		aAdd( aSX3, {	"T28",;							//Arquivo
						"06",;								//Ordem
						"T28_VLRTRB",;					//Campo
						"N",;								//Tipo
						16,;								//Tamanho
						2,;									//Decimal
						"Vlr Tributo",;					//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Valor Repercussão Tributo",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"@E 9,999,999,999,999.99",;		//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T28",;						//Arquivo
						"07",;							//Ordem
						"T28_ANOTRB",;				//Campo
						"C",;							//Tipo
						4,;								//Tamanho
						0,;								//Decimal
						"Ano Tributo",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Ano Repercussão Tributo",;	//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"9999",;						//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T29",;				//Arquivo
						"01",;					//Ordem
						"T29_FILIAL",;		//Campo
						"C",;					//Tipo
						FWGetTamFilial,;		//Tamanho
						0,;						//Decimal
						"Filial",;				//Titulo
						"",;					//Titulo SPA
						"",;					//Titulo ENG
						"Filial",;				//Descricao
						"",;					//Descricao SPA
						"",;					//Descricao ENG
						"",;					//Picture
						"",;					//VALID
						"€€€€€€€€€€€€€€€",;	//USADO
						"",;					//RELACAO
						"",;					//F3
						1,;						//NIVEL
						"€€",;					//RESERV
						"",;					//CHECK
						"",;					//TRIGGER
						"",;					//PROPRI
						"S",;					//BROWSE
						"A",;					//VISUAL
						"R",;					//CONTEXT
						"",;					//OBRIGAT
						"",;					//VLDUSER
						"",;					//CBOX
						"",;					//CBOX SPA
						"",;					//CBOX ENG
						"",;					//PICTVAR
						"",;					//WHEN
						"",;					//INIBRW
						"033",;				//SXG
						"",;					//FOLDER
						"S" } )				//PYME

		aAdd( aSX3, {	"T29",;							//Arquivo
						"02",;								//Ordem
						"T29_ID",;							//Campo
						"C",;								//Tipo
						36,;								//Tamanho
						0,;									//Decimal
						"ID",;								//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Identificador do Registro",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'TAFGeraID("TAF")',;				//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"085",;							//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T29",;																				//Arquivo
						"03",;																					//Ordem
						"T29_PERIOD",;																		//Campo
						"D",;																					//Tipo
						8,;																						//Tamanho
						0,;																						//Decimal
						"Período",;																			//Titulo
						"",;																					//Titulo SPA
						"",;																					//Titulo ENG
						"Período",;																			//Descricao
						"",;																					//Descricao SPA
						"",;																					//Descricao ENG
						"",;																					//Picture
						'xFunVldUni("T29",2,DToS(M->T29_PERIOD)+DToS(FwFldGet("T29_DTLUCL")),.F.)',;	//VALID
						"€€€€€€€€€€€€€€ ",;																	//USADO
						"",;																					//RELACAO
						"",;																					//F3
						1,;																						//NIVEL
						"…€",;																					//RESERV
						"",;																					//CHECK
						"",;																					//TRIGGER
						"",;																					//PROPRI
						"S",;																					//BROWSE
						"A",;																					//VISUAL
						"R",;																					//CONTEXT
						"",;																					//OBRIGAT
						"",;																					//VLDUSER
						"",;																					//CBOX
						"",;																					//CBOX SPA
						"",;																					//CBOX ENG
						"",;																					//PICTVAR
						"",;																					//WHEN
						"",;																					//INIBRW
						"",;																					//SXG
						"",;																					//FOLDER
						"S" } )																				//PYME

		aAdd( aSX3, {	"T29",;						//Arquivo
						"04",;							//Ordem
						"T29_VLRLUC",;				//Campo
						"N",;							//Tipo
						16,;							//Tamanho
						2,;								//Decimal
						"Luc Líquido",;				//Titulo
						"",;							//Titulo SPA
						"",;							//Titulo ENG
						"Lucro Líquido",;				//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"@E 9,999,999,999,999.99",;	//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"",;							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"T29",;																				//Arquivo
						"05",;																					//Ordem
						"T29_DTLUCL",;																		//Campo
						"D",;																					//Tipo
						8,;																						//Tamanho
						0,;																						//Decimal
						"Dt Apur Luc",;																		//Titulo
						"",;																					//Titulo SPA
						"",;																					//Titulo ENG
						"Data Final Apuração Lucro",;														//Descricao
						"",;																					//Descricao SPA
						"",;																					//Descricao ENG
						"",;																					//Picture
						'xFunVldUni("T29",2,DToS(FwFldGet("T29_PERIOD"))+DToS(M->T29_DTLUCL),.F.)',;	//VALID
						"€€€€€€€€€€€€€€ ",;																	//USADO
						"",;																					//RELACAO
						"",;																					//F3
						1,;																						//NIVEL
						"…€",;																					//RESERV
						"",;																					//CHECK
						"",;																					//TRIGGER
						"",;																					//PROPRI
						"S",;																					//BROWSE
						"A",;																					//VISUAL
						"R",;																					//CONTEXT
						"",;																					//OBRIGAT
						"",;																					//VLDUSER
						"",;																					//CBOX
						"",;																					//CBOX SPA
						"",;																					//CBOX ENG
						"",;																					//PICTVAR
						"",;																					//WHEN
						"",;																					//INIBRW
						"",;																					//SXG
						"",;																					//FOLDER
						"S" } )																				//PYME

		aAdd( aSX3, {	"T29",;							//Arquivo
						"06",;								//Ordem
						"T29_VLRREC",;					//Campo
						"N",;								//Tipo
						16,;								//Tamanho
						2,;									//Decimal
						"Rec Bruta",;						//Titulo
						"",;								//Titulo SPA
						"",;								//Titulo ENG
						"Receita Bruta Período Ant",;	//Descricao
						"",;								//Descricao SPA
						"",;								//Descricao ENG
						"@E 9,999,999,999,999.99",;		//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T29",;										//Arquivo
						"07",;											//Ordem
						"T29_STATUS",;								//Campo
						"C",;											//Tipo
						1,;												//Tamanho
						0,;												//Decimal
						"Status Reg",;								//Titulo
						"",;											//Titulo SPA
						"",;											//Titulo ENG
						"Status do Registros",;						//Descricao
						"",;											//Descricao SPA
						"",;											//Descricao ENG
						"@!",;											//Picture
						'Pertence(" 01")',;							//VALID
						"€€€€€€€€€€€€€€€",;							//USADO
						"",;											//RELACAO
						"",;											//F3
						1,;												//NIVEL
						"€€",;											//RESERV
						"",;											//CHECK
						"",;											//TRIGGER
						"",;											//PROPRI
						"N",;											//BROWSE
						"A",;											//VISUAL
						"R",;											//CONTEXT
						"",;											//OBRIGAT
						"",;											//VLDUSER
						"0=Registro Válido;1=Registro Inválido",;	//CBOX
						"",;											//CBOX SPA
						"",;											//CBOX ENG
						"",;											//PICTVAR
						"",;											//WHEN
						"",;											//INIBRW
						"079",;										//SXG
						"",;											//FOLDER
						"S" } )										//PYME

	Case "TAF1180/0035" $ cUpdate
	
		Aadd(aSX3,{	"CEM",;									//Arquivo
						"07",;								//Ordem
						"CEM_CNPJ",;						//Campo
						"C",;								//Tipo
						14,;								//Tamanho
						0,;				   					//Decimal
						"CNPJ/CPF",;						//Titulo
						"RCPJ/RFC",;						//Titulo SPA
						"LERN/ITR",;						//Titulo ENG
						"CNPJ/CPF do Dirigente",;			//Descricao
						"RCPJ/RFC de Dirigente",;			//Descricao SPA
						"Leader's LERN/ITR",;				//Descricao ENG
						"@!",;								//Picture
						'(Vazio().Or.XFUNVldPJF("CEM_PESSOA", ,.T.))',;		//VALID
						"€€€€€€€€€€€€€€ ",;					//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"„€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME

		Aadd(aSX3,{	"CEM",;									//Arquivo
						"08",;								//Ordem
						"CEM_NOMEMP",;						//Campo
						"C",;								//Tipo
						220,;								//Tamanho
						0,;				   					//Decimal
						"Nome/Empres.",;					//Titulo
						"Nomb/Empres",;						//Titulo SPA
						"Name/Company",;					//Titulo ENG
						"Nome ou Nome Empresa",;			//Descricao
						"Nomb o Nombre Empresa",;			//Descricao SPA
						"Name or Company Name",;			//Descricao ENG
						"@!",;								//Picture
						"XFUNVld(2,.F.)",;					//VALID
						"€€€€€€€€€€€€€€ ",;					//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV - Obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME

	Case "TAF1180/0036" $ cUpdate

		aAdd( aSX3, {	"CAT",;					//Arquivo
						"08",;						//Ordem
						"CAT_INDFIN",;			//Campo
						"C",;						//Tipo
						1,;							//Tamanho
						0,;							//Decimal
						"Ind Saldo Fi",;			//Titulo
						"Ind Sldo Fin",;			//Titulo SPA
						"End Bal Ind",;			//Titulo ENG
						"Ind. Saldo Final",;		//Descricao
						"Ind. Saldo Final",;		//Descricao SPA
						"End Balance Ind",;		//Descricao ENG
						"",;						//Picture
						'Pertence("12")',;		//VALID
						"€€€€€€€€€€€€€€ ",;		//USADO
						"",;						//RELACAO
						"",;						//F3
						1,;							//NIVEL
						"…€",;						//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"S",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"1=Credor;2=Devedor",;	//CBOX
						"1=Acreedor;2=Deudor",;	//CBOX SPA
						"1=Creditor;2=Debtor",;	//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S" } )					//PYME

	Case "TAF1180/0037" $ cUpdate

		aAdd( aSX3, {	"CRP",;					//Arquivo
						"05",;						//Ordem
						"CRP_DAGEQU",;			//Campo
						"C",;						//Tipo
						220,;						//Tamanho
						0,;							//Decimal
						"Age. Quimico",;			//Titulo
						"Ag. Quimico",;			//Titulo SPA
						"Chem Agent",;			//Titulo ENG
						"Desc. Agente Quimico",;	//Descricao
						"Desc. Agente Quimico",;	//Descricao SPA
						"Desc Chemical Agent",;	//Descricao ENG
						"@!",;						//Picture
						"",;						//VALID
						"€€€€€€€€€€€€€€ ",;		//USADO
						"XFUNRelac(73)",;			//RELACAO
						"",;						//F3
						1,;							//NIVEL
						"„€",;						//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"N",;						//BROWSE
						"V",;						//VISUAL
						"V",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;						//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S" } )					//PYME

		aAdd( aSX3, {	"CRP",;						//Arquivo
						"07",;							//Ordem
						"CRP_DCODAN",;				//Campo
						"C",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Cod. Analise",;				//Titulo
						"Cod.Analisis",;				//Titulo SPA
						"Analysis Cd",;				//Titulo ENG
						"Desc. Codigo Analise",;		//Descricao
						"Desc. Codigo Analisis",;	//Descricao SPA
						"Desc. Analysis Code",;		//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;			//USADO
						"XFUNRelac(74)",;				//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"V",;							//VISUAL
						"V",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME
						
	 Case "TAF1180/0038" $ cUpdate
	
		Aadd(aSX3,{	"CGP",;							//Arquivo
						"12",;								//Ordem
						"CGP_PERTOT",;					//Campo
						"N",;								//Tipo
						13,;								//Tamanho
						4,;				   					//Decimal
						"Perc Total",;					//Titulo
						"Porc Total",;					//Titulo SPA
						"Total Perc",;					//Titulo ENG
						"Percentual Total",;			    //Descricao
						"Porcentaje Total",;			//Descricao SPA
						"Total Percentage",;			//Descricao ENG
						"@E 99,999,999.9999",;			//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME
		
		Aadd(aSX3,{	"CGP",;							//Arquivo
						"12",;								//Ordem
						"CGP_PERVOT",;					//Campo
						"N",;								//Tipo
						13,;								//Tamanho
						4,;				   					//Decimal
						"Perc Votante",;					//Titulo
						"Porc Votante",;					//Titulo SPA
						"Voting %",;					   //Titulo ENG
						"Percentual Votante",;			//Descricao
						"Porcentaje Votante",;			//Descricao SPA
						"Voting Percentage",;			//Descricao ENG
						"@E 99,999,999.9999",;			//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;	   							//F3
						1,;			   						//NIVEL
						"…€",;								//RESERV - Não obrigatório
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S"})								//PYME
						
	Case "TAF1180/0039" $ cUpdate
	
		aAdd( aSX3, {	"C93",;															//Arquivo
					"08",;																	//Ordem
					"C93_INDDEC",;														//Campo
					"C",;																	//Tipo
					6,;																		//Tamanho
					0,;																		//Decimal
					"Id.Ind.Susp.",;														//Titulo
					"Id.Ind.Susp.",;														//Titulo SPA
					"Susp.Ind. ID",;														//Titulo ENG
					"Id. Indicador Suspensao",;											//Descricao
					"Id. Indicador suspension",;										//Descricao SPA
					"Suspension Indicator ID",;											//Descricao ENG
					"@!",;																	//Picture
					"XFUNVldCmp('C8S',,,,2,.T.)",;										//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					"",;																	//RELACAO
					"C8S",;																//F3
					1,;																		//NIVEL
					"…€",;																	//RESERV
					"",;																	//CHECK
					"S",;																	//TRIGGER
					"",;																	//PROPRI
					"S",;																	//BROWSE
					"A",;																	//VISUAL
					"R",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"",;																	//CBOX
					"",;																	//CBOX SPA
					"",;																	//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					"",;																	//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )	
		
		aAdd( aSX3, {	"C93",;											           	//Arquivo
					"09",;																	//Ordem
					"C93_DINDDE",;														//Campo
					"C",;																	//Tipo
					220,;																	//Tamanho
					0,;																		//Decimal
					"Des.Ind.Susp.",;														//Titulo
					"Des.Ind.Susp.",;														//Titulo SPA
					"Susp Ind Des",;														//Titulo ENG
					"Des. Indicador Suspensao",;										//Descricao
					"Des. indicador suspension",;										//Descricao SPA
					"Suspension Indicator Desc",;										//Descricao ENG
					"@!",;																	//Picture
					"",;																	//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					"XFUNRELAC(75,'C93_INDDEC')",;								    	//RELACAO
					"",;															    	//F3
					1,;																		//NIVEL
					"„€",;																	//RESERV
					"",;																	//CHECK
					"",;																	//TRIGGER
					"",;																	//PROPRI
					"N",;																	//BROWSE
					"V",;																	//VISUAL
					"V",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"",;																	//CBOX
					"",;																	//CBOX SPA
					"",;																	//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					"",;																	//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )				

							
	Case "TAF1180/0040" $ cUpdate
	
		aAdd( aSX3, {	"C92",;															//Arquivo
					"12",;																	//Ordem
					"C92_ALQRAT",;														//Campo
					"N",;																	//Tipo
					1,;																		//Tamanho
					0,;																		//Decimal
					"Alíq. RAT",;															//Titulo
					"Alíc. RAT",;															//Titulo SPA
					"Fat Rate",;															//Titulo ENG
					"Aliquota RAT",;														//Descricao
					"Alicuota RAT",;														//Descricao SPA
					"RAT Rate",;															//Descricao ENG
					"@E 9",;																//Picture
					"",;																	//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					"",;																	//RELACAO
					"",;																	//F3
					1,;																		//NIVEL
					"„€",;																	//RESERV
					"",;																	//CHECK
					"S",;																	//TRIGGER
					"",;																	//PROPRI
					"S",;																	//BROWSE
					"A",;																	//VISUAL
					"R",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"",;																	//CBOX
					"",;																	//CBOX SPA
					"",;																	//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					"",;																	//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )
					
		aAdd( aSX3, {	"C92",;															//Arquivo
					"23",;																	//Ordem
					"C92_DPRORA",;														//Campo
					"C",;																	//Tipo
					220,;																	//Tamanho
					0,;																		//Decimal
					"Des.Proc RAT",;														//Titulo
					"Des.Proc RAT",;														//Titulo SPA
					"Des.Proc RAT",;														//Titulo ENG
					"Descricao Processo RAT ",;											//Descricao
					"Descripción Proceso RAT",;											//Descricao SPA
					"Description Process RAT",;											//Descricao ENG
					"@!",;																	//Picture
					"",;																	//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					'IIF(!INCLUI,XFUNRelac(76, "C92_PRORAT"),"")',;					//RELACAO
					"",;																	//F3
					1,;																		//NIVEL
					"„€",;																	//RESERV
					"",;																	//CHECK
					"",;																	//TRIGGER
					"",;																	//PROPRI
					"S",;																	//BROWSE
					"V",;																	//VISUAL
					"V",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"",;																	//CBOX
					"",;																	//CBOX SPA
					"",;																	//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					'XFUNRelac(76, "C92_PRORAT")',;										//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )	
		
		aAdd( aSX3, {	"C92",;															//Arquivo
					"24",;																	//Ordem
					"C92_PROFAP",;														//Campo
					"C",;																	//Tipo
					6,;																		//Tamanho
					0,;																		//Decimal
					"Proc. FAP",;															//Titulo
					"Proc. FAP",;															//Titulo SPA
					"FAP Proc.",;															//Titulo ENG
					"Proc. Adm. Judic. FAP",;											//Descricao
					"Proc. Adm. Judic. FAP",;											//Descricao SPA
					"FAP Legal Adm. Process",;											//Descricao ENG
					"@!",;																	//Picture
					'xFunvldCmp("C1G",3)',;												//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					'',;																	//RELACAO
					"C1G",;																//F3
					1,;																		//NIVEL
					"„€",;																	//RESERV
					"",;																	//CHECK
					"S",;																	//TRIGGER
					"",;																	//PROPRI
					"S",;																	//BROWSE
					"A",;																	//VISUAL
					"R",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"",;																	//CBOX
					"",;																	//CBOX SPA
					"",;																	//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					"",;																	//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )	
		
					
		aAdd( aSX3, {	"C92",;															//Arquivo
					"25",;																	//Ordem
					"C92_DPROFA",;														//Campo
					"C",;																	//Tipo
					220,;																	//Tamanho
					0,;																		//Decimal
					"Des.Proc FAP",;														//Titulo
					"Des.Proc FAP",;														//Titulo SPA
					"Des.Proc FAP",;														//Titulo ENG
					"Descricao Processo FAP ",;											//Descricao
					"Descripción proceso FAP ",;											//Descricao SPA
					"Description Process FAP",;											//Descricao ENG
					"@!",;																	//Picture
					"",;																	//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					'IIF(!INCLUI,XFUNRelac(76, "C92_PROFAP"),"")',;					//RELACAO
					"",;																	//F3
					1,;																		//NIVEL
					"„€",;																	//RESERV
					"",;																	//CHECK
					"",;																	//TRIGGER
					"",;																	//PROPRI
					"S",;																	//BROWSE
					"V",;																	//VISUAL
					"V",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"",;																	//CBOX
					"",;																	//CBOX SPA
					"",;																	//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					'XFUNRelac(76, "C92_PROFAP")',;										//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )	
		
		aAdd( aSX3, {	"C92",;															//Arquivo
					"26",;																	//Ordem
					"C92_TPCAEP",;														//Campo
					"C",;																	//Tipo
					1,;																		//Tamanho
					0,;																		//Decimal
					"Tipo CAEPF",;														//Titulo
					"Tipo CAEPF",;														//Titulo SPA
					"CAEPF Type",;														//Titulo ENG
					"Tipo de CAEPF",;														//Descricao
					"Tipo de CAEPF",;														//Descricao SPA
					"CAEPF Type",;														//Descricao ENG
					"@!",;																	//Picture
					'Pertence(" 123")',;													//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					'IIF(!INCLUI,XFUNRelac(76, "C92_PROFAP"),"")',;					//RELACAO
					"",;																	//F3
					1,;																		//NIVEL
					"„€",;																	//RESERV
					"",;																	//CHECK
					"",;																	//TRIGGER
					"",;																	//PROPRI
					"S",;																	//BROWSE
					"A",;																	//VISUAL
					"R",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"1= Contribuinte Individual;2= Produtor Rural;3= Segurado Especial.",;	//CBOX
					"1= Contribuyente Individual;2= Productor Rural;3= Asegurado Especial.",;	//CBOX SPA
					"1=Individual Taxpayer;2=Rural Producer;3=Special Insured.",;				//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					"",;																	//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )								 

		aAdd( aSX3, {	"C92",;															//Arquivo
					"06",;																	//Ordem
					"C92_TPINSC",;														//Campo
					"C",;																	//Tipo
					1,;																		//Tamanho
					0,;																		//Decimal
					"Tp.Inscricao",;														//Titulo
					"Tp.Inscripci",;														//Titulo SPA
					"Regist Tp",;															//Titulo ENG
					"Tp. Inscricao do Contrib.",;										//Descricao
					"Tp. Inscripcion de Contr",;										//Descricao SPA
					"Taxpayer Registration Typ",;										//Descricao ENG
					"@!",;																	//Picture
					'Pertence(" 134") .and. xFunVld(2) .And. XVldTNrIns(M->C92_TPINSC,FWFLDGET("C92_NRINSC"))',;													//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					'',;																	//RELACAO
					"",;																	//F3
					1,;																		//NIVEL
					"…€",;																	//RESERV
					"",;																	//CHECK
					"",;																	//TRIGGER
					"",;																	//PROPRI
					"S",;																	//BROWSE
					"A",;																	//VISUAL
					"R",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"1=CNPJ;3=CAEPF;4=CNO",;												//CBOX
					"1=RCPJ;3=CAEPF;4=CNO",;												//CBOX SPA
					"1=CNPJ;3=CAEPF;4=CNO",;												//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					"",;																	//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )	
		
		aAdd( aSX3, {	"C92",;															//Arquivo
					"07",;																	//Ordem
					"C92_NRINSC",;														//Campo
					"C",;																	//Tipo
					14,;																		//Tamanho
					0,;																		//Decimal
					"Nr.Inscricao",;														//Titulo
					"Nr.Inscripci",;														//Titulo SPA
					"Registr. Num",;														//Titulo ENG
					"Num. Inscricao do Contrib",;										//Descricao
					"Nº Inscripcion del Contr.",;										//Descricao SPA
					"Contr. Registr. Number",;											//Descricao ENG
					"@!",;																	//Picture
					'iif( M->C92_TPINSC $ "1" , XVldTNrIns(FWFLDGET("C92_TPINSC"),M->C92_NRINSC), .T. ) .And. xFunVld(2)',;													//VALID
					"€€€€€€€€€€€€€€ ",;													//USADO
					'',;																	//RELACAO
					"",;																	//F3
					1,;																		//NIVEL
					"…€",;																	//RESERV
					"",;																	//CHECK
					"",;																	//TRIGGER
					"",;																	//PROPRI
					"S",;																	//BROWSE
					"A",;																	//VISUAL
					"R",;																	//CONTEXT
					"",;																	//OBRIGAT
					"",;																	//VLDUSER
					"",;																	//CBOX
					"",;																	//CBOX SPA
					"",;																	//CBOX ENG
					"",;																	//PICTVAR
					"",;																	//WHEN
					"",;																	//INIBRW
					"",;																	//SXG
					"1",;																	//FOLDER
					"S" } )						

		Case "TAF1180/0041" $ cUpdate
	
			aAdd( aSX3, {	"C8R",;															//Arquivo
						"20",;																	//Ordem
						"C8R_REPREC",;														//Campo
						"C",;																	//Tipo
						1,;																		//Tamanho
						0,;																		//Decimal
						"Rub.Rep.Avis",;														//Titulo
						"Rub.Rep.Avis",;														//Titulo SPA
						"PItem Notice",;														//Titulo ENG
						"Rub. Repercute no Aviso",;											//Descricao
						"Rub.Repercute en aviso",;										//Descricao SPA
						"PayItem Reverb in Notice",;											//Descricao ENG
						"@!",;																	//Picture
						'Pertence(" 12")',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"1=Sim;2=Nao",;																	//CBOX
						"1=Si;2=No",;																	//CBOX SPA
						"1=Yes;2=No",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )	
					

			aAdd( aSX3, {	"C8R",;															//Arquivo
						"08",;																	//Ordem
						"C8R_NATRUB",;														//Campo
						"C",;																	//Tipo
						6,;																		//Tamanho
						0,;																		//Decimal
						"Nat.Rubrica",;														//Titulo
						"Mod.Rubrica",;														//Titulo SPA
						"Item Class",;														//Titulo ENG
						"Cod.Naturez.Rubrica",;												//Descricao
						"Cod. Modalidad Rubrica",;											//Descricao SPA
						"Item Class Code",;													//Descricao ENG
						"@!",;																	//Picture
						'',;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"C89",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )	
						
			aAdd( aSX3, {	"C8R",;															//Arquivo
						"10",;																	//Ordem
						"C8R_INDTRB",;														//Campo
						"C",;																	//Tipo
						1,;																		//Tamanho
						0,;																		//Decimal
						"Ind.Tp.Rub",;														//Titulo
						"Ind.Tp.Rub",;														//Titulo SPA
						"Item Ind Tp",;														//Titulo ENG
						"Indic.Tipo de Rubrica",;											//Descricao
						"Indic.tipo de rubrica",;											//Descricao SPA
						"Item Indic Type",;													//Descricao ENG
						"@!",;																	//Picture
						'Pertence(" 1234")',;												//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"1=Vencimento;2=Desconto;3=Informativa;4=Informativa dedutora",;																	//CBOX
						"1=Vencimiento;2=Descuento;3=Informativa;4=Informativa restadora",;																	//CBOX SPA
						"1=Expiration;2=Discount;3=Informative;4=Deduction informative",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )			
						
			aAdd( aSX3, {	"C8R",;															//Arquivo
						"11",;																	//Ordem
						"C8R_CINTPS",;														//Campo
						"C",;																	//Tipo
						6,;																		//Tamanho
						0,;																		//Decimal
						"Cd.Inc.Tr.Pr",;														//Titulo
						"Cd.Inc.Tr.Pr",;														//Titulo SPA
						"S.S.Tax I.C.",;														//Titulo ENG
						"Cod. inc. trib Prev. Soc.",;										//Descricao
						"Cod. inc. trib Prev. Soc.",;										//Descricao SPA
						"Soc. Sec. Tax Inc. Cd.",;											//Descricao ENG
						"@!",;																	//Picture
						'XFUNVldCmp("C8T",,,,2,.T.)',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"C8T",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )							
						
			aAdd( aSX3, {	"C8R",;															//Arquivo
						"13",;																	//Ordem
						"C8R_CINTIR",;														//Campo
						"C",;																	//Tipo
						6,;																		//Tamanho
						0,;																		//Decimal
						"Cd.Inc.Tr.IR",;														//Titulo
						"Cd.Inc.Tr.IR",;														//Titulo SPA
						"IRRF T.I.Cd.",;														//Titulo ENG
						"Cod. inc. trib. IRRF",;												//Descricao
						"Cod. inc. trib. IRRF",;												//Descricao SPA
						"IRRF Tax Inc. Cd.",;												//Descricao ENG
						"@!",;																	//Picture
						'XFUNVldCmp("C8U",,,,2,.T.)',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"C8U",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )							
						
						
		aAdd( aSX3, {	"C8R",;															//Arquivo
						"15",;																	//Ordem
						"C8R_CINTFG",;														//Campo
						"C",;																	//Tipo
						2,;																		//Tamanho
						0,;																		//Decimal
						"Cd.Inc.Tr.FG",;														//Titulo
						"Cd.Inc.FGTS",;														//Titulo SPA
						"FGTS Inc Cd",;														//Titulo ENG
						"Cod. inc. trib. FGTS",;												//Descricao
						"Cod.inc.trib.FGTS",;												//Descricao SPA
						"Code levies on FGTS Tax",;												//Descricao ENG
						"@!",;																	//Picture
						'Pertence(" |00|11|12|21|91")',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"00=Nao e Base de Calculo;11=Base Calculo;12=Base Calculo 13º;21=Base Calculo Rescisorio;91=Suspensa em decorrencia dec. judicial",;																	//CBOX
						"00=No es Base de Calculo;11=Base Calculo;12=Base Calculo Aguinaldo;21=Base Calculo Rescisorio;91=Suspend. debido al dec. judicia",;																	//CBOX SPA
						"00=Not a Calculate Base;11=Calculate Base;12=Calculate Base 13th;21=Termination Calculation Base;91=Suspended due to leg decisio",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )	
									
			aAdd( aSX3, {	"C8R",;															//Arquivo
						"16",;																	//Ordem
						"C8R_CINTSL",;														//Campo
						"C",;																	//Tipo
						2,;																		//Tamanho
						0,;																		//Decimal
						"Cd.Inc.Tr.Sd",;														//Titulo
						"Cd.Inc.Tr.Sd",;														//Titulo SPA
						"Un.T.Inc.Cd.",;														//Titulo ENG
						"Cod. inc. trib Cont. Sind",;												//Descricao
						"Cod.inc.trib.cont.Sind.",;												//Descricao SPA
						"Union Tax. Inc. Cd.",;												//Descricao ENG
						"@!",;																	//Picture
						'Pertence("  00113191")',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"00=Nao e base de calculo;11=Base de calculo;31=Valor da contribuicao sindical laboral descontada;91=Incidencia suspensa         ",;																	//CBOX
						"00=No es base de calculo;11=Base de calculo;31=Valor de aporte sindical laboral descontada;91=Incidencia suspendida             ",;																	//CBOX SPA
						"00=Not Calculation Base;11=Calculation Base;31=Deducted value of labor union contribution;91=Suspended incidence                ",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )							
										

			aAdd( aSX3, {	"C8R",;															//Arquivo
						"17",;																	//Ordem
						"C8R_REPDSR",;														//Campo
						"C",;																	//Tipo
						1,;																		//Tamanho
						0,;																		//Decimal
						"Rub.Rep.DSR ",;														//Titulo
						"Rub.Rep.DSR ",;														//Titulo SPA
						"DSR Aff. Sig",;														//Titulo ENG
						"Rubrica Repercute no DSR",;												//Descricao
						"Rubrica repercute en DSR",;												//Descricao SPA
						"Signature Affects DSR",;												//Descricao ENG
						"@!",;																	//Picture
						'Pertence(" 12")',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"1=Sim;2=Nao                                                                                                                     ",;																	//CBOX
						"1=Si;2=No                                                                                                                       ",;																	//CBOX SPA
						"1=Yes;2=No                                                                                                                      ",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )								
						
						
						
			aAdd( aSX3, {	"C8R",;															//Arquivo
						"18",;																	//Ordem
						"C8R_REPDTE",;														//Campo
						"C",;																	//Tipo
						1,;																		//Tamanho
						0,;																		//Decimal
						"Rub.Rep.13º",;														//Titulo
						"Rub.Rep.Agui",;														//Titulo SPA
						"Sign.Aff.13",;														//Titulo ENG
						"Rubrica Repercute no 13º",;												//Descricao
						"Rubrica reperc.en Aguinal",;												//Descricao SPA
						"Signature Affects 13th",;												//Descricao ENG
						"@!",;																	//Picture
						'Pertence(" 12")',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"1=Sim;2=Nao                                                                                                                                                                                                                                          ",;																	//CBOX
						"1=Si;2=No                                                                                                                       ",;																	//CBOX SPA
						"1=Yes;2=No                                                                                                                      ",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )	
						
			aAdd( aSX3, {	"C8R",;															//Arquivo
						"19",;																	//Ordem
						"C8R_REPFER",;														//Campo
						"C",;																	//Tipo
						1,;																		//Tamanho
						0,;																		//Decimal
						"Rub.Rep.Fer.",;														//Titulo
						"Rub.Rep.Vac.",;														//Titulo SPA
						"Sign.Aff.Vac",;														//Titulo ENG
						"Rubrica Repercute ferias",;												//Descricao
						"Rubrica repercute vacacio",;												//Descricao SPA
						"Signature Affects Vacatio",;												//Descricao ENG
						"@!",;																	//Picture
						'Pertence(" 12")',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"1=Sim;2=Nao                                                                                                                                                                                                                                          ",;																	//CBOX
						"1=Si;2=No                                                                                                                       ",;																	//CBOX SPA
						"1=Yes;2=No                                                                                                                      ",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )													
									
			aAdd( aSX3, {	"C8R",;															//Arquivo
						"20",;																	//Ordem
						"C8R_REPREC",;														//Campo
						"C",;																	//Tipo
						1,;																		//Tamanho
						0,;																		//Decimal
						"Rub.Rep.Avis",;														//Titulo
						"Rub.Rep.Avis",;														//Titulo SPA
						"PItem Notice",;														//Titulo ENG
						"Rub. Repercute no Aviso",;												//Descricao
						"Rub.Repercute en aviso",;												//Descricao SPA
						"PayItem Reverb in Notice",;												//Descricao ENG
						"@!",;																	//Picture
						'Pertence(" 12")',;										//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"1=Sim;2=Nao                                                                                                                                                                                                                                          ",;																	//CBOX
						"1=Si;2=No                                                                                                                       ",;																	//CBOX SPA
						"1=Yes;2=No                                                                                                                      ",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )															//PYME
						
	Case "TAF1180/0042" $ cUpdate
	
		aAdd( aSX3, {	"T03",;															//Arquivo
					    "04",;															//Ordem
					    "T03_FPAS",;													//Campo
						"C",;															//Tipo
						6,;																//Tamanho
						0,;																//Decimal
						"Id. Cód Terc",;												//Titulo
						"Id. Cód Terc",;												//Titulo SPA
						"Id. Cód Terc",;												//Titulo ENG
						"Código Terceiro",;												//Descricao
						"Código Terceiro",;												//Descricao SPA
						"Third Party Code",;											//Descricao ENG
						"@!",;															//Picture
						"XFUNVldCmp('C8A',,,,1,.T.)",;									//VALID
						"€€€€€€€€€€€€€€ ",;												//USADO
						"",;															//RELACAO
						"C8A2",;														//F3
						1,;																//NIVEL
						"…€",;															//RESERV
						"",;															//CHECK
						"S",;															//TRIGGER
						"",;															//PROPRI
						"S",;															//BROWSE
						"A",;															//VISUAL
						"R",;															//CONTEXT
						"",;															//OBRIGAT
						"",;															//VLDUSER
						"",;															//CBOX
						"",;															//CBOX SPA
						"",;															//CBOX ENG
						"",;															//PICTVAR
						"",;															//WHEN
						"",;															//INIBRW
						"",;															//SXG
						"1",;															//FOLDER
						"S" } )	
						
		aAdd( aSX3, {	"T03",;															//Arquivo
					    "05",;															//Ordem
					    "T03_CODTER",;													//Campo
						"C",;															//Tipo
						4,;																//Tamanho
						0,;																//Decimal
						"Desc Cod Ter",;												//Titulo
						"Desc Cod Ter",;												//Titulo SPA
						"Desc Cod Ter",;												//Titulo ENG
						"Desc. de Código Terceiro",;									//Descricao
						"Desc. de Código Terceiro",;									//Descricao SPA
						"Desc. Third Party Code",;										//Descricao ENG
						"@!",;															//Picture
						"",;															//VALID
						"€€€€€€€€€€€€€€ ",;												//USADO
						"IF(!INCLUI.AND.!EMPTY(T03->T03_FPAS),POSICIONE('C8A',1, xFilial('C8A')+T03->T03_FPAS,'C8A_CODTER'),'')                          ",;															//RELACAO
						"",;															//F3
						1,;																//NIVEL
						"„€",;															//RESERV
						"",;															//CHECK
						"",;															//TRIGGER
						"",;															//PROPRI
						"N",;															//BROWSE
						"V",;															//VISUAL
						"V",;															//CONTEXT
						"",;															//OBRIGAT
						"",;															//VLDUSER
						"",;															//CBOX
						"",;															//CBOX SPA
						"",;															//CBOX ENG
						"",;															//PICTVAR
						"",;															//WHEN
						"",;															//INIBRW
						"",;															//SXG
						"1",;															//FOLDER
						"S" } )
						
		Case "TAF1180/0043" $ cUpdate
		
			//Atualiza os Combobox do TAF que contem espaços em branco
			FVldCmbBox( @aSX3 )

		Case "TAF1180/0044" $ cUpdate
			
			aAdd( aSX3, {	"CU0",;															//Arquivo
						    "02",;															//Ordem
						    "CU0_ID",;													//Campo
							"C",;															//Tipo
							36,;																//Tamanho
							0,;																//Decimal
							"ID",;												//Titulo
							"ID",;												//Titulo SPA
							"ID",;												//Titulo ENG
							"Identificador do Registro",;									//Descricao
							"Identificador registro",;									//Descricao SPA
							"Record Identifier",;										//Descricao ENG
							"@!",;															//Picture
							"",;															//VALID
							"€€€€€€€€€€€€€€",;												//USADO
							"TAFGeraID()",;															//RELACAO
							"",;															//F3
							1,;																//NIVEL
							"„€",;															//RESERV
							"",;															//CHECK
							"",;															//TRIGGER
							"",;															//PROPRI
							"S",;															//BROWSE
							"A",;															//VISUAL
							"R",;															//CONTEXT
							"",;															//OBRIGAT
							"",;															//VLDUSER
							"",;															//CBOX
							"",;															//CBOX SPA
							"",;															//CBOX ENG
							"",;															//PICTVAR
							"",;															//WHEN
							"",;															//INIBRW
							"",;															//SXG
							"",;															//FOLDER
							"S" } )		

		Case "TAF1180/0047" $ cUpdate

			aAdd( aSX3, {	"C1O",;											//Arquivo
							"16",;												//Ordem
							"C1O_DTCRIA",;									//Campo
							"D",;												//Tipo
							8,;													//Tamanho
							0,;													//Decimal
							"Data Criação",;									//Titulo
							"Data Criação",;									//Titulo SPA
							"Data Criação",;									//Titulo ENG
							"Data de Criação",;								//Descricao
							"Data de Criação",;								//Descricao SPA
							"Data de Criação",;								//Descricao ENG
							"",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"C1P",;											//Arquivo
							"07",;												//Ordem
							"C1P_DTCRIA",;									//Campo
							"D",;												//Tipo
							8,;													//Tamanho
							0,;													//Decimal
							"Data Criação",;									//Titulo
							"Data Criação",;									//Titulo SPA
							"Data Criação",;									//Titulo ENG
							"Data de Criação",;								//Descricao
							"Data de Criação",;								//Descricao SPA
							"Data de Criação",;								//Descricao ENG
							"",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CH5",;											//Arquivo
							"03",;												//Ordem
							"CH5_ANOCAL",;									//Campo
							"C",;												//Tipo
							4,;													//Tamanho
							0,;													//Decimal
							"Ano Calend.",;									//Titulo
							"Ano Calend.",;									//Titulo SPA
							"Ano Calend.",;									//Titulo ENG
							"Ano Calendário Vigência",;						//Descricao
							"Ano Calendário Vigência",;						//Descricao SPA
							"Ano Calendário Vigência",;						//Descricao ENG
							"9999",;											//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CH5",;																			//Arquivo
							"04",;																				//Ordem
							"CH5_TABECF",;																	//Campo
							"C",;																				//Tipo
							2,;																					//Tamanho
							0,;																					//Decimal
							"Tab Reg ECF",;																	//Titulo
							"Tab Reg ECF",;																	//Titulo SPA
							"ECF Rec Tab",;																	//Titulo ENG
							"Tabela Registro ECF",;															//Descricao
							"Tabla registro ECF",;															//Descricao SPA
							"ECF Record Table",;																//Descricao ENG
							"@!",;																				//Picture
							'Pertence("  |01|02|03|04|05|06|07|08|09|10|11|12|13|14|15|16|17|18")',;	//VALID
							"€€€€€€€€€€€€€€ ",;																//USADO
							"",;																				//RELACAO
							"",;																				//F3
							1,;																					//NIVEL
							"…€",;																				//RESERV
							"",;																				//CHECK
							"",;																				//TRIGGER
							"",;																				//PROPRI
							"S",;																				//BROWSE
							"A",;																				//VISUAL
							"R",;																				//CONTEXT
							"",;																				//OBRIGAT
							"",;																				//VLDUSER
							"",;																				//CBOX
							"",;																				//CBOX SPA
							"",;																				//CBOX ENG
							"",;																				//PICTVAR
							"",;																				//WHEN
							"",;																				//INIBRW
							"",;																				//SXG
							"",;																				//FOLDER
							"S" } )																			//PYME

			aAdd( aSX3, {	"CH5",;																		//Arquivo
							"05",;																			//Ordem
							"CH5_CTAREF",;																//Campo
							"C",;																			//Tipo
							19,;																			//Tamanho
							0,;																				//Decimal
							"Conta Ref.",;																//Titulo
							"Cuenta Ref.",;																//Titulo SPA
							"Ref. Account",;																//Titulo ENG
							"Conta Referencial",;														//Descricao
							"Cuenta de referencia",;														//Descricao SPA
							"Referential Account",;														//Descricao ENG
							"@!",;																			//Picture
							'xFunVldCmp("CHA",2,xTafBldKey())',;										//VALID
							"€€€€€€€€€€€€€€ ",;															//USADO
							"TAFIniPad(CH5->CH5_IDCTAR)",;												//RELACAO
							"CHA",;																		//F3
							1,;																				//NIVEL
							"…€",;																			//RESERV
							"",;																			//CHECK
							"S",;																			//TRIGGER
							"",;																			//PROPRI
							"S",;																			//BROWSE
							"A",;																			//VISUAL
							"V",;																			//CONTEXT
							"",;																			//OBRIGAT
							"",;																			//VLDUSER
							"",;																			//CBOX
							"",;																			//CBOX SPA
							"",;																			//CBOX ENG
							"",;																			//PICTVAR
							"",;																			//WHEN
							'Posicione("CHA",1,xFilial("CHA")+CHA->CHA_IDCTAR,"CHA_CODIGO")',;		//INIBRW
							"",;																			//SXG
							"",;																			//FOLDER
							"S" } )																		//PYME

			aAdd( aSX3, {	"CH5",;																															//Arquivo
							"06",;																																//Ordem
							"CH5_DCTARE",;																													//Campo
							"C",;																																//Tipo
							220,;																																//Tamanho
							0,;																																	//Decimal
							"Desc Cta Ref",;																													//Titulo
							"Desc Cta Ref",;																													//Titulo SPA
							"Ref Acct Des",;																													//Titulo ENG
							"Descr Cta Referencial    ",;																									//Descricao
							"Descr. Cta. de referencia",;																									//Descricao SPA
							"Referential Account Descr",;																									//Descricao ENG
							"@!",;																																//Picture
							"",;																																//VALID
							"€€€€€€€€€€€€€€ ",;																												//USADO
							'Iif(!INCLUI .and. !Empty(CH5->CH5_IDCTAR),Posicione("CHA",1,xFilial("CHA")+CH5->CH5_IDCTAR,"CHA_DESCRI"),"")',;	//RELACAO
							"",;																																//F3
							1,;																																	//NIVEL
							"„€",;																																//RESERV
							"",;																																//CHECK
							"",;																																//TRIGGER
							"",;																																//PROPRI
							"N",;																																//BROWSE
							"V",;																																//VISUAL
							"V",;																																//CONTEXT
							"",;																																//OBRIGAT
							"",;																																//VLDUSER
							"",;																																//CBOX
							"",;																																//CBOX SPA
							"",;																																//CBOX ENG
							"",;																																//PICTVAR
							"",;																																//WHEN
							'Posicione("CHA",1,xFilial("CHA")+CHA->CHA_IDCTAR,"CHA_DESCRI")',;															//INIBRW
							"",;																																//SXG
							"",;																																//FOLDER
							"S" } )																															//PYME

			aAdd( aSX3, {	"CH5",;											//Arquivo
							"07",;												//Ordem
							"CH5_IDCTAR",;									//Campo
							"C",;												//Tipo
							36,;												//Tamanho
							0,;													//Decimal
							"ID Cta Ref",;									//Titulo
							"ID Cta Ref",;									//Titulo SPA
							"Ref Acct ID",;									//Titulo ENG
							"ID Conta Referencial",;							//Descricao
							"ID Cuenta de referencia",;						//Descricao SPA
							"Referential Account ID",;						//Descricao ENG
							"",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"V",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CH5",;											//Arquivo
							"08",;												//Ordem
							"CH5_CODCUS",;									//Campo
							"C",;												//Tipo
							6,;													//Tamanho
							0,;													//Decimal
							"C. de Custo",;									//Titulo
							"C. de Costo",;									//Titulo SPA
							"Cost Center",;									//Titulo ENG
							"Código Centro de Custo",;						//Descricao
							"Codigo Centro de Costo",;						//Descricao SPA
							"Cost Center Code",;								//Descricao ENG
							"@!",;												//Picture
							'xFunVldCmp("C1P",3)',;							//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"C1P",;											//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"S",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CH5",;											//Arquivo
							"09",;												//Ordem
							"CH5_DCODCU",;									//Campo
							"C",;												//Tipo
							220,;												//Tamanho
							0,;													//Decimal
							"Desc C Custo",;									//Titulo
							"Desc C Costo",;									//Titulo SPA
							"Cost C Desc",;									//Titulo ENG
							"Descr Centro de Custo",;						//Descricao
							"Descr Centro de Costo",;						//Descricao SPA
							"Cost Center Descr.",;							//Descricao ENG
							"@!",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							'xFunRelac(59,"CH5_CODCUS")',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"V",;												//VISUAL
							"V",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CHH",;											//Arquivo
							"03",;												//Ordem
							"CHH_ANOCAL",;									//Campo
							"C",;												//Tipo
							4,;													//Tamanho
							0,;													//Decimal
							"Ano Calend.",;									//Titulo
							"Ano Calend.",;									//Titulo SPA
							"Ano Calend.",;									//Titulo ENG
							"Ano Calendário Vigência",;						//Descricao
							"Ano Calendário Vigência",;						//Descricao SPA
							"Ano Calendário Vigência",;						//Descricao ENG
							"9999",;											//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CHH",;											//Arquivo
							"04",;												//Ordem
							"CHH_CODGRU",;									//Campo
							"C",;												//Tipo
							6,;													//Tamanho
							0,;													//Decimal
							"Cód. Grupo",;									//Titulo
							"Cod. Grupo",;									//Titulo SPA
							"Cod. Group",;									//Titulo ENG
							"Cód. Grupo Conta-Subconta",;					//Descricao
							"Cod. Grupo Cuenta-Subcuen",;					//Descricao SPA
							"Code Group Account-Subacc",;					//Descricao ENG
							"@!",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"…€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CHH",;											//Arquivo
							"05",;												//Ordem
							"CHH_CNTCOR",;									//Campo
							"C",;												//Tipo
							6,;													//Tamanho
							0,;													//Decimal
							"Subcta Corr",;									//Titulo
							"Subcta Corr",;									//Titulo SPA
							"Corr. Subacc",;									//Titulo ENG
							"Cód. Subconta Correlata",;						//Descricao
							"Cod. Subcuenta Correlativ",;					//Descricao SPA
							"Code Correlated Subacc.",;						//Descricao ENG
							"@!",;												//Picture
							'xFunVldCmp("C1O",3)',;							//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"C1O",;											//F3
							1,;													//NIVEL
							"…€",;												//RESERV
							"",;												//CHECK
							"S",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CHH",;											//Arquivo
							"06",;												//Ordem
							"CHH_DCNTCO",;									//Campo
							"C",;												//Tipo
							220,;												//Tamanho
							0,;													//Decimal
							"Des Subcta",;									//Titulo
							"Des Subcta",;									//Titulo SPA
							"Subacc. Desc",;									//Titulo ENG
							"Descr. Subconta Correlata",;					//Descricao
							"Descr. Subcuenta Correlat",;					//Descricao SPA
							"Correlated Subacc. Desc.",;					//Descricao ENG
							"@!",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"xIniPadr( )",;									//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"V",;												//VISUAL
							"V",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

			aAdd( aSX3, {	"CHH",;																															//Arquivo
							"07",;																																//Ordem
							"CHH_NATCNT",;																													//Campo
							"C",;																																//Tipo
							2,;																																	//Tamanho
							0,;																																	//Decimal
							"Nat Subcta",;																													//Titulo
							"Mod Subcta",;																													//Titulo SPA
							"Subacc Class",;																													//Titulo ENG
							"Natureza Subconta Correla",;																									//Descricao
							"Modalidad Subcuta. Correl",;																									//Descricao SPA
							"Correlated Subacc. Class",;																									//Descricao ENG
							"@!",;																																//Picture
							'xFunVldCmp("CHI",2)',;																											//VALID
							"€€€€€€€€€€€€€€ ",;																												//USADO
							'Iif(!INCLUI .and. !Empty(CHH->CHH_IDNATC),Posicione("CHI",1,xFilial("CHI")+CHH->CHH_IDNATC,"CHI_CODIGO"),"")',;	//RELACAO
							"CHI",;																															//F3
							1,;																																	//NIVEL
							"…€",;																																//RESERV
							"",;																																//CHECK
							"S",;																																//TRIGGER
							"",;																																//PROPRI
							"S",;																																//BROWSE
							"A",;																																//VISUAL
							"V",;																																//CONTEXT
							"",;																																//OBRIGAT
							"",;																																//VLDUSER
							"",;																																//CBOX
							"",;																																//CBOX SPA
							"",;																																//CBOX ENG
							"",;																																//PICTVAR
							"",;																																//WHEN
							'Posicione("CHI",1,xFilial("CHI")+CHH->CHH_IDNATC,"CHI_CODIGO")',;															//INIBRW
							"",;																																//SXG
							"",;																																//FOLDER
							"S" } )																															//PYME

			aAdd( aSX3, {	"CHH",;																															//Arquivo
							"08",;																																//Ordem
							"CHH_DNATCN",;																													//Campo
							"C",;																																//Tipo
							220,;																																//Tamanho
							0,;																																	//Decimal
							"Des Natur",;																														//Titulo
							"Des Modal",;																														//Titulo SPA
							"Class Descr",;																													//Titulo ENG
							"Descrição Nat Subconta",;																										//Descricao
							"Descripcion Modal Subcuen",;																									//Descricao SPA
							"Subacc. Class Desc.",;																											//Descricao ENG
							"@!",;																																//Picture
							"",;																																//VALID
							"€€€€€€€€€€€€€€ ",;																												//USADO
							'Iif(!INCLUI .And. !Empty(CHH->CHH_IDNATC), Posicione("CHI",1,xFilial("CHI")+CHH->CHH_IDNATC,"CHI_DESCRI"),"")',;	//RELACAO
							"",;																																//F3
							1,;																																	//NIVEL
							"„€",;																																//RESERV
							"",;																																//CHECK
							"",;																																//TRIGGER
							"",;																																//PROPRI
							"N",;																																//BROWSE
							"V",;																																//VISUAL
							"V",;																																//CONTEXT
							"",;																																//OBRIGAT
							"",;																																//VLDUSER
							"",;																																//CBOX
							"",;																																//CBOX SPA
							"",;																																//CBOX ENG
							"",;																																//PICTVAR
							"",;																																//WHEN
							'Posicione("CHI",1,xFilial("CHI")+CHH->CHH_IDNATC,"CHI_DESCRI")',;															//INIBRW
							"",;																																//SXG
							"",;																																//FOLDER
							"S" } )																															//PYME

			aAdd( aSX3, {	"CHH",;											//Arquivo
							"09",;												//Ordem
							"CHH_IDNATC",;									//Campo
							"C",;												//Tipo
							36,;												//Tamanho
							0,;													//Decimal
							"ID Natureza ",;									//Titulo
							"ID Modalidad",;									//Titulo SPA
							"Class ID",;										//Titulo ENG
							"ID Nat Subconta Correlata",;					//Descricao
							"ID Mod Subcuenta Correlat",;					//Descricao SPA
							"ID Correlated Subacc. Cl.",;					//Descricao ENG
							"",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							"",;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

		Case "TAF1180/0049" $ cUpdate
			
			aAdd( aSX3, {	"CHD",;															//Arquivo
						    "25",;															//Ordem
						    "CHD_DIFFCO",;													//Campo
							"C",;															//Tipo
							1,;																//Tamanho
							0,;																//Decimal
							"Dif FCONT",;													//Titulo
							"Dif FCONT",;													//Titulo SPA
							"Dif FCONT",;													//Titulo ENG
							"Dif entre Cont Soc e FCON",;								//Descricao
							"Dif entre Cont Soc e FCON",;								//Descricao SPA
							"Dif entre Cont Soc e FCON",;								//Descricao ENG
							"@!",;															//Picture
							"Pertence(' 12')",;											//VALID
							"€€€€€€€€€€€€€€ ",;											//USADO
							"",;															//RELACAO
							"",;															//F3
							1,;																//NIVEL
							"„€",;															//RESERV
							"",;															//CHECK
							"",;															//TRIGGER
							"",;															//PROPRI
							"S",;															//BROWSE
							"A",;															//VISUAL
							"R",;															//CONTEXT
							"",;															//OBRIGAT
							"",;															//VLDUSER
							"1=Sim;2=Não",;												//CBOX
							"",;															//CBOX SPA
							"",;															//CBOX ENG
							"",;															//PICTVAR
							"",;															//WHEN
							"",;															//INIBRW
							"",;															//SXG
							"",;															//FOLDER
							"S" } )	
							
		Case "TAF1180/0050" $ cUpdate
			
			aAdd( aSX3, {	"C1H",;															//Arquivo
						    "03",;															//Ordem
						    "C1H_CODPAR",;													//Campo
							"C",;															//Tipo
							60,;																//Tamanho
							0,;																//Decimal
							"COD.PART.",;													//Titulo
							"COD.PART.",;													//Titulo SPA
							"COD.PART.",;													//Titulo ENG
							"Código do Participante ",;								//Descricao
							"Código do Participante ",;								//Descricao SPA
							"Código do Participante ",;								//Descricao ENG
							"@!",;															//Picture
							"XFUNVldUni('C1H')",;											//VALID
							"€€€€€€€€€€€€€€ ",;											//USADO
							"",;															//RELACAO
							"",;															//F3
							1,;																//NIVEL
							"…€",;															//RESERV
							"",;															//CHECK
							"",;															//TRIGGER
							"",;															//PROPRI
							"S",;															//BROWSE
							"A",;															//VISUAL
							"R",;															//CONTEXT
							"",;															//OBRIGAT
							"",;															//VLDUSER
							"",;												//CBOX
							"",;															//CBOX SPA
							"",;															//CBOX ENG
							"",;															//PICTVAR
							"",;															//WHEN
							"",;															//INIBRW
							"",;															//SXG
							"",;															//FOLDER
							"S" } )				
							
					aAdd( aSX3, {	"C1H",;															//Arquivo
						    "05",;															//Ordem
						    "C1H_NOME",;													//Campo
							"C",;															//Tipo
							100,;																//Tamanho
							0,;																//Decimal
							"Nome",;													//Titulo
							"Nome",;													//Titulo SPA
							"Nome",;													//Titulo ENG
							"Nome Participante",;								//Descricao
							"Nome Participante",;								//Descricao SPA
							"Nome Participante",;								//Descricao ENG
							"@!",;															//Picture
							"XFUNVldUni('C1H')",;											//VALID
							"€€€€€€€€€€€€€€ ",;											//USADO
							"",;															//RELACAO
							"",;															//F3
							1,;																//NIVEL
							"…€",;															//RESERV
							"",;															//CHECK
							"",;															//TRIGGER
							"",;															//PROPRI
							"S",;															//BROWSE
							"A",;															//VISUAL
							"R",;															//CONTEXT
							"",;															//OBRIGAT
							"",;															//VLDUSER
							"",;												//CBOX
							"",;															//CBOX SPA
							"",;															//CBOX ENG
							"",;															//PICTVAR
							"",;															//WHEN
							"",;															//INIBRW
							"",;															//SXG
							"",;															//FOLDER
							"S" } )
		Case "TAF1180/0051" $ cUpdate							
				aAdd( aSX3, {	"C1M",;															//Arquivo
						    "8",;															//Ordem
						    "C1M_HRALT",;													//Campo
							"C",;															//Tipo
							8,;																//Tamanho
							0,;																//Decimal
							"Hora Alt    ",;													//Titulo
							"Hora Modif  ",;													//Titulo SPA
							"Alt Time    ",;													//Titulo ENG
							"Hora de Alteracao        ",;								//Descricao
							"Hora de Modificacion     ",;								//Descricao SPA
							"Edit Time             ",;								//Descricao ENG
							"@R 99:99:99",;															//Picture
							"",;											//VALID
							"€€€€€€€€€€€€€€ ",;											//USADO
							"",;															//RELACAO
							"",;															//F3
							1,;																//NIVEL
							"…€",;															//RESERV
							"",;															//CHECK
							"",;															//TRIGGER
							"",;															//PROPRI
							"S",;															//BROWSE
							"A",;															//VISUAL
							"R",;															//CONTEXT
							"",;															//OBRIGAT
							"",;															//VLDUSER
							"",;												//CBOX
							"",;															//CBOX SPA
							"",;															//CBOX ENG
							"",;															//PICTVAR
							"",;															//WHEN
							"",;															//INIBRW
							"",;															//SXG
							"",;															//FOLDER
							"S" } )
		Case "TAF1180/0052" $ cUpdate
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"01",;												//Ordem
							"T0M_FILIAL",;									//Campo
							"C",;												//Tipo
							2,;												//Tamanho
							0,;													//Decimal
							"Filial",;									//Titulo
							"Sucursal",;									//Titulo SPA
							"Branch",;									//Titulo ENG
							"Filial do Sistema",;						//Descricao
							"Sucursal",;						//Descricao SPA
							"Branch of the System",;							//Descricao ENG
							"@!",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"€€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"V",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"02",;												//Ordem
							"T0M_ID",;									//Campo
							"C",;												//Tipo
							36,;												//Tamanho
							0,;													//Decimal
							"ID",;									//Titulo
							"ID",;									//Titulo SPA
							"ID",;									//Titulo ENG
							"Id",;						//Descricao
							"Id",;						//Descricao SPA
							"Id",;							//Descricao ENG
							"",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"03",;												//Ordem
							"T0M_NUMDOC",;									//Campo
							"C",;												//Tipo
							220,;												//Tamanho
							0,;													//Decimal
							"Num Document",;									//Titulo
							"Num Document",;									//Titulo SPA
							"Num Document",;									//Titulo ENG
							"Numero do Documento",;						//Descricao
							"Numero do Documento",;						//Descricao SPA
							"Numero do Documento",;							//Descricao ENG
							"@!",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"04",;												//Ordem
							"T0M_DATA",;									//Campo
							"D",;												//Tipo
							8,;												//Tamanho
							0,;													//Decimal
							"Dt. Ent. Sai",;									//Titulo
							"Dt. Ent. Sai",;									//Titulo SPA
							"Dt. Ent. Sai",;									//Titulo ENG
							"Dt. Ent ou Sai do Recurso",;						//Descricao
							"Dt. Ent ou Sai do Recurso",;						//Descricao SPA
							"Dt. Ent ou Sai do Recurso",;							//Descricao ENG
							"",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"05",;												//Ordem
							"T0M_HIST",;									//Campo
							"C",;												//Tipo
							220,;												//Tamanho
							0,;													//Decimal
							"Historico",;									//Titulo
							"Historico",;									//Titulo SPA
							"Historico",;									//Titulo ENG
							"Historico",;						//Descricao
							"Historico",;						//Descricao SPA
							"Historico",;							//Descricao ENG
							"",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"06",;												//Ordem
							"T0M_VLENT",;									//Campo
							"N",;												//Tipo
							19,;												//Tamanho
							2,;													//Decimal
							"Vl. Entrada",;									//Titulo
							"Vl. Entrada",;									//Titulo SPA
							"Vl. Entrada",;									//Titulo ENG
							"Vl. Entrada",;						//Descricao
							"Vl. Entrada",;						//Descricao SPA
							"Vl. Entrada",;							//Descricao ENG
							"@E 9,999,999,999,999,999.99",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"07",;												//Ordem
							"T0M_VLSAI",;									//Campo
							"N",;												//Tipo
							19,;												//Tamanho
							2,;													//Decimal
							"Vl. Saida",;									//Titulo
							"Vl. Saida",;									//Titulo SPA
							"Vl. Saida",;									//Titulo ENG
							"Vl. Saida",;						//Descricao
							"Vl. Saida",;						//Descricao SPA
							"Vl. Saida",;							//Descricao ENG
							"@E 9,999,999,999,999,999.99",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"08",;												//Ordem
							"T0M_SLDFIN",;									//Campo
							"N",;												//Tipo
							19,;												//Tamanho
							2,;													//Decimal
							"Saldo Final",;									//Titulo
							"Saldo Final",;									//Titulo SPA
							"Saldo Final",;									//Titulo ENG
							"Saldo Final",;						//Descricao
							"Saldo Final",;						//Descricao SPA
							"Saldo Final",;							//Descricao ENG
							"@E 9,999,999,999,999,999.99",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"T0M",;											//Arquivo
							"09",;												//Ordem
							"T0M_STATUS",;									//Campo
							"C",;												//Tipo
							1,;												//Tamanho
							0,;													//Decimal
							"Status Reg.",;									//Titulo
							"Status Reg.",;									//Titulo SPA
							"Status Reg.",;									//Titulo ENG
							"Status Reg.",;						//Descricao
							"Status Reg. ",;						//Descricao SPA
							"Status Reg. ",;							//Descricao ENG
							"@!",;												//Picture
							"Pertence(' 01')",;												//VALID
							"€€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"€€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"0=Registro Valido;1=Registro Invalido",;		//CBOX
							"0=Registro Valido;1=Registro Invalido",;		//CBOX SPA
							"0=Registro Valido;1=Registro Invalido",;	   //CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"CFY",;											//Arquivo
							"13",;												//Ordem
							"CFY_CNPJ",;									//Campo
							"C",;												//Tipo
							14,;												//Tamanho
							0,;													//Decimal
							"CNPJ Invest.",;									//Titulo
							"CNPJ Invest.",;									//Titulo SPA
							"CNPJ Invest.",;									//Titulo ENG
							"CNPJ Invest. no Brasil.",;						//Descricao
							"CNPJ Invest. no Brasil",;						//Descricao SPA
							"CNPJ Invest. no Brasil",;						//Descricao ENG
							"@R 99.999.999/9999-99",; 					//Picture
							"CGC(M->CFY_CNPJ) .AND. XFUNVldUni('CFY',3, PADR(FWFLDGET('CFY_NIF'),220)+M->CFY_CNPJ)",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"CHF",;																															//Arquivo
						"20",;										//Ordem
						"CHF_SUBAUX",;							//Campo
						"C",;					       			//Tipo
						60,;								    		//Tamanho
						0,;											//Decimal
						"Sub. C. Aux.",;					    	//Titulo
						"Sub. C. Aux.",;						   //Titulo SPA
						"Sub. C. Aux.",;						   //Titulo ENG
						"Codigo Sub Conta Auxiliar",;				   //Descricao
						"Codigo Sub Conta Auxiliar",;					//Descricao SPA
						"Codigo Sub Conta Auxiliar",;							//Descricao ENG
						"@!",;										//Picture
						'',;					//VALID
						"€€€€€€€€€€€€€€",;					   //USADO
						"",;										//RELACAO
						"",;									   //F3
						1,;									    	//NIVEL
						"„€",;									 	//RESERV
						"",;										//CHECK
						"",;										//TRIGGER
						"U",;										//PROPRI
						"S",;										//BROWSE
						"A",;										//VISUAL
						"R",;									   //CONTEXT
						"",;										//OBRIGAT
						"",;										//VLDUSER
						"",;	                                //CBOX
						"",;										//CBOX SPA
						"",;									   //CBOX ENG
						"",;									   //PICTVAR
						"",;										//WHEN
						"",;									   //INIBRW
						"",;									  //SXG
						"",;									//FOLDER
						"S" } )	
			aAdd( aSX3, {	"CHF",;																															//Arquivo
						"21",;										//Ordem
						"CHF_CUSAUX",;							//Campo
						"C",;					       			//Tipo
						6,;								    		//Tamanho
						0,;											//Decimal
						"C Cst Aux.",;					    	//Titulo
						"C Cst Aux.",;						   //Titulo SPA
						"C Cst Aux.",;						   //Titulo ENG
						"Cod. Cst. Sub. Cont. Aux.",;				   //Descricao
						"Cod. Cst. Sub. Cont. Aux.",;					//Descricao SPA
						"Cod. Cst. Sub. Cont. Aux.",;							//Descricao ENG
						"@!",;										//Picture
						'',;					//VALID
						"€€€€€€€€€€€€€€",;					   //USADO
						"",;										//RELACAO
						"C1P",;									   //F3
						1,;									    	//NIVEL
						"„€",;									 	//RESERV
						"",;										//CHECK
						"",;										//TRIGGER
						"U",;										//PROPRI
						"S",;										//BROWSE
						"A",;										//VISUAL
						"R",;									   //CONTEXT
						"",;										//OBRIGAT
						"",;										//VLDUSER
						"",;	                                //CBOX
						"",;										//CBOX SPA
						"",;									   //CBOX ENG
						"",;									   //PICTVAR
						"",;										//WHEN
						"",;									   //INIBRW
						"",;									  //SXG
						"",;									//FOLDER
						"S" } )
						
			aAdd( aSX3, {	"CFS",;																															//Arquivo
						"03",;										//Ordem
						"CFS_NUMLCT",;							//Campo
						"C",;					       			//Tipo
						60,;								    		//Tamanho
						0,;											//Decimal
						"Cod Lcto",;					    	//Titulo
						"Cod.Asiento",;						   //Titulo SPA
						"Entry Code",;						   //Titulo ENG
						"Codigo de Lancamento",;				   //Descricao
						"Codigo del asiento",;					//Descricao SPA
						"Transaction Code",;							//Descricao ENG
						"@!",;										//Picture
						'xFunVldUni("CFS",2)',;					//VALID
						"€€€€€€€€€€€€€€",;					   //USADO
						"",;										//RELACAO
						"",;									   //F3
						1,;									    	//NIVEL
						"…€",;									 	//RESERV
						"",;										//CHECK
						"",;										//TRIGGER
						"",;										//PROPRI
						"S",;										//BROWSE
						"A",;										//VISUAL
						"R",;									   //CONTEXT
						"",;										//OBRIGAT
						"",;										//VLDUSER
						"",;	                                //CBOX
						"",;										//CBOX SPA
						"",;									   //CBOX ENG
						"",;									   //PICTVAR
						"",;										//WHEN
						"",;									   //INIBRW
						"",;									  //SXG
						"",;									//FOLDER
						"S" } )	
			aAdd( aSX3, {	"CHD",;											//Arquivo
							"26",;												//Ordem
							"CHD_IDCSLL",;									//Campo
							"C",;												//Tipo
							1,;												//Tamanho
							0,;													//Decimal
							"Ind Aliq CSL",;									//Titulo
							"Ind Aliq CSL",;									//Titulo SPA
							"Ind Aliq CSL",;									//Titulo ENG
							"Indicador Aliquota CSLL",;						//Descricao
							"Indicador Aliquota CSLL",;						//Descricao SPA
							"Indicador Aliquota CSLL",;							//Descricao ENG
							"@!",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"1=9%;2=17%;3=20%",;								//CBOX
							"1=9%;2=17%;3=20%",;								//CBOX SPA
							"1=9%;2=17%;3=20%",;								//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"CHD",;											//Arquivo
							"26",;												//Ordem
							"CHD_INDALQ",;									//Campo
							"C",;												//Tipo
							1,;												//Tamanho
							0,;													//Decimal
							"Ind Aliq CSL",;									//Titulo
							"Ind Aliq CSL",;									//Titulo SPA
							"Ind Aliq CSL",;									//Titulo ENG
							"Indicador Aliquota CSLL",;						//Descricao
							"Indicador Aliquota CSLL",;						//Descricao SPA
							"Indicador Aliquota CSLL",;							//Descricao ENG
							"@!",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šÀ",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"1=Sim;2=Nao",;									//CBOX
							"1=Sim;2=Nao",;									//CBOX SPA
							"1=Sim;2=Nao",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
				aAdd( aSX3, {	"CEC",;											//Arquivo
							"15",;												//Ordem
							"CEC_PERSUB",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Perc Subtota",;									//Titulo
							"Porc Subtota",;									//Titulo SPA
							"Subtotal Per",;									//Titulo ENG
							"Percentual do Subtotal",;						//Descricao
							"Porcentaje del subtotal",;						//Descricao SPA
							"Subtotal Percent",;								//Descricao ENG
							"@E 9,999,999,999,999.99",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šÀ",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
				aAdd( aSX3, {	"CEC",;											//Arquivo
							"14",;												//Ordem
							"CEC_PERTOT",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Perc Tot Inc",;									//Titulo
							"Porc Tot Inc",;									//Titulo SPA
							"Tot.Inc.Perc",;									//Titulo ENG
							"Percentual Total Incentiv",;						//Descricao
							"Porcentaje total incentiv",;						//Descricao SPA
							"Total Incentiv. Percent  ",;								//Descricao ENG
							"@E 9,999,999,999,999.99",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šÀ",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
				aAdd( aSX3, {	"CGM",;											//Arquivo
							"19",;												//Ordem
							"CGM_VLRMTR",;									//Campo
							"N",;												//Tipo
							18,;												//Tamanho
							2,;													//Decimal
							"Vl. Rem.Trab",;									//Titulo
							"Vl. Rem.Trab",;									//Titulo SPA
							"Vl. Rem.Trab",;									//Titulo ENG
							"Remuneracao do Trabalho",;						//Descricao
							"Remuneracao do Trabalho",;						//Descricao SPA
							"Remuneracao do Trabalho",;						//Descricao ENG
							"@E 999,999,999,999,999.99",;					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
				aAdd( aSX3, {	"CGM",;											//Arquivo
							"20",;												//Ordem
							"CGM_VLLCDV",;									//Campo
							"N",;												//Tipo
							18,;												//Tamanho
							2,;													//Decimal
							"Lc.Dividendo",;									//Titulo
							"Lc.Dividendo",;									//Titulo SPA
							"Lc.Dividendo",;									//Titulo ENG
							"Lucros/Dividendo",;						//Descricao
							"Lucros/Dividendo",;						//Descricao SPA
							"Lucros/Dividendo",;						//Descricao ENG
							"@E 999,999,999,999,999.99",;					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
				aAdd( aSX3, {	"CGM",;											//Arquivo
							"21",;												//Ordem
							"CGM_JURCAP",;									//Campo
							"N",;												//Tipo
							18,;												//Tamanho
							2,;													//Decimal
							"Jur.Sb.Cap.P",;									//Titulo
							"Jur.Sb.Cap.P",;									//Titulo SPA
							"Jur.Sb.Cap.P",;									//Titulo ENG
							"Jur.Sobre Capital Proprio",;						//Descricao
							"Jur.Sobre Capital Proprio",;						//Descricao SPA
							"Jur.Sobre Capital Proprio",;						//Descricao ENG
							"@E 999,999,999,999,999.99",;					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
				aAdd( aSX3, {	"CGM",;											//Arquivo
							"22",;												//Ordem
							"CGM_VLDMRD",;									//Campo
							"N",;												//Tipo
							18,;												//Tamanho
							2,;													//Decimal
							"Vl.Dem.Rend",;									//Titulo
							"Vl.Dem.Rend",;									//Titulo SPA
							"Vl.Dem.Rend",;									//Titulo ENG
							"Demais Rendimentos",;						//Descricao
							"Demais Rendimentos",;						//Descricao SPA
							"Demais Rendimentos",;						//Descricao ENG
							"@E 999,999,999,999,999.99",;					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
				aAdd( aSX3, {	"CGM",;											//Arquivo
							"23",;												//Ordem
							"CGM_VLIRRT",;									//Campo
							"N",;												//Tipo
							18,;												//Tamanho
							2,;													//Decimal
							"Vl.Ir.Retido",;									//Titulo
							"Vl.Ir.Retido",;									//Titulo SPA
							"Vl.Ir.Retido",;									//Titulo ENG
							"IR Retido na Fonte",;						//Descricao
							"IR Retido na Fonte",;						//Descricao SPA
							"IR Retido na Fonte",;						//Descricao ENG
							"@E 999,999,999,999,999.99",;					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"þA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

				
				
				
		Case "TAF1180/0053" $ cUpdate
				aAdd( aSX3, {	"CEV",;											//Arquivo
							"11",;												//Ordem
							"CEV_VLRPTB",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Vl.B S RefA",;									//Titulo
							"Vl.B S RefA",;									//Titulo SPA
							"Vl.B S RefA",;									//Titulo ENG
							"Vl.Parte B Sem Reflex A",;						//Descricao
							"Vl.Parte B Sin Reflej A",;						//Descricao SPA
							"Vl.Part B w/o Reflex A",;								//Descricao ENG
							"@E 9,999,999,999,999.99",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"€€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			Case "TAF1180/0054" $ cUpdate
					aAdd( aSX3, {	"CGM",;											//Arquivo
							"08",;												//Ordem
							"CGM_QUASOC",;									//Campo
							"C",;												//Tipo
							1,;													//Tamanho
							0,;													//Decimal
							"Qualif Socio",;									//Titulo
							"Calif. Socio",;									//Titulo SPA
							"Partner Qual",;									//Titulo ENG
							"Ind Qualificacao Socio",;						//Descricao
							"Ind.Calificacion Socio",;						//Descricao SPA
							"Ind Qualification Partner",;								//Descricao ENG
							"@!",;												//Picture
							"Pertence(' 123')",;								//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"…€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"1=Pessoa Fisica;2=Pessoa Juridica;3=Fundo de Investimento",;									//CBOX
							"1=Persona Fisica;2=Persona Juridica;3=Fondo de inversion",;									//CBOX SPA
							"1=Natural Person;2=Legal Entity;3=Investment Fund",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
		Case "TAF1180/0055" $ cUpdate
					aAdd( aSX3, {	"C23",;											//Arquivo
							"16",;												//Ordem
							"C23_UFDES",;									//Campo
							"C",;												//Tipo
							6,;													//Tamanho
							0,;													//Decimal
							"Id UF Desemb",;									//Titulo
							"Id UF Desemb",;									//Titulo SPA
							"Id UF Desemb",;									//Titulo ENG
							"ID da UF Desembaraço",;						//Descricao
							"ID da UF Desembaraço",;						//Descricao SPA
							"ID da UF Desembaraço",;								//Descricao ENG
							"@!",;												//Picture
							"XFUNVldCmp('C09',3).AND.XFUNVld()",;								//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							'',;												//RELACAO
							"C09",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"S",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME					

		Case "TAF1180/0057" $ cUpdate					
		
					aAdd( aSX3, {	"CEV",;									//Arquivo
							"07",;												//Ordem
							"CEV_VLRSLI",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Vl.Saldo Ini",;									//Titulo
							"Val.Saldo In",;									//Titulo SPA
							"StartBalncVl",;									//Titulo ENG
							"Valor Saldo Inicial ",;							//Descricao
							"Valor Saldo Inicial ",;							//Descricao SPA
							"Start Balance Value ",;							//Descricao ENG
							"@E 9,999,999,999,999.99",;						//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"€€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME					
				
					aAdd( aSX3, {	"CEV",;									//Arquivo
							"09",;												//Ordem
							"CEV_VLRPTA",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Vl. B Refl A",;									//Titulo
							"Vl. B Refl A",;									//Titulo SPA
							"Vl. B Refl A",;									//Titulo ENG
							"Vl.Parte B Reflex em A   ",;					//Descricao
							"Vl.Parte B Reflej en A   ",;					//Descricao SPA
							"Vl.Part B Reflex A       ",;					//Descricao ENG
							"@E 9,999,999,999,999.99",;						//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"€€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME		
							
					aAdd( aSX3, {	"CEV",;									//Arquivo
							"11",;												//Ordem
							"CEV_VLRPTB",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Vl.B S RefA ",;									//Titulo
							"Vl.B S RefA ",;									//Titulo SPA
							"Vl.B S RefA ",;									//Titulo ENG
							"Vl.Parte B Sem Reflex A  ",;					//Descricao
							"Vl.Parte B Sem Reflex A  ",;					//Descricao SPA
							"Vl.Part B w/o Reflex A   ",;					//Descricao ENG
							"@E 9,999,999,999,999.99",;						//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"€€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME		
							
					aAdd( aSX3, {	"CEV",;									//Arquivo
							"13",;												//Ordem
							"CEV_VLRFIN",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Vl.Saldo Fin",;									//Titulo
							"Vl.Saldo Fin",;									//Titulo SPA
							"FinBalncValu",;									//Titulo ENG
							"Valor Saldo Final        ",;							//Descricao
							"Valor Saldo Final        ",;							//Descricao SPA
							"Final Balance Value      ",;							//Descricao ENG
							"@E 9,999,999,999,999.99",;						//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€ ",;								//USADO
							'',;												//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"€€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME				
						
		Case "TAF1180/0060" $ cUpdate
		
				aAdd( aSX3, {	"C0Q",;									//Arquivo
								"03",;									//Ordem
								"C0Q_CODIGO",;							//Campo
								"C",;									//Tipo
								8,;										//Tamanho
								0,;										//Decimal
								"Código",;						//Titulo
								"Codigo",;						//Titulo SPA
								"Code",;						//Titulo ENG
								"Código",;			//Descricao
								"Codigo",;			//Descricao SPA
								"Code",;			//Descricao ENG
								"@!",;				//Picture
								"",;									//VALID
								"€€€€€€€€€€€€€€ ",;						//USADO
								'IF(INCLUI,FWFLDGET("C0Q_ID"),C0Q->C0Q_CODIGO)',;									//RELACAO
								"",;									//F3
								1,;										//NIVEL
								"…€",;									//RESERV
								"",;									//CHECK
								"",;									//TRIGGER
								"",;									//PROPRI
								"S",;									//BROWSE
								"A",;									//VISUAL
								"R",;									//CONTEXT
								"",;									//OBRIGAT
								"",;									//VLDUSER
								"",;									//CBOX
								"",;									//CBOX SPA
								"",;									//CBOX ENG
								"",;									//PICTVAR
								"",;									//WHEN
								"",;									//INIBRW
								"067",;									//SXG
								"",;									//FOLDER
								"S" } )									//PYME

		Case "TAF1180/0062" $ cUpdate
		
			aAdd( aSX3, {	"CEP",;									//Arquivo
							"04",;									//Ordem
							"CEP_CTA",;							//Campo
							"C",;									//Tipo
							60,;										//Tamanho
							0,;										//Decimal
							"Cta Parte B ",;						//Titulo
							"Cta Parte B ",;						//Titulo SPA
							"Party Acct B",;						//Titulo ENG
							"Codigo Conta da Parte B  ",;			//Descricao
							"Codigo Cuenta de parte B ",;			//Descricao SPA
							"Account Code Part B      ",;			//Descricao ENG
							"@!",;				//Picture
							'xFunVldCmp("CFR", 3)',;									//VALID
							"€€€€€€€€€€€€€€ ",;						//USADO
							'Iif(!INCLUI .and. !Empty(CEP->CEP_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEP->CEP_IDCTA,"CFR_CODCTA"),"")                      ',;									//RELACAO
							"CFRLAL",;									//F3
							1,;										//NIVEL
							"…€",;									//RESERV
							"",;									//CHECK
							"S",;									//TRIGGER
							"",;									//PROPRI
							"S",;									//BROWSE
							"A",;									//VISUAL
							"V",;									//CONTEXT
							"",;									//OBRIGAT
							"",;									//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;									//PICTVAR
							"",;									//WHEN
							'Posicione("CFR",1,xFilial("CFR")+CEP->CEP_IDCTA,"CFR_CODCTA")',;									//INIBRW
							"",;									//SXG
							"",;									//FOLDER
							"S" } )									//PYME
							
			aAdd( aSX3, {	"CHS",;									//Arquivo
							"04",;									//Ordem
							"CHS_CTA",;							//Campo
							"C",;									//Tipo
							60,;										//Tamanho
							0,;										//Decimal
							"Cta Parte B ",;						//Titulo
							"Cta Parte B ",;						//Titulo SPA
							"Part B Acc. ",;						//Titulo ENG
							"Codigo Conta da Parte B  ",;			//Descricao
							"Codigo Cuenta Parte B    ",;			//Descricao SPA
							"Part B Account Code      ",;			//Descricao ENG
							"@!",;				//Picture
							'xFunVldCmp("CFR",3)',;									//VALID
							"€€€€€€€€€€€€€€ ",;						//USADO
							'Iif(!INCLUI .and. !Empty(CHS->CHS_IDCTA),Posicione("CFR",1,xFilial("CFR")+CHS->CHS_IDCTA,"CFR_CODCTA"),"")',;									//RELACAO
							"CFRLAC",;									//F3
							1,;										//NIVEL
							"…€",;									//RESERV
							"",;									//CHECK
							"S",;									//TRIGGER
							"",;									//PROPRI
							"S",;									//BROWSE
							"A",;									//VISUAL
							"V",;									//CONTEXT
							"",;									//OBRIGAT
							"",;									//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;									//PICTVAR
							"",;									//WHEN
							'Posicione("CFR",1,xFilial("CFR")+CHS->CHS_IDCTA,"CFR_CODCTA")',;									//INIBRW
							"",;									//SXG
							"",;									//FOLDER
							"S" } )									//PYME			
							
		Case "TAF1180/0063" $ cUpdate
			aAdd( aSX3, {	"CGM",;																//Arquivo
						"03",;																	//Ordem
						"CGM_PERIOD",;														//Campo
						"D",;																	//Tipo
						8,;																		//Tamanho
						0,;																		//Decimal
						"Periodo",;														//Titulo
						"Periodo",;														//Titulo SPA
						"Period",;														//Titulo ENG
						"Periodo",;										//Descricao
						"Periodo",;										//Descricao SPA
						"Period",;										//Descricao ENG
						"",;																	//Picture
						'',;								//VALID
						"€€€€€€€€€€€€€€",;													//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )																//PYME
			aAdd( aSX3, {	"CFY",;											//Arquivo
							"13",;												//Ordem
							"CFY_CNPJ",;									//Campo
							"C",;												//Tipo
							14,;												//Tamanho
							0,;													//Decimal
							"CNPJ Invest.",;									//Titulo
							"CNPJ Invest.",;									//Titulo SPA
							"CNPJ Invest.",;									//Titulo ENG
							"CNPJ Invest. no Brasil.",;						//Descricao
							"CNPJ Invest. no Brasil",;						//Descricao SPA
							"CNPJ Invest. no Brasil",;						//Descricao ENG
							"@R 99.999.999/9999-99",; 					//Picture
							"CGC(M->CFY_CNPJ) .AND. XFUNVldUni('CFY',3, PADR(FWFLDGET('CFY_NIF'),220)+M->CFY_CNPJ)",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"„€",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"CEC",;											//Arquivo
							"09",;												//Ordem
							"CEC_SUBTOT",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Perc Subtota",;									//Titulo
							"Perc Subtota",;									//Titulo SPA
							"Perc Subtota",;									//Titulo ENG
							"Percentual do Subtotal",;						//Descricao
							"Percentual do Subtotal",;						//Descricao SPA
							"Percentual do Subtotal",;						//Descricao ENG
							"@E 9,999,999,999,999.99",; 					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"CEC",;											//Arquivo
							"11",;												//Ordem
							"CEC_PFUNRE",;									//Campo
							"N",;												//Tipo
							5,;												//Tamanho
							2,;													//Decimal
							"Perc. FUNRES",;									//Titulo
							"Perc. FUNRES",;									//Titulo SPA
							"Perc. FUNRES",;									//Titulo ENG
							"Percentual FUNRES",;						//Descricao
							"Percentual FUNRES",;						//Descricao SPA
							"Percentual FUNRES",;						//Descricao ENG
							"@E 9,999,999,999,999.99",; 					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"CEC",;											//Arquivo
							"12",;												//Ordem
							"CEC_VFUNRE",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Val. FUNRES",;									//Titulo
							"Val. FUNRES",;									//Titulo SPA
							"Val. FUNRES",;									//Titulo ENG
							"Valor FUNRES",;						//Descricao
							"Valor FUNRES",;						//Descricao SPA
							"Valor FUNRES",;						//Descricao ENG
							"@E 9,999,999,999,999.99",; 					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
		aAdd( aSX3, {	"CEC",;											//Arquivo
							"10",;												//Ordem
							"CEC_PERSUB",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Perc Subtota",;									//Titulo
							"Porc Subtota",;									//Titulo SPA
							"Subtotal Per",;									//Titulo ENG
							"Percentual do Subtotal",;						//Descricao
							"Porcentaje del subtotal",;						//Descricao SPA
							"Subtotal Percent",;								//Descricao ENG
							"@E 9,999,999,999,999.99",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šÀ",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME

		Case "TAF1180/0064" $ cUpdate
						aAdd( aSX3, {	"CEC",;											//Arquivo
							"09",;												//Ordem
							"CEC_SUBTOT",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Perc Subtota",;									//Titulo
							"Perc Subtota",;									//Titulo SPA
							"Perc Subtota",;									//Titulo ENG
							"Percentual do Subtotal",;						//Descricao
							"Percentual do Subtotal",;						//Descricao SPA
							"Percentual do Subtotal",;						//Descricao ENG
							"@E 9,999,999,999,999.99",; 					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"CEC",;											//Arquivo
							"11",;												//Ordem
							"CEC_PFUNRE",;									//Campo
							"N",;												//Tipo
							5,;												//Tamanho
							2,;													//Decimal
							"Perc. FUNRES",;									//Titulo
							"Perc. FUNRES",;									//Titulo SPA
							"Perc. FUNRES",;									//Titulo ENG
							"Percentual FUNRES",;						//Descricao
							"Percentual FUNRES",;						//Descricao SPA
							"Percentual FUNRES",;						//Descricao ENG
							"@E 9,999,999,999,999.99",; 					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
			aAdd( aSX3, {	"CEC",;											//Arquivo
							"12",;												//Ordem
							"CEC_VFUNRE",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Val. FUNRES",;									//Titulo
							"Val. FUNRES",;									//Titulo SPA
							"Val. FUNRES",;									//Titulo ENG
							"Valor FUNRES",;						//Descricao
							"Valor FUNRES",;						//Descricao SPA
							"Valor FUNRES",;						//Descricao ENG
							"@E 9,999,999,999,999.99",; 					//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šA",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"N",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;												//CBOX
							"",;												//CBOX SPA
							"",;												//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
		aAdd( aSX3, {	"CEC",;											//Arquivo
							"10",;												//Ordem
							"CEC_PERSUB",;									//Campo
							"N",;												//Tipo
							16,;												//Tamanho
							2,;													//Decimal
							"Perc Subtota",;									//Titulo
							"Porc Subtota",;									//Titulo SPA
							"Subtotal Per",;									//Titulo ENG
							"Percentual do Subtotal",;						//Descricao
							"Porcentaje del subtotal",;						//Descricao SPA
							"Subtotal Percent",;								//Descricao ENG
							"@E 9,999,999,999,999.99",;												//Picture
							"",;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'',;					//RELACAO
							"",;												//F3
							1,;													//NIVEL
							"šÀ",;												//RESERV
							"",;												//CHECK
							"",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"R",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							"",;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
							
		Case "TAF1180/0065" $ cUpdate
									
		aAdd( aSX3, {	"CGH",;											//Arquivo
							"06",;												//Ordem
							"CGH_CNAE",;									//Campo
							"C",;												//Tipo
							7,;												//Tamanho
							0,;													//Decimal
							"CNAE",;									//Titulo
							"CNAE",;									//Titulo SPA
							"CNAE",;									//Titulo ENG
							"CNAE",;						//Descricao
							"CNAE",;						//Descricao SPA
							"CNAE",;								//Descricao ENG
							"@!",;												//Picture
							'xFunVldCmp("CZS",2) .AND. XFUNVldUni("CGH",2,DTOS(FWFLDGET("CGH_PERIOD"))+FWFLDGET("CGH_CNPJ"),.F.) ',;												//VALID
							"€€€€€€€€€€€€€€",;								//USADO
							'Iif(!INCLUI .and. !Empty(CGH->CGH_IDCNAE),Posicione("CZS",1,xFilial("CZS")+ CGH->CGH_IDCNAE,"CZS_CODIGO"),"") ',;					//RELACAO
							"CZS",;												//F3
							1,;													//NIVEL
							"…€",;												//RESERV
							"",;												//CHECK
							"S",;												//TRIGGER
							"",;												//PROPRI
							"S",;												//BROWSE
							"A",;												//VISUAL
							"V",;												//CONTEXT
							"",;												//OBRIGAT
							"",;												//VLDUSER
							"",;									//CBOX
							"",;									//CBOX SPA
							"",;									//CBOX ENG
							"",;												//PICTVAR
							"",;												//WHEN
							'Posicione("CZS",1,xFilial("CZS")+CGH->CGH_IDCNAE,"CZS_CODIGO") ',;												//INIBRW
							"",;												//SXG
							"",;												//FOLDER
							"S" } )											//PYME
		
		Case "TAF1180/0067" $ cUpdate							
							   							
   		aAdd( aSX3, {	"C4F",;							//Arquivo
						"17",;								//Ordem
						"C4F_DUFEMB",;							//Campo
						"C",;								//Tipo
						220,;									//Tamanho
						0,;									//Decimal
						"Desc UF Emb",;								//Titulo
						"Des E/P/R Em",;								//Titulo SPA
						"Shipm.St.Des",;								//Titulo ENG
						"Descrição UF de Embarque",;	//Descricao
						"Descrip E/P/R de Embarqueo",;	//Descricao SPA
						"Shipment State Desc.",;			//Descricao ENG
						"",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'If(!INCLUI .and. !Empty(C4F->C4F_UFEMBQ),Posicione("C09",3,xFilial("C09")+C4F->C4F_UFEMBQ,"C09_DESCRI"),"")',;	//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"",;								//BROWSE
						"",;								//VISUAL
						"",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME
						
			Case "TAF1180/0068" $ cUpdate		
				aAdd( aSX3, {	"CGM",;				//Arquivo
						"14",;					//Ordem
						"CGM_PERTOT",;		//Campo
						"N",;					//Tipo
						8,;						//Tamanho
						4,;						//Decimal
						"Perc Total",;		//Titulo
						"Porc. Total",;		//Titulo SPA
						"Total Perc",;		//Titulo ENG
						"Percentual Total",;	//Descricao
						"Porcentaje Total",;	//Descricao SPA
						"Total Percentage",;	//Descricao ENG
						"@E 999.9999",;		//Picture
						"",;					//VALID
						"€€€€€€€€€€€€€€ ",;	//USADO
						"",;					//RELACAO
						"",;					//F3
						1,;						//NIVEL
						"€€",;					//RESERV
						"",;					//CHECK
						"",;					//TRIGGER
						"",;					//PROPRI
						"S",;					//BROWSE
						"A",;					//VISUAL
						"R",;					//CONTEXT
						"",;					//OBRIGAT
						"",;					//VLDUSER
						"",;					//CBOX
						"",;					//CBOX SPA
						"",;					//CBOX ENG
						"",;					//PICTVAR
						"",;					//WHEN
						"",;					//INIBRW
						"",;					//SXG
						"",;					//FOLDER
						"S" } )				//PYME

			aAdd( aSX3, {	"CGM",;					//Arquivo
						"15",;						//Ordem
						"CGM_PERVOT",;			//Campo
						"N",;						//Tipo
						8,;							//Tamanho
						4,;							//Decimal
						"Perc Votante",;			//Titulo
						"Porc Votante",;			//Titulo SPA
						"Voter Perc",;			//Titulo ENG
						"Percentual Votante",;	//Descricao
						"Porcentaje Votante",;	//Descricao SPA
						"Voter Percentage",;		//Descricao ENG
						"@E 999.9999",;			//Picture
						"",;						//VALID
						"€€€€€€€€€€€€€€ ",;		//USADO
						"",;						//RELACAO
						"",;						//F3
						1,;							//NIVEL
						"€€",;						//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"S",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;						//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S" } )					//PYME
						
			Case "TAF1180/0069" $ cUpdate
				aAdd( aSX3, {	"CH6",;							//Arquivo
						"04",;								//Ordem
						"CH6_CODIGO",;					//Campo
						"C",;								//Tipo
						5,;									//Tamanho
						0,;									//Decimal
						"Código",;							//Titulo
						"Codigo",;							//Titulo SPA
						"Code",;							//Titulo ENG
						"Código de Lancamento ECF",;	//Descricao
						"Codigo de Asiento ECF",;		//Descricao SPA
						"ECF Transaction Code",;			//Descricao ENG
						"@!",;								//Picture
						"xFunVld(2)",;					//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME
			
			Case "TAF1180/0070" $ cUpdate
			
				aAdd( aSX3, {	"CUU",;																//Arquivo
							"07",;																	//Ordem
							"CUU_DTINCI",;														//Campo
							"D",;																	//Tipo
							8,;																		//Tamanho
							0,;																		//Decimal
							"Data Início",;														//Titulo
							"Data Início",;														//Titulo SPA
							"Start date",;														//Titulo ENG
							"Data de início",;													//Descricao
							"Data de início,",;													//Descricao SPA
							"Start date",;														//Descricao ENG
							"",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;													//USADO
							"",;																	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"S",;																	//BROWSE
							"A",;																	//VISUAL
							"R",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"S" } )
						
				aAdd( aSX3, {	"C91",;																    //Arquivo
							"06",;																	//Ordem
							"C91_TRABAL",;														    //Campo
							"C",;																	//Tipo
							6,;																		//Tamanho
							0,;																		//Decimal
							"Id.Trab.",;															//Titulo
							"Id.Trab.",;															//Titulo SPA
							"Worker Id",;													    	//Titulo ENG
							"Id. do Trabalhador",;													//Descricao
							"Id. del Trabajador",;												    //Descricao SPA
							"Worker Id",;															//Descricao ENG
							"@!",;																	//Picture
							"XFUNVldCmp('C9V',,,,1,,,.T.) .And. XFUNVldUni('C91',2,FWFLDGET('C91_INDAPU')+FWFLDGET('C91_PERAPU')+M->C91_TRABAL)",;	//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"",;																	//RELACAO
							"C9VA",;																	//F3
							1,;																		//NIVEL
							"…€",;																	//RESERV
							"",;																	//CHECK
							"S",;																	//TRIGGER
							"",;																	//PROPRI
							"S",;																	//BROWSE
							"A",;																	//VISUAL
							"R",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
						
				aAdd( aSX3, {	"C91",;																    //Arquivo
							"16",;																	//Ordem
							"C91_PROTUL",;														    //Campo
							"C",;																	//Tipo
							44,;																	//Tamanho
							0,;																		//Decimal
							"Ult.Prot.Tr.",;														//Titulo
							"Ult.Prot.Tr.",;														//Titulo SPA
							"Last Prot",;													    	//Titulo ENG
							"Prot. Última transmissão",;											//Descricao
							"Prot. Última transmition",;										    //Descricao SPA
							"Last Transmition prot",;												//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"",;																	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"R",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
						
				aAdd( aSX3, {	"C91",;																	//Arquivo
							"08",;																	//Ordem
							"C91_INDSIM",;														    //Campo
							"C",;																	//Tipo
							1,;																		//Tamanho
							0,;																		//Decimal
							"Ind.Simples",;			   												//Titulo
							"Ind.Simples",;															//Titulo SPA
							"Simple Ind",;													    	//Titulo ENG
							"Indic.Simples",;				 										//Descricao
							"Indic.Simples",;													    //Descricao SPA
							"Simple Indicative",;													//Descricao ENG
							"@!",;																	//Picture
							"Pertence(' 123') ",;													//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"",;																	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"A",;																	//VISUAL
							"R",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"1=Contribuicao Substituida Integralmente;2=Contribuicao nao substituida;3=Contribuicao nao substituida concomitante contrib.sub.",;	//CBOX
							"1=Aporte sustituido Integralmente;2=Aporte no sustituido;3=Aporte no sustituido concomitante aport.sus.",;								//CBOX SPA
							"1=Contribution Fully Substituted;2=Contribution not substituted;3=Contribution not substituted concomitant sub contrib",;				//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
						
				aAdd( aSX3, {	"C91",;																	//Arquivo
							"09",;																	//Ordem
							"C91_CNPJSI",;														    //Campo
							"C",;																	//Tipo
							14,;																	//Tamanho
							0,;																		//Decimal
							"CNPJ. Sindic",;			   											//Titulo
							"RNPJ Sindic",;															//Titulo SPA
							"Union CNPJ",;													    	//Titulo ENG
							"CNPJ. Sindicato",;				 										//Descricao
							"RNPJ Sindicato",;													    //Descricao SPA
							"CNPJ Union",;															//Descricao ENG
							"@R 99.999.999/9999-99",;												//Picture
							"XFUNVldPJF(, 2, .F.)",;												//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"",;																	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"A",;																	//VISUAL
							"R",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
		
				aAdd( aSX3, {	"C91",;																	//Arquivo
							"10",;																	//Ordem
							"C91_FPASSI",;														    //Campo
							"C",;																	//Tipo
							6,;										     							//Tamanho
							0,;																		//Decimal
							"Id..FPAS Sin",;			   											//Titulo
							"Id..FPAS Sin",;														//Titulo SPA
							"Un FPAS Id. ",;												    	//Titulo ENG
							"Codigo FPAS Sind.",;				 									//Descricao
							"Codigo FPAS Sind.",;												    //Descricao SPA
						    "Union FPAS Code",;					   									//Descricao ENG
							"@!",;																	//Picture
							"XFUNVldCmp('C8A',,,,1,.T.) ",;											//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"",;																	//RELACAO
							"C8A",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"S",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"A",;																	//VISUAL
							"R",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
						
				aAdd( aSX3, {	"C91",;																	//Arquivo
							"21",;																	//Ordem
							"C91_PAISEX",;														    //Campo
							"C",;																	//Tipo
							6,;										     							//Tamanho
							0,;																		//Decimal
							"P. Exterior ",;			   											//Titulo
							"P. Exterior ",;														//Titulo SPA
							"",;												    				//Titulo ENG
							"Pais Pagto Exterior",;				 									//Descricao
							"Pais Pago Exterior ",;												    //Descricao SPA
						    "",;					   												//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"",;																	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"A",;																	//VISUAL
							"R",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
											
				aAdd( aSX3, {	"C91",;																	//Arquivo
							"22",;																	//Ordem
							"C91_DESPAE",;														    //Campo
							"C",;																	//Tipo
							220,;										     						//Tamanho
							0,;																		//Decimal
							"P. Exterior ",;			   											//Titulo
							"P. Exterior ",;														//Titulo SPA
							"",;												    				//Titulo ENG
							"Pais Pagto Exterior",;				 									//Descricao
							"Pais Pago Exterior ",;												    //Descricao SPA
						    "",;					   												//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"",;																	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"A",;																	//VISUAL
							"R",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
					
				aAdd( aSX3, {	"C9L",;																	//Arquivo
							"09",;																	//Ordem
							"C9L_DCODCA",;														    //Campo
							"C",;																	//Tipo
							220,;										     						//Tamanho
							0,;																		//Decimal
							"Des.Categ.Tr",;			   											//Titulo
							"Des.Categ.Tr",;														//Titulo SPA
							"Work Cat Des",;									    				//Titulo ENG
							"Des. Categ. Trabalhador",;			 									//Descricao
							"Des. Categ. Trabajador",;											    //Descricao SPA
						    "Worker Categ Description ",;											//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"IF(!INCLUI.AND.!EMPTY(C9L->C9L_TRABAL), XRetCatTrab('C9L',C9L->C9L_TRABAL),'')",;	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )	
						
				aAdd( aSX3, {	"C9Q",;																	//Arquivo
							"12",;																	//Ordem
							"C9Q_DCODCA",;														    //Campo
							"C",;																	//Tipo
							220,;										     						//Tamanho
							0,;																		//Decimal
							"Des.Categ.Tr",;			   											//Titulo
							"Des.Categ.Tr",;														//Titulo SPA
							"Work Cat Des",;									    				//Titulo ENG
							"Des. Categ. Trabalhador",;			 									//Descricao
							"Des. Categ. Trabajador",;											    //Descricao SPA
						    "Worker Categ Description ",;											//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"IF(!INCLUI.AND.!EMPTY(C9Q->C9Q_TRABAL), XRetCatTrab('C9Q',C9Q->C9Q_TRABAL),'')",;	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
			
				aAdd( aSX3, {	"C9V",;																//Arquivo
						"03",;																	//Ordem
						"C9V_DESEVE",;														//Campo
						"C",;																	//Tipo
						1,;																		//Tamanho
						0,;																		//Decimal
						"Des. Evento",;														//Titulo
						"Des. Evento",;														//Titulo SPA
						"Des. Evento",;														//Titulo ENG
						"Descricao do Evento",;												//Descricao
						"Descricao do Evento",;												//Descricao SPA
						"Descricao do Evento",;	  											//Descricao ENG
						"@!",;																	//Picture
						'Pertence(" 12")',;													//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"V",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"1=S-2100 - Carga Inicial;2=S-2200 - Admissao Trabalhador;3=S-2300 - Trab. Sem Vinculo",;														//CBOX
						"1=S-2100 - Carga Inicial;2=S-2200 - Admissao Trabalhador;3=S-2300 - Trab. Sem Vinculo",;															//CBOX SPA
						"1=S-2100 - Carga Inicial;2=S-2200 - Admissao Trabalhador;3=S-2300 - Trab. Sem Vinculo",;														//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )		
   			
   			aAdd( aSX3, {	"C9Q",;																	//Arquivo
						"10",;																	//Ordem
						"C9Q_DTRABA",;														    //Campo
						"C",;																	//Tipo
						30,;										     						//Tamanho
						0,;																		//Decimal
						"Matric. Trab",;			   											//Titulo
						"Matric. Trab",;														//Titulo SPA
						"Empl Regstr",;										    				//Titulo ENG
						"Matricula Trabalhador",;			 									//Descricao
						"Matricula Trabajador",;											    //Descricao SPA
					    "Employee Registration",;												//Descricao ENG
						"@!",;																	//Picture
						"",;																	//VALID
						"€€€€€€€€€€€€€€ ",;									     				//USADO
						"XFUNRelac(81)",;														//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"V",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"" } )			
		
		
		aAdd( aSX3, {	"C9L",;																	//Arquivo
						"07",;																	//Ordem
						"C9L_DTRABA",;														    //Campo
						"C",;																	//Tipo
						30,;										     						//Tamanho
						0,;																		//Decimal
						"Matric. Trab",;			   											//Titulo
						"Matric. Trab",;														//Titulo SPA
						"Empl Regstr",;										    				//Titulo ENG
						"Matricula Trabalhador",;			 									//Descricao
						"Matricula Trabajador",;											    //Descricao SPA
					    "Employee Registration",;												//Descricao ENG
						"@!",;																	//Picture
						"",;																	//VALID
						"€€€€€€€€€€€€€€ ",;									     				//USADO
						"XFUNRelac(82)",;														//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"V",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"" } )
   			
   			aAdd( aSX3, {	"C9M",;																//Arquivo
							"09",;																	//Ordem
							"C9M_DCODRU",;														    //Campo
							"C",;																	//Tipo
							220,;										     						//Tamanho
							0,;																		//Decimal
							"Des Rubrica",;				   											//Titulo
							"Des.Rubrica",;															//Titulo SPA
							"Rubric Des",;										    				//Titulo ENG
							"Des Rubrica",;			 												//Descricao
							"Des Rubrica",;														    //Descricao SPA
						    "Rubric Des",;															//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;									     				//USADO
							"XFUNRelac(83)",;														//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"" } )
   			
   			aAdd( aSX3, {	"CRQ",;																//Arquivo
						"06",;																	//Ordem
						"CRQ_DCODHO",;														//Campo
						"C",;																	//Tipo
						220,;																	//Tamanho
						0,;																		//Decimal
						"Desc.Horario",;														//Titulo
						"Desc.Horario",;														//Titulo SPA
						"Time Des",;															//Titulo ENG
						"Descr. Horario",;													//Descricao
						"Descr. Horario",;													//Descricao SPA
						"Time Desc",;	 			 											//Descricao ENG
						"@!",;																	//Picture
						"",;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"XFUNRelac(84)",;														//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"V",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )	
		
			aAdd( aSX3, {	"CUU",;																//Arquivo
						"13",;																	//Ordem
						"CUU_DFUNCI",;														//Campo
						"C",;																	//Tipo
						220,;																	//Tamanho
						0,;																		//Decimal
						"Descr Função",;														//Titulo
						"Descr Função",;														//Titulo SPA
						"Descr Função",;														//Titulo ENG
						"Descri. Função Contr. Ind",;										//Descricao
						"Descri. Função Contr. Ind",;										//Descricao SPA
						"Descri. Função Contr. Ind",;	 									//Descricao ENG
						"@!",;																	//Picture
						"",;																	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"XFUNRelac(85)",;														//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"V",;																	//VISUAL
						"V",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"S" } )	
   			
   			aAdd( aSX3, {	"C91",;																	//Arquivo
						"08",;																	//Ordem
						"C91_INDSIM",;														    //Campo
						"C",;																	//Tipo
						1,;																		//Tamanho
						0,;																		//Decimal
						"Ind.Simples",;			   												//Titulo
						"Ind.Simples",;															//Titulo SPA
						"Simple Ind",;													    	//Titulo ENG
						"Indic.Simples",;				 										//Descricao
						"Indic.Simples",;													    //Descricao SPA
						"Simple Indicative",;													//Descricao ENG
						"@!",;																	//Picture
						"Pertence(' 123') ",;													//VALID
						"€€€€€€€€€€€€€€€",;									     				//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"1=Contribuicao Substituida Integralmente;2=Contribuicao nao substituida;3=Contribuicao nao substituida concomitante contrib.sub.",;	//CBOX
						"1=Aporte sustituido Integralmente;2=Aporte no sustituido;3=Aporte no sustituido concomitante aport.sus.",;								//CBOX SPA
						"1=Contribution Fully Substituted;2=Contribution not substituted;3=Contribution not substituted concomitant sub contrib",;				//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"" } )
						
		aAdd( aSX3, {	"C91",;																	//Arquivo
						"09",;																	//Ordem
						"C91_CNPJSI",;														    //Campo
						"C",;																	//Tipo
						14,;																	//Tamanho
						0,;																		//Decimal
						"CNPJ. Sindic",;			   											//Titulo
						"RNPJ Sindic",;															//Titulo SPA
						"Union CNPJ",;													    	//Titulo ENG
						"CNPJ. Sindicato",;				 										//Descricao
						"RNPJ Sindicato",;													    //Descricao SPA
						"CNPJ Union",;															//Descricao ENG
						"@R 99.999.999/9999-99",;												//Picture
						"XFUNVldPJF(, 2, .F.)",;												//VALID
						"€€€€€€€€€€€€€€€",;									     				//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"" } )
		
		aAdd( aSX3, {	"C91",;																	//Arquivo
						"10",;																	//Ordem
						"C91_FPASSI",;														    //Campo
						"C",;																	//Tipo
						6,;										     							//Tamanho
						0,;																		//Decimal
						"Id..FPAS Sin",;			   											//Titulo
						"Id..FPAS Sin",;														//Titulo SPA
						"Un FPAS Id. ",;												    	//Titulo ENG
						"Codigo FPAS Sind.",;				 									//Descricao
						"Codigo FPAS Sind.",;												    //Descricao SPA
					    "Union FPAS Code",;					   									//Descricao ENG
						"@!",;																	//Picture
						"XFUNVldCmp('C8A',,,,1,.T.) ",;											//VALID
						"€€€€€€€€€€€€€€€",;									     				//USADO
						"",;																	//RELACAO
						"C8A",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"" } )
				
				
			aAdd( aSX3, {	"C91",;																	//Arquivo
						"25",;																	//Ordem
						"C91_DESLOG",;														    //Campo
						"C",;																	//Tipo
						80,;										     							//Tamanho
						0,;																		//Decimal
						"Logradouro  ",;			   											//Titulo
						"Via Publica ",;														//Titulo SPA
						"Address     ",;												    	//Titulo ENG
						"Descricao Logradouro     ",;				 									//Descricao
						"Descripcion Via Publica  ",;												    //Descricao SPA
					    "Address Description      ",;					   									//Descricao ENG
						"@!",;																	//Picture
						"",;											//VALID
						"€€€€€€€€€€€€€€€",;									     				//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"„€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"N",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"" } )
   			
   			aAdd( aSX3, {	"CM0",;															//Arquivo
						"09",;																	//Ordem
						"CM0_TPACID",;														//Campo
						"C",;																	//Tipo
						6,;										     							//Tamanho
						0,;																		//Decimal
						"Tp. Acidente",;			   											//Titulo
						"Tp. Accident",;														//Titulo SPA
						"Acc Type",;													    	//Titulo ENG
						"Tipo de Acidente",;							 						//Descricao
						"Tipo de Accidente",;												//Descricao SPA
					 	"Accident Type",;									   					//Descricao ENG
						"@!",;																	//Picture
						"",;																	//VALID
						"€€€€€€€€€€€€€€ ",;									     			//USADO
						"",;																	//RELACAO
						"LE5",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"" } )
			
			aAdd( aSX3, {	"CM0",;															//Arquivo
						"10",;																	//Ordem
						"CM0_DTPACI",;														//Campo
						"M",;																	//Tipo
						350,;									     							//Tamanho
						0,;																		//Decimal
						"Des.Tp Acid.",;			   											//Titulo
						"Des.Tp Acid.",;														//Titulo SPA
						"Des.Tp Acid.",;												    	//Titulo ENG
						"Descricao Tipo Acidente",;					 						//Descricao
						"Descricao Tipo Acidente",;											//Descricao SPA
					 	"Descricao Tipo Acidente",;						   					//Descricao ENG
						"@!",;																	//Picture
						"",;																	//VALID
						"€€€€€€€€€€€€€€ ",;									     			//USADO
						"",;																	//RELACAO
						"LE5",;																//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"1",;																	//FOLDER
						"" } )
				
		aAdd( aSX3, {	"C9V",;																//Arquivo
						"91",;																	//Ordem
						"C9V_NOME",;														//Campo
						"C",;																	//Tipo
						70,;																		//Tamanho
						0,;																		//Decimal
						"Nome",;														//Titulo
						"Nombre",;														//Titulo SPA
						"Name",;														//Titulo ENG
						"Nome do Funcionario",;												//Descricao
						"Nombre del empleado",;												//Descricao SPA
						"Employee Name",;	  											//Descricao ENG
						"@!",;																	//Picture
						"",;													//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;														//CBOX
						"",;															//CBOX SPA
						"",;														//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )
						
		aAdd( aSX3, {	"C9V",;																//Arquivo
						"05",;																	//Ordem
						"C9V_MATRIC",;														//Campo
						"C",;																	//Tipo
						30,;																		//Tamanho
						0,;																		//Decimal
						"Matricula",;														//Titulo
						"Matricula   ",;														//Titulo SPA
						"Registration",;														//Titulo ENG
						"Matricula do Funcionario ",;												//Descricao
						"Matricula del empleado   ",;												//Descricao SPA
						"Employee Registration    ",;	  											//Descricao ENG
						"@!",;																	//Picture
						'XFUNVld(10)',;													//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;																	//RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;														//CBOX
						"",;															//CBOX SPA
						"",;														//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"S" } )
				
			aAdd( aSX3, {	"C1G",;												           	    //Arquivo
						"05",;																//Ordem
						"C1G_TPPROC",;														//Campo
						"C",;																//Tipo
						1,;																	//Tamanho
						0,;																	//Decimal
						"Tp. Processo",;													//Titulo
						"Tp. Processo",;													//Titulo SPA
						"Tp. Process",;														//Titulo ENG
						"Tipo do Processo",;												//Descricao
						"Tipo do Processo",;												//Descricao SPA
						"Process Type ",;													//Descricao ENG
						"@!",;																//Picture
						"Pertence(' 12') ",;												//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"",;														    	//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"S",;																//BROWSE
						"A",;																//VISUAL
						"R",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"1=Judicial;2=Administrativo",;										//CBOX
						"1=Judicial;2=Administrativo",;										//CBOX SPA
						"1=Legal;2=Administrative",;										//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"1",;																//FOLDER
						"S" } )	
						
	   aAdd( aSX3, {	"C1E",;												           	    //Arquivo
						"22",;																//Ordem
						"C1E_DPRFRA",;														//Campo
						"C",;																//Tipo
						220,;																//Tamanho
						0,;																	//Decimal
						"Des.Proc.RAT",;													//Titulo
						"Des.Proc.RAT",;													//Titulo SPA
						"RAT Proc Des",;													//Titulo ENG
						"Descr. Proc. Ref. RAT",;											//Descricao
						"Descr. Proc. Ref. RAT",;											//Descricao SPA
						"RAT Ref Proc Descr",;												//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€€",;													//USADO
						"Iif(!INCLUI.and.!Empty(C1E->C1E_PRFRAT),Posicione('C1G',8,xFilial('C1G')+C1E->C1E_PRFRAT+'1','C1G_TPPROC"+ cTraco +"C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;															    //CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"1",;																//FOLDER
						"S" } )		
							
		 aAdd( aSX3, {	"C1E",;												           	    //Arquivo
						"24",;																//Ordem
						"C1E_DPRFFA",;														//Campo
						"C",;																//Tipo
						220,;																//Tamanho
						0,;																	//Decimal
						"Des.Proc.FAP",;													//Titulo
						"Des.Proc.FAP",;													//Titulo SPA
						"FAP Proc Des",;													//Titulo ENG
						"Descr. Proc. Ref. FAP",;											//Descricao
						"Descr. Proc. Ref. FAP",;											//Descricao SPA
						"FAP Ref Proc Descr",;												//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"Iif(!INCLUI.and.!Empty(C1E->C1E_PRFFAP),Posicione('C1G',8,xFilial('C1G')+C1E->C1E_PRFFAP +'1','C1G_TPPROC"+ cTraco +"C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;															    //CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"1",;																//FOLDER
						"S" } )
						
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"23",;																//Ordem
						"C8R_NPROCC",;														//Campo
						"C",;																//Tipo
						100,;																//Tamanho
						0,;																	//Decimal
						"Num.Proc.CP",;														//Titulo
						"No.Proc.CP",;														//Titulo SPA
						"S.S.C.Pr.Nr.",;													//Titulo ENG
						"Num.Processo Contr. Prev.",;										//Descricao
						"No.Proceso Contr. Prev.",;											//Descricao SPA
						"S.S. Contr. Process Nr.",;											//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCCP),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCCP+'1','C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;															    //CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
						
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"24",;																//Ordem
						"C8R_TPROCC",;														//Campo
						"C",;																//Tipo
						1,;																	//Tamanho
						0,;																	//Decimal
						"Tp.Proc.CP",;														//Titulo
						"Tp.Proc.CP",;														//Titulo SPA
						"S.S.Proc.Tp.",;													//Titulo ENG
						"Tp. Processo Contr. Prev.",;										//Descricao
						"Tp. Proceso Contr. Prev.",;										//Descricao SPA
						"Social Sec. Process Type",;										//Descricao ENG
						"@!",;																//Picture
						"Pertence(' AJ')",;													//VALID
						"€€€€€€€€€€€€€€€",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCCP),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCCP+'1','C1G_TPPROC'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"A=Administrativo;J=Judicial",;										//CBOX
						"A=Administrativo;J=Judicial",;										//CBOX SPA
						"A=Admin;J=Judicial",;												//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
						
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"25",;																//Ordem
						"C8R_EPROCC",;														//Campo
						"C",;																//Tipo
						50,;																//Tamanho
						0,;																	//Decimal
						"Ext.Proc.CP",;														//Titulo
						"Ext.Proc.CP",;														//Titulo SPA
						"S.S.Proc.Ext",;													//Titulo ENG
						"Ext.Processo Contr. Prev.",;										//Descricao
						"Ext.Proceso Contr. Prev.",;										//Descricao SPA
						"S.S. Contr. Process",;												//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCCP),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCCP+'1','C1G_EPROCC'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;															    //CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
						
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"27",;																//Ordem
						"C8R_NPROCI",;														//Campo
						"C",;																//Tipo
						100,;																//Tamanho
						0,;																	//Decimal
						"Num.Proc.IRR",;													//Titulo
						"No.Proc.IRRF",;													//Titulo SPA
						"IRRF P. Nr. ",;													//Titulo ENG
						"Num.Processo IRRF",;												//Descricao
						"No.Proceso  IRRF",;												//Descricao SPA
						"IRRF Process Number",;												//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCIR),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCIR+'1','C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;															    //CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
		
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"28",;																//Ordem
						"C8R_TPROCI",;														//Campo
						"C",;																//Tipo
						1,;																	//Tamanho
						0,;																	//Decimal
						"Tp.Proc. IRR",;													//Titulo
						"No.Proc.IRRF",;													//Titulo SPA
						"Tp.Proc. IRR",;													//Titulo ENG
						"IRRF Proc T",;														//Descricao
						"Tp. Processo IRRF",;												//Descricao SPA
						"IRRF Process Tp.",;												//Descricao ENG
						"@!",;																//Picture
						"Pertence(' AJ')",;													//VALID
						"€€€€€€€€€€€€€€€",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCIR),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCIR+'1','C1G_TPPROC'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"A=Administrativo;J=Judicial",;									    //CBOX
						"A=Administrativo;J=Judicial",;										//CBOX SPA
						"A=Admin;J=Judicial",;												//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
		
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"30",;																//Ordem
						"C8R_NPROCF",;														//Campo
						"C",;																//Tipo
						100,;																//Tamanho
						0,;																	//Decimal
						"Num.Proc. FG",;													//Titulo
						"No.Proc. FG",;														//Titulo SPA
						"FGTS Proc.Nr",;													//Titulo ENG
						"Num.Processo FGTS",;												//Descricao
						"No.Proceso FGTS",;													//Descricao SPA
						"FGTS Process Number",;												//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCFG),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCFG+'1','C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;									    						//CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
						
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"31",;																//Ordem
						"C8R_TPROCF",;														//Campo
						"C",;																//Tipo
						1,;																	//Tamanho
						0,;																	//Decimal
						"Tp.Proc.FGTS",;													//Titulo
						"Tp.Proc.FGTS",;													//Titulo SPA
						"FGTS Proc.T.",;													//Titulo ENG
						"Tp. Processo FGTS",;												//Descricao
						"Tp. Proceso FGTS",;												//Descricao SPA
						"FGTS Process Tp.",;												//Descricao ENG
						"@!",;																//Picture
						"Pertence(' AJ')",;													//VALID
						"€€€€€€€€€€€€€€€",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCFG),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCFG+'1','C1G_TPPROC'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"A=Administrativo;J=Judicial",;									    //CBOX
						"A=Administrativo;J=Judicial",;										//CBOX SPA
						"A=Admin;J=Judicial",;												//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
		
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"33",;																//Ordem
						"C8R_NPROCS",;														//Campo
						"C",;																//Tipo
						100,;																//Tamanho
						0,;																	//Decimal
						"Num.Proc.Sin",;													//Titulo
						"No.Proc.Sin",;														//Titulo SPA
						"UnionP.Nr.",;													//Titulo ENG
						"Num.Processo Sindical",;												//Descricao
						"No.Proceso Sindical",;													//Descricao SPA
						"Union Process Nr.",;												//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCCS),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCCS+'1','C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;									    						//CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
		
		aAdd( aSX3, {	"C8R",;												           	    //Arquivo
						"34",;																//Ordem
						"C8R_TPROCS",;														//Campo
						"C",;																//Tipo
						1,;																	//Tamanho
						0,;																	//Decimal
						"Tp.Proc.Sin",;														//Titulo
						"Tp.Proc.Sin",;														//Titulo SPA
						"Un.Proc.Tp.",;														//Titulo ENG
						"Tp. Processo Sindical",;											//Descricao
						"Tp. Proceso Sindical",;											//Descricao SPA
						"Union Process Tp.",;												//Descricao ENG
						"@!",;																//Picture
						"Pertence(' AJ')",;													//VALID
						"€€€€€€€€€€€€€€€",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(C8R->C8R_PROCCS),POSICIONE('C1G',8, xFilial('C1G')+C8R->C8R_PROCCS+'1','C1G_TPPROC'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"A=Administrativo;J=Judicial",;									    //CBOX
						"A=Administrativo;J=Judicial",;										//CBOX SPA
						"A=Admin;J=Judicial",;												//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"2",;																//FOLDER
						"S" } )
						
		aAdd( aSX3, {	"CU3",;												           	    //Arquivo
						"06",;																//Ordem
						"CU3_DTPPRO",;														//Campo
						"C",;																//Tipo
						220,;																//Tamanho
						0,;																	//Decimal
						"Tipo Proc.",;														//Titulo
						"Tipo Proc.",;														//Titulo SPA
						"Process Tp",;														//Titulo ENG
						"Tipo do Processo",;												//Descricao
						"Tipo de Proceso",;													//Descricao SPA
						"Process Type",;													//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"Iif(!INCLUI .and. !Empty(CU3->CU3_IDPROC),Posicione('C1G',8,xFilial('C1G')+CU3->CU3_IDPROC,'C1G_TPPROC'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"A=Administrativo;J=Judicial",;									    //CBOX
						"A=Administrativo;J=Judicial",;										//CBOX SPA
						"A=Admin;J=Judicial",;												//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"",;																//FOLDER
						"S" } )
		
		aAdd( aSX3, {	"CU3",;												           	    //Arquivo
						"07",;																//Ordem
						"CU3_DNRPRO",;														//Campo
						"C",;																//Tipo
						220,;																//Tamanho
						0,;																	//Decimal
						"Num. Proc.",;														//Titulo
						"Num. Proc.",;														//Titulo SPA
						"Proc Numb.",;														//Titulo ENG
						"Numero do Processo",;												//Descricao
						"Numero de Proceso",;													//Descricao SPA
						"Process Number",;													//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"Iif(!INCLUI .and. !Empty(CU3->CU3_IDPROC),Posicione('C1G',8,xFilial('C1G')+CU3->CU3_IDPROC,'C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"A=Administrativo;J=Judicial",;									    //CBOX
						"A=Administrativo;J=Judicial",;										//CBOX SPA
						"A=Admin;J=Judicial",;												//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"",;																//FOLDER
						"S" } )
						
		aAdd( aSX3, {	"CU5",;												           	    //Arquivo
						"06",;																//Ordem
						"CU5_DTPPRO",;														//Campo
						"C",;																//Tipo
						220,;																//Tamanho
						0,;																	//Decimal
						"Tipo Proc.",;														//Titulo
						"Tipo Proc.",;														//Titulo SPA
						"Proc. Type",;														//Titulo ENG
						"Tipo do Processo",;												//Descricao
						"Tipo del Proceso",;													//Descricao SPA
						"Process Type",;													//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"IiF(!INCLUI.AND.!EMPTY(CU5->CU5_IDPROC),Posicione('C1G',8,xFilial('C1G')+CU5->CU5_IDPROC,'C1G_TPPROC'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;									    						//CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"",;																//FOLDER
						"S" } )
		
		aAdd( aSX3, {	"CU5",;												           	    //Arquivo
						"07",;																//Ordem
						"CU5_DNRPRO",;														//Campo
						"C",;																//Tipo
						220,;																//Tamanho
						0,;																	//Decimal
						"Num. Proc.",;														//Titulo
						"Num. Proc.",;														//Titulo SPA
						"Proc. Num",;														//Titulo ENG
						"Numero do Processo",;												//Descricao
						"Numero del Proceso",;													//Descricao SPA
						"Process Number",;													//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"IiF(!INCLUI.AND.!EMPTY(CU5->CU5_IDPROC),Posicione('C1G',8,xFilial('C93')+CU5->CU5_IDPROC,'C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;									    						//CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"",;																//FOLDER
						"S" } )
				
				aAdd( aSX3, {	"CMQ",;												           	    //Arquivo
						"33",;																//Ordem
						"CMQ_DNRPRO",;														//Campo
						"C",;																//Tipo
						220,;																//Tamanho
						0,;																	//Decimal
						"Des Proc Jud",;													//Titulo
						"Des.Proc.Jud",;													//Titulo SPA
						"Des.Legal Pr",;													//Titulo ENG
						"Descricao Proc. Judicial",;										//Descricao
						"Descripcion Proc.Judicial",;										//Descricao SPA
						"Description Legal Process",;										//Descricao ENG
						"@!",;																//Picture
						"",;																//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"IF(!INCLUI.AND.!EMPTY(CMQ->CMQ_NRPROC),Posicione('C1G',3,xFilial('C1G')+CMQ->CMQ_NRPROC,'C1G_NUMPRO'),'')",;//RELACAO
						"",;															    //F3
						1,;																	//NIVEL
						"„€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"N",;																//BROWSE
						"V",;																//VISUAL
						"V",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"",;									    						//CBOX
						"",;																//CBOX SPA
						"",;																//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"",;																//FOLDER
						"S" } )
				
				aAdd( aSX3, {	"T09",;														//Arquivo
						"05",;																	//Ordem
						"T09_DFATRI",;														//Campo
						"C",;																	//Tipo
						220,;																	//Tamanho
						0,;																		//Decimal
						"Des Fat Ris",;			   											//Titulo
						"Des Fact Rie",;														//Titulo SPA
						"Risk Fac Des",;													    //Titulo ENG
						"Descricao Fator de Risco ",;										//Descricao
						"Descripcion Factor Riesgo",;			    				       //Descricao SPA
						"Risk Factor Description  ",;									   //Descricao ENG
						"",;																	//Picture
						" ",;																 	//VALID
						"€€€€€€€€€€€€€€ ",;									     			//USADO
						'Iif(!INCLUI .and. !Empty(T09->T09_FATRIS),Posicione("T3E",1,xFilial("T3E")+T09->T09_FATRIS,' + '"T3E_CODIGO+' + "' – '" + '+T3E_DESCRI"),"")' ,; //RELACAO
						"",;																	//F3
						1,;																		//NIVEL
						"…€",;																	//RESERV
						"",;																	//CHECK
						"S",;																	//TRIGGER
						"",;																	//PROPRI
						"S",;																	//BROWSE
						"A",;																	//VISUAL
						"R",;																	//CONTEXT
						"",;																	//OBRIGAT
						"",;																	//VLDUSER
						"",;																	//CBOX
						"",;																	//CBOX SPA
						"",;																	//CBOX ENG
						"",;																	//PICTVAR
						"",;																	//WHEN
						"",;																	//INIBRW
						"",;																	//SXG
						"",;																	//FOLDER
						"" } )
   			
   			aAdd( aSX3, {	"C80",;																									//Arquivo
						"03",;																										//Ordem
						"C80_ITEM",;																								//Campo
						"C",;																										//Tipo
						4,;																											//Tamanho
						0,;																											//Decimal
						"Item",;																									//Titulo
						"Item",;																									//Titulo SPA
						"Item",;																									//Titulo ENG
						"Item",;																									//Descricao
						"Item",;																									//Descricao SPA
						"Item",;																									//Descricao ENG
						"@!",;																										//Picture
						'xFunVldUni("C80",3, FwFldGet("C80_CODIGO") + M->C80_ITEM + DTOS(FWFLDGET("C80_VALIDA")))',;	//VALID
						"€€€€€€€€€€€€€€€",;																						//USADO
						"",;																										//RELACAO
						"",;																										//F3
						1,;																											//NIVEL
						"„€",;																										//RESERV
						"",;																										//CHECK
						"",;																										//TRIGGER
						"",;																										//PROPRI
						"N",;																										//BROWSE
						"A",;																										//VISUAL
						"R",;																										//CONTEXT
						"",;																										//OBRIGAT
						"",;																										//VLDUSER
						"",;																										//CBOX
						"",;																										//CBOX SPA
						"",;																										//CBOX ENG
						"",;																										//PICTVAR
						"",;																										//WHEN
						"",;																										//INIBRW
						"",;																										//SXG
						"",;																										//FOLDER
						"S" } )																										//PYME

		aAdd( aSX3, {	"C80",;					//Arquivo
						"05",;						//Ordem
						"C80_PERIDC",;			//Campo
						"C",;						//Tipo
						1,;							//Tamanho
						0,;							//Decimal
						"Periodicidad",;			//Titulo
						"Periodic",;				//Titulo SPA
						"Periodicity",;			//Titulo ENG
						"Periodicidade",;			//Descricao
						"Periodicidad",;			//Descricao SPA
						"Periodicity",;			//Descricao ENG
						"@!",;						//Picture
						"",;						//VALID
						"€€€€€€€€€€€€€€€",;		//USADO
						"",;						//RELACAO
						"",;						//F3
						1,;							//NIVEL
						"„€",;						//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"N",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;						//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S" } )						//PYME

		aAdd( aSX3, {	"C80",;								//Arquivo
						"06",;									//Ordem
						"C80_PERAFG",;						//Campo
						"C",;									//Tipo
						60,;									//Tamanho
						0,;										//Decimal
						"Per Apu FatG",;						//Titulo
						"Per Cal HecG",;						//Titulo SPA
						"FacG Calc Pe",;						//Titulo ENG
						"Perido Apu Fato Gerador",;			//Descricao
						"Perido Calc Hecho Generad",;		//Descricao SPA
						"Generator Fact Calc Perio",;		//Descricao ENG
						"@!",;									//Picture
						"",;									//VALID
						"€€€€€€€€€€€€€€€",;					//USADO
						"",;									//RELACAO
						"",;									//F3
						1,;										//NIVEL
						"„€",;									//RESERV
						"",;									//CHECK
						"",;									//TRIGGER
						"",;									//PROPRI
						"N",;									//BROWSE
						"A",;									//VISUAL
						"R",;									//CONTEXT
						"",;									//OBRIGAT
						"",;									//VLDUSER
						"",;									//CBOX
						"",;									//CBOX SPA
						"",;									//CBOX ENG
						"",;									//PICTVAR
						"",;									//WHEN
						"",;									//INIBRW
						"",;									//SXG
						"",;									//FOLDER
						"S" } )									//PYME

		aAdd( aSX3, {	"C80",;					//Arquivo
						"07",;						//Ordem
						"C80_DENOMI",;			//Campo
						"C",;						//Tipo
						220,;						//Tamanho
						0,;							//Decimal
						"Demoninacao",;			//Titulo
						"Demoninacion",;			//Titulo SPA
						"Denomination",;			//Titulo ENG
						"Demoninacao",;			//Descricao
						"Demoninacion",;			//Descricao SPA
						"Denomination",;			//Descricao ENG
						"@!",;						//Picture
						"",;						//VALID
						"€€€€€€€€€€€€€€€",;		//USADO
						"",;						//RELACAO
						"",;						//F3
						1,;							//NIVEL
						"„€",;						//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"N",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;						//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S" } )						//PYME

		//Lalur - Parte B

		aAdd( aSX3, {	"CFR",;														//Arquivo
						"07",;															//Ordem
						"CFR_REGECF",;												//Campo
						"C",;															//Tipo
						1,;																//Tamanho
						0,;																//Decimal
						"Registro ECF",;												//Titulo
						"Registro ECF",;												//Titulo SPA
						"ECF Record",;												//Titulo ENG
						"Registro ECF",;												//Descricao
						"Registro ECF",;												//Descricao SPA
						"ECF Record",;												//Descricao ENG
						"@!",;															//Picture
						'Pertence(" 123456")',;										//VALID
						"€€€€€€€€€€€€€€ ",;											//USADO
						"TAF330Init()",;												//RELACAO
						"",;															//F3
						1,;																//NIVEL
						"„€",;															//RESERV
						"",;															//CHECK
						"",;															//TRIGGER
						"",;															//PROPRI
						"N",;															//BROWSE
						"V",;															//VISUAL
						"R",;															//CONTEXT
						"",;															//OBRIGAT
						"",;															//VLDUSER
						"1=M300A;2=M300B;3=M300C;4=M350A;5=M350B;6=M350C",;		//CBOX
						"1=M300A;2=M300B;3=M300C;4=M350A;5=M350B;6=M350C",;		//CBOX SPA
						"1=M300A;2=M300B;3=M300C;4=M350A;5=M350B;6=M350C",;		//CBOX ENG
						"",;															//PICTVAR
						"",;															//WHEN
						"",;															//INIBRW
						"",;															//SXG
						"",;															//FOLDER
						"S" } )														//PYME

		aAdd( aSX3, {	"CFR",;																																//Arquivo
						"08",;																																	//Ordem
						"CFR_CODLAN",;																														//Campo
						"C",;																																	//Tipo
						6,;																																		//Tamanho
						0,;																																		//Decimal
						"Cod Lanc Ori",;																														//Titulo
						"Cod Asien Or",;																														//Titulo SPA
						"Sourc Ent Cd",;																														//Titulo ENG
						"Codigo Lanc. Orig. Conta",;																										//Descricao
						"Cod. Asiento Orig. Cuenta",;																										//Descricao SPA
						"Acc Source Entry Code",;																											//Descricao ENG
						"@!",;																																	//Picture
						'xFunVldCmp("CH8",2,xTafBldKey())',;																								//VALID
						"€€€€€€€€€€€€€€ ",;																													//USADO
						'Iif(!INCLUI .and. !Empty(CFR->CFR_IDCODL),Posicione("CH8",1,xFilial("CH8")+CFR->CFR_IDCODL,"CH8_CODIGO"),"")',;		//RELACAO
						"CH8",;																																//F3
						1,;																																		//NIVEL
						"„€",;																																	//RESERV
						"",;																																	//CHECK
						"S",;																																	//TRIGGER
						"",;																																	//PROPRI
						"N",;																																	//BROWSE
						"A",;																																	//VISUAL
						"V",;																																	//CONTEXT
						"",;																																	//OBRIGAT
						"",;																																	//VLDUSER
						"",;																																	//CBOX
						"",;																																	//CBOX SPA
						"",;																																	//CBOX ENG
						"",;																																	//PICTVAR
						"",;																																	//WHEN
						"",;																																	//INIBRW
						"",;																																	//SXG
						"",;																																	//FOLDER
						"S" } )																																//PYME

		aAdd( aSX3, {	"CFR",;																															//Arquivo
						"12",;																																//Ordem
						"CFR_TRIBUT",;																													//Campo
						"C",;																																//Tipo
						1,;																																	//Tamanho
						0,;																																	//Decimal
						"Tributo",;																														//Titulo
						"Tributo",;																														//Titulo SPA
						"Tax",;																															//Titulo ENG
						"Tributo",;																														//Descricao
						"Tributo",;																														//Descricao SPA
						"Tax",;																															//Descricao ENG
						"@!",;																																//Picture
						'Pertence("12") .and. xFunVldUni("CFR",2,DToS(FwFldGet("CFR_PERIOD"))+FwFldGet("CFR_CODCTA")+M->CFR_TRIBUT)',;		//VALID
						"€€€€€€€€€€€€€€ ",;																												//USADO
						"TAF330Init()",;																													//RELACAO
						"",;																																//F3
						1,;																																	//NIVEL
						"…€",;																																//RESERV
						"",;																																//CHECK
						"",;																																//TRIGGER
						"",;																																//PROPRI
						"S",;																																//BROWSE
						"V",;																																//VISUAL
						"R",;																																//CONTEXT
						"",;																																//OBRIGAT
						"",;																																//VLDUSER
						"1=Imposto de Renda Pessoa Juridica;2=Contribuicao Social sobre o Lucro Liquido",;										//CBOX
						"1=Impuesto de Renta Persona Juridica;2=Contribucion Social sobre la Ganancia Neta",;									//CBOX SPA
						"1=Corporate Income Tax;2=Social Contribution over Net Income",;															//CBOX ENG
						"",;																																//PICTVAR
						"",;																																//WHEN
						"",;																																//INIBRW
						"",;																																//SXG
						"",;																																//FOLDER
						"S" } )																															//PYME

		aAdd( aSX3, {	"CFR",;							//Arquivo
						"16",;								//Ordem
						"CFR_IDECTA",;					//Campo
						"C",;								//Tipo
						1,;									//Tamanho
						0,;									//Decimal
						"Ident. Conta",;					//Titulo
						"Ident.Cuenta",;					//Titulo SPA
						"Account Iden",;					//Titulo ENG
						"Identificacao Conta",;			//Descricao
						"Identificacion Cuenta",;		//Descricao SPA
						"Account Identification",;		//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€€",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"1=e-Lalur;2=e-Lacs",;			//CBOX
						"1=e-Lalur;2=e-Lacs",;			//CBOX SPA
						"1=e-Lalur;2=e-Lacs",;			//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		//Melhorias Cliente Piloto para Apuração IRPJ/CSLL

		aAdd( aSX3, {	"T0J",;							//Arquivo
						"07",;								//Ordem
						"T0J_TPTRIB",;					//Campo
						"C",;								//Tipo
						6,;									//Tamanho
						0,;									//Decimal
						"Tipo Trib.",;					//Titulo
						"Tipo Trib.",;					//Titulo SPA
						"Tax Tp",;							//Titulo ENG
						"Tipo do Tributo",;				//Descricao
						"Tipo de tributo",;				//Descricao SPA
						"Tax Type",;						//Descricao ENG
						"@!",;								//Picture
						'xFunVldCmp("C3S",3)',;			//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"xFunRelac()",;					//RELACAO
						"C3S",;							//F3
						1,;									//NIVEL
						"…€",;								//RESERV
						"",;								//CHECK
						"S",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						".F.",;							//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"T0P",;							//Arquivo
						"07",;								//Ordem
						"T0P_DPROCE",;					//Campo
						"C",;								//Tipo
						123,;								//Tamanho
						0,;									//Decimal
						"Desc. Proces",;					//Titulo
						"Desc. Proces",;					//Titulo SPA
						"Process Desc",;					//Titulo ENG
						"Descricao do Processo",;		//Descricao
						"Descrip. del proceso",;			//Descricao SPA
						"Process Description",;			//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'xFunRelac(61,"T0P_IDPROC")',;	//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"V",;								//VISUAL
						"V",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"CMF",;							//Arquivo
						"09",;								//Ordem
						"CMF_NRLEIJ",;					//Campo
						"C",;								//Tipo
						13,;								//Tamanho
						0,;									//Decimal
						"Lei Anistia ",;					//Titulo
						"Ley Amnistia",;					//Titulo SPA
						"Amnesty Law",;					//Titulo ENG
						"Lei de Anistia",;				//Descricao
						"Ley de Amnistia",;				//Descricao SPA
						"Amnesty Law",;					//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;								//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"S",;								//BROWSE
						"A",;								//VISUAL
						"R",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME	
						
		aAdd( aSX3, {	"T3H",;							//Arquivo
						"06",;								//Ordem
						"T3H_NRPROC",;					//Campo
						"C",;								//Tipo
						220,;								//Tamanho
						0,;									//Decimal
						"Nr. Process.",;					//Titulo
						"Nº Proceso",;					//Titulo SPA
						"Process No.",;					//Titulo ENG
						"Nr. Processo Judicial",;		//Descricao
						"Nº Proceso judicial",;			//Descricao SPA
						"Legal Process Number",;			//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'if(!INCLUI .and. !Empty(T3H->T3H_IDPROC),Posicione("C1G",8,xFilial("C1G")+T3H_IDPROC+' + "'1'" + ',"RTRIM(C1G_TPPROC)+' + "'-'" + '+C1G_NUMPRO"),"")',;	//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"V",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME				
   	
		aAdd( aSX3, {	"T05",;							//Arquivo
						"05",;								//Ordem
						"T05_DCODRU",;					//Campo
						"C",;								//Tipo
						220,;								//Tamanho
						0,;									//Decimal
						"Desc Cod Rub",;					//Titulo
						"Desc Cod Con",;					//Titulo SPA
						"Pay Code Des",;					//Titulo ENG
						"Descricao Codigo Rubrica",;	//Descricao
						"Descrip Cod. Concepto",;		//Descricao SPA
						"Payroll Item Code Descrip",;	//Descricao ENG
						"@!",;								//Picture
						"",;								//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'IF(!INCLUI.AND.!EMPTY(T05->T05_CODRUB),Posicione("C8R",1,xFilial("C8R")+T05_CODRUB,"RTRIM(C8R_CODRUB)+' + "'-'" + '+C8R_DESRUB"),"")' ,;	//RELACAO
						"",;								//F3
						1,;									//NIVEL
						"„€",;								//RESERV
						"",;								//CHECK
						"",;								//TRIGGER
						"",;								//PROPRI
						"N",;								//BROWSE
						"V",;								//VISUAL
						"V",;								//CONTEXT
						"",;								//OBRIGAT
						"",;								//VLDUSER
						"",;								//CBOX
						"",;								//CBOX SPA
						"",;								//CBOX ENG
						"",;								//PICTVAR
						"",;								//WHEN
						"",;								//INIBRW
						"",;								//SXG
						"",;								//FOLDER
						"S" } )							//PYME		

		Case "TAF1180/0072" $ cUpdate
			
				aAdd( aSX3, {	"CUP",;																//Arquivo
							"38",;																	//Ordem
							"CUP_DALVJU",;															//Campo
							"C",;																	//Tipo
							220,;																	//Tamanho
							0,;																		//Decimal
							"Des Proc Jud",;														//Titulo
							"Des Proc Jud",;														//Titulo SPA
							"Des Proc Jud",;														//Titulo ENG
							"Descr. Processo Judicial",;											//Descricao
							"Descr. Processo Judicial",;											//Descricao SPA
							"Descr. Processo Judicial",;											//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;														//USADO
							'Iif(!INCLUI,Posicione("C1G",3,xFilial("C1G")+CUP->CUP_ALVJUD,"C1G_TPPROC+' + "' - '" + '+Alltrim(C1G_NUMPRO)"),"")',;																	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"S" } )																	//PYME
							
				aAdd( aSX3, {	"CUP",;																//Arquivo
							"16",;																	//Ordem
							"CUP_DCODFU",;															//Campo
							"C",;																	//Tipo
							220,;																	//Tamanho
							0,;																		//Decimal
							"Descr Funcao",;														//Titulo
							"Descr Funcao",;														//Titulo SPA
							"Descr Funcao",;														//Titulo ENG
							"Descricao da Funcao",;													//Descricao
							"Descricao da Funcao",;													//Descricao SPA
							"Descricao da Funcao",;													//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;														//USADO
							'Iif(!INCLUI,Posicione("C8X",1,xFilial("C8X")+CUP->CUP_CODFUN,"Alltrim(C8X_CODIGO)+' + "' - '" + '+C8X_DESCRI"),"")',;																	//RELACAO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"S" } )																	//PYME
							
				aAdd( aSX3, {	"CUP",;																//Arquivo
							"18",;																	//Ordem
							"CUP_DCODCG",;															//Campo
							"C",;																	//Tipo
							220,;																	//Tamanho
							0,;																		//Decimal
							"Descr. Cargo",;														//Titulo
							"Descr. Cargo",;														//Titulo SPA
							"Descr. Cargo",;														//Titulo ENG
							"Descricao do Cargo",;													//Descricao
							"Descricao do Cargo",;													//Descricao SPA
							"Descricao do Cargo",;													//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;														//USADO																//RELACAO
							'Iif(!INCLUI,Posicione("C8V",1,xFilial("C8V")+CUP->CUP_CODCGO,"ALLTRIM(C8V_CODIGO)+' + "' - '" + '+C8V_DESCRI"),"")',;
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"S" } )																	//PYME
							
				aAdd( aSX3, {	"T1V",;																//Arquivo
							"45",;																	//Ordem
							"T1V_DALVJU",;															//Campo
							"C",;																	//Tipo
							220,;																	//Tamanho
							0,;																		//Decimal
							"Des Proc Jud",;														//Titulo
							"Des Proc Jud",;														//Titulo SPA
							"Des Proc Jud",;														//Titulo ENG
							"Descr. Processo Judicial",;											//Descricao
							"Descr. Processo Judicial",;											//Descricao SPA
							"Descr. Processo Judicial",;											//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;														//USADO											
							'Iif(!INCLUI,Posicione("C1G",3,xFilial("C1G")+T1V->T1V_ALVJUD,"C1G_TPPROC+' + "' - '"+ '+Alltrim(C1G_NUMPRO)"),"")',;
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"S" } )																	//PYME
							
				aAdd( aSX3, {	"T1V",;																//Arquivo
							"06",;																	//Ordem
							"T1V_NOME",;															//Campo
							"C",;																	//Tipo
							70,;																	//Tamanho
							0,;																		//Decimal
							"Nome",;				        										//Titulo
							"Nome",;		        												//Titulo SPA
							"Nome",;        														//Titulo ENG
							"Nome do Funcionario",;													//Descricao
							"Nome do Funcionario",;	        										//Descricao SPA
							"Nome do Funcionario",;			        								//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;														//USADO											
							"xFunRelac(88)",;														//RELAÇÃO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"S" } )																	//PYME
							
					aAdd( aSX3, {	"T1V",;															//Arquivo
							"16",;																	//Ordem
							"T1V_DCODCG",;															//Campo
							"C",;																	//Tipo
							220,;																	//Tamanho
							0,;																		//Decimal
							"Descr. Cargo",;														//Titulo
							"Descr. Cargo",;														//Titulo SPA
							"Descr. Cargo",;														//Titulo ENG
							"Descricao do Cargo",;													//Descricao
							"Descricao do Cargo",;													//Descricao SPA
							"Descricao do Cargo",;													//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;														//USADO										
							'Iif(!INCLUI,Posicione("C8V",1,xFilial("C8V")+T1V->T1V_CODCGO,"ALLTRIM(C8V_CODIGO)+' + "' - '" + '+C8V_DESCRI"),"")',; //RELAÇÃO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"S" } )																	//PYME
   			
   			aAdd( aSX3, {	"T1V",;																	//Arquivo
							"18",;																	//Ordem
							"T1V_DCODFU",;															//Campo
							"C",;																	//Tipo
							220,;																	//Tamanho
							0,;																		//Decimal
							"Descr Funcao",;														//Titulo
							"Descr Funcao",;														//Titulo SPA
							"Descr Funcao",;														//Titulo ENG
							"Descricao da Funcao",;													//Descricao
							"Descricao da Funcao",;													//Descricao SPA
							"Descricao da Funcao",;													//Descricao ENG
							"@!",;																	//Picture
							"",;																	//VALID
							"€€€€€€€€€€€€€€ ",;														//USADO										
							'Iif(!INCLUI,Posicione("C8X",1,xFilial("C8X")+T1V->T1V_CODFUN,"Alltrim(C8X_CODIGO)+' + "' - '" + '+C8X_DESCRI"),"")',; //RELAÇÃO
							"",;																	//F3
							1,;																		//NIVEL
							"„€",;																	//RESERV
							"",;																	//CHECK
							"",;																	//TRIGGER
							"",;																	//PROPRI
							"N",;																	//BROWSE
							"V",;																	//VISUAL
							"V",;																	//CONTEXT
							"",;																	//OBRIGAT
							"",;																	//VLDUSER
							"",;																	//CBOX
							"",;																	//CBOX SPA
							"",;																	//CBOX ENG
							"",;																	//PICTVAR
							"",;																	//WHEN
							"",;																	//INIBRW
							"",;																	//SXG
							"",;																	//FOLDER
							"S" } )

	Case "TAF1180/0073" $ cUpdate

		//Lalur - Parte B

		aAdd( aSX3, {	"C0R",;																//Arquivo
						"06",;																//Ordem
						"C0R_CODDA",;														//Campo
						"C",;																//Tipo
						1,;																	//Tamanho
						0,;																	//Decimal
						"Modelo DA",;														//Titulo
						"Modelo DA",;														//Titulo SPA
						"DA Model",;														//Titulo ENG
						"Modelo Doc Arrecadacao",;											//Descricao
						"Modelo Doc Recaudacion",;											//Descricao SPA
						"Collection Doc Model",;											//Descricao ENG
						"@!",;																//Picture
						'Pertence("012") .and. xFunVld() .and. xFunNWFunc("A027LogAlt")',;	//VALID
						"€€€€€€€€€€€€€€ ",;													//USADO
						"TAF027Init()",;													//RELACAO
						"",;																//F3
						1,;																	//NIVEL
						"…€",;																//RESERV
						"",;																//CHECK
						"",;																//TRIGGER
						"",;																//PROPRI
						"S",;																//BROWSE
						"V",;																//VISUAL
						"R",;																//CONTEXT
						"",;																//OBRIGAT
						"",;																//VLDUSER
						"0=DA Estadual;1=GNRE;2=DARF",;										//CBOX
						"0=DA Estadual;1=GNRE;2=DARF",;										//CBOX SPA
						"0=DA State;1=GNRE;2=DARF",;										//CBOX ENG
						"",;																//PICTVAR
						"",;																//WHEN
						"",;																//INIBRW
						"",;																//SXG
						"",;																//FOLDER
						"S" } )																//PYME

		aAdd( aSX3, {	"C0R",;				//Arquivo
						"18",;				//Ordem
						"C0R_DCODRE",;		//Campo
						"C",;				//Tipo
						220,;				//Tamanho
						0,;					//Decimal
						"Des.Receita",;		//Titulo
						"Des.Ingreso",;		//Titulo SPA
						"Income Des.",;		//Titulo ENG
						"Desc. Receita",;	//Descricao
						"Desc. Ingreso",;	//Descricao SPA
						"Income Desc.",;	//Descricao ENG
						"@!",;				//Picture
						"",;				//VALID
						"€€€€€€€€€€€€€€ ",;	//USADO
						"TAF027Init()",;	//RELACAO
						"",;				//F3
						1,;					//NIVEL
						"„€",;				//RESERV
						"",;				//CHECK
						"",;				//TRIGGER
						"",;				//PROPRI
						"N",;				//BROWSE
						"V",;				//VISUAL
						"V",;				//CONTEXT
						"",;				//OBRIGAT
						"",;				//VLDUSER
						"",;				//CBOX
						"",;				//CBOX SPA
						"",;				//CBOX ENG
						"",;				//PICTVAR
						"",;				//WHEN
						"",;				//INIBRW
						"",;				//SXG
						"",;				//FOLDER
						"S" } )				//PYME
						
		Case "TAF1180/0074" $ cUpdate

		//Atualizações eSocial 2.2.02 vindas da P12
		aAdd( aSX3, {	"T0Q",;							//Arquivo
						"05",;							//Ordem
						"T0Q_DCODAM",;					//Campo
						"C",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Desc.Cod.Amb",;				//Titulo
						"Desc.Cod.Amb",;				//Titulo SPA
						"Env Cd Desc",;					//Titulo ENG
						"Desc. Cod. Amb. Trabalho",;	//Descricao
						"Desc. Cod. Amb. Trabajo",;		//Descricao SPA
						"Work Environ. Code Descri",;	//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"XFUNRelac()",;					//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"…€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"V",;							//VISUAL
						"V",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )							//PYME

		aAdd( aSX3, {	"C9L",;							//Arquivo
						"09",;							//Ordem
						"C9L_DCODCA",;					//Campo
						"C",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Des.Categ.Tr",;				//Titulo
						"Des.Categ.Tr",;				//Titulo SPA
						"Work Cat Des",;				//Titulo ENG
						"Des. Categ. Trabalhador",;		//Descricao
						"Des.Categ. Trabajador",;		//Descricao SPA
						"Worker Categ Description",;	//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"XFUNRelac(87,'C9L_TRABAL')",;	//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"V",;							//VISUAL
						"V",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )							//PYME
			
		aAdd( aSX3, {	"C9L",;							//Arquivo
						"07",;							//Ordem
						"C9L_DTRABA",;					//Campo
						"C",;							//Tipo
						30,;							//Tamanho
						0,;								//Decimal
						"Matric. Trab",;				//Titulo
						"Matric. Trab",;				//Titulo SPA
						"Empl Regstr",;					//Titulo ENG
						"Matricula Trabalhador",;		//Descricao
						"Matricula Trabajador",;		//Descricao SPA
						"Employee Registration",;		//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"XFUNRelac(82)",;				//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"V",;							//VISUAL
						"V",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )							//PYME
						
		aAdd( aSX3, {	"T09",;							//Arquivo
						"05",;							//Ordem
						"T09_DFATRI",;					//Campo
						"C",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Des Fat Ris",;					//Titulo
						"Des Fact Rie",;				//Titulo SPA
						"Risk Fac Des",;				//Titulo ENG
						"Descricao Fator de Risco",;	//Descricao
						"Descripcion Factor Riesgo",;	//Descricao SPA
						"Risk Factor Description",;	    //Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						'Iif(!INCLUI .and. !Empty(T09->T09_FATRIS),Posicione("T3E",1,xFilial("T3E")+T09->T09_FATRIS,' + '"T3E_CODIGO+' + "' – '" + '+T3E_DESCRI"),"")',;  //RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"V",;							//VISUAL
						"V",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )							//PYME
								
		aAdd( aSX3, {	"C1G",;							//Arquivo
						"16",;							//Ordem
						"C1G_TPPROC",;					//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Tp. Processo",;				//Titulo
						"Tp. Proceso",;					//Titulo SPA
						"Lawsuit Type",;				//Titulo ENG
						"Tipo do Processo",;			//Descricao
						"Tipo processo",;				//Descricao SPA
						"Lawsuit Type",;	   			//Descricao ENG
						"@!",;							//Picture
						"Pertence(' 12')",;				//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",; 						    //RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"1=Judicial;2=Administrativo",;	//CBOX
						"1=Judicial;2=Administrativo",;	//CBOX SPA
						"1=Legall;2=Administrative",;	//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"1",;							//FOLDER
						"S" } )							//PYME				
		
		aAdd( aSX3, {	"C0R",;							//Arquivo
						"06",;							//Ordem
						"C0R_CODDA",;					//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Modelo DA",;					//Titulo
						"Modelo DA",;					//Titulo SPA
						"DA Model",;					//Titulo ENG
						"Modelo Doc Arrecadacao",;		//Descricao
						"Modelo Doc Recaudacion",;		//Descricao SPA
						"Collection Doc Model",;	    //Descricao ENG
						"@!",;							//Picture
						"Pertence('01').And.XFUNVld().And.XFUNNWFunc('A027LogAlt')",;	//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"",;  							//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"S",;							//BROWSE
						"V",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"0=DA Estadual;1=GNRE;",;		//CBOX
						"0=DA Estadual;1=GNRE;",;		//CBOX SPA
						"0=State DA;2=GNRE",;			//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )							//PYME
		
		aAdd( aSX3, {	"C0R",;							//Arquivo
						"18",;							//Ordem
						"C0R_DCODRE",;					//Campo
						"C",;							//Tipo
						220,;							//Tamanho
						0,;								//Decimal
						"Des.Receita",;					//Titulo
						"Des.Ingreso",;					//Titulo SPA
						"Income Des.",;					//Titulo ENG
						"Desc. Receita",;				//Descricao
						"Desc. Ingreso",;				//Descricao SPA
						"Income Desc.",;	    		//Descricao ENG
						"@!",;							//Picture
						"",;							//VALID
						"€€€€€€€€€€€€€€ ",;				//USADO
						"TAF027Init()",;  				//RELACAO
						"",;							//F3
						1,;								//NIVEL
						"„€",;							//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"V",;							//VISUAL
						"V",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;							//CBOX SPA
						"",;							//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S" } )						//PYME
											
		aAdd( aSX3, {	"C9M",;										//Arquivo
						"09",;											//Ordem
						"C9M_DCODRU",;								//Campo
						"C",;											//Tipo
						220,;										  	//Tamanho
						0,;												//Decimal
						"Des Rubrica",;				   				//Titulo
						"Des.Rubrica",;								//Titulo SPA
						"Rubric Des",;								//Titulo ENG
						"Des Rubrica",;			 					//Descricao
						"Des Rubrica",;								//Descricao SPA
					    "Rubric Des",;								//Descricao ENG
						"@!",;											//Picture
						"",;											//VALID
						"€€€€€€€€€€€€€€ ",;							//USADO
						"XFUNRelac(89)",;								//RELACAO
						"",;											//F3
						1,;												//NIVEL
						"„€",;											//RESERV
						"",;											//CHECK
						"",;											//TRIGGER
						"",;											//PROPRI
						"N",;											//BROWSE
						"V",;											//VISUAL
						"V",;											//CONTEXT
						"",;											//OBRIGAT
						"",;											//VLDUSER
						"",;											//CBOX
						"",;											//CBOX SPA
						"",;											//CBOX ENG
						"",;											//PICTVAR
						"",;											//WHEN
						"",;											//INIBRW
						"",;											//SXG
						"",;											//FOLDER
						"" } )
																
		aAdd( aSX3, {	"C2J",;														//Arquivo
						"02",;															//Ordem
						"C2J_ID",;														//Campo
						"C",;															//Tipo
						36,;															//Tamanho
						0,;																//Decimal
						"ID",;															//Titulo
						"ID",;															//Titulo SPA
						"ID",;															//Titulo ENG
						"Identificador do Registro",;								//Descricao
						"Identificador Registro",;									//Descricao SPA
						"Register Identifier",;										//Descricao ENG
						"@!",;															//Picture
						"",;															//VALID
						"€€€€€€€€€€€€€€",;											//USADO
						"TAFGeraID()",;												//RELACAO
						"",;															//F3
						1,;																//NIVEL
						"„€",;															//RESERV
						"",;															//CHECK
						"",;															//TRIGGER
						"",;															//PROPRI
						"S",;															//BROWSE
						"A",;															//VISUAL
						"R",;															//CONTEXT
						"",;															//OBRIGAT
						"",;															//VLDUSER
						"",;															//CBOX
						"",;															//CBOX SPA
						"",;															//CBOX ENG
						"",;															//PICTVAR
						"",;															//WHEN
						"",;															//INIBRW
						"",;															//SXG
						"",;															//FOLDER
						"S" } )														//PYME
		
		Case "TAF1180/0075" $ cUpdate
			aAdd( aSX3, {	"C0Q",;									//Arquivo
								"03",;									//Ordem
								"C0Q_CODIGO",;						//Campo
								"C",;									//Tipo
								8,;										//Tamanho
								0,;										//Decimal
								"Código",;								//Titulo
								"Codigo",;								//Titulo SPA
								"Code",;								//Titulo ENG
								"Código",;								//Descricao
								"Codigo",;								//Descricao SPA
								"Code",;								//Descricao ENG
								"@!",;									//Picture
								"",;									//VALID
								"€€€€€€€€€€€€€€ ",;					//USADO
								'IF(INCLUI,FWFLDGET("C0Q_ID"),C0Q->C0Q_CODIGO)',;									//RELACAO
								"",;									//F3
								1,;										//NIVEL
								"…€",;									//RESERV
								"",;									//CHECK
								"",;									//TRIGGER
								"",;									//PROPRI
								"S",;									//BROWSE
								"A",;									//VISUAL
								"R",;									//CONTEXT
								"",;									//OBRIGAT
								"",;									//VLDUSER
								"",;									//CBOX
								"",;									//CBOX SPA
								"",;									//CBOX ENG
								"",;									//PICTVAR
								"",;									//WHEN
								"",;									//INIBRW
								"",;									//SXG
								"",;									//FOLDER
								"S" } )								//PYME
								
		
		Case "TAF1180/0076" $ cUpdate
			aAdd( aSX3, {	"CUO",;									//Arquivo
								"03",;									//Ordem
								"CUO_VERSAO",;						//Campo
								"C",;									//Tipo
								14,;										//Tamanho
								0,;										//Decimal
								"ID. Ver. Reg",;						//Titulo
								"ID. Ver. Reg",;						//Titulo SPA
								"Reg Ver ID",;							//Titulo ENG
								"Id da versao do registro ",;			//Descricao
								"Id de version del registr",;			//Descricao SPA
								"ID version register",;					//Descricao ENG
								"@!",;									//Picture
								"",;									//VALID
								"€€€€€€€€€€€€€€",;						//USADO
								"",;									//RELACAO
								"",;									//F3
								1,;										//NIVEL
								"„€",;									//RESERV
								"",;									//CHECK
								"",;									//TRIGGER
								"",;									//PROPRI
								"N",;									//BROWSE
								"A",;									//VISUAL
								"R",;									//CONTEXT
								"",;									//OBRIGAT
								"",;									//VLDUSER
								"",;									//CBOX
								"",;									//CBOX SPA
								"",;									//CBOX ENG
								"",;									//PICTVAR
								"",;									//WHEN
								"",;									//INIBRW
								"078",;									//SXG
								"",;									//FOLDER
								"S" } )									//PYME

		Case  "TAF1180/0077" $ cUpdate	
			aAdd( aSX3, {	"T03",;										//Arquivo
								"07",;									//Ordem
								"T03_DNRPRO",;							//Campo
								"C",;									//Tipo
								20,;									//Tamanho
								0,;										//Decimal
								"Num. Proc",;							//Titulo
								"Num. Proceso",;						//Titulo SPA
								"Proc Num",;							//Titulo ENG
								"Numero do Processo",;					//Descricao
								"Numero del proceso",;					//Descricao SPA
								"Process Number",;						//Descricao ENG
								"@!",;									//Picture
								"",;									//VALID
								"€€€€€€€€€€€€€€",;						//USADO
								'Iif(!INCLUI .and. !Empty(T03->T03_IDPROC),Posicione("C1G",8,xFilial("C1G")+T03->T03_IDPROC,"C1G_NUMPRO"),"")',;//RELACAO
								"",;									//F3
								1,;										//NIVEL
								"„€",;									//RESERV
								"",;									//CHECK
								"",;									//TRIGGER
								"",;									//PROPRI
								"N",;									//BROWSE
								"V",;									//VISUAL
								"V",;									//CONTEXT
								"",;									//OBRIGAT
								"",;									//VLDUSER
								"",;									//CBOX
								"",;									//CBOX SPA
								"",;									//CBOX ENG
								"",;									//PICTVAR
								"",;									//WHEN
								"",;									//INIBRW
								"",;									//SXG
								"",;									//FOLDER
								"S" } )									//PYME

			aAdd( aSX3, {	"T5N",;										//Arquivo
								"04",;									//Ordem
								"T5N_IDPROC",;							//Campo
								"C",;									//Tipo
								6,;										//Tamanho
								0,;										//Decimal
								"ID Processo",;							//Titulo
								"ID Proceso",;							//Titulo SPA
								"Process ID",;							//Titulo ENG
								"ID Processo",;							//Descricao
								"ID Proceso",;							//Descricao SPA
								"Process ID",;							//Descricao ENG
								"@!",;									//Picture
								'XFUNVldCmp("C1G",3)',;					//VALID
								"€€€€€€€€€€€€€€",;						//USADO
								'',;									//RELACAO
								"C1G",;									//F3
								1,;										//NIVEL
								"…€",;									//RESERV
								"",;									//CHECK
								"S",;									//TRIGGER
								"",;									//PROPRI
								"S",;									//BROWSE
								"A",;									//VISUAL
								"R",;									//CONTEXT
								"",;									//OBRIGAT
								"",;									//VLDUSER
								"",;									//CBOX
								"",;									//CBOX SPA
								"",;									//CBOX ENG
								"",;									//PICTVAR
								"",;									//WHEN
								"",;									//INIBRW
								"",;									//SXG
								"",;									//FOLDER
								"S" } )									//PYME
		
			aAdd( aSX3, {'CH5',;			//Arquivo
							'05',;		    //Ordem
							'CH5_CTAREF',;			//Campo
							'C',;			//Tipo
							19,;		//Tamanho
							0,;	    //Decimal
							'Conta Ref.',;			//Titulo
							'Cuenta Ref.',;			//Titulo SPA
							'Ref. Account',;			//Titulo ENG
							'Conta Referencial',;			//Descricao
							'Cuenta de referencia',;			//Descricao SPA
							'Referential Account',;			//Descricao ENG
							'@!',;			//Picture
							'xFunVldCmp("CHA",2,xTafBldKey())',;			//VALID
							'€€€€€€€€€€€€€€ ',;			//USADO
							'TAFIniPad(CH5->CH5_IDCTAR)',;			//RELACAO
							'CHA',;			//F3
							1,;			//NIVEL
							'…€',;			//RESERV
							'',;			//CHECK
							'S',;			//TRIGGER
							'',;			//PROPRI
							'S',;			//BROWSE
							'A',;			//VISUAL
							'V',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME


			aAdd( aSX3, {'CH5',;			//Arquivo
							'06',;		    //Ordem
							'CH5_DCTARE',;			//Campo
							'C',;			//Tipo
							220,;		//Tamanho
							0,;	    //Decimal
							'Desc Cta Ref',;			//Titulo
							'Desc Cta Ref',;			//Titulo SPA
							'Ref Acct Des',;			//Titulo ENG
							'Descr Cta Referencial',;			//Descricao
							'Descr. Cta. de referencia',;			//Descricao SPA
							'Referential Account Descr',;			//Descricao ENG
							'@!',;			//Picture
							'',;			//VALID
							'€€€€€€€€€€€€€€ ',;			//USADO
							'Iif(!INCLUI .and. !Empty(CH5->CH5_IDCTAR),Posicione("CHA",1,xFilial("CHA")+CH5->CH5_IDCTAR,"CHA_DESCRI"),"")',;			//RELACAO
							'',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'V',;			//VISUAL
							'V',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME

			aAdd( aSX3, {'CM6',;			//Arquivo
							'11',;		    //Ordem
							'CM6_CODCID',;			//Campo
							'C',;			//Tipo
							6,;		//Tamanho
							0,;	    //Decimal
							'Id.CID',;			//Titulo
							'Id.CID',;			//Titulo SPA
							'CID Id.',;			//Titulo ENG
							'Id.CID',;			//Descricao
							'Id.CID',;			//Descricao SPA
							'CID Id.',;			//Descricao ENG
							'',;			//Picture
							'XFUNVldCmp("CMM",,,,2,)',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'',;			//RELACAO
							'CMM',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'S',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'A',;			//VISUAL
							'R',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME

			aAdd( aSX3, {'CM6',;			//Arquivo
							'11',;		    //Ordem
							'CM6_CODCID',;			//Campo
							'C',;			//Tipo
							6,;		//Tamanho
							0,;	    //Decimal
							'Id.CID',;			//Titulo
							'Id.CID',;			//Titulo SPA
							'CID Id.',;			//Titulo ENG
							'Id.CID',;			//Descricao
							'Id.CID',;			//Descricao SPA
							'CID Id.',;			//Descricao ENG
							'',;			//Picture
							'XFUNVldCmp("CMM",,,,2,)',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'',;			//RELACAO
							'CMM',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'S',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'A',;			//VISUAL
							'R',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME

			aAdd( aSX3, {'CM6',;			//Arquivo
							'12',;		    //Ordem
							'CM6_DCODCI',;			//Campo
							'C',;			//Tipo
							220,;		//Tamanho
							0,;	    //Decimal
							'Des.CID',;			//Titulo
							'Des.CID',;			//Titulo SPA
							'CID Des.',;			//Titulo ENG
							'Des.CID',;			//Descricao
							'Des.CID',;			//Descricao SPA
							'CID Des.',;			//Descricao ENG
							'@!',;			//Picture
							'',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'IF(!INCLUI.AND.!EMPTY(CM6->CM6_CODCID),Posicione( "CMM", 1, xFilial("CMM")+CM6->CM6_CODCID, "CMM_DESCRI" ),"")',;			//RELACAO
							'',;			//F3
							1,;			//NIVEL
							'„€',;			//RESErV
							'',;			//CHECK
							'',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'V',;			//VISUAL
							'V',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME

			aAdd( aSX3, {'CM6',;			//Arquivo
							'13',;		    //Ordem
							'CM6_DIASAF',;			//Campo
							'C',;			//Tipo
							3,;		//Tamanho
							0,;	    //Decimal
							'Qtde.Dias Af',;			//Titulo
							'Cant dias Li',;			//Titulo SPA
							'Abs.Num.Days',;			//Titulo ENG
							'Qtde.Dias Afast.',;			//Descricao
							'Cant Dias Lic',;			//Descricao SPA
							'Absense Number Days',;			//Descricao ENG
							'999',;			//Picture
							'',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'',;			//RELACAO
							'',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'A',;			//VISUAL
							'R',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME




			aAdd( aSX3, {'CM6',;			//Arquivo
							'14',;		    //Ordem
							'CM6_IDPROF',;			//Campo
							'C',;			//Tipo
							6,;		//Tamanho
							0,;	    //Decimal
							'Id. Profissi',;			//Titulo
							'Id. Profes.',;			//Titulo SPA
							'Profes. ID',;			//Titulo ENG
							'Id. Profissional Saúde',;			//Descricao
							'Id. Profesional Salud',;			//Descricao SPA
							'Health Professional Id.',;			//Descricao ENG
							'@!',;			//Picture
							'XFUNVldCmp("CM7",1)',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'',;			//RELACAO
							'CM7',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'S',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'A',;			//VISUAL
							'R',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME




			aAdd( aSX3, {'CM6',;			//Arquivo
							'15',;		    //Ordem
							'CM6_DIDPRO',;			//Campo
							'C',;			//Tipo
							220,;		//Tamanho
							0,;	    //Decimal
							'Des.Prof.',;			//Titulo
							'Des.Prof.',;			//Titulo SPA
							'Prof. Des',;			//Titulo ENG
							'Des. Profissional',;			//Descricao
							'Des. Profesional',;			//Descricao SPA
							'Professional Des.',;			//Descricao ENG
							'@!',;			//Picture
							'',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'IF(!INCLUI.AND.!EMPTY(CM6->CM6_IDPROF),Posicione("CM7",1,xFilial("CM7")+CM6->CM6_IDPROF,"CM7_NOME"),"")',;			//RELACAO
							'',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'V',;			//VISUAL
							'V',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME

			aAdd( aSX3, {'CM6',;			//Arquivo
							'21',;		    //Ordem
							'CM6_STATUS',;			//Campo
							'C',;			//Tipo
							1,;		//Tamanho
							0,;	    //Decimal
							'Status Reg.',;			//Titulo
							'Estatus Rg.',;			//Titulo SPA
							'Reg. Status',;			//Titulo ENG
							'Status do registro',;			//Descricao
							'Estatus de registro',;			//Descricao SPA
							'Register Status',;			//Descricao ENG
							'@!',;			//Picture
							'Pertence(" 012349")',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'',;			//RELACAO
							'',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'A',;			//VISUAL
							'R',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'0=Reg.Válido;1=Reg.Inválido;2=Reg.Transmitido;3=Reg.Transmitido com inconsistência;4=Reg.Transmitido válido;9=Em Processamento',;			//CBOX
							'0=Reg.Valido;1=Reg.Invalido;2=Reg.Transmitido;3=Reg.Transmitido con inconsistencia;4=Reg.Transmitido valido;9=En Marcha',;			//CBOX SPA
							'0=Valid Reg;1=Invalid Reg;2=Issued Reg;3=Reg.Issued with Inconsistencies;4=Reg.Trasmitted Valid;9=In Processing',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'079',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME



			aAdd( aSX3, {'CM6',;			//Arquivo
							'31',;		    //Ordem
							'CM6_FMOTAF',;			//Campo
							'C',;			//Tipo
							6,;		//Tamanho
							0,;	    //Decimal
							'Mot Fim Afas',;			//Titulo
							'Mot Fin Lic.',;			//Titulo SPA
							'Leav End Res',;			//Titulo ENG
							'Motivo Fim Afastamen',;			//Descricao
							'Motivo Fin. Licencia',;			//Descricao SPA
							'Leave End Reason',;			//Descricao ENG
							'@!',;			//Picture
							'XFUNVldCmp("C8N",,,,2,)',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'',;			//RELACAO
							'C8N',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'S',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'A',;			//VISUAL
							'R',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME


			aAdd( aSX3, {'CM6',;			//Arquivo
							'32',;		    //Ordem
							'CM6_DFMOTA',;			//Campo
							'C',;			//Tipo
							200,;		//Tamanho
							0,;	    //Decimal
							'Des Fim Afas',;			//Titulo
							'Des Fin. Lic',;			//Titulo SPA
							'Leav End Des',;			//Titulo ENG
							'Desc Fim Motiv Afast',;			//Descricao
							'Desc Fin. Motiv. Licenc.',;			//Descricao SPA
							'Leave Reason End Descript',;			//Descricao ENG
							'@!',;			//Picture
							'',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'IF(!INCLUI.AND.!EMPTY(CM6->CM6_FMOTAF),Posicione( "C8N", 1, xFilial("C8N")+CM6->CM6_FMOTAF, "C8N_DESCRI" ),"")',;			//RELACAO
							'',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'V',;			//VISUAL
							'V',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME

			aAdd( aSX3, {'CM6',;			//Arquivo
							'33',;		    //Ordem
							'CM6_OBSFIM',;			//Campo
							'M',;			//Tipo
							255,;		//Tamanho
							0,;	    //Decimal
							'Obs Fim Afas',;			//Titulo
							'Obs Fin Lic.',;			//Titulo SPA
							'Leav End Not',;			//Titulo ENG
							'Observação Fim Afastamen',;			//Descricao
							'Observación Fin. Licencia',;			//Descricao SPA
							'Leave End Note',;			//Descricao ENG
							'@!',;			//Picture
							'',;			//VALID
							'€€€€€€€€€€€€€€€',;			//USADO
							'',;			//RELACAO
							'',;			//F3
							1,;			//NIVEL
							'„€',;			//RESERV
							'',;			//CHECK
							'',;			//TRIGGER
							'',;			//PROPRI
							'N',;			//BROWSE
							'A',;			//VISUAL
							'R',;			//CONTEXT
							'',;			//OBRIGAT
							'',;			//VLDUSER
							'',;			//CBOX
							'',;			//CBOX SPA
							'',;			//CBOX ENG
							'',;			//PICTVAR
							'',;			//WHEN
							'',;			//INIBRW
							'',;			//SXG
							'',;			//FOLDER
							'S' } )		//PYME

			aAdd( aSX3, {'CM6',;			//Arquivo
						'34',;		    //Ordem
						'CM6_STAFIM',;			//Campo
						'C',;			//Tipo
						35,;		//Tamanho
						0,;	    //Decimal
						'Fim Afastam.',;			//Titulo
						'Final Licenc',;			//Titulo SPA
						'Leave End',;			//Titulo ENG
						'Fim Afastamento',;			//Descricao
						'Final licencia',;			//Descricao SPA
						'Leave End',;			//Descricao ENG
						'',;			//Picture
						'',;			//VALID
						'€€€€€€€€€€€€€€€',;			//USADO
						'XFunRelac(79)',;			//RELACAO
						'',;			//F3
						1,;			//NIVEL
						'„€',;			//RESERV
						'',;			//CHECK
						'',;			//TRIGGER
						'',;			//PROPRI
						'N',;			//BROWSE
						'V',;			//VISUAL
						'V',;			//CONTEXT
						'',;			//OBRIGAT
						'',;			//VLDUSER
						'',;			//CBOX
						'',;			//CBOX SPA
						'',;			//CBOX ENG
						'',;			//PICTVAR
						'',;			//WHEN
						'XFunRelac(79)',;			//INIBRW
						'',;			//SXG
						'',;			//FOLDER
						'S' } )		//PYME
						
		Case  "TAF1180/0079" $ cUpdate
			aAdd( aSX3, {	"CHD",;							//Arquivo
						"58",;									//Ordem
						"CHD_DCODSC",;						//Campo
						"C",;									//Tipo
						220,;									//Tamanho
						0,;										//Decimal
						"Desc. SCP",;							//Titulo
						"Desc. SCP",;							//Titulo SPA
						"Proc Num",;							//Titulo ENG
						"Descricao da SCP",;					//Descricao
						"Descripcion del SCP",;				//Descricao SPA
						"SCP Description",;					//Descricao ENG
						"@!",;									//Picture
						"",;									//VALID
						"€€€€€€€€€€€€€€",;					//USADO
						"TAF372Init()",;						//RELACAO
						"",;									//F3
						1,;										//NIVEL
						"„€",;									//RESERV
						"",;									//CHECK
						"",;									//TRIGGER
						"",;									//PROPRI
						"N",;									//BROWSE
						"V",;									//VISUAL
						"V",;									//CONTEXT
						"",;									//OBRIGAT
						"",;									//VLDUSER
						"",;									//CBOX
						"",;									//CBOX SPA
						"",;									//CBOX ENG
						"",;									//PICTVAR
						"",;									//WHEN
						"",;									//INIBRW
						"",;									//SXG
						"",;									//FOLDER
						"S" } )								//PYME
						
			aAdd( aSX3, {	"CHD",;							//Arquivo
						"10",;									//Ordem
						"CHD_CODSCP",;						//Campo
						"C",;									//Tipo
						14,;									//Tamanho
						0,;										//Decimal
						"Ident. SCP",;						//Titulo
						"Ident. SCP",;						//Titulo SPA
						"SCP Ident",;							//Titulo ENG
						"Identificacao da SCP",;				//Descricao
						"Identificacion de la SCP",;		//Descricao SPA
						"Identification of SCP",;			//Descricao ENG
						"@!",;									//Picture
						"",;									//VALID
						"€€€€€€€€€€€€€€",;					//USADO
						"TAF372Init()",;						//RELACAO
						"CUW",;								//F3
						1,;										//NIVEL
						"„€",;									//RESERV
						"",;									//CHECK
						"S",;									//TRIGGER
						"",;									//PROPRI
						"S",;									//BROWSE
						"A",;									//VISUAL
						"V",;									//CONTEXT
						"",;									//OBRIGAT
						"",;									//VLDUSER
						"",;									//CBOX
						"",;									//CBOX SPA
						"",;									//CBOX ENG
						"",;									//PICTVAR
						"",;									//WHEN
						"",;									//INIBRW
						"",;									//SXG
						"",;									//FOLDER
						"S" } )								//PYME

		EndCase

Return( aSX3 )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSX5
Retorna os dados para atualizacao do SX5 conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSX5		Array com dados para atualizacao do SX5
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSX5(cUpdate)
	Local aSX5 := {}
	
	//Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
	
	/*
	Do Case
		Case "TAF1180/XXX" $ cUpdate
			SX5->(dbSetOrder(1))
			If SX5->(!MsSeek(xFilial('SX5')+'78'))
				aadd(aSX5,{	'78',; //Tabela
								'01',; //Chave
								'000000001',; // Descricao
								'000000001',; // Espanhol
								'000000001'}) // Ingles
			EndIf
	EndCase
	*/
	
Return (aSX5)

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSX6
Retorna os dados para atualizacao do SX6 conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSX6		Array com dados para atualizacao do SX3
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSX6( cUpdate )

Local aSX6	:=	{}

Do Case

	Case "TAF1180/0017" $ cUpdate

		aAdd( aSX6, {	Space( Len( cFilAnt ) ),;										//--X6_FIL
						"MV_AUTCMT",;														//--X6_VAR
						"N",;																//--X6_TIPO
						"Parâmetro para definir quantidade de threads      ",;		//--X6_DESCRIC
						"",;																//--X6_DSCSPA
						"",;																//--X6_DSCENG
						"utilizadas na atualização das autocontidas.       ",;		//--X6_DESC1
						"",;																//--X6_DSCSPA1
						"",;																//--X6_DSCENG1
						"",;																//--X6_DESC2
						"",;																//--X6_DSCSPA2
						"",;																//--X6_DSCENG2
						"5",;																//--X6_CONTEUD
						"5",;																//--X6_CONTSPA
						"5",;																//--X6_CONTENG
						"S",;																//--X6_PROPRI
						"S",;																//--X6_PYME
						"",;																//--X6_VALID
						"",;																//--X6_INIT
						"",;																//--X6_DEFPOR
						"",;																//--X6_DEFSPA
						"" } )																//--X6_DEFENG

	Case "TAF1180/0048" $ cUpdate

		aAdd( aSX6, {	Space( Len( cFilAnt ) ),;												//--X6_FIL
						"MV_TAFCTOP",;															//--X6_VAR
						"L",;																		//--X6_TIPO
						"Indica se o usuário pode alterar os parâmetros de ",;				//--X6_DESCRIC
						"",;																		//--X6_DSCSPA
						"",;																		//--X6_DSCENG
						"integração do TAF na tela de processamento manual        ",;		//--X6_DESC1
						"",;																		//--X6_DSCSPA1
						"",;																		//--X6_DSCENG1
						"",;																		//--X6_DESC2
						"",;																		//--X6_DSCSPA2
						"",;																		//--X6_DSCENG2
						".F.",;																	//--X6_CONTEUD
						".F.",;																	//--X6_CONTSPA
						".F.",;																	//--X6_CONTENG
						"S",;																		//--X6_PROPRI
						"S",;																		//--X6_PYME
						"",;																		//--X6_VALID
						"",;																		//--X6_INIT
						"",;																		//--X6_DEFPOR
						"",;																		//--X6_DEFSPA
						"" } )																		//--X6_DEFENG

EndCase

Return( aSX6 )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSX7
Retorna os dados para atualizacao do SX7 conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSX7		Array com dados para atualizacao do SX7
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSX7(cUpdate)

Local aSX7	:=	{}

Do Case

	Case "TAF1180/0010" $ cUpdate

		dbSelectArea("SX7")
		SX7->(DbSetOrder(1))
		If SX7->(MsSeek("CM4_TRABAL" + "001"))
			aadd(aSX7,{"CM4_TRABAL",; 									//Campo
						"001",;											//Sequencia
						"C9V->(AllTrim(C9V_CPF)+' - '+C9V_NOME)",;	//Regra
						"CM4_DTRABA",;     								//Campo Dominio
						"X",;              								//Tipo
						"S",;  											//Posiciona?
						"C9V",;											//Alias
						1,;													//Ordem do Indice
						'xFilial("C9V")+M->CM4_TRABAL',;				//Chave
						"S",;												//Proprietario
						""})												//Condicao
		Endif

	Case "TAF1180/0018" $ cUpdate

		dbSelectArea("SX7")
		SX7->(DbSetOrder(1))
		If SX7->(MsSeek("CMC_TRABAL" + "001"))
			aadd(aSX7,{"CMC_TRABAL",; 									//Campo
						"001",;											//Sequencia
						"C9V->(AllTrim(C9V_CPF)+' - '+C9V_NOME)",;	//Regra
						"CMC_DTRABA",;     								//Campo Dominio
						"X",;              								//Tipo
						"S",;  											//Posiciona?
						"C9V",;											//Alias
						1,;													//Ordem do Indice
						'xFilial("C9V")+M->CMC_TRABAL',;				//Chave
						"S",;												//Proprietario
						""})												//Condicao
		Endif

	Case "TAF1180/0021" $ cUpdate

		aAdd( aSX7, {	"CFR_CODLAN",;															//Campo
						"001",;																	//Sequencia
						'Posicione("CH8",2,xFilial("CH8")+xTafBldKey(),"CH8_DESCRI")',;	//Regra
						"CFR_DCODLA",;															//Campo Dominio
						"P",;																		//Tipo
						"N",;																		//Posiciona?
						"",;																		//Alias
						0,;																			//Ordem do Indice
						"",;																		//Chave
						"S",;																		//Proprietario
						"" } )																		//Condicao

		aAdd( aSX7, {	"CFR_CODLAN",;													//Campo
						"002",;															//Sequencia
						'Posicione("CH8",2,xFilial("CH8")+xTafBldKey(),"CH8_ID")',;	//Regra
						"CFR_IDCODL",;													//Campo Dominio
						"P",;																//Tipo
						"N",;																//Posiciona?
						"",;																//Alias
						0,;																	//Ordem do Indice
						"",;																//Chave
						"S",;																//Proprietario
						"" } )																//Condicao

		aAdd( aSX7, {	"CFR_REGECF",;	//Campo
						"001",;			//Sequencia
						"",;				//Regra
						"CFR_CODLAN",;	//Campo Dominio
						"P",;				//Tipo
						"N",;				//Posiciona?
						"",;				//Alias
						0,;					//Ordem do Indice
						"",;				//Chave
						"S",;				//Proprietario
						"" } )				//Condicao

		aAdd( aSX7, {	"CFR_REGECF",;	//Campo
						"002",;			//Sequencia
						"",;				//Regra
						"CFR_DCODLA",;	//Campo Dominio
						"P",;				//Tipo
						"N",;				//Posiciona?
						"",;				//Alias
						0,;					//Ordem do Indice
						"",;				//Chave
						"S",;				//Proprietario
						"" } )				//Condicao

		aAdd( aSX7, {	"CFR_REGECF",;	//Campo
						"003",;			//Sequencia
						"",;				//Regra
						"CFR_IDCODL",;	//Campo Dominio
						"P",;				//Tipo
						"N",;				//Posiciona?
						"",;				//Alias
						0,;					//Ordem do Indice
						"",;				//Chave
						"S",;				//Proprietario
						"" } )				//Condicao

		DBSelectArea( "SX7" )
		SX7->( DBSetOrder( 1 ) )
		If SX7->( MsSeek( "CFR_CODCTA" + "001" ) )

			If RecLock( "SX7", .F. )
				SX7->( DBDelete() )
				SX7->( MsUnlock() )
			EndIf

		EndIf

	Case "TAF1180/0034" $ cUpdate

		aAdd( aSX7, {	"T28_CODTRB",;						//Campo
						"001",;								//Sequencia
						"T26->T26_DESCRI",;					//Regra
						"T28_DCODTR",;						//Campo Dominio
						"X",;									//Tipo
						"S",;									//Posiciona?
						"T26",;								//Alias
						2,;										//Ordem do Indice
						'xFilial("T26")+M->T28_CODTRB',;	//Chave
						"S",;									//Proprietario
						"" } )									//Condicao

		aAdd( aSX7, {	"T28_CODTRB",;						//Campo
						"002",;								//Sequencia
						"T26->T26_ID",;						//Regra
						"T28_IDCODT",;						//Campo Dominio
						"X",;									//Tipo
						"S",;									//Posiciona?
						"T26",;								//Alias
						2,;										//Ordem do Indice
						'xFilial("T26")+M->T28_CODTRB',;	//Chave
						"S",;									//Proprietario
						"" } )									//Condicao

	Case "TAF1180/0038" $ cUpdate
		
		DBSelectArea( "SX7" )
		SX7->( DBSetOrder( 1 ) )
		If SX7->( MsSeek( Padr("C99_FPAS",LEN(SX7->X7_CAMPO)) + Padr("002",LEN(SX7->X7_SEQUENC)) ) )

			If RecLock( "SX7", .F. )
				SX7->( DBDelete() )
				SX7->( MsUnlock() )
			EndIf

		EndIf
		
	Case "TAF1180/0067" $ cUpdate
			
		aadd(aSX7,{"C4F_UFEMBQ",; 									//Campo
					"001",;											//Sequencia
					"C09->(C09_UF+ ' - ' +C09_DESCRI)",;	//Regra
					"C4F_DUFEMB",;     								//Campo Dominio
					"X",;              								//Tipo
					"S",;  											//Posiciona?
					"C09",;											//Alias
					3,;													//Ordem do Indice
					'xFilial("C09")+M->C4F_UFEMBQ',;				//Chave
					"S",;												//Proprietario
					""})	

	Case "TAF1180/0070" $ cUpdate

		DBSelectArea( "SX7" )
		SX7->( DBSetOrder( 1 ) )
		If SX7->( MsSeek( "CFR_REGECF" ) )
			While SX7->( !Eof() ) .and. SX7->X7_CAMPO == "CFR_REGECF"
				If RecLock( "SX7", .F. )
					SX7->( DBDelete() )
					SX7->( MsUnlock() )
				EndIf
				SX7->( DBSkip() )
			EndDo
		EndIf
		
	Case "TAF1180/0079" $ cUpdate
	
		aadd(aSX7,{"CHD_CODSCP",; 									//Campo
					"001",;											//Sequencia
					"M->CHD_CODSCP",;									//Regra
					"CHD_IDCODS",;     								//Campo Dominio
					"X",;              								//Tipo
					"S",;  											//Posiciona?
					"CUW",;											//Alias
					2,;													//Ordem do Indice
					'xFilial("CUW")+M->CHD_CODSCP',;				//Chave
					"S",;												//Proprietario
					""})
		
		aadd(aSX7,{"CHD_CODSCP",; 																				//Campo
					"002",;																						//Sequencia
					'Posicione( "C1E", 2, xFilial("C1E") + AllTrim( M->CHD_CODSCP ), "C1E_NOME" )',;		//Regra
					"CHD_DCODSC",;     																			//Campo Dominio
					"X",;              																			//Tipo
					"S",;  																						//Posiciona?
					"CUW",;																						//Alias
					2,;																								//Ordem do Indice
					'xFilial("CUW")+M->CHD_CODSCP',;															//Chave
					"S",;																							//Proprietario
					""})

EndCase

Return( aSX7 )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSXA
Retorna os dados para atualizacao do SXA conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSXA		Array com dados para atualizacao do SXA
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSXA(cUpdate)

Local aSXA := {}

Do Case
	
	Case "TAF1180/0070" $ cUpdate 

		SXA->(dbSetOrder(1))
		
		//Pastas para Cadastro de Endereco de Cliente
		If SXA->(dbSeek("CM0"+"1"))
			If RecLock( "SXA", .F. )
				SXA->( DBDelete() )
				SXA->( MsUnlock() )
			EndIf
		EndIf
		
		If SXA->(dbSeek("CM0"+"2"))
			If RecLock( "SXA", .F. )
				SXA->( DBDelete() )
				SXA->( MsUnlock() )
			EndIf
		EndIf
		
		If SXA->(dbSeek("CM0"+"3"))
			If RecLock( "SXA", .F. )
				SXA->( DBDelete() )
				SXA->( MsUnlock() )
			EndIf
		EndIf

EndCase
			
Return (aSXA)

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSXB
Retorna os dados para atualizacao do SXB conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSXB		Array com dados para atualizacao do SXB
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSXB( cUpdate )

Local aSXB			:=	{}
Local cChaveSXB	:=	PadR( "CAX", Len( SXB->XB_ALIAS ) ) + "30101" //Chave utilizada no update do TAF1180/0002
Local cChaveCZV	:=	PadR( "CZV", Len( SXB->XB_ALIAS ) ) + "30101" //Chave utilizada no update do TAF1180/0009
Local aChaveSXB	:=	{}
Local nI			:=	0

Do Case

	Case "TAF1180/0001" $ cUpdate

		aAdd( aSXB, {	"CHD",;		//Alias
						"9",;			//Tipo
						"01",;			//Sequencia
						"AC",;			//Coluna
						"",;			//Descricao
						"",;			//Descricao SPA
						"",;			//Descricao ENG
						"TAFA372",;	//Contem
						STR0012 } )	//Descrição da Consulta (para exibição na tela do atualizador) ##"Param. Abertura ECF"

	Case "TAF1180/0002" $ cUpdate

		aAdd( aSXB, {	"CAX",;	//Alias
						"1",;		//Tipo
						"01",;		//Sequencia
						"DB",;		//Coluna
						"",;		//Descricao
						"",;		//Descricao SPA
						"",;		//Descricao ENG
						"CAX",;	//Contem
						STR0136 } )		//Descrição da Consulta (para exibição na tela do atualizador)#"Tipo de Combustivel Veicular"

		//Deleta linha tipo 5 retirando a opção de incluir da consulta padrão
		SXB->( DBSetOrder( 1 ) )
		If SXB->( MsSeek( cChaveSXB ) )
			If RecLock( "SXB", .F. )
				SXB->( DBDelete() )
				SXB->( MsUnlock() )
			EndIf
		EndIf

	Case "TAF1180/0003" $ cUpdate

		aAdd( aSXB, {	"C01",;				//Alias
						"6",;					//Tipo
						"01",;					//Sequencia
						"",;					//Coluna
						"",;					//Descricao
						"",;					//Descricao SPA
						"",;					//Descricao ENG
						"@#xFunFilSXB()",;	//Contem
						STR0126 } )			//Descrição da Consulta (para exibição na tela do atualizador) ##"Modelo de Notas Fiscais"
						
	Case "TAF1180/0008" $ cUpdate
	
		aAdd( aChaveSXB, {PadR( "C86", Len( SXB->XB_ALIAS ) ) + "20101"})
		aAdd( aChaveSXB, {PadR( "C86", Len( SXB->XB_ALIAS ) ) + "20202"})
		aAdd( aChaveSXB, {PadR( "C86", Len( SXB->XB_ALIAS ) ) + "20303"})
		aAdd( aChaveSXB, {PadR( "C86", Len( SXB->XB_ALIAS ) ) + "30101"})
		
		For ni:=1 to len(aChaveSXB)		
			//Deleta linha tipo 5 retirando a opção de incluir da consulta padrão
			SXB->( DBSetOrder( 1 ) )
			If SXB->( MsSeek( aChaveSXB[ni][1] ) )
				If RecLock( "SXB", .F. )
					SXB->( DBDelete() )
					SXB->( MsUnlock() )
				EndIf
			EndIf
		Next	
		
		aAdd( aSXB, {	"C86",;										//Alias
						"2",;											//Tipo
						"01",;											//Sequencia
						"02",;											//Coluna
						"Código",;										//Descricao
						"",;											//Descricao SPA
						"",;											//Descricao ENG
						"",;											//Contem
						STR0135 +" - "+ STR0137+" "+STR0138} )		//Descrição da Consulta (para exibição na tela do atualizador) ##"Modelo de Notas Fiscais"
						
		aAdd( aSXB, {	"C86",;										//Alias
						"2",;											//Tipo
						"02",;											//Sequencia
						"03",;											//Coluna
						"Descrição",;									//Descricao
						"",;											//Descricao SPA
						"",;											//Descricao ENG
						"",;											//Contem
						STR0135 +" - "+ STR0137+" "+STR0139 } )	//Descrição da Consulta (para exibição na tela do atualizador) ##"Modelo de Notas Fiscais"
						
		aAdd( aSXB, {	"C86",;										//Alias
						"2",;											//Tipo
						"03",;											//Sequencia
						"01",;											//Coluna
						"ID",;											//Descricao
						"",;											//Descricao SPA
						"",;											//Descricao ENG
						"",;											//Contem
						STR0135 +" - "+ STR0137+" "+STR0140 } )	//Descrição da Consulta (para exibição na tela do atualizador) ##"Modelo de Notas Fiscais"
						
		aAdd( aSXB, {	"C86",;						//Alias
						"9",;							//Tipo
						"01",;							//Sequencia
						"AC",;							//Coluna
						"",;							//Descricao
						"",;							//Descricao SPA
						"",;							//Descricao ENG
						"TAFA211",;					//Contem
						STR0135 +" - "+ STR0141 } )	//Descrição da Consulta (para exibição na tela do atualizador) ##"Modelo de Notas Fiscais"
						
	Case "TAF1180/0009" $ cUpdate
	
		aAdd( aSXB, {	"CZV",;					//Alias
						"1",;						//Tipo
						"01",;						//Sequencia
						"DB",;						//Coluna
						"Codigos da Versao do",;	//Descricao
						"Codigos de la Vers. ",;	//Descricao SPA
						"Version Codes of ",;	//Descricao ENG
						"CZV",;					//Contem
						"" } )						//Descrição da Consulta (para exibição na tela do atualizador) ##"Códigos da Versão do ECF"

		//Deleta linha tipo 5 retirando a opção de incluir da consulta padrão
		SXB->( DBSetOrder( 1 ) )
		If SXB->( MsSeek( cChaveCZV ) )
			If RecLock( "SXB", .F. )
				SXB->( DBDelete() )
				SXB->( MsUnlock() )
			EndIf
		EndIf			

	Case "TAF1180/0021" $ cUpdate

		aAdd( aSXB, {	"CH8",;					//Alias
						"1",;						//Tipo
						"01",;						//Seqüência
						"DB",;						//Coluna
						"Cód Lanc e-Lalur    ",;	//Descrição
						"Cód Asto e-Lalur    ",;	//Descrição SPA
						"e-Lalur Entry Code  ",;	//Descrição ENG
						"CH8",;					//Contém
						"" } )						//Descrição da Consulta ( para exibição na tela do atualizador )

		SXB->( DBSetOrder( 1 ) )
		If SXB->( MsSeek( PadR( "CH8", Len( SXB->XB_ALIAS ) ) + "30101" ) )
			If RecLock( "SXB", .F. )
				SXB->( DBDelete() )
				SXB->( MsUnlock() )
			EndIf
		EndIf

		SXB->( DBSetOrder( 1 ) )
		If SXB->( MsSeek( PadR( "CH8", Len( SXB->XB_ALIAS ) ) + "40203" ) )
			If RecLock( "SXB", .F. )
				SXB->( DBDelete() )
				SXB->( MsUnlock() )
			EndIf
		EndIf

	Case "TAF1180/0027" $ cUpdate

		aAdd( aSXB, {	"T26",;					//Alias
						"1",;						//Tipo
						"01",;						//Sequencia
						"DB",;						//Coluna
						"Tributo Planej. Trib",;	//Descricao
						"",;						//Descricao SPA
						"",;						//Descricao ENG
						"T26",;					//Contem
						STR0162 } )				//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"T26",;		//Alias
						"2",;			//Tipo
						"01",;			//Sequencia
						"02",;			//Coluna
						"Código",;		//Descricao
						"",;			//Descricao SPA
						"",;			//Descricao ENG
						"",;			//Contem
						STR0163 } )	//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"T26",;		//Alias
						"2",;			//Tipo
						"02",;			//Sequencia
						"03",;			//Coluna
						"Descrição",;	//Descricao
						"",;			//Descricao SPA
						"",;			//Descricao ENG
						"",;			//Contem
						STR0163 } )	//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"T26",;			//Alias
						"4",;				//Tipo
						"01",;				//Sequencia
						"01",;				//Coluna
						"Código",;			//Descricao
						"",;				//Descricao SPA
						"",;				//Descricao ENG
						"T26_CODIGO",;	//Contem
						STR0163 } )		//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"T26",;			//Alias
						"4",;				//Tipo
						"01",;				//Sequencia
						"02",;				//Coluna
						"Descrição",;		//Descricao
						"",;				//Descricao SPA
						"",;				//Descricao ENG
						"T26_DESCRI",;	//Contem
						STR0163 } )		//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"T26",;			//Alias
						"4",;				//Tipo
						"02",;				//Sequencia
						"03",;				//Coluna
						"Descrição",;		//Descricao
						"",;				//Descricao SPA
						"",;				//Descricao ENG
						"T26_DESCRI",;	//Contem
						STR0163 } )		//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"T26",;			//Alias
						"4",;				//Tipo
						"02",;				//Sequencia
						"04",;				//Coluna
						"Código",;			//Descricao
						"",;				//Descricao SPA
						"",;				//Descricao ENG
						"T26_CODIGO",;	//Contem
						STR0163 } )		//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"T26",;			//Alias
						"5",;				//Tipo
						"01",;				//Sequencia
						"",;				//Coluna
						"Código",;			//Descricao
						"",;				//Descricao SPA
						"",;				//Descricao ENG
						"T26_CODIGO",;	//Contem
						STR0163 } )		//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"T26",;		//Alias
						"9",;			//Tipo
						"01",;			//Sequencia
						"AC",;			//Coluna
						"",;			//Descricao
						"",;			//Descricao SPA
						"",;			//Descricao ENG
						"TAFA395",;	//Contem
						STR0163 } )	//Descrição da Consulta ( Para exibição na tela do atualizador )

		SXB->( DBSetOrder( 1 ) )
		If SXB->( MsSeek( PadR( "T26", Len( SXB->XB_ALIAS ) ) ) )
			While SXB->( !Eof() ) .and. SXB->XB_ALIAS == PadR( "T26", Len( SXB->XB_ALIAS ) )
				If RecLock( "SXB", .F. )
					SXB->( DBDelete() )
					SXB->( MsUnlock() )
				EndIf
				SXB->( DBSkip() )
			EndDo
		EndIf

	Case "TAF1180/0029" $ cUpdate

		aAdd( aSXB, {	"CHD",;					//Alias
						"1",;						//Tipo
						"01",;						//Sequencia
						"DB",;						//Coluna
						"Param. Abertura ECF",;	//Descricao
						"Param. Apertura ECF",;	//Descricao SPA
						"Param. ECF Opening",;	//Descricao ENG
						"CHD",;					//Contem
						STR0171 } )				//Descrição da Consulta (para exibição na tela do atualizador) 				
		
		SXB->( DBSetOrder( 1 ) )
		If SXB->( MsSeek(PadR( "CHD", Len( SXB->XB_ALIAS ) ) + "3") )
			If RecLock( "SXB", .F. )
				SXB->( DBDelete() )
				SXB->( MsUnlock() )
			EndIf
		EndIf

	Case "TAF1180/0047" $ cUpdate

		aAdd( aSXB, {	"CH5",;				//Alias
						"4",;					//Tipo
						"01",;					//Seqüência
						"05",;					//Coluna
						"Ano Calendário",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CH5_ANOCAL",;		//Contém
						STR0196 } )			//Descrição da Consulta ( Para exibição na tela do atualizador )

	Case "TAF1180/0061" $ cUpdate

		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"1",;					//Tipo
						"01",;					//Seqüência
						"DB",;					//Coluna
						"Conta parte B Lalur ",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						
		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"2",;					//Tipo
						"01",;					//Seqüência
						"03",;					//Coluna
						"Cod Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						

		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"2",;					//Tipo
						"02",;					//Seqüência
						"04",;					//Coluna
						"Descr Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"4",;					//Tipo
						"01",;					//Seqüência
						"01",;					//Coluna
						"Cód Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_CODCTA",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						
		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"4",;					//Tipo
						"01",;					//Seqüência
						"02",;					//Coluna
						"Descr Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_DCODCT",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )																								

		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"4",;					//Tipo
						"02",;					//Seqüência
						"01",;					//Coluna
						"Descr Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_DCODCT",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )


		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"4",;					//Tipo
						"02",;					//Seqüência
						"02",;					//Coluna
						"Cód Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_CODCTA",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )


		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"5",;					//Tipo
						"01",;					//Seqüência
						"",;					//Coluna
						"",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR->CFR_CODCTA",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						
		aAdd( aSXB, {	"CFRLAL",;				//Alias
						"6",;					//Tipo
						"01",;					//Seqüência
						"",;					//Coluna
						"",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_REGECF $ ('123')",;		//Contém
						"Conta parte B Lalur " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						



		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"1",;					//Tipo
						"01",;					//Seqüência
						"DB",;					//Coluna
						"Conta parte B eLacs ",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						
		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"2",;					//Tipo
						"01",;					//Seqüência
						"03",;					//Coluna
						"Cod Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						

		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"2",;					//Tipo
						"02",;					//Seqüência
						"04",;					//Coluna
						"Descr Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )

		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"4",;					//Tipo
						"01",;					//Seqüência
						"01",;					//Coluna
						"Cód Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_CODCTA",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						
		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"4",;					//Tipo
						"01",;					//Seqüência
						"02",;					//Coluna
						"Descr Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_DCODCT",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )																								

		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"4",;					//Tipo
						"02",;					//Seqüência
						"01",;					//Coluna
						"Descr Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_DCODCT",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )


		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"4",;					//Tipo
						"02",;					//Seqüência
						"02",;					//Coluna
						"Cód Conta",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_CODCTA",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )


		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"5",;					//Tipo
						"01",;					//Seqüência
						"",;					//Coluna
						"",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR->CFR_CODCTA",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						
		aAdd( aSXB, {	"CFRLAC",;				//Alias
						"6",;					//Tipo
						"01",;					//Seqüência
						"",;					//Coluna
						"",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_REGECF $ ('456')",;		//Contém
						"Conta parte B eLacs " } )			//Descrição da Consulta ( Para exibição na tela do atualizador )
						
						
		aAdd( aSXB, {	"CFR",;				//Alias
						"4",;					//Tipo
						"01",;					//Seqüência
						"03",;					//Coluna
						"Registro ECF        ",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_REGECF",;		//Contém
						"Codigo Conta Parte B" } )	//Descrição da Consulta ( Para exibição na tela do atualizador )																		

		aAdd( aSXB, {	"CFR",;				//Alias
						"4",;					//Tipo
						"02",;					//Seqüência
						"03",;					//Coluna
						"Registro ECF        ",;	//Descrição
						"",;					//Descrição SPA
						"",;					//Descrição ENG
						"CFR_REGECF",;		//Contém
						"Codigo Conta Parte B" } )	//Descrição da Consulta ( Para exibição na tela do atualizador )

	Case "TAF1180/0079" $ cUpdate
		
		SXB->( DBSetOrder( 1 ) )
		If SXB->( MsSeek( PadR( "CUW", Len( SXB->XB_ALIAS ) ) + "20203" ) )
			If RecLock( "SXB", .F. )
				SXB->( DBDelete() )
				SXB->( MsUnlock() )
			EndIf
		EndIf
		
		If SXB->( MsSeek( PadR( "CUW", Len( SXB->XB_ALIAS ) ) + "40102" ) )
			If RecLock( "SXB", .F. )
				SXB->( DBDelete() )
				SXB->( MsUnlock() )
			EndIf
		EndIf
		
		If SXB->( MsSeek( PadR( "CUW", Len( SXB->XB_ALIAS ) ) + "40204" ) )
			If RecLock( "SXB", .F. )
				SXB->( DBDelete() )
				SXB->( MsUnlock() )
			EndIf
		EndIf
EndCase

Return( aSXB )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSX1
Retorna os dados para atualizacao do SX1 conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSX1		Array com dados para atualizacao do SX1
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSX1(cUpdate)
	
	Local aSX1 := {}
	

	Do Case	
		Case "TAF1180/0019" $ cUpdate
			
			AAdd( aSX1,	{ "TAFINTEG",;											//--X1_GRUPO
							"03",;														//--X1_ORDEM
							"Alias ERP ?",;											//--X1_PERGUNT
							"¿Apodo ERP ?",;											//--X1_PERSPA
							"ERP Alias ?",;	 										//--X1_PERENG
							"MV_CH3",;													//--X1_VARIAVL
							"C",; 														//--X1_TIPO
							20,; 														//--X1_TAMANHO
							0,; 														//--X1_DECIMAL
							0,;															//--X1_PRESEL
							"G",;	  													//--X1_GSC
							"",;	   													//--X1_VALID
							"",;														//--X1_VAR01
							"",;		  												//--X1_DEF01
							"",;			   											//--X1_DEFSPA				
							"",;														//--X1_DEFENG1
							"",;														//--X1_CNT01
							"",;														//--X1_VAR02
							"",;														//--X1_DEF02
							"",;														//--X1_DEFSPA2
							"",;														//--X1_DEFENG2
							"",;														//--X1_CNT02
							"",;														//--X1_VAR03
							"",;														//--X1_DEF03
							"",;														//--X1_DEFSPA3
							"",;														//--X1_DEFENG3
							"",;														//--X1_CNT03
							"",;														//--X1_VAR04
							"",;														//--X1_DEF04
							"",;														//--X1_DEFSP4
							"",;														//--X1_DEFENG4
							"",;														//--X1_CNT04
							"",;														//--X1_VAR05
							"",;														//--X1_DEF05
							"",;														//--X1_DEFSPA5
							"",;														//--X1_DEFENG5
							"",;														//--X1_CNT05
							"",;														//--X1_F3
							"",;														//--X1_PYME
							"",;														//--X1_GRPSXG
							"",;											          //--X1_HELP
							"",;														//--X1_PICTURE
							"" })														//--X1_IDFIL
							
	EndCase

		
Return (aSX1)



//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuSX9
Retorna os dados para atualizacao do SX2 conforme update selecionado.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  cUpdate	Nome do Update que deve ser executado.

@return  aSX2		Array com dados para atualizacao do SX2
@obs		
/*/
//----------------------------------------------------------------------
Static Function TAFAtuSX9(cUpdate)

Local aSX9 := {}

Do Case

	Case "TAF1180/0007" $ cUpdate

		AAdd(aSX9,{"C1O",; 			//DOM
	  				"040",; 			//IDENT
	   				"CEP",; 			//CDOM
	   				"C1O_ID",;  		//EXPDOM
	  				"CEP_IDCTA",; 	//EXPCDOM
	 		  		"S",; 				//PROPRI
	   				"1",; 				//LIGDOM
	   				"N",; 				//LIGCDOM
	  				"",; 				//CONDSQL
	  				"S",; 				//USEFIL
	   				"S",; 				//ENABLE
	   				"1",; 				//VINFIL
	   				"2"}) 				//CHVFOR

		dbSelectArea("SX9")
		SX9->(dbSetOrder(1))
		If SX9->(MsSeek("C1O"))
			while !SX9->(Eof()) .AND. SX9->X9_DOM == "C1O"
				If Alltrim(SX9->X9_EXPCDOM) $ "CHS_CTA|CEP_CTA|CET_CTA|CET_CTACP|CEV_CTA"
					Reclock("SX9",.F.)
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				Endif

				If SX9->X9_IDENT == "040" .AND. SX9->X9_CDOM == "CEP"  .AND. Alltrim(SX9->X9_EXPCDOM) == "CEP_IDCTA"
					Reclock("SX9",.F.)
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				Endif

				SX9->( dbSkip() )
			EndDo
		Endif

	Case "TAF1180/0021" $ cUpdate

		aAdd( aSX9, {	"CH8",;			//DOM
						"001",;			//IDENT
						"CFR",;			//CDOM
						"CH8_ID",;			//EXPDOM
						"CFR_IDCODL",;	//EXPCDOM
						"S",;				//PROPRI
						"1",;				//LIGDOM
						"N",;				//LIGCDOM
						"",;				//CONDSQL
						"S",;				//USEFIL
						"S",;				//ENABLE
						"1",;				//VINFIL
						"2" } )			//CHVFOR

		DBSelectArea( "SX9" )
		SX9->( DBSetOrder( 2 ) )
		If SX9->( MsSeek( "CFR" ) )
			While SX9->( !Eof() ) .and. AllTrim( SX9->X9_EXPCDOM ) == "CFR_IDCODL"
				If Reclock( "SX9", .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
				SX9->( DBSkip() )
			EndDo
		EndIf

	Case "TAF1180/0034" $ cUpdate

		aAdd( aSX9, {	"T26",;			//DOM
						"001",;			//IDENT
						"T28",;			//CDOM
						"T26_ID",;			//EXPDOM
						"T28_IDCODT",;	//EXPCDOM
						"S",;				//PROPRI
						"1",;				//LIGDOM
						"N",;				//LIGCDOM
						"",;				//CONDSQL
						"S",;				//USEFIL
						"S",;				//ENABLE
						"1",;				//VINFIL
						"2" } )			//CHVFOR

		aAdd( aSX9, {	"T27",;	//DOM
						"001",;	//IDENT
						"T28",;	//CDOM
						"T27_ID",;	//EXPDOM
						"T28_ID",;	//EXPCDOM
						"S",;		//PROPRI
						"1",;		//LIGDOM
						"N",;		//LIGCDOM
						"",;		//CONDSQL
						"S",;		//USEFIL
						"S",;		//ENABLE
						"1",;		//VINFIL
						"1" } )	//CHVFOR

	Case "TAF1180/0070" $ cUpdate

		//Excluindo todos os relacionamento da antiga Tabela de Processos C93
		DBSelectArea( "SX9" )
		SX9->( DBSetOrder( 1 ) )
		If SX9->( MsSeek( "C93" ) )
			While SX9->( !Eof() ) .and. SX9->X9_DOM == "C93"
				If Reclock( "SX9", .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
				SX9->( DBSkip() )
			EndDo
		EndIf

		DBSelectArea( "SX9" )
		SX9->( DBSetOrder( 2 ) )
		If SX9->( MsSeek( "CFR" ) )
			While SX9->( !Eof() ) .and. AllTrim( SX9->X9_CDOM ) == "CFR"
				If AllTrim( SX9->X9_EXPCDOM ) == "CFR_IDCODL" .and. AllTrim( SX9->X9_DOM ) == "C1O"
					If Reclock( "SX9", .F. )
						SX9->( DBDelete() )
						SX9->( MsUnlock() )
					EndIf
				EndIf
				SX9->( DBSkip() )
			EndDo
		EndIf

EndCase

Return( aSX9 )
 

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFAtuHlp

Retorna a atualizacao do Help de campo conforme update selecionado.

@Param		cUpdate		Nome do Update que deve ser executado.

@Return		.T.			Retorno logico padrao.

@Author Felipe C. Seolin
@Since 21.07.2015
@Version 1.0

@Obs
/*/
//----------------------------------------------------------------------
Static Function TAFAtuHlp( cUpdate )

Local cKey			:=	""
Local aHelpPor	:=	{}
Local aHelpEng	:=	{}
Local aHelpSpa	:=	{}
Local lUpdate		:=	.F.

Do Case

	Case "TAF1180/0005" $ cUpdate

		//**********CHD_TIPESC**********//
		cKey := "PCHD_TIPESC"

		aAdd( aHelpPor, "Deve representar neste campo o tipo de e" )
		aAdd( aHelpPor, "scrituração:" )
		aAdd( aHelpPor, "1 – Livro Caixa ou Hipótese prevista no " )
		aAdd( aHelpPor, "§1o do art. 129, Instrução Normativa no " )
		aAdd( aHelpPor, "1.515/2014 (Lucro Presumido ou Sem Escri" )
		aAdd( aHelpPor, "turação (Imunes ou Isentas) ou Não obrig" )
		aAdd( aHelpPor, "adas a entregar a ECD, de acordo com a I" )
		aAdd( aHelpPor, "nstrução Normativa no 1.420/2014." )
		aAdd( aHelpPor, "2 – Contábil (Lucro Presumido, Imunes ou" )
		aAdd( aHelpPor, "Isentas)." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CAC_PERAPU**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCAC_PERAPU"

		aAdd( aHelpPor, "Deve representar neste campo o código do" )
		aAdd( aHelpPor, "período de apuração." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CAC_DTINI**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCAC_DTINI"

		aAdd( aHelpPor, "Deve representar neste campo a data do" )
		aAdd( aHelpPor, "início do período." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CAC_DTFIN**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCAC_DTFIN"

		aAdd( aHelpPor, "Deve representar neste campo a data do" )
		aAdd( aHelpPor, "fim do período." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CFR_CNPJ**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCFR_CNPJ"

		aAdd( aHelpPor, "Deve representar neste campo O CNPJ da" )
		aAdd( aHelpPor, "outra pessoa jurídica relacionada com" )
		aAdd( aHelpPor, "evento originário da conta." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CHF_MTDCTL**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCHF_MTDCTL"

		aAdd( aHelpPor, "Deve representar neste campo o Método " )
		aAdd( aHelpPor, "de Controle da Subconta:" )
 		aAdd( aHelpPor, "1 - É controlada por subconta" )
		aAdd( aHelpPor, "2 - É controlada por subconta, mas na" )
		aAdd( aHelpPor, "forma prevista nos §§ 3º e 4º do art." )
		aAdd( aHelpPor, "169 da Instrução Normativa RFB no" )
		aAdd( aHelpPor, "1.515/2014" )
		aAdd( aHelpPor, "3 - Não é controlada por subconta, mas" )
		aAdd( aHelpPor, "é controlada na forma prevista no § 5º" )
		aAdd( aHelpPor, "do art. 169 da Instrução Normativa RFB" )
		aAdd( aHelpPor, "no 1.515/2014" )
		aAdd( aHelpPor, "4 - Não é controlada por subconta" )
		aAdd( aHelpPor, "porque não haverá ajustes decorrentes" )
		aAdd( aHelpPor, "das diferenças na forma prevista nos" )
		aAdd( aHelpPor, "arts. 160 a 168, tais como nas" )
		aAdd( aHelpPor, "participações em coligadas e" )
		aAdd( aHelpPor, "controladas (art. 173 da Instrução" )
		aAdd( aHelpPor, "Normativa RFB no 1.515/2014) e nos" )
		aAdd( aHelpPor, "contratos de concessão de serviços" )
		aAdd( aHelpPor, "públicos (art. 174 da Instrução" )
		aAdd( aHelpPor, "Normativa RFB no 1.515/2014)" )
		aAdd( aHelpPor, "5 - Sem controles por subcontas" )
		aAdd( aHelpPor, "(diferença, se positiva, será" )
		aAdd( aHelpPor, "adicionada no lucro real ou, se" )
		aAdd( aHelpPor, "negativa, não poderá será excluída)" )
		aAdd( aHelpPor, "(Arts. 160 a 169, e art. 176, § 2o da" )
		aAdd( aHelpPor, "Instrução Normativa RFB no 1.515/2014)." )
		aAdd( aHelpPor, "6 - É controlada por subconta em" )
		aAdd( aHelpPor, "01/01/2015, nos termos do art. 176," )
		aAdd( aHelpPor, "§ 1o, III, da Instrução Normativa RFB" )
		aAdd( aHelpPor, "no 1.515/2014." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CFZ_LUCANT**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCFZ_LUCANT"

		aAdd( aHelpPor, "Deve representar neste campo o Lucro" )
		aAdd( aHelpPor, "Arbitrado no Período de Apuração Antes" )
		aAdd( aHelpPor, "do Imposto (Lei nº 9.430/1996, art. 16," )
		aAdd( aHelpPor, "II): Informar, nesta linha, os lucros" )
		aAdd( aHelpPor, "da filial, sucursal e controlada" )
		aAdd( aHelpPor, "arbitrados, com observância das mesmas" )
		aAdd( aHelpPor, "normas aplicáveis às pessoas jurídicas" )
		aAdd( aHelpPor, "domiciliadas no Brasil, quando não for" )
		aAdd( aHelpPor, "possível a determinação de seu" )
		aAdd( aHelpPor, "resultado (Lei no 9430/1996, art. 16," )
		aAdd( aHelpPor, "II)." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CFZ_IMPARB**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCFZ_IMPARB"

		aAdd( aHelpPor, "Deve representar neste campo o Imposto" )
		aAdd( aHelpPor, "Devido (Lucro Arbitrado): Valor do" )
		aAdd( aHelpPor, "tributo incidente sobre o lucro, devido" )
		aAdd( aHelpPor, "no país de domicílio da filial," )
		aAdd( aHelpPor, "sucursal ou controlada, bem como o pago" )
		aAdd( aHelpPor, "relativamente a rendimentos e ganhos de" )
		aAdd( aHelpPor, "capital." )
		aAdd( aHelpPor, "O tributo pago no exterior, a ser" )
		aAdd( aHelpPor, "compensado com o imposto devido no" )
		aAdd( aHelpPor, "Brasil, deve ser convertido em Reais." )


		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CFZ_LUCAPO**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCFZ_LUCAPO"

		aAdd( aHelpPor, "Deve representar neste campo o Lucro" )
		aAdd( aHelpPor, "Arbitrado no Período de Apuração Após" )
		aAdd( aHelpPor, "o Imposto." )
		aAdd( aHelpPor, "Deve ser igual a ( CFZ_LUCANT –" )
		aAdd( aHelpPor, "CFZ_IMPARB )" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CGM_INCSOC**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCGM_INCSOC"

		aAdd( aHelpPor, "Deve representar neste campo a Data da" )
		aAdd( aHelpPor, "Alteração no Quadro Societário. Pode" )
		aAdd( aHelpPor, "ser uma data anterior ao ano da" )
		aAdd( aHelpPor, "escrituração, inclusive da criação da" )
		aAdd( aHelpPor, "Pessoa Jurídica." )
		aAdd( aHelpPor, "Atenção: No caso de preenchimento de" )
		aAdd( aHelpPor, "CGM_FIMSOC, informar neste campo a" )
		aAdd( aHelpPor, "data da última alteração da" )
		aAdd( aHelpPor, "participação do sócio, antes da data" )
		aAdd( aHelpPor, "da saída do quadro societário." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CGM_QUALEG**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCGM_QUALEG"

		aAdd( aHelpPor, "Deve representar neste campo a" )
		aAdd( aHelpPor, "Qualificação do Representante Legal:" )
		aAdd( aHelpPor, "Se CGM_QUASOC = '1 - Pessoa Física'" )
		aAdd( aHelpPor, "01 - Procurador" )
		aAdd( aHelpPor, "02 - Curador" )
		aAdd( aHelpPor, "03 - Mãe" )
		aAdd( aHelpPor, "04 - Pai" )
		aAdd( aHelpPor, "05 - Tutor" )
		aAdd( aHelpPor, "06 – Outro" )
		aAdd( aHelpPor, "Se CGM_QUASOC = '1 - Pessoa Jurídica'" )
		aAdd( aHelpPor, "01 - Procurador" )
		aAdd( aHelpPor, "06 – Outro" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CGP_DTEVEN**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCGP_DTEVEN"

		aAdd( aHelpPor, "Deve representar neste campo a Data do" )
		aAdd( aHelpPor, "evento societário que deu causa à" )
		aAdd( aHelpPor, "classificação conforme o indicador do" )
		aAdd( aHelpPor, "tipo de relacionamento." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CGP_VALREA**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCGP_VALREA"

		aAdd( aHelpPor, "Deve representar neste campo o Valor" )
		aAdd( aHelpPor, "Total da Participação em Reais" )
		aAdd( aHelpPor, "(Cotação da data do evento)." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CGP_DTAQUI**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		cKey := "PCGP_DTAQUI"

		aAdd( aHelpPor, "Deve representar neste campo a Data da" )
		aAdd( aHelpPor, "Primeira Aquisição da Participação" )
		aAdd( aHelpPor, "Societária." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********C20_DCODMO**********//
		cKey		:=	""
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.
		
		cKey := "PC20_DCODMO"		
		
		aAdd( aHelpPor, "Descrição do Modelo de Nota Fiscal." )

		lUpdate := .T.
		
		PutHelp(cKey,aHelpPor,aHelpEng,aHelpSpa,lUpdate)

	Case "TAF1180/0034" $ cUpdate

		//**********T27_FILIAL**********//
		cKey := "PT27_FILIAL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código" )
		aAdd( aHelpPor, "da filial referente ao cadastro." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_ID**********//
		cKey := "PT27_ID"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código" )
		aAdd( aHelpPor, "de identificação do registro. Este" )
		aAdd( aHelpPor, "código é controlado internamente pelo" )
		aAdd( aHelpPor, "sistema." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_PERIOD**********//
		cKey := "PT27_PERIOD"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o período" )
		aAdd( aHelpPor, "correspondente as informações prestadas" )
		aAdd( aHelpPor, "no registro." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_NUMDOS**********//
		cKey := "PT27_NUMDOS"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o número" )
		aAdd( aHelpPor, "do e-Dossiê relativo a DIOR." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_DTINAT**********//
		cKey := "PT27_DTINAT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a data de" )
		aAdd( aHelpPor, "início do conjunto de operações que" )
		aAdd( aHelpPor, "envolvam atos ou negócios jurídicos" )
		aAdd( aHelpPor, "relativos a DIOR." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_DTFNAT**********//
		cKey := "PT27_DTFNAT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a data" )
		aAdd( aHelpPor, "final do conjunto de operações que" )
		aAdd( aHelpPor, "envolvam atos ou negócios jurídicos" )
		aAdd( aHelpPor, "relativos a DIOR." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_ANOINI**********//
		cKey := "PT27_ANOINI"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "ano-calendário inicial da economia" )
		aAdd( aHelpPor, "tributária relativa a DIOR." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_ANOFIN**********//
		cKey := "PT27_ANOFIN"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "ano-calendário final da economia" )
		aAdd( aHelpPor, "tributária relativa a DIOR." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDODB**********//
		cKey := "PT27_INDODB"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de operações entre partes" )
		aAdd( aHelpPor, "dependentes no Brasil:" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDODE**********//
		cKey := "PT27_INDODE"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de operações entre partes" )
		aAdd( aHelpPor, "dependentes no exterior, que não sejam" )
		aAdd( aHelpPor, "pessoas residentes ou domiciliadas em" )
		aAdd( aHelpPor, "país com tributação favorecida ou" )
		aAdd( aHelpPor, "regime fiscal privilegiado (art. 24 e" )
		aAdd( aHelpPor, "art. 24-A da Lei no 9.430, de 27 de" )
		aAdd( aHelpPor, "dezembro de 1996):" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDOER**********//
		cKey := "PT27_INDOER"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de operações entre partes" )
		aAdd( aHelpPor, "dependentes no exterior, que sejam" )
		aAdd( aHelpPor, "pessoas residentes ou domiciliadas em" )
		aAdd( aHelpPor, "país com tributação favorecida ou" )
		aAdd( aHelpPor, "regime fiscal privilegiado (art. 24 e" )
		aAdd( aHelpPor, "art. 24-A da Lei no 9.430, de 27 de" )
		aAdd( aHelpPor, "dezembro de 1996):" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDOIB**********//
		cKey := "PT27_INDOIB"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de operações entre partes" )
		aAdd( aHelpPor, "independentes no Brasil:" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDOIE**********//
		cKey := "PT27_INDOIE"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de operações entre partes" )
		aAdd( aHelpPor, "independentes no exterior, que não" )
		aAdd( aHelpPor, "sejam pessoas residentes ou" )
		aAdd( aHelpPor, "domiciliadas em país com tributação" )
		aAdd( aHelpPor, "favorecida ou regime fiscal" )
		aAdd( aHelpPor, "privilegiado (art. 24 e art. 24-A da" )
		aAdd( aHelpPor, "Lei no 9.430, de 27 de dezembro de" )
		aAdd( aHelpPor, "1996):" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDOID**********//
		cKey := "PT27_INDOID"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representae neste campo o" )
		aAdd( aHelpPor, "indicador de operações entre partes" )
		aAdd( aHelpPor, "independentes no exterior, que sejam" )
		aAdd( aHelpPor, "pessoas residentes ou domiciliadas em" )
		aAdd( aHelpPor, "país com tributação favorecida ou" )
		aAdd( aHelpPor, "regime fiscal privilegiado (art. 24 e" )
		aAdd( aHelpPor, "art. 24-A da Lei no 9.430, de 27 de" )
		aAdd( aHelpPor, "dezembro de 1996):" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDGAF**********//
		cKey := "PT27_INDGAF"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de geração de ativo fiscal" )
		aAdd( aHelpPor, "diferido:" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDRSO**********//
		cKey := "PT27_INDRSO"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de reorganização societária" )
		aAdd( aHelpPor, "(fusão,cisão ou incorporação):" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDGPT**********//
		cKey := "PT27_INDGPT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de geração de passivo com" )
		aAdd( aHelpPor, "terceiros:" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDBGP**********//
		cKey := "PT27_INDBGP"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de beneficiários da geração" )
		aAdd( aHelpPor, "de passivos com terceiros:" )
		aAdd( aHelpPor, "1 – Beneficiários finais identificados" )
		aAdd( aHelpPor, "2 – Beneficiários finais não" )
		aAdd( aHelpPor, "identificados" )
		aAdd( aHelpPor, "3 - Beneficiários finais identificados" )
		aAdd( aHelpPor, "e não identificados" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDRBT**********//
		cKey := "PT27_INDRBT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de redução da base tributária" )
		aAdd( aHelpPor, "no Brasil com transferência para o" )
		aAdd( aHelpPor, "exterior:" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_INDRAT**********//
		cKey := "PT27_INDRAT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador de redução de ativos:" )
		aAdd( aHelpPor, "1 – Sim" )
		aAdd( aHelpPor, "2 – Não" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_PERCRA**********//
		cKey := "PT27_PERCRA"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "percentual de redução de ativos." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_DSCSUM**********//
		cKey := "PT27_DSCSUM"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a" )
		aAdd( aHelpPor, "descrição sumária dos fatos." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_FUNJUR**********//
		cKey := "PT27_FUNJUR"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a" )
		aAdd( aHelpPor, "fundamentação jurídica." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_JSTSUM**********//
		cKey := "PT27_JSTSUM"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a" )
		aAdd( aHelpPor, "justificativa sumária do propósito" )
		aAdd( aHelpPor, "negocial." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T27_STATUS**********//
		cKey := "PT27_STATUS"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o status" )
		aAdd( aHelpPor, "do registro:" )
		aAdd( aHelpPor, "" ) 
		aAdd( aHelpPor, "(Vazio) = Registro Novo" )
		aAdd( aHelpPor, "0 = Registro Válido" )
		aAdd( aHelpPor, "1 = Registro Inválido" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T28_FILIAL**********//
		cKey := "PT28_FILIAL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código" )
		aAdd( aHelpPor, "da filial referente ao cadastro." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T28_ID**********//
		cKey := "PT28_ID"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código" )
		aAdd( aHelpPor, "de identificação do registro. Este" )
		aAdd( aHelpPor, "código é controlado internamente pelo" )
		aAdd( aHelpPor, "sistema." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T28_CODTRB**********//
		cKey := "PT28_CODTRB"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código" )
		aAdd( aHelpPor, "do tributo envolvido no planejamento" )
		aAdd( aHelpPor, "tributário." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T28_DCODTR**********//
		cKey := "PT28_DCODTR"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a" )
		aAdd( aHelpPor, "descrição do tributo envolvido no" )
		aAdd( aHelpPor, "planejamento tributário." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T28_IDCODT**********//
		cKey := "PT28_IDCODT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "identificador do tributo envolvido no" )
		aAdd( aHelpPor, "planejamento tributário." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T28_VLRTRB**********//
		cKey := "PT28_VLRTRB"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o valor da" )
		aAdd( aHelpPor, "repercussão do tributo no planejamento" )
		aAdd( aHelpPor, "tributário." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T28_ANOTRB**********//
		cKey := "PT28_ANOTRB"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o ano da" )
		aAdd( aHelpPor, "repercussão tributária do tributo." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T29_FILIAL**********//
		cKey := "PT29_FILIAL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código" )
		aAdd( aHelpPor, "da filial referente ao cadastro." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T29_ID**********//
		cKey := "PT29_ID"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código" )
		aAdd( aHelpPor, "de identificação do registro. Este" )
		aAdd( aHelpPor, "código é controlado internamente pelo" )
		aAdd( aHelpPor, "sistema." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T29_PERIOD**********//
		cKey := "PT29_PERIOD"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o período" )
		aAdd( aHelpPor, "correspondente as informações prestadas" )
		aAdd( aHelpPor, "no registro." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T29_VLRLUC**********//
		cKey := "PT29_VLRLUC"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o lucro" )
		aAdd( aHelpPor, "líquido antes da incidência do imposto" )
		aAdd( aHelpPor, "sobre a renda e da contribuição social" )
		aAdd( aHelpPor, "sobre o lucro líquido do último período" )
		aAdd( aHelpPor, "de apuração informado, atualizado pela" )
		aAdd( aHelpPor, "taxa referencial do Selic, até o termo" )
		aAdd( aHelpPor, "final de encerramento do período a que" )
		aAdd( aHelpPor, "se refere a escrituração. (art. 183, §" )
		aAdd( aHelpPor, "3o, da Instrução Normativa RFB no" )
		aAdd( aHelpPor, "1.515/2014)." )
		aAdd( aHelpPor, "" )
		aAdd( aHelpPor, "Caso não tenha existido lucro líquido" )
		aAdd( aHelpPor, "no último período de apuração, deverá" )
		aAdd( aHelpPor, "ser informado valor zero." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T29_DTLUCL**********//
		cKey := "PT29_DTLUCL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a data do" )
		aAdd( aHelpPor, "final do período de apuração do lucro" )
		aAdd( aHelpPor, "líquido informado." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T29_VLRREC**********//
		cKey := "PT29_VLRREC"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a receita" )
		aAdd( aHelpPor, "bruta do período anterior." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********T29_STATUS**********//
		cKey := "PT29_STATUS"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o status" )
		aAdd( aHelpPor, "do registro:" )
		aAdd( aHelpPor, "" ) 
		aAdd( aHelpPor, "(Vazio) = Registro Novo" )
		aAdd( aHelpPor, "0 = Registro Válido" )
		aAdd( aHelpPor, "1 = Registro Inválido" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

	Case "TAF1180/0036" $ cUpdate

		//**********CAT_INDFIN**********//
		cKey := "PCAT_INDFIN"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o" )
		aAdd( aHelpPor, "indicador do saldo final:" )
		aAdd( aHelpPor, "1 - Credor" )
		aAdd( aHelpPor, "2 - Devedor" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

	Case "TAF1180/0047" $ cUpdate

		//**********C1O_DTCRIA**********//
		cKey := "PC1O_DTCRIA"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a data" )
		aAdd( aHelpPor, "de criação da conta, que será" )
		aAdd( aHelpPor, "considerado na geração do arquivo da" )
		aAdd( aHelpPor, "ECF." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********C1P_DTCRIA**********//
		cKey := "PC1P_DTCRIA"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo a data" )
		aAdd( aHelpPor, "de criação do centro de custo, que" )
		aAdd( aHelpPor, "será considerado na geração do" )
		aAdd( aHelpPor, "arquivo da ECF." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CH5_ANOCAL**********//
		cKey := "PCH5_ANOCAL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o ano" )
		aAdd( aHelpPor, "calendário de vigência da conta" )
		aAdd( aHelpPor, "referencial. Utilizado para indicar em" )
		aAdd( aHelpPor, "qual ano deverá ser considerado para" )
		aAdd( aHelpPor, "entrega da ECF." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CHH_ANOCAL**********//
		cKey := "PCHH_ANOCAL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o ano" )
		aAdd( aHelpPor, "calendário de vigência da subconta" )
		aAdd( aHelpPor, "correlata. Utilizado para indicar em" )
		aAdd( aHelpPor, "qual ano deverá ser considerado para" )
		aAdd( aHelpPor, "entrega da ECF." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
	Case "TAF1180/0049" $ cUpdate
	
		//**********CHD_INDADM**********//
		cKey := "PCHD_INDADM"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de administradora de")
		aAdd( aHelpPor,"fundos e clubes de investimento.")
		aAdd( aHelpPor,"A opção 'Sim' torna obrigatória")
		aAdd( aHelpPor,"a geração do Registro Y630 - ")
		aAdd( aHelpPor,"Fundos/Clubes de Investimento" )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDPAC**********//
		cKey := "PCHD_INDPAC"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de participações em")
		aAdd( aHelpPor,"consórcios de empresas." )
		aAdd( aHelpPor,"A opção 'Sim', torna " )
		aAdd( aHelpPor,"obrigatória a geração do")
		aAdd( aHelpPor,"registro Y640-Participações")
		aAdd( aHelpPor,"em Consórcios de Empresas" )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDOPE**********//
		cKey := "PCHD_INDOPE"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de participações em " )
		aAdd( aHelpPor,"consórcios de empresas." )
		aAdd( aHelpPor,"A opção 'Sim' juntamente com o" )
		aAdd( aHelpPor,"campo 'Op Pes Vinc' torna" )
		aAdd( aHelpPor,"obrigatória a geração dos" ) 
		aAdd( aHelpPor,"X320. Para mais detalhes" ) 
		aAdd( aHelpPor,"consulte oregistros, X291," )
		aAdd( aHelpPor,"X292, X300 emanual de " )
		aAdd( aHelpPor,"orientação da ECF." )  
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDOPE**********//
		cKey := "PCHD_INDOPV"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de operações com" )
		aAdd( aHelpPor,"pessoa vinculada/interposta" )
		aAdd( aHelpPor,"pessoa/pais com tributação" )
		aAdd( aHelpPor,"favorecida.A opção 'Sim' em" )
		aAdd( aHelpPor,"conjunto com o campo'Op Exterior'" )
		aAdd( aHelpPor,"torna obrigatória a geração dos" )
		aAdd( aHelpPor,"registros, X291, X300 e X320." )
		aAdd( aHelpPor,"Para mais detalhes consulte o" )
		aAdd( aHelpPor,"manual de orientação da ECF." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDPJE**********//
		cKey := "PCHD_INDPAE"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de participação no"  )
		aAdd( aHelpPor,"exterior. A opção 'Sim' indica" )
		aAdd( aHelpPor,"a existencia dos registros X350" )
		aAdd( aHelpPor,"e X351." )
		aAdd( aHelpPor,"Para mais detalhes consulte o" )
		aAdd( aHelpPor,"manual de orientação da ECF." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDLUC**********//
		cKey := "PCHD_INDLUC"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de existencia de lucro"  )
		aAdd( aHelpPor,"da exploração. A opção 'Sim' em" )
		aAdd( aHelpPor,"conjunto com outros campos indica" )
		aAdd( aHelpPor,"a existencia dos registros N600," )
		aAdd( aHelpPor,"N610 e X280." )
		aAdd( aHelpPor,"Para mais detalhes consulte o" )
		aAdd( aHelpPor,"manual de orientação da ECF." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDRED**********//
		cKey := "PCHD_INDRED"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de redução e isenção do"  )
		aAdd( aHelpPor,"imposto. A opção 'Sim' em conjuto" )
		aAdd( aHelpPor,"com outros campos indica a" )
		aAdd( aHelpPor,"existencia dos registros P130," )
		aAdd( aHelpPor,"P230 e X280 ." )
		aAdd( aHelpPor,"Para mais detalhes consulte o" )
		aAdd( aHelpPor,"manual de orientação da ECF." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDFIN**********//
		cKey := "PCHD_INDFIN"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de existencia de"  )
		aAdd( aHelpPor,"FINOR/FINAM/FUNRES. A opção 'Sim'" )
		aAdd( aHelpPor,"indica a existencia do registro" ) 
		aAdd( aHelpPor,"N615-Info. Base Cálc. Incentivos" )
		aAdd( aHelpPor,"fiscais." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDDOA**********//
		cKey := "PCHD_INDDOA"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de doações a campanhas"  )
		aAdd( aHelpPor,"eleitorais. A opção 'Sim' indica " )
		aAdd( aHelpPor,"a existencia do registro Y580 - " ) 
		aAdd( aHelpPor,"Doações a Campanhas Eleitorais" )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

		//**********CHD_INDPAG**********//
		cKey := "PCHD_INDPAG"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de participação" )
		aAdd( aHelpPor,"permanente em coligadas. A opção" )  
		aAdd( aHelpPor,"'Sim' indica a existencia do" ) 
		aAdd( aHelpPor,"registro Y620 - Participações" )
		aAdd( aHelpPor,"Avaliadas pelo Método de" )
		aAdd( aHelpPor,"Equivalência Patrimonial." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDVEN**********//
		cKey := "PCHD_INDVEN"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de vendas efetuadas" )
		aAdd( aHelpPor,"por PJ a empresa comercial" )
		aAdd( aHelpPor,"exportadora com fim específico" )
		aAdd( aHelpPor,"de exportação. A opção 'Sim'" )
		aAdd( aHelpPor,"indica a existencia do registro" ) 
		aAdd( aHelpPor,"Y550 - Vendas Comercial Export" )
		aAdd( aHelpPor,"com Fim Específico de Exportação")
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
	
		//**********CHD_INDREC**********//
		cKey := "PCHD_INDREC"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de rendimentos no" )
		aAdd( aHelpPor,"exterior ou de não residentes." )
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia") 
		aAdd( aHelpPor,"do registro Y520 - Pgto/Receb. do" )
		aAdd( aHelpPor,"Exterior ou de não Residentes.")
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDEXT**********//
		cKey := "PCHD_INDEXT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de ativos no exterior" )
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia") 
		aAdd( aHelpPor,"do registro Y590-Ativos no Exterior" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDEXP**********//
		cKey := "PCHD_INDEXP"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de PJ comercial exportadora." )
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia do") 
		aAdd( aHelpPor,"Y560-Detalhamento das Exportações da")
		aAdd( aHelpPor,"Comercial Exportadora." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDPGE**********//
		cKey := "PCHD_INDPGE"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de pamentos ao exterior" )
		aAdd( aHelpPor,"ou a não residentes. A opção 'Sim'") 
		aAdd( aHelpPor,"em conjunto com outros campos indica")
		aAdd( aHelpPor,"a existencia do registro Y520 - ")
		aAdd( aHelpPor,"Pgto/Receb. do Exterior ou de Não." )
		aAdd( aHelpPor,"Para mais detalhes consulte o" )
		aAdd( aHelpPor,"manual de orientação da ECF." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDECO**********//
		cKey := "PCHD_INDECO"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de comercio eletrônico" )
		aAdd( aHelpPor,"e tecnologia da informação.") 
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia" )
		aAdd( aHelpPor,"dos registro X400 e X410." )
		aAdd( aHelpPor,"Para mais detalhes consulte o" )
		aAdd( aHelpPor,"manual de orientação da ECF." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDROY**********//
		cKey := "PCHD_INDROY"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o" )
		aAdd( aHelpPor,"indicador de  royalties recebidos")
		aAdd( aHelpPor,"do Brasil e do exterior." )
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia" )
		aAdd( aHelpPor,"dos registro X420 - Royalties" )
		aAdd( aHelpPor,"Recebidos ou Pagos a Beneficiários")
		aAdd( aHelpPor,"do Brasil e do Exterior." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDROP**********//
		cKey := "PCHD_INDROP"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de royalties pagos a")
		aAdd( aHelpPor,"beneficiários do Brasil e do") 
		aAdd( aHelpPor,"exterior. A opção 'Sim' juntamente")
		aAdd( aHelpPor,"com o campo 'Royalties Re' indica") 
		aAdd( aHelpPor,"a existencia do registro X420 -")
		aAdd( aHelpPor,"Royalties Recebidos ou Pagos a")
		aAdd( aHelpPor,"Beneficiários do Brasil e Exterior")

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDREN**********//
		cKey := "PCHD_INDREN"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de rendimentos relativos")
		aAdd( aHelpPor,"a serviços,juros e dividendos")
		aAdd( aHelpPor,"recebidos do Brasil e do exterior.") 
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia")
		aAdd( aHelpPor,"do registro X430 - Rend. Relativo")
		aAdd( aHelpPor,"a Serviços, Juros e Dividendos Rec.")
		aAdd( aHelpPor,"do Brasil e do Exterior.")

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDREM**********//
		cKey := "PCHD_INDREM"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de pagamentos ou")
		aAdd( aHelpPor,"remessas a título de serviços,") 
		aAdd( aHelpPor,"juros e dividendos a beneficiários")
		aAdd( aHelpPor,"do Brasil e do exterior.")
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia")
		aAdd( aHelpPor,"do registro X450 - Pgto/Remessa")
		aAdd( aHelpPor,"Relativa a Serviços, Juros e")
		aAdd( aHelpPor,"Dividendos Recebidos do Brasil ou")
		aAdd( aHelpPor,"Exterior." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDINO**********//
		cKey := "PCHD_INDINO"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de inovação tecnologica")
		aAdd( aHelpPor,"e desenvolvimento de tecnologia.") 
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia")
		aAdd( aHelpPor,"do registro X460-Inovação Tecnol.")
		aAdd( aHelpPor,"e Desenvolvimento Tecnologico.")
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
	
		//**********CHD_INDCAO**********//
		cKey := "PCHD_INDCAP"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de capacitação de")
		aAdd( aHelpPor,"informática e inclusão digital.") 
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia")
		aAdd( aHelpPor,"do registro X470 - Capacitação")
		aAdd( aHelpPor,"de informática e inclusão digital.")
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDPJH**********//
		cKey := "PCHD_INDOJH"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de PJ habilitada no")
		aAdd( aHelpPor,"Repes, Recap, Padis,PATVD, Reidi,")
		aAdd( aHelpPor,"Repenec, Reicomp, Retaero,Recine,")
		aAdd( aHelpPor,"Resíduos Sólidos, Recopa, Copa")
		aAdd( aHelpPor,"do Mundo, Retid, REPNBL-Redes,")
		aAdd( aHelpPor,"Reif e Olimpíadas.")
		aAdd( aHelpPor,"A opção 'Sim' indica a existencia")
		aAdd( aHelpPor,"do registro X480 - Repes, Recap,")
		aAdd( aHelpPor,"Padis, PATVD, Reidi, Repenec,")
		aAdd( aHelpPor,"Reicomp, Retaero, Recine, Resíduos")
		aAdd( aHelpPor,"Sólidos,Recopa, Copa do Mundo,")
		aAdd( aHelpPor,"Retid, REPNBL-Redes,Reif e")
		aAdd( aHelpPor,"Olimpíadas.")
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//**********CHD_INDPOL**********//
		cKey := "PCHD_INDPOL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de polo industrial de")
		aAdd( aHelpPor,"Manaus e Amazônia. A opção 'Sim'")
		aAdd( aHelpPor,"indica a existencia do registro")
		aAdd( aHelpPor,"X490 - Pólo Industrial de Manaus")
		aAdd( aHelpPor,"e Amazônia Ocidental.")		
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		
		//**********CHD_INDZON**********//
		cKey := "PCHD_INDZON"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de zona de processamento")
		aAdd( aHelpPor,"de exportação. A opção 'Sim'")
		aAdd( aHelpPor,"indica a existencia do registro")
		aAdd( aHelpPor,"X500 - Zonas de Processamento de")
		aAdd( aHelpPor,"Exportação (ZPE).")		
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
	
		//**********CHD_INDARE**********//
		cKey := "PCHD_INDARE"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Deve representar neste campo o")
		aAdd( aHelpPor,"indicador de areas de livre")
		aAdd( aHelpPor,"comercio. A opção 'Sim' indica")
		aAdd( aHelpPor,"a existencia do registro")
		aAdd( aHelpPor,"X510 - Áreas de Livre Comércio.")
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
	Case "TAF1180/0052" $ cUpdate
		cKey := "PCFY_CNPJ"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"CNPJ da Investida no Brasil: Hipótese")
		aAdd( aHelpPor,"doart. 41, parágrafo único, da Instrução")
		aAdd( aHelpPor,"Normativa RFB nº")
		aAdd( aHelpPor,"1.520/2014.")
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCFY_NIF"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"NIF: Número de identificação fiscal de")
		aAdd( aHelpPor,"cada investida (“CNPJ” da investida no")
		aAdd( aHelpPor,"exterior).")
		aAdd( aHelpPor,"Observação: ")
		aAdd( aHelpPor,"1 – Caso a investida não possua NIF,")
		aAdd( aHelpPor," utilize '0000'")
		aAdd( aHelpPor,"2 – Para investidas de um mesmo país")
		aAdd( aHelpPor,"diferente do Brasil que não possuam ")
		aAdd( aHelpPor,"NIF, utilizar '0000', '0001',")
		aAdd( aHelpPor,"'0002', e assim por diante, conforme")
		aAdd( aHelpPor,"'a quantidade de investidas.")
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		// T0M
		cKey := "PT0M_FILIAL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Filial do Sistema")		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		Key := "PT0M_ID"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Número do documento.")		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		Key := "PT0M_NUMDOC"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Número do documento.")		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		Key := "PT0M_DATA"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Data da entrada ou da saída dos")
		aAdd( aHelpPor,"recursos.")		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		Key := "PT0M_HIST"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Histórico.")		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		Key := "PT0M_VLENT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Valor de entrada dos recursos.")		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		Key := "PT0M_VLSAI"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Valor de saída dos recursos.")		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		Key := "PT0M_SLDFIN"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor,"Saldo Final.")		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PT0M_STATUS"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o status" )
		aAdd( aHelpPor, "do registro:" )
		aAdd( aHelpPor, "" ) 
		aAdd( aHelpPor, "(Vazio) = Registro Novo" )
		aAdd( aHelpPor, "0 = Registro Válido" )
		aAdd( aHelpPor, "1 = Registro Inválido" )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		// CHF
		cKey := "PCHF_SUBAUX"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Código da Subconta Auxiliar Contábil" )
		aAdd( aHelpPor, "Analítica: Preenchido caso a pessoa " )
		aAdd( aHelpPor, "jurídia utilize as subcontas" ) 
		aAdd( aHelpPor, "auxiliares previstas nos art. 164," )
		aAdd( aHelpPor, "165, 167 e 168 da Instrução Normativa" )
		aAdd( aHelpPor, "RFB nº 1.515, de 24 de novembro" )
		aAdd( aHelpPor, "de 2014, alterados pela Instrução" )
		aAdd( aHelpPor, "Normativa RFB nº 1.575, de 27 de " )
		aAdd( aHelpPor, "julho de 2015." )

		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCHF_CUSAUX"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Código do Centro de Custos da Subconta " )
		aAdd( aHelpPor, "Auxiliar Contábil Analítica." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCHQ_PERPAR"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Percentual de Participação da Investidora Direta (%)" )
		aAdd( aHelpPor, "Exemplo: 60,00%" )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCHF_MTDCTL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o Método" )
		aAdd( aHelpPor, "de Controle da Subconta:" )
		aAdd( aHelpPor, "A)- É controlada por subconta vinculada" )
		aAdd( aHelpPor, "B)- É controlada por subconta vinculada, mas na" )
		aAdd( aHelpPor, "forma prevista nos §§ 3º e 4º do art." )
		aAdd( aHelpPor, "169 da Instrução Normativa RFB no" )
		aAdd( aHelpPor, "1.515/2014" )
		aAdd( aHelpPor, "C)- Não é controlada por subconta, mas" )
		aAdd( aHelpPor, "é controlada na forma prevista no § 5º" )
		aAdd( aHelpPor, "do art. 169 da Instrução Normativa RFB" )
		aAdd( aHelpPor, "no 1.515/2014" )
		aAdd( aHelpPor, "D)- Não é controlada por subconta" )
		aAdd( aHelpPor, "porque não haverá ajustes decorrentes" )
		aAdd( aHelpPor, "das diferenças na forma prevista nos" )
		aAdd( aHelpPor, "arts. 160 a 168, tais como nas" )
		aAdd( aHelpPor, "participações em coligadas e" )
		aAdd( aHelpPor, "controladas (art. 173 da Instrução" )
		aAdd( aHelpPor, "Normativa RFB no 1.515/2014) e nos" )
		aAdd( aHelpPor, "contratos de concessão de serviços" )
		aAdd( aHelpPor, "públicos (art. 174 da Instrução" )
		aAdd( aHelpPor, "Normativa RFB no 1.515/2014)" )
		aAdd( aHelpPor, "E)- Sem controles por subcontas" )
		aAdd( aHelpPor, "(diferença, se positiva, será" )
		aAdd( aHelpPor, "adicionada no lucro real ou, se" )
		aAdd( aHelpPor, "negativa, não poderá será excluída)" )
		aAdd( aHelpPor, "(Arts. 160 a 169, e art. 176, § 2o da" )
		aAdd( aHelpPor, "Instrução Normativa RFB no 1.515/2014)." )
		aAdd( aHelpPor, "F)- É controlada por subconta em" )
		aAdd( aHelpPor, "01/01/2015, nos termos do art. 176," )
		aAdd( aHelpPor, "§ 1o, III, da Instrução Normativa RFB" )
		aAdd( aHelpPor, "no 1.515/2014.RTT: Verificar linhas" )
		aAdd( aHelpPor, "e campos sobre RTT (retirar do leiaute 2)." )
		aAdd( aHelpPor, "Desabilitada para o anocalendário 2015." )
		aAdd( aHelpPor, "G) É controlada por subcontas vinculada e " )
		aAdd( aHelpPor, "auxiliar." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCHF_CODSUB"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código da" )
		aAdd( aHelpPor, "subconta vinculada contábil analítica." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCHF_CCUSUB"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Deve representar neste campo o código do" )
		aAdd( aHelpPor, "centro de custos da subconta vinculada" )
		aAdd( aHelpPor, "Contábil Analítica." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCHD_IDCSLL"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "PJ Sujeita à Alíquota da CSLL de 9% ou 17%" )
		aAdd( aHelpPor, "ou 20% em 31/12/2015:" )
		aAdd( aHelpPor, "1 – 9%" )
		aAdd( aHelpPor, "2 – 17%" )
		aAdd( aHelpPor, "3 – 20%" )
		aAdd( aHelpPor, "De acordo com o art. 1o da Lei no 13.169, " )
		aAdd( aHelpPor, "de 6 de outubro de 2015:" )
		aAdd( aHelpPor, "A Lei no 7.689, de 15 de dezembro de 1988," )
		aAdd( aHelpPor, "passa a vigorar com as seguintes alterações:" )
		aAdd( aHelpPor, "Art. 3o" )
		aAdd( aHelpPor, "..........................................." )
		aAdd( aHelpPor, "I - 20% (vinte por cento), no período compreendido" )
		aAdd( aHelpPor, "entre 1o de setembro de 2015 e 31 de dezembro" )
		aAdd( aHelpPor, "de 2018, e 15% (quinze por cento) a partir de 1o" )
		aAdd( aHelpPor, "de janeiro de 2019, no caso das pessoas jurídicas" )
		aAdd( aHelpPor, "de seguros privados, das de capitalização e das" )
		aAdd( aHelpPor, "referidas nos incisos I a VII e X do § 1o do art." )
		aAdd( aHelpPor, "1o da Lei Complementar no 105, de 10 de janeiro de 2001;" )
		aAdd( aHelpPor, "II - 17% (dezessete por cento), no período compreendido" )
		aAdd( aHelpPor, "entre 1o de outubro de 2015 e 31 de dezembro de 2018," )
		aAdd( aHelpPor, "e 15% (quinze por cento) a partir de 1o de janeiro de" )
		aAdd( aHelpPor, "2019, no caso das pessoas jurídicas referidas no" )
		aAdd( aHelpPor, "inciso IX do § 1º do art. 1º da Lei Complementar" )
		aAdd( aHelpPor, "nº 105, de 10 de janeiro de 2001;" )
		aAdd( aHelpPor, "III - 9% (nove por cento), no caso das demais" )
       aAdd( aHelpPor, "pessoas jurídicas" )		
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		//CGM
		cKey := "PCGM_VLRMTR"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Remuneração do Trabalho: Valor dos rendimentos " )
		aAdd( aHelpPor, "pagos e escriturados, nos livros da escrituração" )
		aAdd( aHelpPor, "contábil ou no livro Caixa, a título de" )
		aAdd( aHelpPor, "remuneração a dirigentes pela prestação de" )
		aAdd( aHelpPor, "serviços, ou quaisquer outros pagamentos, tais como:" )
		aAdd( aHelpPor, "pró-labore e aluguéis. Esses valores" )
		aAdd( aHelpPor, "sujeitam-se à incidência do imposto de renda" )
		aAdd( aHelpPor, "na fonte e na declaração de rendimentos" )
		aAdd( aHelpPor, " dos beneficiários" )

		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCGM_VLLCDV"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Lucros/Dividendos: Valor dos lucros" )
		aAdd( aHelpPor, "e dividendos efetivamente pagos no ano-calendário" )
		aAdd( aHelpPor, "a sócios ou a titular de empresa individual." )
		aAdd( aHelpPor, "remuneração a dirigentes pela prestação de" )
		aAdd( aHelpPor, "serviços, ou quaisquer outros pagamentos, tais como:" )
		aAdd( aHelpPor, "pró-labore e aluguéis. Esses valores" )
		aAdd( aHelpPor, "sujeitam-se à incidência do imposto de renda" )
		aAdd( aHelpPor, "na fonte e na declaração de rendimentos" )
		aAdd( aHelpPor, " dos beneficiários" )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCGM_JURCAP"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Juros Sobre o Capital Próprio: Valor" )
		aAdd( aHelpPor, "dos juros pagos ou creditados a titular," )
		aAdd( aHelpPor, "ou a sócios ou acionistas, a título de remuneração" )
		aAdd( aHelpPor, "do capital próprio, antes de deduzido" )
		aAdd( aHelpPor, "o imposto de renda na fonte, em" )
		aAdd( aHelpPor, "conformidade com o disposto no" )
		aAdd( aHelpPor, "art. 9o da Lei no 9.249, de 1995." )
		
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCGM_VLDMRD"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "Demais Rendimentos: Valor antes da dedução" )
		aAdd( aHelpPor, "do imposto de renda retido na fonte, dos demais" )
		aAdd( aHelpPor, "rendimentos pagos ou creditados a sócios," )
		aAdd( aHelpPor, "a acionistas ou a titular de empresa" )
		aAdd( aHelpPor, "individual, inclusive os lucros e dividendos" )
		aAdd( aHelpPor, "Informar, também, o valor dos  rendimentos pagos" )
		aAdd( aHelpPor, "a sócios ou a titular de empresa individual" )
		aAdd( aHelpPor, "que ultrapassou a base de cálculo" )
		aAdd( aHelpPor, "do imposto, deduzido somente do" )
		aAdd( aHelpPor, "imposto de renda retido na fonte." )
				
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
		
		cKey := "PCGM_VLIRRT"
		aHelpPor	:=	{}
		aHelpEng	:=	{}
		aHelpSpa	:=	{}
		lUpdate	:=	.F.

		aAdd( aHelpPor, "IR Retido na Fonte: Valor do imposto" )
		aAdd( aHelpPor, "de renda retido na fonte por ocasião" )
		aAdd( aHelpPor, "do pagamento de lucros ou" )
		aAdd( aHelpPor, "dividendos não abrangidos" )
		aAdd( aHelpPor, "pela isenção, e sobre os demais" )
		aAdd( aHelpPor, "rendimentos pagos a dirigentes, a sócios, a" )
		aAdd( aHelpPor, "acionistas ou a titular de empresa individual" )
				
		lUpdate := .T.

		PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )

EndCase

Return( .T. )

//-----------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Verifica se a empresa pode ser acessada de forma excluiva.

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	  Nil

@return  lOpen	    Define se a empresa pode ser aberta em modo exclusivo
@obs	   			
/*/
//----------------------------------------------------------------------
Static Function MyOpenSM0Ex()

	Local lOpen 	:= .F. 
	Local nLoop 	:= 0 
	Local nVezes 	:= 20
	
	For nLoop := 1 To nVezes
		dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
		If !Empty( Select( "SM0" ) ) 
			lOpen := .T. 
			dbSetIndex("SIGAMAT.IND") 
			Exit	
		EndIf
		Sleep( 500 ) 
	Next nLoop 
	
	If !lOpen
		MsgAlert(STR0013) //"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	EndIf       
	                          
Return( lOpen )


//-----------------------------------------------------------------------
/*/{Protheus.doc} FDescUpd
Retorna a Descricao de todos Updates

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0 

@param	   cUpdate	Nome do Update que deve ser executado.

@return   aRet		Array com as informaçoes dos UPDATES.
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function FDescUpd()

	Local aRet			:= {}
	Local nX 			:= 0
	Local aList 		:= {}
	
/*  +------------------------------------------------------------------------+
    |   Estrutura do Array aRet:         									 | 	                    
    |																		 | 
    | aRet[01] - (C) Numero sequencial conforme implementado.            	 |
    | aRet[02] - (C) Nome da Function                                    	 |
    | aRet[03] - (C) Descritivo do Update                               	 |
    | aRet[04] - (L) Situacao para determinar se o Update ja foi executado   |
    | aRet[05] - (C) Numero do Chamado									     |                           
    +------------------------------------------------------------------------+*/
 	
 	aAdd( aRet, { "1"		, "TAF1180/0001"	, STR0014	, VldExec( "TAF1180/0001" )	, "TSKWTU" } ) //"Alterado nome do fonte associado a consulta padrão CHD"
	aAdd( aRet, { "2"		, "TAF1180/0002"	, STR0116	, VldExec( "TAF1180/0002" ) , "TSSF02" } ) //"Correção na validação e propriedade vizualização do campo CAX_ID"
	aAdd( aRet, { "3"		, "TAF1180/0003"	, STR0125	, VldExec( "TAF1180/0003" ) , "TSSBUW" } ) //"Correção na consulta padrão para exibição dos modelos fiscais."
	aAdd( aRet, { "4"		, "TAF1180/0004"	, STR0117	, VldExec( "TAF1180/0004" ) , "TSXKRO" } ) //"Correção de campos inconsistentes no Bloco M da ECF, no Cadastro do Registro M030."
	aAdd( aRet, { "5"		, "TAF1180/0005"	, STR0127	, VldExec( "TAF1180/0005" ) , "TSSBL0" } ) //"Atualização para atender o Manual de Orientação da ECF de Maio 2015."
	aAdd( aRet, { "6"		, "TAF1180/0006"	, STR0150	, .T.							, "TSZCAQ" } ) //"Alteração no índice 2 da tabela CFQ para atender o Manual de Orientação da ECF 05/2015" 
	aAdd( aRet, { "7"		, "TAF1180/0007"	, STR0129	, VldExec( "TAF1180/0007" )	, "TSZMZS" } ) //"Correção dos relacionamentos do ECF, referente a tabela C1O."
	aAdd( aRet, { "8"		, "TAF1180/0008"	, STR0134	, VldExec( "TAF1180/0008" ) , "TTAUCK" } ) //"Correção de erro na consulta padrão 'Tipos de Bairro'"
	aAdd( aRet, { "9"		, "TAF1180/0009"	, STR0133	, VldExec( "TAF1180/0009" )	, "TSZGHN" } ) //"Remoção do botão de inclusão/alteração da consulta padrão CZV"
	aAdd( aRet, { "10"	, "TAF1180/0010"	, STR0143	, VldExec( "TAF1180/0010" )	, "TTBRHO" } ) //"Correção da consulta padrão do campo CM4_TRABAL e a inicialização padrão do campo CM4_DTRABA na rotina de Aviso Prévio."                        
	aAdd( aRet, { "11"	, "TAF1180/0011"	, STR0145	, VldExec( "TAF1180/0011" ) , "TTBRIX" } ) //"Correção na inclusão das notas de entrada e saída."
	aAdd( aRet, { "12"	, "TAF1180/0012"	, STR0146	, VldExec( "TAF1180/0012" )	, "TTCF91" } ) //"Adequação do Tamanho do campo 'C1E_CODFIL' utilizado no relacionamento com as tabelas compartilhadas."
	aAdd( aRet, { "13"	, "TAF1180/0013"	, STR0147	, VldExec( "TAF1180/0013" )	, "TTBLFM" } ) //"Ajuste na descrição, tamanho e casas decimais do campo CFV_TXJUR."
	aAdd( aRet, { "14"	, "TAF1180/0014"	, STR0148	, VldExec( "TAF1180/0014" )	, "TTBVVU" } ) //"Alteração nos campos CHD_OPTRTT e CDH_DIFFCO para não obrigatórios."
	aAdd( aRet, { "15"	, "TAF1180/0015"	, STR0149	, VldExec( "TAF1180/0015" )	, "TTCKYR" } ) //"Ajuste na validação de chave única da tabela CFQ ."
	aAdd( aRet, { "16"	, "TAF1180/0016"	, STR0128	, VldExec( "TAF1180/0016" )	, "TTCKYR" } ) //"Alteração no índice 2 da tabela CFQ para atender o Manual de Orientação da ECF 05/2015" 	
	aAdd( aRet, { "17"	, "TAF1180/0017"	, STR0151	, VldExec( "TAF1180/0017" )	, "TTBDLZ" } ) //"Inclusão do parâmetro MV_AUTCMT para definir quantidade de threads utilizadas na atualização das autocontidas"
	aAdd( aRet, { "18"	, "TAF1180/0018"	, STR0144	, VldExec( "TAF1180/0018" )	, "TTBRQR" } ) //"Inclusão do parâmetro MV_AUTCMT para definir quantidade de threads utilizadas na atualização das autocontidas"
	aAdd( aRet, { "19"	, "TAF1180/0019"	, STR0152	, VldExec( "TAF1180/0019" ) , "TTCW09" } ) //"Alteração do tamanho do pergunte TAFINTEG (Alias ERP) de 10 para 20."
	aAdd( aRet, { "20"	, "TAF1180/0020"	, STR0153	, VldExec( "TAF1180/0020" )	, "TTGOP1" } ) //"Correção de inicialização padrão dos campos de Conta Referencial."
	aAdd( aRet, { "21"	, "TAF1180/0021"	, STR0154	, VldExec( "TAF1180/0021" )	, "TTGIAC" } ) //"Ajuste cadastro Registro M010 da ECF."
	aAdd( aRet, { "22"	, "TAF1180/0022"	, STR0155	, VldExec( "TAF1180/0022" ) , "TTEOS2" } ) //"Correção de Obrigatoriedade dos campos 'Saldo Ini.' e 'Saldo Fin.' no cadastro do Bloco L da ECF. "
	aAdd( aRet, { "23"	, "TAF1180/0023"	, STR0156	, VldExec( "TAF1180/0023" )	, "TTFFCE" } ) //"Correção no tamanho e casas decimais dos campos 'CAY_TXJUR', 'CAY_TXJMIN' e 'CAY_TXJMAX'."															
	aAdd( aRet, { "24"	, "TAF1180/0024"	, STR0158	, VldExec( "TAF1180/0024" ) , "TTETQZ" } ) //"Alteração da obrigatoriedade dos campos do ECF, referente aos registros M300 e M350 (LANÇAMENTOS DA PARTE A DO e-LACS)."
	aAdd( aRet, { "25"	, "TAF1180/0025"	, STR0159	, VldExec( "TAF1180/0025")	, "TTFOTR" } ) //"Correção no Inicializador Padrão do campo 'CGV_INDEST' com o valor '1'."
	aAdd( aRet, { "26"	, "TAF1180/0026"	, STR0160	, VldExec( "TAF1180/0026" )	, "TTGN09" } ) //"Retira a obrigatoriedade do campo CAF_VLRSLF"
	aAdd( aRet, { "27"	, "TAF1180/0027"	, STR0161	, VldExec( "TAF1180/0027" )	, "TTHJGV" } ) //"Nova tabela autocontida( Tributos envolvidos no Planejamento Tributário ) – Layout ECF Agosto/2015"
	aAdd( aRet, { "28"	, "TAF1180/0028"	, STR0169	, VldExec( "TAF1180/0028" ) , "TTF290" } ) //"Criação do campo CFK_PERIOD e índice 3 na tabela CFK"
	aAdd( aRet, { "29"	, "TAF1180/0029"	, STR0170	, VldExec( "TAF1180/0029" ) , "TTJDC1" } ) //"Ajuste para desabilitar as opções Incluir e Alterar na consulta padrão de Parâmetros de Abertura ECF (CHD)"
	aAdd( aRet, { "30"	, "TAF1180/0030"	, STR0168	, VldExec( "TAF1180/0030" )	, "TTHJC5" } ) //"Atualização para atender o Manual de Orientação da ECF de Agosto 2015 - Parte I - Alteração de registros existentes."
	aAdd( aRet, { "31"	, "TAF1180/0031"	, STR0173	, VldExec( "TAF1180/0031" )	, "TTGYSW" } ) //"Ajusta validação de chave unica no cadastro de signatarios"   
	aAdd( aRet, { "32"	, "TAF1180/0032"	, STR0174	, VldExec( "TAF1180/0032" )	, "TTHCN3" } ) //"Alteração nos campos CEH_SALINI e CEH_SALFIN para não obrigatórios."
	aAdd( aRet, { "33"	, "TAF1180/0033"	, STR0175	, VldExec( "TAF1180/0033" )	, "TTLL81" } ) //"Alteração do tamanho, formato e casas decimais dos campos CGQ_QUOTIS e CGQ_QUOTA."
	aAdd( aRet, { "34"	, "TAF1180/0034"	, STR0172	, VldExec( "TAF1180/0034" )	, "TTHJIM" } ) //"Atualização para atender o Manual de Orientação da ECF de Agosto 2015 - Parte II. - Novos registros"
	aAdd( aRet, { "35"	, "TAF1180/0035"	, STR0176	, VldExec( "TAF1180/0035" )	, "TTMWG1" } ) //"Alteração no índice 2 da tabela CEM contemplando o campo CEM_NOMEMP para que esse faça parte da chave. E também alteração no VALID dos campos CEM_CNPJ e CEM_NOMEMP."
	aAdd( aRet, { "36"	, "TAF1180/0036"	, STR0177	, VldExec( "TAF1180/0036" )	, "TTLRUT" } ) //"Ajuste de Indicador de Saldo da Demonstração do Resultado Líquido no Período Fiscal, Registro L300 da ECF."
	aAdd( aRet, { "37"	, "TAF1180/0037"	, STR0178	, VldExec( "TAF1180/0037" )	, "TTCQLM" } ) //"Correção da inicialização padrão dos campos de descrição da consulta padrão."
	aAdd( aRet, { "38"	, "TAF1180/0038"	, STR0183	, VldExec( "TAF1180/0038" )	, "TTSHHN" } ) //"Alteração do tamanho, formato e casas decimais dos campos CGP_PERTOT e CGP_PERVOT.","Alteração do tamanho, formato e casas decimais dos campos CGP_PERTOT e CGP_PERVOT."
	aAdd( aRet, { "39"	, "TAF1180/0039"	, STR0180	, VldExec( "TAF1180/0039" )	, "TTYDE7" } ) //"Atualização do evento S-1070 do eSocial conforme Layout 2.1" 
	aAdd( aRet, { "40"	, "TAF1180/0040"	, STR0181	, VldExec( "TAF1180/0040" )	, "TTYDE7" } ) //"Atualização do evento S-1005 do eSocial conforme Layout 2.1"
	aAdd( aRet, { "41"	, "TAF1180/0041"	, STR0182	, VldExec( "TAF1180/0041" )	, "TTYDE7" } ) //"Atualização do evento S-1010 do eSocial conforme Layout 2.1"	                    		                    
	aAdd( aRet, { "42"	, "TAF1180/0042"	, STR0179	, VldExec( "TAF1180/0042" ) , "TTYDE7" } ) //"Atualização do evento S-1020 do eSocial conforme Layout 2.1."
	aAdd( aRet, { "43"	, "TAF1180/0043"	, STR0185	, VldExec( "TAF1180/0043" ) , "TTYDE7" } ) //Atualização dos Combobox do TAF																																																																								
	aAdd( aRet, { "44"	, "TAF1180/0044"	, STR0186	, VldExec( "TAF1180/0044" ) , "TTYDE7" } ) //Atualização do Gerenciador de Integração do TAF
	aAdd( aRet, { "45"	, "TAF1180/0045"	, STR0187	, VldExec( "TAF1180/0045" ) , "TTYDE7" } ) //Exclusão de índices duplicados ( tabelas C46 e C49 )
	aAdd( aRet, { "46"	, "TAF1180/0046"	, STR0190	, VldExec( "TAF1180/0046" ) , "TUDHB5" } ) //Criação de Índice de busca por nome no cadastro de trabalhador com / sem vínculo
	aAdd( aRet, { "47"	, "TAF1180/0047"	, STR0194	, VldExec( "TAF1180/0047" )	, "TUMUPZ" } ) //"Criação de campos para controle de entregas do Plano de Contas, Plano de Contas Referencial e Centro de Custos"
	aAdd( aRet, { "48"	, "TAF1180/0048"	, STR0197	, VldExec( "TAF1180/0048" )	, "TUMULN" } ) //"Criação do parâmetro de alteração manual dos processos de integração do TAF"
	aAdd( aRet, { "49"	, "TAF1180/0049"	, STR0199	, VldExec( "TAF1180/0049" )	, "TTNUYQ" } ) //"Correção dos Helps dos campos no cadastro de paramentros de abertura"
	aAdd( aRet, { "50"	, "TAF1180/0050"	, STR0201	, VldExec( "TAF1180/0050" )	, "TUQGQS" } ) //"Correção dos Helps dos campos no cadastro de paramentros de abertura"
	aAdd( aRet, { "51"	, "TAF1180/0051"	, STR0202	, VldExec( "TAF1180/0051" )	, "TURMQ4" } ) //"CORREÇÃO TAMANHO DO CAMPO"	
	aAdd( aRet, { "52"	, "TAF1180/0052"	, STR0203	, VldExec( "TAF1180/0052" )	, "TTZUL0" } ) //"Atualização de laiaute ECF"
	aAdd( aRet, { "53"	, "TAF1180/0053"	, STR0204	, VldExec( "TAF1180/0053" )	, "TUSMYN" } ) //"Alterado a obrigatoriedade do campo CEV_VLRPTB para NÃO OBRIGATÓRIO.
	aAdd( aRet, { "54"	, "TAF1180/0054"	, STR0205	, VldExec( "TAF1180/0054" )	, "TUSNAF" } ) //"Alterado tratamento para que seja possível cadastrar mais de um sócio mesma data de inclusão no quadro societário com o tipo de pessoa jurídica. "
	aAdd( aRet, { "55"	, "TAF1180/0055"	, STR0206	, VldExec( "TAF1180/0055" )	, "TUVICY" } ) //"Alteração tamanho do campo c23_ufdes, pois o id tamanho 6 o campo estava com 2"
	aAdd( aRet, { "56"	, "TAF1180/0056"	, STR0207	, VldExec( "TAF1180/0056" )	, "TUWBTO" } ) //"Alterando as tabelas CAX,CAL,CAJ e CAR, para que se tornem compartilhadas padrão TAF"
	aAdd( aRet, { "57"	, "TAF1180/0057"	, STR0209	, VldExec( "TAF1180/0057" )	, "TUXVXI" } ) //"Ajuste dos campos de valor tabela CEV, para que não sejam obrigatórios."	
	aAdd( aRet, { "58"	, "TAF1180/0058"	, STR0210	, VldExec( "TAF1180/0058" )	, "TV7832" } ) //"Ajuste do X2_ROTINA das tabelas CAL,CAR,CAJ e CAX"
	aAdd( aRet, { "59"	, "TAF1180/0059"	, STR0211	, VldExec( "TAF1180/0059" )	, "TUZQU7" } ) //"Ajuste do X2_ROTINA das tabelas CAL,CAR,CAJ e CAX"		
	aAdd( aRet, { "60"	, "TAF1180/0060"	, STR0212	, VldExec( "TAF1180/0060" )	, "TVCPJ7" } ) //"Alterado o tamanho do campo C0Q_CODIGO ( Cadastro de Veiculos ) para 8"
	aAdd( aRet, { "61"	, "TAF1180/0061"	, STR0214	, VldExec( "TAF1180/0061" )	, "TTNVBG" } ) //"Criadas as consultas padrões CFRLAC e CFRLAL para o bloco M030 da ECF"
	aAdd( aRet, { "62"	, "TAF1180/0062"	, STR0215	, VldExec( "TAF1180/0062" )	, "TTNVBG" } ) //"Vinculando campos do M030 com as consultas novas criadas (CFRLAC e CFRLAL)"
	aAdd( aRet, { "63"	, "TAF1180/0063"	, STR0217	, VldExec( "TAF1180/0063" )	, "TVHXBA" } ) //"Voltando o compartilhamento da tabela CAR de "C" para exclusivo.
	aAdd( aRet, { "64"	, "TAF1180/0064"	, STR0218	, VldExec( "TAF1180/0064" )	, "TVMIS0" } ) //"Retornando os campos CEC_SUBTOT, CEC_PFUNRE e CEC_VFUNRE
	aAdd( aRet, { "65"	, "TAF1180/0065"	, STR0219	, VldExec( "TAF1180/0065" )	, "TVMJIG" } ) //"Alteração do Índicie 2 na tabela CGH para considerar o código do CNAE"
	aAdd( aRet, { "66"	, "TAF1180/0066"	, STR0220	, VldExec( "TAF1180/0066" )	, "TVJDKT" } ) //"Alteração do índice único da tabela CHH para considerar o código da conta"
	aAdd( aRet, { "67"	, "TAF1180/0067"	, STR0221	, VldExec( "TAF1180/0067" )	, "TVHOCJ" } ) //"Alteração do gatilho da UF de Embarque(CF4_UFEMBQ) do cadastro de informações do documento de exportação"
	aAdd( aRet, { "68"	, "TAF1180/0068"	, STR0222	, VldExec( "TAF1180/0068" )	, "TVNVQU" } ) //AJUSTE DA OBRIGATORIEDADE DOS CAMPOS PERCENTUAIS VOTANTES E TOTAL TABELA CGM
	aAdd( aRet, { "69"	, "TAF1180/0069"	, STR0223	, VldExec( "TAF1180/0069" )	, "TVQNNT" } ) //Ajuste do campo CH6_CODIGO, para as novas autocontidas
	aAdd( aRet, { "70"	, "TAF1180/0070"	, STR0224	, VldExec( "TAF1180/0070" )	, "TWCNSX" } ) //"Alterações para tabelas do eSocial e tabelas cadastrais da Apuração IRPJ/CSLL"
	aAdd( aRet, { "71"	, "TAF1180/0071"	, STR0228	, VldExec( "TAF1180/0071" )	, "MSERV-4058" } ) //"Ajuste de errorlog ao utilizar o checkdupl indice incorreto.
	aAdd( aRet, { "72"	, "TAF1180/0072"	, STR0227	, VldExec( "TAF1180/0072" )	, "S-2200" } ) //"Alteração para as tabelas do cadastro do trabalhador"
	aAdd( aRet, { "73"	, "TAF1180/0073"	, STR0229	, VldExec( "TAF1180/0073" )	, "DSERTAF1-134" } ) //"Ajustes do Cadastro de Documento de Arrecadação para o Projeto de Apuração IRPJ/CSLL"	
	aAdd( aRet, { "74"	, "TAF1180/0074"	, STR0230	, VldExec( "TAF1180/0074" )	, "DSERTAF2-53" } ) //"Atualizações eSocial 2.2.02"
	aAdd( aRet, { "75"	, "TAF1180/0075"	, STR0231	, VldExec( "TAF1180/0075" )	, "DSERCTR1-655" } ) // Atualizações Leiaute3 ECF
	aAdd( aRet, { "76"	, "TAF1180/0076"	, STR0232	, VldExec( "TAF1180/0076" )	, "DSERTAF2-399" } ) // Atualizações eSocial Junho/2017
	aAdd( aRet, { "77"	, "TAF1180/0077"	, STR0233	, VldExec( "TAF1180/0077" )	, "DSERTAF2-399" } ) // Ajustes nas tabelas do TAF
	aAdd( aRet, { "78"	, "TAF1180/0078"	, STR0234	, VldExec( "TAF1180/0078" )	, "DSERTAF1-1150" } ) // Incluido índices na tabela C8R
	aAdd( aRet, { "79"	, "TAF1180/0079"	, STR0235	, VldExec( "TAF1180/0079" )	, "DSERTAF2-538" } ) // "Ajuste no campo Filial SCP do Cadastro do bloco de Abertura da ECF"

	For nX := 1 To Len(aRet)
	
		AAdd( aList, {	.F.,;
						aRet[nX][2],;
						aRet[nX][3],;
						IF(aRet[nX][4], STR0015, STR0016),; //Executado###Pendente
						aRet[nX][5] } )
	Next

Return(aList)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldExec

Verifica se determinado Update já foi aplicado.

@Param		cUpdate	-	Código do Update

@Return	lRet		-	Indica se o Update já foi aplicado

@Author	Felipe C. Seolin
@Since		03/09/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function VldExec( cUpdate )

Local lRet	:=	.F.

Do Case

	Case "TAF1180/0001" $ cUpdate
	
		if ( AllTrim( Posicione( "SXB", 1, PadR( "CHD", 6 ) + "9", "XB_CONTEM" ) ) == "TAFA372" )
			lRet := .T.
		endif
	
	Case "TAF1180/0002" $ cUpdate
	
		if Empty( AllTrim( Posicione( "SX3", 2, "CAX_ID", "X3_VALID" ) ) )
			lRet := .T.
		endif
	
	Case "TAF1180/0003" $ cUpdate
	
		if ( AllTrim( Posicione( "SXB", 1, PadR( "C01", 6 ) + "6", "XB_CONTEM" ) ) == "@#xFunFilSXB()" )
			lRet := .T.
		endif

	Case "TAF1180/0004" $ cUpdate

		If	AllTrim( Posicione( "SX3", 2, "CEP_DCTA", "X3_RELACAO" ) ) == 'Iif(!INCLUI .and. !Empty(CEP->CEP_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEP->CEP_IDCTA,"CFR_DCODCT"),"")' .and.;
			AllTrim( Posicione( "SX3", 2, "CEP_DCTA", "X3_RESERV" ) ) == "’A" .and.;
			AllTrim( Posicione( "SX3", 2, "CEP_DCTACP", "X3_ORDEM" ) ) == "10"
			lRet := .T.
		EndIf

	Case "TAF1180/0005" $ cUpdate
	
		if ( AllTrim( Posicione( "SX3", 2, "CHD_TIPESC", "X3_CBOX" ) ) == "1=Livro Caixa ou Sem Escrituração ou Não obrigadas a entregar a ECD;2=Contábil" )
			lRet := .T.
		endif
	
	Case "TAF1180/0007" $ cUpdate
	
		//************************************
	    //----- Verificar se as expressões do contra domínio existem
	    //----- Exp. C. Dominio: CHS_CTA|CEP_CTA|CET_CTA|CET_CTACP|CEV_CTA
	    //************************************
	    IF (!(Posicione( "SX9", 2, "CEPC1O", "X9_EXPDOM" )=='CEP_CTA') .OR. ;
	     !(Posicione( "SX9", 2, "CHSC1O", "X9_EXPDOM" )=='CHS_CTA') .OR. ;
	     !(Posicione( "SX9", 2, "CETC1O", "X9_EXPDOM" )=='CET_CTA') .OR. ;
	     !(Posicione( "SX9", 2, "CETC1O", "X9_EXPDOM" )=='CET_CTACP') .OR. ;
	     !(Posicione( "SX9", 2, "CETC1O", "X9_EXPDOM" )=='CEV_CTA')) 
	 			lRet = .T.
		Endif
		
	Case "TAF1180/0008" $ cUpdate
	
		if ( AllTrim( Posicione( "SIX", 1, "C863", "CHAVE" ) ) == "C86_FILIAL+C86_DESCRI" )
			lRet := .T.
		endif
	
	Case "TAF1180/0009" $ cUpdate
	
		iF !Posicione( "SXB", 1,PadR("CZV",Len(SXB->XB_ALIAS))+"30101", "XB_CONTEM" )=='CZV'
			lRet := .T.
		endif
	
	Case "TAF1180/0010" $ cUpdate
	
		if ( AllTrim( Posicione( "SX3", 2, "CM4_DTRABA", "X3_RELACAO" ) ) == "XFUNRelac(48,'CM4_TRABAL')" ) .AND. ( AllTrim( Posicione( "SX3", 2, "CM4_TRABAL", "X3_F3" ) ) == "C9VA" ) .AND. ( AllTrim( Posicione( "SX7", 1, "CM4_TRABAL001", "X7_REGRA" ) ) == "C9V->(AllTrim(C9V_CPF)+' - '+C9V_NOME)" )
			lRet := .T.
		endif
	
	Case "TAF1180/0011" $ cUpdate
	
		if ( AllTrim( Posicione( "SX3", 2, "C3M_DCODMO", "X3_RELACAO" ) ) == "XFUNRelac(44,'C3M_CODMOD')" ) .AND. ( Alltrim( Posicione( "SX3", 2, "C20_DCODMO", "X3_RELACAO") ) == "XFUNRelac(44,'C20_CODMOD')")
			lRet := .T.
		endif
	
	Case "TAF1180/0012" $ cUpdate
	
		if ( Posicione( "SX3", 2, "C1E_CODFIL", "X3_TAMANHO" )  == 40 )
			lRet := .T.
		endif
	
	Case "TAF1180/0013" $ cUpdate
	
		if Posicione( "SX3", 2, "CFV_TXJUR", "X3_TAMANHO" )  == 16 .AND. Posicione( "SX3", 2, "CFV_TXJUR", "X3_DECIMAL" )  == 2
			lRet := .T.
		endif
	
	Case "TAF1180/0014" $ cUpdate
	
		if Posicione( "SX3", 2, "CHD_OPTRTT", "X3_RESERV" ) == "„€" .AND. Posicione( "SX3", 2, "CHD_DIFFCO", "X3_RESERV" ) == "„€"
			lRet := .T.
		endif
	
	Case "TAF1180/0015" $ cUpdate
	
		if AllTrim( Posicione( "SX3", 2, "CFQ_TIPEXT", "X3_CBOX" ) ) == "1=Rendimentos Recebidos;2=Pagamentos"
			lRet := .T.
		endif
	
	Case "TAF1180/0016" $ cUpdate
	
		if ( AllTrim( Posicione( "SIX", 1, "CFQ2", "CHAVE" ) ) == "CFQ_FILIAL+DTOS(CFQ_PERIOD)+CFQ_TIPEXT+CFQ_PAIS+CFQ_FORMA+CFQ_NATOPE" )
			lRet := .T.
		endif
	
	Case "TAF1180/0017" $ cUpdate
	
		if IIf(SX6->(MsSeek(Replicate(' ', Len(cFilAnt)) + "MV_AUTCMT")),.T.,.F.)
			lRet := .T.
		endif
	
	Case "TAF1180/0018" $ cUpdate
	
		if ( AllTrim( Posicione( "SX3", 2, "CMC_DTRABA", "X3_RELACAO" ) ) == "XFUNRelac(48,'CMC_TRABAL')" ) .AND. ( AllTrim( Posicione( "SX3", 2, "CMC_TRABAL", "X3_F3" ) ) == "C9VA" ) .AND. ( AllTrim( Posicione( "SX7", 1, "CMC_TRABAL001", "X7_REGRA" ) ) == "C9V->(AllTrim(C9V_CPF)+' - '+C9V_NOME)")
			lRet := .T.
		endif
	
	Case "TAF1180/0019" $ cUpdate
	
		if Posicione( "SX1", 1, "TAFINTEG  03", "X1_TAMANHO" ) == 20
			lRet := .T.
		endif
	
	Case "TAF1180/0020" $ cUpdate
	
		if	( AllTrim( Posicione( "SX3", 2, "CAQ_CODCTA", "X3_RELACAO" ) ) == "TAFIniPad(CAQ->CAQ_IDCODC)" .AND.;
		 	AllTrim( Posicione( "SX3", 2, "CAT_CODCTA", "X3_RELACAO" ) ) == "TAFIniPad(CAT->CAT_IDCODC)"  .AND.;
		 	AllTrim( Posicione( "SX3", 2, "CH5_CTAREF", "X3_RELACAO" ) ) == "TAFIniPad(CH5->CH5_IDCTAR)"  .AND.;
		 	AllTrim( Posicione( "SX3", 2, "CAE_CTAREF", "X3_RELACAO" ) ) == "TAFIniPad(CAE->CAE_IDCTAR)"  .AND.;
		 	AllTrim( Posicione( "SX3", 2, "CAG_CTAREF", "X3_RELACAO" ) ) == "TAFIniPad(CAG->CAG_IDCTAR)"  .AND.;
		 	AllTrim( Posicione( "SX3", 2, "CEH_CODCTA", "X3_RELACAO" ) ) == "TAFIniPad(CEH->CEH_IDCODC)"  .AND.;
		 	AllTrim( Posicione( "SX3", 2, "CHE_CODCTA", "X3_RELACAO" ) ) == "TAFIniPad(CHE->CHE_IDCODC)"  .AND.;
		 	AllTrim( Posicione( "SX3", 2, "CEZ_CODCTA", "X3_RELACAO" ) ) == "TAFIniPad(CEZ->CEZ_IDCODC)"  .AND.;
		 	AllTrim( Posicione( "SX3", 2, "CHG_CODIGO", "X3_RELACAO" ) ) == "TAFIniPad(CHG->CHG_IDCODC)" )
		 													
		 		lRet :=	.T.
		 endif
		
	Case "TAF1180/0021" $ cUpdate

		If AllTrim( Posicione( "SIX", 1, "CFR2", "CHAVE" ) ) == "CFR_FILIAL+DTOS(CFR_PERIOD)+CFR_CODCTA+CFR_TRIBUT"
			lRet := .T.
		EndIf

	Case "TAF1180/0022" $ cUpdate
	
		if	( AllTrim( Posicione( "SX3", 2, "CAQ_SALFIN", "X3_RESERV" ) ) == "„€" .AND.;
			AllTrim( Posicione( "SX3", 2, "CAQ_SALINI", "X3_RESERV" ) ) == "„€"  .AND.; 
			AllTrim( Posicione( "SX3", 2, "CAT_SALFIN", "X3_RESERV" ) ) == "„€" )
			
			lRet := .T.
		endif											
	
	Case "TAF1180/0023" $ cUpdate
	
		if	Posicione( "SX3", 2, "CAY_TXJUR", "X3_TAMANHO" )  == 16 .AND. Posicione( "SX3", 2, "CAY_TXJUR", "X3_DECIMAL" )  == 2	.AND.;
			Posicione( "SX3", 2, "CAY_TXJMIN", "X3_TAMANHO" )  == 16 .AND. Posicione( "SX3", 2, "CAY_TXJMIN", "X3_DECIMAL" )  == 2 .AND.;
			Posicione( "SX3", 2, "CAY_TXJMAX", "X3_TAMANHO" )  == 16 .AND. Posicione( "SX3", 2, "CAY_TXJMAX", "X3_DECIMAL" )  == 2
			
			lRet := .T.
		endif
	
	Case "TAF1180/0024" $ cUpdate
	
		if AllTrim( Posicione( "SX3", 2, "CHR_CODLAN", "X3_RESERV" ) ) == "„€"
			lRet := .T.
		endif
	
	Case "TAF1180/0025" $ cUpdate

		If AllTrim( Posicione( "SX3", 2, "CGV_INDEST", "X3_RELACAO" ) ) == "1"
			lRet := .T.
		EndIf

	Case "TAF1180/0026" $ cUpdate
	
		if Posicione( "SX3", 2, "CAF_VLRSLF", "X3_RESERV" )  == "„€"
			lRet := .T.
		endif
	
	Case "TAF1180/0027" $ cUpdate

		If SXB->( MsSeek( PadR( "T26", Len( SXB->XB_ALIAS ) ) + "2" + "01" + "02" ) )
			lRet := .T.
		EndIf

	Case "TAF1180/0028" $ cUpdate
	
		if AllTrim( Posicione( "SX3", 2, "CFK_PERIOD", "X3_CAMPO" ) ) == "CFK_PERIOD"
			lRet := .T.
		endif
	
	Case "TAF1180/0029" $ cUpdate

		If AllTrim( Posicione( "SXB", 1, PadR( "CHD", Len( SXB->XB_ALIAS ) ) + "101DB", "XB_CONTEM" ) ) == "CHD"
			If !SXB->( MsSeek( PadR( "CHD", Len( SXB->XB_ALIAS ) ) + "3" ) )
				lRet := .T.
			EndIf
		EndIf

	Case "TAF1180/0030" $ cUpdate

		If Posicione( "SX3", 2, "CGM_PERVOT", "X3_TAMANHO" ) == 8
			lRet := .T.
		EndIf

	Case "TAF1180/0031" $ cUpdate
	
		if Empty( AllTrim( Posicione("SX3",2,"C2J_CRC","X3_VALID")))
			lRet := .T.
		endif
	
	Case "TAF1180/0032" $ cUpdate

		If Posicione( "SX3", 2, "CEH_SALINI", "X3_RESERV" ) == "„€" .AND. Posicione( "SX3", 2, "CEH_SALFIN", "X3_RESERV" ) == "„€"
			lRet := .T.
		EndIf

	Case "TAF1180/0033" $ cUpdate
		
		If Posicione( "SX3", 2, "CGQ_QUOTIS", "X3_TAMANHO" ) == 12 .AND. Posicione( "SX3", 2, "CGQ_QUOTIS", "X3_DECIMAL" ) == 0 .AND. AllTrim(Posicione( "SX3", 2, "CGQ_QUOTIS", "X3_PICTURE" )) == "@E 999,999,999,999" .AND. Posicione( "SX3", 2, "CGQ_QUOTA", "X3_TAMANHO" ) == 12 .AND. Posicione( "SX3", 2, "CGQ_QUOTA", "X3_DECIMAL" ) == 0 .AND. AllTrim(Posicione( "SX3", 2, "CGQ_QUOTA", "X3_PICTURE" )) == "@E 999,999,999,999"
			lRet := .T.
		EndIf

	Case "TAF1180/0034" $ cUpdate

		If !Empty( Posicione( "SX2", 1, "T27", "X2_ARQUIVO" ) )
			lRet := .T.
		EndIf

	Case "TAF1180/0035" $ cUpdate

		If AllTrim( Posicione( "SIX", 1, "CEM2", "CHAVE" ) ) == "CEM_FILIAL+DTOS(CEM_PERIOD)+CEM_PAIS+CEM_PESSOA+CEM_NOMEMP+CEM_IDQUAL"
			lRet := .T.
		EndIf

	Case "TAF1180/0036" $ cUpdate

		If AllTrim( Posicione( "SX3", 2, "CAT_INDFIN", "X3_CBOX" ) ) == "1=Credor;2=Devedor"
			lRet := .T.
		EndIf

	Case "TAF1180/0037" $ cUpdate

		If AllTrim( Posicione( "SX3", 2, "CRP_DAGEQU", "X3_RELACAO" ) ) == "XFUNRelac(73)" .and. AllTrim( Posicione( "SX3", 2, "CRP_DCODAN", "X3_RELACAO" ) ) == "XFUNRelac(74)"
			lRet := .T.
		EndIf
	
	Case "TAF1180/0038" $ cUpdate
		
		If Posicione( "SX3", 2, "CGP_PERTOT", "X3_TAMANHO" ) == 13 .AND. Posicione( "SX3", 2, "CGP_PERTOT", "X3_DECIMAL" ) == 4 .AND. AllTrim(Posicione( "SX3", 2, "CGP_PERTOT", "X3_PICTURE" )) == "@E 99,999,999.9999" .AND. Posicione( "SX3", 2, "CGP_PERVOT", "X3_TAMANHO" ) == 13 .AND. Posicione( "SX3", 2, "CGP_PERVOT", "X3_DECIMAL" ) == 4 .AND. AllTrim(Posicione( "SX3", 2, "CGP_PERVOT", "X3_PICTURE" )) == "@E 99,999,999.9999"
			lRet := .T.
		EndIf
		
	
	Case "TAF1180/0039" $ cUpdate 
		
		If Alltrim(Posicione( "SX3", 2, "C1G_TPPROC", "X3_TITULO" )) == "Tp. Processo"   
			lRet := .T.
		EndIf	
		
	Case "TAF1180/0040" $ cUpdate 
		
		If Alltrim(Posicione( "SX3", 2, "C92_ALQRAT", "X3_TITULO" )) == "Alíq. RAT" .AND. ;
		Alltrim(Posicione( "SX3", 2, "C92_TPCAEP", "X3_ORDEM" )) == "26" .AND. ;
		Alltrim(Posicione( "SX3", 2, "C92_TPINSC", "X3_VALID" )) == 'Pertence(" 134") .and. xFunVld(2) .And. XVldTNrIns(M->C92_TPINSC,FWFLDGET("C92_NRINSC"))'		
			lRet := .T.
		EndIf
		
	Case "TAF1180/0041" $ cUpdate 
		
				If Alltrim(Posicione( "SX3", 2, "C8R_REPREC", "X3_TITULO" )) == "Rub.Rep.Avis"
			If AllTrim( Posicione( "SIX", 1, "C8R6", "CHAVE" ) ) == "C8R_FILIAL+C8R_DESRUB"
				If Alltrim(Posicione( "SX3", 2, "C8R_NATRUB", "X3_RESERV" )) == "…€"
					lRet := .T.
				endif
			endif
		EndIf	
		
	Case "TAF1180/0042" $ cUpdate 
		
		If Alltrim(Posicione( "SX3", 2, "T03_FPAS", "X3_TITULO" )) == "Id. Cód Terc" 
			If Alltrim(Posicione( "SX3", 2, "T03_CODTER", "X3_TITULO" )) == "Desc Cod Ter" 
				lRet := .T.
			EndIf
		EndIf 	

	Case "TAF1180/0043" $ cUpdate				
		
		if Alltrim(Posicione( "SX3", 2, "CEJ_STATUS", "X3_CBOX" )) == "0=Reg. Válido;1=Reg. Inválido"
			if Alltrim(Posicione( "SX3", 2, "CEM_STATUS", "X3_CBOX" )) == "0=Reg. Válido;1=Reg. Inválido"
				if Alltrim(Posicione( "SX3", 2, "CEX_STATUS", "X3_CBOX" )) == "0=Reg. Válido;1=Reg. Inválido"	
					lRet := .T.			
				endif
			endif
		endif

	Case "TAF1180/0044" $ cUpdate
		
		if Posicione( "SX3", 2, "CU0_ID", "X3_TAMANHO" ) == 36
			lRet := .T.
		endif
		
	Case "TAF1180/0045" $ cUpdate
	
		if AllTrim( Posicione( "SIX", 1, "C463", "CHAVE" ) ) <> "C46_FILIAL+C46_ID" .or. AllTrim( Posicione( "SIX", 1, "C496", "CHAVE" ) ) <> "C49_FILIAL+C49_ID"
			lRet := .T.
		endif
	
	Case "TAF1180/0046" $ cUpdate
		If AllTrim( Posicione( "SIX", 1, "C9V9", "CHAVE" ) ) == "C9V_FILIAL+C9V_NOME+C9V_ATIVO"
			lRet := .T.
		endif

	Case "TAF1180/0047" $ cUpdate
		If	!Empty( Posicione( "SX3", 2, "C1O_DTCRIA", "X3_CAMPO" ) ) .and.;
			!Empty( Posicione( "SX3", 2, "C1P_DTCRIA", "X3_CAMPO" ) ) .and.;
			!Empty( Posicione( "SX3", 2, "CH5_ANOCAL", "X3_CAMPO" ) ) .and.;
			!Empty( Posicione( "SX3", 2, "CHH_ANOCAL", "X3_CAMPO" ) ) .and.;
			AllTrim( Posicione( "SX2", 1, "CH5", "X2_UNICO" ) ) == "CH5_FILIAL+CH5_ID+CH5_IDCTAR+CH5_CODCUS+CH5_ANOCAL" .and.;
			AllTrim( Posicione( "SIX", 1, "CH51", "CHAVE" ) ) == "CH5_FILIAL+CH5_ID+CH5_IDCTAR+CH5_CODCUS+CH5_ANOCAL" .and.;
			AllTrim( Posicione( "SIX", 1, "CH52", "CHAVE" ) ) == "CH5_FILIAL+CH5_IDCTAR+CH5_CODCUS+CH5_ANOCAL" .and.;
			!Empty( Posicione( "SIX", 1, "CH53", "INDICE" ) ) .and.;
			AllTrim( Posicione( "SX2", 1, "CHH", "X2_UNICO" ) ) == "CHH_FILIAL+CHH_ID+CHH_CODGRU+CHH_ANOCAL" .and.;
			AllTrim( Posicione( "SIX", 1, "CHH1", "CHAVE" ) ) == "CHH_FILIAL+CHH_ID+CHH_CODGRU+CHH_ANOCAL" .and.;
			AllTrim( Posicione( "SIX", 1, "CHH2", "CHAVE" ) ) == "CHH_FILIAL+CHH_CODGRU+CHH_ANOCAL" .and.;
			!Empty( Posicione( "SIX", 1, "CHH4", "INDICE" ) ) .and.;
			!Empty( Posicione( "SXB", 1, PadR( "CH5", 6 ) + "4" + "01" + "05", "XB_CONTEM" ) )

			/*Tratativa criada no "TAF1180/0066" 
			AllTrim( Posicione( "SX2", 1, "CHH", "X2_UNICO" ) ) == "CHH_FILIAL+CHH_ID+CHH_CODGRU+CHH_ANOCAL" .and.;//FALSO
			AllTrim( Posicione( "SIX", 1, "CHH1", "CHAVE" ) ) == "CHH_FILIAL+CHH_ID+CHH_CODGRU+CHH_ANOCAL" .and.;//FALSO
			*/

			lRet := .T.
		EndIf

	Case "TAF1180/0048" $ cUpdate

		If SX6->( MsSeek( Replicate( " ", Len( cFilAnt ) ) + "MV_TAFCTOP" ) )
			lRet := .T.
		EndIf

	Case "TAF1180/0049" $ cUpdate
		If Alltrim(Posicione( "SX3", 2, "CHD_DIFFCO", "X3_CBOX" )) == ('1=Sim;2=Não') 
			lRet := .T.
		EndIf
	Case "TAF1180/0050" $ cUpdate //Inserida validações devido a issue DSERTAF1-100, pois estavam alterando informações da SX3 no campo erroneamente.
		If upper(Alltrim(Posicione( "SX3", 2, "C1H_CODPAR", "X3_VALID"   ))) == upper("XFUNVldUni('C1H')") .And.;
		   upper(Alltrim(Posicione( "SX3", 2, "C1H_CODPAR", "X3_ORDEM"   ))) == "03"                       .And.;
		   upper(Alltrim(Posicione( "SX3", 2, "C1H_NOME",   "X3_ORDEM"   ))) == "05"                       .And.;
		   Posicione( "SX3", 2, "C1H_NOME",   "X3_TAMANHO" ) = 100
			lRet := .T.
		EndIf
	Case "TAF1180/0051" $ cUpdate
		If Posicione( "SX3", 2, "C1M_HRALT", "X3_TAMANHO" ) == 8 
			lRet := .T.
		EndIf
	Case "TAF1180/0052" $ cUpdate
		If !(AliasIndic("T0M") .And. FieldPos("CFY_CNPJ") > 0 .And. Posicione( "SX3", 2, "CFS_NUMLCT", "X3_VALID" )=='')
			lRet := .T.	
		EndIf
	Case "TAF1180/0053" $ cUpdate
		If Alltrim(Posicione( "SX3", 2, "CEV_VLRPTB", "X3_RESERV" )) == "€€"
		    lRet := .T.
		EndIf
	Case "TAF1180/0054" $ cUpdate
		If !(Alltrim(Posicione( "SX3", 2, "CGM_QUASOC", "X3_VALID" )) $ "XFUNVld(2)")
		    lRet := .T.
		EndIf
	Case "TAF1180/0055" $ cUpdate
		If Posicione( "SX3", 2, "C23_UFDES", "X3_TAMANHO" ) == 6 
		    lRet := .T.
		EndIf	
	Case "TAF1180/0056" $ cUpdate
		If	Posicione( "SX2", 1, "CAL", "X2_MODO" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAJ", "X2_MODO" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAX", "X2_MODO" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAL", "X2_MODOUN" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAJ", "X2_MODOUN" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAX", "X2_MODOUN" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAL", "X2_MODOEMP" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAJ", "X2_MODOEMP" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAX", "X2_MODOEMP" )=='C'   
				lRet := .T.
		EndIf	 
	Case "TAF1180/0057" $ cUpdate
		If	Posicione( "SX3", 2, "CEV_VLRSLI", "X3_RESERV" ) == '€€' .AND. ;
			Posicione( "SX3", 2, "CEV_VLRPTA", "X3_RESERV" ) == '€€' .AND. ;
			Posicione( "SX3", 2, "CEV_VLRPTB", "X3_RESERV" ) == '€€' .AND. ;
			Posicione( "SX3", 2, "CEV_VLRFIN", "X3_RESERV" ) == '€€'   
				lRet := .T.
		EndIf	
	Case "TAF1180/0058" $ cUpdate
		If	Posicione( "SX2", 1, "CAL", "X2_MODO" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAJ", "X2_MODO" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAX", "X2_MODO" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAL", "X2_MODOUN" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAJ", "X2_MODOUN" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAX", "X2_MODOUN" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAL", "X2_MODOEMP" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAJ", "X2_MODOEMP" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAX", "X2_MODOEMP" )=='C' .AND. ;
			Empty(Posicione( "SX2", 1, "CAL", "X2_ROTINA" )) .AND. ; 
			Empty(Posicione( "SX2", 1, "CAX", "X2_ROTINA" )) .AND. ; 
			Empty(Posicione( "SX2", 1, "CAJ", "X2_ROTINA" )) 									   
				lRet := .T.
		EndIf	 
	Case "TAF1180/0059" $ cUpdate
		If	Alltrim(Posicione( "SX2", 1, "C5G", "X2_UNICO" ))=="C5G_FILIAL+C5G_ID+C5G_CDPAR+C5G_CODMOD+C5G_SER+C5G_NUMDOC+DTOS(C5G_DTOPER)" 
				lRet := .T.
		EndIf
		
	Case "TAF1180/0060" $ cUpdate
		If Posicione( "SX3", 2 , "C0Q_CODIGO", "X3_TAMANHO" ) == 8 
			lRet := .T.
		EndIf
	
	Case "TAF1180/0061" $ cUpdate
	
		if !Empty( Posicione( "SXB", 1, PadR( "CFRLAL", 6 ) + "1" + "01" + "DB", "XB_CONTEM" ) ) .and. ;
			!Empty( Posicione( "SXB", 1, PadR( "CFRLAC", 6 ) + "1" + "01" + "DB", "XB_CONTEM" ) ) .and. ;
			!Empty( Posicione( "SXB", 1, PadR( "CFR", 6 ) + "4" + "02" + "03", "XB_CONTEM" ) ) 
			lRet := .T.
		endif

	Case "TAF1180/0062" $ cUpdate
		If alltrim( Posicione( "SX3", 2 , "CEP_CTA", "X3_F3" ) ) == 'CFRLAL' 
			lRet := .T.
		EndIf

		If alltrim( Posicione( "SX3", 2 , "CHS_CTA", "X3_F3" ) ) == 'CFRLAC' 
			lRet := .T.
		EndIf
	Case "TAF1180/0063" $ cUpdate
		If	Posicione( "SX2", 1, "CAR", "X2_MODO" )=='E' .Or. ;
			Posicione( "SX2", 1, "CAR", "X2_MODOUN" )=='E' .Or. ;
			Posicione( "SX2", 1, "CAR", "X2_MODOEMP" )=='E' 
			lRet := .T.
		EndIf
	Case "TAF1180/0064" $ cUpdate
		If !Empty(Posicione( "SX3", 2, "CEC_SUBTOT", "X3_TAMANHO" )) .AND. ;
			!Empty(Posicione( "SX3", 2, "CEC_PFUNRE", "X3_TAMANHO" )) .AND. ;
			!Empty(Posicione( "SX3", 2, "CEC_VFUNRE", "X3_TAMANHO" ))
			lRet := .T. 
		EndIf
	Case "TAF1180/0065" $ cUpdate
	
		If AllTrim( Posicione( "SIX", 1, "CGH2", "CHAVE" ) ) == "CGH_FILIAL+DTOS(CGH_PERIOD)+CGH_CNPJ+CGH_IDCNAE"
			lRet := .T.
		endif
	Case "TAF1180/0066" $ cUpdate
	
		If AllTrim( Posicione( "SIX", 1, "CHH", "CHAVE" ) ) == "CHH_FILIAL+CHH_ID+CHH_CNTCOR+CHH_ANOCAL" .And.;
		   AllTrim( Posicione( "SX2", 1, "CHH", "X2_UNICO" ) ) == "CHH_FILIAL+CHH_ID+CHH_CNTCOR+CHH_ANOCAL"
			lRet := .T.
		endif
	Case "TAF1180/0067" $ cUpdate
	
		If "C4F_UFEMBQ" $AllTrim( Posicione( "SX7", 1, "C4F_UFEMBQ", "X7_CHAVE" ) ) .And.;
		   AllTrim( Posicione( "SX3", 1, "C4F", "X3_VALID" ) ) == ""
			lRet := .T.
		endif

	Case "TAF1180/0068" $ cUpdate

		If Posicione( "SX3", 2, "CGM_PERVOT", "X3_RESERV" ) == "€€" .and. Posicione( "SX3", 2, "CGM_PERTOT", "X3_RESERV" ) == "€€"
			lRet := .T.
		EndIf

	Case "TAF1180/0069" $ cUpdate

		If Posicione( "SX3", 2, "CH6_CODIGO", "X3_TAMANHO" ) == 5
			lRet := .T.
		EndIf

	Case "TAF1180/0070" $ cUpdate

		DBSelectArea( "SIX" )
		SIX->( DBSetOrder( 1 ) )

		If	( AllTrim( Posicione( "SX3", 2, "CUU_DTINCI", "X3_TITULO" ) ) == "Data Início" ) .and.;
			( AllTrim( Posicione( "SX3", 2, "C91_PROTUL", "X3_VISUAL" ) ) == "V" ) .and.;
			( AllTrim( Posicione( "SX3", 2, "CRQ_DCODHO", "X3_RELACAO" ) ) == "XFUNRelac(84)" .and. AllTrim( Posicione( "SX3", 2, "C9V_NOME", "X3_ORDEM" ) ) == "91" ) .and.;
			( !MsSeek( "T04_FILIAL+T04_DESCRI+T04_CODIGO" ) ) .and.;
			( AllTrim( Posicione( "SX3", 2, "C91_INDSIM", "X3_BROWSE" ) ) == "N" .and. AllTrim( Posicione( "SX3", 2, "C91_CNPJSI", "X3_BROWSE" ) ) == "N" .and. AllTrim( Posicione( "SX3", 2, "C91_FPASSI", "X3_BROWSE" ) ) == "N" .and. AllTrim( Posicione( "SX3", 2, "C91_DESLOG", "X3_BROWSE" ) ) == "N" ) .and.;
			( ( AllTrim( Posicione( "SX3", 2, "CM0_TPACID", "X3_CBOX" ) ) == "" ) .and. ( AllTrim( Posicione( "SX3", 2, "CM0_TPACID", "X3_RELACAO" ) ) == "" ) .and. ( Posicione( "SX3", 2, "CM0_TPACID", "X3_TAMANHO" ) == 6 ) .and. ( AllTrim( Posicione( "SX3", 2, "CM0_TPACID", "X3_F3" ) ) == "LE5" ) ) .and.;
			( "T3E" $ AllTrim( Posicione( "SX3", 2, "T09_DFATRI", "X3_RELACAO" ) ) ) .and.;
			( AllTrim( Posicione( "SX3", 2, "C80_ITEM", "X3_BROWSE" ) ) == "N" .and. AllTrim( Posicione( "SX3", 2, "CFR_REGECF", "X3_BROWSE" ) ) == "N" ) .and.;
			( AllTrim( Posicione( "SX3", 2, "T0J_TPTRIB", "X3_RELACAO" ) ) == "xFunRelac()" .and. AllTrim( Posicione( "SX3", 2, "T0P_DPROCE", "X3_RELACAO" ) ) == 'xFunRelac(61,"T0P_IDPROC")' )

			lRet := .T.

		EndIf
		
		
	Case "TAF1180/0071" $ cUpdate
		
		If AllTrim( Posicione( "SX2", 1, "C4E", "X2_UNICO" ) ) == "C4E_FILIAL+C4E_ID" .And. (AllTrim( Posicione( "SX2", 1, "C4E", "X2_ROTINA" ) ) == "")
			lRet := .T.
		EndIf

	Case "TAF1180/0072" $ cUpdate
		If Alltrim(Posicione( "SX3", 2, "CUP_DALVJU", "X3_RELACAO" )) == 'Iif(!INCLUI,Posicione("C1G",3,xFilial("C1G")+CUP->CUP_ALVJUD,"C1G_TPPROC+' +"' - '"+ '+Alltrim(C1G_NUMPRO)"),"")'
		  	lRet := .T.
		endif

	Case "TAF1180/0073" $ cUpdate

		If AllTrim( Posicione( "SX3", 2, "C0R_CODDA", "X3_VISUAL" ) ) == "V" .and. AllTrim( Posicione( "SX3", 2, "C0R_DCODRE", "X3_RELACAO" ) ) == "TAF027Init()"
			lRet := .T.
		EndIf
	
	Case "TAF1180/0074" $ cUpdate
		If	Posicione( "SX2", 1, "CAJ", "X2_MODO"   )=='C' .AND. ;
			Posicione( "SX2", 1, "CAJ", "X2_MODOUN" )=='C' .AND. ;
			Posicione( "SX2", 1, "CAJ", "X2_MODOEMP")=='C' .AND. ;
			Alltrim(Posicione( "SX2", 1, "CAJ", "X2_ROTINA" )) == ''  .AND. ;
			Alltrim(Posicione( "SX2", 1, "CAK", "X2_ROTINA" )) == ''  .AND. ;
			Alltrim(Posicione( "SX3", 2, "C2J_ID", "X3_RELACAO" )) == 'TAFGeraID()'
			
			lRet := .T.
		
		EndIf
	
	Case "TAF1180/0075" $ cUpdate
		If Empty( Posicione( "SX3", 2, "C0Q_CODIGO", "X3_GRPSXG" ) )
			lRet := .T.
		EndIf
	
	Case "TAF1180/0076" $ cUpdate
		
		lRet := X3Uso( Posicione( "SX3", 2, "CUO_VERSAO", "X3_USADO" ) )

	Case "TAF1180/0077" $ cUpdate

		If AllTrim(Upper(Posicione( "SX3", 2, "T03_DNRPRO", "X3_RELACAO" ))) == 'IIF(!INCLUI .AND. !EMPTY(T03->T03_IDPROC),POSICIONE("C1G",8,XFILIAL("C1G")+T03->T03_IDPROC,"C1G_NUMPRO"),"")' .And.;
		   AllTrim(Upper(Posicione( "SX3", 2, "T03_DNRPRO", "X3_VISUAL" ))) == "V" .And.;
		   AllTrim(Upper(Posicione( "SX3", 2, "T5N_IDPROC", "X3_VALID" ))) == 'XFUNVLDCMP("C1G",3)' .And.;
		   AllTrim(Posicione( "SX3", 2, "CH5_CTAREF", "X3_INIBRW" )) = "" 	.And.;
		   AllTrim(Posicione( "SX3", 2, "CH5_DCTARE", "X3_INIBRW" )) = "" 	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_CODCID", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_DCODCID", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_DIASAF", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_IDPROF", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_DIDPRO", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_STATUS", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_FMOTAF", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_DFMOTA", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_OBSFIM", "X3_BROWSE" )) = "N"	.And.;
		   AllTrim(Posicione( "SX3", 2, "CM6_STAFIM", "X3_BROWSE" )) = "N"

		   lRet := .T.
		
		EndIf

	Case "TAF1180/0078" $ cUpdate
		SIX->( DbSetOrder(1) )
		If (SIX->( MsSeek( "C8R7" ))) .And. (SIX->( MsSeek( "C8R8" )))
			lRet := .T.
		EndIf
	
	Case "TAF1180/0079" $ cUpdate
		
		lRet := AllTrim(Posicione( "SX3", 2, "CHD_CODSCP", "X3_RELACAO" )) == "TAF372Init()"
EndCase

Return( lRet )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFSelSM0
Exibe janela para escolha das empresas que devem ser processadas

@author Evandro dos Santos Oliveira
@since 	 01.07.2015
@version 1.0

@param	 aEmpresas	Array que sera carregada as empresas
			
@return aEmpresas	Array com as informacoes das empresas.
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function TAFSelSM0(aEmpresas)

Local oDlgSM0
Local oListBox
Local aHList     := {}
Local oOk        := LoadBitMap(GetResources(),"LBOK")
Local oNo        := LoadBitMap(GetResources(),"LBNO")
Local lMarcaItem := .T.

DEFINE MSDIALOG oDlgSM0 TITLE STR0115 From 9,0 To 30,52

AAdd( aHList, ' ')
AAdd( aHList, STR0017 )//Empresa
AAdd( aHList, STR0018 )//Filial
AAdd( aHList, STR0019 )//Nome
AAdd( aHList, STR0020 ) //Id.

oListBox := TWBrowse():New(005,005,155,145,,aHList,,oDlgSM0,,,,,,,,,,,,, "ARRAY", .T. )
oListBox:SetArray( aEmpresas )
oListBox:bLine := {|| {	If(aEmpresas[oListBox:nAT,1], oOk, oNo),;
						aEmpresas[oListBox:nAT,2],;
						aEmpresas[oListBox:nAT,3],;
						aEmpresas[oListBox:nAT,4],;
						aEmpresas[oListBox:nAT,5]}}

oListBox:bLDblClick := {|| aEmpresas[oListBox:nAt,1] := !aEmpresas[oListBox:nAt,1], oListBox:Refresh()}

DEFINE SBUTTON FROM    4,170 TYPE 1 ACTION (oDlgSM0:End())   ENABLE OF oDlgSM0
DEFINE SBUTTON FROM 18.5,170 TYPE 11 ACTION (Aeval(aEmpresas,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem,,oListBox:Refresh()) ONSTOP STR0021 ENABLE OF oDlgSM0 //Marca/Desmarca

ACTIVATE MSDIALOG oDlgSM0 CENTERED

Return( aEmpresas )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFViewLog
Exibe o LOG das atualizacoes realizadas.

@author 	Evandro dos Santos Oliveira
@since 	 	01.07.2015
@version 	1.0

@param	 	aResumo	Array com as informações do LOG.
			
@return	Nil
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function TAFViewLog( aResumo )

	Local oDlg
	Local oTree
	Local oFont
	Local oPanel
	Local lSair := .F.
	Private cTxtShow := ''
	
	lOpen := MyOpenSm0Ex()
	If lOpen
		SM0->(DbGoTop())
		RpcSetType(3) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		nModulo := 84 
		lMsFinalAuto := .F.
		
	
		DEFINE FONT oFont NAME "Tahoma" SIZE 0, -10
	
		DEFINE MSDIALOG oDlg TITLE STR0022 PIXEL FROM 00,00 TO 450,650 //'LOG das Atualizacoes'
	
		oPanel := tPanel():New(005,114,"",oDlg,,,,,CLR_WHITE,210, 202, .T.) 
		oPanel:Hide()
	
		oTree           := DbTree():New(005,005,220,110,oDlg,,,.T.)
		oTree:LShowHint := .F.
		oTree:oFont     := oFont
		oTree:bChange   := {|| TAFShowItem( oPanel, oTree, aResumo ) }
		
		DEFINE SBUTTON FROM 210,260 TYPE 13 ACTION (TAFFreeObj(@oPanel, .T.), TAFGrvLog( aResumo )) ENABLE OF oDlg
		DEFINE SBUTTON FROM 210,295 TYPE 1 ACTION (TAFFreeObj(@oPanel, .T.), oDlg:End()) ENABLE OF oDlg
	
		//-- Chama a rotina de construcao do Tree
		MsgRun(STR0023, STR0189 ,{|| TAFTreeLog(oTree, aResumo)} ) //'Aguarde, Montando o Tree com as atualizacoes...' ## "TOTVS Automação Fiscal"
	
		ACTIVATE MSDIALOG oDlg CENTERED
		
		RpcClearEnv()
	EndIf


Return Nil 

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFShowItem
Visualiza o item selecionado no Tree

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0

@param	 oPanel	 	Objeto do Painel de Logs.
		 oTree	 	Objeto do Tree a ser montado 
		 aResumo	Array com as informações do LOG.
			
@return Nil	
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function TAFShowItem( oPanel, oTree, aResumo )

Local cTab     := Left( oTree:GetCargo(), 3 )
Local cElem    := SubStr( oTree:GetCargo(), 4, 12)
Local oFont
Local cTpParam := ''


aDados := aClone(aResumo)

DEFINE FONT oFont NAME 'Arial' SIZE 0, -12 BOLD

TAFFreeObj(@oPanel, .T.)
oPanel:Hide()

If !Empty(cTab)
	If cTab == 'SX2'
	
	    @ 005,005 To 020, 205 Label STR0024 Of oPanel Pixel //Tabela:
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
        @ 025,005 To 040,100  Label STR0025 Of oPanel Pixel //'Arquivo:'
        @ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
        @ 025,105 To 040,205 Label 'Path:' Of oPanel Pixel
        @ 030,108 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
        @ 045,005 To 060,100 Label STR0026 Of oPanel Pixel //Descrição:
        @ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
       
        @ 045,105 To 060,205 Label STR0027 Of oPanel Pixel //Modo de Acesso:
        @ 050,108 Say IF(Upper(&('aDados[' + cElem +',8]')) ==  'E', STR0047, STR0048); //Exclusivo###Compartilhado
        			Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
		@ 065,005 To 080,205 Label STR0028 Of oPanel Pixel //Rotina:
		@ 070,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SIX'

	    @ 005,005 To 020, 205 Label STR0025 Of oPanel Pixel //Arquivo:
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 025,005 To 040,030 Label STR0030 Of oPanel Pixel //Ordem:
		@ 030,008 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,035 To 040,205 Label STR0031 Of oPanel Pixel //Chave:
		@ 030,038 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,005 To 060,205 Label STR0032 Of oPanel Pixel //Descrição:
		@ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
	
	ElseIf cTab == 'SX3'

	    @ 005,005 To 020,205 Label STR0025 Of oPanel Pixel //Arquivo:
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,070 Label STR0029 Of oPanel Pixel //Campo:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,075 To 040,170 Label STR0033 Of oPanel Pixel //Titulo:
		@ 030,078 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,175 To 040,205 Label STR0030 Of oPanel Pixel //Ordem:
		@ 030,178 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,005 To 060,205 Label STR0032 Of oPanel Pixel //Descrição:
		@ 050,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,005 To 080,040 Label STR0034 Of oPanel Pixel //Tamanho:
		@ 070,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,045 To 080,080 Label STR0035 Of oPanel Pixel //Decimal:
		@ 070,048 Say &('aDados[' + cElem +',6]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,085 To 080,170 Label 'Picture' Of oPanel Pixel
		@ 070,088 Say &('aDados[' + cElem +',13]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,175 To 080,205 Label STR0036 Of oPanel Pixel //Usado:
		@ 070,178 Say If(x3uso(&('aDados[' + cElem +',15]'),84), STR0123, STR0124) Of oPanel Pixel COLOR CLR_BLUE FONT oFont //Sim###Não
		
		@ 085,005 To 100,205 Label STR0037 Of oPanel Pixel //Validação:
		@ 090,008 Say Left(&('aDados[' + cElem +',14]'),55) + ;
					If(Len(&('aDados[' + cElem +',14]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 105,005 To 120,205 Label STR0038 Of oPanel Pixel //Inicializador Padrão:
		@ 110,008 Say Left(&('aDados[' + cElem +',16]'),55) + ;
					If(Len(&('aDados[' + cElem +',16]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 125,005 To 140,205 Label STR0039 Of oPanel Pixel //Inicializador Padrão (Browse):
		@ 130,008 Say Left(&('aDados[' + cElem +',33]'),55) +; 
					If(Len(&('aDados[' + cElem +',33]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 145,005 To 160,205 Label STR0040 Of oPanel Pixel //Modo de Edição:
		@ 150,008 Say Left(&('aDados[' + cElem +',32]'),55) +;
					If(Len(&('aDados[' + cElem +',32]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 165,005 To 180,040 Label STR0041 Of oPanel Pixel //Contexto:
		@ 170,008 Say If(Upper(&('aDados[' + cElem +',25]')) == 'V', 'Virtual', 'Real') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,045 To 180,085 Label STR0042 Of oPanel Pixel //Propriedade:
		@ 170,048 Say If(Upper(&('aDados[' + cElem +',24]')) == 'A', 'Alterar', 'Visualizar') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 

		@ 165,090 To 180,125 Label STR0043 Of oPanel Pixel //Browse:
		@ 170,093 Say If(Upper(&('aDados[' + cElem +',23]')) == 'S', 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,130 To 180,175 Label STR0044 Of oPanel Pixel //Cons. Padrão:
		@ 170,133 Say &('aDados[' + cElem +',17]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,180 To 180,205 Label STR0045 Of oPanel Pixel //Pasta:
		@ 170,183 Say &('aDados[' + cElem +',35]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 185,005 To 200,205 Label STR0046 Of oPanel Pixel //Lista de Opções:
		@ 190,008 Say &('aDados[' + cElem +',28]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 

	ElseIf cTab == 'SX5'
	    @ 005,005 To 020,040 Label STR0034 Of oPanel Pixel //Tabela:
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 005,045 To 020,085 Label STR0031 Of oPanel Pixel //Chave:
		@ 010,048 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 025,005 To 040,205 Label STR0032 Of oPanel Pixel //Descrição:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont			

	ElseIf cTab == 'SX6'
	    @ 005,005 To 020,085 Label STR0047 Of oPanel Pixel //Parametro:
		@ 010,008 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	

		cTpParam := &('aDados[' + cElem +',3]')
		If cTpParam == 'C'
			cTpParam := 'Caracter'
		ElseIf cTpParam == 'D'
			cTpParam := 'Data'
		ElseIf cTpParam == 'L'
			cTpParam := 'Logico'
		ElseIf cTpParam == 'N'
			cTpParam := 'Numerico'
		EndIf
		
		@ 005,090 TO 020,150 Label STR0048 Of oPanel Pixel //Tipo:
		@ 010,093 Say cTpParam Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 025,005 To 060,205 Label STR0032 Of oPanel Pixel //Descrição:
		@ 032,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont			
		@ 039,008 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont			
		@ 046,008 Say &('aDados[' + cElem +',10]')Of oPanel Pixel COLOR CLR_BLUE FONT oFont			

		@ 065,005 To 080,205 Label STR0049 Of oPanel Pixel //Conteúdo:
		@ 072,008 Say &('aDados[' + cElem +',13]')Of oPanel Pixel COLOR CLR_BLUE FONT oFont			

	ElseIf cTab == 'SX7'
	
		@ 005,005 To 020,050 Label STR0050 Of oPanel Pixel //Origem:
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 005,055 To 020,105 Label STR0051 Of oPanel Pixel //Destino:
		@ 010,058 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,110 To 020,145 Label 'Seq.:' Of oPanel Pixel
		@ 010,113 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,150 To 020,205 Label STR0048 Of oPanel Pixel //Tipo:
		@ 010,153 Say If(AllTrim(&('aDados[' + cElem +',5]')) == 'P', STR0053 , If(AllTrim(&('aDados[' + cElem +',4]')) == 'E', STR0054, STR0055)); //Primário##Estrangeiro##Posicionamento
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label STR0052 Of oPanel Pixel //Regra:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,035 Label STR0056 Of oPanel Pixel //Posiciona?
		@ 050,008 Say If(Upper(&('aDados[' + cElem +',6]')) == 'S', STR0057, STR0058) Of oPanel Pixel COLOR CLR_BLUE FONT oFont //Sim###Não
		
		@ 045,040 To 060,070 Label 'Alias:' Of oPanel Pixel
		@ 050,043 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,075 To 060,105 Label STR0030 Of oPanel Pixel//Ordem:
		@ 050,078 Say &('aDados[' + cElem +',8]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,005 To 080,205 Label STR0031 Of oPanel Pixel //Chave:
		@ 070,008 Say Left(&('aDados[' + cElem +',9]'),55) + IF(Len(&('aDados[' + cElem +',9]')) > 55, '...', '') ;
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 085,005 To 100,205 Label STR0059 Of oPanel Pixel //Condicao:
		@ 090,008 Say &('aDados[' + cElem +',11]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
	ElseIf cTab == 'SXA'
	
		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,050 To 020,090 Label STR0030 Of oPanel Pixel //Ordem:
		@ 010,053 Say &('aDados[' + cElem +',02]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,005 To 040,205 Label STR0026 Of oPanel Pixel //Descrição:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SXB'
		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label STR0026 Of oPanel Pixel //'Descrição:'
		@ 030,008 Say &('aDados[' + cElem +',9]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'Rot'
		@ 005,005 To 020,200 Label STR0060 Of oPanel Pixel //Mensagens:
		@ 010,008 Say &('aDados[' + cElem +']') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
	ElseIf cTab == 'SX1'
		@ 005,005 To 020,050 Label STR0061 Of oPanel Pixel //Grupo:
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,060 To 020,100 Label STR0030 Of oPanel Pixel //Ordem:
		@ 010,063 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
		@ 005,110 To 020,150 Label STR0062 Of oPanel Pixel //Pergunte:
		@ 010,113 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,050 Label STR0063 Of oPanel Pixel //Variavel:
		@ 030,008 Say &('aDados[' + cElem +',6]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
		@ 025,060 To 040,100 Label STR0048 Of oPanel Pixel //Tipo:
		@ 030,063 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,110 To 040,150 Label STR0034 Of oPanel Pixel //Tamanho:
		@ 030,113 Say &('aDados[' + cElem +',8]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
	ElseIf cTab == 'SX9'
		@ 005,005 To 020,045 Label 'Domínio: ' Of oPanel Pixel //Domínio: 
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
	EndIf

	oPanel:Refresh(.T.)
	oPanel:Show()
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFTreeLog
Monta o Tree com as atualizacoes realizadas

@author  Evandro dos Santos Oliveira
@since 	  01.07.2015
@version 1.0

@param	  oTree	Objeto do Tree a ser montado 
		  aResumo	Array com as informações do LOG.
			
@return  Nil	
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function TAFTreeLog(oTree, aResumo)

	Local j
	Local cQuebra:= ''
	Local nCount := 0
	For nCount := 1 To Len( aResumo )	
	
		oTree:AddTree(aResumo[nCount,1] + Space(30),.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,12])==0
			//-- SX2
			oTree:AddTree('SX2 - '+STR0064,.T.,,,"FOLDER5","FOLDER6",Space(15))//Arquivos
			If Len(aResumo[nCount,2,1]) > 0
				For j := 1 To Len( aResumo[nCount,2,1] )
					oTree:AddTreeItem( STR0025 + aResumo[nCount,2,1,j,4],'',, 'SX2' + StrZero(nCount,3) + ',2,1,' + StrZero(j,3) )//Arquivo: 
				Next j	
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15))//Nenhuma atualizacao realizada
			EndIf
			oTree:EndTree()
		
			//-- SIX
			oTree:AddTree('SIX - '+STR0066,.T.,,,"FOLDER5","FOLDER6",Space(15))//Indices
			If Len(aResumo[nCount,2,2]) > 0
				For j := 1 To Len( aResumo[nCount,2,2] )
					oTree:AddTreeItem( STR0067 + aResumo[nCount,2,2,j,4],'',,'SIX' + StrZero(nCount,3) + ',2,2,' + StrZero(j,3) )//Indice: 
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15))//Nenhuma atualizacao realizada
			EndIf
			oTree:EndTree()
	
			//-- SX3
			oTree:AddTree('SX3 - '+STR0068,.T.,,,"FOLDER5","FOLDER6",Space(15)) //"Dicionario de Dados"
			If Len(aResumo[nCount,2,3]) > 0
				For j := 1 To Len( aResumo[nCount,2,3] )
					If cQuebra <> aResumo[nCount,2,3,j,1]
						If !Empty(cQuebra)
							oTree:EndTree()
						EndIf
						oTree:AddTree(STR0024 + aResumo[nCount,2,3,j,1],.T.,,,"FOLDER5","FOLDER6",Space(15))//Tabela: 						
						cQuebra := aResumo[nCount,2,3,j,1]
					EndIf
					oTree:AddTreeItem( STR0029 + aResumo[nCount,2,3,j,3],'',,'SX3' + StrZero(nCount,3) + ',2,3,' + StrZero(j,3))//Campo: 
				Next j
				oTree:EndTree()
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15)) //"Nenhuma atualizacao realizada"
			EndIf
			oTree:EndTree()
		
			//-- SX5
			oTree:AddTree('SX5 - '+STR0069,.T.,,,"FOLDER5","FOLDER6",Space(15))//Tabelas Genericas
			If Len(aResumo[nCount,2,4]) > 0
				For j := 1 To Len( aResumo[nCount,2,4] )
					oTree:AddTreeItem( STR0024 + aResumo[nCount,2,4,j,3],'',,'SX5' + StrZero(nCount,3) + ',2,4,' + StrZero(j,3))//Tabela: 
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15)) //Nenhuma atualizacao realizada 
			EndIf
			oTree:EndTree()
	
			//-- SX6
			oTree:AddTree('SX6 - '+STR0047,.T.,,,"FOLDER5","FOLDER6",Space(15))//Parametros
			If Len(aResumo[nCount,2,9]) > 0
				For j := 1 To Len( aResumo[nCount,2,9] )
					oTree:AddTreeItem( STR0047 + ': ' + aResumo[nCount,2,9,j,1] + aResumo[nCount,2,9,j,2],'',,'SX6' + StrZero(nCount,3) + ',2,9,' + StrZero(j,3))
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15))//Nenhuma atualizacao realizada
			EndIf
			oTree:EndTree()
		
			//-- SX7
			oTree:AddTree('SX7 - '+STR0070,.T.,,,"FOLDER5","FOLDER6",Space(15))//Gatilhos
			If Len(aResumo[nCount,2,5]) > 0
				For j := 1 To Len( aResumo[nCount,2,5] )
					oTree:AddTreeItem( STR0071 + aResumo[nCount,2,5,j,1] + '/' + aResumo[nCount,2,5,j,2],'',,'SX7' + StrZero(nCount,3) + ',2,5,' + StrZero(j,3))//Gatilho: 
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15)) //Nenhuma atualizacao realizada
			EndIf
			oTree:EndTree()
			
			//-- SXA
			oTree:AddTree('SXA - '+STR0072,.T.,,,"FOLDER5","FOLDER6",Space(15))//Pastas (Folders)
			If Len(aResumo[nCount,2,6]) > 0
				For j := 1 To Len( aResumo[nCount,2,6] )
					oTree:AddTreeItem( STR0045 + aResumo[nCount,2,6,j,3],'',, 'SXA' + StrZero(nCount,3) + ',2,6,' + StrZero(j,3)) //"Pasta: "
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15))//'Nenhuma atualizacao realizada'
			EndIf
			oTree:EndTree()
		
			//-- SXB
			oTree:AddTree('SXB - '+STR0073,.T.,,,"FOLDER5","FOLDER6",Space(15))//Consultas Padroes
			If Len(aResumo[nCount,2,7]) > 0
				For j := 1 To Len( aResumo[nCount,2,7] )
					oTree:AddTreeItem( STR0074 + aResumo[nCount,2,7,j,1],'',, 'SXB' + StrZero(nCount,3) + ',2,7,' + StrZero(j,3))//Consulta: 
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15))//Nenhuma atualizacao realizada
			EndIf
			oTree:EndTree()
			
	        If Type("aResumo[" + AllTrim(Str(nCount))+ ",2,8]") == "A"
				//-- Rotinas de ajuste de base de dados
				oTree:AddTree(STR0075,.T.,,,"FOLDER5","FOLDER6",Space(15))//Rotinas de ajuste de base de dados
				If Len(aResumo[nCount,2,8]) > 0
					For j := 1 To Len( aResumo[nCount,2,8] )
						oTree:AddTreeItem( STR0076 + ":" + aResumo[nCount,2,8,j],'',, 'Rot' + StrZero(nCount,3) + ',2,8,' + StrZero(j,3))//Rotina: 
					Next j
				Else
					oTree:AddTreeItem( STR0065,'',,Space(15)) //Nenhuma atualizacao realizada
				EndIf
				oTree:EndTree()
			EndIf
				
			//-- SX1
			oTree:AddTree('SX1 - '+ STR0077 ,.T.,,,"FOLDER5","FOLDER6",Space(15)) //Perguntas
			If Len(aResumo[nCount,2,10]) > 0
				For j := 1 To Len( aResumo[nCount,2,10] )
					oTree:AddTreeItem( STR0074 + aResumo[nCount,2,10,j,1],'',, 'SX1' + StrZero(nCount,3) + ',2,10,' + StrZero(j,3))//Consulta: 		
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15))//Nenhuma atualizacao realizada
			EndIf
			oTree:EndTree()
			
			//-- SX9
			oTree:AddTree('SX9 - '+ STR0130 ,.T.,,,"FOLDER5","FOLDER6",Space(15)) //Relacionamentos
			If Len(aResumo[nCount,2,11]) > 0
				For j := 1 To Len( aResumo[nCount,2,11] )
					oTree:AddTreeItem( STR0131 + aResumo[nCount,2,11,j,1],'',, 'SX9' + StrZero(nCount,3) + ',2,11,' + StrZero(j,3))//Dominio: 		
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15))//Nenhuma atualizacao realizada
			EndIf
			oTree:EndTree()
		Else
			//--Não executado UPDDISTR
			oTree:AddTree('Não executado UPDDISTR - '+ STR0065 ,.T.,,,"FOLDER5","FOLDER6",Space(15)) //Relacionamentos
			If Len(aResumo[nCount,2,12]) > 0
				For j := 1 To Len( aResumo[nCount,2,12] )
					oTree:AddTreeItem(aResumo[nCount,2,12,j],'',,Space(15))//Dicionario incorreto 		
				Next j
			Else
				oTree:AddTreeItem( STR0065,'',,Space(15))//Nenhuma atualizacao realizada
			EndIf			
			oTree:EndTree()
		Endif	
		oTree:EndTree()
		
	Next nCount

Return Nil 

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFGrvLog
Grava os Dados da Execucao do LOG

@author 	Evandro dos Santos Oliveira
@since 	 	01.07.2015
@version 	1.0

@param	 	aResumo	Array com as informações do LOG.
			
@return	cTexto	
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function TAFGrvLog( aResumo )

Local cTexto := ''
Local i      := 0
Local j      := 0
Local cFile  := ''         
Local cMask  := STR0078 + "(*.TXT) |*.txt|" //Arquivos Texto 

cFile := cGetFile(cMask,"")


If !Empty(cFile) 
	For i := 1 To Len(aResumo)
		
		cTexto += Repl('=',220)
		cTexto += _CRLF		
		cTexto += STR0017 +': ' + aResumo[i,1] + _CRLF //Empresa
		cTexto += Repl('=',220)
	
		cTexto += _CRLF
		cTexto += STR0079 + _CRLF //Atualizacoes - SX2: Tabelas
		If Len(aResumo[i,2,1]) > 0
			cTexto += STR0080 + Space(2) + STR0084 + Space(38) + STR0085 +  Space(23) + STR0086 + _CRLF //"Alias #Path#Arquivo Descricao#Modo Acesso" 
			For j := 1 To Len( aResumo[i,2,1] )
			cTexto += aResumo[i,2,1,j,1] + Space(04) +;
						aResumo[i,2,1,j,2] + Space(02) +;
						aResumo[i,2,1,j,3] + Space(02) +;
						PadR(aResumo[i,2,1,j,4],30) + Space(02) +;
						If(Upper(aResumo[i,2,1,j,8]) == 'E', STR0081, STR0082 ) + _CRLF //Exclusivo ### Compartilhado  
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto +=  _CRLF
		cTexto += STR0083 + _CRLF //Atualizacoes - SIX: Indices
		If Len(aResumo[i,2,2]) > 0
			cTexto += STR0087 + Space(2) + STR0088 + Space(2) + STR0089 + Space(47) + STR0090 + _CRLF //Indice#Ordem#Chave#Descricao
			For j := 1 To Len( aResumo[i,2,2] )
				cTexto += aResumo[i,2,2,j,1] + Space(09) +;
							aResumo[i,2,2,j,2] + Space(02) +;
							PadR(Left(aResumo[i,2,2,j,3],50),50) + Space(02) +;
							Left(aResumo[i,2,2,j,4],50) + _CRLF
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	    
		cTexto += _CRLF
		cTexto += STR0117 + _CRLF //Atualizacoes - SX3: Dicionario de Dados
		If Len(aResumo[i,2,3]) > 0
			cTexto += STR0091 + Space(2) + STR0088 + Space(2) + STR0092 + Space(7) + STR0093 + Space(2) + STR0034 + Space(2) + STR0094 + Space(2) + STR0033 + Space(8) + STR0090 + _CRLF //Arquivo#Ordem#Campo#Tipo#Tamanho#Decimais#Titulo#Descricao
			For j := 1 To Len( aResumo[i,2,3] )
				cTexto += aResumo[i,2,3,j,1] + Space(09) +;
							aResumo[i,2,3,j,2] + Space(02) +;
							PadR(aResumo[i,2,3,j,3],10) + Space(05) +;
							aResumo[i,2,3,j,4] + Space(06) +;
							Str(aResumo[i,2,3,j,5],3) + Space(09) +;
							Str(aResumo[i,2,3,j,6],1) + Space(02) +;
							PadR(aResumo[i,2,3,j,7],12) + Space(02) +;
							aResumo[i,2,3,j,10] + _CRLF
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto +=  _CRLF
		cTexto += STR0095 + _CRLF //Atualizacoes - SX5: Tabelas Genericas
		If Len(aResumo[i,2,4]) > 0
			cTexto += STR0024 + Space(2) + STR0031 + Space(3) + STR0032 + _CRLF //Tabela#Chave#Descricao
			For j := 1 To Len( aResumo[i,2,4] )
				cTexto += aResumo[i,2,4,j,1] + Space(06) +;
							aResumo[i,2,4,j,2] + Space(02) +;
							aResumo[i,2,4,j,3] + _CRLF
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto += _CRLF
		cTexto += STR0096 + _CRLF //Atualizacoes - SX7: Gatilhos
		If Len(aResumo[i,2,5]) > 0
			cTexto += STR0050 + Space(6) + STR0051 + Space(5) + STR0098 + Space(2) + STR0099 + _CRLF //Origem#Destino#Seq#Regra
			For j := 1 To Len( aResumo[i,2,5] )
				cTexto += PadR(aResumo[i,2,5,j,1],10) + Space(02) +;
							PadR(aResumo[i,2,5,j,4],10) + Space(02) +;
							aResumo[i,2,5,j,2] + Space(02) +;
							aResumo[i,2,5,j,3] + _CRLF
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto +=  _CRLF
		cTexto += STR0100 + _CRLF //Atualizacoes - SXA: Pastas
		If Len(aResumo[i,2,6]) > 0
			cTexto += STR0101 + STR0088 + STR0051 + _CRLF //Arquivo#Ordem#Descricao
			For j := 1 To Len( aResumo[i,2,6] )
				cTexto += aResumo[i,2,6,j,1] + Space(10) +;
							aResumo[i,2,6,j,2] + Space(02) +;
							aResumo[i,2,6,j,3] + _CRLF
				
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto +=  _CRLF
		cTexto += STR0102 + _CRLF //Atualizacoes - SXB: Consultas Padroes
		If Len(aResumo[i,2,7]) > 0
			cTexto += STR0101 + Space(2) + STR0093 + Space(2) + STR0098 + Space(3) + STR0103 + Space(2) + STR0090 + Space(13) + STR0104 + _CRLF //Arquivo#Tipo#Sq#Coluna#Descricao#Conteudo
			For j := 1 To Len( aResumo[i,2,7] )
				cTexto += PadR(aResumo[i,2,7,j,1],6) + Space(06) +;
							aResumo[i,2,7,j,2] + Space(03) +;
							aResumo[i,2,7,j,3] + Space(07) +;
							PadR(aResumo[i,2,7,j,4],2) + Space(02) +;
							PadR(aResumo[i,2,7,j,5],20)+ Space(02) +;
							Left(aResumo[i,2,7,j,8],160) + _CRLF
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
	    EndIf
	    
		If Type("aResumo[" + AllTrim(Str(i))+ ",2,8]") == "A"
			cTexto +=  _CRLF
			cTexto += STR0105 + _CRLF //Atualizacoes de rotinas
			If Len(aResumo[i,2,8]) > 0
				cTexto += STR0076  + Space(12) + STR0076 + _CRLF //Rotina#Status
				For j := 1 To Len( aResumo[i,2,8] )
					cTexto += aResumo[i,2,8,j] + _CRLF
				Next j
			Else
				cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
		    EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacoes SX1 - Pergunte³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto +=  _CRLF
		cTexto += STR0107 + _CRLF // "Atualizacoes - SX1: Perguntas de parametrizacao"
		If Len(aResumo[i,2,10]) > 0
			cTexto += STR0108 + Space(2) + STR0088 + Space(1) + STR0109 + Space(3) + STR0110 + Space(3) + STR0093 + Space(2) + STR0034 + _CRLF //Grupo#Ordem#Pergunte#Variavel#Tipo#Tamanho
			For j := 1 To Len( aResumo[i,2,10] )
				cTexto += PadR(aResumo[i,2,10,j,1],6) + Space(06) +;			//Grupo
							aResumo[i,2,10,j,2] + Space(02) +;					//Ordem
							aResumo[i,2,10,j,3] + Space(06) +; 				//Pergunte
							PadR(aResumo[i,2,10,j,6],2) + Space(02) +;		//Variavel
							PadR(aResumo[i,2,10,j,7],20) + Space(06) +; 		//Tipo
							STR(aResumo[i,2,10,j,8],160) + _CRLF				//Tamanho   
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
	    EndIf
	    
	    
	    
	   cTexto +=  _CRLF
		cTexto += STR0132 + _CRLF //Atualizacoes - SX9: Relacionamentos
		If Len(aResumo[i,2,11]) > 0
			cTexto += STR0101 + STR0088 + STR0051 + _CRLF //Arquivo#Ordem#Descricao
			For j := 1 To Len( aResumo[i,2,11] )
				cTexto += aResumo[i,2,11,j,1] + Space(10) +;
							aResumo[i,2,11,j,2] + Space(02) +;
							aResumo[i,2,11,j,3] + _CRLF
				
			Next j
		Else
			cTexto += STR0065 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
		
	Next
	
	If MemoWrite(cFile,cTexto)
		MsgInfo(STR0111) //Arquivo de LOG salvo com sucesso!
	Else
		MsgStop(STR0112 + STR(FError())) //Erro na gravação do arquivo de Log 
	EndIf

EndIf

Return(cTexto)


//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFGrvLog
Grava os Dados da Execucao do LOG

@author 	Evandro dos Santos Oliveira
@since 	 	01.07.2015
@version 	1.0

@param	 	aResumo	Array com as informações do LOG.
			
@return	cTexto	
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function TAFFreeObj(oObjeto,lFreeChildren)

	Local   lRet          := .T.
	Default lFreeChildren := .F.
	
	If lRet
	    If oObjeto <> Nil
	        If lFreeChildren
	            oObjeto:FreeChildren()
	        Else
	            oObjeto:Free()
	        EndIf
	    EndIf
	EndIf    
	
Return()

//-----------------------------------------------------------------------
/*/{Protheus.doc} FVldCmbBox
Realiza a corrreção dos combos que possuem espaços entre as informações 

@author 	Rodrigo Aguilar
@since 	 	22/12/2015
@version 	1.0
			
@return	cTexto	
		
/*/
//----------------------------------------------------------------------
Static function FVldCmbBox()

local aX3CBOX := {}
local i := 0

aadd( aX3CBOX, { "CEJ_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. Valido;1=Reg. Invalido", "0=Reg. Valido;1=Reg. Invalido" } ) 
aadd( aX3CBOX, { "CEM_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. Valido;1=Reg. Invalido", "0=Reg. Valido;1=Reg. Invalido" } ) 
aadd( aX3CBOX, { "CEX_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg.valido;1=Reg.invalido", "0=Reg.valido;1=Reg.invalido" } ) 
aadd( aX3CBOX, { "CEY_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. valido;1=Reg. invalido", "0=Reg. valido;1=Reg. invalido" } ) 
aadd( aX3CBOX, { "CFQ_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. valido;1=Reg. invalido", "0=Reg. valido;1=Reg. invalido" } ) 
aadd( aX3CBOX, { "CFV_STATUS", "0=Reg.Válido;1=Reg.Inválido", "0=Reg.valido;1=Reg.invalido", "0=Reg.valido;1=Reg.invalido" } ) 
aadd( aX3CBOX, { "CFY_STATUS", "0=Reg.Válido;1=Reg.Inválido", "0=Reg.Valido;1=Reg.Invalido", "0=Reg.Valido;1=Reg.Invalido" } ) 
aadd( aX3CBOX, { "CG0_STATUS", "0=Reg.Válido;1=Reg.Inválido", "0=Reg.Valido;1=Reg.Invalido", "0=Reg.Valido;1=Reg.Invalido" } ) 
aadd( aX3CBOX, { "CG2_STATUS", "0=Reg.Válido;1=Reg.Inválido", "0=Reg.Valido;1=Reg.Invalido", "0=Reg.Valido;1=Reg.Invalido" } ) 
aadd( aX3CBOX, { "CGH_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. valido;1=Reg. invalido", "0=Reg. valido;1=Reg. invalido" } ) 
aadd( aX3CBOX, { "CGI_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. valido;1=Reg. invalido", "0=Reg. valido;1=Reg. invalido" } ) 
aadd( aX3CBOX, { "CGJ_STATUS", "0= Reg. Válido;1= Reg. Inválido", "0= Reg. Valido;1= Reg. Invalido", "0= Reg. Valido;1= Reg. Invalido" } ) 
aadd( aX3CBOX, { "CGK_DOACAO", "01=Cheque;02=Transferência;03=Depósito;04=Outros;05=Dinheiro;06=Bens;07=Serviços", "01=Cheque;02=Transferencia;03=Deposito;04=Otros;05=Dinero;06=Bienes;07=Servicios", "01=Cheque;02=Transferencia;03=Deposito;04=Otros;05=Dinero;06=Bienes;07=Servicios" } ) 
aadd( aX3CBOX, { "CGK_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. valido;1=Reg. invalido", "0=Reg. valido;1=Reg. invalido" } ) 
aadd( aX3CBOX, { "CGM_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. Valido;1=Reg. Invalido", "0=Reg. Valido;1=Reg. Invalido" } ) 
aadd( aX3CBOX, { "CGW_STATUS", "0=Reg. Válido;1=Reg. Inválido", "0=Reg. Valido;1=Reg. Invalido", "0=Reg. Valido;1=Reg. Invalido" } ) 
aadd( aX3CBOX, { "CM0_STATUS", "0=Reg.Válido;1=Reg.Inválido;2=Reg.Transmitido;3=Reg.Transmitido com inconsistência;4=Reg.Transmitido válido;9=Em Processamento", "0=Reg.Valido;1=Reg.Invalido;2=Reg.Transmitido;3=Reg.Transmitido con inconsistencia;4=Reg.Transmitido valido;9=En Marcha", "0=Reg.Valido;1=Reg.Invalido;2=Reg.Transmitido;3=Reg.Transmitido con inconsistencia;4=Reg.Transmitido valido;9=En Marcha" } ) 
aadd( aX3CBOX, { "CM0_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CM5_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CMC_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CMR_STATUS", "0=Reg.Válido;1=Reg.Inválido;2=Reg.Transmitido;3=Reg.Transmitido com inconsistência;4=Reg.Transmitido válido;9=Em Processamento", "0=Reg.Valido;1=Reg.Invalido;2=Reg.Transmitido;3=Reg.Transmitido con inconsistencia;4=Reg.Transmitido valido;9=En procesam.", "0=Reg.Valido;1=Reg.Invalido;2=Reg.Transmitido;3=Reg.Transmitido con inconsistencia;4=Reg.Transmitido valido;9=En procesam." } ) 
aadd( aX3CBOX, { "CMR_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CRC_EVENTO", "I=Inclusão;A=Alteração;E=Exclusão", "I=Inclusion;A=Modificacion;E=Borrado", "I=Inclusion;A=Modificacion;E=Borrado" } ) 
aadd( aX3CBOX, { "CRC_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CRD_EVENTO", "I=Inclusão;A=Alteração;E=Exclusão", "I=Inclusion;A=Modificacion;E=Borrado", "I=Inclusion;A=Modificacion;E=Borrado" } ) 
aadd( aX3CBOX, { "CRD_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CRE_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CRF_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CRG_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } ) 
aadd( aX3CBOX, { "CRH_ATIVO" , "1=Sim;2=Não", "1=Si;2=No", "1=Si;2=No" } )  
aadd( aX3CBOX, { "CUP_UNSLFX", "1=Por Hora;2=Por Dia;3=Por Semana;4=Por Quinzena;5=Por Mês;6=Por Tarefa;7=Não Aplicável", "1=Por Hora;2=Por Día;3=Por Semana;4=Por Quincena;5=Por Mes;6=Por tarea;7=No aplicable", "1=Por Hora;2=Por Día;3=Por Semana;4=Por Quincena;5=Por Mes;6=Por tarea;7=No aplicable" } ) 
aadd( aX3CBOX, { "CUP_INDPRO", "1=Normal;2=Decorrente de Decisão Judicial;3=Tomou posse mas não entrou exercício", "1=Normal;2=Resultante de decisión judicial;3=Tomó pose pero no entró en ejercicio", "1=Normal;2=Resultante de decisión judicial;3=Tomó pose pero no entró en ejercicio" } ) 
aadd( aX3CBOX, { "CUP_TIPPRO", "1=Nomeação cargo efetivo;2=Nomeação cargo em comissão;3=Incorporação (militar);4=Matrícula (militar);5=Reinclusão (militar)", "1=Nombramiento cargo efectivo;2=Nombramiento cargo en comisión;3=Incorporación (militar);4=Matrícula (militar);5=Reinclusión", "1=Nombramiento cargo efectivo;2=Nombramiento cargo en comisión;3=Incorporación (militar);4=Matrícula (militar);5=Reinclusión" } ) 
aadd( aX3CBOX, { "CUP_TPJORN", "1=Jornada Semanal (segunda a domingo);2=Demais tipos de jornada", "1=Jornada semanal (lunes a domingo);2=Otros tipos de jornada", "1=Jornada semanal (lunes a domingo);2=Otros tipos de jornada" } ) 
aadd( aX3CBOX, { "CUP_TPINST", "1=CNPJ;2=CPF;3=CAEPF;4=CNO", "1=CNPJ;2=CPF;3=CAEPF;4=CNO", "1=CNPJ;2=CPF;3=CAEPF;4=CNO" } )  

//Realiza a atualização dos valores de combobox que estão incorretos conforme relação acima
SX3->(DbSetOrder( 2 ) )	
For i := 1 To len( aX3CBOX )
	If SX3->( MsSeek( padr( aX3CBOX[ i,1 ], len( SX3->X3_CAMPO ) ) ) ) 
		if Reclock( 'SX3', .F. )
			SX3->X3_CBOX    := alltrim( aX3CBOX[ i,2 ] )
			SX3->X3_CBOXSPA := alltrim( aX3CBOX[ i,3 ] )
			SX3->X3_CBOXENG := alltrim( aX3CBOX[ i,4 ] )
			SX3->( msUnlock() )
		endif 
	endif
next
				
Return()
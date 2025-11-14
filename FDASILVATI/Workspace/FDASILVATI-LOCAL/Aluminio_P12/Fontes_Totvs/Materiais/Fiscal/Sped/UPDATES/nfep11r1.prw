#INCLUDE "Protheus.ch"	
#INCLUDE "nfeupdr1.ch"
#INCLUDE "FILEIO.CH"
#DEFINE _CRLF	Chr(13) + Chr(10)
#DEFINE NFEP11 1
#DEFINE COLABUPDATE 2


//------------------------------------------------------------------------
/*/{Protheus.doc} ColabUpdate
Compatibilizador do TOTVS Colaboração.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		lWizard Verifica se o compatilizador será automatico ou manual

@return	cLog		
@obs		Versao 10.0  - Release I 	
/*/
//----------------------------------------------------------------------- 

Main Function ColabUpdate() 

TelaUpdate(COLABUPDATE)

Return()

//------------------------------------------------------------------------
/*/{Protheus.doc} NFEP11R1
Compatibilizador de tabelas e campos para NF-e e NFS-e Protheus 11

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		lWizard Verifica se o compatilizador será automatico ou manual

@return		cLog		
@obs		Versao 10.0  - Release I 	
/*/
//----------------------------------------------------------------------- 

Main Function NFEP11R1() 

TelaUpdate(NFEP11)

Return()

//------------------------------------------------------------------------
/*/{Protheus.doc} TelaUpdate
Compatibilizador de tabelas e campos para NF-e e NFS-e Protheus 11

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		lWizard Verifica se o compatilizador será automatico ou manual

@return		cLog		
@obs		Versao 10.0  - Release I 	
/*/
//----------------------------------------------------------------------- 

Static Function TelaUpdate(nParam,lWizard)

Local aEmpresas  := {}
Local aListUpd   := {}
Local aTitulos   := {' ', 'Id.', 'Update', 'Status', STR0058 } //Boletim Técnico

Local cLog		 := ''
Local cTxtIntro  := ''

Local lMarcaItem := .T.

Local nListUpd	 := 0

Local oDlgUpd
Local oListUpd
Local oNo        := LoadBitMap(GetResources(),"LBNO")
Local oOk        := LoadBitMap(GetResources(),"LBOK")

Private aDados   := {}
Private nUpdate	:= 0   

Default lWizard	:= .F.
Default nParam	 := NFEP11

nUpdate := nParam 
// Ignora os registros deletados no sigamat.emp
SET DELETED ON

cTxtIntro := "<table width='100%' border=0.5>"
cTxtIntro += "<tr>"
cTxtIntro += "<td colspan='2'><font face='Tahoma' size='+1'>"+ STR0001 //Este programa tem por objetivo compatibilizar o ambiente do cliente 
cTxtIntro += STR0002+"</font></td>"//conforme as atualizacoes selecionadas na lista abaixo:
cTxtIntro += "<td></td>"
cTxtIntro += "</tr>
cTxtIntro += "<tr>"
cTxtIntro += "<td colspan='2'><font face='Tahoma' color='#FF0000' size='+1'>"+ STR0003 +"<b>"+STR0004+"</b><br>"//Estas atualizacoes somente poderao ser realizadas em modo ###exclusivo!   
cTxtIntro += STR0005 //"Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas na atualização."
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
	nModulo := 44 
	lMsFinalAuto := .F.
	
	//-- Obtem a lista de Updates disponiveis para execucao:
	aListUpd   := GetListUpd()
	
	If cPaisLoc == "ARG"
		cMsgTitle := STR0101 + "11!"//Update Compatibilizador - Nota Fiscal Eletrônica da Argentina - Protheus "
	else
		if nParam == NFEP11
			cMsgTitle := STR0006 + "11!"//Update Compatibilizador - Nota Fiscal Eletrônica e Nota Fiscal Eletronica de Serviço - Protheus "
		else
			cMsgTitle := STR0110 + "11!"//Update Compatibilizador - Nota Fiscal Eletrônica e Nota Fiscal Eletronica de Serviço - Protheus "
		endif	
	endif
	If lWizard
		For nListUpd := 1 To Len(aListUpd) 
			aListUpd[nListUpd][1]:= .T.
		Next
		RpcClearEnv()
	    cLog	:= NfeProcUpd(aListUpd, aEmpresas, lWizard)
	Else  
     
		DEFINE MSDIALOG oDlgUpd; 
		TITLE cMsgTitle; 
		FROM 00,00 TO 500,700 PIXEL
		
		TSay():New(002,005,{|| cTxtIntro },oDlgUpd,,,,,,.T.,,,340,200,,,,.T.,,.T.)
		
		oListUpd := TWBrowse():New(	40,07,335,155,,aTitulos,,oDlgUpd,,,,,,,,,,,,,"ARRAY",.T.)
		oListUpd:bLDblClick := {|| aListUpd[oListUpd:nAt,1] := !aListUpd[oListUpd:nAt,1], oListUpd:Refresh()}
		oListUpd:SetArray( aListUpd )
		oListUpd:bLine      := {|| {	If(aListUpd[oListUpd:nAt,1], oOk, oNo),;
								   		aListUpd[oListUpd:nAT,2],;
										aListUpd[oListUpd:nAT,3],;
										aListUpd[oListUpd:nAT,4],;
										aListUpd[oListUpd:nAT,5] } }
	
	
		TButton():New( 210,005, STR0007, oDlgUpd,; //Marca/Desmarca Pendentes
						{|| Aeval(aListUpd,{|aElem| aElem[1] := If(aElem[4] == STR0018, lMarcaItem, .F.)}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() },; //Pendente
						075,015,,,,.T.,,,,,,)

		TButton():New( 210,140, STR0008, oDlgUpd,; //Marca/Desmarca Todos
						{|| Aeval(aListUpd,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() },; 
						075,015,,,,.T.,,,,,,)


		TButton():New( 210,270, STR0009, oDlgUpd,; //Selecionar Empresas
						{|| aEmpresas := NFESelectSM0(@aEmpresas) },; 
						075,015,,,,.T.,,,,,,)


		TButton():New( 230,005, STR0010, oDlgUpd,; //'Processar...'
						{|| RpcClearEnv(), MsgRun(STR0011,,{||NFEProcUpd( aListUpd, aEmpresas ,lWizard)}), oDlgUpd:End()},; //Aguarde o termino do Processamento
						075,015,,,,.T.,,,,,,)

		TButton():New( 230,140, STR0012, oDlgUpd,; //Cancelar
						{|| RpcClearEnv(), oDlgUpd:End()},; 
						075,015,,,,.T.,,,,,,)	
		
		ACTIVATE MSDIALOG oDlgUpd CENTERED
	EndIf
EndIf
Return cLog


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEProcUpd
PROCESSA A ATUALIZACAO DO AMBIENTE

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		aListUpd	Lista de Campos a serem criados/atualizados.
			aEmpresas	Lista de empresas selecionadas para atualizar. 
			lWizard Verifica se o compatilizador será automatico ou manual.
			
@return		cLog		 		
@obs		
/*/
//---------------------------------------------------------------------- 


Static Function NFEProcUpd( aListUpd, aEmpresas, lWizard )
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

Local aSX2       := {}
Local aSIX       := {}
Local aSX3       := {}
Local aSX5       := {}
Local aSX7       := {}
Local aSXA       := {}
Local aSXB       := {}
Local aSX6       := {}
Local aExcFun    := {}
Local aAtualiza  := {{},{},{},{},{},{},{},{},{},{}}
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

aEstrutSX2 := {	"X2_CHAVE"	, "X2_PATH"		, "X2_ARQUIVO"	, "X2_NOME"		, "X2_NOMESPA"	, "X2_NOMEENG"	,"X2_DELET"		, "X2_MODO"		,;
				"X2_TTS"	, "X2_ROTINA"	, "X2_PYME"		,  "X2_UNICO"	}

aEstrutSIX := {	"INDICE"	, "ORDEM"		, "CHAVE"		, "DESCRICAO"	, "DESCSPA"		, "DESCENG"		, "PROPRI"		, "F3"			,;
				"NICKNAME", "SHOWPESQ"}

aEstrutSX3 := {	"X3_ARQUIVO", "X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"		, "X3_TAMANHO"	, "X3_DECIMAL"	, "X3_TITULO"	, "X3_TITSPA"	,;
		  		"X3_TITENG" , "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	, "X3_PICTURE"	, "X3_VALID"	, "X3_USADO"	, "X3_RELACAO"	,;
				"X3_F3"		, "X3_NIVEL"	, "X3_RESERV"	, "X3_CHECK"	, "X3_TRIGGER"	, "X3_PROPRI"	, "X3_BROWSE"	, "X3_VISUAL"	,;
				"X3_CONTEXT", "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"		, "X3_CBOXSPA"	, "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"		,;
				"X3_INIBRW"	, "X3_GRPSXG"	, "X3_FOLDER"	, "X3_PYME"		, "X3_ORTOGRA"	, "X3_IDXFLD"}

aEstrutSX5 := {	"X5_TABELA"	, "X5_CHAVE"	, "X5_DESCRI"	, "X5_DESCSPA"	, "X5_DESCENG"}

aEstrutSX7 := {	"X7_CAMPO"	, "X7_SEQUENC"	, "X7_REGRA"	, "X7_CDOMIN"	, "X7_TIPO"		, "X7_SEEK"		, "X7_ALIAS"	, "X7_ORDEM"	,;
				"X7_CHAVE"	, "X7_PROPRI"	, "X7_CONDIC" }

aEstrutSXA := { "XA_ALIAS"	, "XA_ORDEM"	, "XA_DESCRIC"	, "XA_DESCSPA"	, "XA_DESCENG"	, "XA_PROPRI"	}

aEstrutSXB := { "XB_ALIAS"	, "XB_TIPO"		, "XB_SEQ"		, "XB_COLUNA"	, "XB_DESCRI"	, "XB_DESCSPA"	, "XB_DESCENG"	, "XB_CONTEM"	,;
				"XB_WCONTEM" }

aEstrutSX6 := {	"X6_FIL"	, "X6_VAR"		, "X6_TIPO"		, "X6_DESCRIC"	, "X6_DSCSPA"	, "X6_DSCENG"	, "X6_DESC1"	, "X6_DSCSPA1"	,;
				"X6_DSCENG1", "X6_DESC2"	, "X6_DSCSPA2"	, "X6_DSCENG2"	, "X6_CONTEUD"	, "X6_CONTSPA"	, "X6_CONTENG"	, "X6_PROPRI"	,;
				"X6_PYME"	, "X6_VALID"	, "X6_INIT"		, "X6_DEFPOR"	, "X6_DEFSPA"	, "X6_DEFENG" 	}
				
				
aEstrutSX1	:= { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
				"X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2",;
				"X1_DEFENG2",	"X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSP4",;
				"X1_DEFENG4","X1_CNT04",	"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP",;
				"X1_PICTURE","X1_IDFIL" }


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
			aSXB       := {}
			aAtualiza  := {{},{},{},{},{},{},{},{},{},{}}
			aOrdem     := {}
			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³INICIO DAS ATUALIZACOES³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nAux := 1 To Len(aListUpd)
				If aListUpd[nAux,1]
			
					//-- Obtem a lista de tarefas conforme updates selecionados na lista
					if cPaisLoc =="BRA"						
						If nUpdate == NFEP11
							aTarefas := NFE11R101(aListUpd[nAux,2], @aOrdem)
						else
							aTarefas := ColUpd001(aListUpd[nAux,2], @aOrdem)
						endif	
					else
						aTarefas := ARG11R101(aListUpd[nAux,2], @aOrdem)
					endif	
			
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
			        	AAdd( aSX7, aTarefas[5,i] )
			        Next
			        
					For i := 1 To Len(aTarefas[7]) //-- SXA
			        	AAdd( aSXA, aTarefas[6,i] )
			        Next
					
					For i := 1 To Len(aTarefas[8]) //-- SXB
			        	AAdd( aSXB, aTarefas[7,i] )
			        Next					

					For i := 1 To Len(aTarefas[9]) //-- SX1
			        	AAdd( aSX1, aTarefas[9,i] )
			        Next					

				EndIf
			Next
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PROCESSA ATUALIZACOES - SX2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX2->(DbSetOrder(1))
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
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX3 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PROCESSA ATUALIZACOES - SIX³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SIX->(DbSetOrder(1))	
			For i := 1 To Len(aSIX)
				If !Empty(aSIX[i,1])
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
					Aviso(STR0013,STR0014+ aArqUpd[i] + STR0015,{STR0016},2) //Atencao!###Ocorreu um erro desconhecido durante a atualizacao da tabela : ###. Verifique a integridade do dicionario e da tabela.###
				EndIf
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX5 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX7 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SXA ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SXA->(DbSetOrder(1))
			For i := 1 To Len(aSXA)
				If !Empty(aSXA[i,1])
					If !SXA->(Msseek( aSXA[i,1] + aSXA[i,2]))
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SXB ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SXB->(DbSetOrder(1)) //--XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
			For i := 1 To Len(aSXB)
				If !Empty(aSXB[i,1])
					If !SXB->(Msseek( PadR(aSXB[i,1],Len(SXB->XB_ALIAS)) + aSXB[i,2] + aSXB[i,3] + aSXB[i,4] ))
						RecLock("SXB",.T.)
						SX5->X5_FILIAL := xFilial('SX5')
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


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PROCESSA ATUALIZACOES - SX6³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX6->(DbSetOrder(1))
			For i := 1 To Len(aSX6)
				If 	!SX6->(MsSeek(PadR(aSX6[i,1],Len(SX6->X6_FIL)) + aSX6[i,2] ))
					RecLock("SX6",.T.)
					lExistSX6 := .F.
				Else
					RecLock('SX6',.F.)
					lExistSX6 := .T.
				EndIf
				For j:=1 To Len(aSX6[i])
					If SX6->(FieldPos(aEstrutSX6[j])) > 0						
						If lExistSX6 .And. alltrim(upper(aEstrutSX6[j])) == "X6_CONTEUD"
							AAdd( aExistSX6,{SX6->X6_FIL ,SX6->X6_VAR ,SX6->X6_TIPO ,STR0102,"","","","","",STR0103,"","",SX6->X6_CONTEUD} )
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
			aExistSX6 	:= {}

			/* Atualização do Codigo Siaf na tabela CC2 - Função FisAtuCC2 do ImpSped */
			if cPaisLoc =="BRA" 
				dbSelectArea("CC2")
				If CC2->(FieldPos('CC2_CDSIAF')>0) .and. FindFunction("FisAtuCC2")
					FisAtuCC2()
				EndIf
			endif	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX1 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			
			
			

			RpcClearEnv()			
			AAdd(aResumo, {aEmpresas[nEmpresa,2] + ' - ' + aEmpresas[nEmpresa,3] + ': ' + aEmpresas[nEmpresa,4], aAtualiza} )

		EndIf
	EndIf
Next


cLog := NFEViewLog( aResumo , lWizard )

Return cLog

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GetListUpd³ Autor ³Vitor Raspa            ³ Data ³ 13.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Lista com os Updates disponiveis para Realizacao ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


//-----------------------------------------------------------------------
/*/{Protheus.doc} GetListUpd
Retorna a Lista com os Updates disponiveis para Realizacao

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param	
			
@return		aList	Lista de Updates disponiveis.		
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function GetListUpd()
Local aList     := {}
Local nX      := 0
Local aRet		:= {}                              

If cPaisLoc == "BRA"
	If nUpdate == NFEP11
		aRet:= NFE11R10Des()
	else
		aRet:= ColUpd1Des()
	endif	
else
	//Lista de UPD ArGentina
	aRet:= ARG11R10Des()
endif	

For nX := 1 To Len(aRet)

	AAdd( aList, {	.F.,;
					aRet[nX][2],;
					aRet[nX][3],;
					IF(aRet[nX][4], STR0017, STR0018),; //Executado###Pendente
					aRet[nX][5] } )
Next
Return(aList)


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFESelectSM0
Exibe janela para escolha das empresas que devem ser processadas

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param	 	aEmpresas	Array que sera carregada as empresas(REFERENCIA)
			
@return		aEmpresas	Array com as informacoes das empresas.
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function NFESelectSM0(aEmpresas)
Local oDlgSM0
Local oListBox
Local aHList     := {}
Local oOk        := LoadBitMap(GetResources(),"LBOK")
Local oNo        := LoadBitMap(GetResources(),"LBNO")
Local lMarcaItem := .T.

DEFINE MSDIALOG oDlgSM0 TITLE STR0019 From 9,0 To 30,52

AAdd( aHList, ' ')
AAdd( aHList, STR0020 )//Empresa
AAdd( aHList, STR0021 )//Filial
AAdd( aHList, STR0022 )//Nome
AAdd( aHList, STR0023 ) //Id.

oListBox := TWBrowse():New(005,005,155,145,,aHList,,oDlgSM0,,,,,,,,,,,,, "ARRAY", .T. )
oListBox:SetArray( aEmpresas )
oListBox:bLine := {|| {	If(aEmpresas[oListBox:nAT,1], oOk, oNo),;
						aEmpresas[oListBox:nAT,2],;
						aEmpresas[oListBox:nAT,3],;
						aEmpresas[oListBox:nAT,4],;
						aEmpresas[oListBox:nAT,5]}}

oListBox:bLDblClick := {|| aEmpresas[oListBox:nAt,1] := !aEmpresas[oListBox:nAt,1], oListBox:Refresh()}

DEFINE SBUTTON FROM    4,170 TYPE 1 ACTION (oDlgSM0:End())   ENABLE OF oDlgSM0
DEFINE SBUTTON FROM 18.5,170 TYPE 11 ACTION (Aeval(aEmpresas,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem,,oListBox:Refresh()) ONSTOP STR0024 ENABLE OF oDlgSM0 //Marca/Desmarca

ACTIVATE MSDIALOG oDlgSM0 CENTERED

Return( aEmpresas )


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEViewLog
Exibe o LOG das atualizacoes realizadas.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param	 	aResumo	Array com as informações do LOG.
			lWizard Verifica se o compatilizador será automatico ou manual.
			
@return		cLog	
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function NFEViewLog( aResumo, lWizard )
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
	nModulo := 44 
	lMsFinalAuto := .F.
	
	If lWizard 
		
		cLog := NFEGrvLog( aResumo, lWizard )
				
	Else
		DEFINE FONT oFont NAME "Tahoma" SIZE 0, -10
	
		DEFINE MSDIALOG oDlg TITLE STR0025 PIXEL FROM 00,00 TO 450,650 //'LOG das Atualizacoes'
	
		oPanel := tPanel():New(005,114,"",oDlg,,,,,CLR_WHITE,210, 202, .T.) 
		oPanel:Hide()
	
		oTree           := DbTree():New(005,005,220,110,oDlg,,,.T.)
		oTree:LShowHint := .F.
		oTree:oFont     := oFont
		oTree:bChange   := {|| NFEShowItem( oPanel, oTree, aResumo ) }
		
		DEFINE SBUTTON FROM 210,260 TYPE 13 ACTION (MsFreeObj(@oPanel, .T.), NFEGrvLog( aResumo, lWizard )) ENABLE OF oDlg
		DEFINE SBUTTON FROM 210,295 TYPE 1 ACTION (MsFreeObj(@oPanel, .T.), oDlg:End()) ENABLE OF oDlg
	
		//-- Chama a rotina de construcao do Tree
		MsgRun(STR0026,,{|| NFETreeLog(oTree, aResumo)} ) //'Aguarde, Montando o Tree com as atualizacoes...'
	
		ACTIVATE MSDIALOG oDlg CENTERED
	
	EndIf
	
	RpcClearEnv()
EndIf

If !lWizard
	cLog := ''
EndIf

Return cLog


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFETreeLog
Monta o Tree com as atualizacoes realizadas

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param	 	oTree	Objeto do Tree a ser montado 
			aResumo	Array com as informações do LOG.
			
@return		Nil	
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function NFETreeLog(oTree, aResumo)
Local j
Local cQuebra:= ''
Local nCount := 0
For nCount := 1 To Len( aResumo )

	oTree:AddTree(aResumo[nCount,1] + Space(30),.T.,,,"FOLDER5","FOLDER6",Space(15))
	
		//-- SX2
		oTree:AddTree('SX2 - '+STR0027,.T.,,,"FOLDER5","FOLDER6",Space(15))//Arquivos
		If Len(aResumo[nCount,2,1]) > 0
			For j := 1 To Len( aResumo[nCount,2,1] )
				oTree:AddTreeItem( STR0028 + aResumo[nCount,2,1,j,4],'',, 'SX2' + StrZero(nCount,3) + ',2,1,' + StrZero(j,3) )//Arquivo: 
			Next j
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15))//Nenhuma atualizacao realizada
		EndIf
		oTree:EndTree()

		//-- SIX
		oTree:AddTree('SIX - '+STR0030,.T.,,,"FOLDER5","FOLDER6",Space(15))//Indices
		If Len(aResumo[nCount,2,2]) > 0
			For j := 1 To Len( aResumo[nCount,2,2] )
				oTree:AddTreeItem( STR0031 + aResumo[nCount,2,2,j,4],'',,'SIX' + StrZero(nCount,3) + ',2,2,' + StrZero(j,3) )//Indice: 
			Next j
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15))//Nenhuma atualizacao realizada
		EndIf
		oTree:EndTree()

		//-- SX3
		oTree:AddTree('SX3 - '+STR0033,.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,3]) > 0
			For j := 1 To Len( aResumo[nCount,2,3] )
				If cQuebra <> aResumo[nCount,2,3,j,1]
					If !Empty(cQuebra)
						oTree:EndTree()
					EndIf
					oTree:AddTree(STR0034 + aResumo[nCount,2,3,j,1],.T.,,,"FOLDER5","FOLDER6",Space(15))//Tabela: 						
					cQuebra := aResumo[nCount,2,3,j,1]
				EndIf
				oTree:AddTreeItem( STR0035 + aResumo[nCount,2,3,j,3],'',,'SX3' + StrZero(nCount,3) + ',2,3,' + StrZero(j,3))//Campo: 
			Next j
			oTree:EndTree()
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15)) //"Nenhuma atualizacao realizada"
		EndIf
		oTree:EndTree()

		//-- SX5
		oTree:AddTree('SX5 - '+STR0037,.T.,,,"FOLDER5","FOLDER6",Space(15))//Tabelas Genericas
		If Len(aResumo[nCount,2,4]) > 0
			For j := 1 To Len( aResumo[nCount,2,4] )
				oTree:AddTreeItem( STR0034 + aResumo[nCount,2,4,j,3],'',,'SX5' + StrZero(nCount,3) + ',2,4,' + StrZero(j,3))//Tabela: 
			Next j
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15)) //Nenhuma atualizacao realizada 
		EndIf
		oTree:EndTree()

		//-- SX6
		oTree:AddTree('SX6 - '+STR0032,.T.,,,"FOLDER5","FOLDER6",Space(15))//Parametros
		If Len(aResumo[nCount,2,9]) > 0
			For j := 1 To Len( aResumo[nCount,2,9] )
				oTree:AddTreeItem( 'Parametro: ' + aResumo[nCount,2,9,j,1] + aResumo[nCount,2,9,j,2],'',,'SX6' + StrZero(nCount,3) + ',2,9,' + StrZero(j,3))
			Next j
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15))//Nenhuma atualizacao realizada
		EndIf
		oTree:EndTree()

		//-- SX7
		oTree:AddTree('SX7 - '+STR0036,.T.,,,"FOLDER5","FOLDER6",Space(15))//Gatilhos
		If Len(aResumo[nCount,2,5]) > 0
			For j := 1 To Len( aResumo[nCount,2,5] )
				oTree:AddTreeItem( STR0038 + aResumo[nCount,2,5,j,1] + '/' + aResumo[nCount,2,5,j,2],'',,'SX7' + StrZero(nCount,3) + ',2,5,' + StrZero(j,3))//Gatilho: 
			Next j
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15)) //Nenhuma atualizacao realizada
		EndIf
		oTree:EndTree()
		
		//-- SXA
		oTree:AddTree('SXA - '+STR0039,.T.,,,"FOLDER5","FOLDER6",Space(15))//Pastas (Folders)
		If Len(aResumo[nCount,2,6]) > 0
			For j := 1 To Len( aResumo[nCount,2,6] )
				oTree:AddTreeItem( STR0040 + aResumo[nCount,2,6,j,3],'',, 'SXA' + StrZero(nCount,3) + ',2,6,' + StrZero(j,3)) //"Pasta: "
			Next j
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15))//'Nenhuma atualizacao realizada'
		EndIf
		oTree:EndTree()

		//-- SXB
		oTree:AddTree('SXB - '+STR0041,.T.,,,"FOLDER5","FOLDER6",Space(15))//Consultas Padroes
		If Len(aResumo[nCount,2,7]) > 0
			For j := 1 To Len( aResumo[nCount,2,7] )
				If aResumo[nCount,2,7,j,2] == '1'
					oTree:AddTreeItem( STR0042 + aResumo[nCount,2,7,j,5],'',, 'SXB' + StrZero(nCount,3) + ',2,7,' + StrZero(j,3))//Consulta: 
				EndIf
			Next j
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15))//Nenhuma atualizacao realizada
		EndIf
		oTree:EndTree()
		
        If Type("aResumo[" + AllTrim(Str(nCount))+ ",2,8]") == "A"
			//-- Rotinas de ajuste de base de dados
			oTree:AddTree(STR0043,.T.,,,"FOLDER5","FOLDER6",Space(15))//Rotinas de ajuste de base de dados
			If Len(aResumo[nCount,2,8]) > 0
				For j := 1 To Len( aResumo[nCount,2,8] )
					oTree:AddTreeItem( STR0044 + aResumo[nCount,2,8,j],'',, 'Rot' + StrZero(nCount,3) + ',2,8,' + StrZero(j,3))//Rotina: 
				Next j
			Else
				oTree:AddTreeItem( STR0029,'',,Space(15)) //Nenhuma atualizacao realizada
			EndIf
			oTree:EndTree()
		EndIf
		
		//-- SX1
		oTree:AddTree('SX1 - '+STR0106 ,.T.,,,"FOLDER5","FOLDER6",Space(15)) //Perguntas
		If Len(aResumo[nCount,2,10]) > 0
			For j := 1 To Len( aResumo[nCount,2,10] )
				oTree:AddTreeItem( STR0042 + aResumo[nCount,2,10,j,1],'',, 'SX1' + StrZero(nCount,3) + ',2,10,' + StrZero(j,3))//Consulta: 		
			Next j
		Else
			oTree:AddTreeItem( STR0029,'',,Space(15))//Nenhuma atualizacao realizada
		EndIf
		oTree:EndTree()

		
		
		
	oTree:EndTree()
Next nCount

Return


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEShowItem
Visualiza o item selecionado no Tree

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param	 	oPanel	Objeto do Painel de Logs.
			oTree	Objeto do Tree a ser montado 
			aResumo	Array com as informações do LOG.
			
@return		Nil	
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function NFEShowItem( oPanel, oTree, aResumo )
Local cTab     := Left( oTree:GetCargo(), 3 )
Local cElem    := SubStr( oTree:GetCargo(), 4, 12)
Local oFont
Local cTpParam := ''


aDados := aClone(aResumo)

DEFINE FONT oFont NAME 'Arial' SIZE 0, -12 BOLD

MsFreeObj(@oPanel, .T.)
oPanel:Hide()

If !Empty(cTab)
	If cTab == 'SX2'
	
	    @ 005,005 To 020, 205 Label STR0034 Of oPanel Pixel //Tabela:
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
        @ 025,005 To 040,100  Label STR0028 Of oPanel Pixel //'Arquivo:'
        @ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
        @ 025,105 To 040,205 Label 'Path:' Of oPanel Pixel
        @ 030,108 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
        @ 045,005 To 060,100 Label STR0045 Of oPanel Pixel //Descrição:
        @ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
       
        @ 045,105 To 060,205 Label STR0046 Of oPanel Pixel //Modo de Acesso:
        @ 050,108 Say IF(Upper(&('aDados[' + cElem +',8]')) ==  'E', STR0047, STR0048); //Exclusivo###Compartilhado
        			Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
		@ 065,005 To 080,205 Label STR0044 Of oPanel Pixel //Rotina:
		@ 070,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SIX'

	    @ 005,005 To 020, 205 Label STR0028 Of oPanel Pixel //Arquivo:
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 025,005 To 040,030 Label STR0049 Of oPanel Pixel //Ordem:
		@ 030,008 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,035 To 040,205 Label STR0050 Of oPanel Pixel //Chave:
		@ 030,038 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,005 To 060,205 Label STR0045 Of oPanel Pixel //Descrição:
		@ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
	
	ElseIf cTab == 'SX3'

	    @ 005,005 To 020,205 Label STR0028 Of oPanel Pixel //Arquivo:
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,070 Label STR0035 Of oPanel Pixel //Campo:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,075 To 040,170 Label STR0052 Of oPanel Pixel //Titulo:
		@ 030,078 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,175 To 040,205 Label STR0049 Of oPanel Pixel //Ordem:
		@ 030,178 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,005 To 060,205 Label STR0045 Of oPanel Pixel //Descrição:
		@ 050,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,005 To 080,040 Label STR0051 Of oPanel Pixel //Tamanho:
		@ 070,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,045 To 080,080 Label STR0053 Of oPanel Pixel //Decimal:
		@ 070,048 Say &('aDados[' + cElem +',6]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,085 To 080,170 Label 'Picture' Of oPanel Pixel
		@ 070,088 Say &('aDados[' + cElem +',13]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,175 To 080,205 Label STR0054 Of oPanel Pixel //Usado:
		@ 070,178 Say If(x3uso(&('aDados[' + cElem +',15]')), STR0055, STR0056) Of oPanel Pixel COLOR CLR_BLUE FONT oFont //Sim###Não
		
		@ 085,005 To 100,205 Label STR0057 Of oPanel Pixel //Validação:
		@ 090,008 Say Left(&('aDados[' + cElem +',14]'),55) + ;
					If(Len(&('aDados[' + cElem +',14]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 105,005 To 120,205 Label STR0059 Of oPanel Pixel //Inicializador Padrão:
		@ 110,008 Say Left(&('aDados[' + cElem +',16]'),55) + ;
					If(Len(&('aDados[' + cElem +',16]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 125,005 To 140,205 Label STR0060 Of oPanel Pixel //Inicializador Padrão (Browse):
		@ 130,008 Say Left(&('aDados[' + cElem +',33]'),55) +; 
					If(Len(&('aDados[' + cElem +',33]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 145,005 To 160,205 Label STR0061 Of oPanel Pixel //Modo de Edição:
		@ 150,008 Say Left(&('aDados[' + cElem +',32]'),55) +;
					If(Len(&('aDados[' + cElem +',32]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 165,005 To 180,040 Label STR0062 Of oPanel Pixel //Contexto:
		@ 170,008 Say If(Upper(&('aDados[' + cElem +',25]')) == 'V', 'Virtual', 'Real') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,045 To 180,085 Label STR0063 Of oPanel Pixel //Propriedade:
		@ 170,048 Say If(Upper(&('aDados[' + cElem +',24]')) == 'A', 'Alterar', 'Visualizar') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 

		@ 165,090 To 180,125 Label STR0064 Of oPanel Pixel //Browse:
		@ 170,093 Say If(Upper(&('aDados[' + cElem +',23]')) == 'S', 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,130 To 180,175 Label STR0065 Of oPanel Pixel //Cons. Padrão:
		@ 170,133 Say &('aDados[' + cElem +',17]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,180 To 180,205 Label STR0066 Of oPanel Pixel //Pasta:
		@ 170,183 Say &('aDados[' + cElem +',35]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 185,005 To 200,205 Label STR0067 Of oPanel Pixel //Lista de Opções:
		@ 190,008 Say &('aDados[' + cElem +',28]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 

	ElseIf cTab == 'SX5'
	    @ 005,005 To 020,040 Label STR0068 Of oPanel Pixel //Tabela:
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 005,045 To 020,085 Label STR0069 Of oPanel Pixel //Chave:
		@ 010,048 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 025,005 To 040,205 Label STR0045 Of oPanel Pixel //Descrição:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont			

	ElseIf cTab == 'SX6'
	    @ 005,005 To 020,085 Label STR0071 Of oPanel Pixel //Parametro:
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
		
		@ 005,090 TO 020,150 Label STR0070 Of oPanel Pixel //Tipo:
		@ 010,093 Say cTpParam Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 025,005 To 060,205 Label STR0045 Of oPanel Pixel //Descrição:
		@ 032,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont			
		@ 039,008 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont			
		@ 046,008 Say &('aDados[' + cElem +',10]')Of oPanel Pixel COLOR CLR_BLUE FONT oFont			

		@ 065,005 To 080,205 Label STR0072 Of oPanel Pixel //Conteúdo:
		@ 072,008 Say &('aDados[' + cElem +',13]')Of oPanel Pixel COLOR CLR_BLUE FONT oFont			

	ElseIf cTab == 'SX7'
	
		@ 005,005 To 020,050 Label STR0073 Of oPanel Pixel //Origem:
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 005,055 To 020,105 Label STR0074 Of oPanel Pixel //Destino:
		@ 010,058 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,110 To 020,145 Label 'Seq.:' Of oPanel Pixel
		@ 010,113 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,150 To 020,205 Label STR0070 Of oPanel Pixel //Tipo:
		@ 010,153 Say If(AllTrim(&('aDados[' + cElem +',5]')) == 'P', STR0075 , If(AllTrim(&('aDados[' + cElem +',4]')) == 'E', STR0076, STR0077)); //Primário##Estrangeiro##Posicionamento
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label STR0078 Of oPanel Pixel //Regra:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,035 Label STR0079 Of oPanel Pixel //Posiciona?
		@ 050,008 Say If(Upper(&('aDados[' + cElem +',6]')) == 'S', STR0055, STR0056) Of oPanel Pixel COLOR CLR_BLUE FONT oFont //Sim###Não
		
		@ 045,040 To 060,070 Label 'Alias:' Of oPanel Pixel
		@ 050,043 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,075 To 060,105 Label STR0049 Of oPanel Pixel//Ordem:
		@ 050,078 Say &('aDados[' + cElem +',8]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,005 To 080,205 Label STR0050 Of oPanel Pixel //Chave:
		@ 070,008 Say Left(&('aDados[' + cElem +',9]'),55) + IF(Len(&('aDados[' + cElem +',9]')) > 55, '...', '') ;
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 085,005 To 100,205 Label STR0080 Of oPanel Pixel //Condicao:
		@ 090,008 Say &('aDados[' + cElem +',11]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
	ElseIf cTab == 'SXA'
	
		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,050 To 020,090 Label STR0049 Of oPanel Pixel //Ordem:
		@ 010,053 Say &('aDados[' + cElem +',02]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,005 To 040,205 Label STR0045 Of oPanel Pixel //Descrição:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SXB'
		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label STR0045 Of oPanel Pixel //'Descrição:'
		@ 030,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'Rot'
		@ 005,005 To 020,200 Label STR0081 Of oPanel Pixel //Mensagens:
		@ 010,008 Say &('aDados[' + cElem +']') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
	ElseIf cTab == 'SX1'
		@ 005,005 To 020,050 Label STR0107 Of oPanel Pixel //Grupo:
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,060 To 020,100 Label STR0049 Of oPanel Pixel //Ordem:
		@ 010,063 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
		@ 005,110 To 020,150 Label STR0108 Of oPanel Pixel //Pergunte:
		@ 010,113 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,050 Label STR0109 Of oPanel Pixel //Variavel:
		@ 030,008 Say &('aDados[' + cElem +',6]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
		@ 025,060 To 040,100 Label STR0070 Of oPanel Pixel //Tipo:
		@ 030,063 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,110 To 040,150 Label STR0051 Of oPanel Pixel //Tamanho:
		@ 030,113 Say &('aDados[' + cElem +',8]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
	
	EndIf

	oPanel:Refresh(.T.)
	oPanel:Show()
EndIf

Return


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEGrvLog
Grava os Dados da Execucao do LOG

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param	 	aResumo	Array com as informações do LOG.
			lWizard Verifica se o compatilizador será automatico ou manual
			
@return	 	cTexto	
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function NFEGrvLog( aResumo, lWizard )
Local cTexto := ''
Local i      := 0
Local j      := 0
Local w		:= 0
Local cFile  := ''         
Local cMask  := STR0082+"(*.TXT) |*.txt|" //Arquivos Texto 

If !lWizard 
	cFile := cGetFile(cMask,"")
EndIf

If !Empty(cFile) .Or. lWizard
	For i := 1 To Len(aResumo)
		
		cTexto += Repl('=',220)
		cTexto += _CRLF		
		cTexto += STR0020+': ' + aResumo[i,1] + _CRLF //Empresa
		cTexto += Repl('=',220)
	
		cTexto += _CRLF
		cTexto += STR0085 + _CRLF //Atualizacoes - SX2: Tabelas
		If Len(aResumo[i,2,1]) > 0
			cTexto += STR0083 + _CRLF //'Alias  Path                                      Arquivo   Descricao                       Modo Acesso' 
			For j := 1 To Len( aResumo[i,2,1] )
			cTexto += aResumo[i,2,1,j,1] + Space(04) +;
						aResumo[i,2,1,j,2] + Space(02) +;
						aResumo[i,2,1,j,3] + Space(02) +;
						PadR(aResumo[i,2,1,j,4],30) + Space(02) +;
						If(Upper(aResumo[i,2,1,j,8]) == 'E', STR0047, STR0048 ) + _CRLF //Exclusivo ### Compartilhado  
			Next j
		Else
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto +=  _CRLF
		cTexto += STR0084 + _CRLF //Atualizacoes - SIX: Indices
		If Len(aResumo[i,2,2]) > 0
			cTexto += STR0086  + _CRLF //Indice  Ordem  Chave                                               Descricao
			For j := 1 To Len( aResumo[i,2,2] )
				cTexto += aResumo[i,2,2,j,1] + Space(09) +;
							aResumo[i,2,2,j,2] + Space(02) +;
							PadR(Left(aResumo[i,2,2,j,3],50),50) + Space(02) +;
							Left(aResumo[i,2,2,j,4],50) + _CRLF
			Next j
		Else
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	    
		cTexto += _CRLF
		cTexto += STR0087 + _CRLF //Atualizacoes - SX3: Dicionario de Dados
		If Len(aResumo[i,2,3]) > 0
			cTexto += STR0088 + _CRLF //Arquivo  Ordem  Campo       Tipo  Tamanho  Decimais  Titulo        Descricao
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
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto +=  _CRLF
		cTexto += STR0089 + _CRLF //Atualizacoes - SX5: Tabelas Genericas
		If Len(aResumo[i,2,4]) > 0
			cTexto += STR0090 + _CRLF //Tabela  Chave   Descricao
			For j := 1 To Len( aResumo[i,2,4] )
				cTexto += aResumo[i,2,4,j,1] + Space(06) +;
							aResumo[i,2,4,j,2] + Space(02) +;
							aResumo[i,2,4,j,3] + _CRLF
			Next j
		Else
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto += _CRLF
		cTexto += STR0091 + _CRLF //Atualizacoes - SX7: Gatilhos
		If Len(aResumo[i,2,5]) > 0
			cTexto += STR0092 + _CRLF //Origem      Destino     Seq  Regra
			For j := 1 To Len( aResumo[i,2,5] )
				cTexto += PadR(aResumo[i,2,5,j,1],10) + Space(02) +;
							PadR(aResumo[i,2,5,j,4],10) + Space(02) +;
							aResumo[i,2,5,j,2] + Space(02) +;
							aResumo[i,2,5,j,3] + _CRLF
			Next j
		Else
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto +=  _CRLF
		cTexto += STR0093 + _CRLF //Atualizacoes - SXA: Pastas
		If Len(aResumo[i,2,6]) > 0
			cTexto += STR0094 + _CRLF //Arquivo  Ordem  Descricao
			For j := 1 To Len( aResumo[i,2,6] )
				cTexto += aResumo[i,2,6,j,1] + Space(10) +;
							aResumo[i,2,6,j,2] + Space(02) +;
							aResumo[i,2,6,j,3] + _CRLF
				
			Next j
		Else
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
		EndIf
	
		cTexto +=  _CRLF
		cTexto += STR0095 + _CRLF //Atualizacoes - SXB: Consultas Padroes
		If Len(aResumo[i,2,7]) > 0
			cTexto += STR0096 + _CRLF //Arquivo  Tipo  Sq  Coluna  Descricao             Conteudo
			For j := 1 To Len( aResumo[i,2,7] )
				cTexto += PadR(aResumo[i,2,7,j,1],6) + Space(06) +;
							aResumo[i,2,7,j,2] + Space(02) +;
							aResumo[i,2,7,j,3] + Space(06) +;
							PadR(aResumo[i,2,7,j,4],2) + Space(02) +;
							PadR(aResumo[i,2,7,j,5],20) + Space(06) +;
							Left(aResumo[i,2,7,j,8],160) + _CRLF
			Next j
		Else
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
	    EndIf
		If Type("aResumo[" + AllTrim(Str(i))+ ",2,8]") == "A"
			cTexto +=  _CRLF
			cTexto += STR0097 + _CRLF //Atualizacoes de rotinas
			If Len(aResumo[i,2,8]) > 0
				cTexto += STR0098 + _CRLF //Rotina            Status
				For j := 1 To Len( aResumo[i,2,8] )
					cTexto += aResumo[i,2,8,j] + _CRLF
				Next j
			Else
				cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
		    EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacoes SX1 - Pergunte³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto +=  _CRLF
		cTexto += STR0104 + _CRLF // "Atualizacoes - SX1: Perguntas de parametrizacao"
		If Len(aResumo[i,2,10]) > 0
			cTexto += STR0105 + _CRLF 
			For j := 1 To Len( aResumo[i,2,10] )
				cTexto += PadR(aResumo[i,2,10,j,1],6) + Space(06) +;		//Grupo
							aResumo[i,2,10,j,2] + Space(02) +;				//Ordem
							aResumo[i,2,10,j,3] + Space(06) +; 				//Pergunte
							PadR(aResumo[i,2,10,j,6],2) + Space(02) +;		//Variavel
							PadR(aResumo[i,2,10,j,7],20) + Space(06) +; 	//Tipo
							STR(aResumo[i,2,10,j,8],160) + _CRLF		//Tamanho   
			Next j
		Else
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
	    EndIf
		
		cTexto +=  _CRLF
		cTexto += "Atualizacoes - SX6: Parametros" + _CRLF // "Atualizacoes - SX6: Parametros"
		If Len(aResumo[i,2,9]) > 0
			cTexto += "Parametro  Tipo  Desc.Por  Desc.Esp  Desc.Ing  Cont.Por  Cont.Ing  Cont.Esp" + _CRLF
			For j := 1 To Len( aResumo[i,2,9] )
				For w := 1 To Len( aResumo[i,2,9,j] )
					cTexto += iif (!Empty(aResumo[i,2,9,j,w]),aResumo[i,2,9,j,w]+ Space(02),"")
				Next w
				cTexto += _CRLF
			Next j
		Else
			cTexto += STR0029 + _CRLF //Nenhuma atualizacao realizada.
	    EndIf
		
	Next
	
	If !lWizard 
		NFESavLog(cFile,cTexto)
		MsgInfo(STR0099) //Arquivo de LOG salvo com sucesso!
	EndIf	
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	MsgAlert( STR0100 ) //"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 
Return( lOpen )



//-----------------------------------------------------------------------
/*/{Protheus.doc} NFESavLog
Salva o arquivo de log do compatibilizador

@author Cleiton Genuino
@since 23.01.2017
@version 1.0

@param		cFile		Nome do arquivo a ser salvo
@param		cTexto		Texto do arquivo a ser salvo

@return
@obs
/*/
//----------------------------------------------------------------------
Static Function NFESavLog(cFile, cTexto)
Local nHandle 	:= 0
Local cMask   	:= STR0082+"(*.TXT) |*.txt|" //Arquivos Texto
Local cExtension	:= ".TXT"
Default cFile  	:= cGetFile(cMask,"")
Default cTexto 	:= ""

if len(cFile) >= 5
		if !(cExtension $ Upper(SUBSTR(cFile,-4,4))) //Se estiver sem extensão no nome do arquivo
		  cFile+=cExtension
		EndIf
endif


If !File(cFile)  // Arquivo não existe
	// Cria o arquivo de log
	nHandle := FCreate(cFile,FC_NORMAL)
	FSeek(nHandle, 0)	// Posiciona no inicio do arquivo de log
Else	// Arquivo existe
	nHandle := FOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
	FSeek(nHandle, 0, FS_END)	// Posiciona no fim do arquivo de log
EndIf
FWrite(nHandle,cTexto,len(cTexto)) // Grava o conteudo da variavel no arquivo de log
FClose(nHandle) // Fecha o arquivo de log

Return

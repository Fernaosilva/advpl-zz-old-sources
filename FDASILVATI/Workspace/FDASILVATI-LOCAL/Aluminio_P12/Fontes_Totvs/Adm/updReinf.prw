#Include 'Protheus.ch'
#DEFINE _CRLF	Chr(13) + Chr(10)

#define FIN_LAST_UPDATED 		 "21/09/2015"

//FILIAL
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€"
#DEFINE X3_RES					"€€"

//OBRIGATORIO-NAO ALTERAVEL
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_NAO_ALT			"Ü+"

//VIRTUAL

#DEFINE X3_USADO_VIRTUAL			"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_VIRTUAL			"’€" 
 
//NORMAL
#DEFINE X3_USADO_NORMAL			"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_NORMAL			"šA" 

//OBRIGATORIO-ALTERAVEL
#DEFINE X3_USADO_OBRIG_ALT 		"€€€€€€€€€€€€€€ " 
#DEFINE X3_RESEROBRIG 			"…€"
 
//OBRIGATORIO - NAO USADO 
#DEFINE X3_USADO_OBRINAOU 		"€€€€€€€€€€€€€€ " 
#DEFINE X3_RES_NAO_USADO			"„€"

//NAO USADO 
#DEFINE X3_RES_NOR_NAOUSADO		"ÆA"



/*/{Protheus.doc}UPDREINF
Função principal de chamada do update do dicionario de dados para atender ao REINF     
@return nil 

@author Karen Honda 
@since  26/07/2016
	 
/*/

Main Function UPDREINF()

Local aEmpresas  := {}
Local aListUpd   := {}
Local aTitulos   := {' ', 'Update', 'Descrição', 'Status', 'Boletim Técnico'}

Local cTxtIntro  := ''

Local lMarcaItem := .T.

Local oDlgUpd
Local oListUpd
Local oNo        := LoadBitMap(GetResources(),"LBNO")
Local oOk        := LoadBitMap(GetResources(),"LBOK")

Private aDados   := {}        

// Ignora os registros deletados no sigamat.emp
SET DELETED ON

cTxtIntro := "<table width='100%' border=0.5>"
cTxtIntro += "<tr>"
cTxtIntro += "<td colspan='2'><font face='Tahoma' size='+1'>Esta rotina tem como função atualizar o dicionário de Dados do Sistema "
cTxtIntro += "para atender a REINF. Somente para ambiente TOP.</font></td>"
cTxtIntro += "<td></td>"
cTxtIntro += "</tr>
cTxtIntro += "<tr>"
cTxtIntro += "<td colspan='2'><font face='Tahoma' color='#FF0000' size='+1'>Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros</b><br>"
cTxtIntro += "  usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um <br>"
cTxtIntro += "  BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização."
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
	nModulo := 02
	lMsFinalAuto := .F.
	
	//-- Obtem a lista de Updates disponiveis para execucao:
	aListUpd   := GetListUpd()
	
	
		DEFINE MSDIALOG oDlgUpd; 
		TITLE 'Update Compatibilizador - REINF - Compras/Faturamento/Financeiro - Protheus 11' ;
		FROM 00,00 TO 500,700 PIXEL
		
		TSay():New(002,007,{|| cTxtIntro },oDlgUpd,,,,,,.T.,,,340,204,,,,.T.,,.T.)
		
		oListUpd := TWBrowse():New(	60,09,335,145,,aTitulos,,oDlgUpd,,,,,,,,,,,,,"ARRAY",.T.)
		oListUpd:bLDblClick := {|| aListUpd[oListUpd:nAt,1] := !aListUpd[oListUpd:nAt,1], oListUpd:Refresh()}
		oListUpd:SetArray( aListUpd )
		oListUpd:bLine      := {|| {	If(aListUpd[oListUpd:nAt,1], oOk, oNo),;
								   		aListUpd[oListUpd:nAT,2],;
										aListUpd[oListUpd:nAT,3],;
										aListUpd[oListUpd:nAT,4],;
										aListUpd[oListUpd:nAT,5] } }
	
	
		TButton():New( 210,005, 'Marca/Desmarca Pendentes', oDlgUpd,;
						{|| Aeval(aListUpd,{|aElem| aElem[1] := If(aElem[4] == 'Pendente', lMarcaItem, .F.)}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() },; 
						075,015,,,,.T.,,,,,,)
	
		TButton():New( 210,140, 'Marca/Desmarca Todos', oDlgUpd,;
						{|| Aeval(aListUpd,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() },; 
						075,015,,,,.T.,,,,,,)
	
	
		TButton():New( 210,270, 'Selecionar Empresas', oDlgUpd,;
						{|| aEmpresas := RNFSelectSM0(@aEmpresas) },; 
						075,015,,,,.T.,,,,,,)
	
	
		TButton():New( 230,005, 'Cancelar', oDlgUpd,;
						{|| RpcClearEnv(), oDlgUpd:End()},; 
						075,015,,,,.T.,,,,,,)	

		TButton():New( 230,140, 'Processar...', oDlgUpd,;
						{|| RpcClearEnv(), MsgRun('Aguarde o termino do Processamento',,{||RNFProcUpd( aListUpd, aEmpresas )}),MsgAlert("Fim de atualização!"), oDlgUpd:End()},; 
						075,015,,,,.T.,,,,,,)
		
		ACTIVATE MSDIALOG oDlgUpd CENTERED
	
EndIf
Return 


/*/{Protheus.doc}RNFProcUpd
Função de processamento do update do dicionario de dados para atender ao REINF     
@param aListUpd ,array, Array com a lista de updates dos modulos selecionada
@param aEmpresas,array, Array com a lista de empresas selecionada
@return nil 

@author Karen Honda 
@since  26/07/2016
	 
/*/

Static Function RNFProcUpd( aListUpd, aEmpresas )
Local nAux       := 0
Local nEmpresa   := 0

Local aEstrutSIX := {}
Local aEstrutSX1 := {}
Local aEstrutSX2 := {}
Local aEstrutSX3 := {}
Local aEstrutSXB := {}
Local aEstrutSX9 := {}
Local aEstrutSX7 := {}
Local aEstrutSX5 := {}
Local aEstrutSXA := {}

Local aSX1       := {}
Local aSX2       := {}
Local aSIX       := {}
Local aSX3       := {}  
Local aSXB       := {}
Local aSX9       := {}
Local aSX7       := {}
Local aSX5       := {}
Local aSXA       := {}			
Local aAtualiza  := {{},{},{},{},{},{},{},{},{},{}}
Local aArqUpd    := {} 

Local cLog		 := ''

Local lDelInd    := .F.

Local i          := 0
Local j          := 0
Local aOrdem	:= {}

Local lSX5	 := .F.
Local cUnico := ""

Private aTarefas   := {}
Private aResumo    := {}

aEstrutSX1 := {"X1_GRUPO"	, "X1_ORDEM"	, "X1_PERGUNT", "X1_VARIAVL", "X1_TIPO"	, "X1_TAMANHO", ;
				 "X1_DECIMAL"	, "X1_PRESEL"	, "X1_GSC"	   	, "X1_VALID"	, "X1_VAR01"	, "X1_DEF01"	, ;
				 "X1_CNT01"	, "X1_DEF02"	, "X1_DEF03"	, "X1_DEF04"	, "X1_DEF05"	,"X1_F3" 		,;
				 "X1_PYME"		, "X1_GRPSXG"	, "X1_PICTURE" }


aEstrutSX2 := {"X2_CHAVE"		, "X2_PATH"	, "X2_ARQUIVO", "X2_NOME"  	, "X2_NOMESPA", "X2_NOMEENG", ;
				 "X2_ROTINA"	, "X2_MODO"	, "X2_MODOUN"	, "X2_MODOEMP", "X2_DELET"	, "X2_TTS"		, ;
				 "X2_UNICO"		, "X2_PYME"	, "X2_MODULO" }
				
aEstrutSIX := {"INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
               "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

aEstrutSX3 := {"X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
               "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
               "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
               "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
               "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
               "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

aEstrutSXB := {"XB_ALIAS"	, "XB_TIPO"		, "XB_SEQ"		, "XB_COLUNA"	, "XB_DESCRI"	, "XB_DESCSPA"	, "XB_DESCENG"	, "XB_CONTEM"	,;
				 "XB_WCONTEM" }

aEstrutSX9 := {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR"}

aEstrutSX7 := {"X7_CAMPO"	, "X7_SEQUENC"	, "X7_REGRA"	, "X7_CDOMIN"	, "X7_TIPO"		, "X7_SEEK"		, "X7_ALIAS"	, "X7_ORDEM"	,;
				 "X7_CHAVE"	, "X7_PROPRI"	, "X7_CONDIC" }

aEstrutSX5 := {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

aEstrutSXA := {"XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI"}

aEstrutSX6 := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

For nEmpresa := 1 To Len(aEmpresas)
	If aEmpresas[nEmpresa,1]
		lOpen := MyOpenSm0Ex()
		If lOpen
			SM0->(DbGoTo(aEmpresas[nEmpresa,5]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 02 
			lMsFinalAuto := .F.

			aTarefas   := {}
			aSX1       := {}
			aSX2       := {}
			aSIX       := {}
			aSX3       := {}
			aSXB       := {}
			aSX9       := {}
			aSX7       := {}       
			aSX5       := {}
			aSXA       := {} 
			aSX6       := {}
			aAtualiza  := {{},{},{},{},{},{},{},{},{},{},{},{}}
			aOrdem     := {}
			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³INICIO DAS ATUALIZACOES³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nAux := 1 To Len(aListUpd)
				If aListUpd[nAux,1]
			
					//-- Obtem a lista de tarefas conforme updates selecionados na lista
					aTarefas := RNFTarSel(aListUpd[nAux,2], @aOrdem)
			
			        For i := 1 To Len(aTarefas[1]) //-- SX2
			        	AAdd( aSX2, aTarefas[1,i] )
			        Next
			
			        For i := 1 To Len(aTarefas[2]) //-- SIX
			        	AAdd( aSIX, aTarefas[2,i] )
			        Next
			
					For i := 1 To Len(aTarefas[3]) //-- SX3
						AAdd( aSX3, aTarefas[3,i] )
					Next
			
			        For i := 1 To Len(aTarefas[4]) //-- SXB
			        	AAdd( aSXB, aTarefas[4,i] )
			        Next 
			        
			        For i := 1 To Len(aTarefas[5]) //-- SX9
			        	AAdd( aSX9, aTarefas[5,i] )
			        Next					

			        For i := 1 To Len(aTarefas[6]) //-- SX7
			        	AAdd( aSX7, aTarefas[6,i] )
			        Next 
			        
 			        For i := 1 To Len(aTarefas[7]) //-- SX5
			        	AAdd( aSX5, aTarefas[7,i] )
			        Next						

 			        For i := 1 To Len(aTarefas[8]) //-- SXA
			        	AAdd( aSXA, aTarefas[8,i] )
			        Next						

 			        For i := 1 To Len(aTarefas[9]) //-- SX1
			        	AAdd( aSX1, aTarefas[9,i] )
			        Next						

					For i := 1 To Len(aTarefas[10]) //--SX6	
						AAdd( aSX6, aTarefas[10,i])	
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
					cUnico := ""
				Else
					RecLock('SX2',.F.)
					cUnico := SX2->X2_UNICO
				EndIf
				For j:=1 To Len(aSX2[i])
					If SX2->(FieldPos(aEstrutSX2[j])) > 0
						SX2->(FieldPut(FieldPos(aEstrutSX2[j]),aSX2[i,j]))
					EndIf
				Next j

				SX2->(dbCommit())
				SX2->(MsUnLock())
				
				If Len(aSX2[i]) > 11 .and. !Empty(cUnico)
					If !( StrTran( Upper( AllTrim( cUnico ) ), ' ', '' ) == StrTran( Upper( AllTrim( aSX2[i,13]  ) ), ' ', '' ) )
						If MSFILE( RetSqlName( aSX2[i,1] ),RetSqlName( aSX2[i,1] ) + '_UNQ'  )
							TcInternal(60,RetSqlName(aSX2[i,1]) + "|" + RetSqlName(aSX2[i,1]) + "_UNQ") //Exclui sem precisar baixar o TOP
						Endif	
					EndIf
				EndIf

				AAdd(aAtualiza[1], aSX2[i] )
					
			Next i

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

			__SetX31Mode(.F.)
			For i := 1 To Len(aArqUpd)
				If Select(aArqUpd[i]) > 0
					DbSelectArea(aArqUpd[i])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[i])
				If __GetX31Error()
					MsgAlert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[i] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
				EndIf
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SXB ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SXB->(DbSetOrder(1)) //--XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
			For i := 1 To Len(aSXB)
				If !Empty(aSXB[i,1])
					If !SXB->(Msseek( PadR(aSXB[i,1],Len(SXB->XB_ALIAS)) + aSXB[i,2] + aSXB[i,3] + aSXB[i,4] ))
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
					
					AAdd( aAtualiza[4], aSXB[i] )
					
				EndIf
			Next i	  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX9 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX9->(DbSetOrder (2))
			For i := 1 To Len (aSX9)
				If !SX9->(DbSeek (aSX9[i][3]+aSX9[i][1]))
					RecLock ("SX9", .T.)
					For j := 1 To Len (aSX9[i])
						If (FieldPos (aEstrutSX9[j])>0)
							FieldPut(FieldPos(aEstrutSX9[j]), aSX9[i][j])
						EndIf
					Next j
					dbCommit()
					MsUnLock ()  
					AAdd( aAtualiza[5], aSX9[i] )
				EndIf
			Next i
			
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
					
					AAdd( aAtualiza[6], aSX7[i] )
					
				EndIf
			Next i 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX5 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			
			ProcRegua(Len(aSX5))

			dbSelectArea("SX5")
			dbSetOrder(1)
			For i:= 1 To Len(aSX5)
				If !Empty(aSX5[i][2])
					If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			    		lSX5 := .T.
						RecLock("SX5",.T.)
						For j:=1 To Len(aSX5[i])
							If !Empty(FieldName(FieldPos(aEstrutSX5[j])))
								FieldPut(FieldPos(aEstrutSX5[j]),aSX5[i,j])
							EndIf
						Next j
						SX5->(dbCommit())
						SX5->(MsUnLock())
						AAdd( aAtualiza[9], aSX5[i] )
					EndIf
				EndIf
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SXA ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SXA->(DbSetOrder(1))	
			For i := 1 To Len(aSXA)
				If !Empty(aSXA[i][1])
					If !SXA->(Msseek( PadR(aSXA[I,1],Len(SXA->XA_ALIAS)) + aSXA[i,2] ))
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
					AAdd( aAtualiza[7], aSXA[i] )
				EndIf
			Next i 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX1 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX1->(DbSetOrder(1)) //--X1_GRUPO + X1_ORDEM
			For i := 1 To Len(aSX1)
				If !Empty(aSX1[i,1])
					If !SX1->(Msseek( padr(aSX1[i,1],10) + aSX1[i,2]))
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
					
					AAdd( aAtualiza[8], aSX1[i] )
					
				EndIf
			Next i	  
			
			
			//ATUALIZANDO SX6
			dbSelectArea("SX6")
			dbSetOrder(1)
			For i := 1 To Len(aSX6)
				If !Empty(aSX6[i][2]) .And. !SX6->( dbSeek(aSX6[i,1]+aSX6[i,2]) )
					RecLock("SX6",.T.)
						
					For j := 1 To Len(aSX6[i])
						If !Empty(FieldName(FieldPos(aEstrutSX6[j])))
							FieldPut(FieldPos(aEstrutSX6[j]), aSX6[i, j])
						EndIf
					Next j
						
					dbCommit()
					MsUnLock()
				EndIf
			Next i
			
			
			For nAux := 1 To Len(aListUpd)
				If aListUpd[nAux,1]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ ATUALIZANDO O HELP ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
					RNFAtuHelp(aListUpd[nAux,2])
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ ATUALIZANDO O SXD ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
					RNFAtuSXD(aListUpd[nAux,2])
					
				EndIf
			Next nAux				
			
			RpcClearEnv()			
			AAdd(aResumo, {aEmpresas[nEmpresa,2] + ' - ' + aEmpresas[nEmpresa,3] + ': ' + aEmpresas[nEmpresa,4], aAtualiza} )

		EndIf
	EndIf
Next


cLog := RNFViewLog( aResumo )

Return cLog

/*/{Protheus.doc}GetListUpd
Função para retornar o array com os updates 
@return aList, array, array com os updates disponiveis

@author Karen Honda 
@since  26/07/2016
		 
/*/

Static Function GetListUpd()
Local aList     := {}
Local nX      := 0
Local aRet		:= {}                              

aRet:= RNFDescUPD()

For nX := 1 To Len(aRet)

	AAdd( aList, {	.F.,;
					aRet[nX][2],;
					aRet[nX][3],;
					IF(aRet[nX][4], 'Executado', 'Pendente'),;
					aRet[nX][5] } )
Next
Return(aList)


/*/{Protheus.doc}GetListUpd
Função para retornar o array de cada dicionario
@param  cUpdate, caracter, nome do update selecionado
@param  aOrdem, array, array com as ordens dos campos
@return aRet, array, array com os registros de cada dicionario

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFTarSel(cUpdate, aOrdem)
Local aRet      := {{},{},{},{},{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SXB                                    ³
//³ aRet[05] - Array com os dados SX9                                    ³
//³ aRet[06] - Array com os dados SX7                                    ³
//³ aRet[07] - Array com os dados SX5                                    ³
//³ aRet[08] - Array com os dados SXA                                    ³
//³ aRet[09] - Array com os dados SX1                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := RNFAtuSX2(cUpdate)
aRet[2] := RNFAtuSIX(cUpdate)
aRet[3] := RNFAtuSX3(cUpdate,@aOrdem)
aRet[4] := RNFAtuSXB(cUpdate)
aRet[5] := RNFAtuSX9(cUpdate)
aRet[6] := RNFAtuSX7(cUpdate)
aRet[7] := RNFAtuSX5(cUpdate)
aRet[8] := RNFAtuSXA(cUpdate)
aRet[9] := RNFAtuSX1(cUpdate)
aRet[10] := RNFAtuSX6()

Return(aRet)

/*/{Protheus.doc}RNFAtuSX1
Função para retornar o array de cada dicionario
@param  aSX1, array, array com os registros da SX1
@return  cUpdate, caracter, nome do update selecionado

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuSX1(cUpdate)
Local aSX1      := {}

Do Case
	
	Case "REINFCOM" $ cUpdate
		//chama funcao SX2 compras 
	Case "REINFFAT" $ cUpdate
		//chama funcao SX2 faturamento
	Case "REINFFIS" $ cUpdate
		//chama funcao SX2 fiscal	
	Case "REINFFIN" $ cUpdate
		// somente possui pergunte do extrator, verificar se irá liberar agora
		//aSX1 := aClone(FinAtuSX1())

EndCase				
		
Return(aSX1)

/*/{Protheus.doc}RNFAtuSX2
Função para retornar o array de cada dicionario
@param  aSX2, array, array com os registros da SX2
@return  cUpdate, caracter, nome do update selecionado

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuSX2(cUpdate)
Local aSX2      := {}

Do Case
	
	Case "REINFCOM" $ cUpdate
		//chama funcao SX2 compras 
	Case "REINFFAT" $ cUpdate
		//chama funcao SX2 faturamento
	Case "REINFFIS" $ cUpdate
		//chama funcao SX2 fiscal	
	Case "REINFFIN" $ cUpdate
		aSX2 := aClone(FinAtuSX2())

EndCase				
		
Return(aSX2)

/*/{Protheus.doc}RNFAtuSIX
Função para retornar o array de cada dicionario
@param  aSIX, array, array com os registros da SIX
@return  cUpdate, caracter, nome do update selecionado

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuSIX(cUpdate)
Local aSIX := {}

Do Case
	Case "REINFCOM" $ cUpdate
		//chama funcao de SIX de Com
	Case "REINFFAT" $ cUpdate
		//chama funcao de SIX de FAT
	Case "REINFFIS" $ cUpdate
		//chama funcao SX2 fiscal	
		 				
	Case "REINFFIN" $ cUpdate
		aSix := aClone(FinAtuSix())
		
						
EndCase
					
Return(aSIX)

/*/{Protheus.doc}RNFAtuSX3
Função para retornar o array de cada dicionario
@param  aSX3, array, array com os registros da SX3
@return  cUpdate, caracter, nome do update selecionado
@return  aOrdem, array, array com ordem dos campos

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuSX3(cUpdate, aOrdem)

Local aSX3      	:= {}
Default aOrdem		:= {}

Do Case
	// campos compras	
	Case "REINFCOM" $ cUpdate
		aSX3 := aClone(ComAtuSX3(@aOrdem,cUpdate))
	// campos financeiro
	Case "REINFFIN" $ cUpdate  
		aSX3 := aClone(FinAtuSX3(@aOrdem,cUpdate))
	// campos faturamento
	Case "REINFFAT" $ cUpdate
		//aSX3 := aClone(FatAtuSX3())
	Case "REINFFIS" $ cUpdate
		//chama funcao de SIX de FAT		 
EndCase			

Return(aSX3)

/*/{Protheus.doc}RNFAtuSXB
Função para retornar o array de cada dicionario
@param  aSXB, array, array com os registros da SXB
@return  cUpdate, caracter, nome do update selecionado

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuSXB(cUpdate)

Local aSXB := {}

Do Case
	Case "REINFFIN" $ cUpdate 
		aSXB := aClone(FinAtuSXB())
	
EndCase
	
Return(aSXB)

/*/{Protheus.doc}RNFAtuSX6
Função para retornar o array com a descrição de cada update
@param  aRet, array, array com a descrição de cada update

@author Karen Honda 
@since  26/07/2016
		 
/*/


Static Function RNFAtuSX6()
Local aSX6 := {}
Local nTamFil := FinTamSXG("033", TAMSX3("E2_FILIAL")[1])[1]

aAdd(aSX6, {Space(nTamFil), 'MV_PRFINS', 'C', 'Define o prefixo do inss ', '', '', 'na apuração do complemento ', '', '', 'de título', '', '', 'APR', 'APR', 'APR', 'S', 'S'})
aAdd(aSX6, {Space(nTamFil), 'MV_TPAPUIN', 'C', 'Define o tipo de título de apuração do inss', '', '', '', '', '', '', '', '', 'DP', 'DP', 'DP', 'S', 'S'})
aAdd(aSX6, {Space(nTamFil), 'MV_NATIND', 'C', 'Define a natureza do título ', '', '', '', '', '', '', '', '', 'DEB', 'DEB', 'DEB', 'S', 'S'})

Return aSX6

/*/{Protheus.doc}RNFDescUPD
Função para retornar o array com a descrição de cada update
@param  aRet, array, array com a descrição de cada update

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFDescUPD()

Local aRet		:= {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Numero sequencial conrforme implementado.             ³
//³ aRet[02] - (C) Nome da Function                                      ³
//³ aRet[03] - (C) Descritivo do Update                                  ³
//³ aRet[04] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[05] - (C) Numero do Chamado / Numero do BOPS       +             ³
//³ aRet[06] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//UPDATE FIN
AAdd(aRet, {"1", 'REINFFIN', 'Implementação do ambiente para o REINF, módulo Financeiro' ,AliasInDic("FKF"), 'Preparação do ambiente REINF módulo de Financeiro'})

//UPDATE FAT
//AAdd( aRet, {"2",'REINFFAT', 'Implementação do ambiente para o REINF, módulo Faturamento',AliasInDic("FKF")/*colocar validacao aqui compras*/, 'Preparação do ambiente REINF módulo de Faturamento'})

//UPDATE COM
//AAdd( aRet, {"3",'REINFCOM', 'Implementação do ambiente para o REINF, módulo Compras'    ,SA2->(FieldPos("A2_DESPORT")) > 0 /*colocar validacao aqui compras*/ , 'Preparação do ambiente REINF módulo de Compras'})

//UPDATE FIS
//AAdd( aRet, {"4",'REINFFIS', 'Implementação do ambiente para o REINF, módulo Fiscal'    ,.F./*colocar validacao aqui Fiscal*/ , 'Preparação do ambiente REINF módulo de Fiscal'})



Return( aRet )



/*/{Protheus.doc}RNFSelectSM0
Função para seleção das empresas para aplicacao do update
@param  aEmpresas, array, array com as empresas do ambiente
@return aEmpresas, array, array com as empresas selecionadas

@author Karen Honda 
@since  26/07/2016
		 
/*/

Static Function RNFSelectSM0(aEmpresas)
Local oDlgSM0
Local oListBox
Local aHList     := {}
Local oOk        := LoadBitMap(GetResources(),"LBOK")
Local oNo        := LoadBitMap(GetResources(),"LBNO")
Local lMarcaItem := .T.

DEFINE MSDIALOG oDlgSM0 TITLE 'Selecione as Empresas para o processamento...' From 9,0 To 30,52

AAdd( aHList, ' ')
AAdd( aHList, 'Empresa' )
AAdd( aHList, 'Filial' )
AAdd( aHList, 'Nome' )
AAdd( aHList, 'Id.')

oListBox := TWBrowse():New(005,005,155,145,,aHList,,oDlgSM0,,,,,,,,,,,,, "ARRAY", .T. )
oListBox:SetArray( aEmpresas )
oListBox:bLine := {|| {	If(aEmpresas[oListBox:nAT,1], oOk, oNo),;
						aEmpresas[oListBox:nAT,2],;
						aEmpresas[oListBox:nAT,3],;
						aEmpresas[oListBox:nAT,4],;
						aEmpresas[oListBox:nAT,5]}}

oListBox:bLDblClick := {|| aEmpresas[oListBox:nAt,1] := !aEmpresas[oListBox:nAt,1], oListBox:Refresh()}

DEFINE SBUTTON FROM    4,170 TYPE 1 ACTION (oDlgSM0:End())   ENABLE OF oDlgSM0
DEFINE SBUTTON FROM 18.5,170 TYPE 11 ACTION (Aeval(aEmpresas,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem,,oListBox:Refresh()) ONSTOP 'Marca/Desmarca' ENABLE OF oDlgSM0

ACTIVATE MSDIALOG oDlgSM0 CENTERED

Return( aEmpresas )


/*/{Protheus.doc}RNFViewLog
Função para visualizar o log de atualização
@param  aResumo, array, array com as atualizacoes

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFViewLog( aResumo )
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
	nModulo := 02 
	lMsFinalAuto := .F.
	
	
		DEFINE FONT oFont NAME "Tahoma" SIZE 0, -10
	
		DEFINE MSDIALOG oDlg TITLE 'LOG das Atualizacoes' PIXEL FROM 00,00 TO 450,650
	
		oPanel := tPanel():New(005,114,'',oDlg,,,,,CLR_WHITE,210, 202, .T.) 
		oPanel:Hide()
	
		oTree           := DbTree():New(005,005,220,110,oDlg,,,.T.)
		oTree:LShowHint := .F.
		oTree:oFont     := oFont
		oTree:bChange   := {|| RNFShowItem( oPanel, oTree, aResumo ) }
	
		DEFINE SBUTTON FROM 210,260 TYPE 13 ACTION (MsFreeObj(@oPanel, .T.), RNFGrvLog( aResumo ),MsgAlert('Arquivo de LOG salvo com sucesso!')) ENABLE OF oDlg
		DEFINE SBUTTON FROM 210,295 TYPE 1 ACTION (MsFreeObj(@oPanel, .T.), oDlg:End()) ENABLE OF oDlg
	
		//-- Chama a rotina de construcao do Tree
		MsgRun('Aguarde, Montando o Tree com as atualizacoes...',,{|| RNFTreeLog(oTree, aResumo)} )
	
		ACTIVATE MSDIALOG oDlg CENTERED
	
	
	
	RpcClearEnv()
EndIf

Return


/*/{Protheus.doc}RNFViewLog
Função para montar a arvore de visualizção do log de atualização
@param  oTree	, objeto, objeto tree
@param  aResumo, array, array com as atualizacoes
aResumo[1] - SX2 
aResumo[2] - SIX 
aResumo[3] - SX3
aResumo[4] - SXB 
aResumo[5] - SX9 
aResumo[6] - SX7 
aResumo[7] - SXA 
aResumo[8] - SX1
@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFTreeLog(oTree, aResumo)
Local j
Local cQuebra:= ''
Local nCount := 0
For nCount := 1 To Len( aResumo )
	
	cQuebra:= ''
	oTree:AddTree(aResumo[nCount,1] + Space(30),.T.,,,"FOLDER5","FOLDER6",Space(15))

		//-- SX2
		oTree:AddTree('SX2 - Arquivos',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,1]) > 0
			For j := 1 To Len( aResumo[nCount,2,1] )
				oTree:AddTreeItem( 'Arquivo: ' + aResumo[nCount,2,1,j,4],'',, 'SX2' + StrZero(nCount,3) + ',2,1,' + StrZero(j,3) )
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SIX
		oTree:AddTree('SIX - Indices',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,2]) > 0
			For j := 1 To Len( aResumo[nCount,2,2] )
				oTree:AddTreeItem( 'Indice: ' + aResumo[nCount,2,2,j,4],'',,'SIX' + StrZero(nCount,3) + ',2,2,' + StrZero(j,3) )
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX3
		oTree:AddTree('SX3 - Dicionario de Dados',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,3]) > 0
			For j := 1 To Len( aResumo[nCount,2,3] )
				If cQuebra <> aResumo[nCount,2,3,j,1]
					If !Empty(cQuebra)
						oTree:EndTree()
					EndIf
					oTree:AddTree('Tabela: ' + aResumo[nCount,2,3,j,1],.T.,,,"FOLDER5","FOLDER6",Space(15))						
					cQuebra := aResumo[nCount,2,3,j,1]
				EndIf
				oTree:AddTreeItem( 'Campo: ' + aResumo[nCount,2,3,j,3],'',,'SX3' + StrZero(nCount,3) + ',2,3,' + StrZero(j,3))
			Next j
			oTree:EndTree()
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SXB
		oTree:AddTree('SXB - Consultas Padroes',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,4]) > 0
			For j := 1 To Len( aResumo[nCount,2,4] )
				If aResumo[nCount,2,4,j,2] == '1'
					oTree:AddTreeItem( 'Consulta: ' + aResumo[nCount,2,4,j,5],'',, 'SXB' + StrZero(nCount,3) + ',2,4,' + StrZero(j,3))
				EndIf
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()
		
		//-- SX9
		oTree:AddTree('SX9 - Relacionamentos',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,5]) > 0
			For j := 1 To Len( aResumo[nCount,2,5] )
					oTree:AddTreeItem( 'Relacionamento: ' + aResumo[nCount,2,5,j,1] + '/' + aResumo[nCount,2,5,j,4],'',, 'SX9' + StrZero(nCount,3) + ',2,5,' + StrZero(j,3))
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()
		
		//-- SX7
		oTree:AddTree('SX7 - Gatilhos',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,6]) > 0
			For j := 1 To Len( aResumo[nCount,2,6] )
					oTree:AddTreeItem( 'Gatilhos: ' + aResumo[nCount,2,6,j,1] + '/' + aResumo[nCount,2,6,j,2],'',, 'SX7' + StrZero(nCount,3) + ',2,6,' + StrZero(j,3))
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SXA
		oTree:AddTree('SXA - Pastas',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,7]) > 0
			For j := 1 To Len( aResumo[nCount,2,7] )
					oTree:AddTreeItem( 'Alias: ' + aResumo[nCount,2,7,j,1] + '/' + aResumo[nCount,2,7,j,2],'',, 'SXA' + StrZero(nCount,3) + ',2,7,' + StrZero(j,3))
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX1
		oTree:AddTree('SX1 - Perguntes',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,8]) > 0
			For j := 1 To Len( aResumo[nCount,2,8] )
					oTree:AddTreeItem( 'Grupo: ' + aResumo[nCount,2,8,j,1] + '/' + aResumo[nCount,2,8,j,2],'',, 'SX1' + StrZero(nCount,3) + ',2,8,' + StrZero(j,3))
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()
		
    oTree:EndTree()
Next nCount

Return


/*/{Protheus.doc}RNFShowItem
Função para montar a tela de visualizção do log de atualização
@param  oPanel	, objeto, objeto oPanel
@param  oTree	, objeto, objeto tree
@param  aResumo, array, array com as atualizacoes
aResumo[1] - SX2 
aResumo[2] - SIX 
aResumo[3] - SX3
aResumo[4] - SXB 
aResumo[5] - SX9 
aResumo[6] - SX7 
aResumo[7] - SXA 
aResumo[8] - SX1
aResumo[9] - SX5
@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFShowItem( oPanel, oTree, aResumo )
Local cTab     := Left( oTree:GetCargo(), 3 )
Local cElem    := SubStr( oTree:GetCargo(), 4, 11)
Local oFont
Local cTpParam := ''


aDados := aClone(aResumo)

DEFINE FONT oFont NAME 'Arial' SIZE 0, -12 BOLD

MsFreeObj(@oPanel, .T.)
oPanel:Hide()

If !Empty(cTab)
	If cTab == 'SX2'
	
	    @ 005,005 To 020, 205 Label 'Tabela:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
        @ 025,005 To 040,100  Label 'Arquivo:' Of oPanel Pixel
        @ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
        @ 025,105 To 040,205 Label 'Path:' Of oPanel Pixel
        @ 030,108 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
        @ 045,005 To 060,100 Label 'Descrição:' Of oPanel Pixel
        @ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
       
        @ 045,105 To 060,205 Label 'Modo de Acesso:' Of oPanel Pixel
        @ 050,108 Say IF(Upper(&('aDados[' + cElem +',8]')) ==  'E', 'Exclusivo', 'Compartilhado'); 
        			Of oPanel Pixel COLOR CLR_BLUE FONT oFont
        
		@ 065,005 To 080,205 Label 'Rotina:' Of oPanel Pixel
		@ 070,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SIX'

	    @ 005,005 To 020, 205 Label 'Arquivo:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 025,005 To 040,030 Label 'Ordem:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,035 To 040,205 Label 'Chave:' Of oPanel Pixel
		@ 030,038 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,005 To 060,205 Label 'Descrição:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	
	
	ElseIf cTab == 'SX3'

	    @ 005,005 To 020,205 Label 'Arquivo:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,070 Label 'Campo:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,075 To 040,170 Label 'Titulo:' Of oPanel Pixel
		@ 030,078 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,175 To 040,205 Label 'Ordem:' Of oPanel Pixel
		@ 030,178 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,005 To 060,205 Label 'Descrição:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,005 To 080,040 Label 'Tamanho:' Of oPanel Pixel
		@ 070,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,045 To 080,080 Label 'Decimal:' Of oPanel Pixel
		@ 070,048 Say &('aDados[' + cElem +',6]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,085 To 080,170 Label 'Picture' Of oPanel Pixel
		@ 070,088 Say &('aDados[' + cElem +',13]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,175 To 080,205 Label 'Usado:' Of oPanel Pixel
		@ 070,178 Say If(x3uso(&('aDados[' + cElem +',15]')), 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 085,005 To 100,205 Label 'Validação:' Of oPanel Pixel
		@ 090,008 Say Left(&('aDados[' + cElem +',14]'),55) + ;
					If(Len(&('aDados[' + cElem +',14]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 105,005 To 120,205 Label 'Inicializador Padrão:' Of oPanel Pixel
		@ 110,008 Say Left(&('aDados[' + cElem +',16]'),55) + ;
					If(Len(&('aDados[' + cElem +',16]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 125,005 To 140,205 Label 'Inicializador Padrão (Browse):' Of oPanel Pixel
		@ 130,008 Say Left(&('aDados[' + cElem +',33]'),55) +; 
					If(Len(&('aDados[' + cElem +',33]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 145,005 To 160,205 Label 'Modo de Edição:' Of oPanel Pixel
		@ 150,008 Say Left(&('aDados[' + cElem +',32]'),55) +;
					If(Len(&('aDados[' + cElem +',32]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 165,005 To 180,040 Label 'Contexto:' Of oPanel Pixel
		@ 170,008 Say If(Upper(&('aDados[' + cElem +',25]')) == 'V', 'Virtual', 'Real') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,045 To 180,085 Label 'Propriedade:' Of oPanel Pixel
		@ 170,048 Say If(Upper(&('aDados[' + cElem +',24]')) == 'A', 'Alterar', 'Visualizar') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 

		@ 165,090 To 180,125 Label 'Browse:' Of oPanel Pixel
		@ 170,093 Say If(Upper(&('aDados[' + cElem +',23]')) == 'S', 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,130 To 180,175 Label 'Cons. Padrão:' Of oPanel Pixel
		@ 170,133 Say &('aDados[' + cElem +',17]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 165,180 To 180,205 Label 'Pasta:' Of oPanel Pixel
		@ 170,183 Say &('aDados[' + cElem +',35]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 
		
		@ 185,005 To 200,205 Label 'Lista de Opções:' Of oPanel Pixel
		@ 190,008 Say &('aDados[' + cElem +',28]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont 

	
	ElseIf cTab == 'SXB'
		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Descrição' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SX9'
		@ 005,005 To 020,045 Label 'Dominio:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,005 To 040,205 Label 'Exp. Dominio:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,005 To 060,045 Label 'C.Dominio:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,005 To 080,205 Label 'Exp. C.Dominio:' Of oPanel Pixel
		@ 070,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
	ElseIf cTab == 'SX7'
	
		@ 005,005 To 020,050 Label "Origem:" Of oPanel Pixel //Origem:
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	
		
		@ 005,055 To 020,105 Label "Destino:" Of oPanel Pixel //Destino:
		@ 010,058 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,110 To 020,145 Label 'Seq.:' Of oPanel Pixel
		@ 010,113 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 005,150 To 020,205 Label "Tipo:" Of oPanel Pixel //Tipo:
		@ 010,153 Say If(AllTrim(&('aDados[' + cElem +',5]')) == 'P', "Primário" , If(AllTrim(&('aDados[' + cElem +',4]')) == 'E', "Estrangeiro", "Posicionamento")); //Primário##Estrangeiro##Posicionamento
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label "Regra:" Of oPanel Pixel //Regra:
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,035 Label "Posiciona?" Of oPanel Pixel //Posiciona?
		@ 050,008 Say If(Upper(&('aDados[' + cElem +',6]')) == 'S', "Sim", "Não") Of oPanel Pixel COLOR CLR_BLUE FONT oFont //Sim###Não
		
		@ 045,040 To 060,070 Label 'Alias:' Of oPanel Pixel
		@ 050,043 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,075 To 060,105 Label "Ordem:" Of oPanel Pixel//Ordem:
		@ 050,078 Say &('aDados[' + cElem +',8]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 065,005 To 080,205 Label "Chave:" Of oPanel Pixel //Chave:
		@ 070,008 Say Left(&('aDados[' + cElem +',9]'),55) + IF(Len(&('aDados[' + cElem +',9]')) > 55, '...', '') ;
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 085,005 To 100,205 Label "Condicao:" Of oPanel Pixel //Condicao:
		@ 090,008 Say &('aDados[' + cElem +',11]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
	ElseIf cTab == 'SXA'
		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,005 To 040,205 Label 'Ordem:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,005 To 060,045 Label 'Descricao:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
	ElseIf cTab == 'SX1'
		@ 005,005 To 020,050 Label 'Grupo:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,055 To 020,100 Label 'Ordem:' Of oPanel Pixel
		@ 010,058 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 025,005 To 040,120 Label 'Pergunte:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,035 Label 'Tipo' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,040 To 060,75 Label 'Tamanho:' Of oPanel Pixel
		@ 050,053 Say &('aDados[' + cElem +',6]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
		@ 045,080 To 060,105 Label 'Decimal:' Of oPanel Pixel
		@ 050,083 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,120 To 060,175 Label "Var:" Of oPanel Pixel 
		@ 050,123 Say &('aDados[' + cElem +',11]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		
	
	EndIf

	oPanel:Refresh(.T.)
	oPanel:Show()
EndIf

Return


/*/{Protheus.doc}RNFGrvLog
Função para montar gravação do log
@param  aResumo, array, array com as atualizacoes

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFGrvLog( aResumo )
Local cTexto := ''
Local i      := 0
Local j      := 0
Local cFile  := ''         
Local cMask  := "Arquivos Texto (*.TXT) |*.txt|"


cFile := cGetFile(cMask,'')


If !Empty(cFile)
	For i := 1 To Len(aResumo)
		
		cTexto += Repl('=',220)
		cTexto += _CRLF		
		cTexto += 'Empresa: ' + aResumo[i,1] + _CRLF
		cTexto += Repl('=',220)
	
		cTexto += _CRLF
		cTexto += 'Atualizacoes - SX2: Tabelas' + _CRLF
		If Len(aResumo[i,2,1]) > 0
			cTexto += 'Alias  Path                                      Arquivo   Descricao                       Modo Acesso' + _CRLF
			For j := 1 To Len( aResumo[i,2,1] )
			cTexto += aResumo[i,2,1,j,1] + Space(04) +;
						aResumo[i,2,1,j,2] + Space(02) +;
						aResumo[i,2,1,j,3] + Space(02) +;
						PadR(aResumo[i,2,1,j,4],30) + Space(02) +;
						If(Upper(aResumo[i,2,1,j,8]) == 'E', 'Exclusivo', 'Compartilhado') + _CRLF 
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf
	
		cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SIX: Indices' + _CRLF
		If Len(aResumo[i,2,2]) > 0
			cTexto += 'Indice  Ordem  Chave                                               Descricao' + _CRLF
			For j := 1 To Len( aResumo[i,2,2] )
				cTexto += aResumo[i,2,2,j,1] + Space(09) +;
							aResumo[i,2,2,j,2] + Space(02) +;
							PadR(Left(aResumo[i,2,2,j,3],50),50) + Space(02) +;
							Left(aResumo[i,2,2,j,4],50) + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf
	    
		cTexto += _CRLF
		cTexto += 'Atualizacoes - SX3: Dicionario de Dados' + _CRLF
		If Len(aResumo[i,2,3]) > 0
			cTexto += 'Arquivo  Ordem  Campo       Tipo  Tamanho  Decimais  Titulo        Descricao' + _CRLF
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
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf
	
		cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SXB: Consultas Padroes' + _CRLF
		If Len(aResumo[i,2,7]) > 0
			cTexto += 'Arquivo  Tipo  Sq  Coluna  Descricao             Conteudo' + _CRLF
			For j := 1 To Len( aResumo[i,2,4] )
				cTexto += PadR(aResumo[i,2,4,j,1],6) + Space(06) +;
							aResumo[i,2,4,j,2] + Space(02) +;
							aResumo[i,2,4,j,3] + Space(06) +;
							PadR(aResumo[i,2,4,j,4],2) + Space(02) +;
							PadR(aResumo[i,2,4,j,5],20) + Space(06) +;
							Left(aResumo[i,2,4,j,8],160) + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
	    EndIf
	    
	    cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SX9: Relacionamentos' + _CRLF
		If Len(aResumo[i,2,5]) > 0
			cTexto += 'Dominio   Id    C.Dominio    Exp.Dom.       Exp.C.Dom.' + _CRLF
			For j := 1 To Len( aResumo[i,2,5] )
				cTexto += PadR(aResumo[i,2,5,j,1],6) + Space(06) +;
							aResumo[i,2,5,j,2] + Space(02) +;
							aResumo[i,2,5,j,3] + Space(06) +;
							PadR(aResumo[i,2,5,j,4],2) + Space(02) +;
							PadR(aResumo[i,2,5,j,5],20) + Space(06) +;
							Left(aResumo[i,2,5,j,8],160) + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
	    EndIf
	    
	    cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SX7: Gatilhos' + _CRLF
		If Len(aResumo[i,2,6]) > 0
			cTexto += 'Campo       Sq   Regra             C.Dom.      Tp  Pos Alias  Ord  Chave                             Cond.' + _CRLF
			For j := 1 To Len( aResumo[i,2,6] )
				cTexto += PadR(aResumo[i,2,6,j,1],10)  + Space(02)+;
							aResumo[i,2,6,j,2] + Space(02) +;
							Padr(aResumo[i,2,6,j,3],16) + Space(02) +;
							PadR(aResumo[i,2,6,j,4],10) + Space(02) +;
							PadR(aResumo[i,2,6,j,5],2) + Space(02) +;
							PadR(aResumo[i,2,6,j,6],2) + Space(03) +;
							PadR(aResumo[i,2,6,j,7],3) + Space(05) +;
							Str(aResumo[i,2,6,j,8],2) + Space(02)+;
							PadR(aResumo[i,2,6,j,9],40) + Space(02) +;
							PadR(aResumo[i,2,6,j,11],20) + Space(02) + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
	    EndIf     

	   	cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SXA: Pastas' + _CRLF
		If Len(aResumo[i,2,7]) > 0
			cTexto += 'Alias       Ord   Descr             ' + _CRLF
			For j := 1 To Len( aResumo[i,2,7] )
				cTexto += PadR(aResumo[i,2,7,j,1],10)  + Space(02)+;
							Padr(aResumo[i,2,7,j,2], 6 ) +;
							aResumo[i,2,7,j,3] + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
	    EndIf

	   	cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SX1: Perguntes' + _CRLF
		If Len(aResumo[i,2,8]) > 0
			cTexto += 'Grupo       Ord  Descricao                          Tipo      Tamanho   Var' + _CRLF
			For j := 1 To Len( aResumo[i,2,8] )
				cTexto += PadR(aResumo[i,2,8,j,1],10)  + Space(02)+;
							Padr(aResumo[i,2,8,j,2], 5 ) +;
							Padr(aResumo[i,2,8,j,3],35) +;
							Padr(aResumo[i,2,8,j,5],10) +;
							Padr(aResumo[i,2,8,j,6],10) +; 
							aResumo[i,2,8,j,11] +_CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
	    EndIf
	    	    
	    cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SX5: Tabelas Generica' + _CRLF
		If Len(aResumo[i,2,9]) > 0
			cTexto += 'Tabela    Chave   Descrição' + _CRLF
			For j := 1 To Len( aResumo[i,2,9] )
				cTexto += PadR(aResumo[i,2,9,j,2],10) +;
							Padr(aResumo[i,2,9,j,3],8)  +;
							PadR(aResumo[i,2,9,j,4],60) + _CRLF
							
							
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
	    EndIf
		
	Next
	
	MemoWrite(cFile,cTexto)
	MsgAlert('Arquivo de LOG salvo com sucesso!')
		
EndIf

Return(cTexto)

/*/{Protheus.doc}MyOpenSM0Ex
Função de abertura da SM0 
@return  lOpen, logico, abertura do sigamat

@author Karen Honda 
@since  26/07/2016
		 
/*/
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
	MsgAlert( "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" )
EndIf                                 
Return( lOpen )

/*/{Protheus.doc}RetornaOrdem
Função para verificar a ordem dos campos
@param   cTabela, caracter, nome do alias
@param   aOrdem, array, array com as ordens dos campos
@param   cUpdate, caracter, nome do update
 
@return  cProxOrdem, caracter, retorna proxima ordem do campo

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RetornaOrdem(cTabela, aOrdem, cUpdate)
 
Local aAreaSX3 := SX3->(GetArea())
Local nX:= aScan(aOrdem,{ |x| x[1] == cTabela})
Local nOrdem:= 0 

Default cUpdate :=  " "

If nX > 0
	cProxOrdem:= Soma1(aOrdem[nX][2])
	aOrdem[nX][2]:= cProxOrdem 
Else
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
		  	cOrdem := SX3->X3_ORDEM   
			nOrdem++
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf

	If cUpdate $ "REINFFIN" 
   		cProxOrdem := RetAsc(Str(nOrdem+1),2,.T.)
	Else
		cProxOrdem := Soma1(cOrdem) 
	Endif
	aadd(aOrdem,{cTabela,cProxOrdem})
EndIf

SX3->(RestArea(aAreaSX3))

Return cProxOrdem

/*/{Protheus.doc}GetOrdem
Função para retornar ordem da tabela buscando uma sequencia livre
@param   cCampo, caracter, nome do cCampo
 
@return  cOrdem, caracter, retorna ordem do campo

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function GetOrdem(cCampo)

Local cOrdem := ''
Local aAreaSX3 := SX3->(GetArea())
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	If MsSeek(cCampo)
		cOrdem := SX3->X3_ORDEM		
	EndIf

	SX3->(RestArea(aAreaSX3))

Return cOrdem
                             


/*/{Protheus.doc}RNFAtuSX9
Função para retornar o array dos registros da SX9
@param   cUpdate, caracter, nome do update
 
@return  aSX9, array, array com os registros da SX9

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuSX9(cUpdate)

Local aSX9			:= {} 

Do Case
	//Financeiro
	Case "REINFFIN" $ cUpdate   
		aSX9 := aClone(FinAtuSX9())
	//Compras	
	Case "REINFCOM" $ cUpdate
		//Faturamento
	Case "REINFFAT" $ cUpdate   
	
EndCase
	
Return(aSX9)

/*/{Protheus.doc}RNFAtuSX7
Função para retornar o array dos registros da SX7
@param   cUpdate, caracter, nome do update
 
@return  aSX7, array, array com os registros da SX7

@author Karen Honda 
@since  26/07/2016
		 
/*/


Static Function RNFAtuSX7(cUpdate)

Local aSX7    := {}


Do Case
	Case "REINFFIN" $ cUpdate 
		aSX7 := aClone(FinAtuSX7())
EndCase


Return(aSX7)
                        

/*/{Protheus.doc}RNFAtuSX5
Função para retornar o array dos registros da SX5
@param   cUpdate, caracter, nome do update
 
@return  aSX5, array, array com os registros da SX5

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuSX5(cUpdate)

Local aSX5   := {}

Do Case
	Case "REINFFIN" $ cUpdate 
		aSX5 := aClone(FinAtuSX5())

EndCase


Return(aSX5)

/*/{Protheus.doc}RNFAtuSXA
Função para retornar o array dos registros da SXA
@param   cUpdate, caracter, nome do update
 
@return  aSXA, array, array com os registros da SXA

@author Karen Honda 
@since  26/07/2016
		 
/*/


Static Function RNFAtuSXA(cUpdate)

Local aSXA    := {}


Do Case
	Case "REINFFIN" $ cUpdate 
		aSXA := aClone(FinAtuSXA())

EndCase


Return(aSXA)


/*/{Protheus.doc}RNFAtuHelp
Função para atualizar o Help
@param   cUpdate, caracter, nome do update
 
@return  nil

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuHelp(cUpdate)

Do Case
	Case "REINFFIN" $ cUpdate 
		FinAtuHelp()
	Case "REINFCOM" $ cUpdate
		ComAtuHelp()
	Case "REINFFAT" $ cUpdate
	
EndCase


Return

/*/{Protheus.doc}RNFAtuSXD
Função para atualizar o SXD
@param   cUpdate, caracter, nome do update
 
@return  nil

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function RNFAtuSXD(cUpdate)

Do Case
	Case "REINFFIN" $ cUpdate 
		FinAtuSXD()
	Case "REINFCOM" $ cUpdate
		
	Case "REINFFAT" $ cUpdate
	
EndCase


Return


//*************************UPDATE FIN***************************//

/*/{Protheus.doc}FinAtuSX1
Função para a criação da SX1    
@return aSX1,array, Array contendo as tabelas do SX1 

@author Karen Honda 
@since  26/07/2016
@obs Utilizado pelo fonte FINA989
/*/
Static Function FinAtuSX1()
Local aSX1      := {}
Local nTamCli	:= FinTamSXG("001",TAMSX3("A1_COD")[1])[1]
Local nTamNum	:= FinTamSXG("018",TAMSX3("E1_NUM")[1])[1]
Local nTamPr1:= TAMSX3("E1_PREFIXO")[1]
Local nTamPr2:= TAMSX3("E2_PREFIXO")[1]

// PERGUNTE FINTAF
aAdd( aSX1, {'FINTAF', '01', 'Considera Data Contas Receber ?'	, 'MV_CH0', 'N', 1		, 0, 1	, 'C', '', 'MV_PAR01', 'Emissao Digita.'	, '', 'Emissao Real', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '02', 'Data de ?'							, 'MV_CH1', 'D', 8		, 0, 0	, 'G', '', 'MV_PAR02', ''					, '', '', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '03', 'Data ate ?'							, 'MV_CH2', 'D', 8		, 0, 0	, 'G', '', 'MV_PAR03', ''					, '', '', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '04', 'Tipo Pessoa Contas a Receber ?'	, 'MV_CH3', 'N', 1		, 0, 4	, 'C', '', 'MV_PAR04', 'Pessoa Fisica'		, '', 'Pessoa Juridica', 'Estrangeiro', 'Todas', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '05', 'Cliente de ?'						, 'MV_CH4', 'C', nTamCli	, 0, 0	, 'G', '', 'MV_PAR05', ''					, '', '', '', '', '', 'CLI', 'S', '001', '@!' })
aAdd( aSX1, {'FINTAF', '06', 'Cliente ate ?'						, 'MV_CH5', 'C', nTamCli	, 0, 0	, 'G', '', 'MV_PAR06', ''					, Replicate("Z",nTamCli), '', '', '', '', 'CLI', 'S', '001', '@!' })
aAdd( aSX1, {'FINTAF', '07', 'Prefixo de ?'						, 'MV_CH6', 'C', nTamPr1	, 0, 0	, 'G', '', 'MV_PAR07', ''					, '', '', '', '', '', '', 'S', '', '@!' })
aAdd( aSX1, {'FINTAF', '08', 'Prefixo ate ?'						, 'MV_CH7', 'C', nTamPr1	, 0, 0	, 'G', '', 'MV_PAR08', ''					, Replicate("Z",nTamPr1), '', '', '', '', '', 'S', '', '@!' })
aAdd( aSX1, {'FINTAF', '09', 'Numero de ?'						, 'MV_CH8', 'C', nTamNum	, 0, 0	, 'G', '', 'MV_PAR09', ''					, '', '', '', '', '', '', 'S', '018', '@!' })
aAdd( aSX1, {'FINTAF', '10', 'Numero ate ?'						, 'MV_CH9', 'C', nTamNum	, 0, 0	, 'G', '', 'MV_PAR10', ''					, Replicate("Z",nTamNum), '', '', '', '', '', 'S', '018', '@!' })
aAdd( aSX1, {'FINTAF', '11', 'Considera Data Contas a Pagar ?'	, 'MV_CHA', 'N', 1		, 0, 1	, 'C', '', 'MV_PAR11', 'Emissao Digita.'	, '', 'Emissao Real', 'Data Baixa', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '12', 'Data de ?'							, 'MV_CHB', 'D', 8		, 0, 0	, 'G', '', 'MV_PAR12', ''					, '', '', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '13', 'Data ate ?'							, 'MV_CHC', 'D', 8		, 0, 0	, 'G', '', 'MV_PAR13', ''					, '', '', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '14', 'Considera Data Pagamento ?'		, 'MV_CHD', 'N', 1		, 0, 3	, 'C', '', 'MV_PAR14', 'Data Venct Real'	, '', 'Data Vencimento', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '15', 'Pagamentos ate ?'					, 'MV_CHE', 'D', 8		, 0, 0	, 'G', '', 'MV_PAR15', ''					, '', '', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '16', 'Tipo de Pessoa Contas a Pagar ?'	, 'MV_CHF', 'N', 1		, 0, 4	, 'C', '', 'MV_PAR16', 'Pessoa Fisica'		, '', 'Pessoa Juridica', 'Estrangeiro', 'Todas', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '17', 'Fornecedor de ?'					, 'MV_CHG', 'C', nTamCli	, 0, 0	, 'G', '', 'MV_PAR17', ''					, '', '', '', '', '', 'SA2', 'S', '001', '@!' })
aAdd( aSX1, {'FINTAF', '18', 'Fornecedor ate ?'					, 'MV_CHH', 'C', nTamCli	, 0, 0	, 'G', '', 'MV_PAR18', ''					, Replicate("Z",nTamCli), '', '', '', '', 'SA2', 'S', '001', '@!' })
aAdd( aSX1, {'FINTAF', '19', 'Prefixo de ?'						, 'MV_CHI', 'C', nTamPr2	, 0, 0	, 'G', '', 'MV_PAR19', ''					, '', '', '', '', '', '', 'S', '', '@!' })
aAdd( aSX1, {'FINTAF', '20', 'Prefixo ate ?'						, 'MV_CHJ', 'C', nTamPr2	, 0, 0	, 'G', '', 'MV_PAR20', ''					, Replicate("Z",nTamPr2), '', '', '', '', '', 'S', '', '@!' })
aAdd( aSX1, {'FINTAF', '21', 'Numero de ?'						, 'MV_CHK', 'C', nTamNum	, 0, 0	, 'G', '', 'MV_PAR21', ''					, '', '', '', '', '', '', 'S', '018', '@!' })
aAdd( aSX1, {'FINTAF', '22', 'Numero ate ?'						, 'MV_CHL', 'C', nTamNum	, 0, 0	, 'G', '', 'MV_PAR22', ''					, Replicate("Z",nTamNum), '', '', '', '', '', 'S', '018', '@!' })
aAdd( aSX1, {'FINTAF', '23', 'Tipo de saida ? '					, 'MV_CHM', 'N', 1		, 0, 2	, 'C', '', 'MV_PAR23', 'Arquivo TXT'		, '', 'Banco a banco  ', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '24', 'Diretorio arquivo ?'				, 'MV_CHN', 'C', 60		, 0, 0	, 'G', '', 'MV_PAR24', ''					, padr('\reinf\',60), '', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '25', 'Nome do arquivo ?'					, 'MV_CHO', 'C', 20		, 0, 0	, 'G', '', 'MV_PAR25', ''					, padr('expfintaf.txt',20), '', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '26', 'Exportar titulos a receber ?'		, 'MV_CHP', 'N', 1		, 0, 1	, 'C', '', 'MV_PAR26', 'Sim'				, '', 'Não', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '27', 'Exportar titulos a pagar ?'		, 'MV_CHQ', 'N', 1		, 0, 1	, 'C', '', 'MV_PAR27', 'Sim'				, '', 'Não', '', '', '', '', 'S', '', '' })
aAdd( aSX1, {'FINTAF', '28', 'Exportar pagamentos ?'				, 'MV_CHR', 'N', 1		, 0, 1	, 'C', '', 'MV_PAR28', 'Sim'				, '', 'Não', '', '', '', '', 'S', '', '' })

Return aSX1

/*/{Protheus.doc}FinAtuSX2
Função para a criação da SX2    
@return aSX2,array, Array contendo as tabelas do SX2 

@author Karen Honda 
@since  26/07/2016
@obs Utilizado pelo fonte FINA040|FINA050		 
/*/
Static Function FinAtuSX2()
Local aSX2      := {}
Local cEmpr     := ''
Local cPath     := ''
Local cModo	  := ''
Local cModoUN	  := ''
Local cModoEMP  := ''	

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( DbSeek("SE1") )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
cModo		:= SX2->X2_MODO
cModoUN	:= SX2->X2_MODOUN
cModoEmp	:= SX2->X2_MODOEMP


// Tabela FKF
aAdd( aSX2, {'FKF',cPath,'FKF'+cEmpr,'COMPLEMENTO DO TITULO','','','',cModo,cModoUN,cModoEmp,0,'','FKF_FILIAL+FKF_IDDOC','S',6} )

// Tabela FKG
aAdd( aSX2, {'FKG',cPath,'FKG'+cEmpr,'COMPLEMENTO IMPOSTO X TITULOS','','','',cModo,cModoUN,cModoEmp,0,'','FKG_FILIAL+FKG_IDDOC+FKG_ITEM','S',6} )

// Tabela FKE
aAdd( aSX2, {'FKE',cPath,'FKE'+cEmpr,'COMPLEMENTO DO IMPOSTO','','','',cModo,cModoUN,cModoEmp,0,'','FKE_FILIAL+FKE_IDFKE','S',6} )

// Tabela FK7
aAdd( aSX2, {'FK7',cPath,'FK7'+cEmpr,'Tabela Auxiliar','Tabla Auxiliar','Auxiliary Table','',cModo,cModoUN,cModoEmp,0,'','FK7_FILIAL+FK7_IDDOC','S',6} )

//Tabela FKH
aAdd( aSX2, {'FKH',cPath,'FKH'+cEmpr,'TABELA DE REVISAO EXCLUSAO TAF','','','','E','E','E',0,'','FKH_FILIAL+FKH_LAYOUT+FKH_ID+FKH_REVISA','S',6} )

//Tabela SON
AAdd( aSX2, {'SON',cPath,'SON'+cEmpr,'Cadastro Nacional de Obras','Registro Nacional de Obras','National Register of Works','','C'  ,'C'    ,'C'     ,0,'','ON_FILIAL+ON_CODIGO','S', 6} )					


Return aSX2


/*/{Protheus.doc}FinAtuSIX
Função para a criação da SIX    
@return aSix,array, Array contendo as tabelas do SIX 

@author Karen Honda 
@since  26/07/2016
/*/
Static Function FinAtuSIX()
Local aSIX      := {}

// Tabela FKF
aAdd( aSIX, {'FKF','1','FKF_FILIAL+FKF_IDDOC','Id. Doc.','Id. Doc.','Id. Doc.','S','','','S'} )

// Tabela FKG
aAdd( aSIX, {'FKG','1','FKG_FILIAL+FKG_IDDOC+FKG_ITEM','Id. Doc.+Codigo','Id. Doc.+Codigo','Id. Doc.+Codigo','S','','','S'} )
aAdd( aSIX, {'FKG','2','FKG_FILIAL+FKG_IDDOC+FKG_TPIMP','Id. Doc.+Tipo Imposto','Id. Doc.+Tipo Imposto','Id. Doc.+Tipo Imposto','S','','','S'} )

// Tabela FKE
aAdd( aSIX, {'FKE','1','FKE_FILIAL+FKE_IDFKE','Codigo','Codigo','Codigo','S','','','S'} )
aAdd( aSIX, {'FKE','2','FKE_FILIAL+FKE_TPIMP','Tipo Imposto','Tipo Imposto','Tipo Imposto','S','','','S'} )

// Tabela FK7
aAdd( aSIX, {'FK7','1','FK7_FILIAL+FK7_IDDOC','Id. Doc.','Id. Doc.','Doc. Id.','S','','','S'} )
aAdd( aSIX, {'FK7','2','FK7_FILIAL+FK7_ALIAS+FK7_CHAVE','Tab. Orig. + Chave','Tab. Orig. + Clave','Source Table + Key','S','','','S'} )

//Tabela FKH
aAdd( aSIX, {'FKH','1','FKH_FILIAL+FKH_LAYOUT+FKH_ID+FKH_REVISA','Layout+ID+Revisao','Layout+ID+Revisao','Layout+ID+Revisao','S','','','S'} )

// Tabela SON
aadd(aSIX,{	'SON','1','ON_FILIAL+ON_CODIGO','Filial + Codigo','Filial + Codigo','Branch + Code','S','','','S'})
aadd(aSIX,{	'SON','2','ON_FILIAL+ON_DESC','Filial + Descricao','Filial + Descripción','Branch + Description','S',	'','','S'})

Return aSix

/*/{Protheus.doc}FinAtuSX3
Função para a criação da SX3    
@return aSX3, array, array com os registros de campos da SX3 

@author Karen Honda 
@since  26/07/2016
		 
/*/

Static Function FinAtuSX3( aOrdem,cUpdate )
Local aSX3      := {}
Local nTamFil 	:= FinTamSXG("033",TAMSX3("E2_FILIAL")[1])[1]
Local cOrdem		:= ''

cOrdem		:= "00"
cOrdem := Soma1(cOrdem)
// Tabela FKF-Complemento do Titulo
aAdd( aSX3, {	'FKF'		,cOrdem		,'FKF_FILIAL'	,'C'					,nTamFil					,0	,;
			 	'Filial'	,'Sucursal','Branch'		,'Filial do Sistema','Sucursal del Sistema'	,'System Branch',;
			 	''			,''			,X3_USADO_NAOUSADO ,''				,''							,1		,;
			 	X3_RES							,''			,''					,''					,'S'						,'V'	,;
			 	'R'			,''			,''					,''					,''							,''		,;
			 	''			,''			,''					,'033'				,''							,'S'} )
cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_IDDOC'		,'C'					,32							,0	,;
			 	'Id. Doc.'		,'Id. Doc.','Doc. Id.'		,'Identif. Documento','Identif. Documento'	,'Document Identification',;
			 	'@!'			,''			,X3_USADO_OBRINAOU,''				,''							,1		,;
			 	X3_RES_NAO_USADO	,''			,''					,''					,'N'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )
			 	
cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_CPRB'		,'C'					,1							,0	,;
			 	'Ret. CPRB'		,'Ret. CPRB','Ret. CPRB'	,'Indicativo Retenção CPRB','Indicativo Retenção CPRB '	,'Indicativo Retenção CPRB ',;
			 	'@!'			,'Vazio() .or. Pertence("12")'			,X3_USADO_NORMAL	,'2'				,''							,1		,;
			 	X3_RES_NORMAL	,''		,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,'1=Sim;2=Não','1=Si;2=No'				,'1=Yes;2=No',;
			 	''				,''			,''					,''				,'1'						,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_CNAE'		,'C'					,9							,0	,;
			 	'CNAE'			,'CNAE'	,'CNAE'			,'Código atividade econômica','Código atividade econômica'	,'Code Economic activity',;
			 	'9999-9/99'	,'Vazio() .OR. ExistCpo("CC3")'			,X3_USADO_NORMAL	,''				,'CC3'							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,'1'						,'S'} )
			 	
cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_TPREPA'		,'C'					,1							,0	,;
			 	'Tp. Repasse'	,'Tp. Repasse','Tp. Repasse','Tipo de Repasse'	,'Tipo de Repasse'	,'Tipo de Repasse',;
			 	'@!'			,'Vazio() .or. Pertence("12345")'			,X3_USADO_NORMAL	,''				,''							,1		,;
			 	X3_RES_NORMAL	,''		,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,'1=Patrocínio;2=Licenciamento de marcas e símbolos;3=Publicidade;4=Propaganda;5=Transmissão de espetáculos','1=Patrocinio;2=Concesión de licencias de marcas y símbolos;3=Publicidad;4=Propaganda;5=Difusión de espectáculos','1=Sponsorship;2=Licensing of trademarks and symbols;3=Advertising;4=Propaganda;5=Broadcast shows'		,;
			 	''				,''			,''					,''				,'1'						,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_INDSUS'		,'C'					,1							,0	,;
			 	'Susp. INSS  ','Susp. INSS  ','Susp. INSS  '	,'Ind.Exigibilidade Suspens','Ind.Exigibilidade Suspens'	,'Ind.Exigibilidade Suspens',;
			 	'@!'			,'Vazio() .or. Pertence("12")'			,X3_USADO_NORMAL	,'2'				,''							,1		,;
			 	X3_RES_NORMAL	,''		,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,'1=Sim;2=Não','1=Si;2=No'				,'1=Yes;2=No',;
			 	''				,''			,''					,''				,'1'						,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_INDDEC'		,'C'					,1							,0	,;
			 	'Ind 13o. Sal','Ind 13o. Sal','Ind 13o. Sal'	,'Indicativo de 13o Salário','Indicativo de 13o Salário'	,'Indicativo de 13o Salário',;
			 	'@!'			,'Vazio() .or. Pertence("12")'			,X3_USADO_NORMAL	,'2'				,''							,1		,;
			 	X3_RES_NORMAL	,''		,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,'1=Sim;2=Não','1=Si;2=No'				,'1=Yes;2=No',;
			 	''				,''			,''					,''				,'1'							,'S'} )

cOrdem := Soma1(cOrdem)
AADD( aSX3, { 'FKF'			,cOrdem			,'FKF_TPSERV'		,'C' 							,2						,0 ,;
				'Tipo serviço'	,'Tp servicio'	,'Service type'	,'Classif tipo de serviço'	,'Clasificacion tipo de servicio','Type of service classif',;
				'@!'			,''					,X3_USADO_NORMAL	,''								,'DZ'					,1,;
			    X3_RES_NORMAL,'' 				,'' 				,'' 							,'N' 					,'A',;
			    'R' 			,'' 				,'' 				,''								,''						,''	,;
			    ''				,'' 				,'' 				,'' 							,'1'						,'S'})

cOrdem := Soma1(cOrdem)
AADD( aSX3, { 'FKF'			,cOrdem			,'FKF_CNO'		,'C' 							,6						,0 ,;
				'Cod. CNO'	,'Cod. CNO'	,'Cod. CNO'	,'Codigo do CNO'	,'Codigo do CNO','Codigo do CNO',;
				'@!'			,'Vazio() .Or. ExistCpo("SON")'					,X3_USADO_NORMAL	,''								,'SON'					,1,;
			    X3_RES_NORMAL,'' 				,'' 				,'' 							,'N' 					,'A',;
			    'R' 			,'' 				,'' 				,''								,''						,''	,;
			    ''				,'' 				,'' 				,'' 							,'1'						,'S'})

/*
//Verificar a criação do campo para armazenar o valor original, somente depois de decidir o processo judicial
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_ORIINS'		,'N'					,18							,2	,;
			 	'Vlr INSS Ori' ,'Vlr INSS Ori','Vlr INSS Ori','Valor INSS original','Valor INSS original'	,'Valor INSS original',;
			 	'@E 999,999,999,999,999.99'			,''			,X3_USADO_VIRTUAL	,''				,''							,1		,;
			 	X3_RES_VIRTUAL	,''		,''					,''				,'N'						,'V'	,;
			 	'A'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,'1'						,'S'} )



cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_INSS15'		,'N'					,18							,2	,;
			 	'Vlr INSS 15' ,'Vlr INSS 15','Vlr INSS 15','INSS aposentadoria esp.15','INSS aposentadoria esp.15'	,'INSS aposentadoria esp.15',;
			 	'@E 999,999,999,999,999.99'			,''			,X3_USADO_NORMAL	,''				,''							,1		,;
			 	X3_RES_NORMAL	,''		,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,'1'						,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_INSS20'		,'N'					,18							,2	,;
			 	'Vlr INSS 20' ,'Vlr INSS 20','Vlr INSS 20','INSS aposentadoria esp.20','INSS aposentadoria esp.20'	,'INSS aposentadoria esp.20',;
			 	'@E 999,999,999,999,999.99'			,''			,X3_USADO_NORMAL	,''				,''							,1		,;
			 	X3_RES_NORMAL	,''		,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,'1'						,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_INSS25'		,'N'					,18							,2	,;
			 	'Vlr INSS 25' ,'Vlr INSS 25','Vlr INSS 25','INSS aposentadoria esp.25','INSS aposentadoria esp.25'	,'INSS aposentadoria esp.25',;
			 	'@E 999,999,999,999,999.99'			,''			,X3_USADO_NORMAL	,''				,''							,1		,;
			 	X3_RES_NORMAL	,''		,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,'1'						,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKF'			,cOrdem		,'FKF_RETSUB'		,'N'					,18							,2	,;
			 	'Vlr Subcontr','Vlr Subcontr','Vlr Subcontr','Valor retido subcontratad','Valor retido subcontratad'	,'Valor retido subcontratad',;
			 	'@E 999,999,999,999,999.99'			,''			,X3_USADO_NORMAL	,''				,''							,1		,;
			 	X3_RES_NORMAL	,''		,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,'1'						,'S'} )
*/

cOrdem		:= "00"
cOrdem := Soma1(cOrdem)
// Tabela FKG-Imposto X Atributos
aAdd( aSX3, {	'FKG'		,cOrdem		,'FKG_FILIAL'	,'C'					,nTamFil					,0	,;
			 	'Filial'	,'Sucursal','Branch'		,'Filial do Sistema','Sucursal del Sistema'	,'System Branch',;
			 	''			,''			,X3_USADO_NAOUSADO,''				,''							,1		,;
			 	X3_RES		,''			,''					,''					,'S'						,'V'	,;
			 	'R'			,''			,''					,''					,''							,''		,;
			 	''			,''			,''					,'033'				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_ITEM'		,'C'					,6							,0	,;
			 	'Item'		,'Item','Item'		,'Item','Item'	,'Item',;
			 	'@!'			,''			,X3_USADO_OBRIGATO,''				,''							,1		,;
			 	X3_RES_NAO_ALT	,''			,''					,''					,'S'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )


cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_IDDOC'		,'C'					,32							,0	,;
			 	'Id. Doc.'		,'Id. Doc.','Doc. Id.'		,'Identif. Documento','Identif. Documento'	,'Document Identification',;
			 	'@!'			,''			,X3_USADO_OBRINAOU,''				,''							,1		,;
			 	X3_RES_NAO_USADO,''			,''					,''					,'N'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_IDFKE'		,'C'					,6							,0	,;
			 	'Código'		,'Código','Código'		,'Cod. complemento imposto','Cod. complemento imposto'	,'Cod. complemento imposto',;
			 	'@!'			,'ExistCpo("FKE") .and. F986VlFke()'			,X3_USADO_OBRIG_ALT,''				,'FKE'							,1		,;
			 	X3_RESEROBRIG	,''			,''					,''					,'N'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_TPIMP'	,'C'					,6							,0	,;
			 	'Tipo Imposto','Tipo Imposto','Tipo Imposto'	,'Tipo do Imposto','Tipo do Imposto'	,'Tipo do Imposto',;
			 	'@!'			,''			,X3_USADO_VIRTUAL,''				,'0C'							,1		,;
			 	X3_RES_VIRTUAL	,''			,''					,''				,'S'						,'V'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_DEDACR'	,'C'					,1							,0	,;
			 	'Ação','Ação','Ação'	,'Deduz ou Adic. ao Imposto','Deduz ou Adic. ao Imposto'	,'Deduz ou Adic. ao Imposto',;
			 	'@!'			,'Pertence("12")'			,X3_USADO_VIRTUAL,''				,''							,1		,;
			 	X3_RES_VIRTUAL	,''			,''					,''				,'S'						,'V'	,;
			 	'R'				,''			,''					,'1=Dedução;2=Acréscimo','1=Dedução;2=Acréscimo','1=Dedução;2=Acréscimo'		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_APLICA'	,'C'					,1							,0	,;
			 	'Aplicação','Aplicação','Aplicação'	,'Ap.regra na base ou valor','Ap.regra na base ou valor'	,'Ap.regra na base ou valor',;
			 	'@!'			,'Pertence("12")'			,X3_USADO_VIRTUAL,''				,''							,1		,;
			 	X3_RES_VIRTUAL	,''			,''					,''				,'S'						,'V'	,;
			 	'R'				,''			,''					,'1=Base;2=Valor','1=Base;2=Valor','1=Base;2=Valor'		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_TPATRB'	,'C'					,6							,0	,;
			 	'Tipo Ação','Tipo Ação','Tipo Ação'	,'Tipo ação do complem. imp','Tipo ação do complem. imp'	,'Tipo ação do complem. imp',;
			 	'@!'			,''			,X3_USADO_VIRTUAL,''				,''							,1		,;
			 	X3_RES_VIRTUAL	,''			,''					,''				,'S'						,'V'	,;
			 	'R'				,''			,''					,'','',''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)			 	
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_DESATR'		,'C'					,55							,0	,;
			 	'Descr.Compl ','Descr.Compl ','Descr.Compl '		,'Descrição complemento','Descrição complemento'	,'Descrição complemento',;
			 	'@!'			,''			,X3_USADO_VIRTUAL,''				,''							,1		,;
			 	X3_RES_VIRTUAL	,''			,''					,''					,'S'						,'V'	,;
			 	'V'				,''			,''					,'','','',;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_DESCR'		,'C'					,55							,0	,;
			 	'Descricao'	,'Descricao','Descricao'		,'Descrição','Descrição'	,'Descrição',;
			 	'@!'			,''			,X3_USADO_NORMAL,''				,''							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''					,'S'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_VALOR'		,'N'					,18							,2	,;
			 	'Valor'		,'Valor','Valor'		,'Valor de dedução/adição','Valor de dedução/adição'	,'Valor de dedução/adição',;
			 	'@E 999,999,999,999,999.99'			,'Positivo() .and. F986VlVal()'			,X3_USADO_OBRIG_ALT,''				,''							,1		,;
			 	X3_RESEROBRIG	,''			,''					,''					,'S'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_NUMPRO'		,'C'					,10							,0	,;
			 	'Processo Jud','Processo Jud','Processo Jud'		,'Numero Processo Judicial','Numero Processo Judicial'	,'Numero Processo Judicial',;
			 	'@!'			,'ExistCPO("CCF")'			,X3_USADO_NORMAL,''				,'CCF'							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''					,'S'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,'Fa986Numpr()'			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_TPPROC'		,'C'					,1							,0	,;
			 	'Tipo Process','Tipo Process','Tipo Process'		,'Tipo Processo','Tipo Processo'	,'Tipo Processo',;
			 	'@!'			,''			,X3_USADO_VIRTUAL,''				,''							,1		,;
			 	X3_RES_VIRTUAL	,''			,''					,''					,'S'						,'V'	,;
			 	'V'				,''			,''					,'0=Sefaz;1=Justica Federal;2=Justica Estadual;3=Secex/SRF;9=Outros','0=Sefaz;1=Justica Federal;2=Justica Estadual;3=Secex/SRF;9=Outros','0=Sefaz;1=Justica Federal;2=Justica Estadual;3=Secex/SRF;9=Outros',;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_TITINS'		,'C'					,32							,0	,;
			 	'Tit. INS.'		,'Tit. INS.','Tit. INS.'		,'Chave titulo inss','Clave titulo inss'	,'Key title inss',;
			 	'@!'			,''			,X3_USADO_NORMAL	,''				,''							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )
cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKG'			,cOrdem		,'FKG_APURIN'		,'C'					,1							,0	,;
			 	'Apur. INS.'	,'Apur. INS.','Apur. INS.'		,'Apuração INSS','Cierre INSS'	,'INSS calculation',;
			 	'@!'			,'Pertence("123")'			,X3_USADO_NORMAL	,'"1"'				,''							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''				,'N'						,'A'	,;
			 	'R'				,''			,''					,'1=Pendente;2=Não Apura;3=Apurado','1=Pendiente;2=No Apura;3=Apurado','1=Pending;2=Skip calc.;3=Calculated',;
			 	''				,''			,''					,''				,''							,'S'} )
cOrdem		:= "00"
cOrdem := Soma1(cOrdem)
// Tabela FKE-Atributos do imposto
aAdd( aSX3, {	'FKE'		,cOrdem		,'FKE_FILIAL'	,'C'					,nTamFil					,0	,;
			 	'Filial'	,'Sucursal','Branch'		,'Filial do Sistema','Sucursal del Sistema'	,'System Branch',;
			 	''			,''			,X3_USADO_NAOUSADO,''				,''							,1		,;
			 	X3_RES		,''			,''					,''					,'S'						,'V'	,;
			 	'R'			,''			,''					,''					,''							,''		,;
			 	''			,''			,''					,'033'				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKE'			,cOrdem		,'FKE_IDFKE'	,'C'					,6							,0	,;
			 	'Código'	,'Código','Código'	,'Cod. complemento imposto','Cod. complemento imposto'	,'Cod. complemento imposto',;
			 	'@!'			,'ExistChav("FKE",M->FKE_IDFKE)',X3_USADO_OBRIG_ALT,''				,''							,1		,;
			 	X3_RESEROBRIG	,''			,''					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,'INCLUI'			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKE'			,cOrdem		,'FKE_DESCR'	,'C'					,30							,0	,;
			 	'Descrição'	,'Descrição','Descrição'	,'Desc. Complemento imposto','Desc. Complemento imposto'	,'Desc. Complemento imposto',;
			 	'@!'			,''			,X3_USADO_NORMAL,''				,''							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )


cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKE'			,cOrdem		,'FKE_TPIMP'	,'C'					,6							,0	,;
			 	'Tipo Imposto','Tipo Imposto','Tipo Imposto'	,'Tipo do Imposto','Tipo do Imposto'	,'Tipo do Imposto',;
			 	'@!'			,'ExistCpo("SX5","0C"+M->FKE_TPIMP)'			,X3_USADO_OBRIG_ALT,''				,'0C'							,1		,;
			 	X3_RESEROBRIG	,''			,'S'					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKE'			,cOrdem		,'FKE_DEDACR'	,'C'					,1							,0	,;
			 	'Ação','Ação','Ação'	,'Deduz ou Adic. ao Imposto','Deduz ou Adic. ao Imposto'	,'Deduz ou Adic. ao Imposto',;
			 	'@!'			,'Pertence("12")'			,X3_USADO_OBRIG_ALT,''				,''							,1		,;
			 	X3_RESEROBRIG	,''			,''					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,'1=Dedução;2=Acréscimo','1=Dedução;2=Acréscimo','1=Dedução;2=Acréscimo'		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKE'			,cOrdem		,'FKE_APLICA'	,'C'					,1							,0	,;
			 	'Aplicação','Aplicação','Aplicação'	,'Ap.regra na base ou valor','Ap.regra na base ou valor'	,'Ap.regra na base ou valor',;
			 	'@!'			,'Pertence("12")'			,X3_USADO_OBRIG_ALT,''				,''							,1		,;
			 	X3_RESEROBRIG	,''			,'S'					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,'1=Base;2=Valor','1=Base;2=Valor','1=Base;2=Valor'		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKE'			,cOrdem		,'FKE_CARTEI'	,'C'					,1							,0	,;
			 	'Carteira','Carteira','Carteira'	,'Regra valida p/ carteira','Regra valida p/ carteira'	,'Regra valida p/ carteira',;
			 	'@!'			,'Pertence("123")'			,X3_USADO_OBRIG_ALT,''				,''							,1		,;
			 	X3_RESEROBRIG	,''			,''					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,'1=Pagar;2=Receber;3=Ambas','1=Pagar;2=Receber;3=Ambas','1=Pagar;2=Receber;3=Ambas'		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKE'			,cOrdem		,'FKE_TPATRB'	,'C'					,6							,0	,;
			 	'Tipo Ação','Tipo Ação','Tipo Ação'	,'Tipo ação do complem. imp','Tipo ação do complem. imp'	,'Tipo ação do complem. imp',;
			 	'@!'			,'ExistCpo("SX5","0D"+M->FKE_TPATRB) .and. F985VldATRB()'			,X3_USADO_OBRIG_ALT,''				,'0D1'							,1		,;
			 	X3_RESEROBRIG	,''			,'S'					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,'','',''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKE'			,cOrdem		,'FKE_DESATR'		,'C'					,55							,0	,;
			 	'Descr.Compl','Descr.Compl','Descr.Compl'		,'Descrição complemento','Descrição complemento'	,'Descrição complemento',;
			 	'@!'			,''			,X3_USADO_VIRTUAL,'IIF(!INCLUI,Posicione("SX5",1, xFilial("SX5") + "0D" + FKE_TPATRB,"X5Descri()"),"")'				,''							,1		,;
			 	X3_RES_VIRTUAL	,''			,''					,''					,'S'						,'V'	,;
			 	'V'				,''			,''					,'','','',;
			 	''				,''			,'Posicione("SX5",1, xFilial("SX5") + "0D" + FKE_TPATRB,"X5Descri()")'					,''				,''							,'S'} )



//Tabela FK7
cOrdem		:= "00"
cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FK7'		,cOrdem		,'FK7_FILIAL'	,'C'					,nTamFil					,0	,;
			 	'Filial'	,'Sucursal','Branch'		,'Filial do Sistema','Sucursal del Sistema'	,'System Branch',;
			 	''			,''			,X3_USADO_NAOUSADO,''				,''							,1		,;
			 	X3_RES		,''			,''					,''					,'N'						,'A'	,;
			 	'R'			,''			,''					,''					,''							,''		,;
			 	''			,''			,''					,'033'				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FK7'			,cOrdem		,'FK7_IDDOC'		,'C'					,32							,0	,;
			 	'Id. Doc.'		,'Id. Doc.','Doc. Id.'		,'Identif. Documento','Identif. Documento'	,'Document Identification',;
			 	'@!'			,''			,X3_USADO_OBRINAOU,''				,''							,1		,;
			 	X3_RES_NAO_USADO	,''			,''					,''					,'N'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FK7'			,cOrdem		,'FK7_ALIAS'		,'C'					,3							,0	,;
			 	'Tab. Orig.','Tab. Orig.','Source Table'		,'Tabela Origem','Tabla Origen'	,'Source Table',;
			 	'@!'			,''			,X3_USADO_OBRIG_ALT,''				,''							,1		,;
			 	X3_RESEROBRIG ,''			,''					,''					,'N'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FK7'			,cOrdem	,'FK7_CHAVE'		,'C'					,100						,0	,;
			 	'Chave'		,'Clave'	,'Key'				,'Chave do documento','Clave del documento'	,'Document Key',;
			 	'@!'			,''			,X3_USADO_OBRIG_ALT,''				,''							,1		,;
			 	X3_RESEROBRIG ,''			,''					,''					,'N'						,'A'	,;
			 	'R'				,''			,''					,''					,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

//FKH - tabela de exclusao no TAF
cOrdem		:= "00"
cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKH'		,cOrdem		,'FKH_FILIAL'	,'C'					,nTamFil					,0	,;
			 	'Filial'	,'Sucursal','Branch'		,'Filial do Sistema','Sucursal del Sistema'	,'System Branch',;
			 	''			,''			,X3_USADO_NAOUSADO,''				,''							,1		,;
			 	X3_RES		,''			,''					,''					,'N'						,'A'	,;
			 	'R'			,''			,''					,''					,''							,''		,;
			 	''			,''			,''					,'033'				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKH'			,cOrdem		,'FKH_LAYOUT'	,'C'					,6							,0	,;
			 	'Layout'	,'Layout','Layout'	,'Codigo Layout TAF','Codigo Layout TAF'	,'Codigo Layout TAF',;
			 	'@!'			,''			,X3_USADO_NORMAL,''				,''							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKH'			,cOrdem		,'FKH_ID'	,'C'					,32							,0	,;
			 	'ID'	,'ID','ID'	,'ID do registro','ID do registro','ID do registro',;
			 	'@!'			,''			,X3_USADO_NORMAL,''				,''							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )


cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKH'			,cOrdem		,'FKH_REVISA'	,'C'					,6							,0	,;
			 	'Revisão'	,'Revisão','Revisão'	,'Numero da revisao','Numero da revisao','Numero da revisao',;
			 	'@!'			,''			,X3_USADO_NORMAL,''				,''							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )

cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'FKH'			,cOrdem		,'FKH_MSGTAF'	,'M'					,10							,0	,;
			 	'Mensagem'	,'Mensagem','Mensagem'	,'Mensagem TAF','Mensagem TAF'	,'Mensagem TAF',;
			 	'@!'			,''			,X3_USADO_NORMAL,''				,''							,1		,;
			 	X3_RES_NORMAL	,''			,''					,''				,'S'						,'A'	,;
			 	'R'				,''			,''					,''				,''							,''		,;
			 	''				,''			,''					,''				,''							,'S'} )
//---FIM Tabela FKH

//Criação da tabela de obras
cOrdem := "00"
cOrdem := Soma1(cOrdem)
aAdd( aSX3, {	'SON'		,cOrdem	,'ON_FILIAL'	,'C'					,nTamFil					,0	,;
			 	'Filial'	,'Sucursal','Branch'		,'Filial do Sistema','Sucursal del Sistema'	,'System Branch',;
			 	''			,''			,X3_USADO_NAOUSADO,''				,''							,1		,;
			 	X3_RES		,''			,''					,''					,'N'						,'A'	,;
			 	'R'			,''			,''					,''					,''							,''		,;
			 	''			,''			,''					,'033'				,''							,'S'} )

cOrdem := Soma1(cOrdem)	
Aadd( aSX3, {	'SON'		,cOrdem				,'ON_CODIGO'		,'C'					,6							,0,;
				'Codigo'	,'Codigo'				,'Code'			,'Codigo do CNO'		,'Codigo del CNO'			,'Code CNO',;
				'@!'		,'ExistChav("SON")'	,X3_USADO_OBRIG_ALT,''					,''							,1,;
				X3_RESEROBRIG,''					,''					,'S'					,'S'						,'A',;
				'R'			,'S'					,''					,''						,''							,'',;
				''			,'INCLUI'				,''					,''						,''							,'S'})

cOrdem := Soma1(cOrdem)		
Aadd( aSX3, { 'SON'		,cOrdem			,'ON_DESC'				,'C'					,20							,0,;
				'Descrição','Descripción'	,'Description'		,'Descrição do CNO'	,'Descripcion del CNO'	,'CNO Description',;
				'@!'		,'Texto()'			,X3_USADO_OBRIG_ALT	,''						,''							,1,;
				X3_RESEROBRIG,''				,''						,'S'					,'S'						,'A',;
				'R'			,'S'				,''						,''						,''							,'',;
				''			,''					,''						,''						,''							,'S'})

cOrdem := Soma1(cOrdem)					
Aadd( aSX3, {	'SON'		,cOrdem			,'ON_IDOBRA'			,'C'					,1							,0,;
				'Ind.Obra'	,'Ind.Obra'		,'Ind. Work'			,'Identificacao da Obra','Identificacion de la obra','Work identification',;
				'@!'		,'Pertence("123")',X3_USADO_OBRIG_ALT	,"'1'"					,''							,1,;
				X3_RESEROBRIG,''				,''						,'S'					,'N'						,'A',;
				'R'			,'S'				,''						,"1=Empreitada Total;2=Empreitada Parcial;3=Subempreitada","1=Ejecucion total;2=Ejecucion parcial;3=Subcontratada",	"1=Full Contract;2=Partial Contract;3=Subcontract;",;
				''			,''					,''						,''						,''							,'S'})	
					
cOrdem := Soma1(cOrdem)		
Aadd( aSX3, { 'SON'		,cOrdem			,'ON_CNO'				,'C'					,14							,0,;
				'Numero CNO','Numero CNO','CNO Number'		,'Numero do CNO'		,'Numero del CNO'			,'CNO Number',;
				'@!'		,''					,X3_USADO_OBRIG_ALT	,''						,''							,1,;
				X3_RESEROBRIG,''				,''						,'S'					,'N'						,'A',;
				'R'			,'S'				,''						,''						,''							,'',;
				''			,''					,''						,''						,''							,'S'})

cOrdem := Soma1(cOrdem)		
Aadd( aSX3, {	'SON'		,cOrdem			,'ON_TIPO'				,'C'					,1							,0,;
				'Tipo Prop','Tipo Prop'		,'Prod Type'			,'Tipo do Proprietário do CNO','Tipo de propietario del CNO','CNO owner type',;
				'@!'		,'Pertence("12")'	,X3_USADO_OBRIG_ALT 	,"'1'"					,''							,1,;
				X3_RESEROBRIG,''				,''						,'S'					,'N'						,'A',;
				'R'			,'S'				,''						,'1=Juridico;2=Fisico','1=Juridico;2=Fisico'	,'1=LEGAL;2=PHYSICAL',;
				''			,''					,''						,''						,''							,'S'})
					
cOrdem := Soma1(cOrdem)
Aadd( aSX3, { 'SON'		,cOrdem			,'ON_CGC'				,'C'					,14							,0,;
				'CNPJ/CPF Pro','RCPJ/RCPF Prop','CNPJ/CPF  Own'	,'CNPJ/CPF Proprietario'	,'RCPJ/RCPF  Propietario','CNPJ/CPF  Owner',;
				'@R 99.999.999/9999-99','Vazio() .Or. CGC(M->ON_CGC)',	X3_USADO_OBRIG_ALT,'',''						,1,;		   					//NIVEL
				X3_RESEROBRIG,''				,''						,'S'					,'N'						,'A',;
				'R'				,'S'			,''						,''						,''							,'',;
				"PICPES(M->ON_TIPO)",''		,''						,''						,''							,'S'})
				
//Criação do campo na Natureza
If (SED->(FieldPos('ED_TPAPOS')) == 0)
	cOrdem:=RetornaOrdem("SED",@aOrdem,cUpdate)
Else
   	cOrdem:=GetOrdem('ED_TPAPOS')
Endif

AADD( aSX3, {	'SED'			,cOrdem			,'ED_TPAPOS'		,'C' 						,1				,0 ,;
				'Tp Aposentad', 'Tp Jubilacion'	,'Retirement Tp'	,'Tipo de Aposentadoria','Tipo de jubilacion','Retirement Type',;
				'@!'			,"Pertence('1234')",X3_USADO_NORMAL,'"1"'			,''				,1,;
				X3_RES_NORMAL	,'' 				,'' 				,'' 			,'N' 			,'A' ,;
				'R' 			,'' 				,'' 				,'1=Normal;2=15 anos; 3=20 anos ;4=25 anos','1=Normal;2=15 anos; 3=20 anos ;4=25 anos','1=Normal;2=15 Years; 3=20 Years ;4=25 Years',;
				''				,'' 				,'' 				,'' 			,'2'			,'S'})

cOrdem := Soma1(cOrdem)
AADD( aSX3, {	'SED'			,cOrdem			,'ED_PERAPOS'		,'N' 						,5				,2 ,;
				'% Aposent.', '% Aposent.'	,'% Aposent.'	,'Porcentual Aposentadoria Esp.','Porcentual Aposentadoria Esp.','Porcentual Aposentadoria Esp.',;
				'@E 99.99'			,"Iif(M->ED_TPAPOS $ '1 ' .AND. M->ED_PERAPOS<>0 .OR. M->ED_PERAPOS<0,.F.,.T.)",X3_USADO_NORMAL,''			,''				,1,;
				X3_RES_NORMAL	,'' 				,'' 				,'' 			,'N' 			,'A' ,;
				'R' 			,'' 				,'' 				,''				,''				,'  ',;
				''				,'' 				,'' 				,'' 			,'2'			,'S'})
		
//Criação do campo na Contrato
cOrdem:=RetornaOrdem("CCF",@aOrdem,cUpdate)


AADD( aSX3, {	'CCF'			,cOrdem			,'CCF_RESACA'		,'C' 						,1				,0 ,;
				'Result Acao ', 'Result Acao '	,'Result Action '	,'Resultado da acao         ','Resultado de la acción','Result of the action',;
				'@!'			,"Pertence('123')",X3_USADO_NORMAL,'"1"'			,''				,1,;
				X3_RES_NORMAL	,'' 				,'' 				,'' 			,'N' 			,'A' ,;
				'R' 			,'' 				,'' 				,'1=Aguardando Julgamento; 2=Causa Ganha; 3=Causa Perdida','1 = Esperando juicio; 2 = Causa gana; 3 = Causa Perdida','1 = Awaiting Judgment; 2 = Cause Win; 3 = Lost Cause',;
				''				,'' 				,'' 				,'' 			,'2'			,'S'})


/*//Criação do campo no titulo ja criados anteriormente		
If (SE1->(FieldPos('E1_TPESOC')) == 0)
	cOrdem:=RetornaOrdem("SE1",@aOrdem,cUpdate)
Else
   	cOrdem:=GetOrdem('E1_TPESOC')
Endif
AADD( aSX3, { 'SE1'			,cOrdem			,'E1_TPESOC'		,'C' 							,2						,0 ,;
				'Tp serviço'	,'Tp servicio'	,'Service type'	,'Classif tipo de serviço'	,'Clasificacion tipo de servicio','Type of service classif',;
				'@!'			,''					,X3_USADO_NORMAL	,''								,'DZ'					,1,;
			    X3_RES_NORMAL,'' 				,'' 				,'' 							,'N' 					,'A',;
			    'R' 			,'' 				,'' 				,''								,''						,''	,;
			    ''				,'' 				,'' 				,'' 							,''						,'S'})
		
//Criação do campo no titulo ja criados anteriormente		
If (SE2->(FieldPos('E2_TPESOC')) == 0)
	cOrdem:=RetornaOrdem("SE2",@aOrdem,cUpdate)
Else
   	cOrdem:=GetOrdem('E2_TPESOC')
Endif
AADD( aSX3, { 'SE2'			,cOrdem			,'E2_TPESOC'		,'C' 							,2						,0 ,;
				'Tp serviço'	,'Tp servicio'	,'Service type'	,'Classif tipo de serviço'	,'Clasificacion tipo de servicio','Type of service classif',;
				'@!'			,''					,X3_USADO_NORMAL	,''								,'DZ'					,1,;
			    X3_RES_NORMAL,'' 				,'' 				,'' 							,'N' 					,'A',;
			    'R' 			,'' 				,'' 				,''								,''						,''	,;
			    ''				,'' 				,'' 				,'' 							,''						,'S'})
*/
SX3->(DBSetOrder(2))
If SX3->(DBSeek(padr("E1_CNO",10)))
	//se existir este campo desabilita pois será utilizado do cliente
	Reclock("SX3",.F.)
	SX3->X3_USADO := X3_USADO_NAOUSADO
	SX3->X3_RESERV :=X3_RES_NOR_NAOUSADO 	
	SX3->(MsUnlock())	
EndIf		
If SX3->(DBSeek(padr("E2_CNO",10)))
	//se existir este campo desabilita pois será utilizado do sigamat
	Reclock("SX3",.F.)
	SX3->X3_USADO := X3_USADO_NAOUSADO
	SX3->X3_RESERV :=X3_RES_NOR_NAOUSADO 	
	SX3->(MsUnlock())	
EndIf			
If SX3->(DBSeek(padr("E1_TPESOC",10)))
	//se existir este campo desabilita pois será utilizado da FKF
	Reclock("SX3",.F.)
	SX3->X3_USADO := X3_USADO_NAOUSADO
	SX3->X3_RESERV :=X3_RES_NOR_NAOUSADO 	
	SX3->(MsUnlock())	
EndIf		
If SX3->(DBSeek(padr("E2_TPESOC",10)))
	//se existir este campo desabilita pois será utilizado da FKF
	Reclock("SX3",.F.)
	SX3->X3_USADO := X3_USADO_NAOUSADO
	SX3->X3_RESERV :=X3_RES_NOR_NAOUSADO 	
	SX3->(MsUnlock())	
EndIf		
		
Return aSx3

/*/{Protheus.doc}FinAtuSXB
Função para a criação da SXB     
@return aSXB, array, array com os registros da SXB 

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function FinAtuSXB()
Local aSXB := {}

//------------------------------------------------
// Consulta SON
//------------------------------------------------
aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'1'																, ; // Tipo
	'01'															, ; // Sequencia
	'DB'															, ; // Coluna
	'Cad.Nacional Obras'											, ; // Descricao
	'Cad.Nacional Obras'											, ; // Descricao SPA
	'Cad.Nacional Obras'											, ; // Descricao ENG
	'SON'															} ) // Contem

aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'2'																, ; // Tipo
	'01'															, ; // Sequencia
	'01'															, ; // Coluna
	'Filial + Codigo'												, ; // Descricao
	'Sucursal + Codigo'											, ; // Descricao SPA
	'Branch + Code'												, ; // Descricao ENG
	''																} ) // Contem

aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'2'																, ; // Tipo
	'02'															, ; // Sequencia
	'02'															, ; // Coluna
	'Filial + descricao'											, ; // Descricao
	'Sucursal + descripcion'										, ; // Descricao SPA
	'Branch + description'										, ; // Descricao ENG
	''																} ) // Contem
	
aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'3'																, ; // Tipo
	'01'															, ; // Sequencia
	'01'															, ; // Coluna
	'Cadastra Novo'												, ; // Descricao
	'Incluye Nuevo'												, ; // Descricao SPA
	'Add New'														, ; // Descricao ENG
	'01'															} ) // Contem
	
aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'01'															, ; // Coluna
	'Codigo'														, ; // Descricao
	'Codigo'														, ; // Descricao SPA
	'Code'															, ; // Descricao ENG
	'ON_CODIGO'													} ) // Contem
	
aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'02'															, ; // Coluna
	'Descrição'													, ; // Descricao
	'Descripcion'													, ; // Descricao SPA
	'Description'													, ; // Descricao ENG
	'ON_DESC'														} ) // Contem
	
aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'4'																, ; // Tipo
	'02'															, ; // Sequencia
	'01'															, ; // Coluna
	'Codigo'														, ; // Descricao
	'Codigo'														, ; // Descricao SPA
	'Code'															, ; // Descricao ENG
	'ON_CODIGO'													} ) // Contem
	
aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'4'																, ; // Tipo
	'02'															, ; // Sequencia
	'02'															, ; // Coluna
	'Descrição'													, ; // Descricao
	'Descripcion'													, ; // Descricao SPA
	'Description'													, ; // Descricao ENG
	'ON_DESC'														} ) // Contem
	
aAdd( aSXB, { ;
	'SON'															, ; // Alias
	'5'																, ; // Tipo
	'01'															, ; // Sequencia
	''																, ; // Coluna
	''																, ; // Descricao
	''																, ; // Descricao SPA
	''																, ; // Descricao ENG
	'SON->ON_CODIGO'												} ) // Contem
	
	
//------------------------------------------------
// Consulta FKE
//------------------------------------------------
aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'1'																, ; // Tipo
	'01'															, ; // Sequencia
	'DB'															, ; // Coluna
	'Atributos do imposto'											, ; // Descricao
	'Atributos do imposto'											, ; // Descricao SPA
	'Atributos do imposto'											, ; // Descricao ENG
	'FKE'															} ) // Contem


aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'2'																, ; // Tipo
	'01'															, ; // Sequencia
	'01'															, ; // Coluna
	'Código            '											, ; // Descricao
	'Código            '											, ; // Descricao SPA
	'Código            '											, ; // Descricao ENG
	''															} ) // Contem


aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'2'																, ; // Tipo
	'02'															, ; // Sequencia
	'02'															, ; // Coluna
	'Tipo Imposto        '											, ; // Descricao
	'Tipo Imposto        '											, ; // Descricao SPA
	'Tipo Imposto        '											, ; // Descricao ENG
	''															} ) // Contem

/*
aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'3'																, ; // Tipo
	'01'															, ; // Sequencia
	'01'															, ; // Coluna
	'Cadastra Novo       '											, ; // Descricao
	'Incluye Nuevo       '											, ; // Descricao SPA
	'Add New             '											, ; // Descricao ENG
	'01'															} ) // Contem
*/
aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'01'															, ; // Coluna
	'Filial              '											, ; // Descricao
	'Sucursal            '											, ; // Descricao SPA
	'Branch              '											, ; // Descricao ENG
	'FKE_FILIAL'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'02'															, ; // Coluna
	'Codigo          '											, ; // Descricao
	'Codigo         '											, ; // Descricao SPA
	'Codigo          '											, ; // Descricao ENG
	'FKE_IDFKE'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'03'															, ; // Coluna
	'Tipo Imposto        '											, ; // Descricao
	'Tipo Imposto        '											, ; // Descricao SPA
	'Tipo Imposto        '											, ; // Descricao ENG
	'FKE_TPIMP'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'04'															, ; // Coluna
	'Ação        '											, ; // Descricao
	'Ação        '											, ; // Descricao SPA
	'Ação        '											, ; // Descricao ENG
	'FKE_DEDACR'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'05'															, ; // Coluna
	'Aplica regra        '											, ; // Descricao
	'Aplica regra        '											, ; // Descricao SPA
	'Aplica regra        '											, ; // Descricao ENG
	'FKE_APLICA'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'06'															, ; // Coluna
	'Tipo Ação'											, ; // Descricao
	'Tipo Ação'											, ; // Descricao SPA
	'Tipo Ação'											, ; // Descricao ENG
	'FKE_TPATRB'														} ) // Contem


aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'02'															, ; // Sequencia
	'01'															, ; // Coluna
	'Filial              '											, ; // Descricao
	'Sucursal            '											, ; // Descricao SPA
	'Branch              '											, ; // Descricao ENG
	'FKE_FILIAL'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'02'															, ; // Sequencia
	'02'															, ; // Coluna
	'Tipo Imposto        '											, ; // Descricao
	'Tipo Imposto        '											, ; // Descricao SPA
	'Tipo Imposto        '											, ; // Descricao ENG
	'FKE_TPIMP'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'02'															, ; // Sequencia
	'03'															, ; // Coluna
	'Código          '											, ; // Descricao
	'Código          '											, ; // Descricao SPA
	'Código          '											, ; // Descricao ENG
	'FKE_IDFKE'														} ) // Contem


aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'02'															, ; // Sequencia
	'04'															, ; // Coluna
	'Ação        '											, ; // Descricao
	'Ação        '											, ; // Descricao SPA
	'Ação        '											, ; // Descricao ENG
	'FKE_DEDACR'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'02'															, ; // Sequencia
	'05'															, ; // Coluna
	'Aplicação        '											, ; // Descricao
	'Aplicação        '											, ; // Descricao SPA
	'Aplicação        '											, ; // Descricao ENG
	'FKE_APLICA'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'02'															, ; // Sequencia
	'06'															, ; // Coluna
	'Tipo Ação'											, ; // Descricao
	'Tipo Ação'											, ; // Descricao SPA
	'Tipo Ação'											, ; // Descricao ENG
	'FKE_TPATRB'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'4'																, ; // Tipo
	'01'															, ; // Sequencia
	'07'															, ; // Coluna
	'Descricao'											, ; // Descricao
	'Descricao'											, ; // Descricao SPA
	'Descricao'											, ; // Descricao ENG
	'POSICIONE("SX5",1,XFILIAL("SX5")+"0D"+FKE->FKE_TPATRB,"X5_DESCRI")'} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'5'																, ; // Tipo
	'01'															, ; // Sequencia
	''															, ; // Coluna
	''											, ; // Descricao
	''											, ; // Descricao SPA
	''											, ; // Descricao ENG
	'FKE_IDFKE'														} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'5'																, ; // Tipo
	'02'															, ; // Sequencia
	''															, ; // Coluna
	''											, ; // Descricao
	''											, ; // Descricao SPA
	''											, ; // Descricao ENG
	'FKE_TPIMP'									} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'5'																, ; // Tipo
	'03'															, ; // Sequencia
	''															, ; // Coluna
	''											, ; // Descricao
	''											, ; // Descricao SPA
	''											, ; // Descricao ENG
	'FKE_DEDACR'									} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'5'																, ; // Tipo
	'04'															, ; // Sequencia
	''															, ; // Coluna
	''											, ; // Descricao
	''											, ; // Descricao SPA
	''											, ; // Descricao ENG
	'FKE_APLICA'									} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'5'																, ; // Tipo
	'05'															, ; // Sequencia
	''															, ; // Coluna
	''											, ; // Descricao
	''											, ; // Descricao SPA
	''											, ; // Descricao ENG
	'FKE_TPATRB'									} ) // Contem

aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'5'																, ; // Tipo
	'06'															, ; // Sequencia
	''															, ; // Coluna
	''											, ; // Descricao
	''											, ; // Descricao SPA
	''											, ; // Descricao ENG
	'POSICIONE("SX5",1,XFILIAL("SX5")+"0D"+FKE->FKE_TPATRB,"X5_DESCRI")'} ) // Contem
	
aAdd( aSXB, { ;
	'FKE'															, ; // Alias
	'6'																, ; // Tipo
	'01'															, ; // Sequencia
	''															, ; // Coluna
	''											, ; // Descricao
	''											, ; // Descricao SPA
	''											, ; // Descricao ENG
	'#F986FilFKE()'									} ) // Contem
	
//------------------------------------------------
// Consulta 0D
//------------------------------------------------	
aAdd( aSXB, { ;
	'0D1'													, ; // Alias
	'1'														, ; // Tipo
	'01'													, ; // Sequencia
	'DB'													, ; // Coluna
	'TIPOS DE ABAT. IMPOS'								, ; // Descricao
	'TIPOS DE ABAT. IMPOS'								, ; // Descricao SPA
	'TIPOS DE ABAT. IMPOS'								, ; // Descricao ENG
	'SX5'													} ) // Contem


aAdd( aSXB, { ;
	'0D1'													, ; // Alias
	'2'														, ; // Tipo
	'01'													, ; // Sequencia
	'01'													, ; // Coluna
	'Tabela + Chave'										, ; // Descricao
	'Tabla + Clave'										, ; // Descricao SPA
	'Table + Key'											, ; // Descricao ENG
	''														} ) // Contem


aAdd( aSXB, { ;
	'0D1'													, ; // Alias
	'4'														, ; // Tipo
	'01'													, ; // Sequencia
	'01'													, ; // Coluna
	'Chave'												, ; // Descricao
	'Clave'												, ; // Descricao SPA
	'Key'													, ; // Descricao ENG
	'X5_CHAVE'												} ) // Contem

aAdd( aSXB, { ;
	'0D1'													, ; // Alias
	'4'														, ; // Tipo
	'01'													, ; // Sequencia
	'02'													, ; // Coluna
	'Descricao'											, ; // Descricao
	'Descripcion'											, ; // Descricao SPA
	'Description'											, ; // Descricao ENG
	'X5_DESCRI'												} ) // Contem


aAdd( aSXB, { ;
	'0D1'													, ; // Alias
	'5'														, ; // Tipo
	'01'													, ; // Sequencia
	'01'													, ; // Coluna
	''														, ; // Descricao
	''														, ; // Descricao SPA
	''														, ; // Descricao ENG
	'SX5->X5_CHAVE'												} ) // Contem

aAdd( aSXB, { ;
	'0D1'													, ; // Alias
	'5'														, ; // Tipo
	'01'													, ; // Sequencia
	'02'													, ; // Coluna
	''														, ; // Descricao
	''														, ; // Descricao SPA
	''														, ; // Descricao ENG
	'SX5->X5_DESCRI'												} ) // Contem

aAdd( aSXB, { ;
	'0D1'													, ; // Alias
	'6'														, ; // Tipo
	'01'													, ; // Sequencia
	''														, ; // Coluna
	''														, ; // Descricao
	''														, ; // Descricao SPA
	''														, ; // Descricao ENG
	'0D X5_CHAVE $ @#F985FilImp()'										} ) // Contem
	
Return aSXB

/*/{Protheus.doc}FinAtuSX5
Função para a criação da SX5     
@return aSX5, array, array com os registros da SX5 

@author Karen Honda 
@since  26/07/2016
		 
/*/

Static Function FinAtuSX5()

Local aSX5   := {}

// Tabela generica DZ - Tipos de serviços
AADD(aSX5,{xFilial("SX5"),"00","DZ","TIPOS DE SERVIÇO"													,"tipo de servicio"													,"type of service"})
AAdd(aSX5,{xFilial("SX5"),"DZ","01","Limpeza, conservação ou zeladoria"  	 							,"Limpieza, conservacion o porteria"								,"Cleaning, Upkeeping or Janitorial"})
AAdd(aSX5,{xFilial("SX5"),"DZ","02","Vigilância ou segurança"											,"Vigilancia o seguridad"											,"Surveillance or safety"})
AAdd(aSX5,{xFilial("SX5"),"DZ","03","Construção civil"													,"Construccion civil"												,"Civil Construction"})
AAdd(aSX5,{xFilial("SX5"),"DZ","04","Serviços de natureza rural"										,"Servicios de modalidad rural"										,"Rural nature services"})
AAdd(aSX5,{xFilial("SX5"),"DZ","05","Digitação"															,"Digitacion"															,"Typing "			}) 
AAdd(aSX5,{xFilial("SX5"),"DZ","06","Preparação de dados para processamento"							,"Preparacion de datos para procesamiento"						,"Preparing data for processing"})
AAdd(aSX5,{xFilial("SX5"),"DZ","07","Acabamento" 														,"Acabado"													   			,"Finishing"		})
AAdd(aSX5,{xFilial("SX5"),"DZ","08","Embalagem"															,"Embalaje"															,"Packaging"})
AAdd(aSX5,{xFilial("SX5"),"DZ","09","Acondicionamento"													,"Acondicionamiento"													,"Packaging"})
AAdd(aSX5,{xFilial("SX5"),"DZ","10","Cobrança"															,"Cobranza"															,"Collection "})
AAdd(aSX5,{xFilial("SX5"),"DZ","11","Coleta ou reciclagem de lixo ou de resíduos"					,"Recoleccion o reciclaje de basura o de residuos"			   	,"Collecting or recycling "	}) 
AAdd(aSX5,{xFilial("SX5"),"DZ","12","Copa"																,"Despensa"															,"Pantry"	})
AAdd(aSX5,{xFilial("SX5"),"DZ","13","Hotelaria" 															,"Hoteleria"															,"Hospitality"})
AAdd(aSX5,{xFilial("SX5"),"DZ","14","Corte ou ligação de serviços públicos"							,"Corte o conexion de servicios publicos"							,"Cut or connect public services"})
AAdd(aSX5,{xFilial("SX5"),"DZ","15","Distribuição"														,"Distribucion"														,"Distribution"	})
AAdd(aSX5,{xFilial("SX5"),"DZ","16","Treinamento e ensino"												,"Capacitacion y ensenanza"											,"Training and teaching "})
AAdd(aSX5,{xFilial("SX5"),"DZ","17","Entrega de contas e de documentos"								,"Entrega de cuentas y de documentos"								,"Delivery of bills and documents "}) 
AAdd(aSX5,{xFilial("SX5"),"DZ","18","Ligação de medidores"												,"Conexión de medidores"												,"Connecting gauge"})
AAdd(aSX5,{xFilial("SX5"),"DZ","19","Leitura de medidores" 												,"Lectura de medidores"												,"Reading gauge "})
AAdd(aSX5,{xFilial("SX5"),"DZ","20","Manutenção de instalações, de máquinas ou de equipamentos"	,"Mantenimiento de instalaciones, de maquinas o de equipos"	 	,"Maintenance of installations, machines or equipment"	})
AAdd(aSX5,{xFilial("SX5"),"DZ","21","Montagem"															,"Montaje"																,"Assembly"	})
AAdd(aSX5,{xFilial("SX5"),"DZ","22","Operação de máquinas, de equipamentos e de veículos"			,"Operacion de maquinas, de equipos y de vehiculos"				,"Vehicles, equipment and machines operation"})
AAdd(aSX5,{xFilial("SX5"),"DZ","23","Operação de pedágio ou de terminal de transporte"				,"Operacion de peaje o de terminal de transporte"				,"Toll or transport terminal operation "	}) 
AAdd(aSX5,{xFilial("SX5"),"DZ","24","Operação de transporte de passageiros"							,"Operacion de transporte de pasajeros"							,"Passengers transport operation"})
AAdd(aSX5,{xFilial("SX5"),"DZ","25","Portaria, recepção ou ascensorista" 								,"Porteria, recepcion o ascensorista"								,"Lobby, reception or elevator operator"})
AAdd(aSX5,{xFilial("SX5"),"DZ","26","Recepção, triagem ou movimentação de materiais"				,"Recepcion, clasificacion o movimiento de materiales"		   	,"Reception, sorting or material operation"	})
AAdd(aSX5,{xFilial("SX5"),"DZ","27","Promoção de vendas ou de eventos"								,"Promocion de ventas o de eventos"							   	,"Sales or events promotion"})
AAdd(aSX5,{xFilial("SX5"),"DZ","28","Secretaria e expediente"											,"Secretaria y turno"												,"Registry or working hours"})
AAdd(aSX5,{xFilial("SX5"),"DZ","29","Saúde"																,"Salud"																,"Health "					}) 
AAdd(aSX5,{xFilial("SX5"),"DZ","30","Telefonia ou telemarketing"										,"Telefonia o telemarketing"										,"Telephony or telemarketing"})
AAdd(aSX5,{xFilial("SX5"),"DZ","31","Trabalho temporário na forma da Lei nº 6.019, de janeiro de 1974",'',''})

// Tabela generica 0C - Tipos de IMPOSTOS
AADD(aSX5,{xFilial("SX5"),"00","0C","TIPOS DE IMPOSTOS"													,"TIPOS DE IMPOSTOS"													,"TIPOS DE IMPOSTOS"})
AAdd(aSX5,{xFilial("SX5"),"0C","INSS","INSS","INSS","INSS"})
//AAdd(aSX5,{xFilial("SX5"),"0C","PIS","PIS","PIS","PIS"})
//AAdd(aSX5,{xFilial("SX5"),"0C","COFINS","COFINS","COFINS","COFINS"})
//AAdd(aSX5,{xFilial("SX5"),"0C","CSLL","CSLL","CSLL","CSLL"})
//AAdd(aSX5,{xFilial("SX5"),"0C","IR","IR","IR","IR"})
//AAdd(aSX5,{xFilial("SX5"),"0C","ISS","ISS","ISS","ISS"})

// Tabela generica 0D - Tipos de abatimentos para impostos
AADD(aSX5,{xFilial("SX5"),"00","0D","TIPOS DE ABATIMENTOS IMPOSTOS","TIPOS DE ABATIMENTOS IMPOSTOS","TIPOS DE ABATIMENTOS IMPOSTOS"})
AAdd(aSX5,{xFilial("SX5"),"0D","001","MATERIAL/PRODUTO","MATERIAL/PRODUTO","MATERIAL/PRODUTO"})
AAdd(aSX5,{xFilial("SX5"),"0D","002","ALIMENTACAO","ALIMENTACAO","ALIMENTACAO"})
AAdd(aSX5,{xFilial("SX5"),"0D","003","TRANSPORTE","TRANSPORTE","TRANSPORTE"})
AAdd(aSX5,{xFilial("SX5"),"0D","004","PROCESSO JUDICIAL/ADM","PROCESSO JUDICIAL/ADM","PROCESSO JUDICIAL/ADM"})
AAdd(aSX5,{xFilial("SX5"),"0D","005","SUBCONTRATADA","SUBCONTRATADA","SUBCONTRATADA"})
AAdd(aSX5,{xFilial("SX5"),"0D","006","OUTROS","OUTROS","OUTROS"})

//Tabela generica - 0E - CODIGOS PAGAMENTOS PARA EFD-REINF
AADD(aSX5,{xFilial("SX5"),"00","0E","CODIGOS PAGAMENTOS PARA EFD-REINF","CODIGOS PAGAMENTOS PARA EFD-REINF","CODIGOS PAGAMENTOS PARA EFD-REINF"})
AAdd(aSX5,{xFilial("SX5"),"0E","0422","Royalties e Pagamentos de Assistência Técnica          ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","0473","Renda e Proventos de Qualquer Natureza                 ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","0481","Juros e Comissões em Geral                             ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","0490","Rendimentos de Aplicações em FI de conversao deb. exter","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","0610","Transp. Rodov Internac de Carga por autônomo,res. Parag","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","0916","Prêmios obtidos em concursos e sorteios                ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","0924","Fundos de Investimento Cultural e Artístico (Ficart)   ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","1708","Remuneração de serviços profissionais prestados por pj ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","1889","Rendimentos Recebidos Acumuladamente                   ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3208","Aluguéis e royalties                                   ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3223","Resgate de Previdência Complementar-Contrib.Definida/Va","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3277","Rendimentos de partes beneficiárias ou de fundador     ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3280","Remuneração de serviços pessoais prestados por as. corp","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3426","Aplicações Financeiras de Renda Fixa, exceto em FI - PJ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3533","Apos. Reserva, Reforma ou Pensão Pagos por Prev. Publ  ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3540","Benefício de Previdência Complementar                  ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3556","Resgate de Previdência Complementar- Benefício Definido","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3579","Regaste de Previdência Complementar - Op. Tributação Ex","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3746","Cofins – pagamentos para pessoas jurídicas             ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","3770","Contribuição Pis/Pasep – pagamentos para pessoas jur.  ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","4085","Ret.Contribuições –Pagtos efetuados pelos Est.,mun e DF","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","4397","CSLL – Pagtos efetuados pelos Estados, Municípios e DF ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","4407","COFINS– Pagtos efetuados pelos Estados, Municípios e DF","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","4409","PIS – Pagtos efetuados pelos Estados, Municípios e DF  ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5192","Obras Audiovisuais, Cinematográficas e Videofônicas    ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5204","Juros e indenizações por lucros cessantes              ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5217","Pagamentos a beneficiários não identificados           ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5232","Fundos de Investimento Imobiliário                     ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5273","Operações de Swap                                      ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5286","Aplicações em Fundos ou Entidades de Investimento Colet","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5557","Mercado de Renda Variável                              ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5565","Benefício de Previdência Complementar-Trib. exclusiva  ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5706","Juros sobre o capital próprio                          ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5936","Rendimento Decorrente de Decisão da Justiça do Trabalho","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5944","Pagamento de PJ a PJ por serviços Factoring            ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5952","Retenções de Contribuições pagto PJ a PJ de Dir. Privad","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5960","CONFIS – Retenção pagamento PJ a PJ  de Direito Privado","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5979","PIS/PASEP – Retenção pagamento PJ a PJ de Direito Priva","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","5987","CSLL – Retenção pagamento PJ a PJ de Direito Privado   ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6147","Aliment., energia elét., transporte cargas, bens e serv","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6175","Passagens aéreas, rodoviárias e demais serv. de transp.","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6190","Água, telefone, correios, vigilância, limpeza, mão obra","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6228","CSLL – isenção ou suspensão amparada por lei           ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6230","PIS/PASEP – isenção ou suspensão amparada por lei      ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6243","COFINS – isenção ou suspensão amparada por lei         ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6256","IRPJ – isenção ou suspensão amparada por lei           ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6800","Fundos de Investimento e Fundos de Investim. em Quotas ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6813","Fundos de Investimento em Ações e Fundos de Inv. acoes ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","6904","Indenização por Dano Morais                            ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","8045","Comissões e corretagens pagos à PJ e serv.de propaganda","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","8053","Aplicações Financeiras de Renda Fixa, exceto em F.Inves","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","8468","Operações Day Trade                                    ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","8673","Prêmios em sorteios dos jogos de bingo                 ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","8739","Gasolina,  óleo diesel e  GLP, adq. de distrib. e varej","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","8767","Medicamentos e prod. de perfumaria etc                 ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","8850","Transporte internacional de passageiros por empresa nac","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","8863","Bens serviços adquiridos de sociedades coop. e ass. Pro","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","9060","Querosene de aviação adquirido de produtor ou importado","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","9385","Multas e vantagens                                     ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","9412","Fretes Internacionais                                  ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","9427","Remuneração de Direitos                                ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","9453","Juros sobre o Capital Próprio                          ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","9466","Previdência Privada e Fapi                             ","",""})
AAdd(aSX5,{xFilial("SX5"),"0E","9478","Aluguel e Arrendamento                                 ","",""})

Return(aSX5)


/*/{Protheus.doc}FinAtuSXA
Função para a criação da SIA    
@return aSxA,array, Array contendo as tabelas do SXA 

@author Karen Honda 
@since  26/07/2016
/*/
Static Function FinAtuSXA()
Local aSXA      := {}

// Tabela FKF
aAdd( aSXA, {'FKF','1','REINF','REINF','REINF','S'} )

Return aSXA

/*/{Protheus.doc}FinAtuHelp
Função para atualizar os helps
@return nil 

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function FinAtuHelp()
Local aPHelpPor := {}
Local aPHelpEng := {}
Local aPHelpSpa := {}

// Campos novos da SED
aPHelpPor := {"Define se o percentual informado no ",;
					"ED_PERCINS é para qual tipo de aposentadoria:",;
				    "1 = Normal, 2 = 15 Anos, 3 = 20 Anos, ",;
				    " 4 = 25 Anos"}
				     	
aPHelpEng := {"Define the percentage indicated in ",;
					"ED_PERCINS is for which type of retirement:",;
				    "1 = Normal, 2 = 15 Years, 3 = 20 Years, ",;
				    " 4 = 25 Years"}
				     	
aPHelpSpa := {"Define para qué tipo de jubilacion es el ",;
					"porcentaje informado en el ED_PERCINS:",;
				    "1 = Normal, 2 = 15 Anos, 3 = 20 Anos, ",;
				    " 4 = 25 Anos"}
				     	
PutHelp("PED_TPAPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 


// Campos novos da SED
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o % adicional da aposentadoria ",;
				"especial."}
				     	
aPHelpEng := {"Informe o % adicional da aposentadoria ",;
				"especial."}
				     	
aPHelpSpa := {"Informe o % adicional da aposentadoria ",;
				"especial."}
				     	
PutHelp("PED_PERAPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

// Campos novos da SON
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Código que identifica a filial da ",;
					"empresa usuária do sistema."}
aPHelpEng := {"Code that identifies a company ",;
					"branch using the system."}
aPHelpSpa :={"Código que identifica la sucursal de  ",;
					"la empresa usuaria del sistema."}	 
						
PutHelp("PON_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
aPHelpPor := aPHelpEng := aPHelpSpa := {}		
aPHelpPor := {"Código que identifica CNO."}
aPHelpEng := {"Code that identifies CNO."}
aPHelpSpa := {"Código que identifica CNO."}
						
PutHelp("PON_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Descrição do CNO."}
aPHelpEng := {"CNO Description"}
aPHelpSpa := {"Descripcion del CNO"}
				
PutHelp("PON_DESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
					
aPHelpPor := aPHelpEng := aPHelpSpa := {}		
aPHelpPor := {"Identificação da obra de Construção ",;
					"Civil, que poderá ser: 1-Empreitada",;
					" Total; 2-Empreitada Parcial; ",;
					"3-Subempreitada;"}			
aPHelpEng := {"Work identification might be: ",;
					"1 - Full Contract;",;
					"2 - Partial Contract;",;
					"3 - Subcontract;"}			
aPHelpSpa := {"Identificacion de la obra, que puede ser:",;
					"1 - Ejecucion total.",;
					"2 - Ejecucion parcial",;
					"3 - Subcontratada"}	
						
PutHelp("PON_IDOBRA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

					
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Numero do CNO."}
aPHelpEng := {"CNO Number"}
aPHelpSpa := {"Numero del CNO"}
						
PutHelp("PON_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)															

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o proprietário do CNO."}
aPHelpEng := {"Enter CNO owner"}
aPHelpSpa := {"Informe el propietario del CNO"}
						
PutHelp("PON_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o CNPJ ou CPF do ",;
					"proprietário do CNO"}
aPHelpEng := {"Enter CNPJ or CPF from CNO owner "}
aPHelpSpa := {"Informe el RCPJ o RCPF del",;
					" propietario del CNO"}
						
PutHelp("PON_CGC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

//Campos novos da SE1
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o tipo de serviço prestado."}
aPHelpEng := {"Enter type of service provided."}
aPHelpSpa := {"Informe el tipo de servicio prestado."}
		
PutHelp("PE1_TPESOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

//Campos novos da SE2
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o tipo de serviço prestado."}
aPHelpEng := {"Enter type of service provided."}
aPHelpSpa := {"Informe el tipo de servicio prestado."}
		
PutHelp("PE2_TPESOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

//Campos novos da FKE
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Identificação única do registro."}
aPHelpEng := {"Identificação única do registro."}
aPHelpSpa := {"Identificação única do registro."}
		
PutHelp("PFKE_IDFKE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione o tipo de imposto ao qual será ",;
					" aplicado a regra."}
aPHelpEng := {"Selecione o tipo de imposto ao qual será ",;
					" aplicado a regra."}
aPHelpSpa := {"Selecione o tipo de imposto ao qual será ",;
					" aplicado a regra."}
		
PutHelp("PFKE_TPIMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione 1-Dedução: para deduzir o ",;
				"valor da base ou do valor do imposto ",;
				"calculado; 2-Adição: para somar ao ",;
				"valor da base ou do imposto calculado."}
				
aPHelpEng := {"Selecione 1-Dedução: para deduzir o ",;
				"valor da base ou do valor do imposto ",;
				"calculado; 2-Adição: para somar ao ",;
				"valor da base ou do imposto calculado."}

aPHelpSpa := {"Selecione 1-Dedução: para deduzir o ",;
				"valor da base ou do valor do imposto ",;
				"calculado; 2-Adição: para somar ao ",;
				"valor da base ou do imposto calculado."}

PutHelp("PFKE_DEDACR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 


aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione 1-Base: se a ação para deduzir",;
				"/adicionar deverá ser aplicada na base ",;
				"do imposto ou 2-Valor: se a ação se ",;
				"aplica ao valor do imposto calculado."}

aPHelpEng := {"Selecione 1-Base: se a ação para deduzir",;
				"/adicionar deverá ser aplicada na base ",;
				"do imposto ou 2-Valor: se a ação se ",;
				"aplica ao valor do imposto calculado."}

aPHelpSpa := {"Selecione 1-Base: se a ação para deduzir",;
				"/adicionar deverá ser aplicada na base ",;
				"do imposto ou 2-Valor: se a ação se ",;
				"aplica ao valor do imposto calculado."}

PutHelp("PFKE_APLICA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}

aPHelpPor := {"Selecione 1-Pagar se a ação para deduzir",;
				"/adicionar se aplica somente para os ",;
				"títulos a pagar ou 2-Receber se a ação ",;
				"se aplica somente para os títulos a ",;
				"receber ou 3-Ambas se aplica as duas."}
				
aPHelpEng := {"Selecione 1-Pagar se a ação para deduzir",;
				"/adicionar se aplica somente para os ",;
				"títulos a pagar ou 2-Receber se a ação ",;
				"se aplica somente para os títulos a ",;
				"receber ou 3-Ambas se aplica as duas."}

aPHelpSpa := {"Selecione 1-Pagar se a ação para deduzir",;
				"/adicionar se aplica somente para os ",;
				"títulos a pagar ou 2-Receber se a ação ",;
				"se aplica somente para os títulos a ",;
				"receber ou 3-Ambas se aplica as duas."}

PutHelp("PFKE_CARTEI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione o tipo de ação ao ",;
				"qual se refere a regra de complemento."}

aPHelpEng := {"Selecione o tipo de ação ao ",;
				"qual se refere a regra de complemento."}

aPHelpSpa := {"Selecione o tipo de ação ao ",;
				"qual se refere a regra de complemento."}
		
PutHelp("PFKE_TPATRB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Código que identifica a filial da empresa",;
				" usuária do sistema."}
aPHelpEng := {"Código que identifica a filial da empresa",;
				" usuária do sistema."}
aPHelpSpa := {"Código que identifica a filial da empresa",;
				" usuária do sistema."}
		
PutHelp("PFKE_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Armazena a descriçao do tipo de ",;
				"complemento do imposto."}
aPHelpEng := {"Armazena a descriçao do tipo de ",;
				"complemento do imposto."}
aPHelpSpa := {"Armazena a descriçao do tipo de ",;
				"complemento do imposto."}
		
PutHelp("PFKE_DESATR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Armazena a descrição do registro ",;
				"de complemento do imposto."}
aPHelpEng := {"Armazena a descrição do registro ",;
				"de complemento do imposto."}
aPHelpSpa := {"Armazena a descrição do registro atributo ",;
				"de complemento do imposto."}
		
PutHelp("PFKE_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Tipo de ação Inválida para ",;
				"aplicação selecionada."}
aPHelpEng := {"Tipo de ação Inválida para ",;
				"aplicação selecionada."}
aPHelpSpa := {"Tipo de ação Inválida para ",;
				"aplicação selecionada."}
		
PutHelp("TPACAOINVAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

//Campos novos da FKF
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Indicativo se o Prestador é contribuinte",;
				" da CPRB, a qual reduz a aliquota de ",;
				"INSS."}

aPHelpEng := {"Indicativo se o Prestador é contribuinte",;
				" da CPRB, a qual reduz a aliquota de ",;
				"INSS."}

aPHelpSpa := {"Indicativo se o Prestador é contribuinte",;
				" da CPRB, a qual reduz a aliquota de ",;
				"INSS."}
		
PutHelp("PFKF_CPRB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Codigo da atividade economica do ",;
				"prestador sujeito a incidencia da ",;
				"CPRB sobre a receita bruta"}
				
aPHelpEng := {"Codigo da atividade economica do ",;
				"prestador sujeito a incidencia da ",;
				"CPRB sobre a receita bruta"}

aPHelpSpa := {"Codigo da atividade economica do ",;
				"prestador sujeito a incidencia da ",;
				"CPRB sobre a receita bruta"}
		
PutHelp("PFKF_CNAE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Tipo de repasse realizado para assoc.",;
				" desportiva que mantém Equipe de futebol."}

aPHelpEng := {"Tipo de repasse realizado para assoc.",;
				" desportiva que mantém Equipe de futebol."}

aPHelpSpa := {"Tipo de repasse realizado para assoc.",;
				" desportiva que mantém Equipe de futebol."}
		
PutHelp("PFKF_TPREPA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Indica se o código de retenção vinculado",;
	 			" ao título possui Tributação com",;
	 			" Exigibilidade Suspensa de INSS."}
aPHelpEng := {"Indica se o código de retenção vinculado",;
	 			" ao título possui Tributação com",;
	 			" Exigibilidade Suspensa de INSS."}
aPHelpSpa := {"Indica se o código de retenção vinculado",;
	 			" ao título possui Tributação com ",;
	 			" Exigibilidade Suspensa de INSS."}

		
PutHelp("PFKF_INDSUS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Indica se o código de retenção vinculado",;
				" ao título é referente ao décimo",;
				" terceiro salário."}

aPHelpEng := {"Indica se o código de retenção vinculado",;
				" ao título é referente ao décimo",;
				" terceiro salário."}

aPHelpSpa := {"Indica se o código de retenção vinculado",;
				" ao título é referente ao décimo",;
				" terceiro salário."}

		
PutHelp("PFKF_INDDEC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Filial referente a gravação da ",;
				"obrigaçao do título."}
aPHelpEng := {"Filial referente a gravação da ",;
				"obrigaçao do título."}
aPHelpSpa := {"Filial referente a gravação da ",;
				"obrigaçao do título."}
		
PutHelp("PFKF_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Identificação do documento origem",;
				" do movimento."}
aPHelpEng := {"Identificação do documento origem",;
				" do movimento."}
aPHelpSpa := {"Identificação do documento origem",;
				" do movimento."}
		
PutHelp("PFKF_IDDOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o tipo de serviço prestado."}
				    
aPHelpEng := {"Enter type of service provided."}
		
aPHelpSpa := {"Informe el tipo de servicio prestado."}
		
PutHelp("PFKF_TPSERV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o código referente ao ",;
				"cadastro nacional de obra (CNO)"}
				    
aPHelpEng := {"Enter code related to work national",;
				"register (CNO)"}
		
aPHelpSpa := {"Informe el codigo referente al ",;
				"archivo nacional de obra (CNO)"}
						  
PutHelp("PFKF_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

/*
aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Valor da retenção destacada na NF,",;
				" relativo aos serviços subcontratados,",;
				" se houver."}
aPHelpEng := {"Valor da retenção destacada na NF,",;
				" relativo aos serviços subcontratados,",;
				" se houver."}
aPHelpSpa := {"Valor da retenção destacada na NF,",;
				" relativo aos serviços subcontratados,",;
				" se houver."}
		
PutHelp("PFKF_RETSUB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
*/

//campos novos da tabela FKG

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Identificação única do registro. "}
aPHelpEng := {"Identificação única do registro. "}
aPHelpSpa := {"Identificação única do registro. "}
		
PutHelp("PFKG_IDFKE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Descrição do que se refere o ",;
				"complemento do imposto."}
aPHelpEng := {"Descrição do que se refere o ",;
				"complemento do imposto."}
aPHelpSpa := {"Descrição do que se refere o ",;
				"complemento do imposto."}
		
PutHelp("PFKG_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Valor a ser deduzido ou somado no ",;
				"cálculo do imposto conforme informações",;
				" do complemento do imposto."}
aPHelpEng := {"Valor a ser deduzido ou somado no ",;
				"cálculo do imposto conforme informações",;
				" do complemento do imposto."}
aPHelpSpa := {"Valor a ser deduzido ou somado no ",;
				"cálculo do imposto conforme informações",;
				" do complemento do imposto."}

		
PutHelp("PFKG_VALOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Código do processo judicial caso ",;
				"o complemento se tratar de processo. "}
aPHelpEng := {"Código do processo judicial caso ",;
				" o complemento se tratar de processo. "}
aPHelpSpa := {"Código do processo judicial caso ",;
				" o complemento se tratar de processo. "}
		
PutHelp("PFKG_NUMPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o tipo de serviço prestado."}
				    
aPHelpEng := {"Enter type of service provided."}
		
aPHelpSpa := {"Informe el tipo de servicio prestado."}
	
PutHelp("PE1_TPESOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Código que identifica a filial da",;
				" empresa usuária do sistema."}
aPHelpEng := {"Código que identifica a filial da",;
				" empresa usuária do sistema."}
aPHelpSpa := {"Código que identifica a filial da",;
				" empresa usuária do sistema."}
	
PutHelp("PFKG_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Item do registro de complemento do",;
				" impostos X título."}
aPHelpEng := {"Item do registro de complemento do",;
				" impostos X título."}
aPHelpSpa := {"Item do registro de complemento do",;
				" impostos X título."}
	
PutHelp("PFKG_ITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Identificação do documento origem",;
				" do movimento."}
aPHelpEng := {"Identificação do documento origem",;
				" do movimento."}
aPHelpSpa := {"Identificação do documento origem",;
				" do movimento."}
	
PutHelp("PFKG_IDDOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
				
aPHelpPor := {"Selecione o tipo de imposto ao qual será ",;
					" aplicado a regra."}
aPHelpEng := {"Selecione o tipo de imposto ao qual será ",;
					" aplicado a regra."}
aPHelpSpa := {"Selecione o tipo de imposto ao qual será ",;
					" aplicado a regra."}
				
	
PutHelp("PFKG_TPIMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 



aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione 1-Dedução: para deduzir o valor ",;
				"da base ou do valor do imposto calculado; ",;
				"2-Adição: para somar ao valor da base ou ",;
				"do valor do imposto calculado."}
aPHelpEng := {"Selecione 1-Dedução: para deduzir o valor ",;
				"da base ou do valor do imposto calculado; ",;
				"2-Adição: para somar ao valor da base ou ",;
				"do valor do imposto calculado."}

aPHelpSpa := {"Selecione 1-Dedução: para deduzir o valor ",;
				"da base ou do valor do imposto calculado; ",;
				"2-Adição: para somar ao valor da base ou ",;
				"do valor do imposto calculado."}
	
PutHelp("PFKG_DEDACR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione 1-Base: se a ação para deduzir",;
				"/adicionar deverá ser aplicada na base ",;
				"do imposto ou 2-Valor: se a ação se ",;
				"aplica ao valor do imposto calculado."}

aPHelpEng := {"Selecione 1-Base: se a ação para deduzir",;
				"/adicionar deverá ser aplicada na base ",;
				"do imposto ou 2-Valor: se a ação se ",;
				"aplica ao valor do imposto calculado."}

aPHelpSpa := {"Selecione 1-Base: se a ação para deduzir",;
				"/adicionar deverá ser aplicada na base ",;
				"do imposto ou 2-Valor: se a ação se ",;
				"aplica ao valor do imposto calculado."}
	
PutHelp("PFKG_APLICA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione o tipo de ação ao ",;
				"qual se refere a regra de complemento."}

aPHelpEng := {"Selecione o tipo de ação ao ",;
				"qual se refere a regra de complemento."}

aPHelpSpa := {"Selecione o tipo de ação ao ",;
				"qual se refere a regra de complemento."}
	
PutHelp("PFKG_TPATRB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Campo usado para armazenar a descrição",;
				" do complemento do imposto do título."}
aPHelpEng := {"Campo usado para armazenar a descrição",;
				" do complemento do imposto do título."}
aPHelpSpa := {"Campo usado para armazenar a descrição",;
				" do complemento do imposto do título."}
	
PutHelp("PFKG_DESATR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Armazena o tipo do processo judicial",;
				" ou administrativo relacionado a ",;
				"retenção do título."}
aPHelpEng := {"Armazena o tipo do processo judicial",;
				" ou administrativo relacionado a ",;
				"retenção do título."}
aPHelpSpa := {"Armazena o tipo do processo judicial",;
				" ou administrativo relacionado a ",;
				"retenção do título."}
	
PutHelp("PFKG_TPPROC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"chave do título de inss gerado na",;
					"apuração de processo judicial "}
				     	
aPHelpEng := {"Title of the inss generated in the",;
					"Related searches"}
				     	
aPHelpSpa := {"Clave del título de inss generado en",;
					"Procedimiento judicial "}
				     	
PutHelp("PFKG_TITINS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := {"Status da apuração do ",;
				"complemento INSS 1= Pendente",;
				"2= Não Apura, 3=Apurado"}
				     	
aPHelpEng := {"Social Security Tax ",;
				"complement status 1 = Pending",;
				"2 = Skip calc., 3 = Calculated"}
				     	
aPHelpSpa := {"Estado de cálculo del",;
				"Imp. de Seg. Social 1 = Pendiente",;
				"2 =  No Apura, 3 =Apurado"}
				     	
PutHelp("PFKG_APURIN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

//campos novos da tabela FKH

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Código que identifica a filial da ",;
				"empresa usuária do sistema.   "}
aPHelpEng := {"Código que identifica a filial da ",;
				"empresa usuária do sistema.   "}
aPHelpSpa := {"Código que identifica a filial da ",;
				"empresa usuária do sistema.   "}
	
PutHelp("PFKH_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Armazena o código do identificaçao do ",;
				"layout no TAF."}
aPHelpEng := {"Armazena o código do identificaçao do ",;
				"layout no TAF."}
aPHelpSpa := {"Armazena o código do identificaçao do ",;
				"layout no TAF."}
	
PutHelp("PFKH_LAYOUT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Código identificador do registro.    "}
aPHelpEng := {"Código identificador do registro.    "}
aPHelpSpa := {"Código identificador do registro.    "}
	
PutHelp("PFKH_ID",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Sequenciamento da tentativa de exclusão ",;
				"do registro no TAF."}
aPHelpEng := {"Sequenciamento da tentativa de exclusão ",;
				"do registro no TAF."}
aPHelpSpa := {"Sequenciamento da tentativa de exclusão ",;
				"do registro no TAF."}
	
PutHelp("PFKH_REVISA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Mensagem no TAF. "}
aPHelpEng := {"Mensagem no TAF. "}
aPHelpSpa := {"Mensagem no TAF. "}
	
PutHelp("PFKH_MSGTAF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//campos novos da tabela FK7

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Filial do Sistema.        "}
aPHelpEng := {"Filial do Sistema.        "}
aPHelpSpa := {"Filial do Sistema.        "}
	
PutHelp("PFK7_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Identificação do documento origem do ",; 
				"movimento."}
aPHelpEng := {"Identificação do documento origem do ",; 
				"movimento."}
aPHelpSpa := {"Identificação do documento origem do ",; 
				"movimento."}
	
PutHelp("PFK7_IDDOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Tabela Origem do Documento.         "}
aPHelpEng := {"Tabela Origem do Documento.         "}
aPHelpSpa := {"Tabela Origem do Documento.         "}
	
PutHelp("PFK7_ALIAS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Chave do documento origem.   "}
aPHelpEng := {"Chave do documento origem.   "}
aPHelpSpa := {"Chave do documento origem.   "}
	
PutHelp("PFK7_CHAVE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 


aPHelpPor := {"Resultado da açao:",;
				"1- Aguardando julgamento",;
				"2 - Causa Ganha",;
				"3 - Causa Perdida "}
				     	
aPHelpEng := {"Result of the action:",;
				"1- Waiting for judgment",;
				"2 - Cause Wins",;
				"3 - Lost cause "}
				     	
aPHelpSpa := {"Resultado de la acción:",;
				"1- Esperar juicio",;
				"2 - Causa Ganada",;
				"3 - Causa Perdida "}
				     	
PutHelp("PCCF_RESACA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

//Perguntes FINTAF

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Seleciona a data de emissão a ser",;       
				"considerada para os títulos a receber",;   
				"para envia ao TAF: 1-Emissão Digita.",;
				" (E1_EMIS1),2-Emissão Real (E1_EMISSAO)"}

aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF01.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Data de emissão inicial para seleção",;    
				"dos titulos a receber."    }

aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF02.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Data de emissão final para seleção dos",;  
				"titulos a receber.  "    }

aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF03.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Seleciona o titpo de pessoa para ",;        
				"títulos a receber: 1-Física, 2-Jurídica",;     
				"3-Estrangeira ou 4-Todas."        }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF04.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o cliente inicial do título a",;   
				" receber."   }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF05.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o cliente final do título a",;   
				" receber."   }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF06.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o prefixo inicial do título a",;   
				" receber."    }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF07.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o prefixo final do título a",;   
				" receber."    }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF08.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o numero inicial do título a",;   
				" receber."    }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF09.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o numero final do título a",;   
				" receber."    }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF10.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Seleciona a data de emissão a ser",;       
				"considerada para os títulos a pagar",;     
				"para enviar ao TAF:1-Emissão Digita.",;
				" (E2_EMIS1),2-Emissão Real(E2_EMISSAO)" }     
    
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF11.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Data de emissão inicial para seleção",;    
				"dos titulos a pagar."    }

aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF12.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Data de emissão final para seleção dos",;  
				"titulos a pagar.  "    }

aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF13.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione qual o campo a ser ",;            
				"considerado para o filtro de data de ",;     
				"pagamento:1-Data Venct Real(E2_VENCREA),",;
				" 2-Data Vencimento (E2_VENCTO), ",;
				" 3-Data baixa (E2_BAIXA)" }     
    
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF14.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe a data dos pagamentos ocorridos",; 
				" até a  data informada."        }     
    
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF15.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Seleciona o titpo de pessoa para ",;        
				"títulos a pagar: 1-Física, 2-Jurídica,",;     
				"3-Estrangeira ou 4-Todas."        }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF16.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o fornecedor inicial do título a",;   
				" pagar."   }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF17.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o fornecedor final do título a",;   
				" pagar."   }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF18.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o prefixo inicial do título a",;   
				" pagar."    }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF19.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o prefixo final do título a",;   
				" pagar."    }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF20.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o numero inicial do título a",;   
				" pagar."    }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF21.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o numero final do título a",;   
				" pagar."    }
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF22.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione se deseja realizar a ",;          
				"integração com o TAF via 1- Arquivo TXT",; 
				" ou 2-Banco a banco. "}
				
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF23.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o diretório do arquivo onde",;     
				"será gerado, caso a oção de saída",;         
				"selecionada seja arquivo texto."      }
				
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF24.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Informe o nome do arquivo onde",;     
				"será gerado, caso a oção de saída",;         
				"selecionada seja arquivo texto."      }
				
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF25.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione se deseja exportar para o",;     
				"TAF,os títulos a receber conforme ",;
   				"filtro selecionado."                }
				
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF26.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione se deseja exportar para o",;     
				"TAF,os títulos a pagar conforme ",;
   				"filtro selecionado."                }
				
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF27.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := aPHelpEng := aPHelpSpa := {}
aPHelpPor := {"Selecione se deseja exportar para o",;     
				" TAF,os pagamentos dos títulos a pagar",;   
   				" conforme filtro selecionado."          }
				
aPHelpEng := aPHelpSpa := aPHelpPor	     
PutHelp("P.FINTAF28.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

Return
			 
/*/{Protheus.doc}FinTamSXG
Função para pegar o tamanho do campo no grupo de campos
@param [cGrupo], caracter, código do grupo de campos
@param [nTamPad], numérico, tamanho do campo     
@return nil 

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function FinTamSXG( cGrupo, nTamPad )
Local aRet

DbSelectArea( "SXG" )
SXG->( DbSetOrder( 1 ) )
If SXG->( DbSeek( cGrupo ) )
	nTamPad	:= SXG->XG_SIZE
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
Else
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
EndIf

Return aRet


/*/{Protheus.doc}FinAtuSX7
Função para a criação da SX7     
@return aSX7, array, array com os registros da SX7 

@author Karen Honda 
@since  26/07/2016
		 
/*/

Static Function FinAtuSX7()

Local aSX7			:= {} 

aAdd(aSX7, {'FKE_APLICA', '001', 'Space(6)','FKE_TPATRB','P','N','',0,'','S',''} )
aAdd(aSX7, {'FKE_TPIMP ', '001', 'Space(6)','FKE_TPATRB','P','N','',0,'','S',''} )
aAdd(aSX7, {'FKE_TPATRB', '001', 'Posicione("SX5",1,xFilial("SX5")+"0D"+M->FKE_TPATRB,"X5Descri()")','FKE_DESATR','P','N','',0,'','S',''} )

Return aSX7			 

/*/{Protheus.doc}FinAtuSX9
Função para a criação da SX9     
@return aSX9, array, array com os registros da SX9 

@author Karen Honda 
@since  26/07/2016
		 
/*/

Static Function FinAtuSX9()

Local aSX9			:= {} 
Local  nIdentSYD	:= 1

nIdentSYD	:= 1
DbSelectArea ("SX9")
SX9->(DbSetOrder (1))
SX9->(DbSeek("SX5"))
While !SX9->(EOF()) .And. SX9->X9_DOM == "SX5"
	nIdentSYD := nIdentSYD + 1
	SX9->(DbSkip())
End
		
aAdd(aSx9,{"SX5",STRZero(nIdentSYD,3),"SE1","X5_TABELA+X5_CHAVE","'DZ'+E1_TPESOC",'S',"1",'N','','S','N','2','2'})
nIdentSYD := nIdentSYD + 1    
aAdd(aSx9,{"SX5",STRZero(nIdentSYD,3),"SE2","X5_TABELA+X5_CHAVE","'DZ'+E2_TPESOC",'S',"1",'N','','S','N','2','2'})   
nIdentSYD := nIdentSYD + 1
aAdd(aSx9,{"SX5",STRZero(nIdentSYD,3),"FKG","X5_TABELA+X5_CHAVE","'0C'+FKG_TPIMP",'S',"1",'N','','S','N','2','2'})

nIdentSYD	:= 1
SX9->(DbSeek("FKE"))
While !SX9->(EOF()) .And. SX9->X9_DOM == "FKE"
	nIdentSYD := nIdentSYD + 1
	SX9->(DbSkip())
End
		
aAdd(aSx9,{"FKE",STRZero(nIdentSYD,3),"FKG","FKE_IDFKE","FKG_IDFKE",'S',"1",'N','','S','N','2','2'})

nIdentSYD	:= 1
SX9->(DbSeek("CCF"))
While !SX9->(EOF()) .And. SX9->X9_DOM == "CCF"
	nIdentSYD := nIdentSYD + 1
	SX9->(DbSkip())
End
aAdd(aSx9,{"CCF",STRZero(nIdentSYD,3),"FKG","CCF_NUMERO","FKG_NUMPRO",'S',"1",'N','','S','N','2','2'})

Return aSX9	

/*/{Protheus.doc}FinAtuSX9
Função para a criação da SX9     
@return aSX9, array, array com os registros da SX9 

@author Karen Honda 
@since  26/07/2016
		 
/*/
Static Function FinAtuSXD()
DBSelectArea("SXD")
DbSetOrder(1)
If SXD->(DBSeek("FINA989") )
	Reclock("SXD", .F.)
Else
	Reclock("SXD", .T.)
EndIf	

SXD->XD_TIPO 		:= "P"
SXD->XD_FUNCAO 	:= "FINA989"
SXD->XD_PERGUNT 	:= "FINTAF"
SXD->XD_PROPRI 	:= "S"
SXD->XD_TITBRZ 	:= "JOB para exportacao de titulos financeiro ao TAF"  

SXD->(MsUnlock())

Return		 

#Include 'Protheus.ch'
#DEFINE _CRLF	Chr(13) + Chr(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDSOCIAL		º Autor ³ Microsiga          º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização.    	  ³±±
±±º          ³ Cria Tabelas, Indices e Campos responsáveis pelo funcionamento º±±
±±º          ³ do projeto E-Social Fase I										     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL													           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Main Function UpdSocial()

Local aEmpresas  := {}
Local aListUpd   := {}
Local aTitulos   := {' ', 'Id.', 'Update', 'Status', 'Boletim Técnico'}

Local cLog		 := ''
Local cTxtIntro  := ''

Local lMarcaItem := .T.

Local nListUpd	 := 0

Local oDlgUpd
Local oListUpd
Local oNo        := LoadBitMap(GetResources(),"LBNO")
Local oOk        := LoadBitMap(GetResources(),"LBOK")

Private aDados   := {}        

// Ignora os registros deletados no sigamat.emp
SET DELETED ON

cTxtIntro := "<table width='100%' border=0.5>"
cTxtIntro += "<tr>"
cTxtIntro += "<td colspan='2'><font face='Tahoma' size='+1'>Este programa tem por objetivo compatibilizar o ambiente do cliente "
cTxtIntro += "conforme as atualizacoes selecionadas na lista abaixo:</font></td>"
cTxtIntro += "<td></td>"
cTxtIntro += "</tr>
cTxtIntro += "<tr>"
cTxtIntro += "<td colspan='2'><font face='Tahoma' color='#FF0000' size='+1'>Estas atualizacoes somente poderao ser realizadas em modo <b>exclusivo!</b><br>"
cTxtIntro += "Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas na atualização."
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
		TITLE 'Update Compatibilizador - Projeto E-Social Compras/Faturamento/Financeiro - Protheus 11' ;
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
	
	
		TButton():New( 210,005, 'Marca/Desmarca Pendentes', oDlgUpd,;
						{|| Aeval(aListUpd,{|aElem| aElem[1] := If(aElem[4] == 'Pendente', lMarcaItem, .F.)}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() },; 
						075,015,,,,.T.,,,,,,)
	
		TButton():New( 210,140, 'Marca/Desmarca Todos', oDlgUpd,;
						{|| Aeval(aListUpd,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() },; 
						075,015,,,,.T.,,,,,,)
	
	
		TButton():New( 210,270, 'Selecionar Empresas', oDlgUpd,;
						{|| aEmpresas := ESocSelectSM0(@aEmpresas) },; 
						075,015,,,,.T.,,,,,,)
	
	
		TButton():New( 230,005, 'Processar...', oDlgUpd,;
						{|| RpcClearEnv(), MsgRun('Aguarde o termino do Processamento',,{||ESocProcUpd( aListUpd, aEmpresas )}), oDlgUpd:End()},; 
						075,015,,,,.T.,,,,,,)
	
		TButton():New( 230,140, 'Cancelar', oDlgUpd,;
						{|| RpcClearEnv(), oDlgUpd:End()},; 
						075,015,,,,.T.,,,,,,)	
		
		ACTIVATE MSDIALOG oDlgUpd CENTERED
	
EndIf
Return cLog


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCPROCUPD	º Autor ³ Microsiga          º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Processa a atualização do ambiente atraves do Update	    	  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ESocProcUpd( aListUpd, aEmpresas )
Local nAux       := 0
Local nEmpresa   := 0

Local aEstrutSIX := {}
Local aEstrutSX2 := {}
Local aEstrutSX3 := {}
Local aEstrutSXB := {}
Local aEstrutSX9 := {}
Local aEstrutSX7 := {}
Local aEstrutSX5 := {}


Local aSX2       := {}
Local aSIX       := {}
Local aSX3       := {}  
Local aSXB       := {}
Local aSX9       := {}
Local aSX7       := {}
Local aSX5       := {}
Local aAtualiza  := {{},{},{},{},{},{},{},{},{}}
Local aArqUpd    := {} 

Local cLog		 := ''

Local lDelInd    := .F.

Local i          := 0
Local j          := 0
Local aOrdem	:= {}

Local lSX5	 := .F.


Private aTarefas   := {}
Private aResumo    := {}

aEstrutSX2 := {	"X2_CHAVE"	, "X2_PATH"		, "X2_ARQUIVO"	, "X2_NOME"		, "X2_NOMESPA"	, "X2_NOMEENG"	,"X2_DELET"		,;
				"X2_MODO"		, "X2_MODOUN" , "X2_MODOEMP" , "X2_TTS"	, "X2_ROTINA"	, "X2_PYME"		,  "X2_UNICO"	}

aEstrutSIX := {	"INDICE"	, "ORDEM"		, "CHAVE"		, "DESCRICAO"	, "DESCSPA"		, "DESCENG"		, "PROPRI"		, "F3"			,;
				"NICKNAME", "SHOWPESQ"}

aEstrutSX3 := {	"X3_ARQUIVO", "X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"		, "X3_TAMANHO"	, "X3_DECIMAL"	, "X3_TITULO"	, "X3_TITSPA"	,;
		  		"X3_TITENG" , "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	, "X3_PICTURE"	, "X3_VALID"	, "X3_USADO"	, "X3_RELACAO"	,;
				"X3_F3"		, "X3_NIVEL"	, "X3_RESERV"	, "X3_CHECK"	, "X3_TRIGGER"	, "X3_PROPRI"	, "X3_BROWSE"	, "X3_VISUAL"	,;
				"X3_CONTEXT", "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"		, "X3_CBOXSPA"	, "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"		,;
				"X3_INIBRW"	, "X3_GRPSXG"	, "X3_FOLDER"	, "X3_PYME"		, "X3_ORTOGRA"	, "X3_IDXFLD"}

aEstrutSXB := { "XB_ALIAS"	, "XB_TIPO"		, "XB_SEQ"		, "XB_COLUNA"	, "XB_DESCRI"	, "XB_DESCSPA"	, "XB_DESCENG"	, "XB_CONTEM"	,;
				"XB_WCONTEM" }

aEstrutSX9 :={"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR"}


aEstrutSX7 := {	"X7_CAMPO"	, "X7_SEQUENC"	, "X7_REGRA"	, "X7_CDOMIN"	, "X7_TIPO"		, "X7_SEEK"		, "X7_ALIAS"	, "X7_ORDEM"	,;
				"X7_CHAVE"	, "X7_PROPRI"	, "X7_CONDIC" }

aEstrutSX5:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}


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
			aSX2       := {}
			aSIX       := {}
			aSX3       := {}
			aSXB       := {}
			aSX9       := {}
			aSX7       := {}       
			aSX5       := {}
			aAtualiza  := {{},{},{},{},{},{},{},{},{},{}}
			aOrdem     := {}
			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³INICIO DAS ATUALIZACOES³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nAux := 1 To Len(aListUpd)
				If aListUpd[nAux,1]
			
					//-- Obtem a lista de tarefas conforme updates selecionados na lista
					aTarefas := ESocTarSel(aListUpd[nAux,2], @aOrdem)
			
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
						AAdd( aAtualiza[7], aSX5[i] )
					EndIf
				EndIf
			Next i
			
			RpcClearEnv()			
			AAdd(aResumo, {aEmpresas[nEmpresa,2] + ' - ' + aEmpresas[nEmpresa,3] + ': ' + aEmpresas[nEmpresa,4], aAtualiza} )

		EndIf
	EndIf
Next


cLog := ESocViewLog( aResumo )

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

Static Function GetListUpd()
Local aList     := {}
Local nX      := 0
Local aRet		:= {}                              

aRet:= ESocDescUPD()

For nX := 1 To Len(aRet)

	AAdd( aList, {	.F.,;
					aRet[nX][2],;
					aRet[nX][3],;
					IF(aRet[nX][4], 'Executado', 'Pendente'),;
					aRet[nX][5] } )
Next
Return(aList)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCTARSEL		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a lista de tarefas conforme updates selecionados 		 ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ESocTarSel(cUpdate, aOrdem)
Local aRet      := {{},{},{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SXB                                    ³
//³ aRet[05] - Array com os dados SX9                                    ³
//³ aRet[06] - Array com os dados SX7                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := ESocAtuSX2(cUpdate)
aRet[2] := ESocAtuSIX(cUpdate)
aRet[3] := ESocAtuSX3(cUpdate,@aOrdem)
aRet[4] := EsocAtuSXB(cUpdate)
aRet[5] := EsocAtuSX9(cUpdate)
aRet[6] := EsocAtuSX7(cUpdate)
aRet[7] := EsocAtuSX5(cUpdate)

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCATUSX2		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna dados para atualizacao do SX2 conforme UPD selecionado.³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ESocAtuSX2(cUpdate)
Local aSX2      := {}
Local cPath     := ""
Local cNome     := ""

Do Case
	
	Case "ESOCIALCOM" $ cUpdate
		
		cNome:= SubStr(Posicione('SX2',1,'SA2','X2_ARQUIVO'),4,5)
		cPath:= Posicione('SX2',1,'SA2','X2_PATH')
		
		AAdd(aSX2,{	"SON",; 							//Chave
						cPath,;							//Path
						"SON"+cNome,;						//Nome do Arquivo
						"Cadastro Nacional de Obras",;	//Nome Port
						"Registro Nacional de Obras",;	//Nome Esp
						"National Register of Works",;	//Nome Ing
						0,;									//Delete
						"C",;								//Modo 	- (C)Compartilhado ou (E)Exclusivo
						"E",;								//Modo Un.	- (C)Compartilhado ou (E)Exclusivo
						"E",;								//Modo Emp.- (C)Compartilhado ou (E)Exclusivo
						"",;								//TTS
						"",;								//Rotina
						"S",;								//Pyme	
						"ON_FILIAL+ON_CODIGO"})			//Unico					
EndCase				
		
Return(aSX2)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCATUSIX		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna dados para atualizacao do SIX conforme UPD selecionado.³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ESocAtuSIX(cUpdate)
Local aSIX := {}

Do Case
	Case "ESOCIALCOM" $ cUpdate
		aadd(aSIX,{	"SON",; 									//Indice
					"1",;                  							//Ordem
					"ON_FILIAL+ON_CODIGO",;						//Chave
					"Filial + Codigo",;				 			//Descricao Port.
					"Filial + Codigo",;							//Descricao Spa.
					"Branch + Code",;								//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
		
		aadd(aSIX,{	"SON",; 									//Indice
					"2",;                  							//Ordem
					"ON_FILIAL+ON_DESC",;						//Chave
					"Filial + Descricao",;			 			//Descricao Port.
					"Filial + Descripción",;						//Descricao Spa.
					"Branch + Description",;						//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
EndCase
					
Return(aSIX)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCATUSX3		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna dados para atualizacao do SX3 conforme UPD selecionado.³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ESocAtuSX3(cUpdate, aOrdem)

Local aEstrut		:= {}
Local aSX3      	:= {}
Local aPropCpos	:= {}
Local cOrdem		:= ""
Local nI			:= 0
Local nPosSXG   := 0
Local nPosTam   := 0

aEstrut := {	"X3_ARQUIVO","X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"     ,"X3_TAMANHO"   ,"X3_DECIMAL"	,;
             	"X3_TITULO" ,"X3_TITSPA"	, "X3_TITENG","X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,;
             	"X3_PICTURE","X3_VALID"	, "X3_USADO"	, "X3_RELACAO"	,"X3_F3"		,"X3_NIVEL"		,;
             	"X3_RESERV" ,"X3_CHECK"	, "X3_TRIGGER"	, "X3_PROPRI"	,"X3_BROWSE"	,"X3_VISUAL"	, ;
             	"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER"	, "X3_CBOX"     ,"X3_CBOXSPA"   ,"X3_CBOXENG"	,;
             	"X3_PICTVAR","X3_WHEN"	, "X3_INIBRW"	, "X3_GRPSXG"	,"X3_FOLDER"	,"X3_PYME"		}

Default aOrdem		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPropCpos	:= getPropSX3()

Do Case
	
	Case "ESOCIALCOM" $ cUpdate
		Aadd(aSX3,{	"SON",;				//Arquivo
					"01",;						//Ordem
					"ON_FILIAL",;				//Campo
					"C",;						//Tipo
					02,;						//Tamanho
					0,;					   		//Decimal
					'Filial',;					//Titulo
					"Sucursal",;				//Titulo SPA
					"Branch",;					//Titulo ENG
					"Filial do Sistema",;	//Descricao
					"Sucursal del Sistema",;	//Descricao SPA
					"Branch of System",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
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
					"033",;					//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Código que identifica a filial da ",;
						"empresa usuária do sistema."}
					  
		aPHelpEng := {"Code that identifies a company ",;
						"branch using the system."}
					  
		aPHelpSpa :={"Código que identifica la sucursal de  ",;
						"la empresa usuaria del sistema."}	 
						
		PutHelp("PON_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
		
		Aadd(aSX3,{	"SON",;				//Arquivo
					"02",;						//Ordem
					"ON_CODIGO  ",;			//Campo
					"C",;						//Tipo
					06,;						//Tamanho
					0,;					   		//Decimal
					'Codigo',;					//Titulo
					"Codigo",;					//Titulo SPA
					"Code",;					//Titulo ENG
					"Codigo do CNO",;			//Descricao
					"Codigo del CNO",;		//Descricao SPA
					"Code CNO",;				//Descricao ENG
					"",;						//Picture
					"ExistChav('SON')",;		//VALID
					aPropCpos[5][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[5][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"S",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"INCLUI",;					//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
		
		aPHelpPor := {"Código que identifica CNO."}
					  
		aPHelpEng := {"Code that identifies CNO."}
					  
		aPHelpSpa := {"Código que identifica CNO."}
						
		PutHelp("PON_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		Aadd(aSX3,{"SON",;				//Arquivo
					"03",;						//Ordem
					"ON_DESC",;				//Campo
					"C",;						//Tipo
					20,;						//Tamanho
					0,;					   		//Decimal
					'Descrição',;				//Titulo
					"Descripción",;			//Titulo SPA
					"Description",;			//Titulo ENG
					"Descrição do CNO",;		//Descricao
					"Descripcion del CNO",;	//Descricao SPA
					"CNO Description",;	//Descricao ENG
					"",;						//Picture
					"Texto()",;				//VALID
					aPropCpos[5][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[5][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"S",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Descrição do CNO."}
					  
		aPHelpEng := {"CNO Description"}
					  
		aPHelpSpa := {"Descripcion del CNO"}
						
		PutHelp("PON_DESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
					
		
		Aadd(aSX3,{	"SON",;				//Arquivo
					"04",;						//Ordem
					"ON_IDOBRA",;				//Campo
					"C",;						//Tipo
					01,;						//Tamanho
					0,;					   		//Decimal
					'Ind.Obra',;				//Titulo
					"Ind.Obra",;				//Titulo SPA
					"Ind. Work",;				//Titulo ENG
					"Identificacao da Obra",;	//Descricao
					"Identificacion de la obra",;	//Descricao SPA
					"Work identification",;	//Descricao ENG
					"",;						//Picture
					"Pertence('123')",;		//VALID
					aPropCpos[5][2][1],;		//USADO
					"'1'",;					//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[5][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"S",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Empreitada Total;2=Empreitada Parcial;3=Subempreitada",;		//CBOX
					"1=Ejecucion total;2=Ejecucion parcial;3=Subcontratada",;						//CBOX SPA
					"1=Full Contract;2=Partial Contract;3=Subcontract;",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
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
					
		
		Aadd(aSX3,{"SON",;					//Arquivo
					"05",;						//Ordem
					"ON_CNO",;					//Campo
					"C",;						//Tipo
					12,;						//Tamanho
					0,;					   		//Decimal
					'Numero do CNO',;			//Titulo
					"Numero del CNO",;		//Titulo SPA
					"CNO Number",;			//Titulo ENG
					"Numero do CNO",;			//Descricao
					"Numero del CNO",;		//Descricao SPA
					"CNO Number",;			//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[5][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[5][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"S",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Numero do CNO."}
					  
		aPHelpEng := {"CNO Number"}
					  
		aPHelpSpa := {"Numero del CNO"}
						
		PutHelp("PON_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)															

		
		Aadd(aSX3,{	"SON",;				//Arquivo
					"06",;						//Ordem
					"ON_TIPO",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					01,;						//Tamanho
					0,;					   		//Decimal
					"Tipo Prop",;				//Titulo
					"Tipo Prop",;						//Titulo SPA
					"Prod Type",;						//Titulo ENG
					"Tipo do Proprietário do CNO",;	//Descricao
					"Tipo de propietario del CNO",;	//Descricao SPA
					"CNO owner type",;				//Descricao ENG
					"",;						//Picture
					"Pertence('12')",;		//VALID
					aPropCpos[5][2][1],;		//USADO
					"'1'",;					//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[5][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"S",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Juridico;2=Fisico",;	//CBOX
					"1=Juridico;2=Fisico",;						//CBOX SPA
					"1=LEGAL;2=PHYSICAL",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Informe o proprietário do CNO."}
					  
		aPHelpEng := {"Enter CNO owner"}
					  
		aPHelpSpa := {"Informe el propietario del CNO"}
						
		PutHelp("PON_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	   	
	   	Aadd(aSX3,{"SON",;				//Arquivo
					"07",;						//Ordem
					"ON_CGC",;					//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					14,;						//Tamanho
					0,;					   		//Decimal
					"CNPJ/CPF Pro",;			//Titulo
					"RCPJ/RCPF Prop",;		//Titulo SPA
					"CNPJ/CPF  Own",;			//Titulo ENG
					"CNPJ/CPF Proprietario",;//Descricao
					"RCPJ/RCPF  Propietario",;//Descricao SPA
					"CNPJ/CPF  Owner",;		//Descricao ENG
					"@R 99.999.999/9999-99",;//Picture
					"Vazio() .Or. CGC(M->ON_CGC)",;	//VALID
					aPropCpos[5][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[5][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"S",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"PICPES(M->ON_TIPO)",;	//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Informe o CNPJ ou CPF do ",;
						"proprietário do CNO"}
					  
		aPHelpEng := {"Enter CNPJ or CPF from CNO owner "}
					  
		aPHelpSpa := {"Informe el RCPJ o RCPF del",;
						" propietario del CNO"}
						
		PutHelp("PON_CGC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
					
        
        If (SA2->(FieldPos('A2_INDRUR')) == 0)
			cOrdem:=RetornaOrdem("SA2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('A2_INDRUR')
	    EndIf
        Aadd(aSX3,{"SA2",;					//Arquivo
					cOrdem,;					//Ordem
					"A2_INDRUR",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					01,;						//Tamanho
					0,;					   		//Decimal
					"Ind.Prod.Rur",;			//Titulo
					"Ind.Prod.Rural",;		//Titulo SPA
					"RuralProd.Ind",;			//Titulo ENG
					"Indicador de produtor rural",;	//Descricao
					"Indicador de productor rural ",;	//Descricao SPA
					"Rural Production Indicator ",;		//Descricao ENG
					"",;						//Picture
					"Pertence('0123')",;		//VALID
					aPropCpos[4][2][1],;		//USADO
					"'0'",;					//RELACAO
					"",;	   				//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"0=Não é prod.rural;1=Seg.Espec.Geral PF;2=Seg.Espec.Ent.PAA PF;3=Ent.PAA PJ",;						//CBOX
					"0=No es productor rural;1=PF o asegurado especial en general;2=PF o asegurado especial por entidad del PAA;3=PJ por entidad del PAA",;						//CBOX SPA
					"0=Not a rural producer;1=Natural Person or Special insured in general;2=Natural Person or Special Insured per PAA Entity;3=Legal Entity per PAA Entity",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"4",;						//FOLDER
					"S"})						//PYME
		
		aPHelpPor := {"Informe indicador do produtor rural."}
					  
		aPHelpEng := {"Enter the rural producer indicator."}
					  
		aPHelpSpa := {"Informe el indicador del productor rural."}
						
		PutHelp("PA2_INDRUR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		
		
		If (SA5->(FieldPos('A5_CNO')) == 0)
			cOrdem:=RetornaOrdem("SA5",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('A5_CNO')
	    EndIf
		Aadd(aSX3,{"SA5",;				//Arquivo
					cOrdem,;					//Ordem
					"A5_CNO",;					//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					06,;						//Tamanho
					0,;					   		//Decimal
					"Cod CNO",;				//Titulo
					"Cod CNO",;						//Titulo SPA
					"CNO Code",;						//Titulo ENG
					"Codigo CNO",;			//Descricao
					"Codigo CNO",;						//Descricao SPA
					"CNO Code",;						//Descricao ENG
					"",;						//Picture
					"Vazio().Or.ExistCpo('SON')",;//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"SON",;					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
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
					"1",;						//FOLDER
					"S"})						//PYME
	
		aPHelpPor := {"Informe o código referente ao ",;
						"cadastro nacional de obra (CNO)"}
					  
		aPHelpEng := {"Enter code related to work",;
						" national register (CNO)"}
					  
		aPHelpSpa := {"Informe el codigo referente al",;
						" archivo nacional de obra (CNO)"}
						
		PutHelp("PA5_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
					
					
	   
		If (SB5->(FieldPos('B5_TPESOC')) == 0)
			cOrdem:=RetornaOrdem("SB5",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('B5_TPESOC')
	    EndIf
		Aadd(aSX3,{"SB5",;						//Arquivo
					cOrdem,;					//Ordem
					"B5_TPESOC",;				//Campo
					"C",;						//Tipo
					02,;						//Tamanho
					0,;					   		//Decimal
					"Tp serviço",;			//Titulo
					"Tp servicio",;			//Titulo SPA
					"Service type",;			//Titulo ENG
					"Classif. tipo serviço",;//Descricao
					"Clasif tipo servicio ",;//Descricao SPA
					"Type of service classif",;	//Descricao ENG
					"",;						//Picture
					"",;	//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"DZ",;	   		  			//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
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
					"S"})						//PYME
					
		aPHelpPor := {"Informe o tipo de serviço prestado."}
					  
		aPHelpEng := {"Enter type of service provided."}
					  
		aPHelpSpa := {"Informe el tipo de servicio prestado."}
						
		PutHelp("PB5_TPESOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
					
	
	
		If (SD1->(FieldPos('D1_CNO')) == 0)
			cOrdem:=RetornaOrdem("SD1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('D1_CNO')
	    EndIf
		Aadd(aSX3,{"SD1",;				//Arquivo
					cOrdem,;					//Ordem
					"D1_CNO",; 				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					06,;						//Tamanho
					0,;					   		//Decimal
					"Cod CNO",;				//Titulo
					"Cod CNO",;				//Titulo SPA
					"CNO Code ",;				//Titulo ENG
					"Codigo CNO",;			//Descricao
					"Codigo CNO",;			//Descricao SPA
					"CNO Code",;				//Descricao ENG
					"",;						//Picture
					"Vazio() .Or. ExistCpo('SON')",;	 //VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"SON",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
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
					"S"})						//PYME
					
		aPHelpPor := {"Informe o código referente ao ",;
						"cadastro nacional de obra (CNO)"}
					  
		aPHelpEng := {"Enter code related to work ",;
						"national register (CNO)"}
					  
		aPHelpSpa := {"Informe el codigo referente al ",;
						"archivo nacional de obra (CNO)"}
						
		PutHelp("PD1_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		// campos financeiro
	Case "ESOCIALFIN" $ cUpdate  
	
		If (SE1->(FieldPos('E1_TPESOC')) == 0)
			cOrdem:=RetornaOrdem("SE1",@aOrdem,cUpdate)
	    Else
	    	cOrdem:=GetOrdem('E1_TPESOC')
	    Endif
		AADD(aSX3,{"SE1",cOrdem,"E1_TPESOC","C" ,2,0 ,"Tp serviço", "Tp servicio","Service type",;
					"Classif tipo de serviço","Clasificacion tipo de servicio","Type of service classif","@!","",aPropCpos[4][2][1],"","DZ",1,;
				    aPropCpos[4][2][2],"" ,"" ,"" ,"N" ,"A" ,"R" ,"" ,"" ,;
					"","","","","" ,"" ,"" ,"","S"})
		
		aPHelpPor := {"Informe o tipo de serviço prestado."}
				    
		aPHelpEng := {"Enter type of service provided."}
		
		aPHelpSpa := {"Informe el tipo de servicio prestado."}
		
		PutHelp("PE1_TPESOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
		
		If (SE1->(FieldPos('E1_CNO')) == 0)
			cOrdem:=RetornaOrdem("SE1",@aOrdem, cUpdate)
	    Else
	    	cOrdem:=GetOrdem('E1_CNO')
	    Endif
		AADD(aSX3,{"SE1",cOrdem,"E1_CNO","C" ,6,0 ,"Cod CNO", "Cod CNO","Cod CNO",;
					"Codigo CNO ","Codigo CNO ","CNO Code","@!","Vazio() .Or. ExistCpo('SON')",aPropCpos[4][2][1],"","SON",1,;
				    aPropCpos[4][2][2],"" ,"" ,"" ,"N" ,"A" ,"R" ,"" ,"" ,;
					"","","","","" ,"" ,"" ,"","S"})
		
		aPHelpPor := {"Informe o código referente ao ",;
						"cadastro nacional de obra (CNO)"}
				    
		aPHelpEng := {"Enter code related to work national",;
						"register (CNO)"}
		
		aPHelpSpa := {"Informe el codigo referente al ",;
						"archivo nacional de obra (CNO)"}
						  
		PutHelp("PE1_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
		If (SE2->(FieldPos('E2_CNO')) == 0)
			cOrdem:=RetornaOrdem("SE2",@aOrdem, cUpdate)
	    Else
	    	cOrdem:=GetOrdem('E2_CNO')
	    Endif
		AADD(aSX3,{"SE2",cOrdem,"E2_CNO","C" ,6,0 ,"Cod CNO", "Cod CNO","Cod CNO",;
					"Codigo CNO ","Codigo CNO ","CNO Code","@!","Vazio() .Or. ExistCpo('SON')",aPropCpos[4][2][1],"","SON",1,;
				    aPropCpos[4][2][2],"" ,"" ,"" ,"N" ,"A" ,"R" ,"" ,"" ,;
					"","","","","" ,"" ,"" ,"","S"})
		
		aPHelpPor := {"Informe o código referente ao ",;
						"cadastro nacional de obra (CNO)"}
				    
		aPHelpEng := {"Enter code related to work national",;
						"register (CNO)"}
		
		aPHelpSpa := {"Informe el codigo referente al ",;
						"archivo nacional de obra (CNO)"}
						
						
		PutHelp("PE2_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
		If (SE2->(FieldPos('E2_TPESOC')) == 0)
			cOrdem:=RetornaOrdem("SE2",@aOrdem, cUpdate)
	    Else
	    	cOrdem:=GetOrdem('E2_TPESOC')
	    Endif	
		
		AADD(aSX3,{"SE2",cOrdem,"E2_TPESOC","C" ,2,0 ,"Tp serviço", "Tp servicio","Service type",;
					"Classif tipo de serviço","Clasif tipo de servicio ","Type of service classif","@!","",aPropCpos[4][2][1],"","DZ",1,;
				    aPropCpos[4][2][2],"" ,"" ,"" ,"N" ,"A" ,"R" ,"" ,"" ,;
					"","","","","" ,"" ,"" ,"","S"})
					
		aPHelpPor := {"Informe o tipo de serviço prestado."}
				    
		aPHelpEng := {"Enter type of service provided."}
		
		aPHelpSpa := {"Informe el tipo de servicio prestado."}
		
		PutHelp("PE2_TPESOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
		
		If (SED->(FieldPos('ED_TPAPOS')) == 0)
			cOrdem:=RetornaOrdem("SED",@aOrdem, cUpdate)
	    Else
	    	cOrdem:=GetOrdem('ED_TPAPOS')
	    Endif
		
		AADD(aSX3,{"SED",cOrdem,"ED_TPAPOS","C" ,1,0 ,"Tp Aposentad", "Tp Jubilacion","Retirement Tp",;
					"Tipo de Aposentadoria","Tipo de jubilacion","Retirement Type","@!","Pertence('1234')",aPropCpos[4][2][1],"'1'","",1,;
				    aPropCpos[4][2][2],"" ,"" ,"" ,"N" ,"A" ,"R" ,"" ,"" ,;
					"1=Normal;2=15 anos; 3=20 anos ;4=25 anos","1=Normal;2=15 anos; 3=20 anos ;4=25 anos","1=Normal;2=15 Years; 3=20 Years ;4=25 Years","","" ,"" ,"" ,"","S"})
		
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
				     	
		PutHelp("ED_TPAPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
	
	// campos faturamento
	Case "ESOCIALFAT" $ cUpdate 
		
		If (SC5->(FieldPos('C5_CNO')) == 0)
			cOrdem:=RetornaOrdem("SC5",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('C5_CNO')
	    EndIf
		Aadd(aSX3,{"SC5",;						//Arquivo
					cOrdem,;					//Ordem
					"C5_CNO",; 					//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					06,;						//Tamanho
					0,;					   		//Decimal
					"Cod CNO",;					//Titulo
					"Cod CNO",;					//Titulo SPA
					"CNO Code ",;				//Titulo ENG
					"Codigo CNO",;				//Descricao
					"Codigo CNO",;				//Descricao SPA
					"CNO Code",;				//Descricao ENG
					"",;						//Picture
					"Vazio() .Or. ExistCpo('SON')",;	 //VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"SON",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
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
					"S"})						//PYME
					
		aPHelpPor := {"Informe o código referente ao ",;
						"cadastro nacional de obra (CNO)"}
					  
		aPHelpEng := {"Enter code related to work ",;
						"national register (CNO)"}
					  
		aPHelpSpa := {"Informe el codigo referente al ",;
						"archivo nacional de obra (CNO)"}
						
		PutHelp("PC5_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		If (SF2->(FieldPos('F2_CNO')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_CNO')
	    EndIf
		Aadd(aSX3,{"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_CNO",; 					//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					06,;						//Tamanho
					0,;					   		//Decimal
					"Cod CNO",;					//Titulo
					"Cod CNO",;					//Titulo SPA
					"CNO Code ",;				//Titulo ENG
					"Codigo CNO",;				//Descricao
					"Codigo CNO",;				//Descricao SPA
					"CNO Code",;				//Descricao ENG
					"",;						//Picture
					"Vazio() .Or. ExistCpo('SON')",;	 //VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"SON",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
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
					"S"})						//PYME
					
		aPHelpPor := {"Informe o código referente ao ",;
						"cadastro nacional de obra (CNO)"}
					  
		aPHelpEng := {"Enter code related to work ",;
						"national register (CNO)"}
					  
		aPHelpSpa := {"Informe el codigo referente al ",;
						"archivo nacional de obra (CNO)"}
						
		PutHelp("PF2_CNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndCase

For nI := 1 To Len( aSX3 )

	nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
	nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )
	
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
			EndIf
		EndIf
	EndIf
Next nI			

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCATUSXB		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna dados para atualizacao do SXB conforme UPD selecionado.³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ESocAtuSXB(cUpdate)

Local aSXB := {}

Do Case
	Case "ESOCIALCOM" $ cUpdate 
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
	
EndCase
	
Return(aSXB)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCDESCUPD		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a descrição dos updates 								   	  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ESocDescUPD()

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


//UPDATE ESOCIALCOM
AAdd( aRet, {"1",'ESOCIALCOM', 'Implementação do ambiente E-Social Compras'    ,SD1->(FieldPos('D1_CNO')) > 0 , 'Preparação do ambiente E-Social módulo de Compras'})

//UPDATE ESOCIALFAT
AAdd( aRet, {"2",'ESOCIALFAT', 'Implementação do ambiente E-Social Faturamento',SF2->(FieldPos('F2_CNO')) > 0, 'Preparação do ambiente E-Social módulo de Faturamento'})

//UPDATE ESOCIALFIN
AAdd(aRet, {"3", 'ESOCIALFIN', 'Implementação do ambiente E-Social Financeiro' ,SE2->(FieldPos('E2_CNO')) > 0, 'Preparação do ambiente E-Social módulo de Financeiro'})


Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCSELECTSM0	º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização.     	  ³±±
±±º          ³ Cria Tabelas, Indices e Campos responsáveis pelo funcionamento º±±
±±º          ³ do projeto E-Social Fase I										    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ ESOCSELECTSM0											            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ESocSelectSM0(aEmpresas)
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCVIEWLOG  º Autor ³ Microsiga          º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização.     	  ³±±
±±º          ³ Cria Tabelas, Indices e Campos responsáveis pelo funcionamento º±±
±±º          ³ do projeto E-Social Fase I										    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ ESOCVIEWLOG												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ESocViewLog( aResumo )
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
	
		oPanel := tPanel():New(005,114,"",oDlg,,,,,CLR_WHITE,210, 202, .T.) 
		oPanel:Hide()
	
		oTree           := DbTree():New(005,005,220,110,oDlg,,,.T.)
		oTree:LShowHint := .F.
		oTree:oFont     := oFont
		oTree:bChange   := {|| ESocShowItem( oPanel, oTree, aResumo ) }
	
		DEFINE SBUTTON FROM 210,260 TYPE 13 ACTION (MsFreeObj(@oPanel, .T.), ESocGrvLog( aResumo )) ENABLE OF oDlg
		DEFINE SBUTTON FROM 210,295 TYPE 1 ACTION (MsFreeObj(@oPanel, .T.), oDlg:End()) ENABLE OF oDlg
	
		//-- Chama a rotina de construcao do Tree
		MsgRun('Aguarde, Montando o Tree com as atualizacoes...',,{|| ESocTreeLog(oTree, aResumo)} )
	
		ACTIVATE MSDIALOG oDlg CENTERED
	
	
	
	RpcClearEnv()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCTREELOG	º Autor ³ Microsiga          º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização.     	  ³±±
±±º          ³ Cria Tabelas, Indices e Campos responsáveis pelo funcionamento º±±
±±º          ³ do projeto E-Social Fase I										    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ ESOCTREELOG											               ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ESocTreeLog(oTree, aResumo)
Local j
Local cQuebra:= ''
Local nCount := 0
For nCount := 1 To Len( aResumo )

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
		
    oTree:EndTree()
Next nCount

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCSHOWITEM	º Autor ³ Microsiga          º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização.     	  ³±±
±±º          ³ Cria Tabelas, Indices e Campos responsáveis pelo funcionamento º±±
±±º          ³ do projeto E-Social Fase I										    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ ESOCSHOWITEM 													    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ESocShowItem( oPanel, oTree, aResumo )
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
		@ 070,008 Say &('aDados[' + cElem +',12]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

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

	EndIf

	oPanel:Refresh(.T.)
	oPanel:Show()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCGRVLOG	º Autor ³ Microsiga          º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização.     	  ³±±
±±º          ³ Cria Tabelas, Indices e Campos responsáveis pelo funcionamento º±±
±±º          ³ do projeto E-Social Fase I										    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL												               ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ESocGrvLog( aResumo )
Local cTexto := ''
Local i      := 0
Local j      := 0
Local cFile  := ''         
Local cMask  := "Arquivos Texto (*.TXT) |*.txt|"


cFile := cGetFile(cMask,"")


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
			cTexto += 'Campo   Sq    Regra            C.Dom.   Tp   Pos   Alias   Ord    Chave    Cond.' + _CRLF
			For j := 1 To Len( aResumo[i,2,6] )
				cTexto += PadR(aResumo[i,2,6,j,1],6) + Space(06) +;
							aResumo[i,2,6,j,2] + Space(02) +;
							aResumo[i,2,6,j,3] + Space(06) +;
							PadR(aResumo[i,2,6,j,4],2) + Space(02) +;
							PadR(aResumo[i,2,6,j,5],20) + Space(06) +;
							Left(aResumo[i,2,6,j,8],160) + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
	    EndIf     
	    
	    cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SX5: Tabelas Generica' + _CRLF
		If Len(aResumo[i,2,7]) > 0
			cTexto += 'Tabela    Chave   Descrição' + _CRLF
			For j := 1 To Len( aResumo[i,2,7] )
				cTexto += PadR(aResumo[i,2,7,j,1],7) + Space(06) +;
							aResumo[i,2,7,j,2] + Space(02) +;
							aResumo[i,2,7,j,3] + Space(06) +;
							PadR(aResumo[i,2,7,j,4],2) + Space(02) +;
							PadR(aResumo[i,2,7,j,5],20) + Space(06) +;
							Left(aResumo[i,2,7,j,8],160) + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
	    EndIf
		
	Next
	
	Q(cFile,cTexto)
	MsgInfo('Arquivo de LOG salvo com sucesso!')
		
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
	MsgAlert( "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" )
EndIf                                 
Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GETPROPSX3		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna um array com as propriedades de campos para o SX3		 ³±±
±±º			   ³(X3_USO e X3_RESERV)													 ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetPropSX3()
	
Local	aPropCpos	:= {}
Local	nIndexSX3	:= 0
Local	nRecnoSX3	:= 0
	
nIndexSX3	:= SX3->( indexOrd() )
nRecnoSX3	:= SX3->( recno() )
	
SX3->( dbSetOrder( 2 ) )
	
AAdd( aPropCpos, {'FILIAL'} )
AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )
AAdd( aPropCpos, {'VIRTUAL'} )
AAdd( aPropCpos, {'NORMAL'} )
AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})

//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
If SX3->( MsSeek( "A1_FILIAL" ) )
	AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
If SX3->( MsSeek( "F4_TEXTO" ) )
	AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
If SX3->( MsSeek( "D7_OBS" ) )
	AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
If SX3->( MsSeek( "B1_PICMRET" ) )
	AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
If SX3->( MsSeek( "A1_EST" ) )
	AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
	
SX3->( dbSetOrder( nIndexSX3 ) )
SX3->( dbGoTo( nRecnoSX3 ) )
	
Return aPropCpos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ RETORNAORDEM		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna ordem da tabela buscando uma sequencia livre			 ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
			nOrdem ++
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf

	If cUpdate $ "ESOCIALFIN" 
   		cProxOrdem := RetAsc(Str(nOrdem+1),2,.T.)
	Else
		cProxOrdem := Soma1(cOrdem) 
	Endif
	aadd(aOrdem,{cTabela,cProxOrdem})
EndIf

SX3->(RestArea(aAreaSX3))

Return cProxOrdem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GETORDEM		º Autor ³ Microsiga          º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna ordem da tabela buscando uma sequencia livre			 ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetOrdem(cCampo)

Local cOrdem := ""
Local aAreaSX3 := SX3->(GetArea())
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	If MsSeek(cCampo)
		cOrdem := SX3->X3_ORDEM		
	EndIf

	SX3->(RestArea(aAreaSX3))

Return cOrdem
                             


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCATUSXB		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna dados para atualizacao do SXB conforme UPD selecionado.³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EsocAtuSX9(cUpdate)

Local aSX9			:= {} 
Local  nIdentSYD	:= 1

Do Case
	//Financeiro
	Case "ESOCIALFIN" $ cUpdate   
		nIdentSYD	:= 1
		DbSelectArea ("SX9")
		SX9->(DbSetOrder (1))
		SX9->(DbSeek("SX5"))
		While !SX9->(EOF()) .And. SX9->X9_DOM == "SX5"
			nIdentSYD := nIdentSYD + 1
			SX9->(DbSkip())
		End
		
		aAdd(aSx9,{"SX5",STRZero(nIdentSYD,3),"SE1","X5_TABELA+X5_CHAVE","'DZ'+E1_TPESOC","S","1","N",'','S','N','2','2'})
		nIdentSYD := nIdentSYD + 1    
		aAdd(aSx9,{"SX5",STRZero(nIdentSYD,3),"SE2","X5_TABELA+X5_CHAVE","'DZ'+E2_TPESOC","S","1","N",'','S','N','2','2'})   
		
		nIdentSYD	:= 1
		DbSelectArea ("SX9")
		SX9->(DbSetOrder (1))
		SX9->(DbSeek("SON"))
		While !SX9->(EOF()) .And. SX9->X9_DOM == "SON"
			nIdentSYD := nIdentSYD + 1
			SX9->(DbSkip())
		End
	
		aAdd(aSx9,{"SON",STRZero(nIdentSYD,3),"SE1","ON_CODIGO","E1_CNO","S","1","N",'','S','N','2','2'})
		nIdentSYD := nIdentSYD + 1  
		aAdd(aSx9,{"SON",STRZero(nIdentSYD,3),"SE2","ON_CODIGO","E2_CNO","S","1","N",'','S','N','2','2'})
	//Compras	
	Case "ESOCIALCOM" $ cUpdate
		nIdentSYD	:= 1
		DbSelectArea ("SX9")
		SX9->(DbSetOrder (1))
		SX9->(DbSeek("SX5"))
		While !SX9->(EOF()) .And. SX9->X9_DOM == "SX5"
			nIdentSYD := nIdentSYD + 1
			SX9->(DbSkip())
		End
	
		aAdd(aSx9,{"SX5",STRZero(nIdentSYD,3),"SB5","X5_TABELA+X5_CHAVE","'DZ'+B5_TPESOC","S","1","N",'','S','N','2','2'})
	
		nIdentSYD	:= 1
		DbSelectArea ("SX9")
		SX9->(DbSetOrder (1))
		SX9->(DbSeek("SON"))
		While !SX9->(EOF()) .And. SX9->X9_DOM == "SON"
			nIdentSYD := nIdentSYD + 1
			SX9->(DbSkip())
		End
	
		aAdd(aSx9,{"SON",STRZero(nIdentSYD,3),"SA5","ON_CODIGO","A5_CNO","S","1","N",'','S','N','2','2'})
		nIdentSYD := nIdentSYD + 1  
		aAdd(aSx9,{"SON",STRZero(nIdentSYD,3),"SD1","ON_CODIGO","D1_CNO","S","1","N",'','S','N','2','2'})
		//Faturamento
	Case "ESOCIALFAT" $ cUpdate   
	
		nIdentSYD	:= 1
		DbSelectArea ("SX9")
		SX9->(DbSetOrder (1))
		SX9->(DbSeek("SON"))
		While !SX9->(EOF()) .And. SX9->X9_DOM == "SON"
			nIdentSYD := nIdentSYD + 1
			SX9->(DbSkip())
		End
	
		aAdd(aSx9,{"SON",STRZero(nIdentSYD,3),"SC5","ON_CODIGO","C5_CNO","S","1","N",'','S','N','2','2'})
		nIdentSYD := nIdentSYD + 1  
		aAdd(aSx9,{"SON",STRZero(nIdentSYD,3),"SF2","ON_CODIGO","F2_CNO","S","1","N",'','S','N','2','2'})

	
EndCase
	
Return(aSX9)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ESOCATUSX7		º Autor ³ Microsiga       º Data ³  01/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna dados para atualizacao do SX7 conforme UPD selecionado.³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDSOCIAL 												            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EsocAtuSX7(cUpdate)

Local aSX7    := {}


Do Case
	Case "ESOCIALCOM" $ cUpdate 

		dbSelectArea("SX7")
		SX7->(DbSetOrder(1))
		If !SX7->(MsSeek("D1_COD    005"))
			aadd(aSX7,{	"D1_COD",; 	//Campo
						"005",;			//Sequencia
						"Mt060Cno(M->D1_COD,SA2->A2_COD,SA2->A2_LOJA)",;		//Regra
						"D1_CNO",;    //Campo Dominio
						"P",;              	//Tipo
						"N",;  				//Posiciona?
						"",;				//Alias
						0,;					//Ordem do Indice
						"",;				//Chave
						"S",;				//Proprietario
						""})				//Condicao
		Endif
		
EndCase


Return(aSX7)
                        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EsocAtuSX5 ³ Autor ³TOTVS  ³ Data ³31/10/13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao ESOCIAL                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EsocAtuSX5(cUpdate)

Local aSX5   := {}




Do Case
	Case "ESOCIALFIN" $ cUpdate 

		AADD(aSX5,{xFilial("SX5"),"00","DZ","TIPOS DE SERVIÇO"													,"tipo de servicio"													,"type of service"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","01","Limpeza, conservação ou zeladoria"  	 							,"Limpieza, conservacion o porteria"								,"Cleaning, Upkeeping or Janitorial"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","02","Vigilância ou segurança"											,"Vigilancia o seguridad"											,"Surveillance or safety"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","03","Construção civil"													,"Construccion civil"												,"Civil Construction"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","04","Serviços de natureza rural"										,"Servicios de modalidad rural"										,"Rural nature services"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","05","Digitação"															,"Digitacion"														,"Typing "			}) 
		AAdd(aSX5,{xFilial("SX5"),"DZ","06","Preparação de dados para processamento"							,"Preparacion de datos para procesamiento"							,"Preparing data for processing"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","07","Acabamento" 														,"Acabado"													   		,"Finishing"		})
		AAdd(aSX5,{xFilial("SX5"),"DZ","08","Embalagem"															,"Embalaje"															,"Packaging"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","09","Acondicionamento"													,"Acondicionamiento"												,"Packaging"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","10","Cobrança"															,"Cobranza"															,"Collection "})
		AAdd(aSX5,{xFilial("SX5"),"DZ","11","Coleta ou reciclagem de lixo ou de resíduos"						,"Recoleccion o reciclaje de basura o de residuos"			   		,"Collecting or recycling "	}) 
		AAdd(aSX5,{xFilial("SX5"),"DZ","12","Copa"																,"Despensa"															,"Pantry"	})
		AAdd(aSX5,{xFilial("SX5"),"DZ","13","Hotelaria" 														,"Hoteleria"														,"Hospitality"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","14","Corte ou ligação de serviços públicos"								,"Corte o conexion de servicios publicos"							,"Cut or connect public services"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","15","Distribuição"														,"Distribucion"														,"Distribution"	})
		AAdd(aSX5,{xFilial("SX5"),"DZ","16","Treinamento e ensino"												,"Capacitacion y ensenanza"											,"Training and teaching "})
		AAdd(aSX5,{xFilial("SX5"),"DZ","17","Entrega de contas e de documentos"									,"Entrega de cuentas y de documentos"								,"Delivery of bills and documents "}) 
		AAdd(aSX5,{xFilial("SX5"),"DZ","18","Ligação de medidores"												,"Conexión de medidores"											,"Connecting gauge"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","19","Leitura de medidores" 												,"Lectura de medidores"												,"Reading gauge "})
		AAdd(aSX5,{xFilial("SX5"),"DZ","20","Manutenção de instalações, de máquinas ou de equipamentos"			,"Mantenimiento de instalaciones, de maquinas o de equipos"	 		,"Maintenance of installations, machines or equipment"	})
		AAdd(aSX5,{xFilial("SX5"),"DZ","21","Montagem"															,"Montaje"															,"Assembly"	})
		AAdd(aSX5,{xFilial("SX5"),"DZ","22","Operação de máquinas, de equipamentos e de veículos"				,"Operacion de maquinas, de equipos y de vehiculos"					,"Vehicles, equipment and machines operation"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","23","Operação de pedágio ou de terminal de transporte"					,"Operacion de peaje o de terminal de transporte"					,"Toll or transport terminal operation "	}) 
		AAdd(aSX5,{xFilial("SX5"),"DZ","24","Operação de transporte de passageiros"								,"Operacion de transporte de pasajeros"								,"Passengers transport operation"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","25","Portaria, recepção ou ascensorista" 								,"Porteria, recepcion o ascensorista"								,"Lobby, reception or elevator operator"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","26","Recepção, triagem ou movimentação de materiais"					,"Recepcion, clasificacion o movimiento de materiales"		   		,"Reception, sorting or material operation"	})
		AAdd(aSX5,{xFilial("SX5"),"DZ","27","Promoção de vendas ou de eventos"									,"Promocion de ventas o de eventos"							   		,"Sales or events promotion"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","28","Secretaria e expediente"											,"Secretaria y turno"												,"Registry or working hours"})
		AAdd(aSX5,{xFilial("SX5"),"DZ","29","Saúde"																,"Salud"															,"Health "					}) 
		AAdd(aSX5,{xFilial("SX5"),"DZ","30","Telefonia ou telemarketing"										,"Telefonia o telemarketing"										,"Telephony or telemarketing"})
		

EndCase


Return(aSX5)
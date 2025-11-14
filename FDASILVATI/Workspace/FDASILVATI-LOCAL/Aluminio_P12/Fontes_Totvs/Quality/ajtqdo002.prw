#INCLUDE "PROTHEUS.CH"
#INCLUDE "AJTQDO002.CH"

#DEFINE N_USADO   "€€€€€€€€€€€€€€€"  // NAO ALTERAR
#DEFINE USADO     "€€€€€€€€€€€€€€ "  // NAO ALTERAR
#DEFINE RESERV_I  "þÀ"               // NAO ALTERAR
#DEFINE RESERV_II "þÀ"               // NAO ALTERAR
#DEFINE OBRIGAT   "€"                // OBRIGATORIO
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJTQDO002³ Autor ³Paulo Fco. Cruz Nt.    ³ Data ³ 19.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Adequa os registros anteriores a correção de movimentação  ³±±
±±³          ³ entre centros de custo de filiais diferentes.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Controle de Documentos									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AJTQDO002
           
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 36 //SIGAQDO

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi("Atualização do Dicionário")

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| AJTQDOProc(@lEnd)},OemToAnsi("Processando"),OemToAnsi("Aguarde , processando preparação dos arquivos"),.F.) , Final(OemToAnsi("Atualização efetuada!"))),oMainWnd:End())

Return


Static Function AJTQDOProc (lEnd)

Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F.
Local cQuery    := ''
Local lUsaQDP   := ""
Local lUsaQAA   := "" 
Local cAliasTrb := ""
 
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo		:= 36 //SIGAQDO
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de Dados.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...") 
		    
		    DbSelectArea("QDP")
		    
		    DbSelectArea("QAA")
		    
			lUsaQDP := AliasInDic("QDP")
			lUsaQAA := AliasInDic("QAA")
			If lUsaQDP .And. lUsaQAA
						#IFDEF TOP
							If TcSrvType() <> "AS/400"
								cAliasTrb := "QDPATU1"
								
								cQuery := "SELECT QDP.R_E_C_N_O_ RECQDP, QAA.QAA_FILIAL, QAA.QAA_CC "
								cQuery += " FROM "+RetSqlName("QDP")+" QDP, "+RetSqlName("QAA")+" QAA"
								cQuery += " WHERE QDP.QDP_FILMAT <> QAA.QAA_FILIAL"
								cQuery += " AND QDP.QDP_MAT = QAA.QAA_MAT
								cQuery += " AND QDP.D_E_L_E_T_ <> '*'"
								cQuery += " AND QAA.D_E_L_E_T_ <> '*'"
								cQuery += " AND QDP.QDP_NUMSEQ LIKE 'SI%'"
								cQuery += " ORDER BY QDP.R_E_C_N_O_	"
								                                     
								cQuery := ChangeQuery(cQuery)	                    	
								dbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), cAliasTrb, .T., .F.)
								(cAliasTrb)->(dbGoTop())
								While !(cAliasTrb)->(Eof())
									cQuery := "UPDATE "+RetSqlName("QDP")+""
									cQuery += "   SET QDP_FILMAT = '"+(cAliasTrb)->QAA_FILIAL +"' , QDP_DEPTO = '"+(cAliasTrb)->QAA_CC+"' "
									cQuery += " WHERE R_E_C_N_O_ = "+Str((cAliasTrb)->RECQDP)
									
									TcSqlExec(cQuery)
									(cAliasTrb)->(dbSkip())
								EndDo
								(cAliasTrb)->( DbCloseArea() )
								
								cAliasTrb := "QDPATU2"
								cQuery := "SELECT QDP.R_E_C_N_O_ RECQDP, QAA.QAA_FILIAL, QAA.QAA_CC "
		   						cQuery += " FROM "+RetSqlName("QDP")+" QDP, "+RetSqlName("QAA")+" QAA"
								cQuery += " WHERE QDP.QDP_FMATBX <> ' '"
								cQuery += " AND QDP.QDP_FMATBX <> QAA.QAA_FILIAL"
								cQuery += " AND QDP.QDP_MATBX = QAA.QAA_MAT"
								cQuery += " AND QDP.D_E_L_E_T_ <> '*'"
								cQuery += " AND QAA.D_E_L_E_T_ <> '*'"
								cQuery += " AND QDP.QDP_NUMSEQ LIKE 'SI%'"
								cQuery += " ORDER BY QDP.R_E_C_N_O_	"
								
								cQuery := ChangeQuery(cQuery)
								dbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), cAliasTrb, .T., .F.)
								(cAliasTrb)->(dbGoTop())
								While !(cAliasTrb)->(Eof())
									cQuery := "UPDATE "+RetSqlName("QDP")+""
									cQuery += "   SET QDP_FMATBX = '"+(cAliasTrb)->QAA_FILIAL +"' , QDP_DEPBX = '"+(cAliasTrb)->QAA_CC+"' "
									cQuery += " WHERE R_E_C_N_O_ = "+Str((cAliasTrb)->RECQDP)
									
									TcSqlExec(cQuery)
									(cAliasTrb)->(dbSkip())
								EndDo
								(cAliasTrb)->( DbCloseArea() )
							Else
						#ENDIF
							cArqInd   := CriaTrab(NIL,.F.)
							IndRegua("QDP",cArqInd,"QDP->QDP_FILIAL+QDP->QDP_MAT") //"Selecionando Registros ..."
							nIndex := RetIndex("QDP")
							dbSetIndex(cArqInd+OrdBagExT())
							dbSetOrder(nIndex+1)
							dbGotop()
				
							While QDP->(!Eof())  
								DbSelectArea("QAA")
								DbSetOrder(1)
								If Dbseek(xFilial("QAA")+QDP->QDP_MAT) // Seek na QAA 
										RecLock("QDP",.F.)
										QDP->QDP_FILMAT := QAA->QAA_FILIAL
										QDP->QDP_DEPTO	:= QAA->QAA_CC
										If !Empty(QDP->QDP_MATBX) .And. QDP->QDP_MATBX == QAA->QAA_CC
											QDP->QDP_FMATBX := QAA->QAA_FILIAL
											QDP->QDP_DEPBX	:= QAA->QAA_CC
											EndIf
					            Endif
								MsUnlock()		
								QDP->(dbSkip())
							EndDo
							dbSelectArea("QDP")
							dbClearFilter()
							RetIndex("QDP")
							FErase(cArqInd+OrdBagExt())		
						#IFDEF TOP
						 	EndIf
						#ENDIF		
		EndIf
				
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)
            


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )
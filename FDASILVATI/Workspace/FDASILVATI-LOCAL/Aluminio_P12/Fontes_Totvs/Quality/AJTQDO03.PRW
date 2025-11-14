#INCLUDE "PROTHEUS.CH"

#DEFINE N_USADO   "€€€€€€€€€€€€€€€"  // NAO ALTERAR
#DEFINE USADO     "€€€€€€€€€€€€€€ "  // NAO ALTERAR
#DEFINE RESERV_I  "þÀ"               // NAO ALTERAR
#DEFINE RESERV_II "þÀ"               // NAO ALTERAR
#DEFINE OBRIGAT   "€"                // OBRIGATORIO
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJTQDO002³ Autor ³Paulo Fco. Cruz Nt.    ³ Data ³ 03.11.09 ³±±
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
User Function AJTQDO03
           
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
ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| AJTQDOProc(@lEnd)},OemToAnsi("Processando"),OemToAnsi("Aguarde , processando preparação dos arquivos"),.F.) , Final(OemToAnsi("Atualização efetuada!"))),oMainWnd:End())

Return


Static Function AJTQDOProc (lEnd)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nDias		:= 0
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}
Local aDadosQDH	:= {}
Local lOpen     := .F.
Local cQuery    := ""
Local cFiltro	:= ""
Local dDataLim

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If aScan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO})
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
			cTexto += "Empresa : "+SM0->M0_CODIGO+" "+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de Dados.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...") 
	    
			If AliasInDic("QDH")
				#IFDEF TOP
					If TcSrvType() <> "AS/400"
						cQuery := "SELECT QDH.QDH_DOCTO,QDH.QDH_RV,QDH.QDH_DTVIG,QDH.R_E_C_N_O_ RECNO"
						cQuery += " FROM "+RetSqlName("QDH")+" QDH"
						cQuery += " WHERE QDH.D_E_L_E_T_ <> '*'"
						cQuery += " AND QDH.QDH_FUTURA = 'G'"
						cQuery += " ORDER BY " + SqlOrder("QDH.QDH_FILIAL+QDH.QDH_DOCTO+QDH.QDH_RV") + " DESC"
						
						cQuery := ChangeQuery(cQuery)	                    	
						dbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), "QDHTRB", .T., .F.)
						
						While QDHTRB->(!Eof())
							aAdd(aDadosQDH, {QDHTRB->QDH_DOCTO,QDHTRB->QDH_RV,QDHTRB->QDH_DTVIG,QDHTRB->RECNO})
							QDHTRB->(DbSkip())
						EndDo
						
						QDHTRB->(dbCloseArea())	
					Else
				#ENDIF
						cFiltro := "QDH_FUTURA == 'G'"
						
						DbSelectArea("QDH")
						Set Filter To &(cFiltro)
						
						While QDH->(!Eof())
							aAdd(aDadosQDH, {QDH->QDH_DOCTO,QDH->QDH_RV,QDH->QDH_DTVIG,QDH->(Recno())})
							QDH->(DbSkip())
						EndDo
						
						Set Filter To
						
						QDH->(dbCloseArea())
				#IFDEF TOP
				 	EndIf
				#ENDIF
								
				If Len(aDadosQDH) > 0
					nDias := GetMv("MV_QDIATR") // Dias de tolerancia para visualização do documento obsoleto
					
					DbSelectArea("QDH")
					QDH->(dbSetorder(6)) // QDH_FILIAL+QDH_DOCTO+QDH_REVINV - Filtro de revisão invertida
					
					For nX := 1 To Len(aDadosQDH)
						QDH->(DbGoTo(aDadosQDH[nX][4]))
						QDH->(DbSkip())
						If QDH->QDH_DOCTO == aDadosQDH[nX][1] .And. Val(QDH->QDH_RV) == Val(aDadosQDH[nX][2])-1 .And. QDH->QDH_FUTURA = 'R'
							If ValType(aDadosQDH[nX][3]) == "C"
								dDataLim := StoD(aDadosQDH[nX][3]) + nDias
							ElseIf ValType(aDadosQDH[nX][3]) == "D"
								dDataLim := aDadosQDH[nX][3] + nDias
							EndIf
							RecLock("QDH",.F.)
							QDH->QDH_DTLIM := dDataLim
							QDH->(MsUnlock())
						EndIf
					Next
					
					QDH->(dbCloseArea())
				EndIf
			EndIf

			aDadosQDH := {}
					
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf
		Next nI
		   
		If lOpen
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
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
#INCLUDE "PROTHEUS.CH"
#INCLUDE "AJTQDO04.CH"

#DEFINE PULALINHA CHR(13)+CHR(10)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJTQDO04 ³ Autor ³ Paulo Fco. Cruz Nt.   ³ Data ³ 16.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Adequa o conteudo do campo QAA_CC conforme a regra		  ³±±
±±³          ³ Empresa + Filial + Tamanho Cod. CTT (CTT_CUSTO).			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Controle de Documentos									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AJTQDO04
           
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

lHistorico 	:= MsgYesNo(STR0001, STR0002) // "Deseja efetuar a atualização da Base de Dados? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !" ## "Atenção!"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0003) // "Atualização da Base de Dados"
ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| AJTQDOProc(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , Final(OemToAnsi(STR0006))),oMainWnd:End()) // "Processando" ## "Aguarde, preparando atualização" ## "Atualização efetuada!"

Return

Static Function AJTQDOProc (lEnd)

Local cTexto	:= ""
Local cTextoA	:= ""
Local cFile		:= ""
Local cMask		:= STR0007 // "Arquivos Texto (*.TXT) |*.txt|"
Local cQuery	:= ""
Local cSeek		:= ""
Local cAliasSRA	:= "SRA"
Local cAliasDep	:= ""
Local cModoQAD	:= "E"
Local cModoDep	:= "E"
Local cPriFil	:= "" 
Local cReserv	:= ""

Local nRecno	:= 0
Local nI		:= 0
Local nCnt		:= 0
Local nQAA		:= 0
Local nTamCC	:= 0
Local nTamDep	:= 0

Local aRecnoSM0 := {}
Local aCamp		:= {}

Local lOpen     := .F.
Local lIntGPE	:= .F.
Local lExistQAA	:= .F.
Local lExistSRA	:= .F.

ProcRegua(1)
IncProc(STR0008) // "Preparando os dados para a atualização...."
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
			nModulo := 36 //SIGAQDO
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+PULALINHA
			cTexto += STR0009+SM0->M0_CODIGO+" - "+SM0->M0_NOME+PULALINHA // "Empresa: "

			cPriFil		:= QXPOSFIL(cEmpAnt)
			cAliasDep	:= Iif(CtbInUse(),"CTT","SI3")
			
			lIntGPE		:= GetMv("MV_QGINT",.F.,"N") == "S"
			lExistQAA	:= AliasInDic("QAA")
			lExistSRA	:= AliasInDic("SRA")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Modo de Abertura do Arquivo (C)ompartilhado - (E)xclusivo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SX2")
			DbSetOrder(1)
			Set Filter to

			If DbSeek("QAD")
				cModoQAD := X2_MODO
			EndIf
			
			If DbSeek(cAliasDep)
				cModoDep := X2_MODO
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Captura o tamanho do campo CTT_CUSTO/SI3_CUSTO ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SX3")
			DbSetOrder(2)
			Set Filter to
			
			If DbSeek(cAliasDep+"_CUSTO")
				nTamCC := X3_TAMANHO
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta o campo QAA_CC ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SX3")
			DbSetOrder(2)
			Set Filter to
			
			If dbSeek("QAD_CUSTO")
				cReserv := SX3->X3_RESERV
				If dbSeek("QAA_CC")
					RecLock("SX3",.F.)
					SX3->X3_RESERV := cReserv // Permite alterar o tamanho
				
					// Tamanho do campo = Emp + Fil + Centro Custo
					If SX3->X3_TAMANHO < nTamCC + 4
						SX3->X3_TAMANHO	:= nTamCC + 4
					EndIf
					
					SX3->(MsUnlock())
					
					nTamDep := X3_TAMANHO
				EndIf
			EndIf
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida o tamanho dos campos envolvidos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aCamp,{"QAA_CC", nTamDep, nTamCC+4})
			
			For nCnt:=1 to Len(aCamp)
				If aCamp[nCnt,2] <> aCamp[nCnt,3]
					If !Empty(cTextoA)
						cTextoA := cTextoA + ", "
					Endif
					cTextoA := cTextoA + aCamp[nCnt,1]
				Endif
			Next

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processa a atualizacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lIntGPE
				cTexto += STR0019+PULALINHA // "Não será realizada nenhuma alteração, pois a integração RH x Quality não está habilitada."
			ElseIf cModoQAD <> cModoDep
				cTexto += STR0010+PULALINHA // "Existe incompatibilidade de compartilhamento entre as tabelas QAD-SI3/CTT."
			ElseIf !Empty(cTextoA)
				cTexto += STR0011+PULALINHA+cTextoA+PULALINHA // "Existe(m) campo(s) com tamanho incorreto, verifique!"
			Else
				ProcRegua(8)
	
				IncProc(STR0012) // "Atualizando Dados..."
		    
				If lIntGPE .And. lExistQAA .And. lExistSRA
					#IFDEF TOP
						If TcSrvType() <> "AS/400"
						
							cAliasSRA := GetNextAlias()	
						
							cQuery := "SELECT SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_CC,R_E_C_N_O_ RECNO"
							cQuery += " FROM "+RetSqlName("SRA")+" SRA"
							cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
							
							cQuery := ChangeQuery(cQuery)
							dbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), cAliasSRA, .T., .F.)
						EndIf
					#ENDIF
					
					DbSelectArea("QAA")
					DbSelectArea(cAliasSRA)
					(cAliasSRA)->(DbGoTop())
	
					While (cAliasSRA)->(!Eof())
						cSeek := (cAliasSRA)->RA_FILIAL+cEmpAnt+(cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT
						If QAA->(DbSeek(cSeek))
							RecLock("QAA",.F.)
	
							// Monta o codigo do departamento conforme o modo de acesso das tabelas QAD/CTT
							If cModoQAD == "C"
								QAA->QAA_CC	:= cEmpAnt+cPriFil+(cAliasSRA)->RA_CC
							Else
								QAA->QAA_CC	:= cEmpAnt+(cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_CC
							EndIf						
	
							QAA->(MsUnlock())
							nQAA++
						EndIf
						
						(cAliasSRA)->(DbSkip())
					EndDo
					(cAliasSRA)->(DbCloseArea())
				EndIf
				
				If nQAA > 0
					cTexto += STR0013+AllTrim(Str(nQAA))+STR0014+"QAA"+PULALINHA	// "Foram atualizados "##" registros na tabela "
				Else
					cTexto += STR0015+"QAA"+PULALINHA // "Não houveram alterações nos dados da tabela "
				EndIf
				
				nQAA := 0
			EndIf

			cTextoA	:= ""
			aCamp	:= {}
						
			RpcClearEnv()
			
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf
		Next nI
		   
		If lOpen
			cTexto := STR0016+PULALINHA+cTexto // "Log da atualização "
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0017 From 3,0 to 340,417 PIXEL // "Atualização concluída."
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
	Aviso(STR0002, STR0018, { "OK" }, 2 ) // "Atenção!" ## "Não foi possível a abertura da tabela de empresas de forma exclusiva!"
EndIf

Return lOpen
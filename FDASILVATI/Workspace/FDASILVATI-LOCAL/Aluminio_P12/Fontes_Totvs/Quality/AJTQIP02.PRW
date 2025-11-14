#INCLUDE "PROTHEUS.CH"
#INCLUDE "AJTQIP02.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJTQIP02 ³ Autor ³Paulo Fco. Cruz Nt.    ³ Data ³ 01.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ajusta a descricao dos campos QP7_DESPLA e QP8_DESPLA.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Inspecao de Processos 									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AJTQIP02
           
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 25 //SIGAQIP

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização!", STR0002) // ## "Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0003) //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| AJTQIPProc(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , Final(OemToAnsi(STR0006))),oMainWnd:End()) //"Processando" ## "Aguarde, processando preparação dos arquivos" ## "Atualização efetuada!"

Return


Static Function AJTQIPProc (lEnd)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := STR0007 //"Arquivos Texto (*.TXT) |*.txt|"
Local cPlano	:= STR0008 //"Plano:"
Local cQuery	:= ""
Local cAliasQP7	:= "QP7"
Local cAliasQP8	:= "QP8"
Local nI        := 0
Local nX        := 0
Local nQP7		:= 0
Local nQP8		:= 0
Local aRecnoSM0 := {}
Local lOpen     := .F.

ProcRegua(1)
IncProc(STR0009) //"Verificando integridade dos dicionários...."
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
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+PULALINHA
			cTexto += STR0010+SM0->M0_CODIGO+" "+SM0->M0_NOME+PULALINHA //"Empresa: "

			ProcRegua(8)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o dicionario de Dados.	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0011) //"Atualizando Tabelas..."

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a tabela QP7			 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If AliasInDic("QP7")
				
				DbSelectArea("QP7")
				
			#IFDEF TOP
				If TcSrvType() <> "AS/400"
					
					cAliasQP7 := GetNextAlias()	
					
					cQuery := "SELECT R_E_C_N_O_ RECNO"
					cQuery += "	FROM "+RetSqlName("QP7")
					cQuery += "	WHERE D_E_L_E_T_ <> '*' AND "
					cQuery += "	QP7_DESPLA LIKE '"+cPlano+"%' "
					
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), cAliasQP7, .T., .F.)
				EndIf
			#ELSE
				cQuery := "cPlano $ SubStr((cAliasQP7)->QP7_DESPLA,1,Len(cPlano))"
				
				QP7->(dbSetorder(1))
				QP7->(DbGoTop())
				
				dbSetFilter({|| &cQuery}, cQuery)
			#ENDIF
				
				While (cAliasQP7)->(!Eof())
				#IFDEF TOP
					QP7->(DbGoTo((cAliasQP7)->RECNO))
				#ENDIF
					RecLock("QP7")
					QP7->QP7_DESPLA := SubStr(QP7->QP7_DESPLA,1,Len(cPlano) - 1) + " " + SubStr(QP7->QP7_DESPLA,Len(cPlano),Len(QP7->QP7_DESPLA)-Len(cPlano))
					QP7->(MsUnlock())
					++nQP7
					(cAliasQP7)->(DbSkip())
				EndDo
				
			#IFNDEF TOP
				dbClearFilter()
			#ENDIF
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a tabela QP8			 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If AliasInDic("QP8")

				DbSelectArea("QP8")

				#IFDEF TOP
					If TcSrvType() <> "AS/400"
					
						cAliasQP8 := GetNextAlias()	
						
						cQuery := "SELECT R_E_C_N_O_ RECNO"
						cQuery += "	FROM "+RetSqlName("QP8")
						cQuery += "	WHERE D_E_L_E_T_ <> '*' AND "
						cQuery += "	QP8_DESPLA LIKE '"+cPlano+"%' "
						
						cQuery := ChangeQuery(cQuery)
						dbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), cAliasQP8, .T., .F.)
					EndIf
				#ELSE
					cQuery := "cPlano $ SubStr((cAliasQP8)->QP8_DESPLA,1,Len(cPlano))"
					
					QP8->(dbSetorder(1))
					QP8->(DbGoTop())
					
					dbSetFilter({|| &cQuery}, cQuery)
				#ENDIF
				
				While (cAliasQP8)->(!Eof())
				#IFDEF TOP
					QP8->(DbGoTo((cAliasQP8)->RECNO))
				#ENDIF
					RecLock("QP8")
					QP8->QP8_DESPLA := SubStr(QP8->QP8_DESPLA,1,Len(cPlano) - 1) + " " + SubStr(QP8->QP8_DESPLA,Len(cPlano),Len(QP8->QP8_DESPLA)-Len(cPlano))
					QP8->(MsUnlock())
					++nQP8
					(cAliasQP8)->(DbSkip())
				EndDo
				
				#IFNDEF TOP
					dbClearFilter()
				#ENDIF
			EndIf
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf
			
			cTexto += STR0012+AllTrim(Str(nQP7))+STR0013+PULALINHA //"Foram atualizados "##" registros na tabela QP7
			cTexto += STR0012+AllTrim(Str(nQP8))+STR0014+PULALINHA //"Foram atualizados "##" registros na tabela QP8

			nQP7 := 0
			nQP8 := 0
		Next nI
		
		If lOpen
			cTexto := STR0015+PULALINHA+cTexto //"Log da atualização "
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0016 From 3,0 to 340,417 PIXEL //"Atualização concluída."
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
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .T., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( STR0002, STR0017, { "Ok" }, 2 )  //"Atenção" ## "Não foi possível a abertura da tabela de empresas de forma exclusiva!"
EndIf

Return( lOpen )
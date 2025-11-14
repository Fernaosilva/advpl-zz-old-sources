#INCLUDE "PROTHEUS.CH"
#INCLUDE "QIESINIEF.CH"
                                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³QIESINIEF ³ Autor ³ Cicero Odilio Cruz    ³ Data ³01/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador SINIEF									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ STR		 ³ Ultimo utilizado: STR0009                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³ 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIESINIEF() 
//Indica se a Atualizacao sera efetuada a partir do Migrador DOS
Local lMigrador := If(Type("_lIsUpdSINIEF")<>"U",_lIsUpdSINIEF,.F.)

PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 21 //SIGAQIE
__cInterNet := Nil
__lPyme := .F.

Set Dele On

If !lMigrador

	lHistorico 	:= MsgYesNo("Executar ajuste referente a alteração do tamanho da Nota Fiscal?","Atenção")  //"Executar ajuste referente a alteração do tamanho da Nota Fiscal?"###"Atenção"
	
	Processa({|lEnd| QIESIProc(@lEnd, lMigrador)},"Processando","Aguarde , processando preparação dos arquivos",.F.)
	
Else 

	lHistorico 	:= .T.
	QIESIProc(@lEnd,lMigrador) 
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³QIESINIEF ³ Autor ³ Cicero Odilio Cruz    ³ Data ³01/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador SINIEF									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIESIProc(lEnd, lMigrador)
Local l103737   := .F.
Local lNiSeri	:= .F.

If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(5)
Else	
	UpdSet01(5)
EndIf

l103737 := IIF(QEL->(FieldPos("QEL_NISERI"))<>0,.T.,.F.)

If l103737 .AND. ( TamSx3("QEL_NISERI")[1] == TamSx3("D1_DOC")[1]+TamSx3("D1_SERIE")[1]+TamSx3("D1_ITEM")[1] )
    lNiSeri	:= .T.
EndIf

If l103737 .AND. lNiSeri  //Esta atualizacao so posso realizar se o tamanho dos campos estiverem OK
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza campos de Nota Fiscal na tabela de Laudos.			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtuQEL(lMigrador)
EndIf
	
If l103737 .AND. lNiSeri //Esta atualizacao so posso realizar se o tamanho dos campos estiverem OK
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	//³ Atualiza campos de Nota Fiscal na tabela de medicoes.		 ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtuQERF4(lMigrador)
EndIf
	
If l103737 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza campos de Nota Fiscal na tabela Skip-Teste Individual. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtuQEYF4(lMigrador)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza campos de Nota Fiscal na tabela Skip-Teste Grupo       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtuQEZF4(lMigrador)
EndIf

dbSelectArea("SC2")
dbSelectArea("QPK")
dbSelectArea("QPL")
dbSelectArea("QPM")
dbSelectArea("QPR")
dbSelectArea("QP6")
dbSelectArea("QQK")
dbSelectArea("QP9")
dbSelectArea("QQ1")
dbSelectArea("QQH")
dbSelectArea("QQ2")
dbSelectArea("QQ4")
dbSelectArea("QQ7")
dbSelectArea("QQC")

dbSelectArea("QMS")
dbSelectArea("QMI")
dbSelectArea("QA3")

dbSelectArea("QK2")
dbSelectArea("QKA")
dbSelectArea("QKB")
dbSelectArea("QKC")
dbSelectArea("QKD")
dbSelectArea("QKM")
dbSelectArea("QKK")
dbSelectArea("QKN")

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuQEL    ³ Autor ³ Cleber Souza          ³ Data ³22/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza nota fiscal nas tabelas de Laudo.	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuQEL(lMigrador) 

QEL->(dbSetorder(1))
QEL->(dbGoTop())

If !lMigrador
	ProcRegua(QEL->(LastRec()))
Else		
	UpdSet01(QEL->(LastRec()))
EndIf  
While QEL->(!Eof()) .And. QEL->QEL_FILIAL==xFilial("QEL") 
       
    dbSelectArea("QEK")
    dbSetOrder(1)
    If dbSeek(xFilial("QEK")+QEL->QEL_FORNEC+QEL->QEL_LOJFOR+QEL->QEL_PRODUT)
		While QEK->(!EOF()) .And. QEL->QEL_FORNEC+QEL->QEL_LOJFOR+QEL->QEL_PRODUT==;
								  QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT	
			If QEK->QEK_LOTE==QEL->QEL_LOTE .AND. QEK->QEK_DTENTR==QEL->QEL_DTENTR
				dbSelectArea("QEL")
				RecLock("QEL",.F.)
				QEL->QEL_NISERI := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
				QEL->QEL_TIPONF := QEK->QEK_TIPONF
				MsUnlock()
				Exit									  
		    EndIF
			QEK->(dbSkip())
		EndDo
	EndIf

	QEL->(dbSkip())
	If !lMigrador
		IncProc(STR0002) //""Atualizando numero das Notas Fiscal na tabela de Laudos""  
	Else	
	   	UpdInc01(STR0002,.T.) //"Atualizando numero das Notas Fiscal na tabela de Laudos"
    EndIf
EndDo  

Return(NIL) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuQERF4  ³ Autor ³ Cleber Souza          ³ Data ³22/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza nota fiscal nas tabelas de Laudo.	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuQERF4(lMigrador) 

dbSelectArea("QER") 
dbSetOrder(1)
dbGotop() 

If !lMigrador 
	ProcRegua(QER->(LastRec()))
Else		
	UpdSet01(QER->(LastRec()))
EndIf  

While QER->(!Eof())
	dbSelectArea("QEK")
	dbSetOrder(3)
	If DbSeek(xFilial("QEK")+QER->QER_PRODUT+Inverte(QER->QER_DTENTR)+Inverte(QER->QER_LOTE))
		While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QER->QER_PRODUT+Inverte(QER->QER_DTENTR)+Inverte(QER->QER_LOTE) 
			If QER->QER_FORNEC+QER->QER_LOJFOR == QEK->QEK_FORNEC+QEK->QEK_LOJFOR
				RecLock("QER",.F.)
				Replace QER->QER_NISERI With QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
				Replace QER->QER_TIPONF With QEK->QEK_TIPDOC     
				MsUnLock()
			Endif		
			QEK->(dbSkip())
		Enddo
    EndIf
	QER->(dbSkip())
	If !lMigrador
		IncProc(STR0005) //"Atualizando Medicoes ..."  
	Else	
	   	UpdInc01(STR0005,.T.) //"Atualizando numero das Notas Fiscal na tabela de Laudos"
   EndIf

EndDo       
Return(NIL) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuQEYF4  ³ Autor ³ Cleber Souza          ³ Data ³22/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza nota fiscal na Tabela de Skip-Teste individual    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuQEYF4(lMigrador) 

dbSelectArea("QEY") 
dbSetOrder(1)
dbGotop() 

If !lMigrador
	ProcRegua(QEY->(LastRec()))
Else		
	UpdSet01(QEY->(LastRec()))
EndIf  

While QEY->(!Eof())
	dbSelectArea("QEK")
	dbSetOrder(3)
	If DbSeek(xFilial("QEK")+QEY->QEY_PRODUT+Inverte(QEY->QEY_DTENTR)+Inverte(QEY->QEY_LOTE))
		While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QEY->QEY_PRODUT+Inverte(QEY->QEY_DTENTR)+Inverte(QEY->QEY_LOTE) 
			If QEY->QEY_FORNEC+QEY->QEY_LOJFOR == QEK->QEK_FORNEC+QEK->QEK_LOJFOR
				RecLock("QEY",.F.)
				Replace QEY->QEY_NTFISC With QEK->QEK_NTFISC
				Replace QEY->QEY_SERINF With QEK->QEK_SERINF
				Replace QEY->QEY_ITEMNF With QEK->QEK_ITEMNF
				Replace QEY->QEY_TIPONF With QEK->QEK_TIPDOC     
				MsUnLock()
			Endif		
			QEK->(dbSkip())
		Enddo
    EndIf
	QEY->(dbSkip())
	If !lMigrador
		IncProc(STR0003) //"Atualizando numero das Notas Fiscais na tabela de SKip-Teste Individual" 
	Else	
	   	UpdInc01(STR0003,.T.) //"Atualizando numero das Notas Fiscais na tabela de SKip-Teste Individual"
   EndIf

EndDo

Return(NIL) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuQEZF4  ³ Autor ³ Cleber Souza          ³ Data ³22/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza nota fiscal na tabela de Skip-Teste Grupo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuQEZF4(lMigrador) 

dbSelectArea("QEZ") 
dbSetOrder(1)
dbGotop() 

If !lMigrador
	ProcRegua(QEZ->(LastRec()))
Else		
	UpdSet01(QEZ->(LastRec()))
EndIf  

While QEZ->(!Eof())
	dbSelectArea("QEK")
	dbSetOrder(3)
	If DbSeek(xFilial("QEK")+QEZ->QEZ_PRODUT+Inverte(QEZ->QEZ_DTENTR)+Inverte(QEZ->QEZ_LOTE))
		While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QEZ->QEZ_PRODUT+Inverte(QEZ->QEZ_DTENTR)+Inverte(QEZ->QEZ_LOTE) 
			If QEZ->QEZ_FORNEC+QEZ->QEZ_LOJFOR == QEK->QEK_FORNEC+QEK->QEK_LOJFOR
				RecLock("QEZ",.F.)
				Replace QEZ->QEZ_NTFISC With QEK->QEK_NTFISC
				Replace QEZ->QEZ_SERINF With QEK->QEK_SERINF
				Replace QEZ->QEZ_ITEMNF With QEK->QEK_ITEMNF
				Replace QEZ->QEZ_TIPONF With QEK->QEK_TIPDOC   
				MsUnLock()
			Endif		
			QEK->(dbSkip())
		Enddo
    EndIf
	QEZ->(dbSkip())
	If !lMigrador
		IncProc(STR0004) //"Atualizando número das Notas Fiscais na tabela de Skip-Teste Grupo"                                                                                                                                                                                                                                                                                                                                                                                                                                                
	Else	
	   	UpdInc01(STR0004,.T.) //"Atualizando número das Notas Fiscais na tabela de Skip-Teste Grupo"                                                                                                                                                                                                                                                                                                                                                                                                                                               
   EndIf

EndDo
Return(NIL) 
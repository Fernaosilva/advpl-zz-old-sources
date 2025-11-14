#INCLUDE  "PROTHEUS.CH"
#INCLUDE  "QDOUPDAT.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³QDOUPDAT  ³ Autor ³ Telso Carneiro        ³ Data ³07/01/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibiliza a versao 8.11								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQDO                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ STR		 ³ Ultimo utilizado: 0016                                     ³±±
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
Function QDOUPDAT()  

Local cTexto := ""
Local cRegDup:= ""
Local lQadComp:= FWModeAccess("QAD") == "C" //Empty(xFilial("QAD")) //QAD - Compartilhado
Local cRecQDJ
Local cRecQDG
Local aAltQDJ:={} 
Local aAltQDG:={}
Local nI
Local cQuery := ""
Local lExQDH :=	.f.
#IFNDEF TOP
Local cIndex := ""
#ENDIF

cTexto := STR0016 // "Atualizando os Lancamentos de Documentos..."

If Type("_Upd101")<>"U" .And. !_Upd101 //-- Executa apenas se estiver vindo da versão 811 
	DbSelectArea("QDH")
	UPdSet01(RecCount())
	DbSetOrder(0)
	DbGotop()
	While !Eof()     
		UpdInc01(cTexto+" QDH",.T.)
		RecLock("QDH",.F.)
		QDH->QDH_REVINV   := INVERTE(QDH->QDH_RV)   //Revisao Invertida
		MsUnlock()
		DbSkip()
	EndDo
	
	lExQDH := FieldPos("QDH_SIGILO") > 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Eliminar a duplicacao do QDS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("QDS")
	UPdSet01(RecCount())
	DbSetOrder(2)
	DbGotop()
	While !Eof()      
	    UpdInc01(cTexto+" QDS",.T.)
	    cRegDup:= QDS->(QDS_FILIAL+QDS_DOCTO+QDS_RV+QDS_TPPEND+QDS_FILMAT+QDS_MAT+QDS_DEPTO+DTOS(QDS_DTGERA)+QDS_HRGERA+QDS_CHAVE)
	    DbSkip()
	    IF cRegDup == QDS->(QDS_FILIAL+QDS_DOCTO+QDS_RV+QDS_TPPEND+QDS_FILMAT+QDS_MAT+QDS_DEPTO+DTOS(QDS_DTGERA)+QDS_HRGERA+QDS_CHAVE) 
		    RecLock("QDS",.F.)
	       	QDS->(DbDelete())
	   		MsUnlock()
	    Endif              
	EndDo
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Eliminar a duplicacao do QDM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("QDM")
	UPdSet01(RecCount())
	DbSetOrder(1)
	DbGotop()
	While !Eof()      
	    UpdInc01(cTexto+" QDM",.T.)
	    cRegDup:= QDM->(QDM_FILIAL+QDM_ANO+QDM_NUMERO+QDM_FILMAT+QDM_DEPTO+QDM_CARGO)
	    DbSkip()
	    IF cRegDup == QDM->(QDM_FILIAL+QDM_ANO+QDM_NUMERO+QDM_FILMAT+QDM_DEPTO+QDM_CARGO) 
		    RecLock("QDM",.F.)
	       	QDM->(DbDelete())
	   		MsUnlock()
	    Endif              
	EndDo      
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adequar a Filmat do QDJ tipo pasta e QDG tipo pasta ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF lQadComp //QAD - Compartilhado
		DbSelectArea("QAD")
		DbSetOrder(1)
		DbSelectArea("QDJ")
		DbSetOrder(1)
		DbSelectArea("QDG")
		DbSetOrder(1)
		DbSelectArea("QDH")
		UPdSet01(RecCount())
		DbSetOrder(6)
		DbGotop()
		While QDH->(!Eof())
			UpdInc01(cTexto+" QDH",.T.)
			IF QDJ->(DbSeek(QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV+"P"))
				While QDJ->(!Eof()) .AND. QDJ->QDJ_TIPO=="P" .AND. ;
					(QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV)==(QDJ->QDJ_FILIAL+QDJ->QDJ_DOCTO+QDJ->QDJ_RV)
					IF EMPTY(QDJ->QDJ_FILMAT)
						IF QAD->(DbSeek(xFilial("QAD")+QDJ->QDJ_DEPTO))
							IF !EMPTY(QAD->QAD_FILMAT) .AND. !EMPTY(QAD->QAD_MAT)
								cRecQDJ:=QDJ->(Recno())
								IF QDJ->(DbSeek(QDJ->QDJ_FILIAL+QDJ->QDJ_DOCTO+QDJ->QDJ_RV+QDJ->QDJ_TIPO+QAD->QAD_FILMAT+QDJ->QDJ_DEPTO))
									QDJ->(DbGoto(cRecQDJ))
									RecLock("QDJ",.F.)
									QDJ->(DbDelete())
									MsUnlock()
								Else
									QDJ->(DbGoto(cRecQDJ))
									AADD(aAltQDJ,{cRecQDJ,QAD->QAD_FILMAT})
								Endif
							Endif
						Endif
					Endif
					QDJ->(DbSkip())
				EndDo
			Endif
			If QDG->(DbSeek(QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV+"P"))
				While QDG->(!Eof()) .AND. QDG->QDG_TIPO=="P" .AND. ;
					(QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV)==(QDG->QDG_FILIAL+QDG->QDG_DOCTO+QDG->QDG_RV)
					IF EMPTY(QDG->QDG_FILMAT)
						IF QAD->(DbSeek(xFilial("QAD")+QDG->QDG_DEPTO))
							IF !EMPTY(QAD->QAD_FILMAT) .AND. !EMPTY(QAD->QAD_MAT) .AND. (QDG->QDG_MAT == QAD->QAD_MAT)
								cRecQDG:=QDG->(Recno())
								IF QDG->(DbSeek(QDG->QDG_FILIAL+QDG->QDG_DOCTO+QDG->QDG_RV+QDG->QDG_TIPO+QAD->QAD_FILMAT+QDG->QDG_DEPTO+QDG->QDG_MAT+QDG->QDG_CODMAN))
									QDG->(DbGoto(cRecQDG))
									RecLock("QDG",.F.)
									QDG->(DbDelete())
									MsUnlock()
								Else
									QDG->(DbGoto(cRecQDG))
									AADD(aAltQDG,{cRecQDG,QAD->QAD_FILMAT})
								Endif
							Endif
						Endif
					Endif
					QDG->(DbSkip())
				EndDo
				
			Endif
			QDH->(DbSkip())
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alteracao realiaza fora do While para nao afetar a ordem de gravacao do indice³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI:=1 To Len(aAltQDJ)
			QDJ->(DbGoto(aAltQDJ[nI,1]))
			RecLock("QDJ",.F.)
			QDJ->QDJ_FILMAT:=aAltQDJ[nI,2]
			MsUnlock()
		Next
		For nI:=1 To Len(aAltQDG)
			QDG->(DbGoto(aAltQDG[nI,1]))
			RecLock("QDG",.F.)
			QDG->QDG_FILMAT:=aAltQDG[nI,2]
			MsUnlock()
		Next
	Endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravando do QDZ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("QDZ")
	DbSetOrder(1)
	DbSelectArea("QAA")
	DbSetOrder(1)
	DbSelectArea("QDH")
	UPdSet01(RecCount())
	DbSetOrder(6)
	DbGotop()
	While QDH->(!Eof())
		UpdInc01(cTexto+" QDH",.T.)
		IF QDH->QDH_OBSOL<>"S" .AND. QDH->QDH_STATUS<>"L  "
			If !QDZ->(DbSeek( QDH->QDH_FILIAL + QDH->QDH_DOCTO + QDH->QDH_RV ))
				If lQadComp //QAD - Compartilhado
					#IFDEF TOP
						If TcSrvType() <> "AS/400"		
							cQuery :="SELECT DISTINCT QAA.QAA_MAT,QAA.QAA_CC,QAA.QAA_FILIAL "
							cQuery +="FROM " + RetSqlName("QAA")+" QAA "
							cQuery +="WHERE "                             
							cQuery +="QAA.QAA_CC='"+QDH->QDH_DEPTOD+"' AND "
							cQuery +="QAA.QAA_DISTSN = '1' AND "         				
							cQuery += QA_FilSitF(.T.,.T.) + " AND "
							cQuery +=" QAA.D_E_L_E_T_ <> '*' " 
				
							If Upper(TcGetDb()) $ "ORACLE.INFORMIX"
								cQuery += " ORDER BY 1"
							Else
								cQuery += " ORDER BY " + SqlOrder("QAA_FILIAL")
							Endif
								
							cQuery := ChangeQuery(cQuery)
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPQAA",.T.,.T.)
				
							DbGotop()
							While TMPQAA->(!Eof())
								If !QDZ->(DbSeek(QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV+TMPQAA->QAA_CC+TMPQAA->QAA_MAT+TMPQAA->QAA_FILIAL))
									RecLock( "QDZ",.T.)
									QDZ->QDZ_FILIAL := QDH->QDH_FILIAL
									QDZ->QDZ_DOCTO  := QDH->QDH_DOCTO
									QDZ->QDZ_RV     := QDH->QDH_RV
									QDZ->QDZ_FILMAT := TMPQAA->QAA_FILIAL
									QDZ->QDZ_DEPTO  := TMPQAA->QAA_CC
									QDZ->QDZ_MAT	:= TMPQAA->QAA_MAT
									QDZ->QDZ_DIGITA	:= "2"
									MsUnLock()
									FKCOMMIT()				
								Endif
			     				TMPQAA->(DbSkip())                         
			         		Enddo
							TMPQAA->(DbCLOSEAREA())										
							DbSelectArea("QDH")
						Else		
					#ENDIF	
							cIndex := CriaTrab(Nil,.F.)
							cQuery :=  'QAA_CC == "'+QDH->QDH_DEPTOD+'" .AND. QAA_DISTSN == "1" .AND. '+QA_FilSitF(.F.,.T.)
							IndRegua("QAA",cIndex,QAA->(IndexKey()),,cQuery) 
							QAA->(DbGotop())
							While QAA->(!EOF())
								If !QDZ->(DbSeek(QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV+QAA->QAA_CC+QAA->QAA_MAT+QAA->QAA_FILIAL))
									RecLock( "QDZ",.T.)
									QDZ->QDZ_FILIAL := QDH->QDH_FILIAL
									QDZ->QDZ_DOCTO  := QDH->QDH_DOCTO
									QDZ->QDZ_RV     := QDH->QDH_RV
									QDZ->QDZ_FILMAT := QAA->QAA_FILIAL
									QDZ->QDZ_DEPTO  := QAA->QAA_CC
									QDZ->QDZ_MAT	:= QAA->QAA_MAT
									QDZ->QDZ_DIGITA	:= "2"
									MsUnLock()
									FKCOMMIT()				
								Endif
								QAA->(DbSkip())
							EndDo
							RetIndex("QAA")
							QAA->(DbClearFilter())
							cIndex += OrDbagExt()
							fErase(cIndex) 
							DbSelectArea("QDH")
					#IFDEF TOP		
						Endif
					#ENDIF                         
				Else
					QAA->(DbSetOrder(2))
					IF QAA->(DBSEEK(QDH->QDH_FILDEP+QDH->QDH_DEPTOD))
						While QAA->(!Eof()) .And. QAA->QAA_FILIAL+QAA->QAA_CC == QDH->QDH_FILDEP+QDH->QDH_DEPTOD
							If QA_SitFolh() .And. QAA->QAA_DISTSN == "1"
								If !QDZ->(DbSeek(QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV+QAA->QAA_CC+QAA->QAA_MAT+QAA->QAA_FILIAL))
									RecLock( "QDZ",.T.)
									QDZ->QDZ_FILIAL := QDH->QDH_FILIAL
									QDZ->QDZ_DOCTO  := QDH->QDH_DOCTO
									QDZ->QDZ_RV     := QDH->QDH_RV
									QDZ->QDZ_FILMAT := QAA->QAA_FILIAL
									QDZ->QDZ_DEPTO  := QAA->QAA_CC
									QDZ->QDZ_MAT	:= QAA->QAA_MAT
									QDZ->QDZ_DIGITA	:= "2"
									MsUnLock()
									FKCOMMIT()
								Endif
							EndIf
							QAA->(DbSkip())
						Enddo
					Endif
				Endif		
		    Endif
	    Endif
		QDH->(DbSkip())
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Compatibilza a tabela de normas e o campo Doc Sigiloso                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If AliasInDic("QDV",.F.)
		DbSelectArea("QDH")
		UPdSet01(RecCount())
		DbSetOrder(1)
		DbGotop()
		While QDH->(!Eof()) .And. QDH->QDH_FILIAL==xFilial("QDH") 
		    UpdInc01(cTexto+" QDV",.T.)   
		    dbSelectArea("QDV")
		    dbSetOrder(1)
		    If !DbSeek(xFilial("QDV")+QDH->QDH_DOCTO+QDH->QDH_RV+QDH->QDH_NORMA)
				RecLock("QDV",.T.)                           
				Replace QDV->QDV_FILIAL	With xFilial("QDV")  
				Replace QDV->QDV_DOCTO 	With QDH->QDH_DOCTO   
				Replace QDV->QDV_RV		With QDH->QDH_RV   			
				Replace QDV->QDV_NORMA	With QDH->QDH_NORMA   
				MsUnLock()
			EndIf
			If lExQDH
				If Empty(Alltrim(QDH->QDH_SIGILO))	
					RecLock("QDH",.F.)
					QDH->QDH_SIGILO := "2"
					MsUnLock()			
				EndIf
			Endif
			IncProc(STR0003)
			QDH->(dbSkip())
		EndDo 
	Endif
Endif

Return

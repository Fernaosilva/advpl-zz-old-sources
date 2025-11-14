#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMNT20 ³ Autor ³Felipe Nathan Welter   ³ Data ³ 14/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update para correcao na estrutura padrao (STC)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³ Corresponde ao update UPDMNT82 na ver10                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT20()
	Local cModulo := "MNT" 
	Local bPrepar := {|| fMNT20INI() }
	Local nVersao := 01
	Local bFinish := {|| fMNT20FIM() }
	Local bVerEmp := {|| fMNT20PRE()}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fMNT20INI  ³Autor ³Felipe Nathan Welter   ³ Data ³ 15/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT20                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT20INI()	
	
	Local lGFrota := NGVERUTFR()
	
	aSX2 := {}
	aSX3 := {}
	aSXB := {}
	aSIX := {}
	aSX7 := {}
	aSX9 := {}
	aHelp:= {}
	aSx3Alter := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSix,{	'STC','1',	'TC_FILIAL+TC_CODBEM+TC_COMPONE+TC_TIPOEST+TC_LOCALIZ+TC_SEQRELA',;
									'Bem + Componente + Tipo + Localizacao + Sequencia',;
									'Bem + Componente + Tipo + Localizacao + Sequencia',;
									'Bem + Componente + Tipo + Localizacao + Sequencia',"S","S"})
	aAdd(aSix,{	'STC','5',	'TC_FILIAL+TC_CODBEM+TC_TIPMOD+TC_COMPONE+TC_TIPOEST+TC_LOCALIZ+TC_SEQRELA',;
									'Bem + Tipo Modelo + Componente + Tipo + Localizacao + Sequencia',;
									'Bem + Tipo Modelo + Componente + Tipo + Localizacao + Sequencia',;
									'Bem + Tipo Modelo + Componente + Tipo + Localizacao + Sequencia',"S","S"})
	aAdd(aSix,{	'STC','7',	'TC_FILIAL+TC_SEQSUP+TC_SEQRELA',;
									'Seq.Superior + Sequencia',;
									'Seq.Superior + Sequencia',;
									'Seq.Superior + Sequencia',"S","S"})
									
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	dbSelectArea("SX2")
	dbSetOrder(01)
	dbSeek("STC")
	
	If lGFrota
		aAdd(aSX2,{SX2->X2_CHAVE, SX2->X2_PATH, SX2->X2_NOME, SX2->X2_NOMESPA, SX2->X2_NOMEENG, SX2->X2_MODO,;
					 'TC_FILIAL+TC_CODBEM+TC_TIPMOD+TC_COMPONE+TC_TIPOEST+TC_LOCALIZ+TC_SEQRELA'})
	Else
		aAdd(aSX2,{SX2->X2_CHAVE, SX2->X2_PATH, SX2->X2_NOME, SX2->X2_NOMESPA, SX2->X2_NOMEENG, SX2->X2_MODO,;
					 'TC_FILIAL+TC_CODBEM+TC_COMPONE+TC_TIPOEST+TC_LOCALIZ+TC_SEQRELA'})
	EndIf

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aSX3,{	'STC',Nil,'TC_SEQSUP','C',05,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0822,STR0822,STR0822,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Seq.Superior"
					STR0823,STR0823,STR0823,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Sequencia Superior"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSx3Alter,{"STC",'TC_SEQRELA',"X3_TAMANHO",05})
					
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aHelp,{'TC_SEQSUP',STR0824})
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fMNT20FIM  ³Autor  ³ Felipe Nathan Welter ³ Data ³ 15/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que faz alteracoes finais no dicionario              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT20                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT20FIM()
	
	Local cPerg, cFil, cFam, cSeqSup, aArea
	Private cSeq, aStruct := {}, nNivel := 1
	
	Private lGFrota := NGVERUTFR()

	
	cSeq := Replicate('0',TAMSX3("TC_SEQRELA")[1]-1)+'1'
	
	dbSelectArea("STC")
	Set Filter To STC->TC_TIPOEST == "F"
	
	If lGFrota
		dbSetOrder(05)
	Else
		dbSetOrder(01)
	EndIf
	
	dbGoTop()
	
	NGUpdObserv(Replicate('-',61))
	NGUpdObserv(STR0825)  //"Atualização das estruturas padrão:"
	
	If Eof()
		NGUpdObserv(STR0826)  //"Nenhum registro foi atualizado."
	EndIf
	
	While STC->(!Eof())
		
		//se codbem nao eh componente, eh pai da estrutura
		
		cFil := STC->TC_FILIAL
		cFam := STC->TC_CODBEM
		cMod := STC->TC_TIPMOD
		lPai := .F.
		
		While !Eof() .And. cFil == STC->TC_FILIAL .And. cFam == STC->TC_CODBEM .And.;
				If(lGFrota,cMod == STC->TC_TIPMOD,.T.)
			
			aStruct := {}
			aArea := STC->(GetArea())
			If Len(AllTrim(STC->TC_SEQRELA)) != 5
			
				//verifica se item eh pai da estrutura
				dbSetOrder(03)
				If dbSeek(cFil + cFam)
					While !Eof() .And. cFil == STC->TC_FILIAL .And. cFam == STC->TC_COMPONE
						lPai := lPai .Or. If(lGFrota,(cMod != STC->TC_TIPMOD),.F.) 
						STC->(dbSkip())
					EndDo
				Else
					lPai := .T.
				EndIf                                              	
				RestArea(aArea) 
				
				//atribui codigos a toda a estrutura, a partir do pai
				If lPai
					RecLock("STC",.F.)
					STC->TC_SEQRELA := cSeq
					MsUnLock("STC")
					
					If Len(aStruct) >= nNivel
						aStruct[nNivel] := STC->TC_CODBEM
					Else
						aAdd(aStruct,STC->TC_CODBEM)
					EndIf
					
					NGUpdObserv(STR0827+AllTrim(STC->TC_CODBEM)+" - "+AllTrim(STC->TC_COMPONE)+;  //"Componente: "
									" ("+AllTrim(TC_LOCALIZ)+") / "+AllTrim(STC->TC_TIPMOD))
					
					cSeqSup := cSeq
					cSeq := If(FindFunction("Soma1Old"),Soma1Old(cSeq),Soma1(cSeq))
					fGrvComp(cFil,STC->TC_COMPONE,cMod,cSeqSup,nNivel+1)
				EndIf
			EndIf
			
			RestArea(aArea)
			STC->(dbSkip())
		EndDo
		
	EndDo
	
	dbSelectArea("STC")
	Set Filter To
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fGrvComp   ³Autor  ³ Felipe Nathan Welter ³ Data ³ 15/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Grava sequencia superior para os componentes (recursivo)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cFil - Filial da estrutura                                ³±±
±±³          ³2.cFam - Codigo da familia (TC_CODBEM)                      ³±±
±±³          ³3.cMod - Tipo modelo da estrutura                           ³±±
±±³          ³4.cSeqS - Sequencia do nivel superior                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³fMNT20FIM                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGrvComp(cFil,cFam,cMod,cSeqS,nNiv)
	
	Local aArea, aAreaSTC := STC->(GetArea())
	
	dbSetOrder(05)
	dbSeek(cFil + cFam)
	While !Eof() .And. cFil == STC->TC_FILIAL .And. cFam == STC->TC_CODBEM .And.;
			If(lGFrota,cMod == STC->TC_TIPMOD,.T.)
		
		If Len(aStruct) >= nNiv
			aStruct[nNiv] := STC->TC_CODBEM
		Else
			aAdd(aStruct,STC->TC_CODBEM)
		EndIf
		
		nPos := aSCan(aStruct,{|x| x == STC->TC_COMPONE})
		
		If nPos > 0 //nao permite a inclusao de um subnivel com mesmo codigo de componente ja utilizado
			STC->(dbSkip())
			Loop
		EndIf
		
		If Empty(STC->TC_SEQSUP)
			RecLock("STC",.F.)
			STC->TC_SEQRELA := cSeq
			STC->TC_SEQSUP  := cSeqS
			MsUnLock("STC")
			
			NGUpdObserv(STR0827+AllTrim(STC->TC_CODBEM)+" - "+AllTrim(STC->TC_COMPONE)+;  //"Componente: "
							" ("+AllTrim(TC_LOCALIZ)+") / "+AllTrim(STC->TC_TIPMOD))
			
			cSeqS2 := cSeq
			cSeq := If(FindFunction("Soma1Old"),Soma1Old(cSeq),Soma1(cSeq))
			aArea := STC->(GetArea())
			
			dbSetOrder(01)
			cCompn := STC->TC_COMPONE
			If dbSeek(cFil + cCompn)
				fGrvComp(cFil,cCompn,cMod,cSeqS2,nNiv+1)
			EndIf
			
			RestArea(aArea)
		Else
			aSTC := {STC->TC_FILIAL, STC->TC_CODBEM, STC->TC_COMPONE, STC->TC_SEQRELA, STC->TC_TIPOEST,;
						STC->TC_LOCALIZ, STC->TC_MANUATI, STC->TC_OBRIGAT, STC->TC_CONTADO, STC->TC_DATAINI,;
						STC->TC_SEQUENC, STC->TC_TIPMOD, STC->TC_DESMOD, STC->TC_SEQSUP}
			RecLock("STC",.T.)
			STC->TC_FILIAL  := aSTC[01]
			STC->TC_CODBEM  := aSTC[02]
			STC->TC_COMPONE := aSTC[03]
			STC->TC_SEQRELA := cSeq
			STC->TC_TIPOEST := aSTC[05]
			STC->TC_LOCALIZ := aSTC[06]
			STC->TC_MANUATI := aSTC[07]
			STC->TC_OBRIGAT := aSTC[08]
			STC->TC_CONTADO := aSTC[09]
			STC->TC_DATAINI := aSTC[10]
			STC->TC_SEQUENC := aSTC[11]
			STC->TC_TIPMOD  := aSTC[12]
			STC->TC_DESMOD  := aSTC[13]
			STC->TC_SEQSUP  := cSeqS
			MsUnLock("STC")
			NGUpdObserv(STR0827+AllTrim(STC->TC_CODBEM)+" - "+AllTrim(STC->TC_COMPONE)+;  //"Componente: "
							" ("+AllTrim(TC_LOCALIZ)+") / "+AllTrim(STC->TC_TIPMOD)+STR0828)  //" (inclusão)"
			cSeqS2 := cSeq
			cSeq := If(FindFunction("Soma1Old"),Soma1Old(cSeq),Soma1(cSeq))
			aArea := STC->(GetArea())
			
			dbSetOrder(01)
			cCompn := STC->TC_COMPONE
			If dbSeek(cFil + cCompn)
				fGrvComp(cFil,cCompn,cMod,cSeqS2,nNiv+1)
			EndIf
		EndIf
		
		STC->(dbSkip())
		
	EndDo
	
	aDel(aStruct,Len(aStruct))
	aSize(aStruct,Len(aStruct)-1)
	
	RestArea(aAreaSTC)
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fMNT20PRE  ³Autor  ³ Felipe Nathan Welter ³ Data ³ 15/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se é possível executar o update                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT20                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT20PRE(cFil,cFam,cMod,cSeqS)
	
	Local lOk := NGCADICBASE('TC_SEQSUP','A','STC',.F.)
	
	If lOk
		dbSelectArea("STC")
		dbSetOrder(01)
		dbGoTop()
		While !Eof()
			If STC->TC_TIPOEST == 'F' .And. Len(AllTrim(STC->TC_SEQRELA)) != 5  //ajuste de base
				lOk := .F.
				Exit
			EndIf
			STC->(dbSkip())
		EndDo
	EndIf
	
	//nao permite a execucao do update se ja foi executado, para
	//que nao renumere as sequencias TC_SEQRELA e TC_SEQSUP
	If IsInCallStack("NGCRIAUPD")
		If lOk
			NGUpdObserv(STR0829,.F.)  //"Update já foi executado."
		EndIf
	EndIf
	
Return !lOk

#INCLUDE "PROTHEUS.CH"
#INCLUDE "TRMM010.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TRMM010  ³ Autor ³ Mauro Sergio Testoni    ³ Data ³ 10/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento de Necessidades de Treinamento                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TRMM010(void)                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mensal                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS   ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson G.R.³27/05/04³xxxxxx  ³Tratam. Cargo do Funcionario - fGetCargo()³±±
±±³Emerson G.R.³22/06/04³071935  ³Correcao na busca de cargo por C.C.	    ³±±
±±³Eduardo Ju  ³13/06/07³110259  ³Acerto no processa// conforme Filial.     ³±±  
±±³Joeudo S.F  ³03/12/07³137096  ³Implementacao de nova rotina de 		    ³±±  
±±³			   ³--------³------  ³processamento tNewProcess   			    ³±±  
±±³Andreia     ³29/12/08³83942008³ Chamada da nova regua de processamento   ³±±
±±³            ³        ³        ³ para versoes posteriores a "R1.1".       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador  ³ Data     ³ FNC            ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Rogerio R.   ³29/07/2009³00000018269/2009³Compatibilizacao dos fontes para aumento do³±±
±±³             ³          ³                ³campo filial e gestão corporativa.         ³±± 
±±³Glaucia M.	³18/07/2011³00000017072/2011³Readequacao das telas para diversas        ³±±
±±³			    ³          ³TDIEHQ			³resolucoes.							    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TRMM010
Local aSays		:= {}
Local aButtons	:= {} 				//<== arrays locais de preferencia
Local nOpca 	:= 0
                      
Local cFunction		:= "TRMM010"
Local bProcess	  	:= {|oSelf| Trm010Processa(oSelf)}
Local cDescription	:= OemToAnsi(STR0002) + Space(1) + OemToAnsi(STR0003)   //"Este programa tem como objetivo verificar a necessidade de"###"treinamento comparando Cursos do Cargo x Cursos do Funcionario."
Local cPerg         := "TRM010"   
Private cCadastro  	:= OemToAnsi(STR0001)		//"Necessidade de Treinamento"
Private nSavRec		:= 0
                 
tNewProcess():New(cFunction,cCadastro,bProcess,cDescription,cPerg)

dbSelectArea("RA1") 
dbSetOrder(1)

dbSelectArea("RA3") 
dbSetOrder(1)   

dbSelectArea("RA4") 
dbSetOrder(1)   

dbSelectArea("RA5")
dbSetOrder(1)

dbSelectArea("RAL") 
dbSetOrder(1)

dbSelectArea("SRA")
dbSetOrder(1)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TRM010Proc³ Autor ³ Mauro Sergio Testoni  ³ Data ³ 10/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento de Necessidades de Treinamento               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TRMM010(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mensal                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Trm010Processa(oSelf)
Local cCargo		:= ""
Local cCC			:= ""
Local cFuncao		:= ""
Local aCursos   	:= {}
Local aNecess   	:= {}
Local Nc			:= 0	
Local aMesseng  	:= {}
Local cAcessaSRA  	:= &("{ || " + ChkRH(FunName(),"SRA","2") + "}")
Local cAcessaRA4  	:= &("{ || " + ChkRH(FunName(),"RA4","2") + "}")
Local cAcessaRA5  	:= &("{ || " + ChkRH(FunName(),"RA5","2") + "}")
Local lNecess		:= .T.
Local cChave		:= ""
Local cRA5			:= "" 
Local nTamCC		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando as Perguntas 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOrdem      := MV_PAR01 	// Ordem de Processamento
cFilDe		:= MV_PAR02		// Filial De
cFilAte 	:= MV_PAR03		// Filial Ate
cCcDe		:= MV_PAR04		// Centro de Custo De
cCcAte		:= MV_PAR05		// Centro de Custo Ate
cMatDe 		:= MV_PAR06		// Matricula De
cMatAte		:= MV_PAR07		// Matricula Ate
cFunDe      := MV_PAR08 	// Funcao De
cFunAte     := MV_PAR09 	// Funcao Ate
cCarDe 		:= MV_PAR10		// Cargo De
cCarAte		:= MV_PAR11		// Cargo Ate

dbSelectArea("SRA")
dbGoTop()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar no Primeiro Func. Selecionado                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOrdem == 1
	dbSetOrder(1)
	dbSeek(cFilDe+cMatDe,.T.)
ElseIf nOrdem == 2
	dbSetOrder(2)
	dbSeek(cFilDe+cCcDe+cMatDe,.T.)
ElseIf nOrdem == 3
	dbSetOrder(7)
	dbSeek(cFilDe+cFunDe,.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Regua Processamento	                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  
oSelf:SetRegua1(SRA->(RecCount()))
oSelf:SaveLog(STR0001 + " - " + STR0006)	//"Inicio do Processamento"

While ! Eof()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Move Regua Processamento	                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
	oSelf:IncRegua1(STR0005) //"Verificando necessidade"   
   	oSelf:SetRegua2(1)	     
	oSelf:IncRegua2(SRA->RA_NOME)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste controle de acessos e filiais validas				 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !(SRA->RA_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRA)
       dbSkip()
       Loop
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste o De / Ate  nOrdem = 1-Matricula / 2-Centro Custo   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF nOrdem == 1
		If Eof() .Or. (SRA->RA_FILIAL + SRA->RA_MAT > cFilAte + cMatAte )
			Exit
		Endif
	ElseIf nOrdem == 2
		If Eof() .Or. (SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT > cFilAte + cCcAte + cMatAte)
			Exit
		Endif
	ElseIf nOrdem == 3
		If Eof() .Or. (SRA->RA_FILIAL + SRA->RA_CODFUNC  > cFilAte + cFunAte)
			Exit
		Endif
	Endif

	cCargo 	:= fGetCargo(SRA->RA_MAT,SRA->RA_FILIAL)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste os Parametros 										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	SRA->RA_SITFOLH == "D" 	.Or. ;
		SRA->RA_MAT 	< cMatDe 	.Or. SRA->RA_MAT 		> cMatAte 	.Or.;
		SRA->RA_CC 		< cCcDe 	.Or. SRA->RA_CC 		> cCCAte 	.Or.;		
		SRA->RA_CODFUNC	< cFunDe 	.Or. SRA->RA_CODFUNC	> cFunAte	.Or.;
		cCargo			< cCarDe	.Or. cCargo				> cCarAte

		dbSelectArea("SRA")
		dbSkip()
		Loop
	Endif		

	cCC		:= SRA->RA_CC          
	cRA5	:= "RA5->RA5_FILIAL+RA5->RA5_CARGO+RA5->RA5_CC"
	nTamCC	:= TamSX3("RA_CC")[1]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carregar os Cursos do Cargo em Array para Comparacao         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCursos := {}
	dbSelectArea("SQ3")
	dbSetOrder(1)
	cFil := xFilial("SQ3", SRA->RA_FILIAL)
	If dbSeek(cFil+cCargo+cCC)
		cChave 	:= cCargo+cCC 
	Else
		cChave	:= cCargo+Space(nTamCC)
	EndIf
	
	dbSelectArea("RA5")
	dbSetOrder(2)
	cFil := xFilial("RA5", SRA->RA_FILIAL)	
	cChave 	:= cFil+cChave
	
	dbSeek(cChave)
	While !Eof() .And. cChave == &cRA5

	    If !Eval(cAcessaRA5)
	       dbSkip()
	       Loop
	    EndIf

		Aadd(aCursos,{RA5->RA5_CURSO,RA5->RA5_HORAS,RA5->RA5_VALIDA,RA5->RA5_NOTA,RA5->RA5_FREQUE,RA5->RA5_EFICAC})
		dbSkip()
	Enddo	

	cFuncao := SRA->RA_CODFUNC
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carregar os Cursos da Funcao em Array para Comparacao        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("RAL") 
	cFil := xFilial("RAL", SRA->RA_FILIAL)	
	dbSeek(cFil+cFuncao)
	
	While ! Eof() .And. cFil+cFuncao == RAL->RAL_FILIAL+RAL->RAL_FUNCAO
	
	    If !Eval(cAcessaRA5)
	       dbSkip()
	       Loop
	    EndIf

		Aadd(aCursos,{RAL->RAL_CURSO,RAL->RAL_HORAS,RAL->RAL_VALIDA,RAL->RAL_NOTA,RAL->RAL_FREQUE,RAL->RAL_EFICAC})
		dbSkip()
	Enddo	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verificar Cursos do Cargo com Cursos do Fucnionario          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNecess := {} 
	For nC := 1 To Len(aCursos)
		
		lNecess	:= .T.
			
		dbSelectArea("RA4")
		dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+aCursos[nC,1] )
		If ! Eof()
			While ! Eof() .And. SRA->RA_FILIAL+SRA->RA_MAT+aCursos[nC,1] == RA4->RA4_FILIAL+RA4->RA4_MAT+RA4->RA4_CURSO
		    	If !lNecess
		    		dbSkip()
		    		Loop
		    	EndIf
		    	
			    If !Eval(cAcessaRA4)
			       dbSkip()
			       Loop
		    	EndIf

				IF	RA4->RA4_HORAS 	< aCursos[nC,2] .Or.;
					RA4->RA4_NOTA 	< aCursos[nC,4] .Or.;
					RA4->RA4_PRESEN	< aCursos[nC,5] .Or.;
					RA4->RA4_EFICAC	< aCursos[nC,6] .Or.;
					(!Empty(RA4->RA4_VALIDA) .And. RA4->RA4_VALIDA < dDataBase)
				 
				 	lNecess := .T.
				Else
					lNecess := .F.
				Endif
				
				dbSelectArea("RA4")
				dbSkip()
			Enddo	
				
		Else
			lNecess := .T.
		Endif	

		If lNecess
			Aadd(aNecess,aCursos[nC,1])
		EndIf		
		
	Next nC

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar as Necessides de Treinamento na Solicitacao           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aNecess) > 0

		For Nc := 1 To Len(aNecess)
			dbSelectArea("RA3")
			If ! dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+aNecess[Nc])
				RecLock("RA3",.T.)
					RA3->RA3_FILIAL := SRA->RA_FILIAL
					RA3->RA3_MAT    := SRA->RA_MAT
					RA3->RA3_CURSO  := aNecess[nC]
					RA3->RA3_RESERV := "S"
					RA3->RA3_DATA   := dDataBase
				MsUnlock()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega array para envio de e-mail              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("RA1")
				dbSetOrder(1)
				cDesCurso:= Iif(dbSeek(xFilial("RA1")+aNecess[nC]),RA1->RA1_DESC," ")
				Aadd(aMesseng, {SRA->RA_MAT +" - "+ SRA->RA_NOME, aNecess[nC] +" - "+ cDesCurso})
							
				dbSelectArea("RA3")

			Endif		
		Next nC
	Endif
	
	dbSelectArea("SRA")
	dbSkip()
EndDo

oSelf:SaveLog(STR0001 + " - " + STR0007)	//"Término do Processamento"

If Len(aMesseng) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia e-mail do Evento 013                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fMontaMail("013",aMesseng)
EndIf

dbSelectArea("SRA")
dbSetOrder(1)
dbGoTop()

Return Nil

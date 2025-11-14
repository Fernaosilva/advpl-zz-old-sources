#INCLUDE "CSAM080.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CSAM080	³ Autor ³ Cristina Ogura		³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza aumento programado do funcionario.                ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristina    ³29.08.01³xxxxxx³Incluido o campo de RB7_DTPROC para salvar³±±
±±³            ³        ³xxxxxx³a data que realmente foi atualizado o aum.³±±
±±³Emerson G.R.³15/01/02³xxxxxx³Testar Param. Filial (Compart./Exclusivo).³±±
±±³Andreia     ³29/03/05³073985³Tratamento dos campos R7_CARGO,R7_DESCCAR ³±± 
±±³            ³        ³      ³para gravar o cargo no historico salarial.³±± 
±±³Andreia     ³24/08/05³085118³Tratamento do campo R3_ANTEAUM para arma- ³±± 
±±³            ³        ³      ³zenar o salario de base para dissidio no  ³±± 
±±³            ³        ³      ³historico salarial.                       ³±± 
±±³Silvia      ³31/10/06³111816³Atualizacao da tabela Trajetoria Laboral. ³±±   
±±³Claudinei S.³15/12/11³032308³PE GPALTSAL na funcao Cs080Processa para  ³±± 
±±³            ³        ³TEENJP³usuario preencher tab. personalizada.     ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CSAM080()
Local nOpca := 0
Local oDlg
Local aRegs:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

Private cCadastro := OemtoAnsi(STR0001)//"Atualizacao salarios dos funcionarios"

Pergunte("CSM080",.F.)

AADD(aSays,OemToAnsi(STR0002) ) //"Este programa atualiza o salario dos funcionarios conforme o aumento programado"
AADD(aButtons, { 5,.T.,{|| Pergunte("CSM080",.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(Cs080OK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa({|lEnd| Cs080Processa()})	// Chamada do Processamento
EndIf     

dbSelectArea("RB7")
dbSetOrder(1)
dbGotop()   

Return Nil
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cs080Processa ³ Autor ³ Cristina Ogura   ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs080Processa()                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAM080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs080Processa()
Local cAcessaRB7:= &("{ || " + ChkRH(FunName(),"RB7","2") + "}")
Local cFilDe, cFilAte
Local cMatDe, cMatAte
Local cCCDe, cCCAte
Local cFuncDe, cFuncAte
Local dPerDe, dPerAte
Local cInicio, cFim
Local cFil
Local cDescCar 	:= ""
Local cKey			:= ''				// variavel com os valores das chaves. (variavel para getdados da tabela RCP)
Local aArea	
Local nLoops		:= 0
Local nLoop			:= 0
Local lGpAltSal		:= ExistBlock( "GPALTSAL" )

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis de Acesso do Usuario                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cAcessaSRA	:= &( " { || " + ChkRH( "GPER200" , "SRA" , "2" ) + " } " ) 
Private aSraHeader 	:= {}
Private aSraVirtual	:= {}
Private aSraVisual 	:= {}
Private aSraCols		:= {}
Private aSraFields	:= {}
Private nSraUsado	:= 0.00 			// variavel que retorna a quantidade de campos da tabela. (variavel para getdados da tabela RCP)
Private aHeaderRCP:= {}					// vetor com o cabecalho da GetDados RCP. (variavel para getdados da tabela RCP)
Private nPosRCP		:= 0
Private aModTraj	:= {}
Private aRCPCols		:= {}				// vetor com as colunas da GetDados RCP. (variavel para getdados da tabela RCP)
Private aRCPColsAnt	:= {}				// vetor com as colunas da GetDados RCP. (variavel para getdados da tabela RCP)
Private aSvSraCols	:= {}
Private aSraColsRec	:= {}				// vetor que contem os Recnos da tabela. (variavel para getdados da tabela RCP)
Private aTotRegs:= array(19)
Private lLog   := .F.
Private aLog	:=	{}
Private aTitle	:= 	{} 

aFill(aTotRegs,0)     

// mv_par01		- Filial De
// mv_par02		- Filial Ate
// mv_par03		- Matricula De
// mv_par04		- Matricula Ate
// mv_par05		- Centro Custo De
// mv_par06		- Centro Custo Ate
// mv_par07		- Funcao De
// mv_par08		- Funcao Ate
// mv_par07		- Periodo De
// mv_par08		- Periodo Ate

Pergunte("CSM080",.F.)

// Variaveis da pergunte
cFilDe	:= mv_par01
cFilAte	:= mv_par02
cMatDe	:= mv_par03
cMatAte	:= mv_par04
cCCDe	:= mv_par05
cCCAte	:= mv_par06
cFuncDe	:= mv_par07
cFuncAte:= mv_par08
dPerDe	:= mv_par09
dPerAte	:= mv_par10

// Validando os dados da pergunte
If 	Empty(dPerDe) .Or. Empty(dPerAte)
	Help("",1,"CS080DATA")		//Data do periodo em branco
	Return Nil
EndIf

If 	dPerDe > dPerAte
	Help("",1,"CS080MAIOR")		//Data do periodo de esta maior que a data do periodo ate
	Return Nil
EndIf

// Filial De
cInicio	:="RB7->RB7_FILIAL"
cFim	:= cFilAte

dbSelectArea("RB7")
dbSetOrder(1)
cFil := If(xFilial("RB7") == "  ",xFilial("RB7"),cFilDe)

dbSeek(cFil,.T.)

ProcRegua(RB7->(RecCount()))

While !Eof() .And. &cInicio <= cFim      

	If 	RB7->RB7_MAT < cMatDe 	.Or.;
		RB7->RB7_MAT > cMatAte	.Or.;
		RB7->RB7_DATALT < dPerDe .Or.;
		RB7->RB7_DATALT > dPerAte .Or.;
		RB7->RB7_ATUALI == "S"
		dbSkip()
		Loop
	EndIf	
	
	If !Eval(cAcessaRB7)
		dbSkip()  
		Loop
	EndIf

	dbSelectArea("SRA")
	dbSetOrder(1)
	If dbSeek(RB7->RB7_FILIAL+RB7->RB7_MAT)
	
		If	SRA->RA_SITFOLH == "D" .Or.;
		  	SRA->RA_CC < cCCDe		.Or.;
			SRA->RA_CC > cCCAte		.Or.;
			SRA->RA_CODFUNC < cFuncDe .Or.;
			SRA->RA_CODFUNC > cFuncAte
			dbSelectArea("RB7")			
			dbSkip()
			Loop
		EndIf		                                     
	
		IncProc(SRA->RA_FILIAL+SRA->RA_MAT+"-"+SRA->RA_NOME)
	
		// Busca descricao da funcao do funcionario
		cFun := DescFun(SRA->RA_CODFUNC,SRA->RA_FILIAL)
		cDescCar:= ""
		If SQ3->( dbSeek(xFilial("SQ3")+SRA->RA_CARGO+SRA->RA_CC)) .or. SQ3->( dbSeek(xFilial("SQ3")+SRA->RA_CARGO))
			cDescCar := SQ3->Q3_DESCSUM
	   	EndIf
		// Verifica Ja Teve Alteracao Se Nao Grava Anterior Na Primeira 
		dbSelectArea("SR7")
		If !dbSeek(SRA->RA_FILIAL+SRA->RA_MAT)
			// Grava o Salario Anterior Quando Nao Existir Alteracao (SR7)  
			RecLock("SR7",.T.,.T.)
				SR7->R7_FILIAL   := SRA->RA_FILIAL
				SR7->R7_MAT      := SRA->RA_MAT
				SR7->R7_DATA     := SRA->RA_ADMISSA
				SR7->R7_TIPO     := "001"
				SR7->R7_FUNCAO   := SRA->RA_CODFUNC
				SR7->R7_DESCFUN  := cFun
				SR7->R7_TIPOPGT  := SRA->RA_TIPOPGT
				SR7->R7_CATFUNC  := SRA->RA_CATFUNC  
				SR7->R7_USUARIO  := STR0003		//"Sistema"
	   		If SR7->( Type("R7_CARGO") ) # "U"
			   	SR7->R7_CARGO   := SRA->RA_CARGO
		   	EndIf
				If SR7->( Type("R7_DESCCAR") ) # "U"
					SR7->R7_DESCCAR	:= cDescCar
				EndIf
			MsUnLock()
		
			// Grava o Salario Anterior Quando Nao Existir Alteracao (SR3) 
			dbSelectArea("SR3")
			RecLock("SR3",.T.,.T.)
				SR3->R3_FILIAL   := SRA->RA_FILIAL
				SR3->R3_MAT      := SRA->RA_MAT                       	
				SR3->R3_DATA     := SRA->RA_ADMISSA
				SR3->R3_PD       := "000"
				SR3->R3_DESCPD   := STR0004			//"SALARIO BASE"
				SR3->R3_VALOR    := SRA->RA_SALARIO
				SR3->R3_TIPO     := "001"
				If SR3->( Type("R3_ANTEAUM") ) # "U"
					SR3->R3_ANTEAUM := SRA->RA_ANTEAUM
				EndIf
			MsUnLock()
	    EndIf
    
		// Atualizando SR7 - Alteracao Salarial                         
		dbSelectArea("SR7")
		If 	dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(RB7->RB7_DATALT) + RB7->RB7_TPALT)
			RecLock("SR7",.F.,.T.)
		Else
			RecLock("SR7",.T.,.T.)
		EndIf
	
		// Busca descricao da funcao do funcionario
		cFun := DescFun(RB7->RB7_FUNCAO,SRA->RA_FILIAL)
	
		SR7->R7_FILIAL   := SRA->RA_FILIAL
		SR7->R7_MAT      := SRA->RA_MAT
		SR7->R7_DATA     := RB7->RB7_DATALT
		SR7->R7_TIPO     := RB7->RB7_TPALT
		SR7->R7_FUNCAO   := RB7->RB7_FUNCAO
		SR7->R7_DESCFUN  := cFun			
		SR7->R7_TIPOPGT  := SRA->RA_TIPOPGT
		SR7->R7_CATFUNC  := RB7->RB7_CATEG
		SR7->R7_USUARIO  := SubStr(cUsuario,7,15)
	   	If SR7->( Type("R7_CARGO") ) # "U" 
		   	SR7->R7_CARGO   := SRA->RA_CARGO
	   	EndIf
			If SR7->( Type("R7_DESCCAR") ) # "U" 
				SR7->R7_DESCCAR	:= cDescCar
			EndIf
		MsUnLock()
			
		// Atualizando SR3 - Alteracao Salarial                         
		dbSelectArea("SR3")
		If 	dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(RB7->RB7_DATALT) + RB7->RB7_TPALT )
			RecLock("SR3",.F.,.T.)
		Else
			RecLock("SR3",.T.,.T.)
		EndIf
		SR3->R3_FILIAL	:= SRA->RA_FILIAL
		SR3->R3_MAT  	:= SRA->RA_MAT
		SR3->R3_DATA  	:= RB7->RB7_DATALT
		SR3->R3_PD 		:= "000"
		SR3->R3_DESCPD	:= STR0004				//"SALARIO BASE"
		SR3->R3_VALOR	:= RB7->RB7_SALARI
		SR3->R3_TIPO	:= RB7->RB7_TPALT
		If SR3->( Type("R3_ANTEAUM") ) # "U"
			SR3->R3_ANTEAUM	:= SRA->RA_ANTEAUM
		EndIf
		MsUnLock()
	    
	   	/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Ponto de Entrada para atualizar tabela personalizada        ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If lGpAltSal
        	Execblock("GPALTSAL",.F.,.F.,)
		Endif
	   
   	If cPaisLoc == "MEX"

			SRA->(RegtoMemory("SRA",.F.,.F.,.F.) )
				/*/
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Monta os Dados para a Enchoice							   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/ 
			aArea	:= GetArea()
			dbSelectArea("SRA")
			dbSetOrder(1)
			cKey 	:= ( SRA->(RA_FILIAL+ RA_MAT ))
			aSRACols := SRA->( GdMontaCols(@aSraHeader,@nSraUsado,@aSraVirtual,	@aSraVisual,"SRA",aSraFields,@aSRAColsRec,"SRA",cKey))				
	
			aSvSraCols	:= aClone( aSraCols )

			M->RA_SALARIO  := RB7->RB7_SALARI
			M->RA_TIPOALT 	:= RB7->RB7_TPALT
			M->RA_DATAALT	:= RB7->RB7_DATALT
			If Gp010ValSal()
				CalcSDI("327SDI", .F.)
			Endif	

			Gp010Adm(.T.)	
			If Len(aModTraj) > 0 .And. Empty(aLog)
			   GravaRCP()
			Endif   
         If !Empty(aLog)
				dbSelectArea("RB7")			
				dbSkip()
				Loop
         Endif

			dbSelectArea( "SRA" )
			RecLock( "SRA" , .F. )

			SRA->RA_SALINT		:= GetMemVar("RA_SALINT")
			SRA->RA_SALMES 	:= GetMemVar("RA_SALMES")
			SRA->RA_SALDIA 	:= GetMemVar("RA_SALDIA")
			SRA->RA_SALHOR		:= GetMemVar("RA_SALHOR")
			SRA->RA_SALIVC		:= GetMemVar("RA_SALIVC")
			SRA->RA_SALINS		:= GetMemVar("RA_SALINS")
			SRA->RA_SALMESA	:= GetMemVar("RA_SALMESA")
			SRA->RA_SALDIAA	:= GetMemVar("RA_SALDIAA")
			SRA->RA_SALHORA	:= GetMemVar("RA_SALHORA")
			SRA->RA_SALINTA	:= GetMemVar("RA_SALINTA")
			SRA->RA_SALIVCA	:= GetMemVar("RA_SALIVCA")
			SRA->RA_SALINSA	:= GetMemVar("RA_SALINSA")
			MsUnlock()

   		RestArea(aArea)
		Endif
 
	   // Atualizando SRA                                             
		dbSelectArea("SRA" )
		RecLock("SRA",.F.)
			Replace SRA->RA_SALARIO	With RB7->RB7_SALARI
			Replace SRA->RA_CATFUNC	With RB7->RB7_CATEG
			Replace SRA->RA_CODFUNC	With RB7->RB7_FUNCAO
		MsUnlock()  

		dbSelectArea("RB7")
		RecLock("RB7",.F.)	
			Replace RB7->RB7_ATUALIZA	With "S"
			Replace RB7->RB7_DTPROC		With dDataBase
		MsUnlock()
	EndIf
	
	dbSelectArea("RB7")
	dbSetOrder(1)
	dbSkip()	
EndDo

Return Nil

Return .T.
               
Static Function Cs080Ok()
Return (MsgYesNo(OemToAnsi(STR0005),OemToAnsi(STR0006))) //"Confirma configura‡„o dos parƒmetros?"###"Aten‡„o"

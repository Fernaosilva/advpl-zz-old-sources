#INCLUDE "CSAM010.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CSAM010  ³ Autor ³ Cristina Ogura		³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o salario do funcionario conforme Tabela Salarial ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson G.R.³03/09/04³xxxxxx³Receber parametros cClasseDe e cClasseAte ³±± 
±±³			   ³		³	   ³na funcao fBuscaTab().					  ³±± 
±±³Andreia     ³29/03/05³073985³Tratamento dos campos R7_CARGO,R7_DESCCAR ³±± 
±±³            ³        ³      ³para gravar o cargo no historico salarial.³±± 
±±³Igor Franzoi³10/04/07³123534³ Alteracao da var. cUsuario -> cUserName  ³±± 
±±³Leandro Dr. ³03/03/09³004849³ Ajuste para possibilitar o processamento ³±±
±±³            ³        ³      ³ de valores exatos por faixa.             ³±±  
±±³Francisco   ³09/10/09³025337³ Ajuste para possibilitar o processamento ³±±
±±³Junior      ³        ³      ³ da versao Corporativa .                  ³±±
±±³Allyson M.  ³09/06/10³010199³ Ajuste p/ buscar o valor do novo salario ³±±
±±³            ³        ³  2010³ na ultima versao da tabela salarial.     ³±±
±±³Mauricio MR ³09/12/10³027484³ Ajuste p/ atualizar campos do valor do   ³±±
±±³            ³        ³  2010³ novo salario no historico de salarios.   ³±±
±±³Alessandro  ³19/04/11³009092³ Adicionado Ponto de Entrada Cs010FimPe   ³±±
±±³Santos      ³        ³  2011³ para adicionar informacoes complementares³±±  
±±³            ³        ³      ³ apos processamento de gravacao.          ³±±
±±³Gustavo M.  ³22/04/13³TGZ829³ Ajuste para utilizar a pergunta Data Tab.³±±
±±³		       ³        ³  	   ³ Sal(MV_PAR11) apenas se pais for <> BRA  ³±±  
±±³Claudinei S.³10/06/14³TPSGUU³ Ajuste para utilizar a data de admissao  ³±±
±±³		       ³        ³  	   ³ caso a data do reajuste for menor que ela³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function CSAM010()
Local nOpca := 0
Local oDlg
Local aRegs:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local lCs010FimPe := ExistBlock( "Cs010FimPe" )//variavel para PE Cs010FimPe 

Private cCadastro := OemtoAnsi(STR0001)//"Atualizacao salarios dos funcionarios"

AjustSX1()

Pergunte("CSM010",.F.)

AADD(aSays,OemToAnsi(STR0002) ) //"Este programa atualiza o salario dos funcionarios conforme a Tabela Salarial." 
AADD(aButtons, { 5,.T.,{|| Pergunte("CSM010",.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(Cs010OK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa({|lEnd| Cs010Processa()})	// Chamada do Processamento
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para adicionar informacoes complementares |
		//³ apos processamento de gravacao.                            |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCs010FimPe   
			ExecBlock( "Cs010FimPe", .F., .F. )	
		EndIf
EndIf     

dbSelectArea("RB6")
dbSetOrder(1)
dbGotop()   

Return Nil
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cs010Processa ³ Autor ³ Cristina Ogura   ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs010Processa()                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAM010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs010Processa()
Local nPosDt		:= 0
Local nPosTp		:= 0
Local nR7SeqTam
Local lAchouAlt		:= .T.
Local aR7AllRecs	:= {}
Local cInicio	:= ""
Local cFim		:= ""
Local cTabela	:= ""
Local cNivDe	:= ""
Local cNivAte	:= ""
Local cFilDe	:= ""
Local cFilAte	:= ""
Local cClasseDe	:= ""
Local cClasseAte:= ""
Local cTipAum	:= ""
Local dDatAum	:= cTod("")
Local nAtuDiss	:= 0
Local cFun		:= ""
Local nNovoSal	:= 0
Local cAcessaSRA:= &("{ || " + ChkRH(FunName(),"SRA","2") + "}")
Local aLog		:= {}
Local aTitle	:= {}
Local cLog		:= ""
Local lFirst	:= .T.
Local cFil		:= ""
Local cDescCar 	:= ""
Local lExistBlockSal:=ExistBlock("CSASAL1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na pergunte                                 ³
//³ mv_par01				// Tabela Salarial                       ³
//³ mv_par02				// Nivel da Tabela De                    ³
//³ mv_par03				// Nivel da Tabela Ate                   ³
//³ mv_par04				// Filial De                             ³
//³ mv_par05				// Filial Ate                            ³
//³ mv_par06				// Tipo Aumento                          ³
//³ mv_par07				// Data Aumento                          ³
//³ mv_par08				// Atualiza Sal. Dissidio 1-SIM 2-NAO    ³
//³ mv_par09				// Classe Salarial De					 ³
//³ mv_par10				// Classe Salarial Ate					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTabela		:= If(!Empty(mv_par01),mv_par01,"  ")
cNivDe		:= If(!Empty(mv_par02),mv_par02,"  ")
cNivAte		:= If(!Empty(mv_par03),mv_par03,"99")
cFilDe		:= If(!Empty(mv_par04),mv_par04,Space(FWGETTAMFILIAL))
cFilAte 	:= If(!Empty(mv_par05),mv_par05,Replicate("Z",FWGETTAMFILIAL))
cTipAum 	:= If(!Empty(mv_par06),mv_par06,0)
dDatAum		:= If(!Empty(mv_par07),mv_par07,dDataBase)
nAtuDiss	:= If(!Empty(mv_par08),mv_par08,2)  
cClasseDe	:= If(!Empty(mv_par09),mv_par09,"   ")  
cClasseAte	:= If(!Empty(mv_par10),mv_par10,"999")

If 	Empty(cTabela)
	Help("",1,"CS010NOTAB")	//Defina a tabela salarial nos parametros.
	Return Nil
EndIf

If Empty(dDatAum) .Or. Empty(cTipAum)
	Help("",1,"CS010NOAUM")		//Defina dados do Aumento nos parametros.	
	Return Nil
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica tipo de Tabela Salarial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFil := xFilial("RB6",xFilial("SRA"))
dbSelectArea("RB6")
dbSetOrder(1)
If dbSeek(cFil+cTabela)
	If RB6->RB6_TIPOVL != 1 .and. RB6->RB6_TIPOVL != 3	// Nao for Valores Exatos
		Aviso(OemToAnsi(STR0006),OemToAnsi(STR0008),{"Ok"},,OemToAnsi(STR0009))	//"Atencao"#"O reajuste salarial atraves de Tabela, so' pode ser utilizado em tabela com valores Exatos."#"Tabela por Faixa"
		Return Nil
	EndIf
EndIf	

// Filial De
cInicio	:="SRA->RA_FILIAL"
cFim	:= cFilAte

// Filial De 
dbSelectArea("SRA")
dbSetOrder(1)
dbSeek(cFilDe,.T.)

ProcRegua(SRA->(RecCount()))

While !Eof() .And. &cInicio <= cFim      

	If 	SRA->RA_SITFOLH == "D" 	.Or.;
		SRA->RA_TABELA # cTabela 	.Or.;
		SRA->RA_TABNIVE < cNivDe 	.Or.;
		SRA->RA_TABNIVE > cNivAte
		dbSkip()
		Loop
	EndIf		                                     
	
	If !Eval(cAcessaSRA)
		dbSkip()  
		Loop
	EndIf

	IncProc(SRA->RA_FILIAL+SRA->RA_MAT+"-"+SRA->RA_NOME)

	// Busca descricao da funcao do funcionario
	cFun := DescFun(SRA->RA_CODFUNC,SRA->RA_FILIAL)
	
	// Busca o novo salario na Tabela Salarial
	If lExistBlockSal
		nNovoSal:=ExecBlock("CSASAL1",.F.,.F.,{cClasseDe, cClasseATe})	
	EndIf
	
	If  !lExistBlockSal .Or. ValType(nNovoSal) # "N"  
		nNovoSal := FBuscaTab(SRA->RA_FILIAL,SRA->RA_TABELA,SRA->RA_TABNIVE,SRA->RA_TABFAIX,cClasseDe, cClasseATe)	
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se novo salario nao e' menor que salario anterior.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nNovoSal < SRA->RA_SALARIO
    	
    	If lFirst
			cLog := STR0007	//"Funcionarios nao sofreram reajuste salarial devido novo valor ser inferior ao salario atual."
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			lFirst := .F.
		Endif
		
    	cLog := SRA->RA_MAT +" - "+ SRA->RA_NOME + " Salario atual: "+Str(SRA->RA_SALARIO,12,2) + " Novo Salario: "+Str(nNovoSal,12,2)
		Aadd(aLog[1],cLog)  

		dbSelectArea("SRA")
		dbSetOrder(1)
		dbSkip()
		Loop
    EndIf
	cDescCar := ""
	If SQ3->( dbSeek(xFilial("SQ3",SRA->RA_FILIAL)+SRA->RA_CARGO+SRA->RA_CC)) .or. SQ3->( dbSeek(xFilial("SQ3",SRA->RA_FILIAL)+SRA->RA_CARGO))
		cDescCar := SQ3->Q3_DESCSUM
   	EndIf
   	fSeqHistSal( @aR7AllRecs, @nR7SeqTam ) //Funcao para preenchimento dos campos R7_SEQ e R3_SEQ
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
	   	If SR7->( Type("R7_CARGO") ) # "U"
		   	SR7->R7_CARGO   := SRA->RA_CARGO
	   	EndIf
		If SR7->( Type("R7_DESCCAR") ) # "U"
			SR7->R7_DESCCAR	:= cDescCar
		EndIf
		If SR7->( Type("R7_SEQ") ) # "U" .And. ValType(nR7SeqTam) == "N"
				SR7->R7_SEQ		:= Strzero( 1, nR7SeqTam )
		EndIf
		
		SR7->R7_USUARIO  := STR0003		//"Sistema"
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
			If SR3->( Type("R3_SEQ") ) # "U"
				SR3->R3_SEQ		:= SR7->R7_SEQ
			EndIf			
		MsUnLock()
    EndIf
    
	// Atualizando SR7 - Alteracao Salarial                         
	dbSelectArea( "SR7" )
	If 	dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dDatAum) + cTipAum )
		RecLock("SR7",.F.,.T.)
	Else
		RecLock("SR7",.T.,.T.)
		lAchouAlt := .F.		
	EndIf
	
	SR7->R7_FILIAL   := SRA->RA_FILIAL
	SR7->R7_MAT      := SRA->RA_MAT
	SR7->R7_DATA     := If(dDatAum < SRA->RA_ADMISSA, SRA->RA_ADMISSA, dDatAum)
	SR7->R7_TIPO     := cTipAum
	SR7->R7_FUNCAO   := SRA->RA_CODFUNC
	SR7->R7_DESCFUN  := cFun			
	SR7->R7_TIPOPGT  := SRA->RA_TIPOPGT
	SR7->R7_CATFUNC  := SRA->RA_CATFUNC
   	If SR7->( Type("R7_CARGO") ) # "U"
	   	SR7->R7_CARGO   := SRA->RA_CARGO
   	EndIf
	If SR7->( Type("R7_DESCCAR") ) # "U"
		SR7->R7_DESCCAR	:= cDescCar
	EndIf
	//SR7->R7_USUARIO  := SubStr(cUsuario,7,15)
	SR7->R7_USUARIO  := cUserName
	If SR7->( Type("R7_SEQ") ) # "U"
		
		If Len( aR7AllRecs ) > 0 .And. ( ( nPosDt := aScan( aR7AllRecs, { |x| x[ 1 ] == SR7->R7_DATA } ) ) > 0 ) //Existe alteracao salarial para a data informada
			
			If lAchouAlt //Mesmo tipo de aumento, entao localiza seq. e substitui
				
				nPosTp 	:= aScan( aR7AllRecs[ nPosDt, 2 ], { |x| x[ 2 ] == SR7->R7_TIPO } ) //Localiza registro do mesmo tipo de aumento
				SR7->R7_SEQ	:= aR7AllRecs[ nPosDt, 2, nPosTp, 3 ]
			Else //Tipo de aumento diferente, entao atualiza seq. como sendo a ultima
				
				aSort( @aR7AllRecs[ nPosDt, 2 ], , , { | x, y | x[ 3 ] < y[ 3 ] } )
				SR7->R7_SEQ	:= StrZero( Val( Soma1( aR7AllRecs[ nPosDt, 2, Len( aR7AllRecs[ nPosDt, 2 ] ), 3 ] ) ), nR7SeqTam )
			EndIf
		Else //Nao existem quaisquer alteracoes salariais p/ a data informada, logo eh a primeira seq.
			
			If( ValType(nR7SeqTam) == "N", SR7->R7_SEQ := StrZero( 1, nR7SeqTam ), )
		EndIf
	EndIf
	MsUnLock()
		
	// Atualizando SR3 - Alteracao Salarial                         
	dbSelectArea( "SR3" )
	If 	dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dDatAum) + cTipAum )
		RecLock("SR3",.F.,.T.)
	Else
		RecLock("SR3",.T.,.T.)
	EndIf
	SR3->R3_FILIAL   := SRA->RA_FILIAL
	SR3->R3_MAT      := SRA->RA_MAT
	SR3->R3_DATA     := If(dDatAum < SRA->RA_ADMISSA, SRA->RA_ADMISSA, dDatAum)
	SR3->R3_PD       := "000"
	SR3->R3_DESCPD   := STR0004		//"SALARIO BASE"
	SR3->R3_VALOR 	  := nNovoSal
	SR3->R3_TIPO     := cTipAum
	If SR3->( Type("R3_ANTEAUM") ) # "U"
		SR3->R3_ANTEAUM	:= If(  nAtuDiss == 1, nNovoSal, SRA->RA_ANTEAUM )
	EndIf
	
	If SR3->( Type("R3_SEQ") ) # "U"
		SR3->R3_SEQ		:= SR7->R7_SEQ
	EndIf
	MsUnLock()
	
	// Atualizando SRA                                             
	dbSelectArea( "SRA" )
	RecLock( "SRA" , .F. )
		Replace SRA->RA_SALARIO With nNovoSal
		If nAtuDiss == 1
			Replace SRA->RA_ANTEAUM With nNovoSal
		EndIf
	MsUnlock()
	
	dbSelectArea("SRA")
	dbSetOrder(1)
	dbSkip()
	
EndDo
               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina de Log de Ocorrencias. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fMakeLog(aLog,aTitle,"CSM010")

Return
               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FBuscaTab ³ Autor ³ R.H. - Marcos Stiefano³ Data ³ 27/06/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca na tabela o salario do funcionario                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FBuscaTab(cFil,cTabela,cNivel,cFaixa)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FBuscaTab(cFil,cTabela,cNivel,cFaixa,cClasseDe,cClasseAte)
Local aSaveArea := GetArea()
Local nNovoSal	:= 0
                                                      
cFil := xFilial("RB6", cFil)
dbSelectArea("RB6")
dbSetOrder(1)
If dbSeek(cFil+cTabela+cNivel+cFaixa)
	While !EoF() .And. RB6->RB6_FILIAL+RB6->RB6_TABELA+RB6->RB6_NIVEL+RB6->RB6_FAIXA == ;
						cFil+cTabela+cNivel+cFaixa

		If RB6->RB6_CLASSE >= cClasseDe .And. RB6->RB6_CLASSE <= cClasseAte .And. RB6->RB6_ATUAL == "1"
			nNovoSal := RB6->RB6_VALOR
		EndIf
		dbSkip()
	EndDo
EndIf	

RestArea(aSaveArea)

Return nNovoSal

Static Function Cs010Ok()
Return (MsgYesNo(OemToAnsi(STR0005),OemToAnsi(STR0006))) //"Confirma configura‡„o dos parƒmetros?"###"Aten‡„o"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AjustSX1	     ³ Autor ³ Gustavo M.		     ³ Data ³19/04/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ajuste SX.			  										   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CSAM010                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustSX1()

Local aRegs		:= {}
Local aArea 	:= GetArea()

Local aHelpPor11	:= {}
Local aHelpSpa11	:= {}
Local aHelpEng11	:= {}
                                                                 
dbSelectArea("SX1")
dbSetOrder(1)

If SX1->(dbSeek("CSM010    "+"11"))  
	If SX1->X1_TIPO == "C" .Or. cPaisLoc == "BRA"
		RecLock("SX1",.F.)
		SX1->(dbDelete())
	    MsUnlock()
	 Endif
Endif        

IF cPaisLoc <> "BRA"  .And. !(SX1->(dbSeek("CSM010    "+"11")))
	
	Aadd( aHelpPor11 ,"Informe a Data da Tabela Salarial que "		)
	Aadd( aHelpPor11 ,"será utilizada para atualizar o salário "	)
	Aadd( aHelpPor11 ,"do funcionário.                         "	)
	
	Aadd( aHelpSpa11 ,"Informe la Fecha de la Tabla Salarial "		)
	Aadd( aHelpSpa11 ,"que sera usada para actualizar el "			)	
	Aadd( aHelpSpa11 ,"salario del empleado."						)
	
	Aadd( aHelpEng11 ,"Inform the Salary Table Date that will "		)
	Aadd( aHelpEng11 ,"be used to update the employee's salary."	) 
	
	Aadd( aRegs,{ "CSM010" ,  '11'  , "Data Tabela Salarial ?"	, "¨ Fecha Tabla Salarial ?"	, "Salary Table Date ?"		, "mv_chb" ,  "D" ,    8  ,     0   ,   0   , "G" ,         ""          ,  "mv_par11"  ,    " "	,   " "   ,    " "   ,   " "   ,  " "  ,    " "		,   " "   ,   " "   ,   " "   ,  " "  ,   " "   ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  "RBRM10",  " "   ,    "S"   , aHelpPor11 , aHelpEng11 , aHelpSpa11 ,    " "    } )
	ValidPerg(aRegs,"CSM010",.T.)
	
Endif

RestArea(aArea)   
  
Return
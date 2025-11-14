#INCLUDE "CSAM010.CH"
#INCLUDE "PROTHEUS.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CSAM010	³ Autor ³ Cristina Ogura		³ Data ³ 18/09/00 ³±±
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
±±³Francisco Jr³14/12/09³029756| Compatibilizar fonte para versao Corpora-|±± 
±±³            ³        ³  2009| tiva.                                    |±± 
±±³Claudinei S.³10/05/12³TEZBTJ³Alterada Cs010Processa para atualizacao de³±± 
±±³            ³        ³      ³todos os campos salariais do Mexico.      ³±±  
±±³Claudinei S.³25/05/12³TFBHH8³Alterada Cs010Processa para atualizacao da³±± 
±±³            ³        ³      ³trajetoria laboral do Mexico.             ³±±
±±³Gustavo M.  ³26/07/12³TFKFH5³Ajuste para trazer corretamente a data do ³±± 
±±³            ³        ³      ³periodo, e criada verificacao se o periodo³±±
±±³            ³        ³      ³esta aberto.							  ³±±
±±³Gustavo M.  ³27/08/12³TFOCEQ³Ajuste para atualizar os campos RA_PERAUM ³±± 
±±³            ³        ³      ³e RA_PAGAUM.				        	  ³±±     
±±³M. Silveira ³07/03/14³TIKLP0³Ajuste p/ verificar a existencia da tabela³±±
±±³            ³        ³      ³RCP antes de seu uso efetivo.             ³±±
±±³EVERSON JR  ³10/03/14³M_RH001³ AJUSTE Cs010Processa() para grava SR3 e ³±± 
±±³            ³        ³      ³SR7 no padrao gestão publica,criação da	  ³±±
±±³            ³        ³      ³da funcao querysr3 para atender as regras ³±±
±±³Marcos Perei³01/03/15³TRPRFS³-AJUSTE para tratar corretamente aumentos ³±± 
±±³            ³        ³      ³para comissionados (GSP) que utilizam a   ³±±
±±³            ³        ³      ³mesma tabela nos cargos efetivo/comission.³±±
±±³Joao Balbino³01/06/15³TSKTBY³-Ajuste para tratar os campos R7_SEQ e R3_³±±
±±³Joao Balbino³21/06/17³MPRIME³-Retirada a chamda da função BuscaSeq     ³±±
±±³            ³        ³SP10521-                                         ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CSAM010()

Local nOpca			:= 0
Local oDlg
Local aSays			:= { }
Local aButtons		:= { } //<== arrays locais de preferencia

Private cCadastro := OemtoAnsi(STR0001)//"Atualizacao salarios dos funcionarios"
Private nPerCom   := SuperGetMv("MV_VDFDCOM",,0)
Private cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGsPubl := "3"
EndIf

AjustaSX()

Pergunte("CSM010",.F.)

AADD(aSays,OemToAnsi(STR0002) ) //"Este programa atualiza o salario dos funcionarios conforme a Tabela Salarial." 
AADD(aButtons, { 5,.T.,{|| Pergunte("CSM010",.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(Cs010OK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa({|lEnd| Cs010Processa()})	// Chamada do Processamento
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

Local aArea		:= {}
Local aAreaRCP	:= {}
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
Local cAcessaSRA:= &("{ || " + ChkRH(FunName(),"SRA","2") + "}")
Local aLog		:= {}
Local aTitle	:= {}
Local cLog		:= ""
Local lFirst	:= .T.
Local lTabRCP	:= .F.
Local cFil		:= ""
Local cDescCar 	:= ""
Local lAplicada := .F.       
Local nRegRBR	:= 0     
Local cSeek		:= ""
Local cDtPer	:= ""
Local cDtAtPer  := "" 
Local cPeriodo	:= ""
Local cRaTabela  := ''
Local cRaTabNive := ''
Local cRaTabFaix := ''
Local nSalario   := 0
Local lComissionado
Local lMesmaTab
Local lMesmoNFX
Local nNovoSalAux:= 0
Local nR7SeqTam	
Local aR7AllRecs	:= { }
Local nPosDt		:= 0
Local nPosTp		:= 0
	
Private dDataTab
Private nNovoSal  := 0
Private nNSalDia  := 0
Private nNSalDiaa := 0
Private nNSalMes  := 0
Private nNSalMesa := 0
Private nNSalHor  := 0
Private nNSalHora := 0
Private nNSalInt  := 0
Private nNSalInta := 0
Private nNSalIvc  := 0
Private nNSalIvca := 0
Private nNSalIns  := 0
Private nNSalInsa := 0
Private nNParVar  := 0
Private nNParFij  := 0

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
cFilAte 	:= If(!Empty(mv_par05),mv_par05,Replicate("9", FWGETTAMFILIAL))
cTipAum 	:= If(!Empty(mv_par06),mv_par06,0)
dDatAum		:= If(!Empty(mv_par07),mv_par07,dDataBase)
nAtuDiss	:= If(!Empty(mv_par08),mv_par08,2)  
cClasseDe	:= If(!Empty(mv_par09),mv_par09,"   ")  
cClasseAte	:= If(!Empty(mv_par10),mv_par10,"999")
dDataTab	:= If(!Empty(mv_par11),mv_par11,CTOD("//"))

If AliasInDic("RCP")
	lTabRCP		:= .T.
	aArea		:= GetArea()
	aAreaRCP	:= RCP->(GetArea())
EndIf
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
cFil := If(xFilial("RBR") == Space(FWGETTAMFILIAL), Space(FWGETTAMFILIAL), xFilial("SRA"))
dbSelectArea("RBR")
dbSetOrder(1)
If dbSeek(xFilial("RBR")+cTabela+DTOS(dDataTab))
	If RBR->RBR_TIPOVL != 1	// Nao for Valores Exatos
		Aviso(OemToAnsi(STR0006),OemToAnsi(STR0008),{"Ok"},,OemToAnsi(STR0009))	//"Atencao"#"O reajuste salarial atraves de Tabela, so' pode ser utilizado em tabela com valores Exatos."#"Tabela por Faixa"
		Return Nil
	EndIf

	lAplicada 	:= .T.
	nRegRBR		:= RBR->(RECNO())  
	
EndIf	

// Filial De
cInicio	:="SRA->RA_FILIAL"
cFim	:= cFilAte

// Filial De 
dbSelectArea("SRA")
dbSetOrder(1)
dbSeek(cFilDe,.T.)

ProcRegua(SRA->(RecCount()))

While SRA->(!Eof()) .And. &cInicio <= cFim      
	lComissionado := .F.
	lMesmaTab     := .F. 
	lMesmoNFX	  := .F.
	cRaTabela  := SRA->RA_TABELA
	cRaTabNive := SRA->RA_TABNIVE
	cRaTabFaix := SRA->RA_TABFAIX
	nSalario   := SRA->RA_SALARIO
	If 	SRA->RA_SITFOLH == "D" 	.Or.;
		SRA->RA_TABELA # cTabela 	.Or.;
		SRA->RA_TABNIVE < cNivDe 	.Or.;
		SRA->RA_TABNIVE > cNivAte

		//Se Gestao Publica verifica se eh um efetivo em comissionamento e 
		// se a tabela do cargo efetivo (SR3/SR7) eh a que esta sendo processada,
		//  definindo entao que devera continuar
		If cGsPubl == '3' .And.	SRA->RA_CATFUNC $ '3,1'  
		
			//Busca a ultima SR3/SR7
			QUERYSR3()//Query de dados SR3->(dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dDatAum) + cTipAum ))

			//Sendo a condicao verdadeira, alimenta lComissionado com .T. para determinar que estará 
			//processamento a tabela de seu cargo do efetivo
			If TRBSR3->R3_TABELA  == cTabela .and. TRBSR3->R3_TABNIVE >= cNivDe .and. TRBSR3->R3_TABNIVE <=  cNivAte
				lComissionado := .T.
			Else 
				SRA->(dbSkip())
				Loop
			EndIf	

		Else
			SRA->(dbSkip())
			Loop
		EndIf	
	
	EndIf		

	If cGsPubl == '3'

		If !lComissionado
			QUERYSR3()//query SR3->(dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dDatAum) + cTipAum ))
		EndIf    

		//Se Categoria de Efetivo em Comissionamento 
		If SRA->RA_CATFUNC $ '3,1'  

		    //Verifica se as tabelas de seus cargos Efetivo e Comissionado é a mesma, para que ambos os subsídios sejam processados no mesmo momento.
			If TRBSR3->R3_TABELA  == TRBSR3->R3_CTABELA  .and. TRBSR3->R3_TABELA  == SRA->RA_TABELA
				lMesmaTab := .t.
				//Verifica se o Nivel e Faixa tambem sao os mesmos, para que utilize o mesmo subsidio novo para ambos os cargos
				If 	TRBSR3->R3_TABNIVE == TRBSR3->R3_CTABNIV .and. ;
					TRBSR3->R3_TABFAIX == TRBSR3->R3_CTABFAI .and. ;
			    	TRBSR3->R3_TABNIVE == SRA->RA_TABNIVE 	 .and. ;
			    	TRBSR3->R3_TABFAIX == SRA->RA_TABFAIX    
			    		lMesmoNFX := .t.
			    EndIf
			EndIf
		Endif
	EndIf

	If !Eval(cAcessaSRA)
		SRA->(dbSkip())
		Loop
	EndIf

	IncProc(SRA->RA_FILIAL+SRA->RA_MAT+"-"+SRA->RA_NOME)

	// Busca descricao da funcao do funcionario
	cFun := DescFun(SRA->RA_CODFUNC,SRA->RA_FILIAL)
	
	// Busca o novo salario na Tabela Salarial
	If cGsPubl == '3'

		//Define o novo salario do cargo efetivo
		If lComissionado //Esta processando a tabela do cargo efetivo que esta na SR3
			nNovoSal := FBuscaTab(SRA->RA_FILIAL,TRBSR3->R3_TABELA,TRBSR3->R3_TABNIVE,TRBSR3->R3_TABFAIX,cClasseDe, cClasseATe)				
			nSalario := SRA->RA_SUBCARR
		Else 		    //Esta processando a tabela que esta no SRA
			nNovoSal := FBuscaTab(SRA->RA_FILIAL,cRaTabela,cRaTabNive,cRaTabFaix,cClasseDe, cClasseATe)
		EndIf
/*
		//Define o novo salario do cargo comissionado
		//Se eh um efetivo em comissionamento usando a mesma tabela salarial para ambos os cargos
		If lMesmaTab 
			nNovoSalC := nNovoSal //Igual os salarios
			//Se nivel ou faixa diverge, busca novo salario para o cargo comissionado
			If !lMesmoNFX
				nNovoSalC := FBuscaTab(SRA->RA_FILIAL,TRBSR3->R3_TABELA,TRBSR3->R3_TABNIVE,TRBSR3->R3_TABFAIX,cClasseDe, cClasseATe)				
			EndIf
		EndIf


		nNovoSalC := if(lComissionado,0,nNovoSal)
*/

	Else
		nNovoSal := FBuscaTab(SRA->RA_FILIAL,cRaTabela,cRaTabNive,cRaTabFaix,cClasseDe, cClasseATe)
	EndIf

	If cPaisLoc == "MEX"                                               
   		CalcSDI(nNovosal) 
		 
		cDtPer:= Gp010RetCont("RCH_PER",GetMemVar( "RA_DEMISSA" ),SRA->RA_PROCES)
		IF cDtPer > MesAno(dDatAum)   
			Aviso(OemToAnsi(STR0006),OemToAnsi(STR0010),{"Ok"},,)
	        Exit
	    Endif
 
   Endif 


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se novo salario nao e' menor que salario anterior.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nNovoSal < nSalario
    	
    	If lFirst
			cLog := STR0007	//"Funcionarios nao sofreram reajuste salarial devido novo valor ser inferior ao salario atual."
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			lFirst := .F.
		Endif
		
    	cLog := SRA->RA_MAT +" - "+ SRA->RA_NOME + " Salario atual: "+Str(nSalario,12,2) + " Novo Salario: "+Str(nNovoSal,12,2)
		Aadd(aLog[1],cLog)  

		dbSelectArea("SRA")
		dbSetOrder(1)
		dbSkip()
		Loop
    EndIf 
    
    Begin Transaction
    
	cDescCar := ""
	If SQ3->( dbSeek(xFilial("SQ3")+SRA->RA_CARGO+SRA->RA_CC)) .or. SQ3->( dbSeek(xFilial("SQ3")+SRA->RA_CARGO))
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
		If cGsPubl == '3'	 	// Gestao Publica
			SR7->R7_EFUNCAO	:=	SRA->RA_CODFUNC
			SR7->R7_EDESCFU	:=	cFun
			SR7->R7_ECAFUNC	:=	SRA->RA_CATFUNC
			SR7->R7_ECARGO	:=	SRA->RA_CARGO
			SR7->R7_EDESCCA	:=	cDescCar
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
			If SR3->( Type("R3_SEQ") ) # "U"
				SR3->R3_SEQ		:= SR7->R7_SEQ
			EndIf
		If cGsPubl == '3'
			SR3->R3_ANTEAUM 	:= SRA->RA_SALARIO
			SR3->R3_TABELA   	:= SRA->RA_TABELA
			SR3->R3_TABNIVE 	:= SRA->RA_TABNIVE
			SR3->R3_TABFAIX 	:= SRA->RA_TABFAIX
			SR3->R3_CTABELA 	:= SRA->RA_TABELA
			SR3->R3_CTABNIV  	:= SRA->RA_TABNIVE
			SR3->R3_CTABFAI  	:= SRA->RA_TABFAIX
			SR3->R3_CSALAR		:= SRA->RA_SALARIO
		EndIf	
		MsUnLock()
   EndIf
    
	// Atualizando SR7 - Alteracao Salarial                         
	dbSelectArea( "SR7" )
	If 	dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dDatAum) + cTipAum )
		RecLock("SR7",.F.,.T.)
		lAlteracao := .T.
	Else
		RecLock("SR7",.T.,.T.)
		lAlteracao := .F.
	EndIf
	
	SR7->R7_FILIAL   := SRA->RA_FILIAL
	SR7->R7_MAT      := SRA->RA_MAT
	SR7->R7_DATA     := dDatAum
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
	SR7->R7_USUARIO	:= SubStr(cUsuario,7,15)
	If SR7->( Type("R7_SEQ") ) # "U"
		If Len( aR7AllRecs ) > 0 .And. ( ( nPosDt := aScan( aR7AllRecs, { |x| x[ 1 ] == SR7->R7_DATA } ) ) > 0 ) //Existe alteracao salarial para a data informada
			If lAlteracao //Mesmo tipo de aumento, entao localiza seq. e substitui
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
    //Gestao Publica
	If cGsPubl == '3'
		If empty(TRBSR7->R7_EFUNCAO)
			SR7->R7_EFUNCAO	:=	SRA->RA_CODFUNC
			SR7->R7_EDESCFU	:=	cFun
			SR7->R7_ECAFUNC	:=	SRA->RA_CATFUNC
			SR7->R7_ECARGO	:=	SRA->RA_CARGO
			SR7->R7_EDESCCA	:=	cDescCar
		Else
			SR7->R7_EFUNCAO	:=	TRBSR7->R7_EFUNCAO
			SR7->R7_EDESCFU	:=	TRBSR7->R7_EDESCFU
			SR7->R7_ECAFUNC	:=	TRBSR7->R7_ECAFUNC
			SR7->R7_ECARGO	:=	TRBSR7->R7_ECARGO
			SR7->R7_EDESCCA	:=	TRBSR7->R7_EDESCCA
		EndIf
	EndIf

	MsUnLock()
		
	// Atualizando SR3 - Alteracao Salarial                         
	dbSelectArea( "SR3" )
	dbSetOrder(1)
	
	If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dDatAum) + cTipAum )
		RecLock("SR3",.F.,.T.)
	Else
		RecLock("SR3",.T.,.T.)
	EndIf
	
	SR3->R3_FILIAL   := SRA->RA_FILIAL
	SR3->R3_MAT      := SRA->RA_MAT
	SR3->R3_DATA     := dDatAum
	SR3->R3_PD       := "000"
	SR3->R3_TIPO     := cTipAum
	
	If SR3->( Type("R3_SEQ") ) # "U"
		SR3->R3_SEQ		:= SR7->R7_SEQ
	EndIf
	
	If cGsPubl == '3'

		//Se executando aumento para tabela do Efetivo em servidor que está comissionado no momento, 
		// atualiza campos de efetivo com o novo salario e campo do comissionado com o valor do ultimo SR3
		If lComissionado
			SR3->R3_VALOR  		:= nNovoSal
			SR3->R3_ANTEAUM 	:= nNovoSal
			SR3->R3_CSALAR		:= TRBSR3->R3_CSALAR

		//Se servidor efetivo em comissionamento, que esta executando aumento para o cargo efetivo (lComissionado=.f.),
		// atualiza campos de efetivo com o valor do ultimo SR3 e campo do comissionado com o novo salario
		ElseIf SRA->RA_CATFUNC $ '3,1' 
			SR3->R3_VALOR  		:= TRBSR3->R3_VALOR
			SR3->R3_ANTEAUM 	:= TRBSR3->R3_ANTEAUM
			SR3->R3_CSALAR		:= nNovoSal
			//Se efetivo e comissionado utilizam a mesma tabela,
			If lMesmaTab
				//Se alem de usar a mesma tabela, usa tambem mesmo nivel e faixa
				// atualiza campos de efetivo com o novo salario
				If lMesmoNFX
					SR3->R3_VALOR  		:= nNovoSal
					SR3->R3_ANTEAUM 	:= nNovoSal
				//Se mesma tabela, porem com nivel ou faixa diferente, 
				// busca o novo salario para nivel/faixa e atualiza campos do efetivo com o novo valor encontrado
				Else
					nNovoSalAux 		:= FBuscaTab(SRA->RA_FILIAL,TRBSR3->R3_TABELA,TRBSR3->R3_TABNIVE,TRBSR3->R3_TABFAIX,cClasseDe, cClasseATe)				
					SR3->R3_VALOR  		:= nNovoSalAux
					SR3->R3_ANTEAUM 	:= SR3->R3_VALOR  		
				EndIf
			EndIf
		//Demais servidores, atualiza efetivo e comissionado com o novo valor 
		//Mesmo quem não eh comissionado, os campos de comissionados na SR3 e SR7 repetem os valores de efetivo, ficando em branco
		//os campos de comissionado referente ao percentual e tipo de diferenca de comissionamento
		Else
			SR3->R3_VALOR  		:= nNovoSal
			SR3->R3_ANTEAUM 	:= nNovoSal
			SR3->R3_CSALAR		:= nNovoSal
		EndIf
		SR3->R3_TABELA   	:= if(!empty(TRBSR3->R3_TABELA),TRBSR3->R3_TABELA,SRA->RA_TABELA)
		SR3->R3_TABNIVE 	:= if(!empty(TRBSR3->R3_TABNIVE),TRBSR3->R3_TABNIVE,SRA->RA_TABNIVE)
		SR3->R3_TABFAIX 	:= if(!empty(TRBSR3->R3_TABFAIX),TRBSR3->R3_TABFAIX,SRA->RA_TABFAIX)
		SR3->R3_CTABELA 	:= if(!empty(TRBSR3->R3_CTABELA),TRBSR3->R3_CTABELA,SRA->RA_TABELA)
		SR3->R3_CTABNIV  	:= if(!empty(TRBSR3->R3_CTABNIV),TRBSR3->R3_CTABNIV,SRA->RA_TABNIVE)
		SR3->R3_CTABFAI  	:= if(!empty(TRBSR3->R3_CTABFAI),TRBSR3->R3_CTABFAI,SRA->RA_TABFAIX)
		SR3->R3_TPSBCOM		:= if(!empty(TRBSR3->R3_TPSBCOM),TRBSR3->R3_TPSBCOM,SRA->RA_TPSBCOM)
		SR3->R3_PERCCOM		:= if(!empty(TRBSR3->R3_PERCCOM),TRBSR3->R3_PERCCOM,if(SR3->R3_TPSBCOM<>'2',0,nPerCom))
		SR3->R3_DESCPD   	:= STR0011		//"SUBSIDIO BASE"
	Else
		SR3->R3_VALOR 	 := nNovoSal	
		SR3->R3_DESCPD   := STR0004		//"SALARIO BASE"
	EndIf
	MsUnLock()
	
	If cPaisLoc == "MEX"
		cDtAtPer := CS010RetPago("RCH_NUMPAG",dDatAum,SRA->RA_PROCES)
		cPeriodo := CS010RetPago("RCH_PER",dDatAum,SRA->RA_PROCES)
	EndIf

	// Atualizando SRA                                             
	dbSelectArea( "SRA" )
	RecLock( "SRA" , .F. )
	If  cGsPubl == '3'
		If lComissionado
			Replace SRA->RA_SUBCARR With nNovoSal
		ElseIf SRA->RA_CATFUNC $ '3,1' 
			Replace SRA->RA_SALARIO With nNovoSal
			If lMesmaTab
				If lMesmoNFX
					Replace SRA->RA_SUBCARR With nNovoSal
				Else
					Replace SRA->RA_SUBCARR With nNovoSalAux
				EndIf                                       
			Endif
		Else	
			Replace SRA->RA_SUBCARR With nNovoSal
			Replace SRA->RA_SALARIO With nNovoSal
		EndIf
	Else
		Replace SRA->RA_SALARIO With nNovoSal
	EndIf			 
	If cPaisLoc == "MEX"
		Replace SRA->RA_SALDIA  With nNsaldia	 
		Replace SRA->RA_SALDIAA With nNsaldiaa			
		Replace SRA->RA_SALMES  With nNsalmes			
		Replace SRA->RA_SALMESA With nNsalmesa
		Replace SRA->RA_SALHOR  With nNsalhor
		Replace SRA->RA_SALHORA With nNsalhora			
		Replace SRA->RA_SALINT  With nNsalint
		Replace SRA->RA_SALINTA With nNsalinta			
		Replace SRA->RA_SALIVC  With nNsalivc
		Replace SRA->RA_SALIVCA With nNsalivca			
		Replace SRA->RA_SALINS  With nNsalins		
		Replace SRA->RA_SALINSA With nNsalinsa			
		Replace SRA->RA_PARVAR  With nNparvar
		Replace SRA->RA_PARFIJ  With nNparfij	
		Replace SRA->RA_TIPOALT With cTipAum
		Replace SRA->RA_DATAALT With dDatAum
		Replace SRA->RA_PERAUM  With cPeriodo
		Replace SRA->RA_PAGAUM  With cDtAtPer    
				
		dbSelectArea("RCP")
		dbSetOrder(1)	// RCP_FILIAL+RCP_MAT+DTOS(RCP_DTMOV)+RCP_TPMOV           		
		cSeek := (SRA->RA_FILIAL+SRA->RA_MAT+DTOS(SRA->RA_DATAALT)+"05")
		If !RCP->( dbSeek(cSeek) )
			If Reclock("RCP",.T.)   
		     	RCP->RCP_FILIAL := SRA->RA_FILIAL  
				RCP->RCP_MAT	:= SRA->RA_MAT
				RCP->RCP_DTMOV 	:= SRA->RA_DATAALT
				RCP->RCP_TPMOV 	:= "05"       
				RCP->RCP_SALDII	:= SRA->RA_SALINT
				RCP->RCP_SALMES	:= SRA->RA_SALMES 
				RCP->RCP_SALDIA	:= SRA->RA_SALDIA
				RCP->RCP_SALIVC	:= SRA->RA_SALIVC
				RCP->RCP_SALINS	:= SRA->RA_SALINS
				RCP->RCP_CODRPA	:= SRA->RA_CODRPAT
				RCP->RCP_TJRNDA	:= SRA->RA_TJRNDA
				RCP->RCP_TEIMSS	:= SRA->RA_TEIMSS
				RCP->RCP_TSIMSS	:= SRA->RA_TSIMSS
				RCP->RCP_PERMOV	:= cPeriodo
				RCP->RCP_NPGMOV	:= cDtAtPer
				RCP->RCP_CBIMSS	:= SRA->RA_TIPOAFA  
			 	RCP->(MsUnlock())                
			Endif 	
		EndIf
	Endif
	If nAtuDiss == 1
		If  cGsPubl == '3'
			Replace SRA->RA_ANTEAUM With SRA->RA_SALARIO
		Else
			Replace SRA->RA_ANTEAUM With nNovoSal
		EndIf	
	EndIf
	MsUnlock()
	
	dbSelectArea("SRA")
	dbSetOrder(1)
	dbSkip()
	
	End Transaction	
EndDo

If lAplicada
	
	dbSelectArea("RBR")
	//Atualiza campo APLICADA
	RBR->( MsGoto( nRegRBR ) )
	Reclock("RBR",.F.)
	RBR->RBR_APLIC := "1"
	MsUnlock()

Endif
If lTabRCP
	RestArea(aAreaRCP)
	RestArea(aArea)
EndIf
               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina de Log de Ocorrencias. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fMakeLog(aLog,aTitle,"CSM010")
If Select("TRBSR3") > 0
	TRBSR3->( dbCloseArea())
EndIf
If Select("TRBSR7") > 0
	TRBSR7->( dbCloseArea())
EndIf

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
                                                      
cFil := If(xFilial("RB6") == Space(FWGETTAMFILIAL), Space(FWGETTAMFILIAL), cFil)
dbSelectArea("RB6")
dbSetOrder(3)
If dbSeek(cFil+cTabela+DTOS(dDataTab)+cNivel+cFaixa)
	If RB6->RB6_CLASSE >= cClasseDe .And. RB6->RB6_CLASSE <= cClasseAte
		nNovoSal := RB6->RB6_VALOR
	EndIf
EndIf	

RestArea(aSaveArea)

Return nNovoSal

Static Function Cs010Ok()
Return (MsgYesNo(OemToAnsi(STR0005),OemToAnsi(STR0006))) //"Confirma configura‡„o dos parƒmetros?"###"Aten‡„o"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx	 ³ Autor ³ Equipe RH            ³ Data ³ 29/06/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajuste no SX1 - Alteracao do X1_Tipo para Tipo Data		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAM010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX()
Local aArea := SX1->( GetArea() )

dbSelectArea("SX1")
SX1->(dbSetOrder(1))
SX1->( dbSeek("CSM010    11"))   
If SX1->X1_ORDEM == "11"     
	If SX1->X1_TIPO != "D"
		RecLock("SX1",.F.)
		SX1->X1_TIPO := "D" 
		SX1->(MsUnlock())
	EndIf	 
EndIf  

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CS010RetPagoºAutor  ³Microsiga         º Data ³  23/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o campo referente a data selecionada               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cCampo   =  Campo que tera o conteudo retornado            º±±
±±º          ³ dData    =  Data que sera comparada com a data de corte    º±±
±±º          ³ cProces  =  Codigo do Processo                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                          	              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± /*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function CS010RetPago(cCampo,dData,cProces)
           
Local aArea			:= GetArea() 
Local cRotOrd     	:= ""
Local cConteudo		:= "" 
Local lTransfEmp	:= .F. 

Default cCampo 		:= "" 
Default dData  		:= Ctod("//") 
Default cProces   	:= "" 

cRotOrd := fGetRotOrdinar()

dbSelectArea( "RCH" )
dbSetOrder(4)
If Type("OGETSRA2") == "O"	
	lTransfEmp	:= ( oGetSRA2:aCols[oGetSRA2:nat,2] <> oGetSRA1:aCols[oGetSRA1:nat,2]) 

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Abre o arquivo da Empresa                                   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
	EmpChangeTable( "RCH" , __cSvEmpAnt , cEmpAte , 4 )
	
Endif
dbSeek(xFilial("RCH")+cProces+cRotOrd, .F.)
If Eof()
	cRotOrd := Space( GetSx3Cache("RCH_ROTEIR", "X3_TAMANHO") )
	dbSeek(xFilial("RCH")+cProces+cRotOrd, .F.)
EndIf 
While !Eof() 
	If (RCH->RCH_DTFIM >= dData) .And. (RCH->RCH_DTINI <= dData) .AND. (RCH->RCH_PROCES == cProces) .And. RCH->RCH_ROTEIR == cRotOrd
			cConteudo 	:= &(cCampo)
			EXIT	
	Endif
	dbSkip()
EndDo

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura o arquivo da Empresa                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
If lTransfEmp 
	EmpChangeTable( "RCH" , cEmpAte , __cSvEmpAnt , 4 )
Endif 	

dbSelectArea( "RCH" )
dbSetOrder(1)

RestArea( aArea )
	
Return(cConteudo)

/*
-------------------------------------------------------------
Query com as informações da SR3 para atender gestão publica
-------------------------------------------------------------*/
Static Function QUERYSR3()
Local cQuery  := ""	

If Select("TRBSR3") > 0
	TRBSR3->( dbCloseArea())
EndIf

cQuery += " SELECT * " 
cQuery += " FROM "  
cQuery += + RetSqlName("SR3") +  " SR3 "  
cQuery += " WHERE " 
cQuery += " SR3.R3_FILIAL = '"+SRA->RA_FILIAL+ "' AND "
cQuery += " SR3.R3_MAT = '"+SRA->RA_MAT+ "' AND "
cQuery += " SR3.D_E_L_E_T_ = ' ' AND "
cQuery += " SR3.R3_DATA <= '"+dTos(dDataTab)+"' "
cQuery += " Order by R3_DATA DESC ,R3_SEQ DESC "
cQuery = ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRBSR3",.T.,.T.)

If Select("TRBSR7") > 0
	TRBSR7->( dbCloseArea())
EndIf

cQuery := " SELECT * " 
cQuery += " FROM "  
cQuery += + RetSqlName("SR7") +  " SR7 "  
cQuery += " WHERE " 
cQuery += " SR7.R7_FILIAL = '"+SRA->RA_FILIAL+ "' AND "
cQuery += " SR7.R7_MAT = '"+SRA->RA_MAT+ "' AND "
cQuery += " SR7.D_E_L_E_T_ = ' ' AND "
cQuery += " SR7.R7_DATA <= '"+dTos(dDataTab)+"' " 
cQuery += " Order by R7_DATA DESC ,R7_SEQ DESC "
cQuery = ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRBSR7",.T.,.T.)

Return
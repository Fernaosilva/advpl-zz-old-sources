#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM090.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GPEM090	³ Autor    ³ Recursos Humanos        ³ Data ³ 09/12/09      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³      Gera arquivo magnetico de seguro desemprego                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	   		    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.	  	 	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ FNC            ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Allyson M.  ³30/08/10³00000018051/2010³Ajustes p/ AllTrim no campo RA_PIS.       ³±±
±±³Claudinei S.³22/05/13³00000009771/2013³Ajustes no tamanho dos perguntes de Filial³±±
±±³            ³        ³          THCBQM³para Gestao Corporatia e ajuste dos helps.³±±
±±³Allyson M   ³27/08/13|TGWGPD  		 |Ajuste p/ tratamento do campo M0_CEI no   ³±±
±±³            ³        |        		 |array aInfo.								³±±
±±³Gustavo M   ³13/05/14|TPCATB  		 |Ajuste nos valores de salario para respei ³±±
±±³            ³        |        		 |tar os decimais.							³±±
±±³Renan Borges³29/07/14|TQDJAO  		 |Ajuste para gerar o arquivo de requerimen-³±±
±±³            ³        |        		 |to do seguro desemprego via web com as in-³±±
±±³            ³        |        		 |formações de DDD e telefone.              ³±±
±±³Renan Borges³29/07/14|TQDSJZ  		 |Ajuste para gerar o arquivo de requerimen-³±±
±±³            ³        |        		 |to do seguro desemprego via web com o nome³±±
±±³            ³        |        		 |do arquivo fiel ao que é passado nos para-³±±
±±³            ³        |        		 |metros do relatório.                      ³±±
±±³M. Silveira ³10/10/14|TQPFJE  		 |Retirado o retorno da linha no Trailler   ³±±
±±³            ³        |        		 |porque estava gerando erro no validador.  ³±± 
±±³Marcia Moura³13/11/14|TQVFXL  		 |Alterada a gravacao de PIS, CTPS e Numero ³±±
±±³            ³        |        		 |do endereco no compelmento                ³±±
±±³Henrique V. ³06/01/15|TRGTLF  		 |Criado tratamento para os campos          ³±±
±±³            ³        |        		 |RA_DDDFONE e RA_TELEFON para que seja gera³±±
±±³            ³        |        		 |do corretamente o arquivo SD do seguro    ³±±
±±³            ³        |        		 |desemprego. Criado também no relatório uma³±±
±±³            ³        |        		 |seção para informar os dados enviados com ³±±
±±³            ³        |        		 |inconsistências                           ³±±
±±³Henrique V. ³15/01/15|TRGTLF  		 |Criada funcao TrataTel para tratar o campo³±±
±±³            ³        |        		 |RA_TELEFON                                ³±±  
±±³Marcia Moura³02/04/15|TSAYGF  		 |Deletar o arquivo anterior para que, ao   ³±±
±±³            ³        |        		 |criar o novo arquivo o nome sempre fique  ³±±  
±±³            ³        |        		 |com letras maiusculas                     ³±±  
±±³Renan Borges³06/04/15|TRZEP6  		 |Ajuste para gerar o arquivo de requerimen-³±±
±±³            ³        |        		 |to do seguro desemprego via web quando fun³±±
±±³            ³        |        		 |cionário foi demitido em mês posterior ao ³±±
±±³            ³        |        		 |mês da folha aberta.                      ³±±
±±³Renan Borges³13/04/15|TSBSEY  		 |Ajuste para para mostrar as informações re³±±
±±³            ³        |        		 |ferente aos 3 últimos salários corretamen-³±±
±±³            ³        |        		 |te.                                       ³±±
±±³L.Trombini  ³23/04/15|TRZGTA  		 |Ajuste para aceitar qualquer nome para o  ³±±
±±³            ³        |        		 |arquivo a ser gerado respeitando extensao ³±±
±±³L.Trombini  ³28/04/15|TRZGTA  		 |Ajuste no .CH devido a troca da validação ³±±
±±³            ³        |        		 |no arquivo respeitando extensao".SD"	    ³±±
±±³L.Trombini  ³11/05/15|TSAWI5    		 |Ajuste para demonstrar na seleção dos Fun-³±±
±±³            ³        |        		 |cionarios,o Codigo da Rescisão e descrição³±±
±±³L.Trombini  ³15/05/15|TSAWI5  		 |NOVA CARGA DO PROGRAMA ajuste Marca/Desmar³±±
±±³     	   ³22/05/15|TSAWI5  		 |NOVA CARGA DO PROGRAMA devido TFS			³±±
±±³Christiane V³26/05/15|TSCDF0    		 |Ajuste para considerar o param. mv_par18  ³±±
±±³Claudinei S.³26/06/15³TSR094          ³Ajustada a REG_TIPO01() para que caso seja³±±
±±³            ³        ³                ³utilizado o campo RA_NOMECMP o conteudo   ³±±
±±³            ³        ³                ³deste campo seja utilizado no arquivo.    ³±±  
±±³Raquel Hager³01/07/15|TSCDF0    		 |Criacao de ponto de entrada e remocao de  ³±±
±±³			   ³        |       		 |parametro 18.								³±±
±±³Renan Borges³02/07/15|TSTEV5  		 |Ajuste para gerar o arquivo de requerimen-³±±
±±³            ³        |        		 |to do seguro desemprego via web quando fun³±±
±±³            ³        |        		 |cionário foi demitido em mês posterior ao ³±±
±±³            ³        |        		 |mês da folha aberta.                      ³±±
±±³Marcia Moura³17/02/16|TUMBTV    		 |Alterar a gravação do camp Telefone para  ³±±
±±³            ³        |          		 |9 digitos                                 ³±±
±±³Allyson M   ³07/03/16|TUMZRK    		 |Ajuste p/ geracao do arquivo quando for   ³±±
±±³            ³        |          		 |executado pelo smartclient html: o arquivo³±±
±±³            ³        |          		 |sera criado no servidor e depois copiado  ³±±
±±³            ³        |          		 |p/ maquina local do usuario  				³±±
±±³Mariana M   ³20/04/16|TTIDF9    		 |Ajuste no help da pergunta 16, complemen- ³±±
±±³            ³        |          		 |tando sua descrição						³±±
±±³Marcia Moura³24/10/16|TVKQM7            |Ajuste para a gravacao do numero da CTPS³±±
±±³            ³        ³                  |considerando 8 digitos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM090()

Local oDlg
Local nOpca 	:=	0
Local aSays 	:=	{}                 
Local aButtons	:= 	{} //<== arrays locais de preferencia
Local aFilterExp:=	{} //Expressao de filtro

Local oAltera
Local cAltera       
Local nOpcao	:= 0

Private aRetFiltro
Private cSraFilter
Private cSrgFilter
Private nTamCC	:= TamSX3("RA_CC     ")[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta grupo de perguntas no SX1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

Private lAbortPrint := .F.
Private cCadastro := OemtoAnsi(STR0001)		//"Requerimento de seguro desemprego"
Pergunte("GPM090",.F.)

/* Retorne os Filtros que contenham os Alias Abaixo */
aAdd( aFilterExp , { "FILTRO_ALS" , "SRA"     	, .T. , ".or." } )
aAdd( aFilterExp , { "FILTRO_ALS" , "SRG"     	, NIL , NIL    } )
/* Que Estejam Definidos para a Função */
aAdd( aFilterExp , { "FILTRO_PRG" , FunName() 	, NIL , NIL    } )

AADD(aSays,STR0002 )//"Este programa gera arquivo de Requerimento de Seguro Desemprego
AADD(aSays,STR0003)	//"via WEB"
                                            
AADD(aButtons, { 17,.T.,{|| aRetFiltro := FilterBuildExpr( aFilterExp ) } } )
AADD(aButtons, { 5,.T.,{|| Pergunte("GPM090",.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpm090OK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1                      
	ProcGpe({|lEnd| GPM090Processa()},,,.T.)	// Chamada do Processamento
EndIf

Return Nil 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPM090Processa³ Autor ³ Andreia Santos   ³ Data ³ 10/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPM090Processa()                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GPM090Processa() 

Local nVezes		:= 0
Local aArea			:= getArea()
Local nPos 			:= 0
Local aCampos		:={}
Local cArqTmp

Private cFile
Private nHandle
Private cRecol	:= ""
Private dAuxPar01

Private cArqNome
Private cCGC	:= Space(15)

Private nTotal 	:= 0     
Private cVerbas := ""

//Campos para seleção dos funcionarios.
AADD(aCampos,{"TSGD_FLAG" ,"C",2,0}) 
AADD(aCampos,{"TSGD_FIL"  ,"C",TAMSX3("RA_FILIAL")[1],TAMSX3("RA_FILIAL")[2]} ) 
AADD(aCampos,{"TSGD_MAT"  ,"C",TAMSX3("RA_MAT")[1]   ,TAMSX3("RA_MAT")[2]} )
AADD(aCampos,{"TSGD_NOME" ,"C",TAMSX3("RA_NOME")[1]   ,TAMSX3("RA_NOME")[2]} )
AADD(aCampos,{"TSGD_TIPO" ,"C",3 ,0 } )
AADD(aCampos,{"TSGD_DESC" ,"C",30 ,0 } )
AADD(aCampos,{"TSGD_RSRA" ,"N",10 ,0 } )
AADD(aCampos,{"TSGD_RSRG" ,"N",10 ,0 } )  

cArqTmp := CriaTrab(aCampos)

IF SELECT("TSEGDES") > 0
	TSEGDES->( dbclosearea() )
ENDIF

dbUseArea( .T.,, cArqTmp, "TSEGDES", .F., .F. )

//--Paramentros Selecionados 
dAuxPar01	:= mv_par01				 	// Data base
cFile 		:= mv_par02 				//  Arquivo Destino
cFilDe		:= mv_par03					//	Filial De
cFilAte		:= mv_par04					// 	Filial Ate
cCcDe		:= mv_par05					//	Centro de Custo De
cCcAte		:= mv_par06					//	Centro de Custo Ate
cMatDe		:= mv_par07					//	Matricula De
cMatAte		:= mv_par08					//  Matricula Ate

dDemisDe	:= mv_par09					// 	Data de Demissao De
dDemisAte	:= mv_par10					// 	Data de Demissao Ate
dGeraDe		:= mv_par11					//	Data de Geracao De
dGeraAte	:= mv_par12					//	Data de Geracao Ate
dHomolDe	:= mv_par13					//	Data de homologacao De
dHomolAte	:= mv_par14					//	Data de homologacao Ate

cFilResp	:= mv_par15					//	Empresa/Filial Responsavel e Centralizadora

// Ponto de entrada para inclusao de um numero
// maior de verbas atraves da variavel cVerbas
If ExistBlock("GPM090VERB")
	ExecBlock( "GPM090VERB",.F.,.F., {cVerbas} ) 
EndIf

cVerbas 	+= ALLTRIM(mv_par16)
cVerbas 	+= ALLTRIM(mv_par17)

fTransVerba()

 
//-- O nome do arquivo tera a validação somente da extensão .SD  
cFile :=Upper(cFile)

If "." $ cFile
	nPos := at(".",cFile)
	if Substr(cFile,nPos,nPos+2) <> ".SD"
		Aviso(STR0005,STR0018,{"OK"},,STR0019)//"Atencao "##"A extensão do nome do arquivo destino devera ser '.SD'"##"Extensão do Nome do arquivo invalida"
		Return Nil
	Endif
else
	cFile := alltrim(cFile)+".SD"
endif	
                           

cArqNome := CriaTrab(,.F.)
cArqNome := RetArq(__LocalDriver,cArqNome,.T.)
If !Gp090Cria(cArqNome)
	Aviso( STR0008,STR0009, { "Ok" },,STR0010 ) //"Nao foi possivel abrir o arquivo temporario SEGDES. ##Verifique se este processo já está sendo executado em outra estação."###"Erro ao abrir o arquivo"
	Return
Endif

dbSelectArea("SEG")
dbCloseArea()
While MSFile(cArqNome,,__LocalDriver)     
	nVezes ++
	If nVezes >= 10
		Aviso( STR0005,STR0011+'"'+cArqNome +'"', { "Ok" },,STR0012 ) //"Nao foi possivel excluir o arquivo "###"Erro ao Excluir arquivo"
		Return
	EndIf	
	FErase(cArqNome)
	FErase(FileNoExt(cArqNome)+"1"+OrdBagExt()) 
EndDo	          

If !Gp090Cria(cArqNome)
	Aviso( STR0008,STR0009, { "Ok" },,STR0010 ) //"Nao foi possivel abrir o arquivo temporario SEGDES. Verifique se este processo já está sendo executado em outra estação."###"Erro ao abrir o arquivo"
	Return
Endif

//--Funcao de Processamento Selecionado pelos Parametros
fProcFunc()

//-- Apaga o indice do SEGDES
f090ApIndice(cArqnome)

RestArea(aArea)
Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fProcFunc     ³ Autor ³ Andreia Santos   ³ Data ³ 17/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento por filial                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM680                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Static Function fProcFunc()

Local cFilAnterior	:= 	Replicate("!", FWGETTAMFILIAL)
Local cTipo			:=	""
Local l1aVez		:= 	.T.
Local cInsc			:=	""
Local cAvPrevio		:=  ""
Local aArea			:= getArea()
Local cMesAno		:= GetMv("MV_FOLMES",NIL,"")

Local cInfo			:= ""
Local aInfo			:= {}

Private aLog		:= {}
Private aTitle		:= {}
Private aTotRegs	:= array(05)
Private aCodfol		:= {}

aFill(aTotRegs,0)     

dbSelectArea("SRA")
dbSeek( cFilDe , .T. )

If SRA->RA_FILIAL > cFilAte
	Help(" ",1,"GPM600SFIL")
	f090ApIndice(cArqnome)
	RestArea( aArea )
	Return Nil
EndIf

GPProcRegua(SRA->(RecCount()))

If len( cCCDe)# nTamCC
	cCCde := alltrim( cCCDe )+ space(nTamCC-len(alltrim( cCCDe )))	
EndIf 

If len( cCCAte)# nTamCC
	cCCAte := alltrim( cCCAte )+ space(nTamCC-len(alltrim( cCCAte )))	
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os Filtros                                 	 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSraFilter	:= GpFltAlsGet( aRetFiltro , "SRA" )
cSrgFilter	:= GpFltAlsGet( aRetFiltro , "SRG" )

While SRA->(!Eof()) .And. SRA->RA_FILIAL <= cFilAte
	
	If cFilAnterior # SRA->RA_FILIAL

		If !fInfo(@aInfo,SRA->RA_FILIAL) .or. !( Fp_CodFol(@aCodFol,SRA->RA_FILIAL) )
			Exit
		EndIf
        
		If aInfo[15] == 1 .Or. ( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ) )// CEI
			cInfo := "2"
		Else
			cInfo := "1"			// CGC/CNPJ
		EndIf

		cFilAnterior := SRA->RA_FILIAL

	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Aborta o Processamento                             	 	     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		Exit
	Endif

	GPIncProc(SRA->RA_FILIAL+" - "+SRA->RA_MAT+" - "+SRA->RA_NOME)

	// Nao gerar conforme o parametro Funcionario De/Ate
	If SRA->RA_MAT < cMatDe .Or. SRA->RA_MAT > cMatAte
		SRA->( dbSkip())
		Loop
	EndIf

	If SRA->RA_CC < cCcDe .Or. SRA->RA_CC > cCcAte
		SRA->( dbSkip())
		Loop
	EndIf

 	If !Empty( cSraFilter )
 		If !( &( cSraFilter ) )
			SRA->( dbSkip())
			Loop
 		EndIf
 	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura no Arquivo de Cabecalho da Rescisao "SRG"            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SRG")
	If SRG->( dbSeek( SRA->RA_FILIAL+SRA->RA_MAT ) .and. ( RG_FILIAL $ fValidFil()  ) ) //Consiste Filial 
		
		If !(MesAno( SRG->RG_DATADEM )  > cMesAno)
			If !( SRA->RA_RESCRAI $ "11*12" )
				SRA->( dbSkip())
				Loop
			EndIf
		Else
			If !(fPHist82(SRA->RA_FILIAL,'32',SRG->RG_TIPORES,46,2) $ "11*12")
				SRA->( dbSkip())
				Loop
			EndIf
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o filtro no cabecalho de rescisao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	If !Empty( cSrgFilter )
	 		If !( &( cSrgFilter ) )
				SRA->( dbSkip())
				Loop
	 		EndIf
	 	EndIf	

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Consiste Periodos do SRG                                      ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If  SRG->(;
					(RG_DATADEM < dDemisDe .or. RG_DATADEM > dDemisAte) .or.;
					(RG_DTGERAR < dGeraDe .or. RG_DTGERAR > dGeraAte) .or. ;
					(RG_DATAHOM < dHomolDe .or. RG_DATAHOM > dHomolAte) .or. ;	
					RG_EFETIVA == "N"  ;
				 )	   
				 
			SRA->( dbSkip())
			Loop
		Endif

		//-- Pis em branco
		If Empty(SRA->RA_PIS)
			If aTotRegs[1]== 0
				cLog := STR0014+STR0015        //"Nao Enviado(s) - "### "PIS INVALIDO" 
				Aadd(aTitle,cLog)  
				Aadd(aLog,{})
				aTotRegs[1] := len(aLog)
		    EndIf
			Aadd(aLog[aTotRegs[1]],SRA->RA_FILIAL+"-"+SRA->RA_MAT+" - "+SRA->RA_NOME) 
			SRA->(dbSkip())
			Loop
		EndIf
		
		IF Empty(SRA->RA_DDDFONE) .Or. Empty(SRA->RA_TELEFON) .Or. Len(Alltrim(SRA->RA_TELEFON)) < 8
			If aTotRegs[2]== 0
				cLog := "Funcionário(s) Enviado(s) com Dado(s) Inconsistente(s) - Não Impede a Operação" 
				Aadd(aTitle,cLog)  
				Aadd(aLog,{})
				aTotRegs[2] := len(aLog)
		    EndIf
		    IF Empty(SRA->RA_DDDFONE) .And. (Empty(SRA->RA_TELEFON) .Or. Len(Alltrim(SRA->RA_TELEFON)) < 8)
				Aadd(aLog[aTotRegs[2]],SRA->RA_FILIAL+"-"+SRA->RA_MAT+" - "+SRA->RA_NOME+" - "+;
					"DDD" + " / " + "Telefone")
			ElseIf Empty(SRA->RA_DDDFONE)
				Aadd(aLog[aTotRegs[2]],SRA->RA_FILIAL+"-"+SRA->RA_MAT+" - "+SRA->RA_NOME+" - "+;
					"DDD")
			Else
				Aadd(aLog[aTotRegs[2]],SRA->RA_FILIAL+"-"+SRA->RA_MAT+" - "+SRA->RA_NOME+" - "+;
					"Telefone")
			EndIf
		EndIf
		
		GRVMARK() //Função para gravar na tabela temporaria para escolha
		
	Endif
	SRA->( dbSkip())
EndDo

fMarkSegR() // Função para a escolha dos funcionarios

If ! lAbortPrint
	FGeraTxt()            
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina de Log de Ocorrencias. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

fMakeLog(aLog,aTitle,,,"SD"+DTOS(mv_par01),STR0016,"M","P",,.F.) //"Log de ocorrencias - Seguro Desemprego"

RestArea(aArea)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ REG_TIPO00³ Autor ³ Andreia dos Santos   ³ Data ³ 09/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registro das informacoes do responsavel                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ REG_TIPO00()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REG_TIPO00()

Local c00Grava
Local aInfo		:=	{}
Local cCodigo	:=  ""
Local cInfo		:=	""

// Tipo de Inscricao            
If !fInfo(@aInfo,substr(cFilResp,3,FWGETTAMFILIAL),Substr(cFilResp,1,2))
	Return .T.
EndIf

// Tipo de inscricao da Empresa
If aInfo[15] == 1 .Or. ( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ) )	// CEI
	cInfo:= "2"
ElseIf aInfo[15] == 3		// CPF
	cInfo:= "3"
Else
	cInfo:= "1"				// CGC/INCRA
EndIf

cCodigo := If( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ), aInfo[27], aInfo[8] )

//																			De 	Ate Tam	 Descricao
c00Grava	:= "00"														// 001	002	002	 Sempre "00"
c00Grava	+= Left(cInfo+Space(01),01)									// 003	003	001	 1- CGC/CNPJ 2-CEI 
c00Grava	+= strzero(val(alltrim(cCodigo)),14)						// 004	017	014	 Inscricao
c00Grava	+= "001"													// 018	020	003	 Versao do layout
c00Grava	+= Space(280)												// 018	300	283	 Filler       
c00Grava 	+= CHR(13) + CHR(10)										// Fim de linha
                         
GravaSegDes(c00Grava,"00")

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ REG_TIPO01³ Autor ³ Andreia dos Santos   ³ Data ³ 09/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registro das informacoes da empresa                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ REG_TIPO01()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REG_TIPO01(cAuxFil,aInfo,cInfo)

Local c01Grava		:= ""
Local cCbo	  		:= fCodCBO(SRA->RA_FILIAL,SRA->RA_CODFUNC,dAuxPar01,.T.)
Local cGrauInstr	:= fGrauInstr()
Local cIndeniz   	:= fPHist82(SRA->RA_FILIAL,'32',SRG->RG_TIPORES,32,1)

Local nVAlUlt 		:= 0
Local nValPen		:= 0
Local nValant		:= 0
Local nValUltSal	:= 0
Local nValPenSal	:= 0
Local nValAntSal	:= 0
Local cMesAno		:= GetMv("MV_FOLMES",NIL,"")
Local dDTUltSal 	:= ctod("")
Local dDtDemis		:= IF(MesAno( SRG->RG_DATADEM )  > cMesAno , SRG->RG_DATADEM , SRA->RA_DEMISSA )	//-- Data do Ultimo Salario

Local dDTPenSal		:= ctod("")
Local dDTAntSal		:= cTod("")
Local cEnderec		:= SRA->RA_ENDEREC
Local cCompl		:= SRA->RA_COMPLEM
Local cNumero		:= SRA->RA_NUMENDE
Local cNome			:= ""
Local nAux			:= ""
Local nAt			:= 0
Local nEnd			:= 0
                       
	If !empty(cNumero) // Numero foi cadastrado separadamente
		cCompl  := Alltrim(cNumero)+" "+SRA->RA_COMPLEM
	else
		If (nAt	:= At(",",cEnderec)) >0
			nAux := 1
		ElseIf (nAt	:= At("N§",cEnderec)) >0
			nAux := 2
		ElseIf (nAt	:= At("N.",cEnderec)) > 0
			nAux := 2
		ElseIf (nAt	:= At("Nº",cEnderec)) > 0
			nAux := 2
		ElseIf (nAt	:= At("N-",cEnderec)) > 0
			nAux := 2
		EndIf
		                        
		If nAt > 0
			nEnd	:= nAt+nAux
			cCompl  := Alltrim(Substr(cEnderec,nEnd,16 ))+" "+SRA->RA_COMPLEM
			cEnderec:= Substr(cEnderec,1,nAt-nAux)
		EndIf
	Endif
	                                                   
cGrauInstr := If( cGrauInstr == "11","10",If(cGrauInstr == "12","11",cGrauInstr))
cGrauInstr := strzero( Val(cGrauInstr),2 )

//+--------------------------------------------------------------+
//³ Pesquisando os Tres Ultimos Salarios ( Datas e Valores )     ³
//+--------------------------------------------------------------+	

//-- Data do Ultimo Salario 
dDTUltSal 	:= If(Month(dDtDemis)-1 != 0, CtoD('01/' +StrZero(Month(dDtDemis)-1,2)+'/'+Right(StrZero(Year(dDtDemis),4),2)),CtoD('01/12/'+Right(StrZero(Year(dDtDemis)-1,4),2)) )
If MesAno(dDTUltSal) < MesAno(SRA->RA_ADMISSA)
	dDTUltSal 	:= CTOD("  /  /  ")
 	nValUltSal 	:= 0.00
Endif					


//-- Data do Penultimo Salario.
dDTPenSal := If(Month(dDTUltSal)-1#0,CtoD('01/' +StrZero(Month(dDTUltSal)-1,2)+'/'+Right(StrZero(Year(dDTUltSal),4),2)),CtoD('01/12/'+Right(StrZero(Year(dDTUltSal)-1,4),2)) )
If MesAno(dDtPenSal) < MesAno(SRA->RA_ADMISSA)
	dDTPenSal 	:= CTOD("  /  /  ")
	nValPenSal 	:= 0.00
EndIf

//-- Data do Antepenultimo Salario.	
dDTAntSal := If(Month(dDtPenSal)-1#0,CtoD('01/'+StrZero(Month(dDtPenSal)-1,2)+'/'+Right(StrZero(Year(dDtPenSal),4),2)),CtoD('01/12/'+Right(StrZero(Year(dDtPenSal)-1,4),2)) )	
If MesAno(dDtAntSal) < MesAno(SRA->RA_ADMISSA)
	dDTAntSal 	:= CTOD("  /  /  ")
	nValAntSal 	:= 0.00
Endif
	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Busca Salario ( + verba incorporada)do Movto Acumulado                 ³  
³Somar verbas informadas nos parametros                                 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/ 	

//--Ultimo 
If !Empty(dDTUltSal)              
	nValUltSal := fBuscaAcm(cVerbas + acodfol[318,1]  ,,dDTUltSal,dDTUltSal,"V")	//-- Salario do mes + verbas que incorporaram  ao salario
	//--Pesquisa no movimento mensal quando o mes corrente estiver aberto
	//--e nao encontrar salario nos acumulados anuais.
	If MesAno(dDTUltSal) == SuperGetMv("MV_FOLMES")
		If SRC->(Dbseek(SRA->(RA_FILIAL+RA_MAT)))
			While !SRC->(eof()) .And. SRA->(RA_FILIAL+RA_MAT) == SRC->(RC_FILIAL+RC_MAT)
				If SRC->RC_PD $cVerbas + acodfol[318,1]
					nValUltSal += SRC->RC_VALOR
				Endif
				SRC->(dbskip())
			Enddo
		Endif
	Endif
Endif		   

//--  Inclusao verbas que incorporam  ao salario 
fSomaSrr(StrZero(Year(dDTUltSal),4), StrZero(Month(dDTUltSal),2), cVerbas, @nValUlt)
 //--Penultimo 
If !Empty(dDTPenSal)              
	nValPen := fBuscaAcm(cVerbas + acodfol[318,1]  ,,dDTPenSal,dDTPenSal,"V")	//-- Salario do mes + verbas que incorporaram  ao salario
Endif
//--Antepenultimo
If !Empty(dDTAntSal)
	nValAnt := fBuscaAcm(cVerbas + acodfol[318,1]   ,,dDTAntSal,dDTAntSal,"V") 	//-- Salario do mes + verbas que incorporaram  ao salario 
Endif

//Verifica se o nome completo esta preenchido (RA_NOMECMP) se estiver utiliza ele senao utiliza o nome do funcionario (RA_NOME).
cNome:= Gpa900Nome()
	
//--Somar verbas informardas aos salarios
nValUltSal += nValUlt
nValPenSal += nValPen
nValAntSal += nValAnt

//											     			De	Ate	Tam			Descricao
c01Grava := "01"										//  001	002	002			Sempre 01
c01Grava += Left(SRA->RA_CIC+space(11),11 )			//  003	013	011			CPF
c01Grava +=	Left(cNome+space(40),40 )         			//	014	053	040			NOME        
c01Grava +=	Left(cEnderec+space(40),40)					//	054	093	040			Logradouro           
c01Grava +=	Left(cCompl+space(16),16)		   			//	094	109	016			Complemento endereco
c01Grava +=	Left(SRA->RA_CEP+space(08),08 )            //	110	117	008			CEP           
c01Grava += Left(SRA->RA_ESTADO+space(02),02 )			//	118	119	002			UF      
c01Grava += Strzero(Val(Left(SRA->RA_DDDFONE+space(02),02)),02,0)			//	120	121	002			DDD   
c01Grava += TrataTel(AllTrim(SRA->RA_TELEFON))			//	122	129	009			TELEFONE
c01Grava += Left(SRA->RA_MAE+Space(40),40)				//	131	169	040			Nome da mae
c01Grava += Strzero(val(SRA->RA_PIS), 11)				//	171	180	011			PIS-PASEP  
c01Grava += Strzero(val(SRA->RA_NUMCP), 8)				//	182	188	008			Nr. CTPS 
c01Grava +=	Left(SRA->RA_SERCP+Space(05),05)			//	190	193	005			SerIe CTPS
c01Grava +=	Left(SRA->RA_UFCP+Space(02),02)			//	195	195	002			UF CTPS                     
c01Grava +=	Left(cCBO+Space(06),06)						//	197	201	006			CBO 
c01Grava +=	Transforma(SRA->RA_ADMISSA)					//	203	209 008			Data Admissao
c01Grava +=	Transforma(dDTDemis)						//	211	217	008			Data Demissao
c01Grava +=	If(SRA->RA_SEXO=="M","1","2")				//	282	218	001			Sexo
c01Grava +=	cGrauInstr									//	220	220	002			Grau Instrucao
c01Grava +=	Transforma(SRA->RA_NASC)					//	222	228	008			Data Nascimento
c01Grava +=	StrZero(Int(SRA->RA_HRSEMAN),2)				//	230	230	002			Horas Trabalhadas
c01Grava +=	StrZero(nValAntSal * 100,10)						//	232	240	010			AntePenultimo salario
c01Grava +=	StrZero(nValPenSal * 100,10)						//	242	250	010			Penultimo Salario
c01Grava +=	Strzero(nValUltSal * 100,10)						//	252	260	010			Ultimo salario
c01Grava +=	"00"      									//	262	262	002			Nr. meses trabalhados
c01Grava +=	"0"											//	263	263	001			Recebeu 6 ult
c01Grava +=	If( cIndeniz == "I","1","2" )				//	264	264	001			Aviso previo indenizado
c01Grava +=	"000"										//	265	267	003			codigo Banco
c01Grava +=	"0000"										//	268	271	004			Codigo Agencia
c01Grava +=	"0"											//	272	272	001			DV Agencia
c01Grava +=	space(027)									//	273	300	028			Filler
c01Grava += CHR(13)+CHR(10)								//	Fim de linha

GravaSegDes(c01Grava,"01")

//-- Funcionario enviado
If aTotRegs[3]== 0
	cLog := "Funcionario(s) enviado(s)"
	Aadd(aTitle,cLog)  
	Aadd(aLog,{})
	aTotRegs[3] := len(aLog)
EndIf
Aadd(aLog[aTotRegs[3]],SRA->RA_FILIAL+"-"+SRA->RA_MAT+" - "+SRA->RA_NOME) 

nTotal++


Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ REG_TIPO99³ Autor ³ Andreia dos Santos   ³ Data ³ 09/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registro Trailler                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ REG_TIPO99(ExpA1,ExpC1,)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEm090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REG_TIPO99(aInfo,cInfo)

Local c099Grava

//																		De  Ate	Tam		Descricao
c099Grava := "99"	 												//	001	002	002		Sempre "99"
c099Grava += StrZero(nTotal,5)                     					//	003	007	005		total de requerimentos informados
c099Grava += space(293)                                           	//	008	300	293		Filler              
//c099Grava += CHR(13)+CHR(10)										//	Fim de linha    (Retirado em 10/2014 por gerar erro no validador)

FWrite(nHandle,c099Grava)

Return( .T.) 



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GravaSegDes³ Autor ³ Andreia dos Santos  ³ Data ³ 23/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os dados no arquivo temporario                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GravaSegDes(ExpC1)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Dados da string                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM090()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaSegDes(cCampo,cTipo)

Local cSeek		:=	""
Local lFound
Local c00Campo	:=	""
Local c01Campo	:=	""

Local aArea 	:= GetArea()                
// cTipo: 		00-Registro Header.
//        		01-Registro requerimento.
//				99-Registro Trailler.

dbSelectArea("SEG")             
If cTipo $ "00"				// Tipo+Tipo Insc+Insc
	cSeek := cTipo+Substr(cCampo,3,15)
ElseIf cTipo $ "01"		// SEG_TIPO+SEG_CPF 
	cSeek := cTipo+space(15)+Substr(cCampo,3,11)
EndIf

If Empty(cSeek)
	lFound := .T.
Else
	If dbSeek(cSeek)
		lFound 	:= .F.
		// Sempre grava os dados da 1a empresa gerada
		If cTipo == "00" 
			c00Campo:= SEG->SEG_TEXTO
		ElseIf cTipo $ "01"
			c01Campo:= SEG->SEG_TEXTO
		EndIf	
	Else
		lFound := .T.	
	EndIf
EndIf

RecLock("SEG",lFound)
If lFound
	If cTipo == "01"
	 	SEG->SEG_TINSC 	:= Space(01)
		SEG->SEG_INSC	:= Space(14)
	Else	
  		SEG->SEG_TINSC 	:= Substr(cCampo,3,1)
		SEG->SEG_INSC	:= Substr(cCampo,4,14)
	EndIf						
	SEG->SEG_TIPO	:= cTipo
EndIf	

If cTipo $ "01"
	SEG->SEG_CPF	:= Substr(cCampo,03,11)
	SEG->SEG_ADMISS	:= Substr(cCampo,167,4)+Substr(cCampo,165,2)+Substr(cCampo,163,2)
	SEG->SEG_EMFIMA	:= cEmpAnt+SRA->RA_FILIAL+SRA->RA_MAT
EndIf	           
	                             
If !lFound             
	If cTipo == "00"
		SEG->SEG_TEXTO		:= c00Campo
	ElseIf cTipo $ "01"
		SEG->SEG_TEXTO		:= c01Campo				
	EndIf	
Else	
	SEG->SEG_TEXTO	  		:= cCampo
EndIf	
MsUnlock()
	                                         
RestArea(aArea)	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunction  ³GPM090Ok  ºAutor  ³Microsiga           º Data ³  09/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GPM090Ok()
Return (MsgYesNo(OemToAnsi(STR0004),OemToAnsi(STR0005))) //"Confirma configura‡„o dos parƒmetros?"##"Aten‡„o"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FGeraTXT     ³ Autor ³ Andreia Santos   ³ Data ³ 09/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que gera arquivo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FGeraTxt()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM090                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FGeraTxt()

Local aGetArea	:= GetArea()
Local aFile		:= {}
Local cFuncCpy	:= "CpyS2TW"
Local lHtml		:= (GetRemoteType() == 5)//SmartClient HTML
Local lLinux	:= IsSrvUnix()

// Gera arquivo
cFile	:=	Alltrim(cFile)
cFile := UPPER(cFile) 
fErase(cFile)

If lHtml
	aFile := StrTokArr( cFile, If( lLinux, "/", "\" ) )
	cFile := If( lLinux, "/", "\" ) + aFile[Len(aFile)]
EndIf

nHandle := 	FCREATE(cFile,,,.F.) //Quarto parametro define que o arquivo sera criado com o nome idêntico ao que está sendo passado.
If FERROR() # 0 .Or. nHandle < 0
	Help("",1,"GPM600HAND")
	FClose(nHandle)
	Return Nil
EndIf

// Grava no arquivo SEGDES o Header
REG_TIPO00()

// Arquivo com todos os tipo da GRRF
dbSelectArea("SEG")
dbGoTop()

While SEG->(!Eof())

	FWrite(nHandle,SEG->SEG_TEXTO)
 	
	SEG->( dbSkip() )
EndDo

// Registro Trailler
REG_TIPO99()

FClose(nHandle)

If lHtml
	If FindFunction("CpyS2TW")
		&cFuncCpy.(cFile, .T.)
	Else
		CpyS2T(cFile, cFile)
	EndIf
	fErase(cFile)
EndIf

RestArea(aGetArea)

dbSelectArea("SRA")
dbSetOrder(1)
       
Return Nil


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Transforma³ Autor ³ Cristina Ogura       ³ Data ³ 17/09/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transforma as datas no formato DDMMAAAA                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Transforma(ExpD1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data a ser convertido                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM610                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Transforma(dData)
Return(StrZero(Day(dData),2) + StrZero(Month(dData),2) + Right(Str(Year(dData)),4))


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FGETGRRF ³ Autor ³ J. Ricardo 			³ Data ³ 08/02/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite que o usuario decida onde sera criado o arquivo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM610													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function FGetSegDes()
Local mvRet := Alltrim(ReadVar())
Local l1Vez := .T.

oWnd := GetWndDefault()

While .T.
           
	If l1Vez
	 	cFile := mv_par02
	 	l1Vez := .F.
	Else
		cFile := "" 		
	EndIf
		 	
	If Empty(cFile)
		cFile := cGetFile("SEGURO DESEMPREGO | SEGDES.SD", OemToAnsi(STR0017))//"Selecione Diretorio"
	EndIf
		 				 
	If Empty(cFile)
		Return .F.
	EndIf


	If "." $ cFile
		nPos := at(".",cFile)
		if UPPER(Substr(cFile,nPos,nPos+2)) <> ".SD"
			Aviso(STR0005,STR0018,{"OK"},,STR0019)//"Atencao "##"A extensão do nome do arquivo destino devera ser '.SD'"##"Extensão do Nome do arquivo invalida"
			Return Nil
		Endif
	else
		cFile := alltrim(cFile)+".SD"
	endif	
	&mvRet := Upper(cFile)
	Exit
EndDo

If oWnd != Nil
	GetdRefresh()
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³Gp090Cria ³ Autor ³ Andreia dos Santos    ³ Data ³ 09/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica se o arquivo existe e cria se necessario			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Gp680Cria(cArqNome)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gpm680    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function Gp090Cria(cArqNome)

Local aStru :=	{}
Local cInd	:=	""
Local lCria := 	.F.

cInd	:= "SEG_TIPO+SEG_TINSC + SEG_INSC + SEG_CPF + SEG_ADMISS"

If MSFile(cArqNome,,__LocalDriver)     
	If !MsOpenDbf( .T. , __LocalDriver , cArqNome , "SEG" , .F. , .F. )
		Return(.F.)
	Endif
	IndRegua("SEG",FileNoExt(cArqNome)+"1",cInd,,,STR0013)		//"Selecionando Registros..."
	//--VERIFICA SE EXISTE O CAMPO EMPRESA FILIAL MATRICULA SE NAO EXISTIR VAI CRIAR O ARQUIVO NOVAMENTE	
	If Type("SEG_EMFIMA") == "U"
		dbSelectArea("SEG")
		dbCloseArea()
		lCria := .T.
	Endif
Else
	lCria := .T.	
Endif		
                  
If lCria     
	aStru 	:= 	{{"SEG_TIPO" 	, "C" , 002 , 0 },;
				 {"SEG_TINSC"	, "C" , 001 , 0 },;
				 {"SEG_INSC"	, "C" , 014 , 0 },;
				 {"SEG_CPF"		, "C" , 011 , 0 },;
				 {"SEG_ADMISS"  , "C" , 008 , 0 },;
				 {"SEG_TEXTO"	, "C" , 302 , 0 },;
				 {"SEG_EMFIMA"	, "C" , 010 , 0 } }

	dbCreate(cArqNome,aStru,__LocalDriver)
	dbUseArea( .T.,__LocalDriver, cArqNome, "SEG", If(.F. .OR. .T., !.T., NIL), .F. )
	IndRegua("SEG",FileNoExt(cArqNome)+"1",cInd,,,STR0013)		//"Selecionando Registros..."
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEM090   ºAutor  ³Microsiga           º Data ³  09/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a filial responsavel se existe                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FVerSM0()

Local aArea	:= 	GetArea()
Local nRegSM0	:= 	0
Local lRet	 	:= .F.

dbSelectArea("SM0")
nRegSM0 := RecNo()

If dbSeek(cFilResp)
	lRet := .T.
	cCGC := SM0->M0_CGC
EndIf	
           
dbGoto(nRegSM0)

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncai    ³f090ApIndiceºAutor  ³Microsiga         º Data ³  09/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apaga o indice do arquivo GRRF                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f090ApIndice(cArqNome)
Local nVezes := 0                          
Local cArquivo := FileNoExt(cArqNome)+"1"+OrdBagExt()

dbSelectArea("SEG")
dbCloseArea()
While File(cArquivo)
	nVezes ++
   	If nVezes >= 10
		Aviso( STR0005,STR0011+'"'+cArquivo +'"', { "Ok" },,STR0012 ) //Atencao##"Nao foi possivel excluir o arquivo "###"Erro ao Excluir arquivo"
		Return
	EndIf
	FErase(FileNoExt(cArqNome)+"1"+OrdBagExt())           
	FErase(cArqNome)
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEM090   ºAutor  ³Microsiga           º Data ³  12/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  fTransVerba()
Local cPD	:= ""
Local nX	:= 0

For nX := 1 to Len(cVerbas) step 3 
	cPD += Subs(cVerbas,nX,3)
	cPD += "/" 
Next nX

cVerbas:= cPD

Return( )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Ajustasx1 ºAutor  ³Microsiga           º Data ³  12/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                              
static Function AjustaSX1()

Local aArea := GetArea()    
Local aRegs	:=	{}
Local aHelp	:= 	{}  
Local aHelpE:= 	{}  
Local aHelpI:= 	{}  
Local cHelp	:= ""    
Local cPerg	:= "GPM090"

aHelp	:= {}
aHelpI	:= {}
aHelpE	:= {}


AADD(aHelp,"Informe a data de referência.           " )
       
PutSX1Help("P"+".GPM09001.",aHelp,,,.T.)	

cHelp 	:= ".GPM09001."
Aadd(aRegs,{cPerg,"01", " Data de Referência? ","¿ Data de referencia?  "  , " Data de referencia?","mv_ch1","D", 8 , 0, 0 ,"G","", "mv_par01","","","","","","","","","","","","","","","","","","","","","","","",""	,"","","S",""   , ""   , ""   ,cHelp})

aHelp	:= {}
aHelpI	:= {}
aHelpE	:= {}
cHelp 	:= ""

AADD(aHelp,"Informe o Diretório e o Nome do Arquivo " )
AADD(aHelp,"onde será gerado o Seguro Desemprego.   " )

PutSX1Help("P"+".GPM09002.",aHelp,,,.T.)	

cHelp 	:= ".GPM09002."
Aadd(aRegs,{cPerg,"02","Arquivo Destino?","¿Archivo Destino?","Destination file?","mv_ch2","C",30 ,0 ,0  ,"G","FGetSegDes","mv_par02","","","","c:\system\SEGDES.SD","","","","","","","","","","","","","","","","","","","","",""  ,"","S",""   , ""   , ""   ,cHelp})

aHelp	:= {}

AADD(aHelp,"Informe ou Selecione o Código da Filial " )
AADD(aHelp,"inicial para Filtro dos dados.          " )

PutSX1Help("P"+".RHFILDE.",aHelp,,,.T.)	

cHelp 	:= ".RHFILDE."
Aadd(aRegs,{cPerg,"03", " Filial  De? ","¿ De  Sucursal? "  , " From  Branch?","mv_ch3","C", 8 , 0, 0 ,"G","", "mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","XM0","033","S",aHelp,aHelpI,aHelpE,cHelp})

aHelp	:= {}

AADD(aHelp,"Informe ou Selecione o Código da Filial " )
AADD(aHelp,"Final para Filtro dos dados.            " )

PutSX1Help("P"+".RHFILAT.",aHelp,,,.T.)	

cHelp 	:= ".RHFILAT."
Aadd(aRegs,{cPerg,"04", " Filial  Até? ","¿ A  Sucursal? "  , " To  Branch?","mv_ch4","C", 8 , 0, 0 ,"G","", "mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","XM0","033","S",aHelp,aHelpI,aHelpE,cHelp})

aHelp	:= {}

AADD(aHelp,"Informe ou Selecione o Código do Centro " )
AADD(aHelp,"de Custo Inicial para Filtro dos dados. " )

PutSX1Help("P"+".RHCCDE.",aHelp,,,.T.)	

cHelp 	:= ".RHCCDE."
Aadd(aRegs,{cPerg,"05","Centro Custo De?","¿De Centro de Costo?"   ,"From Cost Center?" ,"mv_ch5","C" ,nTamCC,0      ,0      ,"G" ,""              ,"mv_par05",""    ,""        ,""        ,""                   ,""         ,""     ,""       ,""       ,""       ,""      ,""      ,""       ,""       ,""      ,""      ,""      ,""       ,""       ,""      ,""      ,""     ,""      ,""       ,""     ,"CTT" ,"004"  ,"S"     ,""      , ""     , ""      ,cHelp})

aHelp	:= {}

AADD(aHelp,"Informe ou Selecione o Código do Centro " )
AADD(aHelp,"de Custo Final para Filtro dos dados.   " )

PutSX1Help("P"+".RHCCAT.",aHelp,,,.T.)	

cHelp 	:= ".RHCCAT."
Aadd(aRegs,{cPerg,"06","Centro Custo Até ?","¿A  Centro de Costo?"   ,"To Cost Center?"   ,"mv_ch6","C" ,nTamCC,0      ,0      ,"G" ,"naovazio"      ,"mv_par06",""    ,""        ,""        ,"ZZZZZZZZZZZ"		,""         ,""     ,""       ,""       ,""       ,""      ,""      ,""       ,""       ,""      ,""      ,""      ,""       ,""       ,""      ,""      ,""     ,""      ,""       ,""     ,"CTT" ,"004"  ,"S"     ,""      , ""     , ""      ,cHelp})

aHelp	:= {}

AADD(aHelp,"Informe ou Selecione o Código de        " )
AADD(aHelp,"Matrícula Inicial para Filtro           " )
AADD(aHelp,"dos dados.                              " )

PutSX1Help("P"+".RHMATD.",aHelp,,,.T.)	

cHelp 	:= ".RHMATD."
Aadd(aRegs,{cPerg,"07", " Matrícula  De? ","¿ De  Matricula?  " , " From  Registration?","mv_ch7","C", 6 , 0, 0 ,"G","", "mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SRA","","S",aHelp,aHelpI,aHelpE,cHelp})

aHelp	:= {}

AADD(aHelp,"Informe ou Selecione o Código de        " )
AADD(aHelp,"Matrícula Final para Filtro dos         " )
AADD(aHelp,"dados.                                  " )

PutSX1Help("P"+".RHMATA.",aHelp,,,.T.)	

cHelp 	:= ".RHMATA."
Aadd(aRegs,{cPerg,"08", " Matrícula  Até? ","¿ A  Matricula?  "  , " To  Registration?","mv_ch8","C", 6 , 0, 0 ,"G","", "mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SRA","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Informe a data de demissão inicial para " )
AADD(aHelp,"para filtro dos dados                   " )

PutSX1Help("P"+".GPM09009.",aHelp,,,.T.)	

cHelp 	:= ".GPM09009."
Aadd(aRegs,{cPerg,"09","Data Demissäo De?","¿De Fecha Despido?"   ,"From dismissal date?","MV_CH9","D" ,8 , 0 ,0 ,"G",""        ,"mv_par09","","","","","" ,"","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Informe a data de demissão final para   " )
AADD(aHelp,"filtro dos dados                        " )

PutSX1Help("P"+".GPM09010.",aHelp,,,.T.)	

cHelp 	:= ".GPM09010."
Aadd(aRegs,{cPerg,"10","Data Demissäo Até?","¿A Fecha Despido?"   ,"To dismissal date?"  ,"MV_CH0","D" ,8 , 0 ,0 ,"G","NaoVazio","mv_par10","","","","","" ,"","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Informe a data de geração inicial da    " )
AADD(aHelp,"rescisão, para filtro dos dados         " )

PutSX1Help("P"+".GPM09011.",aHelp,,,.T.)	
		
cHelp 	:= ".GPM09011."
Aadd(aRegs,{cPerg,"11","Data Geraçäo De?"  ,"¿De Fecha Generacion?","From generation date?","MV_CHA","D",8, 0, 0 ,"G",""        ,"mv_par11","","","","","" ,"","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Informe a data de geração final da      " )
AADD(aHelp,"rescisão, para filtro dos dados         " )

PutSX1Help("P"+".GPM09012.",aHelp,,,.T.)	

cHelp 	:= ".GPM09012."
Aadd(aRegs,{cPerg,"12","Data Geraçäo Até?" ,"¿A Fecha Generacion?","To generation date?" ,"MV_CHB","D" , 8, 0, 0 ,"G","NaoVazio","mv_par12","","","","","" ,"","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Informe a data de homologação inicial da" )
AADD(aHelp,"rescisão, para filtro dos dados         " )

PutSX1Help("P"+".GPM09013.",aHelp,,,.T.)
				
cHelp 	:= ".GPM09013."
Aadd(aRegs,{cPerg,"13","Data Homologa. De?","¿De Fecha Homologa.?","From homologation date?","MV_CHC","D",8,0, 0 ,"G",""        ,"mv_par13","","","","","" ,"","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Informe a data de homologação final da  " )
AADD(aHelp,"rescisão, para filtro dos dados         " )

PutSX1Help("P"+".GPM09014.",aHelp,,,.T.)
				
cHelp 	:=	".GPM09014."
Aadd(aRegs,{cPerg,"14","Data Homologa. Até?","¿A Fecha Homologa.?","To homologation date?","MV_CHD","D" ,8 ,0, 0 ,"G","NaoVazio","mv_par14","","","","","" ,"","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Informe o código da empresa e da filial " )
AADD(aHelp,"que será responsável pelas informações  " )
AADD(aHelp,"geradas no Seguro Desemprego.           " )

PutSX1Help("P"+".GPM09015.",aHelp,,,.T.)
				 
cHelp 	:= ".GPM09015."
Aadd(aRegs,{cPerg,"15","Empresa/Filial Responsável?","¿Empresa/Sucursal Responsable?","Responsible company/branch?","MV_CHE","C",10,0,0,"G","ExistCpo('SM0')","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","EMP","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Informe as verbas do acumulado que farão" )
AADD(aHelp," parte do relatório, que se somarão a " )
AADD(aHelp,"verba de ID 0318" )

PutSX1Help("P"+".GPM09016.",aHelp,,,.T.)

cHelp 	:= ".GPM09016."
Aadd(aRegs,{cPerg,"16","Verbas do acumulado?","¿Concepto del Acumulado?","Allowances of Accum?","mv_chf","C",60,0,0,"G","fVerbas(NIL,MV_PAR17,20)","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpI,aHelpE,cHelp})


aHelp	:= {}

AADD(aHelp,"Continuação das verbas do acumulado que " )
AADD(aHelp,"farão parte do realtório.               " )  

PutSX1Help("P"+".GPM09017.",aHelp,,,.T.)

cHelp 	:= ".GPM09017."
Aadd(aRegs,{cPerg,"17","Compl.Verbas acumul?","¿Compl.Concep.Acum.?"    ,"Compl. Allow. Accum?","mv_chg","C",60,0,0,"G","fVerbas(NIL,MV_PAR16,20)","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpI,aHelpE,cHelp})


ValidPerg(aRegs,cPerg,.T.)


RestArea( aArea )

Return nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEM090   ºAutor  ³Microsiga           º Data ³  12/18/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ acumula as verbas da rescisão para compor o ultimo salariovº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static Function fSomaSrr(cAno, cMes, cVerbas, nValor)

Local lRet    := .T.
Local cPesq   := ''
Local cFilSRR := If(Empty(xFilial('SRR')),xFilial('SRR'),SRA->RA_FILIAL)
Local dDtGerar:= ctod('  /  /  ')	

//-- Reinicializa Variaveis
cAno    := If(Empty(cAno),StrZero(Year(dDTUltSal),4),cAno)
cMes    := If(Empty(cMes),StrZero(Month(dDTUltSal),2),cMes)
cVerbas := If(Empty(cVerbas),'',AllTrim(cVerbas))
nValor  := If(Empty(nValor).Or.ValType(nValor)#'N',0,nValor)

Begin Sequence

	If Empty(cVerbas) .Or. Len(cVerbas) < 3 .Or. ;
		!SRR->(dbSeek((cPesq := cFilSRR + SRA->RA_MAT +'R'+ cAno + cMes), .T.))
		lRet := .F.
		Break
	EndIf


	dbSelectarea('SRG')
	If SRG->( dbSeek(SRA->RA_FILIAL+SRA->RA_MAT,.F.) )
		dDtGerar := SRG->RG_DTGERAR
		dbSelectArea("SRR")
		SRR->( dbSeek(SRA->RA_FILIAL+SRA->RA_MAT,.F.))
		While SRR->( !EOF() ) .And. SRR->RR_FILIAL+SRR->RR_MAT == SRA->RA_FILIAL+SRA->RA_MAT
			If dDtGerar == SRR->RR_DATA
				If SRR->RR_PD $ cVerbas
					If PosSrv(SRR->RR_PD,SRR->RR_FILIAL,"RV_TIPOCOD") $ "1*3"
				  		nValor += SRR->RR_VALOR
					Else
						nValor -= SRR->RR_VALOR
					EndIf
				Endif
			EndIf
			SRR->(DbSkip())
		Enddo	
	EndIf

	If nValor == 0
		lRet := .F.
		Break
	EndIf

End Sequence
dbSelectArea('SRA')
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TrataTel³ Autor ³ Henrique Vita Velloso  ³ Data ³ 14/01/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata o número do Telefone deixando somente numeros para   ³±±
±±³          ³ ser escrito no arquivo .SD 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TrataTel(cTelFone)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEm090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TrataTel(cTelFone)
	
Local cRetTel := ""
Local nX := 1
Local cConteu := ""
Local cNum :=  "0123456789"                              

for nX := 1 to len(cTelFone)   
	cConteu :=substr(cTelFone,nx,1)
	if cConteu  $ cNum
		cRetTel+= cConteu		
	endif
Next nX
cRetTel := Strzero(VAL(cRetTel),9)
	
Return(cRetTel)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fMarkSegR³ Autor ³ Equipe RH ³             Data ³ 25/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela para a escolha dos funcionario que serão exportados.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fMarkSegR()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEm090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fMarkSegR() 

Local oDlgSel
Local oFWLayer
Local oPanel
Local aCoors  	:= FWGetDialogSize( oMainWnd )
Local lGrava 	:= .F.
Local bSet15	:= {|| lGrava := .T., oDlgSel:End()}
Local bSet24	:= {|| oDlgSel:End()}
Local aColumns 	:= {}

Private oBrowseRes

Aadd( aColumns, { TitSX3("RA_FILIAL")[1]	,"TSGD_FIL"	,"C",TAMSX3("RA_FILIAL")[1],TAMSX3("RA_FILIAL")[2]	,GetSx3Cache( "RA_FILIAL" , "X3_PICTURE" ) })
Aadd( aColumns, { TitSX3("RA_MAT")[1]	    ,"TSGD_MAT"	,"C",TAMSX3("RA_MAT")[1]   ,TAMSX3("RA_MAT")[2]		,GetSx3Cache( "RA_MAT"    , "X3_PICTURE" )})
Aadd( aColumns, { TitSX3("RA_NOME")[1]	    ,"TSGD_NOME","C",TAMSX3("RA_NOME")[1]   ,TAMSX3("RA_NOME")[2]	,GetSx3Cache( "RA_NOME"   , "X3_PICTURE" )})
Aadd( aColumns, { "Tipo Rescisão" 	        ,"TSGD_TIPO","C",3   ,0	,"@!"})
Aadd( aColumns, { "Descrição" 	            ,"TSGD_DESC","C",30  ,0	,"@!"})

Define MsDialog oDlgSel Title "Selecionar Funcionarios" From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel 

oFWLayer := FWLayer():New()
oFWLayer:Init( oDlgSel, .F., .T. )

oFWLayer:AddLine( 'ALL', 100, .F. )                      
oFWLayer:AddCollumn( 'ALL', 100, .T., 'ALL' )
oPanel := oFWLayer:GetColPanel( 'ALL', 'ALL' )

oBrowseRes:= FWMarkBrowse():New()
oBrowseRes:SetOwner( oDlgSel )                        
oBrowseRes:SetDescription( "Rescisões" )
oBrowseRes:SetAlias( "TSEGDES" )
oBrowseRes:SetTemporary(.T.)
oBrowseRes:SetFieldMark( 'TSGD_FLAG' )
oBrowseRes:SetFields(aColumns)
oBrowseRes:SetMenuDef( 'GPEM090' )
oBrowseRes:SetAllMark( {|| GPM90MALL() } )
oBrowseRes:DisableReport()
oBrowseRes:DisableSaveConfig()
oBrowseRes:DisableConfig()
oBrowseRes:Activate()

ACTIVATE MSDIALOG oDlgSel Center ON INIT EnchoiceBar( oDlgSel , bSet15 , bSet24 )

IF lGrava
	dbselectarea("TSEGDES")
	TSEGDES->(dbgotop())
	While TSEGDES->( !eof() )
	    IF !Empty(TSEGDES->TSGD_FLAG)
	    	
	    	dbselectarea("SRA")
	    	SRA->( dbgoto(TSEGDES->TSGD_RSRA) )
	    	
	    	dbselectarea("SRG")
	    	SRG->( dbgoto(TSEGDES->TSGD_RSRG) )	
			
			REG_TIPO01() 
		ENDIF
		TSEGDES->( dbskip() )
	ENDDO
ENDIF

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GRVMARK³ Autor ³ Equipe RH ³               Data ³ 25/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela para a escolha dos funcionario que serão exportados.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRVMARK()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEm090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GRVMARK()

	Reclock("TSEGDES",.T.)
	TSGD_FLAG 	:= "  "
	TSGD_FIL 	:= SRA->RA_FILIAL
	TSGD_MAT	:= SRA->RA_MAT
	TSGD_NOME	:= SRA->RA_NOME
	TSGD_TIPO	:= SRG->RG_TIPORES
	TSGD_DESC	:= SubStr( fDesc("SRX","32"+SRG->RG_TIPORES,"RX_TXT",,SRA->RA_FILIAL) , 1 , 30 )
	TSGD_RSRA	:= SRA->( recno() )
	TSGD_RSRG	:= SRG->( recno() )
	TSEGDES->( MsUnlock() )

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPM90MALL³ Autor ³ Equipe RH ³             Data ³ 25/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para marcar todas as opções.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRVMARK()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEm090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GPM90MALL()

Local aArea := GetArea()
	
	dbSelectArea("TSEGDES")
	TSEGDES->( dbGoTop() )  
	
	While TSEGDES->( !Eof() )
	
		If (TSEGDES->TSGD_FLAG <> oBrowseRes:Mark())
			RecLock("TSEGDES", .F.)
			TSEGDES->TSGD_FLAG := oBrowseRes:Mark()
			MSUnlock()
		ElseIf (TSEGDES->TSGD_FLAG == oBrowseRes:Mark())
			RecLock("TSEGDES", .F.)
			TSEGDES->TSGD_FLAG := "  "
			MSUnlock()
		EndIf
		
		TSEGDES->( dbSkip() ) 
	EndDo
	
	RestArea(aArea)
	
	oBrowseRes:Refresh()
	oBrowseRes:GoTop()
	
Return Nil

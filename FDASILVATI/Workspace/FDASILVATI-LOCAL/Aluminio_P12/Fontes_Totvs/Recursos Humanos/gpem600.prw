#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM600.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GPEM600	³ Autor ³ Ademar Fernandes          ³ Data ³ 13/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera os Dados HomologNet (RGW/RGX/RGZ/RGY) para serem enviados ³±±
±±³          ³ ao Ministerio do Trabalho afim de calcular a Rescisao Contrato.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			   ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS/FNC ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura³xx/xx/xx³0?????2010³- Ajustes diversos / melhorias            ³±±
±±³Christiane V³11/01/11³27639/2010³Implementada funcao de aplicacao do atuali³±±
±±³            ³        ³          ³zador do Homolognet.					  ³±± 
±±³Marcia Moura³21/01/11³27526/2010³Correcoes da versao 11                    ³±±       
±±³Mauricio MR ³07/02/11³02270/2011³Ajuste para considerar apenas um motivo   ³±±
±±³            ³        ³          ³para o mesmo codigo de afastamento e data ³±±
±±³Mauricio MR ³07/02/11³00573/2011³Realizado ajuste para considerar apenas os³±±
±±³            ³        ³          ³itens de rescisao conforme parametrizacao ³±±
±±³            ³        ³          ³da geracao de dados homolognet.  		  ³±±
±±³            ³        ³          ³Adicionalmente, foi remodelada a query pa-³±±
±±³            ³        ³          ³ra obter somente os dados da primeira res-³±±
±±³            ³        ³          ³cisao.									  ³±±
±±³Mauricio MR ³16/02/11³02998/2011³Ajuste para gravar a filial do funciona-  ³±±
±±³            ³        ³          ³rio na geracao dos registros das tabelas  ³±±
±±³            ³        ³          ³RGW,RGY,RGX e RGZ.						  ³±±
±±³Mauricio MR ³18/02/11³03450/2011³Limitada (ah data de admissao) a geracao  ³±±
±±³            ³        ³          ³de informacoes do 13 salario.             ³±±
±±³Mauricio MR ³10/03/11³05771/2011³Ajuste para nao gerar error.log na funcao ³±±
±±³            ³        ³          ³fGrvArrays.								  ³±±
±±³Mauricio MR ³11/03/11³03581/2011³Geracao de horas extras por percentual.   ³±± 
±±³Alessandro  ³06/04/11³08142/2011³Ajuste para utilizar tabela SRG e nao     ³±±
±±³Santos      ³        ³          ³(calias) na funcao Year(), base DBF - 	  ³±± 
±±³            ³        ³          ³fProcDBF.		                          ³±±  
±±³Renata      ³19/05/11³11768/2011³Ajuste na query no segundo inner join  	  ³±±
±±³Luis Ricardo³02/06/11³10937/2011³Tratamento para Salario Liquido Mes Ant.  ³±±
±±³Cinalli	   ³        ³		   ³Rescisao com a variavel nVlSalLiq. Trata- ³±±
±±³            ³        ³          ³mento de prorrogação de afastamento	por	  ³±±
±±³            ³        ³          ³licença maternidade progr. empresa cidada.³±±
±±³            ³        ³		   ³Incluidos os registros das Faltas para os ³±±
±±³            ³        ³		   ³meses trabalhados no Ano Demissao do Func.³±±
±±³            ³        ³		   ³Ajuste no calculo das datas dos periodos  ³±±
±±³            ³        ³		   ³aquisitivos na funcao MontaPerAq.		  ³±±
±±³            ³        ³		   ³Criacao da funcao VldVerRub para validar  ³±±
±±³            ³        ³		   ³o Relacionamento entre Rubricas Externas  ³±± 
±±³            ³        ³		   ³e as Verbas. Correcao do alias do campo	  ³±±
±±³            ³        ³		   ³RG_DATAHOM para o processamento em DBF.	  ³±±
±±³Cinalli	   ³31/08/11³10937/2011³Atualizacao dos fontes no pacote.		  ³±±
±±³Mauricio MR ³30/08/11³22516/2011³Ajuste para nao carregar verba de ID 250. ³±±   
±±³Mauricio MR ³12/10/11³25298/2011³Alterada a chamada da funcao fBuscaAcm()  ³±±
±±³            ³        ³          ³para conversao de verbas de horas em dias.³±±
±±³Allyson M.  ³02/04/12³07867/2012³Ajuste para utilizar RG_DAVISO em vez de  ³±±
±±³            ³        ³    TESSZG³RCE_DIASAV.             				  ³±±
±±³Leandro Dr. ³03/04/12³    TETKI7³Ajuste para considerar lancamentos (SRD)  ³±±
±±³            ³        ³          ³da origem quando existir transferencias.  ³±±
±±³Marcia Moura³05/04/13³    TGMBBV³Assumir o codigo de movto X2, caso a movi ³±±
±±³            ³        ³          ³mentacao do func seja X                .  ³±± 
±±³Marcia Moura³28/05/13³    THFRDS³Assumir o codigo de movto Z5, caso a movi ³±±
±±³            ³        ³          ³mentacao do func seja z10              .  ³±± 
±±³Renata      ³25/10/13³THVFMY    ³Ajuste na carga dos identificadores de    ³±±
±±³            ³        ³      	   ³calculo								      ³±±
±±³M. Silveira ³11/07/14³TPVMN7    ³Inclusao da funcao fGpm600VCod() p/ exibir³±±
±±³            ³        ³      	   ³Msg ao validar o Codigo da tabela S027.   ³±±    
±±³Marcia Moura³15/12/14³TRE168    ³Verificar os Id´s de calculo com 4 		  ³±±
±±³M. Silveira ³09/06/15³TSN058    ³Ajuste na validacao dos meses do sindicato³±±
±±³            ³        ³      	   ³para nao gerar valores zerados.           ³±±
±±³Allyson M.  ³16/09/15³TSYLNG    ³Ajuste na geracao dos dados da SRR para   ³±±
±±³            ³        ³      	   ³validar se os dados foram gerados na SRD. ³±±
±±³M. Silveira ³12/02/16³TTYKJ1    ³Ajustes realizados:                       ³±±
±±³            ³        ³      	   ³A geracao do saldo de salario da categoria³±±
±±³            ³        ³      	   ³horista/diarista na rubrica 005.          ³±±
±±³            ³        ³      	   ³Correcao no calculo para geracao da base a³±±
±±³            ³        ³      	   ³partir do % da verba, e no caso do ATS, o ³±±
±±³            ³        ³      	   ³sistema ira considerar prioritariamente os³±±
±±³            ³        ³      	   ³dados do parametro 20.                    ³±±
±±³Allyson M.  ³30/08/16³TVWZKD    ³Ajuste p/ geração em DBF   				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEM600()

Local oDlg
Local nOpca 	:=	0
Local aSays 	:=	{}
Local aButtons	:= 	{} //<== arrays locais de preferencia
Local aFilterExp:=	{} //Expressao de filtro

Local cPerg := "GPM600"

Private aRetFiltro
Private cSraFilter
Private cSrgFilter

Private lAbortPrint := .F.
Private cCadastro 	:= OemtoAnsi(STR0001)		//"Gera‡„o dos Arquivos de Dados HomologNet"
Private aCodFol		:= {}                 
Private aTabFer  :={}
Private aTabFer2  :={}

//-- Verifica a aplicacao do compatibilizador para o Sistema Homolognet
If fVerUPDHomo()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as Perguntas                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX1->(dbSetOrder(1))
	If !SX1->(dbSeek(cPerg))
		ValidPerg(cPerg)
	EndIf
	Pergunte(cPerg,.F.)
	
	/* Retorne os Filtros que contenham os Alias Abaixo */
	aAdd( aFilterExp , { "FILTRO_ALS" , "SRA"     	, .T. , ".or." } )
	aAdd( aFilterExp , { "FILTRO_ALS" , "SRG"     	, NIL , NIL    } )
	/* Que Estejam Definidos para a Função */
	aAdd( aFilterExp , { "FILTRO_PRG" , FunName() 	, NIL , NIL    } )
	
	AADD(aSays,OemtoAnsi(STR0002) )	//"Este programa gera os Arquivos de Dados HomologNet para serem"
	AADD(aSays,OemtoAnsi(STR0003) )	//"enviados posteriormente ao Ministerio do Trabalho."
	                                            
	AADD(aButtons, { 17,.T.,{|| aRetFiltro := FilterBuildExpr( aFilterExp ) }} )
	AADD(aButtons, {  5,.T.,{|| Pergunte(cPerg,.T.) }} )
	AADD(aButtons, {  1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, {  2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1                      
		ProcGpe({|lEnd| GPM600Processa()},,,.T.)	// Chamada do Processamento
	EndIf

Endif

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPM600Processa³ Autor ³ Ademar Fernandes ³ Data ³ 13/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPM600Processa()                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM600                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Modalidade de Aviso Previo : "1"-Trabalhado "2"-Indenizado "3" - Ausencia/Dispensa   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function GPM600Processa() 

Local aArea	 := GetArea()
Local nX	 := 0
Local nTReg	 := 0
Local cQuery := ""

Local cAlias := "QSRG"
Local cNewCateg := ""

//--Paramentros Selecionados 
Private cFilDe		:= mv_par01	
Private cFilAte		:= mv_par02	
Private cCcDe		:= mv_par03					//	Centro de Custo De
Private cCcAte		:= mv_par04					//	Centro de Custo Ate
Private cMatDe		:= mv_par05					//	Matricula De
Private cMatAte		:= mv_par06					//  Matricula Ate
Private dDemisDe	:= mv_par07					// 	Data de Demissao De
Private dDemisAte	:= mv_par08					// 	Data de Demissao Ate
Private dHomolDe	:= mv_par09					//	Data de homologacao De
Private dHomolAte	:= mv_par10					//	Data de homologacao Ate
Private cCategoria	:= mv_par11					//	Categorias a serem geradas

//--Arquivos utilizados
dbSelectArea("SR8")
dbSetOrder(1)	//-R8_FILIAL+R8_MAT+DTOS(R8_DATAINI)+R8_TIPO
dbSelectArea("SRA")
dbSetOrder(1)	//-RA_FILIAL+RA_MAT
dbSelectArea("SRD")
dbSetOrder(1)	//-RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
dbSelectArea("SRF")
dbSetOrder(1)	//-RF_FILIAL+RF_MAT+DTOS(RF_DATABAS)+RF_PD
dbSelectArea("SRG")
dbSetOrder(1)	//-RG_FILIAL+RG_MAT+DTOS(RG_DTGERAR)
dbSelectArea("SRH")
dbSetOrder(1)	//-RH_FILIAL+RH_MAT+DTOS(RH_DATABAS)+DTOS(RH_DATAINI)
dbSelectArea("SRR")
dbSetOrder(1)	//-RR_FILIAL+RR_MAT+RR_TIPO3+DTOS(RR_DATA)+RR_PD+RR_CC
dbSelectArea("SRV")
dbSetOrder(1)	//-RV_FILIAL+RV_COD
dbSelectArea("RGW")
dbSetOrder(1)	//-RGW_FILIAL+RGW_MAT+RGW_TPRESC+DTOS(RGW_HOMOL)+RGW_TPREG+DTOS(RGW_DTINI)
dbSelectArea("RGX")
dbSetOrder(1)	//-RGX_FILIAL+RGX_MAT+RGX_TPRESC+DTOS(RGX_HOMOL)+RGX_MESANO+RGX_TPREG+RGX_CODRUB
dbSelectArea("RGZ")
dbSetOrder(1)	//-RGZ_FILIAL+RGZ_MAT+RGZ_TPRESC+DTOS(RGZ_HOMOL)+RGZ_MOTIVO+DTOS(RGZ_DTMVTO)
dbSelectArea("RGY")
dbSetOrder(1)	//-RGY_FILIAL+RGY_MAT+RGY_TPRESC+DTOS(RGY_HOMOL)+RGY_CODIGO
dbSelectArea("RCE")
dbSetOrder(1)	//-RCE_FILIAL+RCE_CODIGO
  
fTab_Fer(@aTabFer,,@aTabFer2)

#IFDEF TOP
	dbSelectArea("SRG")    
	//Dbsetorder(3)	//-Criar Indice 3 -> RG_FILIAL+RG_MAT+DTOS(RG_DATADEM)+DTOS(RG_DATAHOM)+RG_EFETIVA
	//retorder("RG_FILIAL+RG_MAT+DTOS(RG_DATADEM)+DTOS(RG_DATAHOM)+RG_EFETIVA")
	dbSetOrder(retorder("SRG","RG_FILIAL+RG_MAT+DTOS(RG_DATADEM)+DTOS(RG_DATAHOM)+RG_EFETIVA"))
	
	//# Separa as categorias pra usar no Bco.Dados
	If !Empty(cCategoria)
		cNewCateg := "'"
		For nX:=1 to Len(Alltrim(cCategoria))
			cNewCateg += Substr(cCategoria,nX,1)+"','"
		Next nX
		cNewCateg := Substr(cNewCateg,1,Len(cNewCateg)-2)
	Else
		cNewCateg := "' '"
	EndIf
	
	//# Retorna somente funcionarios com 1 registo no SRG (Sem rescisao complementar)
	cQuery := "SELECT 	RA_FILIAL,RA_MAT,RA_NOME,RA_CC,RA_CIC,RA_ADMISSA,RA_CC,RA_CATFUNC,RA_SALARIO,RA_COMPSAB,"
	cQuery += " 		RA_SINDICA, SRG1.* "
	cQuery += " FROM " 			+ RetSqlName("SRG") + " SRG1 "
	cQuery += " INNER JOIN " 	+ RetSqlName("SRA") + " SRA "  
	cQuery += " ON "
	cQuery += "    RA_FILIAL||RA_MAT=RG_FILIAL||RG_MAT "  
	cQuery += " INNER JOIN "  
	cQuery += " ( "
   	cQuery += " 		SELECT SRG3.RG_FILIAL, SRG3.RG_MAT, MIN(SRG3.RG_DTGERAR) PRIMEIRA "
   	cQuery += " 		FROM "+ RetSqlName("SRG") + " SRG3 "
    cQuery += " 		WHERE "
   	
   	If TcSrvType() == "AS/400"
		cQuery += "				SRG3.@DELETED@ = ' ' "
	Else
		cQuery += "				SRG3.D_E_L_E_T_ = ' ' "
	Endif		   
	cQuery += "			AND SRG3.RG_FILIAL BETWEEN '"	+cFilDe			+"' AND '"+cFilAte+"' "
	cQuery += "			AND SRG3.RG_MAT BETWEEN '"		+cMatDe			+"' AND '"+cMatAte+"' "                                    
	cQuery += "			AND ( SRG3.RG_EFETIVA='S' OR SRG3.RG_EFETIVA='' )  "
	cQuery += "			GROUP BY SRG3.RG_FILIAL,SRG3.RG_MAT "
	cQuery += "  ) "
	cQuery += " SRG2 "  
	cQuery += " ON  "  
	cQuery += " 		SRG1.RG_FILIAL||SRG1.RG_MAT  = SRG2.RG_FILIAL||SRG2.RG_MAT "
	cQuery += " 		AND SRG1.RG_DTGERAR = SRG2.PRIMEIRA "

    cQuery += "	WHERE "  
    cQuery += " SRG1.RG_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "
	cQuery += "	AND SRG1.RG_MAT BETWEEN '"+cMatDe+"' AND '"+cMatAte+"' "
	cQuery += "	AND ( SRG1.RG_EFETIVA='S' OR SRG1.RG_EFETIVA='' )  " 
  	cQuery += "	AND SRG1.RG_DATADEM BETWEEN '"	+DTOS(dDemisDe)	+"' AND '"+DTOS(dDemisAte)+"' " 
	cQuery += "	AND SRG1.RG_DATAHOM BETWEEN '"	+DTOS(dHomolDe)	+"' AND '"+DTOS(dHomolAte)+"' "  	
    cQuery += "	AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"' "
	cQuery += "	AND SRA.RA_CATFUNC IN ("+cNewCateg+") "
    cQuery += "	AND  "
	If TcSrvType() == "AS/400"
		cQuery += "				SRA.@DELETED@ = ' ' "
	Else
		cQuery += "				SRA.D_E_L_E_T_ = ' ' "
	Endif	
	 cQuery += " AND  "
	If TcSrvType() == "AS/400"
		cQuery += "				SRG1.@DELETED@ = ' ' "
	Else
		cQuery += "				SRG1.D_E_L_E_T_ = ' ' "
	Endif	
	cQuery += "ORDER BY SRG1.RG_FILIAL,SRG1.RG_MAT,SRG1.RG_DATAHOM "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAlias) > 0
		(cAlias)->(dbCloseArea())
	Endif
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias)
	
	Count To nTReg	//# Conta os registros retornados
	aEval( SRA->(dbStruct()),{|x| IIF(x[2] != "C",TcSetField(cAlias,x[1],x[2],x[3],x[4]),Nil)} )	//# Corrige a forma das Datas e Numeros
	aEval( SRG->(dbStruct()),{|x| IIF(x[2] != "C",TcSetField(cAlias,x[1],x[2],x[3],x[4]),Nil)} )	//# Corrige a forma das Datas e Numeros
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())
	
	//--Funcao de Processamento Selecionado pelos Parametros
	fProc1(.T.,cAlias,nTReg)
	
	If Select(cAlias) > 0
		(cAlias)->(dbCloseArea())
	Endif

#ELSE

	dbSelectArea("SRA")	//-RA_FILIAL+RA_MAT
	dbSeek(cFilDe + cMatDe,.T.)
	
	nTReg := RecCount()	//# Conta os registros retornados
	
	//--Funcao de Processamento Selecionado pelos Parametros
	fProc1(.F.,"SRA",nTReg)
	
#ENDIF

RestArea(aArea)
Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fProc1TOP     ³ Autor ³ Ademar Fernandes ³ Data ³ 13/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM600                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fProc1(lTop,cAlias,nTReg)

Local lOk			:= .T.
Local cAuxChv		:= ""
Local cFilAnterior	:= Replicate("!", FWGETTAMFILIAL)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis de Acesso do Usuario                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cAcessaSRA := &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPEM600" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )

Private aGrvDupl := {}

GPProcRegua(nTReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os Filtros                                 	 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSraFilter	:= GpFltAlsGet( aRetFiltro , "SRA" )
cSrgFilter	:= GpFltAlsGet( aRetFiltro , "SRG" )

While (cAlias)->( !Eof() )
	
	GPIncProc((cAlias)->RA_FILIAL+" - "+(cAlias)->RA_MAT+" - "+(cAlias)->RA_NOME)
	
	If !Eval( cAcessaSRA )
		(cAlias)->( dbSkip() )
		Loop
	EndIf
	
 	If !Empty( cSraFilter )
 		If !( &( cSraFilter ) )
			(cAlias)->( dbSkip() )
			Loop
 		EndIf
 	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o funcionario tem + de 1 ano                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTop	//-TopConnect
		If (cAlias)->( (RG_DATAHOM - RA_ADMISSA) + RG_DAVISO) < 365
			(cAlias)->( dbSkip() )
			Loop
		EndIf
		cAuxChv := (cAlias)->RG_MAT+"1"+DTOS((cAlias)->RG_DATAHOM)
	Else
		
		//-Validacoes iniciais em DBF
		If	(cAlias)->RA_FILIAL > cFilAte .Or. ;
			(cAlias)->RA_MAT > cMatAte .Or. ;
			(cAlias)->RA_CC < cCcDe .Or. ;
			(cAlias)->RA_CC > cCcAte .Or. ;
			!( (cAlias)->RA_CATFUNC $ cCategoria )
			
			(cAlias)->( dbSkip() )
			Loop
		EndIf
			
		dbSelectArea("SRG")	//-RG_FILIAL+RG_MAT+DTOS(RG_DTGERAR)
		dbSeek((cAlias)->RA_FILIAL + (cAlias)->RA_MAT,.F.)
		
		If !Found()
			dbSelectArea(cAlias)
			(cAlias)->( dbSkip() )
			Loop
		EndIf
		
		If !Empty( cSrgFilter )
			If !( &( cSrgFilter ) )
				(cAlias)->( dbSkip() )
				Loop
			EndIf
		EndIf
		
		dbSelectArea(cAlias)
		If ( (SRG->RG_DATAHOM - (cAlias)->RA_ADMISSA) + SRG->RG_DAVISO ) < 365
			(cAlias)->( dbSkip() )
			Loop
		EndIf
		cAuxChv := SRG->RG_MAT+"1"+DTOS(SRG->RG_DATAHOM)
		
		If 	DTOS(SRG->RG_DATADEM) < DTOS(dDemisDe) .Or. ;
			DTOS(SRG->RG_DATADEM) > DTOS(dDemisAte) .Or. ;
			DTOS(SRG->RG_DATAHOM) < DTOS(dHomolDe) .Or. ;
			DTOS(SRG->RG_DATAHOM) > DTOS(dHomolAte) .Or. ;
			SRG->RG_EFETIVA # "S"
			
			(cAlias)->( dbSkip() )
			Loop
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existem Funcionarios ja importados               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("RGW")	//-RGW_FILIAL+RGW_MAT+RGW_TPRESC+RGW_HOMOL
	If dbSeek(xFilial("RGW",(cAlias)->RA_FILIAL)+cAuxChv,.F.)
		
		//-Monta array pra ListBox
		If lTop	//-TopConnect
			aAdd(aGrvDupl, { .T. ,;					//-01
							xFilial("RGW",(cAlias)->RA_FILIAL),;	//-02
							(cAlias)->RG_MAT,;		//-03
							(cAlias)->RA_CC,;		//-04
							(cAlias)->RA_NOME,;		//-05
							(cAlias)->RA_CIC,;		//-06
							"1",;					//-07
							(cAlias)->RG_DATAHOM,;	//-08
							" " })
		Else
			aAdd(aGrvDupl, { .T. ,;					//-01
							xFilial("RGW",(cAlias)->RA_FILIAL),;	//-02
							SRG->RG_MAT,;			//-03
							(cAlias)->RA_CC,;		//-04
							(cAlias)->RA_NOME,;		//-05
							(cAlias)->RA_CIC,;		//-06
							"1",;					//-07
							SRG->RG_DATAHOM,;		//-08
							" " })
		EndIf
	EndIf
	
	dbSelectArea(cAlias)
	(cAlias)->( dbSkip() )
EndDo

If Len(aGrvDupl) > 0
	lOk := fMostraDupl(aGrvDupl)
EndIf

If !FP_CODFOL(@aCodFol,xFilial("SRA"))
	Help(,,'HELP',,OemToAnsi("Nao foi possivel carregar os Identificadores de Calculo!" ),1,0)	
	Return( .F. )
Endif 

If lOk
	If lTop	//-TopConnect
		fProcTOP(cAlias,nTReg)
	Else
		fProcDBF(cAlias,nTReg)
	EndIf
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fMostraDuplºAutor ³ Ademar Fernandes   º Data ³ 25/10/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Usado na funcao principal                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ HomologNet                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMostraDupl(aLbxA)

Local aSvArea  	:= GetArea()
Local aSX3Area 	:= SX3->( GetArea() )
Local lOK     	:= .F.
Local nPosLbxA	:= 0.00
Local oDlg		:= NIL
Local oLbxA		:= NIL
Local aHeaderA	:= {}
Local cMarca	:= GetMark()
Local nX

Private cDtInicial := ""	//-Data inicial dos processamentos

Private oOk := 	LoadBitmap( GetResources(), "LBOK")
Private oNo := 	LoadBitmap( GetResources(), "LBNO")

DEFAULT aLbxA	:= {}

//-Monta o Header com base nas descricoes do SX3
//-fDesc( cAlias , cChave , cCampoRet , nBytes , cFil , nOrder , lPosSx3 )
dbSelectArea("SX3")
dbSetOrder(2)
aAdd(aHeaderA, {"",;											//-01
				fDesc("SX3","RA_FILIAL","X3_TITULO",MAX(FWGETTAMFILIAL,6),,,.F.),;	//-02
				fDesc("SX3","RA_MAT","X3_TITULO",,,,.F.),;		//-03
				fDesc("SX3","RA_CC","X3_TITULO",,,,.F.),;		//-04
				fDesc("SX3","RA_NOME","X3_TITULO",,,,.F.),;		//-05
				fDesc("SX3","RA_CIC","X3_TITULO",,,,.F.),;		//-06
				fDesc("SX3","RGW_TPRESC","X3_TITULO",8,,,.F.),;	//-07
				fDesc("SX3","RG_DATAHOM","X3_TITULO",,,,.F.),;	//-08
				"." ;											//-09
				})
RestArea(aSX3Area)

	DEFINE MSDIALOG oDlg FROM 050,005 TO 558,961 TITLE OemtoAnsi(STR0004) PIXEL Style 128	//-"HomologNet - Geração de Dados"
	//-Style 128 -> Desabilita o X Superior Direito da Tecl
	oDlg:lMaximized := .T.
	oDlg:lEscClose := .F.
	
	@ 001,015 SAY OemtoAnsi(STR0005)	SIZE 240,10 OF oDlg PIXEL 	//"Funcionários que ja foram importados para os arquivos do HomologNet !!"
	@ 010,015 SAY OemtoAnsi(STR0006)	SIZE 240,10 OF oDlg PIXEL 	//"Selecione abaixo quais funcionários devem ser regravados/reimportados."
	
	@ 018,007 LISTBOX oLbxA FIELDS HEADER	aHeaderA[1,1],aHeaderA[1,2],aHeaderA[1,3],aHeaderA[1,4], ;
											aHeaderA[1,5],aHeaderA[1,6],aHeaderA[1,7],aHeaderA[1,8],aHeaderA[1,9] ;
											SIZE 465,213 OF oDlg PIXEL
	oLbxA:SetArray(aLbxA)
	oLbxA:bLDblClick := { || (aLbxA[oLbxA:nAt,01] := !aLbxA[oLbxA:nAt,01]) }
	oLbxA:bLine := {|| {Iif(aLbxA[oLbxA:nAt,1],oOk,oNo),aLbxA[oLbxA:nAt,2],aLbxA[oLbxA:nAt,3],aLbxA[oLbxA:nAt,4],;
							aLbxA[oLbxA:nAt,5],aLbxA[oLbxA:nAt,6],aLbxA[oLbxA:nAt,7],aLbxA[oLbxA:nAt,8],aLbxA[oLbxA:nAt,9] }}
	
	DEFINE SBUTTON FROM 240,366 TYPE 1 ENABLE OF oDlg ACTION ( lOk := .T., nPosLbxA:=oLbxA:nAt,oDlg:End() )
	DEFINE SBUTTON FROM 240,394 TYPE 2 ENABLE OF oDlg ACTION ( lOk := .F., oDlg:End() )
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT .T.	//VldPosArq( oLbxA , aLbxA , cNomeAlias )
//--	Activate MsDialog oDlg On Init fChoicBar(oDlg,bOk,bCancel,,aButtons) CENTERED
	
/*
01		//aAdd(aGrvDupl, { .T. ,;
02						xFilial("RGW"),;
03						(cAlias)->RG_MAT,;
04						(cAlias)->RA_CC,;
05						(cAlias)->RA_NOME,;
06						(cAlias)->RA_CIC,;
07						"1",;
08						(cAlias)->RG_DATAHOM ;
						})
*/
	If ( lOk )
		Begin Transaction
			For nX := 1 to Len(aLbxA)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Deleta os registros dos funcionarios marcados                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aLbxA[nX,01]	//.T.
					
					//-Deleta o registro do RGW
					dbSelectArea("RGW")	//-RGW_FILIAL+RGW_MAT+RGW_TPRESC+DTOS(RGW_HOMOL)+RGW_TPREG+DTOS(RGW_DTINI)
					cAuxChv := aLbxA[nX,02]+aLbxA[nX,03]+aLbxA[nX,07]+DTOS(aLbxA[nX,08])
					
					If dbSeek(cAuxChv,.F.)
						While !Eof() .And. RGW->(RGW_FILIAL+RGW_MAT+RGW_TPRESC+DTOS(RGW_HOMOL)) == cAuxChv
							RecLock("RGW",.F.)
							dbDelete()
							MsUnlock("RGW")
							
							dbSkip()
						EndDo
					EndIf
					
					//-Deleta o registro do RGX
					dbSelectArea("RGX")	//-RGX_FILIAL+RGX_MAT+RGX_TPRESC+DTOS(RGX_HOMOL)+RGX_MESANO+RGX_TPREG+RGX_CODRUB
					cAuxChv := aLbxA[nX,02]+aLbxA[nX,03]+aLbxA[nX,07]+DTOS(aLbxA[nX,08])
					
					If dbSeek(cAuxChv,.F.)
						While !Eof() .And. RGX->(RGX_FILIAL+RGX_MAT+RGX_TPRESC+DTOS(RGX_HOMOL)) == cAuxChv
							RecLock("RGX",.F.)
							dbDelete()
							MsUnlock("RGX")
							
							dbSkip()
						EndDo
					EndIf
					
					//-Deleta o registro do RGZ
					dbSelectArea("RGZ")	//-RGZ_FILIAL+RGZ_MAT+RGZ_TPRESC+DTOS(RGZ_HOMOL)+RGZ_MOTIVO+DTOS(RGZ_DTMVTO)
					cAuxChv := aLbxA[nX,02]+aLbxA[nX,03]+aLbxA[nX,07]+DTOS(aLbxA[nX,08])
					
					If dbSeek(cAuxChv,.F.)
						While !Eof() .And. RGZ->(RGZ_FILIAL+RGZ_MAT+RGZ_TPRESC+DTOS(RGZ_HOMOL)) == cAuxChv
							RecLock("RGZ",.F.)
							dbDelete()
							MsUnlock("RGZ")
							
							dbSkip()
						EndDo
					EndIf
					
					//-Deleta o registro do RGY
					dbSelectArea("RGY")	//-RGY_FILIAL+RGY_MAT+RGY_TPRESC+DTOS(RGY_HOMOL)+RGY_CODIGO
					cAuxChv := aLbxA[nX,02]+aLbxA[nX,03]+aLbxA[nX,07]+DTOS(aLbxA[nX,08])
					
					If dbSeek(cAuxChv,.F.)
						While !Eof() .And. RGY->(RGY_FILIAL+RGY_MAT+RGY_TPRESC+DTOS(RGY_HOMOL)) == cAuxChv
							RecLock("RGY",.F.)
							dbDelete()
							MsUnlock("RGY")
							
							dbSkip()
						EndDo
					EndIf
					
				EndIf
			Next nX
		End Transaction
	EndIf

RestArea(aSvArea)
Return( lOk )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fProc1TOP     ³ Autor ³ Ademar Fernandes ³ Data ³ 13/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM600                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fProcTOP(cAlias,nTReg)

Local nX, nPos,nPos1
Local nHorA06 := 0
Local nValA06 := 0
Local aDadosIni		:= {}
Local aFerias		:= {}
Local a13Sal		:= {}
Local aFinanc		:= {}
Local aMovto		:= {}
Local aDescto		:= {}
Local aTransf		:= {}
Local aCompSRD		:= {}
Local aPercATS		:= {}
Local cFilAnterior	:= Replicate("!", FWGETTAMFILIAL)
Local cMesAnoAnt	:= "!!!!!!"
Local cSindAnt		:= "!!"

Local nVrb13Sal := 0
Local nFalt01   := 0
Local nFalt02   := 0
Local nFalt03   := 0
Local nFalt04   := 0
Local nFalt05   := 0
Local nFalt06   := 0
Local nFalt07   := 0
Local nFalt08   := 0
Local nFalt09   := 0
Local nFalt10   := 0
Local nFalt11   := 0
Local nFalt12   := 0
Local nFaltaP   := 0
Local nPerc		:= 0
Local nSind		:= 0

Local cQuery     := ""
Local nTRegSRD   := 0
Local cAliasSR8  := "QRYSR8"
Local cAliasSRD  := "QRYSRD"
Local cAliasSRR  := "QRYSRR" 
Local lSomaPerc  := .T.

// Variaveis de tratamento para Salario Liquido Mes Anterior a Rescisao
Local aTab25	:= {}
Local nAchou	:= 0
Local cVrbFixa	:= ""
Local nVlSalLiq := 0
Local cAnoProc  := ""
Local cMesProc  := ""
Local cQryWhere	:= ""
Local cHomolog	:= ""
Local cCodFol   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de Acesso do Usuario                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAcessaSRA := &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPEM600" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )

dbSelectArea(cAlias)
(cAlias)->(dbGoTop())

GPProcRegua(nTReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os Filtros                                 	 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSraFilter	:= GpFltAlsGet( aRetFiltro , "SRA" )
cSrgFilter	:= GpFltAlsGet( aRetFiltro , "SRG" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificacoes Primarias                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//-Calcular as medias sobre meses de direito (S/N) ?
cCalcMed := "S"
cFmCalcM := "1"
cPerMed  := " "
nMesMed  := 0
nComiMed := 0

If Upper(Alltrim(GetMV("MV_MEDDIRE"))) # "S"
	cCalcMed := "N"
EndIf

While (cAlias)->( !Eof() )
	
	GPIncProc((cAlias)->RA_FILIAL+" - "+(cAlias)->RA_MAT+" - "+(cAlias)->RA_NOME)
	
	If !Eval( cAcessaSRA )
		(cAlias)->( dbSkip() )
		Loop
	EndIf
	
 	If !Empty( cSraFilter )
 		If !( &( cSraFilter ) )
			(cAlias)->( dbSkip() )
			Loop
 		EndIf
 	EndIf	
	If !Empty( cSrgFilter )
		If !( &( cSrgFilter ) )
			(cAlias)->( dbSkip() )
			Loop
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o funcionario tem + de 1 ano                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAlias)->( (RG_DATAHOM - RA_ADMISSA) + RG_DAVISO) < 365
		(cAlias)->( dbSkip() )
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o Cadastro de Funcionarios                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SRA")
	dbSeek((cAlias)->RA_FILIAL+(cAlias)->RG_MAT,.F.)
	dbSelectArea(cAlias)
	    
	If (cAlias)->RA_FILIAL # cFilAnterior
		cFilAnterior:= (cAlias)->RA_FILIAL 
		If !FP_CODFOL(@aCodFol, cFilAnterior)
			Exit
		Endif
	EndIf 
                                       
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica forma de calculo de medias                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFmCalcM := "1"
	cPerMed  := " "
	nMesMed  := 0
	nComiMed := 0
	
	If !Empty((cAlias)->RA_SINDICA)
		
		dbSelectArea("RCE")	//-//-RCE_FILIAL+RCE_CODIGO
		If dbSeek(xFilial("RCE",(cAlias)->RA_FILIAL)+(cAlias)->RA_SINDICA,.F.)
		
			If cCalcMed # "S"
				If RCE_MED01 > 0
					cFmCalcM := "2"
					
					If RCE_MED01 = 12
						cPerMed  := "2"
					Else
						cPerMed  := "1"
					EndIf
					
					nMesMed  := RCE_MED01
					nComiMed := GetMV("MV_COMISSA")

					If nComiMed == 0
						nComiMed := nMesMed
					Endif
				EndIf
			EndIf
			
		EndIf
		dbSelectArea(cAlias)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 1.	Manipulacao e Gravacao de Dados Iniciais                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
					StrZero(nMesMed,Len(RGW->RGW_QTDE13)),;	//-13
					StrZero(nComiMed,Len(RGW->RGW_MA13)),;	//-14
					cFmCalcM,;								//-15
					cPerMed,;								//-16
					StrZero(nMesMed,Len(RGW->RGW_QTDFER)),;	//-17
					StrZero(nComiMed,Len(RGW->RGW_MAFER)),;	//-18
					cFmCalcM,;								//-19
					StrZero(nMesMed,Len(RGW->RGW_QTDEAV)),;	//-20
					StrZero(nComiMed,Len(RGW->RGW_MAAV)),;	//-21
					StrZero(nDiasAv,Len(RCE->RCE_DIASAV)) ;	//-22
*/
	aDadosIni := {}
	aAdd(aDadosIni, { .T. ,;				//-01
					xFilial("RGW",(cAlias)->RA_FILIAL),;		//-02
					(cAlias)->RG_MAT,;		//-03
					(cAlias)->RA_CC,;		//-04
					(cAlias)->RA_NOME,;		//-05
					(cAlias)->RA_CIC,;		//-06
					"1",;					//-07
					(cAlias)->RG_DATAHOM,;	//-08
					(cAlias)->RG_JTCUMPR,;	//-09
					(cAlias)->RA_COMPSAB,;	//-10
					cFmCalcM,;				//-11
					cPerMed,;				//-12
					nMesMed,;				//-13
					nComiMed,;				//-14
					cFmCalcM,;				//-15
					cPerMed,;				//-16
					nMesMed,;				//-17
					nComiMed,;				//-18
					cFmCalcM,;				//-19
					nMesMed,;				//-20
					nComiMed,;				//-21
					(cAlias)->RG_DAVISO,;	//-22
					(cAlias)->RA_CATFUNC,;	//-23
					(cAlias)->RA_SALARIO ;	//-24
					})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 2.	Manipulacao e Gravacao de Dados de Ferias                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//-- Monta array com os Periodos Aquisitivos
	aFerias := {}
	aFerias := MontaPerAq(.T.,cAlias)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 3.	Manipulacao e Gravacao de Dados de 13o.Salario           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select("QRYSRD") > 0
		QRYSRD->(dbCloseArea())
	Endif
	a13Sal  := {}
	cVrb13Sal := aCodFol[Val("024"),1]	//-aCodFol[Val("022"),1]+"/"+aCodFol[Val("024"),1]+"/"+aCodFol[Val("028"),1]+"/"+aCodFol[Val("163"),1]
	cVrbFalta := aCodFol[Val("054"),1]+"/"+aCodFol[Val("203"),1]+"/"+aCodFol[Val("242"),1]
	
	/*	//fBuscaAcm(	cVerbas	,;	// 01)Lista de Verbas a acumular
						cStrSrv	,;	// 02)Condicao do cadastro de verbas para somatorio dos valores ou horas
						dPerIni	,;	// 03)Data de Inicio para pesquisa no arquivo de acumulado
						dPerFim	,;	// 04)Data Final para pesquisa no arquivo de acumulado
						cRetVH	,;	// 05)Tipo do Retorno (em (H) horas ou em (V) valores)
						nValor	,;	// 06)Retorno da soma em valores - por referencia
						nQtd	,;	// 07)Retorno da soma em horas - por referencia
						lValoriza,;	// 08)
						l13o	,; 	// 09)
						lMatern;	// 10)Referente a licenca Maternidade 
					  )
	*/

	// Deve-se carregar todos os Meses do Ano de Afastamento e os 5 anos anteriores. No XML
	// serao gerados os meses trabalhados no ano de afastamento e os 5 anos anteriores
	cAnoProc  := AllTrim(Str(Year((cAlias)->RG_DATAHOM)))
	For nX := 1 to 6

		nVrb13Sal := fBuscaAcm(cVrb13Sal,,CTOD("01/01/"+cAnoProc),CTOD("31/12/"+cAnoProc),"V",,,,.T.)
		                              
		if PosSrv(cVrbFalta,SRG->RG_FILIAL,"RV_TIPO") $ "D"			
			nFalt01 := fBuscaAcm(cVrbFalta,,CTOD("01/01/"+cAnoProc),CTOD("31/01/"+cAnoProc),"D",)
			nFalt02 := fBuscaAcm(cVrbFalta,,CTOD("01/02/"+cAnoProc),CTOD(StrZero(f_UltDia(CTOD("01/02/"+cAnoProc)),2)+"/02/"+cAnoProc),"D",)
			nFalt03 := fBuscaAcm(cVrbFalta,,CTOD("01/03/"+cAnoProc),CTOD("31/03/"+cAnoProc),"D",)
			nFalt04 := fBuscaAcm(cVrbFalta,,CTOD("01/04/"+cAnoProc),CTOD("30/04/"+cAnoProc),"D",)
			nFalt05 := fBuscaAcm(cVrbFalta,,CTOD("01/05/"+cAnoProc),CTOD("31/05/"+cAnoProc),"D",)
			nFalt06 := fBuscaAcm(cVrbFalta,,CTOD("01/06/"+cAnoProc),CTOD("30/06/"+cAnoProc),"D",)
			nFalt07 := fBuscaAcm(cVrbFalta,,CTOD("01/07/"+cAnoProc),CTOD("31/07/"+cAnoProc),"D",)
			nFalt08 := fBuscaAcm(cVrbFalta,,CTOD("01/08/"+cAnoProc),CTOD("31/08/"+cAnoProc),"D",)
			nFalt09 := fBuscaAcm(cVrbFalta,,CTOD("01/09/"+cAnoProc),CTOD("30/09/"+cAnoProc),"D",)
			nFalt10 := fBuscaAcm(cVrbFalta,,CTOD("01/10/"+cAnoProc),CTOD("31/10/"+cAnoProc),"D",)
			nFalt11 := fBuscaAcm(cVrbFalta,,CTOD("01/11/"+cAnoProc),CTOD("30/11/"+cAnoProc),"D",)
			nFalt12 := fBuscaAcm(cVrbFalta,,CTOD("01/12/"+cAnoProc),CTOD("31/12/"+cAnoProc),"D",)
		endif
			
		aAdd(a13Sal, {	cAnoProc, nVrb13Sal,;
						Abs(nFalt01), Abs(nFalt02), Abs(nFalt03), Abs(nFalt04), Abs(nFalt05), Abs(nFalt06),;
						Abs(nFalt07), Abs(nFalt08), Abs(nFalt09), Abs(nFalt10), Abs(nFalt11), Abs(nFalt12)	})
		
		cAnoProc  := AllTrim(Str(Year((cAlias)->RG_DATAHOM) - nX ))
		
	    ///-- Limita os dados do 13 terceiro ao ano da admissao do funcionario.
	    IF ( Year( (cAlias)->RG_DATAHOM ) - nX ) < Year( (cAlias)->RA_ADMISSA )
	       Exit
	    Endif
	Next nX
		
	//Carrega transferencias	
	fTransf( @aTransf , .T.)
	
	If Empty(aTransf)
		cQryWhere := "AND RD_FILIAL='"+(cAlias)->RG_FILIAL+"' "
		cQryWhere += "AND RD_MAT='"+(cAlias)->RG_MAT+"' "
	Else
		cQryWhere := "AND (  ( RD_FILIAL='"+(cAlias)->RG_FILIAL+"' "
		cQryWhere += "AND RD_MAT='"+(cAlias)->RG_MAT+"' ) "	
		For nX := 1 to Len(aTransf)
			//Somente quando for transferencia da mesma empresa e para outra filial
			If aTransf[nX,01] == cEmpAnt .and. !( aTransf[nX,08] == (cAlias)->RG_FILIAL )
				cQryWhere += "OR ( RD_FILIAL='"+aTransf[nX,08]+"' "
				cQryWhere += "AND RD_MAT='"+aTransf[nX,09]+"' ) "
			EndIf
		Next nX
		cQryWhere += " ) "
	EndIf		
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 4.	Manipulacao e Gravacao de Dados Financeiros              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//# Tratamento de verbas do Acumulado
	cQuery     := ""
	cAliasSRD  := "QRYSRD"
	cDtInicial := DTOS( MonthSub((cAlias)->RG_DATAHOM,85) )	//-MonthSub(dDate,nMonth)
	
	cQuery := "SELECT RV_PERC,RV_INCORP,RV_REFFER,RV_REF13, RV_HOMOLOG,SRD.* "
	cQuery += "FROM " + RetSqlName("SRD") + " SRD "
	
	cQuery += "INNER JOIN " + RetSqlName("SRV") + " SRV ON "
	If TcSrvType() == "AS/400"
		cQuery += "SRV.@DELETED@ = ' ' "
	Else
		cQuery += "SRV.D_E_L_E_T_ = ' ' "
	Endif
	cQuery += "AND RV_FILIAL='"+xFilial("SRV",(cAlias)->RA_FILIAL)+"' "
	cQuery += "AND RV_COD=RD_PD "                                          
	cQuery += "AND RV_TIPOCOD='1' "
//	cQuery += "AND (RV_TIPOCOD='1' OR RV_COD='"+aCodFol[Val("047"),1]+"') "
	
	cQuery += "WHERE "
	If TcSrvType() == "AS/400"
		cQuery += "SRD.@DELETED@ = ' ' "
	Else
		cQuery += "SRD.D_E_L_E_T_ = ' ' "
	Endif
	cQuery += cQryWhere
	cQuery += "AND RD_DATARQ>='"+SubStr(cDtInicial,1,6)+"' "
	cQuery += "AND RD_MES<>'13' "

	cQuery += "ORDER BY RD_FILIAL,RD_MAT,RD_DATARQ,RV_HOMOLOG,RV_COD "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAliasSRD) > 0
		(cAliasSRD)->(dbCloseArea())
	Endif
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRD)
	
	Count To nTRegSRD	//# Conta os registros retornados
	aEval( SRD->(dbStruct()),{|x| IIF(x[2] != "C",TcSetField(cAliasSRD,x[1],x[2],x[3],x[4]),Nil)} )	//# Corrige a forma das Datas e Numeros

	nPerc	:= 0
	nPosSRD := 0
	aFinanc := {}

	// -------------------------------------------------------------------------------------------------------
	//  |94| Salario do mes anterior a rescisao
	// -------------------------------------------------------------------------------------------------------
	// A VERBA gravada aqui refere-se ao SRV e eh utilizada tanto para SRD quanto para SRR logo abaixo
	// -------------------------------------------------------------------------------------------------------
	fRetTab( @aTab25, "S025",,,,, .T. )
                
	cVrbFixa := ""
	If Len( aTab25 ) > 0 .and. (nAchou := aScan(aTab25, {|x| x[5] = '94'})) > 0
		cVrbFixa := aTab25[ nAchou, 6 ]
	Endif

	//Tratamento para obter os percentuais por tempo de Servico do Parametro 20 para nao 
	//gerar base de calculo divergente caso a empresa trabalhe com multiplos sindicatos
	cATS := Alltrim( STRTRAN( SRA->RA_ADTPOSER, "*", "") )
	If !Empty(cATS) .And. cSindAnt # SRA->RA_SINDICA
    	If Empty(aPercATS)
			SetMnemonicos(NIL,NIL,.T.)
			Carr_Adts(aCodfol)
			aAdd( aPercATS, { PER_ANU, PER_BIE, PER_TRI, PER_QUA, PER_QUI, SRA->RA_SINDICA } )
		Else					
			If aScan( aPercATS, {|x| x[6] = SRA->RA_SINDICA} ) == 0
				Carr_Adts(aCodfol)
				aAdd( aPercATS, { PER_ANU, PER_BIE, PER_TRI, PER_QUA, PER_QUI, SRA->RA_SINDICA } )
			EndIf
		EndIf
		cSindAnt := SRA->RA_SINDICA
	EndIf	
	//	
	
	dbSelectArea(cAliasSRD)
	(cAliasSRD)->(dbGoTop())

	While (cAliasSRD)->( !Eof() )
		cMesAnoPag := SubStr((cAliasSRD)->RD_DATARQ,1,6)	//-29/11/2010-SubStr((cAliasSRD)->RD_DATARQ,5,2)+SubStr((cAliasSRD)->RD_DATARQ,1,4)
		cHomolog   := (cAliasSRD)->RV_HOMOLOG
		cCodFol	   := PosSrv((cAliasSRD)->RD_PD,(cAliasSRD)->RD_FILIAL,"RV_CODFOL")
		nPerc	   := (cAliasSRD)->RV_PERC
		
		If cMesAnoPag != cMesAnoAnt
			cMesAnoAnt := cMesAnoPag
			aAdd( aCompSRD, {cMesAnoAnt} )
		EndIf
		
		lSomaPerc := .T.

		If Empty(cHomolog) .And. cCodFol $ "0034/0035/0048/0064/0067/0066/0070/0071/0072/0077/0086/0087/0111/0112/0113/0114/0115/0121/0122/0125/0126/0129/0166/0224/0226/0230/0231/0248/0249/0250/0251/0252/0253/0328/0430/0925/0926"
			dbSelectArea(cAliasSRD)
			(cAliasSRD)->( dbSkip() )
			loop
		Endif

		//Altera o percentual da verba do adicional por Tempo de Servico conforme o
		//Parametro 20 definido do sindicato, caso ele exista e seja maior que zero
		If cCodFol $ "0001/0002/0003/0004/0005/" .And. !Empty(aPercATS)
			nSind := aScan( aPercATS, {|x| x[6] = SRA->RA_SINDICA} )
			Do Case
				Case cCodFol == "0001"
					nPerc := If( aPercATS[nSind,1] > 0, aPercATS[nSind,1], nPerc )
				Case cCodFol == "0002"
					nPerc := If( aPercATS[nSind,2] > 0, aPercATS[nSind,2], nPerc )
				Case cCodFol == "0003"
					nPerc := If( aPercATS[nSind,3] > 0, aPercATS[nSind,3], nPerc )
				Case cCodFol == "0004"
					nPerc := If( aPercATS[nSind,4] > 0, aPercATS[nSind,4], nPerc )
				Case cCodFol == "0005"
					nPerc := If( aPercATS[nSind,5] > 0, aPercATS[nSind,5], nPerc )	
			EndCase
		EndIf
		
		If Empty(cHomolog)  
			nPosSRD := aScan( aFinanc, {|x| x[02]==cMesAnoPag .And. x[03]==(cAliasSRD)->RD_PD} )
		Else
			IF ( cHomolog <> '004' )
				nPosSRD := aScan( aFinanc, {|x| x[02]==cMesAnoPag .And. x[03]==(cAliasSRD)->RV_HOMOLOG} ) 
				lSomaPerc:= .T.
			Else 
				//-- Horas Extras com mesmo percentual
				nPosSRD := aScan( aFinanc, {|x|	x[02]==cMesAnoPag 	.And. ;
												x[03]=='004' 		.And. X[11] == nPerc} ) 
				lSomaPerc:= .F.
			Endif	
		EndIf

		//O saldo de salario e gerado para Horista e Mensalista, sendo sua configuracao padrao rubrica 001 (Salario Fixo)
		//Entao, o codigo sera alterado para 005 somente para horista ou diarista, para que a verba seja gerada em horas
		If (cAlias)->RA_CATFUNC $ "H/D" .And. cCodFol $ "0048" .And. cHomolog # '005'
			cHomolog := '005'				
		EndIf
		
		If nPosSRD > 0
			aFinanc[nPosSRD,04] += (cAliasSRD)->RD_HORAS
			aFinanc[nPosSRD,05] += (cAliasSRD)->RD_VALOR
			If nPerc > 0 .and. lSomaPerc
				aFinanc[nPosSRD,11] += nPerc
			EndIf
			//Altera o codigo do Saldo de Salario do horista/diarista de 001 para 005
			If cCodFol $ "0048"
				aFinanc[nPosSRD,03]	:= cHomolog
			EndIf
		Else
			cIncorpSal := "000"
			
			If (cAliasSRD)->RV_INCORP == "S"
				If (cAliasSRD)->RV_REFFER == "S"
					cIncorpSal := "1"
				Else
					cIncorpSal := "0"
				EndIf
				If (cAliasSRD)->RV_REF13 == "S"
					cIncorpSal += "1"
				Else
					cIncorpSal += "0"
				EndIf
				cIncorpSal += "0"
			EndIf

			nVlSalLiq := If(!Empty( cVrbFixa ) .and. (cAliasSRD)->RD_PD $ cVrbFixa, (cAliasSRD)->RD_VALOR, 0.00 )

			//If (cAliasSRD)->RD_PD == aCodFol[Val("047"),1]	//-Liquido a Receber
				
			//	aAdd(aFinanc, { Iif(!Empty((cAliasSRD)->RV_HOMOLOG),"1","2") ,;		//-01
			//					cMesAnoPag,;										//-02
			//					Iif(!Empty((cAliasSRD)->RV_HOMOLOG),(cAliasSRD)->RV_HOMOLOG,(cAliasSRD)->RD_PD),;	//-03
			//					(cAliasSRD)->RD_HORAS,;		//-04
			//					(cAliasSRD)->RD_VALOR,;		//-05
			//					(cAliasSRD)->RD_FGTS,;		//-06
			//					(cAliasSRD)->RD_INSS,;		//-07
			//					(cAliasSRD)->RD_IR,;		//-08
			//					cIncorpSal,;				//-09
			//					(cAliasSRD)->RD_DATPGT,;	//-10
			//					(cAliasSRD)->RV_PERC, ;		//-11
			//					(cAliasSRD)->RD_VALOR ;		//-12-Liquido a Receber
			//					})
			//Else

			// Tratamento para o Mes do Decimo Terceiro. Converte Mes "13" para 12, pois o validador do homolognet nao aceita 13
			If Substr( cMesAnoPag, 5, 2 ) > "12"
				cMesAnoPag := Substr( cMesAnoPag, 1, 4 ) + "12"
			EndIf

			aAdd(aFinanc, { Iif(!Empty(cHomolog),"1","2")						,;	// - 01
							cMesAnoPag											,;	// - 02
							Iif(!Empty(cHomolog),cHomolog,(cAliasSRD)->RD_PD)	,;	// - 03
							(cAliasSRD)->RD_HORAS								,;	// - 04
							(cAliasSRD)->RD_VALOR								,;	// - 05
							(cAliasSRD)->RD_FGTS								,;	// - 06
							(cAliasSRD)->RD_INSS								,;	// - 07
							(cAliasSRD)->RD_IR									,;	// - 08
							cIncorpSal											,;	// - 09
							(cAliasSRD)->RD_DATPGT								,;	// - 10
							nPerc												,;	// - 11
							nVlSalLiq											;	// - 12 - Liquido a Receber
							})
			//EndIf
		EndIf
		
		dbSelectArea(cAliasSRD)
		(cAliasSRD)->( dbSkip() )
	EndDo
	
	//# Tratamento de verbas de PROVENTO da Rescisao
	cQuery     := ""
	cAliasSRR  := "QSRR"
	
	cQuery := "SELECT RV_PERC,RV_INCORP,RV_REFFER,RV_REF13, RV_FGTS,RV_INSS,RV_IR,RV_HOMOLOG,SRR.* "
	cQuery += "FROM " + RetSqlName("SRR") + " SRR "
	
	cQuery += "INNER JOIN " + RetSqlName("SRV") + " SRV ON "
	If TcSrvType() == "AS/400"
		cQuery += "SRV.@DELETED@ = ' ' "
	Else
		cQuery += "SRV.D_E_L_E_T_ = ' ' "
	Endif
	cQuery += "AND RV_FILIAL='"+xFilial("SRV",(cAlias)->RA_FILIAL)+"' "
	cQuery += "AND RV_COD=RR_PD "
	cQuery += "AND RV_TIPOCOD='1' "
	
	cQuery += "WHERE "
	If TcSrvType() == "AS/400"
		cQuery += "SRR.@DELETED@ = ' ' "
	Else
		cQuery += "SRR.D_E_L_E_T_ = ' ' "
	Endif
	cQuery += "AND RR_TIPO3='R' "
	cQuery += "AND RR_FILIAL='"+(cAlias)->RG_FILIAL+"' "
	cQuery += "AND RR_MAT='"+(cAlias)->RG_MAT+"' "
	cQuery += "AND RR_DATA= '"+DTOS((cAlias)->RG_DTGERAR)+"' "

	cQuery += "ORDER BY RR_FILIAL,RR_MAT,RV_HOMOLOG,RV_COD "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAliasSRR) > 0
		(cAliasSRR)->(dbCloseArea())
	Endif
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRR)
	
	Count To nTRegSRD	//# Conta os registros retornados
	aEval( SRR->(dbStruct()),{|x| IIF(x[2] != "C",TcSetField(cAliasSRR,x[1],x[2],x[3],x[4]),Nil)} )	//# Corrige a forma das Datas e Numeros

	// -------------------------------------------------------------------------------------------------------
	//  |94| Salario do mes anterior a rescisao
	// -------------------------------------------------------------------------------------------------------
	// A VERBA gravada aqui refere-se ao SRV e eh utilizada tanto para SRD quanto para SRR logo abaixo
	// -------------------------------------------------------------------------------------------------------
	fRetTab( @aTab25, "S025",,,,, .T. )
                
	cVrbFixa := ""
	If Len( aTab25 ) > 0 .and. (nAchou := aScan(aTab25, {|x| x[5] = '94'})) > 0
		cVrbFixa := aTab25[ nAchou, 6 ]
	Endif

	dbSelectArea(cAliasSRR)
	(cAliasSRR)->(dbGoTop())
	
	nPosSRR := 0
	cHomolog:= ""
	cCodFol	:= ""
	
	While (cAliasSRR)->( !Eof() )
		cMesAnoPag	:= SubStr(DTOS((cAliasSRR)->RR_DATA),1,6)	//-29/11/2010-SubStr(DTOS((cAliasSRR)->RR_DATA),5,2)+SubStr(DTOS((cAliasSRR)->RR_DATA),1,4)
		cHomolog	:= (cAliasSRR)->RV_HOMOLOG
		cCodFol		:= PosSrv((cAliasSRR)->rr_pd,(cAliasSRR)->RR_FILIAL,"RV_CODFOL")
		nPerc	    := (cAliasSRR)->RV_PERC
		
		If aScan( aCompSRD, {|x| x[01] == cMesAnoPag } ) > 0
			(cAliasSRR)->( dbSkip() )
			Loop
		EndIf

		If cCodFol $ "0034/0035/0048/0064/0067/0066/0070/0071/0072/0077/0086/0087/0111/0112/0113/0114/0115/0121/0122/0125/0126/0129/0166/0224/0226/0230/0231/0248/0249/0250/0251/0252/0253/0328/0430/0925/0926" .and.;
		   EMPTY(cHomolog)
			(cAliasSRR)->( dbSkip() )
			loop
		endif

		//Altera o percentual da verba do adicional por Tempo de Servico conforme o
		//Parametro 20 definido do sindicato, caso ele exista e seja maior que zero
		If cCodFol $ "0001/0002/0003/0004/0005/" .And. !Empty(aPercATS)
			nSind := aScan( aPercATS, {|x| x[6] = SRA->RA_SINDICA} )
			Do Case
				Case cCodFol == "0001"
					nPerc := If( aPercATS[nSind,1] > 0, aPercATS[nSind,1], nPerc )
				Case cCodFol == "0002"
					nPerc := If( aPercATS[nSind,2] > 0, aPercATS[nSind,2], nPerc )
				Case cCodFol == "0003"
					nPerc := If( aPercATS[nSind,3] > 0, aPercATS[nSind,3], nPerc )
				Case cCodFol == "0004"
					nPerc := If( aPercATS[nSind,4] > 0, aPercATS[nSind,4], nPerc )
				Case cCodFol == "0005"
					nPerc := If( aPercATS[nSind,5] > 0, aPercATS[nSind,5], nPerc )	
			EndCase
		EndIf

		lSomaPerc:= .T.
		If Empty(cHomolog)
			nPosSRR := aScan( aFinanc, {|x| x[02]==cMesAnoPag .And. x[03]==cHomolog} )
		Else
			IF ( cHomolog <> '004' )
				nPosSRR := aScan( aFinanc, {|x| x[02]==cMesAnoPag .And. x[03]==cHomolog} ) 
				lSomaPerc:= .T.
			Else 
				//-- Horas Extras com mesmo percentual
				nPosSRR := aScan( aFinanc, {|x|	x[02]==cMesAnoPag 	.And. ;
												x[03]=='004' 		.And. X[11] == nPerc} ) 
				lSomaPerc:= .F.
			Endif	
		EndIf

		//O saldo de salario e gerado para Horista e Mensalista, sendo sua configuracao padrao rubrica 001 (Salario Fixo)
		//Entao, o codigo sera alterado para 005 somente para horista ou diarista, para que a verba seja gerada em horas
		If (cAlias)->RA_CATFUNC $ "H/D" .And. cCodFol $ "0048" .And. cHomolog # '005'
			cHomolog := '005'				
		EndIf

		If nPosSRR > 0
			aFinanc[nPosSRR,04] += (cAliasSRR)->RR_HORAS
			aFinanc[nPosSRR,05] += (cAliasSRR)->RR_VALOR
			If nPerc > 0 .AND. lSomaPerc
				aFinanc[nPosSRR,11] += nPerc
			EndIf
			//Altera o codigo do Saldo de Salario do horista/diarista de 001 para 005
			If cCodFol $ "0048"
				aFinanc[nPosSRR,03]	:= cHomolog
			EndIf
		Else
			cIncorpSal := "000"
			
			If (cAliasSRR)->RV_INCORP == "S"
				If (cAliasSRR)->RV_REFFER == "S"
					cIncorpSal := "1"
				Else
					cIncorpSal := "0"
				EndIf
				If (cAliasSRR)->RV_REF13 == "S"
					cIncorpSal += "1"
				Else
					cIncorpSal += "0"
				EndIf
				cIncorpSal += "0"
			EndIf

			nVlSalLiq := If(!Empty( cVrbFixa ) .and. (cAliasSRR)->RR_PD $ cVrbFixa, (cAliasSRR)->RR_VALOR, 0.00 )

			// Tratamento para o Mes do Decimo Terceiro. Converte Mes "13" para 12, pois o validador do homolognet nao aceita 13
			If Substr( cMesAnoPag, 5, 2 ) > "12"
				cMesAnoPag := Substr( cMesAnoPag, 1, 4 ) + "12"
			EndIf

			aAdd(aFinanc, { Iif(!Empty(cHomolog),"1","2")						,;	// - 01
							cMesAnoPag											,;	// - 02
							Iif(!Empty(cHomolog),cHomolog,(cAliasSRR)->RR_PD)	,;	// - 03
							(cAliasSRR)->RR_HORAS								,;	// - 04
							(cAliasSRR)->RR_VALOR								,;	// - 05
							(cAliasSRR)->RV_FGTS								,;	// - 06
							(cAliasSRR)->RV_INSS								,;	// - 07
							(cAliasSRR)->RV_IR									,;	// - 08
							cIncorpSal											,;	// - 09
							CTOD("//")											,;	// - 10
							nPerc												,;	// - 11
							nVlSalLiq											;	// - 12 - Liquido a Receber
							})
		EndIf
		
		dbSelectArea(cAliasSRR)
		(cAliasSRR)->( dbSkip() )
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 5.	Manipulacao e Gravacao de Dados de Movimentacao          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery     := ""
	cAliasSR8  := "QRYSR8"
	
	cQuery := "SELECT SR8.* "
	cQuery += "FROM " + RetSqlName("SR8") + " SR8 "
	
	cQuery += "WHERE "
	If TcSrvType() == "AS/400"
		cQuery += "SR8.@DELETED@ = ' ' "
	Else
		cQuery += "SR8.D_E_L_E_T_ = ' ' "
	Endif
	cQuery += "AND R8_FILIAL='"+(cAlias)->RG_FILIAL+"' "
	cQuery += "AND R8_MAT='"+(cAlias)->RG_MAT+"' "
	cQuery += "AND R8_DATAINI>='"+SubStr(cDtInicial,1,6)+"' "
	cQuery += "AND R8_TIPO<>'F' "

	cQuery += "ORDER BY R8_FILIAL,R8_MAT,R8_DATAINI,R8_TIPO "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAliasSR8) > 0
		(cAliasSR8)->(dbCloseArea())
	Endif
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSR8)
	
	Count To nTRegSR8	//# Conta os registros retornados
	aEval( SR8->(dbStruct()),{|x| IIF(x[2] != "C",TcSetField(cAliasSR8,x[1],x[2],x[3],x[4]),Nil)} )	//# Corrige a forma das Datas e Numeros
	
	dbSelectArea(cAliasSR8)
	(cAliasSR8)->(dbGoTop())
	
	nPosSR8 := 0
	aMovto  := {}
	
	While (cAliasSR8)->( !Eof() )
		
		//**********************
		cAuxCompet	:= Substr(DTOS((cAliasSR8)->R8_DATAINI),1,6)
		aAfast 		:= {}
		cSitFunc	:= ""
		FMSR8Hom(cAuxCompet,@aAfast,@cSitFunc,(cAliasSR8)->R8_DATAINI,aCodFol)
		//**********************
		
		If Len(aAfast) > 0
			For nX := 1 to Len(aAfast)
				If !Empty(aAfast[nX,1]) .and. ;
					Empty(Ascan(aMovto,{|x| ( x[2] = aAfast[nX,2] ) .and. ( x[3] = aAfast[nX,1] ) } ))
					aAdd(aMovto, {	"1", aAfast[nX,2], aAfast[nX,1]	})
				EndIf
			Next nX
		EndIf
		
		dbSelectArea(cAliasSR8)
		(cAliasSR8)->( dbSkip() )
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 6.	Manipulacao e Gravacao de Dados de Descontos             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//# Tratamento de verbas de DESCONTO da Rescisao
	cQuery     := ""
	cAliasSRR  := "QSRR"
	
	cQuery := "SELECT RV_INCORP,RV_REFFER,RV_REF13, RV_FGTS,RV_INSS,RV_IR,RV_HOMOLOG,SRR.* "
	cQuery += "FROM " + RetSqlName("SRR") + " SRR "
	
	cQuery += "INNER JOIN " + RetSqlName("SRV") + " SRV ON "
	If TcSrvType() == "AS/400"
		cQuery += "SRV.@DELETED@ = ' ' "
	Else
		cQuery += "SRV.D_E_L_E_T_ = ' ' "
	Endif
	cQuery += "AND RV_FILIAL='"+xFilial("SRV",(cAlias)->RA_FILIAL)+"' "
	cQuery += "AND RV_COD=RR_PD "
	cQuery += "AND (RV_TIPOCOD='2' OR (RV_TIPOCOD='3' AND RV_CODFOL='0210')) "
	
	cQuery += "WHERE "
	If TcSrvType() == "AS/400"
		cQuery += "SRR.@DELETED@ = ' ' "
	Else
		cQuery += "SRR.D_E_L_E_T_ = ' ' "
	Endif
	cQuery += "AND RR_TIPO3='R' "
	cQuery += "AND RR_FILIAL='"+(cAlias)->RG_FILIAL+"' "
	cQuery += "AND RR_MAT='"+(cAlias)->RG_MAT+"' "
	cQuery += "AND RR_DATA= '"+DTOS((cAlias)->RG_DTGERAR)+"' "

	cQuery += "ORDER BY RR_FILIAL,RR_MAT,RV_HOMOLOG,RV_COD "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAliasSRR) > 0
		(cAliasSRR)->(dbCloseArea())
	Endif
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRR)
	
	Count To nTRegSRD	//# Conta os registros retornados
	aEval( SRR->(dbStruct()),{|x| IIF(x[2] != "C",TcSetField(cAliasSRR,x[1],x[2],x[3],x[4]),Nil)} )	//# Corrige a forma das Datas e Numeros
	
	dbSelectArea(cAliasSRR)
	(cAliasSRR)->(dbGoTop())
	
	nPosSRR := 0
	aDescto := {}
	nHorA06 := 0
	nValA06 := 0
	While (cAliasSRR)->( !Eof() )
		cMesAnoPag := SubStr(DTOS((cAliasSRR)->RR_DATA),1,6)	//-29/11/2010-SubStr(DTOS((cAliasSRR)->RR_DATA),5,2)+SubStr(DTOS((cAliasSRR)->RR_DATA),1,4)

 			If PosSrv((cAliasSRR)->rr_pd,(cAliasSRR)->RR_FILIAL,"RV_CODFOL") $ "0034/0035/0048/0064/0066/0067/0070/0071/0072/0077/0086/0087/0111/0112/0113/0114/0115/0121/0122/0125/0126/0129/0166/0224/0226/0230/0231/0248/0249/0250/0251/0252/0253/0328/0430/0925/0926" 
			(cAliasSRR)->( dbSkip() )
			loop
		endif				

		If Empty((cAliasSRR)->RV_HOMOLOG)
			nPosSRR := aScan( aDescto, {|x| x[02]==cMesAnoPag .And. x[03]==(cAliasSRR)->RR_PD} )
		Else
			nPosSRR := aScan( aDescto, {|x| x[02]==cMesAnoPag .And. x[03]==(cAliasSRR)->RV_HOMOLOG} )
		EndIf

		If nPosSRR > 0
			aDescto[nPosSRR,04] += (cAliasSRR)->RR_HORAS
			aDescto[nPosSRR,05] += (cAliasSRR)->RR_VALOR
		Else
			cIncorpSal := "000"

			If (cAliasSRR)->RV_INCORP == "S"
				If (cAliasSRR)->RV_REFFER == "S"
					cIncorpSal := "1"
				Else
					cIncorpSal := "0"
				EndIf
				If (cAliasSRR)->RV_REF13 == "S"
					cIncorpSal += "1"
				Else
					cIncorpSal += "0"
				EndIf
				cIncorpSal += "0"
			EndIf

			// Tratamento para o Mes do Decimo Terceiro. Converte Mes "13" para 12, pois o validador do homolognet nao aceita 13
			If Substr( cMesAnoPag, 5, 2 ) > "12"
				cMesAnoPag := Substr( cMesAnoPag, 1, 4 ) + "12"
			EndIf

			aAdd(aDescto, { Iif(!Empty((cAliasSRR)->RV_HOMOLOG),"1","2")										,;	// - 01
							cMesAnoPag																			,;	// - 02
							Iif(!Empty((cAliasSRR)->RV_HOMOLOG),(cAliasSRR)->RV_HOMOLOG,(cAliasSRR)->RR_PD)	,;	// - 03
							(cAliasSRR)->RR_HORAS																,;	// - 04
							(cAliasSRR)->RR_VALOR																,;	// - 05
							(cAliasSRR)->RV_FGTS																,;	// - 06
							(cAliasSRR)->RV_INSS																,;	// - 07
							(cAliasSRR)->RV_IR																	,;	// - 08
							cIncorpSal																			,;	// - 09
							CTOD("//")																			;	// - 10
							})
			If (cAliasSRR)->RV_HOMOLOG == "A06"
				nHorA06 := (cAliasSRR)->RR_HORAS
				nValA06 := (cAliasSRR)->RR_VALOR
			EndIf
		EndIf
		
		dbSelectArea(cAliasSRR)
		(cAliasSRR)->( dbSkip() )
	EndDo
	
	//PARA VALE TRANSPORTE TEM QUE INFORMAR NA RUBRICA A04 O VALOR TOTAL DO VT(EMPRESA+FUNCIONARIO)
	//A04 = EMPRESA+FUNCIONARIO
	//A06 = FUNCIONARIO
	If nValA06 > 0 .And. (nPos1 := Ascan(aDescto,{|x| x[3]=="A04"})) > 0
		aDescto[nPos1][4] += nHorA06
		aDescto[nPos1][5] += nValA06
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ (*) Faz a gravacao dos dados gerados em Arrays               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fGrvArrays(aDadosIni, aFerias, a13Sal, aFinanc, aMovto, aDescto, (cAlias)->RA_FILIAL)
	
	dbSelectArea(cAlias)
	(cAlias)->( dbSkip() )
EndDo

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaPerAq    ³ Autor ³ Ademar Fernandes ³ Data ³ 01/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta array com todos os Periodos Aquisitivos do funciona- ³±±
±±³          ³ rio, sendo desde a Admissao ate a Demissao.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM600                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaPerAq(lTop,cAlias)

Local lSRHok	:= .F.
Local cIndAux	:= ""
Local aPerAqui	:= {}
Local dDtBasIni	:= CTOD("//")
Local dDtBasFim	:= CTOD("//")
Local dDtLoopIni:= CTOD("//")
Local dDtLoopFim:= CTOD("//")
Local dDtFimFun := CTOD("//")

dbSelectArea("SRH")	//-RH_FILIAL+RH_MAT+DTOS(RH_DATABAS)+DTOS(RH_DATAINI)
If dbSeek(xFilial("SRH",(cAlias)->RA_FILIAL)+(cAlias)->RA_MAT,.F.)
	lSRHok		:= .T.
	dDtBasIni	:= SRH->RH_DATABAS
	dDtBasFim	:= SRH->RH_DBASEAT
Else
	dbSelectArea("SRF")	//-RF_FILIAL+RF_MAT+DTOS(RF_DATABAS)+RF_PD
	If dbSeek(xFilial("SRF",(cAlias)->RA_FILIAL)+(cAlias)->RA_MAT,.F.)
		dDtBasIni := SRF->RF_DATABAS
	Else
		dDtBasIni := (cAlias)->RA_ADMISSA
	EndIf    
	dDtBasFim := fCalcFimAq( dDtBasIni )
EndIf

If ! Empty( dDtBasIni )
	cIndAux := xFilial( "SRH", (cAlias)->RA_FILIAL )  + (cAlias)->RA_MAT
	
	// Carrega todos os Periodos Aquisitivos no Vetor
	If (cAlias)->RA_ADMISSA <= dDtBasIni
		dDtLoopIni := (cAlias)->RA_ADMISSA
		While dDtLoopIni < dDtBasIni

			// Define a data final do periodo aquisitivo
			dDtLoopFim := fCalcFimAq( dDtLoopIni )

	  		aAdd( aPerAqui, {	"G02"		,;		// -01- Origem
								dDtLoopIni	,;		// -02- Data Per.Aquisitivo Inicial
								dDtLoopFim	,;		// -03- Data Per.Aquisitivo Final
								30		   	,;		// -04- Dias de Ferias Vencidas
								0			,;		// -05- Dias de Ferias Gozadas
								0		   	,;		// -06- Dias de Abono Gozados
								0			;		// -07- Dias de Faltas no Periodo
								})
			
			dDtLoopIni := dDtLoopFim + 1
		EndDo
	EndIf
	
	// Carrega e/ou Atualiza os Periodos do Vetor conforme a existencia no SRH
	If lSRHok                   
		While SRH->(!Eof()) .And. SRH->(RH_FILIAL+RH_MAT) == cIndAux
			
			nPos := aScan(aPerAqui, {|x| x[02]==SRH->RH_DATABAS})

			// Ao encontrar o periodo deve-se atualizar os 4 elementos abaixo.
			// Caso nao encontre, deve-se criar o periodo.
			If nPos > 0
				aPerAqui[nPos,01] := "G01"				// -01- Origem
				aPerAqui[nPos,05] += SRH->RH_DFERIAS	// -05- Dias de Ferias Gozadas
				aPerAqui[nPos,06] += SRH->RH_DABONPE	// -06- Dias de Abono Gozados
				aPerAqui[nPos,07] += SRH->RH_DFALTAS	// -07- Dias de Faltas no Periodo
			Else
				aAdd(	aPerAqui,	{	"SRH"		   		,;		// -01- Origem
										SRH->RH_DATABAS		,;		// -02- Data Per.Aquisitivo Inicial
										SRH->RH_DBASEAT		,;		// -03- Data Per.Aquisitivo Final
										SRH->RH_DFERVEN		,;		// -04- Dias de Ferias Vencidas
										SRH->RH_DFERIAS		,;		// -05- Dias de Ferias Gozadas
										SRH->RH_DABONPE		,;		// -06- Dias de Abono Gozados
										SRH->RH_DFALTAS		;		// -07- Dias de Faltas no Periodo
										})
			EndIf

			dDtBasFim  := SRH->RH_DBASEAT
			dDtLoopIni := SRH->RH_DATABAS
			dDtLoopFim := SRH->RH_DBASEAT

			SRH->( dbSkip() )
		EndDo
	EndIf
	
	//-Carrega os Periodos finais
	If lTop
		dDtFimFun := Iif( (cAlias)->RG_DATAHOM > (cAlias)->RG_DATADEM, (cAlias)->RG_DATAHOM, (cAlias)->RG_DATADEM )
	Else
		dDtFimFun := Iif( SRG->RG_DATAHOM > SRG->RG_DATADEM, SRG->RG_DATAHOM, SRG->RG_DATADEM )
	EndIf
	If !lSRHok .Or. dDtBasFim < dDtFimFun
		
		If lSRHok
			dDtLoopIni := dDtLoopFim + 1
		EndIf

		While dDtLoopIni < dDtFimFun
			nFaltaP := 0

			// Define a data final do periodo aquisitivo
			dDtLoopFim := fCalcFimAq( dDtLoopIni )

			if dDtLoopFim >= dDtFimFun //periodo em aberto
				cVrbFalta := aCodFol[Val("054"),1]+"/"+aCodFol[Val("203"),1]+"/"+aCodFol[Val("242"),1]  
//				if PosSrv(cVrbFalta,SRG->RG_FILIAL,"RV_TIPO") $ "H"				
//					nFaltaPH := fBuscaAcm(cVrbFalta,,dDtLoopIni,dDtFimFun,"H",)
//				endif
				if PosSrv(cVrbFalta,SRG->RG_FILIAL,"RV_TIPO") $ "D"				
					nFaltaP := fBuscaAcm(cVrbFalta,,dDtLoopIni,dDtFimFun,"H",)
				endif

			   //	nFalt01 := fBuscaAcm(cVrbFalta,,CTOD("01/01/"+cAnoProc),CTOD("31/01/"+cAnoProc),"H",)
				nFaltaP := abs(nFaltaP)

				fMFaltas(cAlias)  
				if nFaltap > 99 
					nfaltap := 99				
				endif
			endif
			aAdd(	aPerAqui, {	"G02"		,;		// -01- Origem
								dDtLoopIni	,;		// -02- Data Per.Aquisitivo Inicial
								dDtLoopFim	,;		// -03- Data Per.Aquisitivo Final
								30			,;		// -04- Dias de Ferias Vencidas
								0			,;		// -05- Dias de Ferias Gozadas
								0			,;		// -06- Dias de Abono Gozados
								nFaltap		;		// -07- Dias de Faltas no Periodo
								})

			dDtLoopIni := dDtLoopFim + 1
		EndDo
	EndIf
EndIf

Return(aPerAqui)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fProcFunc     ³ Autor ³ Ademar Fernandes ³ Data ³ 13/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento por filial                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM600                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fProcDBF(cAlias,nTReg)

Local nX, nPos
Local aDadosIni		:= {}
Local aFerias		:= {}
Local a13Sal		:= {}
Local aFinanc		:= {}
Local aMovto		:= {}
Local aDescto		:= {}
Local aPercATS		:= {}
Local cFilAnterior	:= Replicate("!", FWGETTAMFILIAL)

Local nVrb13Sal := 0
Local nFalt01   := 0
Local nFalt02   := 0
Local nFalt03   := 0
Local nFalt04   := 0
Local nFalt05   := 0
Local nFalt06   := 0
Local nFalt07   := 0
Local nFalt08   := 0
Local nFalt09   := 0
Local nFalt10   := 0
Local nFalt11   := 0
Local nFalt12   := 0
Local nPerc		:= 0
Local nSind		:= 0

Local cQuery     := ""
Local nTRegSRD   := 0
Local cAliasSR8  := "QRYSR8"
Local cAliasSRD  := "QRYSRD"
Local cAliasSRR  := "QSRR" 
Local cHomolog	 := ""
Local cCodFol    := ""
Local cSindAnt	 := "!!"
Local lSomaPerc  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de Acesso do Usuario                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAcessaSRA := &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPEM600" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )

// Variaveis de tratamento para Salario Liquido Mes Anterior a Rescisao
Local aTab25	:= {}
Local nAchou	:= 0
Local cVrbFixa	:= ""
Local nVlSalLiq := 0
Local cAnoProc := ""
Local cMesProc := ""



dbSelectArea(cAlias)
(cAlias)->(dbGoTop())
dbSeek(cFilDe + cMatDe,.T.)

GPProcRegua(nTReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os Filtros                                 	 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSraFilter	:= GpFltAlsGet( aRetFiltro , "SRA" )
cSrgFilter	:= GpFltAlsGet( aRetFiltro , "SRG" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificacoes Primarias                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//-Calcular as medias sobre meses de direito (S/N) ?
cCalcMed := "S"
cFmCalcM := "1"
cPerMed  := " "
nMesMed  := 0
nComiMed := 0

If Upper(Alltrim(GetMV("MV_MEDDIRE"))) # "S"
	cCalcMed := "N"
EndIf

While (cAlias)->( !Eof() )
	
	GPIncProc((cAlias)->RA_FILIAL+" - "+(cAlias)->RA_MAT+" - "+(cAlias)->RA_NOME)
	
	//-Validacoes iniciais em DBF
	If	(cAlias)->RA_FILIAL > cFilAte .Or. ;
		(cAlias)->RA_MAT > cMatAte .Or. ;
		(cAlias)->RA_CC < cCcDe .Or. ;
		(cAlias)->RA_CC > cCcAte .Or. ;
		!( (cAlias)->RA_CATFUNC $ cCategoria )
		
		(cAlias)->( dbSkip() )
		Loop
	EndIf
		
	If !Eval( cAcessaSRA )
		(cAlias)->( dbSkip() )
		Loop
	EndIf
	
 	If !Empty( cSraFilter )
 		If !( &( cSraFilter ) )
			(cAlias)->( dbSkip() )
			Loop
 		EndIf
 	EndIf	
	
	If (cAlias)->RA_FILIAL # cFilAnterior
		cFilAnterior:= (cAlias)->RA_FILIAL 
		If !FP_CODFOL(@aCodFol, cFilAnterior)
			Exit
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no arquivo de rescisao                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SRG")	//-RG_FILIAL+RG_MAT+DTOS(RG_DTGERAR)
	dbSeek((cAlias)->RA_FILIAL+(cAlias)->RA_MAT,.F.)
	
	/*If !Found()
		dbSelectArea(cAlias)
		(cAlias)->( dbSkip() )
		Loop
	EndIf */
	
	If !Empty( cSrgFilter )
		If !( &( cSrgFilter ) )
			(cAlias)->( dbSkip() )
			Loop
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o funcionario tem + de 1 ano                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAlias)
	If ( (SRG->RG_DATAHOM - (cAlias)->RA_ADMISSA) + SRG->RG_DAVISO ) < 365
		(cAlias)->( dbSkip() )
		Loop
	EndIf
	cAuxChv := SRG->RG_MAT+"1"+DTOS(SRG->RG_DATAHOM)
	
	If 	DTOS(SRG->RG_DATADEM) < DTOS(dDemisDe) .Or. ;
		DTOS(SRG->RG_DATADEM) > DTOS(dDemisAte) .Or. ;
		DTOS(SRG->RG_DATAHOM) < DTOS(dHomolDe) .Or. ;
		DTOS(SRG->RG_DATAHOM) > DTOS(dHomolAte) .Or. ;
		SRG->RG_EFETIVA # "S"
		
		(cAlias)->( dbSkip() )
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica forma de calculo de medias                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFmCalcM := "1"
	cPerMed  := " "
	nMesMed  := 0
	nComiMed := 0
	
	If !Empty((cAlias)->RA_SINDICA)
		
		dbSelectArea("RCE")	//-//-RCE_FILIAL+RCE_CODIGO
		If dbSeek(xFilial("RCE",(cAlias)->RA_FILIAL)+(cAlias)->RA_SINDICA,.F.)
		
		
			If cCalcMed # "S"
				If RCE_MED01 > 0
					cFmCalcM := "2"
					
					If RCE_MED01 = 12
						cPerMed  := "2"
					Else
						cPerMed  := "1"
					EndIf
					
					If cPerMed == "1"                  
						nMesMed  := RCE_MED01
						
						nComiMed := GetMV("MV_COMISSA")
						if nComiMed == 0
								nComiMed := nMesMed
						endif
					EndIf
				EndIf
			EndIf
			
		EndIf
		dbSelectArea(cAlias)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 1.	Manipulacao e Gravacao de Dados Iniciais                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
			 		StrZero(nMesMed,Len(RGW->RGW_QTDE13)),;	//-13
					StrZero(nComiMed,Len(RGW->RGW_MA13)),;	//-14
					cFmCalcM,;								//-15
					cPerMed,;								//-16
					StrZero(nMesMed,Len(RGW->RGW_QTDFER)),;	//-17
					StrZero(nComiMed,Len(RGW->RGW_MAFER)),;	//-18
					cFmCalcM,;								//-19
					StrZero(nMesMed,Len(RGW->RGW_QTDEAV)),;	//-20
					StrZero(nComiMed,Len(RGW->RGW_MAAV)),;	//-21
					StrZero(nDiasAv,Len(RCE->RCE_DIASAV)) ;	//-22
*/
	aDadosIni := {}
	aAdd(aDadosIni, { .T. ,;				//-01
					xFilial("RGW",(cAlias)->RA_FILIAL),;	//-02
					SRG->RG_MAT,;			//-03
					(cAlias)->RA_CC,;		//-04
					(cAlias)->RA_NOME,;		//-05
					(cAlias)->RA_CIC,;		//-06
					"1",;					//-07
					SRG->RG_DATAHOM,;		//-08
					SRG->RG_JTCUMPR,;		//-09
					(cAlias)->RA_COMPSAB,;	//-10
					cFmCalcM,;				//-11
					cPerMed,;				//-12
					nMesMed,;				//-13
					nComiMed,;				//-14
					cFmCalcM,;				//-15
					cPerMed,;				//-16
					nMesMed,;				//-17
					nComiMed,;				//-18
					cFmCalcM,;				//-19
					nMesMed,;				//-20
					nComiMed,;				//-21
					SRG->RG_DAVISO,;		//-22
					(cAlias)->RA_CATFUNC,;	//-23
					(cAlias)->RA_SALARIO ;	//-24
					})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 2.	Manipulacao e Gravacao de Dados de Ferias                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//-- Monta array com os Periodos Aquisitivos
	
	aFerias := {}
	aFerias := MontaPerAq(.F.,cAlias)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 3.	Manipulacao e Gravacao de Dados de 13o.Salario           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	a13Sal  := {}
	cVrb13Sal := aCodFol[Val("024"),1]	//-aCodFol[Val("022"),1]+"/"+aCodFol[Val("024"),1]+"/"+aCodFol[Val("028"),1]+"/"+aCodFol[Val("163"),1]
	cVrbFalta := aCodFol[Val("054"),1]+"/"+aCodFol[Val("203"),1]+"/"+aCodFol[Val("242"),1]
	
	/*	//fBuscaAcm(	cVerbas	,;	// 01)Lista de Verbas a acumular
						cStrSrv	,;	// 02)Condicao do cadastro de verbas para somatorio dos valores ou horas
						dPerIni	,;	// 03)Data de Inicio para pesquisa no arquivo de acumulado
						dPerFim	,;	// 04)Data Final para pesquisa no arquivo de acumulado
						cRetVH	,;	// 05)Tipo do Retorno (em (H) horas ou em (V) valores)
						nValor	,;	// 06)Retorno da soma em valores - por referencia
						nQtd	,;	// 07)Retorno da soma em horas - por referencia
						lValoriza,;	// 08)
						l13o	,; 	// 09)
						lMatern;	// 10)Referente a licenca Maternidade 
					  )
	*/

	// Deve-se carregar todos os Meses do Ano de Afastamento e os 5 anos anteriores. No XML
	// serao gerados os meses trabalhados no ano de afastamento e os 5 anos anteriores ate
	// o limite de 85 meses atras
	cAnoProc  := AllTrim(Str(Year(SRG->RG_DATAHOM)))
	For nX := 1 to 6

		nVrb13Sal := fBuscaAcm(cVrb13Sal,,CTOD("01/01/"+cAnoProc),CTOD("31/12/"+cAnoProc),"V",,,,.T.)

		if PosSrv(cVrbFalta,SRG->RG_FILIAL,"RV_TIPO") $ "D"			
			nFalt01 := fBuscaAcm(cVrbFalta,,CTOD("01/01/"+cAnoProc),CTOD("31/01/"+cAnoProc),"D",)
			nFalt02 := fBuscaAcm(cVrbFalta,,CTOD("01/02/"+cAnoProc),CTOD(StrZero(f_UltDia(CTOD("01/02/"+cAnoProc)),2)+"/02/"+cAnoProc),"D",)
			nFalt03 := fBuscaAcm(cVrbFalta,,CTOD("01/03/"+cAnoProc),CTOD("31/03/"+cAnoProc),"D",)
			nFalt04 := fBuscaAcm(cVrbFalta,,CTOD("01/04/"+cAnoProc),CTOD("30/04/"+cAnoProc),"D",)
			nFalt05 := fBuscaAcm(cVrbFalta,,CTOD("01/05/"+cAnoProc),CTOD("31/05/"+cAnoProc),"D",)
			nFalt06 := fBuscaAcm(cVrbFalta,,CTOD("01/06/"+cAnoProc),CTOD("30/06/"+cAnoProc),"D",)
			nFalt07 := fBuscaAcm(cVrbFalta,,CTOD("01/07/"+cAnoProc),CTOD("31/07/"+cAnoProc),"D",)
			nFalt08 := fBuscaAcm(cVrbFalta,,CTOD("01/08/"+cAnoProc),CTOD("31/08/"+cAnoProc),"D",)
			nFalt09 := fBuscaAcm(cVrbFalta,,CTOD("01/09/"+cAnoProc),CTOD("30/09/"+cAnoProc),"D",)
			nFalt10 := fBuscaAcm(cVrbFalta,,CTOD("01/10/"+cAnoProc),CTOD("31/10/"+cAnoProc),"D",)
			nFalt11 := fBuscaAcm(cVrbFalta,,CTOD("01/11/"+cAnoProc),CTOD("30/11/"+cAnoProc),"D",)
			nFalt12 := fBuscaAcm(cVrbFalta,,CTOD("01/12/"+cAnoProc),CTOD("31/12/"+cAnoProc),"D",)
		endif		
		aAdd(a13Sal, {	cAnoProc, nVrb13Sal,;
						Abs(nFalt01), Abs(nFalt02), Abs(nFalt03), Abs(nFalt04), Abs(nFalt05), Abs(nFalt06),;
						Abs(nFalt07), Abs(nFalt08), Abs(nFalt09), Abs(nFalt10), Abs(nFalt11), Abs(nFalt12)	})
		
		cAnoProc  := AllTrim(Str(Year(SRG->RG_DATAHOM) - nX ))
		
	    ///-- Limita os dados do 13 terceiro ao ano da admissao do funcionario.
	    IF ( Year( SRG->RG_DATAHOM ) - nX ) < Year( (cAlias)->RA_ADMISSA )
	       Exit
	    Endif
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 4.	Manipulacao e Gravacao de Dados Financeiros              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//# Tratamento de verbas do Acumulado
	cDtInicial := DTOS( MonthSub( SRG->RG_DATAHOM, 85 ) )	//-MonthSub(dDate,nMonth)

	// -------------------------------------------------------------------------------------------------------
	//  |94| Salario do mes anterior a rescisao
	// -------------------------------------------------------------------------------------------------------
	// A VERBA gravada aqui refere-se ao SRV e eh utilizada tanto para SRD quanto para SRR logo abaixo
	// -------------------------------------------------------------------------------------------------------
	fRetTab( @aTab25, "S025",,,,, .T. )
                
	cVrbFixa := ""
	If Len( aTab25 ) > 0 .and. (nAchou := aScan(aTab25, {|x| x[5] = '94'})) > 0
		cVrbFixa := aTab25[ nAchou, 6 ]
	Endif

	// -------------------------------------------------------------------------------------------------------
	//Tratamento para obter os percentuais por tempo de Servico do Parametro 20 para nao 
	//gerar base de calculo divergente caso a empresa trabalhe com multiplos sindicatos
	// -------------------------------------------------------------------------------------------------------
	cATS := Alltrim( STRTRAN( SRA->RA_ADTPOSER, "*", "") )
	If !Empty(cATS) .And. cSindAnt # SRA->RA_SINDICA
    	If Empty(aPercATS)
			SetMnemonicos(NIL,NIL,.T.)
			Carr_Adts(aCodfol)
			aAdd( aPercATS, { PER_ANU, PER_BIE, PER_TRI, PER_QUA, PER_QUI, SRA->RA_SINDICA } )
		Else					
			If aScan( aPercATS, {|x| x[6] = SRA->RA_SINDICA} ) == 0
				Carr_Adts(aCodfol)
				aAdd( aPercATS, { PER_ANU, PER_BIE, PER_TRI, PER_QUA, PER_QUI, SRA->RA_SINDICA } )
			EndIf
		EndIf
		cSindAnt := SRA->RA_SINDICA
	EndIf

 	dbSelectArea("SRD")	//-RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
	dbSeek((cAlias)->RA_FILIAL+(cAlias)->RA_MAT,.T.)
	
	/*If !Found()
		dbSelectArea(cAlias)
		(cAlias)->( dbSkip() )
		Loop
	EndIf*/
	
	nPerc	:= 0
	nPosSRD := 0
	aFinanc := {}
	
	While SRD->( !Eof() )

		If	SRD->RD_FILIAL # (cAlias)->RA_FILIAL .Or. SRD->RD_MAT # (cAlias)->RA_MAT
			Exit
		EndIf

		If	SRD->RD_DATARQ < SubStr(cDtInicial,1,6) .Or. SRD->RD_MES == "13"
			SRD->( dbSkip() )
			Loop
		EndIf

		dbSelectArea("SRV")	//-RV_FILIAL+RV_COD
		dbSeek(xFilial("SRV",(cAlias)->RA_FILIAL)+SRD->RD_PD,.F.)

		cHomolog   := SRV->RV_HOMOLOG
		cCodFol	   := SRV->RV_CODFOL
		nPerc	   := SRV->RV_PERC

		If RV_TIPOCOD # '1'
			dbSelectArea("SRD")
			SRD->( dbSkip() )
			Loop
		EndIf

		//Altera o percentual da verba do adicional por Tempo de Servico conforme o
		//Parametro 20 definido do sindicato, caso ele exista e seja maior que zero
		If cCodFol $ "0001/0002/0003/0004/0005/" .And. !Empty(aPercATS)
			nSind := aScan( aPercATS, {|x| x[6] = SRA->RA_SINDICA} )
			Do Case
				Case cCodFol == "0001"
					nPerc := If( aPercATS[nSind,1] > 0, aPercATS[nSind,1], nPerc )
				Case cCodFol == "0002"
					nPerc := If( aPercATS[nSind,2] > 0, aPercATS[nSind,2], nPerc )
				Case cCodFol == "0003"
					nPerc := If( aPercATS[nSind,3] > 0, aPercATS[nSind,3], nPerc )
				Case cCodFol == "0004"
					nPerc := If( aPercATS[nSind,4] > 0, aPercATS[nSind,4], nPerc )
				Case cCodFol == "0005"
					nPerc := If( aPercATS[nSind,5] > 0, aPercATS[nSind,5], nPerc )	
			EndCase
		EndIf

		cMesAnoPag := SubStr(SRD->RD_DATARQ,1,6)	//-29/11/2010-SubStr(SRD->RD_DATARQ,5,2)+SubStr(SRD->RD_DATARQ,1,4)

		lSomaPerc:= .T.
		If Empty(cHomolog)
			nPosSRD := aScan( aFinanc, {|x| x[02]==cMesAnoPag .And. x[03]==SRV->RV_COD} )
		Else
			nPosSRD := aScan( aFinanc, {|x| x[02]==cMesAnoPag .And. x[03]==cHomolog} )
			lSomaPerc:= ( cHomolog <> '004' )
		EndIf

		//O saldo de salario e gerado para Horista e Mensalista, sendo sua configuracao padrao rubrica 001 (Salario Fixo)
		//Entao, o codigo sera alterado para 005 somente para horista ou diarista, para que a verba seja gerada em horas
		If SRA->RA_CATFUNC $ "H/D" .And. cCodFol $ "0048" .And. cHomolog # '005'
			cHomolog := '005'				
		EndIf

		If nPosSRD > 0
			aFinanc[nPosSRD,04] += SRD->RD_HORAS
			aFinanc[nPosSRD,05] += SRD->RD_VALOR
			If nPerc > 0  .and. lSomaPerc
				aFinanc[nPosSRD,11] += nPerc
			EndIf
			//Altera o codigo do Saldo de Salario do horista/diarista de 001 para 005
			If cCodFol $ "0048"
				aFinanc[nPosSRD,03]	:= cHomolog
			EndIf
		Else
			cIncorpSal := "000"
			
			If SRV->RV_INCORP == "S"
				If SRV->RV_REFFER == "S"
					cIncorpSal := "1"
				Else
					cIncorpSal := "0"
				EndIf
				If SRV->RV_REF13 == "S"
					cIncorpSal += "1"
				Else
					cIncorpSal += "0"
				EndIf
				cIncorpSal += "0"
			EndIf

			nVlSalLiq := If(!Empty( cVrbFixa ) .and. SRV->RV_COD $ cVrbFixa, SRD->RD_VALOR, 0.00 )

			// Tratamento para o Mes do Decimo Terceiro. Converte Mes "13" para 12, pois o validador do homolognet nao aceita 13
			If Substr( cMesAnoPag, 5, 2 ) > "12"
				cMesAnoPag := Substr( cMesAnoPag, 1, 4 ) + "12"
			EndIf

			aAdd(aFinanc, { Iif(!Empty(cHomolog),"1","2")				,;	// - 01
							cMesAnoPag									,;	// - 02
							Iif(!Empty(cHomolog),cHomolog,SRV->RV_COD)	,;	// - 03
							SRD->RD_HORAS								,;	// - 04
							SRD->RD_VALOR								,;	// - 05
							SRD->RD_FGTS								,;	// - 06
							SRD->RD_INSS								,;	// - 07
							SRD->RD_IR									,;	// - 08
							cIncorpSal									,;	// - 09
							SRD->RD_DATPGT								,;	// - 10
							nPerc										,;	// - 11
							nVlSalLiq									;	// - 12 - Liquido a Receber
							})
		EndIf
		
		dbSelectArea("SRD")
		SRD->( dbSkip() )
	EndDo
	
	//# Tratamento de verbas de PROVENTO da Rescisao
	dbSelectArea("SRR")	//-RR_FILIAL+RR_MAT+RR_TIPO3+DTOS(RR_DATA)+RR_PD+RR_CC
	dbSeek((cAlias)->RA_FILIAL+(cAlias)->RA_MAT+"R"+DTOS(SRG->RG_DATADEM),.F.)
	
/*	If !Found()
		dbSelectArea(cAlias)
		(cAlias)->( dbSkip() )
		Loop
	EndIf  */
	
	nPosSRR := 0
	cHomolog:= ""
	cCodFol	:= ""
	
	While SRR->( !Eof() )

		If	SRR->RR_FILIAL # (cAlias)->RA_FILIAL .Or. SRR->RR_MAT # (cAlias)->RA_MAT .Or. ;
			SRR->RR_TIPO3 # 'R' .Or. SRR->RR_DATA # SRG->RG_DATADEM
			Exit
		EndIf

		dbSelectArea("SRV")	//-RV_FILIAL+RV_COD
		dbSeek(xFilial("SRV",(cAlias)->RA_FILIAL)+SRR->RR_PD,.F.)

		cHomolog   := SRV->RV_HOMOLOG
		cCodFol	   := SRV->RV_CODFOL
		nPerc	   := SRV->RV_PERC

		If RV_TIPOCOD # '1'
			dbSelectArea("SRR")
			SRR->( dbSkip() )
			Loop
		EndIf

		If cCodFol $ "0034/0035/0048/0064/0067/0066/0070/0071/0072/0077/0086/0087/0111/0112/0113/0114/0115/0121/0122/0125/0126/0129/0166/0224/0226/0230/0231/0248/0249/0250/0251/0252/0253/0328/0430/0925/0926" .and.;
		   EMPTY(cHomolog)
			dbSelectArea("SRR")
			SRR->( dbSkip() )
			Loop
		EndIf

		//Altera o percentual da verba do adicional por Tempo de Servico conforme o
		//Parametro 20 definido do sindicato, caso ele exista e seja maior que zero
		If cCodFol $ "0001/0002/0003/0004/0005/" .And. !Empty(aPercATS)
			nSind := aScan( aPercATS, {|x| x[6] = SRA->RA_SINDICA} )
			Do Case
				Case cCodFol == "0001"
					nPerc := If( aPercATS[nSind,1] > 0, aPercATS[nSind,1], nPerc )
				Case cCodFol == "0002"
					nPerc := If( aPercATS[nSind,2] > 0, aPercATS[nSind,2], nPerc )
				Case cCodFol == "0003"
					nPerc := If( aPercATS[nSind,3] > 0, aPercATS[nSind,3], nPerc )
				Case cCodFol == "0004"
					nPerc := If( aPercATS[nSind,4] > 0, aPercATS[nSind,4], nPerc )
				Case cCodFol == "0005"
					nPerc := If( aPercATS[nSind,5] > 0, aPercATS[nSind,5], nPerc )	
			EndCase
		EndIf

		cMesAnoPag := SubStr(DTOS(SRR->RR_DATA),1,6)	//-29/11/2010-SubStr(DTOS(SRR->RR_DATA),5,2)+SubStr(DTOS(SRR->RR_DATA),1,4)

		lSomaPerc:= .T.
		If Empty(cHomolog)
			nPosSRR := aScan( aFinanc, {|x| x[02]==cMesAnoPag .And. x[03]==SRV->RV_COD} )
		Else
			nPosSRR := aScan( aFinanc, {|x| x[02]==cMesAnoPag .And. x[03]==cHomolog} )  
			lSomaPerc:= ( cHomolog <> '004' )
		EndIf

		//O saldo de salario e gerado para Horista e Mensalista, sendo sua configuracao padrao rubrica 001 (Salario Fixo)
		//Entao, o codigo sera alterado para 005 somente para horista ou diarista, para que a verba seja gerada em horas
		If (cAlias)->RA_CATFUNC $ "H/D" .And. cCodFol $ "0048" .And. cHomolog # '005'
			cHomolog := '005'				
		EndIf

		If nPosSRR > 0
			aFinanc[nPosSRR,04] += SRR->RR_HORAS
			aFinanc[nPosSRR,05] += SRR->RR_VALOR
			If nPerc > 0 .AND. lSomaPerc
				aFinanc[nPosSRR,11] += nPerc
			EndIf
			//Altera o codigo do Saldo de Salario do horista/diarista de 001 para 005
			If cCodFol $ "0048"
				aFinanc[nPosSRR,03]	:= cHomolog
			EndIf
		Else
			cIncorpSal := "000"
			
			If SRV->RV_INCORP == "S"
				If SRV->RV_REFFER == "S"
					cIncorpSal := "1"
				Else
					cIncorpSal := "0"
				EndIf
				If SRV->RV_REF13 == "S"
					cIncorpSal += "1"
				Else
					cIncorpSal += "0"
				EndIf
				cIncorpSal += "0"
			EndIf

			nVlSalLiq := If(!Empty( cVrbFixa ) .and. SRV->RV_COD $ cVrbFixa, SRR->RR_VALOR, 0.00 )

			// Tratamento para o Mes do Decimo Terceiro. Converte Mes "13" para 12, pois o validador do homolognet nao aceita 13
			If Substr( cMesAnoPag, 5, 2 ) > "12"
				cMesAnoPag := Substr( cMesAnoPag, 1, 4 ) + "12"
			EndIf

			aAdd(aFinanc, { Iif(!Empty(cHomolog),"1","2")				,;	// - 01
							cMesAnoPag									,;	// - 02
							Iif(!Empty(cHomolog),cHomolog,SRV->RV_COD)	,;	// - 03
							SRR->RR_HORAS								,;	// - 04
							SRR->RR_VALOR								,;	// - 05
							SRV->RV_FGTS								,;	// - 06
							SRV->RV_INSS								,;	// - 07
							SRV->RV_IR									,;	// - 08
							cIncorpSal									,;	// - 09
							CTOD("//")									,;	// - 10
							nPerc										,;	// - 11
							nVlSalLiq									;	// - 12 - Liquido a Receber
							})
		EndIf

		dbSelectArea("SRR")
		SRR->( dbSkip() )
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 5.	Manipulacao e Gravacao de Dados de Movimentacao          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SR8")	//-R8_FILIAL+R8_MAT+DTOS(R8_DATAINI)+R8_TIPO
	dbSeek((cAlias)->RA_FILIAL+(cAlias)->RA_MAT,.T.)
	
	/*If !Found()
		dbSelectArea(cAlias)
		(cAlias)->( dbSkip() )
		Loop
	EndIf */
	
	aMovto  := {}
	
	While SR8->( !Eof() )
		
		If	SR8->R8_MAT # (cAlias)->RA_MAT
			
			Exit
		EndIf
		
		If	DTOS(SR8->R8_DATAINI) < SubStr(cDtInicial,1,6) .Or. ;
			SR8->R8_TIPO == 'F'

			SR8->( dbSkip() )
			Loop
		EndIf
		
		//**********************
		cAuxCompet	:= Substr(DTOS(SR8->R8_DATAINI),1,6)
		aAfast 		:= {}
		cSitFunc	:= ""
		FMSR8Hom(cAuxCompet,@aAfast,@cSitFunc,SR8->R8_DATAINI,aCodFol)
		//**********************
		
		If Len(aAfast) > 0
			For nX := 1 to Len(aAfast)
				If !Empty(aAfast[nX,1]) .and. ;
					Empty(Ascan(aMovto,{|x| ( x[2] = aAfast[nX,2] ) .and. ( x[3] = aAfast[nX,1] ) } ))
					aAdd(aMovto, {	"1", aAfast[nX,2], aAfast[nX,1]	})
				EndIf
			Next nX
		EndIf
		
		dbSelectArea("SR8")
		SR8->( dbSkip() )
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 6.	Manipulacao e Gravacao de Dados de Descontos             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//# Tratamento de verbas de DESCONTO da Rescisao
	dbSelectArea("SRR")	//-RR_FILIAL+RR_MAT+RR_TIPO3+DTOS(RR_DATA)+RR_PD+RR_CC
	dbSeek((cAlias)->RA_FILIAL+(cAlias)->RA_MAT+"R"+DTOS(SRG->RG_DATADEM),.F.)
	
	/*If !Found()
		dbSelectArea(cAlias)
		(cAlias)->( dbSkip() )
		Loop
	EndIf */
	
	nPosSRR := 0
	aDescto := {}
	
	While SRR->( !Eof() )

		If	SRR->RR_FILIAL # (cAlias)->RA_FILIAL .Or. SRR->RR_MAT # (cAlias)->RA_MAT .Or. ;
			SRR->RR_TIPO3 # 'R' .Or. SRR->RR_DATA # SRG->RG_DATADEM
			Exit
		EndIf

		dbSelectArea("SRV")	//-RV_FILIAL+RV_COD
		dbSeek(xFilial("SRV",(cAlias)->RA_FILIAL)+SRR->RR_PD,.F.)

		If RV_TIPOCOD # '2'
			dbSelectArea("SRR")
			SRR->( dbSkip() )
			Loop
		EndIf

		cMesAnoPag := SubStr(DTOS(SRR->RR_DATA),1,6)	//-29/11/2010-SubStr(DTOS(SRR->RR_DATA),5,2)+SubStr(DTOS(SRR->RR_DATA),1,4)

		If Empty(SRV->RV_HOMOLOG)
			nPosSRR := aScan( aDescto, {|x| x[02]==cMesAnoPag .And. x[03]==SRV->RV_COD} )
		Else
			nPosSRR := aScan( aDescto, {|x| x[02]==cMesAnoPag .And. x[03]==SRV->RV_HOMOLOG} )
		EndIf

		If nPosSRR > 0
			aDescto[nPosSRR,04] += SRR->RR_HORAS
			aDescto[nPosSRR,05] += SRR->RR_VALOR
		Else
			cIncorpSal := "000"

			If SRV->RV_INCORP == "S"
				If SRV->RV_REFFER == "S"
					cIncorpSal := "1"
				Else
					cIncorpSal := "0"
				EndIf
				If SRB->RV_REF13 == "S"
					cIncorpSal += "1"
				Else
					cIncorpSal += "0"
				EndIf
				cIncorpSal += "0"
			EndIf

			// Tratamento para o Mes do Decimo Terceiro. Converte Mes "13" para 12, pois o validador do homolognet nao aceita 13
			If Substr( cMesAnoPag, 5, 2 ) > "12"
				cMesAnoPag := Substr( cMesAnoPag, 1, 4 ) + "12"
			EndIf

			aAdd(aDescto, { Iif(!Empty(SRV->RV_HOMOLOG),"1","2")						,;	// - 01
							cMesAnoPag													,;	// - 02
							Iif(!Empty(SRV->RV_HOMOLOG),SRV->RV_HOMOLOG,SRV->RV_COD)	,;	// - 03
							SRR->RR_HORAS												,;	// - 04
							SRR->RR_VALOR												,;	// - 05
							SRV->RV_FGTS												,;	// - 06
							SRV->RV_INSS												,;	// - 07
							SRV->RV_IR													,;	// - 08
							cIncorpSal													,;	// - 09
							CTOD("//")													;	// - 10
							})
		EndIf

		dbSelectArea("SRR")
		SRR->( dbSkip() )
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ (*) Faz a gravacao dos dados gerados em Arrays               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fGrvArrays(aDadosIni, aFerias, a13Sal, aFinanc, aMovto, aDescto, (cAlias)->RA_FILIAL)
	
	dbSelectArea(cAlias)
	(cAlias)->( dbSkip() )
EndDo

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FSubst        ³ Autor ³ Cristina Ogura   ³ Data ³ 17/09/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que substitui os caracteres especiais por espacos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FSubst()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM610                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGrvArrays(aDadosIni, aFerias, a13Sal, aFinanc, aMovto, aDescto, cFilPar)

Local nX := 0

DEFAULT aDadosIni	:= {}
DEFAULT aFerias		:= {}
DEFAULT a13Sal		:= {}
DEFAULT aFinanc		:= {}
DEFAULT aMovto		:= {}
DEFAULT aDescto		:= {}

Begin Transaction
	
	If Len(aDadosIni) > 0
		
		If Len(aFerias) > 0
			For nX := 1 to Len(aFerias)
				RecLock("RGW",.T.)
				
				//-Cadastra Dados Iniciais
				RGW->RGW_FILIAL	:= aDadosIni[01,02]
				RGW->RGW_CCUSTO := aDadosIni[01,04]
				RGW->RGW_MAT	:= aDadosIni[01,03]
				RGW->RGW_TPRESC	:= aDadosIni[01,07]	//-1=Normal;2=Complementar
				RGW->RGW_HOMOL	:= aDadosIni[01,08]
				RGW->RGW_JTCUMP	:= aDadosIni[01,09]
				RGW->RGW_COMPSA	:= aDadosIni[01,10]
				RGW->RGW_FM13	:= aDadosIni[01,11]	//-1=CLT;2=Convencionado
				RGW->RGW_PER13	:= aDadosIni[01,12]
				RGW->RGW_QTDE13	:= aDadosIni[01,13]
				RGW->RGW_MA13	:= aDadosIni[01,14]
				RGW->RGW_FMFER	:= aDadosIni[01,15]	//-1=CLT;2=Convencionado
				RGW->RGW_PERFER	:= aDadosIni[01,16]
				RGW->RGW_QTDFER	:= aDadosIni[01,17]
				RGW->RGW_MAFER	:= aDadosIni[01,18]
				RGW->RGW_FMAV	:= aDadosIni[01,19]	//-1=CLT;2=Convencionado
				RGW->RGW_QTDEAV	:= aDadosIni[01,20]
				RGW->RGW_MAAV	:= aDadosIni[01,21]
				RGW->RGW_DAVISO	:= aDadosIni[01,22]
				
				//-Cadastra Dados de Ferias
				RGW->RGW_TPREG	:= "1"	//-1=Ferias;2=13.Salario
				RGW->RGW_DTINI	:= aFerias[nX,02]
				RGW->RGW_DTFIM	:= aFerias[nX,03]
				
				RGW->RGW_QUIT	:= "1"	//-1=Sim;2=Nao
				If aFerias[nX,01] == "G02"
					
					RGW->RGW_QUIT	:= "2"
				
				ElseIf nX = Len(aFerias)
					//-RF_FILIAL+RF_MAT+DTOS(RF_DATABAS)+RF_PD
					If SRF->( dbSeek(xFilial("SRF",aDadosIni[01,02])+aDadosIni[01,03]+DTOS(aFerias[nX,02]),.F.) )
						RGW->RGW_QUIT	:= "2"
					EndIf
				EndIf
				RGW->RGW_ALT	:= "1"	//-1=Gerado;2=Informado;3=Alterado
				RGW->RGW_FALT	:= iif (aFerias[nX,07]>99, 99, aFerias[nX,07])
		  
						//??RGW->RGW_DTIFER	:= aFerias[nX,08]
				
				MsUnLock("RGW")
			Next nX
		EndIf
		
		If Len(a13Sal) > 0
			For nX := 1 to Len(a13Sal)
				RecLock("RGW",.T.)
				
				//-Cadastra Dados Iniciais
				RGW->RGW_FILIAL	:= aDadosIni[01,02]
				RGW->RGW_MAT	:= aDadosIni[01,03]
				RGW->RGW_CCUSTO := aDadosIni[01,04]
				RGW->RGW_TPRESC	:= aDadosIni[01,07]	//-1=Normal;2=Complementar
				RGW->RGW_HOMOL	:= aDadosIni[01,08]
				RGW->RGW_JTCUMP	:= aDadosIni[01,09]
				RGW->RGW_COMPSA	:= aDadosIni[01,10]
				RGW->RGW_FM13	:= aDadosIni[01,11]	//-1=CLT;2=Convencionado
				RGW->RGW_PER13	:= aDadosIni[01,12]
				RGW->RGW_QTDE13	:= aDadosIni[01,13]
				RGW->RGW_MA13	:= aDadosIni[01,14]
				RGW->RGW_FMFER	:= aDadosIni[01,15]	//-1=CLT;2=Convencionado
				RGW->RGW_PERFER	:= aDadosIni[01,16]
				RGW->RGW_QTDFER	:= aDadosIni[01,17]
				RGW->RGW_MAFER	:= aDadosIni[01,18]
				RGW->RGW_FMAV	:= aDadosIni[01,19]	//-1=CLT;2=Convencionado
				RGW->RGW_QTDEAV	:= aDadosIni[01,20]
				RGW->RGW_MAAV	:= aDadosIni[01,21]
				RGW->RGW_DAVISO	:= aDadosIni[01,22]
			
				//-Cadastra Dados de 13.Salario
				RGW->RGW_TPREG	:= "2"	//-1=Ferias;2=13.Salario
				RGW->RGW_DTINI	:= CTOD("01/12/"+a13Sal[nX,01])
				RGW->RGW_DTFIM	:= CTOD("//")
				RGW->RGW_QUIT	:= Iif(a13Sal[nX,02] > 0, "1", "2")
				RGW->RGW_ALT	:= "1"	//-1=Gerado;2=Informado;3=Alterado
				RGW->RGW_FALT	:= 0
				RGW->RGW_VALP13	:= a13Sal[nX,02]
				RGW->RGW_M01	:= a13Sal[nX,03]
				RGW->RGW_M02	:= a13Sal[nX,04]
				RGW->RGW_M03	:= a13Sal[nX,05]
				RGW->RGW_M04	:= a13Sal[nX,06]
				RGW->RGW_M05	:= a13Sal[nX,07]
				RGW->RGW_M06	:= a13Sal[nX,08]
				RGW->RGW_M07	:= a13Sal[nX,09]
				RGW->RGW_M08	:= a13Sal[nX,10]
				RGW->RGW_M09	:= a13Sal[nX,11]
				RGW->RGW_M10	:= a13Sal[nX,12]
				RGW->RGW_M11	:= a13Sal[nX,13]
				RGW->RGW_M12	:= a13Sal[nX,14]
				
				MsUnLock("RGW")
			Next nX
		EndIf
		
		If Len(aFinanc) > 0
		
			//-Zera variaveis
			cForSal	:= ""
			cTpSal	:= ""
			cFgts	:= ""
			cInss	:= ""
			cIrrf	:= ""
			dPgtoDt	:= CTOD("//")
			nLiqSalMAnt := 0
			
			//-Carrega a Tabela S020 (HomologNet-Cod.Rubricas)
	   		//-fRetTab( aTab_Fol, cCodTab, npoSind, npoExpre, dDataRef, cSindica, lTabFull, cFilPar)
	   		aTabS020 := {}
	   		fRetTab(@aTabS020,"S020",,,aDadosIni[01,08],,.T.,cFilPar)
			
			For nX := 1 to Len(aFinanc)
				RecLock("RGX",.T.)
				
				RGX->RGX_FILIAL	:= xFilial("RGX", aDadosIni[01,02])
				RGX->RGX_MAT	:= aDadosIni[01,03]
				RGX->RGX_TPRESC	:= aDadosIni[01,07]	//-1=Normal;2=Complementar
				RGX->RGX_HOMOL	:= aDadosIni[01,08]
				
				cForSal := Iif((aDadosIni[01,23]$"C*T*J" .And. aDadosIni[01,24]=0), "2", "3")
				cTpSal := " "
				If cForSal=="3" .And. aDadosIni[01,23]=="H"
					cTpSal := "1"
				ElseIf cForSal=="3" .And. aDadosIni[01,23]=="D"
					cTpSal := "3"
				Else
					cTpSal := "2"
				EndIf
				RGX->RGX_TPREG	:= aFinanc[nX,01]
				RGX->RGX_MESANO	:= aFinanc[nX,02]
				RGX->RGX_FORSAL	:= cForSal
				RGX->RGX_TPSAL	:= cTpSal
				RGX->RGX_CODRUB	:= aFinanc[nX,03]
				
				If aFinanc[nX,01] == "2"	//-SRV->RV_COD
					
					RGX->RGX_VALRUB	:= aFinanc[nX,05]
					
				Else						//-SRV->RV_HOMOLOG
					
			 		nPosMyTab := aScan( aTabS020, {|x| x[5] == aFinanc[nX,03] } )
			 		If nPosMyTab > 0
				 		If aTabS020[nPosMyTab,07] == "S"
							RGX->RGX_VALRUB	:= aFinanc[nX,05]
						EndIf
				 		If aTabS020[nPosMyTab,08] == "S"
							RGX->RGX_QTDHOR	:= aFinanc[nX,04]
						EndIf
				 		If aTabS020[nPosMyTab,09] == "S"   
				 			if RGX->RGX_CODRUB == "004" 
								RGX->RGX_PERC	:= aFinanc[nX,11] - 100
							else
								RGX->RGX_PERC	:= aFinanc[nX,11] 
							endif
						EndIf
				 		If aTabS020[nPosMyTab,10] == "S"
							RGX->RGX_VALBC	:= Round((aFinanc[nX,05] / (aFinanc[nX,11]/100)), MsDecimais(1))
						EndIf
					Else
						RGX->RGX_VALRUB	:= aFinanc[nX,05]
					EndIf
				EndIf
				
				RGX->RGX_PROD	:= ""
				RGX->RGX_QTDPRO	:= 0
				cFgts := Iif(Alltrim(aFinanc[nX,06]) == "S", "1", "0")
				cInss := Iif(Alltrim(aFinanc[nX,07]) == "S", "1", "0")
				cIrrf := Iif(Alltrim(aFinanc[nX,08]) == "S", "1", "0")
				RGX->RGX_TRIBUT	:= cFgts + cInss + cIrrf
				RGX->RGX_INTBC	:= aFinanc[nX,09]
				
				MsUnLock("RGX")
				
				If aFinanc[nX,10] > dPgtoDt
					dPgtoDt := aFinanc[nX,10]
				EndIf
				If aFinanc[nX,12] > 0.00
					nLiqSalMAnt := aFinanc[nX,12]
				EndIf
			Next nX
			
			//-Registro de fechamento do funcionario
			RecLock("RGX",.T.)
			
			RGX->RGX_FILIAL	:= xFilial("RGX", aDadosIni[01,02])
			RGX->RGX_MAT	:= aDadosIni[01,03]
			RGX->RGX_TPRESC	:= aDadosIni[01,07]	//-1=Normal;2=Complementar
			RGX->RGX_HOMOL	:= aDadosIni[01,08]
			
			RGX->RGX_TPREG	:= "3"
			RGX->RGX_MESANO	:= "999999"
			RGX->RGX_QTDDSR	:= 0

			// Somente enviar Salario Liquido se Data de Afastamento for entre o Primeiro e Sexto Dia do Mes
//			If dPgtoDt >= aDadosIni[01,08]	//-Dt.Pgto > Dt.Homolog
			If Day( dPgtoDt ) < 7
				RGX->RGX_SALLIQ	:= nLiqSalMAnt
			Else
				RGX->RGX_SALLIQ	:= 0
			EndIf
			
			MsUnLock("RGX")
		EndIf
		
		If Len(aMovto) > 0
		
			For nX := 1 to Len(aMovto)
				RecLock("RGZ",.T.)
				
				RGZ->RGZ_FILIAL	:= xFilial("RGZ", aDadosIni[01,02])
				RGZ->RGZ_MAT	:= aDadosIni[01,03]
				RGZ->RGZ_TPRESC	:= aDadosIni[01,07]	//-1=Normal;2=Complementar
				RGZ->RGZ_HOMOL	:= aDadosIni[01,08]
				if aMovto[nX,02] == "X"
			  		RGZ->RGZ_MOTIVO	:= "X2"
				Elseif	aMovto[nX,02] == "Z5"
			  		RGZ->RGZ_MOTIVO	:= "Z10"
				ELSE				
			  		RGZ->RGZ_MOTIVO	:= aMovto[nX,02]
			 	ENDIF                     
			 	
				RGZ->RGZ_DTMVTO	:= aMovto[nX,03]
				
				MsUnLock("RGZ")
				
			Next nX
		EndIf
		
		If Len(aDescto) > 0
			
			//-Zera variaveis
			cFgts	:= ""
			cInss	:= ""
			cIrrf	:= ""
			
			For nX := 1 to Len( aDescto )
				RecLock("RGY",.T.)
				
				RGY->RGY_FILIAL	:= xFilial("RGY", aDadosIni[01,02])
				RGY->RGY_MAT	:= aDadosIni[01,03]
				RGY->RGY_TPRESC	:= aDadosIni[01,07]	//-1=Normal;2=Complementar
				RGY->RGY_HOMOL	:= aDadosIni[01,08]
				
				RGY->RGY_TPREG	:= aDescto[nX,01]
//??				RGY->RGY_MESANO	:= aDescto[nX,02]
				RGY->RGY_CODIGO	:= aDescto[nX,03]
				RGY->RGY_VALHOR	:= aDescto[nX,05]
				cFgts := Iif(Alltrim(aDescto[nX,06]) == "S", "1", "0")
				cInss := Iif(Alltrim(aDescto[nX,07]) == "S", "1", "0")
				cIrrf := Iif(Alltrim(aDescto[nX,08]) == "S", "1", "0")
				RGY->RGY_TRIBUT	:= cFgts + cInss + cIrrf
//??				RGY->RGY_INTBC	:= aDescto[nX,09]
				
				MsUnLock("RGY")
				
			Next nX
		EndIf
		
	EndIf
		
End Transaction

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValidPergºAutor  ³ Ademar Fernandes   º Data ³ 13/10/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Usado na funcao principal                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ HomologNet                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg(cPerg)
Local _aArea	:= GetArea()
Local aRegs		:= {}
Local i, j		:= 0

cPerg			:= PADR(cPerg, 6)
SX1->(dbSetOrder(1))

// Grupo/Ordem/Pergunta/Perg.SPA/Perg.ENG/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/ Var01/Def01/Def1.SPA/Def1.ENG/Cnt01/ Var02/Def02/Def1.SPA/Def1.ENG/Cnt02/ Var03/Def03/Def1.SPA/Def1.ENG/Cnt03/ Var04/Def04/Def1.SPA/Def1.ENG/Cnt04/ Var05/Def05/Def1.SPA/Def1.ENG/Cnt05/ F3/PYME/GRPSXG/HELP/PICTURE/IDFIL
cHelp := ".RHFILDE."
aAdd(aRegs, {cPerg, "01", "Filial De                ", "Filial De                ", ".", "mv_ch1", "C", FWGETTAMFILIAL, 0, 0, "G", ""				, "mv_par01", "", "", "", "01"			, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "XM0"	, "S", "033", cHelp, "", ""})
cHelp := ".RHFILAT."
aAdd(aRegs, {cPerg, "02", "Filial Ate               ", "Filial Ate               ", ".", "mv_ch2", "C", FWGETTAMFILIAL, 0, 0, "G", "NaoVazio()"		, "mv_par02", "", "", "", "01"			, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "XM0"	, "S", "033", cHelp, "", ""})
cHelp := ".RHCCDE."
aAdd(aRegs, {cPerg, "03", "Centro de Custo De       ", "Centro de Custo De       ", ".", "mv_ch3", "C", 09, 0, 0, "G", ""				, "mv_par03", "", "", "", "0"			, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "CTT"	, "S", "004", cHelp, "", ""})
cHelp := ".RHCCAT."
aAdd(aRegs, {cPerg, "04", "Centro de Custo Ate      ", "Centro de Custo Ate      ", ".", "mv_ch4", "C", 09, 0, 0, "G", "NaoVazio()"		, "mv_par04", "", "", "", "Z"			, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "CTT"	, "S", "004", cHelp, "", ""})
cHelp := ".RHMATD."
aAdd(aRegs, {cPerg, "05", "Matricula De             ", "Matricula De             ", ".", "mv_ch5", "C", 06, 0, 0, "G", ""				, "mv_par05", "", "", "", "0"			, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SRA"	, "S", ""	, cHelp, "", ""})
cHelp := ".RHMATA."
aAdd(aRegs, {cPerg, "06", "Matricula Ate            ", "Matricula Ate            ", ".", "mv_ch6", "C", 06, 0, 0, "G", "NaoVazio()"		, "mv_par06", "", "", "", "Z"			, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SRA"	, "S", ""	, cHelp, "", ""})
cHelp := ""
aAdd(aRegs, {cPerg, "07", "Data Demissao De         ", "Data Demissao De         ", ".", "mv_ch7", "D", 08, 0, 0, "G", ""				, "mv_par07", "", "", "", "20010101"	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""	, "S", ""	, cHelp, "", ""})
cHelp := ""
aAdd(aRegs, {cPerg, "08", "Data Demissao Ate        ", "Data Demissao Ate        ", ".", "mv_ch8", "D", 08, 0, 0, "G", "NaoVazio()"		, "mv_par08", "", "", "", "20121231"	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""	, "S", ""	, cHelp, "", ""})
cHelp := ""
aAdd(aRegs, {cPerg, "09", "Data Homologacao De      ", "Data Homologacao De      ", ".", "mv_ch9", "D", 08, 0, 0, "G", ""				, "mv_par09", "", "", "", "20010101"	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""	, "S", ""	, cHelp, "", ""})
cHelp := ""
aAdd(aRegs, {cPerg, "10", "Data Homologacao Ate     ", "Data Homologacao Ate     ", ".", "mv_chA", "D", 08, 0, 0, "G", "NaoVazio()"		, "mv_par10", "", "", "", "20121231"	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""	, "S", ""	, cHelp, "", ""})
cHelp := ".RHCATEG."
aAdd(aRegs, {cPerg, "11", "Categorias               ", "Categorias               ", ".", "mv_chB", "C", 15, 0, 0, "G", "fCategoria()"	, "mv_par11", "", "", "", "ACDEGHIJMPST", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""	, "S", ""	, cHelp, "", ""})

For i := 1 to Len(aRegs)
	If	!SX1->(dbSeek(cPerg + aRegs[i, 2]))
		RecLock("SX1", .t.)
		For j := 1 to FCount()
			FieldPut(j, aRegs[i, j])
		Next
		MsUnlock("SX1")
	endif
Next

RestArea (_aArea)
Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FMSR8Hom  ³ Autor ³ Mauro            ³ Data ³ 25/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica no SR8 existe o funcionario                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FMSr8Hom(AnoMes,aAfast)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM610                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Function fMSr8Hom(cCompet,aAfast,cSitFunc,dAuxPar01)
Local lRet		:= .F.
Local dDtUltAc 	:= CTOD("")
Local dDtUltAd 	:= CTOD("")
Local nDiasSR8 	:= 0                        
Local lAtu		:= .T.
Local aGetArea	:= GetArea()
Local aAreaSRG:= SRG->(getarea())
Local cAMesProx := 	MesAno(dAuxPar01+((f_UltDia(dAuxPar01)-Day(dAuxPar01))+1))
Local cCodR		:= ""
Local aAfas_OP	:= {}
Local lContAfas := .F.           
Local cContAfa	:= ""
Local nPosAfas	:= 0                        
Local cTipo1	:= ""
Local lExistPE	:= ExistBlock("GP610AFAS")	//-- Ponto de Entrada para validar o tipo de afastamento.
Local lGp610Afas:= .T.
Local cFgtsMAnt := aCodFol[117,1] // Codigo de fgts Mes anterior
Local aTransf	:= {}
Local nX		:= 0

cSitFunc := If (cSitFunc == Nil , SRA->RA_SITFOLH,cSitFunc)

// Array aAfast
// 1 - Data da movimentacao
// 2 - Tipo de Ocorrencia para a SEFIP
// 3 - "A"=Afastamento "R"=Retorno
// 4 - Dias do afastamento
// 5 - Flag se F=colocar zeros nos dias do Tipo 32

dbSelectArea("SR8")
dbSetOrder(1)
If dbSeek(SRA->RA_FILIAL+SRA->RA_MAT)
	While !Eof() .And. SR8->R8_FILIAL+SR8->R8_MAT==SRA->RA_FILIAL+SRA->RA_MAT

		//-- Executa o ponto de entrada
		If lExistPE
			lGp610Afas:= ExecBlock('GP610AFAS',.F.,.F.)
		Endif
		IF !(SR8->R8_TIPO $ "F*8") .And. lGp610Afas // Ferias e Licenca Remunerada

			cTipo1 	:= SR8->R8_TIPO
			lAtu	:= .T.

			If (SR8->(FieldPos("R8_SEQ")) # 0).and. (SR8->(FieldPos("R8_CONTAFA")) # 0) .and. (SR8->R8_TIPO $"OP")
				Aadd(aAfas_OP,{SR8->R8_SEQ,SR8->R8_TIPO,SR8->R8_DATAINI,SR8->R8_DATAFIM,SR8->R8_CONTAFA })
			EndIf	

			If cCompet == MesAno(SR8->R8_DATAINI) .Or.;
				(MesAno(SR8->R8_DATAINI) <= cCompet .And.  Empty(SR8->R8_DATAFIM)) .Or.;
	         	(MesAno(SR8->R8_DATAINI) <= cCompet .And.  MesAno(SR8->R8_DATAFIM) >= cCompet)

				// Desconsiderar para Tipo O e P quando os dias forem <= 15
				
				If (SR8->(FieldPos("R8_SEQ")) == 0).and. (SR8->(FieldPos("R8_CONTAFA"))== 0)
					If SR8->R8_TIPO $ "P*O" .And.;
						!Empty(SR8->R8_DATAFIM) .And.;
						(Day(SR8->R8_DATAFIM) - Day(SR8->R8_DATAINI) <= 15)
						lAtu := .F.
					EndIf	
				EndIf 
				

				//--Grava Saida
				lContAfas := .F.
				If (SR8->(FieldPos("R8_SEQ")) # 0).and. (SR8->(FieldPos("R8_CONTAFA")) # 0) .and. (SR8->R8_TIPO $"OP")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se o afastamento e continuacao de outro afastamento.        ³
					//³Se for, verifica se o inicio deste e inferior a 60 dias do termino do ³
					//³anterior.                                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty(SR8->R8_CONTAFA)
						cContAfa	:= SR8->R8_CONTAFA
				
						nPosAfas 	:= Ascan( aAfas_OP,{|x|x[1] == cContAfa})
						If nPosAfas > 0
							If aAfas_OP[nPosAfas,1] # SR8->R8_SEQ 
								If aAfas_OP[nPosAfas,2] == SR8->R8_TIPO 
						 			If ( SR8->R8_DATAINI- aAfas_OP[nPosAfas,4] ) <= 60
            	           				lContAfas := .T.
									EndIf	
								EndIf	
							EndIf
						Endif
					EndIf	
                Else
					If SR8->R8_TIPO = "P" .And. (SR8->R8_DATAINI - dDtUltAd)+1 <= 60
						lContAfas := .T.
					ElseIf SR8->R8_TIPO = "O" .And. (SR8->R8_DATAINI - dDtUltAc)+1 <= 60
						lContAfas := .T.
					EndIf
                EndIf
                
				If SR8->R8_TIPO == "O" .And. lContAfas 
					cTipo1 := "O2"
				ElseIf SR8->R8_TIPO == "O" .And.(!empty(SR8->R8_DATAFIM) .and.(SR8->R8_DATAFIM - SR8->R8_DATAINI)+1 <= 15 )
					cTipo1 := "O3"  
				Elseif SR8->R8_TIPO == "O"
				   	cTipo1 := "O1"
				Endif
				
				If SR8->R8_TIPO == "P" .And. lContAfas 
					cTipo1 := "P2"
				ElseIf SR8->R8_TIPO == "P" .And.(!empty(SR8->R8_DATAFIM) .and.(SR8->R8_DATAFIM - SR8->R8_DATAINI)+1 <= 15 )
					cTipo1 := "P3"  
				Elseif SR8->R8_TIPO == "P"
				   	cTipo1 := "P1"
				Endif
				// Maternidade
				If SR8->R8_TIPO == "Q"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Execblock para ajustar o codigo de afastamento   ³
					//³para auxilio maternidade.                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cTipo1 := "Q1"
					If ExistBlock("GPM610Q")
						cTipo1 := Execblock("GPM610Q",.F.,.F.)
						cTipo1 := If( empty(cTipo1), "Q1",cTipo1 )
					Endif
				Endif            
				// Maternidade por adocao
   				If SR8->R8_TIPO == "B"
				   	cTipo1 := "Q4"
   				ElseIf SR8->R8_TIPO == "6"
				   	cTipo1 := "Q5"
   				ElseIf SR8->R8_TIPO == "7"
				   	cTipo1 := "Q6"
				Endif
				
				// Aposentadoria
				If SR8->R8_TIPO == "U"
					If SRA->RA_RESCRAI == "71"
						cTipo1 := "Y"		// Com vinculo empregaticio
					Else
						cTipo1 := "U1"
					EndIf
				EndIf
				
				If SR8->R8_TIPO == "V"
					cTipo1 := "Y"		// Com vinculo empregaticio
				EndIf                 
				If SR8->R8_TIPO == "1"
					cTipo1 := "U3"		// Aposentadoria por Invalidez
				EndIf                 
				// Calcula os dias quando existir retorno de afastamento
				nDiasSR8 :=0
				If MesAno(SR8->R8_DATAFIM) == cCompet
					If Month(SR8->R8_DATAINI) == Month(SR8->R8_DATAFIM)
						// Desconsidera os 15 dias
						If SR8->R8_TIPO $ "P*O"
							nDiasSR8 := SR8->R8_DATAFIM - (SR8->R8_DATAINI + 14)
						Else
							nDiasSR8 := SR8->R8_DATAFIM - SR8->R8_DATAINI
						EndIf
					Else
						nDiasSR8 := Day(SR8->R8_DATAFIM)
					EndIf
					If nDiasSR8 < 0
						nDiasSR8 := 0
					EndIf
				EndIf

                // Se for Continuacao do Afastamento Maternidade deve
                // utilizar Codigo referente a Empresa Cidadah
				If (SR8->R8_TIPO == "Q") .and. (SR8->(FieldPos("R8_SEQ")) # 0) .and. ;
				   (SR8->(FieldPos("R8_CONTAFA")) # 0) .and. (SR8->R8_CONTINU=="1") .and. !Empty(SR8->R8_CONTAFA)
					cTipo1 := "Q7"
				EndIF

				Aadd(aAfast,{SR8->R8_DATAINI,cTipo1,"A",nDiasSR8,lAtu,.F.})

				// Gerar registro qdo for prorrogacao da maternidade.
				// Alterado para tratar Data Final do Afastamento ACIMA da data de competencia
				If SR8->R8_TIPO == "Q" .And. MesAno(SR8->R8_DATAFIM) >= cCompet
					If SR8->R8_DATAFIM - SR8->R8_DATAINI > 120
						Aadd(aAfast,{SR8->R8_DATAINI+121,"Q2","A",0,lAtu,.F.})
					EndIf
				EndIf

				//If MesAno(SR8->R8_DATAFIM) == cCompet
				if !Empty(SR8->R8_DATAFIM)
					If SR8->R8_TIPO == "R"
						cTipo1 := "Z4"
					ElseIf SR8->R8_TIPO == "O"
						cTipo1 	:= If (cTipo1 == "O2","Z3",If(cTipo1=="O3","Z6","Z2"))
						dDtultAc := SR8->R8_DATAFIM                  
					ElseIf SR8->R8_TIPO == "P"
						cTipo1 	:= If (cTipo1 == "P2","Z8",If(cTipo1=="P3","Z18","Z7"))
						dDtUltAd := SR8->R8_DATAFIM
					ElseIf SR8->R8_TIPO$ "1*Z*U*V*W*X*Y"
						cTipo1 := "Z5"                      
					ElseIf SR8->R8_TIPO == "Q"
                		// Se for Continuacao do Afastamento Maternidade
						IF (SR8->R8_TIPO == "Q") .and. (SR8->(FieldPos("R8_SEQ")) # 0) .and. ;
						   (SR8->(FieldPos("R8_CONTAFA")) # 0) .and. (SR8->R8_CONTINU=="1") .and. ;
						   ! Empty(SR8->R8_CONTAFA)
							cTipo1 := "Z20"
						Elseif cTipo1 == "Q1"
							cTipo1 := "Z1"
						elseif cTipo1 == "Q2" 
							cTipo1 := "Z14"
						elseif cTipo1 == "Q3" 
							cTipo1 := "Z13"
						elseif cTipo1 == "Q4" 
							cTipo1 := "Z15"
						elseif cTipo1 == "Q5" 
							cTipo1 := "Z16"
						elseif cTipo1 == "Q6" 
							cTipo1 := "Z17"	  
						endif						
					ElseIf SR8->R8_TIPO $"B*6*7"
						cTipo1 := "Z1"
					Endif
					Aadd(aAfast,{SR8->R8_DATAFIM,cTipo1,"R",0,lAtu,.F.})
				Endif
			Elseif SR8->R8_TIPO == "O"
				dDtultAc := SR8->R8_DATAFIM
			ElseIf SR8->R8_TIPO == "P"
				dDtUltAd := SR8->R8_DATAFIM
			Endif
		Endif

		dbSelectArea("SR8")
		dbSkip()
	EndDo
Endif

If cSitFunc == 'D' 
	cTipo1 := fCodMov( SRA->RA_AFASFGT,SRA->RA_DEMISSA,cCompet )

	Aadd(aAfast,{SRA->RA_DEMISSA,cTipo1,"D",0,lAtu,.F.})
Else	
	If SRG->(dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+cAMesProx))
		If SRR->(dbseek(SRA->RA_FILIAL+SRA->RA_MAT+"R"+DTOS(SRG->RG_DTGERAR)+cFgtsMAnt))
	
			fPHist82(SRA->RA_FILIAL ,"32",SRG->RG_TIPORES+"  ",48,1,@cCodR)				
			
			cTipo1 := fCodMov( cCodR,SRG->RG_DATADEM,cCompet )
					
			Aadd(aAfast,{SRG->RG_DATADEM,cTipo1,"D",0,lAtu,.T.})
			cSitFunc :=	"D"		
		Endif
	Endif	
Endif

fTransf( aTransf , cCompet)

If len(aTRansf) > 0
	For nX := 1 to len(aTransf)
		If (aTransf[nx,04]+aTransf[nx,10] == cEmpAnt+SRA->RA_FILIAL) .and. (aTransf[nx,01]+aTransf[nx,08]#aTransf[nx,04]+aTransf[nx,10])
			Aadd(aAfast,{aTransf[nx,7],"N3","A",0,lAtu,.T.})	
		EndIf	
	Next	
EndIf
RestArea(aAreaSRG )
RestArea(aGetArea)

Return lRet


//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ FMFaltas      ³ Autor ³ Marcia           ³ Data ³ 16/12/10 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Verifica no SR8 existe o funcionario                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ FMFaltas                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ GPEM610                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fMFaltas(cAlias)

	dbSelectArea("SRR")	//-RR_FILIAL+RR_MAT+RR_TIPO3+DTOS(RR_DATA)+RR_PD+RR_CC
   	dbSeek((cAlias)->RA_FILIAL+(cAlias)->RA_MAT+"R"+DTOS(SRG->RG_DATADEM),.F.)
	SRR->( dbSeek( (cAlias)->( RA_FILIAL + RA_MAT ) + "R"+ Dtos(SRG->RG_DTGERAR) ) )
	
	While SRR->( !Eof() )
	
		If	SRR->RR_FILIAL == SRG->RG_FILIAL .And.	SRR->RR_MAT == SRG->RG_MAT .And. ;
			SRR->RR_TIPO3 == 'R' .And.	SRR->RR_DATA == SRG->RG_DATADEM
			If SRR->RR_PD == aCodFol[ 054, 1 ] .Or. SRR->RR_PD == aCodFol[ 203,1] .Or. SRR->RR_PD == aCodFol[242,1]
				if PosSrv(SRR->RR_PD,SRR->RR_FILIAL,"RV_TIPO") $ "D"				
					nFaltaP += INT(SRR->RR_HORAS)
				ENDIF
			Endif	
		Endif
		dbSelectArea("SRR")
		SRR->( dbSkip() )
	EndDo                
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldVerRub ³ Autor ³ Luis Ricardo Cinalli ³ Data ³ 31/05/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Relacionamento entre as Rubricas Externas e as Verbas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldVerRub													³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ True ou False												³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function VldVerRub( )
Local aArea	:= GetArea()
Local lRet	:= .F.
       
DbSelectArea( "SRV" )
DbSetOrder( 1 )
If DbSeek( xFilial( "SRV" ) + M->VERBA )
	If ! Empty( SRV->RV_HOMOLOG )
		Aviso( STR0007, STR0008, { "Ok" } )
	Else
		lRet := .T.
	EndIf
Else
	Aviso( STR0007, STR0009, { "Ok" } )
EndIf

RestArea( aArea )
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGpm600VCod ³ Autor ³ M. Silveira        ³ Data ³ 11/07/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o Codigo informado na tabela S027                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ True ou False												³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fGpm600VCod()

Local aArea	:= GetArea()
Local lRet	:= .T.

If ( Type("M->CODIGO") # "U" )

	If Val(M->CODIGO) < 100
		lRet	:= .F.
		Aviso( STR0007, STR0014, { "Ok" } ) //"O Codigo deve ter o valor igual ou maior que 100."
	EndIf

EndIf

RestArea( aArea )

Return( lRet )
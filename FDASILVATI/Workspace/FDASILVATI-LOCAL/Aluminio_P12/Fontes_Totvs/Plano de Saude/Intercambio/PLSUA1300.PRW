#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSUA1300 ºAutor  ³ Microsiga           º Data ³  06/05/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao do PTU A1300 - Cadastro Nacional de Usuarios     º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/		  
Function PLSUA1300
Local cPerg := "PLSU1300"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Atualiza SX1													 			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSX1(cPerg)    
 
If Pergunte(cPerg,.T.)
	cCodLay   := mv_par01
	cUniOri   := mv_par02
	cUniDes   := mv_par03
	nTpMov    := mv_par04
	dDataIni  := mv_par05
	dDataFim  := mv_par06
	cDirNov   := mv_par07  
	cAno      := mv_par08
	cMes      := mv_par09
	cEmpDe    := mv_par10
	cEmpAte   := mv_par11
	cContDe   := mv_par12
	cContAte  := mv_par13
	cSubConDe := mv_par14
	cSubConAte:= mv_par15

	if cCodLay == 'A1300'
		Processa({||GeraA1300()},"Geração do arquivo do PTU A1300","Processando...",.T.)
	else
		//Vigencia inicio 30/12/2015
		Processa({||GA1300A()},"Geração do arquivo do PTU A1300","Processando...",.T.)
	endIf	
EndIf

Return       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GeraA1300 ³ Autor ³ Microsiga             ³ Data ³ 06/05/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera arquivo A1300                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GeraA1300()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function GeraA1300()  

Local cArqNom    := ""
Local cCodEmpInt := Alltrim(GetNewPar("MV_PLSGEIN",""))  
Local cCodPEA    := Alltrim(GetNewPar("MV_PLSCPEA",""))    
Local cDescEmp   := Alltrim(GetNewPar("MV_PTDS130",""))    
Local cNomArq    := ""  
Local aAreaR03   := {}
Local aAreaBA1   := {}
Local aStru303   := {}  
Local aStru305   := {} 
Local aStru306   := {}
Local aStru307   := {}
Local aStru308   := {}
Local aStru309   := {}
Local aStru310   := {}
Local aVetAbrang := {}       
Local aVetCarenc := {}
Local aRetCarenc := {}
Local cR303      := ""            
Local cR305      := ""       
Local cR306      := ""  
Local cR307      := ""  
Local cR308      := ""  
Local cR309      := ""   
Local cR310      := ""
Local cChvProduto:= ""           
Local cChaBA1    := ""            
Local lExistB9B  := PLSALIASEXI("B9B")
Local lExistB9C  := PLSALIASEXI("B9C")
Local nCont      := 0
Local lUsuRepass := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 303	     			                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cNM_BENEF  := ""
Local cDT_NASC   := ""
Local cTP_SEXO   := ""
Local cCD_CPF    := ""
Local cCD_IDENT  := ""
Local cORGAO_EMI := ""
Local cCD_PAIS   := ""
Local cCD_CNS    := ""
Local cNM_MAE    := ""
Local cCD_ECIVIL := ""
Local cPIS_PASEP := ""
Local cCD_MUNIC  := ""     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 305	     			                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cIND_RESID     := ""
Local cTP_END        := ""
Local cDS_LOGRAD     := ""
Local cNR_LOGRAD     := ""
Local cCOMPL_LOGRAD  := ""
Local cDS_BAIRRO	 := ""
Local cDS_CIDADE     := ""
Local cNR_CEP	     := ""
Local cCD_UF         := ""
Local cNR_DDD	     := ""
Local cNR_RAMAL	     := ""
Local cEND_EMAIL     := ""
Local cNR_FONE	     := ""
Local cTP_LOGRADOURO := ""        
Local cCepUsr        := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 306	     			                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCD_UNI      := ""
Local cID_BENEF    := ""
Local cIDBENEFTIT  := ""
Local cCD_DEPE     := ""
Local cDT_INCL_UNI := ""
Local cDT_EXCL_UNI := ""
Local cID_SIB      := ""
Local cNR_PLA_PORT := ""
Local cID_REMIDO   := ""	     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 307	     			                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCD_UNI_OR   := ""
Local cCD_UNI_DE   := ""
Local cDT_INI_RE   := ""
Local cDT_FIM_RE   := ""
Local cTP_REPASS   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis registro 308	     			                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cNM_CONTR    := ""
Local cDT_INIVIG   := ""
Local cDT_FIMVIG   := ""
Local cDS_PLANO    := ""
Local cTP_ABRANG   := ""
Local cTP_NATURE   := ""
Local cTP_ACOMOD   := ""
Local cID_REG_PL   := ""
Local cREG_PLANO   := ""
Local cSEG_PLANO   := ""
Local cCD_REDE     := ""
Local cNM_REDE     := ""
Local cVIA_CARTAO  := ""
Local cDT_VAL_CAR  := ""
Local cCD_LCAT     := ""
Local cID_CPT      := ""
Local cDT_FIM_CPT  := ""
Local cTP_CONTRAT  := ""
Local cMOTIVO_EXC  := ""	
Local cNM_ADM_BEN  := ""
Local cCmpPTU      := GetNewPar("MV_PTC1300","BA1_DATNAS;BA1_SEXO;BA1_CPFUSR;BA1_NOMUSR;BA1_MAE;BA1_TIPUSU;BA1_ENDERE;BA1_CEPUSR;BA1_MUNICI;BA1_ESTADO")
Local nCmpPTU 	   := 0
Local cCmpIn  	   := "('')"
Local lExisPETag   := .F.    
Local lRemido      := BA1->(FieldPos("BA1_REMIDO")) > 0  
Local lUsaRemd	  := GetNewPar("MV_PLUSARD",.F.) 

Private nPF_CO_LOC := 0
Private	nPF_PP_LOC := 0
Private	nPJ_CO_LOC := 0
Private nPJ_PP_LOC := 0
Private nPF_REP_CO := 0
Private nPF_REP_PP := 0
Private nPJ_REP_CO := 0
Private nPJ_REP_PP := 0
Private	nPF_REC_CO := 0
Private	nPF_REC_PP := 0
Private	nPJ_REC_CO := 0
Private	nPJ_REC_PP := 0
	
Private nReg303 := 0
Private nReg304 := 0
Private nReg305 := 0
Private nReg306 := 0
Private nReg307 := 0
Private nReg308 := 0
Private nReg309 := 0
Private nReg310 := 0   

Private lPEContag := .F.    

If ExistBlock( "PL1300TAG" )
	lExisPETag := .T.
EndIf 

If ExistBlock( "PL1300CONT" )
	lPEContag := .T.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura o layout³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSelectArea("DE9")
DBSetOrder(1)
If !MsSeek(xFilial("DE9")+cCodLay)
	MsgStop("Layout "+cCodLay+" não encontrado.")
	Return
EndIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se execucao do compatibilizador da rotina                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BI3->(FieldPos("BI3_RRFDES")) == 0 
	MsgInfo("Para utilizar esta rotina, é necessário a aplicação dos compatibilizadores UPDPLSF8.")
	Return
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe o parametro que controla a numeracao de arquivo       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//SX6->(DbSetOrder(1))
//If !SX6->(DbSeek(xFilial("SX6")+"MV_PT1300C")) .And. !SX6->(DbSeek(Space(len(SX6->X6_FIL))+"MV_PT1300C"))   
//	MsgInfo("É necessário a criação do parâmetro MV_PT1300C para utilizar esta rotina.")		
//	Return	
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o mes/ano da contagem foram informados                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cAno).Or. Empty(cMes)
	MsgInfo("O Mês e(ou) Ano para Contagem de Beneficiários não foram preenchidos.")		
	Return	
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 303				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru303,{"Chave","C",016,0})
aadd(aStru303,{"R303" ,"C",182,0})   

cNomArq	 := CriaTrab( aStru303, .T. )
DbUseArea(.T.,,cNomArq,"R03",.T.)
R03->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R03")
R03->(DbSetorder(1))  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 305				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru305,{"Chave","C",016,0})
aadd(aStru305,{"R305" ,"C",223,0})

cNomArq	 := CriaTrab( aStru305, .T. )
DbUseArea(.T.,,cNomArq,"R05",.T.)
R05->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R05")
R05->(DbSetorder(1))    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 306				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru306,{"Chave","C",029,0})//11
aadd(aStru306,{"R306" ,"C",081,0})

cNomArq	 := CriaTrab( aStru306, .T. )
DbUseArea(.T.,,cNomArq,"R06",.T.)
R06->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R06")
R06->(DbSetorder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 307				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru307,{"Chave","C",029,0})
aadd(aStru307,{"R307" ,"C",036,0})

cNomArq	 := CriaTrab( aStru307, .T. )
DbUseArea(.T.,,cNomArq,"R07",.T.)
R07->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R07")
R07->(DbSetorder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 308				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru308,{"Chave","C",029,0})
aadd(aStru308,{"R308" ,"C",204,0})

cNomArq	 := CriaTrab( aStru308, .T. )
DbUseArea(.T.,,cNomArq,"R08",.T.)
R08->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R08")
R08->(DbSetorder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 309				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru309,{"Chave","C",029,0})
aadd(aStru309,{"R309" ,"C",020,0})

cNomArq	 := CriaTrab( aStru309, .T. )
DbUseArea(.T.,,cNomArq,"R09",.T.)
R09->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R09")
R09->(DbSetorder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 310				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru310,{"Chave","C",029,0})
aadd(aStru310,{"R310" ,"C",022,0})

cNomArq	 := CriaTrab( aStru310, .T. )
DbUseArea(.T.,,cNomArq,"R10",.T.)
R10->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R10")
R10->(DbSetorder(1))   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                      
//³ Setando os indices que serao utilizados										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbGoTop()) 
BTS->(DbSetOrder(1))//BTS_FILIAL + BTS_MATVID
BRP->(DbSetOrder(1))//BRP_FILIAL + BRP_CODIGO
BG9->(DbSetOrder(1))//BG9_FILIAL + BG9_CODINT + BG9_CODIGO + BG9_TIPO
BI3->(DbSetOrder(1))//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO   
BI4->(DbSetOrder(1))//BI4_FILIAL + BI4_CODACO
BI6->(DbSetOrder(1))//BI6_FILIAL + BI6_CODSEG
BA3->(DbSetOrder(1))//BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
BIL->(DbSetOrder(1))//BIL_FILIAL + BIL_CODIGO + BIL_VERSAO + DTOS(BIL_DATINI)
BF7->(DbSetOrder(1))//BF7_FILIAL + BF7_CODORI      
BG3->(DbSetOrder(1))//BG3_FILIAL + BG3_CODBLO
BG1->(DbSetOrder(1))//BG1_FILIAL + BG1_CODBLO + BG1_TIPBLO
BC9->(DbSetOrder(1))//BC9_FILIAL + BC9_CEP
B18->(DbSetOrder(1))//B18_FILIAL + B18_CODIGO
If lExistB9B .And. lExistB9C
	B9B->(DbSetOrder(1))//B9B_FILIAL+B9B_CODORI+B9B_CODMUN
	B9C->(DbSetOrder(1))//B9C_FILIAL+B9C_CODORI+B9C_ESTADO
EndIf    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega os registros que teve Alteração Cadastro								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If nTpMov == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Vou verificar todos os campos que tiveram alteracao						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCmpIn := "('"
	For nCmpPTU := 1 To Len(cCmpPTU)	
		If SubStr(cCmpPTU,nCmpPTU,1) == ";"
			cCmpIn += "','"
		Else
			cCmpIn += SubStr(cCmpPTU,nCmpPTU,1)
		EndIf
	Next
	cCmpIn += "')"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar Todos BA1	    													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT BA1.R_E_C_N_O_ RECBA1 "
cSQL += "FROM "+RetSQLName("BA1")+" BA1 WHERE "
cSQL += "BA1_FILIAL = '"+ xFilial('BA1') +"' AND "
cSQL += "BA1_CODINT = '"+ PlsIntPad() +"' AND "
If !Empty(cEmpDe) .And. !Empty(cEmpAte)
	cSQL += "BA1_CODEMP >= '"+ cEmpDe +"' AND " 
	cSQL += "BA1_CODEMP <= '"+ cEmpAte +"' AND " 
	If !Empty(cContDe) .And. !Empty(cContAte)
    	cSQL += "BA1_CONEMP >= '"+ cContDe +"' AND " 
		cSQL += "BA1_CONEMP <= '"+ cContAte +"' AND " 
		If !Empty(cSubConDe) .And. !Empty(cSubConAte)
    		cSQL += "BA1_SUBCON >= '"+ cSubConDe +"' AND " 
			cSQL += "BA1_SUBCON <= '"+ cSubConAte +"' AND " 
		Endif
	Endif
Endif
//Usuario de intercambio eventual nao entra
cSQL += "BA1_CODEMP <> '"+ cCodEmpInt +"' AND " 
//cSQL += "BA1_OPEDES = BA1_OPEORI AND " 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o tipo de movimentacao                                             ³ 
//³ A = Cadastro Ativo - massa total somente com beneficiarios ativos           ³
//³ M = Cadastro Completo - massa total com beneficiarios ativos e excluidos    ³
//³     de todos os períodos já enviados e existentes no cadastro.              ³
//³ P = Movimentação Periodica, com inclusoes, alteracoes e exclusoes.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If nTpMov == 1 //A = Cadastro Ativo
	cSQL += "BA1_MOTBLO = ' ' AND "  
	If !Empty(dDataFim)  
		cSQL += " BA1_DATINC >= '" + dtos(dDataIni) + "' AND "	
		cSQL += " BA1_DATINC <= '" + dtos(dDataFim) + "' AND "	
	EndIf
Endif
If nTpMov == 3 //P = Movimentação Periodica 	
	cSQL  +="((BA1_DATINC >= '" + dtos(dDataIni) + "' AND "
	cSQL  +="BA1_DATINC <= '" + dtos(dDataFim) + "' ) OR "
	cSQL  +="(BA1_DATREP <> ' ' AND "
	cSQL  +="BA1_DATREP >= '" + dtos(dDataIni) + "' AND "
	cSQL  +="BA1_DATREP <= '" + dtos(dDataFim) + "' ) OR "
	cSQL  +="(BA1_DATBLO <> ' ' AND "
	cSQL  +="BA1_DATBLO >= '" + dtos(dDataIni) + "' AND "
	cSQL  +="BA1_DATBLO <= '" + dtos(dDataFim) + "' ) OR "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Verifica as alteracoes do periodo selecionado								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL  +=" (BA1.R_E_C_N_O_ IN (SELECT X1.BX1_RECNO FROM " + RetSQLName("BX1") + " X1, " + RetSQLName("BX2") + " X2"
	cSQL  +=" WHERE X1.BX1_FILIAL = '" + xFilial("BX1") + "' AND"	
	cSQL  += " X2.BX2_FILIAL = '" + xFilial("BX2") + "' AND"
	cSQL  += " X1.BX1_ALIAS = 'BA1' AND X1.BX1_TIPO = 'A' AND"
	cSQL  += " X1.BX1_DATA >= '" + DtoS(dDataIni)  + "' AND"
	cSQL  += " X1.BX1_DATA <= '" + DtoS(dDataFim) + "' AND"
	cSQL  += " X2.BX2_CAMPO IN " + cCmpIn + " AND"
	cSQL  += " X1.BX1_SEQUEN = X2.BX2_SEQUEN "
	cSQL  += " AND X1.D_E_L_E_T_ <> '*' AND X2.D_E_L_E_T_ <> '*' ))) AND "
Endif	
cSQL += "BA1.D_E_L_E_T_ <> '*' "
cSQL += "ORDER BY BA1_CODINT, BA1_CODEMP,BA1_MATRIC,BA1_TIPREG "

If ExistBlock( "PL1300QRY" )
	cSQL := ExecBlock( "PL1300QRY", .F., .F., {cSQL} )
EndIf

cSQL := ChangeQuery(cSQL)       
    
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBBA1",.F.,.T.)
TRBBA1->( DbGoTop() )
While !TRBBA1->( EOF() )

	BA1->(dbGoto(TRBBA1->RECBA1))
    lVidaUtlzd := .F. 
    lUsuRepass := .F.  
    lBenefAlt  := .F.    
    lDepend    := .F.   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verificacoes que retiram o usuario do arquivo                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	If BA1->BA1_CODEMP $ Alltrim(cDescEmp) //Usuario de intercambio eventual nao entra
		TRBBA1->(DbSkip()) //BA1->(DbSkip())
		Loop
	EndIf   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a vida ja foi utilizada                                         ³     
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAreaR03 := R03->(GetArea())
	R03->(DbGoTop())
	If R03->(DbSeek(BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)))
		lVidaUtlzd := .T.
	EndIf
	RestArea(aAreaR03)
	  
	cChaNot := BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)  
	cChaBA1 := BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis relacionadas ao registro R303 - Dados da Pessoa                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	BTS->(DbSeek(xFilial("BTS")+BA1->BA1_MATVID))
	
	cNM_BENEF  := Substr(BTS->BTS_NOMCAR,1,25) 
	cDT_NASC   := Dtos(BA1->BA1_DATNAS)   
	cTP_SEXO   := iif(BA1->BA1_SEXO=="1","M","F")//1=Masculino;2=Feminino
	cCD_CPF    := Strzero(Val(BA1->BA1_CPFUSR),15)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se dependente, vou armazenar as informacoes do titular como endereco        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	aDadosTit := {}                 

	If BA1->BA1_TIPUSU == "D"
		aAreaBA1 := BA1->(GetArea())  
		BA1->(DbSetOrder(1))
		If BA1->(DbSeek(xFilial("BA1")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+"T"))) 
			lDepend := .T.
			Aadd(aDadosTit,Padr(Substr(RemovChar(BA1->BA1_ENDERE),1,40),40))//1  
			Aadd(aDadosTit,Substr(BA1->BA1_NR_END,1,6))         //2
   			Aadd(aDadosTit,Substr(BA1->BA1_COMEND,1,20))        //3
   			Aadd(aDadosTit,Padr(BA1->BA1_BAIRRO,30))            //4
   			Aadd(aDadosTit,Substr(BA1->BA1_MUNICI,1,30))        //5
   			Aadd(aDadosTit,Strzero(Val(BA1->BA1_CODMUN),7))     //6
  			Aadd(aDadosTit,BA1->BA1_CEPUSR)	                    //7
  			Aadd(aDadosTit,Substr(BA1->BA1_ESTADO,1,2))         //8
   			Aadd(aDadosTit,Strzero(Val(BA1->BA1_DDD),4))        //9
  			Aadd(aDadosTit,Replicate("0",4))                    //10
   			Aadd(aDadosTit,Padr(BA1->BA1_EMAIL,40))             //11
 			Aadd(aDadosTit,StrZero(Val(RemovChar(Substr(BA1->BA1_TELEFO,1,9))),9))//12   
		EndIf
		RestArea(aAreaBA1)	
	EndIf
	
	If BTS->(DbSeek(xFilial("BTS")+BA1->BA1_MATVID))
	    cCD_CNS := Padr(BTS->BTS_NRCRNA,15)    
	    cCD_IDENT  := Substr(BTS->BTS_CDIDEN,1,30) //Padr(BTS->BTS_DRGUSR,30
		cORGAO_EMI := Substr(BTS->BTS_ORGEMI,1,30) //BTS->BTS_BTS_ORGEM
		If !Empty(BTS->BTS_CDPAIS)
			cCD_PAIS   := Substr(BTS->BTS_CDPAIS,1,3)  //BTS->BTS_RGEST      Strzero(Val(BA1->BA1_PISPAS),11)  
		Else
			cCD_PAIS   := Space(3)  //BTS->BTS_RGEST      Strzero(Val(BA1->BA1_PISPAS),11)  
		EndIf
	Else
		cCD_CNS    := Space(25)	
	    cCD_IDENT  := Space(30)
		cORGAO_EMI := Space(30)
		cCD_PAIS   := Space(3)
	EndIf	  
	cNM_MAE    := Substr(BA1->BA1_MAE,1,70)
	Do Case
		Case BA1->BA1_ESTCIV == "C" //Casado(a) 
			cCD_ECIVIL := "M"
	    Case BA1->BA1_ESTCIV == "D" //Divorciado(a)
	    	cCD_ECIVIL := "D"
	    Case BA1->BA1_ESTCIV == "M" //Marital
	    	cCD_ECIVIL := "U"
	    Case BA1->BA1_ESTCIV == "Q" //Desquitado(a) 
	    	cCD_ECIVIL := Space(1)
	    Case BA1->BA1_ESTCIV == "S" //Solteiro(a)
	    	cCD_ECIVIL := "S"
	    Case BA1->BA1_ESTCIV == "V" //Viuvo(a)
	    	cCD_ECIVIL := "W"  
	    OtherWise
	    	cCD_ECIVIL := Space(1)
	 EndCase  
	 
	 If Empty(cCD_ECIVIL)//Se BA1 nao preenchido, tenta buscar informacao na BTS
	 	Do Case
			Case BTS->BTS_ESTCIV == "C" //Casado(a) 
				cCD_ECIVIL := "M"
		    Case BTS->BTS_ESTCIV == "D" //Divorciado(a)
		    	cCD_ECIVIL := "D"
		    Case BTS->BTS_ESTCIV == "M" //Marital
		    	cCD_ECIVIL := Space(1)
		    Case BTS->BTS_ESTCIV == "Q" //Desquitado(a) 
		    	cCD_ECIVIL := Space(1)
		    Case BTS->BTS_ESTCIV == "S" //Solteiro(a)
		    	cCD_ECIVIL := "S"
		    Case BTS->BTS_ESTCIV == "V" //Viuvo(a)
		    	cCD_ECIVIL := "W"  
		    OtherWise
		    	cCD_ECIVIL := Space(1)
  		 EndCase
	 EndIf
	 
	 If lExisPETag
	     cCD_ECIVIL := ExecBlock( "PL1300TAG", .F., .F., {"CD_ECIVIL",BA1->(Recno())} )
     EndIf
     
	 If !Empty(BA1->BA1_PISPAS)
	 	cPIS_PASEP := Strzero(Val(BA1->BA1_PISPAS),11)
	 Else
	 	cPIS_PASEP := Strzero(Val(BTS->BTS_PISPAS),11)
	 EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis relacionadas ao registro R305 - Complemento cadastral             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	cIND_RESID     := "1"
	cTP_END        := "1"

	cDS_LOGRAD := Padr(Substr(RemovChar(BA1->BA1_ENDERE),1,40),40) 
	If Empty(cDS_LOGRAD) .And. lDepend 
		If !Empty(BTS->BTS_ENDERE)
			cDS_LOGRAD := Padr(Substr(RemovChar(BTS->BTS_ENDERE),1,40),40) 
		Else
			cDS_LOGRAD:= aDadosTit[1]
		Endif	
	EndIf
		 	
	cNR_LOGRAD := Substr(BA1->BA1_NR_END,1,6)
	If Empty(cNR_LOGRAD) .And. lDepend  
		If !Empty(BTS->BTS_NR_END)
			cNR_LOGRAD := Substr(BTS->BTS_NR_END,1,6)
		Else
			cNR_LOGRAD := aDadosTit[2]
		EndIf	
	EndIf   
	
	If Empty(cNR_LOGRAD)
		cNR_LOGRAD := "S/N   "
	Endif
	
	cCOMPL_LOGRAD  := Substr(BA1->BA1_COMEND,1,20)
	If Empty(cCOMPL_LOGRAD) .And. lDepend
		If !Empty(BTS->BTS_COMEND)
	    	cCOMPL_LOGRAD:= Substr(BTS->BTS_COMEND,1,20)
		Else
			cCOMPL_LOGRAD:= aDadosTit[3]
		EndIf	
	EndIf   
	
	cDS_BAIRRO := Padr(BA1->BA1_BAIRRO,30) 
	If Empty(cDS_BAIRRO) .And. lDepend  
   		If !Empty(BTS->BTS_BAIRRO)
			cDS_BAIRRO := Padr(BTS->BTS_BAIRRO,30) 
		Else
			cDS_BAIRRO := Padr(aDadosTit[4],30)
		EndIf	
	EndIf   
	 
	cDS_CIDADE := Substr(BA1->BA1_MUNICI,1,30)
	If Empty(cDS_CIDADE) .And. lDepend
		If !Empty(BTS->BTS_MUNICI)
	    	cDS_CIDADE := Substr(BTS->BTS_MUNICI,1,30)
		Else	
			cDS_CIDADE := aDadosTit[5]
		EndIf	
	EndIf  
	
	cCD_MUNIC := Strzero(Val(BA1->BA1_CODMUN),7) 
	If Empty(cCD_MUNIC) .And. lDepend  
		If !Empty(BTS->BTS_CODMUN)   
			cCD_MUNIC := Strzero(Val(BTS->BTS_CODMUN),7) 
		Else
			cCD_MUNIC := Strzero(Val(aDadosTit[6]),7)
		Endif	
	EndIf  
	
	cNR_CEP := Strzero(Val(BA1->BA1_CEPUSR),8)	
	If Empty(cNR_CEP) .And. lDepend 
		If !Empty(BTS->BTS_CEPUSR)    
	    	cNR_CEP := Strzero(Val(BTS->BTS_CEPUSR),8)	
		Else
			cNR_CEP := Strzero(Val(aDadosTit[7]),8)
		Endif	
	EndIf  
	
	cCD_UF := Substr(BA1->BA1_ESTADO,1,2)  
	If Empty(cCD_UF) .And. lDepend
		If !Empty(BTS->BTS_ESTADO)  
			cCD_UF := Substr(BTS->BTS_ESTADO,1,2)  
		Else
			cCD_UF := aDadosTit[8]
		EndIf	
	EndIf  
	
	cNR_DDD := Strzero(Val(BA1->BA1_DDD),4) 
	If Empty(cNR_DDD) .And. lDepend  
		If !Empty(BTS->BTS_DDD)   
			cNR_DDD := Strzero(Val(BTS->BTS_DDD),4) 
		Else
			cNR_DDD := Strzero(Val(aDadosTit[9]),4)
		EndIf	
	EndIf  
	
	cNR_RAMAL := Replicate("0",4)       
	If Empty(cNR_RAMAL) .And. lDepend
		cNR_RAMAL := aDadosTit[10]
	EndIf  
	
	cEND_EMAIL := Padr(BA1->BA1_EMAIL,40)
	If Empty(cEND_EMAIL) .And. lDepend   
		If !Empty(BTS->BTS_EMAIL)
			cEND_EMAIL := Padr(BTS->BTS_EMAIL,40)
		Else
			cEND_EMAIL := aDadosTit[11]
		EndIf	
	EndIf  
	
	cNR_FONE := StrZero(Val(RemovChar(Substr(BA1->BA1_TELEFO,1,9))),9)
	If Empty(cNR_FONE) .And. lDepend   
		If !Empty(BTS->BTS_TELEFO)
			cNR_FONE := StrZero(Val(RemovChar(Substr(BTS->BTS_TELEFO,1,9))),9)
		Else
			cNR_FONE := aDadosTit[12]
		EndIf	
	EndIf    
	
	If !Empty(BA1->BA1_CEPUSR)
	    cCepUsr := BA1->BA1_CEPUSR
	ElseIf !Empty(BTS->BTS_CEPUSR)  
		cCepUsr := BTS->BTS_CEPUSR	
	ElseIf lDepend 
		cCepUsr := aDadosTit[7]
	EndIf
	
	cTP_LOGRADOURO := "00"
	If !Empty(cCepUsr) .And. BC9->(DbSeek(xFilial("BC9")+cCepUsr))
		If !Empty(BC9->BC9_TIPLOG) .And. B18->(DbSeek(xFilial("B18")+BC9->BC9_TIPLOG))
	    	cTP_LOGRADOURO := B18->B18_CODEDI 
	    EndIf
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis relacionadas ao registro R306 - Dados Beneficiarios               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	cCD_UNI       := BA1->BA1_CODINT
	cID_BENEF     := BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)
	If BA1->BA1_TIPUSU == "T"
		cIDBENEFTIT := BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)
	Else
	 	BA1->(DbSetOrder(1))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPUSU+BA1_TIPREG+BA1_DIGITO
	 	aAreaBA1 := BA1->(GetArea())
	 	If BA1->(DbSeek(xFilial("BA1")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+"T")))
	 		cIDBENEFTIT := BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)
	 	Else
	 		cIDBENEFTIT := Space(13)
	 	EndIf 
	 	RestArea(aAreaBA1)
	EndIf	
	
	If BRP->(DbSeek(xFilial("BRP")+BA1->BA1_GRAUPA))
		cCD_DEPE  := BRP->BRP_CODPTU
	Else
		cCD_DEPE  := "00"
	EndIf
	cDT_INCL_UNI  := Dtos(BA1->BA1_DATINC)
	cDT_EXCL_UNI  := Dtos(BA1->BA1_DATBLO)
	cID_SIB       := IIf(BA1->BA1_INFSIB=="1","S","N") 
	cNR_PLA_PORT  := IIf(!Empty(BA1->BA1_PLPOR),PadR(BA1->BA1_PLPOR,20),Space(20)) 
	If lRemido .And. lUsaRemd   
		IF BA1->BA1_REMIDO == "1"
			cID_REMIDO:="S"
		Else	
			cID_REMIDO:="N"
		EndIf	
	Else	
		IIF(cCodPEA == BA1->BA1_CODEMP,cID_REMIDO:="S",cID_REMIDO:="N")     
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis relacionadas ao registro R307 - Dados de Repasse                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!Empty(BA1->BA1_OPEORI) .And. !Empty(BA1->BA1_OPEDES)) .And. (BA1->BA1_OPEORI <> BA1->BA1_OPEDES)
		cCD_UNI_OR := BA1->BA1_OPEORI
		cCD_UNI_DE := BA1->BA1_OPEDES
		cDT_INI_RE := Dtos(BA1->BA1_DATREP)
		cDT_FIM_RE := Space(8)      
		If BI3->(DbSeek(xFilial("BI3")+cChvProduto))   
			If Alltrim(BI3->BI3_MODPAG) == "1"
				cTP_REPASS := "P"
			Else
				cTP_REPASS := "C"
			EndIf	
		Else
			cTP_REPASS := Space(1)
		EndIf 
		lUsuRepass := .T.
	EndIf 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis relacionadas ao registro R308 - Dados do Plano                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
		cNM_CONTR := Substr(BG9->BG9_DESCRI,1,40)
	Else
		cNM_CONTR := Space(40)
	EndIf  

    If Empty(BA1->BA1_CODPLA)
    	If BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
    		cChvProduto := BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)
    	EndIf
    Else
    	cChvProduto := BA1->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)
    EndIf   
    
    If BI3->(DbSeek(xFilial("BI3")+cChvProduto)) 
    	
    	Contagem(cAno,cMes)//Vou definir o usuario na contagem de beneficiarios   
    	
    	If BIL->(DbSeek(xFilial("BIL")+BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)))
    		cDT_INIVIG := DtoS(BIL->BIL_DATINI)
			cDT_FIMVIG := DtoS(BIL->BIL_DATFIN)
		Else
			cDT_INIVIG := Space(8)
			cDT_FIMVIG := Space(8)
		EndIf	                             

		cDS_PLANO := Substr(BI3->BI3_DESCRI,1,40)       

		If BF7->(DbSeek(xFilial("BF7")+BI3->BI3_ABRANG))
			cTP_ABRANG := BF7->BF7_CODEDI	
		Else
			cTP_ABRANG := "0"
		EndIf 
		
		cTP_NATURE := BI3->BI3_NATJCO  
		  
        If BI4->(DbSeek(xFilial("BI4")+BI3->BI3_CODACO))
        	Do Case
        		Case BI4->BI4_CODEDI == "1"//Apartamento(Individual)
        			cTP_ACOMOD := Padr("B",2)
        		Case BI4->BI4_CODEDI == "2"//Enfermaria(Coletiva) 
        			cTP_ACOMOD := Padr("A",2)   
       			Case BI4->BI4_CODEDI == "4"//Ambulatorial
        			cTP_ACOMOD := Padr("C",2)
        		Otherwise
        		    cTP_ACOMOD := Space(2)
        	EndCase
        Else
        	cTP_ACOMOD := Space(2)
        EndIf
        
       	Do Case
       		Case BI3->BI3_APOSRG == "0" //Plano nao regulamentado
       			cID_REG_PL := "2"
       		Case BI3->BI3_APOSRG == "1" //Plano regulamentado
       			cID_REG_PL := "1" 	  
       		Case BI3->BI3_APOSRG == "2" //Plano Adaptado
       			cID_REG_PL := "3" 	  
       		Otherwise
       			cID_REG_PL := "0" 	
       	EndCase	 
       	
       	cREG_PLANO := Padr(BI3->BI3_SUSEP,20) 
       	If Empty(cREG_PLANO) .And. BI3->BI3_APOSRG <> "1"
       		cREG_PLANO := Padr(BI3->BI3_SCPA,20) 
       	EndIf
       	
       	If BI6->(DbSeek(xFilial("BI6")+BI3->BI3_CODSEG))
       		cSEG_PLANO := Strzero(Val(BI6->BI6_CODEDI),2)	
       	Else
       		cSEG_PLANO := "00"	
       	EndIf  
       	
       	If !Empty(BI3->BI3_REDREF)
       		cCD_REDE := BI3->BI3_REDREF  
       	Else
       	 	cCD_REDE := Substr(BI3->BI3_REDEDI,1,4) 
       	EndIf
       	
       	cNM_REDE := Substr(BI3->BI3_RRFDES,1,40)
     
	    cVIA_CARTAO := Strzero(BA1->BA1_VIACAR,2)
	    cDT_VAL_CAR := Dtos(BA1->BA1_DTVLCR)       
	    cTP_CONTRAT := IIf(Alltrim(BI3->BI3_MODPAG) == "1","1","2")  
    
	    If !Empty(BA1->BA1_MOTBLO)
	    	Do Case
	    		Case BA1->BA1_CONSID == "U"
	    			If BG3->(DbSeek(xFilial("BG3")+BA1->BA1_MOTBLO))
	    				cMOTIVO_EXC := BG3->BG3_CODEDI 
	    			EndIf 
	    		Case BA1->BA1_CONSID == "F"	
	    			If BG1->(DbSeek(xFilial("BG1")+BA1->BA1_MOTBLO))
	    				cMOTIVO_EXC := BG1->BG1_CODEDI 
	    			EndIf 
	    		Case BA1->BA1_CONSID == "S"	
	    			If BQU->(DbSeek(xFilial("BQU")+BA1->BA1_MOTBLO))
	    				cMOTIVO_EXC := BQU->BQU_CODEDI 
	    			EndIf 	
	    		Otherwise
	    		 	cMOTIVO_EXC := "00"
	    	EndCase
	    Else
	    	cMOTIVO_EXC := "00"
	    EndIf   
                
        If !Empty(BA1->BA1_DATCPT)
    		cID_CPT      := "S"
			cDT_FIM_CPT  := CHKCPT()
			
			If Empty(cDT_FIM_CPT)
				cDT_FIM_CPT:= dTos(BA1->BA1_DATCPT)
			EndIf
				
		Else
	  		cID_CPT      := "N"
			cDT_FIM_CPT  := space(8)
		EndIf
		
		cCD_LCAT := Strzero(Val(BI3->BI3_LATEDI),4)

	Else
    	Conout("PLSUA1300 -> Não encontrado produto BI3 para a chave: "+cChvProduto)
    EndIf   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis relacionadas ao registro R309 - Abrangencia                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If BI3->(DbSeek(xFilial("BI3")+cChvProduto)) .And. !Empty(BI3->BI3_ABRANG) 
	    aVetAbrang := {}

	    If BF7->(DbSeek(xFilial("BF7")+BI3->BI3_ABRANG))
			If BF7->BF7_CODEDI == "4"//Regional B - Grupo de Municípios
				If B9B->(DbSeek(xFilial("B9B")+BF7->BF7_CODORI))
			    	While xFilial("B9B")+BF7->BF7_CODORI  == xFilial("B9B")+B9B->B9B_CODORI .And. !B9B->(Eof())
			    		Aadd(aVetAbrang,{Space(2),Strzero(Val(Alltrim(B9B->B9B_CODMUN)),7)})
			    		B9B->(DbSkip())
			    	EndDo
			    EndIf
			ElseIf BF7->BF7_CODEDI == "2" //Regional A - Grupo de Estados 	  
				If B9C->(DbSeek(xFilial("B9C")+BF7->BF7_CODORI))
			    	While xFilial("B9C")+BF7->BF7_CODORI  == xFilial("B9C")+B9C->B9C_CODORI .And. !B9C->(Eof())
			    		Aadd(aVetAbrang,{B9C->B9C_ESTADO,Replicate("0",7)})
			    		B9C->(DbSkip())
			    	EndDo
			    EndIf
			EndIf   
		EndIf
	EndIf
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis relacionadas ao registro R310 - Carencias Beneficiarios           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          
	aVetCarenc := {}
	aRetCarenc := PLSCLACAR(BA1->BA1_CODINT,BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),/*dDataBase*/)
	
	If Len(aRetCarenc) > 0 .And. aRetCarenc[1]
		For nCont := 1 to len(aRetCarenc[2])
			If Len(aRetCarenc[2][nCont]) > 7 .And. !aRetCarenc[2][nCont][5] 
				If !Empty(aRetCarenc[2][nCont][8])
					Aadd(aVetCarenc,{aRetCarenc[2][nCont][8],Dtos(aRetCarenc[2][nCont][3])})
				Endif	
			Endif	
		Next    
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos registros no arquivo temporario 			                 ³
	//³ ------------------------------------------------------------------------ ³
	//³ Grava R303 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	cR303 := Space(8)						  // 01 Sequencial
	cR303 += Space(3)						  // 02 Tipo de Registro  
	cR303 += cNM_BENEF						  // 03 Nome do Beneficiário
	cR303 += cDT_NASC						  // 04 Data de Nascimento do Beneficiário.
	cR303 += cTP_SEXO                         // 05 Sexo do Beneficiário.
	cR303 += cCD_CPF                          // 06 Codigo do CPF
	cR303 += cCD_IDENT                        // 07 Carteira de Identidade
	cR303 += cORGAO_EMI                       // 08 Orgao Emissor da carteira
	cR303 += cCD_PAIS                         // 09 Código do país emissor da carteira
	cR303 += cCD_CNS                          // 10 Cartão Nacional de Saúde
	cR303 += cNM_MAE                          // 11 Nome da Mãe do Beneficiário
	cR303 += cCD_ECIVIL                       // 12 Código do Estado Civil
	cR303 += cPIS_PASEP                       // 13 Número do PIS/PASEP
	cR303 += cCD_MUNIC                        // 14 Código do Município da Naturalidade do Beneficiário, conforme codificação do IBGE.
	
	If !lVidaUtlzd
		R03->(Reclock("R03",.T.))
	    R03->Chave := (cChaNot+"303")
		R03->R303  := cR303
		R03->(MsUnlock())  
		nReg303 ++
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R305 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	cR305 := Space(8)						  // 01 Sequencial
	cR305 += Space(3)						  // 02 Tipo de Registro
	cR305 += cIND_RESID                       // 03 Indica se a residência é no Brasil ou Exterior
	cR305 += cTP_END                          // 04 Tipo de Endereço
	cR305 += cDS_LOGRAD                       // 05 Descrição do logradouro
	cR305 += cNR_LOGRAD                       // 06 Número do Logradouro
	cR305 += cCOMPL_LOGRAD                    // 07 Complemento do Logradouro
	cR305 += cDS_BAIRRO	                      // 08 Descrição do bairro
	cR305 += cDS_CIDADE                       // 09 Descrição da Cidade
	cR305 += cCD_MUNIC                        // 10 Código do Município de Residência, conforme codificação do IBGE.
	cR305 += cNR_CEP			              // 11 Número de Endereçamento Postal - CEP
	cR305 += cCD_UF                           // 12 Código da Unidade Federativa
	cR305 += cNR_DDD			              // 13 Número do DDD
	cR305 += Space(8)                         // 14 Reservado para o futuro.
	cR305 += cNR_RAMAL			              // 15  Número do ramal 
	cR305 += cEND_EMAIL                       // 16 Endereço de e-mail
	cR305 += cNR_FONE			              // 17 Número do telefone
	cR305 += cTP_LOGRADOURO                   // 18 Tipo de logradouro
	
	If !lVidaUtlzd
		R05->(Reclock("R05",.T.))
	    R05->Chave := (cChaNot+"305")
		R05->R305  := cR305
		R05->(MsUnlock())
		nReg305 ++  
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R306 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	cR306 := Space(8)						   // 01 Sequencial
	cR306 += Space(3)						   // 02 Tipo de Registro
	cR306 += cCD_UNI                           // 03 Código da Unimed     
	cR306 += cID_BENEF                         // 04 Código de Identificação do Beneficiário,
	cR306 += cIDBENEFTIT                       // 05 Identificação do titular na origem.
	cR306 += cCD_DEPE                          // 06 Código da Dependência do Beneficiário.
	cR306 += cDT_INCL_UNI                      // 07 Data de inclusão na Unimed.
	cR306 += cDT_EXCL_UNI                      // 08 Data de exclusão na Unimed.
	cR306 += cID_SIB                           // 09 Indica se beneficiário consta no SIB
	cR306 += cNR_PLA_PORT                      // 10 Número do Código do Plano de Origem (portabilidade)
	cR306 += cID_REMIDO                        // 01 Indica se o beneficiário é remido 
	
	R06->(Reclock("R06",.T.))
    R06->Chave := (cChaNot+"306"+cChaBA1)
	R06->R306  := cR306
	R06->(MsUnlock())    
	nReg306 ++
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R307 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	If lUsuRepass
		cR307 := Space(8)						   // 01 Sequencial
		cR307 += Space(3)						   // 02 Tipo de Registro
		cR307 += cCD_UNI_OR                        // 03 Código da Unimed de Origem do Beneficiário
		cR307 += cCD_UNI_DE                        // 04 Código da Unimed de Destino do Beneficiário
		cR307 += cTP_REPASS                        // 05 Tipo de Repasse
		cR307 += cDT_INI_RE                        // 07 Data do início do repasse
		cR307 += cDT_FIM_RE                        // 08 Data do fim do repasse
		
		R07->(Reclock("R07",.T.))
	    R07->Chave := (cChaNot+"307"+cChaBA1)
		R07->R307  := cR307
		R07->(MsUnlock())    
		nReg307 ++ 
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R308 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	cR308 := Space(8)						   // 01 Sequencial
	cR308 += Space(3)						   // 02 Tipo de Registro
	cR308 += cNM_CONTR                         // 03 Nome do Contratante 
	cR308 += cDT_INIVIG                        // 04 Data de início de vigência
	cR308 += cDT_FIMVIG                        // 05 Data de fim de vigência
	cR308 += cDS_PLANO                         // 06 Descrição do plano
	cR308 += cTP_ABRANG                        // 07 Abrangência do plano.
	cR308 += cTP_NATURE                        // 08 Natureza jurídica da contratação.
	cR308 += cTP_ACOMOD                        // 09 Tipo de acomodação.
	cR308 += cID_REG_PL                        // 10 Indicador do Registro do Plano na ANS
	cR308 += cREG_PLANO                        // 11 Número do Registro do Plano na ANS ou Código de Identificação no Sistema de Cadastro de Planos
	cR308 += cSEG_PLANO                        // 12 Segmentação do Plano
	cR308 += cCD_REDE                          // 13 Código da rede referenciada
	cR308 += cNM_REDE                          // 14 Descrição da Rede
	cR308 += cVIA_CARTAO                       // 15 Via do Cartão
	cR308 += cDT_VAL_CAR                       // 16 Data de validade da Carteira
	cR308 += cCD_LCAT                          // 17 Código do Local de Atendimento
	cR308 += cID_CPT                           // 18 Indicação de existência de Cobertura Parcial Temporária
	cR308 += cDT_FIM_CPT                       // 19 Data Final da Cobertura Parcial Temporária
	cR308 += cTP_CONTRAT                       // 20 Tipo de Contrato
	cR308 += cMOTIVO_EXC                       // 21 Motivo de exclusão  
	cR308 += cNM_ADM_BEN					   // 22 Nome fantasia da administradora de benefícios
	 
	R08->(Reclock("R08",.T.))
    R08->Chave := (cChaNot+"308"+cChaBA1)
	R08->R308  := cR308
	R08->(MsUnlock())    
	nReg308 ++
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R309 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
	If len(aVetAbrang) > 0
		For nCont := 1 to len(aVetAbrang)	
			cR309 := Space(8)						   // 01 Sequencial
			cR309 += Space(3)						   // 02 Tipo de Registro
			cR309 += aVetAbrang[nCont][2]             // 03 Código do Município que faz parte do Grupo de Munícipios, conforme codificação do IBGE.
			cR309 += aVetAbrang[nCont][1]             // 04 Código da Unidade Federativa
			
			R09->(Reclock("R09",.T.))
	    	R09->Chave := (cChaNot+"309"+cChaBA1)
			R09->R309  := cR309
			R09->(MsUnlock())    
			nReg309 ++
		Next    
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R310 do arquivo temporario...						                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
	If len(aVetCarenc) > 0
		For nCont := 1 to len(aVetCarenc)	
			cR310 := Space(8)						   // 01 Sequencial
			cR310 += Space(3)						   // 02 Tipo de Registro
			cR310 += aVetCarenc[nCont][1]             // 03 Tipo da Cobertura
			cR310 += aVetCarenc[nCont][2]             // 04 Data final da carência para a cobertura
			
			R10->(Reclock("R10",.T.))
	    	R10->Chave := (cChaNot+"310"+cChaBA1)
			R10->R310  := cR310
			R10->(MsUnlock())    
			nReg310 ++
		Next
	Endif
	TRBBA1->(dbSkip())
EndDo

TRBBA1->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Ajusta o ponteiro dos arquivos temporarios 	  						    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R03->(DbGoTop())     
R05->(DbGoTop())      
R06->(DbGoTop())
R07->(DbGoTop())
R08->(DbGoTop())
R09->(DbGoTop())
R10->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Verifica o nome que o arquivo sera gerado   								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
cContA1300 := GetNewPar("MV_PT1300C","")     
If Substr(cContA1300,1,8) == Dtos(dDataBase)
	nCont1300 := Val(Substr(cContA1300,9,1))  
	If nCont1300 == 9
		cContA1300 := Dtos(dDataBase)+"1"
	Else
		nCont1300 ++ 
		cContA1300 := Dtos(dDataBase)+cValToChar(nCont1300)
	EndIf	 
Else
	cContA1300 := Dtos(dDataBase)+"1" 
EndIf
cArqNom := "CN"+Substr(Dtos(dDataBase),7,2)+Substr(Dtos(dDataBase),5,2)+Substr(Dtos(dDataBase),3,2)+Substr(cContA1300,9,1)+"."+Substr(cUniOri,2,3)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Gera o arquivo A1300														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsPTU(PadR(cCodLay, 6),cArqNom,cDirNov,.F.)     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Registra no parametro MV_PT1300C a numeracao utilizada 					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX6->(DbSeek(xFilial("SX6")+"MV_PT1300C")) .Or. SX6->(DbSeek(Space(len(SX6->X6_FIL))+"MV_PT1300C"))
   SX6->(RecLock("SX6",.F.))
   SX6->X6_CONTEUD := cContA1300
   SX6->(MsUnLock())
EndIf

MsgInfo("Arquivo gerado: "+Alltrim(cDirNov)+cArqNom)    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo temporario...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R03->(dbCloseArea())
R05->(dbCloseArea())
R06->(dbCloseArea())
R07->(dbCloseArea())
R08->(dbCloseArea())
R09->(dbCloseArea())
R10->(dbCloseArea())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GA1300A
Gera PTU 1300 versão 6.3a vigencia inico 30/12/2015

@author TOTVS
@since 11/12/2015
@version P11
/*/
//-------------------------------------------------------------------
Function GA1300A()  
Local cArqNom    := ""
Local cCodEmpInt := Alltrim(GetNewPar("MV_PLSGEIN",""))  
Local cCodPEA    := Alltrim(GetNewPar("MV_PLSCPEA",""))    
Local cDescEmp   := Alltrim(GetNewPar("MV_PTDS130",""))    
Local cNomArq    := ""
local lContUtlzd := .F.
local lVidaUtlzd := .F.  
Local aAreaR02   := {}
Local aAreaR03   := {}
Local aAreaBA1   := {}
Local aStru302   := {}  
Local aStru303   := {}  
Local aStru305   := {} 
Local aStru306   := {}
Local aStru307   := {}
Local aStru308   := {}
Local aStru309   := {}
Local aStru310   := {}
Local aStru317   := {}
Local aStru318   := {}
Local aStru319   := {}
Local aVetAbrang := {}       
Local aVetCarenc := {}
Local aRetCarenc := {}
Local cR302      := ""            
Local cR303      := ""            
Local cR305      := ""       
Local cR306      := ""  
Local cR307      := ""  
Local cR308      := ""  
Local cR309      := ""   
Local cR310      := ""
Local cR317      := ""
Local cR318      := ""
Local cR319      := ""
Local cChvProduto:= ""           
Local cChaBA1    := ""  
local cChaCON	 := ""          
Local lExistB9B  := PLSALIASEXI("B9B")
Local lExistB9C  := PLSALIASEXI("B9C")
Local nCont      := 0
local nTamCOM 	 := TamSX3("BA1_FILIAL")[1] + TamSX3("BA1_CODINT")[1] + TamSX3("BA1_CODEMP")[1] + TamSX3("BA1_CONEMP")[1] + TamSX3("BA1_VERCON")[1] + TamSX3("BA1_SUBCON")[1] + TamSX3("BA1_VERSUB")[1]
local nTamBA1 	 := TamSX3("BA1_CODINT")[1] + TamSX3("BA1_CODEMP")[1] + TamSX3("BA1_MATRIC")[1] + TamSX3("BA1_TIPREG")[1] + TamSX3("BA1_DIGITO")[1]

Local lUsuRepass := .F.

//Variaveis registro 302	     			                              
Local cCD_FILIAL  		:= ""
Local cNM_EMPR_COMP		:= ""
Local cNM_EMPR_ABRE		:= ""
Local cCD_CNPJ_CEI  	:= ""
Local cCD_INSC_EST  	:= ""
Local cDS_END_PRI 		:= ""
Local cDS_END_CPL   	:= ""
Local cR2_DS_BAIRRO		:= ""
Local cR2_NR_CEP   		:= ""
Local cR2_DS_CIDADE		:= ""
Local cR2_CD_UF			:= ""
Local cR2_NR_DDD		:= ""     
Local cR2_DT_INCL_UNI	:= ""     
Local cR2_DT_EXCL_UNI	:= ""
Local cCD_EMPR_ORI		:= ""     
Local cR2_CD_MUNIC		:= ""
Local cR2_NR_FONE		:= ""
Local cNR_FAX			:= ""
Local cR2_NR_CONTRATO	:= ""
Local cNM_FANTASIA_EMPR	:= ""     

//Variaveis registro 303	     			                              
Local cNM_BENEF  := ""
Local cDT_NASC   := ""
Local cTP_SEXO   := ""
Local cCD_CPF    := ""
Local cCD_IDENT  := ""
Local cORGAO_EMI := ""
Local cCD_PAIS   := ""
Local cCD_CNS    := ""
Local cNM_MAE    := ""
Local cCD_ECIVIL := ""
Local cPIS_PASEP := ""
Local cCD_MUNIC  := ""  
Local cNM_SOCIAL := ""  
Local cNM_COMPL  := ""
Local cID_ESTRANG:= ""   
Local cGeraRCP  := '1'

//Variaveis registro 305	     			                          
Local cIND_RESID     := ""
Local cTP_END        := ""
Local cDS_LOGRAD     := ""
Local cNR_LOGRAD     := ""
Local cCOMPL_LOGRAD  := ""
Local cDS_BAIRRO	 := ""
Local cDS_CIDADE     := ""
Local cNR_CEP	     := ""
Local cCD_UF         := ""
Local cNR_DDD	     := ""
Local cNR_RAMAL	     := ""
Local cEND_EMAIL     := ""
Local cNR_FONE	     := ""
Local cTP_LOGRADOURO := ""        
Local cCepUsr        := ""

//Variaveis registro 306	     			                          
Local cCD_UNI      := ""
Local cID_BENEF    := ""
Local cIDBENEFTIT  := ""
Local cCD_DEPE     := ""
Local cDT_INCL_UNI := ""
Local cDT_EXCL_UNI := ""
Local cID_SIB      := ""
Local cNR_PLA_PORT := ""
Local cID_REMIDO   := ""	     

//Variaveis registro 307	     			                               
Local cCD_UNI_OR   := ""
Local cCD_UNI_DE   := ""
Local cDT_INI_RE   := ""
Local cDT_FIM_RE   := ""
Local cTP_REPASS   := ""
Local CD_UNI_DES   := ""
Local ID_BENEF_DES := ""

//Variaveis registro 308	     			                                 
Local cNM_CONTR    		 := ""
Local cDT_INIVIG   		 := ""
Local cDT_FIMVIG   		 := ""
Local cTP_ABRANG   		 := ""
Local cTP_NATURE   		 := ""
Local cTP_ACOMOD   		 := ""
Local cID_REG_PL   		 := ""
Local cREG_PLANO   		 := ""
Local cSEG_PLANO   		 := ""
Local cCD_REDE     		 := ""
Local cNM_REDE     		 := ""
Local cVIA_CARTAO  		 := ""
Local cDT_VAL_CAR  		 := ""
Local cCD_LCAT     		 := ""
Local cID_CPT      		 := ""
Local cDT_FIM_CPT  		 := ""
Local cTP_CONTRAT  		 := ""
Local cMOTIVO_EXC  		 := ""	
Local cNM_ADM_BEN  		 := ""
Local cNM_PRODUTO  		 := ""
Local cRAZ_SOC_ADM_BENEF := ""
Local cNR_CONTRATO 		 := ""
Local cDT_CONTR_PLANO 	 := "" 

//Variaveis registro 317	 
Local cCD_CNPJ   		:= ""
Local cCD_AUT_GEST	:= ""

//Variaveis registro 318
Local nPF_CO_LOC := 0
Local nPF_PP_LOC := 0
Local nPJ_CO_LOC := 0
Local nPJ_PP_LOC := 0
Local nPF_REP_CO := 0
Local nPF_REP_PP := 0
Local nPJ_REP_CO := 0
Local nPJ_REP_PP := 0
Local nPF_REC_CO := 0
Local nPF_REC_PP := 0
Local nPJ_REC_CO := 0
Local nPJ_REC_PP := 0

//Variaveis registro 319	 
Local nReg302 := 0	
Local nReg303 := 0
Local nReg304 := 0
Local nReg305 := 0
Local nReg306 := 0
Local nReg307 := 0
Local nReg308 := 0
Local nReg309 := 0
Local nReg310 := 0  
Local nReg317 := 0

Local cCmpPTU      := GetNewPar("MV_PTC1300","BA1_DATNAS;BA1_SEXO;BA1_CPFUSR;BA1_NOMUSR;BA1_MAE;BA1_TIPUSU;BA1_ENDERE;BA1_CEPUSR;BA1_MUNICI;BA1_ESTADO")
Local nCmpPTU 	   := 0
Local cCmpIn  	   := "('')"
Local lExisPETag   := .F.    
Local lRemido      := BA1->(FieldPos("BA1_REMIDO")) > 0  
Local lUsaRemd	  := GetNewPar("MV_PLUSARD",.F.) 

Private lPEContag := .F.   

If ExistBlock( "PL1300TAG" )
	lExisPETag := .T.
EndIf 

If ExistBlock( "PL1300CONT" )
	lPEContag := .T.
EndIf

//Procura o layout
DBSelectArea("DE9")
DBSetOrder(1)
If !MsSeek(xFilial("DE9")+cCodLay)
	MsgStop("Layout "+cCodLay+" não encontrado.")
	Return
EndIF

//Verifica se execucao do compatibilizador da rotina                       
If BI3->(FieldPos("BI3_RRFDES")) == 0
	MsgInfo("Para utilizar esta rotina, é necessário a aplicação do compatibilizador UPDPLSF8.")
	Return
EndIf     

//Verifica se execucao do compatibilizador da rotina
dbSelectArea('BQC')   
If BQC->(FieldPos("BQC_SEASPL")) == 0
	MsgInfo("Para utilizar esta rotina, é necessário a aplicação do compatibilizador UPDPLSG1.")
	Return
EndIf 

//Verifica se execucao do compatibilizador da rotina                       
If BQC->(FieldPos("BQC_RAZSBE")) == 0
	MsgInfo("Para utilizar esta rotina, é necessário a aplicação do compatibilizador UPDPLSFB.")
	Return
EndIf 

//Verifica se o mes/ano da contagem foram informados                       
If Empty(cAno).Or. Empty(cMes)
	MsgInfo("O Mês e(ou) Ano para Contagem de Beneficiários não foram preenchidos.")		
	Return	
EndIf   

//Cria arquivo temporario 302	
aadd(aStru302,{"Chave","C",nTamCOM,0})
aadd(aStru302,{"R302" ,"C",363,0}) 
aadd(aStru302,{'GeraRCP' ,"C",1,0})   


cNomArq	 := CriaTrab( aStru302, .T. )
DbUseArea(.T.,,cNomArq,"R02",.T.)
R02->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R02")
R02->(DbSetorder(1))  

//Cria arquivo temporario 303				                                 
aadd(aStru303,{"Chave","C",nTamCOM+nTamBA1,0})
aadd(aStru303,{"R303" ,"C",393,0})   

cNomArq	 := CriaTrab( aStru303, .T. )
DbUseArea(.T.,,cNomArq,"R03",.T.)
R03->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R03")
R03->(DbSetorder(1))  

//Cria arquivo temporario 305				                                 
aadd(aStru305,{"Chave","C",nTamCOM+nTamBA1,0})
aadd(aStru305,{"R305" ,"C",223,0})

cNomArq	 := CriaTrab( aStru305, .T. )
DbUseArea(.T.,,cNomArq,"R05",.T.)
R05->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R05")
R05->(DbSetorder(1))    

//Cria arquivo temporario 306				                                 
aadd(aStru306,{"Chave","C",nTamCOM+nTamBA1,0})
aadd(aStru306,{"R306" ,"C",081,0})

cNomArq	 := CriaTrab( aStru306, .T. )
DbUseArea(.T.,,cNomArq,"R06",.T.)
R06->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R06")
R06->(DbSetorder(1))

//Cria arquivo temporario 307				                                 
aadd(aStru307,{"Chave","C",nTamCOM+nTamBA1,0})
aadd(aStru307,{"R307" ,"C",053,0})

cNomArq	 := CriaTrab( aStru307, .T. )
DbUseArea(.T.,,cNomArq,"R07",.T.)
R07->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R07")
R07->(DbSetorder(1))

//Cria arquivo temporario 308				                                 
aadd(aStru308,{"Chave","C",nTamCOM+nTamBA1,0})
aadd(aStru308,{"R308" ,"C",367,0})

cNomArq	 := CriaTrab( aStru308, .T. )
DbUseArea(.T.,,cNomArq,"R08",.T.)
R08->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R08")
R08->(DbSetorder(1))

//Cria arquivo temporario 309				                                 
aadd(aStru309,{"Chave","C",nTamCOM+nTamBA1,0})
aadd(aStru309,{"R309" ,"C",020,0})

cNomArq	 := CriaTrab( aStru309, .T. )
DbUseArea(.T.,,cNomArq,"R09",.T.)
R09->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R09")
R09->(DbSetorder(1))

//Cria arquivo temporario 310				                                 
aadd(aStru310,{"Chave","C",nTamCOM+nTamBA1,0})
aadd(aStru310,{"R310" ,"C",022,0})

cNomArq	 := CriaTrab( aStru310, .T. )
DbUseArea(.T.,,cNomArq,"R10",.T.)
R10->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R10")
R10->(DbSetorder(1))   

//Cria arquivo temporario 317				                                 
aadd(aStru317,{"R317" ,"C",147,0})
cNomArq	 := CriaTrab( aStru317, .T. )
DbUseArea(.T.,,cNomArq,"R17",.T.)
DbSelectArea("R17")

//Cria arquivo temporario 318				                                 
aadd(aStru318,{"R318" ,"C",137,0})
cNomArq	 := CriaTrab( aStru318, .T. )
DbUseArea(.T.,,cNomArq,"R18",.T.)
DbSelectArea("R18")

//Cria arquivo temporario 319				                                 
aadd(aStru319,{"R319" ,"C",081,0})
cNomArq	 := CriaTrab( aStru319, .T. )
DbUseArea(.T.,,cNomArq,"R19",.T.)
DbSelectArea("R19")

//Setando os indices que serao utilizados										
BA1->(DbGoTop()) 
BTS->(DbSetOrder(1))//BTS_FILIAL + BTS_MATVID
BRP->(DbSetOrder(1))//BRP_FILIAL + BRP_CODIGO
BG9->(DbSetOrder(1))//BG9_FILIAL + BG9_CODINT + BG9_CODIGO + BG9_TIPO
BI3->(DbSetOrder(1))//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO   
BI4->(DbSetOrder(1))//BI4_FILIAL + BI4_CODACO
BI6->(DbSetOrder(1))//BI6_FILIAL + BI6_CODSEG
BA3->(DbSetOrder(1))//BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
BIL->(DbSetOrder(1))//BIL_FILIAL + BIL_CODIGO + BIL_VERSAO + DTOS(BIL_DATINI)
BF7->(DbSetOrder(1))//BF7_FILIAL + BF7_CODORI      
BG3->(DbSetOrder(1))//BG3_FILIAL + BG3_CODBLO
BG1->(DbSetOrder(1))//BG1_FILIAL + BG1_CODBLO + BG1_TIPBLO
BC9->(DbSetOrder(1))//BC9_FILIAL + BC9_CEP
B18->(DbSetOrder(1))//B18_FILIAL + B18_CODIGO
BQC->(DbSetOrder(1))//BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB

If lExistB9B .And. lExistB9C
	B9B->(DbSetOrder(1))//B9B_FILIAL+B9B_CODORI+B9B_CODMUN
	B9C->(DbSetOrder(1))//B9C_FILIAL+B9C_CODORI+B9C_ESTADO
EndIf    

//Pega os registros que teve Alteração Cadastro								
If nTpMov == 3

	//Vou verificar todos os campos que tiveram alteracao						
	cCmpIn := "('"
	For nCmpPTU := 1 To Len(cCmpPTU)	
		If SubStr(cCmpPTU,nCmpPTU,1) == ";"
			cCmpIn += "','"
		Else
			cCmpIn += SubStr(cCmpPTU,nCmpPTU,1)
		EndIf
	Next
	cCmpIn += "')"
EndIf

//Verificar Todos BA1	    													
cSQL := "SELECT BA1.R_E_C_N_O_ RECBA1 "
cSQL += "FROM "+RetSQLName("BA1")+" BA1 WHERE "
cSQL += "BA1_FILIAL = '"+ xFilial('BA1') +"' AND "
cSQL += "BA1_CODINT = '"+ PlsIntPad() +"' AND "
If !Empty(cEmpDe) .And. !Empty(cEmpAte)
	cSQL += "BA1_CODEMP >= '"+ cEmpDe +"' AND " 
	cSQL += "BA1_CODEMP <= '"+ cEmpAte +"' AND " 
	If !Empty(cContDe) .And. !Empty(cContAte)
    	cSQL += "BA1_CONEMP >= '"+ cContDe +"' AND " 
		cSQL += "BA1_CONEMP <= '"+ cContAte +"' AND " 
		If !Empty(cSubConDe) .And. !Empty(cSubConAte)
    		cSQL += "BA1_SUBCON >= '"+ cSubConDe +"' AND " 
			cSQL += "BA1_SUBCON <= '"+ cSubConAte +"' AND " 
		Endif
	Endif
Endif

//Usuario de intercambio eventual nao entra
cSQL += "BA1_CODEMP <> '"+ cCodEmpInt +"' AND " 

//Verifica o tipo de movimentacao                                              
//A = Cadastro Ativo - massa total somente com beneficiarios ativos           
//M = Cadastro Completo - massa total com beneficiarios ativos e excluidos    
//    de todos os períodos já enviados e existentes no cadastro.              
//P = Movimentação Periodica, com inclusoes, alteracoes e exclusoes.          
If nTpMov == 1 //A = Cadastro Ativo
	cSQL += "BA1_MOTBLO = ' ' AND "  
	If !Empty(dDataFim)  
		cSQL += " BA1_DATINC >= '" + dtos(dDataIni) + "' AND "	
		cSQL += " BA1_DATINC <= '" + dtos(dDataFim) + "' AND "	
	EndIf
Endif

//P = Movimentação Periodica
If nTpMov == 3  	
	cSQL  +="((BA1_DATINC >= '" + dtos(dDataIni) + "' AND "
	cSQL  +="BA1_DATINC <= '" + dtos(dDataFim) + "' ) OR "
	cSQL  +="(BA1_DATREP <> ' ' AND "
	cSQL  +="BA1_DATREP >= '" + dtos(dDataIni) + "' AND "
	cSQL  +="BA1_DATREP <= '" + dtos(dDataFim) + "' ) OR "
	cSQL  +="(BA1_DATBLO <> ' ' AND "
	cSQL  +="BA1_DATBLO >= '" + dtos(dDataIni) + "' AND "
	cSQL  +="BA1_DATBLO <= '" + dtos(dDataFim) + "' ) OR "
	
	//Verifica as alteracoes do periodo selecionado								
	cSQL  +=" (BA1.R_E_C_N_O_ IN (SELECT X1.BX1_RECNO FROM " + RetSQLName("BX1") + " X1, " + RetSQLName("BX2") + " X2"
	cSQL  +=" WHERE X1.BX1_FILIAL = '" + xFilial("BX1") + "' AND"	
	cSQL  += " X2.BX2_FILIAL = '" + xFilial("BX2") + "' AND"
	cSQL  += " X1.BX1_ALIAS = 'BA1' AND X1.BX1_TIPO = 'A' AND"
	cSQL  += " X1.BX1_DATA >= '" + DtoS(dDataIni)  + "' AND"
	cSQL  += " X1.BX1_DATA <= '" + DtoS(dDataFim) + "' AND"
	cSQL  += " X2.BX2_CAMPO IN " + cCmpIn + " AND"
	cSQL  += " X1.BX1_SEQUEN = X2.BX2_SEQUEN "
	cSQL  += " AND X1.D_E_L_E_T_ <> '*' AND X2.D_E_L_E_T_ <> '*' ))) AND "
Endif	
cSQL += "BA1.D_E_L_E_T_ <> '*' "
cSQL += "ORDER BY BA1_CODINT, BA1_CODEMP,BA1_MATRIC,BA1_TIPREG "

If ExistBlock( "PL1300QRY" )
	cSQL := ExecBlock( "PL1300QRY", .F., .F., {cSQL} )
EndIf

cSQL := ChangeQuery(cSQL)       
    
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBBA1",.F.,.T.)
TRBBA1->( DbGoTop() )
While !TRBBA1->( EOF() )
	cGeraRCP := '1'
	BA1->(dbGoto(TRBBA1->RECBA1))
	
    lVidaUtlzd := .F.
    lContUtlzd := .F. 
    lUsuRepass := .F.  
    lBenefAlt  := .F.    
    lDepend    := .F.   
	
	//Verificacoes que retiram o usuario do arquivo
	//Usuario de intercambio eventual nao entra                               
	If BA1->BA1_CODEMP $ Alltrim(cDescEmp) 
		TRBBA1->(DbSkip())
		Loop
	EndIf
	   
	cChaCON := BA1->(BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_CONEMP + BA1_VERCON + BA1_SUBCON + BA1_VERSUB)
	cChaBA1 := BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)

	//Verifica se o contrato  ja foi utilizada   
	aAreaR02 := R02->(GetArea())
	R02->(DbGoTop())
	If R02->(DbSeek(cChaCON))
		lContUtlzd := .T.
	EndIf
	RestArea(aAreaR02)
	
	//Verifica se a vida ja foi utilizada                                              
	aAreaR03 := R03->(GetArea())
	R03->(DbGoTop())
	If R03->(DbSeek(cChaCON+cChaBA1))
		lVidaUtlzd := .T.
	EndIf
	RestArea(aAreaR03)
	
	
	//Variaveis relacionadas ao registro R302 - Dados da Empresa Contratante.
	if BG9->(msSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))

		cCD_FILIAL  	:= Strzero(Val(BG9->BG9_FILIAL),3)
		cNM_EMPR_COMP	:= left(BG9->BG9_DESCRI,40)
		cNM_EMPR_ABRE	:= left(BG9->BG9_NREDUZ,18)
	
		if BQC->(msSeek(xFilial('BQC')+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
			cNM_EMPR_COMP			:= left(BQC->BQC_DESCRI,40)
			cNM_EMPR_ABRE			:= left(BQC->BQC_NREDUZ,18)
			If !Empty(BQC->BQC_CNPJ)
				cCD_CNPJ_CEI  		:= StrZero(Val(BQC->BQC_CNPJ),15)
			Else
				cCD_CNPJ_CEI  		:= StrZero(Val(BQC->BQC_CEINSS),15)
			EndIf
			cCD_INSC_EST  		:= Replicate("0",20)
			cDS_END_PRI 			:= PadR(BQC->BQC_LOGRAD,40)
			cDS_END_CPL   		:= PadR(BQC->BQC_COMPLE,20)
			cR2_DS_BAIRRO			:= PadR(BQC->BQC_BAIRRO,30)
			cR2_NR_CEP   			:= StrZero(Val(BQC->BQC_CEP),8)
			cR2_DS_CIDADE			:= left(BQC->BQC_MUN,30)
			cR2_CD_UF				:= BQC->BQC_ESTADO
			cR2_NR_DDD				:= Replicate("0",4)    
			cR2_DT_INCL_UNI		:= dtos(BQC->BQC_DATCON)     
			cR2_DT_EXCL_UNI		:= dtos(BQC->BQC_DATBLO)
			cCD_EMPR_ORI			:= StrZero(Val(BQC->BQC_CODIGO),10)
			cR2_CD_MUNIC			:= StrZero(Val(BQC->BQC_CODMUN),7)		
			cR2_NR_FONE			:= StrZero(Val(RemovChar(Substr(BQC->BQC_TEL,1,9))),9)
			cNR_FAX				:= Replicate("0",9)
			cR2_NR_CONTRATO		:= Padr(BA1->(BA1_SUBCON+BA1_VERSUB),15)
			cNM_FANTASIA_EMPR		:= padr(BQC->BQC_DESCRI,40)
		else
			cNM_EMPR_COMP	:= left(BG9->BG9_DESCRI,40)
			cNM_EMPR_ABRE	:= left(BG9->BG9_NREDUZ,18)
			cCD_CNPJ_CEI  		:= Replicate("0",15)
			cCD_INSC_EST  		:= Replicate("0",20)
			cDS_END_PRI 			:= space(40)
			cDS_END_CPL   		:= space(20)
			cR2_DS_BAIRRO			:= space(30)
			cR2_NR_CEP   			:= Replicate("0",8)
			cR2_DS_CIDADE			:= space(30)
			cR2_CD_UF				:= space(2)
			cR2_NR_DDD				:= Replicate("0",4)     
			cR2_DT_INCL_UNI		:= space(8)     
			cR2_DT_EXCL_UNI		:= space(8)
			cCD_EMPR_ORI			:= StrZero(Val(BA1->BA1_CODEMP),10)
			cR2_CD_MUNIC			:= Replicate("0",7) 
			cR2_NR_FONE			:= Replicate("0",9) 
			cNR_FAX				:= Replicate("0",9)
			cR2_NR_CONTRATO		:= padr(BA1->(BA1_CODINT+BA1_CODEMP),15)
			cNM_FANTASIA_EMPR		:= padr(BG9->BG9_NREDUZ,40)
		endIf
	else
		TRBBA1->(dbSkip())
		loop	
	endIf		
	
	//Variaveis relacionadas ao registro R303 - Dados da Pessoa                   
	BTS->(DbSeek(xFilial("BTS")+BA1->BA1_MATVID))
	
	cNM_BENEF  	:= BTS->BTS_NOMCAR 
	cDT_NASC   	:= Dtos(BA1->BA1_DATNAS)
	   
	//1=Masculino;2=Feminino
	cTP_SEXO   := iif(BA1->BA1_SEXO=="1","M","F")
	cCD_CPF    := Strzero(Val(BA1->BA1_CPFUSR),15)
	
	//Se dependente, vou armazenar as informacoes do titular como endereco        
	aDadosTit := {}                 

	If BA1->BA1_TIPUSU == "D"
		aAreaBA1 := BA1->(GetArea())  
		BA1->(DbSetOrder(1))
		If BA1->(DbSeek(xFilial("BA1")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+"T"))) 
			lDepend := .T.
			Aadd(aDadosTit,Padr(Substr(RemovChar(BA1->BA1_ENDERE),1,40),40))//1  
			Aadd(aDadosTit,Substr(BA1->BA1_NR_END,1,6))         //2
   			Aadd(aDadosTit,Substr(BA1->BA1_COMEND,1,20))        //3
   			Aadd(aDadosTit,Padr(BA1->BA1_BAIRRO,30))            //4
   			Aadd(aDadosTit,Substr(BA1->BA1_MUNICI,1,30))        //5
   			Aadd(aDadosTit,Strzero(Val(BA1->BA1_CODMUN),7))     //6
  			Aadd(aDadosTit,BA1->BA1_CEPUSR)	                    //7
  			Aadd(aDadosTit,Substr(BA1->BA1_ESTADO,1,2))         //8
   			Aadd(aDadosTit,Strzero(Val(BA1->BA1_DDD),4))        //9
  			Aadd(aDadosTit,Replicate("0",4))                    //10
   			Aadd(aDadosTit,Padr(BA1->BA1_EMAIL,40))             //11
 			Aadd(aDadosTit,StrZero(Val(RemovChar(Substr(BA1->BA1_TELEFO,1,9))),9))//12   
		EndIf
		RestArea(aAreaBA1)	
	EndIf
	
	If BTS->(DbSeek(xFilial("BTS")+BA1->BA1_MATVID))
	    cCD_CNS 	:= Padr(BTS->BTS_NRCRNA,15)    
	    cCD_IDENT  	:= Substr(BTS->BTS_CDIDEN,1,30) //Padr(BTS->BTS_DRGUSR,30
		cORGAO_EMI 	:= Substr(BTS->BTS_ORGEMI,1,30) //BTS->BTS_BTS_ORGEM
		cNM_COMPL		:= Substr(AllTrim(BTS->BTS_NOMUSR) + " " + AllTrim(BTS->BTS_SOBRN),1,70)
		cNM_SOCIAL		:= Iif(Empty(BTS->BTS_NOMCAR), Substr(BTS->BTS_NOMRED,1,30),Substr(BTS->BTS_NOMCAR,1,30)) 		

		If !Empty(BTS->BTS_CDPAIS)
			cCD_PAIS   := Substr(BTS->BTS_CDPAIS,1,3)  //BTS->BTS_RGEST  
		Else
			cCD_PAIS   := Space(3)  //BTS->BTS_RGEST  
		EndIf
		If (cPaisLoc == 'BRA' .And. BTS->BTS_NACION == '10') .OR. (cPaisLoc == "URU" .And. BTS->BTS_NACION == '25')
			cID_ESTRANG := 'N'
		ElseIf Empty(BTS->BTS_NACION)
			cID_ESTRANG := Space(1)
		Else	
			cID_ESTRANG := 'S'
		EndIf 
	Else
		cCD_CNS    := Space(25)	
	    cCD_IDENT  := Space(30)
		cORGAO_EMI := Space(30)
		cCD_PAIS   := Space(3)
	EndIf	  
	cNM_MAE    := Substr(BA1->BA1_MAE,1,70)
	Do Case
		Case BA1->BA1_ESTCIV == "C" //Casado(a) 
			cCD_ECIVIL := "M"
	    Case BA1->BA1_ESTCIV == "D" //Divorciado(a)
	    	cCD_ECIVIL := "D"
	    Case BA1->BA1_ESTCIV == "M" //Marital
	    	cCD_ECIVIL := "U"
	    Case BA1->BA1_ESTCIV == "Q" //Desquitado(a) 
	    	cCD_ECIVIL := Space(1)
	    Case BA1->BA1_ESTCIV == "S" //Solteiro(a)
	    	cCD_ECIVIL := "S"
	    Case BA1->BA1_ESTCIV == "V" //Viuvo(a)
	    	cCD_ECIVIL := "W"  
	    OtherWise
	    	cCD_ECIVIL := Space(1)
	 EndCase  
	 
	 //Se BA1 nao preenchido, tenta buscar informacao na BTS
	 If Empty(cCD_ECIVIL)
	 	Do Case
			Case BTS->BTS_ESTCIV == "C" //Casado(a) 
				cCD_ECIVIL := "M"
		    Case BTS->BTS_ESTCIV == "D" //Divorciado(a)
		    	cCD_ECIVIL := "D"
		    Case BTS->BTS_ESTCIV == "M" //Marital
		    	cCD_ECIVIL := Space(1)
		    Case BTS->BTS_ESTCIV == "Q" //Desquitado(a) 
		    	cCD_ECIVIL := Space(1)
		    Case BTS->BTS_ESTCIV == "S" //Solteiro(a)
		    	cCD_ECIVIL := "S"
		    Case BTS->BTS_ESTCIV == "V" //Viuvo(a)
		    	cCD_ECIVIL := "W"  
		    OtherWise
		    	cCD_ECIVIL := Space(1)
  		 EndCase
	 EndIf
	 
	 If lExisPETag
	     cCD_ECIVIL := ExecBlock( "PL1300TAG", .F., .F., {"CD_ECIVIL",BA1->(Recno())} )
     EndIf
     
	 If !Empty(BA1->BA1_PISPAS)
	 	cPIS_PASEP := Strzero(Val(BA1->BA1_PISPAS),11)
	 Else
	 	cPIS_PASEP := Strzero(Val(BTS->BTS_PISPAS),11)
	 EndIf	

	//Variaveis relacionadas ao registro R305 - Complemento cadastral             
	cIND_RESID     := "1"
	cTP_END        := "1"

	cDS_LOGRAD := Padr(Substr(RemovChar(BA1->BA1_ENDERE),1,40),40) 
	If Empty(cDS_LOGRAD) .And. lDepend 
		If !Empty(BTS->BTS_ENDERE)
			cDS_LOGRAD := Padr(Substr(RemovChar(BTS->BTS_ENDERE),1,40),40) 
		Else
			cDS_LOGRAD:= aDadosTit[1]
		Endif	
	EndIf
		 	
	cNR_LOGRAD := Substr(BA1->BA1_NR_END,1,6)
	If Empty(cNR_LOGRAD) .And. lDepend  
		If !Empty(BTS->BTS_NR_END)
			cNR_LOGRAD := Substr(BTS->BTS_NR_END,1,6)
		Else
			cNR_LOGRAD := aDadosTit[2]
		EndIf	
	EndIf   
	
	If Empty(cNR_LOGRAD)
		cNR_LOGRAD := "S/N   "
	Endif
	
	cCOMPL_LOGRAD  := Substr(BA1->BA1_COMEND,1,20)
	If Empty(cCOMPL_LOGRAD) .And. lDepend
		If !Empty(BTS->BTS_COMEND)
	    	cCOMPL_LOGRAD:= Substr(BTS->BTS_COMEND,1,20)
		Else
			cCOMPL_LOGRAD:= aDadosTit[3]
		EndIf	
	EndIf   
	
	cDS_BAIRRO := Padr(BA1->BA1_BAIRRO,30) 
	If Empty(cDS_BAIRRO) .And. lDepend  
   		If !Empty(BTS->BTS_BAIRRO)
			cDS_BAIRRO := Padr(BTS->BTS_BAIRRO,30) 
		Else
			cDS_BAIRRO := aDadosTit[4]
		EndIf	
	EndIf   
	 
	cDS_CIDADE := Substr(BA1->BA1_MUNICI,1,30)
	If Empty(cDS_CIDADE) .And. lDepend
		If !Empty(BTS->BTS_MUNICI)
	    	cDS_CIDADE := Substr(BTS->BTS_MUNICI,1,30)
		Else	
			cDS_CIDADE := aDadosTit[5]
		EndIf	
	EndIf  
	
	cCD_MUNIC := Strzero(Val(BA1->BA1_CODMUN),7) 
	If Empty(cCD_MUNIC) .And. lDepend  
		If !Empty(BTS->BTS_CODMUN)   
			cCD_MUNIC := Strzero(Val(BTS->BTS_CODMUN),7) 
		Else
			cCD_MUNIC := Strzero(Val(aDadosTit[6]),7)
		Endif	
	EndIf  
	
	cNR_CEP := Strzero(Val(BA1->BA1_CEPUSR),8)	
	If Empty(cNR_CEP) .And. lDepend 
		If !Empty(BTS->BTS_CEPUSR)    
	    	cNR_CEP := Strzero(Val(BTS->BTS_CEPUSR),8)	
		Else
			cNR_CEP := Strzero(Val(aDadosTit[7]),8)
		Endif	
	EndIf  
	
	cCD_UF := Substr(BA1->BA1_ESTADO,1,2)  
	If Empty(cCD_UF) .And. lDepend
		If !Empty(BTS->BTS_ESTADO)  
			cCD_UF := Substr(BTS->BTS_ESTADO,1,2)  
		Else
			cCD_UF := aDadosTit[8]
		EndIf	
	EndIf  
	
	cNR_DDD := Strzero(Val(BA1->BA1_DDD),4) 
	If Empty(cNR_DDD) .And. lDepend  
		If !Empty(BTS->BTS_DDD)   
			cNR_DDD := Strzero(Val(BTS->BTS_DDD),4) 
		Else
			cNR_DDD := Strzero(Val(aDadosTit[9]),4) 
		EndIf	
	EndIf  
	
	cNR_RAMAL := Replicate("0",4)       
	If Empty(cNR_RAMAL) .And. lDepend
		cNR_RAMAL := aDadosTit[10]
	EndIf  
	
	cEND_EMAIL := Padr(BA1->BA1_EMAIL,40)
	If Empty(cEND_EMAIL) .And. lDepend   
		If !Empty(BTS->BTS_EMAIL)
			cEND_EMAIL := Padr(BTS->BTS_EMAIL,40)
		Else
			cEND_EMAIL := aDadosTit[11]
		EndIf	
	EndIf  
	
	cNR_FONE := StrZero(Val(RemovChar(Substr(BA1->BA1_TELEFO,1,9))),9)
	If Empty(cNR_FONE) .And. lDepend   
		If !Empty(BTS->BTS_TELEFO)
			cNR_FONE := StrZero(Val(RemovChar(Substr(BTS->BTS_TELEFO,1,9))),9)
		Else
			cNR_FONE := aDadosTit[12]
		EndIf	
	EndIf    
	
	If !Empty(BA1->BA1_CEPUSR)
	    cCepUsr := BA1->BA1_CEPUSR
	ElseIf !Empty(BTS->BTS_CEPUSR)  
		cCepUsr := BTS->BTS_CEPUSR	
	ElseIf lDepend 
		cCepUsr := aDadosTit[7]
	EndIf
	
	cTP_LOGRADOURO := "00"
	If !Empty(cCepUsr) .And. BC9->(DbSeek(xFilial("BC9")+cCepUsr))
		If !Empty(BC9->BC9_TIPLOG) .And. B18->(DbSeek(xFilial("B18")+BC9->BC9_TIPLOG))
	    	cTP_LOGRADOURO := B18->B18_CODEDI 
	    EndIf
	EndIf	

	//Variaveis relacionadas ao registro R306 - Dados Beneficiarios               
	cCD_UNI       := BA1->BA1_CODINT
	cID_BENEF     := BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)
	If BA1->BA1_TIPUSU == "T"
		cIDBENEFTIT := BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)
	Else
	 	BA1->(DbSetOrder(1))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPUSU+BA1_TIPREG+BA1_DIGITO
	 	aAreaBA1 := BA1->(GetArea())
	 	If BA1->(DbSeek(xFilial("BA1")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+"T")))
	 		cIDBENEFTIT := BA1->(BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO)
	 	Else
	 		cIDBENEFTIT := Space(13)
	 	EndIf 
	 	RestArea(aAreaBA1)
	EndIf	
	
	If BRP->(DbSeek(xFilial("BRP")+BA1->BA1_GRAUPA))
		cCD_DEPE  := BRP->BRP_CODPTU
	Else
		cCD_DEPE  := "00"
	EndIf
	cDT_INCL_UNI  := Dtos(BA1->BA1_DATINC)
	cDT_EXCL_UNI  := Dtos(BA1->BA1_DATBLO)
	cID_SIB       := IIf(BA1->BA1_INFSIB=="1","S","N") 
	cNR_PLA_PORT  := IIf(!Empty(BA1->BA1_PLPOR),PadR(BA1->BA1_PLPOR,20),Space(20)) 
	If lRemido .And. lUsaRemd   
		IF BA1->BA1_REMIDO == "1"
			cID_REMIDO:="S"
		Else	
			cID_REMIDO:="N"
		EndIf	
	Else	
		IIF(cCodPEA == BA1->BA1_CODEMP,cID_REMIDO:="S",cID_REMIDO:="N")     
	EndIf
	
	//Variaveis relacionadas ao registro R307 - Dados de Repasse                  
	If (!Empty(BA1->BA1_OPEORI) .And. !Empty(BA1->BA1_OPEDES)) .And. (BA1->BA1_OPEORI <> BA1->BA1_OPEDES)
		cCD_UNI_OR 	:= BA1->BA1_OPEORI
		cCD_UNI_DE 	:= BA1->BA1_OPEDES
		cDT_INI_RE 	:= Dtos(BA1->BA1_DATREP)
		cDT_FIM_RE 	:= Space(8) 
		CD_UNI_DES 	:= SubStr(BA1->BA1_MATANT,1,4)
		ID_BENEF_DES	:= SubStr(BA1->BA1_MATANT,5,13)   
		If BI3->(DbSeek(xFilial("BI3")+cChvProduto))   
			If Alltrim(BI3->BI3_MODPAG) == "1"
				cTP_REPASS := "P"
			Else
				cTP_REPASS := "C"
			EndIf	
		Else
			cTP_REPASS := Space(1)
		EndIf 
		lUsuRepass := .T.
	EndIf 
	
	//Variaveis relacionadas ao registro R308 - Dados do Plano                    
	If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
		cNM_CONTR := Substr(BG9->BG9_DESCRI,1,40)
	Else
		cNM_CONTR := Space(40)
	EndIf  

    If Empty(BA1->BA1_CODPLA)
    	If BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
    		cChvProduto := BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)
    	EndIf
    Else
    	cChvProduto := BA1->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)
    EndIf   
    
    If BI3->(DbSeek(xFilial("BI3")+cChvProduto)) 
    
    	//Vou definir o usuario na contagem de beneficiarios
    	Contagem(cAno,cMes,@nPF_CO_LOC,@nPF_PP_LOC,@nPJ_CO_LOC,@nPJ_PP_LOC,@nPF_REP_CO,@nPF_REP_PP,@nPJ_REP_CO,@nPJ_REP_PP,@nPF_REC_CO,@nPF_REC_PP,@nPJ_REC_CO,@nPJ_REC_PP)   
    	
    	If BIL->(DbSeek(xFilial("BIL")+BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)))
    		cDT_INIVIG := DtoS(BIL->BIL_DATINI)
			cDT_FIMVIG := DtoS(BIL->BIL_DATFIN)
		Else
			cDT_INIVIG := Space(8)
			cDT_FIMVIG := Space(8)
		EndIf	                             
		
		If BF7->(DbSeek(xFilial("BF7")+BI3->BI3_ABRANG))
			cTP_ABRANG := BF7->BF7_CODEDI	
		Else
			cTP_ABRANG := "0"
		EndIf 
		
		cTP_NATURE := BI3->BI3_NATJCO  
		  
        If BI4->(DbSeek(xFilial("BI4")+BI3->BI3_CODACO))
        	Do Case
        		Case BI4->BI4_CODEDI == "1"//Apartamento(Individual)
        			cTP_ACOMOD := Padr("B",2)
        		Case BI4->BI4_CODEDI == "2"//Enfermaria(Coletiva) 
        			cTP_ACOMOD := Padr("A",2)   
       			Case BI4->BI4_CODEDI == "4"//Ambulatorial
        			cTP_ACOMOD := Padr("C",2)
        		Otherwise
        		    cTP_ACOMOD := Space(2)
        	EndCase
        Else
        	cTP_ACOMOD := Space(2)
        EndIf
        
       	Do Case
       		Case BI3->BI3_APOSRG == "0" //Plano nao regulamentado
       			cID_REG_PL := "2"
       		Case BI3->BI3_APOSRG == "1" //Plano regulamentado
       			cID_REG_PL := "1" 	  
        	Case BI3->BI3_APOSRG == "2" //Plano regulamentado
       			cID_REG_PL := "3" 	  
       		Otherwise
       			cID_REG_PL := "0" 	
       	EndCase	 
       	
       	cREG_PLANO := Padr(BI3->BI3_SUSEP,20) 
       	If Empty(cREG_PLANO) .And. BI3->BI3_APOSRG <> "1"
       		cREG_PLANO := Padr(BI3->BI3_SCPA,20) 
       	EndIf
       	
       	If BI6->(DbSeek(xFilial("BI6")+BI3->BI3_CODSEG))
       		cSEG_PLANO := Strzero(Val(BI6->BI6_CODEDI),2)	
       	Else
       		cSEG_PLANO := "00"	
       	EndIf  
       	
       	//Por algum motivo o Inicializador Padrão do campo BI3_REDREF está como 1 na base dos clientes.
       	If !Empty(BI3->BI3_REDREF) .And. AllTrim(BI3->BI3_REDREF) <> "1"
       		cCD_REDE := BI3->BI3_REDREF  
       	Else
       	 	cCD_REDE := Substr(BI3->BI3_REDEDI,1,4) 
       	EndIf
       	
       	cNM_REDE := Substr(BI3->BI3_RRFDES,1,40)
     
	    cVIA_CARTAO := Strzero(BA1->BA1_VIACAR,2)
	    cDT_VAL_CAR := Dtos(BA1->BA1_DTVLCR)       
	    cTP_CONTRAT := IIf(Alltrim(BI3->BI3_MODPAG) == "1","1","2")  
    
	    If !Empty(BA1->BA1_MOTBLO)
	    	Do Case
	    		Case BA1->BA1_CONSID == "U"
	    			If BG3->(DbSeek(xFilial("BG3")+BA1->BA1_MOTBLO))
	    				cMOTIVO_EXC := BG3->BG3_CODEDI 
	    			EndIf 
	    		Case BA1->BA1_CONSID == "F"	
	    			If BG1->(DbSeek(xFilial("BG1")+BA1->BA1_MOTBLO))
	    				cMOTIVO_EXC := BG1->BG1_CODEDI 
	    			EndIf 
	    		Case BA1->BA1_CONSID == "S"	
	    			If BQU->(DbSeek(xFilial("BQU")+BA1->BA1_MOTBLO))
	    				cMOTIVO_EXC := BQU->BQU_CODEDI 
	    			EndIf 	
	    		Otherwise
	    		 	cMOTIVO_EXC := "00"
	    	EndCase
	    Else
	    	cMOTIVO_EXC := "00"
	    EndIf   
                
        If !Empty(BA1->BA1_DATCPT)
    		cID_CPT      := "S"
			cDT_FIM_CPT  := CHKCPT()
			
			If Empty(cDT_FIM_CPT)
				cDT_FIM_CPT:= dTos(BA1->BA1_DATCPT)
			EndIf
		Else
	  		cID_CPT      := "N"
			cDT_FIM_CPT  := space(8)
		EndIf
		
		cCD_LCAT 	:= Strzero(Val(BI3->BI3_LATEDI),4)
		If AllTrim(BQC->BQC_SEASPL) ="N"
			cNM_ADM_BEN	:= space(40)
		Else
			cNM_ADM_BEN	:= left(BQC->BQC_SEASPL,40)			
		EndIf
		cNM_PRODUTO := Substr(BI3->BI3_DESCRI,1,60)       
		
		if BQC->(msSeek(xFilial('BQC')+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
			cRAZ_SOC_ADM_BENEF 	:= left(BQC->BQC_RAZSBE,40)
			cNR_CONTRATO 		:= Padr(BQC->(BQC_NUMCON+BQC_VERCON),15)
			cDT_CONTR_PLANO		:= dtos(BQC->BQC_DATCON)
		else
			cRAZ_SOC_ADM_BENEF 	:= space(40)
			cNR_CONTRATO 		:= padr(BA1->(BA1_CODINT+BA1_CODEMP),15)
			cDT_CONTR_PLANO		:= dtos(BA1->BA1_DATINC)
		endIf	 

	Else
    	Conout("PLSUA1300 -> Não encontrado produto BI3 para a chave: "+cChvProduto)
    EndIf   
	
	//Variaveis relacionadas ao registro R309 - Abrangencia                       
	If BI3->(DbSeek(xFilial("BI3")+cChvProduto)) .And. !Empty(BI3->BI3_ABRANG) 
	    aVetAbrang := {}

	    If BF7->(DbSeek(xFilial("BF7")+BI3->BI3_ABRANG))
			If BF7->BF7_CODEDI == "4"//Regional B - Grupo de Municípios
				If B9B->(DbSeek(xFilial("B9B")+BF7->BF7_CODORI))
			    	While xFilial("B9B")+BF7->BF7_CODORI  == xFilial("B9B")+B9B->B9B_CODORI .And. !B9B->(Eof())
			    		Aadd(aVetAbrang,{Space(2),Strzero(Val(Alltrim(B9B->B9B_CODMUN)),7)})
			    		B9B->(DbSkip())
			    	EndDo
			    EndIf
			ElseIf BF7->BF7_CODEDI == "2" //Regional A - Grupo de Estados 	  
				If B9C->(DbSeek(xFilial("B9C")+BF7->BF7_CODORI))
			    	While xFilial("B9C")+BF7->BF7_CODORI  == xFilial("B9C")+B9C->B9C_CODORI .And. !B9C->(Eof())
			    		Aadd(aVetAbrang,{B9C->B9C_ESTADO,Replicate("0",7)})
			    		B9C->(DbSkip())
			    	EndDo
			    EndIf
			EndIf   
		EndIf
	EndIf
	
	//Variaveis relacionadas ao registro R310 - Carencias Beneficiarios           
	aVetCarenc := {}
	aRetCarenc := PLSCLACAR(BA1->BA1_CODINT,BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),/*dDataBase*/)
	
	If Len(aRetCarenc) > 0 .And. aRetCarenc[1]
		For nCont := 1 to len(aRetCarenc[2])
			If Len(aRetCarenc[2][nCont]) > 7 .And. !aRetCarenc[2][nCont][5] 
				If !Empty(aRetCarenc[2][nCont][8])
					Aadd(aVetCarenc,{aRetCarenc[2][nCont][8],Dtos(aRetCarenc[2][nCont][3])})
				Endif	
			Endif	
		Next    
	Endif
	
	//Gravacao dos registros no arquivo temporario 		
	//Grava R302 do arquivo temporario...
	If BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB))) .AND. BA3->BA3_TIPOUS <> '1'						                 
		cGeraRCP := '0'
	EndIf
	
		
	cR302 := Space(8)						  // 01 Sequencial
	cR302 += Space(3)						  // 02 Tipo de Registro  
	cR302 += cCD_FILIAL						  // 03 Código da filial da empresa.
	cR302 += cNM_EMPR_COMP					  // 04 Nome completo da Empresa (Razão Social) 
	cR302 += cNM_EMPR_ABRE                    // 05 Nome da Empresa Abreviado. 
	cR302 += cCD_CNPJ_CEI                     // 06 Código do CNPJ ou CEI (Cadastro Especial INSS) 
	cR302 += cCD_INSC_EST                     // 07 Código da inscrição estadual.
	cR302 += cDS_END_PRI                      // 08 Descrição do endereço principal. 
	cR302 += cDS_END_CPL                      // 09 Descrição complementar do endereço. 
	cR302 += cR2_DS_BAIRRO                    // 10 Descrição do bairro. 
	cR302 += cR2_NR_CEP                       // 11 Número do CEP. 
	cR302 += cR2_DS_CIDADE                    // 12 Descrição da Cidade. 
	cR302 += cR2_CD_UF                        // 13 Código da Unidade Federativa. 
	cR302 += cR2_NR_DDD                       // 14 Número do DDD. 
	cR302 += space(8) 						  // 15 Reservado para o futuro. 
	cR302 += space(8) 						  // 16 Reservado para o futuro. 
	cR302 += cR2_DT_INCL_UNI                  // 17 Data de inclusão na Unimed.  
	cR302 += cR2_DT_EXCL_UNI                  // 18 Data de exclusão na Unimed. 
	cR302 += cCD_EMPR_ORI                     // 19 Código da Empresa na Origem
	cR302 += cR2_CD_MUNIC                     // 20 Código do Município, conforme codificação do IBGE. N
	cR302 += cR2_NR_FONE                      // 21 Número do telefone. 
	cR302 += cNR_FAX                          // 22 Número do fax-símile. 
	cR302 += cR2_NR_CONTRATO                  // 23 Número do contrato
	cR302 += cNM_FANTASIA_EMPR                // 24 Nome fantasia da Empresa 
	if !lContUtlzd
		R02->(recLock("R02",.T.))
	    	R02->Chave 	:= cChaCON
			R02->R302  	:= cR302	
			R02->GeraRCP	:= cGeraRCP			
		R02->(msUnlock())  
		If cGeraRCP == '0'
			nReg302 ++
		EndIf
	endIf
	
	
	//Grava R303 do arquivo temporario...						                 
	cR303 := Space(8)						  		// 01 Sequencial
	cR303 += Space(3)						  		// 02 Tipo de Registro  
	cR303 += PadR(cNM_BENEF,25)					// 03 Nome do Beneficiário
	cR303 += cDT_NASC						  		// 04 Data de Nascimento do Beneficiário.
	cR303 += cTP_SEXO                         // 05 Sexo do Beneficiário.
	cR303 += cCD_CPF                          // 06 Codigo do CPF
	cR303 += cCD_IDENT                        // 07 Carteira de Identidade
	cR303 += cORGAO_EMI                       // 08 Orgao Emissor da carteira
	cR303 += cCD_PAIS                         // 09 Código do país emissor da carteira
	cR303 += cCD_CNS                          // 10 Cartão Nacional de Saúde
	cR303 += Space(25)                        // 11 Reservado
	cR303 += cCD_ECIVIL                       // 12 Código do Estado Civil
	cR303 += cPIS_PASEP                       // 13 Número do PIS/PASEP
	cR303 += cCD_MUNIC                        // 14 Código do Município da Naturalidade do Beneficiário, conforme codificação do IBGE.
	cR303 += PadR(cNM_SOCIAL,70)              // 15 Nome Social do Beneficiário
	cR303 += PadR(cNM_COMPL,70)               // 16 Nome Completo do Beneficiário
	cR303 += cNM_MAE             				// 17 Nome da Mãe do Beneficiário
	cR303 += PadR(cID_ESTRANG,1)              // 18 Verifica se o Beneficiario é estrangeiro

	If !lVidaUtlzd
		R03->(Reclock("R03",.T.))
	    R03->Chave := cChaCON+cChaBA1
		R03->R303  := cR303
		R03->(MsUnlock())  
		nReg303 ++
	EndIf

	//Grava R305 do arquivo temporario...						                 
	cR305 := Space(8)						  // 01 Sequencial
	cR305 += Space(3)						  // 02 Tipo de Registro
	cR305 += cIND_RESID                       // 03 Indica se a residência é no Brasil ou Exterior
	cR305 += cTP_END                          // 04 Tipo de Endereço
	cR305 += cDS_LOGRAD                       // 05 Descrição do logradouro
	cR305 += cNR_LOGRAD                       // 06 Número do Logradouro
	cR305 += cCOMPL_LOGRAD                    // 07 Complemento do Logradouro
	cR305 += cDS_BAIRRO	                      // 08 Descrição do bairro
	cR305 += cDS_CIDADE                       // 09 Descrição da Cidade
	cR305 += cCD_MUNIC                        // 10 Código do Município de Residência, conforme codificação do IBGE.
	cR305 += cNR_CEP			              // 11 Número de Endereçamento Postal - CEP
	cR305 += cCD_UF                           // 12 Código da Unidade Federativa
	cR305 += cNR_DDD			              // 13 Número do DDD
	cR305 += Space(8)                         // 14 Reservado para o futuro.
	cR305 += cNR_RAMAL			              // 15  Número do ramal 
	cR305 += cEND_EMAIL                       // 16 Endereço de e-mail
	cR305 += cNR_FONE			              // 17 Número do telefone
	cR305 += cTP_LOGRADOURO                   // 18 Tipo de logradouro
	
	If !lVidaUtlzd
		R05->(Reclock("R05",.T.))
	    R05->Chave := cChaCON+cChaBA1
		R05->R305  := cR305
		R05->(MsUnlock())
		nReg305 ++  
	EndIf
	
	//Grava R306 do arquivo temporario...						                 
	cR306 := Space(8)						   // 01 Sequencial
	cR306 += Space(3)						   // 02 Tipo de Registro
	cR306 += cCD_UNI                           // 03 Código da Unimed     
	cR306 += cID_BENEF                         // 04 Código de Identificação do Beneficiário,
	cR306 += cIDBENEFTIT                       // 05 Identificação do titular na origem.
	cR306 += cCD_DEPE                          // 06 Código da Dependência do Beneficiário.
	cR306 += cDT_INCL_UNI                      // 07 Data de inclusão na Unimed.
	cR306 += cDT_EXCL_UNI                      // 08 Data de exclusão na Unimed.
	cR306 += cID_SIB                           // 09 Indica se beneficiário consta no SIB
	cR306 += cNR_PLA_PORT                      // 10 Número do Código do Plano de Origem (portabilidade)
	cR306 += cID_REMIDO                        // 01 Indica se o beneficiário é remido 
	
	R06->(Reclock("R06",.T.))
    R06->Chave := cChaCON+cChaBA1
	R06->R306  := cR306
	R06->(MsUnlock())    
	nReg306 ++
	
	//Grava R307 do arquivo temporario...						                 
	If lUsuRepass
		cR307 := Space(8)						   		// 01 Sequencial
		cR307 += Space(3)						   		// 02 Tipo de Registro
		cR307 += cCD_UNI_OR                    	// 03 Código da Unimed de Origem do Beneficiário
		cR307 += cCD_UNI_DE                    	// 04 Código da Unimed de Destino do Beneficiário
		cR307 += cTP_REPASS                   		// 05 Tipo de Repasse
		cR307 += cDT_INI_RE                    	// 07 Data do início do repasse
		cR307 += cDT_FIM_RE                	   	// 08 Data do fim do repasse
		cR307 += CD_UNI_DES                    	// 09 Codigo da Carteira Unimed Destino do Repasse
		cR307 += ID_BENEF_DES             			// 10 Codigo de Identificacao na Carteira do Beneficiario na Unimed Destino
		
		R07->(Reclock("R07",.T.))
	   	R07->Chave := cChaCON+cChaBA1
		R07->R307  := cR307
		R07->(MsUnlock())    
		nReg307 ++ 
	EndIf
	
	//Grava R308 do arquivo temporario...						                 
	cR308 := Space(8)						   		// 01 Sequencial
	cR308 += Space(3)						   		// 02 Tipo de Registro
	cR308 += cNM_CONTR                      	// 03 Nome do Contratante 
	cR308 += cDT_INIVIG                        // 04 Data de início de vigência
	cR308 += cDT_FIMVIG                        // 05 Data de fim de vigência
	cR308 += Space(40)                         // 06 Reservado para o futuro
	cR308 += cTP_ABRANG                        // 07 Abrangência do plano.
	cR308 += cTP_NATURE                        // 08 Natureza jurídica da contratação.
	cR308 += cTP_ACOMOD                        // 09 Tipo de acomodação.
	cR308 += cID_REG_PL                        // 10 Indicador do Registro do Plano na ANS
	cR308 += cREG_PLANO                        // 11 Número do Registro do Plano na ANS ou Código de Identificação no Sistema de Cadastro de Planos
	cR308 += cSEG_PLANO                        // 12 Segmentação do Plano
	cR308 += cCD_REDE                          // 13 Código da rede referenciada
	cR308 += cNM_REDE                          // 14 Descrição da Rede
	cR308 += cVIA_CARTAO                       // 15 Via do Cartão
	cR308 += cDT_VAL_CAR                       // 16 Data de validade da Carteira
	cR308 += cCD_LCAT                          // 17 Código do Local de Atendimento
	cR308 += cID_CPT                           // 18 Indicação de existência de Cobertura Parcial Temporária
	cR308 += cDT_FIM_CPT                       // 19 Data Final da Cobertura Parcial Temporária
	cR308 += cTP_CONTRAT                       // 20 Tipo de Contrato
	cR308 += cMOTIVO_EXC                       // 21 Motivo de exclusão  
	cR308 += cNM_ADM_BEN					   		// 22 Nome fantasia da administradora de benefícios
	cR308 += cNM_PRODUTO					   		// 23 Nome do Produto (Plano) 
	cR308 += cRAZ_SOC_ADM_BENEF				   	// 24 Razão social da administradora de beneficios
	cR308 += cNR_CONTRATO				  	   	// 25 Número do contrato/apólice
	cR308 += cDT_CONTR_PLANO				   		// 26 Data da contratação do plano de saúde 
	
	R08->(Reclock("R08",.T.))
    R08->Chave := cChaCON+cChaBA1
	R08->R308  := cR308
	R08->(MsUnlock())    
	nReg308 ++
	
	//Grava R309 do arquivo temporario...						                 
	If len(aVetAbrang) > 0
		For nCont := 1 to len(aVetAbrang)	
			cR309 := Space(8)						   // 01 Sequencial
			cR309 += Space(3)						   // 02 Tipo de Registro
			cR309 += aVetAbrang[nCont][2]             // 03 Código do Município que faz parte do Grupo de Munícipios, conforme codificação do IBGE.
			cR309 += aVetAbrang[nCont][1]             // 04 Código da Unidade Federativa
			
			R09->(Reclock("R09",.T.))
	    	R09->Chave := cChaCON+cChaBA1
			R09->R309  := cR309
			R09->(MsUnlock())    
			nReg309 ++
		Next    
	Endif
	
	//Grava R310 do arquivo temporario...						                 
	If len(aVetCarenc) > 0
		For nCont := 1 to len(aVetCarenc)	
			cR310 := Space(8)						  // 01 Sequencial
			cR310 += Space(3)						  // 02 Tipo de Registro
			cR310 += aVetCarenc[nCont][1]             // 03 Tipo da Cobertura
			cR310 += aVetCarenc[nCont][2]             // 04 Data final da carência para a cobertura
			
			R10->(Reclock("R10",.T.))
	    	R10->Chave := cChaCON+cChaBA1
			R10->R310  := cR310
			R10->(MsUnlock())    
			nReg310 ++
		Next
	Endif


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R317 do arquivo temporario...						                 	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
	If BA0->(FieldPos("BA0_AUTGES")) == 0   
		MsgInfo('Para Exportação do PTUA1300 Versão 7.0 é necessario a aplicação do Update: UPDPLSHD  Verifique sua Documentação!')
		Return
	Else	
		If BA0->(dbSeek(xFilial('BA0') + cUniOri)) .AND. BA0->BA0_AUTGES == '1'
			cCD_CNPJ   	:= BA0->BA0_CGC
	 		cCD_AUT_GEST	:= BA0->BA0_SUSEP
		
			cR317 := Space(8)						   	// 01 Sequencial
			cR317 += Space(3)						   	// 02 Tipo de Registro
			cR317 += Space(4)             			// 03 Codigo da Unimed
			cR317 += PadR(cID_BENEF,13)           	// 04 Id do Benefiario
			cR317 += PadR(cNM_COMPL,70)				// 05 Nome do Beneficiario
			cR317 += PadR(cDT_NASC,8) 				// 06 Data de Nascimento do Beneficiario
			cR317 += PadR(cTP_SEXO,1)				// 07 Sexo do Beneficiario
			cR317 += PadR(cCD_CNS,15) 				// 08 Cartão Nacional de Saúde
			cR317 += PadR(cCD_CNPJ,15)				// 09 Codigo do CNPJ
			cR317 += PadR(cCD_AUT_GEST,10)			// 10 Codigo da Autogestao junto a ANS
			
			R17->(Reclock("R17",.T.))
			R17->R317  := cR317
			R17->(MsUnlock())    
			nReg317 ++
		EndIf
	EndIf
	TRBBA1->(dbSkip())
EndDo

TRBBA1->(dbCloseArea())	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R318 do arquivo temporario...						                 	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		
	cR318 := Space(8)						   	// 01 Sequencial
	cR318 += Space(3)						   	// 02 Tipo de Registro
	cR318 += Space(4)             			// 03 Ano de Referencia
	cR318 += Space(2)             			// 04 Mes de Referencia
	cR318 += Strzero(nPF_CO_LOC,10)			// 05 Numero de Beneficiarios ativos Pessoa Fisica com contrato em Custo Operacional não repassado
	cR318 += Strzero(nPF_PP_LOC,10)			// 06 Numero de Beneficiarios ativos Pessoa Fisica com contrato em Pré Pagamento não repassado
	cR318 += Strzero(nPJ_CO_LOC,10)			// 07 Numero de Beneficiarios ativos Pessoa Juridica com contrato em Custo Operacional não repassado
	cR318 += Strzero(nPJ_PP_LOC,10)			// 08 Numero de Beneficiarios ativos Pessoa Juridica com contrato em Pre Pagamento nao repassado
	cR318 += Strzero(nPF_REP_CO,10)			// 09 Numero de Beneficiarios ativos Pessoa Fisica com contrato em Custo Operacional repassados para outra Unimed
	cR318 += Strzero(nPF_REP_PP,10)			// 10 Numero de Beneficiarios ativos Pessoa Fisica com contrato em Pre Pagamento para outra Unimed
	cR318 += Strzero(nPJ_REP_CO,10)			// 11 Numero de Beneficiarios ativos Pessoa Juridica com contrato em Custo operacional para outra Unimed
	cR318 += Strzero(nPJ_REP_PP,10)			// 12 Numero de Beneficiarios ativos Pessoa Juridica com contrato em Pre Pagamento para outra Unimed
	cR318 += Strzero(nPF_REC_CO,10)  		// 13 Numero de Beneficiarios ativos Pessoa Fisica recebidos de outra Unimed em Custo Operacional
	cR318 += Strzero(nPF_REC_PP,10)   		// 14 Numero de Beneficiarios ativos Pessoa Fisica recebidos de outra Unimed em Pre Pagamento            
	cR318 += Strzero(nPJ_REC_CO,10)   		// 15 Numero de Beneficiarios ativos Pessoa Juridica recebidos de outra Unimed em Custo operacional     
	cR318 += Strzero(nPJ_REC_PP,10)   		// 16 Numero de Beneficiarios ativos Pessoa Juridica recebidos de outra Unimed em Pre Pagamento      
	
	R18->(Reclock("R18",.T.))
	R18->R318  := cR318
	R18->(MsUnlock())    
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava R319 do arquivo temporario...						                 	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
	If BA0->(dbSeek(xFilial('BA0') + PlsIntPad()))	
		cCD_CNPJ   	:= BA0->BA0_CGC
 		cCD_AUT_GEST	:= BA0->BA0_SUSEP
	EndIf
	
	cR319 := Space(8)						   			// 01 Sequencial
	cR319 += Space(3)						   			// 02 Tipo de Registro
	cR319 += PadL(cValToChar(nReg302),7,"0")		// 03 Quantidade total do registro R302
	cR319 += PadL(cValToChar(nReg303),7,"0")     	// 04 Quantidade total do registro R303
	cR319 += PadL(cValToChar(nReg304),7,"0")		// 05 Quantidade total do registro R304
	cR319 += PadL(cValToChar(nReg305),7,"0")		// 06 Quantidade total do registro R305
	cR319 += PadL(cValToChar(nReg306),7,"0")		// 07 Quantidade total do registro R306
	cR319 += PadL(cValToChar(nReg307),7,"0")		// 08 Quantidade total do registro R307
	cR319 += PadL(cValToChar(nReg308),7,"0")		// 09 Quantidade total do registro R308
	cR319 += PadL(cValToChar(nReg309),7,"0")		// 10 Quantidade total do registro R309
	cR319 += PadL(cValToChar(nReg310),7,"0")		// 09 Quantidade total do registro R310
	cR319 += PadL(cValToChar(nReg317),7,"0")		// 10 Quantidade total do registro R317
			
	R19->(Reclock("R19",.T.))
	R19->R319  := cR319
	R19->(MsUnlock())    
//Ajusta o ponteiro dos arquivos temporarios
R02->(DbGoTop())
R03->(DbGoTop())     
R05->(DbGoTop())      
R06->(DbGoTop())
R07->(DbGoTop())
R08->(DbGoTop())
R09->(DbGoTop())
R10->(DbGoTop())
R17->(DbGoTop())
R18->(DbGoTop())
R19->(DbGoTop())
//Verifica o nome que o arquivo sera gerado   								
cContA1300 := GetNewPar("MV_PT1300C","")     
If Substr(cContA1300,1,8) == Dtos(dDataBase)
	nCont1300 := Val(Substr(cContA1300,9,1))  
	If nCont1300 == 9
		cContA1300 := Dtos(dDataBase)+"1"
	Else
		nCont1300 ++ 
		cContA1300 := Dtos(dDataBase)+cValToChar(nCont1300)
	EndIf	 
Else
	cContA1300 := Dtos(dDataBase)+"1" 
EndIf
cArqNom := "CN"+Substr(Dtos(dDataBase),7,2)+Substr(Dtos(dDataBase),5,2)+Substr(Dtos(dDataBase),3,2)+Substr(cContA1300,9,1)+"."+Substr(cUniOri,2,3)

//Gera o arquivo A1300														
PlsPTU(PadR(cCodLay, 6),cArqNom,cDirNov,.F.)     

//Registra no parametro MV_PT1300C a numeracao utilizada 					
If SX6->(DbSeek(xFilial("SX6")+"MV_PT1300C")) .Or. SX6->(DbSeek(Space(len(SX6->X6_FIL))+"MV_PT1300C"))
   SX6->(RecLock("SX6",.F.))
   SX6->X6_CONTEUD := cContA1300
   SX6->(MsUnLock())
EndIf

MsgInfo("Arquivo gerado: "+Alltrim(cDirNov)+cArqNom)    

//Fecha arquivo temporario...
                                              
R02->(dbCloseArea())
R03->(dbCloseArea())
R05->(dbCloseArea())
R06->(dbCloseArea())
R07->(dbCloseArea())
R08->(dbCloseArea())
R09->(dbCloseArea())
R10->(dbCloseArea())
R17->(dbCloseArea())
R18->(dbCloseArea())
R19->(dbCloseArea())
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CriaSX1  ³ Autor ³ Microsiga             ³ Data ³ 06/05/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza perguntas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CriaSX1()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaSX1(cPerg)    

SX1->(DbSetOrder(1))  
cPerg := cPerg+Space(len(SX1->X1_GRUPO)-len(cPerg))

If !SX1->(Dbseek(cPerg+'15'))
	
		SX1->(DbGoTop())
		If SX1->(Dbseek(cPerg))
			While !Eof() .And. Alltrim(SX1->X1_GRUPO) == Alltrim(cPerg)
				SX1->(RecLock("SX1",.F.))
				SX1->(DbDelete())
				SX1->(MsUnLock())
				SX1->(Dbskip())
			Enddo
		Endif
	
		PutSx1(cPerg,"01","Layout PTU A1300		","","","mv_ch1","C",06,0,0,"C","",""										,"","","mv_par01","","","","","","","","","","","","","","","","", {"Informar o Layout para a geraçõa do arquivo"}, {}, {}, "")
		PutSx1(cPerg,"02","Unimed Origem   		","","","mv_ch2","C",04,0,0,"G","",IIf(PlsGetVersao() >= 8,"B39PLS","B39"),"","","mv_par02","","","","","","","","","","","","","","","","", {"Informar a Unimed de Origem"}, {}, {}, "")
		PutSx1(cPerg,"03","Unimed Destino  		","","","mv_ch3","C",04,0,0,"G","",IIf(PlsGetVersao() >= 8,"B39PLS","B39"),"","","mv_par03","","","","","","","","","","","","","","","","", {"Informar a Unimed de Destino"}, {}, {}, "")
		PutSx1(cPerg,"04","Tipo de Movimentacao ","","","mv_ch4","N",01,0,0,"C","",""										,"","","mv_par04","Cadastro Ativo","","","","Cadastro Compl.","","","Mov. Periódica","","","","","","","","", {"Informe o tipo de movimentacao"}, {}, {}, "")
		PutSx1(cPerg,"05","Data Inicial         ","","","mv_ch5","D",08,0,0,"G","",	""									,"","","mv_par05","","","","","","","","","","","","","","","","", {"Informar a data inicial."}, {}, {}, "")
		PutSx1(cPerg,"06","Data Final           ","","","mv_ch6","D",08,0,0,"G","",""										,"","","mv_par06","","","","","","","","","","","","","","","","", {"Informar a dat de bloqueio Final"}, {}, {}, "")
       PutSx1(cPerg,"07","Diretório de Gravação","","","mv_ch7","C",50,0,0,"G","",""										,"","","mv_par07","","","","","","","","","","","","","","","","", {"Informar o diretório aonde será gravado o arquivo"}, {}, {}, "")
		PutSx1(cPerg,"08","Ano Ref. Contagem	","","","mv_ch8","C",04,0,0,"G","",""                                      ,"","","mv_par08","","","","","","","","","","","","","","","","", {"Informar o ano referencia para contagem."}, {}, {}, "")
		PutSx1(cPerg,"09","Mês Ref. Contagem    ","","","mv_ch9","C",02,0,0,"G","",""                                      ,"","","mv_par09","","","","","","","","","","","","","","","","", {"Informar o mês referencia para contagem."}, {}, {}, "")
		PutSx1(cPerg,"10","Grupo/empresa De ?	","","","mv_chA","C",04,0,0,"G","","B7APLS"                                ,"","","mv_par10","","","","","","","","","","","","","","","","", {"Informar o Grupo Empresa"}, {}, {}, "")
		PutSx1(cPerg,"11","Grupo/empresa Ate ?	","","","mv_chB","C",04,0,0,"G","","B7APLS"                                ,"","","mv_par11","","","","","","","","","","","","","","","","", {"Informar o Grupo Empresa"}, {}, {}, "")
		PutSx1(cPerg,"12", "Contrato De ? 		","","","mv_chC","C",12,0,2,"G","","B7BPLS"								   ,"","","mv_par12","","","","","","","","","","","","","","","","", {"Informar o Contrato"}, {}, {}, "")
		PutSx1(cPerg,"13", "Contrato Ate ? 		","","","mv_chD","C",12,0,2,"G","","B7BPLS"								   ,"","","mv_par13","","","","","","","","","","","","","","","","", {"Informar o Contrato"}, {}, {}, "")
		PutSx1(cPerg,"14", "SubContrato De ? 	","","","mv_chE","C",09,0,2,"G","","B7CPLS"								   ,"","","mv_par14","","","","","","","","","","","","","","","","",{"Informar o SubContrato"}, {}, {}, "")
		PutSx1(cPerg,"15", "SubContrato De ? 	","","","mv_chF","C",09,0,2  ,"G","","B7CPLS"								   ,"","","mv_par15","","","","","","","","","","","","","","","","",{"Informar o SubContrato"}, {}, {}, "")
EndIf  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RemovChar ³ Autor ³ Microsiga             ³ Data ³ 06/05/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Remove caracteres especiais                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RemovChar()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RemovChar(cText)
cText := StrTran(cText,"-","")    		
cText := StrTran(cText,"'","")
cText := StrTran(cText,'"',"")
cText := StrTran(cText,"!","")
cText := StrTran(cText,"@","")  
cText := StrTran(cText,"#","")
cText := StrTran(cText,"$","")
cText := StrTran(cText,"%","")
cText := StrTran(cText,"¨","")
cText := StrTran(cText,"&","")
cText := StrTran(cText,"*","")
cText := StrTran(cText,"(","")
cText := StrTran(cText,")","")
cText := StrTran(cText,"_","")
cText := StrTran(cText,"=","")
cText := StrTran(cText,"+","")
cText := StrTran(cText,"´","")
cText := StrTran(cText,"`","")
cText := StrTran(cText,"[","")
cText := StrTran(cText,"]","")
cText := StrTran(cText,"{","")
cText := StrTran(cText,"}","")
cText := StrTran(cText,",","")
cText := StrTran(cText,".","")
cText := StrTran(cText,";","")
cText := StrTran(cText,":","")
cText := StrTran(cText,"/","")
cText := StrTran(cText,"\","")    		
cText := StrTran(cText,"|","")
cText := StrTran(cText,'?',"")
cText := StrTran(cText,"~","")
cText := StrTran(cText,"^","")
Return(cText)            
 
 /*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Contagem ³ Autor ³ Microsiga             ³ Data ³ 06/05/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz a contagem dos beneficiarios                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Contagem()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Contagem(cAno,cMes,nPF_CO_LOC,nPF_PP_LOC,nPJ_CO_LOC,nPJ_PP_LOC,nPF_REP_CO,nPF_REP_PP,nPJ_REP_CO,nPJ_REP_PP,nPF_REC_CO,nPF_REC_PP,nPJ_REC_CO,nPJ_REC_PP)   
Local aPECont := {}
Local aRet    := {}

//Verifica ultimo dia do mes                                               
If cMes $ "01-03-05-07-08-10-12"        
	dData := Ctod("31/"+cMes+"/"+cAno)
ElseIf cMes $ "04-06-09-11"
	dData := Ctod("30/"+cMes+"/"+cAno)
Else
	dData := Ctod("29/"+cMes+"/"+cAno)
EndIf	   

If BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
    
	If lPEContag 
		aPECont := {nPF_CO_LOC,nPF_PP_LOC,nPJ_CO_LOC,nPJ_PP_LOC,nPF_REP_CO,nPF_REP_PP,nPJ_REP_CO,nPJ_REP_PP,nPF_REC_CO,nPF_REC_PP,nPJ_REC_CO,nPJ_REC_PP}
		
		aRet := ExecBlock( "PL1300CONT", .F., .F., {aPECont,BA1->(Recno())} ) 
		
		nPF_CO_LOC := aRet[1]
		nPF_PP_LOC := aRet[2]
		nPJ_CO_LOC := aRet[3]
		nPJ_PP_LOC := aRet[4]
		nPF_REP_CO := aRet[5]
		nPF_REP_PP := aRet[6]
		nPJ_REP_CO := aRet[7]
		nPJ_REP_PP := aRet[8]
		nPF_REC_CO := aRet[9]
		nPF_REC_PP := aRet[10]
		nPJ_REC_CO := aRet[11]
		nPJ_REC_PP := aRet[12]
	    /*
		[1]nPF_CO_LOC - Número de Beneficiários ativos Pessoa Física com contrato em Custo Operacional não repassado
		[2]nPF_PP_LOC - Número de Beneficiários ativos Pessoa Física com contrato em Pré Pagamento não repassado
		[3]nPJ_CO_LOC - Número de Beneficiários ativos Pessoa Jurídica com contrato em Custo Operacional não repassado
		[4]nPJ_PP_LOC - Número de Beneficiários ativos Pessoa Jurídica com contrato em Pré Pagamento não repassado
		[5]nPF_REP_CO - Número de Beneficiários ativos Pessoa Física repassados para outra Unimed em Custo Operacional
		[6]nPF_REP_PP - Número de Beneficiários ativos Pessoa Física repassados para outra Unimed em Pré Pagamento
		[7]nPJ_REP_CO - Número de Beneficiários ativos Pessoa Jurídica repassados para outra Unimed em Custo Operacional
		[8]nPJ_REP_PP - Número de Beneficiários ativos Pessoa Jurídica repassados para outra Unimed em Pré Pagamento
		[9]nPF_REC_CO - Número de Beneficiários ativos Pessoa Física recebidos de outra Unimed em Custo Operacional
		[10]nPF_REC_PP - Número de Beneficiários ativos Pessoa Física recebidos de outra Unimed em Pré Pagamento
		[11]nPJ_REC_CO - Número de Beneficiários ativos Pessoa Jurídica recebidos de outra Unimed em Custo Operacional
		[12]nPJ_REC_PP - Número de Beneficiários ativos Pessoa Jurídica recebidos de outra Unimed em Pré Pagamento	
		*/
	Else
		//Número de Beneficiários ativos Pessoa Física com contrato em Custo Operacional não repassado 
		If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. Empty(BA1->BA1_DATREP) .And. BA1->BA1_DATINC <= dData .And. ;  
			BA1->BA1_OPEORI == PlsIntPad() .And. BA1->BA1_OPEDES == PlsIntPad() .And. ;
			BA3->BA3_TIPOUS == '1' .And. Alltrim(BI3->BI3_MODPAG) <> '1'
	
			nPF_CO_LOC ++  
		EndIf	
		
		//Número de Beneficiários ativos Pessoa Física com contrato em Pré Pagamento não repassado
		If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. Empty(BA1->BA1_DATREP) .And. BA1->BA1_DATINC <= dData .And. ;  
			BA1->BA1_OPEORI == PlsIntPad() .And. BA1->BA1_OPEDES == PlsIntPad() .And. ;
			BA3->BA3_TIPOUS == '1' .And. Alltrim(BI3->BI3_MODPAG) == '1'
		
			nPF_PP_LOC ++   
		EndIf
		
		//Número de Beneficiários ativos Pessoa Jurídica com contrato em Custo Operacional não repassado
		If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. Empty(BA1->BA1_DATREP) .And. BA1->BA1_DATINC <= dData .And.;  
			BA1->BA1_OPEORI == PlsIntPad() .And. BA1->BA1_OPEDES == PlsIntPad() .And. ;
			BA3->BA3_TIPOUS == '2' .And. Alltrim(BI3->BI3_MODPAG) <> '1'
			
			nPJ_CO_LOC ++    
		EndIf
		
		//Número de Beneficiários ativos Pessoa Jurídica com contrato em Pré Pagamento não repassado
		If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. Empty(BA1->BA1_DATREP) .And. BA1->BA1_DATINC <= dData .And.;  
			BA1->BA1_OPEORI == PlsIntPad() .And. BA1->BA1_OPEDES == PlsIntPad() .And. ;
			BA3->BA3_TIPOUS == '2' .And. Alltrim(BI3->BI3_MODPAG) == '1'
			
			nPJ_PP_LOC ++  
		EndIf  
		
		//Número de Beneficiários ativos Pessoa Física repassados para outra Unimed em Custo Operacional
		If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_DATREP <= dData .And. BA1->BA1_DATINC <= dData .And. ;
	    	BA1->BA1_OPEORI == PlsIntPad() .And. BA1->BA1_OPEDES <> PlsIntPad() .And. ;
	    	BA3->BA3_TIPOUS == '1' .And. Alltrim(BI3->BI3_MODPAG) <> '1' 
	
	    	nPF_REP_CO ++ 
	    EndIf
	    
	    //Número de Beneficiários ativos Pessoa Física repassados para outra Unimed em Pré Pagamento
	    If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_DATREP <= dData .And. BA1->BA1_DATINC <= dData .And. ;
	    	BA1->BA1_OPEORI == PlsIntPad() .And. BA1->BA1_OPEDES <> PlsIntPad() .And. ;
	    	BA3->BA3_TIPOUS == '1' .And. Alltrim(BI3->BI3_MODPAG) == '1'
	    	
	    	nPF_REP_PP ++
	    EndIf
	    
	    //Número de Beneficiários ativos Pessoa Jurídica repassados para outra Unimed em Custo Operacional
	    If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_DATREP <= dData .And. BA1->BA1_DATINC <= dData .And. ;
	    	BA1->BA1_OPEORI == PlsIntPad() .And. BA1->BA1_OPEDES <> PlsIntPad() .And. ;
	    	BA3->BA3_TIPOUS == '2' .And. Alltrim(BI3->BI3_MODPAG) <> '1'
	    	
		    nPJ_REP_CO ++	
		EndIf
		
		//Número de Beneficiários ativos Pessoa Jurídica repassados para outra Unimed em Pré Pagamento
		If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_DATREP <= dData .And. BA1->BA1_DATINC <= dData .And. ;
	    	BA1->BA1_OPEORI == PlsIntPad() .And. BA1->BA1_OPEDES <> PlsIntPad() .And. ;  
	    	BA3->BA3_TIPOUS = '2' .And. Alltrim(BI3->BI3_MODPAG) == '1'  
	
	    	nPJ_REP_PP ++ 
	    Endif
	    
	    //Número de Beneficiários ativos Pessoa Física recebidos de outra Unimed em Custo Operacional
	    If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_DATREP <= dData .And. BA1->BA1_DATINC <= dData .And. ;
	    	BA1->BA1_OPEORI <> PlsIntPad() .And. BA1->BA1_OPEDES == PlsIntPad() .And. ;
			BA3->BA3_TIPOUS = '1' .And. Alltrim(BI3->BI3_MODPAG) <> '1'
	
	    	nPF_REC_CO ++ 
	    EndIf
	    
	    //Número de Beneficiários ativos Pessoa Física recebidos de outra Unimed em Pré Pagamento
	    If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_DATREP <= dData .And. BA1->BA1_DATINC <= dData .And. ;
	    	BA1->BA1_OPEORI <> PlsIntPad() .And. BA1->BA1_OPEDES == PlsIntPad() .And. ;
	    	BA3->BA3_TIPOUS == '1' .And. Alltrim(BI3->BI3_MODPAG) == '1'
		
	    	nPF_REC_PP ++
	    EndIf
	    
	    //Número de Beneficiários ativos Pessoa Jurídica recebidos de outra Unimed em Custo Operacional
	    If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_DATREP <= dData .And. BA1->BA1_DATINC <= dData .And. ;
	    	BA1->BA1_OPEORI <> PlsIntPad() .And. BA1->BA1_OPEDES == PlsIntPad() .And. ;
	    	BA3->BA3_TIPOUS == '2' .And. Alltrim(BI3->BI3_MODPAG) <> '1'
	
	    	nPJ_REC_CO ++
	    EndIf	  
	    
	    //Número de Beneficiários ativos Pessoa Jurídica recebidos de outra Unimed em Pré Pagamento 
	    If Empty(BA3->BA3_MOTBLO) .And. Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_DATREP <= dData .And. BA1->BA1_DATINC <= dData .And. ;
	    	BA1->BA1_OPEORI <> PlsIntPad() .And. BA1->BA1_OPEDES == PlsIntPad() .And. ;	
	    	BA3->BA3_TIPOUS == '2' .And. Alltrim(BI3->BI3_MODPAG) == '1
	    	
		    nPJ_REC_PP ++		 
		EndIf 
	EndIf	   
Else                                                          
	Conout("PLSUA1300 -> Não foi encontrado o plano para o beneficiário -> "+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB))
EndIf

Return

 /*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³          ³ Autor ³ Microsiga             ³ Data ³22/12/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifico CPT                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CHKCPT()

LOCAL dDatCpt := ctod("  /  /  ")
LOCAL dDatFim := ctod("  /  /  ")

BF3->(dbSetOrder(1))
BF3->(msSeek(xFilial("BF3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)))
		
While ! BF3->(eof()) .and. BF3->(BF3_FILIAL+BF3_CODINT+BF3_CODEMP+BF3_MATRIC+BF3_TIPREG) == xFilial("BF3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
			
	If  ! empty(BF3->BF3_CODDOE)
		If BF3->BF3_UNAGR == "3" //"Meses"
			If  Empty(BF3->BF3_DATCPT)
				If  Empty(BA1->BA1_DATCPT)
					nDias	:=	Abs(( date() -MonthSum( date() , 0 )))
					dDatCPt:= date()+nDias
				Else
					nDias	:=	Abs((BA1->BA1_DATCPT -MonthSum(BA1->BA1_DATCPT , BF3->BF3_MESAGR )))
					dDatCPt:= BA1->BA1_DATCPT+nDias
				Endif
			Else
				nDias	:=	Abs((BF3->BF3_DATCPTT -MonthSum(BF3->BF3_DATCPTT , BF3->BF3_MESAGR )))
				dDatCPt:= BF3->BF3_DATCPT+nDias
			Endif	
		Else			
			If  Empty(BF3->BF3_DATCPT)
				If  Empty(BA1->BA1_DATCPT)
					nDias	:=	Abs(( date() -MonthSum( date() , 0 )))
					dDatCPt:= date()+nDias
				Else  											
					nDias   := PLSCarDias(BF3->BF3_MESAGR,BF3->BF3_UNAGR)
					dDatFim := BA1->BA1_DATCPT + nDias
				EndIf
			Else
				nDias   := PLSCarDias(BF3->BF3_MESAGR,BF3->BF3_UNAGR)
				dDatFim := BF3->BF3_DATCPT + nDias
			Endif		
			
			If  dDatFim > dDatCpt
				dDatCpt := dDatFim
			Endif
		Endif
	Endif	
	BF3->(dbSkip())
Enddo

Return (dtos(dDatCpt))   

//-------------------------------------------------------------------
/*/{Protheus.doc} AjusASC
Ajusta ASC
@author José Paulo de Azevedo
@since  19/01/2017
@version P11
/*/
//-------------------------------------------------------------------
Function AjusASC(cExp)

cExp := StrTran(cExp," "," ") 
cExp := StrTran(cExp,"­","-") 


Return(cExp)





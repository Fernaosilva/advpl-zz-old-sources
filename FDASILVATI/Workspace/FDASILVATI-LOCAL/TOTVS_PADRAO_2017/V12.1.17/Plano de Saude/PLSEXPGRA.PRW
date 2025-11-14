#include "PLSEXPGRA.CH"
#include "protheus.ch"
#include "vkey.ch"
#include "topconn.ch"
#Include "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEXPGRA º Autor ³MobileSaude         º Data ³  23/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exportação do guia de rede de atendimento   	               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus PLS                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                    

Function PLSEXPGRA()   

Local aArea			:= GetArea()
Local cMsgFim		:= ""     

Local nOpc			:= 0
Local aSays			:= {}
Local aButtons		:= {}
Local lPerg			:= .F.
Private cCadastro	:= STR0001 //"TOTVS Guia Saúde - Exportação de Rede de Atendimento"
Private cPerg       := "EXPORTGM"     
Private cVerLay		:= ""      
Private cHoraIni	:= "" 
Private cTempoTot	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSays,STR0002) //"Esta rotina tem por objetivo gerar a exportação do Guia de Rede de Atendimento."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aButtons, { 5, .T., {|| lPerg := Pergunte(cPerg, .T.) } } )
aAdd(aButtons, { 1, .T., {|| nOpc  := 1, If( ConaOk(), FechaBatch(), nOpc := 0 ) }} )
aAdd(aButtons, { 2, .T., {|| FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 160 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Rotina                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpc == 1

	Pergunte(cPerg, .F.)	
	cHoraIni	:= time()
	
	Processa( {|| PLSARQEXP() },STR0003) //"Exportando Guia de Rede de Atendimento..."
	
	cMsgFim := STR0004			+ CHR(13)+CHR(10) + CHR(13)+CHR(10) //"Geração dos arquivos do Guia de Rede de Atendimento finalizada."
	cMsgFim += STR0005 + cTempoTot //"Tempo Gasto: "
	MsgInfo(cMsgFim)
	
Endif

RestArea(aArea)

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSEXPGRA ºAutor  ³ MobileSaude        º Data ³  21/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³   Rotina de exportação do Guia de rede de atendimento      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Totvs                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSARQEXP()

Local cNmArqPr	:= AllTrim(mv_par07) + "GM_MS_Prestad20"+DtoS(dDataBase)+"_"+StrTran(time(),":")+".csv"
Local cNmArqCC	:= ""
Local cNmArqAc	:= ""
Local cNmArqEs	:= ""
Local cNmArqPl	:= ""
Local cNmArqTp	:= ""
Local nHdl			:= FCREATE( cNmArqPr )
Local cExtracao		:= ""
Local cEspec		:= ""
Local cSubEsp		:= ""
Local cQuery 		:= ""    
Local lNomFanta	:= mv_par08 == 2   
Local lEmailRDA	:= mv_par09 == 1
Local lDescPlano	:= mv_par03 == 1   
Local cClassesOk	:= mv_par04
Local lFldFaceb	:= .F.
Local nCont		:= 0      
Local lAcredit	:= .F.
Local lCabAcred	:= .T.
Local nHdlAcr
Local cChAcrAnt	:= ""
Local lExpRDA		:= .F.

aErrosRDA := {}

SX5->(DbSetOrder(1))
BUL->(DbSetOrder(2))

cVerLay := "2.0"

if nHdl <> -1
	
	cQuery  := " SELECT BAX_CODINT, BAX_CODESP, BAX_CODSUB, BAX_CODLOC, "
	cQuery  += " BAU_CODIGO, BAU_NOME, BAU_NFANTA, BAU_PRDATN, BAU_TIPPRE, BAU_SEXO, BAU_CPFCGC, BAU_SIGLCR, BAU_CONREG, "
	cQuery  += " BAU_ESTCR, BAU_EMAIL, BAU_WEB,  BAU_TIPPE, BAU_DIRREG, BAU_DIRTEC, "

	//Checa se o campo da RN 321 esta disponivel...
	If BAU->(FieldPos("BAU_PRTACD")) > 0 	
		lAcredit := .T.
		cQuery  += " BAU_PRTACD, BAU_INSCAC, BAU_NIVACR, BAU_NTVISA, "
	Endif
	cQuery  += " BAQ_CBOS,  BAQ_DESCRI, "
	cQuery  += " BI3_CODIGO, BI3_VERSAO, BI3_SUSEP, BI3_TIPCON, BI3_ALLRED, BI3_SITANS, BI3_DESCRI, BI3_NREDUZ, "
	cQuery  += " BB8_TIPLOG, BB8_END, BB8_NR_END, BB8_COMEND, BB8_BAIRRO, BB8_MUN, BB8_EST, BB8_CEP, BB8_DDD, BB8_TEL, BB8_FAX,  "
	cQuery  += " BB8_CODMUN, BB8_EMAIL, BB8_WEB "
	                                             
	If BAU->(FieldPos("BAU_FACEBO")) > 0 
		lFldFaceb := .T.
		cQuery  += ", BAU_FACEBO, BAU_TWITTE, BB8_OBS, BB8_ACESSI, BB8_DETACE, BB8_ATE24H, BAX_SBESP, BAQ_ENVGUI, BAQ_DESGUI "
		
		cQuery  += ", CASE WHEN BFN_DESCRI IS NULL THEN BAQ_DESCRI ELSE BFN_DESCRI END DESSBES, BFN_CODESP, BFN_CODSUB "
		
	Endif

	If lAcredit
		cQuery  += ", BBF_POSGRA,  BBF_GRADU, BBF_PPRCER, BBF_TITESP, BBF_LOCAL, BBF_RQE, BBF_NRESP, BBF_GUIESP, BBF_TITATU, BBF_GERPTU "
	Endif
	
	cQuery  += " FROM  " +RetSqlName("BAX")  +" BAX "
	cQuery  += " INNER JOIN " +RetSqlName("BAQ")+" BAQ "
	cQuery  += " ON BAQ_FILIAL = '"+xFilial("BAQ")+"' AND BAX_CODINT = BAQ_CODINT AND BAX_CODESP = BAQ_CODESP "   
	
	If lFldFaceb
		cQuery  += " AND BAQ_ENVGUI <> '0' "
	Endif
	
	cQuery  += " INNER JOIN  " +RetSqlName("BB8")+ " BB8 "
	cQuery  += " ON BB8_FILIAL = '"+xFilial("BB8")+"' AND BB8_CODINT = BAX_CODINT AND BB8_CODIGO = BAX_CODIGO AND BB8_CODLOC = BAX_CODLOC "
	cQuery  += " INNER JOIN  " +RetSqlName("BAU") + " BAU "
	cQuery  += " ON BAU_FILIAL = '"+xFilial("BAU")+"' AND BAX_CODIGO = BAU_CODIGO "  

	If lAcredit
		cQuery  += " INNER JOIN  " +RetSqlName("BBF") + " BBF "
		cQuery  += " ON BBF_FILIAL = '"+xFilial("BBF")+"' AND BBF_CODIGO = BAU_CODIGO  AND SubString(BBF_CODESP,1,4) = BAX_CODINT AND SubString(BBF_CODESP,5,3) = BAX_CODESP AND BBF.D_E_L_E_T_ = ' ' "  	
	Endif                

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faco um produto cartesiano para todos os produtos que a RDA pode atender ³
	//³ (pois ela esta com a tabela de Redes VAZIA!!!							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery  += " INNER JOIN  " +RetSqlName("BI3") + " BI3 "	
	cQuery  += " ON BI3_FILIAL = '"+xFilial("BI3")+"' AND BI3_CODINT = BAX_CODINT AND BI3_GUIMED <> '2' AND BI3.D_E_L_E_T_ = ' ' "
	
	cQuery  += " LEFT OUTER JOIN " +RetSqlName("BFN") + " BFN "
	cQuery  += " ON BFN_FILIAL = '"+xFilial("BFN")+"' "
	cQuery  += " AND BFN_CODINT = BAX_CODINT "
	cQuery  += " AND BFN_CODESP = BAX_CODESP "
	
	//Tratamento para funcoes exclusivas do Oracle e SQL Server.
	If AllTrim( TCGetDB() ) == "ORACLE"
		cQuery  += " AND instr(TRIM(BAX_SBESP),BFN_CODSUB) > 0 "
	Else
		cQuery  += " AND CHARINDEX(BFN_CODSUB, RTRIM(LTRIM(BAX_SBESP))) > 0 "
	Endif        
   
	cQuery  += " AND BFN.D_E_L_E_T_ = ' '	 "
	
	cQuery  += " WHERE BAX.D_E_L_E_T_ = ' ' AND BAQ.D_E_L_E_T_ = ' ' AND BB8.D_E_L_E_T_ = ' ' AND BAU.D_E_L_E_T_ = ' ' "
	cQuery  += " AND BAX_GUIMED <> '0' AND BAU_GUIMED <> '0' AND BB8_GUIMED <> '0' " 
	cQuery  += " AND BAX_DATINC <= '"+DtoS(dDataBase)+"' "
	cQuery  += " AND (BAX_DATBLO >= '"+DtoS(dDataBase)+"' OR BAX_DATBLO = ' ') "
	cQuery  += " AND BAU_DTINCL BETWEEN '"+ DtoS(mv_par01)+"' AND '" +DtoS(mv_par02)+ "' "
		
	//Novas checagens para prestadores bloqueados.
	cQuery  += " AND (BAU_DATBLO = ' ' OR BAU_DATBLO > '"+DtoS(dDataBase)+"' )"        
	cQuery  += " AND (BB8_DATBLO = ' ' OR BB8_DATBLO > '"+DtoS(dDataBase)+"' )"        	                                                                  
	
	cQuery  += " AND BAU_CODIGO BETWEEN '"+ mv_par05+"' AND '" +mv_par06+ "' " 
	
	cQuery  += " 	AND ( BI3_ALLRED = '1' OR "
	cQuery  += " ( "
	cQuery  += " 	SELECT COUNT(BB6.R_E_C_N_O_)  FROM "+RetSqlName("BB6")+" BB6, "+RetSqlName("BBK")+" BBK "
	cQuery  += " 	WHERE BB6_FILIAL = '"+xFilial("BD6")+"' "
	cQuery  += " 	AND BI3_CODINT = SubString(BB6_CODIGO,1,4) "
	cQuery  += " 	AND BI3_CODIGO = SubString(BB6_CODIGO,5,4) "
	cQuery  += " 	AND BI3_VERSAO = BB6_VERSAO " 
	cQuery  += " 	AND BB6.D_E_L_E_T_ = ' ' "	
	cQuery  += " 	AND BBK_FILIAL = '"+xFilial("BBK")+"' "
	cQuery  += " 	AND BBK_CODIGO = BAX_CODIGO "
	cQuery  += " 	AND BBK_CODLOC = BAX_CODLOC "
	cQuery  += " 	AND BBK_CODESP = BAX_CODESP "
	cQuery  += " 	AND BBK_CODSUB = BAX_CODSUB "
	cQuery  += " 	AND BBK.BBK_CODRED = BB6.BB6_CODRED "
	cQuery  += " 	AND BBK.D_E_L_E_T_ = ' ' 
	cQuery  += " 	) > 0 "
	cQuery  += " ) " 

	If lNomFanta
		cQuery  += " ORDER BY BAU_NFANTA, BAX_CODESP, BAX_CODLOC, BI3_CODIGO " 
	Else
		cQuery  += " ORDER BY BAU_NOME, BAX_CODESP, BAX_CODLOC, BI3_CODIGO "
	Endif
	
	cQuery := ChangeQuery(cQuery) //15-12
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QRYPRIN",.F.,.T.) //15-12
	
	MemoWrite("C:\MICROSIGA\QRYPRIN_MOBILESAUDE.SQL", cQuery)    	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preparo arrays para impressao de arquivos de detalhe... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aPlanos := {}     
	aClasses := {}  
	aCorpoCli := {}
		
	BBI->(DbSetOrder(1)) //BBI_FILIAL + BBI_CODIGO + BBI_CODINT + BBI_CODLOC + BBI_CODESP + BBI_CODPRO + BBI_VERSAO
	BII->(DbSetOrder(1)) //BII_FILIAL + BII_CODIGO
	BFN->(DbSetOrder(1)) //BFN_FILIAL + BFN_CODINT + BFN_CODESP + BFN_CODSUB
	BAQ->(DbSetOrder(1)) //BAQ_FILIAL + BAQ_CODINT + BAQ_CODESP
	BAG->(DbSetOrder(1)) //BAG_FILIAL + BAG_CODIGO    
	lPrima := .T. 
	
	If lAcredit
		cNmArqAc := AllTrim(mv_par07) + "GM_MS_Acred20"+DtoS(dDataBase)+"_"+StrTran(time(),":")+".csv"
		nHdlAcr	:= FCREATE( cNmArqAc )
		cExtracao := CHR(34)+"cpf_cnpj"+CHR(34)+";"+CHR(34)+"codigo_cbo"+CHR(34)+";"+CHR(34)+"sequencial_endereco"+CHR(34)+";"
		cExtracao += CHR(34)+"codigo_acreditacao"+CHR(34)+";"+CHR(34)+"resumo_qualificacao"+CHR(34)+";"+CHR(34)+"detalhe_qualificacao"+CHR(34)+";"
		cExtracao += CHR(34)+"data_inicial"+CHR(34)+";"+CHR(34)+"data_final"+CHR(34)+";"+CHR(34)+"operacao"+CHR(34)+";"	
		cExtracao += CHR(34)+"versao_layout"+CHR(34)+";"
		cExtracao += CHR(13)+CHR(10)
		FWRITE ( nHdlAcr , cExtracao )		
	Endif        
	
	cExtracao := ""
	
	While !QRYPRIN->(Eof())                  

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Regras para evitar a exportacao de dados incorretos. Gerar CRIGEN com o resultado...   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		
		if !Empty(Alltrim(cClassesOk))
             If  ! QRYPRIN->BAU_TIPPRE $ cClassesOk
                 QRYPRIN->(DbSkip())
                 Loop                              
             Endif
         Endif                                        		
		
		lErroRDA := .F.
		If Empty(Alltrim(BB8_END))
			lErroRDA := .T.        
			Aadd(aErrosRDA, {QRYPRIN->(BAU_CODIGO+"/"+BAX_CODLOC+"/"+BAX_CODESP), QRYPRIN->BAU_NOME, STR0006}) //"Campo de endereço (BB8_END) em branco."	
			
		Endif
		
		If Empty(Alltrim(BB8_NR_END))
			lErroRDA := .T.
			Aadd(aErrosRDA, {QRYPRIN->(BAU_CODIGO+"/"+BAX_CODLOC+"/"+BAX_CODESP), QRYPRIN->BAU_NOME, STR0007}) //"Campo de numero do endereço (BB8_NR_END) em branco."				
		Endif                             		
		
		If Empty(Alltrim(BB8_BAIRRO))
			lErroRDA := .T.
			Aadd(aErrosRDA, {QRYPRIN->(BAU_CODIGO+"/"+BAX_CODLOC+"/"+BAX_CODESP), QRYPRIN->BAU_NOME, STR0008}) //"Campo de bairro (BB8_BAIRRO) em branco."				
		Endif                             
				
		If Empty(Alltrim(BB8_MUN))
			lErroRDA := .T.
			Aadd(aErrosRDA, {QRYPRIN->(BAU_CODIGO+"/"+BAX_CODLOC+"/"+BAX_CODESP), QRYPRIN->BAU_NOME, STR0009}) //"Campo de municipio (BB8_MUN) em branco."				
		Endif                        		

		If Empty(Alltrim(BB8_EST))
			lErroRDA := .T.
			Aadd(aErrosRDA, {QRYPRIN->(BAU_CODIGO+"/"+BAX_CODLOC+"/"+BAX_CODESP), QRYPRIN->BAU_NOME, STR0010}) //"Campo de estado (BB8_EST) em branco."				
		Endif   
				
		
		//Se teve erro, skip e loop
		If lErroRDA                          
			QRYPRIN->(DbSkip())
			Loop 
		Endif
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratar planos que estao excluidos do RDA diretamente, atraves da BBI e Redes Referenciadas ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	    //BBI_FILIAL + BBI_CODIGO + BBI_CODINT + BBI_CODLOC + BBI_CODESP + BBI_CODPRO + BBI_VERSAO
	    lPassou := .F.
	    
	    If QRYPRIN->BI3_ALLRED <> "1"
	    
			BBI->(MsSeek(xFilial("BBI")+QRYPRIN->(BAU_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BI3_CODIGO+BI3_VERSAO)))
			
			While !BBI->(Eof()) .And. QRYPRIN->(BAU_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BI3_CODIGO+BI3_VERSAO) == BBI->(BBI_CODIGO + BBI_CODINT + BBI_CODLOC + BBI_CODESP + BBI_CODPRO + BBI_VERSAO)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Checa a validade e passa o registro principal caso plano nao permitido. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				If dDataBase < BBI->BBI_VIGATE .Or. Empty(BBI->BBI_VIGATE)
					If Empty(BBI->BBI_VIGDE) .Or. dDataBase > BBI->BBI_VIGDE
						If (BBI->BBI_ATIVO == "0")  .Or. (BBI->BBI_GUIMED == "0")
							QRYPRIN->(DbSkip()) 
							lPassou := .T.
							Exit
						Endif
					Endif
				Endif
				
				BBI->(DbSkip())
			
			Enddo
			
			If lPassou
				Loop
			Endif
			
		Endif
			
		cSexo := " "
		If QRYPRIN->BAU_SEXO == "0"
			cSexo := "M"
		ElseIf QRYPRIN->BAU_SEXO == "1"
			cSexo := "F"
		Endif         
		
		
		cNomeRDA := QRYPRIN->BAU_NOME		
		cNomeAux := Alltrim(QRYPRIN->BAU_NFANTA)
		if lNomFanta .And. !Empty(QRYPRIN->BAU_NFANTA)
			cNomeRda := QRYPRIN->BAU_NFANTA
			cNomeAux := QRYPRIN->BAU_NOME
		Endif    
		
		cCodEsp := QRYPRIN->(BAX_CODESP+BAX_CODSUB)
		cCodEsp := Alltrim(cCodEsp)		
		cDescEsp := Alltrim(Iif(Empty(QRYPRIN->BAQ_DESGUI),QRYPRIN->BAQ_DESCRI,QRYPRIN->BAQ_DESGUI))
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso esteja preenchida a subesp, trocar o nome da especialidade³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
		If !Empty(QRYPRIN->BAX_CODSUB)                                                          
			//BFN->(DbSetOrder(1)) //BFN_FILIAL + BFN_CODINT + BFN_CODESP + BFN_CODSUB
			cDescEsp := Alltrim(Posicione("BFN",1,xFilial("BFN")+QRYPRIN->(BAX_CODINT+BAX_CODESP+BAX_CODSUB),"BFN_DESCRI"))  			
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento de descricao de subespecialidade para o guia Mobile.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
		cDSubTmp := Alltrim(QRYPRIN->DESSBES) 
		If !Empty(cDSubTmp) .And. !(cDSubTmp == cDescEsp) .And. !Empty(QRYPRIN->BAX_SBESP)
			cDescEsp := cDSubTmp 
		Endif
		cDSubTmp := ""
		
		cDescEsp := Alltrim(cDescEsp)		


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utilizar a especialidade EDI para gerar os codigos de esp. guia³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  	
		//BUL_FILIAL + BUL_DESESP
		BUL->(DbSetOrder(2))
		If BUL->(DbSeek(xFilial("BUL")+cDescEsp)) 
			While Alltrim(BUL->BUL_DESESP) == Alltrim(cDescEsp) .And. !BUL->(Eof())	
				If (Substr(BUL->BUL_CODESP,1,1)=="M") //O espec. EDI eh da Mobile... 
					cCodEsp	:= BUL->BUL_CODESP
					Exit				
				Endif
				BUL->(DbSkip())
			Enddo
		Endif
	
		If !Substr(cCodEsp,1,1) == "M"
			BUL->(DbSetOrder(1))
			BUL->(DbGoBottom())
			If Empty(BUL->BUL_CODESP)
				cCodEsp := "M001"
			Else
				cCodEsp := "M"+StrZero(Val(Substr(BUL->BUL_CODESP,2,3))+1,3)
			Endif
			BUL->(RecLock("BUL",.T.))
			BUL->BUL_SEQESP := GETSx8Num("BUL","BUL_SEQESP")
			BUL->BUL_CODESP := cCodEsp
			BUL->BUL_DESESP := cDescEsp
			BUL->(MsUnLock())	       
		    ConfirmSX8()							
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclui os registros de planos para futura exportacao... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
		nPos := Ascan( aPlanos, { |x| AllTrim(x[1]) == AllTrim(QRYPRIN->(BI3_CODIGO+BI3_VERSAO)) } )		
		If nPos == 0
			cFieldDes := Iif(lDescPlano,"BI3_DESCRI","BI3_NREDUZ")
			cDesPla := Alltrim(QRYPRIN->(&cFieldDes))

			//Campos para a versao 2.0 do guia medico...			
			cNmRegAns	:= Alltrim(QRYPRIN->BI3_SUSEP)
			cClasPla	:= Alltrim(Posicione("BII",1,xFilial("BII")+QRYPRIN->(BI3_TIPCON),"BII_DESCRI"))  			
			//Trata conforme padronizacao do campo...
			cSitCom 	:= "ATIVO"			            
			Do Case
				Case QRYPRIN->BI3_SITANS == "1"
					cSitCom		:= "ATIVO"
				
				Case QRYPRIN->BI3_SITANS == "2"
					cSitCom		:= "ATIVO COMER. SUSPENSA"
				
				Case QRYPRIN->BI3_SITANS == "3"
					cSitCom		:= 	"CANCELADO"
				
			EndCase
			
			aAdd(aPlanos,{QRYPRIN->(BI3_CODIGO+BI3_VERSAO),cDesPla,'S','S',cNmRegAns,cClasPla,cSitCom})		
			
		Endif                                                                
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclui os registros de classes de RDA para futura exportacao... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		nPos := Ascan( aClasses, { |x| AllTrim(x[1]) == AllTrim(QRYPRIN->BAU_TIPPRE) } )		
		If nPos == 0
			cDesClasse := Alltrim(Posicione("BAG",1,xFilial("BAG")+QRYPRIN->BAU_TIPPRE,"BAG_DESCRI"))
			aAdd(aClasses,{QRYPRIN->BAU_TIPPRE,cDesClasse})		
		Endif                                                                

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Linha responsavel pela exportacao dos RDAs...  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		If lPrima                  
			lPrima := .F.
			cExtracao := CHR(34)+"codigo_cbo"+CHR(34)+";"+CHR(34)+"codigo_plano"+CHR(34)+";"
			cExtracao += CHR(34)+"classe_prestador"+CHR(34)+";"+CHR(34)+"codigo_legado"+CHR(34)+";"+CHR(34)+"nome_prestador"+CHR(34)+";"
			cExtracao += CHR(34)+"sexo"+CHR(34)+";"+CHR(34)+"endereco"+CHR(34)+";"+CHR(34)+"numero"+CHR(34)+";"+CHR(34)+"complemento"+CHR(34)+";"
			cExtracao += CHR(34)+"bairro"+CHR(34)+";"+CHR(34)+"codigo_municipio"+CHR(34)+";"+CHR(34)+"codigo_uf"+CHR(34)+";"
			cExtracao += CHR(34)+"cep"+CHR(34)+";"+CHR(34)+"telefone_primario"+CHR(34)+";"+CHR(34)+"telefone_secundario"+CHR(34)+";"
			cExtracao += CHR(34)+"email"+CHR(34)+";"+CHR(34)+"site_url"+CHR(34)+";"+CHR(34)+"nome_logomarca"+CHR(34)+";"
			cExtracao += CHR(34)+"cpf_cnpj"+CHR(34)+";"+CHR(34)+"prioridade"+CHR(34)+";" +CHR(34)+"latitude"+CHR(34)+";"+CHR(34)+"longitude"+CHR(34)+";"
			cExtracao += CHR(34)+"sequencial_endereco"+CHR(34)+";"
			cExtracao += CHR(34)+"data_bloqueio"+CHR(34)+";"+CHR(34)+"motivo_bloqueio"+CHR(34)+";"+CHR(34)+"operacao"+CHR(34)+";"
			
			If mv_par10 >= 1			
				cExtracao += CHR(34)+"versao_layout"+CHR(34)+";"+CHR(34)+"razao_social"+CHR(34)+";"+CHR(34)+"sigla_conselho_regional"+CHR(34)+";"
				cExtracao += CHR(34)+"uf_conselho_regional"+CHR(34)+";"+CHR(34)+"numero_conselho_regional"+CHR(34)+";"+CHR(34)+"nome_responsavel_tecnico"+CHR(34)+";"			
				cExtracao += CHR(34)+"facebook"+CHR(34)+";"+CHR(34)+"twitter"+CHR(34)+";"+CHR(34)+"observacoes"+CHR(34)+";"			
				cExtracao += CHR(34)+"acessibilidade"+CHR(34)+";"+CHR(34)+"detalhe_acessibilidade"+CHR(34)+";"+CHR(34)+"atend_24_horas"+CHR(34)+";"						
				  			
			Endif 
			cExtracao += CHR(13)+CHR(10)
			
			FWRITE ( nHdl , cExtracao )																						
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento dos dados da RDA...				  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
		cTel1 := iif(Empty(QRYPRIN->BB8_TEL),"",Alltrim(QRYPRIN->(Alltrim(BB8_DDD)+"-"+Alltrim(StrTran(BB8_TEL,"-")))))
		cTel2 := iif(Empty(QRYPRIN->BB8_FAX),"",Alltrim(QRYPRIN->(Alltrim(BB8_DDD)+"-"+Alltrim(StrTran(BB8_FAX,"-"))))	)	
		cEmail := StrTran(iif(lEmailRDA,QRYPRIN->BAU_EMAIL,QRYPRIN->BB8_EMAIL),';',',')
		
		cSigCrGui	:= ""
		cEstCrGui	:= ""
		cNumCrGui	:= ""
		cNomDirTec	:= ""
		//Se for pessoa fisica, tem CR...
		If QRYPRIN->BAU_TIPPE == "F"
			
			cSigCrGui	:= AllTrim(QRYPRIN->BAU_SIGLCR)
			cEstCrGui	:= AllTrim(QRYPRIN->BAU_ESTCR)
			cNumCrGui	:= AllTrim(QRYPRIN->BAU_CONREG)
		
		//Se eh PJ pode ter diretor tecnico.
		Else
			cSigCrGui	:= "CRM" //Nao tem campo para CR do diretor tecnico, nem UF do diretor tecnico...
			cNumCrGui	:= AllTrim(QRYPRIN->BAU_DIRREG)
			cNomDirTec	:= AllTrim(QRYPRIN->BAU_DIRTEC)
		
		Endif
		 
		cFacebook	:= ""
		cTwitter	:= ""
		cObservac	:= ""
		cTemAcess	:= "" 
		cDetAcess	:= ""
		cAte24H		:= ""
	
		//Se existir o campo de FB, significa q o guia eh 2.0
		If lFldFaceb	
	
			cFacebook	:= AllTrim(QRYPRIN->BAU_FACEBO)
			cTwitter	:= AllTrim(QRYPRIN->BAU_TWITTE)
			cObservac	:= AllTrim(QRYPRIN->BB8_OBS)
			cTemAcess	:= Alltrim(QRYPRIN->BB8_ACESSI)
			If cTemAcess == "1"
				cTemAcess := "S"			
			Else
				If cTemAcess == "0"
					cTemAcess := "N"
				Endif			
			Endif
			
			cDetAcess	:= AllTrim(QRYPRIN->BB8_DETACE)
			cAte24H		:= QRYPRIN->BB8_ATE24H
			If cAte24H == "1"
				cAte24H := "S"			
			Else
				If cAte24H == "0"
					cAte24H := "N"
				Endif			
			Endif
		
		Endif			
		
		cExtracao := CHR(34)+Alltrim(cCodEsp)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->(BI3_CODIGO+BI3_VERSAO))+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BAU_TIPPRE)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BAU_CODIGO)+CHR(34)+";"
		cExtracao += CHR(34)+Alltrim(cNomeRDA)+CHR(34)+";"+CHR(34)+Alltrim(cSexo)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BB8_END)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BB8_NR_END)+CHR(34)+";"
		cExtracao += CHR(34)+Alltrim(QRYPRIN->BB8_COMEND)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BB8_BAIRRO)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BB8_CODMUN)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BB8_EST)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BB8_CEP)+CHR(34)+";"
		cExtracao += CHR(34)+cTel1+CHR(34)+";"+CHR(34)+cTel2+CHR(34)+";"+CHR(34)+Alltrim(cEmail)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BB8_WEB)+CHR(34)+";"+CHR(34)+""+CHR(34)+";"
		cExtracao += CHR(34)+Alltrim(QRYPRIN->BAU_CPFCGC)+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BAU_PRDATN)+CHR(34)+";"+CHR(34)+""+CHR(34)+";"+CHR(34)+""+CHR(34)+";"+CHR(34)+Alltrim(QRYPRIN->BAX_CODLOC)+CHR(34)+";"  
		cExtracao += CHR(34)+""+CHR(34)+";"+CHR(34)+""+CHR(34)+";"+CHR(34)+"0"+CHR(34)+";" 
		
		If mv_par10 >= 1
			cExtracao += CHR(34)+cVerLay+CHR(34)+";"+CHR(34)+cNomeAux+CHR(34)+";"+CHR(34)+cSigCrGui+CHR(34)+";"+CHR(34)+cEstCrGui+CHR(34)+";"+CHR(34)+cNumCrGui+CHR(34)+";"+CHR(34)+cNomDirTec+CHR(34)+";"
			cExtracao += CHR(34)+cFacebook+CHR(34)+";"+CHR(34)+cTwitter+CHR(34)+";"+CHR(34)+cObservac+CHR(34)+";"+CHR(34)+cTemAcess+CHR(34)+";"+CHR(34)+cDetAcess+CHR(34)+";"+CHR(34)+cAte24H+CHR(34)+";"
		Endif
				
		cExtracao += CHR(13)+CHR(10)
		FWRITE ( nHdl , cExtracao )
		
		lExpRDA := .T.	
		
		//Area para buscar os dados de horarios de atendimento por local...
		//PENDENTE: buscar os dados e gerar um novo arquivo, no layout guia 2.0
		
		
		//Incio da area de corpo clinico...           
		       		
		cTel1 := ""
		cTel2 := "" 
							
		cQuery  := " SELECT BC1.BC1_CODESP, BC1.BC1_CODSUB, BAU.BAU_NOME NOMERDA, BAU.BAU_NFANTA NOMFANTA, BAUCC.BAU_NOME NOMERDACC, "
		cQuery  += " BB0CC.BB0_CODIGO, BB0CC.BB0_NOME NOMEPROFCC, BC1_SIGLCR, BC1_NUMCR, BC1_ESTCR, BC1.BC1_CODRDA CODIGORDA, BC1.BC1_CODLOC "
		cQuery  += " FROM " +RetSqlName("BC1")+ " BC1 "
		cQuery  += " 					INNER JOIN  " +RetSqlName("BAU")+ " BAU "
		cQuery  += " 					ON BAU.BAU_FILIAL = '"+xFilial("BAU")+"' AND BAU.BAU_CODIGO = BC1.BC1_CODIGO AND BAU.D_E_L_E_T_ = ' ' "
		
		cQuery  += " 				LEFT OUTER JOIN  " +RetSqlName("BAU") + " BAUCC "
		cQuery  += " 					ON BAUCC.BAU_FILIAL = '"+xFilial("BAU")+"' AND BAUCC.BAU_CODIGO = BC1.BC1_CODRDA AND BAUCC.D_E_L_E_T_ = ' ' "
		cQuery  += " 				LEFT OUTER JOIN  " +RetSqlName("BB0") + " BB0CC "
		cQuery  += " 					ON BB0CC.BB0_FILIAL = '"+xFilial("BB0")+"' AND BB0CC.BB0_CODIGO = BC1.BC1_CODPRF AND BB0CC.D_E_L_E_T_ = ' ' "
		
		cQuery  += " 			WHERE BC1.D_E_L_E_T_ = ' ' AND BAU.D_E_L_E_T_ = ' ' "
		cQuery  += " 				AND BC1_CODIGO = '"+QRYPRIN->BAU_CODIGO+"' "
		cQuery  += " 				AND BC1_CODLOC = '"+QRYPRIN->BAX_CODLOC+"' "
		cQuery  += " 				AND BC1_CODESP = '"+QRYPRIN->BAX_CODESP+"' "
		cQuery  += " 				AND BC1_CODSUB = '"+QRYPRIN->BAX_CODSUB+"' "
		If BC1->(FieldPos("BC1_GIAMED")) > 0 
			cQuery  += " 				AND BC1_GIAMED = '1' "
		Endif
		
		If lNomFanta 
			cQuery  += " 			ORDER BY BAU.BAU_NFANTA "
		Else		
			cQuery  += " 			ORDER BY BAU.BAU_NOME "
		Endif

		TcQuery cQuery Alias "QRYCC" New
		
		While !QRYCC->(Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Corpo Clinico...³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			cNomeCorpoCli := Iif(Empty(QRYCC->NOMEPROFCC),QRYCC->NOMERDACC,QRYCC->NOMEPROFCC)	
			cCdCorpCli	  := Iif(Empty(QRYCC->BB0_CODIGO),'BAU'+QRYCC->CODIGORDA,'BB0'+QRYCC->BB0_CODIGO)	 
			
			cSgCorpCli	:= Alltrim(QRYCC->BC1_SIGLCR)
			cNrCorpCli	:= Alltrim(QRYCC->BC1_NUMCR)
			cUfCorpCli	:= Alltrim(QRYCC->BC1_ESTCR)        

			nPos := Ascan( aCorpoCli, { |x| AllTrim(x[1])+AllTrim(x[2])+AllTrim(x[3])+AllTrim(x[4]) == AllTrim(cCdCorpCli)+AllTrim(QRYPRIN->BAU_CPFCGC)+AllTrim(QRYPRIN->BAX_CODLOC)+Alltrim(cCodEsp)})		
			If nPos == 0				
				aAdd(aCorpoCli,{cCdCorpCli,Alltrim(QRYPRIN->BAU_CPFCGC),AllTrim(QRYPRIN->BAX_CODLOC),Alltrim(cCodEsp),;
				Alltrim(cNomeCorpoCli),cSgCorpCli,cUfCorpCli,cNrCorpCli,"0"})
			Endif                                                        
					
			QRYCC->(DbSkip())
		enddo
		
		QRYCC->(DbCloseArea())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acreditacao / Qualificacao, desde que seja referente ao Guia 2.0 ou superior...³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par10 >= 1
			If lAcredit

			    //Trava para imprimir mesmo registro para planos diferentes...
			    If QRYPRIN->BAU_PRTACD == "S" .Or. QRYPRIN->BAU_NTVISA == "S" .Or. QRYPRIN->BBF_GUIESP == "1"
 
					If cChAcrAnt <> Alltrim(QRYPRIN->BAU_CPFCGC)+Alltrim(cCodEsp)+AllTrim(QRYPRIN->BAX_CODLOC)
		    			cChAcrAnt := Alltrim(QRYPRIN->BAU_CPFCGC)+Alltrim(cCodEsp)+AllTrim(QRYPRIN->BAX_CODLOC)

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Acreditacao ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
						If QRYPRIN->BAU_PRTACD == "S"
					    	If !Empty(QRYPRIN->BAU_INSCAC) .And. (Empty(Alltrim(QRYPRIN->BAU_NIVACR)) .Or. (QRYPRIN->BAU_NIVACR >= StrZero(mv_par11,1)) )
					    						    	
					    		cSQLTmp := " SELECT DISTINCT RTRIM(X5_CHAVE) X5_CHV, RTRIM(X5_DESCRI) X5_DSC "
					    		cSQLTmp += " FROM "+RetSQLName("SX5")
					    		cSQLTmp += " WHERE X5_FILIAL = '"+xFilial("SX5")+"' " 
					    		cSQLTmp += " AND X5_TABELA = 'TG' " 
					    		
								//Tratamento para funcoes exclusivas do Oracle e SQL Server.
								If AllTrim( TCGetDB() ) == "ORACLE"
									cSQLTmp += " AND instr(TRIM('"+Alltrim(QRYPRIN->BAU_INSCAC)+"'),TRIM(X5_CHAVE)) > 0 "
								Else
					    			cSQLTmp += " AND CHARINDEX(RTRIM(X5_CHAVE), RTRIM(LTRIM('"+Alltrim(QRYPRIN->BAU_INSCAC)+"')))>0
								Endif        
					    							
					    		cSQLTmp += " AND D_E_L_E_T_ = ' ' "					    	
					    		
					    		 
					    		TcQuery cSQLTmp Alias "QRYSX5" New
					    		
					    		While !QRYSX5->(Eof())

									cExtracao := CHR(34)+Alltrim(QRYPRIN->BAU_CPFCGC)+CHR(34)+";"+CHR(34)+Alltrim(cCodEsp)+CHR(34)+";"+CHR(34)+AllTrim(QRYPRIN->BAX_CODLOC)+CHR(34)+";"
									cExtracao += CHR(34)+Alltrim(QRYSX5->X5_CHV)+CHR(34)+";"+CHR(34)+Alltrim(QRYSX5->X5_DSC)+CHR(34)+";"+CHR(34)+""+CHR(34)+";"
									cExtracao += CHR(34)+""+CHR(34)+";"+CHR(34)+""+CHR(34)+";"+CHR(34)+"0"+CHR(34)+";"					
									cExtracao += CHR(34)+cVerLay+CHR(34)+";"
									cExtracao += CHR(13)+CHR(10)
							 		FWRITE ( nHdlAcr , cExtracao )
					    		
					    			QRYSX5->(DbSkip())
					    		Enddo
					    							   			
					    	
					    		QRYSX5->(DbCloseArea())
						 	Endif
						Endif

						//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Notivisa? ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÙ						 	
					 	If QRYPRIN->BAU_NTVISA == "S"
							If SX5->(dbSeek(xFilial("SX5")+"ZJ"+"N "))
								cExtracao := CHR(34)+Alltrim(QRYPRIN->BAU_CPFCGC)+CHR(34)+";"+CHR(34)+Alltrim(cCodEsp)+CHR(34)+";"+CHR(34)+AllTrim(QRYPRIN->BAX_CODLOC)+CHR(34)+";"
								cExtracao += CHR(34)+"N"+CHR(34)+";"+CHR(34)+Alltrim(SX5->X5_DESCRI)+CHR(34)+";"+CHR(34)+""+CHR(34)+";"
								cExtracao += CHR(34)+""+CHR(34)+";"+CHR(34)+""+CHR(34)+";"+CHR(34)+"0"+CHR(34)+";"
								cExtracao += CHR(34)+cVerLay+CHR(34)+";"
								cExtracao += CHR(13)+CHR(10)
						 		FWRITE ( nHdlAcr , cExtracao )			 	
						 	Endif
					 	Endif
					 	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Qualificacao ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Programa de qualificacao para prestadores: nao disponivel no Protheus. ³
						//³ Residencia: ainda nao disponivel no Protheus. 						   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pos-graduacao ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
						If QRYPRIN->BBF_POSGRA == "1" .And. QRYPRIN->BBF_GUIESP == "1"
						
							If SX5->(dbSeek(xFilial("SX5")+"ZJ"+"P "))						
								cExtracao := CHR(34)+Alltrim(QRYPRIN->BAU_CPFCGC)+CHR(34)+";"+CHR(34)+Alltrim(cCodEsp)+CHR(34)+";"+CHR(34)+AllTrim(QRYPRIN->BAX_CODLOC)+CHR(34)+";"
								cExtracao += CHR(34)+"P"+CHR(34)+";"+CHR(34)+Alltrim(SX5->X5_DESCRI)+CHR(34)+";"+CHR(34)+""+CHR(34)+";"
								cExtracao += CHR(34)+""+CHR(34)+";"+CHR(34)+""+CHR(34)+";"+CHR(34)+"0"+CHR(34)+";"
								cExtracao += CHR(34)+cVerLay+CHR(34)+";"
								cExtracao += CHR(13)+CHR(10)
						 		FWRITE ( nHdlAcr , cExtracao )						 		
					 		Endif                             
					 		
					 	Endif
					 	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Titulo de especialista ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
						If QRYPRIN->BBF_TITESP == "1" .And. QRYPRIN->BBF_GUIESP == "1"
						
							If SX5->(dbSeek(xFilial("SX5")+"ZJ"+"E "))						
								cExtracao := CHR(34)+Alltrim(QRYPRIN->BAU_CPFCGC)+CHR(34)+";"+CHR(34)+Alltrim(cCodEsp)+CHR(34)+";"+CHR(34)+AllTrim(QRYPRIN->BAX_CODLOC)+CHR(34)+";"
								cExtracao += CHR(34)+"E"+CHR(34)+";"+CHR(34)+Alltrim(SX5->X5_DESCRI)+CHR(34)+";"+CHR(34)
								cExtracao += QRYPRIN->BBF_LOCAL+iif(!Empty(QRYPRIN->BBF_RQE)," RQE Nro: "+QRYPRIN->BBF_RQE,"")+CHR(34)+";"
								cExtracao += CHR(34)+""+CHR(34)+";"+CHR(34)+""+CHR(34)+";"+CHR(34)+"0"+CHR(34)+";"
								cExtracao += CHR(34)+cVerLay+CHR(34)+";"
								cExtracao += CHR(13)+CHR(10)
						 		FWRITE ( nHdlAcr , cExtracao )						 		
					 		Endif                             
					 		
					 	Endif
					 	
				 	Endif
				Endif 
						 						
			Endif
	
		Endif
		
		QRYPRIN->(DbSkip())
				
	EndDo                    
	
	cChAcrAnt := ""
	QRYPRIN->(DbCloseArea())
	
	FCLOSE ( nHdl )   
	FCLOSE ( nHdlAcr )
	
else
	
	Alert(STR0011) //"O arquivo de exportação não pode ser criado. Entre em contato com o administrador do sistema."
	
endif   


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportar os arquivos auxiliares...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Especialidades...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                   
cNmArqEs := AllTrim(mv_par07) + "GM_MS_Espec20"+DtoS(dDataBase)+"_"+StrTran(time(),":")+".csv"
nHdl := FCREATE( cNmArqEs )
if nHdl <> -1
	
	cExtracao := CHR(34)+"codigo_CBO"+CHR(34)+";"+CHR(34)+"descricao"+CHR(34)+";"
	
	If mv_par10 >= 1
		cExtracao += CHR(34)+"versao_layout"+CHR(34)+";"
	Endif		
	
	cExtracao+= CHR(13)+CHR(10)
	
	FWRITE ( nHdl , cExtracao )					
	
	BUL->(DbSetOrder(1))
	BUL->(DbSeek(xfilial("BUL")+"M"))
	While !BUL->(Eof()) .And. Substr(BUL->BUL_CODESP,1,1)=="M"
			
		cExtracao := CHR(34)+Alltrim(BUL->BUL_CODESP)+CHR(34)+";"+CHR(34)+Alltrim(BUL->BUL_DESESP)+CHR(34)+";"
		
		If mv_par10 >= 1
			cExtracao+= CHR(34)+cVerLay+CHR(34)+";"
		Endif
		cExtracao+= CHR(13)+CHR(10)
		FWRITE ( nHdl , cExtracao )					
		
		BUL->(DbSkip())
		
	Enddo
	FCLOSE ( nHdl )
Else
	MsgAlert(STR0012) //"Atencao! Não foi possível criar o arquivo de exportação de detalhes - Especialidade! Verifique!!!"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³ Planos...³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
cNmArqPl := AllTrim(mv_par07) + "GM_MS_Plano20"+DtoS(dDataBase)+"_"+StrTran(time(),":")+".csv"			
nHdl := FCREATE(cNmArqPl )
if nHdl <> -1           

	cExtracao := CHR(34)+"codigo_legado"+CHR(34)+";"+CHR(34)+"descricao"+CHR(34)+";"
	cExtracao += CHR(34)+"eletivo"+CHR(34)+";"+CHR(34)+"emergencia"+CHR(34)+";"
	
	If mv_par10 >= 1
		cExtracao += CHR(34)+"versao_layout"+CHR(34)+";"
		cExtracao += CHR(34)+"registro_plano_ans"+CHR(34)+";"+CHR(34)+"classificacao_para_fins_comercializacao"+CHR(34)+";"
		cExtracao += CHR(34)+"situacao_plano_comercializacao"+CHR(34)+";"
	Endif
	
	cExtracao += CHR(13)+CHR(10)
	
	FWRITE ( nHdl , cExtracao )					
	
	For nCont := 1 to Len(aPlanos)   
		cExtracao := CHR(34)+aPlanos[nCont,1]+CHR(34)+";"+CHR(34)+aPlanos[nCont,2]+CHR(34)+";"+CHR(34)+aPlanos[nCont,3]+CHR(34)+";"
		cExtracao += CHR(34)+aPlanos[nCont,4]+CHR(34)+";"
		
		If mv_par10 >= 1			
			cExtracao += CHR(34)+cVerLay+CHR(34)+";"+CHR(34)+aPlanos[nCont,5]+CHR(34)+";"
			cExtracao += CHR(34)+aPlanos[nCont,6]+CHR(34)+";"+CHR(34)+aPlanos[nCont,7]+CHR(34)+";"
		Endif
		
		cExtracao += CHR(13)+CHR(10)
		FWRITE ( nHdl , cExtracao )					
	Next
	FCLOSE ( nHdl )
Else
	MsgAlert(STR0013) //"Atencao! Não foi possível criar o arquivo de exportação de detalhes - Planos! Verifique!"
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tipo Prestador...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNmArqTp := AllTrim(mv_par07) + "GM_MS_TpPrestad20"+DtoS(dDataBase)+"_"+StrTran(time(),":")+".csv"
nHdl := FCREATE( cNmArqTp )
if nHdl <> -1

	cExtracao := CHR(34)+"classe"+CHR(34)+";"+CHR(34)+"descricao"+CHR(34)+";"
	
	If mv_par10 >= 1
		cExtracao += CHR(34)+"versao_layout"+CHR(34)
	Endif                              
	
	cExtracao += CHR(13)+CHR(10)
	FWRITE ( nHdl , cExtracao )					

	For nCont := 1 to Len(aClasses)   
		cExtracao := CHR(34)+aClasses[nCont,1]+CHR(34)+";"+CHR(34)+aClasses[nCont,2]+CHR(34)+";"
		
		If mv_par10 >= 1
			cExtracao += CHR(34)+cVerLay+CHR(34)+";"
		Endif	
		
		cExtracao += CHR(13)+CHR(10)
		FWRITE ( nHdl , cExtracao )					
	Next
	FCLOSE ( nHdl )
Else
	MsgAlert(STR0014) //"Atencao! Não foi possível criar o arquivo de exportação de detalhes - Classes de RDA! Verifique!"
Endif
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corpo Clinico... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
cNmArqCC :=AllTrim(mv_par07) + "GM_MS_CorpoCli20"+DtoS(dDataBase)+"_"+StrTran(time(),":")+".csv"
nHdl := FCREATE(cNmArqCC)

if nHdl <> -1              

	cExtracao := CHR(34)+"codigo_legado"+CHR(34)+";"+CHR(34)+"cpf_cnpj"+CHR(34)+";"+CHR(34)+"codigo_cbo"+CHR(34)+";"+CHR(34)+"nome"+CHR(34)+";"
	cExtracao += CHR(34)+"sequencial_endereco"+CHR(34)+";"
	cExtracao += CHR(34)+"data_bloqueio"+CHR(34)+";"+CHR(34)+"motivo_bloqueio"+CHR(34)+";"+CHR(34)+"operacao"+CHR(34)+";"
	
	If mv_par10 >= 1
		cExtracao += CHR(34)+"versao_layout"+CHR(34)+";"+CHR(34)+"sigla_conselho_regional"+CHR(34)+";"+CHR(34)+"uf_conselho regional"+CHR(34)+";"
		cExtracao += CHR(34)+"numero_conselho_regional"+CHR(34)+";"
	Endif	
	
	cExtracao += CHR(13)+CHR(10)
	FWRITE ( nHdl , cExtracao )					

	For nCont := 1 to Len(aCorpoCli)   
		cExtracao := CHR(34)+aCorpoCli[nCont,1]+CHR(34)+";"+CHR(34)+aCorpoCli[nCont,2]+CHR(34)+";"+CHR(34)+aCorpoCli[nCont,4]+CHR(34)+";"
		cExtracao += CHR(34)+aCorpoCli[nCont,5]+CHR(34)+";"+CHR(34)+aCorpoCli[nCont,3]+CHR(34)+";"
		cExtracao += CHR(34)+""+CHR(34)+";"+CHR(34)+""+CHR(34)+";"+CHR(34)+"0"+CHR(34)+";"
		
		If mv_par10 >= 1
			cExtracao += CHR(34)+cVerLay+CHR(34)+";"+CHR(34)+aCorpoCli[nCont,6]+CHR(34)+";"+CHR(34)+aCorpoCli[nCont,7]+CHR(34)+";"+CHR(34)+aCorpoCli[nCont,8]+CHR(34)+";"
		Endif
			
		cExtracao += CHR(13)+CHR(10)
		FWRITE ( nHdl , cExtracao )					
	Next
	FCLOSE ( nHdl )
Else
	MsgAlert(STR0015) //"Atencao! Não foi possível criar o arquivo de exportação de detalhes - Corpo Clinico! Verifique!"
Endif                                    
	
cTempoTot := elapTime(cHoraIni,time())                                   

If Len(aErrosRDA) > 0
	PLSCRIGEN(aErrosRDA,{ 	{"Codigo","@!", 70},{"Nome RDA","@!", 300 },{"Falha encontrada","@!", 300 }},"Prestadores que nao foram exportados") 
Endif
    
aErrosRDA := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zerar matrizes...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPlanos := {}     
aClasses := {}  
aCorpoCli := {}

If !lExpRDA
	FERASE(cNmArqPl)
	FERASE(cNmArqTp)
	FERASE(cNmArqEs)
	FERASE(cNmArqAc)
	FERASE(cNmArqCC)
	FERASE(cNmArqPr)	
Endif

cQuery := ""

Return

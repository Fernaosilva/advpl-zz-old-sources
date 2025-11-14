#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "SGAA590.CH"
  
#DEFINE _nVERSAO 3 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA590
MANUTENCAO DE REVISAO/DESEMPENHO

@author LUCIANO CAMPOS DE SANTANA
@since 27/03/2013
@version MP11
/*/
//---------------------------------------------------------------------
Function SGAA590()  

	// ---------------------------------------------
	//³ Guarda conteudo e declara variaveis padroes ³
	// ---------------------------------------------
	Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO,"SGAA590")
	Local aPERG,aHELP,aTAMSX, aSX3ARQ, aORD,aPOS, aBUTTONS, aTDR,aTAB,aTA4,aTAE, aCPOTMPA
	Local cGRUPO,cPERG,lRESULT,cFILEA ,cOALIAS,cKEYPESQ,cFILEA2
	Local bOK,bCANCEL
	Local nA, nBTPO
	Local oDLG  
	
	Private aCAMPOS,aHEADER,cMARCA,lINVERTE,cREVISAO,cPESQUISA
	Private _lActAprv := .F. // Variavel para validação do SGA111PRAV
	Private aSize := MsAdvSize(,.f.,430), aObjects := {}
	Aadd(aObjects,{200,200,.t.,.f.})
	aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
	aPosObj := MsObjSize(aInfo, aObjects,.t.)
	//valida se update foi aplicado
	IF !NGCADICBASE('TDR_REVISA','A','TDR',.F.)
		NGINCOMPDIC("UPDSGA21","THYYMI")
		// -------------------------------------- 
		// Retorna conteudo de variaveis padroes 
		// --------------------------------------
		NGRETURNPRM(aNGBEGINPRM)
		
		RETURN(NIL)
	ENDIF
	
	// AJUSTA O SX1
	cOALIAS   := ALIAS()
	aTDR      := {TDR->(INDEXORD()),TDR->(RECNO())}
	aTAB      := {TAB->(INDEXORD()),TAB->(RECNO())}
	aTA4      := {TA4->(INDEXORD()),TA4->(RECNO())}
	aTAE      := {TAE->(INDEXORD()),TAE->(RECNO())}
	aTAF      := {TAF->(INDEXORD()),TAF->(RECNO())}
	aPERG     := {}
	aHELP     := {}
	bPESQUISA := {|| FVZ001("bPESQUISA")}
	cPERG     := "SGA111Z"
	cKEYPESQ  := STR0001 //"Ordem+Cod.Aspecto"
	cPESQUISA := SPACE(LEN(TAB->(TAB_ORDEM+TAB_CODASP)))
	cGRUPO    := PADR(cPERG,LEN(SX1->X1_GRUPO)," ")
	cMARCA    := GETMARK()
	lINVERTE  := .F.
	SX1->(DBSETORDER(1))
	IF ! (SX1->(DBSEEK(cGRUPO+"01")))
		AADD(aPERG,{STR0002,"D",08,0,"Empty(mv_par02) .OR. VALDATA(mv_par01,mv_par02,'DATAMAIOR')",,"G",,,,,,"@E 99/99/9999"}) //"De Data ?"
		AADD(aPERG,{STR0003,"D",08,0,"VALDATA(mv_par01, mv_par02, 'DATAMENOR')"                   ,,"G",,,,,,"@E 99/99/9999"}) //"Até Data ?"
		aTAMSX := TAMSX3("TAB_ORDEM")
		AADD(aPERG,{STR0004,"C",aTAMSX[1],aTAMSX[2],"SGA111PRAV(1)","TABSIT","G",,,,,,"@!"}) //"De Avaliação ?"
		AADD(aPERG,{STR0005,"C",aTAMSX[1],aTAMSX[2],"SGA111PRAV(2)","TABSIT","G",,,,,,"@!"}) //"Até Avaliação ?"
		aTAMSX := TAMSX3("TAB_CODASP")
		AADD(aPERG,{STR0006 ,"C",aTAMSX[1],aTAMSX[2],"If(Empty(mv_par05),.T., Existcpo('TA4',mv_par05))","TA4","G",,,,,,"@!"}) //"De Aspecto ?"
		AADD(aPERG,{STR0007,"C",aTAMSX[1],aTAMSX[2],"If(AteCodigo('TA4', mv_par05, mv_par06),.T.,.F.)" ,"TA4","G",,,,,,"@!"}) //"Até Aspecto ?"
		aTAMSX := TAMSX3("TAB_CODIMP")
		AADD(aPERG,{STR0008,"C",aTAMSX[1],aTAMSX[2],"If(Empty(mv_par07),.T., Existcpo('TAE',mv_par07))","TAE","G",,,,,,"@!"}) //"De Impacto ?"
		AADD(aPERG,{STR0009,"C",aTAMSX[1],aTAMSX[2],"If(AteCodigo('TAE', mv_par07, mv_par08),.T.,.F.)" ,"TAE","G",,,,,,"@!"}) //"Até Impacto ?"
		aTAMSX := TAMSX3("TAB_REVISA")
		AADD(aPERG,{STR0010,"C",aTAMSX[1],aTAMSX[2],"FVZ001('X1_REVISAO')","TDR","G",,,,,,"@!"})  //"Revisão ?"
		// Efetua criacao das perguntas
		NGCHKSX1(cGrupo, aPerg, .T.)
		*
		AADD(aHELP,{"."+cGRUPO+"01"+".",STR0011,.T.,Nil,Nil}) //"Informe um data inicio a ser considerada para o período."
		AADD(aHELP,{"."+cGRUPO+"02"+".",STR0012,.T.,Nil,Nil}) //"Informe um data fim a ser considerada para o período."
		AADD(aHELP,{"."+cGRUPO+"03"+".",STR0013+; //"Informe a partir de qual Avaliação deve filtrar a consulta. Pressione as "
		STR0014,.T.,Nil,Nil}) //"teclas [F3]+[Enter] para selecionar um Avaliação."
		AADD(aHELP,{"."+cGRUPO+"04"+".",STR0015+; //"Informe até qual Avaliação deve se filtrar a consulta. Pressione as teclas "
		STR0016+; //"[F3]+[Enter] para selecionar o Avaliação desejado ou digite ZZZZZZ neste campo "
		STR0017,.T.,Nil,Nil}) //"e o acima em branco para considerar todos os Avaliações."
		AADD(aHELP,{"."+cGRUPO+"05"+".",STR0018+; //"Informe a partir de qual Aspecto deve filtrar a consulta. Pressione as teclas "
		STR0019,.T.,Nil,Nil}) //"[F3]+[Enter] para selecionar um Aspecto."
		AADD(aHELP,{"."+cGRUPO+"06"+".",STR0020+; //"Informe até qual Aspecto deve se filtrar a consulta. Pressione as teclas "
		STR0021+; //"[F3]+[Enter] para selecionar o Aspecto desejado ou digite ZZZZZZ neste campo e o "
		STR0022,.T.,Nil,Nil})  //"acima em branco para considerar todos os Aspectos."
		AADD(aHELP,{"."+cGRUPO+"07"+".",STR0023+; //"Informe a partir de qual Impacto deve-se filtrar a consulta. Pressione as teclas "
		STR0024,.T.,Nil,Nil}) // "[F3]+[Enter] para selecionar um Impacto."
		AADD(aHELP,{"."+cGRUPO+"08"+".",STR0025+;  //"Informe até qual Impacto deve-se filtrar a consulta. Pressione as teclas "
		STR0026+; //"[F3]+[Enter] para selecionar o Impacto desejado ou digite ZZZZZZ neste campo e o "
		STR0027,.T.,Nil,Nil}) //"acima em branco para considerar todos os Impactos."
		AADD(aHELP,{"."+cGRUPO+"09"+".",STR0028+; //"Informe a revisao. Caso a revisao informada ja tenha desempenhos vinculados, "
		STR0029,.T.,Nil,Nil})  //"os mesmos serao apresentados com o flag de marcados."
		// Criacao dos helps das perguntas
		FOR nA := 1 TO LEN(aHELP)
			NGHELP(aHELP[nA,1],;
			aHELP[nA,2],;
			aHELP[nA,3],;
			aHELP[nA,4],;
			aHELP[nA,5])
		NEXT
		// De Avaliacao
		SX1->(DBSETORDER(1))
		IF (SX1->(DBSEEK(cGRUPO+"03")))
			SX1->(RECLOCK("SX1", .F.))
			SX1->X1_CNT01  := SPACE(TAMSX3("TAB_ORDEM")[1])
			SX1->(MSUNLOCK("SX1"))
		ENDIF
		// Ate Avaliacao
		SX1->(DBSETORDER(1))
		IF (SX1->(DBSEEK(cGRUPO+"04")))
			SX1->(RECLOCK("SX1", .F.))
			SX1->X1_CNT01  := REPLICATE("Z",TAMSX3("TAB_ORDEM")[1])
			SX1->(MSUNLOCK("SX1"))
		ENDIF
		// ATE ASPECTO
		SX1->(DBSETORDER(1))
		IF (SX1->(DBSEEK(cGRUPO+"06")))
			SX1->(RECLOCK("SX1", .F.))
			SX1->X1_CNT01  := REPLICATE("Z",TAMSX3("TAB_CODASP")[1])
			SX1->(MSUNLOCK("SX1"))
		ENDIF
		// ATE IMPACTO
		SX1->(DBSETORDER(1))
		IF (SX1->(DBSEEK(cGRUPO+"08")))
			SX1->(RECLOCK("SX1", .F.))
			SX1->X1_CNT01  := REPLICATE("Z",TAMSX3("TAB_CODIMP")[1])
			SX1->(MSUNLOCK("SX1"))
		ENDIF
	ENDIF
	IF PERGUNTE(cPERG)
		// CRIA A ESTRUTURA DO ARQUIVO TEMPORARIO
		aCAMPOS  := {}
		aHEADER  := {}
		aSX3ARQ  := {{"TMPA_FLAG","C",02,0}}
		aCPOTMPA := {{"TMPA_FLAG" ,," "}}
		SX3->(DBSETORDER(1))
		SX3->(DBSEEK("TAB",.T.))
		DO WHILE ! SX3->(EOF()) .AND.;
			SX3->X3_ARQUIVO == "TAB"
		
			IF SX3->X3_BROWSE == "S" .OR.;
				ALLTRIM(SX3->X3_CAMPO) == "TAB_REVISA" .OR.;
				ALLTRIM(SX3->X3_CAMPO) == "TAB_SITUAC" .OR.;
				ALLTRIM(SX3->X3_CAMPO) == "TAB_ORDEM"  .OR.;
				ALLTRIM(SX3->X3_CAMPO) == "TAB_CODASP"
			
				IF SX3->X3_CONTEXT <> "V"
					AADD(aSX3ARQ,{ALLTRIM(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
				ELSE
					AADD(aSX3ARQ,{ALLTRIM(SX3->X3_CAMPO),SX3->X3_TIPO,20,SX3->X3_DECIMAL})
				ENDIF
				IF SX3->X3_BROWSE == "S"
					AADD(aCPOTMPA,{ALLTRIM(SX3->X3_CAMPO),,AVSX3(ALLTRIM(SX3->X3_CAMPO),5)})
				ENDIF
			ENDIF
			SX3->(DBSKIP())
		ENDDO
		cFILEA   := E_CRIATRAB(,aSX3ARQ,"TMPA")
		INDREGUA("TMPA",cFILEA+ORDBAGEXT(),"DESCEND(TAB_REVISA)","AllwayTrue()","AllwaysTrue()",STR0030) //"Processando Arquivo Temporario"
		cFILEA2 := CRIATRAB(,.F.)
		INDREGUA("TMPA",cFILEA2+ORDBAGEXT(),"TAB_ORDEM+TAB_CODASP","AllwayTrue()","AllwaysTrue()",STR0030) //"Processando Arquivo Temporario"
		SET INDEX TO (cFILEA+ORDBAGEXT()),(cFILEA2+ORDBAGEXT())
		DBSETORDER(1)
		// Inicia proceso de incremento das tabelas
		PROCESSA( {|| lRESULT := INCTRBBRW() } )
		IF ! lRESULT
			MSGINFO(STR0031,STR0032) //"Nao ha dados para os Filtros informados !" ## "Atencao"
		ELSE
			DBSELECTAREA("TMPA")
			bOK      := {|| nBTOP := 1,IF(FVZ001("bOK"),oDLG:END(),nBTOP := 0)}
			bCANCEL  := {|| nBTOP := 0,oDLG:END()}
			aBUTTONS := {}
			nBTOP    := 0
			cREVISAO := MV_PAR09 //TMPA->TAB_REVISA
			DEFINE MSDIALOG oDLG TITLE STR0033 FROM aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL  //"Revisao / Desempelho"
			@ 13,010 SAY AVSX3("TAB_REVISA",5) PIXEL OF oDLG
			@ 13,055 MSGET cREVISAO PICTURE AVSX3("TAB_REVISA",6) SIZE 45,08 WHEN(EMPTY(cREVISAO	)) F3("TDR") ;
			VALID(FVZ001("cREVISA")) PIXEL OF oDLG HASBUTTON

			@ 13,280 MSGET cKEYPESQ WHEN(.F.) SIZE 60,08 PIXEL OF oDLG
			@ 13,340 MSGET cPESQUISA SIZE 60,08 PIXEL OF oDLG
			@ 13,400 BUTTON STR0034 SIZE 30,09 ACTION Eval(bPESQUISA) PIXEL OF oDLG //"&Pesquisa"

			aPOS           := POSDLG(oDLG)
			aPOS[1]        := aPOS[1]+20
			aPOS[3]        := aPOS[3]-15
			oMSELECT       := MSSELECT():New("TMPA","TMPA_FLAG",,aCPOTMPA,@lINVERTE,@cMARCA,aPOS)
			oMSELECT:BAVAL := {|| FVZ001("MARCA")}
			ACTIVATE MSDIALOG oDLG ON INIT ENCHOICEBAR(oDLG,bOK,bCANCEL,,aBUTTONS) CENTERED
			IF nBTOP == 1
				BEGIN TRANSACTION
				PROCESSA( {|| FVZ001("TMPA_TO_TAB") } )
				END TRANSACTION
			ENDIF
		ENDIF
	ENDIF
	IF SELECT("TMPA") # 0
		TMPA->(E_ERASEARQ(cFILEA))
	ENDIF
	TDR->(DBSETORDER(aTDR[1])) ; TDR->(DBGOTO(aTDR[2]))
	TAB->(DBSETORDER(aTAB[1])) ; TAB->(DBGOTO(aTAB[2]))
	TA4->(DBSETORDER(aTA4[1])) ; TA4->(DBGOTO(aTA4[2]))
	TAE->(DBSETORDER(aTAE[1])) ; TAE->(DBGOTO(aTAE[2]))
	TAF->(DBSETORDER(aTAF[1])) ; TAF->(DBGOTO(aTAF[2]))
	IF ! EMPTY(cOALIAS)
		DBSELECTAREA(cOALIAS)
	ENDIF
	
	// --------------------------------------- 
	//³ Retorna conteudo de variaveis padroes ³
	// ---------------------------------------
	NGRETURNPRM(aNGBEGINPRM)
	
RETURN(NIL)
//---------------------------------------------------------------------
/*/{Protheus.doc} FVZ001


@author LUCIANO CAMPOS DE SANTANA
@since 27/03/2013
@version MP11
/*/
//---------------------------------------------------------------------
FUNCTION FVZ001(cP_PARAM)
	LOCAL lRET,cOALIAS,cAUX
	
	lRET     := .T.
	cP_PARAM := IF(cP_PARAM==NIL,"",cP_PARAM)
	cOALIAS  := ALIAS()
	IF cP_PARAM == "X1_REVISAO" .OR.;
		cP_PARAM == "cREVISAO"
	
		cAUX := IF(cP_PARAM=="cREVISAO",cREVISAO,MV_PAR09)
		IF ! EMPTY(cAUX)
			TDR->(DBSETORDER(1))
			IF ! (TDR->(DBSEEK(XFILIAL("TDR")+AVKEY(cAUX,"TDR_REVISAO"))))
				MSGINFO(STR0035,STR0032) //"Revisao invalida !" ## "Atencao"
				lRET := .F.
			ENDIF
		ELSEIF cP_PARAM == "cREVISAO"
			IF EMPTY(cREVISAO)
				MSGINFO(STR0036,STR0032) //"Preenchimento Obrigatorio do campo Revisao !" ## "Atencao"
				lRET := .F.
			ENDIF
		ENDIF
	ELSEIF cP_PARAM == "bOK"
		IF ! FVZ001("cREVISAO")
			lRET := .F.
		ENDIF
	ELSEIF cP_PARAM == "MARCA"
		IF ! EMPTY(TMPA->TMPA_FLAG)
			TMPA->TMPA_FLAG := ""
		ELSE
			TMPA->TMPA_FLAG := cMARCA
		ENDIF
	ELSEIF cP_PARAM == "TMPA_TO_TAB"
		PROCREGUA(0)
		TMPA->(DBGOTOP())
		DO WHILE ! TMPA->(EOF())
			INCPROC(STR0037) // "Gravando..."
			TAB->(DBSETORDER(1))
			IF (TAB->(DBSEEK(XFILIAL("TAB")+TMPA->(TAB_ORDEM+TAB_CODASP))))
				TAB->(RECLOCK("TAB",.F.))
				IF ! EMPTY(TMPA->TMPA_FLAG)
					TAB->TAB_REVISA := cREVISAO
				ELSE
					TAB->TAB_REVISA := ""
				ENDIF
			ENDIF
			TMPA->(DBSKIP())
		ENDDO
	ELSEIF cP_PARAM == "bPESQUISA"
		cAUX := TMPA->(RECNO())
		TMPA->(DBSETORDER(2))
		IF ! (TMPA->(DBSEEK(ALLTRIM(cPESQUISA))))
			MSGINFO(STR0038,STR0032)  //"Ordem+Aspecto nao encontrada !" ## "Atencao"
			TMPA->(DBGOTO(cAUX))
		ENDIF
		TMPA->(DBSETORDER(1))
	ENDIF
	IF ! EMPTY(cOALIAS)
		DBSELECTAREA(cOALIAS)
	ENDIF

RETURN(lRET)
//---------------------------------------------------------------------
/*/{Protheus.doc} INCTRBBRW


@author LUCIANO CAMPOS DE SANTANA
@since 27/03/2013
@version MP11
/*/
//---------------------------------------------------------------------
STATIC FUNCTION INCTRBBRW()
	LOCAL cQRYA,lRET,/*lAPPEND,*/nA,cCPTMPA
	
	lRET  := .T.
	cQRYA := "SELECT * FROM "+RETSQLNAME("TAB")+ " WHERE"
	
	// CONDICAO PARA REVISAO
	IF ! EMPTY(MV_PAR09)
		cQRYA := cQRYA+" ( TAB_REVISA = '"+MV_PAR09+"' OR TAB_REVISA = ''"
	ELSE
		cQRYA := cQRYA+" ( TAB_REVISA = ''"
	ENDIF
	// CONDICAO PARA DATA
	IF ! EMPTY(MV_PAR01) .AND. ! EMPTY(MV_PAR02)
		cQRYA := cQRYA+" AND TAB_DTRESU >= '"+DTOS(MV_PAR01)+"' AND TAB_DTRESU <= '"+DTOS(MV_PAR02)+"'"
	ELSEIF ! EMPTY(MV_PAR01) .AND. EMPTY(MV_PAR02)
		cQRYA := cQRYA+" AND TAB_DTRESU >= '"+DTOS(MV_PAR01)+"'"
	ELSEIF EMPTY(MV_PAR01) .AND. ! EMPTY(MV_PAR02)
		cQRYA := cQRYA+" AND TAB_DTRESU <= '"+DTOS(MV_PAR02)+"'"
	ENDIF
	// CONDICAO PARA AVALIACAO
	IF ! EMPTY(MV_PAR03) .AND. ! EMPTY(MV_PAR04)
		cQRYA := cQRYA+" AND TAB_ORDEM >= '"+MV_PAR03+"' AND TAB_ORDEM <= '"+MV_PAR04+"'"
	ELSEIF ! EMPTY(MV_PAR03) .AND. EMPTY(MV_PAR04)
		cQRYA := cQRYA+" AND TAB_ORDEM >= '"+MV_PAR03+"'"
	ELSEIF EMPTY(MV_PAR03) .AND. ! EMPTY(MV_PAR04)
		cQRYA := cQRYA+" AND TAB_ORDEM <= '"+MV_PAR04+"'"
	ENDIF
	// CONDICAO PARA ASPECTO
	IF ! EMPTY(MV_PAR05) .AND. ! EMPTY(MV_PAR06)
		cQRYA := cQRYA+" AND TAB_CODASP >= '"+MV_PAR05+"' AND TAB_CODASP <= '"+MV_PAR06+"'"
	ELSEIF ! EMPTY(MV_PAR05) .AND. EMPTY(MV_PAR06)
		cQRYA := cQRYA+" AND TAB_CODASP >= '"+MV_PAR05+"'"
	ELSEIF EMPTY(MV_PAR05) .AND. ! EMPTY(MV_PAR06)
		cQRYA := cQRYA+" AND TAB_CODASP <= '"+MV_PAR06+"'"
	ENDIF
	// CONDICAO PARA IMPACTO
	IF ! EMPTY(MV_PAR07) .AND. ! EMPTY(MV_PAR08)
		cQRYA := cQRYA+" AND TAB_CODIMP >= '"+MV_PAR07+"' AND TAB_CODIMP <= '"+MV_PAR08+"'"
	ELSEIF ! EMPTY(MV_PAR07) .AND. EMPTY(MV_PAR08)
		cQRYA := cQRYA+" AND TAB_CODIMP >= '"+MV_PAR07+"'"
	ELSEIF EMPTY(MV_PAR07) .AND. ! EMPTY(MV_PAR08)
		cQRYA := cQRYA+" AND TAB_CODIMP <= '"+MV_PAR08+"'"
	ENDIF
	
	
  	cQRYA := cQRYA+") AND D_E_L_E_T_ = '' AND TAB_FILIAL = '"+XFILIAL("TAB")+"'"
	
	DBUSEAREA(.T.,"TOPCONN",TCGENQRY(,,CHANGEQUERY(cQRYA)),"QRYA",.F.,.T.)
	IF QRYA->(EOF()) .AND. QRYA->(BOF())
		lRET := .F.
	ENDIF
	PROCREGUA(0)
	DO WHILE ! QRYA->(EOF())
		IncProc(STR0039) //"Processando..."
		TMPA->(DBAPPEND())
		FOR nA := 1 TO TMPA->(FCOUNT())
			cCPTMPA := TMPA->(FIELDNAME(nA))
			IF QRYA->(FIELDPOS(cCPTMPA)) > 0
				cCTQRYA := QRYA->(FIELDGET(FIELDPOS(cCPTMPA)))
				IF VALTYPE(TMPA->(FIELDGET(nA))) == "D"
					cCTQRYA := CTOD(RIGHT(cCTQRYA,2)+"/"+SUBSTR(cCTQRYA,5,2)+"/"+LEFT(cCTQRYA,4))
				ENDIF
				TMPA->(FIELDPUT(nA,cCTQRYA))
			ENDIF
		NEXT
		// GRAVA DESCRICAO DO ASPECTO
		TA4->(DBSETORDER(1))
		TA4->(DBSEEK(XFILIAL("TA4")+TMPA->TAB_CODASP))
		TMPA->TAB_NOMASP := TA4->TA4_DESCRI
		// GRAVA DESCRICAO DO IMPACTO
		TAE->(DBSETORDER(1))
		TAE->(DBSEEK(XFILIAL("TAE")+TMPA->TAB_CODIMP))
		TMPA->TAB_NOMIMP := TAE->TAE_DESCRI
		// GRAVA DESCRICAO DO NIVEL
		TAF->(DBSETORDER(8))
		TAF->(DBSEEK(XFILIAL("TAF")+TMPA->TAB_CODNIV))
		TMPA->TAB_DESNIV := TAF->TAF_NOMNIV
		*
		IF ! EMPTY(TMPA->TAB_REVISA)
			TMPA->TMPA_FLAG := cMARCA
		ENDIF
		QRYA->(DBSKIP())
	ENDDO
	QRYA->(DBCLOSEAREA())
	TMPA->(DBGOTOP())
RETURN(lRET)
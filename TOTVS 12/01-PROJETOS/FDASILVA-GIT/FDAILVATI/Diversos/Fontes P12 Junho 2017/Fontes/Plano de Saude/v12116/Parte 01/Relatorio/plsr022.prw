#INCLUDE "plsr022.ch"
#INCLUDE "rwmake.ch"
#include "PROTHEUS.CH"
#Include "TOPCONN.CH"
#include "PLSMGER.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "Report.ch"

/* /
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммямммммммммммкмммммммямммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSR022    ╨Autor  ЁLuciano Aparecido  ╨ Data Ё  12/02/07   ╨╠╠
╠╠лммммммммммьмммммммммммймммммммомммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁExtrato UsuАrio                                             ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Plano de SaЗde - PLS                                       ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//PLSR022( BA3->BA3_CODINT,BA3->BA3_CODEMP,BA3->BA3_CONEMP,BA3->BA3_SUBCON,BA3->BA3_MATRIC,aPar:MATRIC,aPar:DTDE,aPar:DTATE,NIL      ,NIL      ,'ZZZZ'   ,'ZZ'     ,.T., __RELIMP )
Function PLSR022( cmv_par01      ,cmv_par02      ,cmv_par03      ,cmv_par04      ,cmv_par05      ,cmv_par06  ,cmv_par07,cmv_par08 ,cmv_par09,cmv_par10,cmv_par11,cmv_par12, Lweb, __RELIMP) 
 
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define Variaveis                                             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local wnrel
	Local cDesc1 		:= "Este programa tem como objetivo imprimir Extrato UsuАrio "
	Local cDesc2 		:= ""
	Local cDesc3 		:= ""
	Local cString 		:= "BD6"
	Local tamanho 		:= "M"     
	Local cFileName		:= "UTL"+CriaTrab(NIL,.F.)
	Local aret			:= {}
	Local cStatus		:=""
	
	Private cTitulo		:= "EXTRATO DE UTILIZACAO"
	Private aReturn 	:= { "Zebrado", 1,"Administracao", 2, 1, 1, "",1 }
	Private cPerg   	:= "PLR022"
	Private nomeprog	:= "PLSR022" 
	Private nLastKey	:=0
	Private cabec1  	:= ""
	Private cabec2  	:= ""
	Private cMatric		:= NIL
	Private nEmpCod		:= NIL
	Private cCodFami	:= NIL
	Private cValtotFam 	:= NIL
	Private nSubCont	:= NIL
	Private nCont		:= NIL  
	Private cPathSrvJ	:=  GETMV("MV_RELT")
	
	Private  cOperad  	:= ""
	Private  cEmpresa 	:= ""
	Private  cContrat 	:= ""
	Private	 cSubCont 	:= ""
	Private  cFamilia 	:= ""
	Private  cUsuario 	:= ""
	Private  dDataDe  	:= cTod('')
	Private  dDataAte		:= cTod('')
	
	Private  cAnoDe   	:= ""
	Private  cMesDe   	:= ""
	Private  cAnoAte  	:= ""
	Private  cMesAte  	:= ""
	Private  nFase    	:= 0
	Private  nCoPart  	:= 0     



	Default Lweb	:=.F.
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Envia controle para a funcao SETPRINT                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IF !lWEB
		wnrel := "PLSR022"
	Else
		wnrel:=cFileName
		nomeprog:=cFileName
	Endif
	
	
If cmv_par01 # Nil .and. Lweb
	cPerg := ""
	mv_par01 := cmv_par01
	mv_par02 := cmv_par02
	mv_par03 := cmv_par03
	mv_par04 := cmv_par04
	mv_par05 := cmv_par05
	mv_par06 := cmv_par06
	mv_par07 := cmv_par07
	mv_par08 := cmv_par08
	mv_par09 := cmv_par09
	mv_par10 := cmv_par10
	mv_par11 := cmv_par11
	mv_par12 := cmv_par12


	cStatus := alltrim(GetNewPar("MV_PLSPEXT","0"))+"/"

Else
	AtuSX1()
	Pergunte(cPerg,.F.)      
Endif

//wnrel := SetPrint(cAlias,cNomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,cTamanho,,.T.,.F.,,lWeb)
	
	wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,"",.T.,tamanho,,.T.)
    
    
If  lWeb
	SetPrintFile(wnrel)
EndIF
    
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa parametros do relatorio...                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	 cOperad  := mv_par01
	 cEmpresa := mv_par02
	 cContrat := mv_par03
	 cSubCont := mv_par04
	 cFamilia := mv_par05
	 cUsuario := mv_par06
	 dDataDe  := mv_par07
	 dDataAte := mv_par08
	 cAnoDe   := mv_par09
	 cMesDe   := mv_par10
	 cAnoAte  := mv_par11
	 cMesAte  := mv_par12
	 nFase    := mv_par13
	 nCoPart  := mv_par14

	If nLastKey == 27
	   Return
	End
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Configura impressora (padrao)                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	SetDefault(aReturn,cString) 
	
	If nLastKey == 27
	   Return ( NIL )
	End  
	
	
	If !Lweb
	RptStatus({|lEnd| PLSR022Imp(@lEnd,wnRel,cString,Lweb,cStatus)},cTitulo)
	Else
		aret:=PLSR022Imp(@lEnd,wnRel,cString,Lweb,cStatus)
	Endif
	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Emite relat╒rio                                                          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fim da rotina                                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aret)

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Fun??o    ЁPLSR022ImpЁ Autor Ё Luciano Aparecido     Ё Data Ё 12/02/07 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descri??o ЁImpressao 											       Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Sintaxe   ЁPLSR022Imp(lEnd,wnRel,cString)                              Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso       Ё                                                            Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function PLSR022Imp(lEnd,wnRel,cString,Lweb,cStatus)
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define variaveis...                                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local cbcont,cbtxt
	Local cSQL
	Local cSQL2
	Local cArqTrab := CriaTrab(nil,.F.)
	Local tamanho:= "G"
	Local nTotCo
	Local nTotSubCo := 0
	Local nTotCon:= 0
	Local nTotEmp:= 0
	Local nTotPgto
	Local nTotalGlo
	Local pUtiliz
	Local lAchou:= .F.
	Local nEmpresa:= NIL
	Local nContrato:= NIL
	Local nSContrat:= NIL
	Local cCpf := ''
	Local aValores := {0,0,0,0,0}
	Default cStatus :=""+"/"
	
 /*		If lWEB
	   		tamanho:="M"
		Endif  */
		
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Variaveis utilizadas para Impressao do Cabecalho e Rodape    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cbtxt    := SPACE(10)
	cbcont   := 0
	li       := 80
	m_pag    := 1
	
	nTipo:=GetMv("MV_COMP")
	
	
	dbSelectArea("BD6")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё CondiГУes de acordo com os parБmetros passados
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	IF !EMPTY(cFamilia) .AND. !EMPTY(cUsuario) .and. !Lweb
		ALERT("NЦo И possМvel gerar o relatСrio com o campo UsuАrio e o campo FamМlia preenchidos, preencha apenas um ou nenhum dos campos.")
		RETURN
	ENDIF
	
	cDecisao := ""
	cDeciFase := ""
	 
	IF !EMPTY(cUsuario)
	 	cDecisao := "BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO  = '" +cUsuario+"' AND "
	ELSEIF !EMPTY(cFamilia) .AND. EMPTY(cUsuario)
	 	cDecisao := "BD6_MATRIC = '" + cFamilia + "' AND "
	ENDIF
   
	If lWeb 
   		cDeciFase := "BD6_FASE IN (" + PLS_InSql(cStatus) + ") AND  "
	Else 	 
		IF nFase == 1
	 		cDeciFase := "BD6_FASE = 3 AND " 
		ELSEIF nFase == 2
	 		cDeciFase := "BD6_FASE = 4 AND "
		ELSEIF nFase == 3
			cDeciFase := "BD6_FASE = 2 AND "
		ENDIF
	Endif
		
	 
	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё SeleГЦo dos registros de acordo com os parБmetros
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSQL := "SELECT BD6_SUBCON, BD6_CODOPE, BD6_CONEMP, BD6_OPEUSR, BD6_FADENT, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DENREG, BD6_VLRTPF, BD6_DIGITO, BD6_ANOPAG, BD6_MESPAG, "
	cSQL += "BD6_NOMUSR, BD6_CODRDA, BD6_NOMRDA, BD6_FASE, BD6_DATPRO, BD6_QTDPRO, BD6_STAFAT, BD6_SITUAC, BD6_DESLOC,"
	cSQL += "BD6_CODPAD, BD6_CODPRO, BD6_DESPRO, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_VLRPAG, BD6_VLRTPF, BD6_MATVID, BD6_VLRGLO, BD6_CODPLA, BD6_TIPGUI "                                      
   	cSQL += "FROM "+RetSQLName("BD6") 
  	cSQL += " WHERE BD6_FILIAL  = '"+xFilial("BD6")+"' AND "
  	cSQL += "BD6_CODOPE = '" + cOperad + "' AND "
	cSQL += cDecisao
	cSQL += IF(!EMPTY(cEmpresa), "BD6_CODEMP = '" + cEmpresa + "' AND ", "")
    cSQL += IF(!EMPTY(cContrat), "BD6_CONEMP = '" + cContrat + "' AND ", "")
    cSQL += IF(!EMPTY(cSubCont), "BD6_SUBCON = '" + cSubCont + "' AND ", "")
    cSQL += "BD6_DATPRO >= '"+ DTOS(dDataDe)+ "' AND "
	cSQL += "BD6_DATPRO <= '"+ DTOS(dDataAte) +"' AND " 
    cSQL += "BD6_ANOPAG >= '" + cAnoDe+ "' AND "
    cSQL += "BD6_MESPAG >= '" + cMesDe+ "' AND "
    cSQL += "BD6_ANOPAG <= '" + cAnoAte+ "' AND "
    cSQL += "BD6_MESPAG <= '" + cMesAte+ "' AND "
    cSQL += cDeciFase
    If !lweb
    	IIF(nCoPart == 2, cSQL += "BD6_VLRTPF > 0 AND ","")       
    Endif
 	cSQL += RetSQLName("BD6") + ".D_E_L_E_T_ <> '*' " 
 	
	cSQL += " ORDER BY BD6_TIPGUI, BD6_CODEMP,  BD6_CONEMP, BD6_SUBCON"    
	
	PLSQuery(cSQL,cArqTrab)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Trata se nao existir registros...                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	(cArqTrab)->(DbGoTop())

	dbSelectArea(cArqTrab)
	SetRegua(RecCount())
   
   IF (cArqTrab)->(Eof()) 
   	If !lweb
		ALERT("NЦo existe registros a serem retornados")
		RETURN()
    Else
    	Return({.F.,STR0019,cPathSrvJ+wnrel+".##R"}) //"Nenhuma informaГЦo foi encontrada"
   	Endif
    	
	ENDIF
   
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicio da impressao dos detalhes...                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
    
    IF li > 58
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		li:=6
	End
	
    dbSelectArea("BA0")
	BA0->(dbSetOrder(1))
   		@ li, 040 PSay PadC(Alltrim(BA0->BA0_NOMINT),132)
		li++
		@ li, 040 PSay PadC(Alltrim(BA0->BA0_END)+" - CEP "+AllTrim(BA0->BA0_CEP)+" "+;
		AllTrim(BA0->BA0_CIDADE)+" ("+BA0->BA0_EST+")",132)
		li++
		@ li, 040 PSay Padc("C.G.C. "+Alltrim(Transform(BA0->BA0_CGC,PesqPict("BA0","BA0_CGC")))+ ;
				If(BA0->(FieldPos("BA0_INCEST"))>0, "  Insc.Est.: "+AllTrim(BA0->BA0_INCEST),"");
		       , 132)
		li:=li+3
   	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime cabeГalho de layout caso o campo mv_par06 esteja preenchido      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
	
	dbSelectArea("BTS")
	BTS->(dbSetOrder(1)) 
	BTS->(MsSeek(xFilial("BTS")+(cArqTrab)->(BD6_MATVID)))
	IF !EMPTY(cUsuario) .AND. EMPTY(cFamilia)
		@ li, 003 PSAY "MatrМcula         : " +(cArqTrab)->(BD6_OPEUSR+"."+BD6_CODEMP+"."+BD6_MATRIC+"."+BD6_TIPREG+"."+BD6_DIGITO)
	   	@ li, 060 PSay "Idade      : " + ALLTRIM(STR(If( Empty( BTS->BTS_DATNAS ),0, Calc_Idade( dDataBase,BTS->BTS_DATNAS ) ) ))
	   	li++                              
	   	@ li, 003 PSay "Nome BeneficiАrio : " + trim((cArqTrab)->BD6_NOMUSR)
		@ li, 060 PSay "Tp UsuАrio : " + IF(BA1->BA1_TIPUSU == "T","TITULAR", "DEPENDENTE")
		li++  
		@ li, 003 PSay "PerМodo           : " + DtoC(dDataDe)+ " a " +DtoC(dDataAte)
		@ li, 060 PSay "Plano      : " + BI3->BI3_CODIGO + " - " + BI3->BI3_DESCRI
		li++
	ELSE
		@ li, 003 PSay "PerМodo           : " + DtoC(dDataDe)+ " a " +DtoC(dDataAte)
	ENDIF	
	  	   
  	li++
  	@ li, 000 PSAY Replicate("-",221)
   	li++

	While ! (cArqTrab)->(Eof()) .And. ! lAchou			
		if (cArqTrab)->(BD6_VLRTPF) > 0 
			lAchou:=.T.
	    Endif
	(cArqTrab)->(DbSkip())
	Enddo
	li++
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime Campos do relatСrio caso o campo mv_par06 esteja preenchido      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   	IF !EMPTY(cUsuario)
		@ li, 000 PSay "Tipo        Data     CPF        Prestador        L.Dg. PEG     NЗmero   Loc.Atend.   Qtd   Procedimento"
		@ li, 125 PSay "           Den/Reg  Face   Valor             Valor                  Valor         Status Pgto"
		  li++
		@ li, 003 PSay "         Atend               ServiГo                                                    CСdigo   DescriГЦo "     	         		                     
		@ li, 142 PSay "          Co-Part.          Pagto                  Glosa"                         
		  li++
		@ li, 000 PSAY Replicate("-",221)
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime Campos do relatСrio caso o campo mv_par05 esteja preenchido ou mv_par05  e mv_par06 esteja vazio Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ELSE																									
	
		@ li, 003 PSAY "MatrМcula"
	   	@ li, 019 PSay "          Nome BeneficiАrio                               Idade   Tipo      Plano"
	   	@ li, 154 PSay "        Valor               Valor            Valor" 
	   	  li++ 
	   	@ li, 005 PSay "Data Event." 
	   	@ li, 019 PSay "Prest. SeviГo        L.Dg.  PEG     NЗmero  Loc.Atend."
	   	@ li, 089 PSay "Qtde  CСdigo   DescriГЦo        "
	   	@ li, 140 PSay "Den/Reg Face         Co-part.             pgto             Glosa     Status Pgto"
		  li++

		If EMPTY(mv_par05)
		 	@ li, 000 PSAY Replicate("-",221)
		EndIf
	ENDIF
	
		(cArqTrab)->(DbGoTop())
	
		nTotCo := 0
		nTotPgto:= 0
		nTotalGlo := 0
		
		While ! (cArqTrab)->(Eof())
	 		    IF li > 58
					cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
					li:=6
				End
				li++
	      		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	      		//Ё Imprime ServiГo realizado UsuАrio 	caso o campo mv_par06 esteja preenchido     Ё
	      		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	      		IF !EMPTY(cUsuario) .AND. EMPTY(cFamilia) 
 	   					Do Case 
	      					CASE (cArqTrab)->BD6_TIPGUI=='01'
     							cNomeTip := 'Consulta'
  							CASE (cArqTrab)->BD6_TIPGUI=='02'
							    If Empty((cArqTrab)->BD6_DENREG)
							    	cNomeTip := 'Exame'
							    Else 
							    	cNomeTip:= 'Odonto'
							    EndIf
							CASE (cArqTrab)->BD6_TIPGUI=='03'
							    cNomeTip := 'InternaГЦo'
							OTHERWISE
							     cNomeTip := 'Outros'
						ENDCASE
						
						dbSelectArea('BAU')
						dbSetOrder(1)
						cCpf := ' '
						If BAU->(dbSeek(xFilial('BD6')+(cArqTrab)->BD6_CODRDA)) .AND. BAU->BAU_TIPPE == 'F'
							cCpf := BAU->BAU_CPFCGC
						EndIf
						
						@ li, 000 PSay cNomeTip  // Tipo de Guia  /*Esse*/
		      	   		@ li, 011 PSay (cArqTrab)->BD6_DATPRO  // Data do atendimento 
		      	   		@ li, 020 PSay ALLTRIM(cCpf)  // CPF
			      		@ li, 032 PSay Subs((cArqTrab)->BD6_NOMRDA,1,16) // Nome do Prestador de ServiГo - RDA
						@ li, 049 PSay Subs((cArqTrab) -> BD6_CODLDP,1, 16) Picture PesqPict("BD6", "BD6_CODLDP")				//Local Dig.
						@ li, 054 PSay (cArqTrab) -> BD6_CODPEG Picture PesqPict("BD6", "BD6_CODPEG") 				//Peg.
						
						If !LWEB
							@ li, 050 PSay (cArqTrab) -> BD6_NUMERO Picture PesqPict("BD6", "BD6_NUMERO") 				//Numero.
							@ li, 059 PSay SUBS((cArqTrab) -> BD6_DESLOC, 1, 13) Picture PesqPict("BD6", "BD6_DESLOC") //Local Antendimento. 
							@ li, 070 PSay (cArqTrab)-> BD6_QTDPRO Picture PesqPict("BD6","BD6_QTDPRO")					//Qtde do Procedimento
							@ li, 079 PSay Transform((cArqTrab)->BD6_CODPRO,PesqPict("BD6","BD6_CODPRO")) 				//CСdigo Procedimento
							@ li, 088 PSay SUBSTR((cArqTrab)-> BD6_DESPRO,1, 37)  // DescriГЦo Procedimento
						Else
						   	@ li, 063 PSay (cArqTrab) -> BD6_NUMERO Picture PesqPict("BD6", "BD6_NUMERO")
						  	@ li, 072 PSay SUBS(ALLTRIM((cArqTrab) -> BD6_DESLOC),1,10)  //Local Antendimento. 
						   	@ li, 085 PSay (cArqTrab)-> BD6_QTDPRO //Picture PesqPict("BD6","BD6_QTDPRO")					//Qtde do Procedimento
							@ li, 091 PSay ALLTRIM((cArqTrab)-> BD6_CODPRO) //CСdigo Procedimento
							@ li, 100 PSay SUBSTR((cArqTrab)-> BD6_DESPRO,1, 37)  // DescriГЦo Procedimento
                        
						Endif

						@ li, 138 PSay (cArqTrab)-> BD6_DENREG  // Dente/RegiЦo
						@ li, 145 PSay SUBS((cArqTrab)-> BD6_FADENT,1,4)   // Face
						@ li, 153 PSay ALLTRIM(TRANSFORM((cArqTrab) -> BD6_VLRTPF, "@E 999,999.99")) // Valor Co-ParticipaГЦo
						@ li, 170 PSay ALLTRIM(TRANSFORM((cArqTrab) -> BD6_VLRPAG, "@E 999,999.99")) // Valor Pagamento
						@ li, 193 PSay ALLTRIM(TRANSFORM((cArqTrab) -> BD6_VLRGLO, "@E 999,999.99")) // Valor Glosa
						@ li, 207 PSay IF((cArqTrab) -> BD6_FASE == "4", "Faturado", "NЦo Faturado")   // Fase
					 
					 	nTotCo    += (cArqTrab)->(BD6_VLRTPF)
					 	nTotPgto  += (cArqTrab)->(BD6_VLRPAG)
					 	nTotalGlo += (cArqTrab)->(BD6_VLRGLO)
					 	
					 	Do Case 
	      					CASE (cArqTrab)->BD6_TIPGUI=='01'
     							aValores[1] += (cArqTrab)->(BD6_VLRTPF) + (cArqTrab)->(BD6_VLRPAG) - (cArqTrab)->(BD6_VLRGLO) //'Consulta'
  							CASE (cArqTrab)->BD6_TIPGUI=='02'
							    If Empty((cArqTrab)->BD6_DENREG)
							    	aValores[2] += (cArqTrab)->(BD6_VLRTPF) + (cArqTrab)->(BD6_VLRPAG) - (cArqTrab)->(BD6_VLRGLO) //'Exame'
							    Else 
							    	aValores[3] += (cArqTrab)->(BD6_VLRTPF) + (cArqTrab)->(BD6_VLRPAG) - (cArqTrab)->(BD6_VLRGLO) //'Odonto'
							    EndIf
							CASE (cArqTrab)->BD6_TIPGUI=='03'
							    aValores[4] += (cArqTrab)->(BD6_VLRTPF) + (cArqTrab)->(BD6_VLRPAG) - (cArqTrab)->(BD6_VLRGLO)  //'InternaГЦo'
							OTHERWISE
							     aValores[5] += (cArqTrab)->(BD6_VLRTPF) + (cArqTrab)->(BD6_VLRPAG) - (cArqTrab)->(BD6_VLRGLO) //'Outros'
						ENDCASE
					 	
						li++
			      		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			      		//Ё Acessa proximo registro...                                         Ё
			      		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      		(cArqTrab)->(DbSkip())
			    
			    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	      		//Ё Imprime ServiГo realizado UsuАrio 	caso o campo mv_par05 esteja preenchido ou mv_par05  e mv_par06 esteja vazioЁ
	      		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			    ELSEIF !EMPTY(cFamilia) .AND. EMPTY(cUsuario) .OR. EMPTY(cFamilia) .AND. EMPTY(cUsuario)
                      IF cCodFami !=  (cArqTrab)->(BD6_MATRIC) .AND.  !EMPTY(cCodFami)         
			                 	cSQL2 := "SELECT SUM(BM1_VALOR) AS BM1_VALOR  FROM " + RetSQLName("BM1")
						  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND BM1_SUBCON = '" + (cArqTrab)->(BD6_SUBCON) + "' AND "
								cSQL2 += RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "   		
						  		
						  		cSQL2 := ChangeQuery(cSQL2)
									  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"ValSubCon",.F.,.T.) 
			                      
			                 cSQL2 := "SELECT SUM(BM1_VALOR) as BM1_VALOR FROM " + RetSQLName("BM1")
						  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND 	BM1_CODINT = '" + cOperad + "' AND "
						  		cSQL2 += " BM1_CODTIP = '101' OR BM1_CODTIP = '102' AND " 
						  		cSQL2 += RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "  
						  		
						  		cSQL2 := ChangeQuery(cSQL2)
									  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"cValRece",.F.,.T.) 
											  		
						  		cValRece->(DbGoTop())
				  				dbSelectArea("cValRece")
				  			        
			                  pUtiliz := ((nTotCo - nTotPgto)/ cValRece->BM1_VALOR) * 100// Percentual Utilizado
							  		
							  		nTotCon += ValSubCon->BM1_VALOR
							  		
						  		@ li, 000 PSAY Replicate("-",221)
						  		li++
							  	@ li, 090 PSay "Total da FamМlia------->	Receita do Plano: " + TRANSFORM(ValSubCon->BM1_VALOR, "@E 999,999.99") 
								@ li, 158 PSay TRANSFORM(nTotCo, "@E 999,999.99")	 // Valor Total Co-ParticipaГЦo
							  	@ li, 177 PSay TRANSFORM(nTotPgto, "@E 999,999.99")  // Valor Total Pagamento
							  	@ li, 194 PSay TRANSFORM(nTotalGlo, "@E 999,999.99") // Valor Glosa
							  	@ li, 199 PSay STR(ROUND(pUtiliz,2)) +"%"//Utilizado
							  	li++	
							  	@ li, 000 PSAY Replicate("-",221) 
							  	li++
							  		
							  		nTotSubCo += ValSubCon->BM1_VALOR
							  		
							  	IF nSubCont != (cArqTrab)->(BD6_SUBCON) .AND. !EMPTY(nSubCont).AND. nEmpCod == (cArqTrab)->(BD6_CODEMP)	
							  			     
							  			     @li, 009 PSay "Total Sub-Contrato: "
								  			  @li, 114 PSay "Receita do Plano: " + TRANSFORM(nTotSubCo,"@E 999,999.99")
								  			  @li, 158 PSay TRANSFORM(nTotSubCo,"@E 999,999.99")
								  			  //@li, 177 PSay TRANSFORM(nTotSubCo,"@E 999,999.99")
								  			  //@li, 194 PSay TRANSFORM(nTotSubCo,"@E 999,999.99")
								  			  li++
								  		   
								  			  IF nCont != (cArqTrab)->(BD6_CONEMP) .AND. !EMPTY(nCont)
							  						cSQL2 := "SELECT SUM(BM1_VALOR) AS BM1_VALOR FROM " + RetSQLName("BM1")
											  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND BM1_CONEMP = '" + (cArqTrab)->(BD6_CONEMP) + "'" 
											  		cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
											  		
											  		cSQL2 := ChangeQuery(cSQL2)
														  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"ValCon",.F.,.T.) 
														  		
													ValCon->(DbGoTop())
												  	dbSelectArea("ValCon")
							  						
							  						@li, 006 PSay "Total Contrato: "
										  			@li, 114 PSay "Receita do Plano: " + TRANSFORM(nTotCon, "@E 999,999.99")
										  			@li, 158 PSay TRANSFORM(nTotCon,"@E 999,999.99")
										  			//@li, 177 PSay TRANSFORM(nTotCon,"@E 999,999.99")
										  			//@li, 194 PSay TRANSFORM(nTotCon,"@E 999,999.99")
										  			li++
							  						li++
							  						@li, 006 PSay "Contrato: " + (cArqTrab)->(BD6_CONEMP)
				                    				li++
				                    				dbSelectArea("ValCon")
											  		dbCloseArea()
											  		
											  		nTotEmp += nTotCon
											  		nTotCon   := 0
		                    				  ELSE
								  			  		li++
								  			  		li++
								  			  ENDIF
								  			  @li, 009 PSay "Sub-Contrato: " + (cArqTrab)->(BD6_SUBCON) + " - " + substr(Posicione("BQC",1,xFilial("BQC")+(cArqTrab)->(BD6_CODOPE)+;
						                    (cArqTrab)->(BD6_CODEMP)+(cArqTrab)->(BD6_CONEMP),"BQC_DESCRI"),1,30)
						                    	
						                    nTotSubCo := 0
		                    	ENDIF
							  	
							  	dbSelectArea("ValSubCon")
								dbCloseArea()
								dbSelectArea("cValRece")
								dbCloseArea()
									
								cValtotFam := 0
								nTotCo := 0
								nTotPgto:= 0
								nTotalGlo:= 0
								
								nSubCont:= (cArqTrab)->(BD6_SUBCON)
								nCont   := (cArqTrab)->(BD6_CONEMP)
					  	ENDIF
					  	
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodapИ caso parБmetros mv_par05  e mv_par06 esteja vazio
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  		    			IF EMPTY(cMatric) .AND. EMPTY(cFamilia) .AND. EMPTY(cUsuario) .OR. nEmpCod != (cArqTrab)->(BD6_CODEMP)
		                    		  		IF !EMPTY(nEmpCod)
				                    		
						                  		cSQL2 := "SELECT SUM(BM1_VALOR) AS BM1_VALOR  FROM " + RetSQLName("BM1")
											  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND BM1_SUBCON = '" + (cArqTrab)->(BD6_SUBCON) + "'"
											  		cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "  
											  		
											  		cSQL2 := ChangeQuery(cSQL2)
														  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"ValSubCon",.F.,.T.) 
														  		
											  		ValSubCon->(DbGoTop())
													dbSelectArea("ValSubCon")
							  			
									  				cSQL2 := "SELECT SUM(BM1_VALOR) AS BM1_VALOR FROM " + RetSQLName("BM1")
											  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND BM1_CONEMP = '" + (cArqTrab)->(BD6_CONEMP) + "'" 
											  		cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
											  		
											  		cSQL2 := ChangeQuery(cSQL2)
														  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"ValCon",.F.,.T.) 
														  		
													ValCon->(DbGoTop())
												  	dbSelectArea("ValCon")
											  		
													cSQL2 := "SELECT SUM(BM1_VALOR) AS BM1_VALOR FROM " + RetSQLName("BM1")
											  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND 	BM1_CODEMP = '" + (cArqTrab)->(BD6_CODEMP) + "'"  
											  		cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
											  		
											  		cSQL2 := ChangeQuery(cSQL2)
														  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"ValEmp",.F.,.T.) 
														  		
													ValEmp->(DbGoTop())
												  	dbSelectArea("ValEmp")
						
								  	  IF EMPTY(cFamilia) .AND. EMPTY(cUsuario)
								  			 
								  			  cSQL2 := "SELECT SUM(BM1_VALOR) as BM1_VALOR FROM " + RetSQLName("BM1")
										  	  cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND 	BM1_CODINT = '" + cOperad + "' AND "
										  	  cSQL2 += " BM1_CODTIP = '101' OR BM1_CODTIP = '102'" 
										  	  cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "	
										  		
										  	  cSQL2 := ChangeQuery(cSQL2)
											  dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"cValRece",.F.,.T.) 
															  		
											  cValRece->(DbGoTop())
											  dbSelectArea("cValRece")
								  			
								  			  ValSubCon->(DbGoTop())
								  			  ValCon->(DbGoTop())
								  			  ValEmp->(DbGoTop())

                                         nTotEmp+= nTotCon
                                       @li, 000 PSAY Replicate("-",221)
                                       li++  
								  			  @li, 009 PSay "Total Sub-Contrato: "
								  			  @li, 114 PSay "Receita do Plano: " + ALLTRIM(TRANSFORM(ValSubCon->BM1_VALOR,"@E 999,999.99"))
								  			  //@li, 158 PSay TRANSFORM(ValSubCon->BM1_VALOR,"@E 999,999.99")
								  			  //@li, 177 PSay TRANSFORM(ValSubCon->BM1_VALOR,"@E 999,999.99")
								  			  //@li, 194 PSay TRANSFORM(ValSubCon->BM1_VALOR,"@E 999,999.99")
								  			  li++
								  			  @li, 006 PSay "Total Contrato: "
								  			  @li, 114 PSay "Receita do Plano: " + ALLTRIM(TRANSFORM(nTotCon, "@E 999,999.99"))
								  			  //@li, 158 PSay TRANSFORM(nTotCon, "@E 999,999.99")
								  			  //@li, 177 PSay TRANSFORM(nTotCon,"@E 999,999.99")
								  			  //@li, 194 PSay TRANSFORM(nTotCon,"@E 999,999.99")
								  			  li++
								  			  @li, 003 PSay "Total Empresa: "
								  			  @li, 114 PSay "Receita do Plano: " + ALLTRIM(TRANSFORM(nTotEmp, "@E 999,999.99"))
								  			  //@li, 158 PSay TRANSFORM(nTotEmp, "@E 999,999.99")
								  			  //@li, 177 PSay TRANSFORM(nTotEmp,"@E 999,999.99")
								  			  //@li, 194 PSay TRANSFORM(nTotEmp,"@E 999,999,.99")
								  			
									  		  dbSelectArea("ValSubCon")
											  	dbCloseArea()
											  dbSelectArea("ValCon")
											  	dbCloseArea()
											  dbSelectArea("ValEmp")
											  	dbCloseArea()
											  dbSelectArea("cValRece")
											  	dbCloseArea()
											  dbSelectArea("BM1")
								ENDIF		
							
						      li++
		            	      li++
		            		   //@li, 000 PSAY Replicate("-",221)
		            		   //li++
		                     li++              			
		                    			
		            ENDIF   		
		       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	      		//Ё Imprime rodapИ caso parБmetros mv_par05  e mv_par06 esteja vazio
	      		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		            			nEmpresa:= (cArqTrab)->(BD6_CODEMP)
								nContrato:= (cArqTrab)->(BD6_CONEMP)
								nSContrat:= (cArqTrab)->(BD6_SUBCON)
		            			
		            			IF EMPTY(cFamilia) .AND. EMPTY(cUsuario)
		            			      	@li, 003 PSay "Empresa: " + (cArqTrab)->(BD6_CODEMP) + " - " + substr( Posicione("BG9",1,xFilial("BG9")+;
				                    	(cArqTrab)->(BD6_CODOPE)+(cArqTrab)->(BD6_CODEMP),"BG9_DESCRI"),1,30)+ Space(4) 
				                    		
				                    	li++
				                    	@li, 006 PSay "Contrato: " + (cArqTrab)->(BD6_CONEMP)
				                    	li++
				                    	@li, 009 PSay "Sub-Contrato: " + (cArqTrab)->(BD6_SUBCON) + " - " + substr(Posicione("BQC",1,xFilial("BQC")+(cArqTrab)->(BD6_CODOPE)+;
				                    	(cArqTrab)->(BD6_CODEMP)+(cArqTrab)->(BD6_CONEMP),"BQC_DESCRI"),1,30)
		                    	Else
		                    			@li, 000 PSAY Replicate("-",221)
		                    	EndIf
		                    	
           ENDIF
                    IF cMatric != (cArqTrab)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO) 
				      	    dbSelectArea("BTS")
							BTS->(dbSetOrder(1)) 
							BTS->(MsSeek(xFilial("BTS")+(cArqTrab)->(BD6_MATVID))) 
							
							dbSelectArea("BA1")
							BA1->(dbSetOrder(7)) 
							BA1->(MsSeek(xFilial("BA1")+(cArqTrab)->(BD6_MATVID))) 
	    	   
							dbSelectArea("BI3")
							BI3->(dbSetOrder(1))                                                                    
  	   						BI3->(MsSeek(xFilial("BI3")+(cArqTrab)->(BD6_CODOPE)+(cArqTrab)->(BD6_CODPLA)))
				      	    
				      	    If !EMPTY(MV_PAR05)
				      	    	@li, 000 PSAY Replicate("-",221)
				      	    EndIf
				      	    li++
				      	    li++
				      	    @ li, 003 PSay (cArqTrab)->(BD6_OPEUSR+"."+BD6_CODEMP+"."+BD6_MATRIC+"."+BD6_TIPREG+"."+BD6_DIGITO)//CСdigo famМlia
				      	    @ li, 028 PSay ALLTRIM((cArqTrab)->(BD6_NOMUSR))// Nome BeneficiАrio
				      	    @ li, 077 PSay ALLTRIM(STR(If(Empty(BTS->BTS_DATNAS),0, Calc_Idade(dDataBase,BTS->BTS_DATNAS)))) + " Anos"// Idade BeneficiАrio
				      	    @ li, 086 PSay BA1->BA1_TIPUSU// Tipo BeneficiАrio
				      	    @ li, 095 PSay BI3->BI3_CODIGO + " - " + BI3->BI3_DESCRI// Plano BeneficiАrio
				    		li++
				    		
				       ENDIF	
			    		@ li, 005 PSay (cArqTrab)->BD6_DATPRO  // Data do atendimento
			    		@ li, 018 PSay Subs((cArqTrab)->BD6_NOMRDA,1,16) 												// Nome da Prestador de ServiГo - RDA
			      		@ li, 041 PSay Subs((cArqTrab) -> BD6_CODLDP,1, 16) Picture PesqPict("BD6", "BD6_CODLDP") 	//Local Dig.
			      		@ li, 046 PSay (cArqTrab) -> BD6_CODPEG Picture PesqPict("BD6", "BD6_CODPEG") 				//Peg.
						@ li, 055 PSay (cArqTrab) -> BD6_NUMERO Picture PesqPict("BD6", "BD6_NUMERO") 				//Numero.

						
						@ li, 064 PSay SUBS((cArqTrab) -> BD6_DESLOC, 1, 13) Picture PesqPict("BD6", "BD6_DESLOC") //Local Antendimento.  
						@ li, 080 PSay (cArqTrab)-> BD6_QTDPRO Picture PesqPict("BD6","BD6_QTDPRO")					//Qtde do Procedimento
						@ li, 096 PSay Transform((cArqTrab)->BD6_CODPRO,PesqPict("BD6","BD6_CODPRO")) 				//CСdigo Procedimento
						@ li, 105 PSay SUBSTR((cArqTrab)-> BD6_DESPRO,1, 37)  // DescriГЦo Procedimento
						
						@ li, 143 PSay (cArqTrab)-> BD6_DENREG  // Dente/RegiЦo
						@ li, 150 PSay SUBS((cArqTrab)-> BD6_FADENT,1,4)  // Face
						@ li, 159 PSay TRANSFORM((cArqTrab) -> BD6_VLRTPF, "@E 999,999.99") // Valor Co-ParticipaГЦo
						@ li, 178 PSay TRANSFORM((cArqTrab) -> BD6_VLRPAG, "@E 999,999.99") // Valor Pagamento
						@ li, 195 PSay TRANSFORM((cArqTrab) -> BD6_VLRGLO, "@E 999,999.99") // Valor Glosa
						@ li, 207 PSay IF((cArqTrab) -> BD6_FASE == "4", "Faturado", "NЦo Faturado")   // Fase
					    
					 	nTotCo    := nTotCo    + (cArqTrab)->(BD6_VLRTPF)// Total co-participaГЦo
					 	nTotPgto  := nTotPgto  + (cArqTrab)->(BD6_VLRPAG)// Total Pago
					 	nTotalGlo := nTotalGlo + (cArqTrab)->(BD6_VLRGLO)// Total Glosa
					 						
						cMatric := (cArqTrab)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)//(cArqTrab)-> BD6_MATRIC
						
			      		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			      		//Ё Acessa proximo registro...                                         Ё
			      		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      		nEmpCod := (cArqTrab)->(BD6_CODEMP)
			      		cCodFami:= (cArqTrab)->(BD6_MATRIC) 
			      		(cArqTrab)->(DbSkip())
			      ENDIF   		
	      	EndDo    
    	     	
	  		dbSelectArea("BM1")
	  		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	      	//Ё Imprime resultados caso mv_par06 esteja preenchido
	      	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  		IF !EMPTY(cUsuario) .AND. EMPTY(cFamilia)
			  		cSQL2 := "SELECT * FROM " + RetSQLName("BM1")
			  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND 	BM1_MATUSU = '" + cUsuario + "' AND "
			  		cSQL2 += "	BM1_CODTIP = '101' OR BM1_CODTIP = '102'" 
			  		cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
			  		
			  		cSQL2 := ChangeQuery(cSQL2)
				    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"cValRece",.F.,.T.) 
					  		
					cValRece->(DbGoTop())
					dbSelectArea("cValRece")
	  		
	  		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	      	//Ё Imprime resultados caso mv_par05 esteja preenchido
	      	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
	  		ELSEIF !EMPTY(cFamilia) .AND. EMPTY(cUsuario)
	  				cSQL2 := "SELECT SUM(BM1_VALOR) as BM1_VALOR FROM " + RetSQLName("BM1")
			  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND 	BM1_CODINT = '" + cOperad + "' AND "
			  		cSQL2 += IF(!EMPTY(nEmpresa), "BM1_CODEMP = '" + nEmpresa + "' AND ", "")
    				cSQL2 += IF(!EMPTY(nContrato), "BM1_CONEMP = '" + nContrato + "' AND ", "")
    				cSQL2 += IF(!EMPTY(nSContrat), "BM1_SUBCON = '" + nSContrat + "' AND ", "") 
			  		cSQL2 += "	BM1_MATRIC = '" + cFamilia + "' AND BM1_CODTIP = '101' OR BM1_CODTIP = '102'" 
			  		cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
			  		
			  		cSQL2 := ChangeQuery(cSQL2)
								  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"cValRece",.F.,.T.) 
								  		
					cValRece->(DbGoTop())
					dbSelectArea("cValRece")
	  			
	  				dbSelectArea("cValRece")
	  				
	  		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	      	//Ё Imprime resultados caso mv_par05 ou mv_par06 esteja esteja preenchido
	      	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		
	  		ELSE
	  				cSQL2 := "SELECT SUM(BM1_VALOR) AS BM1_VALOR FROM " + RetSQLName("BM1")
					cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND BM1_SUBCON = '" + nSContrat + "'AND BM1_CODEMP = '" + nEmpresa + "'" 
					cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
					  		
					cSQL2 := ChangeQuery(cSQL2)
								  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"ValSubCon",.F.,.T.) 
								  		
					ValSubCon->(DbGoTop())
					dbSelectArea("ValSubCon")
	  			
			  		cSQL2 := "SELECT SUM(BM1_VALOR) AS BM1_VALOR FROM " + RetSQLName("BM1")
					cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND BM1_CONEMP = '" + nContrato + "' AND BM1_CODEMP = '" + nEmpresa + "'" 
					cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
					  		
					cSQL2 := ChangeQuery(cSQL2)
								  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"ValCon",.F.,.T.) 
								  		
					ValCon->(DbGoTop())
					dbSelectArea("ValCon")
					  		
					cSQL2 := "SELECT SUM(BM1_VALOR) AS BM1_VALOR FROM " + RetSQLName("BM1")
					cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND 	BM1_CODEMP = '" + nEmpresa + "'"  
					cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
					  		
					cSQL2 := ChangeQuery(cSQL2)
								  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"ValEmp",.F.,.T.) 
								  		
					ValEmp->(DbGoTop())
					dbSelectArea("ValEmp")
					
			  ENDIF
	  		
	  	    IF EMPTY(cFamilia) .AND. EMPTY(cUsuario)
	  			   cSQL2 := "SELECT SUM(BM1_VALOR) as BM1_VALOR FROM " + RetSQLName("BM1")
			  		cSQL2 += " WHERE BM1_FILIAL  = '" +xFilial("BM1") + "' AND 	BM1_CODINT = '" + cOperad + "' AND "
			  		cSQL2 += " BM1_CODTIP = '101' OR BM1_CODTIP = '102'" 
			  		cSQL2 += " AND " + RetSQLName("BM1") + ".D_E_L_E_T_ <> '*' "
			  		
			  		cSQL2 := ChangeQuery(cSQL2)
								  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL2),"cValRece",.F.,.T.) 
								  		
					cValRece->(DbGoTop())
					dbSelectArea("cValRece")
	  			
		  			li++
		  			li++
		  			@li, 207 PSay "% Utilizado"
		  			li++
		  			@li, 000 PSAY Replicate("-",221)
		  			li++
			  		li++
			  		pUtiliz := ((nTotCo - nTotPgto)/ cValRece->BM1_VALOR) * 100// Percentual Utilizado
		  		   
			  		@ li, 090 PSay "Total da FamМlia------->	Receita do Plano: " + TRANSFORM(ValSubCon->BM1_VALOR, "@E 999,999.99") 
			  	 	@ li, 167 PSay TRANSFORM(nTotCo, "@E 999,999.99") 	 // Valor Total Co-ParticipaГЦo
			  		@ li, 176 PSay TRANSFORM(nTotPgto, "@E 999,999.99")  // Valor Total Pagamento
			  		@ li, 194 PSay TRANSFORM(nTotalGlo, "@E 999,999.99") // Valor Glosa
			  		@ li, 199 PSay STR(ROUND(pUtiliz,2)) +"%"//Utilizado
			  		li++	
			  		@ li, 000 PSAY Replicate("-",221) 
			  		li++
			  		
		  			ValSubCon->(DbGoTop())
		  			ValCon->(DbGoTop())
		  			ValEmp->(DbGoTop())
		  			
		  			@li, 009 PSay "Total Sub-Contrato: "
		  			@li, 114 PSay "Receita do Plano: " + TRANSFORM(ValSubCon->BM1_VALOR,"@E 999,999.99")
		  			//@li, 158 PSay TRANSFORM(ValSubCon->BM1_VALOR,"@E 999,999.99")
		  			//@li, 177 PSay TRANSFORM(ValSubCon->BM1_VALOR,"@E 999,999.99")
		  			//@li, 194 PSay TRANSFORM(ValSubCon->BM1_VALOR,"@E 999,999.99")
		  			li++
		  			@li, 006 PSay "Total Contrato: "
		  			@li, 114 PSay "Receita do Plano: " + TRANSFORM(ValCon->BM1_VALOR, "@E 999,999.99")
		  			//@li, 158 PSay TRANSFORM(ValCon->BM1_VALOR, "@E 999,999.99")
		  			//@li, 177 PSay TRANSFORM(ValCon->BM1_VALOR,"@E 999,999.99")
		  			//@li, 194 PSay TRANSFORM(ValCon->BM1_VALOR,"@E 999,999.99")
		  			li++
		  			@li, 003 PSay "Total Empresa: "
		  			@li, 114 PSay "Receita do Plano: " + TRANSFORM(ValEmp->BM1_VALOR, "@E 999,999.99")
		  			//@li, 158 PSay TRANSFORM(ValEmp->BM1_VALOR, "@E 999,999.99")
		  			//@li, 177 PSay TRANSFORM(ValEmp->BM1_VALOR,"@E 999,999.99")
		  			//@li, 194 PSay TRANSFORM(ValEmp->BM1_VALOR,"@E 999,999.99")
	                	 
	  	 ELSEIF !EMPTY(mv_par05) 
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	      	//Ё Imprime resultados caso mv_par05 ou mv_par06 esteja preenchido
	      	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   	
				   	
				   	li++
				   	li++  
			  		@li, 206 PSay "% Utilizado"
			  		li++
			  		
			  		pUtiliz := ((nTotCo - nTotPgto)/ cValRece->BM1_VALOR) * 100// Percentual Utilizado
			  			
			  		@ li, 000 PSAY Replicate("-",221) 
			  		li++
			  		@ li, 087 PSay "Totais ------->	Receita do Plano: " + TRANSFORM(cValRece->BM1_VALOR, "@E 999,999.99")//ESSE
			  		@ li, 167 PSay TRANSFORM(nTotCo, "@E 999,999.99") 	 // Valor Total Co-ParticipaГЦo
			  		@ li, 176 PSay TRANSFORM(nTotPgto, "@E 999,999.99")  // Valor Total Pagamento
			  		@ li, 194 PSay TRANSFORM(nTotalGlo,"@E 999,999.99") // Valor Glosa
			  		@ li, 199 PSay STR(ROUND(pUtiliz,2)) +"%"//Utilizado
			  		cValRece->(DbSkip())
		  
		  ELSEIF 	!EMPTY(mv_par06)
		  
		  		    li++
				   	li++  
			  		@li, 206 PSay " Utilizado"
			  		li++
			  		
			  		pUtiliz := ((nTotCo - nTotPgto)/ cValRece->BM1_VALOR) * 100// Percentual Utilizado
			  			
			  		@ li, 000 PSAY Replicate("-",221) 
			  		li++
			  		@ li, 087 PSay "Totais ------->	Receita do Plano: " + TRANSFORM(cValRece->BM1_VALOR, "@E 999,999.99")
			  		@ li, 147 PSay TRANSFORM(nTotCo, "@E 999,999.99") 	 // Valor Total Co-ParticipaГЦo
			  		@ li, 165 PSay TRANSFORM(nTotPgto, "@E 999,999.99")  // Valor Total Pagamento
			  		@ li, 187 PSay TRANSFORM(nTotalGlo,"@E 999,999.99") // Valor Glosa
			  		@ li, 197 PSay STR(ROUND(pUtiliz,2)) //Utilizado
			  		li++
			  		@ li, 087 PSay "Total Consulta                 : " + TRANSFORM(aValores[1], "@E 999,999.99")
			  		li++                                                      
			  		@ li, 087 PSay "Total Exame                    : " + TRANSFORM(aValores[2], "@E 999,999.99")
			  		li++                                                      
			  		@ li, 087 PSay "Total Odontologia              : " + TRANSFORM(aValores[3], "@E 999,999.99")
			  		li++                                                      
			  		@ li, 087 PSay "Total InternaГЦo               : " + TRANSFORM(aValores[4], "@E 999,999.99")
			  		li++
			  		@ li, 087 PSay "Total Outros                   : " + TRANSFORM(aValores[5], "@E 999,999.99")
			  		cValRece->(DbSkip())					
		    		
		  ENDIF			  					  		
 		dbCloseArea()
	
	IF li != 80
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime rodape do relatorio...                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		roda(cbcont,cbtxt,tamanho)
	End
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Recupera a Integridade dos dados                             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea(cArqTrab)
	dbCloseArea()
    
    IF EMPTY(cFamilia) .AND. EMPTY(cUsuario)    
			dbSelectArea("ValSubCon")
			dbCloseArea()
			dbSelectArea("ValCon")
			dbCloseArea()
			dbSelectArea("ValEmp")
			dbCloseArea() 
			dbSelectArea("BD6")
	ENDIF
	
	IF select("ValSubCon") > 0
		dbSelectArea("ValSubCon")
			dbCloseArea()
		dbSelectArea("ValCon")
			dbCloseArea()
		dbSelectArea("ValEmp")
			dbCloseArea()
	ENDIF 
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Libera impressao                                                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Set Device To Screen
	
	If aReturn[5] = 1
   		Set Printer To
		dbCommitAll()
		IIF(!lWeb,OurSpool(wnrel),.t.)
	Endif

	MS_FLUSH()


Return({.T.,'',cPathSrvJ+wnrel+".##R"})
		
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fim do Relat╒rio                                                         Ё	
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	
	
	
	
	/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨ Programa Ё AtuSX1   ╨ Autor Ё TOTVS Protheus     ╨ Data Ё  19/10/2012 ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨ DescricaoЁ Atualizacao do SX1 - Perguntas                             Ё╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠Ё Uso      Ё AtuSX1     - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       Ё╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function AtuSX1()
Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aDados   := {}
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//
// Perguntas PLR022
//
aAdd( aDados, {'PLR022','01','Operadora ?','','','MV_CH0','C',4,0,0,'G','','MV_PAR01','','','','0001','','','','','','','','','','','','','','','','','','','','','B89PLS','N','','','',''} )
aAdd( aDados, {'PLR022','02','Empresa?','','','MV_CH0','C',4,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','B7APLS','N','','','',''} )
aAdd( aDados, {'PLR022','03','Contrato ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','B7BPLS','N','','','',''} )
aAdd( aDados, {'PLR022','04','Sub-contrato ?','','','MV_CH0','C',9,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','B7CPLS','','','','',''} )
aAdd( aDados, {'PLR022','05','Familia ?','','','MV_CH0','C',6,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'PLR022','06','Usuario ?','','','MV_CH0','C',17,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','BY2PLS','','','','',''} )
aAdd( aDados, {'PLR022','07','Data inicial ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','20010101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'PLR022','08','Data final ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','20121101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'PLR022','09','Ano de ?','','','MV_CH0','C',4,0,0,'G','','MV_PAR09','','','','2001','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'PLR022','10','Mes de ?','','','MV_CH1','C',2,0,0,'G','','MV_PAR10','','','','01','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'PLR022','11','Ano ate ?','','','MV_CH1','C',4,0,0,'G','','MV_PAR11','','','','2012','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'PLR022','12','Mes ate ?','','','MV_CH1','C',2,0,0,'G','','MV_PAR12','','','','12','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'PLR022','13','Fase ?','','','MV_CH1','C',1,0,4,'C','','MV_PAR13','1=Pronta','','','','','2=Faturada','','','','','3=Conferencia','','','','','4=Todas','','','','','','','','','','','','','',''} )
aAdd( aDados, {'PLR022','14','Apenas co-part ?','','','MV_CH1','C',1,0,2,'C','','MV_PAR14','1=Nao','','','','','2=Sim','','','','','','','','','','','','','','','','','','','','','','','',''} )


//
// Atualizando dicionАrio
//
dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

If SX1->( !dbSeek(aDados[14,1]+Space(Len(SX1->X1_GRUPO)-Len('PLR022'))+aDados[14,2])) // Significa que a pergunta nЦo existe.                                                
	
	// Se a pergunta 14 nЦo existe И porque o dicionario esta antigo. EntЦo apago todas pra recriar com a nova estrutura.
	If SX1->( dbSeek(aDados[1,1]+Space(Len(SX1->X1_GRUPO)-Len('PLR022'))+aDados[1,2]))	
		While !SX1->( Eof() ) .and. Alltrim(SX1->X1_GRUPO) == "PLR022"
			SX1->( RecLock("SX1", .F.) )
				SX1->( dbDelete() )
			SX1->(MsUnlock())
		
			SX1->(dbSkip())
		Enddo
	Endif
Endif

// Cria as perguntas que nЦo existe.
For nI := 1 To Len( aDados )
	If SX1->( !dbSeek(aDados[nI,1]+Space(Len(SX1->X1_GRUPO)-Len('PLR022'))+aDados[nI,2]))
		RecLock( "SX1", .T. )
		For nJ := 1 To Len( aDados[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aDados[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock()
	Endif
Next nI

RestArea( aAreaDic )
RestArea( aArea )

Return NIL
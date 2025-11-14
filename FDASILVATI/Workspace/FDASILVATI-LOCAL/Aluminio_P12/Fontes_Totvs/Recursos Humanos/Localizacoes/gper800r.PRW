#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER800.CH"
#INCLUDE "REPORT.CH"    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   ºGPER800R  ºAutor   º Totvs              º Data º  29/08/14    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.      ºImprime o Relatorio Livro de Saldos da Argentina.             º±±
±±º           º                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        º P11                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           º        º          º                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function GPER800R()
Local aArea	:= Getarea()
Local oReport 
Private lTabela:= .F.
Private cMesAno	:= ""     
Private cArqDBF := ""
Private cDatPgt := ""
   
	//-- Interface de impressao
	Pergunte("GPR800",.F.)      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01        //  Processo                                 ³
	//³ mv_par02        //  Procedimento                             ³
	//³ mv_par03        //  Periodo                                  ³
	//³ mv_par04        //  De Numero de Pagamento                   ³
	//³ mv_par05        //  Ate Numero de Pagamento                  ³
	//³ mv_par06        //  Filial                                   ³
	//³ mv_par07        //  Matricula                                ³
	//³ mv_par08        //  Tipo de impressao                        ³
	//³ mv_par09        //  Numero inicial da folha a imprimir       ³
	//³ mv_par10        //  quantidade de folhas a imprimir          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	
 	
 	oReport:= ReportDef()  
 	                                             
	oReport:PrintDialog() 
	
	#IFNDEF TOP     		
   		If lTabela       //Se criou tabela temporária, apaga a tabela.
			tLANC->(dbCloseArea()) 
			msErase(cArqDBF+".dbf")
		Endif
	#ENDIF			 
                                       
	
Restarea(aArea)
Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportDef ³ Autor ³ Totvs                 ³ Data ³ 29/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
                                  
Local aArea	:= Getarea()
//-- Objeto Relatorio
Local oReport  

//-- Objeto Section
Local oSection1
Local oSection2

//-- Objeto Function
Local oLiquido    

Local	cDesc		:=	STR0002 +" "+ STR0003 + STR0004 // "Emision del Libro de Sueldos" # "Ser  impresso de acordo com os parametros solicitados pelo" # "usuario." 

	//-- Inicio definicao do Relatorio
	DEFINE REPORT oReport NAME "GPER800r" TITLE OemToAnsi(STR0001) PARAMETER "GPR800" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION cDesc TOTAL IN COLUMN
                                     
		//-- Section de Funcionario
		DEFINE SECTION oSection1 OF oReport TABLES "SRA","SRC" TITLE STR0013 TOTAL IN COLUMN
		oSection1:SetHeaderBreak(.T.)
		oSection1:SetHeaderSection(.T.)
  	   	oSection1:SetLineStyle(.T.) 
  	   	oSection1:nlinesbefore:=5     
	   	oSection1:SetCols(2)
			DEFINE CELL NAME "RA_MAT" 		OF oSection1 ALIAS "SRA"
			DEFINE CELL NAME "RA_NOME" 		OF oSection1 ALIAS "SRA" SIZE 30 
			DEFINE CELL NAME "RA_ADMISSA"	OF oSection1 ALIAS "SRA" Title OemToAnsi(STR0030)
			DEFINE CELL NAME "RA_DEMISSA"	OF oSection1 ALIAS "SRA" Title OemToAnsi(STR0031)
			DEFINE CELL NAME "RA_NASC"		OF oSection1 ALIAS "SRA" 
			DEFINE CELL NAME "RA_CIC"		OF oSection1 ALIAS "SRA" PICTURE "999999999999" SIZE 12
			DEFINE CELL NAME "RA_NACIONA" 	OF oSection1 ALIAS "SRA" BLOCK {|| If(Empty(RA_NACIONA),"",Tabela("34",RA_NACIONA))} 	SIZE 12
			DEFINE CELL NAME "RA_SEXO"		OF oSection1 ALIAS "SRA" BLOCK {|| IIF((cQrySRA)->RA_SEXO == "M",STR0022,STR0023) }		SIZE 4
			DEFINE CELL NAME "RA_ESTCIVI" 	OF oSection1 ALIAS "SRA" BLOCK {|| If(Empty(RA_ESTCIVI),"",Tabela("33",RA_ESTCIVI))}	SIZE 14
			DEFINE CELL NAME "RA_CODFUNC"	OF oSection1 ALIAS "SRA" BLOCK {|| fDesc("SRJ",(cQrySRA)->RA_CODFUNC,"RJ_DESC") }       SIZE 30
			DEFINE CELL NAME "RA_CARGO"		OF oSection1 ALIAS "SRA" BLOCK {|| fDesc("SQ3",(cQrySRA)->RA_CARGO,"Q3_DESCSUM") }		SIZE 30
			DEFINE CELL NAME "RA_ENDEREC"	OF oSection1 ALIAS "SRA" SIZE 20
			DEFINE CELL NAME "RA_BAIRRO"	OF oSection1 ALIAS "SRA" 
			DEFINE CELL NAME "RA_CEP"		OF oSection1 ALIAS "SRA" BLOCK {|| IIF(empty((cQrySRA)->RA_CEP),"","(" + ALLTRIM((cQrySRA)->RA_CEP) + ")") }
			DEFINE CELL NAME "RA_ESTADO"  	OF oSection1 ALIAS "SRA" BLOCK {|| If(Empty(RA_ESTADO), "", Tabela("12",RA_ESTADO))} 	SIZE 15
			DEFINE CELL NAME "NRO.RECIBO"	OF oSection1             BLOCK {|| fDesc("SRC",(cQrySRA)->RA_MAT+(cQrySRA)->RA_PROCES+MV_PAR02+MV_PAR03,"SRC->RC_SEQIMP",,(cQrySRA)->RA_FILIAL,6) } 	SIZE 30 //+

			oSection1:Cell("RA_NOME"):SetCellBreak(.T.)
			//-- Section de Dependentes
			DEFINE SECTION oSection2 OF oSection1 TABLES "SRB" TITLE STR0014 TOTAL IN COLUMN
		
				DEFINE CELL NAME "RB_NOME"		OF oSection2 ALIAS "SRB"
				DEFINE CELL NAME "RB_GRAUPAR"	OF oSection2 ALIAS "SRB" BLOCK {|| IF(RB_GRAUPAR == "C",STR0024,IF(RB_GRAUPAR == "F",STR0025,STR0026))}
				DEFINE CELL NAME "DATA"			OF oSection2 ALIAS "SRB" BLOCK {|| IF(RB_GRAUPAR == "C",STR0027 + dtoc(RB_DTCASAM),STR0028 + dtoc(RB_DTNASC))} TITLE STR0019 SIZE 20
	
Restarea(aArea)
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrintReport³ Autor ³ Totvs                   ³ Data ³ 29/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Verbas dos Funcionarios.                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PrintReport(oReport)     
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis Locais                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aArea			:= Getarea()
//-- Objeto
Local oSection1 	:= oReport:Section(1) 		// Funcionario
Local oSection2 	:= oSection1:Section(1)		// Dependente
Local oSection3 	:= oSection1:Section(2)		// Lancamentos
Local oSection4 	:= oSection1:Section(2)		// Lancamentos

//-- String
Local cFiltro		:= ""
Local cFiltro2		:= ""
Local cAcessaSRB  	:= &("{ || " + ChkRH("GPER800","SRB","2") + "}")
Local cAcessaSRC  	:= &("{ || " + ChkRH("GPER800","SRC","2") + "}")
Local cAcessaSRD  	:= &("{ || " + ChkRH("GPER800","SRD","2") + "}")

Local nReg			:= 0
Local nX			:= 0

Local X				:= 1    
Local aEmpresas		:={} 
Local nEmpDe 		            
Private cFilialDe   := mv_par06
Private cFilialAte  := mv_par07

Private cProcFunc 	:= "(" 
Private cSvProcesso 	:= mv_par01
Private nTamProc		:=	GetSx3Cache( "RCJ_CODIGO" , "X3_TAMANHO" )  
Private nTam 			:= Len(Alltrim(cSvProcesso))  

Public nIni			:= 0   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis Privadas                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cAcessaSRA  	:= &("{ || " + ChkRH("GPER800","SRA","2") + "}")
Private cProcAnt:= ""
Private cFilAnt := ""		

DbSelectArea('RCH')
dbSetOrder( RetOrder("RCH","RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG") )  

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Desmembrar Processo e Roteiro de Calculo                     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

cSvProcesso 	:= mv_par01
For X := 1 to nTam Step nTamProc
	cProcFunc += "'" + Substr(cSvProcesso, X, nTamProc) + "',"
Next X
cProcFunc 		:= Substr( cProcFunc, 1, Len(cProcFunc)-1) + ")"


aEmpresas	:= FwAllFilial(,,,.F.)	// seleção de todas filiais de todas empresas
nEmpDe		:= iif(aScan(aEmpresas,cFilialDe)==0,1,aScan(aEmpresas,cFilialDe))  
cFilialDe	:= aEmpresas[nEmpDe]

	
oReport:HideHeader()
oReport:HideFooter()
			                                                             
#IFDEF TOP                                                              

	//-- Section de Lancamentos
	
	DEFINE SECTION oSection3 OF oSection1 TABLES "SRC", "SRV" TITLE STR0015 TOTAL IN COLUMN
	oSection3:SetHeaderBreak(.T.)
		DEFINE CELL NAME "RC_PD"		OF oSection3 ALIAS "SRC"          	BLOCK {|| (cQryLanc)->RD_PD}
		DEFINE CELL NAME "RV_DESC"		OF oSection3 ALIAS "SRV"            BLOCK {|| (cQryLanc)->RV_DESC}
		DEFINE CELL NAME "RC_HORAS"		OF oSection3 ALIAS "SRC" 			   										PICTURE "999.99"   BLOCK {|| (cQryLanc)->RD_HORAS} SIZE 08
		DEFINE CELL NAME "PROVENTOC"	OF oSection3 ALIAS "SRC" 							TITLE STR0016+" CON" 	PICTURE "@EZ 9,999,999.99" BLOCK {|| IF(((cQryLanc)->RV_TIPOCOD == "1" .And. (cQryLanc)->RV_CLASIF!="N"),(cQryLanc)->RD_VALOR,0)} SIZE 16
		DEFINE CELL NAME "PROVENTOS"	OF oSection3 ALIAS "SRC" 							TITLE STR0016+" SIN" 	PICTURE "@EZ 9,999,999.99" BLOCK {|| IF(((cQryLanc)->RV_TIPOCOD == "1" .And. (cQryLanc)->RV_CLASIF=="N"),(cQryLanc)->RD_VALOR,0)} SIZE 16
		DEFINE CELL NAME "DESCONTOS"	OF oSection3 ALIAS "SRC" 							TITLE STR0017 			PICTURE "@EZ 9,999,999.99" BLOCK {|| IF((cQryLanc)->RV_TIPOCOD == "2"							,(cQryLanc)->RD_VALOR,0)} SIZE 16


	cQrySRA := GetNextAlias()
	//Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
	MakeSqlExpr("GPR800")

	cOrdem := "%RA_FILIAL,RA_MAT%"
	
	cDtIni := MV_PAR03+"01"    
	cUltdt := dtos(lastdate(stod(cDtIni)+1))
	cDtFim := dtos(lastdate(stod(cDtIni)))   
	cFiltro := "% RA_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte + "' AND "
	cFiltro += " RA_PROCES IN " + cProcFunc + "  AND "
    cFiltro += " RA_MAT BETWEEN 	'" + MV_PAR08 + "' AND '" + MV_PAR09 + "' AND " 
	cFiltro += " RA_ADMISSA < '"+ cUltDt + "' AND "
	cFiltro += " (RA_DEMISSA = ('"+ Space(8) + " ') OR " 
	cFiltro += " (RA_DEMISSA BETWEEN '"+ cDtIni + "' AND '"+ cDtFim + "') OR RA_DEMISSA >'"+ cDtFim+"' )  %" 
	

	  
	BEGIN REPORT QUERY oSection1
		BeginSql alias cQrySRA 
			%noparser% //nao passa pelo topconnect
			SELECT RA_FILIAL,RA_MAT,RA_NOME,RA_ADMISSA,RA_DEMISSA,RA_NASC,RA_CIC,RA_NACIONA,RA_SEXO,RA_ESTCIVI,RA_CODFUNC,RA_CARGO,RA_ENDEREC,
			RA_BAIRRO,RA_CEP,RA_ESTADO,RA_MUNICIP,RA_CODFUNC,RA_CATFUNC,RA_CARGO,RA_PROCES,RA_SITFOLH
			FROM %table:SRA% SRA                                        
			Where %exp:cFiltro%
					   AND SRA.%notDel%
		EndSql
	
	END REPORT QUERY oSection1 //PARAM mv_par06, mv_par07  
    
#ELSE 
      

	//-- Section de Lancamentos
	DEFINE SECTION oSection3 OF oSection1 TABLES "tLanc", "SRV" TITLE STR0015 TOTAL IN COLUMN
	oSection3:SetHeaderBreak(.T.)

		DEFINE CELL NAME "PD"			OF oSection3 ALIAS "tLanc"             
		DEFINE CELL NAME "RV_DESC"		OF oSection3 ALIAS "SRV"       
		DEFINE CELL NAME "HORAS"		OF oSection3 ALIAS "tLanc" 			   										PICTURE "999.99" SIZE 08                                                                             
		DEFINE CELL NAME "PROVENTOC"	OF oSection3 ALIAS "SRC" 							TITLE STR0016+" CON" 	PICTURE "@EZ 9,999,999.99" BLOCK {|| IF((SRV->RV_TIPOCOD == "1" .And. SRV->RV_CLASIF!="N"),("tLANC")->VALOR,0)} SIZE 16
		DEFINE CELL NAME "PROVENTOS"	OF oSection3 ALIAS "SRC" 							TITLE STR0016+" SIN" 	PICTURE "@EZ 9,999,999.99" BLOCK {|| IF((SRV->RV_TIPOCOD == "1" .And. SRV->RV_CLASIF=="N"),("tLANC")->VALOR,0)} SIZE 16
		DEFINE CELL NAME "DESCONTOS"	OF oSection3 ALIAS "SRC" 							TITLE STR0017 			PICTURE "@EZ 9,999,999.99" BLOCK {|| IF(SRV->RV_TIPOCOD == "2"						    ,("tLANC")->VALOR,0)} SIZE 16

		DEFINE CELL NAME "DATAS"		OF oSection3 ALIAS "tLanc"		

		//-- Posiciona as tabelas de verbas e tipo de ausencia
		TRPosition():New(oSection3,"SRV",1,{|| fwxFilial("SRV") + ("tLANC")->PD}) 
		
		
	DbSelectArea('SRC')               
	DbSetOrder(1)
	DbSelectArea('SRD')
	DbSetOrder(1)
	
	dbSelectArea('SRB')
	dbSetOrder(1)
	dbSelectArea('SRV')
	dbSetOrder(1)
                     
	cQrySRA 	:= "SRA"
	cFiltro 	:= ""

	//Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
	MakeAdvplExpr("GPR800")
	dbSelectArea(cQrySRA)

	cIndCond	:= "RA_FILIAL+RA_MAT"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz filtro no arquivo...                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//-- Adiciona no filtro o parametro tipo Range
	//-- Filial
	If !Empty(mv_par06)
		cFiltro := mv_par06
	EndIf                 

	//-- Matricula
	If !Empty(mv_par07)
		If !Empty(cFiltro)
			cFiltro += " .AND. "
		EndIf	
		cFiltro += mv_par07
	EndIf                 

  	oSection1:SetFilter(,cIndCond)     
  	
  	
#ENDIF	

oSection1:SetLineCondition({|| fCondSRA(oSection1) })

//-- Relaciona a Section Filha (Dependente) com a Section Pai (Funcionario)
oSection2:SetRelation({|| (cQrySRA)->RA_FILIAL + (cQrySRA)->RA_MAT },"SRB",1,.T.)

//-- Condicao de relacionamento da secao filha em relacao a sua secao pai
//-- Filial e matricula da tabela de funcionarios (SRA) com a tabela de dependente (SRB)
oSection2:SetParentFilter({|cParam| SRB->RB_FILIAL + SRB->RB_MAT == cParam},{|| (cQrySRA)->RA_FILIAL + (cQrySRA)->RA_MAT })

oSection2:SetLineCondition({|| Eval(cAcessaSRB) })                                                 

 
#IFDEF TOP
	cQryLanc := GetNextAlias()
   
	cFiltro := "% RC_PROCES IN "+ cProcFunc 
	cFiltro2:= "% RD_PROCES IN "+ cProcFunc 
	  
	cFiltro += " AND ( RC_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte + "' )" 
	cFiltro2+= " AND ( RD_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte + "' )" 
	
	cFiltro += " AND ( RC_MAT BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "' )" 
	cFiltro2+= " AND ( RD_MAT BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "' )" 
	  	  
	//-- Roteiro
	If !Empty(mv_par02)	
		cFiltro += " AND RC_ROTEIR = '" + mv_par02 + "'"
		cFiltro2+= " AND RD_ROTEIR = '" + mv_par02 + "'"
	EndIf
	
	//-- Periodo  
	If !Empty(mv_par03)	
		cFiltro += " AND RC_PERIODO = '" + mv_par03 + "'"
		cFiltro2+= " AND RD_PERIODO = '" + mv_par03 + "'"
	EndIf
	                  
	//-- Numero de Pagamento
	cFiltro += " AND RC_SEMANA BETWEEN '" + mv_par04 + "' AND '"  + mv_par05 + "' %"
	cFiltro2 += " AND RD_SEMANA BETWEEN '" + mv_par04 + "' AND '"  + mv_par05 + "' %"
    
    
	BEGIN REPORT QUERY oSection3
		BeginSql alias cQryLanc
			%noparser% //nao passa pelo topconnect
			SELECT RC_FILIAL RD_FILIAL, 
				   RC_MAT RD_MAT,
				   RC_PD RD_PD,
				   RC_HORAS RD_HORAS,
				   RC_VALOR RD_VALOR, 
				   RC_DATA RD_DATPGT,
				   RV_TIPOCOD, 
				   RV_CLASIF,				   
				   RV_DESC,           
				   RC_ROTEIR RD_ROTEIR
			FROM %Table:SRC% SRC Left Join %Table:SRV% SRV On RC_PD = RV_COD
			WHERE %exp:cFiltro%
					   AND SRC.%notDel%
					   AND SRV.%notDel% 
					   AND SRV.RV_TIPOCOD IN ('1','2')
			UNION 
			SELECT RD_FILIAL, 
				   RD_MAT, 
				   RD_PD,
				   RD_HORAS,
				   RD_VALOR, 
                   RD_DATPGT,				   				   				   
				   RV_TIPOCOD, 
   				   RV_CLASIF,
				   RV_DESC,
				   RD_ROTEIR
			FROM %Table:SRD% SRD Left Join %Table:SRV% SRV On RD_PD = RV_COD
			WHERE %exp:cFiltro2%
					   AND SRD.%notDel%
					   AND SRV.%notDel% 
					   AND SRV.RV_TIPOCOD IN ('1','2')
		EndSql	
	END REPORT QUERY oSection3     

    (cQryLanc)->(DbGoTop())
    cDatPgt:=DToc((cQryLanc)->RD_DATPGT)
	Do While (cQryLanc)->(!Eof())
		If (cQryLanc)->RD_ROTEIR == MV_PAR02
		    cDatPgt:=Dtoc((cQryLanc)->RD_DATPGT)
		Endif
		(cQryLanc)->(DbSkip())
	End     

	//-- Condicao de relacionamento da secao filha em relacao a sua secao pai
	//-- Filial e matricula da tabela de funcionarios (SRA) com a tabela de lancamentos (SRC)
	oSection3:SetParentFilter({|cParam| (cQryLanc)->RD_FILIAL + (cQryLanc)->RD_MAT == cParam},{|| (cQrySRA)->RA_FILIAL + (cQrySRA)->RA_MAT })
	
#ELSE         

	oSection3:SetRelation({|| (cQrySRA)->RA_FILIAL + (cQrySRA)->RA_MAT },"tLANC",1,.T.)  
	oSection3:SetParentFilter({|cParam| ("tLANC")->FILIAL + ("tLANC")->MAT == cParam},{|| (cQrySRA)->RA_FILIAL + (cQrySRA)->RA_MAT })	
	
#ENDIF
	
	oSection3:SetLineCondition({|| Eval(cAcessaSRC)  })       

//-- Define o total da regua da tela de processamento do relatorio
oReport:SetMeter((cQrySRA)->( RecCount() ))  

nIni := MV_PAR11

If MV_PAR10 == 1
	oSection1:Hide() 		// Funcionario
	oSection2:Hide()		// Dependente
	oSection3:Hide()		// Lancamentos

	nFim := (nIni+ MV_PAR12)-1
	For nx := nIni to nfim
	   nIni := nX
	   oReport:StartPage()
	   fCabec( oReport )
	   oReport:EndPage()
	Next	   
Else
	#IFDEF TOP                                                              

		//-- Total do Funcionario e Total da Empresa
		DEFINE FUNCTION NAME "TOTAL1"	FROM oSection3:Cell("PROVENTOC")	FUNCTION SUM 	TITLE STR0016+" CON" 	OF oSection1
		DEFINE FUNCTION NAME "TOTAL2"	FROM oSection3:Cell("PROVENTOS")	FUNCTION SUM 	TITLE STR0016+" SIN" 	OF oSection1		
		DEFINE FUNCTION NAME "TOTAL3"	FROM oSection3:Cell("DESCONTOS")	FUNCTION SUM 	TITLE STR0017			OF oSection1
		DEFINE FUNCTION oLiquido 		FROM oSection3:Cell("DESCONTOS") 	FUNCTION ONPRINT 	TITLE STR0021 OF oSection1 FORMULA {|| oSection1:GetFunction("TOTAL1"):GetLastValue() + oSection1:GetFunction("TOTAL2"):GetLastValue() - oSection1:GetFunction("TOTAL3"):GetLastValue() }
		oLiquido:ShowHeader()
	//	EndSection ( )

	#ELSE         
		//-- Total do Funcionario e Total da Empresa
		DEFINE FUNCTION 				FROM oSection1:Cell("RA_MAT")		FUNCTION COUNT 	TITLE STR0013 NO END SECTION
		DEFINE FUNCTION NAME "TOTAL1"	FROM oSection3:Cell("PROVENTOC")	FUNCTION SUM 	TITLE STR0016+" CON" 	OF oSection1
		DEFINE FUNCTION NAME "TOTAL2"	FROM oSection3:Cell("PROVENTOS")	FUNCTION SUM 	TITLE STR0016+" SIN" 	OF oSection1		
		DEFINE FUNCTION NAME "TOTAL3"	FROM oSection3:Cell("DESCONTOS")	FUNCTION SUM 	TITLE STR0017			OF oSection1
		DEFINE FUNCTION oLiquido 		FROM oSection3:Cell("DESCONTOS") 	FUNCTION ONPRINT 	TITLE STR0021 OF oSection1 FORMULA {|| oSection1:GetFunction("TOTAL1"):GetLastValue() + oSection1:GetFunction("TOTAL2"):GetLastValue() - oSection1:GetFunction("TOTAL3"):GetLastValue() }
		oLiquido:ShowHeader()      

	#ENDIF
EndIf

//-- Impressao na quebra de pagina - Impressao das informacoes da Empresa e Filial
If MV_PAR10 == 3 
	oReport:OnPageBreak({|| fCabec(oReport) })
ElseIf MV_PAR10 == 2 
	oReport:OnPageBreak({|| fPulaLinha(oReport) })
EndIf	

//-- Impressao do Relatorio
oSection1:Print()

Restarea(aArea)
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fCondSRA   ³ Autor ³ Totvs                   ³ Data ³ 29/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a linha deve ser impressa                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/   
Static Function fCondSRA(oSection) 

Local aArea	:= Getarea()
Local lRetorno	:= .T.  
Local cQryLanc 	:= "QSRC" 
Local cFiltro	:= ""
Local cFiltro2	:= ""
Local cMatric	:= (CQRYSRA)->RA_MAT 
            

   If !((cQrySRA)->RA_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRA)
  	   lRetorno := .F.
  	EndIf
    
	cAnoMes:=MV_PAR04
		 
	
	#IFNDEF TOP  
	                  
	If (cQrySRA)->RA_FILIAL <> cFilAnt .Or. (cQrySRA)->RA_PROCES <> cProcAnt	  
		    
		If lTabela
			tLANC->(dbCloseArea())
			msErase(cArqDBF+".dbf")
		Endif
		
			AADD(aFields,{"FILIAL" ,"C", FWGETTAMFILIAL,0}) 
			AADD(aFields,{"MAT","C",06,0})
			AADD(aFields,{"PROCES","C",05,0})
			AADD(aFields,{"ROTEIR","C",03,0})
			AADD(aFields,{"PERIODO","C",06,0})
			AADD(aFields,{"SEMANA","C",02,0})
			AADD(aFields,{"PD","C",03,0})
			AADD(aFields,{"HORAS","N",06,0})
			AADD(aFields,{"VALOR","N",12,0})	
			AADD(aFields,{"DATAS","D",08,0})
		
			cArqDBF  := CriaTrab(aFields,.T.)
		
			DbUseArea( .T., , cArqDBF, 'tLANC', .F. )		
			dbCreateIndex( "1","FILIAL+MAT",{|| FILIAL + MAT}, .F. )
			cFilAnt:= SRA->RA_FILIAL
			cProcAnt:= SRA->RA_PROCES     
			lTabela:= .T.
		
			                                      
		dbSelectArea("SRC")
		dbSetOrder(RetOrder("SRC", "RC_FILIAL+RC_PROCES+RC_PERIODO+RC_SEMANA+RC_ROTEIR" ))
		If dbSeek(SRA->RA_FILIAL+SRA->RA_PROCES+mv_par03, .T.)
			While ("SRC")->(!Eof()) .And. ;
				("SRC")->(RC_FILIAL+RC_PROCES+RC_PERIODO) == SRA->RA_FILIAL+SRA->RA_PROCES+mv_par03 .And.;
				("SRC")->RC_ROTEIR == mv_par02 .And. ;
				('SRC')->RC_SEMANA >= mv_par04 .And. ('SRC')->RC_SEMANA <= mv_par05
					DbSelectArea("tLANC")
					RecLock( 'tLANC', .T. )   
					Replace ("tLANC")->FILIAL  with ("SRC")->RC_FILIAL					
					Replace ("tLANC")->MAT     with ("SRC")->RC_MAT
					Replace ("tLANC")->PROCES  with ("SRC")->RC_PROCES
					Replace ("tLANC")->ROTEIR  with ("SRC")->RC_ROTEIR
					Replace ("tLANC")->PERIODO with ("SRC")->RC_PERIODO
					Replace ("tLANC")->SEMANA  with ("SRC")->RC_SEMANA
					Replace ("tLANC")->PD      with ("SRC")->RC_PD
					Replace ("tLANC")->HORAS   with ("SRC")->RC_HORAS
					Replace ("tLANC")->DATAS   with ("SRC")->RC_DATA
					Replace ("tLANC")->VALOR   with ("SRC")->RC_VALOR  
					
					tLANC->(msUnLock())
					("SRC")->(dbSkip())   			
			Enddo
		Endif
				 
	
	  
		dbSelectArea("SRD") 
		dbSetOrder(RetOrder("SRD", "RD_FILIAL+RD_PROCES+RD_PERIODO+RD_SEMANA+RD_ROTEIR" ))		 
		If dbSeek(SRA->RA_FILIAL+SRA->RA_PROCES+mv_par03, .T.)
			While ("SRD")->(!Eof()) .And. ;
				("SRD")->(RD_FILIAL+RD_PROCES+RD_PERIODO) == SRA->RA_FILIAL+SRA->RA_PROCES+mv_par03 .And.;
				("SRD")->RD_ROTEIR == mv_par02 .And. ;
				('SRD')->RD_SEMANA >= mv_par04 .And. ('SRD')->RD_SEMANA <= mv_par05            
			   		DbSelectArea("tLANC")
					RecLock( "tLANC", .T. )
					Replace ("tLANC")->FILIAL  with ("SRD")->RD_FILIAL					
					Replace ("tLANC")->MAT     with ("SRD")->RD_MAT
					Replace ("tLANC")->PROCES  with ("SRD")->RD_PROCES
					Replace ("tLANC")->ROTEIR  with ("SRD")->RD_ROTEIR
					Replace ("tLANC")->PERIODO with ("SRD")->RD_PERIODO
					Replace ("tLANC")->SEMANA  with ("SRD")->RD_SEMANA
					Replace ("tLANC")->PD      with ("SRD")->RD_PD
					Replace ("tLANC")->HORAS   with ("SRD")->RD_HORAS
					Replace ("tLANC")->DATAS   with ("SRC")->RD_DATPGT					
					Replace ("tLANC")->VALOR   with ("SRD")->RD_VALOR  

				    tLANC->(msUnLock())
					
					("SRD")->(dbSkip())
					
			EndDo 
			
		Endif   
		
	Endif
	
	#ENDIF
	
	If (cQrySRA)->RA_SITFOLH $'D' .And. MesAno((cQrySRA)->RA_DEMISSA) < cMesAno
  	   lRetorno := .F.
	Endif

    If MesAno((cQrySRA)->RA_DEMISSA) > MV_PAR03
    	oSection:Cell("RA_DEMISSA"):SetValue(CtoD("  /  /  "))
    EndIf
	#IFDEF TOP  
		If ( SELECT(cQryLanc) > 0 )
			(cQryLanc)->(dbCloseArea())
		EndIf
	                      
		cFiltro := "% RC_PROCES IN "+ cProcFunc 
		cFiltro2:= "% RD_PROCES IN "+ cProcFunc 

		  
		cFiltro += " AND RC_MAT = '" + cMatric + "'"
		cFiltro2+= " AND RD_MAT = '" + cMatric + "'"
		//-- Roteiro
		If !Empty(mv_par02)	
			cFiltro += " AND RC_ROTEIR = '" + mv_par02 + "'"
			cFiltro2+= " AND RD_ROTEIR = '" + mv_par02 + "'"
		EndIf
		
		//-- Periodo  
		If !Empty(mv_par03)	
			cFiltro += " AND RC_PERIODO = '" + mv_par03 + "'"
			cFiltro2+= " AND RD_PERIODO = '" + mv_par03 + "'"
		EndIf
		                  
		//-- Numero de Pagamento
		cFiltro += " AND RC_SEMANA BETWEEN '" + mv_par04 + "' AND '"  + mv_par05 + "' %"
		cFiltro2 += " AND RD_SEMANA BETWEEN '" + mv_par04 + "' AND '"  + mv_par05 + "' %"

		BeginSql alias cQryLanc
		%noparser% //nao passa pelo topconnect
		SELECT RC_FILIAL RD_FILIAL, 
			   RC_MAT RD_MAT, 
			   RC_PD RD_PD,
			   RC_HORAS RD_HORAS,
			   RC_VALOR RD_VALOR, 
			   RC_DATA RD_DATPGT,
			   RV_TIPOCOD, 
			   RV_CLASIF,				   
			   RV_DESC,           
			   RC_ROTEIR RD_ROTEIR
		FROM %Table:SRC% SRC Left Join %Table:SRV% SRV On RC_PD = RV_COD
		WHERE %exp:cFiltro%
				   AND SRC.%notDel%
				   AND SRV.%notDel% 
				   AND SRV.RV_TIPOCOD IN ('1','2')
		UNION 
		SELECT RD_FILIAL, 
			   RD_MAT, 
			   RD_PD,
			   RD_HORAS,
			   RD_VALOR, 
               RD_DATPGT,				   				   				   
			   RV_TIPOCOD, 
			   RV_CLASIF,
			   RV_DESC,
			   RD_ROTEIR
		FROM %Table:SRD% SRD Left Join %Table:SRV% SRV On RD_PD = RV_COD
		WHERE %exp:cFiltro2%
				   AND SRD.%notDel%
				   AND SRV.%notDel% 
				   AND SRV.RV_TIPOCOD IN ('1','2')
		EndSql	
		
		(cQryLanc)->( dbGotop())
		If (cQryLanc)->(Eof())
			lRetorno := .F.
		EndIf
	
		#ENDIF	
	
Restarea(aArea)
Return lRetorno
	
/*                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fCabec     ³ Autor ³ Totvs                   ³ Data ³ 28/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecalho do relatorio                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fCabec(oReport)

Local aArea	:= Getarea()
Local cAtivEmp  := If(!Empty(GetMv("MV_ATVEMPR")),GetMv("MV_ATVEMPR"), Space(30)) 
Local cNomeEmp  := If (!Empty(UPPER(LEFT(Alltrim(SM0->M0_NOMECOM),30))),UPPER(LEFT(Alltrim(SM0->M0_NOMECOM),30)), Space(30)) 
Local cNomeEnd  := If (!Empty(UPPER(LEFT(Alltrim(SM0->M0_ENDCOB),40))),UPPER(LEFT(Alltrim(SM0->M0_ENDCOB),40)), Space(40)) 
Local cNomeCid  := If (!Empty(UPPER(LEFT(Alltrim(SM0->M0_CIDCOB),20))),UPPER(LEFT(Alltrim(SM0->M0_CIDCOB),20)), Space(20)) 
Local cNomeCUIT := If (!Empty(UPPER(LEFT(Alltrim(SM0->M0_CGC),15))),UPPER(LEFT(Alltrim(SM0->M0_CGC),15)), Space(15)) 

cAtivEmp:= UPPER(LEFT(cAtivEmp,30))


		oReport:PrintText("HABILITACION DEL REGISTRO DE HOJAS MOVILES EN REEMPLAZO DEL LIBRO ESPECIAL ART. 52§ LEY 20744 (T.O.)")
		oReport:PrintText(cNomeEmp + Space(5) + cNomeEnd + Space(5) + cNomeCid + Space(5)+ cNomeCUIT)
		oReport:PrintText(cAtivEmp+ Space(10) + STR0018 + ": " + mv_par03  + Space(10) + "Fecha Pago: "+cDatPgt + space(10)+"Hoja: "+strzero(nIni,4))
		oReport:ThinLine()
		oReport:SkipLine()

		If MV_PAR10 == 3
			nIni++			
        EndIf
Restarea(aArea)
Return NIL

/*                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fPulaLinha ³ Autor ³ Totvs                   ³ Data ³ 28/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Saltos de linea                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fPulaLinha(oReport)
Local aArea	:= Getarea()

		oReport:SkipLine()
		oReport:SkipLine()
		oReport:SkipLine()
		oReport:SkipLine()
		oReport:SkipLine()
		oReport:SkipLine()
Restarea(aArea)		
Return NIL


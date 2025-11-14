#Include "TOPCONN.CH"
#Include "Protheus.Ch"
#Include "Fisr004.Ch"
    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fisr004   ºAutor  ³ROBERTO SOUZA       º Data ³  23/07/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de ICMS Complementar                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAFIS, SIGAFAT                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista Resp.³  Data  ³ Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º              ³  /  /  ³                                               º±±
±±º              ³  /  /  ³                                               º±±
±±º              ³  /  /  ³                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fisr004()

	Local   oReport
	Local   cAlias  := GetNextAlias()
	Local   cPerg      := "FSR004"
	Private cPrograma  := "Fisr004"
	Private cCadastro  := OemToAnsi(STR0001) //"Relatório de ICMS Complementar"
	Private cAliasSA2	:= "SA2"
             
	ValidPerg(cPerg)
	Pergunte(cPerg,.F.)

	oReport:= ReportDef(cAlias, cPerg)
	oReport:PrintDialog()

Return

Static Function ReportPrint(oReport,cAlias)
               
	local oSection1 := oReport:Section(1)
	Local cBranco := ' '
	Local cFilSF3 := xFilial("SF3")
	Local cFilSA2 := xFilial("SA2")
	Local aAreaF3 := SF3->(GetArea())
	Local aAreaA2 := SA2->(GetArea())

	#IFDEF TOP
		//If (TcSrvType ()<>"AS/400")
		 
			oSection1:BeginQuery()
		
			BeginSQL Alias cAlias
		 
				SELECT DISTINCT
				SF3.F3_FILIAL,SF3.F3_ENTRADA,SF3.F3_NFISCAL,SF3.F3_SERIE,SF3.F3_CLIEFOR
				,SF3.F3_LOJA,SF3.F3_CFO,SF3.F3_ESTADO,SF3.F3_EMISSAO,SF3.F3_VALCONT
				,SF3.F3_BASEICM,SF3.F3_VALICM,SF3.F3_ISENICM,SF3.F3_OUTRICM,SF3.F3_BASEIPI
				,SF3.F3_VALIPI,SF3.F3_ISENIPI,SF3.F3_OUTRIPI,SF3.F3_ICMSRET,SF3.F3_TIPO
				,SF3.F3_ICMSCOM,SF3.F3_ESPECIE,SF3.F3_DTLANC,SF3.F3_DTCANC,SF3.F3_ICMSDIF
				,SF3.F3_ECF, SF3.F3_OBSERV, SF3.F3_FORMULA
				,SA2.A2_FILIAL,SA2.A2_COD,SA2.A2_LOJA,SA2.A2_CGC,SA2.A2_EST,SA2.A2_NREDUZ
				FROM
				%Table:SF3% SF3 ,
				%Table:SA2% SA2
				WHERE
				SF3.F3_FILIAL = %Exp:cFilSF3% AND
				SA2.A2_FILIAL = %Exp:cFilSA2% AND
				(SF3.F3_ENTRADA BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02% )AND
				SF3.F3_ICMSCOM > 0 AND  //ICMS Complementar - DIFERENCIAL DE ALIQUOTA
				SUBSTRING(SF3.F3_CFO,1,1) < '5' AND
				SF3.F3_TIPO = '' AND
				SF3.F3_CLIEFOR = SA2.A2_COD AND
				SF3.F3_LOJA = SA2.A2_LOJA AND
				SF3.F3_DTCANC = %Exp:cBranco% AND
				SF3.%NOTDEL% AND
				SA2.%NOTDEL%
			EndSQL
		
			oSection1:EndQuery()
			
			oReport:SetMeter((cAlias)->(RecCount()))
 
			DbSelectArea(cAlias)
			DbGotop()
		
			oSection1:Cell("F3_ENTRADA" ):SetTitle(STR0005)// 'EMISSÃO'
			oSection1:Cell("F3_NFISCAL" ):SetTitle(STR0006)// 'NOTA FISCAL'
			oSection1:Cell("F3_SERIE"   ):SetTitle(STR0007)// 'SERIE'
			oSection1:Cell("F3_CLIEFOR" ):SetTitle(STR0008)// 'COD FOR'
			oSection1:Cell("F3_LOJA"    ):SetTitle(STR0009)// 'LOJA'
			oSection1:Cell("A2_NREDUZ"  ):SetTitle(STR0010)// 'NOME FORNECEDOR'
			oSection1:Cell("A2_CGC"     ):SetTitle(STR0011)// 'CNPJ / CPF'
			oSection1:Cell("A2_EST"     ):SetTitle(STR0012)// 'UF'
			oSection1:Cell("F3_VALCONT" ):SetTitle(STR0013)// 'VALOR'
			oSection1:Cell("F3_BASEICM" ):SetTitle(STR0014)// 'BASE ICMS'
			oSection1:Cell("F3_VALICM"  ):SetTitle(STR0015)// 'VALOR ICMS'
			oSection1:Cell("F3_ICMSCOM" ):SetTitle(STR0016)// 'ICMS COMPLEMENTAR'
			oSection1:Cell("F3_OBSERV"  ):SetTitle(STR0017)// 'OBSERVAÇÕES'
		
			oSection1:Cell("F3_ENTRADA" ):SetBlock ( { || (cAlias)->F3_ENTRADA } )
			oSection1:Cell("F3_NFISCAL" ):SetBlock ( { || (cAlias)->F3_NFISCAL } )
			oSection1:Cell("F3_SERIE"   ):SetBlock ( { || (cAlias)->F3_SERIE   } )
			oSection1:Cell("F3_CLIEFOR" ):SetBlock ( { || (cAlias)->F3_CLIEFOR } )
			oSection1:Cell("F3_LOJA"    ):SetBlock ( { || (cAlias)->F3_LOJA    } )
			oSection1:Cell("A2_NREDUZ"  ):SetBlock ( { || (cAlias)->A2_NREDUZ  } )
			oSection1:Cell("A2_CGC"     ):SetBlock ( { || (cAlias)->A2_CGC     } )
			oSection1:Cell("A2_EST"     ):SetBlock ( { || (cAlias)->A2_EST     } )
			oSection1:Cell("F3_VALCONT" ):SetBlock ( { || (cAlias)->F3_VALCONT } )
			oSection1:Cell("F3_BASEICM" ):SetBlock ( { || (cAlias)->F3_BASEICM } )
			oSection1:Cell("F3_VALICM"  ):SetBlock ( { || (cAlias)->F3_VALICM  } )
			oSection1:Cell("F3_ICMSCOM" ):SetBlock ( { || (cAlias)->F3_ICMSCOM } )
			oSection1:Cell("F3_OBSERV"  ):SetBlock ( { || IIF (!Empty((cAlias)->F3_FORMULA),Formula((cAlias)->F3_FORMULA),(cAlias)->F3_OBSERV)  } )
		 
			oSection1:Print()
			
			oReport:SetMeter((cAlias)->(RecCount()))						
		//Else
	#ELSE
	
			DbSelectArea("SF3")
			SF3->(DbSetOrder(3))//F3_FILIAL, F3_CLIEFOR, F3_LOJA, F3_NFISCAL, F3_SERIE, R_E_C_N_O_, D_E_L_E_T_
			SF3->(DbGoTop("SF3"))
			
			DbSelectArea("SA2")
			SA2->(DbSetOrder(1))//A2_FILIAL, A2_COD, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
			
			While !(SF3->(Eof())) .AND. SF3->F3_FILIAL = cFilSF3
			
				If (SF3->F3_ENTRADA >= MV_PAR01 .AND. SF3->F3_ENTRADA <= MV_PAR02 ) .AND. ;					
					Val(SubStr(SF3->F3_CFO,1,1)) < 5 .AND. Empty(SF3->F3_DTCANC) .AND. ;
					SF3->F3_ICMSCOM > 0 //ICMS Complementar - DIFERENCIAL DE ALIQUOTA
					 
					SA2->(DbGoTop("SA2"))
					If SA2->(DbSeek(xFilial("SA2")+SF3->F3_CLIEFOR+SF3->F3_LOJA))
					 
						oSection1:Cell("F3_ENTRADA" ):SetTitle(STR0005)// 'EMISSÃO'
						oSection1:Cell("F3_NFISCAL" ):SetTitle(STR0006)// 'NOTA FISCAL'
						oSection1:Cell("F3_SERIE"   ):SetTitle(STR0007)// 'SERIE'
						oSection1:Cell("F3_CLIEFOR" ):SetTitle(STR0008)// 'COD FOR'
						oSection1:Cell("F3_LOJA"    ):SetTitle(STR0009)// 'LOJA'
						oSection1:Cell("A2_NREDUZ"  ):SetTitle(STR0010)// 'NOME FORNECEDOR'
						oSection1:Cell("A2_CGC"     ):SetTitle(STR0011)// 'CNPJ / CPF'
						oSection1:Cell("A2_EST"     ):SetTitle(STR0012)// 'UF'
						oSection1:Cell("F3_VALCONT" ):SetTitle(STR0013)// 'VALOR'
						oSection1:Cell("F3_BASEICM" ):SetTitle(STR0014)// 'BASE ICMS'
						oSection1:Cell("F3_VALICM"  ):SetTitle(STR0015)// 'VALOR ICMS'
						oSection1:Cell("F3_ICMSCOM" ):SetTitle(STR0016)// 'ICMS COMPLEMENTAR'
						oSection1:Cell("F3_OBSERV"  ):SetTitle(STR0017)// 'OBSERVAÇÕES'
					
						oSection1:Cell("F3_ENTRADA" ):SetValue(SF3->(F3_ENTRADA))
						oSection1:Cell("F3_NFISCAL" ):SetValue(SF3->(F3_NFISCAL))
						oSection1:Cell("F3_SERIE"   ):SetValue(SF3->(F3_SERIE))
						oSection1:Cell("F3_CLIEFOR" ):SetValue(SF3->(F3_CLIEFOR))
						oSection1:Cell("F3_LOJA"    ):SetValue(SF3->(F3_LOJA))
						oSection1:Cell("A2_NREDUZ"  ):SetValue(SF3->(F3_NREDUZ))
						oSection1:Cell("A2_CGC"     ):SetValue(SF3->(F3_CGC))
						oSection1:Cell("A2_EST"     ):SetValue(SF3->(F3_EST))
						oSection1:Cell("F3_VALCONT" ):SetValue(SF3->(F3_VALCONT))
						oSection1:Cell("F3_BASEICM" ):SetValue(SF3->(F3_BASEICM))
						oSection1:Cell("F3_VALICM"  ):SetValue(SF3->(F3_VALICM))
						oSection1:Cell("F3_ICMSCOM" ):SetValue(SF3->(F3_ICMSCOM))
						oSection1:Cell("F3_OBSERV"  ):SetValue({ || IIF (!Empty(SF3->(F3_FORMULA)),Formula(SF3->(F3_FORMULA)),SF3->(F3_OBSERV))  } )
					 
						oSection1:PrintLine()
					 							 
					EndIf
				EndIf
				
				SF3->(DbSkip())
			EndDo
		//EndIf
	#ENDIF
	
 	RestArea(aAreaF3)
 	RestArea(aAreaA2)
Return

 //+-----------------------------------------------------------------------------------------------+
 //! Função para criação da estrutura do relatório.                                                !
 //+-----------------------------------------------------------------------------------------------+
Static Function ReportDef(cAlias,cPerg)

	local oReport
	local oSection1

	oReport := TReport():New(cPrograma,Capital(cCadastro),cPerg,{|oReport|ReportPrint(oReport,cAlias)})

 //Primeira seção
	oSection1 := TRSection():New(oReport,cCadastro,{"SF3","SA2"})

	TRCell():New( oSection1,"F3_ENTRADA","SF3",/*Titulo*/,/*Picture*/,20,/*lPixel*/,/*CodeBlock*/,"CENTER" ,,"RIGHT"  )
	TRCell():New( oSection1,"F3_NFISCAL","SF3",/*Titulo*/,/*Picture*/,17,/*lPixel*/,/*CodeBlock*/,"CENTER" ,,"RIGHT"  )
	TRCell():New( oSection1,"F3_SERIE"  ,"SF3",/*Titulo*/,/*Picture*/,07,/*lPixel*/,/*CodeBlock*/,"CENTER" ,,"RIGHT"  )
	TRCell():New( oSection1,"F3_CLIEFOR","SF3",/*Titulo*/,/*Picture*/,10,/*lPixel*/,/*CodeBlock*/,"CENTER" ,,"RIGHT"  )
	TRCell():New( oSection1,"F3_LOJA"   ,"SF3",/*Titulo*/,/*Picture*/,06,/*lPixel*/,/*CodeBlock*/,"CENTER" ,,"RIGHT"  )
	TRCell():New( oSection1,"A2_NREDUZ" ,"SA2",/*Titulo*/,/*Picture*/,30,/*lPixel*/,/*CodeBlock*/,"LEFT"   ,,"CENTER" )
	TRCell():New( oSection1,"A2_CGC"    ,"SA2",/*Titulo*/,/*Picture*/,35,/*lPixel*/,/*CodeBlock*/,"CENTER" ,,"CENTER" )
	TRCell():New( oSection1,"A2_EST"    ,"SA2",/*Titulo*/,/*Picture*/,04,/*lPixel*/,/*CodeBlock*/,"CENTER" ,,"CENTER" )
	TRCell():New( oSection1,"F3_VALCONT","SF3",/*Titulo*/,/*Picture*/,23,/*lPixel*/,/*CodeBlock*/,,,)//"RIGHT"  ,,"RIGHT"  )
	TRCell():New( oSection1,"F3_BASEICM","SF3",/*Titulo*/,/*Picture*/,23,/*lPixel*/,/*CodeBlock*/,,,)//"RIGHT"  ,,"RIGHT"  )
	TRCell():New( oSection1,"F3_VALICM" ,"SF3",/*Titulo*/,/*Picture*/,23,/*lPixel*/,/*CodeBlock*/,,,)//"RIGHT"  ,,"RIGHT"  )
	TRCell():New( oSection1,"F3_ICMSCOM","SF3",/*Titulo*/,/*Picture*/,23,/*lPixel*/,/*CodeBlock*/,,,)//"RIGHT"  ,,"RIGHT"  )
	TRCell():New( oSection1,"F3_OBSERV" ,"SF3",/*Titulo*/,/*Picture*/,40,/*lPixel*/,/*CodeBlock*/,"LEFT" ,,"RIGHT"  )
   
	oSection1:SetTotalInLine(.T.)
		
			
	oReport:SetTotalInLine(.T.)
		
	oTotal := TRFunction():New(oSection1:Cell("F3_VALCONT"),Nil,"SUM",/*oBreak2*/,Upper(STR0018),/*"@R 999,999,999.99"*/,/*uFormula*/,.F.,.T.)//"Total Valor Contabil-----"
	oTotal := TRFunction():New(oSection1:Cell("F3_BASEICM"),Nil,"SUM",/*oBreak2*/,Upper(STR0019),/*"@R 999,999,999.99"*/,/*uFormula*/,.F.,.T.)//"Total Base ICMS----------"
	oTotal := TRFunction():New(oSection1:Cell("F3_VALICM") ,Nil,"SUM",/*oBreak2*/,Upper(STR0020),/*"@R 999,999,999.99"*/,/*uFormula*/,.F.,.T.)//"Total Valor ICMS---------"
	oTotal := TRFunction():New(oSection1:Cell("F3_ICMSCOM"),Nil,"SUM",/*oBreak2*/,Upper(STR0021),/*"@R 999,999,999.99"*/,/*uFormula*/,.F.,.T.) //"Total ICMS Complementar---"

Return(oReport)

 //+-----------------------------------------------------------------------------------------------+
 //! Função para criação das perguntas (se não existirem)                                          !
 //+-----------------------------------------------------------------------------------------------+
Static Function ValidPerg(cPerg)

	Local aHelpP01 := aHelpE01 := aHelpI01 := {}
	Local aHelpP02 := aHelpE02 := aHelpI02 := {}

	Aadd( aHelpP01 ,"Data Inicial da movimentação.")
	Aadd( aHelpP02 ,"Data Final da movimentação.")

	aHelpI01 := aHelpE01:= aHelpP01
	aHelpI02 := aHelpE02:= aHelpP02


	PutSx1(cPerg, "01", "Data Inicial ","?Fecha Inicial ?","Initial Date ?","mv_ch1","D",08, 0 , ,"G","","","","","mv_par01","","","","01/01/2009","","","","","","","","","","","","",aHelpP01,aHelpI01,aHelpE01)
	PutSx1(cPerg, "02", "Data Final ","?Fecha Final ?","Final Date ?","mv_ch2","D",08, 0 , ,"G","","","","","mv_par02","","","","31/12/2009","","","","","","","","","","","","",aHelpP02,aHelpI02,aHelpE02)

Return()

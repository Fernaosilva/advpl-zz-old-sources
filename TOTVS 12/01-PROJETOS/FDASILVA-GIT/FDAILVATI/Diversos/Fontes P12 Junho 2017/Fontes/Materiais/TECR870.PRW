#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "TECR870.CH"

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECR870

Relatorio de Armas Movimentadas - GESP
@author Serviços
@since 06/01/2013
@version P11 R9
@return Nil,Não Retorna Nada
/*/ 
//----------------------------------------------------------------------------------------------------------------------
Function TECR870()
Local cPerg  	:= "TECR870"
Local cAlias 	:= ""
Local oReport		:= Nil							//Objeto para armazenar a seção pai
Local oSection0	:= Nil							//Objeto para armazenar a seção 0 do objeto pai
Local oSection1	:= Nil							//Objeto para armazenar a seção 1 do objeto pai
Local oSection2	:= Nil							//Objeto para armazenar a seção 2 do objeto pai
Local oSection3	:= Nil							//Objeto para armazenar a seção 3 do objeto pai
Local nLoc			:= TamSX3("ABS_LOCAL")[1]	//Variável para ajustar tamanho do campo Código do local de atendimento
Local nLocDes		:= TamSX3("ABS_DESCRI")[1]	//Variável para ajustar tamanho do campo Descrição do local de atendimento
Local nNome		:= TamSx3("RA_NOME")[1]		//Variável para ajustar tamanho do campo Nome do Funcionário
Local nGuia		:= TamSx3("TFQ_NGUIA")[1]	//Variável para ajustar tamanho do campo Numero da Guia
Local nJust		:= TamSx3("TFQ_JUSTIF")[1]	//Variável para ajustar tamanho do campo Justificativa
Local nEnder		:= AtR870End("T")				//Variável para ajustar tamanho do campo Endereço
Local nEndEmpr	:= Len(SM0->M0_ENDENT)+Len(SM0->M0_BAIRENT)+Len(AllTrim(STR0025))+Len(AllTrim(X3Picture("ABS_CEP")))+Len(SM0->M0_CIDENT)+Len(SM0->M0_ESTENT)+9	//Variável para ajustar tamanho do campo Endereço da Empresa/Filial
Local cTitCNPJ	:= ""
Local nCodCli		:= If(TamSX3("A1_COD")[1] > Len(SM0->M0_NOME), TamSX3("A1_COD")[1], Len(SM0->M0_NOME)) 
Local nFilCli		:= If(TamSX3("A1_LOJA")[1] > Len(SM0->M0_FILIAL), TamSX3("A1_LOJA")[1], Len(SM0->M0_FILIAL))
Local nNomeCli	:= If(TamSX3("A1_NOME")[1] > Len(SM0->M0_NOMECOM), TamSX3("A1_NOME")[1], Len(SM0->M0_NOMECOM))

SX3->(DbSetOrder(2))
SX3->(DbSeek("A1_CGC"))
cTitCNPJ	:= X3Titulo()
	
cAlias	:= GetNextAlias()	

If	!Pergunte(cPerg, .T.)
	Return Nil
EndIf
	
//Relatório
DEFINE REPORT oReport NAME "TECR870" TITLE STR0001 ACTION {|oReport| PrintReport(oReport, cPerg, cAlias)} //"Armas Movimentadas"
	oReport:SetLandscape() //Escolher o padrão de Impressão como Paisagem 
	 
	//Seção 0
	DEFINE SECTION oSection0 OF oReport TITLE STR0030 TABLES "SM0" BREAK HEADER //"Prestadora do serviço"
      
   		//Células Seção 0
	      	DEFINE CELL NAME "Empr_Emp"	  		OF oSection0 TITLE STR0026			SIZE Len(SM0->M0_NOME)					BLOCK {|| AllTrim(SM0->M0_NOME)}
	      	DEFINE CELL NAME "Fili_Emp"			OF oSection0 TITLE STR0027			SIZE Len(SM0->M0_FILIAL)					BLOCK {|| AllTrim(SM0->M0_FILIAL)}
	      	DEFINE CELL NAME "Nome_Emp"			OF oSection0 TITLE STR0028			SIZE Len(SM0->M0_NOMECOM)				BLOCK {|| AllTrim(SM0->M0_NOMECOM)}
	      	DEFINE CELL NAME "CNPJ_Emp"			OF oSection0 TITLE cTitCNPJ			SIZE Len(AllTrim(X3Picture("A1_CGC")))	BLOCK {|| If(!Empty(SM0->M0_CGC),AllTrim(Transform(SM0->M0_CGC, X3Picture("A1_CGG"))),Space(Len(AllTrim(X3Picture("A1_CGC")))))}
	      	DEFINE CELL NAME "Ende_Emp"			OF oSection0 TITLE STR0023			SIZE nEndEmpr								BLOCK {|| AtR870End("E", SM0->M0_ENDENT, SM0->M0_BAIRENT, SM0->M0_CEPENT, SM0->M0_CIDENT, SM0->M0_ESTENT)}
	      	DEFINE CELL NAME "Usua_Emp"			OF oSection0 TITLE STR0032			SIZE 25									BLOCK {|| SubStr(cUsuario,7,25)}

	//Seção 1
	DEFINE SECTION oSection1 OF oReport TITLE STR0002 TABLES "SA1" BREAK HEADER //"Clientes"

   		//Células Seção 1
	      	DEFINE CELL NAME "A1_COD"	  		OF oSection1 ALIAS "SA1"				SIZE nCodCli								BLOCK {|| If (MV_PAR01 == 1, (cAlias)->A1_COD,  AllTrim(SM0->M0_NOME))}
	      	DEFINE CELL NAME "A1_LOJA"			OF oSection1 ALIAS "SA1"				SIZE nFilCli								BLOCK {|| If (MV_PAR01 == 1, (cAlias)->A1_LOJA, AllTrim(SM0->M0_FILIAL))}	
	      	DEFINE CELL NAME "A1_NOME"			OF oSection1 ALIAS "SA1"				SIZE nNomeCli								BLOCK {|| If (MV_PAR01 == 1, (cAlias)->A1_NOME, AllTrim(SM0->M0_NOMECOM))}
	      	DEFINE CELL NAME "A1_CGC"			OF oSection1 ALIAS "SA1"				SIZE Len(AllTrim(X3Picture("A1_CGC")))	BLOCK {|| AllTrim( Transform( If (MV_PAR01 == 1, (cAlias)->A1_CGC, SM0->M0_CGC ), X3Picture("A1_CGG") ) )}
	      	If MV_PAR01 == 2
	      		DEFINE CELL NAME "End_Cli"		OF oSection1 TITLE STR0023			SIZE nEnder								BLOCK {|| AtR870End("E", SM0->M0_ENDENT, SM0->M0_BAIRENT, SM0->M0_CEPENT, SM0->M0_CIDENT, SM0->M0_ESTENT)}
	      		DEFINE CELL NAME "Usua_Cli"		OF oSection1 TITLE STR0032			SIZE 25									BLOCK {|| SubStr(cUsuario,7,25)}
	      	EndIf
		
	//Seção 2
	DEFINE SECTION oSection2 OF oSection1 TITLE STR0024 TABLES "ABS" BREAK HEADER LEFT MARGIN 05 //"Armas do Local"
		
   		//Células Seção 2
			DEFINE CELL NAME "Cod.Local"		OF oSection2 TITLE STR0003		SIZE nLoc		BLOCK {|| If (MV_PAR01 == 1, (cAlias)->ABS_LOCAL,  (cAlias)->TER_CODIGO)}	//"Cod. Local"
	   		DEFINE CELL NAME "Descri"			OF oSection2 TITLE STR0004 		SIZE nLocDes 	BLOCK {|| If (MV_PAR01 == 1, (cAlias)->ABS_DESCRI, (cAlias)->TER_DESCRI)}	//"Descrição"
     		DEFINE CELL NAME "Tipo"				OF oSection2 TITLE STR0005		SIZE 10		BLOCK {|| If (MV_PAR01 == 1, STR0006,              STR0007)}				//"Tipo" - "Cliente" - "Cofre"
     		DEFINE CELL NAME "End_Loc"			OF oSection2 TITLE STR0023		SIZE nEnder	BLOCK {|| If (MV_PAR01 == 1,;
     																													AtR870End("E", (cAlias)->ABS_END, (cAlias)->ABS_BAIRRO, (cAlias)->ABS_CEP, (cAlias)->ABS_MUNIC, (cAlias)->ABS_ESTADO),;
     																													AtR870End("E", (cAlias)->TER_END, (cAlias)->TER_BAIRRO, "",                (cAlias)->CC2_MUN,   (cAlias)->TER_ESTADO))}
 	//Seção 3
	DEFINE SECTION oSection3 OF oSection2 TITLE STR0024 TABLE "TE0" BREAK HEADER LEFT MARGIN 10	//"Armas do Local"

		//Células Seção 3
   			DEFINE CELL NAME "TE0_COD"		OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_ESPEC"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_ATIVO"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_MARCA"	OF oSection3 ALIAS "TE0"								BLOCK {|| Posicione("SX5",1,xFilial("SX5")+"79"+(cAlias)->TE0_MARCA,"X5_DESCRI")}
			DEFINE CELL NAME "TE0_CALIBR"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_MODELO"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_VALIDA"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_NUMREG"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_DTREG"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_SINAE"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_SINARM"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_SITUA"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "TE0_DTALOC"	OF oSection3 ALIAS "TE0"
			DEFINE CELL NAME "Retirado"		OF oSection3 TITLE STR0009			SIZE nNome		BLOCK {|| (cAlias)->RA_NOME}	//"Retirado Por:"
			DEFINE CELL NAME "Num. Guia"	OF oSection3 TITLE STR0010			SIZE nGuia		BLOCK {|| IIF (EMPTY((cAlias)->TFQ_NGUIA),STR0012,(cAlias)->TFQ_NGUIA)}//"Guia de Transporte"
			DEFINE CELL NAME "Justif"		OF oSection3 TITLE STR0011			SIZE nJust		BLOCK {|| IIF (!EMPTY((cAlias)->TFQ_NGUIA),STR0012,STR0013)} //"Justificativa"

	//Totalizadores
	DEFINE FUNCTION FROM oSection3:Cell("TE0_COD") OF oSection2 FUNCTION COUNT TITLE STR0014 NO END REPORT	//"Total de Armas"
	DEFINE FUNCTION FROM oSection3:Cell("TE0_COD") OF oSection1 FUNCTION COUNT TITLE STR0014  					//"Total de Armas"
	DEFINE FUNCTION FROM oSection3:Cell("TE0_COD") OF oSection0 FUNCTION COUNT TITLE STR0014 NO END SECTION	//"Total de Armas"

oReport:PrintDialog()

Return Nil

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport

Função responsavél pela impressão do relatório
@author Serviços
@since 02/01/2013
@version P11 R9

@return Nil,Não Retorna Nada
/*/ 
//----------------------------------------------------------------------------------------------------------------------
Static Function PrintReport(oReport, cPerg, cAlias)
Local oSection0 	:= oReport:Section(1)	// Objeto secao 0 do relatorio
Local oSection1 	:= oReport:Section(2)	// Objeto secao 1 do relatorio
Local oSection2 	:= oSection1:Section(1)	// Objeto secao 2 do relatorio 
Local oSection3 	:= oSection2:Section(1)	// Objeto secao 3 do relatorio 
Local cFiltro	   	:= ""      				// String contendo o filtro de busca a ser utilizado com DBF
Local cSQL      	:= ""                 	// String contendo a expressão utilizada na query  
Local cRange		:= ""						// Contém a expressão Range
Local cBetween	:= "ZZZZZZZZ"				//String para realizar o between nas querys

MakeSqlExp(cPerg)

If (MV_PAR01 == 1) //Local de Atendimento   
	If !Empty(MV_PAR02) //Local de Atendimento De?
		cSQL += "ABS.ABS_LOCAL BETWEEN  '" + MV_PAR02 + "'"
	    If !Empty(MV_PAR03) //Local de Atendimento Ate?
	    	cSQL += " AND '" + MV_PAR03 + "' "
	    Else
	    	cSQL += " AND '" + cBetween +  "' "
	    EndIf
	Else
		cSQL += "ABS.ABS_LOCAL BETWEEN ' ' "
	    If !Empty(MV_PAR03)
	    	cSQL += " AND '" + MV_PAR03 + "' "
	    Else
	    	cSQL += " AND '" + cBetween + "' "
	    EndIf	
	EndIf
	
ElseIf (MV_PAR01 == 2) //Cofre
	If !Empty(MV_PAR04) //Cofre De?
		cSQL += "TER.TER_CODIGO BETWEEN  '" + MV_PAR04 + "'"
	    If !Empty(MV_PAR05) //Local de Atendimento Ate?
	    	cSQL += " AND '" + MV_PAR05 + "' "
	    Else
	    	cSQL += " AND '" + cBetween +  "' "
	    EndIf
	Else
		cSQL += "TER.TER_CODIGO BETWEEN ' ' "
	    If !Empty(MV_PAR05)
	    	cSQL += " AND '" + MV_PAR05 + "' "
	    Else
	    	cSQL += " AND '" + cBetween + "' "
	    EndIf	
	EndIf
		
EndIf

If !Empty(MV_PAR06)
	cSQL += " AND TE0.TE0_SITUA ='" + MV_PAR06 + "' "
EndIf

cSQL := "%"+cSQL+"%" 

If (MV_PAR01 == 1) //Local de Atendimento

	BEGIN REPORT QUERY oSection1
		BeginSql Alias cAlias
			SELECT ABS.ABS_LOCAL,  ABS.ABS_DESCRI, SA1.A1_COD,     SA1.A1_LOJA,    SA1.A1_NOME,    SA1.A1_CGC,     ABS.ABS_END, 
					ABS.ABS_BAIRRO, ABS.ABS_MUNIC,  ABS.ABS_ESTADO, ABS.ABS_CEP,    TE0.TE0_COD,    TE0.TE0_DOC,    TE0.TE0_SERIE,  
					TE0.TE0_DTNOTA, TE0.TE0_COMPRA, TE0.TE0_CODFOR, TE0.TE0_LOJA,   TE0.TE0_CODPRO, TE0.TE0_ITEM,   TE0.TE0_ATIVO,    
					TE0.TE0_MARCA,  TE0.TE0_CALIBR, TE0.TE0_MODELO, TE0.TE0_VALIDA, TE0.TE0_NUMREG, TE0.TE0_DTREG,  TE0.TE0_SINAE,   
					TE0.TE0_SINARM, TE0.TE0_CDPAIS, TE0.TE0_DTALOC, TE0.TE0_ESPEC,  TE0.TE0_LOCAL,  TE0.TE0_CODMOV, TE0.TE0_SITUA,   
					TFQ.TFQ_RESTRA, TFQ.TFQ_NGUIA,  TFQ.TFQ_JUSTIF, TFQ.TFQ_CODIGO, AA1.AA1_CODTEC, AA1.AA1_CDFUNC, SRA.RA_MAT,
					SRA.RA_NOME  
			FROM %Table:ABS% ABS 
				INNER JOIN %Table:TE0% TE0 ON TE0.TE0_LOCAL = ABS.ABS_LOCAL AND TE0.TE0_ENTIDA = 'ABS' AND TE0.%NotDel% 
				LEFT JOIN  %Table:TFQ% TFQ ON TE0.TE0_CODMOV = TFQ.TFQ_CODIGO AND TE0.TE0_COD = TFQ.TFQ_ITARMA AND TFQ.TFQ_ITMOV = '1' AND TFQ.%NotDel%
				LEFT  JOIN %Table:AA1% AA1 ON AA1_CODTEC     = TFQ.TFQ_RESTRA AND AA1.%NotDel%
				LEFT  JOIN %Table:SRA% SRA ON SRA.RA_MAT     = AA1.AA1_CDFUNC AND SRA.%NotDel%
				INNER JOIN %Table:SA1% SA1 ON SA1.A1_COD = ABS.ABS_CODIGO AND SA1.%NotDel%
			WHERE %Exp:cSQL%  AND ABS.%NotDel% 
			ORDER BY SA1.A1_COD, SA1.A1_LOJA, ABS.ABS_LOCAL
		EndSql
	END REPORT QUERY oSection1 
	
	oSection2:SetParentQuery()	
	oSection2:SetParentFilter({|cStage| (cAlias)->A1_COD+(cAlias)->A1_LOJA == cStage},{|| (cAlias)->A1_COD+(cAlias)->A1_LOJA })
	
	oSection3:SetParentQuery()
	oSection3:SetParentFilter({|cStage| (cAlias)->A1_COD+(cAlias)->A1_LOJA+(cAlias)->ABS_LOCAL == cStage},{|| (cAlias)->A1_COD+(cAlias)->A1_LOJA+(cAlias)->TE0_LOCAL })
	
	oSection0:Print()
	oSection1:Print()
	oSection2:Print()	

ElseIf (MV_PAR01 == 2) //Cofre
	
	BEGIN REPORT QUERY oSection1
		BeginSql Alias cAlias
			SELECT TER.TER_CODIGO, TER.TER_DESCRI, TE0.TE0_COD,TE0.TE0_DOC,TE0.TE0_SERIE, TE0.TE0_DTNOTA, TE0.TE0_COMPRA, 
							TE0.TE0_CODFOR, TE0.TE0_LOJA, TE0.TE0_CODPRO, TE0.TE0_ITEM, TE0.TE0_ATIVO, TE0.TE0_MARCA, TE0.TE0_CALIBR, 
					TE0.TE0_MODELO, TE0.TE0_VALIDA, TE0.TE0_NUMREG, TE0.TE0_DTREG, TE0.TE0_SINAE,  TE0.TE0_SINARM, TE0.TE0_CDPAIS, 
					TE0.TE0_DTALOC, TE0.TE0_ESPEC,  TE0.TE0_LOCAL,  TE0.TE0_SITUA, TFQ.TFQ_RESTRA, TFQ.TFQ_NGUIA,  TFQ.TFQ_JUSTIF, 
					TFQ.TFQ_CODIGO, AA1.AA1_CODTEC, AA1.AA1_CDFUNC, SRA.RA_MAT,    SRA.RA_NOME,    TER.TER_END,    TER.TER_BAIRRO, 
					TER.TER_ESTADO, CC2.CC2_MUN 
			FROM %Table:TER% TER 
				INNER JOIN %Table:TE0% TE0 ON TE0.TE0_LOCAL = TER.TER_CODIGO AND TE0.%NotDel% 
				LEFT JOIN  %Table:TFQ% TFQ ON TE0.TE0_CODMOV = TFQ.TFQ_CODIGO AND TE0.TE0_COD = TFQ.TFQ_ITARMA AND TFQ.TFQ_ITMOV = '1' AND TFQ.%NotDel%
				LEFT  JOIN %Table:AA1% AA1 ON AA1_CODTEC     = TFQ.TFQ_RESTRA AND AA1.%NotDel%
				LEFT  JOIN %Table:SRA% SRA ON SRA.RA_MAT     = AA1.AA1_CDFUNC AND SRA.%NotDel%
				INNER JOIN %Table:CC2% CC2 ON TER.TER_ESTADO = CC2.CC2_EST    AND TER.TER_CODMUN = CC2.CC2_CODMUN AND CC2.%NotDel%
			WHERE %Exp:cSQL%  AND TER.%NotDel% 
			ORDER BY TER.TER_CODIGO		
		EndSql
	END REPORT QUERY oSection1 
	
	oSection2:SetParentQuery()	
	oSection2:SetParentFilter({|cStage| SM0->M0_NOME+SM0->M0_FILIAL == cStage},{|| SM0->M0_NOME+SM0->M0_FILIAL })

	oSection3:SetParentQuery()
	oSection3:SetParentFilter({|cStage| (cAlias)->TER_CODIGO == cStage},{|| (cAlias)->TE0_LOCAL })

	oSection1:Print()
	oSection2:Print()

EndIf

Return Nil

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtR870End
Função responsavél pelo tratamento da informação do ENDEREÇO do cliente externo ou local interno
@author Serviços
@since 17/06/2015
@version P12
@return xRetorno (Quando cTpRetorno = "T", retorna o tamanho da string, e quando cTpRetorno = "E", retorna o endereço concatenado)
/*/ 
//----------------------------------------------------------------------------------------------------------------------
Static Function AtR870End(cTpRetorno, cEnder, cBairro, cCep, cMunic, cUF)
Local xRetorno	:= Nil	// Variável de retorno da função.
Local cEndCompl	:=	""
Local nTamanho	:=	0

Default cEnder	:= ""
Default cBairro	:= ""
Default cCep		:= ""
Default cMunic	:= ""
Default cUF		:= ""

If cTpRetorno == "T" // Retorna o cálculo do Tamanho

	nTamanho	+=	If( TamSX3("ABS_END")[1]    > TamSX3("TER_END")[1],    TamSX3("ABS_END")[1],    TamSX3("TER_END")[1] ) + 2
	nTamanho	+=	If( TamSX3("ABS_BAIRRO")[1] > TamSX3("TER_BAIRRO")[1], TamSX3("ABS_BAIRRO")[1], TamSX3("TER_BAIRRO")[1] ) + 2
	nTamanho	+=	Len(AllTrim(STR0025)) + 1 + Len(AllTrim(X3Picture("ABS_CEP"))) + 2	//"Cep" 
	nTamanho	+=	If( TamSX3("ABS_MUNIC")[1]  > TamSX3("CC2_MUN")[1],    TamSX3("ABS_MUNIC")[1],  TamSX3("CC2_MUN")[1] ) + 2
	nTamanho	+=	If( TamSX3("ABS_ESTADO")[1] > TamSX3("TER_ESTADO")[1], TamSX3("ABS_ESTADO")[1], TamSX3("TER_ESTADO")[1] )
	xRetorno  := nTamanho

ElseIf cTpRetorno == "E" // Retorna a string com o endereço completo (concatenado)

	cEndCompl += If(!Empty(cEnder), AllTrim(cEnder)+", ",															"")
	cEndCompl += If(!Empty(cBairro),AllTrim(cBairro)+", ",															"")
	cEndCompl += If(!Empty(cCep),   AllTrim(STR0025)+":"+AllTrim(Transform(cCep,X3Picture("ABS_CEP")))+", ",	"")	//"Cep"
	cEndCompl += If(!Empty(cMunic), AllTrim(cMunic)+", ",															"")
	cEndCompl += If(!Empty(cUF),    AllTrim(cUF),																		"")
	xRetorno  := cEndCompl

EndIf
Return xRetorno
#INCLUDE "TURR002.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "REPORT.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURR002()

RELATORIO DE PROTOCOLOS - SIGATUR

@sample 	TURR002()
@return                             
@author  	Serviços
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURR002()

TURR02REL(.T.)

Return()

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURR02REL()

RELATORIO DE PROTOCOLOS - SIGATUR

@sample 	TURR002()
@return                             
@author  	Serviços
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURR02REL(lPergunta)

Local cAliasRp := GetNextAlias()
Local oReport
Local oSection1
Local oSection2
Local oSection3
Local oSection4
Local oSection5

Default lPergunta := .F.

If !TRepInUse() 
  Return()
EndIf 

Pergunte("TURR002",.F.)

If lPergunta
	oReport := TReport():New("TURR002",STR0001,"TURR002",{|oReport| PrintReport(oReport,cAliasRp)},"TURR002") //"Controle de Protocolo"
Else	
	mv_par01 := G9I->G9I_CODIGO
	mv_par02 := G9I->G9I_CODIGO
	mv_par03 := G9I->G9I_CLIENT
	mv_par04 := G9I->G9I_LOJA
	mv_par05 := G9I->G9I_CLIENT
	mv_par06 := G9I->G9I_LOJA
	
	oReport := TReport():New("TURR002", STR0001, Nil, {|oReport| PrintReport(oReport,cAliasRp)}, "TURR002") //"Controle de Protocolo"
EndIf

oReport:SetPortRait()    
oReport:SetTotalInLine(.F.)

oSection1:= TRSection():New(oReport, STR0002, {"G9I"}, , .F., .T.)  								// "Protocolo"
TRCell():New(oSection1, "G9I_CODIGO", cAliasRp, STR0002, PesqPict("G9I", "G9I_CODIGO"),   25)	// "Protocolo"
TRCell():New(oSection1, "G9I_EMISS" , cAliasRp, STR0014, 					  			  ,   30)	// "Emissão"
TRCell():New(oSection1, "G9I_STATUS", cAliasRp, Space(20),                            ,   50)
TRCell():New(oSection1, "ENTREGA"   , cAliasRp, STR0023, PesqPict("G9I", "G9I_EMISS" ),   20)	// "Entrega"
TRCell():New(oSection1, "HORARIO"   , cAliasRp, STR0024,                              ,   20)	// "Horário"
TRCell():New(oSection1, "G9I_RESPON", cAliasRp, STR0025, PesqPict("G9I", "G9I_RESPON"),   50)	// "Responsável"
TRCell():New(oSection1, "CODBARRAS" , cAliasRp, STR0005,                              ,  100)	// "Cód. Barras"

oSection2:= TRSection():New(oReport, STR0003, {"SA1"}, , .F., .T.)									// "Destinatário"
TRCell():New(oSection2, "A1_COD"    , cAliasRp, STR0015, PesqPict("SA1", "A1_COD"    ),   15)	// "Cliente"
TRCell():New(oSection2, "A1_LOJA"   , cAliasRp, STR0016, PesqPict("SA1", "A1_LOJA"   ),   15)	// "Loja"
TRCell():New(oSection2, "A1_NOME"   , cAliasRp, STR0017, PesqPict("SA1", "A1_NOME"   ),     )	// "Nome"
TRCell():New(oSection2, "A1_END"    , cAliasRp, STR0018, PesqPict("SA1", "A1_END"    ), 1500)	// "Endereço"

oSection3:= TRSection():New(oReport, STR0004, {"G9I"}, , .F., .T.)			// "Assinatura"
TRCell():New(oSection3, "ASSINATURA", cAliasRp, Upper(STR0004), , 60)		// "ASSINATURA"

oSection4:= TRSection():New(oReport, STR0027, {"G9I"}, , .F., .T.)				// "Motivo"
TRCell():New(oSection4, "CELL01"    , cAliasRp, "(   )-" + STR0006, , 220)	// "Mudou-se   "
TRCell():New(oSection4, "CELL02"    , cAliasRp, "(   )-" + STR0007, , 220)	// "Recusado   "
TRCell():New(oSection4, "CELL03"    , cAliasRp, "(   )-" + STR0008, , 220)	// "Ausente   "
TRCell():New(oSection4, "CELL04"    , cAliasRp, "(   )-" + STR0009, , 220)	// "Nao Encontrado   "
TRCell():New(oSection4, "CELL05"    , cAliasRp, "(   )-" + STR0010, , 220)	// "Desconhecido   "
TRCell():New(oSection4, "CELL06"    , cAliasRp, "(   )-" + STR0011, , 350)	// "Endereco Insuficiente   "
TRCell():New(oSection4, "CELL07"    , cAliasRp, "(   )-" + STR0028, , 240)	// "Outros (verso)"

oSection5:= TRSection():New(oReport, STR0029, {"G9J"}, , .F., .T.)								// "Faturas"
TRCell():New(oSection5, "G9J_ITEM"	 , cAliasRp, STR0019, PesqPict("G9J", "G9J_ITEM"  ))		// "Item"
TRCell():New(oSection5, "G9J_FATURA", cAliasRp, STR0020, PesqPict("G9J", "G9J_FATURA"))		// "Fatura"
TRCell():New(oSection5, "G9J_VALOR" , cAliasRp, STR0021, PesqPict("G9J", "G9J_VALOR" ))		// "Valor"
TRCell():New(oSection5, "G9J_EMISS" , cAliasRp, STR0014, PesqPict("G9J", "G9J_EMISS" ))		// "Emissão"
TRCell():New(oSection5, "E1_VENCREA" , "SE1"   , STR0032, PesqPict("SE1", "E1_VENCREA"), 20)		// "VENCIMENTO"
TRCell():New(oSection5, "G84_STATUS" , "G84"   , Space(25),									, 30)		// "Status"

oReport:SetTotalInLine(.F.)
       
oSection1:SetPageBreak(.T.)
oSection1:SetTotalText(" ")		

oReport:PrintDialog()

Return()

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport()

RELATORIO DE PROTOCOLOS - SIGATUR

@sample 	TURR002()
@return                             
@author  	Serviços
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function PrintReport(oReport,cAliasRp)

Local oPrint    := Nil 
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)	 
Local oSection3 := oReport:Section(3)	 
Local oSection4 := oReport:Section(4)	 
Local oSection5 := oReport:Section(5)	 
Local cNum      := "" 
Local aDadosFat := {}    

	
	BeginSql alias cAliasRp
		
		SELECT 	G9I_FILIAL, G9I_CODIGO, G9I_EMISS, G9I_CLIENT, G9I_LOJA , G9I_STATUS, G9I_RESPON,   
				A1_FILIAL , A1_COD    , A1_LOJA  , A1_NOME   , A1_END   , A1_BAIRRO , A1_EST, A1_MUN, A1_CEP, 
				G9J_FILIAL, G9J_CODIGO, G9J_ITEM , G9J_PREFIX, G9J_FATURA, G9J_VALOR, G9J_EMISS, G9J_FILFAT, //Alterado linha por Ronaldo
				"" AS ENTREGA, "" AS HORARIO 
		
		FROM %table:G9I% G9I, %table:G9J% G9J, %table:SA1% SA1
		
		WHERE 	G9I_FILIAL = %xfilial:G9I% AND G9I.%notDel% AND
				G9J_FILIAL = %xfilial:G9J% AND G9J.%notDel% AND 
				A1_FILIAL  = %xfilial:SA1% AND SA1.%notDel% AND
				G9I_CODIGO = G9J_CODIGO AND
				G9I_CLIENT = A1_COD    AND
				G9I_LOJA   = A1_LOJA   AND 
				G9I_CODIGO BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02% AND
				G9I_CLIENT BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR05% AND
				G9I_LOJA   BETWEEN %Exp:MV_PAR04% AND %Exp:MV_PAR06% 
            
		ORDER BY G9I_FILIAL, G9I_CODIGO, G9J_ITEM
		
	EndSql
	
	(cAliasRp)->(dbGoTop())
	
	oReport:SetMeter((cAliasRp)->(LastRec()))	
	
	While !(cAliasRp)->(Eof())
		
		cNum := (cAliasRp)->G9I_CODIGO
		
		oReport:IncMeter()

		IncProc(STR0022+alltrim((cAliasRp)->G9I_CODIGO))
		
		If oReport:Cancel()
			Exit
		EndIf
	
		//primeira seção				
		oSection1:Init()
		oSection1:nLinesBefore := 2
		oSection1:Cell("G9I_CODIGO"):SetValue((cAliasRp)->G9I_CODIGO)
		oSection1:Cell("G9I_EMISS" ):SetValue(StoD((cAliasRp)->G9I_EMISS))	
		oSection1:Cell("G9I_STATUS"):SetValue(Iif((cAliasRp)->G9I_STATUS=="1",STR0030,Space(20)))	// "(aguardando conferência)"	
		oSection1:Cell("ENTREGA"   ):SetValue(Space(18))
		oSection1:Cell("HORARIO"   ):SetValue(Space(18))
		oSection1:Cell("G9I_RESPON"):SetValue((cAliasRp)->G9I_RESPON)
		oSection1:Cell("CODBARRAS" ):SetValue(MSBAR("INT25", 3.3, 12.1, cNum, @oReport:oPrint, Nil, Nil, Nil, 0.03, 0.8, .T., Nil, Nil,.F.))		
		oSection1:Printline()

		//segunda seção				
		oSection2:Init()
		oSection2:nLinesBefore := 4
		oSection2:Cell("A1_COD" ):SetValue((cAliasRp)->A1_COD)
		oSection2:Cell("A1_LOJA"):SetValue((cAliasRp)->A1_LOJA)				
		oSection2:Cell("A1_NOME"):SetValue((cAliasRp)->A1_NOME)				
		oSection2:Cell("A1_END" ):SetValue((cAliasRp)->(AllTrim(A1_END)+"-"+AllTrim(A1_BAIRRO)+"-"+AllTrim(A1_MUN)+"-"+AllTrim(A1_EST)+STR0031+AllTrim(A1_CEP)))	// "-CEP "				
		oSection2:Printline()
		
		//terceira seção				
		oSection3:Init()
		oSection3:nLinesBefore := 6
		oSection3:Cell("ASSINATURA"):SetValue(Space(1))
		oSection3:Printline()
		
		//terceira seção				
		oSection4:Init()
		oSection4:nLinesBefore := 3
		oSection4:Cell("CELL01"):SetValue(Space(1))
		oSection4:Cell("CELL02"):SetValue(Space(1))				
		oSection4:Cell("CELL03"):SetValue(Space(1))				
		oSection4:Cell("CELL04"):SetValue(Space(1))				
		oSection4:Cell("CELL05"):SetValue(Space(1))				
		oSection4:Cell("CELL06"):SetValue(Space(1))				
		oSection4:Cell("CELL07"):SetValue(Space(1))				
		oSection4:Printline()
		
		//quarta seção				
		oSection5:Init()
		
		While !(cAliasRp)->(Eof()) .And. (cAliasRp)->G9I_FILIAL == xFilial("G9I") .And. (cAliasRp)->G9I_CODIGO == cNum
	
			oReport:IncMeter()
			IncProc(STR0022 + alltrim((cAliasRp)->G9I_CODIGO))	// "Imprimindo Fatura "

			oSection5:Cell("G9J_ITEM"  ):SetValue((cAliasRp)->G9J_ITEM   )				
			oSection5:Cell("G9J_FATURA"):SetValue((cAliasRp)->G9J_FATURA )				
			oSection5:Cell("G9J_VALOR" ):SetValue((cAliasRp)->G9J_VALOR  )				
			oSection5:Cell("G9J_EMISS" ):SetValue(Stod((cAliasRp)->G9J_EMISS))				
			
			//Incluido Ronaldo
			aDadosFat := VencSE1((cAliasRp)->G9J_PREFIX,(cAliasRp)->G9J_FATURA,(cAliasRp)->G9J_FILFAT,(cAliasRp)->G9I_CLIENT,(cAliasRp)->G9I_LOJA)
			oSection5:Cell("E1_VENCREA" ):SetValue(aDadosFat[1])	
			oSection5:Cell("G84_STATUS" ):SetValue(IIF(aDadosFat[2]=='2',STR0020+" "+STR0033," "))				
			//Fim da Inclus㯍
			
			oSection5:Printline()
	
 			(cAliasRp)->(dbSkip())

		EndDo
	
		oSection5:Finish()
 		oSection4:Finish()
 		oSection3:Finish()
 		oSection2:Finish()
 		oSection1:Finish()
 		
 		oReport:ThinLine()
  		oReport:EndPage()   //finaliza a página e começa outra
 		
 	EndDo
 	
 	(cAliasRp)->(dbCloseArea())
 	


Return()

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VencSE1()

RELATORIO DE PROTOCOLOS - SIGATUR

@sample 	TURR002()
@return                             
@author  	Serviços
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function VencSE1(cPrefix,cNumFat,cFilFat,cClient,cLoja)

Local dVencRea := ''       
Local dVencFTC := ''
Local cAliasVen := GetNextAlias()
Local cStatus		:= ''

	
	BeginSql alias cAliasVen
    
		SELECT 	G8E_FILIAL, G8E_CLIENT, G8E_LOJA, G8E_PFXTIT, G8E_NUMTIT, G8E_PARCEL, G8E_TIPOTI, G8E_FILREF,
			E1_VENCREA, E1_TIPO, G84_STATUS   
			
			FROM
                  %Table:G8E% G8E
            INNER JOIN
              %Table:G84% G84
        ON
              G84.G84_FILIAL = G8E.G8E_FILIAL
              AND G84.G84_PREFIX = G8E.G8E_PREFIX
              AND G84.G84_NUMFAT = G8E.G8E_NUMFAT
              AND G84.%NotDel% 
        LEFT JOIN
                  %Table:SE1% SE1
            ON
                  SE1.E1_FILIAL      = G8E.G8E_FILIAL
                  AND SE1.E1_PREFIXO = G8E.G8E_PFXTIT
                  AND SE1.E1_NUM     = G8E.G8E_NUMTIT
                  AND SE1.E1_PARCELA = G8E.G8E_PARCEL
                  AND SE1.E1_CLIENTE  = G8E.G8E_CLIENT 
			      AND SE1.E1_LOJA    = G8E.G8E_LOJA   
				  AND SE1.E1_TIPO    = G8E.G8E_TIPOTI 
				  AND SE1.E1_SALDO   > 0
                  AND SE1.%NotDel%            
            WHERE
                  G8E_FILIAL     = %Exp:cFilFat% 
				  AND G8E_PREFIX = %Exp:cPrefix%  
				  AND G8E_NUMFAT = %Exp:cNumFat%  
				  AND G8E_CLIENT = %Exp:cClient%  
				  AND G8E_LOJA   = %Exp:cLoja%  
				  AND G8E.G8E_TIPO <> '2'
				  AND G8E.%notDel%
			
	EndSql
    
    (cAliasVen)->(dbGoTop())
	
While !(cAliasVen)->(Eof())

	cStatus := (cAliasVen)->G84_STATUS
	
	If cStatus <> '2'
	
		dVencRea := Stod((cAliasVen)->E1_VENCREA)
		
		If ALLTRIM((cAliasVen)->E1_TIPO) = 'FTC'
	    	dVencFTC := Stod((cAliasVen)->E1_VENCREA)
	 	EndIf
 	
 	EndIf
	
		(cAliasVen)->(dbSkip())
		
	EndDo
 	
 	(cAliasVen)->(dbCloseArea())


If !Empty(dVencFTC) 
	dVencRea := dVencFTC
EndIf

Return({dVencRea,cStatus})
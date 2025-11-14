#INCLUDE "PLSR181.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR181   ºAutor  ³  TOTVS             º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Emite uma carta de glosa para comunicado as RDAs            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Plano de Saude                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSR181() 

Local oReport
Local cPerg   := "PLR181"

AjustaSX1(cPerg)
Pergunte(cPerg,.F.)
oReport := ReportDef()
oReport:PrintDialog() //Tela com botão de parametros
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ReportDef º                            º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Plano de Saude                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local oReport
Local oSection1,oSection2
Local oCell
Local oTotaliz

oReport := TReport():New("PLSR181",STR0001,"PLR181", {|oReport| R181IMP(oReport)},STR0002) //"Relatório de Glosas"###"Este programa ira emitir uma carta de comunicados de glosas aos RDAs"
oReport:SetLandscape() // Imprimir relatório em formato paisagem
oReport:SetPageFooter( 10  , {||oReport:printText(mv_par09)})	// Imprime mensagem Rodapé

oSection1 := TRSection():New(oReport,STR0003, {"BD6"},{OemToAnsi(STR0004),OemToAnsi(STR0005)}) //"Prestadores"###"Data/Nome"###"Nome/Data"
oSection1:SetHeaderBreak(.T.)	//Indica se cabecalho da secao sera impresso em cada quebra 
oSection1:SetPageBreak(.T.)		//Indica quebra de pagina no final da secao
oSection1:SetHeaderPage(.T.)	//Indica que cabecalho da secao sera impresso no topo da pagina
oSection1:SetHeaderSection(.F.) //Indica se cabecalho da secao sera impresso (padrao)

oCell := TRCell():New(oSection1,"BD7_CODRDA","TrbR161")//"Codigo RDA"
oCell := TRCell():New(oSection1,"BD7_NOMRDA","TrbR161","",,30)//"Nome RDA"
oCell := TRCell():New(oSection1,"_cMsg3",,"",,130,,{||_cMsg3:=AllTrim(mv_par06)+" "+cValToChar(mv_par07)})//"Msg1 e Msg2"
oCell := TRCell():New(oSection1,"_Emiss",,STR0006,,30,,{||_Emiss:=(STR0006+" "+DtoC(dDataBase))}) //"Emissão"
oCell := TRCell():New(oSection1,"cMesAno",,STR0007,,40,,{||cMesAno:=TrbR161->(STR0007+" "+BD7_MESPAG+" "+BD7_ANOPAG)}) //"Mes/Ano de Pgto"

oSection2 := TRSection():New(oSection1,STR0008,{"TrbR161"}) //"Procedimentos Glosados"
oSection2:SetTotalInLine(.F.)
oSection2:SetHeaderPage(.T.)  

oCell := TRCell():New(oSection2,"BD7_NOMUSR","TrbR161",,,40) //"Usuario""
oCell := TRCell():New(oSection2,"BD7_DATPRO","TrbR161") //"Data Proced."
oCell := TRCell():New(oSection2,"cCodUnm","TrbR161",STR0009,,,,{||cCodUnm:=ValidUnm(TrbR161->BD7_CODUNM,TrbR161->BD7_CODTPA,TrbR161->BD6_CODOPE)}) //"Und"
oCell := TRCell():New(oSection2,"BD6_QTDPRO","TrbR161") //"Qtd Realizad"
oCell := TRCell():New(oSection2,"BD7_CODPRO","TrbR161") //"Cod. Proc."
oCell := TRCell():New(oSection2,"BD6_DESPRO","TrbR161",,,30)//"Desc. Proc.
oCell := TRCell():New(oSection2,STR0010,"",STR0011,,50,,{||POSICIONE("BDX",1,xFilial("BDX") + TrbR161->BD6_CODOPE + TrbR161->BD6_CODLDP + TrbR161->BD6_CODPEG + TrbR161->BD6_NUMERO + TrbR161->BD6_ORIMOV + TrbR161->BD6_CODPAD + TrbR161->BD7_CODPRO + TrbR161->BD6_SEQUEN,"BDX_DESGLO")}) //"Motivo"###"Motivo de Glosa"
oCell := TRCell():New(oSection2,"BD7_VLRGLO","TrbR161")//"Vlr. Glosas"
oCell := TRCell():New(oSection2,"BD7_VLRPAG","TrbR161")//"Vlr. Pagto"
//oCell := TRCell():New(oSection2,"nValTot","TrbR161",STR0012,"@E 999,999,999.99",10,,{||nValTot:= IIf (TrbR161->BD6_VLRAPR = 0,TrbR161->BD7_VLRAPR*TrbR161->BD6_QTDPRO,TrbR161->BD6_VLRAPR*TrbR161->BD6_QTDPRO)}) //"Vlr Apr."
oCell := TRCell():New(oSection2,"nValTot","TrbR161",STR0012,"@E 999,999,999.99",10,,{||nValTot:= IIf (TrbR161->BD6_VLRAPR = 0,((TrbR161->BD7_VLRAPR*TrbR161->BD6_QTDPRO*TrbR161->BD7_PERCEN)/100),((TrbR161->BD6_VLRAPR*TrbR161->BD6_QTDPRO*TrbR161->BD7_PERCEN)/100))}) //"Vlr Apr."

oTotaliz := TRFunction():new(oSection2:Cell("BD7_VLRGLO"),,"SUM",,STR0013,"@E 999,999,999.99") //"Total Glosa"
oTotaliz := TRFunction():new(oSection2:Cell("BD7_VLRPAG"),,"SUM",,STR0014,"@E 999,999,999.99") //"Total Vlr Pag"
oTotaliz := TRFunction():new(oSection2:Cell("nValTot"),,"SUM",,STR0015,"@E 999,999,999.99")  //"Total Vlr Apr"

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³R181IMP   ºAutor  ³  TOTVS             º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Relatório de Glosas R4                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R181IMP(oReport)  

Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local cGuiGlo 	:= "% ( BD7_VLRGLO >= 0) %"
Local cOrder	:= "% ( ORDER BY BD6_CODRDA, BD7_NOMUSR, BD7_DATPRO ) %"

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

If mv_par08 == 1 
   cGuiglo:= "% ( BD7_VLRGLO > 0) %"        // Somente as guias glosadas
EndIf

If oSection1:GetOrder() == 1
	cOrder:= "% BD6_CODRDA, BD7_DATPRO, BD7_NOMUSR %"
Else 
	cOrder:= "% BD6_CODRDA, BD7_NOMUSR, BD7_DATPRO %"
EndIf

oSection1:BeginQuery()
BeginSql alias "TrbR161"
 SELECT BD6_CODRDA, BD6_DESPRO, BD6_VLRAPR, BD7_NOMRDA, BD7_VLRAPR, BD7_VLRGLO, BD7_VLRPAG, BD7_PERCEN, BD7_CODPRO, BD7_DATPRO, BD7_NOMUSR, BD7_CODRDA, BD7_MESPAG, BD7_ANOPAG, BD7_CODTPA, BD7_CODUNM, BD6_QTDPRO,BD6_CODOPE, BD6_CODLDP, 
 BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV , BD6_CODPAD, BD6_SEQUEN
 FROM %table:BD7% BD7 
 JOIN %table:BD6% BD6 ON BD6.BD6_CODOPE = BD7.BD7_CODOPE
 					 AND BD6.BD6_CODLDP = BD7.BD7_CODLDP
 					 AND BD6.BD6_CODPEG = BD7.BD7_CODPEG
                     AND BD6.BD6_NUMERO = BD7.BD7_NUMERO
                     AND BD6.BD6_ORIMOV = BD7.BD7_ORIMOV
                     AND BD6.BD6_CODPAD = BD7.BD7_CODPAD
                     AND BD6.BD6_CODPRO = BD7.BD7_CODPRO
                     AND BD6.BD6_SEQUEN = BD7.BD7_SEQUEN AND BD6.BD6_FILIAL = %xFilial:BD6% AND BD6.%NotDel%
 JOIN %table:BAU% BAU ON BAU.BAU_CODIGO = BD7.BD7_CODRDA AND BAU.BAU_FILIAL = %xFilial:BAU% AND BAU.%NotDel%
 WHERE BD7.BD7_FILIAL = %xFilial:BD7% AND BD7.%NotDel%  
   AND (BD7_CODOPE = %Exp:mv_par01%)
   AND (BD7_ANOPAG = %Exp:mv_par04%)
   AND (BD7_MESPAG = %Exp:mv_par05%)
   AND ( BD7_SITUAC = '1' ) // Situação Ativa
   AND ( BD7_FASE = '4' )   // Fase Faturada
   AND (BD7_CODOPE||BD7_CODLDP||BD7_CODPEG||BD7_NUMERO IN (SELECT BDX_CODOPE||BDX_CODLDP||BDX_CODPEG||BDX_NUMERO FROM %table:BDX% BDX WHERE BDX.%NotDel%))
   AND (BAU.%NotDel%)
   AND (BAU.BAU_CODIGO >= %Exp:mv_par02% AND BAU.BAU_CODIGO <= %Exp:mv_par03% )
   AND %Exp:cGuiGlo%  		// Somente as guias glosadas
   ORDER BY %Exp:cOrder%
EndSql

oSection1:EndQuery()

oSection2:SetParentQuery()
oSection2:SetParentFilter({|G|("TrbR161")->BD6_CODRDA == G }, {||("TrbR161")->BD6_CODRDA}) 

oSection1:Print() // processa as informacoes da tabela principal
oReport:SetMeter(TrbR161->(LastRec()))

	 
Return(Nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ VALIDUNM   ³ Autor ³                   ³ Data ³ 22/05/09   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Unidade de medida na tabela BWT                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VALIDUNM (cCodUnm,cCodTpa, cCodOpe)    

Local cRet 

If Empty(cCodTpa)							//BD7->BD7_CODTPA
	    cRet := cCodUnm 					//BD7_CODUNM
		ElseIf !Empty(cCodUnm)
 			BWT->(dbsetorder(1))
			If BWT->(dbseek(xFilial("BWT")+cCodOpe+cCodTpa)) .and. !Empty(BWT->BWT_CODEDI)
				cRet :=BWT->BWT_CODEDI
			Else
				cRet := cCodUnm				//Unidade
			EndIf
		EndIf													
Return (cRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX1 ºAutor  ³ TOTVS              º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o pergunte padrao                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1(cPerg)

Local aArea	   := GetArea()
Local aRegs	   := {}
Local i		   := 0
Local j		   := 0
Local lInclui  := .F.
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}                                 
      cPerg	   := PADR("PLR181",Len(SX1->X1_GRUPO))
      aRegs    := {}       

dbSelectArea("SX1")
dbSetOrder(1) 

If SX1->(dbSeek(cPerg+"10")) 
	SX1->(dbSeek(cPerg))
	While !Eof().and. Alltrim(SX1->X1_GRUPO) == "PLR181"
		SX1->(RecLock("SX1",.F.))
		dbdelete()
		SX1->(MsUnlock())	
		SX1->(dbSkip())
	Enddo                                                              
EndIf  

Aadd(aRegs,{cPerg,"01",STR0016,STR0016,"","MV_CH1","C",4,0,0,"G","NaoVazio() .AND. ExistCpo('BA0',mv_par01,1)","mv_par01","","","","0001","","","","","","","","","","","","","","","","","","","","","B89PLS","","","","9999",""})		//"Operadora"
Aadd(aRegs,{cPerg,"02",STR0018,STR0018,"","MV_CH2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","?","","","","BA0PLS",""}) 																	//"Prestador De"
Aadd(aRegs,{cPerg,"03",STR0017,STR0017,"","MV_CH3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","BA0PLS",""})																	//"Prestador Ate"
Aadd(aRegs,{cPerg,"04",STR0019,STR0019,"","MV_CH4","C",4,0,0,"G","Val(mv_par04) >= 1980","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})														//"Ano"
Aadd(aRegs,{cPerg,"05",STR0020,STR0020,"","MV_CH5","C",2,0,0,"G","PlsVldMes()","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})																//"Mes"
Aadd(aRegs,{cPerg,"06",STR0021,STR0021,"","MV_CH6","C",99,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})																			//"Msg Cabeçalho1"
Aadd(aRegs,{cPerg,"07",STR0022,STR0022,"","MV_CH7","C",99,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})												                //"Msg Cabeçalho2"
Aadd(aRegs,{cPerg,"08",STR0023,STR0023,"","MV_CH8","N",1,0,0,"C","","mv_par08",STR0024,STR0024,STR0024,"1","",STR0025,STR0025,STR0025,"","","","","","","","","","","","","","","","","",""})											//"Somente Glosas"###"Sim"###"Sim"###"Sim"###"Não"###"Não"###"Não"
Aadd(aRegs,{cPerg,"09",STR0026,STR0026,"","MV_CH9","C",99,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})																		    //"Msg Rodapé"

For i := 1 To Len(aRegs)
	lInclui := !dbSeek(cPerg + aRegs[i,2])
	If lInclui
		RecLock("SX1", lInclui)
		For j := 1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
    EndIf
	aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
	If i == 1
		Aadd(aHelpPor,STR0029) //"Informe neste parâmetro o código da    "
		Aadd(aHelpPor,STR0030) //"Operadora a ser considerado na         "
		Aadd(aHelpPor,STR0031) //"execução do processo.                  "
		Aadd(aHelpSpa,STR0029) //"Informe neste parâmetro o código da    "
		Aadd(aHelpSpa,STR0030) //"Operadora a ser considerado na         "
		Aadd(aHelpSpa,STR0031) //"execução do processo.                  "
		Aadd(aHelpEng,STR0029) //"Informe neste parâmetro o código da    "
		Aadd(aHelpEng,STR0030) //"Operadora a ser considerado na         "
		Aadd(aHelpEng,STR0031) //"execução do processo.                  "  
		
	ElseIf i==2
		Aadd(aHelpPor,STR0032) //"Selecione o Prestador inicial, caso    "
		Aadd(aHelpPor,STR0033) //"queira utilizar o filtro por Prestador."
		Aadd(aHelpSpa,STR0032) //"Selecione o Prestador inicial, caso    "
		Aadd(aHelpSpa,STR0033) //"queira utilizar o filtro por Prestador."
		Aadd(aHelpEng,STR0032) //"Selecione o Prestador inicial, caso    "
		Aadd(aHelpEng,STR0033) //"queira utilizar o filtro por Prestador."

	ElseIf i==3
		Aadd(aHelpPor,STR0034) //"Selecione o Prestador final, caso      "
		Aadd(aHelpPor,STR0035) //"queira utilizar o filtro por Prestador "
		Aadd(aHelpSpa,STR0034) //"Selecione o Prestador final, caso      "
		Aadd(aHelpSpa,STR0035) //"queira utilizar o filtro por Prestador "
		Aadd(aHelpSpa,STR0034) //"Selecione o Prestador final, caso      "
		Aadd(aHelpSpa,STR0035) //"queira utilizar o filtro por Prestador "

	ElseIf i==4
		Aadd(aHelpPor,STR0036) //"Informe neste parâmetro o ano a ser    "
		Aadd(aHelpPor,STR0037) //"considerado na execução do processo    "
		Aadd(aHelpSpa,STR0036) //"Informe neste parâmetro o ano a ser    "
		Aadd(aHelpSpa,STR0037) //"considerado na execução do processo    "
		Aadd(aHelpEng,STR0036) //"Informe neste parâmetro o ano a ser    "
		Aadd(aHelpEng,STR0037) //"considerado na execução do processo    "

	ElseIf i==5
		Aadd(aHelpPor,STR0038) //"Informe neste parâmetro o mês a ser a  "
		Aadd(aHelpPor,STR0039) //"ser considerado na execução do processo"
		Aadd(aHelpSpa,STR0038) //"Informe neste parâmetro o mês a ser a  "
		Aadd(aHelpSpa,STR0039) //"ser considerado na execução do processo"
		Aadd(aHelpEng,STR0038) //"Informe neste parâmetro o mês a ser a  "
		Aadd(aHelpEng,STR0039) //"ser considerado na execução do processo"
		
	ElseIf i==6
		Aadd(aHelpPor,STR0040) //"Informe neste parâmetro a msg 1 para   "
		Aadd(aHelpPor,STR0041) //"exibir no cabeçalho                    "
		Aadd(aHelpSpa,STR0040) //"Informe neste parâmetro a msg 1 para   "
		Aadd(aHelpSpa,STR0041) //"exibir no cabeçalho                    "
		Aadd(aHelpEng,STR0040) //"Informe neste parâmetro a msg para     "
		Aadd(aHelpEng,STR0041) //"exibir no cabeçalho                    "        
		
	ElseIf i==7
		Aadd(aHelpPor,STR0042) //"Informe neste parâmetro a msg 2 para   "
		Aadd(aHelpPor,STR0043) //"exibir no cabeçalho                    "
		Aadd(aHelpSpa,STR0042) //"Informe neste parâmetro a msg 2 para   "
		Aadd(aHelpSpa,STR0043) //"exibir no cabeçalho                    "
		Aadd(aHelpEng,STR0042) //"Informe neste parâmetro a msg 2 para   "
		Aadd(aHelpEng,STR0043) //"exibir no cabeçalho                    "    
		
	ElseIf i==8
		Aadd(aHelpPor,STR0045) //"Selecione este parametro se deseja     "
		Aadd(aHelpPor,STR0046) //"exibir somente guias glosadas.         "
		Aadd(aHelpSpa,STR0045) //"Selecione este parametro se deseja     "
		Aadd(aHelpSpa,STR0046) //"exibir somente guias glosadas.         "
		Aadd(aHelpEng,STR0045) //"Selecione este parametro se deseja     "
		Aadd(aHelpEng,STR0046) //"exibir somente guias glosadas.         "  
		
	ElseIf i==9	
		Aadd(aHelpPor,STR0040) //"Informe neste parâmetro a msg para     "
		Aadd(aHelpPor,STR0047) //"exibir no rodapé                       "
		Aadd(aHelpSpa,STR0040) //"Informe neste parâmetro a msg para     "
		Aadd(aHelpSpa,STR0047) //"exibir no rodapé                       "
		Aadd(aHelpEng,STR0040) //"Informe neste parâmetro a msg para     "
		Aadd(aHelpEng,STR0047) //"exibir no rodapé                       "    
		
	EndIf
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)
Next

RestArea(aArea)

Return()

#Include "TopConn.CH"
#Include "Protheus.ch"
#Include "PLSR954.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSR954   ³ Autor ³Fábio S. dos Santos	³ Data ³03/08/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatório de Visitas de Relacionamento.	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TOTVS - PLS				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSR954()
Local oReport
Private cAlias := GetNextAlias()
Private nPagina		:= 0
oReport:= ReportDef()
oReport:PrintDialog()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ReportDef ³ Autor ³ Fábio S. dos Santos  	  ³ Data ³03/08/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria Celulas que serao Impressas no Relatorio                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport

Local oSecTion1
Local oSecTion2
Local oSecTion3

Local cPerg := "PLSR954"

Pergunte(cPerg,.F.)

oReport:= TReport():New("PLSR954",STR0001,cPerg,{|oReport|PrintReport(oReport)},STR0001)//"Relatório de Visitas"
oReport:SetLandscape(.T.) // Imprimir relatório em formato paisagem
oReport:SetTotalInLine(.f.)
oReport:lParamPage := .f.

oSection1 := TRSection():New(oReport,"PROSPECT X ENDERECO",{"B9V"}) //tabelas que serão usadas no programa
oSection1:SetTotalInLine(.F.)
oSection1:SetHeaderPage(.F.)  
oSection1:SetHeaderSection(.T.)
TRCell():New(oSection1,"B9V_TIPEST","PLSR954",STR0002,,13,,,,,,,,,,,,.F.)//"Cod. Estab."
TRCell():New(oSection1,"B9V_CEP","PLSR954",STR0016,,10,,,,,,,,,,,,.F.)//"CEP"
TRCell():New(oSection1,"B9V_ENDER","PLSR954",STR0003,,,,,,,,,,,,,,.F.)//"Endereco"
TRCell():New(oSection1,"B9V_NUMERO","PLSR954",STR0004,,10,,,,,,,,,,,,.F.)//"Número"	
TRCell():New(oSection1,"B9V_COMEND","PLSR954",STR0005,,,,,,,,,,,,,,.F.)//"Complemento"
TRCell():New(oSection1,"B9V_BAIRRO","PLSR954",STR0006,,,,,,,,,,,,,,.F.)//"Bairro"
TRCell():New(oSection1,"B9V_CIDADE","PLSR954",STR0007,,,,,,,,,,,,,,.F.)//"Cidade"
TRCell():New(oSection1,"B9V_EST","PLSR954",STR0008,,10,,,,,,,,,,,,.F.)//"Estado"
TRCell():New(oSection1,"B9V_TEL","PLSR954",STR0009,,,,,,,,,,,,,,.F.)//"Telefone"	
TRCell():New(oSection1,"B9V_EMAIL","PLSR954",STR0010,,,,,,,,,,,,,,.F.)//"E-mail"

oSection2 := TRSection():New(oReport,"PROSPECT X EXPECIALIDADE",{"B9Q"}) //tabelas que serão usadas no programa
oSection2:SetTotalInLine(.F.)
//oSection2:SetHeaderPage(.T.)  
TRCell():New(oSection2,"B9Q_ITEM","TRBB9Q",STR0011,,,,,,,,,,,,,,.F.)//"Item"
TRCell():New(oSection2,"B9Q_CODESP","TRBB9Q",STR0012,,,,,,,,,,,,,,.F.)//"Cód. Espec."
TRCell():New(oSection2,"B9Q_DESCR","TRBB9Q",STR0013,,100,,,,,,,,,,,,.F.)//"Descrição"
TRCell():New(oSection2,"B9Q_TEMFOR","TRBB9Q",STR0014,,20,,,,,,,,,,,,.F.)//"Tempo de Formação"	

oSection3 := TRSection():New(oReport,"PROSPECT X SERVICOS",{"B9R"}) //tabelas que serão usadas no programa
oSection3:SetTotalInLine(.F.)
//oSection3:SetHeaderPage(.T.)  
TRCell():New(oSection3,"B9R_ITEM","TRBB9R",STR0011,,,,,,,,,,,,,,.F.)//"Item"
TRCell():New(oSection3,"B9R_CODSER","TRBB9R",STR0015,,,,,,,,,,,,,,.F.)//"Cód. Serviço"
TRCell():New(oSection3,"B9R_DESCR","TRBB9R",STR0013,,,,,,,,,,,,,,.F.)//"Descrição"

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PrintReport³Autor  ³ Fábio S. dos Santos	   ³ Data ³ 03/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seleciona os dados para o Relatório.		                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PrintReport(oReport)
Local cQuery 		:= ""
Local cQueryB9W		:= ""
Local nRegis		:= 0
Local cDescEsp		:= ""
Local cDescSer		:= ""
Local cSeqAnt		:= ""
Local cItem			:= ""
Local nPageWidth  	:= oReport:PageWidth()
Local nLinhas		:= 70 // numero total de linhas
Local oSection1 	:= oReport:Section(1) 
Local oSection2 	:= oReport:Section(2) 
Local oSection3 	:= oReport:Section(3) 
Private cAlias		:= "PLSR954"
oSection1:BeginQuery()
BeginSql Alias cAlias
	
	SELECT B9W_SEQVIS, B9W_AGENTE, B9W_CODPRE, B9W_DATAAG, B9W_HORAAG, B9W_DATAVI, B9W_HORAVI, B9W_DESCON, B9W_TELCON, B9W_EMAIL, B9W_MOTVIS, B9W_CODOBS, B9W_CODSOL, 
	B9W_DESSOL, B9W_CODCAN, B9W_CODINF, B9W_END2, B9W_SCON, B9W.R_E_C_N_O_ RECNO,
	B9V_CODINT, B9V_CODPRO, B9V_CODSEQ, B9V_SEQB9V, B9V.B9V_TIPEST, B9V.B9V_CEP, B9V.B9V_ENDER, B9V.B9V_NUMERO, B9V.B9V_COMEND, B9V.B9V_BAIRRO,  
	B9V.B9V_CODCID, B9V.B9V_EST, B9V.B9V_TEL, B9V.B9V_EMAIL 
	FROM %table:B9W% B9W 
	INNER JOIN %table:B9V% B9V ON
	B9V.B9V_FILIAL = %exp:xFilial("B9V")%  AND
	B9W.B9W_CODINT = B9V.B9V_CODINT AND
	B9W.B9W_CODPRE = B9V.B9V_CODPRE AND
	B9W.B9W_SEQVIS = B9V.B9V_SEQB9V AND 
	B9V.B9V_TIPEST BETWEEN %exp:Mv_PAR05% AND %exp:Mv_PAR06% AND 
	B9V.D_E_L_E_T_ = ''
	WHERE 
	B9W.B9W_FILIAL = %exp:xFilial("B9W")% AND 
	B9W.B9W_AGENTE BETWEEN %exp:Mv_PAR01% AND %exp:Mv_PAR02% AND 
	B9W.B9W_CODPRE BETWEEN %exp:Mv_PAR03% AND %exp:Mv_PAR04% AND
	B9W.B9W_DATAAG BETWEEN %exp:Mv_PAR07% AND %exp:Mv_PAR08% AND 
	B9W.B9W_MOTVIS BETWEEN %exp:Mv_PAR09% AND %exp:Mv_PAR10% AND
	B9W.B9W_CODSOL BETWEEN %exp:Mv_PAR11% AND %exp:Mv_PAR12% AND 
	B9W.B9W_CODCAN BETWEEN %exp:Mv_PAR13% AND %exp:Mv_PAR14% AND 
	B9W.B9W_CODINF BETWEEN %exp:Mv_PAR15% AND %exp:Mv_PAR16% AND 
	B9W.D_E_L_E_T_ = '' 

EndSql
oSection1:EndQuery()
cQueryB9W:= oSection1:GetQuery()

//Definindo a quantidade de registro da query (nRegis)

(cAlias)->(DbGotop())
While (cAlias)->(!Eof())
	nRegis++ //Contador para determinar a quantidade de registros da query
	(cAlias)->( DbSkip() )
End

(cAlias)->(DbGotop())
cSeqAnt	:= (cAlias)->B9W_SEQVIS
oReport:SetMeter(nRegis) //Seta com o metodo SetMeter o total de registros para controle da query
DbSelectArea("B9W")
DbGoTo((cAlias)->RECNO)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa o Cabecalho para oReport:EndPage()                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPagina := 0
If !(cAlias)->(Eof())
	ImpCabec(oReport)
EndIf
While !oReport:Cancel() .And. (cAlias)->( ! EoF() ) //Enquanto não for fim dos registro e o usuário não clicar em cancelar

	oReport:IncMeter()  //Incrementa +1 na regua com o metodo IncMeter
	If oReport:Cancel() //Se clicou em Cancelar, sai do relatatório
		Exit
	EndIf
	
	If cSeqAnt!=(cAlias)->B9W_SEQVIS   
		cSeqAnt:= (cAlias)->B9W_SEQVIS
		B9W->(DbGoTo((cAlias)->RECNO))
		oReport:EndPage()
	   	oReport:StartPage()
	   	ImpCabec(oReport)	
	EndIf 	
	
	oSection1:Init()
	oSection1:Cell("B9V_CIDADE"):SetValue(Posicione("BID",1,xFilial("BID")+(cAlias)->B9V_CODCID,"BID_DESCRI"))
	
	oSection1:PrintLine()
	oSection1:Finish()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa o Cabecalho para oReport:EndPage()                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oReport:Row() > oReport:LineHeight() * nLinhas
		oReport:EndPage()
	EndIf
	//Verificar a especialidade do Prestador
	cQuery := "SELECT B9Q_CODESP, B9Q_TEMFOR "
	cQuery += "FROM " + RetSqlName("B9Q") + " B9Q "
	cQuery += "WHERE B9Q_FILIAL = '" + xFilial("B9Q") + "' AND "
	cQuery += "B9Q_CODINT = '" + (cAlias)->B9V_CODINT + "' AND "
	cQuery += "B9Q_CODPRO = '" + (cAlias)->B9V_CODPRO + "' AND " 
	cQuery += "B9Q_CODLOC = '" + (cAlias)->B9V_CODSEQ + "' AND "
	cQuery += "B9Q_SEQVIS = '" + (cAlias)->B9V_SEQB9V + "' AND "
	cQuery += "B9Q_CODESP BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' AND " 
	cQuery += "D_E_L_E_T_ ='' "
	
	If Select("TRBB9Q") > 0
		TRBB9Q->(DbCloseArea())
	EndIf
	
	TCQUERY cQuery NEW ALIAS "TRBB9Q"
	
	TRBB9Q->(DbGoTop())
	
	oSection2:Init()
	cItem := "001"
	While !TRBB9Q->(Eof())
		
		oSection2:Cell("B9Q_ITEM"):SetValue(cItem)
		cDescEsp := Posicione("BAQ",7,xFilial("BAQ")+TRBB9Q->B9Q_CODESP,"BAQ_DESCRI")
		oSection2:Cell("B9Q_DESCR"):SetValue(cDescEsp) 
		oSection2:Cell("B9Q_TEMFOR"):SetValue(DtoC(StoD(TRBB9Q->B9Q_TEMFOR)))                                                   
		oSection2:PrintLine()
		
		If oReport:Row() > oReport:LineHeight() * nLinhas
			oReport:EndPage()
		EndIf
		cItem := Soma1(cItem)
		TRBB9Q->(DbSkip())
	End
	oSection2:Finish()	
		                                                    
	//Verificar o serviço do Prestador
	cQuery := "SELECT B9R_CODSER "
	cQuery += "FROM " + RetSqlName("B9R") + " B9R "
	cQuery += "WHERE B9R_FILIAL = '" + xFilial("B9R") + "' AND "
	cQuery += "B9R_CODINT = '" + (cAlias)->B9V_CODINT + "' AND "
	cQuery += "B9R_CODPRO = '" + (cAlias)->B9V_CODPRO + "' AND " 
	cQuery += "B9R_CODLOC = '" + (cAlias)->B9V_CODSEQ + "' AND "
	cQuery += "B9R_SEQVIS = '" + (cAlias)->B9V_SEQB9V + "' AND "
	cQuery += "B9R_CODSER BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' AND "
	cQuery += "D_E_L_E_T_ ='' "
	
	If Select("TRBB9R") > 0
		TRBB9R->(DbCloseArea())
	EndIf
	
	TCQUERY cQuery NEW ALIAS "TRBB9R"
	
	TRBB9R->(DbGoTop())
	
	oSection3:Init()
	cItem := "001"
	While !TRBB9R->(Eof())
		oSection3:Cell("B9R_ITEM"):SetValue(cItem)    
		cDescSer := Posicione("B9O",2,xFilial("B9O")+PLSINTPAD()+TRBB9R->B9R_CODSER,"B9O_DESSER")
		oSection3:Cell("B9R_DESCR"):SetValue(cDescSer)                                                     
		oSection3:PrintLine()
		If oReport:Row() > oReport:LineHeight() * nLinhas
			oReport:EndPage()
		EndIf
		cItem := Soma1(cItem)
		TRBB9R->(DbSkip())
	End
	oSection3:Finish()
	
	(cAlias)->( DbSkip() ) //Proximo registro do Alias

End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpCabec  ºAutor  ³ Fabio S. dos Santosº Data ³ 30/07/2015  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o cabecalho das captações de visitas.               º±±
±±º          ³        				                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Totvs - PLS                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpCabec(oReport)
Local nPageWidth 	:= oReport:PageWidth()
Local nRow			:= oReport:Row()
Local cFormCap	 	:= ""
Local nCol01			:= 0060
Local nCol02   		:= 0900
Local nCol03   		:= 1800
Local nCol04   		:= 2700
Local nCol05   		:= 3200
                      
oReport:Row() += 250
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Linha 1                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:PrintText( STR0017 + B9W->B9W_AGENTE, oReport:Row(), nCol01 )//"Agente: "
oReport:PrintText( STR0018 + DtoC(B9W->B9W_DATAVI), oReport:Row(), nCol02 )//"Visita: "
oReport:PrintText( STR0019 + USRFULLNAME(PLS806Zero(B9W-> B9W_CODSOL)), oReport:Row(), nCol03 )//"Solicitante: "
oReport:SkipLine(01)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Linha 2                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:PrintText( STR0020 + Posicione("B9H",2,xFilial("B9H")+PLSINTPAD()+PLS806Zero(B9W->B9W_AGENTE),"B9H_NOME"), oReport:Row(), nCol01 )//"Nome Agente: "
oReport:PrintText( STR0021 + SubStr(B9W->B9W_HORAVI,1,2)+":"+SubStr(B9W->B9W_HORAVI,3,2), oReport:Row(), nCol02 )//"Hora Visita: "
oReport:PrintText( STR0022 + Posicione("B9M",2,xFilial("B9M")+PLSINTPAD()+PLS806Zero(B9W->B9W_CODCAN),"B9M_DESCAN") , oReport:Row(), nCol03 )//"Canais Comunicação: " 
oReport:SkipLine(01)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Linha 3                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:PrintText( STR0023 + B9W->B9W_CODPRE, oReport:Row(), nCol01 )//"Prestador: " 
oReport:PrintText( STR0024 + B9W->B9W_DESCON, oReport:Row(), nCol02 )//"Contato: "    
oReport:PrintText( STR0025 + Posicione("B9F",2,xFilial("B9F")+PLSINTPAD()+PLS806Zero(B9W->B9W_CODINF),"B9F_DESCRI"), oReport:Row(), nCol03 )//"Recebe Info.: "
oReport:SkipLine(01)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Linha 4                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:PrintText( STR0026 + Posicione("BAU",1,xFilial("B9U")+B9W->B9W_CODPRE,"BAU_NOME"), oReport:Row(), nCol01 )//"Nome Prestador: "
oReport:PrintText( STR0028 + Iif(B9W->B9W_END2 == "0", "Não", "Sim"), oReport:Row(), nCol03 )//"Há Outro End Atendimento? "
oReport:SkipLine(01)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Linha 5                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:PrintText( STR0029 + Posicione("BAU",1,xFilial("B9U")+B9W->B9W_CODPRE,"BAU_CPFCGC"), oReport:Row(), nCol01 )//"CPF/CNPJ: "
oReport:PrintText( STR0030 + B9W->B9W_EMAIL, oReport:Row(), nCol02 )//"E-mail: "
oReport:PrintText( STR0031 + Iif(B9W->B9W_SCON == "0", "Não", "Sim"), oReport:Row(), nCol03 )//"Fatura Saude Connect? "
oReport:SkipLine(01)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Linha 6                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:PrintText( STR0032 + DtoC(B9W->B9W_DATAAG), oReport:Row(), nCol01 )//"Agendamento: "
oReport:PrintText( STR0033 + Posicione("B9L",2,xFilial("B9L")+B9W->B9W_MOTVIS,"B9L_DESVIS"), oReport:Row(), nCol02 )//"Motivo Visita: "
oReport:PrintText( STR0027 +  B9W->B9W_TELCON , oReport:Row(), nCol03 )//"Telefone: "

oReport:SkipLine(01)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Linha 7                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:PrintText( STR0034 + SubStr(B9W->B9W_HORAAG,1,2)+":"+SubStr(B9W->B9W_HORAAG,3,2), oReport:Row(), nCol01 )//"Hora Agendada: "
oReport:PrintText( STR0035 + Posicione("B9N",2,xFilial("B9N")+PLSINTPAD()+B9W->B9W_CODOBS,"B9N_OBSERV"), oReport:Row(), nCol02 )//"Observação: "
oReport:SkipLine(02)

Return
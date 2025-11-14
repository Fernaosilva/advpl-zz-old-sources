#INCLUDE "Protheus.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "MATR898.CH"

/*/               
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATR898     º Autor ³Vendas CRM          º Data ³  19/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Relatorio de status de Pedido de vendas                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Matr898()
	Local cPerg := "MATR898"
	Local cAlias := ""
	Static cVar2 := ""
	Static oTotA
	#IFDEF TOP
		cAlias := GetNextAlias()
	#ELSE
		cAlias := "SC9"
	#ENDIF
	
	Mata898CriaSX1(cPerg)
	Pergunte(cPerg, .F.)
	
	//Relatório
	DEFINE REPORT oReport NAME "Matr898" TITLE STR0003 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport, cPerg, cAlias)} //"Relatório de Pedidos de Vendas"
	
	//Sessão
 	DEFINE SECTION oPedVend OF oReport TITLE STR0004 TABLES "AGL" BREAK HEADER LINE BREAK  //"Pedidos de Vendas"
	
	//Celulas
	DEFINE CELL NAME "C5_CATPV"		OF oPedVend ALIAS "SC5" SIZE TAMSX3("C5_CATPV")[1] LINE BREAK
	DEFINE CELL NAME "C5_NUM"		OF oPedVend ALIAS "SC5"	SIZE TAMSX3("C5_NUM")[1] LINE BREAK
	DEFINE CELL NAME "C5_EMISSAO"	OF oPedVend ALIAS "AGL"	SIZE TAMSX3("C5_EMISSAO")[1] LINE BREAK	
	DEFINE CELL NAME "C5_CLIENTE"	OF oPedVend ALIAS "SC5"	SIZE TAMSX3("C5_CLIENTE")[1] LINE BREAK
	DEFINE CELL NAME "A1_NOME"		OF oPedVend ALIAS "SA1"	SIZE TAMSX3("A1_NOME")[1] BLOCK {|| POSICIONE('SA1',1,XFILIAL('SA1') + (cAlias)->C5_CLIENTE, 'A1_NOME')} LINE BREAK
	DEFINE CELL NAME "nQTDPROD"		OF oPedVend TITLE STR0005 SIZE 6 ALIGN LEFT /*"Quantidade"*/ LINE BREAK
	DEFINE CELL NAME "Kgs"			OF oPedVend TITLE "Kgs" BLOCK {|| ROUND((cAlias)->nPESO,2)} ALIGN LEFT SIZE 10 LINE BREAK
	DEFINE CELL NAME "MOEDA"		OF oPedVend ALIAS "SC5" BLOCK {|| IIF( (cAlias)->C5_MOEDA <>0 , SuperGetMv("MV_MOEDAP"+AllTrim(Str((cAlias)->C5_MOEDA))) , SuperGetMv("MV_MOEDAP1") )} SIZE 10 LINE BREAK
	DEFINE CELL NAME "nPRCTOT" 		OF oPedVend TITLE STR0006 BLOCK {|| Transform(Round((cAlias)->nPRCTOT , 2),PesqPict("SC6","C6_VALOR"))} ALIGN LEFT /*"Vlr Total"*/ SIZE 12 LINE BREAK
	DEFINE CELL NAME "STATUS"		OF oPedVend TITLE "Status" BLOCK {|| MATA898MostraStatus((cAlias)->C5_NUM, (cAlias)->A1_RISCO/*,(cAlias)->A1_COD, (cAlias)->A1_LOJA*/)} SIZE 20 LINE BREAK
	DEFINE CELL NAME "Detalhe"		OF oPedVend TITLE STR0001 BLOCK {|| cVar2} SIZE 30 LINE BREAK

	//Totalizador
	DEFINE FUNCTION oTotA FROM oPedVend:Cell("C5_NUM") OF oPedVend FUNCTION COUNT TITLE STR0002 NO END SECTION //"Quantidade total"
	
	oReport:SetLandscape()
	oReport:PrintDialog()
	
	
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSX1   ºAutor  ³Vendas CRM          º Data ³  19/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criacao de perguntas no SX1                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAFAT                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Mata898CriaSX1(cPerg)
	PutSx1(cPerg,"01",STR0007,STR0007,STR0007,"mv_ch01","D",08,0,1,"G","","","","","mv_par01","","","","01/11/10","","","","","","","","","","","","",{STR0033,STR0043},{STR0033,STR0043},{STR0033,STR0043}) //"Data De:"
	PutSx1(cPerg,"02",STR0008,STR0008,STR0008,"mv_ch02","D",08,0,1,"G","","","","","mv_par02","","","","31/12/10","","","","","","","","","","","","",{STR0034,STR0043},{STR0034,STR0043},{STR0034,STR0043}) //"Data Até:"
	PutSX1(cPerg,"03",STR0009,STR0009,STR0009,"mv_ch03","C",05,0,0,"G","","AGR","","","mv_par03","","","","","","","","","","","","","","","","",{STR0035,STR0043},{STR0035,STR0043},{STR0035,STR0043}) // "Categoria de Pedido de Venda De:"
	PutSX1(cPerg,"04",STR0010,STR0010,STR0010,"mv_ch04","C",05,0,0,"G","NaoVazio(mv_par04)","AGR","","","mv_par04","","","","","","","","","","","","","","","","",{STR0036,STR0043},{STR0036,STR0043},{STR0036,STR0043}) //"Categoria de Pedido de Venda Ate:"
	PutSX1(cPerg,"05",STR0011,STR0011,STR0011,"mv_ch05","C",06,0,0,"G","","SC5","","","mv_par05","","","","","","","","","","","","","","","","",{STR0037,STR0043},{STR0037,STR0043},{STR0037,STR0043}) // "Pedido De:"
	PutSX1(cPerg,"06",STR0012,STR0012,STR0012,"mv_ch06","C",06,0,0,"G","NaoVazio(mv_par06)","SC5","","","mv_par06","","","","","","","","","","","","","","","","",{STR0038,STR0043},{STR0038,STR0043},{STR0038,STR0043}) //"Pedido Ate:"
	PutSX1(cPerg,"07",STR0013,STR0013,STR0013,"mv_ch07","C",06,0,0,"G","","SA1","","","mv_par07","","","","","","","","","","","","","","","","",{STR0039,STR0043},{STR0039,STR0043},{STR0039,STR0043}) //"Cliente De:"
	PutSX1(cPerg,"08",STR0014,STR0014,STR0014,"mv_ch08","C",03,0,0,"G","",""   ,"","","mv_par08","","","","","","","","","","","","","","","","",{STR0040,STR0043},{STR0040,STR0043},{STR0040,STR0043}) //"Loja De:"
	PutSX1(cPerg,"09",STR0015,STR0015,STR0015,"mv_ch09","C",06,0,0,"G","NaoVazio(mv_par09)","SA1","","","mv_par09","","","","","","","","","","","","","","","","",{STR0041,STR0043},{STR0041,STR0043},{STR0041,STR0043}) //"Cliente Ate:"
	PutSX1(cPerg,"10",STR0016,STR0016,STR0016,"mv_cha","C", 03,0,0,"G","NaoVazio(mv_par10)",""   ,"","","mv_par10","","","","","","","","","","","","","","","","",{STR0042,STR0043},{STR0042,STR0043},{STR0042,STR0043}) //"Loja Ate:"
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor  ³Vendas CRM         º Data ³  10/01/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Selecao dos itens a serem impressos                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TMKRXX                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport, cPerg, cAlias)

#IFDEF TOP

	Local cSQL := ""

	MakeSqlExp(cPerg)

	If !Empty(MV_PAR01)//Data De:
		cSQL += "AND C5_EMISSAO >= '" + DToS(MV_PAR01) + "' "
	EndIf

	If !Empty(MV_PAR02)//Data Até:
		cSQL += "AND C5_EMISSAO <= '" + DToS(MV_PAR02) + "' "
	EndIf
	
	If !Empty(MV_PAR03) //Cat PV De
		cSQL += "AND C5_CATPV >= '" + MV_PAR03 + "' "
	EndIf

	If !Empty(MV_PAR04)//Cat PV Ate
		cSQL += "AND C5_CATPV <= '" + MV_PAR04 + "' "
	EndIf
	
	If !Empty(MV_PAR05) //Pedido De
		cSQL += "AND C5_NUM >= '" + MV_PAR05 + "' "
	EndIf

	If !Empty(MV_PAR06)//Pedido Ate
		cSQL += "AND C5_NUM <= '" + MV_PAR06 + "' "
	EndIf

	If !Empty(MV_PAR07)//Cliente De
		cSQL += "AND C5_CLIENTE >= '" + MV_PAR07 + "' "
	EndIf

	If !Empty(MV_PAR09)//Cliente Até
		cSQL += "AND C5_CLIENTE <= '" + MV_PAR09 + "' "
	EndIf
	
	If !Empty(MV_PAR08) //Loja De
		cSQL += "AND C5_LOJACLI >= '" + MV_PAR08 + "' "
	EndIf

	If !Empty(MV_PAR10)//Loja Ate
		cSQL += "AND C5_LOJACLI <= '" + MV_PAR10 + "' "
	EndIf

	cSQL := "%"+cSQL+"%"
	
    //If MV_PAR10 == 1 // 1 = Analitico
		BEGIN REPORT QUERY oReport:Section(1)
			BeginSql Alias cAlias
				SELECT C5_NUM, C5_EMISSAO, C5_CATPV, C5_CLIENTE, C5_MOEDA, 
				SUM(SC6.C6_QTDVEN) AS nQTDPROD, 
				SUM(SC6.C6_QTDVEN * SC6.C6_PRCVEN) AS nPRCTOT,
				SUM(SB1.B1_PESO * SC6.C6_QTDVEN) AS nPESO,
				SA1.A1_COD, SA1.A1_LOJA, SA1.A1_RISCO
				FROM %Table:SC5% SC5
				INNER JOIN %Table:SC6% SC6 ON SC5.C5_NUM = SC6.C6_NUM
				INNER JOIN %Table:SB1% SB1 ON SB1.B1_COD = SC6.C6_PRODUTO
				INNER JOIN %Table:SA1% SA1 ON SA1.A1_COD = SC5.C5_CLIENTE AND SA1.A1_LOJA = SC5.C5_LOJACLI
				WHERE SC5.C5_FILIAL=%xfilial:SC5% AND SC6.C6_FILIAL=%xfilial:SC6% AND SB1.B1_FILIAL=%xfilial:SB1% AND
				SA1.A1_FILIAL=%xfilial:SA1% AND SC5.%NotDel% AND SC6.%NotDel% AND SB1.%NotDel% AND SA1.%NotDel% %Exp:cSQL%
				GROUP BY SA1.A1_COD,SA1.A1_LOJA,SA1.A1_RISCO,
						 SC5.C5_CLIENTE, SC5.C5_LOJACLI, SC5.C5_EMISSAO, SC5.C5_NUM, SC5.C5_MOEDA, SC5.C5_DOCGER, SC5.C5_CATPV
				ORDER BY C5_EMISSAO
			EndSql
		END REPORT QUERY oReport:Section(1)
		oReport:Section(1):Print()
		//conout(GetLastQuery()[2])
#ELSE

	MakeAdvplExpr(cPerg)
	dbSelectArea("AGL")
	alert(STR0018)
#ENDIF

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MostraStatus  ºAutor  ³Vendas CRM      º Data ³  10/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o Status dos pedidos de vendas selecionados         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAFAT                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA898MostraStatus(cNumPed, cA1_RISCO)
Local cStatus := ""
cVar2 := ""

    If SC9->(DbSeek(xFilial("SC9")+cNumPed)) 
    	If SC9->C9_BLCRED == "09"  
			cEstatus		:= STR0032//"Rejeitado"
			If cA1_RISCO == "E"
				cVar2 := STR0018//"MANUAL"
			Else
				cVar2 := STR0019//"Supera Limite de Credito"
			EndIf
	    ElseIf (!Empty(SC9->C9_BLCRED) .AND. SC9->C9_BLCRED <> "10") .AND. cA1_RISCO <> "E"
			cEstatus		:= STR0020//"Análise" ou "Analisis"
			cVar2 := STR0019//"Supera Limite de Credito"
		ElseIf (!Empty(SC9->C9_BLCRED) .AND. SC9->C9_BLCRED <> "10") .AND. cA1_RISCO == "E"
			cEstatus		:= STR0018//"Manual"
			cVar2 := STR0021//"Bloqueio para analise"
		ElseIf SC9->C9_BLCRED == "10"
			IF !Empty(SC9->C9_NFISCAL)
				cStatus		:= STR0022//"Facturado"
			ELSEIF !Empty(SC9->C9_REMITO)
				cEstatus		:= STR0023//"Facturacion"
			ENDIF
			If cA1_RISCO == "A" 
				cVar2 := STR0024 //"Sempre autoriza"
			ElseIf cA1_RISCO == "E"
				cVar2 := STR0018//"Manual"
			Else
				cVar2 := STR0025//"Risco não definido"
			EndIf
        //Control de status "Despacho"
		ElseIf Empty(SC9->C9_BLCRED) .and. Empty(SC9->C9_BLEST) 
			IF Empty(SC9->C9_REMITO) .and. Empty(SC9->C9_NFISCAL)
		        cStatus		:= STR0017//"Aprovado" ou "Despacho"
			ELSEIF !Empty(SC9->C9_NFISCAL) 
				cStatus		:= STR0023//"Facturacion"
			ELSEIF !Empty(SC9->C9_REMITO) 
				cStatus := STR0026//"Remitido"
			EndIf
            If cA1_RISCO == "A"
                	cVar2 := STR0024//"Sempre Autoriza"
			ElseIf cA1_RISCO == "E"
				cVar2 := STR0018//"Manual"
			Else            
				cVar2 := STR0025//"Risco não definido"
			Endif
		
		ElseIf Empty(SC9->C9_BLCRED) .and. !Empty(SC9->C9_BLEST) 
		  cStatus		:= STR0027//"Bloqueado por Estoque"
 		  If cA1_RISCO == "A"
 		  	cVar2 := STR0024//"Sempre autoriza"
		  ElseIf SA1->A1_RISCO == "E"
		  	cVar2 := STR0018//"Manual"
		  Else
			cVar2 := STR0025//"Risco não definido"
		  EndIf
		EndIf    
	Else //no existe en SC9
		If Empty(alltrim(Posicione("SC5",1,xFilial("SC5")+cNumPed,"C5_NOTA")))
		    cStatus	:= STR0028//"Em Carteira"
		    cVar2 :=  STR0029//"Pedido en cartera"
		Else
		    cStatus	:= STR0030//"Residuo"
		    cVar2 := STR0031//"Pedido 100% Elim por Residuo"
		Endif
	EndIf

Return cStatus
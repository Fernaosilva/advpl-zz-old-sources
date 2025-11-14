#INCLUDE "PCOA330.ch"
#INCLUDE "protheus.ch"

//Tradu็ใo PTG 20080721

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Pcoa330  บAutor  ณ Gustavo / Bruno    บ Data ณ  20/10/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Contabilizar os lancamentos do CT3, gerando tabela de      บฑฑ
ฑฑบ          ณ lancamentos realizados (AKD).                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Planejamento e Controle Orcamentario                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Pcoa330()
Local lEnd 			:= .F.
Local aMV_Par   	:= {}
Local nOpca			:= 0
Local aSays			:= {}
Local aButtons		:= {}
Local cFunction		:= "PCOA330"
Local cPerg			:= "PCO330"
Local cTitle		:= STR0001	//"Geracao de saldos orcamentarios a partir da contabilidade"
Local cDescription	:= STR0002 + CRLF +;		//"  Este programa tem como objetivo gerar as movimentacoes no PCO em base aos  "
					   STR0003 + CRLF + CRLF+;	//"  registros contabeis diarios por conta e por conta mais centro de custo. "
					   STR0014 + CRLF +;		//"  Tambem podera ser gerado movimentos por conta + item contabil ou por "
					   STR0015 + CRLF + CRLF+;	//"  conta + classe de valor."
					   STR0004 + CRLF +;		//"  Utilizado no caso de querer refletir os saldos contabeis de uma conta ou de "
					   STR0005					//"  um grupo de contas no modulo de planejamento orcamentario."
					   
Local bProcess		:= { |oSelf| A330PreProc(oSelf) }

Private cCadastro := STR0001 //"Geracao de saldos orcamentarios a partir da contabilidade"

AjustaSX1()

Pergunte(cPerg,.F. )

If IsBlind()

	If FindFunction('PROCLOGINI')
		ProcLogIni( aButtons )
	Endif

	aMV_Par	:=	{mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,mv_par07,"",mv_par09}
	If FindFunction('PROCLOGATU')
		ProcLogAtu("INICIO")
  	Endif
  	If mv_par09 == 1
		BatchProcess(cCadastro,STR0002+STR0003+STR0004+STR0005,"PCO330",{ || Processa({|| ProcLancCTB(aMV_Par) })})
	ElseIf mv_par09 == 2
		//aqui por saldo por conta/Item Contabil
		BatchProcess(cCadastro,STR0002+STR0003+STR0004+STR0005,"PCO330",{ || Processa({|| ProcCT4Lanc(aMV_Par) })})
	ElseIf mv_par09 == 3
		//aqui por saldo por conta/classe de valor
		BatchProcess(cCadastro,STR0002+STR0003+STR0004+STR0005,"PCO330",{ || Processa({|| ProcCTILanc(aMV_Par) })})
	EndIf	
	If FindFunction('PROCLOGATU')
		ProcLogAtu("FIM")
	Endif	

Else

	If AdmGetRpo("R1.1")	// Release 1.1
		tNewProcess():New( cFunction, cTitle, bProcess, cDescription, cPerg )
	Else
		AADD (aSays, STR0002) //"  Este programa tem como objetivo gerar as movimentacoes no PCO em base aos  "
		AADD (aSays, STR0003) //"  registros contabeis diarios por conta e por conta mais centro de custo. "
		AADD (aSays, STR0014) //"  Tambem podera ser gerado movimentos por conta + item contabil ou por "
		AADD (aSays, STR0015)  //"   conta + classe de valor."
		AADD (aSays, "")
		AADD (aSays, STR0004) //"  Utilizado no caso de querer refletir os saldos contabeis de uma conta ou de "
		AADD (aSays, STR0005) //"  um grupo de contas no modulo de planejamento orcamentario."
		If FindFunction('PROCLOGINI')
			ProcLogIni( aButtons )
		Endif
	
		AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
		AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
		AADD(aButtons, { 5,.T.,{|| Pergunte("PCO330",.T. ) } } )
		
		FormBatch( cCadastro, aSays, aButtons)//,, oMainWnd:nClientHeight-260, oMainWnd:nClientWidth-360)
		If nOpca == 1  //ParamBox(  aParametros ,"Reprocessamento de Saldos",aConfig,,,.F.)
			A330PreProc()
		EndIf
	EndIf
    
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณProcLancCTB บAutor  ณ Gustavo / Bruno    บ Data ณ  21/10/05 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Grava os lancamentos realizados na tabela AKD              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Planejamento e Controle Orcamentario                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcLancCTB(aMV_Par,oSelf)
                                                                   
local cDataIni  := DToS(aMv_par[01])
local cDataFim  := DToS(aMv_par[02])
Local cQuery	:=	""
Local cConta	:=	""
Local cEmpTmp	:= 	"" 
Local nTotCC 	:= 0       
Local nLen	   := 0
Local nFils    := 0
Local nDias		:= 0
Local nX		:= 0
Local cFiliais	:=	""
Local cFiltro	:=	""
Local cDbMs	 	:= UPPER(TcGetDb())
Local lNotBlind	:= !IsBlind()
Local lRpo1_1	:= AdmGetRpo("R1.1")	// Release 1.1
Local aFils		:= {}
Local __cFilAnt := cFilAnt

Private nTotCT7	:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Busca todas as filiais do sigamat para utilizar na query ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cEmpTmp  := SM0->M0_CODIGO
aFils := GetPCOFils(cEmpTmp,aMV_PAR[03],aMV_PAR[04])
cFiliais := aFils[1] 
nFils 	:= aFils[2] 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariavel para utilizar no lancamento de saldo de CONTA.                ณ
//ณEsta variavel tem o saldo do CT7 - os saldos de CT7 por CC.            ณ
//ณEstes sao contabilizados primeiro e o CT7 deve ser contabilizado depoisณ
//ณExemplo:                                                               ณ
//ณCT7_CONTA  CT3_CUSTO            VALOR A LANCAR                         ณ
//ณ001        	X1                              5                         ณ
//ณ001			X2                             10                         ณ
//ณ001			X3                             30                         ณ
//ณ001			NULL       			  60-(30+10+5) == nTotCT7             ณ
//ณ002			NULL                	   	100-0 == nTotCT7              ณ
//ณ003			NULL                    	200-0 == nTotCT7              ณ
//ณ004          X1                             10                         ณ
//ณ004			X2                             20                         ณ
//ณ005			X2                             50                         ณ
//ณ005			NULL                      	 80-0 == nTotCT7              ณ
//ณ                                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lNotBlind
	If lRpo1_1
		oSelf:SetRegua1( nFils * (aMv_par[02]-aMv_par[01])+1 )
	Else
		ProcRegua( nFils * (aMv_par[02]-aMv_par[01])+1 )
	EndIf	
EndIf	

cQuery	:= "SELECT CT3.*, CT7.*, CT7.R_E_C_N_O_ AS CT7_RECNO, CT3.R_E_C_N_O_ AS CT3_RECNO, CT1.R_E_C_N_O_ AS CT1_RECNO "                             
cQuery  += " FROM  "+RetSqlName('CT1')+" CT1,  "+RetSqlName('CT7')+" CT7  "
If cDbMs == "INFORMIX"
	cQuery += ", "+ RetSqlName("CT3") + " CT3 "
ElseIf cDbMs $ "DB2/MYSQL/CTREESQL" .Or. "MSSQL" $ cDbMs
	cQuery += " LEFT OUTER JOIN "+ RetSqlName("CT3") + " CT3 ON "
	cQuery  += " CT3_FILIAL = CT7_FILIAL "
	cQuery  += " AND CT3_DATA = CT7_DATA "
	cQuery  += " AND CT3_CONTA = CT7_CONTA"
	cQuery  += " AND CT3_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CT3_TPSALD = '1'"
	cQuery  += " AND CT3.D_E_L_E_T_ <>'*' "
Else
	cQuery += ", "+ RetSqlName("CT3") + " CT3 "
Endif

If "," $ cFiliais  
	cQuery  += " WHERE CT7_FILIAL IN (" + cFiliais + ")"
Else
	cQuery  += " WHERE CT7_FILIAL = '"+xFilial("CT7",cFiliais)+"' " 
EndIf

//CT1 compartilhado
If PCOCompart("CT1")
	cQuery  += " AND CT1_FILIAL = '"+xFilial("CT1")+"' "
//CT7 exclusivo e o CT1 exclusivo 
ElseIf !PCOCompart("CT7")
	cQuery  += " AND CT1_FILIAL = CT7_FILIAL "
//Nao pode existir CT7 compartilhado e CT1 exclusivo	
Endif

cQuery  += " AND CT1_CONTA = CT7_CONTA "
cQuery  += " AND CT7_MOEDA = '"+aMV_Par[07]+"'"
cQuery  += " AND CT7_TPSALD = '1'"
cQuery  += " AND CT7_DATA BETWEEN '"+cDataIni+"' AND '"+cDataFim+"'"
cQuery  += " AND CT7_CONTA BETWEEN '"+aMv_par[05]+"' AND '"+aMv_par[06]+"'"
If !Empty(aMV_Par[08])
	cFiltro := PcoParseFil(aMV_Par[08],"CT1")             
	If !Empty(cFiltro)                                         
		cQuery  += " AND ("+cFiltro+")"                         
	Endif                                                      
Endif
cQuery  += " AND CT7.D_E_L_E_T_ <>'*' " 
cQuery  += " AND CT1.D_E_L_E_T_ <>'*' " 
If cDbMs == "ORACLE"
	cQuery  += " AND CT3_FILIAL(+) = CT7_FILIAL "
	cQuery  += " AND CT3_DATA(+) = CT7_DATA "
	cQuery  += " AND CT3_CONTA(+) = CT7_CONTA"
	cQuery  += " AND CT3_MOEDA(+) = '"+aMV_Par[07]+"'"
	cQuery  += " AND CT3_TPSALD(+) = '1'"
	cQuery  += " AND CT3.D_E_L_E_T_(+) <>'*' "
ElseIf cDbMs == "INFORMIX" .Or. ("DB2/400" $ cDbMs) .or. "CTREESQL" $ cDbMs
	cQuery  += " AND CT3_FILIAL = CT7_FILIAL "
	cQuery  += " AND CT3_DATA = CT7_DATA "
	cQuery  += " AND CT3_CONTA = CT7_CONTA"
	cQuery  += " AND CT3_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CT3_TPSALD = '1'"
	cQuery  += " AND CT3.D_E_L_E_T_ <>'*' "
ElseIf !(cDbMs $ "DB2/MYSQL") .and. !("MSSQL" $ cDbMs)  .And. !("DB2/400" $ cDbMs)
	cQuery  += " AND CT7_FILIAL *= CT3_FILIAL "
	cQuery  += " AND CT7_DATA *= CT3_DATA "
	cQuery  += " AND CT7_CONTA *= CT3_CONTA"
	cQuery  += " AND CT3_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CT3_TPSALD = '1'"
	cQuery  += " AND CT3.D_E_L_E_T_ <>'*' "
Endif

cQuery  += " ORDER BY CT7_FILIAL,CT7.CT7_DATA,CT7.CT7_CONTA"
cQuery 	:= ChangeQuery(cQuery)     

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)

aStruct	:= CT7->(DbStruct())
nLen    := Len(aStruct)
For nX:= 1 To nLen
	If aStruct[nX,2] <> "C"
		TcSetField("TRB",aStruct[nX,1],aStruct[nX,2],aStruct[nX,3],aStruct[nX,4])
    Endif
Next nX

aStruct	:= CT3->(DbStruct())
nLen    := Len(aStruct)
For nX:= 1 To nLen
	If aStruct[nX,2] <> "C"
		TcSetField("TRB",aStruct[nX,1],aStruct[nX,2],aStruct[nX,3],aStruct[nX,4])
    Endif
Next nX       
        
CT3->( dbSetOrder( 1 ) )
CT7->( dbSetOrder( 1 ) )

cConta   	:= TRB->CT7_CONTA
cData		:= Dtos(TRB->CT7_DATA) 
cFilProc	:= TRB->CT7_FILIAL
cFilPrev 	:= TRB->CT7_FILIAL
nTotCC   	:= 0       
nTotCT7  	:= 0                     
dDataAnt 	:= TRB->CT7_DATA-1
lFirst		:=	.T.

If TRB->( ! EoF() )

	Do While TRB->( ! EoF() )
		If lFirst .Or. (Year(TRB->CT7_DATA)<>Year(dDataAnt) .Or.  Month(TRB->CT7_DATA)<>Month(dDataAnt)) ;
				.Or. cFilPrev<>TRB->CT7_FILIAL
			cFilAnt := TRB->CT7_FILIAL
			If !lFirst
				If lNotBlind
					If lRpo1_1
						oSelf:SetRegua2(2)
						oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4))//"Gravando empresa "###" no mes "
						PCOFinLan("000255")
						oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4))//"Gravando empresa "###" no mes "						
					Else
						MsAguarde({|| PCOFinLan("000255")},,STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
					EndIf	
				Else
					PCOFinLan("000255")
				EndIf		
	    	Endif
			PCOIniLan("000255")
			cFilPrev:= 	TRB->CT7_FILIAL
		Endif
		If lNotBlind .And. dDataAnt <> 	TRB->CT7_DATA
			nDias	:= (TRB->CT7_DATA - dDataAnt)
			For nX:= 1 To nDias
				If lRpo1_1
					oSelf:IncRegua1(STR0012+cFilPrev+STR0013+DtoC(TRB->CT7_DATA))
				Else
					IncProc(STR0012+cFilPrev+STR0013+DtoC(TRB->CT7_DATA))                //'Processando empresa '###" na data "
				EndIf	
			Next                                        
		Endif
		dDataAnt 	:= 	TRB->CT7_DATA
		lFirst		:=	.F.
	
		If Empty(cFiltro) .And. !Empty(aMV_Par[08])                                         
			CT1->(MsGoTo(TRB->CT1_RECNO))
			If !TRB->(&(aMV_Par[08]))
				TRB->(dbSkip())
				Loop
			Endif
		Endif
	
		If TRB->CT7_CONTA+dtos(TRB->CT7_DATA)+TRB->CT7_FILIAL <> cConta + cData +cFilProc
			nTotCC  	:= 0       
			cConta	:=	TRB->CT7_CONTA                         
			cData		:=	Dtos(TRB->CT7_DATA) 
			cFilProc	:=	TRB->CT7_FILIAL
		Endif               
	
		CT7->( MsGoto(TRB->CT7_RECNO)) 
		If !Empty( TRB->CT3_CUSTO )            
			CT3->( MsGoto(TRB->CT3_RECNO)) 
			nTotCC    += TRB->CT3_CREDIT-TRB->CT3_DEBITO
			PCODetLan("000255","01","PCOA330")
		ElseIf Empty( TRB->CT3_CUSTO )
			nTotCT7   := (TRB->CT7_CREDIT-TRB->CT7_DEBITO) - nTotCC
			PCODetLan("000255","02","PCOA330")
		EndIf
		TRB->(dbSkip())
	EndDo
	If lNotBlind
		If lRpo1_1             
			oSelf:SetRegua2(2)
			oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4))//"Gravando empresa "###" no mes "
			PCOFinLan("000255")
			oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4))//"Gravando empresa "###" no mes "
		Else	
			MsAguarde({|| PCOFinLan("000255")},,STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
		EndIf	
	Else
		PCOFinLan("000255")
	EndIf	
	
EndIf	

DbSelectArea('TRB')
DbCloseArea()
DbSelectArea('SX1')
cFilAnt := __cFilAnt 
Return


Static Function AjustaSX1()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}

Aadd( aHelpPor, "Selecione o tipo de saldo contabil para"  )
Aadd( aHelpPor, "processamento.                         "  )

Aadd( aHelpSpa, "Seleccione el tipo del saldo contable  " )
Aadd( aHelpSpa, "para procesamiento.                    " )

Aadd( aHelpEng, "Select the type of balance accounting  " )
Aadd( aHelpEng, "for processing.                        " )

PutSx1( PadR("PCO330",Len(SX1->X1_GRUPO)), "09","Tipo Saldo Contabil (Conta por)?","Tipo Saldo Contabil (Conta por)?","Tipo Saldo Contabil(Conta por)?","mv_ch9","N",1,0,1,"C","","","","",;
	"mv_par09","Centro Custo","Centro Custo","Centro Custo","","Item Contabil","Item Contabil","Item Contabil","Classe Valor","Classe Valor","Classe Valor","","","","","","",aHelpPor,aHelpSpa,aHelpEng)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณProcCTILanc บAutor  ณ Gustavo/Bruno/Pauloบ Data ณ  18/04/07 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Grava os lancamentos realizados na tabela AKD              บฑฑ
ฑฑบ          ณ baseado na tabela de saldos contabeis p/ classe valor (CTI)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Planejamento e Controle Orcamentario                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcCTILanc(aMV_Par,oSelf)

local cDataIni  := DToS(aMv_par[01])
local cDataFim  := DToS(aMv_par[02])
Local cQuery	:=	""
Local cConta	:=	""
Local cEmpTmp	:= 	"" 
Local nTotClVl 	:= 0       
Local nLen	    := 0
Local nFils    	:= 0
Local nDias		:= 0
Local nX		:= 0
Local cFiliais	:=	""
Local cFiltro	:=	""
Local cDbMs	 	:= UPPER(TcGetDb())
Local lNotBlind	:= !IsBlind()
Local lRpo1_1	:= AdmGetRpo("R1.1")	// Release 1.1
Local aFils		:= {}
Local __cFilAnt := cFilAnt

Private nTotCT7  := 0


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Busca todas as filiais do sigamat para utilizar na query ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cEmpTmp  := SM0->M0_CODIGO
aFils := GetPCOFils(cEmpTmp,aMV_PAR[03],aMV_PAR[04])
cFiliais := aFils[1] 
nFils 	:= aFils[2] 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariavel para utilizar no lancamento de saldo de CONTA.                ณ
//ณEsta variavel tem o saldo do CT7 - os saldos de CTI por Cl. Valor      ณ
//ณEstes sao contabilizados primeiro e o CT7 deve ser contabilizado depoisณ
//ณExemplo:                                                               ณ
//ณCT7_CONTA  CTI_CLVL                 VALOR A LANCAR                     ณ
//ณ001        	X1                              5                         ณ
//ณ001			X2                             10                         ณ
//ณ001			X3                             30                         ณ
//ณ001			NULL       			  60-(30+10+5) == nTotCT7             ณ
//ณ002			NULL                	   	100-0 == nTotCT7              ณ
//ณ003			NULL                    	200-0 == nTotCT7              ณ
//ณ004          X1                             10                         ณ
//ณ004			X2                             20                         ณ
//ณ005			X2                             50                         ณ
//ณ005			NULL                      	 80-0 == nTotCT7              ณ
//ณ                                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lNotBlind
	If lRpo1_1
		oSelf:SetRegua1( nFils * (aMv_par[02]-aMv_par[01])+1 )
	Else
		ProcRegua( nFils * (aMv_par[02]-aMv_par[01])+1 )
	EndIf	
EndIf	

cQuery	:= "SELECT CTI.*, CT7.*, CT7.R_E_C_N_O_ AS CT7_RECNO, CTI.R_E_C_N_O_ AS CTI_RECNO, CT1.R_E_C_N_O_ AS CT1_RECNO "                             
cQuery  += " FROM  "+RetSqlName('CT1')+" CT1,  "+RetSqlName('CT7')+" CT7  "
If cDbMs == "INFORMIX"
	cQuery += ", "+ RetSqlName("CTI") + " CTI "
ElseIf cDbMs $ "DB2/MYSQL/CTREESQL" .Or. "MSSQL" $ cDbMs
	cQuery += " LEFT OUTER JOIN "+ RetSqlName("CTI") + " CTI ON "
	cQuery  += " CTI_FILIAL = CT7_FILIAL "
	cQuery  += " AND CTI_DATA = CT7_DATA "
	cQuery  += " AND CTI_CONTA = CT7_CONTA"
	cQuery  += " AND CTI_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CTI_TPSALD = '1'"
	cQuery  += " AND CTI.D_E_L_E_T_ <>'*' "
Else
	cQuery += ", "+ RetSqlName("CTI") + " CTI "
Endif
If "," $ cFiliais 
	cQuery  += " WHERE CT7_FILIAL IN (" + cFiliais + ")"
Else
   cQuery  += " WHERE CT7_FILIAL = '" + cFiliais +"'"
EndIf
//CT1 compartilhado
If PCOCompart('CT1')
	cQuery  += " AND CT1_FILIAL = '"+xFilial("CT1")+"' "
//CT7 exclusivo e o CT1 exclusivo 
ElseIf !PCOCompart('CT7')
	cQuery  += " AND CT1_FILIAL = CT7_FILIAL "
//Nao pode existir CT7 compartilhado e CT1 exclusivo	
Endif
cQuery  += " AND CT1_CONTA = CT7_CONTA "
cQuery  += " AND CT7_MOEDA = '"+aMV_Par[07]+"'"
cQuery  += " AND CT7_TPSALD = '1'"
cQuery  += " AND CT7_DATA BETWEEN '"+cDataIni+"' AND '"+cDataFim+"'"
cQuery  += " AND CT7_CONTA BETWEEN '"+aMv_par[05]+"' AND '"+aMv_par[06]+"'"
If !Empty(aMV_Par[08])
	cFiltro := PcoParseFil(aMV_Par[08],"CT1")             
	If !Empty(cFiltro)                                         
		cQuery  += " AND ("+cFiltro+")"                         
	Endif                                                      
Endif
cQuery  += " AND CT7.D_E_L_E_T_ <>'*' " 
cQuery  += " AND CT1.D_E_L_E_T_ <>'*' " 
If cDbMs == "ORACLE"
	cQuery  += " AND CTI_FILIAL(+) = CT7_FILIAL "
	cQuery  += " AND CTI_DATA(+) = CT7_DATA "
	cQuery  += " AND CTI_CONTA(+) = CT7_CONTA"
	cQuery  += " AND CTI_MOEDA(+) = '"+aMV_Par[07]+"'"
	cQuery  += " AND CTI_TPSALD(+) = '1'"
	cQuery  += " AND CTI.D_E_L_E_T_(+) <>'*' "
ElseIf cDbMs == "INFORMIX" .Or. ("DB2/400" $ cDbMs) .or. "CTREESQL" $ cDbMs
	cQuery  += " AND CTI_FILIAL = CT7_FILIAL "
	cQuery  += " AND CTI_DATA = CT7_DATA "
	cQuery  += " AND CTI_CONTA = CT7_CONTA"
	cQuery  += " AND CTI_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CTI_TPSALD = '1'"
	cQuery  += " AND CTI.D_E_L_E_T_ <>'*' "
ElseIf !(cDbMs $ "DB2/MYSQL") .and. !("MSSQL" $ cDbMs) .And. !("DB2/400" $ cDbMs)
	cQuery  += " AND CT7_FILIAL *= CTI_FILIAL "
	cQuery  += " AND CT7_DATA *= CTI_DATA "
	cQuery  += " AND CT7_CONTA *= CTI_CONTA"
	cQuery  += " AND CTI_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CTI_TPSALD = '1'"
	cQuery  += " AND CTI.D_E_L_E_T_ <>'*' "
Endif

cQuery  += " ORDER BY CT7_FILIAL,CT7.CT7_DATA,CT7.CT7_CONTA"
cQuery 	:= ChangeQuery(cQuery)     

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)

aStruct	:= CT7->(DbStruct())
nLen    := Len(aStruct)
For nX:= 1 To nLen
	If aStruct[nX,2] <> "C"
		TcSetField("TRB",aStruct[nX,1],aStruct[nX,2],aStruct[nX,3],aStruct[nX,4])
    Endif
Next nX

aStruct	:= CTI->(DbStruct())
nLen    := Len(aStruct)
For nX:= 1 To nLen
	If aStruct[nX,2] <> "C"
		TcSetField("TRB",aStruct[nX,1],aStruct[nX,2],aStruct[nX,3],aStruct[nX,4])
    Endif
Next nX       
        
CTI->( dbSetOrder( 1 ) )
CT7->( dbSetOrder( 1 ) )

cConta   	:= TRB->CT7_CONTA
cData		:= Dtos(TRB->CT7_DATA) 
cFilProc	:= TRB->CT7_FILIAL
cFilPrev 	:= TRB->CT7_FILIAL
nTotClVl   	:= 0       
nTotCT7  	:= 0                     
dDataAnt 	:= TRB->CT7_DATA-1
lFirst		:=	.T.

If TRB->( ! EoF() )

	Do While TRB->( ! EoF() )
		If lFirst .Or. (Year(TRB->CT7_DATA)<>Year(dDataAnt) .Or.  Month(TRB->CT7_DATA)<>Month(dDataAnt)) ;
				.Or. cFilPrev<>TRB->CT7_FILIAL
			cFilAnt := TRB->CT7_FILIAL
			If !lFirst
				If lNotBlind
					If lRpo1_1
						oSelf:SetRegua2(2)
						oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
						PCOFinLan("000255")
						oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
					Else
						MsAguarde({|| PCOFinLan("000255")},,STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
					EndIf	
				Else
					PCOFinLan("000255")
				EndIf		
	    	Endif
			PCOIniLan("000255")
			cFilPrev:= 	TRB->CT7_FILIAL
		Endif
		If lNotBlind .And. dDataAnt <> 	TRB->CT7_DATA
			nDias	:= (TRB->CT7_DATA - dDataAnt)
			For nX:= 1 To nDias                 
				If lRpo1_1
    				oSelf:IncRegua1(STR0012+cFilPrev+STR0013+DtoC(TRB->CT7_DATA))	//'Processando empresa '###" na data "
				Else
					IncProc(STR0012+cFilPrev+STR0013+DtoC(TRB->CT7_DATA))			//'Processando empresa '###" na data "
				EndIf	
			Next                                        
		Endif
		dDataAnt 	:= 	TRB->CT7_DATA
		lFirst		:=	.F.
	
		If Empty(cFiltro) .And. !Empty(aMV_Par[08])                                         
			CT1->(MsGoTo(TRB->CT1_RECNO))
			If !TRB->(&(aMV_Par[08]))
				TRB->(dbSkip())
				Loop
			Endif
		Endif
	
		If TRB->CT7_CONTA+dtos(TRB->CT7_DATA)+TRB->CT7_FILIAL <> cConta + cData +cFilProc
			nTotClVl  	:= 0       
			cConta		:=	TRB->CT7_CONTA                         
			cData		:=	Dtos(TRB->CT7_DATA) 
			cFilProc	:=	TRB->CT7_FILIAL
		Endif               
	
		CT7->( MsGoto(TRB->CT7_RECNO)) 
		If !Empty( TRB->CTI_CLVL )            
			CTI->( MsGoto(TRB->CTI_RECNO)) 
			nTotClVl    += TRB->CTI_CREDIT-TRB->CTI_DEBITO
			PCODetLan("000255","04","PCOA330")
		ElseIf Empty( TRB->CTI_CLVL )
			nTotCT7   := (TRB->CT7_CREDIT-TRB->CT7_DEBITO) - nTotClVl
			PCODetLan("000255","02","PCOA330")
		EndIf
		TRB->(dbSkip())
	EndDo
	If lNotBlind
		If lRpo1_1
			oSelf:SetRegua2(2)
			oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4))	//"Gravando empresa "###" no mes "
			PCOFinLan("000255")
			oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4))	//"Gravando empresa "###" no mes "
		Else
			MsAguarde({|| PCOFinLan("000255")},,STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
		EndIf	
	Else
		PCOFinLan("000255")
	EndIf	
	
EndIf	

DbSelectArea('TRB')
DbCloseArea()
DbSelectArea('SX1')
cFilAnt := __cFilAnt 
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณProcCT4Lanc บAutor  ณ Gustavo/Bruno/Pauloบ Data ณ  18/04/07 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Grava os lancamentos realizados na tabela AKD              บฑฑ
ฑฑบ          ณ baseado na tabela de saldos contabeis p/ classe valor (CT4)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Planejamento e Controle Orcamentario                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcCT4Lanc(aMV_Par,oSelf)
                                                                   
local cDataIni  := DToS(aMv_par[01])
local cDataFim  := DToS(aMv_par[02])
Local cQuery	:=	""
Local cConta	:=	""
Local cEmpTmp	:= 	"" 
Local nTotITEM 	:= 0       
Local nLen	    := 0
Local nFils    	:= 0
Local nDias		:= 0
Local nX		:= 0
Local cFiliais	:=	""
Local cFiltro	:=	""
Local cDbMs	 	:= UPPER(TcGetDb())
Local lNotBlind	:= !IsBlind()
Local lRpo1_1	:= AdmGetRpo("R1.1")	// Release 1.1
Local aFils		:= {}
Local __cFilAnt := cFilAnt

Private nTotCT7  := 0


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Busca todas as filiais do sigamat para utilizar na query ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cEmpTmp  := SM0->M0_CODIGO
aFils := GetPCOFils(cEmpTmp,aMV_PAR[03],aMV_PAR[04])
cFiliais := aFils[1] 
nFils 	:= aFils[2] 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariavel para utilizar no lancamento de saldo de CONTA.                ณ
//ณEsta variavel tem o saldo do CT7 - os saldos de CT4 por It.Contabil    ณ
//ณEstes sao contabilizados primeiro e o CT7 deve ser contabilizado depoisณ
//ณExemplo:                                                               ณ
//ณCT7_CONTA  CT4_ITEM                 VALOR A LANCAR                     ณ
//ณ001        	X1                              5                         ณ
//ณ001			X2                             10                         ณ
//ณ001			X3                             30                         ณ
//ณ001			NULL       			  60-(30+10+5) == nTotCT7             ณ
//ณ002			NULL                	   	100-0 == nTotCT7              ณ
//ณ003			NULL                    	200-0 == nTotCT7              ณ
//ณ004          X1                             10                         ณ
//ณ004			X2                             20                         ณ
//ณ005			X2                             50                         ณ
//ณ005			NULL                      	 80-0 == nTotCT7              ณ
//ณ                                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lNotBlind
	If lRpo1_1
		oSelf:SetRegua1( nFils * (aMv_par[02]-aMv_par[01])+1 )
	Else
		ProcRegua( nFils * (aMv_par[02]-aMv_par[01])+1 )
	EndIf	
EndIf	

cQuery	:= "SELECT CT4.*, CT7.*, CT7.R_E_C_N_O_ AS CT7_RECNO, CT4.R_E_C_N_O_ AS CT4_RECNO, CT1.R_E_C_N_O_ AS CT1_RECNO "                             
cQuery  += " FROM  "+RetSqlName('CT1')+" CT1,  "+RetSqlName('CT7')+" CT7  "
If cDbMs == "INFORMIX"
	cQuery += ", "+ RetSqlName("CT4") + " CT4 "
ElseIf cDbMs $ "DB2/MYSQL/CTREESQL" .Or. "MSSQL" $ cDbMs
	cQuery += " LEFT OUTER JOIN "+ RetSqlName("CT4") + " CT4 ON "
	cQuery  += " CT4_FILIAL = CT7_FILIAL "
	cQuery  += " AND CT4_DATA = CT7_DATA "
	cQuery  += " AND CT4_CONTA = CT7_CONTA"
	cQuery  += " AND CT4_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CT4_TPSALD = '1'"
	cQuery  += " AND CT4.D_E_L_E_T_ <>'*' "
Else
	cQuery += ", "+ RetSqlName("CT4") + " CT4 "
Endif
If "," $ cFiliais
	cQuery  += " WHERE CT7_FILIAL IN (" + cFiliais + ")"
Else
   cQuery  += " WHERE CT7_FILIAL = '" + cFiliais  +"'"
EndIf
//CT1 compartilhado
If PCOCompart('CT1')
	cQuery  += " AND CT1_FILIAL = '"+xFilial("CT1")+"' "
//CT7 exclusivo e o CT1 exclusivo 
ElseIf !PCOCompart('CT7')
	cQuery  += " AND CT1_FILIAL = CT7_FILIAL "
//Nao pode existir CT7 compartilhado e CT1 exclusivo	
Endif
cQuery  += " AND CT1_CONTA = CT7_CONTA "
cQuery  += " AND CT7_MOEDA = '"+aMV_Par[07]+"'"
cQuery  += " AND CT7_TPSALD = '1'"
cQuery  += " AND CT7_DATA BETWEEN '"+cDataIni+"' AND '"+cDataFim+"'"
cQuery  += " AND CT7_CONTA BETWEEN '"+aMv_par[05]+"' AND '"+aMv_par[06]+"'"
If !Empty(aMV_Par[08])
	cFiltro := PcoParseFil(aMV_Par[08],"CT1")             
	If !Empty(cFiltro)                                         
		cQuery  += " AND ("+cFiltro+")"                         
	Endif                                                      
Endif
cQuery  += " AND CT7.D_E_L_E_T_ <>'*' " 
cQuery  += " AND CT1.D_E_L_E_T_ <>'*' " 
If cDbMs == "ORACLE"
	cQuery  += " AND CT4_FILIAL(+) = CT7_FILIAL "                  
	cQuery  += " AND CT4_DATA(+) = CT7_DATA "
	cQuery  += " AND CT4_CONTA(+) = CT7_CONTA"
	cQuery  += " AND CT4_MOEDA(+) = '"+aMV_Par[07]+"'"
	cQuery  += " AND CT4_TPSALD(+) = '1'"
	cQuery  += " AND CT4.D_E_L_E_T_(+) <>'*' "
ElseIf cDbMs == "INFORMIX" .Or. ("DB2/400" $ cDbMs) .or. "CTREESQL" $ cDbMs
	cQuery  += " AND CT4_FILIAL = CT7_FILIAL "
	cQuery  += " AND CT4_DATA = CT7_DATA "
	cQuery  += " AND CT4_CONTA = CT7_CONTA"
	cQuery  += " AND CT4_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CT4_TPSALD = '1'"
	cQuery  += " AND CT4.D_E_L_E_T_ <>'*' "
ElseIf !(cDbMs $ "DB2/MYSQL") .and. !("MSSQL" $ cDbMs) .And. !("DB2/400" $ cDbMs)
	cQuery  += " AND CT7_FILIAL *= CT4_FILIAL "
	cQuery  += " AND CT7_DATA *= CT4_DATA "
	cQuery  += " AND CT7_CONTA *= CT4_CONTA"
	cQuery  += " AND CT4_MOEDA = '"+aMV_Par[07]+"'"
	cQuery  += " AND CT4_TPSALD = '1'"
	cQuery  += " AND CT4.D_E_L_E_T_ <>'*' "
Endif

cQuery  += " ORDER BY CT7_FILIAL,CT7.CT7_DATA,CT7.CT7_CONTA"
cQuery 	:= ChangeQuery(cQuery)     

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)

aStruct	:= CT7->(DbStruct())
nLen    := Len(aStruct)
For nX:= 1 To nLen
	If aStruct[nX,2] <> "C"
		TcSetField("TRB",aStruct[nX,1],aStruct[nX,2],aStruct[nX,3],aStruct[nX,4])
    Endif
Next nX

aStruct	:= CT4->(DbStruct())
nLen    := Len(aStruct)
For nX:= 1 To nLen
	If aStruct[nX,2] <> "C"
		TcSetField("TRB",aStruct[nX,1],aStruct[nX,2],aStruct[nX,3],aStruct[nX,4])
    Endif
Next nX       
        
CT4->( dbSetOrder( 1 ) )
CT7->( dbSetOrder( 1 ) )

cConta   	:= TRB->CT7_CONTA
cData		:= Dtos(TRB->CT7_DATA) 
cFilProc	:= TRB->CT7_FILIAL
cFilPrev 	:= TRB->CT7_FILIAL
nTotITEM   	:= 0       
nTotCT7  	:= 0                     
dDataAnt 	:= TRB->CT7_DATA-1
lFirst		:=	.T.

If TRB->( ! EoF() )

	Do While TRB->( ! EoF() )
		If lFirst .Or. (Year(TRB->CT7_DATA)<>Year(dDataAnt) .Or.  Month(TRB->CT7_DATA)<>Month(dDataAnt)) ;
				.Or. cFilPrev<>TRB->CT7_FILIAL
			cFilAnt := TRB->CT7_FILIAL
			If !lFirst
				If lNotBlind
					If lRpo1_1
						oSelf:SetRegua2(2)
						oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
						PCOFinLan("000255")
						oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
					Else
						MsAguarde({|| PCOFinLan("000255")},,STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
					EndIf
				Else
					PCOFinLan("000255")
				EndIf		
	    	Endif
			PCOIniLan("000255")
			cFilPrev:= 	TRB->CT7_FILIAL
		Endif
		If lNotBlind .And. dDataAnt <> 	TRB->CT7_DATA
			nDias	:= (TRB->CT7_DATA - dDataAnt)
			For nX:= 1 To nDias
				If lRpo1_1
    				oSelf:IncRegua1(STR0012+cFilPrev+STR0013+DtoC(TRB->CT7_DATA))	//'Processando empresa '###" na data "
				Else
					IncProc(STR0012+cFilPrev+STR0013+DtoC(TRB->CT7_DATA))           //'Processando empresa '###" na data "
				EndIf	
			Next                                        
		Endif
		dDataAnt 	:= 	TRB->CT7_DATA
		lFirst		:=	.F.
	
		If Empty(cFiltro) .And. !Empty(aMV_Par[08])                                         
			CT1->(MsGoTo(TRB->CT1_RECNO))
			If !TRB->(&(aMV_Par[08]))
				TRB->(dbSkip())
				Loop
			Endif
		Endif
	
		If TRB->CT7_CONTA+dtos(TRB->CT7_DATA)+TRB->CT7_FILIAL <> cConta + cData +cFilProc
			nTotITEM  	:= 0       
			cConta		:=	TRB->CT7_CONTA                         
			cData		:=	Dtos(TRB->CT7_DATA) 
			cFilProc	:=	TRB->CT7_FILIAL
		Endif               
	
		CT7->( MsGoto(TRB->CT7_RECNO)) 
		If !Empty( TRB->CT4_ITEM )            
			CT4->( MsGoto(TRB->CT4_RECNO)) 
			nTotITEM    += TRB->CT4_CREDIT-TRB->CT4_DEBITO
			PCODetLan("000255","03","PCOA330")
		ElseIf Empty( TRB->CT4_ITEM )
			nTotCT7   := (TRB->CT7_CREDIT-TRB->CT7_DEBITO) - nTotITEM
			PCODetLan("000255","02","PCOA330")
		EndIf
		TRB->(dbSkip())
	EndDo
	If lNotBlind                                             
		If lRpo1_1
			oSelf:SetRegua2(2)
			oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
			PCOFinLan("000255")
			oSelf:IncRegua2(STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
		Else
			MsAguarde({|| PCOFinLan("000255")},,STR0010+cFilPrev+STR0011+StrZero(Month(dDataAnt),2)+"/"+Str(Year(dDataAnt),4)) //"Gravando empresa "###" no mes "
		EndIf	
	Else
		PCOFinLan("000255")
	EndIf	
	
EndIf	

DbSelectArea('TRB')
DbCloseArea()
DbSelectArea('SX1')
cFilAnt := __cFilAnt 
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PCOA330  บ Autor ณ Gustavo Henrique   บ Data ณ  13/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Executa validacoes, filtro do usuario e as rotinas de      บฑฑ
ฑฑบ          ณ processamento dos lancamentos, quando nao for chamado via  บฑฑ
ฑฑบ          ณ Job.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPO1 - Objeto TNewProcess()                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PCO                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A330PreProc( oSelf )

Local aRet		:= {""}
Local lRet		:= .T.
Local lRpo1_1	:= AdmGetRpo("R1.1")	// Release 1.1

aMV_Par	:= {mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,mv_par07,"",mv_par09}

If mv_par08 == 1
	lRet := ParamBox({{7,STR0006,"CT1","",".T."}},STR0007,aRet ) //"Filtro contas contabeis"###"Parametros"
Endif 

If lRet	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza o log de processamento   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRpo1_1
		oSelf:SaveLog(STR0016)	//"Processamento iniciado."
	Else
		If FindFunction('PROCLOGATU')
			ProcLogAtu("INICIO")
		EndIf	
 	Endif	
	aMV_PAR[08] := aRet[1]
	If mv_par09 == 1
		If lRpo1_1                    
			ProcLancCTB(aMV_Par, oSelf)		
		Else	
			Processa( {|| ProcLancCTB(aMV_Par)},STR0008,STR0009)  //"Contabiliza็ใo"###"Aguarde, atualizando movimenta็๕es..."
		EndIf	
	ElseIf mv_par09 == 2
		//por saldo por conta/item contabil
		If lRpo1_1                    
			ProcCT4Lanc(aMV_Par, oSelf)
		Else	
			Processa( {|| ProcCT4Lanc(aMV_Par)},STR0008,STR0009)  //"Contabiliza็ใo"###"Aguarde, atualizando movimenta็๕es..."
		EndIf	
	ElseIf mv_par09 == 3
		//por saldo por conta/classe de valor
		If lRpo1_1                    
			ProcCTILanc(aMV_Par, oSelf)
		Else	
			Processa( {|| ProcCTILanc(aMV_Par)},STR0008,STR0009)  //"Contabiliza็ใo"###"Aguarde, atualizando movimenta็๕es..."
		EndIf	
	EndIf			
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza o log de processamento   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRpo1_1         
		oSelf:SaveLog(STR0017)	//"Processamento finalizado."
	Else
		If FindFunction('PROCLOGATU')
			ProcLogAtu("FIM")
		Endif	
	EndIf	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPCOCompartบAutor  ณAlvaro Camillo Neto บ Data ณ  19/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se a tabela ้ compartilhada                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PCOCompart(cAlias)
Local lCompartilhada := .F.

If FindFunction("FwModeAccess")
	If FwModeAccess(cAlias,3) == "C"
		lCompartilhada := .T.
	EndIf 
Else
	If Empty(xFilial(cAlias))
		lCompartilhada := .T.		
	EndIf
EndIf
 
Return lCompartilhada

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetPCOFils บAutor  ณAlvaro Camillo Neto บ Data ณ  19/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca todas as filiais do sigamat para utilizar na query    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PCOA330                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetPCOFils(cEmpTmp,cFilDe,cFilAte)
Local aRet := {"",0}
Local aSM0			:= AdmAbreSM0()
Local nContFil		:= 0
Local cFiliais    := ""
Local nFils			:= 0 
                        
// Se nao preencheu range de filiais, considera todas.
If Empty( cFilDe ) .And. Empty( cFilAte )
	cFilAte := Replicate( "Z", Len( aSM0[1,2] ) )
EndIf

For nContFil := 1 to Len(aSM0)
	If aSM0[nContFil][SM0_CODFIL] >= cFilDe .And. aSM0[nContFil][SM0_CODFIL] <= cFilAte .And. aSM0[nContFil][SM0_GRPEMP] == cEmpTmp  
		cFiliais += "'" + aSM0[nContFil][SM0_CODFIL] + "', "
		nFils++	
	EndIf
Next nContFil 

cFiliais := AllTrim(Left(cFiliais,Len(cFiliais)-2))

If !("," $ cFiliais) // Existe apenas uma filial
	cFiliais := STRTRAN  (cFiliais,"'","")
EndIf
 

aRet[1] := cFiliais 
aRet[2] := nFils 

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณAdmAbreSM0ณ Autor ณ Orizio                ณ Data ณ 22/01/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณRetorna um array com as informacoes das filias das empresas ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AdmAbreSM0()
Local aArea			:= SM0->( GetArea() )
Local aAux			:= {}
Local aRetSM0		:= {}
Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

If lFWLoadSM0
	aRetSM0	:= FWLoadSM0()
Else
	DbSelectArea( "SM0" )
	SM0->( DbGoTop() )
	While SM0->( !Eof() )
		aAux := { 	SM0->M0_CODIGO,;
					IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
					"",;
					"",;
					"",;
					SM0->M0_NOME,;
					SM0->M0_FILIAL }

		aAdd( aRetSM0, aClone( aAux ) )
		SM0->( DbSkip() )
	End
EndIf

RestArea( aArea )
Return aRetSM0

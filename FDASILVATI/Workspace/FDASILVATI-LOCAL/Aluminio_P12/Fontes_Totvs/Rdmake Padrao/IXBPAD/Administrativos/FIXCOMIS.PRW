#INCLUDE "TOTVS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³ FIXCOMIS        ºAutor³ Fernando Amorim(Cafu)      º Data ³ 29/11/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ Rotina para acerto de base de comissão e geração de diferença          º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                             
User Function FIXCOMIS()
	Local nOpc			:= 0
	                                                                                                                          	
	Private cPerg := Padr("FIXCOMIS",Len(SX1->X1_GRUPO))
	Private cCadastro	:= "Correção de base de comissão para o Protheus"
	Private aSay 		:= {}
	Private aButton		:= {}     
	Private OMAINWND	        
   
	
	AjustaSX1(cPerg)
		  
	pergunte(cPerg,.F.)
	aAdd( aSay, "Esta rotina irá verificar diferenças na base de comissão gerar diferença")
	aAdd( aSay, "INFORMAÇÕES IMPORTANTES" )
	aAdd( aSay, " Favor executar em base teste antes de executar em produção.")
	aAdd( aSay, " Gerar mês a mês para facilitar conferência.")
	
	AAdd( aButton, { 5, .T., { || pergunte(cPerg,.T.) } } )
	aAdd( aButton, { 1, .T., { || nOpc := 1, FechaBatch() } } )
	aAdd( aButton, { 2, .T., { || FechaBatch() } } )
	
	FormBatch( cCadastro, aSay, aButton )
	
	If nOpc == 1
		Processa({|lEnd| GDifComis()} , "Processando dados...")
	Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GDifComis ³ Autor ³ Fernando Amorim(Cafu) ³ Data ³ 29/11/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³Processa os dados da base buscando diferenças para corrigir ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GDifComis()

Local cQuery	:= " "
Local cAliasSE1 := "TRBSE1" 
Local cAliasFAT := "TRBFAT" 
lOCAL cAliasVAL := "TRBVAL" 
Local cNumSE1   := " "
local cSerSE1	:= " "
Local aVlDif	:= {} 
Local aRecErr	:= {}   
Local nValFat	:= 0
Local nPercFat	:= 0
Local nY		:= 0
Local lAchou := .F.

// Fatura Com baixa
cQuery	:= " Select E1_FILIAL,E1_PREFIXO,E1_NUM,E1_CLIENTE,E1_LOJA,E1_TIPO,E1_PARCELA,"
cQuery	+= " SE1.E1_VALOR , SE1.E1_SALDO,E1_BAIXA, SE1.R_E_C_N_O_ RECSE1 "
cQuery	+= " From  " + RetSqlName( "SE1" ) + " SE1 " 
cQuery	+= " Where SE1.E1_FILIAL   = '"+xFilial("SE1")+"' And SE1.D_E_L_E_T_ = ' ' "  
cQuery	+= " And E1_EMISSAO BETWEEN '" +  DTOS( mv_par01 ) + "' AND '" + DTOS( mv_par02 ) + "'"
cQuery	+= " And  E1_TIPO IN ('FT','LIQ') "   
cQuery	+= " And  E1_SALDO <> E1_VALOR "
cQuery	+= " Order By E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_CLIENTE,E1_LOJA,E1_TIPO "
If Select(cAliasFAT) > 0
	( cAliasFAT )->( dbCloseArea() )
Endif	

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFAT,.T.,.T.)

cNumSE1 := " "
aVlDif	:= {}			
( cAliasFAT )->( DbGotop())
While ( cAliasFAT )->( !Eof())
    
	If (cAliasFAT )->E1_NUM <> cNumSE1
		If !Empty(cNumSE1)
			grvTitDif(aVlDif,cNumSE1,dBaixaSe1,cSerSE1)		
					
		Endif
		dBaixaSe1   := STOD((cAliasFAT )->E1_BAIXA)
		cNumSE1 	:= (cAliasFAT )->E1_NUM 
		cSerSE1		:= (cAliasFAT )->E1_PREFIXO 
		aVlDif		:= {}
	Else
		If !Empty(cNumSE1)
			grvTitDif(aVlDif,cNumSE1,dBaixaSe1,cSerSE1)		
		Endif
		aVlDif	:= {}
	Endif


	cQuery	:= " Select "
	cQuery	+= " SE1.R_E_C_N_O_ RECSE1 "
	cQuery	+= " From  " + RetSqlName( "SE1" ) + " SE1 " 
	cQuery	+= " Where SE1.E1_FILIAL   = '"+xFilial("SE1")+"' And SE1.D_E_L_E_T_ = ' ' "  
	cQuery	+= " And E1_EMISSAO BETWEEN '" +  DTOS( mv_par01 ) + "' AND '" + DTOS( mv_par02 ) + "'"
	cQuery	+= " And ( E1_VEND1 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
	cQuery	+= "  E1_VEND2 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
	cQuery	+= "  E1_VEND3 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
	cQuery	+= "  E1_VEND4 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
	cQuery	+= "  E1_VEND5 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' ) "
	cQuery	+= " And ( E1_BASCOM1 > 0 and E1_BASCOM1 <> E1_VALOR Or "
	cQuery	+= " E1_BASCOM2 > 0 and E1_BASCOM2 <> E1_VALOR Or "
	cQuery	+= " E1_BASCOM3 > 0 and E1_BASCOM3 <> E1_VALOR Or "
	cQuery	+= " E1_BASCOM4 > 0 and E1_BASCOM4 <> E1_VALOR Or "
	cQuery	+= " E1_BASCOM5 > 0 and E1_BASCOM5 <> E1_VALOR ) "
	cQuery	+= " And  E1_TIPO = 'NF' "
	cQuery	+= " And  E1_FATURA = '" + (cAliasFAT )->E1_NUM + "'  "
	cQuery	+= " Order By E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_CLIENTE,E1_LOJA,E1_TIPO "
	
	If Select(cAliasSE1) > 0
		( cAliasSE1 )->( dbCloseArea() )
	Endif	
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE1,.T.,.T.)
	
		
	While ( cAliasSE1 )->( !Eof()) 
		
		SE1->(DbGoto(( cAliasSE1 )->RECSE1))
		
		cQuery	:= " Select "
		cQuery	+= " SUM(E1_VALOR) VALFAT "
		cQuery	+= " From  " + RetSqlName( "SE1" ) + " SE1 " 
		cQuery	+= " Where SE1.E1_FILIAL   = '"+xFilial("SE1")+"' And SE1.D_E_L_E_T_ = ' ' "  
		cQuery	+= " And E1_EMISSAO BETWEEN '" +  DTOS( mv_par01 ) + "' AND '" + DTOS( mv_par02 ) + "'"
		cQuery	+= " And ( E1_VEND1 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
		cQuery	+= "  E1_VEND2 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
		cQuery	+= "  E1_VEND3 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
		cQuery	+= "  E1_VEND4 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
		cQuery	+= "  E1_VEND5 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' ) "
		cQuery	+= " And  E1_TIPO = 'NF' "
		cQuery	+= " And  E1_FATURA = '" + (cAliasFAT )->E1_NUM + "'  "
	
		
		If Select(cAliasVAL) > 0
			( cAliasVAL )->( dbCloseArea() )
		Endif	
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasVAL,.T.,.T.)   
		nValFat	:= 0
		If ( cAliasVAL )->( !Eof()) 
			nValFat	:= ( cAliasVAL )->VALFAT
		EndIf
		nPercFat	:=( (cAliasFAT )->E1_valor /nValFat)	                            
		If 	nPercFat > 1 .Or. nPercFat == 0
			nPercFat	:= 1
		Endif
		IF !Empty(SE1->E1_VEND1) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM1 .AND. SE1->E1_BASCOM1 > 0     
			IF SE1->E1_SALDO <= 0
		   		aadd(aVlDif,{ ((SE1->E1_VALOR - SE1->E1_BASCOM1)*nPercFat),SE1->E1_VEND1,SE1->E1_COMIS1,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,(cAliasFAT )->E1_TIPO, SE1->E1_PEDIDO})
		 	ENDIF  
		   
	 		aadd(aRecErr,{1,( cAliasSE1 )->RECSE1})
			//RecLock("SE1",.F.)
			//SE1->E1_BASCOM1 := SE1->E1_VALOR
			//SE1->(MSUNLOCK())   
		
		EndIf
		IF !Empty(SE1->E1_VEND2) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM2 .AND. SE1->E1_BASCOM2 > 0  
			IF SE1->E1_SALDO <= 0
		   		aadd(aVlDif,{ ((SE1->E1_VALOR - SE1->E1_BASCOM2)*nPercFat),SE1->E1_VEND2,SE1->E1_COMIS2,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,(cAliasFAT )->E1_TIPO, SE1->E1_PEDIDO  })
		 	ENDIF  
		 	aadd(aRecErr,{2,( cAliasSE1 )->RECSE1})
			//RecLock("SE1",.F.)
			//SE1->E1_BASCOM2 := SE1->E1_VALOR
			//SE1->(MSUNLOCK())
		EndIf
		IF !Empty(SE1->E1_VEND3) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM3 .AND. SE1->E1_BASCOM3 > 0
			IF SE1->E1_SALDO <= 0
				aadd(aVlDif,{ ((SE1->E1_VALOR - SE1->E1_BASCOM3)*nPercFat),SE1->E1_VEND3,SE1->E1_COMIS3,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,(cAliasFAT )->E1_TIPO, SE1->E1_PEDIDO  })	
			ENDIF
			aadd(aRecErr,{3,( cAliasSE1 )->RECSE1})
			//RecLock("SE1",.F.)
			//SE1->E1_BASCOM3 := SE1->E1_VALOR
			//SE1->(MSUNLOCK())
		EndIf
		IF !Empty(SE1->E1_VEND4) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM4 .AND. SE1->E1_BASCOM4 > 0
			IF SE1->E1_SALDO <= 0
		   		aadd(aVlDif,{ ((SE1->E1_VALOR - SE1->E1_BASCOM4)*nPercFat),SE1->E1_VEND4,SE1->E1_COMIS4,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,(cAliasFAT )->E1_TIPO, SE1->E1_PEDIDO  })
		 	ENDIF 
		 	aadd(aRecErr,{4,( cAliasSE1 )->RECSE1})
		   //	RecLock("SE1",.F.)
		   //	SE1->E1_BASCOM4 := SE1->E1_VALOR
		   //	SE1->(MSUNLOCK())
		EndIf
		IF !Empty(SE1->E1_VEND5) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM5 .AND. SE1->E1_BASCOM5 > 0
			IF SE1->E1_SALDO <= 0
		   		aadd(aVlDif,{ ((SE1->E1_VALOR - SE1->E1_BASCOM5)*nPercFat),SE1->E1_VEND5,SE1->E1_COMIS5,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,(cAliasFAT )->E1_TIPO, SE1->E1_PEDIDO  })	
		 	ENDIF
		 	aadd(aRecErr,{5,( cAliasSE1 )->RECSE1})
			//RecLock("SE1",.F.)
			//SE1->E1_BASCOM5 := SE1->E1_VALOR
			//SE1->(MSUNLOCK())	
		Endif
	
		( cAliasSE1 )->(DbSkip())
	End
	
		
	If Select(cAliasSE1) > 0
		( cAliasSE1 )->( dbCloseArea() )
	Endif   
	lAchou := .T.
	( cAliasFAT )->(DbSkip())  
	
End	
If lAchou
	grvTitDif(aVlDif,cNumSE1,dBaixaSe1,cSerSE1)
EndIf		

For nY := 1 to Len(aRecErr)  
	SE1->(DbGoto(aRecErr[nY][2])) 
	If aRecErr[nY][1]  == 1 
		RecLock("SE1",.F.)
		SE1->E1_BASCOM1 := SE1->E1_VALOR
		SE1->(MSUNLOCK())
	ElseIf aRecErr[nY][1] == 2 
    	RecLock("SE1",.F.)
		SE1->E1_BASCOM2 := SE1->E1_VALOR
		SE1->(MSUNLOCK())
	ElseIf aRecErr[nY][1] == 3 
    	RecLock("SE1",.F.)
		SE1->E1_BASCOM3 := SE1->E1_VALOR
		SE1->(MSUNLOCK())  
	ElseIf aRecErr[nY][1] == 4 
    	RecLock("SE1",.F.)
		SE1->E1_BASCOM4 := SE1->E1_VALOR
		SE1->(MSUNLOCK())
	ElseIf aRecErr[nY][1] == 5 
    	RecLock("SE1",.F.)
		SE1->E1_BASCOM5 := SE1->E1_VALOR
		SE1->(MSUNLOCK())
	EndIf
Next nY 
If Select(cAliasFAT) > 0
	( cAliasFAT )->( dbCloseArea() )
Endif 


// Fatura sem baixa


cQuery	:= " Select E1_FILIAL,E1_PREFIXO,E1_NUM,E1_CLIENTE,E1_LOJA,E1_TIPO,E1_PARCELA,"
cQuery	+= " SE1.E1_VALOR , SE1.E1_SALDO,E1_EMISSAO, SE1.R_E_C_N_O_ RECSE1 "
cQuery	+= " From  " + RetSqlName( "SE1" ) + " SE1 " 
cQuery	+= " Where SE1.E1_FILIAL   = '"+xFilial("SE1")+"' And SE1.D_E_L_E_T_ = ' ' "  
cQuery	+= " And E1_EMISSAO BETWEEN '" +  DTOS( mv_par01 ) + "' AND '" + DTOS( mv_par02 ) + "'"
cQuery	+= " And  E1_TIPO IN ('FT','LIQ') "   
cQuery	+= " And   E1_SALDO = E1_VALOR "
cQuery	+= " Order By E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_CLIENTE,E1_LOJA,E1_TIPO "
If Select(cAliasFAT) > 0
	( cAliasFAT )->( dbCloseArea() )
Endif	

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFAT,.T.,.T.)

cNumSE1 := " "
aVlDif	:= {}			
While ( cAliasFAT )->( !Eof())
    

	cQuery	:= " Select "
	cQuery	+= " SE1.R_E_C_N_O_ RECSE1 "
	cQuery	+= " From  " + RetSqlName( "SE1" ) + " SE1 " 
	cQuery	+= " Where SE1.E1_FILIAL   = '"+xFilial("SE1")+"' And SE1.D_E_L_E_T_ = ' ' "  
	cQuery	+= " And E1_EMISSAO BETWEEN '" +  DTOS( mv_par01 ) + "' AND '" + DTOS( mv_par02 ) + "'"
	cQuery	+= " And ( E1_VEND1 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
	cQuery	+= "  E1_VEND2 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
	cQuery	+= "  E1_VEND3 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
	cQuery	+= "  E1_VEND4 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
	cQuery	+= "  E1_VEND5 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' ) "
	cQuery	+= " And ( E1_BASCOM1 > 0 and E1_BASCOM1 <> E1_VALOR Or "
	cQuery	+= " E1_BASCOM2 > 0 and E1_BASCOM2 <> E1_VALOR Or "
	cQuery	+= " E1_BASCOM3 > 0 and E1_BASCOM3 <> E1_VALOR Or "
	cQuery	+= " E1_BASCOM4 > 0 and E1_BASCOM4 <> E1_VALOR Or "
	cQuery	+= " E1_BASCOM5 > 0 and E1_BASCOM5 <> E1_VALOR ) "
	cQuery	+= " And  E1_TIPO = 'NF' "
	cQuery	+= " And  E1_FATURA = '" + (cAliasFAT )->E1_NUM + "'  "
	cQuery	+= " Order By E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_CLIENTE,E1_LOJA,E1_TIPO "
	
	If Select(cAliasSE1) > 0
		( cAliasSE1 )->( dbCloseArea() )
	Endif	
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE1,.T.,.T.)
	
		
	While ( cAliasSE1 )->( !Eof())
		SE1->(DbGoto(( cAliasSE1 )->RECSE1))
		
		IF !Empty(SE1->E1_VEND1) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM1 .AND. SE1->E1_BASCOM1 > 0     
		
	   		RecLock("SE1",.F.)
			SE1->E1_BASCOM1 := SE1->E1_VALOR
			SE1->(MSUNLOCK())   
		
		EndIf
		IF !Empty(SE1->E1_VEND2) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM2 .AND. SE1->E1_BASCOM2 > 0  
		
			RecLock("SE1",.F.)
	   		SE1->E1_BASCOM2 := SE1->E1_VALOR
			SE1->(MSUNLOCK())
		EndIf
		IF !Empty(SE1->E1_VEND3) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM3 .AND. SE1->E1_BASCOM3 > 0
		
			RecLock("SE1",.F.)
			SE1->E1_BASCOM3 := SE1->E1_VALOR
			SE1->(MSUNLOCK())
		EndIf
		IF !Empty(SE1->E1_VEND4) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM4 .AND. SE1->E1_BASCOM4 > 0
		
		   	RecLock("SE1",.F.)
		   	SE1->E1_BASCOM4 := SE1->E1_VALOR
		   	SE1->(MSUNLOCK())
		EndIf
		IF !Empty(SE1->E1_VEND5) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM5 .AND. SE1->E1_BASCOM5 > 0
				 
			RecLock("SE1",.F.)
			SE1->E1_BASCOM5 := SE1->E1_VALOR
			SE1->(MSUNLOCK())	
		Endif
	
		( cAliasSE1 )->(DbSkip())
	End

		
	If Select(cAliasSE1) > 0
		( cAliasSE1 )->( dbCloseArea() )
	Endif   
	
	( cAliasFAT )->(DbSkip())  
	
End	

If Select(cAliasFAT) > 0
	( cAliasFAT )->( dbCloseArea() )
Endif

// Sem Fatura
cQuery	:= " Select "
cQuery	+= " SE1.R_E_C_N_O_ RECSE1 "
cQuery	+= " From  " + RetSqlName( "SE1" ) + " SE1 " 
cQuery	+= " Where SE1.E1_FILIAL   = '"+xFilial("SE1")+"' And SE1.D_E_L_E_T_ = ' ' "  
cQuery	+= " And E1_EMISSAO BETWEEN '" +  DTOS( mv_par01 ) + "' AND '" + DTOS( mv_par02 ) + "'"
cQuery	+= " And ( E1_VEND1 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
cQuery	+= "  E1_VEND2 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
cQuery	+= "  E1_VEND3 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
cQuery	+= "  E1_VEND4 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' Or "
cQuery	+= "  E1_VEND5 BETWEEN '" +  mv_par03 + "' AND '" + mv_par04 + "' ) "
cQuery	+= " And ( E1_BASCOM1 > 0 and E1_BASCOM1 <> E1_VALOR Or "
cQuery	+= " E1_BASCOM2 > 0 and E1_BASCOM2 <> E1_VALOR Or "
cQuery	+= " E1_BASCOM3 > 0 and E1_BASCOM3 <> E1_VALOR Or "
cQuery	+= " E1_BASCOM4 > 0 and E1_BASCOM4 <> E1_VALOR Or "
cQuery	+= " E1_BASCOM5 > 0 and E1_BASCOM5 <> E1_VALOR ) "
cQuery	+= " And  E1_TIPO = 'NF' "   
cQuery	+= " And  E1_FATURA = ' ' "
//cQuery	+= " And  E1_SALDO = 0 "
cQuery	+= " Order By E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_CLIENTE,E1_LOJA,E1_TIPO "

If Select(cAliasSE1) > 0
	( cAliasSE1 )->( dbCloseArea() )
Endif	

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE1,.T.,.T.)

cNumSE1 := " "
aVlDif	:= {}			
While ( cAliasSE1 )->( !Eof())
	SE1->(DbGoto(( cAliasSE1 )->RECSE1))
	If SE1->E1_NUM <> cNumSE1
		If !Empty(cNumSE1)		
			grvTitDif(aVlDif)		
		Endif
	
		cNumSE1 := SE1->E1_NUM
		aVlDif	:= {}
	Else
		If !Empty(cNumSE1)
			grvTitDif(aVlDif)		
		Endif
		aVlDif	:= {}
	Endif
	IF !Empty(SE1->E1_VEND1) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM1 .AND. SE1->E1_BASCOM1 > 0     
		IF SE1->E1_SALDO <= 0
	   		aadd(aVlDif,{ (SE1->E1_VALOR - SE1->E1_BASCOM1),SE1->E1_VEND1,SE1->E1_COMIS1,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO, SE1->E1_PEDIDO })
	 	ENDIF
		RecLock("SE1",.F.)
		SE1->E1_BASCOM1 := SE1->E1_VALOR
		SE1->(MSUNLOCK())
	EndIf
	IF !Empty(SE1->E1_VEND2) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM2 .AND. SE1->E1_BASCOM2 > 0  
		IF SE1->E1_SALDO <= 0
	   		aadd(aVlDif,{ (SE1->E1_VALOR - SE1->E1_BASCOM2),SE1->E1_VEND2,SE1->E1_COMIS2,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO, SE1->E1_PEDIDO  })
	 	ENDIF
		RecLock("SE1",.F.)
		SE1->E1_BASCOM2 := SE1->E1_VALOR
		SE1->(MSUNLOCK())
	EndIf
	IF !Empty(SE1->E1_VEND3) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM3 .AND. SE1->E1_BASCOM3 > 0
		IF SE1->E1_SALDO <= 0
			aadd(aVlDif,{ (SE1->E1_VALOR - SE1->E1_BASCOM3),SE1->E1_VEND3,SE1->E1_COMIS3,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO, SE1->E1_PEDIDO  })	
		ENDIF
		RecLock("SE1",.F.)
		SE1->E1_BASCOM3 := SE1->E1_VALOR
		SE1->(MSUNLOCK())
	EndIf
	IF !Empty(SE1->E1_VEND4) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM4 .AND. SE1->E1_BASCOM4 > 0
		IF SE1->E1_SALDO <= 0
	   		aadd(aVlDif,{ (SE1->E1_VALOR - SE1->E1_BASCOM4),SE1->E1_VEND4,SE1->E1_COMIS4,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO, SE1->E1_PEDIDO  })
	 	ENDIF
		RecLock("SE1",.F.)
		SE1->E1_BASCOM4 := SE1->E1_VALOR
		SE1->(MSUNLOCK())
	EndIf
	IF !Empty(SE1->E1_VEND5) .AND. SE1->E1_VALOR <> SE1->E1_BASCOM5 .AND. SE1->E1_BASCOM5 > 0
		IF SE1->E1_SALDO <= 0
	   		aadd(aVlDif,{ (SE1->E1_VALOR - SE1->E1_BASCOM5),SE1->E1_VEND5,SE1->E1_COMIS5,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO, SE1->E1_PEDIDO  })	
	 	ENDIF
		RecLock("SE1",.F.)
		SE1->E1_BASCOM5 := SE1->E1_VALOR
		SE1->(MSUNLOCK())	
	Endif

	( cAliasSE1 )->(DbSkip())
End
grvTitDif(aVlDif)
	
If Select(cAliasSE1) > 0
	( cAliasSE1 )->( dbCloseArea() )
Endif	



Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1 ³ Autor ³ Fernando Amorim(Cafu) ³ Data ³ 29/11/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³Cria as perguntas                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)
Local aHelpSpa:={}
Local aHelpPor:={}
Local aHelpEng:={}
Local aArea	  :=GetArea()
Local cKey	  := ""

aHelpPor := {} ; Aadd(aHelpPor,'Informe a Data inicial.')
PutSx1( cPerg, "01","Data de ?  	","","","mv_ch1","D",8,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd(aHelpPor,'Informe a Data Final.')
PutSx1( cPerg, "02","Data Ate  ?  	","","","mv_ch2","D",8,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Vendedor inicial.")
PutSx1( cPerg, "03","Vendedor de ?  		","","","mv_ch3","C",6,0,0,"G","","SA3","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Vendedor final")
PutSx1( cPerg, "04","Vendedor até ?  	","","","mv_ch4","C",6,0,0,"G","","SA3","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa )

PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³grvTitDif ³ Autor ³ Fernando Amorim(Cafu) ³ Data ³ 01/12/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³Gravas os titulos de diferença                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function grvTitDif(aVlDif,cNumSE1,dBaixaSe1,cSerSE1)
Local nD		:= 0
Local _lExist	:= .F.
Local nTamParc := TamSX3("E3_PARCELA")[1] 

Default cNumSE1 	:= " "
Default dBaixaSe1  	:= cTod("  /  /  ")
Default cSerSE1		:= " "
SE3->(dbSetOrder(3))  //E3_FILIAL, E3_VEND, E3_CODCLI, E3_LOJA, E3_PREFIXO, E3_NUM, E3_PARCELA, E3_TIPO, E3_SEQ, R_E_C_N_O_, D_E_L_E_T_
For nD	:= 1 to Len(aVlDif) 
 	_lExist	:= .F.  
   	If SE3->(DbSeek(xFilial("SE1")+aVlDif[nD][2]+aVlDif[nD][4]+aVlDif[nD][5]+;
	 				If(!empty(cSerSE1),cSerSE1,SE1->E1_PREFIXO) +padr(If(!empty(cNumSE1),cNumSE1,aVlDif[nD][7]),9)+padr("X",nTamParc)+aVlDif[nD][9]))   
   
	//If SE3->(DbSeek(xFilial("SE1")+aVlDif[nD][2]+aVlDif[nD][4]+aVlDif[nD][5]+;
		//			"DIF"+padr(If(!empty(cNumSE1),cNumSE1,aVlDif[nD][7]),9)+"AA"+aVlDif[nD][9])) 
					
	
		_lExist	:= .T.
	Endif

	If Round((aVlDif[nD][1]*aVlDif[nD][3])/100,2) == 0
		Loop
	EndIf	
	
	If  !_lExist	
	
		RecLock("SE3",.T.) 
		SE3->E3_FILIAL  := xFilial()				
		SE3->E3_VEND    := aVlDif[nD][2]		
		SE3->E3_NUM     := If(!empty(cNumSE1),cNumSE1,aVlDif[nD][7])  		
		SE3->E3_SERIE   := "DIF"
		SE3->E3_PORC    := aVlDif[nD][3]	
		SE3->E3_BASE   	:= aVlDif[nD][1]
		SE3->E3_COMIS	:= Round((aVlDif[nD][1]*aVlDif[nD][3])/100,2)
		SE3->E3_CODCLI  := aVlDif[nD][4]    		
		SE3->E3_LOJA    := aVlDif[nD][5]      		
		SE3->E3_EMISSAO := If(!empty(dBaixaSe1),dBaixaSe1,dDatabase)   
		SE3->E3_VENCTO  := If(!empty(dBaixaSe1),dBaixaSe1,dDatabase) 		
		SE3->E3_PREFIXO := If(!empty(cSerSE1),cSerSE1,SE1->E1_PREFIXO)    		
		SE3->E3_PARCELA := "X"
		SE3->E3_TIPO    := aVlDif[nD][9]       		
		SE3->E3_BAIEMI  := "B"                		
		SE3->E3_ORIGEM  := "R"
		SE3->E3_PEDIDO  := aVlDif[nD][10]
		SE3->(MSUNLOCK())
	Else
		RecLock("SE3",.F.)
		SE3->E3_BASE   	+= aVlDif[nD][1]
		SE3->E3_COMIS	+= Round((aVlDif[nD][1]*aVlDif[nD][3])/100,2)
		SE3->(MSUNLOCK())
	EndIf	
Next nD

										
Return											

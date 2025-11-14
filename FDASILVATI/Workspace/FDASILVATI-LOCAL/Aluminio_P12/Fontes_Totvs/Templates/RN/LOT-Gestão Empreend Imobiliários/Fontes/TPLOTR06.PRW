#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR06  º Autor    ³ Ricardo Beraldo       º Data ³  20/01/04   º±±
±±º		     ³		    º Alterado ³ Wanderley V. Carvalho º Data ³  08/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Saldo de Contas a Receber.                          º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CYINVR06

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "CR - Saldo a Receber"
Local aOrd 			:= {}
Local cQry          := ""

Private nLin        := 80
Private Cabec4      := ""
Private lAbortPrint := .F.

Private NomeProg    := "CYINVR06" 	// Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private m_Pag       := 1

Private wnRel       := "CYINVR06" 	// Coloque aqui o nome do arquivo usado para impressao em disco

Private cString 	:= "LEB"
Private cPerg 		:= "INV06M"                               

Private Limite  := 0
Private Tamanho := ""
Private Titulo  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()

If Pergunte(cPerg, .T.)
    
    If Substr(cNumEmp, 3, 2) <> "01" 
         // Qdo pede o relatorio na filial, nao tem opcao Filial De?, Filial Ate?, 
         // nao temsentido. Entao sao apenas 4 variaveis de parametros. Nao sei pq 
         // gravar o nome das variaveis(mv_Par01, mv_Par02...) na tabela SX1 se so 
         // retorna na ordem e a partir da variavel 01, entao:
         mv_Par06 := mv_Par04
         mv_Par05 := mv_Par03
         mv_Par04 := mv_Par02
         mv_Par03 := mv_Par01         
         mv_Par02 := Substr(cNumEmp, 3, 2)
         mv_Par01 := Substr(cNumEmp, 3, 2)
    Endif
    
    If mv_Par06 = 1
         cPerg 	:= "INV06A"    
         
         // Guardo parametro pergunta anterior
         Private _mv_Par01 := mv_Par01     
         Private _mv_Par02 := mv_Par02
         ValidPerg()
         
         If Pergunte(cPerg, .T.)    
              mv_Par07 := mv_Par01
              mv_Par08 := mv_Par02
              //restauro parametro anterior
			  mv_Par01 := _mv_Par01
              mv_Par02 := _mv_Par02
         Endif
    Endif
       
	cQry := "Select E1.E1_MsFil, E1.E1_Prefixo, E1.E1_Num, E1.E1_Parcela, E1.E1_Cliente, E1.E1_Emissao, E1.E1_Vencto, "      
	cQry += "E1.E1_Valor, E1.E1_Saldo, E1.E1_CyCmp, E1.E1_CyCcmp, E1.E1_CyPrice, E1.E1_CyCmj, E1.E1_CyCcmj, "      
	cQry += "E1.E1_CyCmfp, E1.E1_CyCcmfp, E1.E1_CyCmfj, E1.E1_CyCcmfj, A1.A1_Cod, A1.A1_Nome, LFD.LFD_Desc "
	cQry += "From " + RetSqlName("SE1") + " E1, " + RetSqlName("SA1") + " A1, " + RetSqlName("LFD") + " LFD "
	cQry += "Where E1.D_E_L_E_T_ <> '*' "

	//se chamou o relatorio na filial 
	If Substr(cNumEmp, 3, 2) <> "01" 
	     cQry += "   And E1.E1_MsFil = " + Substr(cNumEmp, 3, 2)
	Else //chamou p/ empresa matrix
	     cQry += "   And E1.E1_MsFil Between '" + mv_Par01 + "' And '" + mv_Par02 + "'"
	Endif
    
    If Len(Trim(mv_Par03)) > 0 .OR. Len(Trim(mv_Par04)) > 0
	     cQry += "   And E1.E1_Num Between '" + mv_Par03 + "' And '" + mv_Par04 + "'"
    Endif
	
	cQry += "  And E1.E1_Saldo > 0 " 
    
    // se for analitico faco filtro por vencimento
    If mv_Par06 = 1 
		 If Len(Trim(DTOS(mv_Par07))) > 0 .Or. Len(Trim(DTOS(mv_Par08))) > 0
  	          cQry += "  And E1.E1_Vencto Between '" + DTOS(mv_Par07) + "'  And '" + DTOS(mv_Par08) + "' "
         Endif
    Endif
    
    // Tipo de Parcela 
    cQry += "  And E1.E1_CyTipo = LFD.LFD_Cod "
    
	cQry += "  And A1.D_E_L_E_T_ <> '*'"
	cQry += "  And A1.A1_Cod  (+) = E1.E1_Cliente "
	cQry += "  And A1.A1_LOJA (+) = E1.E1_Loja "
	
	If mv_Par05 = 1
		 cQry += "Order by E1_MsFil, E1_Num, E1_Vencto "
	Else
		 cQry += "Order by E1_MsFil, A1_Nome, E1_Num, E1_Vencto "
	Endif

//	cQry := ChangeQuery(cQry)
	SQL->(DbCloseArea())       // se ficou aberto p/ outro programa que foi cancelado
	dbUseArea(.T., "TOPCONN", TCGENQRY(, , cQry), "SQL", .F., .T.)
	
	If mv_Par06 = 1 
		Limite  := 80
		Tamanho := "G"
		Titulo  := "CR -Saldo a Receber   [Analitico]"
 	Else                                              
		Limite  := 132
		Tamanho := "M"
		Titulo  := "CR -Saldo a Receber   [Sintetico]"
  	Endif    
    
    wnRel := SetPrint(cString, NomeProg, "", @Titulo, cDesc1, cDesc2, cDesc3, .T., aOrd, .T., Tamanho, , .T.)
	
	If nLastKey == 27
		 Return
	Endif

	SetDefault(aReturn, cString)

	If nLastKey == 27
	     Return
	Endif

	nTipo := If(aReturn[4]==1,15,18)
    
    If mv_Par06 = 1     
         Titulo += " Periodo: " + DTOC(mv_Par07) + " a " + DTOC(mv_Par08) 
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| RunReport(Titulo, nLin) }, Substr(Titulo, 1, 35) )

Endif
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
VERIFICA AS PERGUNTAS INCLUINDO-AS CASO NAO EXISTAM		
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()
Local i,j
Local _sAlias 	:= Alias()    
dbSelectArea("SX1")
dbSetOrder(1)

aRegs:={}

If cPerg = "INV06A"
     aAdd(aRegs, {cPerg, '01', 'Vencimento De  ?', 	'Vencimento De  ?',		'Vencimento De  ?',				'mv_ch1', 'D', 08, 0, 0, 'G', '',			'mv_Par07', '',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''} )
     aAdd(aRegs, {cPerg, '02', 'Vencimento Ate ?', 	'Vencimento Ate ?',		'Vencimento Ate ?',				'mv_ch2', 'D', 08, 0, 0, 'G', '',			'mv_Par08', '',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''} )
Else
	 If Substr(cNumEmp, 3, 2) = "01" 
          aAdd(aRegs, {cPerg, '01', 'Filial De  ?',		'Filial De  ?',				'Filial De  ?',			'mv_ch1', 'C', 02, 0, 0, 'G', '',			'mv_par01',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
          aAdd(aRegs, {cPerg, '02', 'Filial Ate ?',		'Filial Ate ?',				'Filial Ate ?',			'mv_ch2', 'C', 02, 0, 0, 'G', 'naovazio',	'mv_par02',	'',				'',		'',	'ZZ',	'	',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
     Else                                                
          cPerg 		:= "INV06F"     
     Endif

	 aAdd(aRegs, {cPerg, '03', 'Contrato De  ?',			'Contrato',					'Contrato',					'mv_ch3', 'C', 06, 0, 0, 'G', '',			'mv_par03',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
	 aAdd(aRegs, {cPerg, '04', 'Contrato Ate ?',			'Contrato',					'Contrato',					'mv_ch4', 'C', 06, 0, 0, 'G', '',			'mv_par04',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
	 aAdd(aRegs, {cPerg, '05', 'Ordem de Impressao ?',		'Ordem de Impressao ?',		'Ordem de Impressao ?',		'mv_ch5', 'N', 01, 0, 0, 'C', '',			'mv_par05',	'Contrato',		'',		'',	'ZZZZZZ',	'',	'Cliente',		'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
	 aAdd(aRegs, {cPerg, '06', 'Analitico/Sintetico ?',		'Analitico/Sintetico ?',	'Analitico/Sintetico ?',	'mv_ch6', 'N', 01, 0, 0, 'C', '',			'mv_par06',	'Analitico',	'',		'',	''		,	'',	'Sintetico',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
Endif

For i := 1 to Len(aRegs)

	If !dbSeek(cPerg + aRegs[i,2])
		RecLock("SX1", .T.)

		For j:=1 to FCount()
			If j <= Len(aRegs[i])
  				  FieldPut(j, aRegs[i,j])
			Endif
		Next

		MsUnlock()
	
	Endif

Next  

dbSelectArea(_sAlias)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  28/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Titulo, nLin)

Local   _dDatResi := ""

Private _nCoPRINCIPAL := 0, _nCoCMP := 0, _nCoPRICE := 0, _nCoCMJAAP := 0, _nCoCMJAP := 0, _nCoSALDO := 0, _nCoRes := 0, _nCoResP := 0, _nCoResJ := 0
Private _nFiPRINCIPAL := 0, _nFiCMP := 0, _nFiPRICE := 0, _nFiCMJAAP := 0, _nFiCMJAP := 0, _nFiSALDO := 0, _nFiRes := 0, _nFiResP := 0, _nFiResJ := 0
Private _nGePRINCIPAL := 0, _nGeCMP := 0, _nGePRICE := 0, _nGeCMJAAP := 0, _nGeCMJAP := 0, _nGeSALDO := 0, _nGeRes := 0, _nGeResP := 0, _nGeResJ := 0

Private MSFIL_Ant 	:= Space(2)
Private PREFIXO_Ant := Space(3)
Private NUM_Ant 	:= Space(6) 
Private COD_Ant  	:= Space(6)
Private NOME_Ant  	:= Space(40)
Private _lImprime 	:= .T.
Private Cabec5  := ""
Private Cabec1  := ""
Private Cabec2  := ""

Private _Marg   := 0  
Private _Marg1  := 0 
Private _TFolh  := 0

If mv_Par06 = 1 
	_Marg   := 32
	_Marg1  := 48         
	_TFolh  := 60
	Cabec5  := "---------------------------------------------------------------------------------------------------------------------------------------------------------------------"
    Cabec1 	:= "Codigo Nome                                    PRE   Num. Par Tipo de Parcela       Emissao  Vencto  Atrs      Principal   CM Principal          Price          Saldo"
    Cabec2  := "------ --------------------------------------- --- ------ --- -------------------- -------- -------- ---- -------------- -------------- -------------- --------------"
//  		    	    XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX XXXXXX XXX XXXXXXXXXXXXXXXXXXXX XXXXXXXX XXXXXXXX XXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX 
//                                0         0         0         0         0         0         0         0         0         1         1         1         1         1         1
//                                1         2         3         4         5         6         7         8         9         0         1         2         3         4         5
//                      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
Else        
    _Marg   := 0  
	_Marg1  := 0 
	_TFolh  := 68
    Cabec5  := "------------------------------------------------------------------------------------------------------------------------------------"
    Cabec1 	:= "Codigo Nome                                    PRE   Num.      Principal   CM Principal          Price        Residuo          Saldo"
    Cabec2  := "------ --------------------------------------- --- ------ -------------- -------------- -------------- -------------- --------------"
//    				    XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX XXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX 
//                                0         0         0         0         0         0         0         0         0         1         1         1     
//                                1         2         3         4         5         6         7         8         9         0         1         2     
//                      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789014
Endif

//dbSelectArea(cString)
//dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento do primeiro registro e loop principal. Pode-se criar ³
//³ a logica da seguinte maneira: Posiciona-se na filial corrente e pro ³
//³ cessa enquanto a filial do registro for a filial corrente. Por exem ³
//³ plo, substitua o dbGoTop() e o While !EOF() abaixo pela sintaxe:    ³
//³                                                                     ³
//³ dbSeek(xFilial())                                                   ³
//³ While !EOF() .And. xFilial() == A1_FILIAL                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   
SQL->(dbGoTop())
While !SQL->(EOF())

    IncRegua()

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica o cancelamento pelo usuario...                             ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If lAbortPrint
      	 @nLin,00 Psay "*** CANCELADO PELO OPERADOR ***"
      	 Exit
   	Endif

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio. . .                            ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nLin > _TFolh  //Salto de Página. 
    	 nLin := Cabecalho(nLin)
    Endif

   	// Coloque aqui a logica da impressao do seu programa...
   	// Utilize Psay para saida na impressora. Por exemplo:
   
   	// @nLin,00 Psay SA1->A1_COD

	If mv_Par06 = 1
        If _lImprime 
            @nLin,000+_Marg Psay SQL->A1_COD
			@nLin,007+_Marg Psay Substr(SQL->A1_NOME, 1, 39)   	
			@nLin,047+_Marg Psay SQL->E1_PREFIXO
			@nLin,051+_Marg Psay SQL->E1_NUM    
        Endif

		@nLin,058+_Marg Psay SQL->E1_PARCELA        
        @nLin,062+_Marg Psay SQL->LFD_Desc
        
        _lImprime := .F.
        
		@nLin,083+_Marg Psay STOD(SQL->E1_EMISSAO)
		@nLin,092+_Marg Psay STOD(SQL->E1_VENCTO)        
	    If (dDataBase - STOD(SQL->E1_VENCTO)) > 0
			@nLin,101+_Marg Psay Transform((dDataBase - STOD(SQL->E1_VENCTO)), "@E 9999")
		Endif
	
		//tipo de parcela residuo nao tem principal
        If Trim(Lower(SQL->LFD_Desc)) = "residuo" 
             @nLin,121+_Marg Psay Transform(SQL->E1_SALDO - SQL->E1_CYPRICE, 												"@E 999,999,999.99")        
        Else
		     @nLin,106+_Marg Psay Transform(SQL->E1_SALDO - SQL->E1_CYPRICE, 												"@E 999,999,999.99")
  		     @nLin,121+_Marg Psay Transform(SQL->E1_CYCMP + SQL->E1_CYCMFP,  		    									"@E 999,999,999.99")
	    Endif        

		@nLin,136+_Marg Psay Transform(SQL->E1_CYPRICE + SQL->E1_CYCMJ + SQL->E1_CYCMFJ, 									"@E 999,999,999.99")
 	    @nLin,151+_Marg Psay Transform(SQL->E1_SALDO + SQL->E1_CYCMP + SQL->E1_CYCMJ + SQL->E1_CYCMFP + SQL->E1_CYCMFJ, 	"@E 999,999,999.99")
    	
    	nLin += 1 // Avanca a linha de impressao
	Endif
	
    //tipo de parcela residuo nao tem principal
    If Trim(Lower(SQL->LFD_Desc)) = "residuo" 
         _nCoCMP += SQL->E1_SALDO - SQL->E1_CYPRICE     
	     _nFiCMP += SQL->E1_SALDO - SQL->E1_CYPRICE     
         _nGeCMP += SQL->E1_SALDO - SQL->E1_CYPRICE     
    Else
	     _nCoPRINCIPAL += SQL->E1_SALDO - SQL->E1_CYPRICE   
	     _nFiPRINCIPAL += SQL->E1_SALDO - SQL->E1_CYPRICE 
  	     _nGePRINCIPAL += SQL->E1_SALDO - SQL->E1_CYPRICE 
	     
	     _nCoCMP += (SQL->E1_CYCMP + SQL->E1_CYCMFP)
	     _nFiCMP += (SQL->E1_CYCMP + SQL->E1_CYCMFP)
         _nGeCMP += (SQL->E1_CYCMP + SQL->E1_CYCMFP)
	Endif
	
	_nCoPRICE += SQL->E1_CYPRICE + SQL->E1_CYCMJ + SQL->E1_CYCMFJ
	_nFiPRICE += SQL->E1_CYPRICE + SQL->E1_CYCMJ + SQL->E1_CYCMFJ
	_nGePRICE += SQL->E1_CYPRICE + SQL->E1_CYCMJ + SQL->E1_CYCMFJ
	
	_nCoSALDO += SQL->E1_SALDO + SQL->E1_CYCMP + SQL->E1_CYCMJ + SQL->E1_CYCMFP + SQL->E1_CYCMFJ
	_nFiSALDO += SQL->E1_SALDO + SQL->E1_CYCMP + SQL->E1_CYCMJ + SQL->E1_CYCMFP + SQL->E1_CYCMFJ
	_nGeSALDO += SQL->E1_SALDO + SQL->E1_CYCMP + SQL->E1_CYCMJ + SQL->E1_CYCMFP + SQL->E1_CYCMFJ

	MSFIL_Ant 	:= SQL->E1_MSFIL  
	PREFIXO_Ant := SQL->E1_PREFIXO
	NUM_Ant   	:= SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E1_NUM
	Cod_Ant     := SQL->A1_COD
	NOME_Ant  	:= SQL->A1_NOME  
	   	
   	SQL->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   	
    If NUM_Ant <> SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E1_NUM
    
		_lImprime := .T.
		
		_nCoRes  := 0
		_nCoResP := 0
		_nCoResJ := 0
						
		DbSelectArea("LEB")
		DbSetOrder(2)
		
		If LEB->(DbSeek(MSFIL_Ant + Substr(NUM_Ant, 6, 6)))
			If LF8->(DbSeek(LEB->LEB_Filial + LEB->LEB_Propos))
				Do While LF8->LF8_PROPOS == LEB->LEB_PROPOS
					If LF8->LF8_RESIDU == "S"      
					    _dDatResi := LF8->LF8_DtResi
						_nCoRes   += LF8->LF8_RESTOT
						_nCoResP  += LF8->LF8_RESTTP
						_nCoResJ  += LF8->LF8_RESTTJ
					Endif
					LF8->(DbSkip())
				EndDo
			Endif
		Endif

		If mv_Par06 = 2       
    	     @nLin,000+_Marg Psay COD_Ant		
			 @nLin,007+_Marg Psay Substr(NOME_Ant, 1, 39)
			 @nLin,047+_Marg Psay PREFIXO_Ant
			 @nLin,051+_Marg Psay Substr(NUM_Ant, 6, 6)
		Else                               
		     If _nCoResP + _nCoResJ <> 0 .And. DTOS(_dDatResi) >= DTOS(mv_Par07) .And. DTOS(_dDatResi) <= DTOS(mv_Par08)
  		 	      @nLin,058+_Marg Psay "RES"
  		 	      @nLIn,062+_Marg Psay "Residuo"
	              @nLin,092+_Marg Psay _dDatResi

		 	      @nLin,073+_Marg+_Marg1 Psay Transform(_nCoResP + _nCoResJ, 	   		"@E 999,999,999.99")
            	  @nLin,103+_Marg+_Marg1 Psay Transform(_nCoResP + _nCoResJ,			"@E 999,999,999.99")    		     
             
	              _nCoCMP += (_nCoResP + _nCoResJ)
     	          _nFiCMP += (_nCoResP + _nCoResJ)             
          	      _nGeCMP += (_nCoResP + _nCoResJ)

				  _nCoSALDO += (_nCoResP + _nCoResJ)
	   			  _nFiSALDO += (_nCoResP + _nCoResJ)
			 	  _nGeSALDO += (_nCoResP + _nCoResJ)
             
             	nLin += 1                  
             Endif
              
             @nLin,106+_Marg Psay "-------------- -------------- -------------- --------------"
             nLin += 1
			 @nLin,042+_Marg+_Marg1 Psay "Total Contrato: " 
		Endif
			
		@nLin,058+_Marg+_Marg1 Psay Transform(_nCoPRINCIPAL,							"@E 999,999,999.99")
		@nLin,073+_Marg+_Marg1 Psay Transform(_nCoCMP,					    			"@E 999,999,999.99")

//		@nLin,095+_Marg Psay Transform(_nCoCMP + _nCoResP,								"@E 999,999,999.99")		
    	
		@nLin,088+_Marg+_Marg1 Psay Transform(_nCoPRICE,			   					"@E 999,999,999.99")
		
//		@nLin,125+_Marg+_Marg1 Psay Transform(_nCoCMJAAP + _nCoCMJAP,					"@E 999,999,999.99")
//		@nLin,140+_Marg+_Marg1 Psay Transform(_nCoCMJAP + _nCoResJ,						"@E 999,999,999.99")
        
        If mv_Par06 = 2
		     @nLin,103+_Marg+_Marg1 Psay Transform(_nCoResP + _nCoResJ, 	   			"@E 999,999,999.99")
		     @nLin,118+_Marg+_Marg1 Psay Transform(_nCoResP + _nCoResJ + _nCoSALDO, 	"@E 999,999,999.99")    
		Else
             @nLin,103+_Marg+_Marg1 Psay Transform(_nCoSALDO,							"@E 999,999,999.99")
		Endif
	
		_nGeRes		+= _nCoRes
		_nFiRes		+= _nCoRes
		
		_nGeResP	+= _nCoResP		
		_nFiResP	+= _nCoResP

		_nGeResJ	+= _nCoResJ
		_nFiResJ	+= _nCoResJ
				
		_nCoPRINCIPAL 	:= 0 
		_nCoCMP 		:= 0 
		_nCoPRICE 		:= 0
		_nCoCMJAAP 		:= 0
		_nCoCMJAP 		:= 0
		_nCoSALDO 		:= 0

		_nCoRes  := 0
		_nCoResP := 0
		_nCoResJ := 0
  		
  		If mv_Par06 = 2
  		     nLin += 1
  		Else
  		     nLin += 2 
  		Endif     
    
    Endif
    
	If MSFIL_Ant <> SQL->E1_MSFIL .And. Substr(cNumEmp, 3, 2) = "01"  .And. Trim(mv_Par01) <> Trim(mv_Par02)    
		 _lImprime := .T.
	     If MsFil_Ant <> "  "
              //Imprime Totais da Filial Anterior
              nLin := ImprTotalFil(nLin)        
         Endif
    
         nLin := Cabecalho(nLin)
	Endif
	       	
EndDo

If nLin > _TFolh  //Salto de Página. 
     nLin := Cabecalho(nLin)
Endif

@nLin,000+_Marg Psay Cabec5
nLin += 1

@nLin,031+_Marg Psay "Total Geral: "
@nLin,058+_Marg+_Marg1 Psay Transform(_nGePRINCIPAL,							"@E 999,999,999.99")
@nLin,073+_Marg+_Marg1 Psay Transform(_nGeCMP,									"@E 999,999,999.99")

//	@nLin,095+_Marg+_Marg1 Psay Transform(_nGeCMP + _nGeResP,					"@E 999,999,999.99")
	
@nLin,088+_Marg+_Marg1 Psay Transform(_nGePRICE,								"@E 999,999,999.99")

//@nLin,125+_Marg+_Marg1 Psay Transform(_nGeCMJAAP + _nGeCMJAP,					"@E 999,999,999.99")
//@nLin,140+_Marg+_Marg1 Psay Transform(_nGeCMJAP + _nGeResJ,					"@E 999,999,999.99")

If mv_Par06 = 2
     @nLin,103+_Marg+_Marg1 Psay Transform(_nGeResP + _nGeResJ,  				"@E 999,999,999.99")
     @nLin,118+_Marg+_Marg1 Psay Transform(_nGeResP + _nGeResJ + _nGeSALDO,	"@E 999,999,999.99")
Else
     @nLin,103+_Marg+_Marg1 Psay Transform(_nGeSALDO,							"@E 999,999,999.99")
Endif

nLin += 1
@nLin,000+_Marg Psay Cabec5

SQL->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Cabecalho(nLin)

  SM0->(dbSetOrder(1))

  If SM0->(DbSeek(Substr(cNumEmp, 1, 2) + SQL->E1_MsFil))
       Cabec4 := "Empreendimento: " + SM0->M0_NOMECOM + Space(21) + "Cidade: " + SM0->M0_CIDENT + Space(12) + "UF: " + SM0->M0_ESTENT

	   If nLin > _TFolh                   
	        If Substr(cNumEmp, 3, 2) = "01"  .And. Trim(mv_Par01) <> Trim(mv_Par02)    
	             Cabec(Titulo, "", "", NomeProg, Tamanho, nTipo)
	             nLin := 6                                      
	 
	             @nLin,000+_Marg Psay Cabec4 
	             nLin += 2                                          
	        Else 
	             If mv_Par06 = 1
	                  Cabec(Titulo, Space((220 - Len(Cabec4))/2) + Cabec4, "", NomeProg, Tamanho, nTipo)
	             Else
                      Cabec(Titulo, Space((130 - Len(Cabec4))/2) + Cabec4, "", NomeProg, Tamanho, nTipo)	             
	             Endif  
	             nLin := 8                                      
	        Endif    
	   Else               
	        @nLin,000+_Marg Psay Cabec4 
	        nLin += 2                                            
	   Endif
       
       @nLin,000+_Marg Psay Cabec1
       nLin += 1
       @nLin,000+_Marg Psay Cabec2
       nLin += 1                                                                                                                                                                                                                             
  Endif
  
  _lImprime := .T.     
  MSFil_Ant := SQL->E1_MsFil

Return nLin

//-----------------------------------------------------------------------------//


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao Totais na quebra da Filial                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÙ
Static Function ImprTotalFil(nLin)
  If nLin > _TFolh  //Salto de Página. Neste caso o formulario esta no formato paisagem
       nLin := Cabecalho(nLin)
  Endif
  
  @nLin,000+_Marg Psay Cabec5
  nLin += 1  
  
  @nLin,031+_Marg Psay "Total do Empreendimento: "     
  @nLin,058+_Marg+_Marg1 Psay Transform(_nFiPRINCIPAL,				    	 	"@E 999,999,999.99")
  @nLin,073+_Marg+_Marg1 Psay Transform(_nFiCMP,								"@E 999,999,999.99")

  //  @nLin,096+_Marg+_Marg1 Psay Transform(_nFiCMP + _nFiResP,					"@E 999,999,999.99")    	
    	
  @nLin,088+_Marg+_Marg1 Psay Transform(_nFiPRICE,					    	 	"@E 999,999,999.99")

  //  @nLin,125+_Marg+_Marg1 Psay Transform(_nFiCMJAAP + _nFiCMJAP,				"@E 999,999,999.99")
  //  @nLin,140+_Marg+_Marg1 Psay Transform(_nFiCMJAP + _nFiResJ,			  	"@E 999,999,999.99")
		
  If mv_Par06 = 2
       @nLin,103+_Marg+_Marg1 Psay Transform(_nFiResP + _nFiResJ,				"@E 999,999,999.99")
       @nLin,118+_Marg+_Marg1 Psay Transform(_nFiResP + _nFiResJ + _nFiSALDO, 	"@E 999,999,999.99")
  Else
	   @nLin,103+_Marg+_Marg1 Psay Transform(_nFiSALDO,		                  	"@E 999,999,999.99")
  Endif
        
  nLin += 1
  @nLin,000+_Marg Psay Cabec5
  nLin += 2
		
  _nFiPRINCIPAL := 0
  _nFiCMP 		:= 0
  _nFiPRICE 	:= 0
  _nFiCMJAAP 	:= 0
  _nFiCMJAP 	:= 0
  _nFiSALDO 	:= 0	
  _nFiRes	    := 0
  _nFiResP    	:= 0
  _nFiResJ    	:= 0				
  
Return nLin  

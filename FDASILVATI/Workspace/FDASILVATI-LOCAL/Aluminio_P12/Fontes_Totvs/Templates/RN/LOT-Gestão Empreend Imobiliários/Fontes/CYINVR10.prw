#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR11  ³ Autor ³ Wanderley V.Carvalho ³ Data ³  16/07/04   º±±
±±º			 ³          ³       ³      Cia City        ³      ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Vendas no Periodo                               º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7 IDE                         -Cia City                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function CYINVR10

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aOrd 			:= {}
Local cDesc1        := "Este programa tem como objetivo imprimir relatOrio "
Local cDesc2        := "de acOrdo com os parametros infOrmados pelo usuario."
Local cDesc3        := "Vendas no Periodo "
Local cPict         := ""

Private nLin        := 80
Private Titulo      := "Vendas no Periodo"

Private Cabec1      := "                                                 Nº     Data                                                                                            ValOr            Parte                                    Custo"
Private Cabec2      := "Codigo CompradOr                              Contrato  Venda   Codigo       Imovel                                 Area m2            Custo         de Venda          Empresa Part.%            Sinal       Apropriado"
Private Cabec3      := "------ --------------------------------------  ------  -------- ------------ ----------------------------- ---------------- ---------------- ---------------- ---------------- ------ ---------------- ----------------
//                      XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXX  XXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXX 99,999,999.99999 9.999.999.999,99 9.999.999.999,99 9.999.999.999,99 999,99 9.999.999.999,99 9.999.999.999,99
//                                0         0         0         0         0         0         0         0         0         1         1         1         1         1         1         1         1         1         1         2         2
//                                1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1
//                      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234
Private Cabec4      := ""

Private lAbOrtPrint := .F.
Private Limite      := 80
Private Tamanho     := "G"
Private NomeProg    := "CYINVR10" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}       
Private nLastKey    := 0
Private m_Pag       := 1

Private wnRel       := "CYINVR10" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cPerg 	    := "INV10M"
Private cString 	:= "LEB"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()

If Pergunte(cPerg, .T.)
	
	If Substr(cNumEmp, 3, 2) <> "01"        
         // Qdo pede o relatorio na filial, nao tem opcao Filial De?, Filial Ate?, 
         // nao temsentido. Entao sao apenas 5 variaveis de parametros. Nao sei pq 
         // gravar o nome das variaveis(mv_Par01, mv_Par02...) na tabela SX1 se so 
         // retorna na ordem e a partir da variavel 01, entao:
         mv_Par07 = mv_Par05
         mv_Par06 = mv_Par04
         mv_Par05 = mv_Par03         
         mv_Par04 = mv_Par02
         mv_Par03 = mv_Par01
         mv_Par02 := Substr(cNumEmp, 3, 2)
         mv_Par01 := Substr(cNumEmp, 3, 2)
    Endif

	wnRel := SetPrint(cString, NomeProg, "", @Titulo, cDesc1, cDesc2, cDesc3, .F., aOrd, .T., Tamanho, , .T.)

	If nLastKey == 27
      	 Return
	Endif

	SetDefault(aReturn, cString)

	If nLastKey == 27
	     Return
	Endif

	nTipo := If(aReturn[4]==1,15,18)
    
    Titulo := Trim(Titulo) + "  " + DTOC(mv_Par03) + " a " + DTOC(mv_Par04) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| RunReport(Cabec1, Cabec2, Titulo, nLin) }, Substr(Titulo, 1, 17) )       

Endif
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
VERIFICA AS PERGUNTAS INCLUINDO-AS CASO NAO EXISTAM		
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()
Local _sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)

aRegs:={}

If Substr(cNumEmp, 3, 2) = "01" 
     aAdd(aRegs, {cPerg, '01', 'Filial De  ?',		'Filial De  ?',				'Filial De  ?',				'mv_ch1', 'C', 02, 0, 0, 'G', '',			'mv_par01',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
     aAdd(aRegs, {cPerg, '02', 'Filial Ate ?',		'Filial Ate ?',				'Filial Ate ?',				'mv_ch2', 'C', 02, 0, 0, 'G', 'naovazio',	'mv_par02',	'',				'',		'',	'ZZ',	'	',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
Else
     cPerg 	    := "INV10F"     
Endif

aAdd(aRegs, {cPerg, '03', 'Dt.Venda De  ?',			'Dt.Venda De ?',			'Dt.Venda De  ?',			'mv_ch3', 'D', 08, 0, 0, 'G', '',			'mv_par03', '',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '04', 'Dt.Venda Ate ?',			'Dt.Venda Ate ?',			'Dt.Venda Ate ?',			'mv_ch4', 'D', 08, 0, 0, 'G', '',			'mv_par04', '',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '05', 'Contrato De  ?',			'Contrato',					'Contrato',					'mv_ch5', 'C', 06, 0, 0, 'G', '',			'mv_par05',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '06', 'Contrato Ate ?',			'Contrato',					'Contrato',					'mv_ch6', 'C', 06, 0, 0, 'G', '',			'mv_par06',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '07', 'Ordem de Impressao ?',	'Ordem de Impressao ?',		'Ordem de Impressao ?',		'mv_ch7', 'N', 01, 0, 0, 'C', '',			'mv_par07',	'Contrato',		'',		'',	'ZZZZZZ',	'',	'Cliente',		'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)

FOr i:=1 to Len(aRegs)

	If !dbSeek(cPerg + aRegs[i,2])
		RecLock("SX1", .T.)

		FOr j:=1 to FCount()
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
±±ºFun‡„o    ³RUNREPOrT º AutOr ³ AP6 IDE            º Data ³  05/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunRepOrt(Cabec1, Cabec2, Titulo, nLin)

Local cQry 		:= ""
Local nOrdem

Private Contr_Ant     := Space(6)
Private MsFil_Ant 	  := Space(2)
Private _lImpContrato := .T.

// totalizadOres quebra filial/empresa
Private _nQtContEmp := 0, _nQtImovEmp := 0, _nAreaEmp  := 0, _nCustEmp :=0, _nVendEmp := 0, _nPartEmp := 0, _nSinEmp := 0, _nApropEmp := 0
Private _nQtContFil := 0, _nQtImovFil := 0, _nAreaFil  := 0, _nCustFil :=0, _nVendFil := 0, _nPartFil := 0, _nSinFil := 0, _nApropFil := 0
Private _nPartic    := 0, _nValSinal  := 0

//dbSelectArea(cString)
//dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento do primeiro registro e loop principal. Pode-se criar ³
//³ a logica da seguinte maneira: Posiciona-se na filial cOrrente e pro ³
//³ cessa enquanto a filial do registro fOr a filial cOrrente. POr exem ³
//³ plo, substitua o dbGoTop() e o While !EOF() abaixo pela sintaxe:    ³
//³                                                                     ³
//³ dbSeek(xFilial())                                                   ³
//³ While !EOF() .And. xFilial() == A1_FILIAL                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQry := "Select LEB.LEB_Filial, LEB.LEB_Propos, LEB.LEB_Contra, LEB.LEB_DtVend, LEB.LEB_Total,  "      
cQry += "A1.A1_Cod, A1.A1_Nome, LE8.LE8_Cod, LE8.LE8_Desc, LE8.LE8_Area, LE8.LE8_PartRe, LE8.LE8_Prefix, "
cQry += "LEC.LEC_ValOr, LEC.LEC_Peso "
cQry += "From " + RetSqlName("LEB") + " LEB, " + RetSqlName("LEC") + " LEC, " + RetSqlName("SA1") + " A1, "
cQry += "     " + RetSqlName("LE8") + " LE8 " 
cQry += "Where LEB.D_E_L_E_T_ <> '*' "
                           
//se chamou o relatOrio na filial 
If Substr(cNumEmp, 3, 2) <> "01" 
     cQry += "   And LEB.LEB_Filial = " + Substr(cNumEmp, 3, 2)
Else
     cQry += "   And LEB.LEB_Filial Between '" + mv_Par01 + "' And '" + mv_Par02 + "'"
Endif

If Len(Trim(DTOS(mv_Par03))) > 0 .Or. Len(Trim(DTOS(mv_Par04))) > 0
 	 cQry += "   And LEB.LEB_DtVend Between '" + DTOS(mv_Par03) + "' And '" + DTOS(mv_Par04) + "'"
Endif

If Len(Trim(mv_Par05)) > 0 .Or. Len(Trim(mv_Par06)) > 0
     cQry += "   And LEB.LEB_Contra Between '"   + mv_Par05 + "' And '" + mv_Par06 + "'"
Endif

cQry += "   And LEB.D_E_L_E_T_ <> '*' "

//so contratos gerados e ou encerrados
cQry += "   And LEB.LEB_Status in ('3', '5') "

cQry += "   And LEB.LEB_Loja = A1.A1_Loja "	
cQry += "   And LEB.LEB_Titula = A1.A1_Cod "	
cQry += "   And A1.D_E_L_E_T_ <> '*'"

cQry += "   And LEB.LEB_Filial = LEC.LEC_Filial "
cQry += "   And LEB.LEB_Propos = LEC.LEC_Propos "
cQry += "   And LEC.D_E_L_E_T_ <> '*' "

cQry += "   And LEC.LEC_Filial = LE8.LE8_Filial "
cQry += "   And LEC.LEC_Imovel = LE8.LE8_Cod "
	        
If mv_Par07 = 1
 	 cQry += " Order By LEB.LEB_Filial, LE8.LE8_Prefix, LEB.LEB_Contra " 
Else
	 cQry += " Order By LEB.LEB_Filial, LE8.LE8_Prefix, A1.A1_Nome, LEB.LEB_Contra "
Endif

//cQry := ChangeQuery(cQry)
SQL->(DbCloseArea())       // se ficou aberto p/ outro programa que foi cancelado
dbUseArea(.T., "TOPCONN", TCGENQRY(, , cQry), "SQL", .F., .T.)

SQL->(dbGoTop())
While !SQL->(EOF())
    
    IncRegua()

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Verifica o cancelamento pelo usuario...                             ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lAbOrtPrint
         @nLin,00 Psay "*** CANCELADO PELO OPERADOr ***"
         Exit  
    Endif

    _nPartic := 0
    
    //pego o custo de venda
    //rotina de custo está em desenvolvimento -20/07/2004

    //somar a participacao
    If !Empty(SQL->LE8_PartRe)
		
		LE7->(DbSetOrder(1))
		If LE7->(DbSeek(SQL->LEB_Filial + SQL->LE8_PartRe))
			While !LE7->(Eof()) .And. LE7->LE7_Grupo == SQL->LE8_PartRe
				_nPartic += LE7->LE7_Partic
    			LE7->(DbSkip())
			End
		Endif

	Endif
    
    //participação da filial            
    _nPartic := 100 - _nPartic
    
	//verifico se tem sinal
	cQry := "Select sum(E5.E5_CyPrinc + E5.E5_CyPrice) Sinal "
    cQry += " From " + RetSqlName("LF8") + " LF8, " + RetSqlName("LF7") + " LF7, " + RetSqlName("LFD") + " LFD, " 
    cQry += "      " + RetSqlName("SE5") + " E5 "    
    cQry += "Where LF8.LF8_Filial = '" + SQL->LEB_Filial + "'"
    cQry += "  And LF8.LF8_Propos = " + SQL->LEB_Propos
    cQry += "  And LF8.LF8_Tipo = LFD.LFD_Cod "
    cQry += "  And LFD.LFD_Tipo in ('E', 'S') "                      //so parcela de sinal e/ou entrada
    cQry += "  And LF8.LF8_Filial = LF7.LF7_Filial "
    cQry += "  And LF8.LF8_Propos = LF7.LF7_Propos "
    cQry += "  And LF8.LF8_Seq = Substr(LF7.LF7_CndPag, 1, 2) "
    cQry += "  And LF8.LF8_Tipo = Substr(LF7.LF7_CndPag, 3, 2) "    
    cQry += "  And LF7.LF7_Prefix = '" + SQL->LE8_Prefix + "'"
    cQry += "  And LF7.LF7_Status = 'F' "                            //so parcela recebida
    cQry += "  And E5.E5_Numero = '" + SQL->LEB_Contra + "'"
    cQry += "  And E5.E5_Prefixo = '" + SQL->LE8_Prefix + "'"
    cQry += "  And E5.E5_Parcela = LF7.LF7_Parcel " 
    cQry += "  And E5.E5_TipoDoc = 'VL' "                           //so valOr da parcela
    cQry += "  And nvl(E5.E5_CyEstOr, ' ') <> 'S' "                 //sem estOrno 
    
    //periodo de baixa igual a venda
	If Len(Trim(DTOS(mv_Par03))) > 0 .Or. Len(Trim(DTOS(mv_Par04))) > 0
		cQry += "   And E5.E5_Data Between '" + DTOS(mv_Par03) + "' And '" + DTOS(mv_Par04) + "'"
	Endif
	
    //cQry := ChangeQuery(cQry)
    dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRB", .F., .T.)
	
	TRB->(DbGoTop())                        
	
	_nValSinal := 0
	
	While !TRB->(Eof())
       //pego o custo apropriado da parcela
 	   //rotina de custo está em desenvolvimento -20/07/2004
       _nValSinal += TRB->Sinal
	    	
	   TRB->(DbSkip())
    
    End

	TRB->(DbCloseArea())

    // Coloque aqui a logica da impressao do seu programa...
    // Utilize Psay para saida na impressOra. POr exemplo:
    // @nLin,00 Psay SA1->A1_COD

    // verifico as quebras             

    // verifico a quebra de filial (Empreendimento)
	If MsFil_Ant <> SQL->LEB_FILIAL  
	     If MsFil_Ant <> "  "
              //Imprime Totais da Filial AnteriOr
              nLin := ImprTotalFil(nLin)        
         Endif
    
         nLin := Cabecalho(nLin)
    Endif

	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	DETAIL
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
    If nLin > 60  //Salto de Página. Neste caso o fOrmulario esta no fOrmato paisagem
    	 nLin := Cabecalho(nLin)
    Endif
    
    //verifico a quebra de contrato         
    If Contr_Ant <> SQL->LEB_Filial + SQL->LE8_Prefix + SQL->LEB_Contrat .Or. _lImpContrato
         @nLin,003 Psay Transform(SQL->A1_Cod, "@ 9,999")    // Codigo do CompradOr 
  	     @nLin,010 Psay Substr(SQL->A1_Nome, 1, 39)          // Nome do Titular                     
	     @nLin,050 Psay SQL->LEB_Contrat                  	  // Numero do Contrato
	     @nLin,058 Psay STOD(SQL->LEB_DtVend) 		          // Data da Venda
          
         //totalizo num de contratos
         _nQtContEmp += 1 	      
         _nQtContFil += 1
	     
	     _lImpContrato := .F.          

         Contr_Ant := SQL->LEB_Filial + SQL->LE8_Prefix + SQL->LEB_Contrat
         
    Endif

    @nLin,067 Psay SQL->LE8_Cod				                        				    	// Codigo do Imovel
    @nLin,080 Psay SQL->LE8_Desc                      	 	 						    	// Imovel 
    @nLin,111 Psay Transform(SQL->LE8_Area, 						"@E 9,999,999.99999")  	// Area do Imovel
                                                                                        	// Custo da Venda
    @nLin,146 Psay Transform(SQL->LEC_ValOr, 						"@E 999,999,999.99")  	// ValOr de Venda do Imovel
    @nLin,163 Psay Transform((SQL->LEC_ValOr * (_nPartic/100)), 	"@E 999,999,999.99")  	// Parte da Empresa
    @nLin,178 Psay Transform(_nPartic, 								"@E 999.99")  	     	// Percent. da Empresa
    
    If _nValSinal > 0 
         @nLin,187 Psay Transform((_nValSinal * (_nPartic/100)), 	"@E 999,999,999.99")  	// Sinal parte da empresa
    Endif
    
    nLin += 1 // Avanca a linha de impressao

    //Totalizacoes   -Empresa, Filial
    _nQtImovEmp += 1
    _nQtImovFil += 1
    
    _nAreaEmp += SQL->LE8_Area               
    _nAreaFil += SQL->LE8_Area

//  _nCustEmp += 
//  _nCustFil +=     

    _nVendEmp += SQL->LEC_ValOr
    _nVendFil += SQL->LEC_ValOr

    _nPartEmp += SQL->LEC_ValOr * (_nPartic/100)
    _nPartFil += SQL->LEC_ValOr * (_nPartic/100)    
    
    _nSinEmp +=  _nValSinal * (_nPartic/100)
    _nSinFil +=  _nValSinal * (_nPartic/100)
    
//  _nApropEmp += 
//  _nApropFil += 
    
    SQL->(dbSkip()) // Avanca o ponteiro do registro no arquivo

EndDo

If _nQtContFil <>_nQtContEmp .Or. _nQtImovFil <> _nQtImovEmp .Or. _nAreaFil <> _nAreaEmp
     nLin := ImprTotalFil(nLin)
     nLin += 1
Endif

If nLin > 60  //Salto de Página. Neste caso o fOrmulario esta no fOrmato paisagem
	 nLin := Cabecalho(nLin)
Endif

@nLin,003 Psay "-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
nLin += 1

@nLin,003 Psay "Total Geral: "     
@nLIn,033 Psay "Contratos -> " + Transform(_nQtContEmp, 	"@E 9,999")
@nLIn,063 Psay "Imoveis -> " + Transform(_nQtImovEmp, 		"@E 9,999")
@nLin,110 Psay Transform(_nAreaEmp, 						"@E 99,999,999.99999")  // Total Area dos Imoveis
@nLin,127 Psay Transform(_nCustEmp, 						"@E 9,999,999,999.99")  // Total Custo 
@nLin,144 Psay Transform(_nVendEmp, 						"@E 9,999,999,999.99")  // Total Venda 
@nLin,161 Psay Transform(_nPartEmp, 						"@E 9,999,999,999.99")  // Total Particip. da Empresa
@nLin,178 Psay Transform((_nPartEmp/_nVendEmp) * 100, 		"@E 999.99")         	// Percent. da Empresa  
@nLin,185 Psay Transform(_nSinEmp, 							"@E 9,999,999,999.99")  // Total de Sinal
@nLin,202 Psay Transform(_nApropEmp, 						"@E 9,999,999,999.99")  // Total de Apropriacao

nLin += 1
@nLin,003 Psay "-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"

SQL->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatOrio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciadOr de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
     dbCommitAll()
     
     SET PRINTER TO
     OurSpool(wnrel)

Endif

MS_FLUSH()

Return
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatOrio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Cabecalho(nLin)

  SM0->(dbSetOrder(1))

  If SM0->(DbSeek(Substr(cNumEmp, 1, 2) + SQL->LEB_Filial))
       Cabec4 := "Empreendimento: " + SM0->M0_NOMECOM + Space(21) + "Cidade: " + SM0->M0_CIDENT + Space(12) + "UF: " + SM0->M0_ESTENT

	   If nLin > 60                   
	        If Substr(cNumEmp, 3, 2) = "01"  .And. Trim(mv_Par01) <> Trim(mv_Par02)    
	             Cabec(Titulo, "", "", NomeProg, Tamanho, nTipo)
	             nLin := 6                                      
	 
	             @nLin,003 Psay Cabec4 
	             nLin += 2                                          
	        Else
	             Cabec(Titulo, Space((220-Len(Cabec4))/2) + Cabec4, "", NomeProg, Tamanho, nTipo)
	             nLin := 8                                      
	        Endif    
	   Else               
	        @nLin,003 Psay Cabec4 
	        nLin += 2                                            
	   Endif
       
       @nLin,003 Psay Cabec1
       nLin += 1
       @nLin,003 Psay Cabec2
       nLin += 1                                                                                                                                                                                                                             
       @nLin,003 Psay Cabec3
       nLin += 1        
  Endif
         
  MSFil_Ant := SQL->LEB_Filial

Return nLin


//-----------------------------------------------------------------------------//


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao Totais na quebra da Filial                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÙ
Static Function ImprTotalFil(nLin)
  If nLin > 60  //Salto de Página. Neste caso o fOrmulario esta no fOrmato paisagem
       nLin := Cabecalho(nLin)
  Endif
  
  @nLin,110 Psay "---------------- ---------------- ---------------- ---------------- ------ ---------------- ----------------"
  nLin += 1

  @nLin,003 Psay "Total do Empreendimento: "     
  @nLIn,033 Psay "Contratos -> " + Transform(_nQtContFil, 	"@E 9,999")        		// Total de Contratos
  @nLIn,063 Psay "Imoveis -> " + Transform(_nQtImovFil, 	"@E 9,999")		      	// Total de Imoveis
  @nLin,110 Psay Transform(_nAreaFil, 						"@E 99,999,999.99999")  // Total Area dos Imoveis
  @nLin,127 Psay Transform(_nCustFil, 						"@E 9,999,999,999.99")  // Total Custo 
  @nLin,144 Psay Transform(_nVendFil, 						"@E 9,999,999,999.99")  // Total Venda 
  @nLin,161 Psay Transform(_nPartFil, 						"@E 9,999,999,999.99") 	// Total Particip. da Empresa
  @nLin,178 Psay Transform((_nPartFil/_nVendFil)*100, 		"@E 999.99")           	// Percent. da Empresa  
  @nLin,185 Psay Transform(_nSinFil, 						"@E 9,999,999,999.99")  // Total de Sinal
  @nLin,202 Psay Transform(_nApropFil, 						"@E 9,999,999,999.99")  // Total de Apropriacao  
  
  nLin += 2
              
  _nQtContFil := 0
  _nQtImovFil := 0
  _nAreaFil   :=0
  _nCustFil   := 0
  _nVendFil   := 0
  _nPartFil   := 0              
  _nSinFil    :=  0
  _nApropFil  := 0  
	  
  _lImpContrato := .T.

Return nLin
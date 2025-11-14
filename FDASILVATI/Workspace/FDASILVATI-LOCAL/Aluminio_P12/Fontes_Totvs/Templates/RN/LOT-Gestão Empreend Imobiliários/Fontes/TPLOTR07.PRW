#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR07  º Autor	    ³ Ricardo Beraldo       º Data ³  20/01/04   º±±
±±º		     ³		    º Alteracao ³ Wanderley V. Carvalho º Data ³  23/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Saldo de Contas ja Recebidos.                        º±±
±±º          ³                                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/         

Template Function CYINVR07

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Recebimentos"
Local aOrd 			:= {}

Private Titulo     	:= "Recebimentos"
Private nLin       	:= 80
Private Cabec4      := ""
Private Cabec5      := ""
Private Cabec6      := "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
Private lAbortPrint := .F.
Private Limite      := 80
Private Tamanho     := "G"
Private NomeProg    := "CYINVR07" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private m_Pag       := 1
Private wnRel       := "CYINVR07" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString 	:= "SE1"
Private cPerg 		:= "INV07M"

Private _Marg        	:= 0
Private _cBAIXA			:= "'VL/BA/V2/D2/CP/LJ'"
Private _cSQLBAIXA		:= "'VL','BA','V2','D2','CP','LJ'"
Private _cESTORNO		:= "'ES'"
Private _cSQLESTORNO	:= ",'ES'"
Private Cabec1          := ""
Private Cabec2          := ""
Private Cabec3          := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()

If Pergunte(cPerg, .T.)

    If Substr(cNumEmp, 3, 2) <> "01"        
         // Qdo pede o relatorio na filial, nao tem opcao Filial De?, Filial Ate?, 
         // nao temsentido. Entao sao apenas 6 variaveis de parametros. Nao sei pq 
         // gravar o nome das variaveis(mv_Par01, mv_Par02...) na tabela SX1 se so 
         // retorna na ordem e a partir da variavel 01, entao:
         mv_Par08 = mv_Par06
         mv_Par07 = mv_Par05
         mv_Par06 = mv_Par04
         mv_Par05 = mv_Par03         
         mv_Par04 = mv_Par02
         mv_Par03 = mv_Par01
         mv_Par02 := Substr(cNumEmp, 3, 2)
         mv_Par01 := Substr(cNumEmp, 3, 2)
    Endif

	If mv_Par08 = 1
		Titulo 	:= Titulo + "  [Analitico]"                                   
	    _Marg 	:= 0
	    Cabec1      := 	"                                                   Nº            Data     Data     Data              Valor             CM                    CM Price            CM                       Juros                        Valor"
	    Cabec2      := 	"Codigo Nome                                  Pre Contr. Par TD  Emissao  Vencto    Pagto         Principal      Principal         Price    Apropriado        Atraso         Multa       de Mora      Desconto       Recebido"
	    Cabec3		:=	"------ ------------------------------------- --- ------ --- -- -------- -------- --------   -------------- -------------- ------------- ------------- ------------- ------------- ------------- ------------- --------------"
		//    				     XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX XXXXXX XXX XX XXXXXXXX XXXXXXXX XXXXXXXX   XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXXX
		//                                 0         0         0         0         0         0         0         0         0         1         1         1         1         1         1         1         1         1         1         2         2
		//                                 1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1
		//                       0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	Else                                                                      
		Titulo 	:= Titulo + "  [Sintetico]"                                   
		_Marg 	:= 18
	    Cabec1      := 	"                                                   Nº            Valor             CM                    CM Price            CM                       Juros                        Valor"
	    Cabec2      := 	"Codigo Nome                                  Pre Contr.      Principal      Principal         Price    Apropriado        Atraso         Multa       de Mora      Desconto       Recebido"
	    Cabec3		:=	"------ ------------------------------------- --- ------ -------------- -------------- ------------- ------------- ------------- ------------- ------------- ------------- --------------"
	    //    				     XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX XXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX XXXXXXXXXXXXX
		//                                 0         0         0         0         0         0         0         0         0         1         1         1         1         1         1         1         1         1         
		//                                 1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         
		//                       012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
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
    
    Titulo += " Periodo: " + DTOC(mv_Par03) + " a " + DTOC(mv_Par04) 
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| RunReport(Cabec1, Cabec2, Titulo, nLin) }, Substr(Titulo, 1, 41) )       

Endif
	
Return	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
VERIFICA AS PERGUNTAS INCLUINDO-AS CASO NAO EXISTAM		
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()
Local i,j
Local _sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)

aRegs:={}

If Substr(cNumEmp, 3, 2) = "01" 
     aAdd(aRegs, {cPerg, '01', 'Filial De  ?',		'Filial De  ?',				'Filial De  ?',				'mv_ch1', 'C', 02, 0, 0, 'G', '',			'mv_par01',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
     aAdd(aRegs, {cPerg, '02', 'Filial Ate ?',		'Filial Ate ?',				'Filial Ate ?',				'mv_ch2', 'C', 02, 0, 0, 'G', 'naovazio',	'mv_par02',	'',				'',		'',	'ZZ',	'	',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
Else
     cPerg 	    := "INV07F"     
Endif

aAdd(aRegs, {cPerg, '03', 'Dt.Recebimento De  ?', 	'Dt.Recebimento De  ?',		'Dt.Recebimento De  ?',		'mv_ch3', 'D', 08, 0, 0, 'G', '',			'mv_par03', '',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''} )
aAdd(aRegs, {cPerg, '04', 'Dt.Recebimento Ate ?', 	'Dt.Recebimento Ate ?',		'Dt.Recebimento Ate ?',		'mv_ch4', 'D', 08, 0, 0, 'G', '',			'mv_par04', '',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''} )
aAdd(aRegs, {cPerg, '05', 'Contrato De  ?',			'Contrato',					'Contrato',					'mv_ch5', 'C', 06, 0, 0, 'G', '',			'mv_par05',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '06', 'Contrato Ate ?',			'Contrato',					'Contrato',					'mv_ch6', 'C', 06, 0, 0, 'G', '',			'mv_par06',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '07', 'Ordem de Impressao ?',	'Ordem de Impressao ?',		'Ordem de Impressao ?',		'mv_ch7', 'N', 01, 0, 0, 'C', '',			'mv_par07',	'Contrato',		'',		'',	'ZZZZZZ',	'',	'Cliente',		'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '08', 'Analitico/Sintetico ?',	'Analitico/Sintetico ?',	'Analitico/Sintetico ?',	'mv_ch8', 'N', 01, 0, 0, 'C', '',			'mv_par08',	'Analitico',	'',		'',	''		,	'',	'Sintetico',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)

For i:=1 to Len(aRegs)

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

Static Function RunReport(Cabec1, Cabec2, Titulo, nLin)

Local cQry := ""

Private _nFiCYPRINC := 0, _nFiCYCMP := 0, _nFiCYPRICE := 0, _nFiCYCMJ := 0, _nFiCYCMATR := 0, _nFiVLMULTA := 0, _nFiVLJUROS := 0, _nFiVLDESCO := 0, _nFiVALOR := 0
Private _nBaCYPRINC := 0, _nBaCYCMP := 0, _nBaCYPRICE := 0, _nBaCYCMJ := 0, _nBaCYCMATR := 0, _nBaVLMULTA := 0, _nBaVLJUROS := 0, _nBaVLDESCO := 0, _nBaVALOR := 0
Private _nCoCYPRINC := 0, _nCoCYCMP := 0, _nCoCYPRICE := 0, _nCoCYCMJ := 0, _nCoCYCMATR := 0, _nCoVLMULTA := 0, _nCoVLJUROS := 0, _nCoVLDESCO := 0, _nCoVALOR := 0
Private _nPaCYPRINC := 0, _nPaCYCMP := 0, _nPaCYPRICE := 0, _nPaCYCMJ := 0, _nPaCYCMATR := 0, _nPaVLMULTA := 0, _nPaVLJUROS := 0, _nPaVLDESCO := 0, _nPaVALOR := 0
Private _nGeCYPRINC := 0, _nGeCYCMP := 0, _nGeCYPRICE := 0, _nGeCYCMJ := 0, _nGeCYCMATR := 0, _nGeVLMULTA := 0, _nGeVLJUROS := 0, _nGeVLDESCO := 0, _nGeVALOR := 0

Private MSFIL_Ant 		:= Space(2)
Private BANCO_Ant  		:= Space(3)
Private CONTRATO_Ant 	:= Space(9)
Private PARCELA_Ant 	:= Space(3)
Private _nQtdParc		:= 0
Private _nQtdCont		:= 0
Private _lImpContrato 	:= .T.

//dbSelectArea(cString)
//dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(RecCount())

cQry := "Select E1.E1_MsFil, E1.E1_Prefixo ,E1.E1_Num, E1.E1_Parcela, E1.E1_Cliente, E1.E1_Emissao, E1.E1_Vencto, "      
cQry += "E1.E1_Valor, E1.E1_Saldo, E1.E1_CyCmp, E1.E1_CyCcmp, E1.E1_CyPrice, E1.E1_CyCmj, E1.E1_CyCcmj, "      
cQry += "E1.E1_CyCmfp, E1.E1_CyCcmfp, E1.E1_CyCmfj, E1.E1_CyCcmfj, "

cQry += "E5.E5_Filial, E5.E5_Data, E5.E5_Valor, E5.E5_TipoDoc, E5.E5_Situaca, E5.E5_Seq, E5.E5_Banco, E5.E5_Agencia, E5.E5_Conta, "
cQry += "E5.E5_VlJuros, E5.E5_VlMulta, E5.E5_VlDesco, E5.E5_CyPrinc, E5.E5_CyPrice, E5.E5_CyAcres, E5.E5_CyCmatr, " 
cQry += "E5.E5_CyCmp, E5.E5_CyCmj, E5.E5_CyCmfp, E5.E5_CyCmfj, E5.E5_CyEstor, "	
cQry += "A1.A1_Cod, A1.A1_Nome "      
	
cQry += "From  " + RetSqlName("SE1") + " E1, " + RetSqlName("SE5") + " E5, " + RetSqlName("SA1") + " A1 "
cQry += "Where E1.D_E_L_E_T_ <> '*'"

//se chamou o relatorio na filial 
If Substr(cNumEmp, 3, 2) <> "01" 
     cQry += "   And E1.E1_MsFil = " + Substr(cNumEmp, 3, 2)
Else
     cQry += "   And E1.E1_MsFil Between '" + mv_Par01 + "' And '" + mv_Par02 + "' "
Endif

If Len(Trim(mv_Par05)) > 0 .Or. Len(Trim(mv_Par06)) > 0
     cQry += "  And E1.E1_Num Between '"   + mv_Par05 + "' And '" + mv_Par06 + "' "
Endif     

cQry += "  And E5.E5_Prefixo = E1.E1_Prefixo "
cQry += "  And E5.E5_Numero  = E1.E1_Num "
cQry += "  And E5.E5_Parcela = E1.E1_Parcela "
cQry += "  And E5.E5_CliFor  = E1.E1_Cliente "
cQry += "  And E5.E5_Loja    = E1.E1_Loja "  
	        
If Len(Trim(DTOS(mv_Par03))) > 0 .Or. Len(Trim(DTOS(mv_Par04))) > 0
	cQry += "  And E5.E5_Data Between '" + DTOS(mv_Par03) + "'  And '" + DTOS(mv_Par04) + "' "
Endif
	
cQry += "  And E5.E5_TipoDoc in (" + _cSQLBAIXA + _cSQLESTORNO + ") "

cQry += "  And A1.D_E_L_E_T_ <> '*'"
cQry += "  And A1.A1_Cod  = E1.E1_Cliente " 
cQry += "  And A1.A1_Loja = E1.E1_Loja "

If mv_Par07 = 1
	cQry += "Order by E1.E1_MsFil, E5.E5_Banco, E1.E1_Prefixo, E1.E1_Num, E1.E1_Vencto, E5.E5_Seq, E5.E5_Data "
Else
	cQry += "Order by E1.E1_MsFil, E5.E5_Banco, A1.A1_Nome, E1.E1_Prefixo, E1.E1_Num, E1.E1_Vencto, E5.E5_Seq, E5.E5_Data "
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
   	If lAbortPrint
      	 @nLin,00 Psay "*** CANCELADO PELO OPERADOR ***"
      	 Exit
   	Endif

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio. . .                            ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nLin > 60    // Salto de Página. Neste caso o formulario tem 66 linhas...
    	 nLin := Cabecalho(nLin, Titulo)
    Endif

   	// Coloque aqui a logica da impressao do seu programa...
   	// Utilize Psay para saida na impressora. Por exemplo:
   	// @nLin,00 Psay SA1->A1_COD
    
	// Quebra por FILIAL	
	If MSFIL_Ant <> SQL->E1_MSFIL 
	     If MsFil_Ant <> "  "
              nLin := ImprTotalBco(nLin)	      
              nLin := ImprTotalFil(nLin)
              nLin := Cabecalho(nLin)
         Endif	     
	Endif

	// Quebra por BANCO
    If BANCO_Ant <> SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E5_BANCO
         nLin := ImprTotalBco(nLin)
         nLin := Cabecalho(nLin)
    Endif
    
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	BEFORE
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
    // Quebra por CONTRATO
    If CONTRATO_Ant <> SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E5_BANCO + SQL->E1_NUM + SQL->A1_NOME + SQL->A1_COD .Or. _lImpContrato
		 If mv_Par08 = 1
		      nLin += 1
		 Endif
		 
		 @nLin,000+_Marg Psay SQL->A1_COD
		 @nLin,007+_Marg Psay Substr(SQL->A1_NOME, 1, 37)                     
		 @nLin,045+_Marg Psay SQL->E1_PREFIXO
		 @nLin,049+_Marg Psay SQL->E1_NUM    
		 
         _lImpContrato := .F.
	Endif

	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	DETAIL
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_Par08 = 1		// Analitico
  	     @nLin,056+_Marg Psay SQL->E1_PARCELA	
		 @nLin,060+_Marg Psay SQL->E5_TIPODOC	
		 @nLin,063+_Marg Psay STOD(SQL->E1_EMISSAO)
		 @nLin,072+_Marg Psay STOD(SQL->E1_VENCTO)
		 @nLin,081+_Marg Psay STOD(SQL->E5_DATA)
		 @nLin,092-_Marg Psay Transform(SQL->E5_CYPRINC,					"@E 999,999,999.99")	// Valor do Principal
		 @nLin,107-_Marg Psay Transform(SQL->E5_CYCMP + SQL->E5_CYCMFP,	"@E 999,999,999.99")	// CM do Principal
		 @nLin,121-_Marg Psay Transform(SQL->E5_CYPRICE,					"@E 999,999,999.99")	// Valor da Price
		 @nLin,135-_Marg Psay Transform(SQL->E5_CYCMJ + SQL->E5_CYCMFJ,	"@E 999,999,999.99")	// CM da Price
		 @nLin,149-_Marg Psay Transform(SQL->E5_CYCMATR,					"@E 999,999,999.99")	// CM de Atraso
		 @nLin,163-_Marg Psay Transform(SQL->E5_VLMULTA-SQL->E5_CYCMATR,	"@E 999,999,999.99")	// Multa (subtrai o E5_CYCMATR pq esta embutido no E5_MULTA o valor da CM de Atraso
		 @nLin,177-_Marg Psay Transform(SQL->E5_VLJUROS-SQL->E5_CYACRES,	"@E 999,999,999.99")	// Juros (subtrai o E5_CYACRES pq esta embutido no E5_JUROS o valor das Correcoes Monetarias
		 @nLin,191-_Marg Psay Transform(SQL->E5_VLDESCO,					"@E 999,999,999.99")	// Desconto
		 @nLin,206-_Marg Psay Transform(SQL->E5_VALOR,						"@E 999,999,999.99")	// ValRec
 	     nLin += 1        
    Endif
	
	// Totalizadores Filial, Banco, Contrato e Parcela
	If SQL->E5_TIPODOC $ &(_cBAIXA)
		_nGeCYPRINC   	+= SQL->E5_CYPRINC 
		_nFiCYPRINC   	+= SQL->E5_CYPRINC 
		_nBaCYPRINC   	+= SQL->E5_CYPRINC 
		_nCoCYPRINC   	+= SQL->E5_CYPRINC 
		_nPaCYPRINC   	+= SQL->E5_CYPRINC 
		
		_nGeCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP		
		_nFiCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nBaCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nCoCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nPaCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
   		
		_nGeCYPRICE 	+= SQL->E5_CYPRICE
		_nFiCYPRICE 	+= SQL->E5_CYPRICE
		_nBaCYPRICE 	+= SQL->E5_CYPRICE
		_nCoCYPRICE 	+= SQL->E5_CYPRICE
		_nPaCYPRICE 	+= SQL->E5_CYPRICE

		_nGeCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ		
		_nFiCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nBaCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nCoCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nPaCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		
		_nGeCYCMATR		+= SQL->E5_CYCMATR
		_nFiCYCMATR		+= SQL->E5_CYCMATR
		_nBaCYCMATR		+= SQL->E5_CYCMATR
		_nCoCYCMATR		+= SQL->E5_CYCMATR
		_nPaCYCMATR		+= SQL->E5_CYCMATR
		
		If Len(Trim(SQL->E5_CYESTOR)) = 0  
			_nGeVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nFiVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nBaVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nCoVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nPaVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR

			_nGeVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES										
			_nFiVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES
			_nBaVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES
			_nCoVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES
			_nPaVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES

			_nGeVLDESCO		+= SQL->E5_VLDESCO			
			_nFiVLDESCO		+= SQL->E5_VLDESCO
			_nBaVLDESCO		+= SQL->E5_VLDESCO
			_nCoVLDESCO		+= SQL->E5_VLDESCO
			_nPaVLDESCO		+= SQL->E5_VLDESCO
		Endif
    
    	_nGeVALOR		+= SQL->E5_VALOR
		_nFiVALOR		+= SQL->E5_VALOR
		_nBaVALOR		+= SQL->E5_VALOR
		_nCoVALOR		+= SQL->E5_VALOR
		_nPaVALOR		+= SQL->E5_VALOR
   	ElseIf SQL->E5_TIPODOC $ &(_cESTORNO)
		_nGeCYPRINC   	-= SQL->E5_CYPRINC 
		_nFiCYPRINC   	-= SQL->E5_CYPRINC 
		_nBaCYPRINC   	-= SQL->E5_CYPRINC 
		_nCoCYPRINC   	-= SQL->E5_CYPRINC 
		_nPaCYPRINC   	-= SQL->E5_CYPRINC 
						
		_nGeCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nFiCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nBaCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nCoCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
	    _nPaCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
			
		_nGeCYPRICE 	-= SQL->E5_CYPRICE
		_nFiCYPRICE 	-= SQL->E5_CYPRICE
		_nBaCYPRICE 	-= SQL->E5_CYPRICE
		_nCoCYPRICE 	-= SQL->E5_CYPRICE
		_nPaCYPRICE 	-= SQL->E5_CYPRICE

		_nGeCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ						
		_nFiCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nBaCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nCoCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nPaCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
						
		_nGeCYCMATR		-= SQL->E5_CYCMATR
		_nFiCYCMATR		-= SQL->E5_CYCMATR
		_nBaCYCMATR		-= SQL->E5_CYCMATR
		_nCoCYCMATR		-= SQL->E5_CYCMATR
		_nPaCYCMATR		-= SQL->E5_CYCMATR

		_nGeVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR				
		_nFiVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR
		_nBaVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR
		_nCoVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR
		_nPaVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR

		_nGeVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES					
		_nFiVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES
		_nBaVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES
		_nCoVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES
		_nPaVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES

		_nGeVLDESCO		-= SQL->E5_VLDESCO				
		_nFiVLDESCO		-= SQL->E5_VLDESCO
		_nBaVLDESCO		-= SQL->E5_VLDESCO
		_nCoVLDESCO		-= SQL->E5_VLDESCO
		_nPaVLDESCO		-= SQL->E5_VLDESCO

		_nGeVALOR		-= SQL->E5_VALOR				
		_nFiVALOR		-= SQL->E5_VALOR   		
		_nBaVALOR		-= SQL->E5_VALOR
		_nCoVALOR		-= SQL->E5_VALOR
		_nPaVALOR		-= SQL->E5_VALOR
  	Endif
    
	_nQtdParc	 += 1
    _nQtdCont	 += 1	

	CONTRATO_Ant := SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E5_BANCO + SQL->E1_NUM + SQL->A1_NOME + SQL->A1_COD
	PARCELA_Ant  := SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E5_BANCO + SQL->E1_NUM + SQL->E1_PARCELA
   	
   	SQL->(dbSkip()) // Avanca o ponteiro do registro no arquivo

	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	AFTER
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
    
    // Quebra por PARCELA
    If PARCELA_Ant <> SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E5_BANCO + SQL->E1_NUM + SQL->E1_PARCELA
		If _nQtdParc > 1	// Imprime total de parcelas caso exista mais de um E5_TIPODOC para a mesma parcela
			If mv_Par08 = 1		// Analitico
			    @nLin,092-_Marg Psay "-------------- -------------- ------------- ------------- ------------- ------------- ------------- ------------- --------------"
			    nLin += 1	

				@nLin,072+_Marg Psay "Total da Parcela: "
				@nLin,092-_Marg Psay Transform(_nPaCYPRINC,		"@E 999,999,999.99")
				@nLin,107-_Marg Psay Transform(_nPaCYCMP,		"@E 999,999,999.99")
				@nLin,121-_Marg Psay Transform(_nPaCYPRICE,		"@E 999,999,999.99")
				@nLin,135-_Marg Psay Transform(_nPaCYCMJ,		"@E 999,999,999.99")
				@nLin,149-_Marg Psay Transform(_nPaCYCMATR,		"@E 999,999,999.99")
				@nLin,163-_Marg Psay Transform(_nPaVLMULTA,		"@E 999,999,999.99")
				@nLin,177-_Marg Psay Transform(_nPaVLJUROS,		"@E 999,999,999.99")
				@nLin,191-_Marg Psay Transform(_nPaVLDESCO,		"@E 999,999,999.99")
				@nLin,206-_Marg Psay Transform(_nPaVALOR,		"@E 999,999,999.99")
				nLin += 2        
			Endif
    	Endif
    	
		_nQtdParc	:= 0
	
		_nPaCYPRINC   	:= 0
		_nPaCYCMP		:= 0
		_nPaCYPRICE 	:= 0
		_nPaCYCMJ 		:= 0
		_nPaCYCMATR		:= 0
		_nPaVLMULTA		:= 0
		_nPaVLJUROS		:= 0
		_nPaVLDESCO		:= 0
		_nPaVALOR		:= 0
    Endif
	    
    // Quebra por CONTRATO
    If CONTRATO_Ant <> SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E5_BANCO + SQL->E1_NUM + SQL->A1_NOME + SQL->A1_COD
	    If nLin > 60    // Salto de Página. Neste caso o formulario tem 66 linhas...
	    	 nLin := Cabecalho(nLin)       
             
             @nLin,000+_Marg Psay Substr(Contrato_Ant, 56,  6)             
			 @nLin,007+_Marg Psay Substr(Contrato_Ant, 15, 37)                     
		     @nLin,045+_Marg Psay Substr(Contrato_Ant,  3,  3)
		     @nLin,049+_Marg Psay Substr(Contrato_Ant,  9,  6)
		 
             _lImpContrato := .F.     
    	 
	    Endif
			
		If mv_Par08 = 1		// Analitico
             If _nQtdCont > 1
			     @nLin,092-_Marg Psay "-------------- -------------- ------------- ------------- ------------- ------------- ------------- ------------- --------------"
  		         nLin += 1	
			     
			     @nLin,072+_Marg Psay "Total do Contrato: " 
			     @nLin,092-_Marg Psay Transform(_nCoCYPRINC,	"@E 999,999,999.99")
			     @nLin,107-_Marg Psay Transform(_nCoCYCMP,		"@E 999,999,999.99")
			     @nLin,121-_Marg Psay Transform(_nCoCYPRICE,	"@E 999,999,999.99")
			     @nLin,135-_Marg Psay Transform(_nCoCYCMJ,		"@E 999,999,999.99")
			     @nLin,149-_Marg Psay Transform(_nCoCYCMATR,	"@E 999,999,999.99")
			     @nLin,163-_Marg Psay Transform(_nCoVLMULTA,	"@E 999,999,999.99")
			     @nLin,177-_Marg Psay Transform(_nCoVLJUROS,	"@E 999,999,999.99")
			     @nLin,191-_Marg Psay Transform(_nCoVLDESCO,	"@E 999,999,999.99")
		 	     @nLin,206-_Marg Psay Transform(_nCoVALOR,		"@E 999,999,999.99")
			
			     nLin += 2		    
			 Endif    
		Else
			@nLin,092-_Marg Psay Transform(_nCoCYPRINC,		"@E 999,999,999.99")
			@nLin,107-_Marg Psay Transform(_nCoCYCMP,		"@E 999,999,999.99")
			@nLin,121-_Marg Psay Transform(_nCoCYPRICE,		"@E 999,999,999.99")
			@nLin,135-_Marg Psay Transform(_nCoCYCMJ,		"@E 999,999,999.99")
			@nLin,149-_Marg Psay Transform(_nCoCYCMATR,		"@E 999,999,999.99")
			@nLin,163-_Marg Psay Transform(_nCoVLMULTA,		"@E 999,999,999.99")
			@nLin,177-_Marg Psay Transform(_nCoVLJUROS,		"@E 999,999,999.99")
			@nLin,191-_Marg Psay Transform(_nCoVLDESCO,		"@E 999,999,999.99")
			@nLin,206-_Marg Psay Transform(_nCoVALOR,		"@E 999,999,999.99")
			nLin += 1
		Endif
		
		_nCoCYPRINC   	:= 0
		_nCoCYCMP		:= 0
		_nCoCYPRICE 	:= 0
		_nCoCYCMJ 		:= 0
		_nCoCYCMATR		:= 0
		_nCoVLMULTA		:= 0
		_nCoVLJUROS		:= 0
		_nCoVLDESCO		:= 0
		_nCoVALOR		:= 0

		_nPaCYPRINC   	:= 0
		_nPaCYCMP		:= 0
		_nPaCYPRICE 	:= 0
		_nPaCYCMJ 		:= 0
		_nPaCYCMATR		:= 0
		_nPaVLMULTA		:= 0
		_nPaVLJUROS		:= 0
		_nPaVLDESCO		:= 0
		_nPaVALOR		:= 0
		
		_nQtdParc		:= 0
		_nQtdCont		:= 0
		
    Endif
EndDo

If nLin > 60    // Salto de Página. Neste caso o formulario tem 66 linhas...
   	 nLin := Cabecalho(nLin)
Endif

nLin := ImprTotalBco(nLin)	      

If Substr(cNumEmp, 3, 2) = "01"  .And. Trim(mv_Par01) <> Trim(mv_Par02)    
     nLin := ImprTotalFil(nLin)
Endif

@nLin,000+_Marg Psay Substr(Cabec6, 1, Len(Cabec6) - _Marg*2)
nLin += 1
@nLin,000+_Marg Psay "Total Geral: "
@nLin,092-_Marg Psay Transform(_nGeCYPRINC,		"@E 999,999,999.99")
@nLin,107-_Marg Psay Transform(_nGeCYCMP,		"@E 999,999,999.99")
@nLin,121-_Marg Psay Transform(_nGeCYPRICE,		"@E 999,999,999.99")
@nLin,135-_Marg Psay Transform(_nGeCYCMJ,		"@E 999,999,999.99")
@nLin,149-_Marg Psay Transform(_nGeCYCMATR,		"@E 999,999,999.99")
@nLin,163-_Marg Psay Transform(_nGeVLMULTA,		"@E 999,999,999.99")
@nLin,177-_Marg Psay Transform(_nGeVLJUROS,		"@E 999,999,999.99")
@nLin,191-_Marg Psay Transform(_nGeVLDESCO,		"@E 999,999,999.99")
@nLin,206-_Marg Psay Transform(_nGeVALOR,		"@E 999,999,999.99")
nLin += 1
@nLin,000+_Marg Psay Substr(Cabec6, 1, Len(Cabec6) - _Marg*2)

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
  
  //Quebra por BANCO
  //Posiciona o SA6 (Bancos)
  DbSelectArea("SA6")
  DbSetOrder(1)
  
  If (DbSeek(SQL->E5_FILIAL + SQL->E5_BANCO + SQL->E5_AGENCIA + SQL->E5_CONTA, .T.))
       Cabec5 := "Banco: " + SA6->A6_Nome + Space(1) + "Agencia: " + SA6->A6_NomeAge + Space(1) + "Conta: " + SA6->A6_NumCon
  Else  
       Cabec5 := "Banco: " + SQL->E5_BANCO  + " -nao cadastrado. " + Space(10) + "Agencia: " + SQL->E5_AGENCIA  + Space(10) + "Conta: " + SQL->E5_CONTA
  Endif
  
  SM0->(dbSetOrder(1))

  If SM0->(DbSeek(Substr(cNumEmp, 1, 2) + SQL->E1_MSFIL))
       Cabec4 := "Empreendimento: " + SM0->M0_NOMECOM 
  
	   If nLin > 60                   
	        If Substr(cNumEmp, 3, 2) = "01"  .And. Trim(mv_Par01) <> Trim(mv_Par02)    
	             Cabec(Titulo, "", "", NomeProg, Tamanho, nTipo)
	             nLin := 6                                      
	 
	             @nLin,000+_Marg Psay Cabec4 + Space(10) + Cabec5   
	             nLin += 2                                          
	        Else
	             Cabec(Titulo, Space((220-Len(Cabec4))/2) + Cabec4, "",  NomeProg, Tamanho, nTipo)
	             nLin := 8           
	             @nLin,000+_Marg Psay Cabec5
	             nLin += 2
	        Endif    
	   Else 
 	        If Substr(cNumEmp, 3, 2) = "01"  .And. Trim(mv_Par01) <> Trim(mv_Par02)                  
	            @nLin,000+_Marg Psay Cabec4 + Space(10) + Cabec5   
	        Else
	            @nLin,000+_Marg Psay Cabec5   
	        Endif    
            nLin += 2                                            
	   Endif
       
       @nLin,000+_Marg Psay Cabec1
       nLin += 1
       @nLin,000+_Marg Psay Cabec2
       nLin += 1                                                                                                                                                                                                                             
       @nLin,000+_Marg Psay Cabec3
       nLin += 1        

  Endif
  
  MSFIL_Ant  := SQL->E1_MSFIL  
  BANCO_ANT	 := SQL->E1_MSFIL + SQL->E1_PREFIXO + SQL->E5_BANCO

  _lImpContrato := .T.
  
Return nLin

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//

Static Function ImprTotalBco(nLin)
  If nLin > 60    // Salto de Página. Neste caso o formulario esta no formato paisagem
       nLin := Cabecalho(nLin)    
  Endif
           
  @nLin,000+_Marg Psay Substr(Cabec6, 1, Len(Cabec6) - _Marg*2)
  nLin += 1	
  @nLin,000+_Marg Psay "Total do Banco: " 
  @nLin,092-_Marg Psay Transform(_nBaCYPRINC,	"@E 999,999,999.99")
  @nLin,107-_Marg Psay Transform(_nBaCYCMP,		"@E 999,999,999.99")
  @nLin,121-_Marg Psay Transform(_nBaCYPRICE,	"@E 999,999,999.99")
  @nLin,135-_Marg Psay Transform(_nBaCYCMJ,		"@E 999,999,999.99")
  @nLin,149-_Marg Psay Transform(_nBaCYCMATR,	"@E 999,999,999.99")
  @nLin,163-_Marg Psay Transform(_nBaVLMULTA,	"@E 999,999,999.99")
  @nLin,177-_Marg Psay Transform(_nBaVLJUROS,	"@E 999,999,999.99")
  @nLin,191-_Marg Psay Transform(_nBaVLDESCO,	"@E 999,999,999.99")
  @nLin,206-_Marg Psay Transform(_nBaVALOR,		"@E 999,999,999.99")

  nLin += 1
  @nLin,000+_Marg Psay Substr(Cabec6, 1, Len(Cabec6) - _Marg*2)
  nLin += 2
		
  _nBaCYPRINC   := 0
  _nCoCYPRINC   := 0
  _nPaCYPRINC   := 0
  
  _nBaCYCMP		:= 0
  _nCoCYCMP		:= 0
  _nPaCYCMP		:= 0
  
  _nBaCYPRICE 	:= 0
  _nCoCYPRICE 	:= 0
  _nPaCYPRICE 	:= 0
  
  _nBaCYCMJ 	:= 0
  _nCoCYCMJ 	:= 0
  _nPaCYCMJ 	:= 0
  
  _nBaCYCMATR	:= 0
  _nCoCYCMATR	:= 0
  _nPaCYCMATR	:= 0
  
  _nBaVLMULTA	:= 0
  _nCoVLMULTA	:= 0
  _nPaVLMULTA	:= 0
    
  _nBaVLJUROS	:= 0
  _nCoVLJUROS	:= 0
  _nPaVLJUROS	:= 0

  _nBaVLDESCO	:= 0
  _nCoVLDESCO	:= 0
  _nPaVLDESCO	:= 0

  _nBaVALOR		:= 0
  _nCoVALOR		:= 0
  _nPaVALOR		:= 0		

  _nQtdParc		:= 0

Return nLin                                                                      

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao Totais na quebra da Filial                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÙ
Static Function ImprTotalFil(nLin)
  If nLin > 60    // Salto de Página. Neste caso o formulario esta no formato paisagem
       nLin := Cabecalho(nLin)
  Endif
		
  @nLin,000+_Marg Psay Substr(Cabec6, 1, Len(Cabec6) - _Marg*2)
  nLin += 1	
  @nLin,000+_Marg Psay "Total do Empreendimento: " 
  @nLin,092-_Marg Psay Transform(_nFiCYPRINC,	"@E 999,999,999.99")
  @nLin,107-_Marg Psay Transform(_nFiCYCMP,		"@E 999,999,999.99")
  @nLin,121-_Marg Psay Transform(_nFiCYPRICE,	"@E 999,999,999.99")
  @nLin,135-_Marg Psay Transform(_nFiCYCMJ,		"@E 999,999,999.99")
  @nLin,149-_Marg Psay Transform(_nFiCYCMATR,	"@E 999,999,999.99")
  @nLin,163-_Marg Psay Transform(_nFiVLMULTA,	"@E 999,999,999.99")
  @nLin,177-_Marg Psay Transform(_nFiVLJUROS,	"@E 999,999,999.99")
  @nLin,191-_Marg Psay Transform(_nFiVLDESCO,	"@E 999,999,999.99")
  @nLin,206-_Marg Psay Transform(_nFiVALOR,		"@E 999,999,999.99")

  nLin += 1
  @nLin,000+_Marg Psay Substr(Cabec6, 1, Len(Cabec6) - _Marg*2)
  nLin += 2
		
  _nFiCYPRINC  	:= 0
  _nBaCYPRINC  	:= 0
  _nCoCYPRINC  	:= 0
  _nPaCYPRINC  	:= 0
						
  _nFiCYCMP		:= 0
  _nBaCYCMP		:= 0		
  _nCoCYCMP		:= 0
  _nPaCYCMP		:= 0
		
  _nFiCYPRICE 	:= 0
  _nBaCYPRICE 	:= 0
  _nCoCYPRICE 	:= 0
  _nPaCYPRICE 	:= 0
			
  _nFiCYCMJ 	:= 0
  _nBaCYCMJ 	:= 0		
  _nCoCYCMJ 	:= 0
  _nPaCYCMJ 	:= 0

  _nFiCYCMATR	:= 0
  _nBaCYCMATR	:= 0
  _nCoCYCMATR	:= 0
  _nPaCYCMATR	:= 0
	
  _nFiVLMULTA	:= 0
  _nBaVLMULTA	:= 0
  _nCoVLMULTA	:= 0
  _nPaVLMULTA	:= 0
		
  _nFiVLJUROS	:= 0
  _nBaVLJUROS	:= 0		
  _nCoVLJUROS	:= 0
  _nPaVLJUROS	:= 0
	
  _nFiVLDESCO	:= 0
  _nBaVLDESCO	:= 0
  _nCoVLDESCO	:= 0
  _nPaVLDESCO	:= 0
				
  _nFiVALOR		:= 0
  _nBaVALOR		:= 0
  _nCoVALOR		:= 0
  _nPaVALOR		:= 0		
		
  _nQtdParc		:= 0

Return nLin

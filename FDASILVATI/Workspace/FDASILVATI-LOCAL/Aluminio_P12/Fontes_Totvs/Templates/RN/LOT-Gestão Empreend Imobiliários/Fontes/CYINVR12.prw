#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR12  ³ Autor ³ Wanderley V.Carvalho ³ Data ³  15/07/04   º±±
±±º			 ³          ³       ³      Cia City        ³      ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Contratos Distratados                           º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7 IDE                         -Cia City                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function CYINVR12

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aOrd 			:= {}

Private cDesc1      := "Este programa tem como objetivo imprimir relatorio "
Private cDesc2      := "de acordo com os parametros informados pelo usuario."
Private cDesc3      := "Contratos Distratados no Periodo "
Private cPict       := ""

Private nLin        := 80
Private Titulo      := "Contratos Distratados"
Private Cabec1      := "                                                  Nº     Data      Data           Valor"
Private Cabec2      := "Codigo Comprador                               Contrato  Venda   Distrato    Distratado   Perc. Codigo       Imovel                                 Area m2"
Private Cabec3      := "------ --------------------------------------   ------  -------- -------- ------------- ------- ------------ ------------------------------ ---------------
//                      XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXX  XXXXXXXX XXXXXXXX 99,999,999.99 XXX,XXX XXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9,999,999.99999
//                                0         0         0         0         0         0         0         0         0         1         1         1         1         1         1         1         1    
//                                1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7    
//                      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234
Private Cabec4      := ""

Private lAbortPrint := .F.
Private Limite      := 80
Private Tamanho     := "G"
Private NomeProg    := "CYINVR12" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}       
Private nLastKey    := 0
Private m_Pag       := 1
Private wnRel       := "CYINVR12" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cPerg 	    := "INV12M"
Private cString 	:= "LEB"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()

If Pergunte(cPerg,.T.)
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

	Titulo += "   Periodo: " + DTOC(mv_Par03) + " a " + DTOC(mv_Par04) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| RunReport(Cabec1, Cabec2, Titulo, nLin) }, Substr(Titulo, 1, 20) )       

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
     cPerg 	    := "INV12F"     
Endif

aAdd(aRegs, {cPerg, '03', 'Dt.Distrato De  ?',		'Dt.Distrato De  ?',		'Dt.Distrato De  ?',		'mv_ch3', 'D', 08, 0, 0, 'G', '',			'mv_par03', '',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '04', 'Dt.Distrato Ate ?',		'Dt.Distrato Ate ?',		'Dt.Distrato Ate ?',		'mv_ch4', 'D', 08, 0, 0, 'G', '',			'mv_par04', '',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '05', 'Contrato De  ?',			'Contrato',					'Contrato',					'mv_ch5', 'C', 06, 0, 0, 'G', '',			'mv_par05',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '06', 'Contrato Ate ?',			'Contrato',					'Contrato',					'mv_ch6', 'C', 06, 0, 0, 'G', '',			'mv_par06',	'',				'',		'',	'',			'',	'',				'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)
aAdd(aRegs, {cPerg, '07', 'Ordem de Impressao ?',	'Ordem de Impressao ?',		'Ordem de Impressao ?',		'mv_ch7', 'N', 01, 0, 0, 'C', '',			'mv_par07',	'Contrato',		'',		'',	'ZZZZZZ',	'',	'Cliente',		'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	'',	''}	)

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
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  05/07/04   º±±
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

Local cQry	 	:= ""
Local nOrdem

Private Contr_Ant     := Space(6)
Private MsFil_Ant 	  := Space(2)
Private _lImpContrato := .T.

// totalizadores quebra filial/empresa
Private _nQtContEmp := 0, _nQtImovEmp := 0, _nTAreaEmp  := 0, _nTDistEmp := 0
Private _nQtContFil := 0, _nQtImovFil := 0, _nTAreaFil  := 0, _nTDistFil := 0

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

cQry := "Select LEB.LEB_Filial, LEB.LEB_Propos, LEB.LEB_Contra, LEB.LEB_DtVend, LEB.LEB_DtRene, LEB.LEB_VlrDis, "      
cQry += "LEB.LEB_PerDis, A1.A1_Cod, A1.A1_Nome, LE8.LE8_Prefix, LE8.LE8_Cod, LE8.LE8_Desc, LE8.LE8_Area "
cQry += "From " + RetSqlName("LEB") + " LEB, " + RetSqlName("LEC") + " LEC, " + RetSqlName("SA1") + " A1, "
cQry += "     " + RetSqlName("LE8") + " LE8 " 
cQry += "Where LEB.D_E_L_E_T_ <> '*' "
                           
//se chamou o relatorio na filial 
If Substr(cNumEmp, 3, 2) <> "01" 
     cQry += "   And LEB.LEB_Filial = " + Substr(cNumEmp, 3, 2)
Else //chamou p/ empresa matrix
     cQry += "   And LEB.LEB_Filial Between '" + mv_Par01 + "' And '" + mv_Par02 + "'"
Endif

If Len(Trim(DTOS(mv_Par03))) > 0 .Or. Len(Trim(DTOS(mv_Par04))) > 0
	 cQry += "   And LEB.LEB_DtRene Between '" + DTOS(mv_Par03) + "' And '" + DTOS(mv_Par04) + "'"
Endif

If Len(Trim(mv_Par05)) > 0 .Or. Len(Trim(mv_Par06)) > 0
     cQry += "   And LEB.LEB_Contra Between '"   + mv_Par05 + "' And '" + mv_Par06 + "'"
Endif
     
cQry += "   And LEB.D_E_L_E_T_ <> '*' "

//so contratos distratados
cQry += "   And LEB.LEB_Status = '6' "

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
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL", .F., .T.)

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

    // Coloque aqui a logica da impressao do seu programa...
    // Utilize Psay para saida na impressora. Por exemplo:
    // @nLin,00 Psay SA1->A1_COD

    // verifico as quebras             

    // verifico a quebra de filial (Empreendimento)
	If MsFil_Ant <> SQL->LEB_Filial
         If MsFil_Ant <> "  " 
              //Imprime Totais da Filial Anterior
              nLin := ImprTotalFil(nLin)
         Endif
         
         nLin := Cabecalho(nLin)
     Endif

	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	DETAIL
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
    If nLin > 60    // Salto de Página. Neste caso o formulario esta no formato paisagem
    	 nLin := Cabecalho(nLin)
    Endif
    
    //verifico a quebra de contrato         
    If Contr_Ant <> SQL->LEB_Filial + SQL->LE8_Prefix + SQL->LEB_Contrat .Or. _lImpContrato
         @nLin,030 Psay Transform(SQL->A1_Cod, 		"@ 9,999")    		// Codigo do Comprador 
  	     @nLin,037 Psay SQL->A1_NOME                         		    // Nome do Titular                     
	     @nLin,078 Psay SQL->LEB_Contrat                  	  		    // Numero do Contrato
	     @nLin,086 Psay STOD(SQL->LEB_DtVend) 		          			// Data da Venda
	     @nLin,095 Psay STOD(SQL->LEB_DtRene)         		  			// Data do Distrato
         @nLin,105 Psay Transform(SQL->LEB_VlrDis, "@E 9,999,999.99")  // Valor do Distrato
         @nLin,118 Psay Transform(SQL->LEB_PerDis, "@E 999.99")        // Percentual de Distrato          
         
         //totalizo num de contratos
         _nQtContEmp += 1 	      
         _nQtContFil += 1
    
         _nTDistEmp += SQL->LEB_VlrDis 
         _nTDistFil += SQL->LEB_VlrDis 
             
	     _lImpContrato := .F.          

         Contr_Ant := SQL->LEB_Filial + SQL->LE8_Prefix + SQL->LEB_Contrat
    Endif

    @nLin,126 Psay SQL->LE8_Cod				                         // Codigo do Imovel
    @nLin,139 Psay SQL->LE8_Desc                      	 	 		 // Imovel 
    @nLin,170 Psay Transform(SQL->LE8_Area, "@E 9,999,999.99999")   // Area do Imovel

    nLin += 1 // Avanca a linha de impressao

    //Ttalizadores -Empresa, Filial
    _nQtImovEmp += 1
    _nQtImovFil += 1
    
    _nTAreaEmp += SQL->LE8_Area    
    _nTAreaFil += SQL->LE8_Area  
    
    SQL->(dbSkip()) // Avanca o ponteiro do registro no arquivo

EndDo

If _nQtContFil <>_nQtContEmp .Or. _nQtImovFil <> _nQtImovEmp .Or. _nTAreaFil <> _nTAreaEmp  .Or. _nTDistFil <> _nTDistEmp
     nLin := ImprTotalFil(nLin)
     nLIn += 1
Endif

If nLin > 60    // Salto de Página. Neste caso o formulario esta no formato paisagem
	 nLin := Cabecalho(nLin)
Endif
         
@nLin,030 Psay "-----------------------------------------------------------------------------------------------------------------------------------------------------------"
nLin += 1

@nLin,030 Psay "Total Geral: "     
@nLIn,060 Psay "Contratos -> " + Transform(_nQtContEmp, 	"@E 9,999")        		// Total de Contratos
@nLin,104 Psay Transform(_nTDistEmp, 						"@E 99,999,999.99") 	// Total Distratado
@nLIn,139 Psay "Imoveis -> " + Transform(_nQtImovEmp, 		"@E 9,999")             // Total de Imoveis
@nLin,169 Psay Transform(_nTAreaEmp, 						"@E 99,999,999.99999")  // Total Area dos Imoveis

nLin += 1
@nLin,030 Psay "-----------------------------------------------------------------------------------------------------------------------------------------------------------"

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

  If SM0->(DbSeek(Substr(cNumEmp, 1, 2) + SQL->LEB_Filial))
       Cabec4 := "Empreendimento: " + SM0->M0_NOMECOM + Space(21) + "Cidade: " + SM0->M0_CIDENT + Space(12) + "UF: " + SM0->M0_ESTENT

	   If nLin > 60                   
	        If Substr(cNumEmp, 3, 2) = "01"  .And. Trim(mv_Par01) <> Trim(mv_Par02)    
	             Cabec(Titulo, "", "", NomeProg, Tamanho, nTipo)
	             nLin := 6                                      
	 
	             @nLin,030 Psay Cabec4 
	             nLin += 2                                          
	        Else
	             Cabec(Titulo, Space((220-Len(Cabec4))/2) + Cabec4, "", NomeProg, Tamanho, nTipo)
	             nLin := 8                                      
	        Endif    
	   Else               
	        @nLin,030 Psay Cabec4 
	        nLin += 2                                            
	   Endif
	  
       @nLin,030 Psay Cabec1
   	   nLin += 1
       @nLin,030 Psay Cabec2
   	   nLin += 1
       @nLin,030 Psay Cabec3
   	   nLin += 1        
  Endif

  MSFil_Ant := SQL->LEB_Filial 

Return nLin


//---------------------------------------------------------------------//


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao Totais na quebra da Filial                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÙ
Static Function ImprTotalFil(nLin)
  If nLin > 60    // Salto de Página. Neste caso o formulario esta no formato paisagem
       nLin := Cabecalho(nLin)
  Endif
  
  @nLin,104 Psay "-------------"
  @nLin,170 Psay "---------------"
  nLin += 1

  @nLin,030 Psay "Total do Empreendimento: "     
  @nLIn,060 Psay "Contratos -> " + Transform(_nQtContFil, 	"@E 9,999")        	    // Total de Contratos 
  @nLin,104 Psay Transform(_nTDistFil, 						"@E 99,999,999.99") 	// Total Distratado  
  @nLIn,139 Psay "Imoveis -> " + Transform(_nQtImovFil, 	"@E 9,999")		     	// Total de Imoveis
  @nLin,169 Psay Transform(_nTAreaFil, 						"@E 99,999,999.99999")  // Total Area dos Imoveis
		 
  nLin += 3
              
  _nQtContFil := 0
  _nQtImovFil := 0
  _nTDistFil:= 0
  _nTAreaFil :=0
              
  _lImpContrato := .T.

Return nLin
#INCLUDE "rwmake.ch"
# INCLUDE "TOPCONN.CH"
#Define ENTER CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUEST19  º Autor ³ Alberto            º Data ³  02/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio saldo material de embalagem                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEST19


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Saldo Material de Embalagem"
Local cPict          := ""
Local titulo       := "Saldo Material de Embalagem"
Local nLin         := 80

Local Cabec1       := "Produto         Descricao                                          Cliente Loja Nome                           Localizacao        Saldo"
Local Cabec2       := ""
//                     XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXX  XX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXX         999,999,999,99
//                     0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
//                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local imprime        := .T.
Private aOrd         := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 220
Private tamanho          := "G"
Private nomeprog         := "ALUEST19" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private _cPerg       := "ALUEST19"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUEST19" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "PBY"

dbSelectArea("PBY")
dbSetOrder(1)

//Cria Perguntas no SX1
ValidPerg() 
//Carrega Perguntas
Pergunte(_cPerg,.F.)
//Verifica se tem o Excel Instalado
If mv_par07 ==1
	If !ApOleClient("MSExcel")
	   ApMsgInfo("Microsoft Excel não instalado! Tente novamente...",FunName()) 
	   Return
	EndIf    
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,_cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  02/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local nOrdem

_aExcel		:= {}

_cQuery := " SELECT * "+ENTER
_cQuery += " FROM " +RETSQLNAME("PBY")+ " PBY "+ENTER
_cQuery += " WHERE PBY_FILIAL ='"+xFilial("PBY")+"'" + ENTER
_cQuery += " AND PBY.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND PBY_A_COD  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + ENTER
_cQuery += " AND PBY_A_CLI  BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' " + ENTER
_cQuery += " AND PBY_A_LJ   BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + ENTER
_cQuery += " ORDER BY PBY_A_COD,PBY_A_CLI,PBY_A_LJ,PBY_A_LOCA" +ENTER

MEMOWRITE("C:\TEMP\REL_ALBERTO.SQL",_cQuery)
//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...
If Select('QUERY') > 0
	QUERY->(DbCloseArea())  	
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")

If mv_par07 ==1
	AAdd(_aExcel, {"Produto", "Descricao", "Cliente", "Loja","Nome","Localizacao","Saldo"} )
Endif

_nTotal := 0
_aTotGer:={}

//_cQuebra:= QUERY->PBY_A_CLI+QUERY->PBY_A_LJ+QUERY->PBY_A_COD
_cQuebra:= QUERY->PBY_A_COD
DbSelectArea("QUERY")  
//Gravando Itens no Arquivo CSV
While QUERY->(!Eof())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   If _cQuebra <> QUERY->PBY_A_COD
	    @nLin,16 PSAY "Total"
	    @nLin,119 PSAY _nTotal  PICTURE "@E 999,999,999,999.99"
	    nLin := nLin + 2 // Avanca a linha de impressao
		_cQuebra:= QUERY->PBY_A_COD
		_nTotal:=0
   Endif

    @nLin,00 PSAY QUERY->PBY_A_COD
    _cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+QUERY->PBY_A_COD,1,"")     
    @nLin,16 PSAY _cDesc
    @nLin,67 PSAY QUERY->PBY_A_CLI
    @nLin,75 PSAY QUERY->PBY_A_LJ
    _cNome := GetAdvFVal("SA1","A1_NREDUZ",XFILIAL("SA1")+QUERY->PBY_A_CLI+QUERY->PBY_A_LJ,1,"")     
    @nLin,80 PSAY _cNome
    @nLin,111 PSAY QUERY->PBY_A_LOCA
    _cLoca := GetAdvFVal("SX5","X5_DESCRI",XFILIAL("SX5")+"ZP"+QUERY->PBY_A_LOCA,1,"")     
    @nLin,113 PSAY _cLoca
    @nLin,124 PSAY QUERY->PBY_A_SALDO  PICTURE "@E 999,999,999.99"

	If mv_par07 ==1
		AAdd(_aExcel, {"'"+QUERY->PBY_A_COD,_cDesc,"'"+QUERY->PBY_A_CLI,"'"+QUERY->PBY_A_LJ,_cNome,QUERY->PBY_A_LOCA+"-"+_cLoca,QUERY->PBY_A_SALDO} )
	Endif

    _nTotal += QUERY->PBY_A_SALDO
    nLin := nLin + 1 // Avanca a linha de impressao

	nPos:= ascan(_aTotGer,{|x| x[1]==QUERY->PBY_A_COD})
	If  nPos==0
		AADD(_aTotGer,{QUERY->PBY_A_COD,_cDesc,QUERY->PBY_A_SALDO})
	Else
		_aTotGer[nPos,3]+=QUERY->PBY_A_SALDO
	EndIf 

   dbSkip() // Avanca o ponteiro do registro no arquivo
EndDo

@nLin,16 PSAY "Total"
@nLin,119 PSAY _nTotal  PICTURE "@E 999,999,999,999.99"

nLin := nLin + 2 
@nLin,00 PSAY "Total Geral"
nLin := nLin + 1

For nX:=1 to Len(_aTotGer)
    @nLin,00 PSAY _aTotGer[nx,1]
    @nLin,16 PSAY _aTotGer[nx,2]
	@nLin,119 PSAY _aTotGer[nx,3]  PICTURE "@E 999,999,999,999.99"
	nLin := nLin + 1
Next

If mv_par07 ==1
	DlgToExcel({ {"ARRAY", "Saldo Material de Embalagem", {}, _aExcel} }) 
Endif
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
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | ValidPerg³AUTOR: ³Alberto                ³DATA: ³ 15/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Cria grupo de perguntas no SX1 para compatibilziar com     ³±±
±±³          ³ qualquer ambiente ou versao do sistema.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               |        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function ValidPerg()
Local _sAlias:=Alias()
Local _aRegs := {}
Local _nI,_nJ
	dbSelectArea("SX1")
	dbSetOrder(1)
	_cPerg := PADR(_cPerg,10)
		// Grupo/Ordem/Pergunta/Perg.Spa/Perg.Eng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSpa01/DefEng01/Cnt01/Var02/Def02/DefSpa02/DefEng02/Cnt02/Var03/Def03/DefSpa03/DefEng03/Cnt03/Var04/Def04/DefSpa04/DefEng04/Cnt04/Var05/Def05/DefSpa05/DefEng05/Cnt05/F3/PYME/GRPSXG/HELP/PICTURE/IDFIL
		aAdd(_aRegs,{_cPerg,"01","Cod.Mat.Embalagem de?","","","mv_ch1","C", 15,0,0,"G","","MV_PAR01","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
		aAdd(_aRegs,{_cPerg,"02","Cod.Mat.Embalagem ate?"    ,"","","mv_ch2","C", 15,0,0,"G","","MV_PAR02","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
		aAdd(_aRegs,{_cPerg,"03","Do Cliente?"	    ,"","","mv_ch3","C", 6,0,0,"G","","MV_PAR03","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SA1","","","","",""})
		aAdd(_aRegs,{_cPerg,"04","Ate o Cliente?"  ,"","","mv_ch4","C", 6,0,0,"G","","MV_PAR04","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SA1","","","","",""})
		aAdd(_aRegs,{_cPerg,"05","Da Loja?"			,"","","mv_ch5","C", 2,0,0,"G","" ,"MV_PAR05","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"06","Ate a Loja?"	    ,"","","mv_ch6","C", 2,0,0,"G","" ,"MV_PAR06","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})		
		aAdd(_aRegs,{_cPerg,"07","Gera planilha Excel?"			,"","","mv_ch7","N", 1,0,0,"C","" ,"MV_PAR07","Sim",""		,""		,""		,"","Nao"	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
//		aAdd(_aRegs,{_cPerg,"07","Nome do Arquivo Excel?"  ,"","","mv_ch7","C", 20,0,0,"G","","MV_PAR07","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
	For _nI:=1 to Len(_aRegs)
		If !dbSeek(_cPerg+_aRegs[_nI,2])
			RecLock("SX1",.T.)
			For _nJ:=1 to FCount()
				If _nJ <= Len(_aRegs[_nI])
					FieldPut(_nJ,_aRegs[_nI,_nJ])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	
	dbSelectArea(_sAlias)

Return  


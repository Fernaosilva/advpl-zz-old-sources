#INCLUDE "rwmake.ch"
# INCLUDE "TOPCONN.CH"
#Define ENTER CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUEST20  º Autor ³ Alberto            º Data ³  02/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio movimento material de embalagem                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEST20


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Movimento  Material de Embalagem"
Local cPict          := ""
Local titulo       := "Movimento Material de Embalagem"
Local nLin         := 80

Local Cabec1       := "Data     Serie Documento Tipo      Saldo Inicial            Entrada            Saida            Saldo Observacao "
Local Cabec2       := ""
//                     xx/xx/xx xxx   xxxxxxxxx x-Entrada 999,999,999,9999 999,999,999,9999 999,999,999,9999 999,999,999,9999 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 
//                     0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
//                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local imprime        := .T.
Private aOrd         := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 220
Private tamanho          := "G"
Private nomeprog         := "ALUEST20" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private _cPerg       := "ALUEST20"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUEST20" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "PBW"

dbSelectArea("PBW")
dbSetOrder(1)

//Cria Perguntas no SX1
ValidPerg() 
//Carrega Perguntas
Pergunte(_cPerg,.F.)
//Verifica se tem o Excel Instalado
If mv_par09 ==1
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
_cQuery += " FROM " +RETSQLNAME("PBW")+ " PBW "+ENTER
_cQuery += " WHERE PBW_FILIAL ='"+xFilial("PBW")+"'" + ENTER
_cQuery += " AND PBW.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND PBW_A_COD  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + ENTER
_cQuery += " AND PBW_A_CLI  BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' " + ENTER
_cQuery += " AND PBW_A_LJ   BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + ENTER
_cQuery += " AND PBW_A_DATA BETWEEN '" + Dtos(mv_par07) + "' AND '" + Dtos(mv_par08) + "' " + ENTER
_cQuery += " ORDER BY PBW_A_COD,PBW_A_CLI,PBW_A_LJ,PBW_A_LOCA,PBW_A_DATA,PBW_A_TIPO,PBW_A_ORIG" +ENTER

MEMOWRITE("C:\TEMP\REL_ALBERTO.SQL",_cQuery)
//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...
If Select('QUERY') > 0
	QUERY->(DbCloseArea())  	
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)

TCSetField("QUERY", "PBW_A_DATA", "D")
TCSetField("QUERY", "PBW_A_QTDE", "N", 15, 4)

DBSELECTAREA("QUERY")

If mv_par09 ==1
	AAdd(_aExcel, {"Produto", "Descricao", "Cliente", "Loja","Nome","Localizacao","Data","Serie","Documento","Tipo","Saldo Inicial","Entrada","Saida","Saldo","Observacao"} )
Endif

DbSelectArea("QUERY")  

_cQuebra := ' '
_nTotEnt := 0
_nTotSai := 0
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

   _nSaida:=0
   _nEntrada :=0
    _cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+QUERY->PBW_A_COD,1,"")     
    _cNome := GetAdvFVal("SA1","A1_NREDUZ",XFILIAL("SA1")+QUERY->PBW_A_CLI+QUERY->PBW_A_LJ,1,"")     
    _cLoca := GetAdvFVal("SX5","X5_DESCRI",XFILIAL("SX5")+"ZP"+QUERY->PBW_A_LOCA,1,"")     
   If _cQuebra <> QUERY->PBW_A_COD+PBW_A_CLI+PBW_A_LJ+PBW_A_LOCA
      If !empty(_cQuebra)
	      @nLin,16 PSAY "Total"
		  @nLin,49 PSAY _nTotEnt          PICTURE "@E 999,999,999,999.9999"
		  @nLin,66 PSAY _nTotSai          PICTURE "@E 999,999,999,999.9999"
		  _nTotEnt := 0
		  _nTotSai := 0

	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
    	  nLin := 8
      Endif
      @nLin,00 PSAY "Codigo:"+QUERY->PBW_A_COD +"-"+_cDesc
      @nLin,75 PSAY "Cliente:"+QUERY->PBW_A_CLI +"/"+QUERY->PBW_A_LJ+"-"+_cNome
      @nLin,115 PSAY "Localizacao:"+QUERY->PBW_A_LOCA+"-"+_cLoca
	  nLin := nLin + 2 // Avanca a linha de impressao
      _nSaldoIni:= u_CalcIniEmb(QUERY->PBW_A_COD,QUERY->PBW_A_CLI,QUERY->PBW_A_LJ,QUERY->PBW_A_LOCA,MV_PAR07) 
      DbSelectArea("QUERY")  
      If QUERY->PBW_A_TIPO ='S'
          _nSaida := QUERY->PBW_A_QTDE   
	      _nSaldo :=_nSaldoIni- QUERY->PBW_A_QTDE
	  Else
          _nEntrada := QUERY->PBW_A_QTDE   
	      _nSaldo :=_nSaldoIni+ QUERY->PBW_A_QTDE
	  Endif
      _cQuebra := QUERY->PBW_A_COD+PBW_A_CLI+PBW_A_LJ+PBW_A_LOCA
   Else
      _nSaldoIni:= 0 
      If QUERY->PBW_A_TIPO ='S'
          _nSaida := QUERY->PBW_A_QTDE   
	      _nSaldo -=QUERY->PBW_A_QTDE
	  Else
          _nEntrada := QUERY->PBW_A_QTDE   
	      _nSaldo +=QUERY->PBW_A_QTDE
	  Endif
   Endif

   _nTotEnt += _nEntrada
   _nTotSai += _nSaida
    @nLin,00 PSAY QUERY->PBW_A_DATA
    @nLin,09 PSAY QUERY->PBW_A_SER
    @nLin,15 PSAY QUERY->PBW_A_DOC
    @nLin,25 PSAY QUERY->PBW_A_TIPO
    @nLin,35 PSAY _nSaldoIni         PICTURE "@E 999,999,999.9999"  
    @nLin,53 PSAY _nEntrada          PICTURE "@E 999,999,999.9999"
    @nLin,69 PSAY _nSaida            PICTURE "@E 999,999,999.9999"
    @nLin,86 PSAY _nSaldo            PICTURE "@E 999,999,999.9999"
    @nLin,104 PSAY QUERY->PBW_A_OBS

	If mv_par09 ==1
		AAdd(_aExcel, {"'"+QUERY->PBW_A_COD,_cDesc,"'"+QUERY->PBW_A_CLI,"'"+QUERY->PBW_A_LJ,_cNome,QUERY->PBW_A_LOCA+"-"+_cLoca,QUERY->PBW_A_DATA,"'"+QUERY->PBW_A_SER,"'"+QUERY->PBW_A_DOC,QUERY->PBW_A_TIPO,_nSaldoIni,_nEntrada,_nSaida,_nSaldo,QUERY->PBW_A_OBS} )
    Endif
   nLin := nLin + 1 // Avanca a linha de impressao

   dbSkip() // Avanca o ponteiro do registro no arquivo
EndDo

@nLin,16 PSAY "Total"
@nLin,49 PSAY _nTotEnt          PICTURE "@E 999,999,999,999.9999"
@nLin,66 PSAY _nTotSai          PICTURE "@E 999,999,999,999.9999"

If mv_par09 ==1
	DlgToExcel({ {"ARRAY", "Movimento Material de Embalagem", {}, _aExcel} }) 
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
		aAdd(_aRegs,{_cPerg,"01","Cod.Mat.Embalagem de?"	    ,"","","mv_ch1","C", 15,0,0,"G","","MV_PAR01","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
		aAdd(_aRegs,{_cPerg,"02","Cod.Mat.Embalagem ate?"    ,"","","mv_ch2","C", 15,0,0,"G","","MV_PAR02","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
		aAdd(_aRegs,{_cPerg,"03","Do Cliente?"	    ,"","","mv_ch3","C", 6,0,0,"G","","MV_PAR03","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SA1","","","","",""})
		aAdd(_aRegs,{_cPerg,"04","Ate o Cliente?"  ,"","","mv_ch4","C", 6,0,0,"G","","MV_PAR04","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SA1","","","","",""})
		aAdd(_aRegs,{_cPerg,"05","Da Loja?"			,"","","mv_ch5","C", 2,0,0,"G","" ,"MV_PAR05","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"06","Ate a Loja?"	    ,"","","mv_ch6","C", 2,0,0,"G","" ,"MV_PAR06","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})		
		aAdd(_aRegs,{_cPerg,"07","Data de?"   		,"","","mv_ch7","D",8,0,0,"G","","MV_PAR07",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"08","Data ate?"   		,"","","mv_ch8","D",8,0,0,"G","","MV_PAR08",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"09","Gera planilha Excel?"			,"","","mv_ch9","N", 1,0,0,"C","" ,"MV_PAR09","Sim",""		,""		,""		,"","Nao"	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CALCINI   ºAutor  ³Alberto             º Data ³  06/07/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula saldo inicial do produto                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CalcIniEmb(_cCod,_cCli,_cLj,_cLoca,_dData )
Local _cCod
Local _cCli
Local _cLj
Local _cLoca
Local _dData
Local _nSaldo:=0

//Localiza saldo inicial
Dbselectarea("PBX")
Dbsetorder(1)
Dbseek(xfilial("PBX")+_cCod+_cCli+_cLj+_cLoca)
_lEncontrou := .f.
While !eof() .and. PBX_FILIAL+PBX_A_COD+PBX_A_CLI+PBX_A_LJ+PBX_A_LOCA = xfilial("PBX")+_cCod+_cCli+_cLj+_cLoca
	If PBX_A_DATA >= _dData .and. _lEncontrou
		Exit
	Else
		_lEncontrou := .t.
	EndIf
   
    dbskip()
Enddo
If _lEncontrou
	DbSkip(-1)
EndIf

If (PBX_FILIAL+PBX_A_COD+PBX_A_CLI+PBX_A_LJ+PBX_A_LOCA = xfilial("PBX")+_cCod+_cCli+_cLj+_cLoca) .and. PBX_A_DATA < _dData
	_nSaldo:=PBX_A_SALD
	_dDtVai:=PBX_A_DATA+1
Else
	_dDtVai:= Ctod( "01/01/80","ddmmyy" )
EndIf

//Verificar movimentacoes no PBW para obter saldo na data
Dbselectarea("PBW")
Dbsetorder(3)
Dbseek(xfilial("PBW")+_cCod+_cCli+_cLj+_cLoca+DTOS(_dDtVai),.T.)
While !eof().and. (PBW_FILIAL+PBW_A_COD+PBW_A_CLI+PBW_A_LJ+PBW_A_LOCA = xfilial("PBW")+_cCod+_cCli+_cLj+_cLoca) .and. PBW_A_DATA < _dData
    If PBW->PBW_A_TIPO ='S'
		_nSaldo -=PBW_A_QTDE
    Elseif PBW->PBW_A_TIPO ='E'
		_nSaldo +=PBW_A_QTDE
    Endif
	dbskip()
Enddo

Return(_nSaldo)

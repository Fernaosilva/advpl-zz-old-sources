#INCLUDE "rwmake.ch"
# INCLUDE "TOPCONN.CH"
#Define ENTER CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFAT79  º Autor ³ Alberto            º Data ³  08/07/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio etiquetas PIA.                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³10/09/12³Imprimir a data da etiqueta.  chamado 252012     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³26/04/13³Chamado 264820. Imprimir etiquetas geradas em    ³±±
±±³            ³        ³contingencia ou em emergencia.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³02/05/13³Chamado 264820. Tramento para etiqueta faturada  ³±±
±±³            ³        ³em contingencia.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³25/02/14³Chamado 292175 . Projeto Melhorias PIA           ³±±
±±³            ³        ³Acrescentado o Status "D", foi criado a consulta ³±±
±±³            ³        ³padrao "ZW"                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFAT79


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Relacao etiquetas PIA"
Local cPict          := ""
Local titulo       := "Relacao etiquetas PIA"
Local nLin         := 80

Local Cabec1       := "Operador Nome            Almx Etiqueta   Produto         Descricao                                                   Qtde  NF Origem Data     NF Retorno Data     NF Fat.   Data      Status                Data Etiq       "
Local Cabec2       := " "
//                     XXXXXXXX xxxxxxxxxxxxxxx xx   xxxxxxxxxx xxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxXXXXXXXXXXXXXXXXXXXX 9,999,999,9999 xxxxxxxxx xx/xx/xx xxxxxxxxx  xx/xx/xx xxxxxxxxx xx/xx/xxx xxxxxxxxxxxxxxx       xx/xx/xx
//                     0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
//                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local imprime        := .T.
Private aOrd         := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 220
Private tamanho          := "G"
Private nomeprog         := "ALUFAT79" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private _cPerg       := "ALUFAT79"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUFAT79" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "PAH"

dbSelectArea("PAH")
dbSetOrder(1)

//Cria Perguntas no SX1
ValidPerg() 
//Carrega Perguntas
Pergunte(_cPerg,.F.)
//Verifica se tem o Excel Instalado
If mv_par14 ==1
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
_cQuery += " FROM " +RETSQLNAME("PAH")+ " PAH "+ENTER
_cQuery += " WHERE PAH_FILIAL ='"+xFilial("PAH")+"'" + ENTER
_cQuery += " AND PAH.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND PAH_A_PROD BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + ENTER
_cQuery += " AND PAH_A_OPER BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' " + ENTER
_cQuery += " AND PAH_A_NFOR BETWEEN '"+MV_PAR06+"' AND '"+MV_PAR07+"' " + ENTER
_cQuery += " AND PAH_A_NFRT BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR09+"' " + ENTER
_cQuery += " AND PAH_A_NFFT BETWEEN '"+MV_PAR10+"' AND '"+MV_PAR11+"' " + ENTER
_cQuery += " AND PAH_A_DTNS BETWEEN '" + Dtos(mv_par12) + "' AND '" + Dtos(mv_par13) + "' " + ENTER
//If mv_par05 = 1
If mv_par05 = "E" //Armazem Externo
	_cQuery += " AND PAH_A_ST = 'E' " + ENTER
//Elseif  mv_par05 = 2 //Liberado para faturamento // Alex Borges Chamado 292175
Elseif  mv_par05 = "L" //Liberado para faturamento
	_cQuery += " AND PAH_A_ST = 'L' " + ENTER
//Elseif  mv_par05 = 3 //Faturado    // Alex Borges Chamado 292175
Elseif  mv_par05 = "F" //Faturado
	_cQuery += " AND PAH_A_ST = 'F' " + ENTER
//Elseif  mv_par05 = 4 //Contigencia/Emergencia/Faturada contingencia   // Alex Borges Chamado 292175
Elseif  mv_par05 = "C" //Contigencia/Emergencia/Faturada contingencia
	_cQuery += " AND PAH_A_ST IN('C','M','G') " + ENTER
Elseif  mv_par06 = "D" //Devolucao
	_cQuery += " AND PAH_A_ST IN('D') " + ENTER
Endif
_cQuery += " ORDER BY PAH_A_OPER,PAH_A_PROD,PAH_A_ETIQ" +ENTER

MEMOWRITE("C:\TEMP\REL_ALBERTO.SQL",_cQuery)
//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...
If Select('QUERY') > 0
	QUERY->(DbCloseArea())  	
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)

TCSetField("QUERY", "PAH_A_DTFT", "D")
TCSetField("QUERY", "PAH_A_DNFO", "D")
TCSetField("QUERY", "PAH_A_DTRT", "D")      
TCSetField("QUERY", "PAH_A_DTNS", "D")
TCSetField("QUERY", "PAH_A_QTD", "N", 12, 4)

DBSELECTAREA("QUERY")

If mv_par14 ==1
	AAdd(_aExcel, {"Operador", "Nome", "Almoxarifado", "Etiqueta","Produto","Descricao","Qtde","Nf Origem","Data","Nf Retorno","Data","Nf Faturamento","Data","Status"} )
Endif

DbSelectArea("QUERY")  

_cQuebra := ' '                                                        
_cProd   := ' '
_nTotal := 0
_nSubTot:=0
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

   If _cQuebra <> QUERY->PAH_A_OPER+PAH_A_PROD
      If !empty(_cQuebra)
	      @nLin,16  PSAY "Sub Total"+" Produto:"+_cProd
		  @nLin,107 PSAY _nSubTot          PICTURE "@E 9,999,999.9999"
		  _nSubTot := 0

	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
    	  nLin := 8
      Endif
      _cQuebra := QUERY->PAH_A_OPER+PAH_A_PROD
      _cProd   := PAH_A_PROD
   Endif

    _nSubTot += QUERY->PAH_A_QTD   
    _nTotal  += QUERY->PAH_A_QTD   
    _cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+QUERY->PAH_A_PROD,1,"")     
    _cNome := SUBSTR(GetAdvFVal("PAG","PAG_A_DESC",XFILIAL("PAG")+QUERY->PAH_A_OPER,1,""),1,15)
    @nLin,00  PSAY QUERY->PAH_A_OPER
    @nLin,09  PSAY _cNome
    @nLin,25  PSAY QUERY->PAH_A_ARM
    @nLin,30  PSAY QUERY->PAH_A_ETIQ
    @nLin,41  PSAY QUERY->PAH_A_PROD
    @nLin,57  PSAY _cDesc
    @nLin,108 PSAY QUERY->PAH_A_QTD  PICTURE "@E 9,999,999.9999"  
    @nLin,123 PSAY QUERY->PAH_A_NFOR
    @nLin,133 PSAY QUERY->PAH_A_DNFO
    @nLin,142 PSAY QUERY->PAH_A_NFRT
    @nLin,153 PSAY QUERY->PAH_A_DTRT
    @nLin,162 PSAY QUERY->PAH_A_NFFT
    @nLin,172 PSAY QUERY->PAH_A_DTFT
    _cStatus:=" "
    //Alberto-02/05/13-Tratamento para status em contingencia/emergencia/faturado contingencia
    If QUERY->PAH_A_ST ='E'
	   _cStatus:= 'Estoque Externo'
    Elseif QUERY->PAH_A_ST ='L'
  	   _cStatus:= 'Lib.p/Faturamento'
    Elseif QUERY->PAH_A_ST ='F'
   	   _cStatus:= 'Faturado'
    Elseif QUERY->PAH_A_ST ='C'
   	   _cStatus:= 'Contingencia'
    Elseif QUERY->PAH_A_ST ='M'
   	   _cStatus:= 'Emergencia'
    Elseif QUERY->PAH_A_ST ='G'
   	   _cStatus:= 'Faturada Contingencia'
   	Elseif QUERY->PAH_A_ST ='D' // Alex Borges Chamado 292175
   	   _cStatus:= 'Devolucao'
    Endif
    @nLin,182 PSAY QUERY->PAH_A_ST+"-"+_cStatus  
*------------------------*
*Cristiane - 10/09/2012  *
*------------------------*			
    @nLin,205 PSAY QUERY->PAH_A_DTNS

	If mv_par14 ==1
		AAdd(_aExcel, {"'"+QUERY->PAH_A_OPER,_cNome,"'"+QUERY->PAH_A_ARM,QUERY->PAH_A_ETIQ,"'"+QUERY->PAH_A_PROD,_cDesc,QUERY->PAH_A_QTD,"'"+QUERY->PAH_A_NFOR,QUERY->PAH_A_DNFO,"'"+QUERY->PAH_A_NFRT,QUERY->PAH_A_DTRT,QUERY->PAH_A_NFFT,QUERY->PAH_A_DTFT,QUERY->PAH_A_ST+"-"+_cStatus, QUERY->PAH_A_DTNS} ) 
    Endif
*------------------------*			        
   nLin := nLin + 1 // Avanca a linha de impressao

   dbSkip() // Avanca o ponteiro do registro no arquivo
EndDo

@nLin,16  PSAY "Sub Total"+" Produto:"+_cProd
@nLin,107 PSAY _nSubTot          PICTURE "@E 9,999,999.9999"
nLin := nLin + 1 // Avanca a linha de impressao
@nLin,16  PSAY "Total"
@nLin,107 PSAY _nTotal          PICTURE "@E 9,999,999.9999"

If mv_par14 ==1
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
		aAdd(_aRegs,{_cPerg,"01","Cod.Produto de?"	      ,"","","mv_ch1","C", 15,0,0,"G","","MV_PAR01","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
		aAdd(_aRegs,{_cPerg,"02","Cod.Produto ate?"      ,"","","mv_ch2","C", 15,0,0,"G","","MV_PAR02","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
		aAdd(_aRegs,{_cPerg,"03","Operador Logistico de" ,"","","mv_ch3","C", 8,0,0,"G","","MV_PAR03","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","PAG","","","","",""})
		aAdd(_aRegs,{_cPerg,"04","Operador Logistico ate","","","mv_ch4","C", 8,0,0,"G","","MV_PAR04","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","PAG","","","","",""})
		//aAdd(_aRegs,{_cPerg,"05","Status?"	      		  ,"","","mv_ch5","N", 1,0,0,"C","","MV_PAR05","Estoque Externo","",""	,"","" ,"Lib.p/Fat" ,""	,""	,"","","Faturado","","","","","Contig/Emergencia","","","","","Todos","","","","","","","","",""})  // Alex Borges Chamado 292175
		aAdd(_aRegs,{_cPerg,"05","Status?"	      		  ,"","","mv_ch5","C", 1,0,0,"G","NaoVazio()","MV_PAR05","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","ZW","","","","",""})
		aAdd(_aRegs,{_cPerg,"06","Nf Origem de?"    	  ,"","","mv_ch6","C", 9,0,0,"G","" ,"MV_PAR06","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"07","Nf Origem ate?"	      ,"","","mv_ch7","C", 9,0,0,"G","" ,"MV_PAR07","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})		
		aAdd(_aRegs,{_cPerg,"08","Nf Retorno de?"   	  ,"","","mv_ch8","C", 9,0,0,"G","" ,"MV_PAR08","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"09","Nf Retorno ate?"	      ,"","","mv_ch9","C", 9,0,0,"G","" ,"MV_PAR09","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})		
		aAdd(_aRegs,{_cPerg,"10","Nf Faturamento de?"    ,"","","mv_cha","C", 9,0,0,"G","" ,"MV_PAR10","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"11","Nf Faturamento ate?"   ,"","","mv_chb","C", 9,0,0,"G","" ,"MV_PAR11","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})		
		aAdd(_aRegs,{_cPerg,"12","Data de?"        		 ,"","","mv_chc","D",8,0,0,"G","","MV_PAR12",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"13","Data ate?"   		     ,"","","mv_chd","D",8,0,0,"G","","MV_PAR13",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"14","Gera planilha Excel?"	  ,"","","mv_che","N", 1,0,0,"C","" ,"MV_PAR14","Sim",""		,""		,""		,"","Nao"	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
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

#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIS07 ³ Autor ³Gilberto Junior - MRC  ³ Data ³           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualização Relatorio DACOM X                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR³CHAMADO ³  DATA    ³ MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Gilberto   ³  325570³24/07/2015³  Ajuste na impressão do relatorio     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³ 339401 ³11/03/16  ³inclui status da nota fiscal do sefaz  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIS07()

Local 	oReport
Private _cPerg	:= PADR("ALUFIS07",LEN(SX1->X1_GRUPO))

oReport := ReportDef()
oReport:PrintDialog()

Return()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function ReportDef()
Local cTitle   := "DACOM"
Local oReport
Local oSection1
Private oBreak

CriaSX1(_cPerg) //Cria grupo de perguntas necessario para o relatorio
Pergunte(_cPerg,.F.) //Executa pergunta do relatorio

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport := TReport():New(' DACOM',"DACOM","ALUFIS07",{|oReport| ReportPrint(oReport)},,,,,,,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,"DACOM")
oReport:SetLandScape() // SetLandscape() // PAISAGEM   //SetPortrait() //RETRATO // Ricardo Lima - 11/03/2016
oSection1:SetTotalInLine(.T.)
oSection1:SetHeaderPage()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Ricardo Lima - 11/03/2016
TRCell():New(oSection1,"FIL"  	        ,"","Fil"            ,                      ,02,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"NF"             ,"","Nf"      		 ,                      ,09,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"EMISSÃO" 	    ,"","Emissão"    	 ,                      ,08,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"PRODUTO"	    ,"","Produto "       ,                      ,09,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"DESCR"          ,"","Descrição"      ,                      ,40,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"GRUP"           ,"","Grup  "         ,                      ,08,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oSection1,"CF"             ,"","Cf  "           ,                      ,08,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"QUANT"          ,"","Quant"        	 ,                      ,08,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TOTAL"          ,"","Total"          ,"@E 9,999,999.99"     ,13,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"IPI"    	    ,"","Ipi"  	         ,"@E 999,999.99"       ,13,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"COFINS"	        ,"","Cofins"	     ,"@E 999,999.99"       ,13,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"PIS"            ,"","Pis"	    	 ,"@E 999,999.99"       ,13,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"COF. PAUTA"	    ,"","Aliq. Cof."	 ,"@E 99"       ,13,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"PIS.  PAUTA"    ,"","Aliq. Pis"      ,"@E 99"       ,13,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"CLIENTE"        ,"","Cliente"        ,                      ,30,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"PESO"        	,"","Peso"           ,                      ,09,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"VOLUME"         ,"","Volume"   	     ,                      ,09,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"NF ORIG"        ,"","Nf Orig"	     ,                      ,09,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"Status1"        ,"","Status Sefaz"   ,                      ,15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"Status2"        ,"","Chave NF-e Sefaz",                      ,44,/*lPixel*/,/*{|| code-block de impressao }*/)
                                                            
Return(oReport)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ReportPrint(oReport)
Local oSection1  := oReport:Section(1) //Declara quantidade de secoes do relatorio
Local cTitulo    := oReport:Title()
Local nOrdem     := oReport:Section(1):GetOrder()
Local _cQuery    := ""
Local _cretxml   := {} 
Private nCli     :=""
Private _nFilial :="" 

// Ricardo Lima - 11/03/16        
_cQuery := " SELECT D2.D2_COD, D2.D2_DOC, D2.D2_SERIE, D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_FILIAL,D2.D2_EMISSAO,B1.B1_DESC,D2.D2_GRUPO,D2.D2_CF,D2.D2_QUANT,D2.D2_TOTAL,D2.D2_VALIPI,D2_NFORI,"
_cQuery += " D2.D2_VALIMP5,D2.D2_VALIMP6,B1.B1_VLR_PIS,B1.B1_VLR_COF,B1.B1_PESO,B1.B1_A_VOLUM,D2.D2_CLIENTE, D2.D2_ALQIMP5, D2.D2_ALQIMP6, F2.F2_CHVNFE "
_cQuery += " FROM "+RetSqlName("SD2")+" D2  ""
_cQuery += " INNER JOIN "+ RetSqlName("SF2") +" F2 ON F2.F2_FILIAL=D2.D2_FILIAL  AND  F2.F2_DOC=D2.D2_DOC  AND  F2.F2_SERIE=D2.D2_SERIE  AND  F2.F2_CLIENTE=D2.D2_CLIENTE  AND  F2.F2_LOJA=D2.D2_LOJA   AND  F2.D_E_L_E_T_ = ' ' "  
_cQuery += " INNER JOIN "+ RetSqlName("SB1") +" B1 ON B1.B1_FILIAL=D2.D2_FILIAL  AND B1.B1_COD=D2.D2_COD"
_cQuery += " WHERE D2_EMISSAO BETWEEN '"+ DtoS(mv_par01) +"' AND '"+ DtoS(mv_par02) +"' "
_cQuery += " AND (SUBSTR(D2_CF,2,3) NOT IN ('905','924','920','921','901') OR (SUBSTR(D2_CF,2,3) = '949' AND D2_TIPO = 'N' )) "
_cQuery += " AND F2.F2_DUPL <> ' ' "  
_cQuery += " AND D2_FILIAL  BETWEEN '"+ mv_par15+"' AND '"+mv_par16+"' " 
_cQuery += " AND D2.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY D2.D2_FILIAL, D2.D2_EMISSAO, D2.D2_NUMSEQ "

DBUseArea( .T., "TOPCONN", TCGenQry( ,, _cQuery ), "_cQuery", .F., .T. )

_cQuery->(dbGotop())


While !oReport:Cancel() .And. !_cQuery->(EOF()) //Varre todos os registros do temporario

	  nCli:=_cQuery->D2_CLIENTE 
	 _nFilial:=_cQuery->D2_FILIAL
	  
	 // Ricardo Lima - 11/03/2016
	 _cretxml := RetStSf( _cQUERY->D2_SERIE + _cQUERY->D2_DOC , _cQUERY->D2_CLIENTE + _cQUERY->D2_LOJA , "S" , _cQUERY->D2_EMISSAO , _cQUERY->D2_FILIAL )
	  
	oSection1:Cell("FIL")        :SetValue(_cQUERY->D2_FILIAL)
	oSection1:Cell("NF")            :SetValue(_cQUERY->D2_DOC)
	oSection1:Cell("EMISSÃO")       :SetValue(DTOC(STOD(_cQUERY->D2_EMISSAO)))
	oSection1:Cell("PRODUTO")       :SetValue(_cQUERY->D2_COD)
	oSection1:Cell("DESCR")         :SetValue(SubStr(_cQUERY->B1_DESC,1,60))
	//oSection1:Cell("GRUP")          :SetValue(_cQUERY->D2_GRUPO)
	oSection1:Cell("CF")            :SetValue(_cQUERY->D2_CF) 
	oSection1:Cell("QUANT")         :SetValue(_cQUERY->D2_QUANT)
	oSection1:Cell("TOTAL")         :SetValue(_cQUERY->D2_TOTAL)
	oSection1:Cell("IPI")           :SetValue(_cQUERY->D2_VALIPI)
  	oSection1:Cell("COFINS")        :SetValue(_cQUERY->D2_VALIMP5) 
	oSection1:Cell("PIS")           :SetValue(_cQUERY->D2_VALIMP6)
	oSection1:Cell("COF. PAUTA")    :SetValue(_cQUERY->D2_ALQIMP5)
	oSection1:Cell("PIS.  PAUTA")   :SetValue(_cQUERY->D2_ALQIMP6)
	oSection1:Cell("CLIENTE")       :SetValue(U_RETCLI())
	//oSection1:Cell("PESO")          :SetValue(_cQUERY->B1_PESO)
	//oSection1:Cell("VOLUME")        :SetValue(_cQUERY->B1_A_VOLUM)
    oSection1:Cell("NF ORIG")       :SetValue(_cQUERY->D2_NFORI)
    oSection1:Cell("Status1")       :SetValue( _cretxml[1,1] ) // Ricardo Lima - 11/03/2016
    oSection1:Cell("Status2")       :SetValue( _cQUERY->F2_CHVNFE ) // Ricardo Lima - 11/03/2016

	oSection1:Init() //Inicializa impressao do objeto TReport
	
	oSection1:Init() //Inicializa impressao do objeto TReport
	oSection1:PrintLine() //Imprime linha
	oReport:ThinLine()
	
	
	_cQUERY->(DBSkip()) //Salta para proximo registro do temporario
	
EndDo
_cQUERY->(DBCloseArea()) //Fecha o temporario


Return()              


USER FUNCTION RETCLI()

Local  cQuery1 := ""
Local cCli1:=""

dbSelectArea("SA1")

cQuery1 := " SELECT A1.A1_NREDUZ "
cQuery1 += " FROM "+RetSqlName("SA1")+" A1  ""
cQuery1 += " WHERE A1.A1_COD  = '"+Alltrim(nCli)+"'"
cQuery1 += " AND A1.A1_FILIAL  = '"+Alltrim(_nFilial)+"'"

DBUseArea( .T., "TOPCONN", TCGenQry( ,, cQuery1 ), "cQuery1", .F., .T. )

cQuery1->(dbGotop())

cCli1:= Alltrim (SubStr (cQuery1->A1_NREDUZ,1,30))

cQuery1->(DBCloseArea()) //Fecha o temporario

Return(cCli1)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CRIASX1   º Autor:Gilberto franco             º Data:            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de criacao de perguntas                                   º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CriaSX1(cPerg)

DbSelectArea("SX1")
DbSetOrder(1)

If ! DbSeek(_cPerg+"01")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "01"
	SX1->X1_PERGUNT   := "Emissão  De"
	SX1->X1_VARIAVL   := "mv_ch1"
	SX1->X1_TIPO      := "D"
	SX1->X1_TAMANHO   := 08
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := "naovazio"
	SX1->X1_VAR01     := "mv_par01"
	SX1->(MsUnLock())
EndIf

If ! DbSeek(_cPerg+"02")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "02"
	SX1->X1_PERGUNT   := "Emissão Ate"
	SX1->X1_VARIAVL   := "mv_ch2"  
	SX1->X1_TIPO      := "D"
	SX1->X1_TAMANHO   := 08
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := "naovazio"
	SX1->X1_VAR01     := "mv_par02"
	SX1->(MsUnLock())
EndIf     
          
If ! DbSeek(_cPerg+"03")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "03"
	SX1->X1_PERGUNT   := "CFOPs fora "
	SX1->X1_VARIAVL   := "mv_ch3"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 30
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par03"
	SX1->(MsUnLock())
EndIf

If ! DbSeek(_cPerg+"04")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "04"
	SX1->X1_PERGUNT   := "Ate a solicitacao ?"
	SX1->X1_VARIAVL   := "mv_ch4"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 06
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par04"
	SX1->(MsUnLock())
EndIf   
          
If ! DbSeek(_cPerg+"05")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "05"
	SX1->X1_PERGUNT   := "Do fornecedor? "
	SX1->X1_VARIAVL   := "mv_ch5"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 06
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par05"
	SX1->X1_F3        := "SA2"
	SX1->(MsUnLock())
EndIf

If ! DbSeek(_cPerg+"06")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "06"
	SX1->X1_PERGUNT   := "Ate o fornecedor? "
	SX1->X1_VARIAVL   := "mv_ch6"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 06
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par06"
	SX1->X1_F3        := "SA2"
	SX1->(MsUnLock())
EndIf
          
If ! DbSeek(_cPerg+"07")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "07"
	SX1->X1_PERGUNT   := "Da loja?"
	SX1->X1_VARIAVL   := "mv_ch7"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 02
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par07"
	SX1->(MsUnLock())
EndIf     

If ! DbSeek(_cPerg+"08")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "08"
	SX1->X1_PERGUNT   := "Ate a loja?"
	SX1->X1_VARIAVL   := "mv_ch8"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 02
	SX1->X1_GSC       := "G"
	SX1->X1_VAR01     := "mv_par08"
	SX1->(MsUnLock())
EndIf                                       

If ! DbSeek(_cPerg+"09")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "09"
	SX1->X1_PERGUNT   := "Do Produto  ?"
	SX1->X1_VARIAVL   := "mv_ch9"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 15
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par09"
	SX1->X1_F3        := "SB1"
	SX1->(MsUnLock())
EndIf

If ! DbSeek(_cPerg+"10")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "10"
	SX1->X1_PERGUNT   := "Ate o Produto ?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 15
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par10"
	SX1->X1_F3        := "SB1"
	SX1->(MsUnLock())
EndIf                             

If ! DbSeek(_cPerg+"11")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "11"
	SX1->X1_PERGUNT   := "Do Grupo?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 04
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par11"
	SX1->X1_F3        := "SBM"
	SX1->(MsUnLock())
EndIf

If ! DbSeek(_cPerg+"12")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "12"	
	SX1->X1_PERGUNT   := "Ate o Grupo ?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 09
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par12"
	SX1->X1_F3        := "SBM"
	SX1->(MsUnLock())
EndIf
               
If ! DbSeek(_cPerg+"13")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "13"	
	SX1->X1_PERGUNT   := "Do Centro de Custo ?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 08
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par13"
	SX1->X1_F3        := "CTT"
	SX1->(MsUnLock())
EndIf
 
If ! DbSeek(_cPerg+"14")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "14"	
	SX1->X1_PERGUNT   := "Ate o Centro de Custo ?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 08
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par14"
	SX1->X1_F3        := "CTT"
	SX1->(MsUnLock())
EndIf    

If ! DbSeek(_cPerg+"15")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "15"
	SX1->X1_PERGUNT   := "Da Filial?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 02
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par15"
	SX1->(MsUnLock())
EndIf     
 
If ! DbSeek(_cPerg+"16")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "16"
	SX1->X1_PERGUNT   := "Ate a Loja?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 02
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par16"
	SX1->(MsUnLock())
EndIf   

If ! DbSeek(_cPerg+"07")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "17"
	SX1->X1_PERGUNT   := "Nome do Arquivo?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 20
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par17"
	SX1->(MsUnLock())
EndIf 

If ! DbSeek(_cPerg+"18")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "18"
	SX1->X1_PERGUNT   := "Pedido De?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 06
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par18"
	SX1->(MsUnLock())
EndIf      

If ! DbSeek(_cPerg+"19")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "19"
	SX1->X1_PERGUNT   := "Pedido Ate?"
	SX1->X1_VARIAVL   := "mv_cha"
	SX1->X1_TIPO      := "C"
	SX1->X1_TAMANHO   := 06
	SX1->X1_GSC       := "G"
	SX1->X1_VALID     := ""
	SX1->X1_VAR01     := "mv_par19"
	SX1->(MsUnLock())
EndIf  

If ! DbSeek(_cPerg+"20")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO     := _cPerg
	SX1->X1_ORDEM     := "20"
	SX1->X1_PERGUNT   := "Lista quais Pedidos?"
	SX1->X1_VARIAVL   := "mv_chc"
	SX1->X1_TIPO      := "N"
	SX1->X1_TAMANHO   := 01
	SX1->X1_GSC       := "C"
	SX1->X1_PRESEL    := 2
	SX1->X1_VALID     := "naovazio"
	SX1->X1_VAR01     := "mv_par20"
	SX1->X1_DEF01     := "Todos"
	SX1->X1_DEF02     := "Em Aberto"
	SX1->(MsUnLock())
EndIf        
Return nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AJUSTA    º                                 ) º Data:            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina Auxiliar para criacao de perguntas no SX1                 º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³                                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Static Function AjustaSX1( cPerg, aPerg )
Local aArea     := GetArea()
Local aAreaSx1  := SX1->( GetArea() )
Local nX        := 0
Local nY        := 0
Local aCpoPerg  := {}

aAdd( aCpoPerg, 'X1_ORDEM'   ) // 01
aAdd( aCpoPerg, 'X1_PERGUNT' ) // 02
aAdd( aCpoPerg, 'X1_PERSPA'  ) // 03
aAdd( aCpoPerg, 'X1_PERENG'  ) // 04
aAdd( aCpoPerg, 'X1_VARIAVL' ) // 05
aAdd( aCpoPerg, 'X1_TIPO'    ) // 06
aAdd( aCpoPerg, 'X1_TAMANHO' ) // 07
aAdd( aCpoPerg, 'X1_DECIMAL' ) // 08
aAdd( aCpoPerg, 'X1_PRESEL'  ) // 09
aAdd( aCpoPerg, 'X1_GSC'     ) // 10
aAdd( aCpoPerg, 'X1_VALID'   ) // 11
aAdd( aCpoPerg, 'X1_VAR01'   ) // 12
aAdd( aCpoPerg, 'X1_DEF01'   ) // 13
aAdd( aCpoPerg, 'X1_DEFSPA1' ) // 14
aAdd( aCpoPerg, 'X1_DEFENG1' ) // 15
aAdd( aCpoPerg, 'X1_CNT01'   ) // 16
aAdd( aCpoPerg, 'X1_DEF02'   ) // 17
aAdd( aCpoPerg, 'X1_DEFSPA2' ) // 18
aAdd( aCpoPerg, 'X1_DEFENG2' ) // 19
aAdd( aCpoPerg, 'X1_DEF03'   ) // 20
aAdd( aCpoPerg, 'X1_DEFSPA3' ) // 21
aAdd( aCpoPerg, 'X1_DEFENG3' ) // 22
aAdd( aCpoPerg, 'X1_DEF04'   ) // 23
aAdd( aCpoPerg, 'X1_DEFSPA4' ) // 24
aAdd( aCpoPerg, 'X1_DEFENG4' ) // 25
aAdd( aCpoPerg, 'X1_F3'      ) // 26
aAdd( aCpoPerg, 'X1_PYME'    ) // 27
aAdd( aCpoPerg, 'X1_GRPSXG'  ) // 28
aAdd( aCpoPerg, 'X1_HELP'    ) // 29
aAdd( aCpoPerg, 'X1_PICTURE' ) // 30
aAdd( aCpoPerg, 'X1_DEF05'   ) // 31
aAdd( aCpoPerg, 'X1_DEFSPA5' ) // 32
aAdd( aCpoPerg, 'X1_DEFENG5' ) // 33

dbSelectArea( "SX1" )
dbSetOrder( 1 )
For nX := 1 To Len( aPerg )
	If !dbSeek( cPerg + aPerg[nX][1] )
		RecLock( "SX1", .T. )
		For nY := 1 To Len( aPerg[nX] )
			If aPerg[nX][nY] <> NIL .AND. !Empty( aPerg[nX][nY] )
				SX1->( &( aCpoPerg[nY] ) ) := aPerg[nX][nY]
			EndIf
		Next
		SX1->X1_GRUPO := cPerg
		MsUnlock()
	EndIf
Next

RestArea( aAreaSX1 )
RestArea( aArea )

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RetStSf   º Autor: Ricardo Lima               º Data: 11/03/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de Retorno do Sefaz                                       º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION RetStSf(NF1,NF2,NF3,NF4,NF5)

Local _cRet := {}
Local _aFiliais := {}
Local _aAreaSM0 := SM0->(GetArea())

Local _aMsg    := {}
Local _lOk     := .T.
Local _nTpNF   := MV_PAR07
Local _cURL    := Alltrim(PadR(GetNewPar("MV_SPEDURL","http://"),250))
Local _cTipo   := ""
Local _oOk     := LoadBitMap(GetResources(), "ENABLE")
Local _oNo     := LoadBitMap(GetResources(), "DISABLE")
Local _oWS
Local _oRetorno

Private _aListBox:= {}

//Obtem o codigo das entidades das filiais solicitadas
dbSelectArea("SM0")
dbSetOrder(1)
SM0->(dbGoTop())
dbSeek(cEmpAnt)
While SM0->(!Eof()) .AND. SM0->M0_CODIGO == cEmpAnt
	If SM0->M0_CODFIL >= NF5 .AND. SM0->M0_CODFIL <= NF5 .AND. SM0->M0_CODIGO + SM0->M0_CODFIL <> "0103"
		dbSelectArea("SX2")
		dbSetOrder(1)
		If dbSeek("PC5")
			dbSelectArea("PC5")
			dbSetOrder(1)
			If dbSeek( xFilial("PC5") + SM0->M0_CODFIL )
				aAdd(_aFiliais,{ SM0->M0_CODFIL , PC5_ID_EMP , Alltrim(SM0->M0_FILIAL) })
			Else
				Aviso( "SPED" , "Identificador TSS não localizado no cadastro (Tabela PC5). As notas fiscais da filial " + Alltrim(SM0->M0_FILIAL) + " serão desconsideradas!!!" , {"Ok"} )
			EndIf
		Else
			If SM0->M0_CODIGO + SM0->M0_CODFIL == "0101"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000003" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000001" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0104"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000005" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0301"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000002" , Alltrim(SM0->M0_FILIAL) })		
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0302"		
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000006" , Alltrim(SM0->M0_FILIAL) })
			EndIf
		EndIf
	EndIf
	dbSelectArea("SM0")
	SM0->(dbSkip())
End
RestArea(_aAreaSM0)

//WebServices
_oWS:= WSNFeSBRA():New()
_oWS:cUSERTOKEN    := "TOTVS"
_oWS:cID_ENT       := _aFiliais[1,2] 
_oWS:_URL          := AllTrim(_cURL)+"/NFeSBRA.apw"
_oWS:cIdInicial    := NF1
_oWS:cIdFinal      := NF1
_lOk := _oWS:MONITORFAIXA()
_oRetorno := _oWS:oWsMonitorFaixaResult

//Tipo da NF 
If NF3 == "E"
	_cTipo := "Entrada"
Else
	_cTipo := "Saída"
EndIf

//Valida se o TSS esta acessivel
If _lOk

	//Se a NF foi encontrada no SPED TSS
	If Len(_oRetorno:oWSMONITORNFE) > 0
		For _nX := 1 To Len(_oRetorno:oWSMONITORNFE)
	  		_aMsg := {}
	 		_oXml := _oRetorno:oWSMONITORNFE[_nX]
	 		If Type("_oXml:OWSERRO:OWSLOTENFE")<>"U"
		 		For nY := 1 To Len(	_oXml:OWSERRO:OWSLOTENFE) 				                            
	 				If _oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE<>0
		 				aadd(_aMsg,{_oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE,_oXml:OWSERRO:OWSLOTENFE[nY]:DDATALOTE,_oXml:OWSERRO:OWSLOTENFE[nY]:CHORALOTE,;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:NRECIBOSEFAZ,;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODENVLOTE,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGENVLOTE,50),;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETRECIBO,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETRECIBO,50),;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETNFE,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETNFE,50)})
					EndIf
				Next nY
	 		EndIf		
	
			//Adiciona os dados no array a ListBox
		   		aadd(_aListBox,{ IIf(Empty(_oXml:cPROTOCOLO),_oNo,_oOk),;
				NF1,;
				_cTipo,;
				NF4,;
				_aFiliais[1,3],;
				IIf(_oXml:nAMBIENTE==1,"Produção","Homologação"),;
				IIf(_oXml:nMODALIDADE==1 .Or. _oXml:nMODALIDADE==4 .Or. _oXml:nModalidade==6,"Normal","Contingência"),;
				_oXml:cPROTOCOLO,;
				Alltrim(PadR(_oXml:cRECOMENDACAO,250)),;
				_oXml:cTEMPODEESPERA,;
				_oXml:nTEMPOMEDIOSEF,;
				_aMsg,;
				Iif(Len(_aMsg)>0,Alltrim(_aMsg[1,10]),"") })			
		
		Next _nX
	Else
       	//Adiciona os dados no array _aListBox - NF nao transmitida
		aadd(_aListBox,{_oNo,;
		NF1,;
		_cTipo,;
		NF4,;
		_aFiliais[1,3],;
		"",;
		"",;
		"",;
		"Não transmitida",;
		"",;
		"",;
		_aMsg,;
		"NF não encontrada no SPED TSS"})
    EndIf
EndIf

AADD(_cRet,{_aListBox[1,9],_aListBox[1,8]})

RETURN(_cRet)
                                  


//Gilberto Franco Junior -  Antigo relatorio ALUFIS07 - 20150701

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFIS07  ³AUTOR: ³Fernando Avelar        ³DATA: ³ 22/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Gerar relatório anteriormente gerado no SIGARPM - DACOM    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³25/01/12³Alteracao do campo de qtde para 4 casas       ³±±
±±³               ³        ³decimais. Chamado 236.346                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³25/09/14³alterado consulta dos dados por query no banco³±±
±±³               ³        ³de dados cm os filtros. Chamado  305562       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³19/03/15³TRAZ NOTAS DE COMPLEMENTO COM QUANTIDADE ZERO ³±±
±±³               ³        ³Chamado:  317257                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Gilberto Franco   ³09/06/2015³Inclusão do parametro filial na query                                                                  ³±±
±±³               ³        ³Chamado:  323196                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Gilberto Franco   ³12/06/2015³Inclusão coluna doc de origem                                                                 ³±±
±±³               ³        ³Chamado:  324108                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                                                                                                                                                                                                               
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

User Function ALUFIS07()

Local cDesc1  := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2  := "de acordo com os parametros informados pelo usuario."
Local cDesc3  := "DACOM"
Local cPict   := ""
Local titulo  := "DACOM"
Local nLin    := 80
Local Cabec1  := "FILIAL   NF      EMISSAO      PRODUTO     DESCR.                  GRUP  CF       QUANT.      TOTAL       IPI          COFINS      PIS        COF.-PAUTA    PIS-PAUTA  CLIENTE         PESO      VOLUME       NF ORIG       "       
//                01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19
Local Cabec2  := ""
Local imprime := .T.
Local aOrd := {}
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 80
Private tamanho     := "G"
Private nomeprog    := "ALUFIS07" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cPerg       := "ALUFIS07"
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "ALUFIS07" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString     := "SD2"

pergunte(cPerg,.F.)
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return()
  


//Gilberto Franco Junior- Antigo relatorio ALUFIS07 - 20150701

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFIS07  ³AUTOR: ³Fernando Avelar        ³DATA: ³ 22/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Função auxiliar para geração do relatório                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


Local nOrdem
Local _cPis
Local _cCof
Local _cDesc
Local _cPeso
Local _cVolume
Local _cNreduz
Local _cTipo
Local _cQuery := ""
Local nRegs := 0

dbSelectArea(cString)
dbSetOrder(5)

// Ricardo Lima -25/09/14

_cQuery := " SELECT * FROM "+ RetSqlName("SD2") +" D2 "
_cQuery += " INNER JOIN "+ RetSqlName("SF2") +" F2 ON F2_FILIAL=D2_FILIAL AND F2_DOC=D2_DOC AND F2_SERIE=D2_SERIE AND F2_CLIENTE=D2_CLIENTE AND F2_LOJA=D2_LOJA AND F2.D_E_L_E_T_ = ' ' "
_cQuery += " WHERE D2_EMISSAO BETWEEN '"+ DtoS(mv_par01) +"' AND '"+ DtoS(mv_par02) +"' "
_cQuery += " AND (SUBSTR(D2_CF,2,3) NOT IN ('905','924','920','921','901') OR (SUBSTR(D2_CF,2,3) = '949' AND D2_TIPO = 'N' )) "
//_cQuery += " AND D2_QUANT <> 0 AND F2.F2_DUPL <> ' ' "  // RICARDO LIMA - 19/03/15
_cQuery += " AND F2.F2_DUPL <> ' ' "  // RICARDO LIMA - 19/03/15
//_cQuery += " AND D2_FILIAL = '"+ xFilial("SD2") +"' AND D2.D_E_L_E_T_ = ' ' "
_cQuery += " AND D2_FILIAL  BETWEEN '"+ mv_par15+"' AND '"+mv_par16+"' " //Inclusão do parametro filial na query
_cQuery += " AND D2.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY D2_FILIAL, D2_EMISSAO, D2_NUMSEQ "

_cQuery  := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRD2", .F.)
Count to nRegs

SetRegua(nRegs)

dbSelectArea("TRD2")
dbGotop()

While TRD2->(!EOF())
	
			If lAbortPrint
				@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
				Exit
			Endif
			
			If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 8
			Endif
			
			_cPis    := Posicione("SB1",1,xFilial("SB1")+TRD2->D2_COD,"SB1->B1_VLR_PIS")
			_cCof    := Posicione("SB1",1,xFilial("SB1")+TRD2->D2_COD,"SB1->B1_VLR_COF")
			_cDesc   := Posicione("SB1",1,xFilial("SB1")+TRD2->D2_COD,"SB1->B1_DESC")
			_cPeso   := Posicione("SB1",1,xFilial("SB1")+TRD2->D2_COD,"SB1->B1_PESO")
			_cVolume := Posicione("SB1",1,xFilial("SB1")+TRD2->D2_COD,"SB1->B1_A_VOLUM")
			_cNreduz := Posicione("SA1",1,xFilial("SA1")+TRD2->D2_CLIENTE,"SA1->A1_NREDUZ")
			
			
			@nLin,000 PSAY TRD2->D2_FILIAL			
			@nLin,005 PSAY TRD2->D2_DOC 
			@nLin,017 PSAY DTOC(STOD(TRD2->D2_EMISSAO))
			@nLin,030 PSAY TRD2->D2_COD
			@nLin,041 PSAY SubStr(_cDesc,1,25)
			@nLin,068 PSAY TRD2->D2_GRUPO
			@nLin,073 PSAY TRD2->D2_CF
			@nLin,078 PSAY Transform(TRD2->D2_QUANT,"@E 999,999.9999") //Alberto - 25/01/12 - Alteracao das casas decimais
			@nLin,091 PSAY Transform(TRD2->D2_TOTAL,"@E 999,999,999.99") // Gilberto - 09/06/2015 - Alteração das casas decimais
			@nLin,103 PSAY Transform(TRD2->D2_VALIPI,"@E 999,999.99")
			@nLin,115 PSAY Transform(TRD2->D2_VALIMP5,"@E 999,999.99")
			@nLin,127 PSAY Transform(TRD2->D2_VALIMP6,"@E 999,999.99")
			@nLin,139 PSAY Transform(_cCof,"@E 999,999.999") //Alberto - 25/01/12 - Alteracao das casas decimais
			@nLin,152 PSAY Transform(_cPis,"@E 999,999.999") //Alberto - 25/01/12 - Alteracao das casas decimais
			@nLin,165 PSAY SubStr(_cNreduz,1,25)
			@nLin,185 PSAY _cPeso
			@nLin,193 PSAY _cVolume
			@nLin,205 PSAY TRD2->D2_NFORI // Gilberto - 12/06/2015 - Inclusão coluna doc de origem
			 INCREGUA() 
			
			nlin++
	
	TRD2->(dbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

dbSelectArea("TRD2")
dbclosearea()

Return()
*/ 


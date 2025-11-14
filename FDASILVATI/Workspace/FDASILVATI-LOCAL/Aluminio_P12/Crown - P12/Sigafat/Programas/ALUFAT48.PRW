#INCLUDE "SIGAWIN.CH"                 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : ALUFAT48 บ Autor : Marcos Vieira      บ Data :  18/07/2008 บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Automatizar o processo de geracao de Credito de Sucatas.   บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   : ALUFAT48                                                   บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros:                                                            บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   :                                                            บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       :                                                            บฑฑ
ฑฑศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ALUFAT48()      
*  
Local _aArea      := GetArea()
Private _cPerg    := "CRWCSU"
Private _cArq     := ""
Private _aCampos  := {}
Private _cMarca	  := GetMark()
Private _lInverte := .F.
Private ccadastro := "Selecionar Nota Fiscal de Beneficiamento de Sucatas"
Private aRotina   := {}
*
AjustaSx1() 	// Verifica as perguntas selecionadas
IF !Pergunte(_cPerg,.T.)  
  Return
ENDIF
*   
IF SELECT("TRB") > 0 
  dbSelectArea ("TRB")
  dbCloseArea ()
ENDIF   
*
_cProd    := ALLTRIM(MV_PAR01)
_cProdAll := "('"
_nPosProd := 1
*
FOR i := 1 TO LEN(_cProd)
  IF SUBSTR(_cProd,i,1) = "*"
    _cProdAll += SUBSTR(_cProd , _nPosProd , i - _nPosProd)+"','"
    _nPosProd := i + 1
  ENDIF  
NEXT 
*
IF i <> _nPosProd
  _cProdAll += SUBSTR(_cProd , _nPosProd , i - _nPosProd)+"')"
ENDIF
*
_cQuery := ""
_cQuery += " SELECT '  ' OK,D2_COD,D2_DOC,D2_SERIE,D2_EMISSAO,D2_QUANT,D2_CLIENTE,D2_LOJA,D2_ITEM"
_cQuery += " FROM  "+RETSQLNAME('SD2')
_cQuery += " WHERE D_E_L_E_T_ <> '*'" 
_cQuery += " AND D2_FILIAL  = '"+XFILIAL('SD2')+"'"
_cQuery += " AND D2_CLIENTE = '"+MV_PAR02+"'" 
_cQuery += " AND D2_LOJA    = '"+MV_PAR03+"'"   
_cQuery += " AND D2_TES     = '"+MV_PAR04+"'"     
_cQuery += " AND D2_TIPO    = 'B'"     
_cQuery += " AND D2_A_CTCR = ''"                  
_cQuery += " AND D2_COD IN     "+_cProdAll  
_cQuery += " ORDER BY D2_COD"
_cQuery := ChangeQuery(_cQuery)
TCQUERY _cQuery NEW ALIAS "TRB" 
TCSETFIELD("TRB","D2_EMISSAO","D")
*
dbSelectArea("TRB")
dbGoTop()
*
_cArq := CriaTrab(Nil,.F.)
Copy to &_cArq          
TRB->(DbCloseArea()) 
*
IF SELECT("TMPSUC") > 0 
  dbSelectArea ("TMPSUC")
  dbCloseArea ()
ENDIF                              
*
dbUseArea(.T.,, _cArq , "TMPSUC" ,.T.,.F.)
*
dbSelectArea("TMPSUC")
dbGoTop()
IF !EOF()
  *
  AADD(arotina,{"Imprimir"	,'EXECBLOCK("IMPNFBNF",.f.,.f.)',0,6})
  AADD(arotina,{"Gerar"		,'EXECBLOCK("GERAFINA",.f.,.f.)',0,6})
  AADD(arotina,{"Estornar"	,'EXECBLOCK("ESTOFINA",.f.,.f.)',0,6})
  *
  AADD(_aCampos,{ "OK"    		,Nil,	"Flag"				})
  AADD(_aCampos,{ "D2_COD"  	,Nil,	"Cod.Produto"		})
  AADD(_aCampos,{ "D2_DOC"		,Nil,	"Nota Fiscal"		})
  AADD(_aCampos,{ "D2_SERIE"	,Nil,	"S้rie"				}) 
  AADD(_aCampos,{ "D2_EMISSAO"	,Nil,	"Emissใo"			})
  AADD(_aCampos,{ "D2_QUANT"	,Nil,	"Quantidade"		}) 
  AADD(_aCampos,{ "D2_CLIENTE"	,Nil,	"Cod.Cliente"		}) 
  AADD(_aCampos,{ "D2_LOJA"		,Nil,	"Loja"				})
  *                                             
  MarkBrow("TMPSUC","OK",,_aCampos,@_lInverte,@_cMarca)    
  *      
  dbSelectArea ("TMPSUC")
  dbCloseArea ()
  *
  IF FILE(_cArq+GetDBExtension())     		//Elimina o arquivo de trabalho
    fErase(_cArq+GetDBExtension())
  ENDIF    
  *  
ELSE
  MsgInfo("Nใo hแ dados para sele็ใo.")     
ENDIF
*
RestArea(_aArea)
*
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : IMPNFBNF บ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Imprime NF's selecionadas.                                 บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function IMPNFBNF()  
*
Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relat๓rio de Cr้dito de Sucatas."
Local cPict        := ""
Local titulo       := "CREDITO DE SUCATAS"
Local nLin         := 80
Local Cabec1       := "COD.PRODUTO       NUM.NF/SERIE   EMISSAO      QUANTIDADE          "
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd         := {}
Local _nContador   := 0
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 80
Private tamanho    := "P"
Private nomeprog   := "ALUFAT48" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := "CRWCSU"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 1
Private wnrel      := "ALUFAT48" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "SD2"
Private _nConta    := 0
*
dbSelectArea("TMPSUC")
dbGoTop()
WHILE !EOF()
  IF TMPSUC->(MARKED("OK"))
    _nConta++
  ELSE
    RecLock("TMPSUC",.F.)
    dbDelete()
    MsUnlock()
  ENDIF
  *
  dbSkip()
  *
END    
*
IF _nConta > 0
  *
  AjustaSx1()
  Pergunte(cPerg,.F.)                        
  *
  wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)
  *
  If nLastKey == 27
	Return
  Endif
  *
  SetDefault(aReturn,cString)
  *
  If nLastKey == 27
	Return
  Endif
  *
  nTipo := If(aReturn[4]==1,15,18)
  *
  RptStatus({|| IMPCRSU(Cabec1,Cabec2,Titulo,nLin)},FunName() + " - " + Titulo,"Gerando relatorio...") 
  *
  MarkBRefresh()    
  CloseBrowse()   
  *  
ELSE
  MsgInfo("Nใo hแ nenhum item selecionado para a impressใo.")    
  *
  dbSelectArea("TMPSUC")
  dbGoTop()
ENDIF
*
Return 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : IMPCRSU  บ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Imprime NF's selecionadas.                                 บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function IMPCRSU(Cabec1,Cabec2,Titulo,nLin)
*
_nTotGPRD := 0
*     
dbSelectArea("TMPSUC")
dbGoTop()           
SetRegua(RecCount())
WHILE !EOF()  
  *                   
  _nTotPPRD := 0	  
  _cProd    := TMPSUC->D2_COD 
  *
  WHILE TMPSUC->D2_COD = _cProd
    Incregua()
	*
	IF nLin > 60
	  Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	  nLin := 8
	ENDIF   
	*
	IF lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		EXIT
	ENDIF
	*        
    @ nLin, 000 PSAY TMPSUC->D2_COD
	@ nLin, 018 PSAY TMPSUC->D2_DOC+"/"+TMPSUC->D2_SERIE
	@ nLin, 033 PSAY TMPSUC->D2_EMISSAO
	@ nLin, 042 PSAY TMPSUC->D2_QUANT 	Picture "@E 999,999,999.99"
	*
	nLin      += 1
    _nTotPPRD += TMPSUC->D2_QUANT
    _nTotGPRD += TMPSUC->D2_QUANT
    *
    DBSelectArea("TMPSUC")
    DBSkip()
  END
  *
  IF !EMPTY(_nTotPPRD)
    nLin += 1
    *
    @ nLin, 000 PSAY "TOTAL DO PRODUTO "+ALLTRIM(_cProd)+".:"
	@ nLin, 042 PSAY _nTotPPRD Picture "@E 999,999,999.99"
    *
    nLin += 2                                                                                          
  ENDIF
END
*
IF !EMPTY(_nTotGPRD)
  nLin += 1
  *
  @ nLin, 000 PSAY "TOTAL GERAL DOS PRODUTO.:"
  @ nLin, 038 PSAY _nTotGPRD Picture "@E 999,999,999,999.99"
  *
  nLin += 4                                                                                          
  *
ENDIF  
*
SET DEVICE TO SCREEN
*
IF aReturn[5]==1
  dbCommitAll()
  SET PRINTER TO
  OurSpool(wnrel)
ENDIF
*
MS_FLUSH()
*            
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : GERAFINA บ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Gera duplicata no Financeiro.                              บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER FUNCTION GERAFINA()
*
Private _oDlg,_oBtn    
Private _lRet      := .F.
Private _nValCred  :=_nCustConv := _nDolarMed :=  _nTotGPRD:= 0.0000
Private _cCartaCRD := SPACE(10)
* 
dbSelectArea("TMPSUC")
dbGoTop()
WHILE !EOF()
  IF TMPSUC->(MARKED("OK"))
    _nTotGPRD += TMPSUC->D2_QUANT
  ELSE
    RecLock("TMPSUC",.F.)
    dbDelete()
    MsUnlock()
  ENDIF
  *
  dbSkip()
  *
END    
*
IF EMPTY(_nTotGPRD)
  MsgInfo("Nใo hแ item selecionado para o calculo.")    
ELSE  
  * 
  Define Dialog _oDlg From 000,000 To 300, 430 Title "Cr้dito de Sucatas" Pixel
  @ 010,055 SAY " C A L C U L O     D O    C R ษ D I T O"	Size 100,20 Of _oDlg Pixel Color CLR_HBLUE  
  @ 030,015 SAY "Qtd.Selecionada?     "  
  @ 050,015 SAY "Carta de Cr้dito?    " 
  @ 070,015 SAY "Custo de Conversใo?  "  
  @ 090,015 SAY "Dolar M้dio?         " 
  *                                                               
  @ 026,070 MSGET _nTotGPRD		PICTURE "@E 99,999,999.9999" 	SIZE 80,10 Of _oDlg Pixel Center WHEN .F.
  @ 046,070 MSGET _cCartaCRD 	PICTURE "9999999999"			SIZE 80,10 Of _oDlg Pixel Center Valid NaoVazio().AND. VLDCARTCR()
  @ 066,070 MSGET _nCustConv	PICTURE "@E 99,999.9999" 		SIZE 80,10 Of _oDlg Pixel Center Valid NaoVazio()
  @ 086,070 MSGET _nDolarMed 	PICTURE "@E 99,999.9999" 		SIZE 80,10 Of _oDlg Pixel Center Valid NaoVazio().AND. VLDVLCRED()
  * 
  Define SButton _oBtn From 125,080 Type  1 Enable Of _oDlg Action (_lRet:=.T.,_oDlg:End())
  Define SButton _oBtn From 125,120 Type  2 Enable Of _oDlg Action (_oDlg:End())
  *
  Activate Dialog _oDlg Centered
  *
ENDIF  
*
IF _lRet
  MsAguarde({|| GERATITFIN() },"Aguarde","Gerando titulo no financeiro...")
ENDIF
*
MarkBRefresh()    
CloseBrowse()   
*  
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : VLDVLCREDบ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Calcula o valor do credito.                                บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static FUNCTION VLDVLCRED()
*
_nValCred := (_nTotGPRD*_nCustConv)*_nDolarMed
*
@ 110,015 SAY "Valor do Cr้dito.    " 					SIZE 100,09 Of _oDlg Pixel Color CLR_HBLUE
@ 106,070 MSGET _nValCred PICTURE "@E 99,999,999.9999" 	SIZE 080,10 Of _oDlg Pixel Center WHEN .F.
*
Return .t.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : VLDCARTCRบ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : valida se carta de credito ja nao foi utilizada.           บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static FUNCTION VLDCARTCR()
*
Local _lOK := .T.
*
DbSelectArea("SE2")
DbOrderNickName("E2_A_CTCR")
IF DbSeek(xFilial("SE2")+_cCartaCRD)
  MsgInfo("Esta carta de Cr้dito jแ esta relacionada ao Titulo "+SE2->E2_PREFIXO+" "+SE2->E2_NUM+"."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+ ;
          "Digite uma Carta de D้bito que ainda nใo tenha sido usado.")
  _lOK := .F.
ENDIF
*
Return(_lOK) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma :GERATITFIN บ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao:Calcula o valor do credito.                                  บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static FUNCTION GERATITFIN()
*
// Carregar variaveis do ExecAuto
lMsErroAuto := .F. 
_cNumTit    := U_CRWCBV03()         
_cNomFor    := Posicione("SA2",1,xFilial("SA2")+MV_PAR02+MV_PAR03,"A2_NOME")
*
_aSE2Inc := {	{"E2_NUM"    	,	_cNumTit				,	NIL},;
				{"E2_PREFIXO"	,	"SUP"					,	NIL},;
				{"E2_TIPO"		,	"NDF"					,	NIL},;
				{"E2_FORNECE"	,	MV_PAR02				,	NIL},;
				{"E2_LOJA"		,	MV_PAR03				,	NIL},;  
				{"E2_NOMFOR"  	, 	_cNomFor				,	NIL},;  
                {"E2_NATUREZ"  	, 	MV_PAR05				,	NIL},;  				
				{"E2_EMISSAO"	,	dDataBase				,	NIL},;
				{"E2_VENCTO"	,	dDataBase				,	NIL},;
				{"E2_VENCREA"	,	DataValida(dDataBase)	,	NIL},;
				{"E2_HIST"		,	"CREDITO DE SUCATA"		,	NIL},;
				{"E2_VALOR"		,	_nValCred				,	NIL},;
				{"E2_ORIGEM"	,	"ALUFAT48"				,	NIL},;
				{"E2_DIVERG" 	, 	"N"						,	NIL},;
				{"E2_A_CTCR"	,	_cCartaCRD				,	NIL}} 
*
MSExecAuto({|x,y| Fina050(x,y)},_aSE2Inc,,3)
*
IF lMsErroAuto
  MostraErro()
  Return()
EndIf
*
dbSelectArea("TMPSUC")
dbGoTop()
WHILE !EOF() 
  dbSelectArea("SD2")
  dbSetOrder(3)
  IF dbSeek(xFilial("SD2")+TMPSUC->D2_DOC+TMPSUC->D2_SERIE+TMPSUC->D2_CLIENTE+TMPSUC->D2_LOJA+TMPSUC->D2_COD+TMPSUC->D2_ITEM)
    RECLOCK("SD2",.F.)
    D2_A_CTCR := _cCartaCRD
    MSUNLOCK()
  ENDIF 
  *
  dbSelectArea("TMPSUC")
  dbSkip()
  *
END
*
MsgInfo("Foi gerado o titulo "+SE2->E2_PREFIXO+" "+SE2->E2_NUM+" no contas a Pagar.")
*
Return .t. 
   
            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : ESTOFINA บ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Estorna titulo gerado.                                     บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ESTOFINA()  
Private _oDlg,_oBtn    
Private _lRet      := .F.
Private _cCartaCRD := SPACE(10)
* 
Define Dialog _oDlg From 000,000 To 300, 430 Title "Cr้dito de Sucatas" Pixel
@ 010,055 SAY "E S T O R N O     D O    C R ษ D I T O"	SIZE 100,020 Of _oDlg Pixel Color CLR_HBLUE  
@ 050,015 SAY "Carta de Cr้dito?    "                                                                 
@ 046,070 MSGET _cCartaCRD 	PICTURE "9999999999"		SIZE 080,010 Of _oDlg Pixel Center Valid NaoVazio() .AND.VLDESTFIN() 
* 
Define SButton _oBtn From 125,080 Type  1 Enable Of _oDlg Action (_lRet:=.T.,_oDlg:End())
Define SButton _oBtn From 125,120 Type  2 Enable Of _oDlg Action (_oDlg:End())
*
Activate Dialog _oDlg Centered
*
IF _lRet
  MsAguarde({|| ESTTITFIN() },"Aguarde","Estornando titulo no financeiro...")
ENDIF
*
MarkBRefresh()    
CloseBrowse()   
*  
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : VLDESTFIN บ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬออออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Valida existencia da carta de credito no financeiro.        บฑฑ
ฑฑฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static FUNCTION VLDESTFIN()
*
Local _lOK := .T.
*
DbSelectArea("SE2")
DbOrderNickName("E2_A_CTCR")
IF DbSeek(xFilial("SE2")+_cCartaCRD)
  IF SE2->E2_SALDO <> SE2->E2_VALOR
    MsgInfo("O Titulo gerado por esta Carta de Cr้dito nใo pode ser estornado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+ ;
            "O Titulo "+SE2->E2_PREFIXO+" "+SE2->E2_NUM+" jแ foi movimentado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+ ;
            "Para estornar esta Carta de Cr้dito ้ necessแrio que sejam estornadas todas as movimenta็oes geradas pelo titulo.")
    _lOK := .F.
  ENDIF
ELSE
  MsgInfo("Nใo hแ Titulo relacionado a esta Carta de Cr้dito.")
  _lOK := .F.  
ENDIF
*
Return(_lOK)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : ESTTITFIN บ Autor : Marcos Vieira      บ Data : 18/07/2008  บฑฑ
ฑฑฬออออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Valida existencia da carta de credito no financeiro.        บฑฑ
ฑฑฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static FUNCTION ESTTITFIN()         
*
lMsErroAuto := .F.
*
DbSelectArea("SE2")
DbOrderNickName("E2_A_CTCR")
DbSeek(xFilial("SE2")+_cCartaCRD)
*
_aSE2Excl := {	{"E2_PREFIXO" 	,SE2->E2_PREFIXO	,Nil},;
           		{"E2_NUM"	  	,SE2->E2_NUM 		,Nil},; 
           		{"E2_PARCELA" 	,SE2->E2_PARCELA   	,Nil},;
           		{"E2_TIPO"	  	,SE2->E2_TIPO      	,Nil},;
           		{"E2_FORNECE" 	,SE2->E2_FORNECE	,Nil},;
           		{"E2_LOJA"	  	,SE2->E2_LOJA      	,Nil}}
*  
MSExecAuto({|x,y,z| Fina050(x,y,z)},_aSE2Excl,,5) //Exclusao
*
If lMsErroAuto
  MostraErro()
  Return()
Endif
*
DbSelectArea("SD2")
DbOrderNickName("D2_A_CTCR")             
DbSeek(xFilial("SD2")+_cCartaCRD)
WHILE !EOF() .AND. xFilial("SD2") = SD2->D2_FILIAL .AND. SD2->D2_A_CTCR = _cCartaCRD
  RecLock("SD2",.F.)
  SD2->D2_A_CTCR := ""
  MsUnlock()
  * 
  dbSkip()
  *
END
*
*
MsgInfo("As movimenta็๕es geradas por esta Carta de Cr้dito foram estornadas.")
*
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออออออออออออออหออออออออออออออออออออออออออออหอออออออออออออออออออปฑฑ
ฑฑบPrograma  : AjustaSX1 บAutor : Marcos Vieira       บData : 18/07/2008  บฑฑ
ฑฑฬออออออออออออออออออออออสออออออออออออออออออออออออออออสอออออออออออออออออออนฑฑ
ฑฑบDescricao : Cria pergunta no SX1.                                      บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1                                                
*
Local cAlias	 :=	Alias()
Local aRegistros :=	{}
Local nx
*
PutSx1(_cPerg,"01","Produtos?   ","","","mv_ch1","C",40,0,0,"C","NaoVazio()"	,"SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Codigo do Produto. Se houver mais de um "		, "produto, separe-os com o Simbolo *. Ex:"	, "402098016*402098004*402098017"},{},{})
PutSx1(_cPerg,"02","Fornecedor? ","","","mv_ch2","C",06,0,0,"C","NaoVazio()"	,"SA2","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o Fornecedor para o Filtro.     " 	, "                                       "									 },{},{})
PutSx1(_cPerg,"03","Loja?       ","","","mv_ch3","C",02,0,0,"C","NaoVazio()"	,""   ,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe a loja Fornecedor para o Filtro." 	, "                                    	  "									 },{},{})
PutSx1(_cPerg,"04","TES?        ","","","mv_ch4","C",03,0,0,"C","NaoVazio()"	,"SF4","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe a TES para o Filtro.            " 	, "                                       "									 },{},{})
PutSx1(_cPerg,"05","Natureza?   ","","","mv_ch5","C",10,0,0,"C","NaoVazio()"	,"SED","","","mv_par05","","","","","","","","","","","","","","","","",{"Informe a Natureza Financeiro do titulo " 	, "                                       "									 },{},{})
*
dbSelectArea(cAlias) 
*
Return
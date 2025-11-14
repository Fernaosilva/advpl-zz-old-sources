#include "Protheus.ch" 
#include "topconn.ch"
#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ALUFIN54 ³ Autor ³ Ricardo Lima                  ³ Data ³ 09/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Alteracao de Titulo, altera data de Vencimento         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Utilizado pelo Financeiro, Chamado: 353306				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³       ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN54()

Private oDlg     := Nil
Private cTitulo  := "Alteração Vencimento dos Titulos"
Private oOk      := LoadBitmap( GetResources(), "CHECKED"   )
Private oNo      := LoadBitmap( GetResources(), "UNCHECKED" )
Private i        := 0
Private cLine    := ""
Private nOpc     := 0
Private _aCombo	 := {"Todos","Somente com diferença"}
Private oLbx   := Nil
Private aVetor := {}
Private oTimer := Nil   
Private cClide  := Space(TamSX3("E1_CLIENTE")[1])
Private cCliAte := Space(TamSX3("E1_CLIENTE")[1])
Private cCodpgto := Space(TamSX3("E4_CODIGO")[1])
Private cVencrde  := CRIAVAR("E1_VENCREA")
Private cVencrAte := CRIAVAR("E1_VENCREA")
Private _nTotTit := SPACE(9999)
Private _lMark   := .F.

Private aVetor  := {}
Private _cCombo

cLine := "{IIf(aVetor[oLbx:nAt,1],oOk,oNo)"
For i:=2 To 18
   cLine += ",aVetor[oLbx:nAt]["+AllTrim(Str(i))+"]"
Next
cLine += "}"
bLine := &("{|| "+cLine+"}")

If Len(aVetor) = 0	 
    aAdd(aVetor,{ _lMark ,;
                     Space(TamSX3("E1_FILIAL") [1]),;
                     Space(TamSX3("E1_PREFIXO")[1]),;
                     Space(TamSX3("E1_NUM")    [1]),;
                     Space(TamSX3("E1_PARCELA")[1]),;
                     Space(TamSX3("E1_TIPO")   [1]),;
                     Space(TamSX3("E1_NATUREZ")[1]),;
                     Space(TamSX3("E1_CLIENTE")[1]),;
                     Space(TamSX3("E1_LOJA")   [1]),;
                     Space(TamSX3("E1_NOMCLI") [1]),;
                     Space(TamSX3("E1_EMISSAO")[1]),;
                     Space(TamSX3("E1_VENCTO") [1]),;
                     Space(TamSX3("E1_VENCREA")[1]),;
                     Space(TamSX3("E1_VALOR")  [1]),;
                     Space(TamSX3("E1_DTANTAL")[1]),;
                     Space(TamSX3("E1_A_USRAL")[1]),;
                     Space(TamSX3("E1_A_DTALT")[1]),;
                     Space(TamSX3("E1_A_HRALT")[1]) })  
End IF 	

//+-----------------------------------------------+
//| Monta a tela para usuario visualizar consulta |
//+-----------------------------------------------+
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 500,900 PIXEL
	@ 010,030 SAY "Cliente de" SIZE 50,009 OF oDlg PIXEL
	@ 010,070 MSGET cClide  F3 "SA1" Size 50,009 OF oDlg PIXEL
	@ 010,130 SAY "Cliente Ate" SIZE 50,009 OF oDlg PIXEL 
	@ 010,170 MSGET cCliAte F3 "SA1" Size 50,009 OF oDlg PIXEL
	
	@ 025,030 SAY "Vencimento de" SIZE 50,009 OF oDlg PIXEL
	@ 025,075 MSGET cVencrde  Size 45,009 OF oDlg PIXEL
	@ 025,130 SAY "Vencimento Ate" SIZE 50,009 OF oDlg PIXEL
	@ 025,175 MSGET cVencrAte  Size 45,009 OF oDlg PIXEL
	
	@ 010,230 SAY "Condição de Pagamento" SIZE 100,009 OF oDlg PIXEL 
	@ 010,300 MSGET cCodpgto F3 "SE4" Size 50,009 OF oDlg PIXEL 
      		
   	@ 025,300 BUTTON  "&Recalcular Vencimento" SIZE 64, 11 ACTION MsAguarde({|| AtuVtr() },"Aguarde","Atualizando Titulos...") Of oDlg PIXEL
   	
   	@ 025,400 BUTTON  "&Filtrar" SIZE 44, 11 ACTION MsAguarde({|| LoadEtq() },"Aguarde","Selecionando registros...") Of oDlg PIXEL 
   	
   	@ 40,10 LISTBOX oLbx FIELDS HEADER " ","Filial","Prefixo","Titulo","Parcela","Tipo","Natureza","Cliente","Loja","Nome","Emissão","Vencimento","Venc.Real","Valor","Dt Ant. Alt.","User Alt.","Dt Alt.","Hora Alt." SIZE 430,180 OF oDlg PIXEL// ON DBLCLICK( Fin54Des(@_lMark,@aVetor,@oLbx,aVetor[oLbx:nAt,1]) , alert("ok!") /*AjusRua(oLbx:nAt)*/ )
   	
   	If 	Len(aVetor) = 0
   		aAdd(aVetor,{.F.,"","","","","" ,"","","","","","","","","","","",""})
   	EndIf
   	oLbx:SetArray(aVetor)
	oLbx:bLine := bLine 
	oLbx:Refresh()
  
@ 230,010 SAY "Total de Titulos: " SIZE 50,009 OF oDlg PIXEL
@ 230,070 MSGET _nTotTit  Size 45,009 OF oDlg PIXEL WHEN .F.

@ 230,275 BUTTON  "&"+"Efetivar Alteração" SIZE 70, 11 ACTION MsAguarde({|| AJUSALT(), LoadEtq() },"Aguarde","Efetivando Alteração...") Of oDlg PIXEL
@ 230,350 BUTTON  "&"+"Exp. Excel" SIZE 44, 11 ACTION ExpExcel() Of oDlg PIXEL
@ 230,400 BUTTON  "&"+"Fechar" SIZE 44, 11 ACTION oDlg:End() Of oDlg PIXEL 
 

ACTIVATE MSDIALOG oDlg CENTER

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ LoadEtq  ³ Autor ³ Ricardo Lima          ³ Data ³ 21.06.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³  filtra os titulos para alteracao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function LoadEtq()

aVetor := {}  

If SELECT("TMP1") > 0
   DBSELECTAREA("TMP1")
   DBCLOSEAREA("TMP1")
Endif 

_cQuery := " SELECT * FROM " + RetSqlName("SE1") +" " 
_cQuery += " WHERE E1_CLIENTE BETWEEN '" + cClide + "' AND '" + cCliAte + "' "
_cQuery += " AND E1_VENCREA BETWEEN '" + dtos(cVencrde) + "' AND '" + dtos(cVencrAte) + "' "
_cQuery += " AND E1_SALDO > 0 AND E1_NUMBOR = ' ' "
_cQuery += " AND E1_A_VCORI <> ' ' "
_cQuery += " AND E1_TIPO = 'NF' "
_cQuery += " AND E1_A_DIVER <> 'S' "
_cQuery += " AND D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY E1_FILIAL, E1_EMISSAO "

TCQUERY _cQuery new alias "TMP1"

TMP1->(dbgotop())

While TMP1->(!EOF())
	
	aAdd(aVetor,{ .F. ,;
	TMP1->E1_FILIAL ,;
	TMP1->E1_PREFIXO , ; 
	TMP1->E1_NUM , ;
	TMP1->E1_PARCELA , ;
	TMP1->E1_TIPO , ;
	TMP1->E1_NATUREZ ,; 
	TMP1->E1_CLIENTE , ;
	TMP1->E1_LOJA , ;
	TMP1->E1_NOMCLI ,; 
	STOD(TMP1->E1_EMISSAO) ,; 
	STOD(TMP1->E1_VENCTO) , ;
	STOD(TMP1->E1_VENCREA) , ;
	Transform( TMP1->E1_VALOR, X3Picture("E1_VALOR")) ,;
	STOD(TMP1->E1_DTANTAL) ,;
	TMP1->E1_A_USRAL ,;
	TMP1->E1_A_DTALT ,;
	TMP1->E1_A_HRALT })
			
	TMP1->(DbSkip())
End

If Len(aVetor) = 0
	aAdd(aVetor,{.F. ,;
	Space(TamSX3("E1_FILIAL") [1]) ,; 
	Space(TamSX3("E1_PREFIXO")[1]) ,; 
	Space(TamSX3("E1_NUM")    [1]),;	
	Space(TamSX3("E1_PARCELA")[1]),;	
	Space(TamSX3("E1_TIPO")   [1]),;	
	Space(TamSX3("E1_NATUREZ")[1]),;	
	Space(TamSX3("E1_CLIENTE")[1]),;	
	Space(TamSX3("E1_LOJA")   [1]),;	
	Space(TamSX3("E1_NOMCLI") [1]),;	
	Space(TamSX3("E1_EMISSAO")[1]),;	
	Space(TamSX3("E1_VENCTO") [1]),;	
	Space(TamSX3("E1_VENCREA")[1]),; 
	Transform(0, X3Picture("E1_VALOR")),; 
	Space(TamSX3("E1_DTANTAL")[1]),;
	Space(TamSX3("E1_A_USRAL")[1]),;
	Space(TamSX3("E1_A_DTALT")[1]),;
	Space(TamSX3("E1_A_HRALT")[1]) })
	
	Aviso( "Titulos" , "Não ha Dados!" , {"Ok"} )
EndIf

_nTotTit := STR(len(aVetor))

oLbx:SetArray(aVetor)
oLbx:bLine := bLine  
oLbx:Refresh()

Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AtuVtr   ³ Autor ³ Ricardo Lima          ³ Data ³ 21.06.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza vetor con novos dados, altera vencimento do titulo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AtuVtr()

Local nQtdVt := len(aVetor)
Local aVencto := ""

if !Empty(aVetor[1][2])
 if !Empty(cCodpgto)

  For v:=1 to nQtdVt
   
  	aVencto := Condicao( 1 , cCodpgto , 0 , aVetor[v][11] , 0 )                          
  
  	IF EMPTY(aVetor[v][15]) .OR. !aVetor[v][1] 
  	 aVetor[v][1]  := .T.  	
  	 aVetor[v][15] := aVetor[v][12]
  	 aVetor[v][12] := aVencto[1][1]
  	 aVetor[v][13] := DataValida( aVencto[1][1] , .T.)
  	 aVetor[v][16] := cUsername
  	 aVetor[v][17] := DATE()
  	 aVetor[v][18] := Transform(Time(),"99:99")
  	ENDIF     

  next
  
  oLbx:Refresh() 

 else
  Aviso( "Condição Pagamento" , "Preencha a Condição de Pagamento e tenta Novamente." , {"Ok"} )
 endif

Else
 Aviso( "Não há Dados" , "Não há Dados, Preenche os Filtros e tente Novamente." , {"Ok"} )
Endif 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ExpExcel  ³ Autor ³ Ricardo Lima          ³ Data ³ 21.06.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza vetor con novos dados, altera vencimento do titulo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ExpExcel()

//Variaveis locais
Local _aCabec := {}
Local _aExcel := {}

If MsgYesNo("Deseja Exportar em Excel?" ,"AVISO")

	//Valida se MSExcel esta instalado
	If !ApOleClient("MSExcel")
	   	MsgAlert("Microsoft Excel não instalado!")
		Return Nil
	EndIf
		
	//Monta o cabecalho
	_aCabec := { " ","Filial","Prefixo","Titulo","Parcela","Tipo","Natureza","Cliente","Loja","Nome","Emissão","Vencimento","Venc.Real","Valor","Dt Ant. Alt.","User Alt.","Dt Alt.","Hora Alt."}
	
	//Abre MSExcel com os dados
	MsAguarde({|| DlgToExcel({ { "ARRAY" , , _aCabec , aVetor } }) },"Aguarde","Exportando em Excel...")
	 
EndIf

Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AJUSALT  ³ Autor ³ Ricardo Lima          ³ Data ³ 21.06.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza vetor con novos dados, altera vencimento do titulo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AJUSALT()

LOCAL aArray  := {}
LOCAL aTiRec  := {}
Local nQtdVtr := len(aVetor)
Local aVencto := ""

PRIVATE lMsErroAuto := .F.

For v := 1 to nQtdVtr

 DbSelectArea("SE1") 
 DbSetOrder(2)  //E1_FILIAL //E1_CLIENTE //E1_LOJA //E1_PREFIXO //E1_NUM //E1_PARCELA //E1_TIPO //R_E_C_N_O_ //D_E_L_E_T_
 if DbSeek( aVetor[v][2] + aVetor[v][8] + aVetor[v][9] + aVetor[v][3] + aVetor[v][4] + aVetor[v][5] )
 
 /*aArray := { { "E1_FILIAL"  , SE1->E1_FILIAL  , NIL },;
              { "E1_PREFIXO" , SE1->E1_PREFIXO , NIL },;
              { "E1_NUM"     , SE1->E1_NUM     , NIL },;             
              { "E1_PARCELA" , SE1->E1_PARCELA , NIL },;   
              { "E1_TIPO"    , SE1->E1_TIPO    , NIL },;
              { "E1_VENCREA" , aVetor[v][13]   , NIL },; 
              { "E1_DTANTAL" , aVetor[v][15]   , NIL },;
              { "E1_A_USRAL" , aVetor[v][16]   , NIL },;
              { "E1_A_DTALT" , aVetor[v][17]   , NIL },;
              { "E1_A_HRALT" , aVetor[v][18]   , NIL } }  */              
  
 IF aVetor[v][1]
  RecLock("SE1",.F.)
   SE1->E1_VENCREA := aVetor[v][13]
   SE1->E1_DTANTAL := aVetor[v][15]
   SE1->E1_A_USRAL := aVetor[v][16]
   SE1->E1_A_DTALT := aVetor[v][17]
   SE1->E1_A_HRALT := aVetor[v][18]
  MsUnlock() 
 ENDIF 
  /*MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 4)
 
  If lMsErroAuto
   MostraErro()
  Else
   Alert("Título alterado com sucesso!")
  Endif */
 
 endif
next 

Return
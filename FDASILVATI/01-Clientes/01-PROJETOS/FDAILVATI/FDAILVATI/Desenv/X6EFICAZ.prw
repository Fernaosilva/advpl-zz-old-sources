#include 'protheus.ch'
#include 'parmtype.ch'

user function X6EFICAZ()

PRIVATE lChkATF		:= .T.
PRIVATE lChkCOM		:= .T.
PRIVATE lChkCTB		:= .T.
PRIVATE lChkEST		:= .T.
PRIVATE lChkFAT		:= .T.
PRIVATE lChkFIN		:= .T.
PRIVATE lChkFIS		:= .T.

DEFINE DIALOG oDlg TITLE "Parametrização Eficaz" FROM 180,180 TO 380,502 PIXEL
   lCheck := .T.    // Usando New   
   oChkATF := TCheckBox():New(10,05,'01 - Ativo Fixo'		,bSETGET(lChkATF),oDlg,100,210,,,,,,,,.T.,,,)
   oChkCOM := TCheckBox():New(20,05,'02 - Compras'			,bSETGET(lChkCOM),oDlg,100,210,,,,,,,,.T.,,,)
   oChkEST := TCheckBox():New(30,05,'04 - Estoque/Custos'	,bSETGET(lChkEST),oDlg,100,210,,,,,,,,.T.,,,)
   oChkFAT := TCheckBox():New(40,05,'05 - Faturamento'		,bSETGET(lChkFAT),oDlg,100,210,,,,,,,,.T.,,,)
   oChkFIN := TCheckBox():New(50,05,'06 - Financeiro'		,bSETGET(lChkFIN),oDlg,100,210,,,,,,,,.T.,,,)
   oChkFIS := TCheckBox():New(60,05,'09 - Livross Fiscais'	,bSETGET(lChkFIS),oDlg,100,210,,,,,,,,.T.,,,)
   oChkCTB := TCheckBox():New(70,05,'34 - Contabilidade'	,bSETGET(lChkCTB),oDlg,100,210,,,,,,,,.T.,,,)
   
   // Usando Create
   //oCheck6 := TCheckBox():Create( oDlg,{||lCheck},61,01,'CheckBox 006',100,210,,,,,,,,.T.,'CheckBox 006',,)
   //oCheck7 := TCheckBox():Create( oDlg,{||lCheck},71,01,'CheckBox 007',100,210,,,,,,,,.T.,'CheckBox 007',,)
   //oTButton1 := TButton():New( 080,  25, "Todos",oDlg,{||alert("Executar")}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
   oTButton1 := TButton():New( 080,  75, "Executar",oDlg,{||u_ALTERSX6()}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
   oTButton2 := TButton():New( 080, 120, "Cancelar",oDlg,{||oDLG:End()}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
ACTIVATE DIALOG oDlg CENTERED	


User Function ALTERSX6()
 
	If lChkATF	= .T.
		msGalert("Modulo Ativo Fixo selecionado")
	endif
	If lChkCOM	= .T.
		msGalert("Modulo Compras selecionado")
	endif
	If lChkEST	= .T.
		msGalert("Modulo Estoque/Custos selecionado")
	endif
	If lChkFAT	= .T.
		msGalert("Modulo Faturamento selecionado")
	endif
	If lChkFIN	= .T.
		msGalert("Modulo Financeiro selecionado")
	endif
	If lChkFIS	= .T.
		msGalert("Modulo Fiscal selecionado")
	endif
	If lChkCTB	= .T.
		msGalert("Modulo Contabilidade Gerencial selecionado")
	endif
/*	
lChkCOM	= .T.
lChkCTB	= .T.
lChkEST	= .T.
lChkFAT	= .T.
lChkFIN	= .T.
lChkFIS	= .T.
*/

return
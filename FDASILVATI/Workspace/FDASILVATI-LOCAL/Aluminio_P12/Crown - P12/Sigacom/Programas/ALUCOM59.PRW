#include "rwmake.ch"       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ALUCOM59   ³AUTOR: ³Alex Borges (MRC)      ³DATA: ³ 31/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Cadastro de Grupo de aprovação por Tipo e Grupo de Produto.³±±
±±³          ³ Projeto SEA II.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³31/07/14³ Chamado 301935                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³13/10/14³ Chamado 301935 - Mudanca de escopo Prj SEAII ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
User Function ALUCOM59()        

//AxCadastro("PCF","Cadastro de Grupo de Aprovação por Tipo e Grupo de produto")// Alex Borges 13/10/2014 - 
AxCadastro("PCF","Cadastro de Usuarios RH")  

Return  

User Function VLDCOM59(Usuario)

lRet := .F.
//Verifica se ja existe o registro na tabela PCF
dbSelectArea("PCF")
PCF->(dbGotop())
If dbSeek(xFilial("PCF")+Usuario)
	lRet := .T.
EndIf

Return lRet 

/*User Function VldPCF

lRet := .T.
//Verifica se ja existe o registro na tabela PCF
dbSelectArea("PCF")
PCF->(dbGotop())
If dbSeek(xFilial("PCF")+M->PCF_TIPO+M->PCF_GRUPO)
	MsgAlert("Registro ja existente!")
	lRet := .F.
EndIf

Return lRet 

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM59CP ³ Autor ³ Alex Borges(MR)        ³ Data ³ 01/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta Padrao Grupo de Aprovacao       					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß



User Function COM59CP()

//Variaveis Locais
Local bRet := .F.
//Local nPosCod  := aScan(_oBrowse:aHeader, {|x| alltrim(x[2]) == "AL_COD"})
//Local nPosDesc := aScan(_oBrowse:aHeader, {|x| alltrim(x[2]) == "AL_DESC"})

//Variaveis Privadas
Private cCodigo := M->PCF_APROV
Private cDesc   := POSICIONE("SAL",1,xFilial("SAL")+cCodigo,"AL_DESC")
Private cAlias1 := "TRBSAL" 

//Chama funcao para filtragem dos dados
MsAguarde( { || bRet := COM59FIL() }, "Grupo de Aprovacao", "Aguarde... Filtrando as Tabelas...", .T. )

//Fecha o Alias
If Select(cAlias1) > 0
	(cAlias1)->(dbCloseArea())
EndIf
 
Return(bRet)

Static Function COM59FIL()

//Variaveis Locais 
Local cQuery := ""
Local nList  := 0
Local _lRet  := .T.

//Variaveis Privadas
Private _bRet     := .F.
Private oDlgSAL   := nil
Private aDadosSAL := {}
 
//Query para filtrar as tabelas de precos
cQuery := " SELECT DISTINCT AL_COD,AL_DESC " 
cQuery += "   FROM " + RetSQLName("SAL")
cQuery += " WHERE AL_FILIAL = '"+xFilial("SAL")+"' "
cQuery += "   AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY AL_COD "

cAlias1:= CriaTrab(Nil,.F.)
DbUseArea(.T.,"TOPCONN", TCGENQRY(,,cQuery),cAlias1, .F., .T.)

//Valida se ha registros
(cAlias1)->(dbGoTop())
If (cAlias1)->(Eof())
	Aviso( "Grupo de Aprovacao" , "Não existem dados a consultar", {"Ok"} )
	Return .F.
Endif

//Grava registros e monta array 
While (cAlias1)->(!Eof())
	aAdd( aDadosSAL, { (cAlias1)->AL_COD, (cAlias1)->AL_DESC } )
	(cAlias1)->(dbSkip())
End

//Controle para posicionar a tela na tabela ja preenchida 
nList := aScan(aDadosSAL, {|x| alltrim(x[2]) == Alltrim(cCodigo)})
Iif(nList = 0,nList := 1,nList)
 
//Montagem da Tela
Define MsDialog oDlgSAL Title "Grupo de Aprovacao" From 0,0 To 280, 500 Of oMainWnd Pixel
@ 5,5 LISTBOX oLstSAL VAR lVarMat Fields HEADER "Grupo Aprovacao", "Descrição" SIZE 245,110 On DblClick ( COM59OK(oLstSAL:nAt, @aDadosSAL, @_bRet) ) OF oDlgSAL PIXEL
 
oLstSAL:SetArray(aDadosSAL)
oLstSAL:nAt := nList
oLstSAL:bLine := { || {aDadosSAL[oLstSAL:nAt,1], aDadosSAL[oLstSAL:nAt,2]}}
 
DEFINE SBUTTON FROM 122,5   TYPE 1  ACTION COM59OK(oLstSAL:nAt, @aDadosSAL, @_bRet) ENABLE OF oDlgSAL
DEFINE SBUTTON FROM 122,40  TYPE 2  ACTION oDlgSAL:End() ENABLE OF oDlgSAL
 
Activate MSDialog oDlgSAL Centered
 
Return _bRet
 
Static Function COM59OK(_nPos, aDadosSAL, _bRet)

//Atualiza as variaveis
_bRet    := .T. 
_cCodGrp := aDadosSAL[_nPos,1]

//Fecha a tela da consulta F3
oDlgSAL:End()
 
Return

//Variavel estatica que retorna para a consulta
Static _cCodGrp := Space(03)

User Function COM59RET()
Return(_cCodGrp)  */

#include "rwmake.ch"        
Template Function TPNA006()        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CPLACA,NOMCLIENTE,NOPCX,CPLACAN,_CAREA,_NREC")
SetPrvt("_CIND,ACAMPOS,_CFILTRO,CTRABSL1,DINDEXSL1,CCLIENTE")
SetPrvt("CCARRO,NANO,CTIPOVEN,_CALIAS2,_NORDER2,_NRECNO2")
SetPrvt("_CNUMPED,_CCARRO,_CPLACA,_CCLIENTE,_DDATA,_NVALORTOTAL")
SetPrvt("_CCONDICAO,_CVENDEDOR,_NENTRADA,ASTRU,ACAMPOS2,_CNOME")
SetPrvt("_CTELEFONE,_CENDERECO,_CMUNICIPIO,_CESTADO,_CBAIRRO,_CCEP")
SetPrvt("CARQTRAB,CCADASTRO,AROTINA,LREFRESH")  

ChkTemplate("PNEUS")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TPNA006  º Autor ³ Wanderley C. Jr    º Data ³ 27/12/01    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObjetivo  ³ Consultar todas as notas e seus respectivos produtos de    º±±
±±º          ³ cada placa de veiculo (Historico do Veiculo)               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObserv.   ³ Consulta Historico de Movimentacao do Veiculo              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TEMPLATE LOJA DE PNEUS - SIGALOJA                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
aRotina	:=	{ { "Pesquisar" ,"AxPesqui" , 0, 1 },; //"Pesquisar"
			  { "Visualizar","AxVisual" , 0, 2 },; //"Visualizar"
			  { "Incluir"   ,"AxInclui" , 0, 3 },; //"Incluir"
			  { "Alterar"   ,"AxAltera" , 0, 4 } ; //"Alterar"
			}							

cPlaca  := space(7)
lRefresh := .T.

@ 001,001 To 200,280 Dialog mkwdlg Title OemToAnsi("Atendimento ...")
@ 017,050 Say OemToAnsi("PLACA :")         Size 35,10 Object olblData
@ 027,050 Get cPlaca   Picture "@!"        Size 35,10 Object olblGin
@ 067,035 Say OemToAnsi("Pesquisar")       Size 35,10 Object olblData
@ 067,087 Say OemToAnsi("Sair")            Size 35,10 Object olblData
@ 047,035 BmpButton Type 1 Action A006Pesqui()
@ 047,077 BmpButton Type 2 Action Fechar()
Activate Dialog mkwdlg Centered

return

Static Function fechar()
  Close(mkwdlg)
  return
Return(.t.) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A006Pesqui ³ Autor ³ Wanderley Cinelli Jr³ Data ³ 27/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela com Detalhes do Atendimento                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TEMPLATE DE PNEUS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ---ÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A006Pesqui()

dbselectarea("SA1")
dbsetorder(1)
dbseek(xfilial("SA1")+sl1->l1_cliente)

_cFiltro  := "SL1->L1_PLACA = cPlaca"

cTrabSL1 := CriaTrab(nil,.f.)
DbSelectArea("SL1")
dIndexSL1 :="SL1->L1_FILIAL+DTOS(SL1->L1_EMISSAO)"
IndRegua("SL1",cTrabSL1,dIndexSL1,,_cFiltro,"Selecionando Atendimentos ..." )
dbgoTop()
go bottom

@ 137,200 TO 700,800  DIALOG oDlg TITLE "Ultimos Atendimentos ..."
@ 080,246         BUTTON "Detalhes..." SIZE 50,20 ACTION A006Nota()
@ 115,246         BUTTON "Sair" SIZE 50,20 ACTION Close(oDlg)
@ 3,35            BITMAP SIZE 230,55 FILE "cacute.bmp"
@ 65,8 TO 280,250 BROWSE "SL1" FIELDS aCampos
ACTIVATE DIALOG oDlg CENTERED

Return(.t.)        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A006Nota  ³ Autor ³ Wanderley C. Jr.     ³ Data ³ 27/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CRIA TELA COM DETALHES DO Atendimento                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TEMPLATE DE PNEUS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ---ÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A006Nota()

_cTelefone  := ""
_cNome      := ""
_cEndereco  := ""
_cMunicipio := ""
_cEstado    := ""
_cBairro    := ""
_cCEP       := ""

_cAlias2  := Alias()
_nOrder2  := Indexord()
_nRecno2  := Recno()

_cNumPed     := SL1->L1_NUM
_cPlaca      := SL1->L1_PLACA
_cCliente    := SL1->L1_CLIENTE
_dData       := SL1->L1_EMISSAO
_cModelo     := SL1->L1_MODELO
_cAnoFab     := SL1->L1_ANOFAB
_nValorTotal := SL1->L1_VLRLIQ
_cCondicao   := SL1->L1_CONDPG
_cVendedor   := SL1->L1_VEND
_nEntrada    := SL1->L1_ENTRADA

aStru     := {}
aCampos2  := {}

if vazio(_cNumPed)
   Return
endif

dbSelectArea("SA1")
dbSetOrder(1)

If dbSeek(xFilial("SA1")+_cCliente)
   _cNome      := SA1->A1_NOME
   _cTelefone  := SA1->A1_TEL
   _cEndereco  := SA1->A1_END
   _cMunicipio := SA1->A1_MUN
   _cEstado    := SA1->A1_EST
   _cBairro    := SA1->A1_BAIRRO
   _cCEP       := SA1->A1_CEP   
EndIF

AADD(aStru,{"DESCRICAO","C",20,0})
AADD(aStru,{"QUANTIDADE","N",14,2})
AADD(aStru,{"UNITARIO","N",14,2})
AADD(aStru,{"TOTAL","N",14,2})
AADD(aStru,{"VENDEDOR","C",15,0})
AADD(aStru,{"MONTADOR","C",15,0})
AADD(aStru,{"CODIGO","C",15,0})

cArqTrab := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cArqTrab,"E11",.T.,.F.)

dbSelectArea("SL2")
dbSetOrder(1)

If dbSeek(xFilial("SL2")+_cNumPed)

   While SL2->L2_NUM == _cNumPed .and. !SL2->(Eof())
         dbSelectArea("E11")
         Reclock("E11",.T.)
         E11->CODIGO     := ALLTRIM(SL2->L2_PRODUTO)
         E11->DESCRICAO  := ALLTRIM(SL2->L2_DESCRI)
         E11->QUANTIDADE := SL2->L2_QUANT
         E11->UNITARIO   := SL2->L2_VRUNIT
         E11->TOTAL      := SL2->L2_VLRITEM
         MsUnLock()
         dbSelectArea("SL2")
         dbSkip()
   EndDo
Else
   MsgAlert("Pedido " + _cNumPed + "sem itens na tabela SL2")
   E11->(dbCloseArea())
Return(.t.)
EndIf


AADD(aCampos2,{"CODIGO","Codigo"})
AADD(aCampos2,{"DESCRICAO","Descricao "})
AADD(aCampos2,{"QUANTIDADE","Quantidade"})   // Nao precisa por Picture
AADD(aCampos2,{"UNITARIO","Preco Unitario"})   // Nao precisa por Picture
AADD(aCampos2,{"TOTAL","Preco Total"})   // Nao precisa por Picture


@ 020,0 TO 390,600  DIALOG oDlg2 TITLE "Detalhe do Atendimento"
@ 090,248         BUTTON "Demais Nfs" SIZE 50,20 ACTION APAGTEMP()
@ 110,248         BUTTON "Altera Cadastro" SIZE 50,20 ACTION APAGTEMP3()
@ 130,248         BUTTON "Sair " SIZE 50,20 ACTION APAGTEMP1()
@ 60,8 TO 180,250 BROWSE "E11" FIELDS aCampos2
@ 7,8             Say  "Nome do Cliente :"
@ 7,53            Say  oemtoansi(_cNome)
@ 7,200           Say  "Nota Fiscal :"
@ 7,249           Say  SL1->L1_NUM
@ 16,8            Say  "Endereco : "
@ 16,37           Say  _cEndereco
@ 16,200          Say  "Estado :"
@ 16,223          Say  _cEstado
@ 25,8            Say  "Municipio :"
@ 25,35           Say  _cMunicipio
@ 25,200          Say  "Bairro :"
@ 25,219          Say  _cBairro
@ 34,8            Say  "Telefone :"
@ 34,35           Say  _cTelefone
@ 34,200          Say  "CEP :"
@ 34,215          Say  _cCEP 
@ 43,8            Say  "Modelo :"
@ 43,27           Say  alltrim(_cModelo)+"/"+_cAnoFab
@ 43,200          Say  "Placa :"
@ 43,220          Say  _cPlaca


dbselectarea("SA3")
dbsetorder(1)
if dbseek(xfilial("SA3")+_cVendedor)
   @ 52,8 Say substr(SA3->A3_NOME,1,at(" ",sa3->a3_nome))
endif
@ 52,55 Say  " Valor Total: R$ " + transform(_nValorTotal,"999,999.99")
dbselectarea("SE4")
dbsetorder(1)
if _nEntrada <> _nValorTotal
   if dbseek(xfilial("SE4")+_cCondicao)
      @ 52,155 Say substr(se4->E4_DESCRI,1,15)
   endif
   @ 52,215 Say  " Entrada: R$ " + transform(_nEntrada,"999,999.99")
endif
dbselectarea("SL2")

ACTIVATE DIALOG oDlg2 CENTERED

dBselectarea(_cAlias2)
dBsetorder(_nOrder2)
dBgoto(_nRecno2)


Return(.t.) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ApagTemp ³ Autor ³ CLEBER L. SOUZA       ³ Data ³ 24/04/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fecha Arquivo temporario (E11)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ---ÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ApagTemp()
dbSelectArea("E11")
While !Eof()
	 RecLock("E11",.F.)
     dbDelete()
     MsUnLock()
     dbSkip()
Enddo
E11->(dbCloseArea())
Close(oDlg2)

Return(.t.) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ApagTemp1³ Autor ³ CLEBER L. SOUZA       ³ Data ³ 24/04/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fecha Arquivo temporario (E11)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ---ÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ApagTemp1()
dbSelectArea("E11")
While !Eof()
	 RecLock("E11",.F.)
     dbDelete()
     MsUnLock()
     dbSkip()
Enddo
E11->(dbCloseArea())
Close(oDlg2)
Close(oDlg)

Return(.t.) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ApagTemp3³ Autor ³ CLEBER L. SOUZA       ³ Data ³ 24/04/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fecha Arquivo temporario (E11)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ---ÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ApagTemp3()
  AXaltera("SA1",SA1->(recno()),4)
Return(.t.)

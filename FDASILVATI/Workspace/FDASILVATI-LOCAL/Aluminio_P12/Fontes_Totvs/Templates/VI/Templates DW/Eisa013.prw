#include "fivewin.ch"
#include "TbiConn.ch"
#include "Topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡Æo    ³ EISA013  ³ Autor  ³ Marcelo Andrioti - BI       ³ 02/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Criacao de um cubo de dados que armazena os dados referente³±±
±±³           ³ aos pedidos de venda.                                      ³±±
±±³           ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ PACOTES EIS                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function EISA013(ParWF)
Local _aCampos  := {} 
Local _dDataRef 
Local _dDataIni 
Local _cHoraIni := Time()

                                                  	
If Select("SX6") <> 0               
  If !MsgYesNo("Deseja Gerar o Arquivo?","Cart. Pedido de Vendas")
    Return .f.
  Endif
else
  Prepare Environment Empresa ParWF[1] Filial ParWF[2]  
Endif  

ChkTemplate("VIPEDVEN")

_dDataRef := dDataBase
_dDataIni := dDataBase

//Parametro de geracao do arquivo DBF
aPARAM   := {"MV_EISDIR","C","Especifico EIS","Contem o diretório a ser gerado Dbf's ","para os cubos de EIS","\EIS\"}

IF !ExisteSX6("MV_EISDIR")
   EisSaveMv(aPARAM,"")
ENDIF

//_cArqEIS     := AllTrim(GetMv("MV_EISDIR")) + "EISA013"
_cArqEIS :=  "EISA013"

//Cria campos para gravação dos dados
AAdd(_aCampos, {"FILIAL"   ,"C",02, 0})
AAdd(_aCampos, {"EMISSAO"  ,"D",08, 0})
AAdd(_aCampos, {"ENTREGA"  ,"D",08, 0})
AAdd(_aCampos, {"MOTIVO"   ,"C",50, 0})
AAdd(_aCampos, {"DESGRP"   ,"C",40, 0})
AAdd(_aCampos, {"CODPRO"   ,"C",15, 0})
//AAdd(_aCampos, {"DESCPRO"  ,"C",40, 0})
//AAdd(_aCampos, {"CLIENTE"  ,"C",35, 0})
AAdd(_aCampos, {"CLIENTE"  ,"C",6, 0})
AAdd(_aCampos, {"LOJA"  ,"C",2, 0})
//AAdd(_aCampos, {"CGCCLI"   ,"C",08, 0})
AAdd(_aCampos, {"VENDEDOR" ,"C",6, 0})
AAdd(_aCampos, {"DIASAB"   ,"N",05, 0})
AAdd(_aCampos, {"DIASENT"  ,"N",05, 0})
AAdd(_aCampos, {"QTD1"     ,"N",14, 2})
AAdd(_aCampos, {"QTD2"     ,"N",14, 2})
AAdd(_aCampos, {"VALOR"    ,"N",20, 2})

#IFDEF TOP
  IF TCCanOpen(_cArqEIS)
     TCDelFile(_cArqEIS)
  ENDIF
  DBCreate(_cArqEIS,_aCampos, "TOPCONN")
  DbUseArea(.T.,"TOPCONN",_cArqEIS,"EIS")
#ELSE   
  If File(_cArqEIS+".DBF")
	fERASE(_cArqEIS+".DBF")
  Endif
  dbCreate(_cArqEIS,_aCampos,"DBFCDXADS")  
  dbUseArea(.T.,"DBFCDXADS",_cArqEIS,"EIS") 
#ENDIF  

dbSelectArea("EIS")

//bMsg := {|msg| MsProcTxt(msg)}

//MSAguarde({|| a013Proc(bMsg)}, "Pedido de Venda - Processando . . . ")

A013PROC()

dbSelectArea("EIS")
DBCloseArea()

//---------- GERAÇÃO ARQUIVO DE LOG
T_EisLog( _cArqEis, "SIGAEIS - LOG de Registro - ESTOQUE", _dDataRef, _dDataIni, _cHoraIni )

ConOut(" Template Pedidos de Vendas finalizado.")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A013Proc   ³Autor³ Joao Marcelo Selleio         ³ 16/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Processamento                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function a013PROC(bMsg)
Local cQuery1 := "",_nInd
// Abre os Indices principais
_aTabela := {"SF4","SC5","SC6","SC9","SA1","SA3","SB1"}
For _nInd := 1 to Len(_aTabela)
	dbSelectArea(_aTabela[_nInd])
	dbSetOrder(1)
Next

#IFNDEF TOP
  	_cArqInd2 := CriaTrab(NIL,.f.)
  	_cFilter := "C6_QTDENT < C6_QTDVEN"		// Somente Pedidos em Aberto e Nao Faturados
  	IndRegua("SC6",_cArqInd2,"C6_FILIAL+C6_NUM+C6_ITEM",,_cFilter,"",.F.)
  	_nIndex := RetIndex("SC6")

  	dbSetIndex(_cArqInd2+OrdBagExt())
  	dbSetOrder(_nIndex+1)

  	dbSelectArea("SC6")
  	dbGotop()
   While !SC6->(Eof())

		// Nao trata pedidos D-Devol.Compras e B-Utiliza Fornecedor
		dbSelectArea("SC5")
		dbSeek( xFilial("SC5")+SC6->C6_NUM )
		If At(SC5->C5_TIPO,"DB") != 0
			SC6->(dbSkip())
			Loop
		EndIf

		GravaEIS()

      SC6->(dbSkip())
	Enddo
	
  	dbselectarea("SC6")
  	RetIndex("SC6")
  	dbSetOrder(1)
  	Set filter to
  	If File(_cArqInd2+ordbagext())
   	fErase(_cArqInd2+ordbagext())
 	Endif
#ELSE

  	cQuery1 += " SELECT DISTINCT"
  	cQuery1 += " C6_FILIAL 	FILIAL,"
  	cQuery1 += " C6_NUM		NUM,"
  	cQuery1 += " C6_ITEM		ITEM"
  	cQuery1 += " FROM "+RETSQLNAME("SC6")+" SC6,"+RETSQLNAME("SC5")+" SC5"
	cQuery1 += " WHERE (SC5.D_E_L_E_T_ <> '*')   AND"
	cQuery1 += " (SC6.D_E_L_E_T_ <> '*')			AND" 
	cQuery1 += " SC6.C6_FILIAL = SC5.C5_FILIAL 	AND"
	cQuery1 += " SC6.C6_NUM 	= SC5.C5_NUM 		AND"
	cQuery1 += " (C6_QTDVEN - C6_QTDENT) > 0 		AND"
	cQuery1 += " NOT C5_TIPO IN ('D','B')"
	cQuery1 += " ORDER BY FILIAL, NUM, ITEM"
	
	TCQUERY cQuery1 NEW ALIAS "TRB"
	dbSelectArea("TRB")
	dbGotop()

	While !Eof()
		dbSelectArea("SC6")
		dbSeek( TRB->FILIAL+TRB->NUM+TRB->ITEM )
		
		dbSelectArea("SC5")
		dbSeek( xFilial("SC5")+SC6->C6_NUM )
		
		GravaEIS()
		
		TRB->(dbSkip())
	Enddo    
    
	dbSelectArea("TRB")
	DBCloseArea()

#ENDIF

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | GRAVA_EISºAutor  ³Microsiga           º Data ³  06/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static FUNCTION GravaEIS()
		      
// Somente pedidos a faturar        
dbSelectArea("SF4")
dbSeek(xFilial("SF4")+SC6->C6_TES)
If SF4->F4_DUPLIC <> "S"
	Return
Endif

//Eval(bMsg, 'Pedido :' + SC6->C6_NUM + SC6->C6_ITEM + ' Produto : ' + SC6->C6_PRODUTO)
   
//--------------------- CADASTRO DE VENDEDORES
dbSelectArea("SA3")
dbSeek(xFilial("SA3")+SC5->C5_VEND1)

//--------------------- CADASTRO DE CLIENTES
dbSelectArea("SA1")
dbSeek(xFilial("SA1")+SC6->C6_CLI+SC6->C6_LOJA)

//--------------------- CADASTRO DE PRODUTOS
dbSelectArea("SB1")
dbSeek(xFilial("SB1") + SC6->C6_PRODUTO)
   
//--------------------- CADASTRO DE ITENS LIBERADOS
dbSelectArea("SC9")
if dbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM,.T.)
	_nQTDLIB := 0
	While !Eof() .And. xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM == SC9->C9_FILIAL+SC9->C9_PEDIDO+SC9->C9_ITEM
		If SC6->C6_PRODUTO == SC9->C9_PRODUTO .and. Empty(SC9->C9_NFISCAL)
			_cMotivo  := "Liberado"
			_cEstoque := ""
			_cCredito := ""

			If SC9->C9_BLCRED <> '10'
				If SC9->C9_BLCRED == "01"
					_cCredito := "Limite de Credito"
				ElseIf SC9->C9_BLCRED == "04"
					_cCredito := "Limite de Credito Vencido"
				ElseIf SC9->C9_BLCRED == "09"
					_cCredito := "Credito Rejeitado"
				EndIf
			EndIf

			If !Empty(SC9->C9_BLEST) .AND. SC9->C9_BLEST <> '10'
				_cEstoque := "Estoque"
			Endif

			_cMotivo := IIF(!EMPTY(_cEstoque) .OR. !Empty(_cCredito), _cEstoque + IIF(!EMPTY(_cEstoque) .AND. !EMPTY(_cCredito),' e ', '') + _cCredito, _cMotivo)

			//Calculos
			_nQTD1      := SC9->C9_QTDLIB
			_nQTD2      := 0
         
			_nQTDLIB 	:= _nQTDLIB + _nQTD1
					
			If SB1->B1_TIPCONV = 'M'
				_nQTD2   := _nQTD1 * SB1->B1_CONV
			Else
				_nQTD2   := _nQTD1 / SB1->B1_CONV
			Endif

			dbSelectArea("EIS")
			RecLock("EIS",.T.)
           	EIS->FILIAL    := SC6->C6_FILIAL
           	EIS->EMISSAO   := SC5->C5_EMISSAO
           	EIS->ENTREGA   := SC6->C6_ENTREG
           	EIS->MOTIVO    := _cMOTIVO
           	EIS->DESGRP    := TABELA("03",SB1->B1_GRUPO,.F.)
           	EIS->CODPRO    := SB1->B1_COD
//           	EIS->DESCPRO   := SB1->B1_DESC
//           	EIS->CLIENTE   := SA1->A1_NREDUZ +' - '+ SA1->A1_COD+SA1->A1_LOJA
			EIS->CLIENTE   := SA1->A1_COD
			EIS->LOJA      := SA1->A1_LOJA			
//           	EIS->CGCCLI    := Substr(SA1->A1_CGC,1,8) //SA1->A1_CGC
//           	EIS->VENDEDOR  := SA3->A3_NREDUZ + ' ' + SA3->A3_COD
			EIS->VENDEDOR  := SA3->A3_COD
           	EIS->DIASAB    := dDATABASE - SC5->C5_EMISSAO
           	EIS->DIASENT   := SC6->C6_ENTREG - SC5->C5_EMISSAO
           	EIS->QTD1      := _nQTD1
           	EIS->QTD2      := _nQTD2
           	EIS->VALOR     := SC9->C9_PRCVEN * _nQTD1
        	MsUnLock()
     	 	DBCOMMITALL()
     	Endif
            
		SC9->(dbSkip())
	EndDo		   
			
	If SC6->C6_QTDVEN > _nQTDLIB

		// Calculos
		_nQTD1      := SC6->C6_QTDVEN - _nQTDLIB
		_nQTD2      := 0
		
		If SB1->B1_TIPCONV = 'M'
			_nQTD2   := _nQTD1 * SB1->B1_CONV
		Else
			_nQTD2   := _nQTD1 / SB1->B1_CONV
		Endif
	
		dbSelectArea("EIS")
		RecLock("EIS",.T.)
			EIS->FILIAL    := SC6->C6_FILIAL
			EIS->EMISSAO   := SC5->C5_EMISSAO
			EIS->ENTREGA   := SC6->C6_ENTREG
			EIS->MOTIVO    := "Em Carteira"
			EIS->DESGRP    := TABELA("03",SB1->B1_GRUPO,.F.)
			EIS->CODPRO    := SB1->B1_COD
//			EIS->DESCPRO   := SB1->B1_DESC
//			EIS->CLIENTE   := SA1->A1_NREDUZ +' - '+ SA1->A1_COD+SA1->A1_LOJA
			EIS->CLIENTE   := SA1->A1_COD
			EIS->LOJA      := SA1->A1_LOJA			
//			EIS->CGCCLI    := Substr(SA1->A1_CGC,1,8)
//			EIS->VENDEDOR  := SA3->A3_NREDUZ + ' ' + SA3->A3_COD
			EIS->VENDEDOR  := SA3->A3_COD
			EIS->DIASAB    := dDATABASE - SC5->C5_EMISSAO
			EIS->DIASENT   := SC6->C6_ENTREG - SC5->C5_EMISSAO
			EIS->QTD1      := _nQTD1
			EIS->QTD2      := _nQTD2
			EIS->VALOR     := SC6->C6_PRCVEN * _nQTD1
		MsUnLock()
		DBCOMMITALL()
			
	Endif
			
Else
	//Calculos
	_nQTD1      := SC6->C6_QTDVEN - SC6->C6_QTDENT
	_nQTD2      := 0
	
	If SB1->B1_TIPCONV = 'M'
		_nQTD2   := _nQTD1 * SB1->B1_CONV
	Else
		_nQTD2   := _nQTD1 / SB1->B1_CONV
	Endif

	dbSelectArea("EIS")
	RecLock("EIS",.T.)
	EIS->FILIAL   := SC6->C6_FILIAL
	EIS->EMISSAO   := SC5->C5_EMISSAO
	EIS->ENTREGA    := SC6->C6_ENTREG
	EIS->MOTIVO    := "Em Carteira"
	EIS->DESGRP    := TABELA("03",SB1->B1_GRUPO,.F.)
	EIS->CODPRO    := SB1->B1_COD
//	EIS->DESCPRO   := SB1->B1_DESC
//	EIS->CLIENTE  := SA1->A1_NREDUZ +' - '+ SA1->A1_COD+SA1->A1_LOJA
	EIS->CLIENTE   := SA1->A1_COD
	EIS->LOJA      := SA1->A1_LOJA			
//	EIS->CGCCLI    := Substr(SA1->A1_CGC,1,8)
//	EIS->VENDEDOR := SA3->A3_NREDUZ + ' ' + SA3->A3_COD
	EIS->VENDEDOR  := SA3->A3_COD
	EIS->DIASAB    := dDATABASE - SC5->C5_EMISSAO
	EIS->DIASENT   := SC6->C6_ENTREG - SC5->C5_EMISSAO
	EIS->QTD1      := _nQTD1
	EIS->QTD2      := _nQTD2
	EIS->VALOR     := SC6->C6_PRCVEN * _nQTD1
	MsUnLock()
	DBCOMMITALL()
Endif

Return

User function TST_PED()
  T_EISA013({'01','01'})
Return 
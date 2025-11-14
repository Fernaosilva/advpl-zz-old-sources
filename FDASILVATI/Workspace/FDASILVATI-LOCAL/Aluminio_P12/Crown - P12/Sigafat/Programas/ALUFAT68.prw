#include "rwmake.ch"
#Include "PROTHEUS.CH"
#include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณU_ALUFAT68บAutor  ณJ.Francisco         บ Data ณ  17/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณManutencao de grupo de produto dos itens da tabela de preco บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10 - Especifico - Faturamento - tabela de preco          บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ               ณ        ณChamado : 208014 Projeto A024/10              ณฑฑ
ฑฑณJ.Francisco    ณ28/01/11ณChamado : 212190 correcao nao bloquear tabela ณฑฑ
ฑฑณ               ณ        ณquando altera Ptax e outros dados             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Felipe        ณ26/08/11ณInclusao da coluna Tp frete por grupo         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe (MRC)   ณ03/05/12ณ Projeto A003/12 - Chamado: 243176            ณฑฑ
ฑฑณ               ณ        ณ Inclusao do valor do frete separado		  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ALUFAT68(_cAlias,_nReg,_nOpcx,_aProds,_cZrCodtab,_lAlteraPr)
Local  _aSize      := MsAdvSize()
Local  _aPosObj    := {}
Local  _aObjects   := {}
Local  _aArea      := GetArea()
Local  _nX         := 0
Local  _nY         := 0
Local  _nOpcA      := 0
Local  _oGetDados
Local  _oDlg
Local  _aGrup      := {}


Private aCols    := {}
Private aHeader  := {}

Private aTela[0][0]
Private aGets[0]

dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("PBS", .F.)
	While !Eof() .And. SX3->X3_ARQUIVO=="PBS"
		If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL  .And. !SX3->X3_CAMPO$"PBS_A_PRUS|PBS_A_PRRL|PBS_A_TIPG" )
			aAdd(aHeader,{AllTrim(X3Titulo()),;
			AllTrim(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT})
		EndIf
		dbSkip()
	EndDo
EndIf



	_cQuery := "SELECT * "
	_cQuery += "FROM "+RetSqlName("PBS")+" PBS "
	_cQuery += "WHERE PBS.PBS_FILIAL='"+xFilial("PBS")+"' AND "
	_cQuery += "PBS.PBS_A_CODT =  '"+_cZrCodtab+"' AND "
	_cQuery += "PBS.D_E_L_E_T_=' '"
   
	_cQuery := ChangeQuery(_cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TPBS",.F.,.F.)
    DbSelectArea("TPBS")
    While !Eof() 

		//Felipe - 03/05/12 - Inclusao do dos campos PBS_A_VLFR e PBS_A_VLPR
		//Felipe - 26/08/11 - Inclusao da coluna Tp frete
	    if ASCAN( _aGrup, { |x|  Trim(x[2])== TPBS->PBS_A_CODG }  ) == 0
		    Aadd( _aGrup, { _cZrCodtab,;
		                     TPBS->PBS_A_CODG,;
		                     TPBS->PBS_A_DESG,;
  							 TPBS->PBS_A_VLPR,;
 							 TPBS->PBS_A_VLFR,;  							 
		                     TPBS->PBS_A_PVUS,;
		                     IIf(Posicione("SB1",1,xFilial("SB1")+ TPBS->PBS_A_CODG, "B1_TIPO")$ "ME/AF",Posicione("SB1",1,xFilial("SB1")+ TPBS->PBS_A_CODG, "B1_PRV1"),TPBS->PBS_A_PVRL),;
							 TPBS->PBS_A_TPFR,;
		                     .F. }  )
		Endif   

        TPBS->(dbSkip())
    Enddo
    
    TPBS->(DbCloseArea())

	For _nX := 1 To Len(_aProds)
	    _cGroup := Posicione("SB1",1,xFilial("SB1")+_aProds[ _nX, 2], "B1_GRUPO") 
	    if ASCAN( _aGrup, { |x|  Trim(x[2])== _cGroup} ) == 0
    		//Felipe - 03/05/12 - Inclusao do dos campos PBS_A_VLFR e PBS_A_VLPR
		    //Felipe - 26/08/11 - Inclusao da coluna Tp frete
		    Aadd( _aGrup, { _cZrCodtab,;
		                    _cGroup,;
		                    Posicione("SBM",1,xFilial("SBM")+_cGroup, "BM_DESC"),;
		                    0,;
		                    0,;
		                    0,;
		                    IIf(Posicione("SB1",1,xFilial("SB1")+_aProds[ _nX, 2], "B1_TIPO")$ "ME/AF",Posicione("SB1",1,xFilial("SB1")+_aProds[ _nX, 2], "B1_PRV1"),0),;
		                    " ",;
		                    .F. } )
		Endif   
	Next  _nX


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem do aCols - PBS - GetDados           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For  _nY := 1 To Len( _aGrup)
	    aadd( aCols,Array(Len( aHeader)+1))
	    For  _nX := 1 To Len( aHeader)
			If ( aHeader[ _nX][10] != "V" )
                 aCols[Len( aCols)][ _nX] :=  _aGrup[ _nY,  _nX]
			Else
				 aCols[Len( aCols)][ _nX] := CriaVar( aHeader[ _nX,2],.T.)
			EndIf
		Next  _nX                       
	    aCols[Len( aCols), Len( aHeader)+1] :=  _aGrup[ _nY,  _nX]
	Next  _nY

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTamanho da tela						          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_aObjects := {}
aAdd(  _aObjects, {   0, 150, .t., .f. } )
aAdd(  _aObjects, { 100, 100, .t., .t. } )
aInfo   := {  _aSize[ 1 ],  _aSize[ 2 ],  _aSize[ 3 ],  _aSize[ 4 ], 3, 3 }
_aPosObj := MsObjSize(  aInfo,  _aObjects )

DEFINE MSDIALOG _oDlg TITLE "Itens de Grupo" From  _aSize[7],00 To  _aSize[6], _aSize[5] OF oMainWnd PIXEL
  
EnChoice(_cAlias ,_nReg,_nOpcx, , , ,  , _aPosObj[1], , _nOpcx)
_oGetDados := MSGetDados():New( _aPosObj[2,1], _aPosObj[2,2], _aPosObj[2,3], _aPosObj[2,4],_nOpcx,"U_FAT68LOK",,,.T.,,,.T.,Len( _aGrup),,,,,)

ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{|| _nOpca:=1,If(Obrigatorio(aGets,aTela) .And. U_FAT68TOK(),_oDlg:End(), _nOpca:=0)},{|| _nOpca:=0,_oDlg:End()})

If  _nOpca == 1
	Begin Transaction
	FAT68GR(_nOpcx,_cZrCodtab)
	End Transaction
EndIf

MsUnLockAll()

RestArea( _aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณU_FAT68GR บAutor  ณJ.Francisco         บ Data ณ  17/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava                                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10 - Especifico - Faturamento - tabela de preco          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAT68GR(_nOpc,_cCodTab)

Local  _nCntFor := 0
Local  _nCntFor1:= 0
Local  _nUsado  := Len(aHeader)
Local  _nUsado1 := Len(aCols)
if _nOpc == 6 
   _nOpc := 4
Endif
Do Case
	
	Case  _nOpc == 3	    //inclusao


	    //Inclusao dos Itens Grupos
		For  _nCntFor := 1 To  _nUsado1
		    DbSelectArea("PBS")
			If ( ! aCols[ _nCntFor][ _nUsado+1] )
				If DbSeek(xFilial("PBS")+aCols[ _nCntFor][1]+aCols[ _nCntFor][2])
				   Reclock("PBS",.F.) 
				   For  _nCntFor1 := 1 To  _nUsado
					    If (  aHeader[ _nCntFor1][10] != "V" )
						   FieldPut(FieldPos( aHeader[ _nCntFor1][2]), aCols[ _nCntFor][ _nCntFor1])
					    EndIf
				   Next  _nCntFor1
		           PBS->PBS_A_PRRL := IIf(Posicione("SB1",1,xFilial("SB1")+ PBS->PBS_A_CODG, "B1_TIPO")$ "ME/AF",Posicione("SB1",1,xFilial("SB1")+ PBS->PBS_A_CODG, "B1_PRV1"),PBS->PBS_A_PRRL)
				   PBS->PBS_FILIAL  := xFilial("PBS")
				   PBS->PBS_A_TIPG := Posicione("SBM",1,xFilial("SBM")+ PBS->PBS_A_CODG, "BM_TIPGRU")
				   MsUnlock()
                Else
				   Reclock("PBS",.T.) 
				   For  _nCntFor1 := 1 To  _nUsado
					    If (  aHeader[ _nCntFor1][10] != "V" )
						   FieldPut(FieldPos( aHeader[ _nCntFor1][2]), aCols[ _nCntFor][ _nCntFor1])
					    EndIf
				   Next  _nCntFor1
		           PBS->PBS_A_PRRL := IIf(Posicione("SB1",1,xFilial("SB1")+ PBS->PBS_A_CODG, "B1_TIPO")$ "ME/AF",Posicione("SB1",1,xFilial("SB1")+ PBS->PBS_A_CODG, "B1_PRV1"),PBS->PBS_A_PRRL)
				   PBS->PBS_FILIAL  := xFilial("PBS")
                   PBS->PBS_A_TIPG := Posicione("SBM",1,xFilial("SBM")+ PBS->PBS_A_CODG, "BM_TIPGRU")
				   MsUnlock()
			    EndIf
			Endif    	
		Next  _nCntFor
	
	
	
	Case  _nOpc == 4  //Altercao

                        


		
	    //inclusao dos itens grupo
		For  _nCntFor := 1 To  Len(aCols)
		    DbSelectArea("PBS")
			If ( ! aCols[ _nCntFor][ _nUsado+1] )
				If DbSeek(xFilial("PBS")+aCols[ _nCntFor][1]+aCols[ _nCntFor][2])
				   Reclock("PBS",.F.) 
				   For  _nCntFor1 := 1 To  _nUsado
          //J.Francisco    ณ28/01/11ณChamado : 212190 correcao nao bloquear tabela 
					    If (  aHeader[ _nCntFor1][10] != "V" )
					       IF aHeader[ _nCntFor1][2] $ 'PBS_A_PVRL'
					          IF PBS->PBS_A_PVRL <> aCols[ _nCntFor][ _nCntFor1]
                                 _lAlteraPr := .T.
                              Endif
                           Endif      
					       IF aHeader[ _nCntFor1][2] $ 'PBS_A_PVUS'
					          IF PBS->PBS_A_PVUS <> aCols[ _nCntFor][ _nCntFor1]
                                 _lAlteraPr := .T.
                              Endif
          //--------------------------------------------------------------------------
                           Endif      
						   FieldPut(FieldPos( aHeader[ _nCntFor1][2]), aCols[ _nCntFor][ _nCntFor1])
					    EndIf
				   Next  _nCntFor1
		           PBS->PBS_A_PRRL := IIf(Posicione("SB1",1,xFilial("SB1")+ PBS->PBS_A_CODG, "B1_TIPO")$ "ME/AF",Posicione("SB1",1,xFilial("SB1")+ PBS->PBS_A_CODG, "B1_PRV1"),PBS->PBS_A_PRRL)
				   PBS->PBS_FILIAL  := xFilial("PBS")
				   PBS->PBS_A_TIPG := Posicione("SBM",1,xFilial("SBM")+ PBS->PBS_A_CODG, "BM_TIPGRU")
				   MsUnlock()
                Else
          //J.Francisco    ณ28/01/11ณChamado : 212190 correcao nao bloquear tabela 
                   _lAlteraPr := .T.
          //--------------------------------------------------------------------------
				   Reclock("PBS",.T.) 
				   For  _nCntFor1 := 1 To  _nUsado
					    If (  aHeader[ _nCntFor1][10] != "V" )
						   FieldPut(FieldPos( aHeader[ _nCntFor1][2]), aCols[ _nCntFor][ _nCntFor1])
					    EndIf
				   Next  _nCntFor1
		           PBS->PBS_A_PRRL := IIf(Posicione("SB1",1,xFilial("SB1")+ PBS->PBS_A_CODG, "B1_TIPO")$ "ME/AF",Posicione("SB1",1,xFilial("SB1")+ PBS->PBS_A_CODG, "B1_PRV1"),PBS->PBS_A_PRRL)
				   PBS->PBS_FILIAL  := xFilial("PBS")
                   PBS->PBS_A_TIPG := Posicione("SBM",1,xFilial("SBM")+ PBS->PBS_A_CODG, "BM_TIPGRU")
				   MsUnlock()
			    EndIf
			Endif    	
		Next  _nCntFor

	Case  _nOpc == 5  //Exclusao
		
                        

		//exclusao dos itens
		dbSelectArea("PBS")
		dbSetOrder(1) 
		If dbSeek(xFilial("PBS")+ _cCodTab)
			While !Eof() .And. PBS->PBS_FILIAL = xFilial("PBS") .And. PBS->PBS_A_CODT ==  _cCodTab
				Reclock("PBS",.F.)
				dbDelete()			
				dbSkip()                            
			EndDo
		EndIf



EndCase

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณU_FAT68LOKบAutor  ณJ.Francisco         บ Data ณ  17/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValid da linha da GetDados.                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10 - Especifico - Faturamento - tabela de preco          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FAT68LOK()
Local  _lRet    := .T.
Local _nPosFre  := 0

_lRet := MaCheckCols(aHeader,aCols,n)

//Felipe - 03/05/12 - Valida se foi informado frete tanto na tabela (SZR) quanto nos grupos (PBS)
If _lRet .AND. M->ZR_A_FRETE > 0
	_nPosFre := aSCan( aHeader , { |x|  Trim(x[2])== "PBS_A_VLFR" })
	If _nPosFre > 0
		For _nZ:=1 To Len(aCols)
			If !aCols[_nZ,Len(aHeader)+1] .AND. aCols[_nZ,_nPosFre] > 0
				_lRet := .F.
				Aviso( "Frete" , "Nใo ้ permitido informar valor do frete tanto na tabela quanto nos grupos. Favor verificar!!!" , {"&Ok"} )
				Exit
			EndIf
		Next
	EndIf
EndIf

Return _lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณU_FAT68TOKบAutor  ณJ.Francisco         บ Data ณ  17/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValid do botao.                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10 - Especifico - Faturamento - tabela de preco          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FAT68TOK()
Local _lRet    := .T.

_lRet := U_FAT68LOK()

Return _lRet
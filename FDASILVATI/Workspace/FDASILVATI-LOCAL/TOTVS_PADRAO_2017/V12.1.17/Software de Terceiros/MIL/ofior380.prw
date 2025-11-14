#include "Protheus.ch"
#include "Ofior380.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ OFIOR380 ณ Autor ณ  Andre                ณ Data ณ 27/10/00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Impressao do Pre-Fechamento                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ Default                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function OFIOR380(nTipFec,cCodCli,cLoja,lFiltro,lFecha)
                                 
Local aCores    := {{ 'VO1->VO1_STATUS == "A"', 'BR_VERDE'     } ,;   // Aberta
							{ 'VO1->VO1_STATUS == "D"', 'BR_AZUL'     } ,;  // Liberada
							{ 'VO1->VO1_STATUS == "F"', 'BR_VERMELHO' } ,;  // Fechado
							{ 'VO1->VO1_STATUS == "C"', 'BR_PRETO'    } }    // Cancelado
Default lFiltro := .t.                          
Default lFecha := .f.
Private lFechada := lFecha
Private cTitulo   := STR0001 //Impressao do Pre-Fechamento
Private cCadastro := STR0002 //Pre-Fechamento
Private aRotina   := MenuDef()	                     
Private aParametro:= {} , nIndVO1 := 0 , cArqTrb := "" , cChave := "" , cCond := ""
Private lAuto := .f.

//Private nQTDREG := 0, nQTDREG1 := 0, cQuery := "", cAliasBrow := "VO1"

If ( nTipFec # NIL .Or. cCodCli # NIL .Or. cLoja # NIL )
	lAuto := .t.
EndIf
                      
If lAuto                      
	Pergunte("FECHAA",.F.)
	If nTipFec # NIL
		MV_PAR01 := nTipFec
	EndIf	
Else
	If !Pergunte("FECHAA")
		Return
	EndIf
EndIf

&& Salva Parametro   
Aadd( aParametro , MV_PAR01 )
Aadd( aParametro , "" )
Aadd( aParametro , "" )
Aadd( aParametro , "" )

If MV_PAR01 == 2   && Agrupado

	If lAuto
		Pergunte("FECHAM",.F.)
		If cCodCli # NIL
			MV_PAR01 := cCodCli
		EndIf	
		If cLoja # NIL
			MV_PAR02 := cLoja
		EndIf
	Else
		If !Pergunte("FECHAM")
			Return
		EndIf
	EndIf

	&& Salva Parametro   
	aParametro[2] := MV_PAR01
	aParametro[3] := MV_PAR02
	aParametro[4] := MV_PAR03

	aIndVO1 := {}
	cChave  := "VO1_FILIAL+VO1_NUMOSV"
	cCond   := "FS_FCLIR380()"
	     
/*	If lFiltro

		#IFDEF TOP                                    

			DbSelectArea("VO1")
			DbSelectArea("VV1")
			cChassiInt := ""
			If !Empty( MV_PAR03 )
			
				DbSetOrder(2)
				If DbSeek( xFilial("VV1") + MV_PAR03 )
				   cChassiInt := VV1->VV1_CHAINT
				Else
					DbSetOrder(6)
					If DbSeek( xFilial("VV1") + MV_PAR03 )
					   cChassiInt := VV1->VV1_CHAINT
				   Else
						DbSetOrder(9)
						If DbSeek( xFilial("VV1") + MV_PAR03 )
						   cChassiInt := VV1->VV1_CHAINT
				      Else
							DbSetOrder(1)
							If DbSeek( xFilial("VV1") + MV_PAR03 )
							   cChassiInt := VV1->VV1_CHAINT
				         Endif
				      EndIf
				   EndIf
				EndIf
			
			EndIf

			cAliasBrow := "VEROSVCLI"
	
			cQuery := " SELECT * FROM "+RetSqlName("VO1") +" VO1"
			cQuery += " WHERE VO1.VO1_FILIAL = '"+xFilial("VO1")+"' AND"
			cQuery += " VO1.VO1_STATUS = 'A' OR"
			cQuery += " VO1.VO1_STATUS = 'D' AND"
			If !Empty(cChassiInt)
				cQuery += " VO1.VO1_CHAINT = '"+cChassiInt+"' AND"
			EndIf	
			cQuery += " VO1.D_E_L_E_T_<>'*' AND"

			cQuery += " 0 < (SELECT COUNT(*) nQTDREG FROM "+RetSqlName("VO2") +" VO2"
			cQuery += " WHERE VO2.VO2_FILIAL = '"+xFilial("VO2")+"' AND"
			cQuery += " VO1.VO1_NUMOSV = VO2.VO2_NUMOSV AND"
			cQuery += " VO2.D_E_L_E_T_<>'*' AND"
	
			cQuery += " 0 < (SELECT COUNT(*) nQTDREG1 FROM "+ RetSqlName("VO3") +" VO3"
			cQuery += " WHERE VO3.VO3_FILIAL = '"+xFilial("VO3")+"' AND"
			cQuery += " VO3.VO3_FATPAR = '"+MV_PAR01+"' AND"
			cQuery += " VO3.VO3_LOJA = '"+MV_PAR02+"' AND"
			cQuery += " VO2.VO2_NOSNUM = VO3.VO3_NOSNUM AND"
			If !lFechada
				cQuery += " VO3.VO3_DATCAN = '"+ Dtos(Ctod("  /  /  ")) +"' AND"
				cQuery += " VO3.VO3_DATFEC = '"+ Dtos(Ctod("  /  /  ")) +"' AND"
			EndIf
			cQuery += " VO3.D_E_L_E_T_<>'*' ) )"
			cQuery += "ORDER BY "+SqlOrder(VO1->(IndexKey()))
	

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasBrow,.f.,.T.)

			&& Cria Arquivo de Trabalho Pecas  Total grupo
			aVetCampos := {}
			DbSelectArea("SX3")         
			DbSetOrder(1)
			DbSeek("VO1")
   		Do While !Eof()
   		     
   		   If VO1->(FieldPos(SX3->X3_CAMPO)) # 0
					aadd(aVetCampos,{ SX3->X3_CAMPO , SX3->X3_TIPO , SX3->X3_TAMANHO  , SX3->X3_DECIMAL })  
				EndIf	
   		
				DbSelectArea("SX3")         
				DbSkip()
   		EndDo
			cArqVO1 := CriaTrab(aVetCampos, .T.)   && Cria arquivo de trabalho
			   
			dbSelectArea("VO1")
			dbCloseArea()

			DbUseArea( .T.,, cArqVO1 , "VO1", .f. , .f. )
			DbSelectArea("VO1")
			                  
			Do While !(cAliasBrow)->(Eof())
				RecLock("VO1",.T.)
				For nVar := 1 to FCount()
					If ValType(&("VO1->("+FieldName(nVar)+")"))	== "D"
						&("VO1->("+FieldName(nVar)+")") := Stod( &(cAliasBrow+"->("+FieldName(nVar)+")") )
					Else
						&("VO1->("+FieldName(nVar)+")") := &(cAliasBrow+"->("+FieldName(nVar)+")")
					EndIf	
				Next
				MsUnLock()		           
				
				(cAliasBrow)->(DbSkip())
				
			EndDo	

		#ELSE

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Endereca a funcao de BROWSE                                  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	                          
			bFiltraBrw := {|| FilBrowse("VO1",@aIndVO1,@cCond) } // claudia
			Eval(bFiltraBrw)
	
		#ENDIF

*/		

	If lFiltro

		bFiltraBrw := {|| FilBrowse("VO1",@aIndVO1,@cCond) } // claudia
		Eval(bFiltraBrw)

	Else 
		bFiltraBrw := {|| .t. }	
	EndIf

	cDelFunc := ".T."
	cMarca := GetMark()
	linverte := .F.
	                        
	If lAuto
		FS_TELA380("VO1",VO1->(Recno()),3)
	Else
		Markbrow("VO1","VO1_OK",,,,cMarca)
	EndIf	

/*	#IFDEF TOP                                    
		                   
		dbSelectArea(cAliasBrow)
		dbCloseArea()

	#ENDIF
*/
Else    && Individual

	aIndVO1 := {}
	cChave  := "VO1_FILIAL+VO1_NUMOSV"
	cCond   := "VO1_STATUS $ 'A/D'"
	//cCond   := "FS_FCLIR380()"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Endereca a funcao de BROWSE                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//	If lFiltro
//		bFiltraBrw := {|| FilBrowse("VO1",@aIndVO1,@cCond) } // claudia
//		Eval(bFiltraBrw)
//	Else
//		bFiltraBrw := {|| .t. }	
//	EndIf	
                           
	If lAuto
		FS_TELA380("VO1",VO1->(Recno()),3)
	Else
		mBrowse( 6, 1,22,75,"VO1",,,,,,aCores)
	EndIf	

EndIf	

Return
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_TELA380บAutor  ณFabio               บ Data ณ  05/21/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela de escolha do tipo de tempo                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FS_TELA380(cAlias,nReg,cOpcao)
                   
Local cArqISrv  := CriaTrab(NIL, .F.) , cArqIPec  := CriaTrab(NIL, .F.) , aAltera := {}
Local cArqTISrv := CriaTrab(NIL, .F.) , cArqTIPec := CriaTrab(NIL, .F.) 
Local cArqI2Srv := CriaTrab(NIL, .F.) , cArqI2Pec := CriaTrab(NIL, .F.)
Local cArqI3Srv := CriaTrab(NIL, .F.) , cArqI3Pec := CriaTrab(NIL, .F.)
Local cArqI4Srv := CriaTrab(NIL, .F.) , cArqI4Pec := CriaTrab(NIL, .F.)
Local cArqI5Pec := CriaTrab(NIL, .F.)

Private aTp := {} , aHeader := {} , aHeaders := {} , aVetCampos := {} , oLbaSrv , oLbaPec     
Private oOk     := LoadBitmap( GetResources(), "LBOK" )
Private oNo     := LoadBitmap( GetResources(), "LBNO" )
                   
DbSelectArea("VO1")
//DbSetOrder(nIndVO1)

If !&( cCond ) .and. !lFechada

	Return
	
EndIf

aRotina := { { "" ,"" , 0 , 1},;
              { "" ,"" , 0 , 2},;
              { "" ,"" , 0 , 3},;
              { "" ,"" , 0 , 4},;
              { "" ,"" , 0 , 5},;
              { "" ,"" , 0 , 6}}
Inclui := .f.

&& Cria Arquivo de Trabalho Pecas  Total grupo
aVetCampos := {}
aadd(aVetCampos,{ "PTT_TIPTEM" , "C" , 4  , 0 })  && Tipo de tempo
aadd(aVetCampos,{ "PTT_GRUITE" , "C" , 4  , 0 })  && Grupo       
aadd(aVetCampos,{ "PTT_DESCRI" , "C" , 25 , 0 })  && Descricao    
aadd(aVetCampos,{ "PTT_QTDITE" , "N" , 8  , 2 })  && Quantidade
aadd(aVetCampos,{ "PTT_PROREQ" , "C" , 6  , 0 })  && Produtivo     
aadd(aVetCampos,{ "PTT_VALITE" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "PTT_PERCEN" , "N" , 6  , 2 })  && Percentual  
aadd(aVetCampos,{ "PTT_VALDES" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "PTT_VALTOT" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "PTT_TOTDES" , "N" , 12 , 2 })  && Valor do Total descont
aadd(aVetCampos,{ "PTT_CODMAR" , "C" , 3  , 0 })  && Marca
aadd(aVetCampos,{ "PTT_FLAG"   , "L" , 1  , 0 })  && Valida se esta excluido
         
If ( "PTT" $ cFOPENed )
	DbSelectArea("PTT")  
	PTT->(DbCloseArea())
EndIf

cArqTPec := CriaTrab(aVetCampos, .T.)   && Cria arquivo de trabalho
   
DbUseArea( .T.,, cArqTPec , "PTT", .f. , .f. )

DbSelectArea("PTT")  
  
IndRegua("PTT",cArqTIPec,"PTT_TIPTEM+PTT_GRUITE",,,OemToAnsi(STR0006) ) //"Levantando dados"
  
Set Index to
#IFNDEF TOP
   dbSetIndex(cArqTIPec+ordBagExt())
#ELSE
	OrdListAdd(cArqTIPec+ordBagExt())
#ENDIF

&& Cria Arquivo de Trabalho Pecas  
aVetCampos := {}
aadd(aVetCampos,{ "PEC_TOTALI" , "C" , 1  , 0 })  && Campo para controle de totalizacao
aadd(aVetCampos,{ "PEC_TIPTEM" , "C" , 4  , 0 })  && Tipo de tempo
aadd(aVetCampos,{ "PEC_GRUITE" , "C" , 4  , 0 })  && Grupo       
aadd(aVetCampos,{ "PEC_CODIGO" , "C" , 27 , 0 })  && codigo      
aadd(aVetCampos,{ "PEC_DESCRI" , "C" , 25 , 0 })  && Descricao   
aadd(aVetCampos,{ "PEC_QTDITE" , "N" , 8  , 2 })  && Quantidade
aadd(aVetCampos,{ "PEC_PROREQ" , "C" , 6  , 0 })  && Produtivo     
aadd(aVetCampos,{ "PEC_VALOLD" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "PEC_VALITE" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "PEC_PERCEN" , "N" , 6  , 2 })  && Percentual  
aadd(aVetCampos,{ "PEC_VALDES" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "PEC_VALTOT" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "PEC_TOTDES" , "N" , 12 , 2 })  && Valor do Total descont
aadd(aVetCampos,{ "PEC_NUMOSV" , "C" , 8  , 0 })  && Numero OS
aadd(aVetCampos,{ "PEC_CHAINT" , "C" , 6  , 0 })  && Chassi Interno   
aadd(aVetCampos,{ "PEC_OBSMEM" , "C" , 6  , 0 })  && Observacao
aadd(aVetCampos,{ "PEC_CODCLI" , "C" , 6  , 0 })  && Codigo do Cliente
aadd(aVetCampos,{ "PEC_LOJCLI" , "C" , 2  , 0 })  && Loja do Cliente
aadd(aVetCampos,{ "PEC_CODMAR" , "C" , 3  , 0 })  && Marca
aadd(aVetCampos,{ "PEC_FLAG"   , "L" , 1  , 0 })  && Valida se esta excluido

If ( "PEC" $ cFOPENed )
	DbSelectArea("PEC")  
	PEC->(DbCloseArea())
EndIf

cArqPec := CriaTrab(aVetCampos, .T.)   && Cria arquivo de trabalho
   
DbUseArea( .T.,, cArqPec , "PEC", .f. , .f. )

DbSelectArea("PEC")  
	  
IndRegua("PEC",cArqIPec,"PEC_TIPTEM+PEC_GRUITE+PEC_CODIGO+PEC_NUMOSV",,"PEC->PEC_TOTALI == '0'",OemToAnsi(STR0006) ) //"Levantando dados"

IndRegua("PEC",cArqI2Pec,"PEC_CODCLI+PEC_LOJCLI+PEC_CHAINT+PEC_NUMOSV+PEC_TIPTEM+PEC_GRUITE+PEC_CODIGO",,"PEC->PEC_TOTALI # '0'",OemToAnsi(STR0006) ) //"Levantando dados"

IndRegua("PEC",cArqI3Pec,"PEC_TIPTEM+PEC_GRUITE+PEC_CODIGO+PEC_TOTALI",,,OemToAnsi(STR0006) ) //"Levantando dados"

IndRegua("PEC",cArqI4Pec,"PEC_NUMOSV+PEC_CODCLI+PEC_LOJCLI+PEC_CHAINT+PEC_TIPTEM+PEC_GRUITE+PEC_CODIGO",,"PEC->PEC_TOTALI # '0'",OemToAnsi(STR0006) ) //"Levantando dados"

IndRegua("PEC",cArqI5Pec,"PEC_NUMOSV+PEC_CODCLI+PEC_LOJCLI+PEC_CHAINT+PEC_TIPTEM+PEC_GRUITE+PEC_CODIGO",,"PEC->PEC_TOTALI == '0'",OemToAnsi(STR0006) ) //"Levantando dados"
  
Set Index to
#IFNDEF TOP
   dbSetIndex(cArqIPec  + ordBagExt())
   dbSetIndex(cArqI2Pec + ordBagExt())
   dbSetIndex(cArqI3Pec + ordBagExt())
   dbSetIndex(cArqI4Pec + ordBagExt())
   dbSetIndex(cArqI5Pec + ordBagExt())
#ELSE
	OrdListAdd(cArqIPec  + ordBagExt())
	OrdListAdd(cArqI2Pec + ordBagExt())
	OrdListAdd(cArqI3Pec + ordBagExt())
	OrdListAdd(cArqI4Pec + ordBagExt())
	OrdListAdd(cArqI5Pec + ordBagExt())
#ENDIF       

DbSetOrder(1)
                      
&& Cria Arquivo de Trabalho Servicos Total
aVetCampos := {}
aadd(aVetCampos,{ "STT_TIPTEM" , "C" , 4  , 0 })  && tipo de tempo
aadd(aVetCampos,{ "STT_TIPSER" , "C" , 3  , 0 })  && codigo       
aadd(aVetCampos,{ "STT_DESCRI" , "C" , 30 , 0 })  && Descricao    
aadd(aVetCampos,{ "STT_PROREQ" , "C" , 6  , 0 })  && Produtivo     
aadd(aVetCampos,{ "STT_VALSRV" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "STT_PERCEN" , "N" , 6  , 2 })  && Percentual  
aadd(aVetCampos,{ "STT_VALDES" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "STT_VALTOT" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "STT_TOTDES" , "N" , 12 , 2 })  && Valor do Total descont
aadd(aVetCampos,{ "STT_CODMAR" , "C" , 3  , 0 })  && Marca
aadd(aVetCampos,{ "STT_FLAG"   , "L" , 1  , 0 })  && Valida se esta excluido

If ( "STT" $ cFOPENed )
	DbSelectArea("STT")  
	STT->(DbCloseArea())
EndIf

cArqTSrv := CriaTrab(aVetCampos, .T.)   && Cria arquivo de trabalho
   
DbUseArea( .T.,, cArqTSrv , "STT", .f. , .f. )

DbSelectArea("STT")  

IndRegua("STT",cArqTISrv,"STT_TIPTEM+STT_TIPSER",,,OemToAnsi(STR0006) ) //"Levantando dados"
  
Set Index to
#IFNDEF TOP
   dbSetIndex(cArqTISrv+ordBagExt())
#ELSE
	OrdListAdd(cArqTISrv+ordBagExt())
#ENDIF
                                    
&& Cria Arquivo de Trabalho Servicos
aVetCampos := {}
aadd(aVetCampos,{ "SRV_TOTALI" , "C" , 1  , 0 })  && Campo para controle de totalizacao
aadd(aVetCampos,{ "SRV_TIPTEM" , "C" , 4  , 0 })  && Tipo de tempo
aadd(aVetCampos,{ "SRV_TIPSER" , "C" , 3  , 0 })  && Tipo de Servico
aadd(aVetCampos,{ "SRV_GRUSER" , "C" , 2  , 0 })  && Grupo de Servico
aadd(aVetCampos,{ "SRV_CODIGO" , "C" , 15 , 0 })  && Codigo do Servico
aadd(aVetCampos,{ "SRV_DESCRI" , "C" , 30 , 0 })  && Descricao    
aadd(aVetCampos,{ "SRV_PROREQ" , "C" , 6  , 0 })  && Produtivo     
aadd(aVetCampos,{ "SRV_VALSRV" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "SRV_PERCEN" , "N" , 6  , 2 })  && Percentual  
aadd(aVetCampos,{ "SRV_VALDES" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "SRV_VALTOT" , "N" , 12 , 2 })  && Valor do Item
aadd(aVetCampos,{ "SRV_TOTDES" , "N" , 12 , 2 })  && Valor do Total descont
aadd(aVetCampos,{ "SRV_NUMOSV" , "C" , 8  , 0 })  && Numero OS
aadd(aVetCampos,{ "SRV_CHAINT" , "C" , 6  , 0 })  && Chassi Interno   
aadd(aVetCampos,{ "SRV_OBSMEM" , "C" , 6  , 0 })  && Observacao
aadd(aVetCampos,{ "SRV_TEMTRA" , "N" , 5  , 0 })  && Tempo Trabalhado
aadd(aVetCampos,{ "SRV_TEMPAD" , "N" , 5  , 0 })  && Tempo Padrao
aadd(aVetCampos,{ "SRV_CODCLI" , "C" , 6  , 0 })  && Codigo do Cliente
aadd(aVetCampos,{ "SRV_LOJCLI" , "C" , 2  , 0 })  && Loja do Cliente
aadd(aVetCampos,{ "SRV_CODMAR" , "C" , 3  , 0 })  && Marca
aadd(aVetCampos,{ "SRV_FLAG"   , "L" , 1  , 0 })  && Valida se esta excluido

If ( "SRV" $ cFOPENed )
	DbSelectArea("SRV")  
	SRV->(DbCloseArea())
EndIf

cArqSrv := CriaTrab(aVetCampos, .T.)   && Cria arquivo de trabalho
   
DbUseArea( .T.,, cArqSrv , "SRV", .f. , .f. )

DbSelectArea("SRV")  

IndRegua("SRV",cArqISrv,"SRV_TIPTEM+SRV_TIPSER+SRV_CODIGO",,"SRV->SRV_TOTALI == '0'",OemToAnsi(STR0006) ) //"Levantando dados"

IndRegua("SRV",cArqI2Srv,"SRV_CODCLI+SRV_LOJCLI+SRV_CHAINT+SRV_NUMOSV+SRV_TIPTEM+SRV_TIPSER+SRV_CODIGO",,"SRV->SRV_TOTALI # '0'",OemToAnsi(STR0006) ) //"Levantando dados"
  
IndRegua("SRV",cArqI3Srv,"SRV_TIPTEM+SRV_TIPSER+SRV_CODIGO+SRV_TOTALI",,,OemToAnsi(STR0006) ) //"Levantando dados"

IndRegua("SRV",cArqI4Srv,"SRV_NUMOSV+SRV_TIPTEM+SRV_CODCLI+SRV_LOJCLI+SRV_CHAINT+SRV_TIPSER+SRV_CODIGO",,"SRV->SRV_TOTALI # '0'",OemToAnsi(STR0006) ) //"Levantando dados"

Set Index to

#IFNDEF TOP
   dbSetIndex(cArqISrv +ordBagExt())
   dbSetIndex(cArqI2Srv+ordBagExt())
   dbSetIndex(cArqI3Srv+ordBagExt())
   dbSetIndex(cArqI4Srv+ordBagExt())
#ELSE
	OrdListAdd(cArqISrv +ordBagExt())
	OrdListAdd(cArqI2Srv+ordBagExt())
	OrdListAdd(cArqI3Srv+ordBagExt())
	OrdListAdd(cArqI4Srv+ordBagExt())
#ENDIF

DbSetOrder(1)

&& Grava Arquivo
Processa({|| FS_GRAARQ() }) 
                                 
&& Cria vetor da Msgetdb Servico Total
AADD(aHeaders , {{ TRIM(STR0007)	, "STT_TIPTEM", "@!" 						,	1 , 0 , "" , "" , "C" , "SRV" , "V" } ,; //"Tp Tempo"
						{ TRIM(STR0008)	, "STT_TIPSER", "@!" 						,	3 , 0 , "" , "" , "C" , "SRV" , "V" } ,; //"Tp Srv"
						{ TRIM(STR0009)	, "STT_DESCRI", "" 							,	15, 0 , "" , "" , "C" , "SRV" , "V" } ,; //"Descricao"
						{ TRIM(STR0011)	, "STT_VALTOT", "@E 999,999,999.99"		,	12, 2 , "" , "" , "N" , "SRV" , "V" } ,; //"Vlr Total"
						{ TRIM(STR0012)	, "STT_PERCEN", "@E 999.99" 				,	6 , 2 , "FS_CALVALOR(STT->STT_CODMAR , 'S' , STT->STT_TIPSER , , , M->STT_PERCEN , STT->STT_VALTOT )" , "" , "N" , "SRV" , "V" } ,; //"Percentual"
						{ TRIM(STR0013)	, "STT_VALDES", "@E 999,999,999.99" 	,	12, 2 , "FS_CALVALOR(STT->STT_CODMAR , 'S' , STT->STT_TIPSER , , , ( (M->STT_VALDES * 100) / STT->STT_VALTOT ) , STT->STT_VALTOT )" , "" , "N" , "SRV" , "V" } ,; //"Vlr Desc"
						{ TRIM(STR0014)	, "STT_TOTDES", "@E 999,999,999.99" 	,	12, 2 , "" , "" , "N" , "SRV" , "V" } } ) //"Vlr Liquido"

//						{ TRIM(STR0010)		, "STT_VALSRV", "@E 999,999,999.99"		,	12, 2 , "" , "" , "N" , "SRV" , "V" } ,; //"Vlr Unit"

&& Cria vetor da Msgetdb Servico 
AADD(aHeaders , {{ TRIM(STR0007)	, "SRV_TIPTEM", "@!" 						,	1 , 0 , "" , "" , "C" , "SRV" , "V" } ,; //"Tp Tempo"
						{ TRIM(STR0008)	, "SRV_TIPSER", "@!" 						,	3 , 0 , "" , "" , "C" , "SRV" , "V" } ,; //"Tp Srv"
						{ TRIM(STR0015)	, "SRV_CODIGO", "@!" 						,	15, 0 , "" , "" , "C" , "SRV" , "V" } ,; //"Codigo"
						{ TRIM(STR0009)	, "SRV_DESCRI", "" 							,	70, 0 , "" , "" , "C" , "SRV" , "V" } ,; //"Descricao"
						{ TRIM(STR0010)	, "SRV_VALSRV", "@E 999,999,999.99"		,	12, 2 , "FS_CALVALOR(SRV->SRV_CODMAR , 'S' , SRV->SRV_TIPSER , SRV->SRV_CODIGO , , SRV->SRV_PERCEN , SRV->SRV_VALSRV )" , "" , "N" , "SRV" , "V" } ,; //"Vlr Unit"
						{ TRIM(STR0011)	, "SRV_VALTOT", "@E 999,999,999.99"		,	12, 2 , "" , "" , "N" , "SRV" , "V" } ,; //"Vlr Total"
						{ TRIM(STR0012)	, "SRV_PERCEN", "@E 999.99" 				,	6 , 2 , "FS_CALVALOR(SRV->SRV_CODMAR , 'S' , SRV->SRV_TIPSER , SRV->SRV_CODIGO , , M->SRV_PERCEN , SRV->SRV_VALTOT )" , "" , "N" , "SRV" , "V" } ,; //"Percentual"
						{ TRIM(STR0016)	, "SRV_VALDES", "@E 999,999,999.99" 	,	12, 2 , "FS_CALVALOR(SRV->SRV_CODMAR , 'S' , SRV->SRV_TIPSER , SRV->SRV_CODIGO , , ( (M->SRV_VALDES * 100) / SRV->SRV_VALTOT ) , SRV->SRV_VALTOT )" , "" , "N" , "SRV" , "V" } ,; //"Vlr Desconto"
						{ TRIM(STR0014)	, "SRV_TOTDES", "@E 999,999,999.99" 	,	12, 2 , "" , "" , "N" , "SRV" , "V" } } ) //"Vlr Liquido"

&& Cria vetor da Msgetdb Pecas Total
AADD(aHeaders , {{ TRIM(STR0007)	, "PTT_TIPTEM", "@!" 						,	1 , 0 , "" , "" , "C" , "PEC" , "V" } ,; //"Tp Tempo"
						{ TRIM(STR0017)	, "PTT_GRUITE", "@!" 						,	4 , 0 , "" , "" , "C" , "PEC" , "V" } ,; //"Grupo"
						{ TRIM(STR0009)	, "PTT_DESCRI", "" 							,	15, 0 , "" , "" , "C" , "PEC" , "V" } ,; //"Descricao"
						{ TRIM(STR0018)	, "PTT_QTDITE", "@E 99999.99"		 		,	8 , 2 , "" , "" , "C" , "PEC" , "V" } ,; //"Quantidade"
						{ TRIM(STR0011)	, "PTT_VALTOT", "@E 999,999,999.99"		,	12, 2 , "" , "" , "N" , "PEC" , "V" } ,; //"Vlr Total"
						{ TRIM(STR0012)	, "PTT_PERCEN", "@E 999.99" 				,	6 , 2 , "FS_CALVALOR(PTT->PTT_CODMAR , 'P' , PTT->PTT_GRUITE , , PTT->PTT_QTDITE , M->PTT_PERCEN , PTT->PTT_VALTOT )" , "" , "N" , "PEC" , "V" } ,; //"Percentual"
						{ TRIM(STR0016)	, "PTT_VALDES", "@E 999,999,999.99" 	,	12, 2 , "FS_CALVALOR(PTT->PTT_CODMAR , 'P' , PTT->PTT_GRUITE , , PTT->PTT_QTDITE , ( (M->PTT_VALDES * 100) / PTT->PTT_VALTOT ) , PTT->PTT_VALTOT )" , "" , "N" , "PEC" , "V" } ,; //"Vlr Desconto"
						{ TRIM(STR0014)	, "PTT_TOTDES", "@E 999,999,999.99" 	,	12, 2 , "" , "" , "N" , "PEC" , "V" } } ) //"Vlr Liquido"

//						{ TRIM(STR0010)		, "PTT_VALITE", "@E 999,999,999.99"		,	12, 2 , "" , "" , "N" , "PEC" , "V" } ,; //"Vlr Unit"

&& Cria vetor da Msgetdb Pecas
AADD(aHeaders , {{ TRIM(STR0007)	, "PEC_TIPTEM", "@!" 						,	1 , 0 , "" , "" , "C" , "PEC" , "V" } ,; //"Tp Tempo"
						{ TRIM(STR0017)	, "PEC_GRUITE", "@!" 						,	4 , 0 , "" , "" , "C" , "PEC" , "V" } ,; //"Grupo"
						{ TRIM(STR0015)	, "PEC_CODIGO", "@!" 						,	27, 0 , "" , "" , "C" , "PEC" , "V" } ,; //"Codigo"
						{ TRIM(STR0009)	, "PEC_DESCRI", "" 							,	15, 0 , "" , "" , "C" , "PEC" , "V" } ,; //"Descricao"
						{ TRIM(STR0018)	, "PEC_QTDITE", "@E 99999.99" 			,	8 , 2 , "" , "" , "C" , "PEC" , "V" } ,; //"Quantidade"
						{ TRIM(STR0010)	, "PEC_VALITE", "@E 999,999,999.99"		,	12, 2 , "FS_ALTVLRUNIT()" , "" , "N" , "PEC" , "V" } ,; //"Vlr Unit"
						{ TRIM(STR0011)	, "PEC_VALTOT", "@E 999,999,999.99"		,	12, 2 , "" , "" , "N" , "PEC" , "V" } ,; //"Vlr Total"
						{ TRIM(STR0012)	, "PEC_PERCEN", "@E 999.99" 				,	6 , 2 , "FS_CALVALOR(PEC->PEC_CODMAR , 'P' , PEC->PEC_GRUITE , PEC->PEC_CODIGO , PEC->PEC_QTDITE , M->PEC_PERCEN , PEC->PEC_VALTOT )" , "" , "N" , "PEC" , "V" } ,; //"Percentual"
						{ TRIM(STR0016)	, "PEC_VALDES", "@E 999,999,999.99" 	,	12, 2 , "FS_CALVALOR(PEC->PEC_CODMAR , 'P' , PEC->PEC_GRUITE , PEC->PEC_CODIGO , PEC->PEC_QTDITE , ( (M->PEC_VALDES * 100) / PEC->PEC_VALTOT ) , PEC->PEC_VALTOT )" , "" , "N" , "PEC" , "V" } ,; //"Vlr Desconto"
						{ TRIM(STR0014)	, "PEC_TOTDES", "@E 999,999,999.99" 	,	12, 2 , "" , "" , "N" , "PEC" , "V" } } ) //"Vlr Liquido"

&& Monta campos que serao alterados.
Aadd( aAltera , { "STT_PERCEN", "STT_VALDES" } )
Aadd( aAltera , { "SRV_VALSRV", "SRV_PERCEN" , "SRV_VALDES" } )
Aadd( aAltera , { "PTT_PERCEN" , "PTT_VALDES" } )
Aadd( aAltera , { "PEC_VALITE" , "PEC_PERCEN" , "PEC_VALDES" } )
                                        
PEC->( DbSetOrder( 1 ) )                 
SRV->( DbSetOrder( 1 ) )                 

PEC->( DbGotop() )                 
SRV->( DbGotop() )                 

If Len( aTp ) # 0
                 
	DEFINE MSDIALOG oDlg FROM 001,000 TO 033,080 TITLE cTitulo OF oMainWnd
	
	
	DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
	DEFINE BUTTON RESOURCE "SALVAR"  OF oBar ACTION (lSalvou := .F., FS_SALVA380(), oDlg:End())   TOOLTIP STR0021 			//Salvar       - antonio - FNC 27966
	DEFINE BUTTON RESOURCE "Ok"      OF oBar ACTION (FS_RD380( aTp , "SRV" , "PEC" ) , oDlg:End()) TOOLTIP OemToAnsi(STR0022) //oK
	DEFINE BUTTON RESOURCE "Cancel"  OF oBar ACTION (oDlg:End()) TOOLTIP OemToAnsi(STR0023)			   			//CANCELAR
		
	@ 012,.1 LISTBOX oLbaTp FIELDS HEADER;
							        OemToAnsi(""),; 
							        OemToAnsi(STR0007),;  	//"Tp Tempo"
							        OemToAnsi(STR0009);  	//"Descricao"
									COLSIZES 10,30,20;
									SIZE 316,040 OF oDlg PIXEL ON DBLCLICK FS_MARCABOX()
	
	oLbaTp:SetArray(aTp)
	oLbaTp:bLine := { || {  If( aTp[oLbaTp:nAt,1] , oOk , oNo ) ,;
	                        aTp[oLbaTp:nAt,2] ,;
	                        aTp[oLbaTp:nAt,3] } }
	
	@ 055,001 FOLDER oFolder SIZE 316,170 OF oDlg PROMPTS STR0019,STR0020 PIXEL 	//"Servico"###"Peca"
	oFolder:bChange    := {||  IIF(oFolder:nOption == 1,(oLbaTSrv:oBrowse:SetFocus(),oLbaSrv:oBrowse:SetFocus()),(oLbaTPec:oBrowse:SetFocus(),oLbaPec:oBrowse:SetFocus())) }       // Executa na mudanca da aba
	&& Abas do Folder
	FG_INIFOLDER("oFolder")
	                
	&& Lista Servicos   Total
	DbSelectArea("STT")
	aHeader := aClone( aHeaders[1] )
	oLbaTSrv := MSGetDB():New(002, 003, 070 , 312, 6,"AllwaysTrue()","AllwaysTrue()",,.t.,aAltera[1],,.t.,,"STT",,,,oFolder:aDialogs[1])
	oLbaTSrv:oBrowse:bGotFocus := {|| aHeader := aClone( aHeaders[1] ) , oLbaTSrv:oBrowse:Refresh() }
//	oLbaTSrv:lIndex := .t.
	
	&& Lista Servicos   
	DbSelectArea("SRV")
	aHeader := aClone( aHeaders[2] )
	oLbaSrv := MSGetDB():New(075, 003, 155 , 312, 6,"AllwaysTrue()","AllwaysTrue()",,.t.,aAltera[2],,.t.,,"SRV",,,,oFolder:aDialogs[1])
	oLbaSrv:oBrowse:bGotFocus := {|| aHeader := aClone( aHeaders[2] ) , oLbaSrv:oBrowse:Refresh() }
//	oLbaSrv:lIndex := .t.
	
	&& Lista Pecas Total
	DbSelectArea("PTT")
	aHeader := aClone( aHeaders[3] )
	oLbaTPec := MSGetDB():New(002, 003, 070 , 312, 6,"AllwaysTrue()","AllwaysTrue()",,.t.,aAltera[3],,.t.,,"PTT",,,,oFolder:aDialogs[2])
	oLbaTPec:oBrowse:bGotFocus := {|| aHeader := aClone( aHeaders[3] ) , oLbaTPec:oBrowse:Refresh() }
//	oLbaTPec:lIndex := .t.
	
	&& Lista Pecas                                            
	DbSelectArea("PEC")
	aHeader := aClone( aHeaders[4] )
	oLbaPec := MSGetDB():New(075, 003, 155 , 312, 6,"AllwaysTrue()","AllwaysTrue()",,.t.,aAltera[4],,.t.,,"PEC",,,,oFolder:aDialogs[2])
	oLbaPec:oBrowse:bGotFocus := {|| aHeader := aClone( aHeaders[4] ) , oLbaPec:oBrowse:Refresh() }

//	oLbaPec:lIndex := .t.
	                                 
//	DEFINE SBUTTON FROM 227,245 TYPE 1 ACTION ( FS_RD380( aTp , "SRV" , "PEC" ) , oDlg:End() ) ENABLE OF oDlg
//	DEFINE SBUTTON FROM 227,280 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER ON INIT ( aHeader := aClone( aHeaders[4] ) , oLbaPec:oBrowse:Refresh() , aHeader := aClone( aHeaders[3] ) , oLbaTPec:oBrowse:Refresh() ,;
													    aHeader := aClone( aHeaders[2] ) , oLbaSrv:oBrowse:Refresh() , aHeader := aClone( aHeaders[1] ) , oLbaTSrv:oBrowse:Refresh(),;
 														 IIF(oFolder:nOption == 1,(oLbaSrv:oBrowse:SetFocus()),(oLbaPec:oBrowse:SetFocus())) )

Else 

	Help(" ",1,"REGNOIS")	

EndIf

STT->(DbCloseArea())
SRV->(DbCloseArea())
PTT->(DbCloseArea())
PEC->(DbCloseArea())

#IFNDEF TOP
   If File(cArqTSrv+GetDBExtension())
      fErase(cArqTSrv+GetDBExtension())
   Endif
   If File(cArqTISrv+OrdBagExt())
      fErase(cArqTISrv+OrdBagExt())
   Endif

   If File(cArqSrv+GetDBExtension())
      fErase(cArqSrv+GetDBExtension())
   Endif
   If File(cArqISrv+OrdBagExt())
      fErase(cArqISrv+OrdBagExt())
   Endif
   If File(cArqI2Srv+OrdBagExt())
      fErase(cArqI2Srv+OrdBagExt())
   Endif

   If File(cArqTPec+GetDBExtension())
      fErase(cArqTPec+GetDBExtension())
   Endif
   If File(cArqTIPec+OrdBagExt())
      fErase(cArqTIPec+OrdBagExt())
   Endif

   If File(cArqPec+GetDBExtension())
      fErase(cArqPec+GetDBExtension())
   Endif
   If File(cArqIPec+OrdBagExt())
      fErase(cArqIPec+OrdBagExt())
   Endif
   If File(cArqI2Pec+OrdBagExt())
      fErase(cArqI2Pec+OrdBagExt())
   Endif

#ENDIF

dbSelectArea("VO1")               
dbSetOrder(1)      

Return
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_RD380  บAutor  ณFabio               บ Data ณ  05/23/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChama Rdmake                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_RD380( aTempos , cAliasSrv , cAliasPec )

//Executa RdMake da Nota Fiscal
if ExistBlock("PREFECTO")
   ExecBlock("PREFECTO",.f.,.f.,{ aTempos , cAliasSrv , cAliasPec })
Endif   

Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRAARQ บAutor  ณFabio               บ Data ณ  05/22/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava Arquivo                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRAARQ() 
                                        
Local lPec, lSer
Local aSrv := {} , nx := 0 , nVlrPeca:=0, nQtdTot := 0 , nVlrTot := 0, nVlrIte := 0
Local lVO6_VALSER := VO6->(FieldPos("VO6_VALSER")) > 0

dbSelectArea("VO1") 
//dbSetOrder(nIndVO1)
dbSetOrder(1)
                         
//ProcRegua( 1 )

&& Agrupado
If aParametro[1] == 2

	DbSeek( xFilial("VO1") )
//	ProcRegua( VO1->(RecCount()) )

EndIf

Do While !Eof() .And. VO1->VO1_FILIAL == xFilial("VO1")

//   IncProc( OemToAnsi("Levantando servicos e itens da Ordem de Servico!") )
     
   If aParametro[1] == 1 .Or. IsMark("VO1_OK",ThisMark(),ThisInv()) // Se Marcado

		DbSelectArea("VV1")			
		DbSetOrder(1)
		DbSeek( xFilial("VV1") + VO1->VO1_CHAINT )

		DbSelectArea("VE4")
		DbSetOrder(1)
		DbSeek( xFilial("VE4") + VV1->VV1_CODMAR )

    	DbSelectArea("VO2")
    	DbSetOrder(1)
    	DbSeek( xFilial("VO2") + VO1->VO1_NUMOSV )
   	
		Do While !Eof() .And. VO2->VO2_NUMOSV == VO1->VO1_NUMOSV .And. VO2->VO2_FILIAL == xFilial("VO2")
				          
         DbSelectArea("VZ1")
         DbSetOrder(1)

  	   	DbSelectArea("VO3")
	    	DbSetOrder(1)
	    	if DbSeek( xFilial("VO3") + VO2->VO2_NOSNUM )

            nValDes := 0
            
				Do While !Eof() .And. VO3->VO3_NOSNUM == VO2->VO2_NOSNUM .And. VO3->VO3_FILIAL == xFilial("VO3")
   	         
					If ( aParametro[1] == 1 .Or. VO3->VO3_FATPAR+VO3->VO3_LOJA == MV_PAR01 + MV_PAR02) ;
						.And. ( lFechada .or. ( Empty(VO3->VO3_DATCAN) .And. Empty(VO3->VO3_DATFEC) ) )

			         DbSelectArea("VZ1")
	               lPec := DbSeek(xFilial("VZ1")+VO1->VO1_NUMOSV+VO3->VO3_TIPTEM+"P"+strzero(aParametro[1],1)+VO3->VO3_GRUITE+VO3->VO3_CODITE)
				                         
						DbSelectArea("VOI")			
						DbSetOrder(1)
						DbSeek( xFilial("VOI") + VO3->VO3_TIPTEM )
		
						DbSelectArea("SBM")			
						DbSetOrder(1)
						DbSeek( xFilial("SBM") + VO3->VO3_GRUITE )
		
						DbSelectArea("SB1")			
						DbSetOrder(7)
						DbSeek( xFilial("SB1") + VO3->VO3_GRUITE + VO3->VO3_CODITE )
		
						If Len(aTp) == 0 .Or. Ascan( aTp , {|x| x[2] == VO3->VO3_TIPTEM } ) == 0
							Aadd( aTp , { .f. , VO3->VO3_TIPTEM , VOI->VOI_DESTTE } )				
						EndIf
						
						If VOI->VOI_VLPCAC == "1" 
							nVlrPeca := if(!lPec,VO3->VO3_VALPEC,VZ1->VZ1_VALUNI)
						Else	
							nVlrPeca := if(!lPec,FG_VALPEC(VO3->VO3_TIPTEM,"VO3->VO3_FORMUL",VO3->VO3_GRUITE,VO3->VO3_CODITE,,.f.,.t.),VZ1->VZ1_VALUNI)
						EndIf
							
					   && Grava Parcial
					   For nx := 0 to 1
					              
							DbSelectArea("PEC")			
		
					   	If nx == 0
					   	
								DbSetOrder(1)
								DbSeek( VO3->VO3_TIPTEM + VO3->VO3_GRUITE + VO3->VO3_CODITE )
							          
							Else
							
								DbSetOrder(2)
								DbSeek( VO3->VO3_FATPAR+VO3->VO3_LOJA+VO1->VO1_CHAINT+VO1->VO1_NUMOSV+VO3->VO3_TIPTEM+VO3->VO3_GRUITE+VO3->VO3_CODITE )
		
							EndIf
							
							RecLock( "PEC" , !Found() )
							
							PEC->PEC_TIPTEM := VO3->VO3_TIPTEM					
							PEC->PEC_GRUITE := VO3->VO3_GRUITE
							PEC->PEC_CODIGO := VO3->VO3_CODITE
							PEC->PEC_DESCRI := SB1->B1_DESC
							PEC->PEC_TOTALI := Str( nx , 1 )
	
                     If VO2->VO2_DEVOLU == "1"

                        PEC->PEC_QTDITE += VO3->VO3_QTDREQ
      		
												PEC->PEC_VALITE := NoRound( ( PEC->PEC_VALTOT + (VO3->VO3_QTDREQ * nVlrPeca)) / PEC->PEC_QTDITE ,2)
                        PEC->PEC_VALTOT := ( PEC->PEC_VALITE*PEC->PEC_QTDITE )
                        PEC->PEC_VALOLD := PEC->PEC_VALITE

                     Else
          
                        PEC->PEC_QTDITE -= VO3->VO3_QTDREQ
			
							 					PEC->PEC_VALITE := NoRound( ( PEC->PEC_VALTOT - (VO3->VO3_QTDREQ * nVlrPeca)) / PEC->PEC_QTDITE ,2)
                        PEC->PEC_VALTOT := ( PEC->PEC_VALITE*PEC->PEC_QTDITE )
			  								PEC->PEC_VALOLD := PEC->PEC_VALITE

                     EndIf	

							PEC->PEC_TOTDES := if(!lPec,PEC->PEC_VALTOT,PEC_VALTOT-VZ1->VZ1_VALDES)
							PEC->PEC_VALDES := if(!lPec,0,VZ1->VZ1_VALDES)
							PEC->PEC_PERCEN := if(!lPec,0,VZ1->VZ1_PERDES)
	
							PEC->PEC_NUMOSV := VO1->VO1_NUMOSV
							PEC->PEC_CHAINT := VO1->VO1_CHAINT 
							PEC->PEC_OBSMEM := VO1->VO1_OBSMEM 
							PEC->PEC_CODCLI := VO3->VO3_FATPAR
							PEC->PEC_LOJCLI := VO3->VO3_LOJA  
							PEC->PEC_CODMAR := VV1->VV1_CODMAR 		//SBM->BM_CODMAR
							PEC->PEC_PROREQ := VO3->VO3_PROREQ
							
						   MsUnLock()
					
						Next
	               
					   && Grava total       
					   nQtdTot := 0
					   nVlrIte := 0
					   nVlrTot := 0
					   nValDes := 0
						DbSelectArea("PEC")			
						DbSetOrder(2)
						DbGoTop()
						Do While !Eof() 
						
							If PEC->PEC_TIPTEM + PEC->PEC_GRUITE == VO3->VO3_TIPTEM + VO3->VO3_GRUITE
							   nQtdTot += PEC->PEC_QTDITE
							   nVlrIte += PEC->PEC_VALITE
							   nVlrTot += PEC->PEC_VALTOT
		   					nValDes += PEC->PEC_VALDES 
                     EndIf
                                  
							DbSelectArea("PEC")			
							DbSkip()
							
						EndDo

						DbSelectArea("PTT")			
						DbSetOrder(1)
						DbSeek( VO3->VO3_TIPTEM + VO3->VO3_GRUITE )
						
						RecLock( "PTT" , !Found() )
					
						PTT->PTT_TIPTEM := VO3->VO3_TIPTEM					
						PTT->PTT_GRUITE := VO3->VO3_GRUITE
						PTT->PTT_DESCRI := SBM->BM_DESC
	
						PTT->PTT_QTDITE := nQtdTot
						PTT->PTT_VALITE := nVlrIte
						PTT->PTT_VALTOT := nVlrTot
						
						PTT->PTT_CODMAR := SBM->BM_CODMAR
					   MsUnLock()
	
					EndIf
					
//					nValDes += PEC->PEC_VALDES 
	
		   	   DbSelectArea("VO3")
		   	   DbSkip()
		   
		      EndDo

            dbSelectArea("PTT")
	         RecLock("PTT",.f.)
				PTT->PTT_TOTDES := if(!lPec,PTT->PTT_VALTOT,PTT->PTT_VALTOT-nValDes)
				PTT->PTT_VALDES := nValDes
				PTT->PTT_PERCEN := if(!lPec,0,(nValDes/PTT->PTT_VALTOT)*100)
				MsUnlock()	
			Endif	

			DbSelectArea("VZ1")
			DbSetOrder(2)

	   	DbSelectArea("VO4")
	   	DbSetOrder(1)
	   	if DbSeek( xFilial("VO4") + VO2->VO2_NOSNUM )
	   	 
	   	   nValDes := 0
	   	
				Do While !Eof() .And. VO4->VO4_NOSNUM == VO2->VO2_NOSNUM .And. VO4->VO4_FILIAL == xFilial("VO4")
	
					If (aParametro[1] == 1 .Or. VO4->VO4_FATPAR+VO4->VO4_LOJA == MV_PAR01 + MV_PAR02 );
						.And. ( lFechada .or. ( Empty(VO4->VO4_DATCAN) .And. Empty(VO4->VO4_DATFEC) ) )
	
						DbSelectArea("VZ1")
	               lSer := DbSeek(xFilial("VZ1")+VO1->VO1_NUMOSV+VO4->VO4_TIPTEM+"S"+strzero(aParametro[1],1)+VO4->VO4_TIPSER+VO4->VO4_GRUSER+VO4->VO4_CODSER)
	
						DbSelectArea("VOI")			
						DbSetOrder(1)
						DbSeek( xFilial("VOI") + VO4->VO4_TIPTEM )
		
						DbSelectArea("VOK")			
						DbSetOrder(1)
						DbSeek( xFilial("VOK") + VO4->VO4_TIPSER )
		
						DbSelectArea("VO6")			
						DbSetOrder(2)
						DbSeek( xFilial("VO6") + FG_MARSRV( VV1->VV1_CODMAR, VO4->VO4_CODSER ) + VO4->VO4_CODSER )
		
						If Len(aTp) == 0 .Or. Ascan( aTp , {|x| x[2] == VO4->VO4_TIPTEM } ) == 0
						
							Aadd( aTp , { .f. , VO4->VO4_TIPTEM , VOI->VOI_DESTTE } )				
					                             
						EndIf
					
					   aSrv := FG_CalVlSer( aSrv , VO2->VO2_NUMOSV + VO2->VO2_NOSNUM + VO4->VO4_TIPTEM + VO4->VO4_TIPSER + VO4->VO4_CODSER )

						If lVO6_VALSER
							If VO6->VO6_VALSER > 0
								aSrv[1] := VO6->VO6_VALSER // Valor Fixo do Servico
							EndIf
						EndIf
	
	               if lSer
	                  if aSrv[6]
   	   					aSrv[1] := VZ1->VZ1_VALBRU
   	   				Else
   	   					aSrv[1] := 0
   	   				Endif	
	   				Endif	
	
					   && Grava total       
						DbSelectArea("STT")			
						DbSetOrder(1)
						DbSeek( VO4->VO4_TIPTEM + VO4->VO4_TIPSER )
						
						RecLock( "STT" , !Found() )
					
						STT->STT_TIPTEM := VO4->VO4_TIPTEM
						STT->STT_TIPSER := VO4->VO4_TIPSER
						STT->STT_DESCRI := VOK->VOK_DESSER
						STT->STT_VALSRV += Round(aSrv[1],2)
						//STT->STT_VALTOT := STT->STT_VALSRV
						STT->STT_VALTOT += Round(aSrv[1],2)
						STT->STT_VALDES := if(!lSer,0,VZ1->VZ1_VALDES)
						STT->STT_PERCEN := if(!lSer,0,VZ1->VZ1_PERDES)
						STT->STT_TOTDES := if(!lSer,STT->STT_VALTOT,STT_VALTOT-VZ1->VZ1_VALDES)
	
						STT->STT_CODMAR := VV1->VV1_CODMAR 		//VO6->VO6_CODMAR
						
					   MsUnLock()
		
					   && Grava Parcial
					   For nx := 0 to 1
		
							DbSelectArea("SRV")			
			            
							If nx == 0
							
								DbSetOrder(1)
								DbSeek( VO4->VO4_TIPTEM + VO4->VO4_TIPSER + VO4->VO4_CODSER )
							     
							Else
							
								DbSetOrder(2)
								DbSeek( VO4->VO4_FATPAR+VO4->VO4_LOJA+VO1->VO1_CHAINT+VO1->VO1_NUMOSV+VO4->VO4_TIPTEM+VO4->VO4_TIPSER+VO4->VO4_CODSER )
		
							EndIf
							
							RecLock( "SRV" , !Found() )
							SRV->SRV_TIPTEM := VO4->VO4_TIPTEM
							SRV->SRV_TIPSER := VO4->VO4_TIPSER
							SRV->SRV_GRUSER := VO4->VO4_GRUSER
							SRV->SRV_CODIGO := VO4->VO4_CODSER
							SRV->SRV_DESCRI := VO6->VO6_DESSER
							SRV->SRV_TOTALI := Str( nx , 1 )
							//SRV->SRV_VALTOT := SRV->SRV_VALSRV
							//SRV->SRV_TOTDES := SRV->SRV_VALTOT
							SRV->SRV_NUMOSV := VO1->VO1_NUMOSV
							SRV->SRV_CHAINT := VO1->VO1_CHAINT
							SRV->SRV_OBSMEM := VO1->VO1_OBSMEM
	                  // claudia If nx == 0
	   							SRV->SRV_VALSRV += aSrv[1]
							      SRV->SRV_TEMTRA += aSrv[5]
			            //EndIf
							If aSrv[6]
								SRV->SRV_TEMPAD += aSrv[2]
							EndIf
							SRV->SRV_VALTOT := Round(SRV->SRV_VALSRV,2)
	
							SRV->SRV_TOTDES := Round(if(!lSer,SRV->SRV_VALTOT,SRV_VALTOT-VZ1->VZ1_VALDES),2)
							SRV->SRV_VALDES := Round(if(!lSer,0,VZ1->VZ1_VALDES),2)
							SRV->SRV_PERCEN := if(!lSer,0,VZ1->VZ1_PERDES)
	
							SRV->SRV_CODCLI := VO4->VO4_FATPAR
							SRV->SRV_LOJCLI := VO4->VO4_LOJA
							SRV->SRV_CODMAR := VO6->VO6_CODMAR
							SRV->SRV_PROREQ := VO4->VO4_CODPRO
							
						   MsUnLock()
		
						Next
	
					EndIf
					
					nValDes += SRV->SRV_VALDES
	
		   	   DbSelectArea("VO4")
		   	   DbSkip()
		   
		      EndDo

            dbSelectArea("STT")
	         RecLock("STT",.f.)
				STT->STT_TOTDES := if(!lPec,STT->STT_VALTOT,STT->STT_VALTOT-nValDes)
				STT->STT_VALDES := nValDes
				STT->STT_PERCEN := if(!lPec,0,(nValDes/STT->STT_VALTOT)*100)
				MsUnlock()	
		      
			Endif
			
   	   DbSelectArea("VO2")
   	   DbSkip()
   
      EndDo
   
   EndIf
   
   DbSelectArea("VO1")

	If aParametro[1] == 1 
	
		Exit
	     
	Else
	
	   DbSkip()
	   
	EndIf   

EndDo

DbSelectArea("PTT")
DbGoTop()
Do While !Eof()
	If PTT->PTT_QTDITE <= 0
		RecLock("PTT",.f.,.t.)
     	DbDelete()
	   MsUnLock()
	EndIf   
	DbSelectArea("PTT")
	DbSkip()
EndDo	   
Pack

DbSelectArea("PEC")
DbGoTop()
Do While !Eof()
	If PEC->PEC_QTDITE <= 0
		RecLock("PEC",.f.,.t.)
     	DbDelete()
	   MsUnLock()
	EndIf
	DbSelectArea("PEC")
	DbSkip()
EndDo	           
Pack

&& Cria registro em branco para que nao tenha conflito entre a msgetdb          
If STT->(RecCount()) == 0
	RecLock( "STT" , .t. )
	MsUnLock()
EndIf	
If SRV->(RecCount()) == 0
	RecLock( "SRV" , .t. )
	MsUnLock()
EndIf	
If PTT->(RecCount()) == 0
	RecLock( "PTT" , .t. )
	MsUnLock()
EndIf	
If PEC->(RecCount()) == 0
	RecLock( "PEC" , .t. )
	MsUnLock()
EndIf	

Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_CALVALOบAutor  ณFabio               บ Data ณ  05/23/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula valor/percentual                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                   
Function FS_CALVALOR( cCodMar , cOpc , cGru_TpSrv , cCodigo , nQtd , nPercentual , nValor )
                 
Local aArea := {} , lRet := .t.
Local nx, nValIte

If nPercentual > 100
	Return (.F.)
Endif

DbSelectArea("VO1")
DbSetOrder(1)

aArea := sGetArea(aArea,Alias())
aArea := sGetArea(aArea,"VAI")
aArea := sGetArea(aArea,"STT")
aArea := sGetArea(aArea,"SRV")
aArea := sGetArea(aArea,"PTT")
aArea := sGetArea(aArea,"PEC")

dbSelectArea("VAI")
dbSetOrder(4)
dbSeek( xFilial("VAI") + __cUserID )

If oFolder:nOption == 1
                    
	If "STT" $ ReadVar() 

	   DbSelectArea("SRV")
		DbSetOrder(3)
	   DbSeek( STT->STT_TIPTEM + STT->STT_TIPSER )
	   Do While !Eof() .and. SRV->SRV_TIPTEM + SRV->SRV_TIPSER == STT->STT_TIPTEM + STT->STT_TIPSER

			If FG_PERDES( SRV->SRV_CODMAR , VAI->VAI_CC , cOpc , SRV->SRV_TIPSER , SRV->SRV_CODIGO , , nPercentual )
	                   
				RecLock("SRV",.f.)
				SRV->SRV_PERCEN := nPercentual
				SRV->SRV_VALDES := NoRound(( SRV->SRV_VALSRV * nPercentual) / 100,2)
				SRV->SRV_TOTDES := NoRound(( SRV->SRV_VALSRV - ( ( SRV->SRV_VALSRV * nPercentual) / 100) ),2)
		   	MsUnLock()
		   	
		   	RecLock("STT",.f.)
				STT->STT_PERCEN := nPercentual
				STT->STT_VALDES := Round(( nValor * nPercentual) / 100,2)
				STT->STT_TOTDES := Round(( nValor - ( ( nValor * nPercentual) / 100) ),2)
			   MsUnLock()
           
			Else
   			lRet := .f.
				Exit
			EndIf
         
		   DbSelectArea("SRV")
		   DbSkip()

		EndDo	   
	   DbSelectArea("SRV")
		DbSetOrder(1)

		sRestArea(aArea)

		oLbaSrv:oBrowse:SetFocus()
		oLbaSrv:oBrowse:Refresh()
		oLbaTSrv:oBrowse:SetFocus()

	Else
		If FG_PERDES( SRV->SRV_CODMAR , VAI->VAI_CC , cOpc , SRV->SRV_TIPSER , SRV->SRV_CODIGO , , nPercentual )

         if ReadVar() == "M->SRV_VALSRV"
            nValor := M->SRV_VALSRV
         Endif
            
		   cSeek := SRV->SRV_TIPTEM + SRV->SRV_TIPSER

         dbSelectarea("SRV")
         dbSetOrder(3)
		   For nx := 0 to 1
		      if dbSeek(SRV->SRV_TIPTEM+SRV->SRV_TIPSER+SRV->SRV_CODIGO+str(nx,1))
		         if nx == 1
			         if ReadVar() == "M->SRV_VALSRV"
			            nValor := M->SRV_VALSRV
			         Else
	   		         nValor := SRV->SRV_VALSRV
	   		      Endif   
      		   Endif
					RecLock("SRV",.f.)
					SRV->SRV_VALSRV := nValor
					SRV->SRV_VALTOT := nValor
					SRV->SRV_PERCEN := nPercentual
					SRV->SRV_VALDES := NoRound(( nValor * nPercentual) / 100,2)
					SRV->SRV_TOTDES := NoRound(( nValor - ( ( nValor * nPercentual) / 100) ) ,2)
				   MsUnLock()
				Endif   
			Next   

         nValor  := 0
         nValDes := 0
         DbSelectArea("SRV")
		   DbSetOrder(1)
		   DbSeek( cSeek )
		   Do While !Eof() .and. SRV->SRV_TIPTEM + SRV->SRV_TIPSER == cSeek .and. !EOF()
            nValor  += SRV->SRV_VALSRV
            nValDes += SRV->SRV_VALDES
            DbSkip()
         EndDo
                 
		   DbSelectArea("STT")
		   DbSetOrder(1)
		   if DbSeek( cSeek )
				RecLock("STT",.f.)
   	      STT->STT_VALSRV := nValor
				STT->STT_VALTOT := nValor
				STT->STT_PERCEN := (nValDes / STT->STT_VALTOT) * 100
				STT->STT_VALDES := nValDes
				STT->STT_TOTDES := NoRound(( STT->STT_VALSRV - ( ( STT->STT_VALSRV * STT->STT_PERCEN ) / 100) ),2)
		   	MsUnLock()
		   Endif	

		Else
			lRet := .f.
		EndIf
	   DbSelectArea("SRV")
		DbSetOrder(1)
           
		sRestArea(aArea)

		oLbaTSrv:oBrowse:SetFocus()
		oLbaTSrv:oBrowse:Refresh()
		oLbaSrv:oBrowse:SetFocus()

	EndIf      
	
Else 

	If "PTT" $ ReadVar() 
	
	   DbSelectArea("PEC")
		DbSetOrder(3)
	   DbSeek( PTT->PTT_TIPTEM + PTT->PTT_GRUITE )
	   Do While !Eof() .and. PEC->PEC_TIPTEM + PEC->PEC_GRUITE == PTT->PTT_TIPTEM + PTT->PTT_GRUITE
	              
			If FG_PERDES( PEC->PEC_CODMAR , VAI->VAI_CC , cOpc , PEC->PEC_GRUITE , PEC->PEC_CODIGO , PEC->PEC_QTDITE , nPercentual )

				RecLock("PEC",.f.)
				PEC->PEC_PERCEN := nPercentual
				PEC->PEC_VALDES := NoRound(( PEC->PEC_VALTOT * nPercentual) / 100,2)
				PEC->PEC_TOTDES := NoRound(( PEC->PEC_VALTOT - ( ( PEC->PEC_VALTOT * nPercentual) / 100) ),2)
			   MsUnLock()
			   
			   RecLock("PTT",.f.)
				PTT->PTT_PERCEN := nPercentual
				PTT->PTT_VALDES := NoRound(( nValor * nPercentual) / 100,2)
				PTT->PTT_TOTDES := NoRound(( nValor - ( ( nValor * nPercentual) / 100) ),2)
	   		MsUnLock()

			Else
   			lRet := .f.
				Exit
			EndIf
	           
		   DbSelectArea("PEC")
		   DbSkip()

		EndDo	   
	   DbSelectArea("PEC")
		DbSetOrder(1)

		sRestArea(aArea)

		oLbaPec:oBrowse:SetFocus()
		oLbaPec:oBrowse:Refresh()
		oLbaTPec:oBrowse:SetFocus()

	Else
	
		If FG_PERDES( PEC->PEC_CODMAR , VAI->VAI_CC , cOpc , PEC->PEC_GRUITE , PEC->PEC_CODIGO , nQtd , nPercentual )

         if ReadVar() == "M->PEC_VALITE"
            nValIte := M->PEC_VALITE
         Endif

		   cSeek := PEC->PEC_TIPTEM + PEC->PEC_GRUITE

		   DbSelectArea("PEC")
			DbSetOrder(3)
		   For nx := 0 to 1
	         if nx == 1
		         if ReadVar() == "M->PEC_VALITE"
		            nValIte := M->PEC_VALITE
		         Else
   		         nValIte := PEC->PEC_VALITE
   		      Endif   
      	   Endif                     
		      if dbSeek(PEC->PEC_TIPTEM+PEC->PEC_GRUITE+PEC->PEC_CODIGO+str(nx,1))
					RecLock("PEC",.f.)       
					If nValIte # NIL	
	               PEC->PEC_VALITE := nValIte
	            EndIf   
					PEC->PEC_VALTOT := (PEC->PEC_QTDITE * PEC->PEC_VALITE)
					PEC->PEC_PERCEN := nPercentual
					PEC->PEC_VALDES := NoRound(( PEC->PEC_VALTOT * nPercentual) / 100,2)
					PEC->PEC_TOTDES := NoRound(( PEC->PEC_VALTOT - ( ( PEC->PEC_VALTOT * nPercentual) / 100) ),2)
				   MsUnLock()
				Endif
			Next	   

         DbSelectArea("PEC")
		   DbSetOrder(1)
         nValorTot:= 0
         nValor   := 0
         nValDes  := 0
		   DbSeek( cSeek )
		   Do While !Eof() .and. PEC->PEC_TIPTEM + PEC->PEC_GRUITE == cSeek .and. !EOF()
            nValorTot += PEC->PEC_VALTOT
            nValor  += PEC->PEC_VALITE
            nValDes += PEC->PEC_VALDES
            DbSkip()
         EndDo
                 
		   DbSelectArea("PTT")
		   DbSetOrder(1)
		   if DbSeek( cSeek )
				RecLock("PTT",.f.)
   	      PTT->PTT_VALITE := nValor
				PTT->PTT_VALTOT := nValorTot
				PTT->PTT_PERCEN := (nValDes / PTT->PTT_VALTOT) * 100
				PTT->PTT_VALDES := nValDes
				PTT->PTT_TOTDES := NoRound(( PTT->PTT_VALTOT - ( ( PTT->PTT_VALTOT * PTT->PTT_PERCEN ) / 100) ),2)
			   MsUnLock()
		   Endif	

		Else
			lRet := .f.
		EndIf

	   DbSelectArea("PEC")
		DbSetOrder(1)
           
		sRestArea(aArea)

		oLbaTPec:oBrowse:SetFocus()
		oLbaTPec:oBrowse:Refresh()
		oLbaPec:oBrowse:SetFocus()

	EndIf      

EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_FCLIR38บAutor  ณFabio               บ Data ณ  06/13/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltro da nBrowse                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FS_FCLIR380()

Local cChassiInt := ""

DbSelectArea("VO1")
DbSelectArea("VV1")
cChassiInt := ""
If !Empty( MV_PAR03 )

	DbSetOrder(2)
	If DbSeek( xFilial("VV1") + MV_PAR03 )
	   cChassiInt := VV1->VV1_CHAINT
	Else
		DbSetOrder(6)
		If DbSeek( xFilial("VV1") + MV_PAR03 )
		   cChassiInt := VV1->VV1_CHAINT
	   Else
			DbSetOrder(9)
			If DbSeek( xFilial("VV1") + MV_PAR03 )
			   cChassiInt := VV1->VV1_CHAINT
	      Else
				DbSetOrder(1)
				If DbSeek( xFilial("VV1") + MV_PAR03 )
				   cChassiInt := VV1->VV1_CHAINT
	         Endif
	      EndIf
	   EndIf
	EndIf

EndIf

If VO1->VO1_STATUS $ 'A/D' .And. (Empty(cChassiInt) .Or. VO1->VO1_CHAINT == cChassiInt)
                   
   DbSelectArea("VO2")  
   DbSetOrder(1)
   DbSeek( xFilial("VO2") + VO1->VO1_NUMOSV )
   Do While !Eof() .And. VO2->VO2_NUMOSV == VO1->VO1_NUMOSV
   
	   DbSelectArea("VO3")  
	   DbSetOrder(1)
	   DbSeek( xFilial("VO3") + VO2->VO2_NOSNUM )
	   Do While !Eof() .And. VO3->VO3_NOSNUM == VO2->VO2_NOSNUM
	              
			If VO3->VO3_FATPAR+VO3->VO3_LOJA == MV_PAR01 + MV_PAR02 ;
				.And. ( lFechada .or. ( Empty(VO3->VO3_DATCAN) .And. Empty(VO3->VO3_DATFEC) ) )
	           
	         DbSelectArea("VO1")  
	           
	   		Return( .t. )
	                   
	   	EndIf
	   
		   DbSelectArea("VO3")  
		   DbSkip()
	     
	   EndDo
   
	   DbSelectArea("VO4")  
	   DbSetOrder(1)
	   DbSeek( xFilial("VO4") + VO2->VO2_NOSNUM )
	   Do While !Eof() .And. VO4->VO4_NOSNUM == VO2->VO2_NOSNUM
	              
			If VO4->VO4_FATPAR+VO4->VO4_LOJA == MV_PAR01 + MV_PAR02 ;
				.And. ( lFechada .or. ( Empty(VO4->VO4_DATCAN) .And. Empty(VO4->VO4_DATFEC) ) )
	           
	         DbSelectArea("VO1")  

	   		Return( .t. )
	                   
	   	EndIf
	   
		   DbSelectArea("VO4")  
		   DbSkip()
	     
	   EndDo
   
	   DbSelectArea("VO2")  
	   DbSkip()
     
   EndDo

EndIf

DbSelectArea("VO1")  

Return( .f. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_MARCABOบAutor  ณFabio               บ Data ณ  11/16/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณControla marcador de box                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_MARCABOX()

Local nPosReg := Ascan(aTp,{|x| x[1]==.t.})
                                              
If nPosReg#0 .And. nPosReg#oLbaTp:nAt
	aTp[nPosReg,1]:=.f.
EndIf	

aTp[oLbaTp:nAt,1] := !aTp[oLbaTp:nAt,1]

oLbaTp:Refresh()

Return


Function FS_SALVA380(lSalvou)

If !lSalvou

	If MsgYesNo(STR0024)     //"Deseja salvar ?"      -     //antonio - FNC 27966
		FS_SALVANEG()
	Else
		lSalvou:=.T.         //antonio - FNC 27966
	EndIf
EndIf

Return(lSalvou)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ FS_SALVANEGณ Autor ณ Andre                 ณ Data ณ 17/10/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Salva Negociacao de Pagamento e descontos nas PECAS/SERVICOS ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametro ณ                                                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Exclusivo                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_SALVANEG()

Local i, j, ixx, cont, nVarct, cGrupo, cItem, cNumIn, cTipTp, lAchou
Local cTipTem := ""
Local nRecPEC := PEC->(Recno()), nOrdPEC := PEC->(IndexOrd())
Local nRecSRV := SRV->(Recno()), nOrdSRV := SRV->(IndexOrd())
Local nTotPec := 0, nTotSrv := 0

if lSalvou
	Return(.t.)
Endif   

Pergunte("FECHAA",.f.)
cParam01 := MV_PAR01

ixx := Ascan(aTP,{|x| x[1]==.t.})
if ixx <> 0
   cTipTem := aTP[ixx,2]
Endif   

if Empty(cTipTem)
   MsgInfo(STR0026,STR0027) //Selecione um tipo de tempo # Atencao!
   Return(.f.)
Endif   

Begin Transaction 

dbSelectArea("VZ1")
dbSetOrder(1)

dbSelectArea("PEC")
dbGotop()
//altera a filial para apagar os registros que nao estiverem mais no fechamento          
dbSelectArea("VZ1")
if dbSeek(xFilial("VZ1")+PEC->PEC_NUMOSV)
	while !Eof() .and. VZ1_FILIAL = xFilial("VZ1") .and. VZ1_NUMOSV = PEC->PEC_NUMOSV
	   if VZ1->VZ1_PECSER == "P"
			RecLock("VZ1",.f.)
			VZ1->VZ1_FILIAL := "ZZ"
			MsUnlock()
	   	dbSeek(xFilial("VZ1")+PEC->PEC_NUMOSV)
	   Else
	      dbSkip()
	   Endif   	
	Enddo
Endif	
dbSelectArea("PEC")
dbGotop()

while !EOF()

   if PEC->PEC_TIPTEM == cTipTem
	   dbSelectArea("VZ1")
		lAchou := dbSeek("ZZ"+PEC->PEC_NUMOSV+cTipTem+"P"+PEC->PEC_GRUITE+PEC->PEC_CODIGO)
	
		RecLock("VZ1",!lAchou)
		VZ1->VZ1_FILIAL := xFilial("VZ1")
		VZ1->VZ1_NUMOSV := PEC->PEC_NUMOSV
		VZ1->VZ1_TIPTEM := cTipTem
		VZ1->VZ1_PECSER := "P"
		VZ1->VZ1_TIPFEC := strzero(aParametro[1],1)
		VZ1->VZ1_GRUITE := PEC->PEC_GRUITE
		VZ1->VZ1_CODITE := PEC->PEC_CODIGO
		VZ1->VZ1_PERDES := PEC->PEC_PERCEN
		VZ1->VZ1_VALDES := PEC->PEC_VALDES
		VZ1->VZ1_VALBRU := PEC->PEC_VALTOT
		VZ1->VZ1_VALUNI := PEC->PEC_VALTOT/PEC->PEC_QTDITE
		MsUnlock()
	
		nTotPec += (PEC->PEC_VALTOT-PEC->PEC_VALDES)
   Endif
		
   dbSelectArea("PEC")
   dbSkip()
EndDo

dbSelectArea("VZ1")
dbSetOrder(2)

dbSelectArea("SRV")
dbGotop()
//altera a filial para apagar os registros que nao estiverem mais no fechamento          
dbSelectArea("VZ1")
if dbSeek(xFilial("VZ1")+SRV->SRV_NUMOSV)
	while !Eof() .and. VZ1_FILIAL = xFilial("VZ1") .and. VZ1_NUMOSV = SRV->SRV_NUMOSV
	   if	VZ1->VZ1_PECSER == "S"
			RecLock("VZ1",.f.)
			VZ1->VZ1_FILIAL := "ZZ"
			MsUnlock()
	   	dbSeek(xFilial("VZ1")+SRV->SRV_NUMOSV)
	   Else
	      dbSkip()	
	   Endif	
	Enddo
Endif	

dbSelectArea("SRV")
dbGotop()
while !EOF()

   if SRV->SRV_TIPTEM == cTipTem
	   dbSelectArea("VZ1")
		lAchou := dbSeek("ZZ"+SRV->SRV_NUMOSV+cTipTem+"S"+SRV->SRV_GRUSER+SRV->SRV_CODIGO)
	
		RecLock("VZ1",!lAchou)
		VZ1->VZ1_FILIAL := xFilial("VZ1")
		VZ1->VZ1_NUMOSV := SRV->SRV_NUMOSV
		VZ1->VZ1_TIPTEM := cTipTem
		VZ1->VZ1_PECSER := "S"
		VZ1->VZ1_TIPFEC := strzero(aParametro[1],1)
		VZ1->VZ1_TIPSER := SRV->SRV_TIPSER
		VZ1->VZ1_GRUSER := SRV->SRV_GRUSER
		VZ1->VZ1_CODSER := SRV->SRV_CODIGO
		VZ1->VZ1_PERDES := SRV->SRV_PERCEN
		VZ1->VZ1_VALDES := SRV->SRV_VALDES
		VZ1->VZ1_VALBRU := SRV->SRV_VALSRV
		VZ1->VZ1_VALUNI := SRV->SRV_VALSRV
		MsUnlock()
		
		nTotSrv += (SRV->SRV_VALSRV-SRV->SRV_VALDES)
	Endif
	
   dbSelectArea("SRV")
   dbSkip()
EndDo

//apaga os registros nao usados
dbSelectArea("VZ1")
dbSeek("ZZ")
while !Eof() .and. VZ1_FILIAL = "ZZ" .and. VZ1_NUMOSV = VO1->VO1_NUMOSV
	RecLock("VZ1",.f.,.t.)
	VZ1->(dbDelete())
	MsUnlock()
	WriteSx2("VZ1")
   dbSkip()
Enddo
              
&& Grava negociacao no VOO caso o tempo ja esteja liberado.
DbSelectArea("VOO")
DbSetOrder(1)
If DbSeek( xFilial("VOO") + VO1->VO1_NUMOSV + cTipTem ) .And. Empty(VOO->VOO_NUMNFI)
 
	RecLock("VOO",.f.) 
	VOO->VOO_TOTPEC := nTotPec
	VOO->VOO_TOTSRV := nTotSrv
	MsUnLock()                     
                                                     
EndIf

lSalvou := .t.              

End Transaction 

&& Volta posicoes originais
PEC->(DbSetOrder(nOrdPEC))
PEC->(DbGoTo(nRecPEC))
SRV->(DbSetOrder(nOrdSRV))
SRV->(DbGoTo(nRecSRV))

if oFolder:nOption == 1
   oLbaSrv:oBrowse:SetFocus()
Else
   oLbaPec:oBrowse:SetFocus()
Endif	

Pergunte("FECHAM",.F.)

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_ALTVLRUบAutor  ณFabio               บ Data ณ  12/20/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Alteracao do valor do item                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FS_ALTVLRUNIT()
        
Local nPercUnit := 0, nVlrTot := 0       

If M->PEC_VALITE < PEC->PEC_VALOLD
	nPercUnit     := ( ( (PEC->PEC_VALOLD-M->PEC_VALITE) * 100) / PEC->PEC_VALOLD )
	M->PEC_VALITE := PEC->PEC_VALOLD
EndIf

nVlrTot := ( PEC->PEC_QTDITE*M->PEC_VALITE )
                                  
If !FS_CALVALOR(PEC->PEC_CODMAR , 'P' , PEC->PEC_GRUITE , PEC->PEC_CODIGO , PEC->PEC_QTDITE , nPercUnit , nVlrTot )
	Return(.f.)   
EndIf
   
Return(.t.)

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณOR380LEG   ณ Autor ณ Fabio                ณ Data ณ 16/02/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Cria uma janela contendo a legenda da mBrowse              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณofiom030                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function OR380LEG()

Local aLegenda  := {{ 'BR_VERDE'    , STR0028 },;   // Aberta
					{ 'BR_AZUL'     , STR0029 },;  	// Liberada
					{ 'BR_VERMELHO' , STR0030 },;  	// Fechado
					{ 'BR_PRETO'    , STR0031 }}    // Cancelado

BrwLegenda(cCadastro,STR0032 ,aLegenda)				//Legenda

Return .T.

Static Function MenuDef()
Local aRotina := { {STR0003 ,"AxPesqui"  , 0 , 1},; //Pesquisar
                  { STR0004 ,"FS_TELA380", 0 , 3},; //Pre-Fechar               
                  { STR0032 ,"OR380LEG",0,2,0,.f.}}	// Legenda
Return aRotina

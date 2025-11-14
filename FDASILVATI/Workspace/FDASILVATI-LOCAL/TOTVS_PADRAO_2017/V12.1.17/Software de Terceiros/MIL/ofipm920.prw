// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 06     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#INCLUDE "ofipm920.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OFIPM920  ºAutor  ³fabio               º Data ³  05/02/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Distribuicao automatica do item                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIPM920

Local cIndSDA , cChave , cCond 
Local aVetCampos := {} , cArqTra
Private nIndSDA := 0
Private cCadastro := OemToAnsi(STR0001) //"Distribuicao automatica do item"
Private aRotina := MenuDef()
            
MSGSTOP( STR0005 ) //Esta rotina esta em desenvolvimento!
Return
      
&& Cria Arquivo de Trabalho
aadd(aVetCampos,{ "TMP_PRODUT" , "C" , 15 , 0 })  && Campos
aadd(aVetCampos,{ "TMP_LOCAL"   , "C" , 2  , 0 })  && Campos
aadd(aVetCampos,{ "TMP_NUMSEQ"  , "C" , 6  , 0 })  && Campos
aadd(aVetCampos,{ "TMP_DOC" 		, "C" , 9 , 0 })  && Campos
aadd(aVetCampos,{ "TMP_LOCALI" , "C" , 15 , 0 })  && Campos
aadd(aVetCampos,{ "TMP_SALDO" 	, "N" , 12 , 2 })  && Campos

cArqTra := CriaTrab(aVetCampos, .T.)   && Cria arquivo de trabalho
   
DbUseArea( .T.,, cArqTra , "TMP", .f. , .f. )     

&& Filtro  
DbSelectArea("SDA")
	
cIndSDA := CriaTrab(Nil, .F.)
cChave  := IndexKey()
cCond   := "SDA->DA_SALDO > 0 .and. Localiza(SDA->DA_PRODUTO)"        // A = OS Aberta

IndRegua("SDA",cIndSDA,cChave,,cCond,OemToAnsi(STR0004) ) //"Selecionando itens"

DbSelectArea("SDA")
nIndSDA := RetIndex("SDA")+1
#IFNDEF TOP
   dbSetIndex(cIndSDA+ordBagExt())
#ENDIF
dbSetOrder(nIndSDA)

DbSeek( xFilial("SDA") )

Do While !Eof() .And. SDA->DA_FILIAL == xFilial("SDA")
                   
	DbSelectArea("SB5")
	DbSetOrder(1)
	if DbSeek( xFilial("SB5") + SDA->DA_PRODUTO )
  
      DbSelectArea("TMP")        
   
      RecLock("TMP",	.t.)  

      TMP->TMP_PRODUT  :=	SDA->DA_PRODUTO
      TMP->TMP_LOCAL   :=	SDA->DA_LOCAL
	   TMP->TMP_NUMSEQ  :=	SDA->DA_NUMSEQ
      TMP->TMP_DOC     :=	SDA->DA_DOC
	   TMP->TMP_LOCALI  :=	SB5->B5_LOCALI2 
      TMP->TMP_SALDO  :=	SDA->DA_SALDO
	
      MsUnLock()  

   Endif
 
   DbSelectArea("SDA")
   DbSkip()
            
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"SDA")    

DbSelectArea("SDA")
RetIndex()

DbSelectArea("TMP")
TMP->(dbCloseArea())

#IFNDEF TOP
   If File(cIndSDA+OrdBagExt())
      fErase(cIndSDA+OrdBagExt())
   Endif
   If File(cArqTra+GetDBExtension())
      fErase(cArqTra+GetDBExtension())
   Endif
#ENDIF

Return                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PPM920    ºAutor  ³Fabio               º Data ³  05/02/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Distribuir                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PPM920()

Private lMsErroAuto := .f. , lMsHelpAuto := .t. , lMen := .f.
           
DbSelectArea("TMP")

ProcRegua( RecCount() )
      
Begin Transaction

	DbGoTop()

	Do While !Eof() 

		If !Empty( TMP->TMP_LOCALI )
	                             
			IncProc( OemtoAnsi( TMP->TMP_PRODUT ) )   
		               
			aCAB  :={{"DA_PRODUTO", TMP->TMP_PRODUT	 , nil},;
						{"DA_LOCAL"   , TMP->TMP_LOCAL	 , nil} ,;
						{"DA_NUMSEQ"  , TMP->TMP_NUMSEQ	 , nil} ,; 
						{"DA_DOC"     , TMP->TMP_DOC		 , nil} } 
								  
			aITENS:={{{"DB_ITEM"  , "001"     			 , nil},;
			         {"DB_LOCALIZ" , TMP->TMP_LOCALI , nil},;
			         {"DB_QUANT"   , TMP->TMP_SALDO	 , nil},;
				 	   {"DB_DATA"    , dDATABASE			 , nil}}}
				 	   
			msExecAuto({|x,y|mata265(x,y)},aCab,aItens)	 	   	 	   
		                                              
			If lMsErroAuto
			   
				DisarmTransaction()
				Break
			
		   EndIf
      
			DbSelectArea("TMP")			
	      RecLock("TMP",	.f. , .t.)  
	      DbDelete()
	      MsUnLock()  

		Else 
		
			lMen := .t.		
		
		EndIf

		DbSelectArea("TMP")			
	   DbSkip()
	
	EndDo      

End Transaction         

If lMen 
     
	Help("  " ,1,"LOCALIZOBR")

EndIf

If lMsErroAuto
     
	MostraErro()

EndIf

DbSelectArea("SDA")
//dbSetOrder(nIndSDA)

Return

Static Function MenuDef()
Local aRotina := { { STR0002 ,"axPesqui", 0 , 1},;   				&& Pesquisar //"Pesquisar"
                 { STR0003 ,"Processa( {|| PPM920() })", 0 , 2}}    && Distribuir //"Distribuir"
Return aRotina
